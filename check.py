"""Finite checks of the order law, four rectangles and replication."""
from itertools import product, permutations
import numpy as np
from numpy.linalg import norm
if not __debug__:
    raise RuntimeError("run without optimization")

def seed(m):
    j = np.arange(m)
    theta = np.pi*(j+.5)/m
    V = np.exp(2j*np.outer(j,theta))/np.sqrt(m)
    c = 1/np.tan(theta)
    c[abs(c)<1e-12] = 0
    H = (V*np.sign(c)) @ V.conj().T
    assert norm((V*c)@V.conj().T-1j*np.sign(j[:,None]-j)) < 1e-10
    assert abs(np.tril(H,-1).sum().imag-abs(c).sum()/2)<1e-10
    p = np.eye(m)-np.ones((m,m))/m
    Q = .1*np.eye(m)+.9*m/(m-1)*p@(np.eye(m)+H/4)@p
    assert np.allclose(Q.sum(1),.1) and np.allclose(Q.diagonal(),1)
    assert min(np.linalg.eigvalsh(Q))>.09999 and norm(Q,2)<2
    return Q-np.eye(m)

rng=np.random.default_rng(391)
for m in range(4,14):
    C=seed(m)
    for k,h in product([1,2,3,5],[2,7]):
        for _ in range(5):
            u=rng.integers(k,size=m*h)
            V=np.eye(m*k)[u*m+np.arange(m*h)//h]*np.sqrt(k/h)
            U=(np.kron(np.tril(np.ones((k,k)),-1),C)+
               np.kron(np.eye(k),np.tril(C,-1)))/k
            ranks=np.argsort(np.argsort(u,kind='stable'))
            direct=np.kron(C,np.ones((h,h))/h)*(ranks[:,None]>ranks)
            assert norm(V@U@V.T-direct)<1e-10
print('seeds 10, stable masks 400')
# Exhaust an orthogonal basis of binary label functions. Walsh bits include self.
n=4
labels=list(product(range(2),repeat=n))
def val(mask,x):
    return (-1)**sum(t for a,t in enumerate(x) if mask>>a&1)
counts=[0]*4
for i,j in permutations(range(n),2):
    for f,g in product(range(1<<n),repeat=2):
        D=f&~(1<<j)
        E=g&~(1<<i)
        R=D|E
        for stable in (False,True):
            def bit(x,y):return int(y<x or (stable and y==x and j<i))
            lhs=sum(val(f,x)*val(g,x)*bit(x[i],x[j]) for x in labels)
            rhs=0
            if (R&~(1<<j),R&~(1<<i))==(D,E):
                a,b=(R>>i)&1,(R>>j)&1
                for x in labels:
                    for u,v in product(range(2),repeat=2):
                        y=list(x)
                        if not a:y[i]=u
                        if not b:y[j]=v
                        rhs+=val(f,y)*val(g,y)*bit(y[i],y[j])
                counts[2*a+b]+=int(rhs!=0)
            assert 4*lhs==rhs
assert min(counts)>0
print('Walsh comparisons 6144, nonzero by rectangle',counts)

# Disk visits computed from the changing iterate, without using the stacked formula.
sweeps=0
for m in (4,7,12):
    Q=seed(m)+np.eye(m)
    radius=1/np.sqrt(m)
    for k in (1,3,m):
        order=np.argsort(rng.integers(k,size=m),kind='stable')
        rank=np.argsort(order)
        T=Q*(rank[:,None]>rank)
        K=(T-T.conj().T)/(2j)
        for fw in (False,True):
            y=np.full(m,radius,dtype=complex)
            for a in (2,3,100,2,10,2):
                x=y.copy()
                grad=np.zeros_like(x)
                for j in order:
                    g=grad[j]=Q[j]@y
                    if fw:
                        if abs(g)==0:continue
                        w=-radius*g/abs(g)
                        direction=w-y[j]
                        if abs(direction)==0:continue
                        step=np.clip(-(g.conjugate()*direction).real/(a*abs(direction)**2),0,1)
                        assert step+1e-9>=min(1,abs(g)/(2*a*radius))
                        y[j]+=step*direction
                    else:
                        z=y[j]-g/a
                        y[j]=z/max(1,abs(z)/radius)
                s=y-x
                assert norm(grad-Q@x-T@s)<1e-11
                assert (np.vdot(x,Q@x)-np.vdot(y,Q@y)).real+1e-11>=a*norm(s)**2
                assert abs(2*np.vdot(y,K@s).real)<=(4*a+3)*norm(s)+1e-11
                sweeps+=1
print('disk sweeps',sweeps)

# Full multiplication operator on binary label functions in the Walsh basis.
# Blocks are indexed by (component, Walsh mask). Degree excludes self.
H=seed(n)
basis=np.array([[val(mask,x) for mask in range(1<<n)] for x in labels])/4
U=np.kron(np.eye(n),basis)
degree=np.array([(mask&~(1<<i)).bit_count() for i in range(n) for mask in range(1<<n)])
op=np.zeros((len(U),len(U)),complex)
for l,x in enumerate(labels):
    ids=np.arange(n)*len(labels)+l
    op[np.ix_(ids,ids)]=H*(np.greater.outer(x,x))
op=U.T@op@U
for A in (op,op.conj().T):
    assert norm(A*(abs(degree[:,None]-degree)>1))<1e-12
    for j in range(n-1):
        rise=A[np.ix_(degree>j,degree<=j)]
        assert 1e-8<norm(rise,2)<=1+1e-12
print('six nonzero degree-raising compressions bounded by one')

# Signed comparison, with ties retained only in the pinching term.
signed=np.zeros_like(op)
for l,x in enumerate(labels):
    ids=np.arange(n)*len(labels)+l
    diff=np.subtract.outer(x,x)
    F=H*np.sign(diff)
    assert np.allclose(2*H*(diff>0),F+H-H*(diff==0))
    signed[np.ix_(ids,ids)]=F
signed=U.T@signed@U
for A in (signed,signed.conj().T):
    assert norm(A*(abs(degree[:,None]-degree)>1))<1e-12
    for j in range(n-1):
        assert norm(A[np.ix_(degree>j,degree<=j)],2)<=1+1e-12
print('signed identity on 16 configurations and six raising bounds')

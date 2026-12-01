"""Finite periodic log-grid check of the typed two-gate ledger.

Uses samples of the rational Tate phase (one or two primes), a polynomial
local metric, an exponential global metric, a finite jet flag and a
polar-null reflected band. This is a discretized algebra regression, not a
convergence test of the manuscript's continuum operators.
"""
import cmath
import math

N=40
DT=0.16
T=[(j-N//2)*DT for j in range(N)]
FREQ=[2*math.pi*(j if j<N//2 else j-N)/(N*DT) for j in range(N)]
LANCZOS=(676.5203681218851,-1259.1392167224028,771.3234287776531,
    -176.6150291621406,12.507343278686905,-0.13857109526572012,
    9.984369578019572e-6,1.5056327351493116e-7)

def loggamma(z):
    # Only Re z=1/4 is needed; reflection gives Re(1-z)=3/4.
    if z.real<.5:
        return math.log(math.pi)-cmath.log(cmath.sin(math.pi*z))-loggamma(1-z)
    z-=1
    x=.99999999999980993+sum(c/(z+i) for i,c in enumerate(LANCZOS,1))
    t=z+7.5
    return .5*math.log(2*math.pi)+(z+.5)*cmath.log(t)-t+cmath.log(x)

def tate(nu,ps):
    z=.25+.5j*nu
    arch=cmath.exp(-1j*nu*math.log(math.pi)+2j*loggamma(z).imag)
    return arch*math.prod((1-p**complex(-.5,nu))/(1-p**complex(-.5,-nu)) for p in ps)

def mul(a,b):
    bt=list(zip(*b))
    return [[sum(x*y for x,y in zip(row,col)) for col in bt] for row in a]
def adj(a):
    return [[x.conjugate() for x in row] for row in zip(*a)]
def add(a,b,sign=1):
    return [[x+sign*y for x,y in zip(r,s)] for r,s in zip(a,b)]
def diag(v):
    return [[x if i==j else 0 for j in range(len(v))] for i,x in enumerate(v)]
def trace(a):
    return sum(a[i][i] for i in range(len(a)))
def maxabs(a):
    return max(abs(x) for row in a for x in row)
def matvec(a,v):
    return [sum(x*y for x,y in zip(row,v)) for row in a]
def inner(x,y,w):
    return sum(a.conjugate()*b*c for a,b,c in zip(x,y,w))
def projection(vectors,w):
    basis=[]
    for v in vectors:
        v=list(v)
        # Two passes to stabilize Gram-Schmidt in the chosen metric.
        for _ in range(2):
            for e in basis:
                c=inner(e,v,w)
                v=[x-c*y for x,y in zip(v,e)]
        norm=math.sqrt(max(0,inner(v,v,w).real))
        if norm>1e-10:
            basis.append([x/norm for x in v])
    return [[sum(e[i]*e[j].conjugate()*w[j] for e in basis)
             for j in range(N)] for i in range(N)]

def run(ps,b):
    eye=diag([1]*N)
    fft=[[cmath.exp(-2j*math.pi*i*j/N)/math.sqrt(N) for j in range(N)] for i in range(N)]
    phase=[tate(nu,ps) for nu in FREQ]
    assert max(abs(abs(q)-1) for q in phase)<1e-12
    U=mul(mul(adj(fft),diag(phase)),fft)
    assert maxabs(add(mul(adj(U),U),eye,-1))<1e-12
    # Compact discrete convolution, with both polar samples zero.
    # The three coefficients at lags 0,DT,2DT have generating polynomial
    # (1-e^{DT/2}z)(1-e^{-DT/2}z).
    coeff=[1,-2*math.cosh(DT/2),1]
    C=[[coeff[(i-j)%N] if (i-j)%N<3 else 0 for j in range(N)] for i in range(N)]
    rho=[min(1,max(0,(2.4-abs(t))/.35)) for t in T]
    refl=[min(1,max(0,(t+1.2)/.32)) for t in T]
    X=mul(mul(mul(mul(diag(rho),C),adj(U)),diag(refl)),U)
    E=diag([int(v>0) for v in rho])
    assert maxabs(add(mul(E,X),X,-1))<1e-14

    w=[(1+t*t)**1.5 for t in T]
    wh=[v*math.exp(2*b*abs(t)) for v,t in zip(w,T)]
    active=[j for j,t in enumerate(T) if t>=-1.2]
    first=active[0]
    ustar=adj(U)
    full=[list(col) for col in zip(*ustar)]
    band=[full[j] for j in active]
    polar=[math.exp(-(T[j]-T[first])/2) for j in active]
    null=[ [a-polar[i]*c for a,c in zip(full[j],full[first])]
           for i,j in enumerate(active) if j!=first ]
    Qfull=projection(band,w)
    Q=projection(null,w)
    # Finite flag of sampled critical-line Riesz rows, not the full quotient.
    sites=[14.134725141734693,-14.134725141734693]
    P=projection([[cmath.exp(-1j*g*t)/v for t,v in zip(T,wh)] for g in sites],wh)
    for Z in (Q,Qfull,P):
        assert maxabs(add(mul(Z,Z),Z,-1))<2e-12

    A=mul(E,X)
    local=trace(mul(mul(Q,A),Q))
    global_gated=trace(mul(mul(P,A),P))
    global_full=trace(mul(C,P))
    raw=trace(X)
    cross=trace(mul(A,add(Q,add(eye,P,-1),-1)))
    removal=trace(mul(add(C,A,-1),P))
    polar_delta=trace(mul(add(Qfull,Q,-1),A))
    polar_direct=trace(mul(mul(Qfull,A),Qfull))-local
    residual=abs(local+global_full-raw-cross-removal)
    assert residual<2e-11
    assert abs(local+global_gated-raw-cross)<2e-11
    assert abs(polar_direct-polar_delta)<2e-11
    # Concrete leakage example: B has zero right block by construction.
    r=matvec(P,[1]+[0]*(N-1))
    norm=math.sqrt(inner(r,r,wh).real)
    r=[x/norm for x in r]
    h=matvec(add(eye,P,-1),matvec(diag(rho),r))
    B=[[h[i]*r[j].conjugate()*wh[j] for j in range(N)] for i in range(N)]
    ungated=maxabs(mul(mul(P,B),P))
    gated=trace(mul(mul(mul(P,diag(rho)),B),P))
    assert ungated<2e-12 and abs(gated)>1e-6
    print(f"primes={ps} b={b} ledger_error={residual:.3e} polar_error={abs(polar_direct-polar_delta):.3e} cross={cross.real:+.7f}{cross.imag:+.7f}i")
    print(f"  zero quotient block={ungated:.3e}, spatial-gated trace={gated.real:+.7f}{gated.imag:+.7f}i")

if __name__=="__main__":
    for ps in ((2,),(2,3)):
        for b in (.2,.5):
            run(ps,b)

"""Check the scalar smoothed Perron identity (not an RH test).

A degree-11 cardinal spline, the law of 12 uniform variables on [0,1/12],
is used for this quadrature check. It is finitely smooth rather than the
C-infinity density in the theorem. All sums/integrals here are numerical.
"""
import cmath
import math

ORDER = 12
BERNOULLI = (1/6, -1/30, 1/42, -1/30, 5/66, -691/2730, 7/6, -3617/510)
COEFF = tuple(b/math.factorial(2*k) for k,b in enumerate(BERNOULLI,1))
ZETA_N = 320
LOGS = tuple(math.log(n) for n in range(1,ZETA_N))
LOGN = math.log(ZETA_N)

def primes(n):
    sieve = bytearray(b"\x01")*(n+1)
    sieve[:2] = b"\x00\x00"
    for p in range(2,math.isqrt(n)+1):
        if sieve[p]:
            sieve[p*p::p] = b"\x00"*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if sieve[p]]

def zeta(s):
    # Euler--Maclaurin on a fixed grid, with 8 Bernoulli terms.
    terms = [cmath.exp(-s*x) for x in LOGS]
    a = cmath.exp(-s*LOGN)
    ans = sum(terms) + ZETA_N*a/(s-1) + a/2
    rising = s
    for k,c in enumerate(COEFF,1):
        ans += c*rising*a / ZETA_N**(2*k-1)
        rising *= (s+2*k-1)*(s+2*k)
    return ans

def W(a):
    u = a/ORDER
    # removable value at zero, cancellation-safe near the origin
    if abs(u)<0.1:
        v = 1+0j
        term = 1+0j
        for j in range(1,16):
            term *= u/(j+1)
            v += term
    else:
        v = (cmath.exp(u)-1)/u
    return v**ORDER

def chi(x):
    if x<=0: return 1.0
    if x>=1: return 0.0
    def cdf(y):
        u=ORDER*y
        return math.fsum((-1)**j*math.comb(ORDER,j)*(u-j)**ORDER
                         for j in range(math.floor(u)+1))/math.factorial(ORDER)
    return 1-cdf(x) if x<=.5 else cdf(1-x)

def lq(q, ps):
    return zeta(q)*math.prod(1-cmath.exp(-q*math.log(p)) for p in ps)

def direct(M,q,ps):
    Q=math.prod(ps)
    d=math.prod(1-1/p for p in ps)
    terms=(chi(math.log(n/M))*cmath.exp(-q*math.log(n))
           for n in range(1,int(math.e*M)+1) if math.gcd(n,Q)==1)
    return sum(terms)-d*cmath.exp((1-q)*math.log(M))*W(1-q)/(1-q)-lq(q,ps)

def line(q,ps,delta,step,T):
    # quadrature at fixed q, shared over different M
    N=round(T/step)
    for j in range(-N,N+1):
        a=complex(-delta,j*step)
        weight=step/(2*math.pi)*(.5 if abs(j)==N else 1)
        yield a, weight*W(a)/a*lq(q+a,ps)

def estimates(Ms,q,Y,delta):
    ps=primes(Y)
    def integrate(step,T):
        accum=[0j]*len(Ms)
        logs=list(map(math.log,Ms))
        for a,f in line(q,ps,delta,step,T):
            for i,x in enumerate(logs):
                accum[i]+=f*cmath.exp(a*x)
        return accum
    coarse=integrate(.025,160)
    fine=integrate(.0125,200)
    for m,x,y in zip(Ms,coarse,fine):
        d=direct(m,q,ps)
        err=abs(d-y)
        change=abs(x-y)
        print(f"Y={Y:3} M={m:5} q={q} |direct|={abs(d):.7e} |line-direct|={err:.3e} refinement={change:.3e}")
        assert err<3e-7, (m,Y,d,y)
        assert change<3e-7

def growth():
    print("prime-product log bounds at sigma=1/2-2/log(Y)")
    for Y in (4096,16384,65536,262144,1048576):
        ps=primes(Y)
        g=math.log(Y)
        sig=.5-2/g
        bound=math.fsum(p**(-sig) for p in ps)
        old=math.fsum(math.log1p(p) for p in ps)
        scale=math.sqrt(Y)/g
        print(f"Y={Y:8} primes={len(ps):6} old_log={old:12.2f} new_log_bound={bound:10.3f} ratio={bound/scale:.4f}")
    # These are just observed finite Euler envelopes, not uniform constants.

if __name__=="__main__":
    estimates((128,512,2048),complex(.45,2.1),13,.13)
    estimates((256,1024,4096),complex(.50,14.134725141734693),31,.13)
    growth()

"""Sharp coprime completion: finite endpoint identity and PNT-density calibration.

Only the Python standard library is required. The prime-density integral checks
the coefficient in the asymptotic. It is distinct from a finite sum over primes.
"""

import cmath
import math

GAMMA = 14.134725141734693
ORDER = 3
SUPPORT = 0.19


def gauss_legendre(size, lo, hi):
    """Gauss-Legendre nodes and weights for an interval."""
    result = []
    for index in range(1, size // 2 + 1):
        node = math.cos(math.pi * (index - 0.25) / (size + 0.5))
        for _ in range(20):
            previous, current = 1.0, node
            for degree in range(2, size + 1):
                previous, current = current, (
                    (2 * degree - 1) * node * current - (degree - 1) * previous
                ) / degree
            derivative = size * (node * current - previous) / (node * node - 1)
            update = current / derivative
            node -= update
            if abs(update) < 2e-16:
                break
        weight = (hi - lo) / ((1 - node * node) * derivative * derivative)
        for sign in (-1, 1):
            result.append(((lo + hi + sign * (hi - lo) * node) / 2, weight))
    return result


def primitive(v):
    d = 1 - (v / SUPPORT) ** 2
    return math.exp(-1 / d) if d > 0 else 0.0


def kernel(v):
    d = 1 - (v / SUPPORT) ** 2
    return primitive(v) * (0.5 - 2 * v / (SUPPORT**2 * d**2)) if d > 0 else 0.0


def edge(u):
    """A fixed smooth step whose transition has log width 1."""
    if u <= 0:
        return 0.0
    if u >= 1:
        return 1.0
    a = math.exp(-1 / u)
    b = math.exp(-1 / (1 - u))
    return a / (a + b)


def samples(size, cuts):
    return [pair for lo, hi in zip(cuts, cuts[1:]) for pair in gauss_legendre(size, lo, hi)]


def endpoint_check(y, ceiling, aperture):
    primes = [p for p in range(2, y + 1) if all(p % q for q in range(2, math.isqrt(p) + 1))]
    density = math.prod(1 - 1/p for p in primes)
    rough = [n for n in range(2, math.floor(ceiling) + 1) if all(n % p for p in primes)]
    if ceiling == int(ceiling):
        assert rough[-1] == ceiling  # This test has an admissible integer exactly at the endpoint.
    assert min(math.log(rough[0]), math.log(ceiling)) > aperture + SUPPORT
    assert aperture > 1

    def row(p):
        return cmath.exp(-1j * GAMMA * p - abs(p)) * math.hypot(1, p) ** -ORDER

    # Direct integration of the sharp sum and its single continuum return.
    v_direct = gauss_legendre(56, -SUPPORT, SUPPORT)
    kernel_weights = [(v, w * kernel(v)) for v, w in v_direct]
    primitive_weights = [(v, w * primitive(v)) for v, w in v_direct]
    t_cuts = sorted({-aperture, 1-aperture, -SUPPORT, SUPPORT, aperture-1, aperture})
    direct_one = direct_rough = direct_return = 0j
    for t, wt in samples(36, t_cuts):
        mask = edge(t+aperture) * edge(aperture-t)
        observe = wt * mask * cmath.exp(1j*GAMMA*t)
        # Split at the cusp of r(t-v) for the singleton.
        cuts = [-SUPPORT, t, SUPPORT] if abs(t) < SUPPORT else [-SUPPORT, SUPPORT]
        direct_one += observe * sum(w * kernel(v) * row(t-v) for v, w in samples(56, cuts))
        for n in rough:
            ell = math.log(n)
            direct_rough += observe * n**-0.5 * sum(w*row(t+ell-v) for v, w in kernel_weights)
        direct_return += observe * density * math.sqrt(ceiling) * sum(
            w * row(t+math.log(ceiling)-v) for v, w in primitive_weights
        )

    # Reverse the order of integration for n=1; set y=t-v in the row.
    edge_one = 0j
    v_alternate = gauss_legendre(72, -SUPPORT, SUPPORT)
    for v, w in v_alternate:
        cuts = sorted({-aperture-v, 1-aperture-v, 0, aperture-1-v, aperture-v})
        inner = sum(wt * math.exp(-abs(t)) * math.hypot(1, t) ** -ORDER *
                    edge(t+v+aperture) * edge(aperture-t-v) for t, wt in samples(48, cuts))
        edge_one += w * kernel(v) * cmath.exp(1j*GAMMA*v) * inner

    # Extract n powers and recenter the non-singleton terms at x=t+T.
    x_edge = [(x, w * math.exp(-x) * edge(x) * edge(2*aperture-x))
              for x, w in samples(48, [0, 1, 2*aperture-1, 2*aperture])]
    def shifted_moment(n, test):
        ell = math.log(n)
        v_edge = [(v, w * test(v) * cmath.exp((1+1j*GAMMA)*v)) for v, w in v_alternate]
        return sum(wx * wv * math.hypot(1, ell-aperture+x-v) ** -ORDER
                   for x, wx in x_edge for v, wv in v_edge)

    edge_rough = math.exp(aperture) * sum(
        n ** complex(-1.5, -GAMMA) * shifted_moment(n, kernel) for n in rough)
    edge_return = (math.exp(aperture) * density * ceiling ** complex(-0.5, -GAMMA)
                   * shifted_moment(ceiling, primitive))
    direct = direct_one + direct_rough - direct_return
    recentered = edge_one + edge_rough - edge_return
    def relative(a, b):
        return abs(a-b) / max(abs(a), abs(b))
    errors = [relative(a, b) for a, b in [(direct_one, edge_one), (direct_rough, edge_rough),
              (direct_return, edge_return), (direct, recentered)]]
    assert max(errors) < 3e-8, errors
    print(f"Y={y} M={ceiling} T={aperture:g} rough_terms={len(rough)} "
          f"full_abs={abs(direct-recentered):.3e} full_rel={errors[-1]:.3e} "
          f"singleton_rel={errors[0]:.3e} rough_rel={errors[1]:.3e} return_rel={errors[2]:.3e}")


def density_check(h):
    # For a=1/2+i gamma, the normalized prime-density integral is
    # a * integral_0^infinity exp(-v)/(a+v/h) dv by the Laplace representation
    # of 1/(1+u/h). This expression avoids a rapidly oscillating quadrature.
    a = 0.5 + 1j * GAMMA
    integral = sum(w * math.exp(-v) * a / (a+v/h)
                   for v, w in samples(32, [0, 4, 16, 48]))
    # The exact full integral has a k-term remainder <= k!/(h*abs(a))**k
    # after a finite geometric expansion. The omitted v>48 tail is <= exp(-48).
    k = 4
    expansion = sum((-1)**j * math.factorial(j) / (h*a)**j for j in range(k))
    bound = math.factorial(k) / (h*abs(a))**k
    err = abs(integral - expansion)
    assert err <= bound + math.exp(-48) + 5e-14
    print(f"logY={h} normalized_density={integral.real:.10f}{integral.imag:+.10f}i "
          f"expansion_error={err:.3e} analytic_bound={bound:.3e}")


if __name__ == "__main__":
    # Test a rough composite exactly at integer M and an independent nonintegral M.
    # These small test apertures deliberately keep all rough inputs in the row's positive tail.
    endpoint_check(13, 323, 1.2)
    endpoint_check(31, 1433.5, 1.55)
    for log_y in (8, 32, 128, 512):
        density_check(log_y)

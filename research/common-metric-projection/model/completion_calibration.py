"""Exact finite sums for the rational one-prime source completion."""
from fractions import Fraction
from functools import lru_cache
from math import sqrt

PRIME = 2
COLLAR = Fraction(5, 4)


def shape(y):
    return 4 * (y - 1) * (2 - y)


def bump(y):
    return shape(y) ** 5 if 1 < y < 2 else 0


@lru_cache(maxsize=32000)
def source(y):
    if 1 < y < 2:
        return 5 * shape(y) ** 4 * (12 - 8 * y)
    return 0


def source_derivative(y):
    if 1 < y < 2:
        return 20 * shape(y) ** 3 * (12 - 8 * y) ** 2 - 40 * shape(y) ** 4
    return 0


def local_source(y):
    return 2 * (source(y) - PRIME * source(PRIME * y))


def local_primitive(y):
    return 2 * (bump(y) - bump(PRIME * y))


def global_source(y):
    return 2 * (source(y) - (1 + PRIME) * source(PRIME * y) + PRIME * source(PRIME**2 * y))


def exact_masses(v, m):
    x = v / m
    native = sum(local_source(n * x) for n in range(1, m + 1) if n % PRIME)
    oracle = sum(global_source(n * x) for n in range(1, int(2 / x) + 1))
    # Independent cross-check of ordinary integer global source against complete coprime sum.
    full_coprime = sum(local_source(n * x) for n in range(1, int(2 / x) + 1) if n % PRIME)
    assert oracle == full_coprime
    wall = (1 - Fraction(1, PRIME)) * local_primitive(v) / x
    return native - oracle, native - wall - oracle


def main():
    v = COLLAR
    predicted_wall = float((1 - Fraction(1, PRIME)) * local_primitive(v)) / sqrt(float(v))
    df = 2 * (source_derivative(v) - PRIME**2 * source_derivative(PRIME * v))
    predicted_residual = -(PRIME - 1) * float(v) ** 1.5 * float(df) / 12
    print("M      raw/sqrt(M)    corrected error      corrected*M^(3/2)")
    errors = []
    for m in (16, 32, 64, 128, 256, 512, 1024):
        raw, residual = exact_masses(v, m)
        scaled_raw = sqrt(float(v)) * float(raw) / m
        corrected = sqrt(float(v / m)) * float(residual)
        print(f"{m:<5}  {scaled_raw: .9f}   {corrected: .9e}   {corrected*m**1.5: .9f}")
        errors.append(abs(corrected))
    assert all(a > b for a, b in zip(errors, errors[1:]))
    assert abs(scaled_raw - predicted_wall) < 1e-5
    assert abs(corrected * m**1.5 - predicted_residual) < 2e-4
    print(f"predicted limits: {predicted_wall:.9f}, {predicted_residual:.9f}")
    # Centered wall changes sign: below y=1 only the reflected primitive survives.
    negative_wall = (1 - Fraction(1, PRIME)) * local_primitive(Fraction(3, 4))
    positive_wall = (1 - Fraction(1, PRIME)) * local_primitive(v)
    assert negative_wall < 0 < positive_wall
    print("full coprime sum = independent global oracle at all 7 stages (exact rationals)")


    print("odd M   continuum error*sqrt(M)    phase-adjusted error")
    predicted_endpoint = sqrt(float(v)) * float(local_source(v)) / PRIME
    for m in (127, 255, 511, 1023):
        _, residual = exact_masses(v, m)
        endpoint = Fraction(m % PRIME, PRIME) * local_source(v)
        scaled_continuum = sqrt(float(v)) * float(residual)
        adjusted = sqrt(float(v / m)) * float(residual - endpoint)
        print(f"{m:<7} {scaled_continuum: .9f}                 {adjusted: .9e}")
    assert abs(scaled_continuum - predicted_endpoint) < 0.03
    assert abs(adjusted) < abs(sqrt(float(v / m)) * float(residual)) / 25
    print(f"predicted continuum endpoint coefficient: {predicted_endpoint:.9f}")



def check_signed_peano():
    from math import gcd

    left, right = Fraction(3, 2), Fraction(35, 2)
    # B=[(x-left)(right-x)]^3 on its support, with f=B'. Then integral(f)=0.
    def parts(x):
        return (x - left) * (right - x), right + left - 2 * x

    def primitive(x):
        return parts(x)[0] ** 3 if left <= x <= right else 0

    def profile(x):
        shape, slope = parts(x)
        return 3 * shape**2 * slope if left <= x <= right else 0

    def second_from_inside(x):
        shape, slope = parts(x)
        return 6 * slope**3 - 36 * shape * slope

    def boole_integral(fun, lo, hi):
        # Exact on degree <=5; on every cell k_Q is quadratic and f'' cubic.
        weights = (7, 32, 12, 32, 7)
        return (hi - lo) * sum(weight * fun(lo + (hi - lo) * i / 4)
                               for i, weight in enumerate(weights)) / 90

    divisors = {2: ((1, 1), (2, -1)), 6: ((1, 1), (2, -1), (3, -1), (6, 1))}
    for q, signed_divisors in divisors.items():
        def kernel(x):
            total = Fraction(0)
            for d, sign in signed_divisors:
                residue = (x / d) % 1
                total += sign * d * residue * (1 - residue) / 2
            return total

        density = sum(Fraction(sign, d) for d, sign in signed_divisors)
        mean = sum(boole_integral(kernel, Fraction(n), Fraction(n + 1))
                   for n in range(q)) / q
        assert mean == sum(Fraction(sign * d, 12) for d, sign in signed_divisors)
        ceilings = (2, 4, 8) if q == 2 else (6, 12)
        for m in ceilings:
            # Direct signed discrepancy uses the full tail and the exact compact primitive.
            reference = sum(profile(Fraction(n)) for n in range(m + 1, int(right) + 1)
                            if gcd(n, q) == 1) + density * primitive(Fraction(m))
            integral = sum(boole_integral(lambda x: kernel(x) * second_from_inside(x),
                                          Fraction(n), min(Fraction(n + 1), right))
                           for n in range(m, int(right) + 1))
            assert reference != 0 and reference == integral
            print(f"Peano Q={q} M={m}: signed tail = kernel integral = {reference}; mean={mean}")


if __name__ == "__main__":
    main()
    check_signed_peano()

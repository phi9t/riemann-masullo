"""Check the sharp endpoint identity, including its finite part at q=1.

Run python sharp_endpoint_check.py. Add --grid for the NumPy and mpmath finite
Schatten check for the rational Tate phase.
"""
import argparse
import math


EULER_GAMMA = 0.5772156649015328606
# B_(2j)/(2j)! for the first five Euler--Maclaurin corrections.
EM = (1 / 12, -1 / 720, 1 / 30240, -1 / 1209600, 1 / 47900160)


def hurwitz(q, start, stop):
    """Euler--Maclaurin continuation of the tail starting at an integer."""
    cutoff = max(stop, start)
    partial = sum(n ** (-q) for n in range(start, cutoff))
    tail = cutoff ** (1 - q) / (q - 1) + cutoff ** (-q) / 2
    rising = q
    for j, coeff in enumerate(EM, 1):
        tail += coeff * rising * cutoff ** (-q - (2 * j - 1))
        rising *= (q + 2 * j - 1) * (q + 2 * j)
    return partial + tail


def signed_divisors(primes):
    terms = [(1, 1)]
    for p in primes:
        terms += [(d * p, -sign) for d, sign in terms]
    return terms


def direct_error(M, q, primes):
    Q = math.prod(primes)
    finite = sum(n ** (-q) for n in range(1, math.floor(M) + 1)
                 if math.gcd(n, Q) == 1)
    density = math.prod(1 - 1 / p for p in primes)
    if q == 1:
        derivative = density * sum(math.log(p) / (p - 1) for p in primes)
        return finite - density * (math.log(M) + EULER_GAMMA) - derivative
    partial_euler = math.prod(1 - p ** (-q) for p in primes)
    return finite - density * M ** (1 - q) / (1 - q) - partial_euler * hurwitz(q, 1, 80)


def divisor_error(M, q, primes):
    total = 0j
    for d, sign in signed_divisors(primes):
        x = M / d
        n = math.floor(x)
        if q == 1:
            remainder = sum(1 / j for j in range(1, n + 1)) - math.log(x) - EULER_GAMMA
        else:
            remainder = x ** (1 - q) / (q - 1) - hurwitz(q, n + 1, 128)
        total += sign * d ** (-q) * remainder
    return total


def scalar_checks():
    residuals = []
    polar_residuals = []
    limit_residuals = []
    for primes in ((), (2,), (2, 3, 5, 11)):
        for M in (0.75, 1, 10.5, 11, 36, 64.25):
            for q in (0.4 - 6j, 0.5 + 14.1347251417347j, 0.7 + 0.4j, 1):
                error = abs(direct_error(M, q, primes) - divisor_error(M, q, primes))
                residuals.append(error)
                if q == 1:
                    polar_residuals.append(error)
            # Symmetric difference, Richardson-extrapolated to remove the h² term.
            def symmetric(h):
                return (direct_error(M, 1 + h, primes) + direct_error(M, 1 - h, primes)) / 2
            limit = (4 * symmetric(0.0005) - symmetric(0.001)) / 3
            limit_residuals.append(abs(limit - direct_error(M, 1, primes)))
    assert max(residuals) < 2e-11
    assert max(limit_residuals) < 2e-9
    print(f'{len(residuals)} sharp identities, max difference {max(residuals):.3e}')
    print(f'{len(polar_residuals)} exact polar finite parts, max difference {max(polar_residuals):.3e}')
    print(f'{len(limit_residuals)} two-sided polar limits, max difference {max(limit_residuals):.3e}')


def grid_checks():
    import numpy as np
    from mpmath import loggamma

    def tate(nu, primes):
        arch = np.exp(1j * (2 * float(loggamma(0.25 + 0.5j * nu).imag) - nu * math.log(math.pi)))
        return arch * math.prod((1 - p ** (-0.5 + 1j * nu)) /
                                (1 - p ** (-0.5 - 1j * nu)) for p in primes)

    n = 32
    dx = 0.375
    dxi = 2 * math.pi / (n * dx)
    x = (np.arange(n) - n // 2) * dx
    xi = 2 * math.pi * np.fft.fftfreq(n, d=dx)
    ft = np.exp(-1j * xi[:, None] * x[None, :]) / math.sqrt(n)
    rho = np.clip((2.1 - abs(x)) / 0.31, 0, 1)
    gamma = np.clip((x + 1.2) / 0.27, 0, 1)
    # The compact primitive in time is the six-fold convolution of unit boxes.
    K = (0.5 + 1j * xi) * np.sinc(xi / (2 * math.pi)) ** 6

    def local_l2_sum(coordinates, values, step):
        cells = np.floor(coordinates).astype(int)
        return sum(math.sqrt(step) * np.linalg.norm(values[cells == j]) for j in set(cells))

    for primes, M in (((2,), 16), ((2, 3, 5), 16.5), ((2, 3, 5, 11), 37)):
        Q = math.prod(primes)
        density = math.prod(1 - 1 / p for p in primes)
        phase = np.array([tate(t, primes) for t in xi])
        U = ft.conj().T @ np.diag(phase) @ ft
        gate = U.conj().T @ np.diag(gamma) @ U
        # Build the finite operator from individual translations, separately
        # from the direct construction of the limiting Fourier multiplier.
        def fourier_multiplier(symbol):
            return ft.conj().T @ np.diag(symbol) @ ft
        finite = sum(n0 ** -0.5 * fourier_multiplier(n0 ** (1j * xi) * K)
                     for n0 in range(1, math.floor(M) + 1) if math.gcd(n0, Q) == 1)
        finite -= density * M ** 0.5 * fourier_multiplier(M ** (1j * xi) * K / (0.5 + 1j * xi))
        def partial_zeta(t):
            return hurwitz(0.5 - 1j*t, 1, 80) * math.prod(
                1 - p ** (-0.5 + 1j*t) for p in primes)
        flat_limit = np.array([partial_zeta(t) for t in xi])
        reflected_limit = np.array([partial_zeta(-t) for t in xi])
        reflection_error = np.max(np.abs(flat_limit * np.conj(phase) - reflected_limit))
        limiting = fourier_multiplier(K * flat_limit)
        difference = np.diag(rho) @ (finite - limiting) @ gate
        symbol = np.array([k * divisor_error(M, 0.5 - 1j*t, primes) for k, t in zip(K, xi)])
        predicted = np.diag(rho) @ fourier_multiplier(symbol) @ gate
        residual = np.linalg.norm(difference - predicted, ord='nuc')
        nuclear = np.linalg.norm(difference, ord='nuc')
        envelope = (math.e / math.sqrt(2 * math.pi) * local_l2_sum(x, rho, dx)
                    * local_l2_sum(xi, symbol, dxi))
        assert residual < 1e-10 and nuclear <= envelope + 1e-10 and reflection_error < 1e-10
        print(f'Q={Q} M={M:g} Schatten residual={residual:.3e}, '
              f'trace norm={nuclear:.6g}, cell bound={envelope:.6g}, '
              f'Tate reflection difference={reflection_error:.3e}')


if __name__ == '__main__':
    args = argparse.ArgumentParser()
    args.add_argument('--grid', action='store_true', help='also run the finite NumPy grid')
    options = args.parse_args()
    scalar_checks()
    if options.grid:
        grid_checks()

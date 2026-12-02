# /// script
# requires-python = ">=3.11"
# dependencies = ["numpy==2.5.5", "scipy==1.18.1", "mpmath==1.4.1"]
# ///
"""Run with uv run check_resolution.py. Numerical diagnostics for SourceResolution.md."""

from math import ceil, exp, factorial, log, sqrt

import mpmath
import numpy as np
from scipy.integrate import cumulative_simpson, quad, simpson
from scipy.interpolate import CubicSpline
from scipy.special import expit, loggamma, roots_legendre


def quadrature(fun, lo, hi, rule):
    nodes, weights = rule
    half = (hi - lo) / 2
    return half * np.dot(weights, fun((lo + hi) / 2 + half * nodes))


def step(x):
    """Smooth decreasing step; also return its first derivative."""
    x = np.asarray(x)
    y = np.clip(x, 1e-10, 1 - 1e-10)
    a = 1 / y - 1 / (1 - y)
    value = expit(a)
    derivative = -value * expit(-a) * (1 / y**2 + 1 / (1 - y)**2)
    return np.where(x <= 0, 1, np.where(x >= 1, 0, value)), np.where(
        (x > 0) & (x < 1), derivative, 0
    )


def check_theta(gamma, derivative, sample_step, order):
    """Compare an additive finite-source periodization with the boundary error formula."""
    width = 0.4
    log_two = log(2)
    coefficients = (1, -2, 1.25, -0.25)
    centers = [i * log_two for i in range(len(coefficients))]
    seed_end = centers[-1] + width
    radius = 5.0
    end = radius - seed_end
    layer = 1.1
    rule = roots_legendre(order)

    def bump(t):
        t = np.asarray(t)
        v = 1 - (t / width) ** 2
        out = np.exp(-1 / np.maximum(v, 1e-12) - 1j * gamma * t)
        return np.where(v > 0, out, 0)

    def seed(t):
        return sum(c * bump(t - center) for c, center in zip(coefficients, centers))

    def theta(t):
        ns = np.arange(1, int(np.floor(exp(seed_end - t))) + 1, 2)
        return 2 * exp(t / 2) * seed(t + np.log(ns)).sum()

    # On this finite interval sum integers directly. Above seed_end the sum is empty.
    grid_start = -6.0
    grid = np.linspace(grid_start, seed_end, ceil((seed_end - grid_start) / sample_step) + 1)
    values = np.array([theta(t) for t in grid]) * np.exp(1j * gamma * grid)
    moment = simpson(values, x=grid)
    polar = max(abs(simpson(values * np.exp((pole - 1j * gamma) * grid), x=grid))
                for pole in (-0.5, 0.5))
    first = simpson(grid * values, x=grid)
    rho = 0.5 + 1j * gamma
    seed_factor = (1 - 2**rho) * (1 - 2 ** (rho - 1))**2 * quadrature(
        lambda t: np.exp(rho * t) * bump(t), -width, width, rule
    )
    derivative_error = abs(first - 2 * derivative * (1 - 2 ** (-rho)) * seed_factor)

    def primitive(y):
        return cumulative_simpson(y, x=grid, initial=0)

    anti = primitive(values.real) + 1j * primitive(values.imag)
    tilted_f = CubicSpline(grid, anti - anti[-1])

    def divided(t):
        t = np.asarray(t)
        assert np.min(t) >= grid[0]
        return np.where(t < seed_end, np.exp(-1j * gamma * t) * tilted_f(t), 0)

    def trial_source(lx):
        # Integrate each additive source at its own dilated log coordinate.
        breaks = sorted({0.0, end - layer, end} | {
            u for center in centers for sign in (-1, 1)
            if 0 < (u := lx - center + sign * width) < end
        })
        def integrand(u):
            taper, _ = step((u - end + layer) / layer)
            return np.exp(-(0.5 + 1j * gamma) * u) * taper * seed(lx - u)
        return sum(quadrature(integrand, lo, hi, rule) for lo, hi in zip(breaks, breaks[1:]))

    largest = 0.0
    amplitude = 0.0
    for t in (-0.2, 0.34, 1.1, 2.2, 3.6, 4.3, 4.9):
        actual = 2 * exp(t / 2) * sum(
            trial_source(t + log(n)) for n in range(1, int(exp(radius - t)) + 1, 2)
        )

        def error_integrand(u):
            _, slope = step((u - end + layer) / layer)
            return np.exp(-1j * gamma * u) * (slope / layer) * divided(t - u)

        error = quadrature(error_integrand, end - layer, end, rule)
        largest = max(largest, abs(actual - divided(t) - error))
        amplitude = max(amplitude, abs(actual), abs(divided(t)), abs(error))
    return abs(moment), polar, derivative_error, largest, amplitude


def check_boundary_layer():
    # Scale t=R-x/d in the last half of the dual-row integral. The quotient
    # by B tends to Gamma(2m-1)/2^(2m-1), independently of s.
    for m in (1, 2, 3):
        s = 3
        target = factorial(2 * m - 2) / 2 ** (2 * m - 1)
        ratios = []
        for log_r in (32, 128, 512):
            a = ((s - 1) * log_r + (2 * m - 1) * log(log_r)) / 2
            inv_r = exp(-log_r)

            def density(x):
                factor = (inv_r**2 + (1 - x / a)**2) ** (-s / 2)
                return exp(-2 * x) * x ** (2 * m - 2) * factor

            integral = quad(density, 0, a / 2, epsabs=1e-12, epsrel=1e-12)[0]
            ratios.append(integral / target)
        assert 1 < ratios[-1] < ratios[1] < ratios[0]
        assert ratios[-1] < 1.025
        print(f"m={m} endpoint norm ratios at log R=32,128,512: "
              + " ".join(f"{x:.6f}" for x in ratios))


def check_gates(gamma, length):
    """Periodic-grid check of the actual Tate multiplier on a compact smooth probe."""
    points = int(length * 2048)
    delta = length / points
    t = np.fft.fftfreq(points) * length
    xi = 2 * np.pi * np.fft.fftfreq(points, d=delta)
    center, width = 0.17, 0.13
    shape = 1 - ((t - center) / width)**2
    bump = np.exp(-1 / np.maximum(shape, 1e-12) - 1j * gamma * t)
    bump[shape <= 0] = 0
    probe = np.fft.fft((-xi**2 - 0.25) * np.fft.ifft(bump))
    probe[shape <= 0] = 0
    probe /= delta * np.sum(np.exp(1j * gamma * t) * probe)
    multiplier = length * np.fft.ifft(probe)
    unfaded = np.fft.fft(multiplier * np.fft.ifft(probe))
    phase = np.exp(2j * loggamma(0.25 + 0.5j * xi).imag - 1j * xi * log(np.pi))

    errors = []
    for prime, aperture in ((2, 12), (3, 30), (5, 64)):
        factor = 1 - np.exp(1j * xi * log(prime)) / sqrt(prime)
        phase *= factor / factor.conj()
        reflected = np.fft.fft(phase.conj() * np.fft.ifft(probe))
        masked = reflected * (t >= -aperture / 2)
        returned = np.fft.fft(multiplier * phase * np.fft.ifft(masked))
        returned *= abs(t) <= aperture
        error = sqrt(delta * np.sum(abs(returned - unfaded)**2 * (1 + t*t)**1.5))
        errors.append(error)
    print(f"Tate gates, period={length:g}, s=3, T=12,30,64: "
          + " ".join(f"{x:.3e}" for x in errors))
    assert errors[0] > 100 * max(errors[1:])
    assert errors[-1] < 1e-5
    return errors


def main():
    mpmath.mp.dps = 30
    rho = mpmath.zetazero(1)
    derivative = complex(mpmath.zeta(rho, derivative=1))
    assert abs(derivative) > 0.1
    for h, order in ((0.002, 64), (0.001, 104)):
        moment, polar, jet, error, amplitude = check_theta(float(rho.imag), derivative, h, order)
        print(f"h={h:g} quadrature={order} zero moment={moment:.3e} "
              f"polar moments={polar:.3e} first jet discrepancy={jet:.3e} source identity error={error:.3e} "
              f"signal={amplitude:.3e}")
        assert moment < 1e-6 and jet < 1e-6 and polar < 1e-6
        assert error < 1e-6 and amplitude > 0.01
    check_boundary_layer()
    short = check_gates(float(rho.imag), 192)
    long = check_gates(float(rho.imag), 256)
    assert max(abs(a - b) for a, b in zip(short, long)) < 1e-6


if __name__ == "__main__":
    main()

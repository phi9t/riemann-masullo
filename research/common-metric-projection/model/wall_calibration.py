"""Width integral for the half-line one-moment model, using only the standard library."""
import math

S, P, W, WIDTH = 3, 0.25, 0.5, 0.2
RADII = (128, 512, 2048, 8192, 32768)
# Positive Gauss-Legendre nodes and weights on [-1,1], degree 15.
GAUSS = ((0.1834346424956498, 0.3626837833783620),
         (0.5255324099163290, 0.3137066458778873),
         (0.7966664774136267, 0.2223810344533745),
         (0.9602898564975363, 0.1012285362903763))


def panels(end, centers, step):
    cuts = {0.0, end}
    for center in centers:
        cuts.add(center)
        delta = step
        while delta < 2 * end:
            cuts.update(x for x in (center - delta, center + delta) if 0 < x < end)
            delta *= 2
    return sorted(cuts)


def quadrature(cuts, refinement):
    for lo, hi in zip(cuts, cuts[1:]):
        half = (hi - lo) / (2 * refinement)
        for k in range(refinement):
            center = lo + (2 * k + 1) * half
            for node, weight in GAUSS:
                for sign in (-1, 1):
                    yield center + sign * half * node, half * weight


def moment(end, refinement):
    rate = 2 * (W - P)
    return math.fsum(weight * math.exp(-rate * t) * (1 + t * t) ** (-S / 2)
                     for t, weight in quadrature(panels(end, [0.0], 1), refinement))


def wall_integral(radius, log_epsilon, refinement):
    # Omitted norm and moment tails are quantified in README.md.
    norm_squared = moment(160.0, refinement)
    moment_squared = moment(min(radius, 160.0), refinement) ** 2 / norm_squared
    source_grid = [(radius - t, weight * (1 + t * t) ** (-S / 2))
                   for t, weight in quadrature(panels(radius, [0.0, radius], 1), refinement)]
    def defect(d):
        scaled_gram = math.fsum(weight * math.exp(-2 * d * lag) for lag, weight in source_grid)
        log_odds = math.log(moment_squared / scaled_gram) - 2 * d * radius - log_epsilon
        if log_odds >= 0:
            return 1 / (1 + math.exp(-log_odds))
        odds = math.exp(log_odds)
        return odds / (1 + odds)

    center = min(WIDTH, ((S - 1) * math.log(radius) - log_epsilon) / (2 * radius))
    width_grid = quadrature(panels(WIDTH, [center], 1 / radius), refinement)
    return math.fsum(weight * defect(d) for d, weight in width_grid)


def main():
    print("R       eps=R^-1      eps=exp(-R/10)   polynomial/leading")
    largest_difference = 0.0
    polynomial = []
    exponential = []
    for radius in RADII:
        row = []
        for leps in (-math.log(radius), -radius / 10):
            coarse = wall_integral(radius, leps, 1)
            fine = wall_integral(radius, leps, 2)
            largest_difference = max(largest_difference, abs(coarse - fine))
            row.append(fine)
        polynomial.append(row[0])
        exponential.append(row[1])
        leading = S * math.log(radius) / (2 * radius)
        print(f"{radius:<7d} {row[0]:.8f}    {row[1]:.8f}         {row[0]/leading:.5f}")
    print(f"largest absolute difference after quadrature refinement: {largest_difference:.3e}")
    assert largest_difference < 1e-8
    assert all(a > b for a, b in zip(polynomial, polynomial[1:]))
    assert all(a > b > 0.05 for a, b in zip(exponential, exponential[1:]))
    assert abs(exponential[-1] - 0.05) < 5e-4


if __name__ == "__main__":
    main()

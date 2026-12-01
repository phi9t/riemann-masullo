"""Check a complex good-prime relative trace from the bilateral shift coefficients."""
import math


def check(alpha, prime):
    """Sum the physical fiber entries V P V* - P, pairing an oriented test."""
    a2 = abs(alpha) ** 2
    u = math.log(prime)

    def coefficient(lag):
        if lag == -1:
            return -alpha.conjugate()
        if lag < -1:
            return 0j
        return (1 - a2) * alpha**lag

    def difference(i, j):
        start_tail = max(0, i, j)
        finite = sum(coefficient(h-i) * coefficient(h-j).conjugate()
                     for h in range(start_tail))
        tail = (coefficient(start_tail-i)
                * coefficient(start_tail-j).conjugate() / (1 - a2))
        return finite + tail - int(i == j and i >= 0)

    for lag in range(-4, 5):
        total = sum(difference(j, j + lag) for j in range(-80, 7))
        exact = alpha**lag if lag > 0 else alpha.conjugate()**(-lag) if lag < 0 else 0
        assert abs(total-exact) < 1e-12, (alpha, lag, total, exact)
    print(f"p={prime} positive one-sided sample {u*alpha}, 9 signed diagonals checked")


if __name__ == "__main__":
    check(1j / math.sqrt(2), 2)
    check(-1j / math.sqrt(2), 2)
    check((-0.5 + 0.5j * math.sqrt(3)) / math.sqrt(7), 7)

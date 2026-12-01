"""Check the orientation and normalization of the single rational resolvent sample."""

import mpmath as mp


def xi(s):
    return s * (s - 1) * mp.pi**(-s / 2) * mp.gamma(s / 2) * mp.zeta(s) / 2


def xi_log_derivative(s):
    return (1 / s + 1 / (s - 1) - mp.log(mp.pi) / 2 + mp.digamma(s / 2) / 2
            + mp.diff(mp.zeta, s) / mp.zeta(s))


def line_pair(height):
    squared = height**2
    return 4 * (squared - 8) / ((squared + 4) * (squared + 16))


def main():
    mp.mp.dps = 55
    lower, upper = mp.mpf('2.5'), mp.mpf('4.5')
    scalar = xi_log_derivative(upper) - xi_log_derivative(lower)
    independent = mp.diff(xi, upper) / xi(upper) - mp.diff(xi, lower) / xi(lower)
    assert abs(scalar - independent) < mp.mpf('1e-50')
    partial = mp.mpf(0)
    for index in range(1, 11):
        height = mp.im(mp.zetazero(index))
        direct = -2 * mp.re(1 / (2 - 1j * height) - 1 / (4 - 1j * height))
        paired = line_pair(height)
        assert paired > 0 and abs(direct - paired) < mp.mpf('1e-50')
        partial += paired
    assert 0 < partial < scalar
    print('Full rational scalar:', mp.nstr(scalar, 36))
    print('First ten positive-ordinate pairs, counted once:', mp.nstr(partial, 25))
    print('Finite remainder including unmeasured line pairs:', mp.nstr(scalar - partial, 25))


if __name__ == '__main__':
    main()

"""Recompute the four worked examples from the E2/03 lesson update."""
from math import asinh, exp, hypot
from statistics import covariance, mean, variance
import unittest


class WorkedExamples(unittest.TestCase):
    def test_paired_camera_errors(self):
        x, y = zip((4, 0), (2, -2), (4, -1), (2, -1))
        self.assertEqual((mean(x), mean(y)), (3, -1))
        self.assertAlmostEqual(variance(x), 4 / 3)
        self.assertAlmostEqual(variance(y), 2 / 3)
        self.assertAlmostEqual(covariance(x, y), 2 / 3)
        self.assertAlmostEqual(variance([a + b for a, b in zip(x, y)]), 10 / 3)
        self.assertAlmostEqual(variance([a - b for a, b in zip(x, y)]), 2 / 3)
        self.assertAlmostEqual(covariance(x, (0, 0, -1, 1)), -2 / 3)

    def test_step_and_initial_condition(self):
        for initial, expected in [(0, 63.2120558829), (20, 70.5696447063)]:
            def response(t):
                return 100 + (initial - 100) * exp(-4 * t)

            self.assertAlmostEqual(response(0), initial)
            self.assertAlmostEqual(response(0.25), expected)
            self.assertAlmostEqual(response(20), 100)

    def test_euler_heun_and_rk4(self):
        start, step = 100, 0.25

        def slope(value):
            return -2 * value

        k1 = slope(start)
        euler = start + step * k1
        heun = start + step * (k1 + slope(euler)) / 2
        k2 = slope(start + step * k1 / 2)
        k3 = slope(start + step * k2 / 2)
        k4 = slope(start + step * k3)
        rk4 = start + step * (k1 + 2 * k2 + 2 * k3 + k4) / 6
        exact = start * exp(-2 * step)
        self.assertEqual(euler, 50)
        self.assertEqual(heun, 62.5)
        self.assertAlmostEqual(rk4, 60.6770833333)
        self.assertAlmostEqual(abs(rk4 - exact), 0.0240173621)

    def test_bezier_quadrature(self):
        def speed(u):
            return hypot(12, 16 - 32 * u)

        def simpson(intervals):
            h = 1 / intervals
            return h / 3 * (
                speed(0) + speed(1)
                + sum((4 if i % 2 else 2) * speed(i * h) for i in range(1, intervals))
            )

        exact = 10 + 4.5 * asinh(4 / 3)
        trapezoids = 0.5 * (speed(0) / 2 + speed(0.5) + speed(1) / 2)
        self.assertEqual(trapezoids, 16)
        self.assertAlmostEqual(simpson(2), 14.6666666667)
        self.assertAlmostEqual(simpson(4), 14.9481367346, places=6)
        self.assertAlmostEqual(exact, 14.9437552990)
        self.assertLess(abs(simpson(4) - exact), abs(simpson(2) - exact))


if __name__ == "__main__":
    unittest.main()

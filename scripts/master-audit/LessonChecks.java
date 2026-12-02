public class LessonChecks
{
    private static void equal(Object expected, Object actual)
    {
        if (!expected.equals(actual))
        {
            throw new AssertionError(expected + " != " + actual);
        }
    }

    private static void near(double expected, double actual)
    {
        if (!Double.isFinite(actual) || Math.abs(expected - actual) > 1e-8 * Math.max(1, Math.abs(expected)))
        {
            throw new AssertionError(expected + " != " + actual);
        }
    }

    private static void throwsInvalid(Runnable action)
    {
        try
        {
            action.run();
        }
        catch (IllegalArgumentException expected)
        {
            return;
        }
        throw new AssertionError("Expected IllegalArgumentException");
    }

    private static long ms(long millis)
    {
        return millis * 1_000_000;
    }

    private static void checkObservation(VelocityEma.Status expected, VelocityEma.Result actual, long time)
    {
        equal(expected, actual.status);
        equal(ms(time), actual.sampleNanos);
        if (expected != VelocityEma.Status.VALID && !Double.isNaN(actual.ticksPerSecond))
        {
            throw new AssertionError("Rejected observation exposed a usable value");
        }
    }

    public static void main(String[] args) throws InterruptedException
    {
        VelocityEma filter = new VelocityEma(0.1, ms(50), ms(250));
        near(100, filter.observe(100, ms(10), ms(10)).ticksPerSecond);
        checkObservation(VelocityEma.Status.STALE, filter.observe(120, ms(10), ms(12)), 10);
        checkObservation(VelocityEma.Status.STALE, filter.observe(120, ms(9), ms(13)), 9);
        checkObservation(VelocityEma.Status.STALE, filter.observe(900, ms(20), ms(71)), 20);
        near(100 + 100 * -Math.expm1(-0.2), filter.observe(200, ms(30), ms(40)).ticksPerSecond);
        checkObservation(VelocityEma.Status.INVALID, filter.observe(Double.NaN, ms(31), ms(31)), 31);
        near(1, filter.observe(1, ms(32), ms(32)).ticksPerSecond);
        checkObservation(VelocityEma.Status.INVALID, filter.observe(Double.POSITIVE_INFINITY, ms(33), ms(33)), 33);
        checkObservation(VelocityEma.Status.INVALID, filter.observe(1, ms(35), ms(34)), 35);
        near(5, filter.observe(5, ms(36), ms(36)).ticksPerSecond);
        near(7, filter.observe(7, ms(287), ms(287)).ticksPerSecond);
        filter.reset();
        near(9, filter.observe(9, ms(288), ms(288)).ticksPerSecond);

        TimeBasedEma model = new TimeBasedEma(0.1);
        near(0, model.update(0, 0));
        throwsInvalid(() -> model.update(2, 0));
        throwsInvalid(() -> model.update(2, -0.02));
        throwsInvalid(() -> model.update(2, Double.POSITIVE_INFINITY));
        throwsInvalid(() -> model.update(Double.NaN, 0.02));
        throwsInvalid(() -> model.update(Double.POSITIVE_INFINITY, 0.02));
        near(100 * -Math.expm1(-1), model.update(100, 0.1));
        model.reset();
        near(7, model.update(7, 0));
        near(8 + (7 - 8) * Math.exp(-10), model.update(8, 1));

        PIDFController pid = new PIDFController(0, 0, 1, 0, 1500, 1400);
        pid.calculate(1400);
        near(0, pid.getPeriod());
        near(0, pid.getVelocityError());
        Thread.sleep(5);
        pid.calculate(1420);
        double period = pid.getPeriod();
        if (period <= 1e-6) throw new AssertionError("Nonzero derivative interval required");
        near(-20 / period, pid.getVelocityError());
        Thread.sleep(5);
        pid.calculate(1420, 1530);
        near(110, pid.getPositionError());
        near(0, pid.getVelocityError());
        Thread.sleep(5);
        pid.calculate(1440, 1560);
        near(120, pid.getPositionError());
        near(-20 / pid.getPeriod(), pid.getVelocityError());

        PIDFController sum = new PIDFController(0, 1, 0, 0, 2, 0);
        sum.setIntegrationBounds(-0.001, 0.001);
        near(0, sum.calculate(0));
        Thread.sleep(5);
        near(0.001, sum.calculate(0));
        sum.reset();
        near(0, sum.calculate(0));
        near(0, sum.getPeriod());

        PIDFController feedforward = new PIDFController(0, 0, 0, 0.25);
        near(2, feedforward.calculate(8, 8));
        feedforward.setTolerance(1, 1);
        feedforward.reset();
        feedforward.calculate(7);
        equal(false, feedforward.atSetPoint());
        feedforward.reset();
        feedforward.calculate(7.5);
        equal(true, feedforward.atSetPoint());
        System.out.println("VelocityEma, TimeBasedEma and FTCLib 2.1.1 regression checks passed");
    }
}

package org.firstinspires.ftc.teamcode;

import com.acmerobotics.dashboard.canvas.Canvas;

/** Drawing only. Inputs: Dashboard field inches, radians, robot +x forward. */
public final class FieldDrawing {
    private FieldDrawing() { }

    public static void robot(Canvas c, double x, double y, double heading,
                             double length, double width) {
        double[] lx = {length / 2, length / 2, -length / 2, -length / 2};
        double[] ly = {width / 2, -width / 2, -width / 2, width / 2};
        double[] gx = new double[4];
        double[] gy = new double[4];
        double cos = Math.cos(heading);
        double sin = Math.sin(heading);
        for (int i = 0; i < 4; i++) {
            gx[i] = x + lx[i] * cos - ly[i] * sin;
            gy[i] = y + lx[i] * sin + ly[i] * cos;
        }
        c.setAlpha(1.0).setStroke("#00C853").setStrokeWidth(1);
        c.strokePolygon(gx, gy);
        c.strokeLine(x, y, x + length / 2 * cos, y + length / 2 * sin);
    }
}

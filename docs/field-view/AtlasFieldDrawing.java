package org.firstinspires.ftc.teamcode;

import com.acmerobotics.dashboard.FtcDashboard;
import com.acmerobotics.dashboard.canvas.Canvas;
import com.acmerobotics.dashboard.config.Config;
import com.acmerobotics.dashboard.telemetry.TelemetryPacket;
import com.qualcomm.robotcore.eventloop.opmode.OpMode;
import com.qualcomm.robotcore.eventloop.opmode.TeleOp;

/** Synthetic demonstration; no hardware is read or commanded. Dashboard 0.6.0 API. */
@Config
@TeleOp(name = "Atlas Field Drawing", group = "Atlas")
public class AtlasFieldDrawing extends OpMode {
    // 0 grid, 1 BIOBUZZ, 2 DECODE, 3 ITD, 4 CENTERSTAGE, 5 POWERPLAY,
    // 6 FREIGHT FRENZY, 7 ULTIMATE GOAL, 8 SKYSTONE, 9 custom.
    public static volatile int FIELD_INDEX = 0;
    public static volatile double X_IN = 0;
    public static volatile double Y_IN = 0;
    public static volatile double HEADING_DEG = 0;

    private static final String[] IMAGES = {
        "", "biobuzz.png", "decode.webp", "into-the-deep.png",
        "centerstage.webp", "powerplay.png", "freight-frenzy.png",
        "ultimate-goal.jpg", "skystone.png", "custom.png"
    };
    private long lastSendNs;
    private boolean sent;

    @Override public void init() {
        sent = false;
        telemetry.addLine("Synthetic pose only. Add chosen images to assets/images.");
        telemetry.update();
    }

    @Override public void loop() {
        long now = System.nanoTime();
        if (sent && now - lastSendNs < 100_000_000L) return;
        sent = true;
        lastSendNs = now;

        int requested = FIELD_INDEX;
        int selected = requested >= 0 && requested < IMAGES.length ? requested : 0;
        double x = X_IN;
        double y = Y_IN;
        double headingDeg = HEADING_DEG;
        boolean valid = Double.isFinite(x) && Double.isFinite(y)
                && Double.isFinite(headingDeg)
                && Math.abs(x) <= 72 && Math.abs(y) <= 72;
        TelemetryPacket packet = new TelemetryPacket(false);
        Canvas c = packet.fieldOverlay();
        if (selected != 0) {
            c.setAlpha(0.5).drawImage("/images/" + IMAGES[selected], 0, 0, 144, 144);
        }
        c.setAlpha(1.0).setStroke("#808080").setStrokeWidth(1);
        c.drawGrid(0, 0, 144, 144, 7, 7);
        c.setStroke("#448AFF").strokePolyline(
                new double[] {-48, -12, 24}, new double[] {-24, 24, 12});
        c.setFill("#FFAB00").fillCircle(24, 12, 2);
        if (valid) FieldDrawing.robot(c, x, y, Math.toRadians(headingDeg), 18, 16);
        packet.put("source", "synthetic pose; no localizer");
        packet.put("field_index_requested", requested);
        packet.put("field_index_used", selected);
        packet.put("pose_valid", valid);
        packet.put("x_in", x);
        packet.put("y_in", y);
        packet.put("heading_deg", headingDeg);
        FtcDashboard.getInstance().sendTelemetryPacket(packet);
    }
}

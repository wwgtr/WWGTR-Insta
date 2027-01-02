package venista.app.glass;

/** A damped spring (same feel as the springs in Kyant0's Backdrop catalog): value chases target. */
final class Spring {
    float value, target, velocity;
    private final float stiffness, damping, threshold;

    Spring(float initial, float stiffness, float dampingRatio, float threshold) {
        value = target = initial;
        this.stiffness = stiffness;
        this.damping = 2f * dampingRatio * (float) Math.sqrt(stiffness);
        this.threshold = threshold;
    }

    /** Advances by dt seconds; returns true while it is still moving. */
    boolean step(float dt) {
        if (dt > 0.05f) dt = 0.05f;
        int n = Math.max(1, (int) Math.ceil(dt / 0.004f));
        float h = dt / n;
        for (int i = 0; i < n; i++) {
            float a = -stiffness * (value - target) - damping * velocity;
            velocity += a * h;
            value += velocity * h;
        }
        if (Math.abs(value - target) < threshold && Math.abs(velocity) < threshold * 20f) {
            value = target;
            velocity = 0f;
            return false;
        }
        return true;
    }

    boolean moving() {
        return value != target || velocity != 0f;
    }
}

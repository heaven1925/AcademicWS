float BrakeProcessor_ApplySlew_Impl(float x,
        float prev, const dtBrkConfig* c)
{
    float delta = x - prev;
    if (delta > 0.0f) {
        if (delta > c->slew_up_per_tick)
            delta = c->slew_up_per_tick;
    } else {
        if (-delta > c->slew_down_per_tick)
            delta = -c->slew_down_per_tick;
    }
    return brk_clampf01(prev + delta);
}

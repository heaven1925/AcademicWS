/* UTR-BRKP-13 */
void TC_Slew_LimitedStep(void)
{
    dtBrkConfig c = {0};
    c.slew_up_per_tick   = 0.05f;
    c.slew_down_per_tick = 0.02f;
    CU_ASSERT_DOUBLE_EQUAL(
      BrakeProcessor_ApplySlew_Impl(1.0f, 0.0f, &c),
      0.05, 1e-3);
    CU_ASSERT_DOUBLE_EQUAL(
      BrakeProcessor_ApplySlew_Impl(0.0f, 1.0f, &c),
      0.98, 1e-3);
}

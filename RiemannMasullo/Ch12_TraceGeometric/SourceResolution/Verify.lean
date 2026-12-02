module

import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.ZetaProbe
import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.ThetaEnergy
import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.GateTransfer
import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.TruncatedRow

/-! Transitive axiom checks for every public theorem in the source-resolution contribution. -/

/-- info: 'RiemannMasullo.centeredLogThetaLift_integral_eq_zero' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms RiemannMasullo.centeredLogThetaLift_integral_eq_zero

/-- info: 'MasulloSourceResolution.exists_unitShell_source' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.exists_unitShell_source

/-- info: 'MasulloSourceResolution.exists_compact_polar_probe' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.exists_compact_polar_probe

/-- info: 'MasulloSourceResolution.reciprocal_cubic_mass' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.reciprocal_cubic_mass

/-- info: 'MasulloSourceResolution.wave_memLp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.wave_memLp

/-- info: 'MasulloSourceResolution.cubicMellinRow_norm_sq_le' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.cubicMellinRow_norm_sq_le

/-- info: 'MasulloSourceResolution.cubicMellinRow_norm_sq_zero' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.cubicMellinRow_norm_sq_zero

/-- info: 'MasulloSourceResolution.cubicMellinRow_apply_column' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.cubicMellinRow_apply_column

/-- info: 'MasulloSourceResolution.cubic_closed_span_half' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.cubic_closed_span_half

/-- info: 'MasulloSourceResolution.ordered_gate_error' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.ordered_gate_error

/-- info: 'MasulloSourceResolution.cofinal_ordered_gate_bound' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.cofinal_ordered_gate_bound

/-- info: 'MasulloSourceResolution.cubicColumn_sq_native_weight' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.cubicColumn_sq_native_weight

/-- info: 'MasulloSourceResolution.cubicColumn_memLp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.cubicColumn_memLp

/-- info: 'MasulloSourceResolution.rational_theta_projection_half' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.rational_theta_projection_half

/-- info: 'MasulloSourceResolution.projection_discrepancy' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.projection_discrepancy

/-- info: 'MasulloSourceResolution.normalized_row_bound' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.normalized_row_bound

/-- info: 'MasulloSourceResolution.mixed_projection_lower' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.mixed_projection_lower

/-- info: 'MasulloSourceResolution.quadratic_projection_lower' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.quadratic_projection_lower

/-- info: 'MasulloSourceResolution.terminal_laplace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.terminal_laplace

/-- info: 'MasulloSourceResolution.terminal_window_le' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.terminal_window_le

/-- info: 'MasulloSourceResolution.terminal_window_lower' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.terminal_window_lower

/-- info: 'MasulloSourceResolution.terminal_window_two_sided' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.terminal_window_two_sided

/-- info: 'MasulloSourceResolution.cofinal_gate_exponent' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.cofinal_gate_exponent

/-- info: 'MasulloSourceResolution.cubic_native_theta_memLp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.cubic_native_theta_memLp

/-- info: 'MasulloSourceResolution.thetaSources_eq_image' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.thetaSources_eq_image

/-- info: 'MasulloSourceResolution.truncatedRow_eq_zero' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.truncatedRow_eq_zero

/-- info: 'MasulloSourceResolution.truncatedRow_tendsto' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.truncatedRow_tendsto

/-- info: 'MasulloSourceResolution.zeta_zero_fixed_probe_half' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms MasulloSourceResolution.zeta_zero_fixed_probe_half

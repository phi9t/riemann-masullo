module

public import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Abel

/-! # Projection partitions and rectangular trace transport
Finite algebra for the two-gate comparison. The partition identities hold in
the ring of bounded endomorphisms as well as for finite matrices. The matrix
trace statements certify the sign and the position of the inclusions; they
do not supply infinite-dimensional nuclearity. -/

public section
namespace Masullo.GateLedger

/-- A quotient-preserving operator has one possible leakage block after
an ambient output gate. The input gate need not preserve the quotient. -/
theorem one_gate_partition {A : Type*} [Ring A] (P R B D : A)
    (h : P * B = P * B * P) :
    P * R * B * D * P =
      P * R * P * B * P * D * P + P * R * (1 - P) * B * D * P := by
  calc
    _ = P * R * (P * B) * D * P + P * R * (1 - P) * B * D * P := by
      noncomm_ring
    _ = P * R * (P * B * P) * D * P + P * R * (1 - P) * B * D * P :=
      congrArg (fun a ↦ P * R * a * D * P + P * R * (1 - P) * B * D * P) h
    _ = _ := by noncomm_ring

/-- Two ambient output gates require two distinct off-diagonal terms. -/
theorem two_gate_partition {A : Type*} [Ring A] (P R F B D : A)
    (h : P * B = P * B * P) :
    P * R * F * B * D * P =
      P * R * P * F * P * B * P * D * P +
      P * R * P * F * (1 - P) * B * D * P +
      P * R * (1 - P) * F * B * D * P := by
  calc
    _ = P * R * P * F * (P * B) * D * P +
      P * R * P * F * (1 - P) * B * D * P +
      P * R * (1 - P) * F * B * D * P := by noncomm_ring
    _ = P * R * P * F * (P * B * P) * D * P +
      P * R * P * F * (1 - P) * B * D * P +
      P * R * (1 - P) * F * B * D * P :=
      congrArg (fun a ↦ P * R * P * F * a * D * P +
        P * R * P * F * (1 - P) * B * D * P +
        P * R * (1 - P) * F * B * D * P) h
    _ = _ := by noncomm_ring

section Rectangular

open Matrix
variable {K F W H : Type*} [CommRing K]
variable [Fintype F] [Fintype W] [Fintype H]

/-- The exact projection defect in the rectangular transport, with the
geometric sign opposite to the global spectral trace. -/
theorem rectangular_trace_ledger [DecidableEq H] (B : Matrix H W K) (I : Matrix W H K)
    (Q : Matrix W W K) (P C : Matrix H H K) (hQ : Q * Q = Q) :
    trace (Q * (I * B) * Q) + trace (C * P) =
      trace (B * I) + trace (B * (Q * I - I * (1 - P))) +
        trace ((C - B * I) * P) := by
  have hlocal : trace (Q * (I * B) * Q) = trace (B * (Q * I)) := by
    calc
      _ = trace (Q * (Q * (I * B))) := trace_mul_comm _ _
      _ = trace (Q * (I * B)) := by rw [← Matrix.mul_assoc, hQ]
      _ = trace ((Q * I) * B) := by rw [Matrix.mul_assoc]
      _ = _ := trace_mul_comm _ _
  rw [hlocal, Matrix.mul_sub, Matrix.trace_sub, Matrix.mul_sub, Matrix.mul_one,
    Matrix.mul_sub, Matrix.trace_sub, Matrix.sub_mul, Matrix.trace_sub]
  rw [← Matrix.mul_assoc B I P]
  abel

/-- A support-compatible rectangular lift leaves the raw trace unchanged. -/
theorem support_lift_trace (E : Matrix H F K) (X : Matrix F F K)
    (J : Matrix F W K) (I : Matrix W H K)
    (hs : J * I * E * X = X) :
    trace (E * X * J * I) = trace X := by
  calc
    _ = trace ((J * I) * (E * X)) := by
      rw [Matrix.mul_assoc (E * X) J I]
      exact trace_mul_comm _ _
    _ = trace X := by rw [← Matrix.mul_assoc, hs]

end Rectangular
end Masullo.GateLedger

#print axioms Masullo.GateLedger.one_gate_partition
#print axioms Masullo.GateLedger.two_gate_partition
#print axioms Masullo.GateLedger.rectangular_trace_ledger
#print axioms Masullo.GateLedger.support_lift_trace

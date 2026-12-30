import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Ring.Int.Parity
import Mathlib.Data.Int.Basic
import Mathlib.RingTheory.Coprime.Basic
import Mathlib.Tactic.Ring
import Lean.Elab.Tactic.Omega


/-!
# Prelogro — Teorema #14 de MILO (coeff_q_no_nulo)
Origen: `FORMAL/CierreMixtoAsimetrico.lean` (L22–L27).
Generado automáticamente sin cuota de IA por `PRUEBAS/preparar_prelogros_milo.py`.
-/

namespace CuadradosMagicos3x3

theorem divisibilidad_especial_q_fundamental (g J1 R Cq I : ℤ)
    (he : g*J1*R = Cq*I) (hc : IsCoprime R I) : R ∣ Cq ∧ I ∣ g*J1 := by
  have hr : R ∣ I*Cq := ⟨g*J1, (mul_comm I Cq).trans (he.symm.trans (mul_comm (g*J1) R))⟩
  have hi : I ∣ (g*J1)*R := ⟨Cq, he.trans (mul_comm Cq I)⟩
  exact ⟨hc.dvd_of_dvd_mul_left hr, hc.symm.dvd_of_dvd_mul_right hi⟩

theorem divisibilidad_especial_p_derivada (Cp S Dp J : ℤ)
    (he : Cp*S = Dp*J) (hc : IsCoprime S J) : S ∣ Dp ∧ J ∣ Cp := by
  have hs : S ∣ Dp*J := ⟨Cp, he.symm.trans (mul_comm Cp S)⟩
  have hj : J ∣ S*Cp := ⟨Dp, by simpa [mul_comm] using he⟩
  exact ⟨hc.dvd_of_dvd_mul_right hs, hc.symm.dvd_of_dvd_mul_left hj⟩

theorem coeff_q_no_nulo (S g S1 sgn1 : ℤ)
    (hg : Odd g) (hS1 : Odd S1) : sgn1*2*S - g*S1 ≠ 0 := by
  obtain ⟨k, hk⟩ := hg.mul hS1
  have he : sgn1*2*S = 2*(sgn1*S) := by ring
  rw [he, hk]
  omega

end CuadradosMagicos3x3

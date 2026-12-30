import Teorema14CoeffQNoNulo

namespace Teorema14CoeffQNoNuloVerificado

open CuadradosMagicos3x3

/-- Puente directo al Teorema #14 de MILO (`coeff_q_no_nulo`). -/
theorem teorema_14_coeff_q_no_nulo (S g S1 sgn1 : ℤ)
    (hg : Odd g) (hS1 : Odd S1) : sgn1 * 2 * S - g * S1 ≠ 0 :=
  coeff_q_no_nulo S g S1 sgn1 hg hS1

/-- Motor 1: el coeficiente es siempre impar (y por tanto congruente a 1 mod 2). -/
theorem motor1_coeff_q_es_impar (S g S1 sgn1 : ℤ)
    (hg : Odd g) (hS1 : Odd S1) : Odd (sgn1 * 2 * S - g * S1) := by
  obtain ⟨k, hk⟩ := hg.mul hS1
  refine ⟨sgn1 * S - k - 1, ?_⟩
  rw [hk]; ring

/-- Motor 2: cota inferior estricta en valor absoluto |sgn1*2*S - g*S1| ≥ 1. -/
theorem motor2_cota_abs_ge_1 (S g S1 sgn1 : ℤ)
    (hg : Odd g) (hS1 : Odd S1) : 1 ≤ |sgn1 * 2 * S - g * S1| := by
  have hne := coeff_q_no_nulo S g S1 sgn1 hg hS1
  rcases lt_or_gt_of_ne hne with h | h
  · rw [abs_of_neg h]; omega
  · rw [abs_of_pos h]; omega

/-- Motor 3: necesidad de la imparidad (si g = 2 es par, sgn1=1, S=1, S1=1 anulan 2*1 - 2*1 = 0). -/
theorem motor3_contraejemplo_g_par :
    (1 : ℤ) * 2 * 1 - 2 * 1 = 0 ∧ ¬ Odd (2 : ℤ) := by
  constructor
  · norm_num
  · rintro ⟨k, hk⟩; omega

/-- Teorema Maestro #14. -/
theorem teorema_maestro_14 :
    (∀ S g S1 sgn1 : ℤ, Odd g → Odd S1 → sgn1 * 2 * S - g * S1 ≠ 0) ∧
    (∀ S g S1 sgn1 : ℤ, Odd g → Odd S1 → 1 ≤ |sgn1 * 2 * S - g * S1|) ∧
    ((1 : ℤ) * 2 * 1 - 2 * 1 = 0) :=
  ⟨teorema_14_coeff_q_no_nulo, motor2_cota_abs_ge_1, motor3_contraejemplo_g_par.1⟩

#print axioms teorema_14_coeff_q_no_nulo
#print axioms motor1_coeff_q_es_impar
#print axioms motor2_cota_abs_ge_1
#print axioms motor3_contraejemplo_g_par
#print axioms teorema_maestro_14

end Teorema14CoeffQNoNuloVerificado

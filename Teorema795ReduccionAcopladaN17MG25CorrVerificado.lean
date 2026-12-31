import Teorema795ReduccionAcopladaN17MG25Corr

namespace Teorema795ReduccionAcopladaN17MG25CorrVerificado

open CuadradosMagicos3x3.Nivel3.Seccion8_44.SistemaN17

theorem teorema_795_reduccion_acoplada_N17_mG25_corregida (g K_A l4 u96 F : ℤ)
    (h1 : 25 * g^2 = 9 * K_A^2 + (4 * l4)^2)
    (h2 : 17 * g^2 = K_A^2 + (4 * l4)^2)
    (h3 : 1800 * u96^2 + l4^2 = F^2) :
    l4^2 = g^2 ∧ K_A^2 = g^2 ∧ g^2 + 1800 * u96^2 = F^2 :=
  reduccion_acoplada_N17_mG25_corregida g K_A l4 u96 F h1 h2 h3

/-- Motor 1: recíproco exacto (equivalencia lógica sobre Z^5). -/
theorem motor1_reciproco_exacto (g K_A l4 u96 F : ℤ)
    (hl : l4^2 = g^2) (hK : K_A^2 = g^2) (hF : g^2 + 1800 * u96^2 = F^2) :
    25 * g^2 = 9 * K_A^2 + (4 * l4)^2 ∧ 17 * g^2 = K_A^2 + (4 * l4)^2 ∧ 1800 * u96^2 + l4^2 = F^2 := by
  refine ⟨by linarith, by linarith, by linarith⟩

/-- Motor 2: factorización de signos l4 = ±g y K_A = ±g. -/
theorem motor2_signos_l4_KA (g K_A l4 u96 F : ℤ)
    (h1 : 25 * g^2 = 9 * K_A^2 + (4 * l4)^2)
    (h2 : 17 * g^2 = K_A^2 + (4 * l4)^2)
    (h3 : 1800 * u96^2 + l4^2 = F^2) :
    (l4 = g ∨ l4 = -g) ∧ (K_A = g ∨ K_A = -g) := by
  have ⟨hl, hK, _⟩ := reduccion_acoplada_N17_mG25_corregida g K_A l4 u96 F h1 h2 h3
  constructor
  · have : (l4 - g) * (l4 + g) = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h | h <;> [left; right] <;> linarith
  · have : (K_A - g) * (K_A + g) = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h | h <;> [left; right] <;> linarith

/-- Motor 3: factorización exacta 1800 = 8 * 9 * 25 y testigo (1,1,1,0,1). -/
theorem motor3_constante_1800_y_testigo :
    (1800 : ℤ) = 8 * 9 * 25 ∧
    (25 * (1 : ℤ)^2 = 9 * 1^2 + (4 * 1)^2 ∧ 17 * (1 : ℤ)^2 = 1^2 + (4 * 1)^2 ∧ 1800 * 0^2 + 1^2 = 1^2) := by
  norm_num

theorem teorema_maestro_795 :
    (∀ g K_A l4 u96 F : ℤ,
      25 * g^2 = 9 * K_A^2 + (4 * l4)^2 → 17 * g^2 = K_A^2 + (4 * l4)^2 → 1800 * u96^2 + l4^2 = F^2 →
      l4^2 = g^2 ∧ K_A^2 = g^2 ∧ g^2 + 1800 * u96^2 = F^2) ∧
    (∀ g K_A l4 u96 F : ℤ,
      l4^2 = g^2 → K_A^2 = g^2 → g^2 + 1800 * u96^2 = F^2 →
      25 * g^2 = 9 * K_A^2 + (4 * l4)^2 ∧ 17 * g^2 = K_A^2 + (4 * l4)^2 ∧ 1800 * u96^2 + l4^2 = F^2) :=
  ⟨teorema_795_reduccion_acoplada_N17_mG25_corregida, motor1_reciproco_exacto⟩

#print axioms teorema_795_reduccion_acoplada_N17_mG25_corregida
#print axioms motor1_reciproco_exacto
#print axioms motor2_signos_l4_KA
#print axioms motor3_constante_1800_y_testigo
#print axioms teorema_maestro_795

end Teorema795ReduccionAcopladaN17MG25CorrVerificado

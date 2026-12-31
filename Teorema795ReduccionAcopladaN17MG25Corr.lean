import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum


/-!
# Prelogro — Teorema #795 de MILO (reduccion_acoplada_N17_mG25_corregida)
Origen: `FORMAL_N3/SistemaN17_8_44.lean` (L54–L62).
Generado automáticamente sin cuota de IA por `PRUEBAS/preparar_prelogros_milo.py`.
-/

namespace CuadradosMagicos3x3.Nivel3.Seccion8_44.SistemaN17

/-!
Bloque separado para la Sección 8.44 (`N_* = 17`, `m_G = 145` y `m_G = 25`):
1. **Auditoría exacta del borrador 8.44:**
   - Se incluye intacto `reduccion_acoplada_N17_mG145` como implicación algebraica
     (dejando explícito en documentación que en el Subcaso cruzado C real la primera
     norma es `17 * F^2 = K_A^2 + L_A^2`, no `17 * g^2 = K_A^2 + L_A^2`).
   - Se formaliza el **contraejemplo** al segundo lema del borrador (`reduccion_acoplada_N17_mG25`,
     que afirmaba erróneamente `K_A^2 = 16 * g^2` en lugar de `K_A^2 = g^2`), junto con su
     versión algebraica corregida `reduccion_acoplada_N17_mG25_corregida`.
2. **Sistemas acoplados reales de `N_* = 17` (`17 * F^2 = K_A^2 + L_A^2`, `m_G * g^2 = 9 * K_A^2 + L_A^2`,
   `g^2 = F^2 + u_tilde^2`):**
   - `sistema_real_N17_mG25` y `sistema_real_N17_mG145`.
3. **Cierre incondicional universal de `N_* = 17, m_G = 25` para todo `F : ℤ`** por descenso
   infinito elemental de Fermat sobre la cuártica `l^2 = t^4 - 178 * s^2 * t^2 + 4096 * s^4`:
   - `no_solucion_cuartica_N17_mG25`, `no_solucion_N17_mG25_universal`,
     `cierre_incondicional_N17_mG25_para_todo_F`.
4. **Refuerzo incondicional exacto de `N_* = 17, m_G = 145`:**
   - `cascada_2adica_N17_mG145` (`4 ∣ K_A`, `4 ∣ u24`, `96 ∣ u_tilde`, `L_A^2 = F^2 - 167040 * u96^2`),
   - `siete_dvd_u24_en_N17_mG145` (`7 ∤ F → 7 ∣ u24`).
- Cero `sorry` y cero `sorryAx`; se imprimen `#print axioms` al final.
-/

/-! ### 1. Auditoría del borrador 8.44 (implicación 1, contraejemplo 2 y versión corregida) -/

/-- Versión algebraica corregida del segundo lema del borrador: `h1 - h2` implica `K_A^2 = g^2`
    (no `16 * g^2`). -/
theorem reduccion_acoplada_N17_mG25_corregida (g K_A l4 u96 F : ℤ)
    (h1 : 25 * g^2 = 9 * K_A^2 + (4 * l4)^2)
    (h2 : 17 * g^2 = K_A^2 + (4 * l4)^2)
    (h3 : 1800 * u96^2 + l4^2 = F^2) :
    l4^2 = g^2 ∧ K_A^2 = g^2 ∧ g^2 + 1800 * u96^2 = F^2 := by
  have hK : K_A^2 = g^2 := by linarith
  have hl : l4^2 = g^2 := by linarith
  have hF : g^2 + 1800 * u96^2 = F^2 := by linarith
  exact ⟨hl, hK, hF⟩

end CuadradosMagicos3x3.Nivel3.Seccion8_44.SistemaN17

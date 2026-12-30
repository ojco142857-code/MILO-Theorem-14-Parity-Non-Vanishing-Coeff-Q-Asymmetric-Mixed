# Teorema #14 de MILO — No anulaci\'on por paridad del coeficiente $q$ en el cierre mixto asim\'etrico

**Identificador Lean 4:** `CuadradosMagicos3x3.coeff_q_no_nulo`  
**Archivo fuente en MILO:** `FORMAL_N3/CierreMixtoAsimetrico.lean` (L29--L34)  
**Autor:** Guillermo Antonio Rojas Avilés — MILO (Honda, Tolima, Colombia) — https://cuadradosmagicos3x3.com/  
**Fecha de certificación del paquete:** 30 de diciembre de 2026  

---

## Español

El **Teorema #14** (`CuadradosMagicos3x3.coeff_q_no_nulo`) demuestra y certifica en Lean 4.36.0 + Mathlib que si $g$ y $S_1$ son enteros impares, entonces $\mathrm{sgn}_1 \cdot 2S - g S_1$ es siempre impar y por tanto distinto de $0$ ($|\mathrm{sgn}_1 \cdot 2S - g S_1| \ge 1$).

### Contenido del paquete (12 archivos canónicos)
1. `Articulo_Cientifico_Teorema_14.pdf` y `Articulo_Cientifico_Teorema_14.tex`
2. `Demostracion_Completa_Teorema_14.pdf` y `Demostracion_Completa_Teorema_14.tex`
3. `Teorema14CoeffQNoNulo.lean` (extracto autocontenido del Teorema #14)
4. `Teorema14CoeffQNoNuloVerificado.lean` (puente algebraico, motores estructurales y Teorema Maestro)
5. `README.md`
6. `VERIFICACION_FINAL_LEAN.txt` y `verificacion_lean_registro.txt`
7. `lakefile.lean`, `lake-manifest.json` y `lean-toolchain`

### Verificación formal
- **Lean 4.36.0 + Mathlib:** `EXIT_CODE = 0`, `0 sorry`, `0 sorryAx`, sin `native_decide`, únicamente axiomas estándar (`#print axioms`).
- **SymPy:** verificación independiente en aritmética entera/modular exacta.

---

## English

# MILO Theorem #14 — Parity Non-Vanishing of Coefficient q in the Asymmetric Mixed Closure

**Theorem #14** (`CuadradosMagicos3x3.coeff_q_no_nulo`) proves and certifies in Lean 4.36.0 + Mathlib that whenever $g$ and $S_1$ are odd integers, $\mathrm{sgn}_1 \cdot 2S - g S_1$ is always odd and therefore nonzero ($|\mathrm{sgn}_1 \cdot 2S - g S_1| \ge 1$).

### Formal Verification
- **Lean 4.36.0 + Mathlib:** `EXIT_CODE = 0`, `0 sorry`, `0 sorryAx`, no `native_decide`, standard axioms only (`#print axioms`).
- **SymPy:** independent exact arithmetic verification.

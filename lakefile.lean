import Lake
open Lake DSL

package teorema_14_coeff_q_no_nulo where
  leanOptions := #[]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.36.0"

@[default_target]
lean_lib Teorema14CoeffQNoNulo where
  roots := #[`Teorema14CoeffQNoNulo]

lean_lib Teorema14CoeffQNoNuloVerificado where
  roots := #[`Teorema14CoeffQNoNuloVerificado]

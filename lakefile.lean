import Lake
open Lake DSL

package teorema_795_reduccion_acoplada_n17_m where
  leanOptions := #[]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.36.0"

@[default_target]
lean_lib Teorema795ReduccionAcopladaN17MG25Corr where
  roots := #[`Teorema795ReduccionAcopladaN17MG25Corr]

lean_lib Teorema795ReduccionAcopladaN17MG25CorrVerificado where
  roots := #[`Teorema795ReduccionAcopladaN17MG25CorrVerificado]

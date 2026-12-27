import Lake
open Lake DSL

package «domestic-violence-act-formalisation» where
  version := v!"0.1.0"

lean_lib DomesticViolence

lean_lib DVAActOnly

lean_lib DomesticViolenceActCore

lean_exe dvaFormalisation where
  root := `Main

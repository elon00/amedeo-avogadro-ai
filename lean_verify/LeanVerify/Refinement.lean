import LeanVerify.Correctness
namespace LeanVerify
def amedeo_avogadro_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (amedeo_avogadro_aiDisburse amedeo_avogadro_aiInitReserve 7 200).isSome = true := by decide
example : amedeo_avogadro_aiDisburse amedeo_avogadro_aiInitReserve 9 200 = none := by decide
example : amedeo_avogadro_aiDisburse amedeo_avogadro_aiInitReserve 7 600 = none := by decide
end LeanVerify

import LeanVerify.Correctness
namespace LeanVerify
def f_sherwood_rowland_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (f_sherwood_rowland_aiDisburse f_sherwood_rowland_aiInitReserve 7 200).isSome = true := by decide
example : f_sherwood_rowland_aiDisburse f_sherwood_rowland_aiInitReserve 9 200 = none := by decide
example : f_sherwood_rowland_aiDisburse f_sherwood_rowland_aiInitReserve 7 600 = none := by decide
end LeanVerify

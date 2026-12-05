import LeanVerify.Transitions
namespace LeanVerify
def f_sherwood_rowland_aiCurvePrice (supply : Nat) : Nat :=
  f_sherwood_rowland_aiInitialPrice + f_sherwood_rowland_aiSlope * supply
end LeanVerify

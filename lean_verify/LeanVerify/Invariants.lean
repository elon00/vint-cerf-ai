import LeanVerify.Transitions
namespace LeanVerify
def vint_cerf_aiCurvePrice (supply : Nat) : Nat :=
  vint_cerf_aiInitialPrice + vint_cerf_aiSlope * supply
end LeanVerify

import LeanVerify.Correctness
namespace LeanVerify
def vint_cerf_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (vint_cerf_aiDisburse vint_cerf_aiInitReserve 7 200).isSome = true := by decide
example : vint_cerf_aiDisburse vint_cerf_aiInitReserve 9 200 = none := by decide
example : vint_cerf_aiDisburse vint_cerf_aiInitReserve 7 600 = none := by decide
end LeanVerify

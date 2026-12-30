import Mathlib

namespace WYDKernelBarrier

/-- The WYD kernel at exponents `1/3,2/3` evaluated on cube roots. -/
def kernel (x y : ℚ) : ℚ :=
  (9/2)*(x+y)/(x^2+x*y+y^2)^2

/-- The first logarithmic derivative, in the cubed coordinate. -/
def logPartial (x y : ℚ) : ℚ :=
  (1/(x+y)-2*(2*x+y)/(x^2+x*y+y^2))/(3*x^2)

def orderedTerm (x y z : ℚ) : ℚ :=
  let dxz := x^3-z^3
  let dyz := y^3-z^3
  let dxy := x^3-y^3
  let cxy := kernel x y
  let cxz := kernel x z
  let cyz := kernel y z
  let lzx := logPartial z x
  let lzy := logPartial z y
  (cxy/(cxz*cyz)-z^3)/(dxz*dyz) -
    ((cxz-cyz)/dxy)^2/(2*cxy*cxz*cyz) +
    (2*z^3)*(lzx-lzy)/dxy-z^3*lzx*lzy

def symmetricTerm (x y z : ℚ) : ℚ :=
  (orderedTerm x y z+orderedTerm y z x+orderedTerm z x y)/3

/-- A uniform separable correction would absorb the diagonal term for all
`n ≥ 3`. Its coefficient is `1/1944` when `a = 1/3`. -/
def correctedTerm (x y z : ℚ) : ℚ :=
  symmetricTerm x y z+(1/x^3+1/y^3+1/z^3)/1944

/-- The kernel quotient without powers on strictly distinct cube roots. -/
theorem factor_kernel {x y : ℚ} (hxy : x ≠ y) :
    ((x-y)*(x^2-y^2))/((1/3)*(2/3)*(x^3-y^3)^2) = kernel x y := by
  unfold kernel
  rw [show x^3-y^3 = (x-y)*(x^2+x*y+y^2) by ring]
  field_simp [sub_ne_zero.mpr hxy]
  ring

/-- The three inputs form a genuine Jensen test in the cubed coordinate. -/
theorem witness_weights :
    (61/98 : ℚ)*(3/4)^3+(37/98)*(5/4)^3=1 := by norm_num

theorem corrected_kernel_jensen_defect :
    (28/1000000 : ℚ) <
      (61/98)*correctedTerm (3/4) 2 7+(37/98)*correctedTerm (5/4) 2 7-
        correctedTerm 1 2 7 ∧
      (61/98)*correctedTerm (3/4) 2 7+(37/98)*correctedTerm (5/4) 2 7-
        correctedTerm 1 2 7 < 29/1000000 := by
  norm_num [correctedTerm, symmetricTerm, orderedTerm, logPartial, kernel]

#print axioms factor_kernel
#print axioms corrected_kernel_jensen_defect

end WYDKernelBarrier

! Lcals DIFF_PREDICT, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_lcals_diff_predict(n, cx, px) bind(C, name="fortran_lcals_diff_predict")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), intent(in) :: cx(n)
  real(c_double), intent(inout) :: px(n, 10)
  integer(c_long) :: i
  real(c_double) :: ar, br, cr
  do i = 1, n
    ar = cx(i)
    br = ar - px(i, 1)
    px(i, 1) = ar
    cr = br - px(i, 2)
    px(i, 2) = br
    ar = cr - px(i, 3)
    px(i, 3) = cr
    br = ar - px(i, 4)
    px(i, 4) = ar
    cr = br - px(i, 5)
    px(i, 5) = br
    ar = cr - px(i, 6)
    px(i, 6) = cr
    br = ar - px(i, 7)
    px(i, 7) = ar
    cr = br - px(i, 8)
    px(i, 8) = br
    px(i, 10) = cr - px(i, 9)
    px(i, 9) = cr
  end do
end subroutine

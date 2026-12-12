! Lcals INT_PREDICT, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_lcals_int_predict(n, dm22, dm23, dm24, dm25, dm26, dm27, dm28, c0, px) &
    bind(C, name="fortran_lcals_int_predict")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), value :: dm22, dm23, dm24, dm25, dm26, dm27, dm28, c0
  real(c_double), intent(inout) :: px(n, 13)
  integer(c_long) :: i
  do i = 1, n
    px(i, 1) = dm28 * px(i, 13) + dm27 * px(i, 12) + &
               dm26 * px(i, 11) + dm25 * px(i, 10) + &
               dm24 * px(i, 9) + dm23 * px(i, 8) + &
               dm22 * px(i, 7) + &
               c0 * (px(i, 5) + px(i, 6)) + &
               px(i, 3)
  end do
end subroutine

! Basic NESTED_INIT, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_basic_nested_init(ni, nj, nk, array) bind(C, name="fortran_basic_nested_init")
  use iso_c_binding
  implicit none
  integer(c_long), value :: ni, nj, nk
  real(c_double), intent(out) :: array(0:ni-1, 0:nj-1, 0:nk-1)
  integer(c_long) :: i, j, k
  do k = 0, nk - 1
    do j = 0, nj - 1
      do i = 0, ni - 1
        array(i, j, k) = 0.00000001d0 * real(i, c_double) * real(j, c_double) * real(k, c_double)
      end do
    end do
  end do
end subroutine

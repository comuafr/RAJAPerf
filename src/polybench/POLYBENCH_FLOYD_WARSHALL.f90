! Polybench FLOYD_WARSHALL, the Fortran variant of the RAJA Performance Suite: the
! reference next to the Sverd one, with the same C interface.

subroutine fortran_polybench_floyd_warshall(n, pin, pout) &
    bind(C, name="fortran_polybench_floyd_warshall")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), intent(in) :: pin(0:n-1, 0:n-1)
  real(c_double), intent(inout) :: pout(0:n-1, 0:n-1)
  integer(c_long) :: i, j, k
  do k = 0, n - 1
    do i = 0, n - 1
      do j = 0, n - 1
        if (pin(j, i) < pin(k, i) + pin(j, k)) then
          pout(j, i) = pin(j, i)
        else
          pout(j, i) = pin(k, i) + pin(j, k)
        end if
      end do
    end do
  end do
end subroutine

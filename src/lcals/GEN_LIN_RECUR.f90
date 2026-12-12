! Lcals GEN_LIN_RECUR, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_lcals_gen_lin_recur(n, kb5i, sa, sb, b5, stb5) bind(C, name="fortran_lcals_gen_lin_recur")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n, kb5i
  real(c_double), intent(in) :: sa(n), sb(n)
  real(c_double), intent(inout) :: b5(n + kb5i), stb5(n)
  integer(c_long) :: k
  do k = 1, n
    b5(k + kb5i) = sa(k) + stb5(k) * sb(k)
    stb5(k) = b5(k + kb5i) - stb5(k)
  end do
  do k = n, 1, -1
    b5(k + kb5i) = sa(k) + stb5(k) * sb(k)
    stb5(k) = b5(k + kb5i) - stb5(k)
  end do
end subroutine

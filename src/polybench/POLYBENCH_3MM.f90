! Polybench 3MM, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface. The data is row-major in C:
! the first index here is the second one of C.

subroutine fortran_polybench_3mm(ni, nj, nk, nl, nm, a, b, c, d, e, f, g) &
    bind(C, name="fortran_polybench_3mm")
  use iso_c_binding
  implicit none
  integer(c_long), value :: ni, nj, nk, nl, nm
  real(c_double), intent(in) :: a(0:nk-1, 0:ni-1), b(0:nj-1, 0:nk-1)
  real(c_double), intent(in) :: c(0:nm-1, 0:nj-1), d(0:nl-1, 0:nm-1)
  real(c_double), intent(inout) :: e(0:nj-1, 0:ni-1), f(0:nl-1, 0:nj-1), g(0:nl-1, 0:ni-1)
  integer(c_long) :: i, j, k, l, m
  real(c_double) :: dot
  do i = 0, ni - 1
    do j = 0, nj - 1
      dot = 0.0d0
      do k = 0, nk - 1
        dot = dot + a(k, i) * b(j, k)
      end do
      e(j, i) = dot
    end do
  end do
  do j = 0, nj - 1
    do l = 0, nl - 1
      dot = 0.0d0
      do m = 0, nm - 1
        dot = dot + c(m, j) * d(l, m)
      end do
      f(l, j) = dot
    end do
  end do
  do i = 0, ni - 1
    do l = 0, nl - 1
      dot = 0.0d0
      do j = 0, nj - 1
        dot = dot + e(j, i) * f(l, j)
      end do
      g(l, i) = dot
    end do
  end do
end subroutine

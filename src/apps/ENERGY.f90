! Apps ENERGY, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_apps_energy(n, rho0, e_cut, emin, q_cut, e_old, delvc, p_new, p_old, q_old, &
                               work, comp_half_step, p_half_step, bvc, pbvc, ql_old, qq_old, &
                               vnewc, e_new, q_new) bind(C, name="fortran_apps_energy")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), value :: rho0, e_cut, emin, q_cut
  real(c_double), intent(in) :: e_old(n), delvc(n), p_new(n), p_old(n), q_old(n), work(n)
  real(c_double), intent(in) :: comp_half_step(n), p_half_step(n), bvc(n), pbvc(n)
  real(c_double), intent(in) :: ql_old(n), qq_old(n), vnewc(n)
  real(c_double), intent(inout) :: e_new(n), q_new(n)
  integer(c_long) :: i
  real(c_double) :: vhalf, ssc, q_tilde
  do i = 1, n
    e_new(i) = e_old(i) - 0.5d0 * delvc(i) * (p_old(i) + q_old(i)) + 0.5d0 * work(i)
  end do
  do i = 1, n
    if (delvc(i) > 0.0d0) then
      q_new(i) = 0.0d0
    else
      vhalf = 1.0d0 / (1.0d0 + comp_half_step(i))
      ssc = (pbvc(i) * e_new(i) + vhalf * vhalf * bvc(i) * p_half_step(i)) / rho0
      if (ssc <= 0.1111111d-36) then
        ssc = 0.3333333d-18
      else
        ssc = sqrt(ssc)
      end if
      q_new(i) = ssc * ql_old(i) + qq_old(i)
    end if
  end do
  do i = 1, n
    e_new(i) = e_new(i) + 0.5d0 * delvc(i) &
               * (3.0d0 * (p_old(i) + q_old(i)) - 4.0d0 * (p_half_step(i) + q_new(i)))
  end do
  do i = 1, n
    e_new(i) = e_new(i) + 0.5d0 * work(i)
    if (abs(e_new(i)) < e_cut) e_new(i) = 0.0d0
    if (e_new(i) < emin) e_new(i) = emin
  end do
  do i = 1, n
    if (delvc(i) > 0.0d0) then
      q_tilde = 0.0d0
    else
      ssc = (pbvc(i) * e_new(i) + vnewc(i) * vnewc(i) * bvc(i) * p_new(i)) / rho0
      if (ssc <= 0.1111111d-36) then
        ssc = 0.3333333d-18
      else
        ssc = sqrt(ssc)
      end if
      q_tilde = ssc * ql_old(i) + qq_old(i)
    end if
    e_new(i) = e_new(i) - (7.0d0 * (p_old(i) + q_old(i)) - 8.0d0 * (p_half_step(i) + q_new(i)) &
                           + (p_new(i) + q_tilde)) * delvc(i) / 6.0d0
    if (abs(e_new(i)) < e_cut) e_new(i) = 0.0d0
    if (e_new(i) < emin) e_new(i) = emin
  end do
  do i = 1, n
    if (delvc(i) <= 0.0d0) then
      ssc = (pbvc(i) * e_new(i) + vnewc(i) * vnewc(i) * bvc(i) * p_new(i)) / rho0
      if (ssc <= 0.1111111d-36) then
        ssc = 0.3333333d-18
      else
        ssc = sqrt(ssc)
      end if
      q_new(i) = ssc * ql_old(i) + qq_old(i)
      if (abs(q_new(i)) < q_cut) q_new(i) = 0.0d0
    end if
  end do
end subroutine

program cosmic_age
  implicit none

  integer, parameter:: dp = selected_real_kind(15, 307)
  real(dp):: H0, Om, Ol, z, age_gyr
  real(dp):: t_H_gyr, x
  integer:: choice

  ! Physical constants
  real(dp), parameter:: Mpc_in_km = 3.085677581491367e19_dp
  real(dp), parameter:: Gyr_in_s  = 365.25_dp*24.0_dp*3600.0_dp*1.0e9_dp

  ! Flat Lambda-CDM density parameters
  Om = 0.315_dp
  Ol = 1.0_dp-Om

  ! Choose Hubble parameter
  print *, "Select Hubble Constant H0:"
  print *, "  1 -> 64.7 km/s/Mpc"
  print *, "  2 -> 70.0 km/s/Mpc"
  read *, choice

  select case (choice)
  case (1)
    H0 = 64.7_dp
  case (2)
    H0 = 70.0_dp
  case default
    print *, "Invalid choice. Defaulting to H0 = 70.0 km/s/Mpc."
    H0 = 70.0_dp
  end select

  ! Input redshift
  print *, "Enter redshift z (e.g., 0.0, 1.0, 6.0):"
  read *, z

  if (z < 0.0_dp) then
    print *, "Error: Redshift z must be >= 0."
    stop
  end if

  ! Convert Hubble time 1/H0 into Gyr
  t_H_gyr = (Mpc_in_km/H0) / Gyr_in_s

  ! Analytical flat Lambda-CDM age formula using asinh
  x = (Ol/Om) * (1.0_dp+z)**(-3.0_dp)
  age_gyr = (2.0_dp / (3.0_dp*sqrt(Ol))) * t_H_gyr*asinh(sqrt(x))

   print '(A, F6.2, A)', "Using H0 = ", H0, " km/s/Mpc"
   print '(A, F8.3, A, F10.4, A)', "Age of the universe at z = ", z, " is ", age_gyr, " Gyr"
end

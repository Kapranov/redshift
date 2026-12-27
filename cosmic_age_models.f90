program cosmic_age_models
  implicit none

  integer, parameter:: dp = selected_real_kind(15, 307)
  real(dp):: H0, Om, Ol, Ok, z, age_gyr, t_H_gyr
  integer:: h_choice, m_choice

  ! Physical constants
  real(dp), parameter:: Mpc_in_km = 3.085677581491367e19_dp
  real(dp), parameter:: Gyr_in_s  = 365.25_dp*24.0_dp*3600.0_dp*1.0e9_dp

  ! 1. Select Hubble Constant H0
  print *, "=========================================="
  print *, "Step 1: Select Hubble Constant H0"
  print *, "  1 -> 64.7 km/s/Mpc"
  print *, "  2 -> 70.0 km/s/Mpc"
  read *, h_choice

  select case (h_choice)
  case (1)
    H0 = 64.7d0
  case (2)
    H0 = 70.0d0
  case default
    print *, "Invalid choice. Defaulting to H0 = 70.0 km/s/Mpc."
    H0 = 70.0d0
  end select

  ! 2. Select Universe Model
  print *, "=========================================="
  print *, "Step 2: Select Universe Model"
  print *, "  1 -> Flat Lambda-CDM       (Om = 0.315, Ol = 0.685, Ok =  0.000)"
  print *, "  2 -> Einstein-de Sitter    (Om = 1.000, Ol = 0.000, Ok =  0.000-Flat Matter-Only)"
  print *, "  3 -> Open Universe         (Om = 0.300, Ol = 0.000, Ok = +0.700-Non-Flat)"
  print *, "  4 -> Closed Universe       (Om = 1.500, Ol = 0.000, Ok = -0.500-Non-Flat)"
  print *, "  5 -> Milne Empty Universe  (Om = 0.000, Ol = 0.000, Ok = +1.000-Non-Flat)"
  print *, "  6 -> Custom Parameters     (Enter your own Om and Ol)"
  read *, m_choice

  select case (m_choice)
  case (1)
    Om = 0.315d0
    Ol = 0.685d0
  case (2)
    Om = 1.000d0
    Ol = 0.000d0
  case (3)
    Om = 0.300d0
    Ol = 0.000d0
  case (4)
    Om = 1.500d0
    Ol = 0.000d0
  case (5)
    Om = 0.000d0
    Ol = 0.000d0
  case (6)
    print *, "Enter Matter Density Omega_m (e.g., 0.3):"
    read *, Om
    print *, "Enter Dark Energy Density Omega_Lambda (e.g., 0.7):"
    read *, Ol
  case default
    print *, "Invalid choice. Defaulting to Flat Lambda-CDM."
    Om = 0.315d0
    Ol = 0.685d0
  end select

  ! Curvature parameter Ok = 1-Om-Ol
  Ok = 1.0d0-Om-Ol

  ! 3. Input Redshift
  print *, "=========================================="
  print *, "Step 3: Enter redshift z (e.g., 0.0, 1.0, 6.0):"
  read *, z

  if (z < 0.0d0) then
    print *, "Error: Redshift z must be >= 0."
    stop
  end if

  ! Convert Hubble time 1/H0 into Gyr
  t_H_gyr = (Mpc_in_km/H0) / Gyr_in_s

  ! Integrate numerically from u = 0 to u = 1/(1+z)
  age_gyr = t_H_gyr*integrate_age(z, Om, Ol, Ok)

  ! Print Results
  print *, "=========================================="
  print '(A, F6.2, A)', "Hubble Constant H0  : ", H0, " km/s/Mpc"
  print '(A, F7.4, A, F7.4, A, F7.4)', "Parameters          : Om = ", Om, ", Ol = ", Ol, ", Ok = ", Ok
  if (abs(Ok) < 1.0d-6) then
    print *, "Geometry           : Flat Universe (Ok = 0)"
  else if (Ok > 0.0_dp) then
    print *, "Geometry            : Open/Hyperbolic Universe (Ok > 0)"
  else
    print *, "Geometry            : Closed/Spherical Universe (Ok < 0)"
  end if
  print '(A, F8.3, A, F10.4, A)', "Age at z =", z, "  :", age_gyr, " Gyr"
  print *, "=========================================="

contains

  function integrate_age(z_val, Om_val, Ol_val, Ok_val) result(integral)
    real(dp), intent(in):: z_val, Om_val, Ol_val, Ok_val
    real(dp):: integral
    integer, parameter:: n = 100000
    real(dp):: a, b, h, u, sum_odd, sum_even
    integer:: i

    a = 0.0d0
    b = 1.0d0 / (1.0d0+z_val)
    h = (b-a) / dble(n)

    sum_odd  = 0.0d0
    sum_even = 0.0d0

    do i = 1, n-1, 2
      u = a+dble(i) * h
      sum_odd = sum_odd+integrand(u, Om_val, Ol_val, Ok_val)
    end do

    do i = 2, n-2, 2
      u = a+dble(i) * h
      sum_even = sum_even+integrand(u, Om_val, Ol_val, Ok_val)
    end do

    integral = (h/3.0d0) * (integrand(a, Om_val, Ol_val, Ok_val) + &
               4.0d0*sum_odd+2.0d0*sum_even + &
               integrand(b, Om_val, Ol_val, Ok_val))
  end function integrate_age

  function integrand(u, Om_val, Ol_val, Ok_val) result(val)
    real(dp), intent(in):: u, Om_val, Ol_val, Ok_val
    real(dp):: val, denom

    if (u <= 0.0d0) then
      val = 0.0d0
      return
    end if

    denom = Om_val*u + Ok_val * (u**2) + Ol_val * (u**4)
    if (denom <= 0.0d0) then
      print *, "Error: Non-physical parameters (Big Bang singularity not reached)."
      stop
    end if

    val = u/sqrt(denom)
  end function integrand
end

#  Cosmology (Age of the Universe at Redshift $z$)

Redshift $z$ maps to cosmic time (age of the universe when the light was emitted) depending on your cosmological model $\left(H_{0}, \Omega_{m}, \Omega_{\Lambda}\right)$:

$$
t(z) = \frac{1}{H_{0}}\int^{\infty}_{z} \frac{dz^\prime}{(1+z^\prime)\sqrt{\Omega_m(1+z^\prime)^3+\Omega_{k}(1+z^\prime)^2+\Omega_{\Lambda}}}
$$

To calculate the age of the universe at a given redshift $z$, you integrate the Friedmann equation from $z$ to infinity (the Big Bang) using a specific cosmological model—most commonly the flat $\Lambda \text{CDM}$ model.

1. The Exact Integral Formula

For a flat universe $\left(\Omega_k = 0\right)$, the age $t(z)$ is:

$$
t(z) = \frac{1}{H_0}\int^{\infty}_{z}\frac{dz^{\prime}}{(1+z^{\prime})\sqrt{\Omega_m(1+z^{\prime})^3+\Omega_{\Lambda}}}
$$

* **$H_{0}$**: Hubble constant today (typically $\approx 67.4 \text{km} \ s^{-1} \ \text{Mpc}^{-1}$ from Planck, or $\approx 70 \text{km} \ s^{-1} \ \text{Mpc}^{-1}$ as a standard benchmark). Note that $\frac{1}{H_0}$ is the Hubble time ($\approx 14.5 \text{Gyr for} \ H_0 = 67.4$).
* **$\Omega_m$**: Present-day matter density parameter ($\approx 0.315$).
* $\Omega_{\Lambda }$: Present-day dark energy density parameter ($\approx 0.685$, where $\Omega_\Lambda = 1 - \Omega_m$ in a flat universe). 

*(Note: At very high redshifts, $z \gtrsim 1000$, you also add a radiation density term $\Omega_r(1+z^{\prime})^4$ inside the square root.)*

2. Analytical Approximation (Flat $\Lambda\text{CDM}$)

Because the integral above does not have a simple elementary solution with radiation included, astronomers often use a closed-form analytical solution valid for a flat universe dominated by matter and dark energy $\left(\Omega_m + \Omega_\Lambda = 1\right)$:

$$
t(z) = \frac{2}{3H_0\sqrt{\Omega_{\Lambda}}}\ln\left(\frac{\sqrt{\Omega_\Lambda(1+z)^{-3}}+\sqrt{\Omega_\Lambda(1+z)^{-3}+\Omega_m}}{\sqrt{\Omega_m}}\right)
$$

3. Quick Reference Values

Using standard Planck 2018 parameters $\left(H_0 = 67.4, \ \Omega_m = 0.315,\ \Omega_\Lambda = 0.685\right)$, the universe is 13.79 Gyr old today ($z = 0$):

| Redshift (z) | Age of Universe t(z) | Lookback Time | Cosmic Era / Milestone |
|:--- | :--- | :--- | :--- |
| z = 0	| 13.79 Gyr | 0 Gyr | Present day |
| z = 1	| 5.87 Gyr | 7.92 Gyr |Peak of cosmic star formation |
| z = 2 | 3.29 Gyr | 10.50 Gyr | "Cosmic Noon" |
| z = 6 | 0.93 Gyr | 12.86 Gyr | End of reionization |
| z = 10 | 0.47 Gyr | 13.32 Gyr | Early JWST galaxies |
| z = 1090 | ~379,000 yr | 13.79 Gyr | Cosmic Microwave Background (CMB) |

Here is a complete Fortran 90/95 program that lets the user choose between $H_0 = 64.7\text{ km s}^{-1}\text{ Mpc}^{-1}$ and $H_0 = 70.0\text{ km s}^{-1}\text{ Mpc}^{-1}$, enter any redshift $z$, and compute the age of the universe in billions of years $\left(\text{Gyr}\right)$.

This uses the exact closed-form analytical solution for a flat $\Lambda\text{CDM}$ universe: `cosmic_age.f90`

$$
\left(\Omega_m = 0.315, \ \Omega_\Lambda = 0.685\right)
$$

Sample Output Comparison ($\Omega_m = 0.315, \Omega_\Lambda = 0.685$)

Because $t(z) \infty 1/H_0$, a lower $H_0$ produces an older universe at every redshift:

| Redshift $t(z)$ | Age at $H_0=64,5 \text{ km/s/Mpc}$ | Age at $H_0=70.0\text{ km/s/Mpc}$ |
| :--- | :--- | :--- |
| z = 0 | 14.3720 Gyr | 13.2838 Gyr |
| z = 1 | 6.0896 Gyr | 5.6285 Gyr |
| z = 6 | 0.9683 Gyr | 0.8949 Gyr |

Note: $\sinh(\sqrt{x})$ is algebraically identical to $\ln \left(\sqrt{x}+\sqrt{x+1}\right)$
and avoids floating-point precision loss at high redshifts.

In cosmology, the geometry and expansion history of the universe are categorized into three main spatial
models based on the total energy density parameter $\left(\Omega_{\text{tot}}\right)$ and curvature parameter $\left(\Omega _{k}\right)$:

$$
\Omega_{\text{tot}} = \Omega_m + \Omega_\Lambda + \Omega_r \ \text{and} \ \Omega_k = 1 - \Omega_{\text{tot}}
$$

1. The Three Spatial Curvature Models

| **Model Type** | **Density Condition** | **Curvature ($\Omega_k$)** | **Spatial Geometry** | **Cosmic Fate (with $\Lambda = 0$)** |
| :--- | :--- | :--- | :--- | :--- |
| **Flat** | $\Omega_{\text{tot}} = 1$ | $\Omega_k = 0$ | Euclidean (flat sheet; triangle angles $= 180^\circ$) | Expands forever, slowing toward zero velocity |
| **Open (Non-Flat)** | $\Omega_{\text{tot}} < 1$ | $\Omega_k > 0$ | Hyperbolic (saddle-shaped; triangle angles $< 180^\circ$) | Expands forever without stopping |
| **Closed (Non-Flat)** | $\Omega_{\text{tot}} > 1$ | $\Omega_k < 0$ | Spherical (sphere-shaped; triangle angles $> 180^\circ$) | Stops expanding and collapses ("Big Crunch") |


2. How Curvature Changes the Age Formula

In a non-flat universe $\left(\Omega_k \ne 0\right)$, the simple asinh analytical shortcut no longer works.
You must include the curvature term $\Omega_k(1+z)^2$ inside the Friedmann integral and evaluate it numerically:

$$
t(z) = \frac{1}{H_0} \int^{\infty}_{z} \frac{dz^\prime}{\left(1+z^{\prime}\right)\sqrt{\Omega_r(1+z^{\prime})^4 + \Omega_m(1+z^{\prime})^3+\Omega_k(1+z^{\prime})^2+\Omega_\Lambda}}
$$

* When $\Omega_k > 0$ Open / lower matter density): Less gravity slows
  the expansion down less in the past, meaning the universe took more
  time to reach its current size (an older age for a fixed $H_0$.
* When $\Omega_k < 0$ (Closed / higher matter density): Stronger gravity
  slowed expansion more rapidly, meaning the universe is younger for the same $H_0$.

3. Which Model Describes Our Real Universe

* **Standard Model ($\Lambda\text{CDM}$):** Observations from the Cosmic Microwave Background (Planck) and Baryon Acoustic Oscillations (DESI/SDSS) measure $\Omega_k = 0.0007 \pm 0.0019$, showing our universe is spatially flat ($\Omega_{\text{tot}} \approx 1$) to within $\sim 0.2\%$.
* **Specific Named Sub-Models**:
  - Flat $\Lambda_\text{CDM} \ \Omega_{m} \approx 0.315, \ \Omega_\Lambda \approx 0.685, \ \Omega_k = 0$ (the modern standard).
* **Einstein–de Sitter (EdS)**: $\ \Omega_{m} = 1, \ \Omega_\Lambda = 0, \ \Omega_k = 0$
  (flat, matter-only; age is simply $t_{0} = \frac{2}{3H_0}$
* **Milne Universe**: $\ \Omega_m = 0, \ \Omega_\Lambda = 0, \ \Omega_k = 1$
  (empty, maximally open; age is $t_{0} = \frac{1}{H_0}$)

| **Model** | **Matter ($\Omega_m$)** | **Dark Energy ($\Omega_\Lambda$)** | **Curvature ($\Omega_k$)** | **Status in Modern Cosmology** |
|---|---|---|---|---|
| **1. Standard Model ($\Lambda\text{CDM}$)** | $\approx 0.315$ | $\approx 0.685$ | $\approx 0$ (Flat) | **Describes the real universe.** Accounts for dark matter, dark energy, and accelerating expansion. |
| **2. Specific Named Sub-Models** | Varies | Varies | Varies | **Limiting cases.** Simplifications used to model specific cosmic eras (e.g., radiation-dominated era) or test theoretical limits. |
| **3. Einstein–de Sitter (EdS)** | $1.0$ | $0$ | $0$ (Flat) | **Outdated as a full model, useful for early eras.** Assumed a flat universe with matter only; ruled out for the modern universe because expansion is accelerating rather than slowing down. |
| **4. Milne Universe** | $0$ | $0$ | $1.0$ (Open) | **Purely theoretical / empty.** Describes a completely empty universe with zero gravity; useful as a mathematical baseline for testing relativity, not physical reality. |

Here is the updated Fortran 90/95 program (`cosmic_age_models.f90`) that lets you
choose both the Hubble constant ($H_0=64.7 \ \text{or} \ 70.0\text{ km/s on Mpc}$)
and the cosmological model (Flat $\Lambda\text{CDM}$, Einstein–de Sitter, Open/Closed non-flat models,
or custom $\Omega_m, \Omega_\Lambda$).

Because non-flat models ($\Omega_k \ne 0$) do not have a simple closed-form formula, this code
uses a substitution $u = \frac{1}{1+z^{\prime}}$ (changing the infinite
integral $\int^{\infty}_z dz^{\prime}$ into a clean finite integral
$\int_0^{1/(1+z)}du$ and evaluates it accurately with Composite
Simpson's Rule: `cosmic_age_models.f90`)

### 5 Dec 2026 by Oleg G.Kapranov

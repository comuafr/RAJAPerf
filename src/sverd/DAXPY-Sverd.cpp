//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~//
// Sverd variant of DAXPY (pilot): the loop is in DAXPY.sverd, compiled by
// sverdc; this file only times the calls.
//
// SPDX-License-Identifier: (BSD-3-Clause)
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~//

#include "DAXPY.hpp"

#if defined(RUN_SVERD)

#include <cstddef>
#include <iostream>
#include <type_traits>

extern "C" void sverd_basic_daxpy(const double*, double*, double, std::ptrdiff_t);

namespace rajaperf
{
namespace basic
{

static_assert(std::is_same<Real_type, double>::value,
              "the Sverd kernels are written for double");

void DAXPY::runSverdVariant(VariantID vid)
{
  const Index_type run_reps = getRunReps();
  const Index_type iend = getActualProblemSize();

  DAXPY_DATA_SETUP;

  switch ( vid ) {

    case Sverd_Seq : {

      startTimer();
      // Loop counter increment uses macro to quiet C++20 compiler warning
      for (RepIndex_type irep = 0; irep < run_reps; RP_REPCOUNTINC(irep)) {

        RP_CALI_SUBKERNEL_BEGIN("DAXPY_1");
        sverd_basic_daxpy(x, y, a, iend);
        RP_CALI_SUBKERNEL_END("DAXPY_1");

      }
      stopTimer();

      break;
    }

    default : {
      getCout() << "\n  DAXPY : Unknown variant id = " << vid << std::endl;
    }

  }

}

RAJAPERF_DEFAULT_TUNING_DEFINE_BOILERPLATE(DAXPY, Sverd, Sverd_Seq)

} // end namespace basic
} // end namespace rajaperf

#endif // RUN_SVERD

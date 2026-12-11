//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~//
// Sverd variant of IF_QUAD (pilot): the loop is in IF_QUAD.sverd, compiled by
// sverdc; this file only times the calls.
//
// SPDX-License-Identifier: (BSD-3-Clause)
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~//

#include "IF_QUAD.hpp"

#if defined(RUN_SVERD)

#include <cstddef>
#include <iostream>
#include <type_traits>

extern "C" void sverd_basic_if_quad(const double*, const double*, const double*, double*, double*, std::ptrdiff_t);

namespace rajaperf
{
namespace basic
{

static_assert(std::is_same<Real_type, double>::value,
              "the Sverd kernels are written for double");

void IF_QUAD::runSverdVariant(VariantID vid)
{
  const Index_type run_reps = getRunReps();
  const Index_type iend = getActualProblemSize();

  IF_QUAD_DATA_SETUP;

  switch ( vid ) {

    case Sverd_Seq : {

      startTimer();
      // Loop counter increment uses macro to quiet C++20 compiler warning
      for (RepIndex_type irep = 0; irep < run_reps; RP_REPCOUNTINC(irep)) {

        RP_CALI_SUBKERNEL_BEGIN("IF_QUAD_1");
        sverd_basic_if_quad(a, b, c, x1, x2, iend);
        RP_CALI_SUBKERNEL_END("IF_QUAD_1");

      }
      stopTimer();

      break;
    }

    default : {
      getCout() << "\n  IF_QUAD : Unknown variant id = " << vid << std::endl;
    }

  }

}

RAJAPERF_DEFAULT_TUNING_DEFINE_BOILERPLATE(IF_QUAD, Sverd, Sverd_Seq)

} // end namespace basic
} // end namespace rajaperf

#endif // RUN_SVERD

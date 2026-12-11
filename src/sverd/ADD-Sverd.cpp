//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~//
// Sverd variant of ADD (pilot): the loop is in ADD.sverd, compiled by
// sverdc; this file only times the calls.
//
// SPDX-License-Identifier: (BSD-3-Clause)
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~//

#include "ADD.hpp"

#if defined(RUN_SVERD)

#include <cstddef>
#include <iostream>
#include <type_traits>

extern "C" void sverd_stream_add(const double*, const double*, double*, std::ptrdiff_t);

namespace rajaperf
{
namespace stream
{

static_assert(std::is_same<Real_type, double>::value,
              "the Sverd kernels are written for double");

void ADD::runSverdVariant(VariantID vid)
{
  const Index_type run_reps = getRunReps();
  const Index_type iend = getActualProblemSize();

  ADD_DATA_SETUP;

  switch ( vid ) {

    case Sverd_Seq : {

      startTimer();
      // Loop counter increment uses macro to quiet C++20 compiler warning
      for (RepIndex_type irep = 0; irep < run_reps; RP_REPCOUNTINC(irep)) {

        RP_CALI_SUBKERNEL_BEGIN("ADD_1");
        sverd_stream_add(a, b, c, iend);
        RP_CALI_SUBKERNEL_END("ADD_1");

      }
      stopTimer();

      break;
    }

    default : {
      getCout() << "\n  ADD : Unknown variant id = " << vid << std::endl;
    }

  }

}

RAJAPERF_DEFAULT_TUNING_DEFINE_BOILERPLATE(ADD, Sverd, Sverd_Seq)

} // end namespace stream
} // end namespace rajaperf

#endif // RUN_SVERD

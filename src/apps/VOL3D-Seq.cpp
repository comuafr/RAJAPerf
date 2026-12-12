//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~//
// Copyright (c) Lawrence Livermore National Security, LLC and other 
// RAJA Project Developers. See top-level LICENSE and COPYRIGHT
// files for dates and other details. No copyright assignment is required
// to contribute to RAJA Performance Suite.
//
// SPDX-License-Identifier: (BSD-3-Clause)
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~//

#include "VOL3D.hpp"

#include "RAJA/RAJA.hpp"

#include "AppsData.hpp"

#include <iostream>

#include "common/ForeignKernel.hpp"

#if defined(RUN_SVERD)
RP_FOREIGN_DECL(void, apps_vol3d, (long ibegin, long iend, long len, long jp, long kp, double vnormq, const double* x, const double* y, const double* z, double* vol))
#endif

namespace rajaperf
{
namespace apps
{


void VOL3D::runSeqVariant(VariantID vid)
{
  const Index_type run_reps = getRunReps();
  const Index_type ibegin = m_domain->fpz;
  const Index_type iend = m_domain->lpz+1;

  VOL3D_DATA_SETUP;

#if defined(RUN_RAJA_SEQ)
  auto vol3d_lam = [=](Index_type i) {
                     VOL3D_BODY;
                   };
#endif

  switch ( vid ) {

    case Base_Seq : {

      startTimer();
      // Loop counter increment uses macro to quiet C++20 compiler warning
      for (RepIndex_type irep = 0; irep < run_reps; RP_REPCOUNTINC(irep)) {

        RP_CALI_SUBKERNEL_BEGIN("VOL3D_1");
        for (Index_type i = ibegin ; i < iend ; ++i ) {
          VOL3D_BODY;
        }
        RP_CALI_SUBKERNEL_END("VOL3D_1");

      }
      stopTimer();

      break;
    }

#if defined(RUN_RAJA_SEQ)
    case Lambda_Seq : {

      startTimer();
      // Loop counter increment uses macro to quiet C++20 compiler warning
      for (RepIndex_type irep = 0; irep < run_reps; RP_REPCOUNTINC(irep)) {

        RP_CALI_SUBKERNEL_BEGIN("VOL3D_1");
        for (Index_type i = ibegin ; i < iend ; ++i ) {
          vol3d_lam(i);
        }
        RP_CALI_SUBKERNEL_END("VOL3D_1");

      }
      stopTimer();

      break;
    }

    case RAJA_Seq : {

      auto res{getHostResource()};

      startTimer();
      // Loop counter increment uses macro to quiet C++20 compiler warning
      for (RepIndex_type irep = 0; irep < run_reps; RP_REPCOUNTINC(irep)) {

        RP_CALI_SUBKERNEL_BEGIN("VOL3D_1");
        RAJA::forall<RAJA::seq_exec>( res,
          RAJA::RangeSegment(ibegin, iend), vol3d_lam);
        RP_CALI_SUBKERNEL_END("VOL3D_1");

      }
      stopTimer();

      break;
    }
#endif // RUN_RAJA_SEQ

#if defined(RUN_SVERD)
    case Sverd_Seq :
    case Fortran_Seq : {

      startTimer();
      // Loop counter increment uses macro to quiet C++20 compiler warning
      for (RepIndex_type irep = 0; irep < run_reps; RP_REPCOUNTINC(irep)) {

        RP_CALI_SUBKERNEL_BEGIN("VOL3D_1");
        RP_FOREIGN(apps_vol3d)(ibegin, iend, m_array_length, m_domain->jp, m_domain->kp, vnormq, x, y, z, vol);
        RP_CALI_SUBKERNEL_END("VOL3D_1");

      }
      stopTimer();

      break;
    }
#endif

    default : {
      getCout() << "\n  VOL3D : Unknown variant id = " << vid << std::endl;
    }

  }

}

RAJAPERF_DEFAULT_TUNING_DEFINE_BOILERPLATE(VOL3D, Seq, Base_Seq, Lambda_Seq, RAJA_Seq, Sverd_Seq, Fortran_Seq)

} // end namespace apps
} // end namespace rajaperf

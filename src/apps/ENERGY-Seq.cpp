//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~//
// Copyright (c) Lawrence Livermore National Security, LLC and other 
// RAJA Project Developers. See top-level LICENSE and COPYRIGHT
// files for dates and other details. No copyright assignment is required
// to contribute to RAJA Performance Suite.
//
// SPDX-License-Identifier: (BSD-3-Clause)
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~//

#include "ENERGY.hpp"

#include "RAJA/RAJA.hpp"

#include <iostream>

#include "common/ForeignKernel.hpp"

#if defined(RUN_SVERD)
RP_FOREIGN_DECL(void, apps_energy, (long n, double rho0, double e_cut, double emin, double q_cut, const double* e_old, const double* delvc, const double* p_new, const double* p_old, const double* q_old, const double* work, const double* comp_half_step, const double* p_half_step, const double* bvc, const double* pbvc, const double* ql_old, const double* qq_old, const double* vnewc, double* e_new, double* q_new))
#endif

namespace rajaperf
{
namespace apps
{


void ENERGY::runSeqVariant(VariantID vid)
{
  const Index_type run_reps = getRunReps();
  const Index_type ibegin = 0;
  const Index_type iend = getActualProblemSize();

  ENERGY_DATA_SETUP;

#if defined(RUN_RAJA_SEQ)
  auto energy_lam1 = [=](Index_type i) {
                       ENERGY_BODY1;
                     };
  auto energy_lam2 = [=](Index_type i) {
                       ENERGY_BODY2;
                     };
  auto energy_lam3 = [=](Index_type i) {
                       ENERGY_BODY3;
                     };
  auto energy_lam4 = [=](Index_type i) {
                       ENERGY_BODY4;
                     };
  auto energy_lam5 = [=](Index_type i) {
                       ENERGY_BODY5;
                     };
  auto energy_lam6 = [=](Index_type i) {
                       ENERGY_BODY6;
                     };
#endif

  switch ( vid ) {

    case Base_Seq : {

      startTimer();
      // Loop counter increment uses macro to quiet C++20 compiler warning
      for (RepIndex_type irep = 0; irep < run_reps; RP_REPCOUNTINC(irep)) {

        RP_CALI_SUBKERNEL_BEGIN("ENERGY_1");
        for (Index_type i = ibegin; i < iend; ++i ) {
          ENERGY_BODY1;
        }
        RP_CALI_SUBKERNEL_END("ENERGY_1");

        RP_CALI_SUBKERNEL_BEGIN("ENERGY_2");
        for (Index_type i = ibegin; i < iend; ++i ) {
          ENERGY_BODY2;
        }
        RP_CALI_SUBKERNEL_END("ENERGY_2");

        RP_CALI_SUBKERNEL_BEGIN("ENERGY_3");
        for (Index_type i = ibegin; i < iend; ++i ) {
          ENERGY_BODY3;
        }
        RP_CALI_SUBKERNEL_END("ENERGY_3");

        RP_CALI_SUBKERNEL_BEGIN("ENERGY_4");
        for (Index_type i = ibegin; i < iend; ++i ) {
          ENERGY_BODY4;
        }
        RP_CALI_SUBKERNEL_END("ENERGY_4");

        RP_CALI_SUBKERNEL_BEGIN("ENERGY_5");
        for (Index_type i = ibegin; i < iend; ++i ) {
          ENERGY_BODY5;
        }
        RP_CALI_SUBKERNEL_END("ENERGY_5");

        RP_CALI_SUBKERNEL_BEGIN("ENERGY_6");
        for (Index_type i = ibegin; i < iend; ++i ) {
          ENERGY_BODY6;
        }
        RP_CALI_SUBKERNEL_END("ENERGY_6");

      }
      stopTimer();

      break;
    }

#if defined(RUN_RAJA_SEQ)
    case Lambda_Seq : {

      startTimer();
      // Loop counter increment uses macro to quiet C++20 compiler warning
      for (RepIndex_type irep = 0; irep < run_reps; RP_REPCOUNTINC(irep)) {

        RP_CALI_SUBKERNEL_BEGIN("ENERGY_1");
        for (Index_type i = ibegin; i < iend; ++i ) {
          energy_lam1(i);
        }
        RP_CALI_SUBKERNEL_END("ENERGY_1");

        RP_CALI_SUBKERNEL_BEGIN("ENERGY_2");
        for (Index_type i = ibegin; i < iend; ++i ) {
          energy_lam2(i);
        }
        RP_CALI_SUBKERNEL_END("ENERGY_2");

        RP_CALI_SUBKERNEL_BEGIN("ENERGY_3");
        for (Index_type i = ibegin; i < iend; ++i ) {
          energy_lam3(i);
        }
        RP_CALI_SUBKERNEL_END("ENERGY_3");

        RP_CALI_SUBKERNEL_BEGIN("ENERGY_4");
        for (Index_type i = ibegin; i < iend; ++i ) {
          energy_lam4(i);
        }
        RP_CALI_SUBKERNEL_END("ENERGY_4");

        RP_CALI_SUBKERNEL_BEGIN("ENERGY_5");
        for (Index_type i = ibegin; i < iend; ++i ) {
          energy_lam5(i);
        }
        RP_CALI_SUBKERNEL_END("ENERGY_5");

        RP_CALI_SUBKERNEL_BEGIN("ENERGY_6");
        for (Index_type i = ibegin; i < iend; ++i ) {
          energy_lam6(i);
        }
        RP_CALI_SUBKERNEL_END("ENERGY_6");

      }
      stopTimer();

      break;
    }

    case RAJA_Seq : {

      auto res{getHostResource()};

      startTimer();
      // Loop counter increment uses macro to quiet C++20 compiler warning
      for (RepIndex_type irep = 0; irep < run_reps; RP_REPCOUNTINC(irep)) {

        RAJA::region<RAJA::seq_region>( [=]() {

          RP_CALI_SUBKERNEL_BEGIN("ENERGY_1");
          RAJA::forall<RAJA::seq_exec>( res,
            RAJA::RangeSegment(ibegin, iend), energy_lam1);
          RP_CALI_SUBKERNEL_END("ENERGY_1");

          RP_CALI_SUBKERNEL_BEGIN("ENERGY_2");
          RAJA::forall<RAJA::seq_exec>( res,
            RAJA::RangeSegment(ibegin, iend), energy_lam2);
          RP_CALI_SUBKERNEL_END("ENERGY_2");

          RP_CALI_SUBKERNEL_BEGIN("ENERGY_3");
          RAJA::forall<RAJA::seq_exec>( res,
            RAJA::RangeSegment(ibegin, iend), energy_lam3);
          RP_CALI_SUBKERNEL_END("ENERGY_3");

          RP_CALI_SUBKERNEL_BEGIN("ENERGY_4");
          RAJA::forall<RAJA::seq_exec>( res,
            RAJA::RangeSegment(ibegin, iend), energy_lam4);
          RP_CALI_SUBKERNEL_END("ENERGY_4");

          RP_CALI_SUBKERNEL_BEGIN("ENERGY_5");
          RAJA::forall<RAJA::seq_exec>( res,
            RAJA::RangeSegment(ibegin, iend), energy_lam5);
          RP_CALI_SUBKERNEL_END("ENERGY_5");

          RP_CALI_SUBKERNEL_BEGIN("ENERGY_6");
          RAJA::forall<RAJA::seq_exec>( res,
            RAJA::RangeSegment(ibegin, iend), energy_lam6);
          RP_CALI_SUBKERNEL_END("ENERGY_6");

        }); // end sequential region (for single-source code)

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

        RP_CALI_SUBKERNEL_BEGIN("ENERGY_1");
        RP_FOREIGN(apps_energy)(iend - ibegin, rho0, e_cut, emin, q_cut, e_old, delvc, p_new, p_old, q_old, work, compHalfStep, pHalfStep, bvc, pbvc, ql_old, qq_old, vnewc, e_new, q_new);
        RP_CALI_SUBKERNEL_END("ENERGY_1");

      }
      stopTimer();

      break;
    }
#endif

    default : {
      getCout() << "\n  ENERGY : Unknown variant id = " << vid << std::endl;
    }

  }

}

RAJAPERF_DEFAULT_TUNING_DEFINE_BOILERPLATE(ENERGY, Seq, Base_Seq, Lambda_Seq, RAJA_Seq, Sverd_Seq, Fortran_Seq)

} // end namespace apps
} // end namespace rajaperf

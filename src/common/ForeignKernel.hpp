//
// The Sverd_Seq and Fortran_Seq variants: a kernel written in Sverd
// (KERNEL.sverd) and in Fortran (KERNEL.f90), with one C interface, that
// the Seq variant file calls.
//
#ifndef RAJAPerf_ForeignKernel_HPP
#define RAJAPerf_ForeignKernel_HPP

#if defined(RUN_SVERD)

// Declares sverd_<name> and fortran_<name>.
#define RP_FOREIGN_DECL(ret, name, params) \
  extern "C" ret sverd_##name params; \
  extern "C" ret fortran_##name params;

// The one of the variant vid.
#if defined(RUN_FORTRAN)
#define RP_FOREIGN(name) (vid == Fortran_Seq ? fortran_##name : sverd_##name)
#else
#define RP_FOREIGN(name) (sverd_##name)
#endif

#endif

#endif

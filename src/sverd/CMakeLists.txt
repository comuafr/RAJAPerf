###############################################################################
# Sverd variants of the kernels (pilot). Each KERNEL.sverd is compiled by
# sverdc to an object that exports one C symbol; KERNEL-Sverd.cpp calls it.
#
# SPDX-License-Identifier: (BSD-3-Clause)
###############################################################################

set(SVERD_KERNELS ADD COPY MUL TRIAD DAXPY INIT3 MULADDSUB IF_QUAD)

set(SVERD_SOURCES)
set(SVERD_OBJECTS)
foreach(K ${SVERD_KERNELS})
  list(APPEND SVERD_SOURCES ${K}-Sverd.cpp)
  set(OBJ ${CMAKE_CURRENT_BINARY_DIR}/${K}.sverd.o)
  add_custom_command(
    OUTPUT ${OBJ}
    COMMAND ${SVERDC} ${SVERD_FLAGS} -c ${CMAKE_CURRENT_SOURCE_DIR}/${K}.sverd -o ${OBJ}
    DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/${K}.sverd
    COMMENT "Compiling ${K}.sverd"
    VERBATIM)
  list(APPEND SVERD_OBJECTS ${OBJ})
endforeach()
set_source_files_properties(${SVERD_OBJECTS} PROPERTIES EXTERNAL_OBJECT TRUE GENERATED TRUE)

blt_add_library(
  NAME sverd-kernels
  SOURCES ${SVERD_SOURCES}
  INCLUDES ${CMAKE_CURRENT_SOURCE_DIR}/../stream ${CMAKE_CURRENT_SOURCE_DIR}/../basic
  DEPENDS_ON common ${RAJA_PERFSUITE_DEPENDS}
  )
target_sources(sverd-kernels PRIVATE ${SVERD_OBJECTS})

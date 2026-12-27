#ifndef IEEE754_FPU_H
#define IEEE754_FPU_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef enum {

    IEEE754_ROUND_TONEAREST = 0,

    IEEE754_ROUND_DOWNWARD = 1,

    IEEE754_ROUND_UPWARD = 2,

    IEEE754_ROUND_TOWARDZERO = 3
} IEEE754RoundingMode;

void ieee754_set_rounding_mode(IEEE754RoundingMode mode);

IEEE754RoundingMode ieee754_get_rounding_mode(void);

typedef struct {

    uint8_t invalid;

    uint8_t divByZero;

    uint8_t overflow;

    uint8_t underflow;

    uint8_t inexact;
} IEEE754Exceptions;

IEEE754Exceptions ieee754_test_fpu_exceptions(void);

void ieee754_clear_fpu_exceptions(void);

void ieee754_raise_fpu_invalid(void);

#ifdef __cplusplus
}
#endif

#endif

#pragma once

#include <nds/ndstypes.h>

typedef struct
{
    void (*reset)(void);
    void (*undefined_instruction)(void);
    void (*software_interrupt)(void);
    void (*prefetch_abort)(void);
    void (*data_abort)(void);
    u32 reserved;
    void (*irq)(void);
    void (*fiq)(void);
} sys_vectors_t;

extern sys_vectors_t sys_vectors;

extern void sys_vectorSetBase(u32 base);

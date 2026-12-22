// section defined in application linkerscripts to be at the beginning of ITCM
.section .vectors, "ax"
.arm

#ifdef LIBTWL_BUILD_NO_LIBNDS
    ldr pc, vector_reset
    ldr pc, vector_undefined
    ldr pc, vector_swi
    ldr pc, vector_prefetch_abort
    ldr pc, vector_data_abort
.Lreserved:    b    .Lreserved
    ldr pc, vector_irq
    ldr pc, vector_fiq

.global sys_vectors
sys_vectors:
vector_reset:
    .word   0xFFFF0000
vector_undefined:
    .word   0xFFFF0004
vector_swi:
    .word   0xFFFF0008
vector_prefetch_abort:
    .word   0xFFFF000C
vector_data_abort:
    .word   0xFFFF0010
vector_irq:
    .word   0xFFFF0018
vector_fiq:
    .word   0xFFFF001C
#endif

//r0=vector address
.global sys_vectorSetBase
.type sys_vectorSetBase, %function
sys_vectorSetBase:
    push {r4, lr}
    // Retrieve CP15 control register
    mrc p15, 0, r4, c1, c0, 0

    // 0 = LOW base address 0x0
    // non-0 = HIGH base address 0xFFFF0000
    cmp r0, #0
    // If LOW, clear bit 13 "Alternate vectors select"
    biceq r4, r4, #0x2000
    // If HIGH, set bit 13
    orrne r4, r4, #0x2000

    // write back to CP15 control register
    mcr p15, 0, r4, c1, c0, 0

    pop {r4, lr}

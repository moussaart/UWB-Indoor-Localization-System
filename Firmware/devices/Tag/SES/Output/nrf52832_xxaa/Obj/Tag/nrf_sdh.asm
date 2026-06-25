	.cpu cortex-m4
	.arch armv7e-m
	.fpu fpv4-sp-d16
	.eabi_attribute 27, 1
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 6
	.eabi_attribute 34, 1
	.eabi_attribute 38, 1
	.eabi_attribute 18, 4
	.file	"nrf_sdh.c"
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 1 "C:\\Users\\tmoussa\\Desktop\\UWB\\DS-TWR decwave - indoor localization\\nRF5_SDK_14.2.0\\components\\softdevice\\common\\nrf_sdh.c"
	.section	.text.__NVIC_EnableIRQ,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	__NVIC_EnableIRQ, %function
__NVIC_EnableIRQ:
.LFB121:
	.file 2 "C:/Users/tmoussa/AppData/Local/SEGGER/SEGGER Embedded Studio/v8/packages/CMSIS_5/CMSIS/Core/Include/core_cm4.h"
	.loc 2 1685 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #8
	.cfi_def_cfa_offset 8
	mov	r3, r0
	strb	r3, [sp, #7]
	.loc 2 1686 6
	ldrsb	r3, [sp, #7]
	cmp	r3, #0
	blt	.L3
	.loc 2 1688 5
	.loc 2 1689 81
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	and	r2, r3, #31
	.loc 2 1689 9
	ldr	r1, .L4
	.loc 2 1689 18
	ldrsb	r3, [sp, #7]
	.loc 2 1689 34
	lsrs	r3, r3, #5
	.loc 2 1689 45
	movs	r0, #1
	lsl	r2, r0, r2
	.loc 2 1689 43
	str	r2, [r1, r3, lsl #2]
	.loc 2 1690 5
.L3:
	.loc 2 1692 1
	nop
	add	sp, sp, #8
	.cfi_def_cfa_offset 0
	@ sp needed
	bx	lr
.L5:
	.align	2
.L4:
	.word	-536813312
	.cfi_endproc
.LFE121:
	.size	__NVIC_EnableIRQ, .-__NVIC_EnableIRQ
	.section	.text.__NVIC_DisableIRQ,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	__NVIC_DisableIRQ, %function
__NVIC_DisableIRQ:
.LFB123:
	.loc 2 1723 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #8
	.cfi_def_cfa_offset 8
	mov	r3, r0
	strb	r3, [sp, #7]
	.loc 2 1724 6
	ldrsb	r3, [sp, #7]
	cmp	r3, #0
	blt	.L8
	.loc 2 1726 81
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	and	r2, r3, #31
	.loc 2 1726 9
	ldr	r1, .L9
	.loc 2 1726 18
	ldrsb	r3, [sp, #7]
	.loc 2 1726 34
	lsrs	r3, r3, #5
	.loc 2 1726 45
	movs	r0, #1
	lsl	r2, r0, r2
	.loc 2 1726 43
	adds	r3, r3, #32
	str	r2, [r1, r3, lsl #2]
.LBB6:
.LBB7:
	.file 3 "C:/Users/tmoussa/AppData/Local/SEGGER/SEGGER Embedded Studio/v8/packages/CMSIS_5/CMSIS/Core/Include/cmsis_gcc.h"
	.loc 3 271 3
	.syntax unified
@ 271 "C:/Users/tmoussa/AppData/Local/SEGGER/SEGGER Embedded Studio/v8/packages/CMSIS_5/CMSIS/Core/Include/cmsis_gcc.h" 1
	dsb 0xF
@ 0 "" 2
	.loc 3 272 1
	.thumb
	.syntax unified
	nop
.LBE7:
.LBE6:
.LBB8:
.LBB9:
	.loc 3 260 3
	.syntax unified
@ 260 "C:/Users/tmoussa/AppData/Local/SEGGER/SEGGER Embedded Studio/v8/packages/CMSIS_5/CMSIS/Core/Include/cmsis_gcc.h" 1
	isb 0xF
@ 0 "" 2
	.loc 3 261 1
	.thumb
	.syntax unified
	nop
.L8:
.LBE9:
.LBE8:
	.loc 2 1730 1
	nop
	add	sp, sp, #8
	.cfi_def_cfa_offset 0
	@ sp needed
	bx	lr
.L10:
	.align	2
.L9:
	.word	-536813312
	.cfi_endproc
.LFE123:
	.size	__NVIC_DisableIRQ, .-__NVIC_DisableIRQ
	.section	.text.__NVIC_SetPendingIRQ,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	__NVIC_SetPendingIRQ, %function
__NVIC_SetPendingIRQ:
.LFB125:
	.loc 2 1761 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #8
	.cfi_def_cfa_offset 8
	mov	r3, r0
	strb	r3, [sp, #7]
	.loc 2 1762 6
	ldrsb	r3, [sp, #7]
	cmp	r3, #0
	blt	.L13
	.loc 2 1764 81
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	and	r2, r3, #31
	.loc 2 1764 9
	ldr	r1, .L14
	.loc 2 1764 18
	ldrsb	r3, [sp, #7]
	.loc 2 1764 34
	lsrs	r3, r3, #5
	.loc 2 1764 45
	movs	r0, #1
	lsl	r2, r0, r2
	.loc 2 1764 43
	adds	r3, r3, #64
	str	r2, [r1, r3, lsl #2]
.L13:
	.loc 2 1766 1
	nop
	add	sp, sp, #8
	.cfi_def_cfa_offset 0
	@ sp needed
	bx	lr
.L15:
	.align	2
.L14:
	.word	-536813312
	.cfi_endproc
.LFE125:
	.size	__NVIC_SetPendingIRQ, .-__NVIC_SetPendingIRQ
	.section	.text.__NVIC_SetPriority,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	__NVIC_SetPriority, %function
__NVIC_SetPriority:
.LFB128:
	.loc 2 1815 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #8
	.cfi_def_cfa_offset 8
	mov	r3, r0
	str	r1, [sp]
	strb	r3, [sp, #7]
	.loc 2 1816 6
	ldrsb	r3, [sp, #7]
	cmp	r3, #0
	blt	.L17
	.loc 2 1818 48
	ldr	r3, [sp]
	uxtb	r2, r3
	.loc 2 1818 9
	ldr	r1, .L20
	.loc 2 1818 15
	ldrsb	r3, [sp, #7]
	.loc 2 1818 48
	lsls	r2, r2, #5
	uxtb	r2, r2
	.loc 2 1818 46
	add	r3, r3, r1
	strb	r2, [r3, #768]
	.loc 2 1824 1
	b	.L19
.L17:
	.loc 2 1822 48
	ldr	r3, [sp]
	uxtb	r2, r3
	.loc 2 1822 8
	ldr	r1, .L20+4
	.loc 2 1822 32
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	and	r3, r3, #15
	.loc 2 1822 40
	subs	r3, r3, #4
	.loc 2 1822 48
	lsls	r2, r2, #5
	uxtb	r2, r2
	.loc 2 1822 46
	add	r3, r3, r1
	strb	r2, [r3, #24]
.L19:
	.loc 2 1824 1
	nop
	add	sp, sp, #8
	.cfi_def_cfa_offset 0
	@ sp needed
	bx	lr
.L21:
	.align	2
.L20:
	.word	-536813312
	.word	-536810240
	.cfi_endproc
.LFE128:
	.size	__NVIC_SetPriority, .-__NVIC_SetPriority
	.section	.text.nrf_section_iter_get,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nrf_section_iter_get, %function
nrf_section_iter_get:
.LFB163:
	.file 4 "../../../nRF5_SDK_14.2.0/components/libraries/experimental_section_vars/nrf_section_iter.h"
	.loc 4 195 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #8
	.cfi_def_cfa_offset 8
	str	r0, [sp, #4]
	.loc 4 197 18
	ldr	r3, [sp, #4]
	ldr	r3, [r3, #4]
	.loc 4 198 1
	mov	r0, r3
	add	sp, sp, #8
	.cfi_def_cfa_offset 0
	@ sp needed
	bx	lr
	.cfi_endproc
.LFE163:
	.size	nrf_section_iter_get, .-nrf_section_iter_get
	.section	.text.sd_mutex_new,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_mutex_new, %function
sd_mutex_new:
.LFB164:
	.file 5 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h"
	.loc 5 392 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 392 1
	.syntax unified
@ 392 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #43
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE164:
	.size	sd_mutex_new, .-sd_mutex_new
	.section	.text.sd_mutex_acquire,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_mutex_acquire, %function
sd_mutex_acquire:
.LFB165:
	.loc 5 401 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 401 1
	.syntax unified
@ 401 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #44
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE165:
	.size	sd_mutex_acquire, .-sd_mutex_acquire
	.section	.text.sd_mutex_release,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_mutex_release, %function
sd_mutex_release:
.LFB166:
	.loc 5 409 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 409 1
	.syntax unified
@ 409 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #45
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE166:
	.size	sd_mutex_release, .-sd_mutex_release
	.section	.text.sd_rand_application_pool_capacity_get,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_rand_application_pool_capacity_get, %function
sd_rand_application_pool_capacity_get:
.LFB167:
	.loc 5 417 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 417 1
	.syntax unified
@ 417 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #46
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE167:
	.size	sd_rand_application_pool_capacity_get, .-sd_rand_application_pool_capacity_get
	.section	.text.sd_rand_application_bytes_available_get,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_rand_application_bytes_available_get, %function
sd_rand_application_bytes_available_get:
.LFB168:
	.loc 5 425 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 425 1
	.syntax unified
@ 425 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #47
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE168:
	.size	sd_rand_application_bytes_available_get, .-sd_rand_application_bytes_available_get
	.section	.text.sd_rand_application_vector_get,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_rand_application_vector_get, %function
sd_rand_application_vector_get:
.LFB169:
	.loc 5 435 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 435 1
	.syntax unified
@ 435 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #48
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE169:
	.size	sd_rand_application_vector_get, .-sd_rand_application_vector_get
	.section	.text.sd_power_reset_reason_get,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_power_reset_reason_get, %function
sd_power_reset_reason_get:
.LFB170:
	.loc 5 443 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 443 1
	.syntax unified
@ 443 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #51
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE170:
	.size	sd_power_reset_reason_get, .-sd_power_reset_reason_get
	.section	.text.sd_power_reset_reason_clr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_power_reset_reason_clr, %function
sd_power_reset_reason_clr:
.LFB171:
	.loc 5 451 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 451 1
	.syntax unified
@ 451 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #52
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE171:
	.size	sd_power_reset_reason_clr, .-sd_power_reset_reason_clr
	.section	.text.sd_power_mode_set,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_power_mode_set, %function
sd_power_mode_set:
.LFB172:
	.loc 5 460 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 460 1
	.syntax unified
@ 460 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #49
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE172:
	.size	sd_power_mode_set, .-sd_power_mode_set
	.section	.text.sd_power_system_off,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_power_system_off, %function
sd_power_system_off:
.LFB173:
	.loc 5 466 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 466 1
	.syntax unified
@ 466 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #50
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE173:
	.size	sd_power_system_off, .-sd_power_system_off
	.section	.text.sd_power_pof_enable,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_power_pof_enable, %function
sd_power_pof_enable:
.LFB174:
	.loc 5 477 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 477 1
	.syntax unified
@ 477 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #53
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE174:
	.size	sd_power_pof_enable, .-sd_power_pof_enable
	.section	.text.sd_power_pof_threshold_set,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_power_pof_threshold_set, %function
sd_power_pof_threshold_set:
.LFB175:
	.loc 5 486 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 486 1
	.syntax unified
@ 486 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #54
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE175:
	.size	sd_power_pof_threshold_set, .-sd_power_pof_threshold_set
	.section	.text.sd_power_ram_power_set,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_power_ram_power_set, %function
sd_power_ram_power_set:
.LFB176:
	.loc 5 495 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 495 1
	.syntax unified
@ 495 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #55
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE176:
	.size	sd_power_ram_power_set, .-sd_power_ram_power_set
	.section	.text.sd_power_ram_power_clr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_power_ram_power_clr, %function
sd_power_ram_power_clr:
.LFB177:
	.loc 5 504 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 504 1
	.syntax unified
@ 504 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #56
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE177:
	.size	sd_power_ram_power_clr, .-sd_power_ram_power_clr
	.section	.text.sd_power_ram_power_get,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_power_ram_power_get, %function
sd_power_ram_power_get:
.LFB178:
	.loc 5 513 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 513 1
	.syntax unified
@ 513 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #57
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE178:
	.size	sd_power_ram_power_get, .-sd_power_ram_power_get
	.section	.text.sd_power_gpregret_set,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_power_gpregret_set, %function
sd_power_gpregret_set:
.LFB179:
	.loc 5 522 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 522 1
	.syntax unified
@ 522 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #58
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE179:
	.size	sd_power_gpregret_set, .-sd_power_gpregret_set
	.section	.text.sd_power_gpregret_clr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_power_gpregret_clr, %function
sd_power_gpregret_clr:
.LFB180:
	.loc 5 531 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 531 1
	.syntax unified
@ 531 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #59
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE180:
	.size	sd_power_gpregret_clr, .-sd_power_gpregret_clr
	.section	.text.sd_power_gpregret_get,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_power_gpregret_get, %function
sd_power_gpregret_get:
.LFB181:
	.loc 5 540 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 540 1
	.syntax unified
@ 540 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #60
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE181:
	.size	sd_power_gpregret_get, .-sd_power_gpregret_get
	.section	.text.sd_power_dcdc_mode_set,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_power_dcdc_mode_set, %function
sd_power_dcdc_mode_set:
.LFB182:
	.loc 5 551 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 551 1
	.syntax unified
@ 551 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #61
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE182:
	.size	sd_power_dcdc_mode_set, .-sd_power_dcdc_mode_set
	.section	.text.sd_clock_hfclk_request,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_clock_hfclk_request, %function
sd_clock_hfclk_request:
.LFB183:
	.loc 5 563 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 563 1
	.syntax unified
@ 563 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #63
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE183:
	.size	sd_clock_hfclk_request, .-sd_clock_hfclk_request
	.section	.text.sd_clock_hfclk_release,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_clock_hfclk_release, %function
sd_clock_hfclk_release:
.LFB184:
	.loc 5 574 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 574 1
	.syntax unified
@ 574 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #64
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE184:
	.size	sd_clock_hfclk_release, .-sd_clock_hfclk_release
	.section	.text.sd_clock_hfclk_is_running,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_clock_hfclk_is_running, %function
sd_clock_hfclk_is_running:
.LFB185:
	.loc 5 585 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 585 1
	.syntax unified
@ 585 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #65
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE185:
	.size	sd_clock_hfclk_is_running, .-sd_clock_hfclk_is_running
	.section	.text.sd_app_evt_wait,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_app_evt_wait, %function
sd_app_evt_wait:
.LFB186:
	.loc 5 613 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 613 1
	.syntax unified
@ 613 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #62
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE186:
	.size	sd_app_evt_wait, .-sd_app_evt_wait
	.section	.text.sd_ppi_channel_enable_get,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_ppi_channel_enable_get, %function
sd_ppi_channel_enable_get:
.LFB187:
	.loc 5 621 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 621 1
	.syntax unified
@ 621 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #32
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE187:
	.size	sd_ppi_channel_enable_get, .-sd_ppi_channel_enable_get
	.section	.text.sd_ppi_channel_enable_set,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_ppi_channel_enable_set, %function
sd_ppi_channel_enable_set:
.LFB188:
	.loc 5 629 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 629 1
	.syntax unified
@ 629 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #33
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE188:
	.size	sd_ppi_channel_enable_set, .-sd_ppi_channel_enable_set
	.section	.text.sd_ppi_channel_enable_clr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_ppi_channel_enable_clr, %function
sd_ppi_channel_enable_clr:
.LFB189:
	.loc 5 637 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 637 1
	.syntax unified
@ 637 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #34
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE189:
	.size	sd_ppi_channel_enable_clr, .-sd_ppi_channel_enable_clr
	.section	.text.sd_ppi_channel_assign,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_ppi_channel_assign, %function
sd_ppi_channel_assign:
.LFB190:
	.loc 5 648 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 648 1
	.syntax unified
@ 648 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #35
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE190:
	.size	sd_ppi_channel_assign, .-sd_ppi_channel_assign
	.section	.text.sd_ppi_group_task_enable,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_ppi_group_task_enable, %function
sd_ppi_group_task_enable:
.LFB191:
	.loc 5 657 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 657 1
	.syntax unified
@ 657 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #36
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE191:
	.size	sd_ppi_group_task_enable, .-sd_ppi_group_task_enable
	.section	.text.sd_ppi_group_task_disable,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_ppi_group_task_disable, %function
sd_ppi_group_task_disable:
.LFB192:
	.loc 5 666 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 666 1
	.syntax unified
@ 666 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #37
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE192:
	.size	sd_ppi_group_task_disable, .-sd_ppi_group_task_disable
	.section	.text.sd_ppi_group_assign,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_ppi_group_assign, %function
sd_ppi_group_assign:
.LFB193:
	.loc 5 676 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 676 1
	.syntax unified
@ 676 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #38
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE193:
	.size	sd_ppi_group_assign, .-sd_ppi_group_assign
	.section	.text.sd_ppi_group_get,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_ppi_group_get, %function
sd_ppi_group_get:
.LFB194:
	.loc 5 686 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 686 1
	.syntax unified
@ 686 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #39
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE194:
	.size	sd_ppi_group_get, .-sd_ppi_group_get
	.section	.text.sd_radio_notification_cfg_set,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_radio_notification_cfg_set, %function
sd_radio_notification_cfg_set:
.LFB195:
	.loc 5 717 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 717 1
	.syntax unified
@ 717 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #66
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE195:
	.size	sd_radio_notification_cfg_set, .-sd_radio_notification_cfg_set
	.section	.text.sd_ecb_block_encrypt,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_ecb_block_encrypt, %function
sd_ecb_block_encrypt:
.LFB196:
	.loc 5 733 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 733 1
	.syntax unified
@ 733 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #67
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE196:
	.size	sd_ecb_block_encrypt, .-sd_ecb_block_encrypt
	.section	.text.sd_ecb_blocks_encrypt,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_ecb_blocks_encrypt, %function
sd_ecb_blocks_encrypt:
.LFB197:
	.loc 5 750 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 750 1
	.syntax unified
@ 750 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #68
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE197:
	.size	sd_ecb_blocks_encrypt, .-sd_ecb_blocks_encrypt
	.section	.text.sd_evt_get,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_evt_get, %function
sd_evt_get:
.LFB198:
	.loc 5 761 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 761 1
	.syntax unified
@ 761 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #72
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE198:
	.size	sd_evt_get, .-sd_evt_get
	.section	.text.sd_temp_get,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_temp_get, %function
sd_temp_get:
.LFB199:
	.loc 5 772 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 772 1
	.syntax unified
@ 772 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #73
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE199:
	.size	sd_temp_get, .-sd_temp_get
	.section	.text.sd_flash_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_flash_write, %function
sd_flash_write:
.LFB200:
	.loc 5 807 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 807 1
	.syntax unified
@ 807 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #41
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE200:
	.size	sd_flash_write, .-sd_flash_write
	.section	.text.sd_flash_page_erase,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_flash_page_erase, %function
sd_flash_page_erase:
.LFB201:
	.loc 5 837 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 837 1
	.syntax unified
@ 837 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #40
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE201:
	.size	sd_flash_page_erase, .-sd_flash_page_erase
	.section	.text.sd_flash_protect,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_flash_protect, %function
sd_flash_protect:
.LFB202:
	.loc 5 855 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 855 1
	.syntax unified
@ 855 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #42
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE202:
	.size	sd_flash_protect, .-sd_flash_protect
	.section	.text.sd_radio_session_open,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_radio_session_open, %function
sd_radio_session_open:
.LFB203:
	.loc 5 877 2
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 877 2
	.syntax unified
@ 877 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #69
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE203:
	.size	sd_radio_session_open, .-sd_radio_session_open
	.section	.text.sd_radio_session_close,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_radio_session_close, %function
sd_radio_session_close:
.LFB204:
	.loc 5 890 2
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 890 2
	.syntax unified
@ 890 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #70
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE204:
	.size	sd_radio_session_close, .-sd_radio_session_close
	.section	.text.sd_radio_request,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_radio_request, %function
sd_radio_request:
.LFB205:
	.loc 5 922 2
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 5 922 2
	.syntax unified
@ 922 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_soc.h" 1
	svc #71
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE205:
	.size	sd_radio_request, .-sd_radio_request
	.section	.text.sd_softdevice_enable,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_softdevice_enable, %function
sd_softdevice_enable:
.LFB206:
	.file 6 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_sdm.h"
	.loc 6 310 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 6 310 1
	.syntax unified
@ 310 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_sdm.h" 1
	svc #16
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE206:
	.size	sd_softdevice_enable, .-sd_softdevice_enable
	.section	.text.sd_softdevice_disable,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_softdevice_disable, %function
sd_softdevice_disable:
.LFB207:
	.loc 6 326 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 6 326 1
	.syntax unified
@ 326 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_sdm.h" 1
	svc #17
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE207:
	.size	sd_softdevice_disable, .-sd_softdevice_disable
	.section	.text.sd_softdevice_is_enabled,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_softdevice_is_enabled, %function
sd_softdevice_is_enabled:
.LFB208:
	.loc 6 334 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 6 334 1
	.syntax unified
@ 334 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_sdm.h" 1
	svc #18
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE208:
	.size	sd_softdevice_is_enabled, .-sd_softdevice_is_enabled
	.section	.text.sd_softdevice_vector_table_base_set,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_softdevice_vector_table_base_set, %function
sd_softdevice_vector_table_base_set:
.LFB209:
	.loc 6 344 1
	.cfi_startproc
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 6 344 1
	.syntax unified
@ 344 "../../../nRF5_SDK_14.2.0/components/softdevice/s132/headers/nrf_sdm.h" 1
	svc #19
bx r14
@ 0 "" 2
	.thumb
	.syntax unified
	nop
	mov	r0, r3
	.cfi_endproc
.LFE209:
	.size	sd_softdevice_vector_table_base_set, .-sd_softdevice_vector_table_base_set
	.section	.rodata.sdh_req_observers,"a"
	.align	2
	.type	sdh_req_observers, %object
	.size	sdh_req_observers, 12
sdh_req_observers:
	.word	__start_sdh_req_observers
	.word	__stop_sdh_req_observers
	.word	8
	.section	.rodata.sdh_state_observers,"a"
	.align	2
	.type	sdh_state_observers, %object
	.size	sdh_state_observers, 12
sdh_state_observers:
	.word	__start_sdh_state_observers
	.word	__stop_sdh_state_observers
	.word	8
	.section	.rodata.sdh_stack_observers,"a"
	.align	2
	.type	sdh_stack_observers, %object
	.size	sdh_stack_observers, 12
sdh_stack_observers:
	.word	__start_sdh_stack_observers
	.word	__stop_sdh_stack_observers
	.word	8
	.section	.bss.m_nrf_sdh_enabled,"aw",%nobits
	.type	m_nrf_sdh_enabled, %object
	.size	m_nrf_sdh_enabled, 1
m_nrf_sdh_enabled:
	.space	1
	.section	.bss.m_nrf_sdh_suspended,"aw",%nobits
	.type	m_nrf_sdh_suspended, %object
	.size	m_nrf_sdh_suspended, 1
m_nrf_sdh_suspended:
	.space	1
	.section	.bss.m_nrf_sdh_continue,"aw",%nobits
	.type	m_nrf_sdh_continue, %object
	.size	m_nrf_sdh_continue, 1
m_nrf_sdh_continue:
	.space	1
	.section	.text.sdh_request_observer_notify,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sdh_request_observer_notify, %function
sdh_request_observer_notify:
.LFB210:
	.loc 1 94 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	.cfi_def_cfa_offset 4
	.cfi_offset 14, -4
	sub	sp, sp, #28
	.cfi_def_cfa_offset 32
	mov	r3, r0
	strb	r3, [sp, #7]
	.loc 1 99 10
	add	r3, sp, #8
	ldr	r1, .L76
	mov	r0, r3
	bl	nrf_section_iter_init
	.loc 1 99 5
	b	.L71
.L74:
.LBB10:
	.loc 1 106 49
	add	r3, sp, #8
	mov	r0, r3
	bl	nrf_section_iter_get
	str	r0, [sp, #20]
	.loc 1 107 20
	ldr	r3, [sp, #20]
	ldr	r3, [r3]
	str	r3, [sp, #16]
	.loc 1 109 36
	ldr	r3, [sp, #20]
	ldr	r1, [r3, #4]
	.loc 1 109 13
	ldrb	r2, [sp, #7]	@ zero_extendqisi2
	ldr	r3, [sp, #16]
	mov	r0, r2
	blx	r3
.LVL0:
	mov	r3, r0
	.loc 1 109 12 discriminator 1
	cmp	r3, #0
	bne	.L72
	.loc 1 117 20
	movs	r3, #17
	b	.L75
.L72:
.LBE10:
	.loc 1 101 10
	add	r3, sp, #8
	mov	r0, r3
	bl	nrf_section_iter_next
.L71:
	.loc 1 100 10
	add	r3, sp, #8
	mov	r0, r3
	bl	nrf_section_iter_get
	mov	r3, r0
	.loc 1 100 38 discriminator 1
	cmp	r3, #0
	bne	.L74
	.loc 1 120 12
	movs	r3, #0
.L75:
	.loc 1 121 1
	mov	r0, r3
	add	sp, sp, #28
	.cfi_def_cfa_offset 4
	@ sp needed
	ldr	pc, [sp], #4
.L77:
	.align	2
.L76:
	.word	sdh_req_observers
	.cfi_endproc
.LFE210:
	.size	sdh_request_observer_notify, .-sdh_request_observer_notify
	.section	.text.sdh_state_observer_notify,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sdh_state_observer_notify, %function
sdh_state_observer_notify:
.LFB211:
	.loc 1 129 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	.cfi_def_cfa_offset 4
	.cfi_offset 14, -4
	sub	sp, sp, #28
	.cfi_def_cfa_offset 32
	mov	r3, r0
	strb	r3, [sp, #7]
	.loc 1 134 10
	add	r3, sp, #8
	ldr	r1, .L81
	mov	r0, r3
	bl	nrf_section_iter_init
	.loc 1 134 5
	b	.L79
.L80:
.LBB11:
	.loc 1 141 51
	add	r3, sp, #8
	mov	r0, r3
	bl	nrf_section_iter_get
	str	r0, [sp, #20]
	.loc 1 142 20
	ldr	r3, [sp, #20]
	ldr	r3, [r3]
	str	r3, [sp, #16]
	.loc 1 144 32
	ldr	r3, [sp, #20]
	ldr	r1, [r3, #4]
	.loc 1 144 9
	ldrb	r2, [sp, #7]	@ zero_extendqisi2
	ldr	r3, [sp, #16]
	mov	r0, r2
	blx	r3
.LVL1:
.LBE11:
	.loc 1 136 10
	add	r3, sp, #8
	mov	r0, r3
	bl	nrf_section_iter_next
.L79:
	.loc 1 135 10
	add	r3, sp, #8
	mov	r0, r3
	bl	nrf_section_iter_get
	mov	r3, r0
	.loc 1 135 38 discriminator 1
	cmp	r3, #0
	bne	.L80
	.loc 1 146 1
	nop
	nop
	add	sp, sp, #28
	.cfi_def_cfa_offset 4
	@ sp needed
	ldr	pc, [sp], #4
.L82:
	.align	2
.L81:
	.word	sdh_state_observers
	.cfi_endproc
.LFE211:
	.size	sdh_state_observer_notify, .-sdh_state_observer_notify
	.section	.text.softdevices_evt_irq_enable,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	softdevices_evt_irq_enable, %function
softdevices_evt_irq_enable:
.LFB212:
	.loc 1 150 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 3, -8
	.cfi_offset 14, -4
	.loc 1 156 5
	movs	r0, #22
	bl	__NVIC_EnableIRQ
	.loc 1 158 1
	nop
	pop	{r3, pc}
	.cfi_endproc
.LFE212:
	.size	softdevices_evt_irq_enable, .-softdevices_evt_irq_enable
	.section	.text.softdevice_evt_irq_disable,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	softdevice_evt_irq_disable, %function
softdevice_evt_irq_disable:
.LFB213:
	.loc 1 162 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 3, -8
	.cfi_offset 14, -4
	.loc 1 168 5
	movs	r0, #22
	bl	__NVIC_DisableIRQ
	.loc 1 170 1
	nop
	pop	{r3, pc}
	.cfi_endproc
.LFE213:
	.size	softdevice_evt_irq_disable, .-softdevice_evt_irq_disable
	.section	.text.swi_interrupt_priority_workaround,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	swi_interrupt_priority_workaround, %function
swi_interrupt_priority_workaround:
.LFB214:
	.loc 1 175 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 3, -8
	.cfi_offset 14, -4
	.loc 1 189 5
	movs	r1, #7
	movs	r0, #22
	bl	__NVIC_SetPriority
	.loc 1 190 5
	movs	r1, #7
	movs	r0, #21
	bl	__NVIC_SetPriority
	.loc 1 192 1
	nop
	pop	{r3, pc}
	.cfi_endproc
.LFE214:
	.size	swi_interrupt_priority_workaround, .-swi_interrupt_priority_workaround
	.section .rodata
	.align	2
.LC0:
	.byte	1
	.byte	0
	.byte	0
	.byte	7
	.section	.text.nrf_sdh_enable_request,"ax",%progbits
	.align	1
	.global	nrf_sdh_enable_request
	.syntax unified
	.thumb
	.thumb_func
	.type	nrf_sdh_enable_request, %function
nrf_sdh_enable_request:
.LFB215:
	.loc 1 197 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	.cfi_def_cfa_offset 4
	.cfi_offset 14, -4
	sub	sp, sp, #12
	.cfi_def_cfa_offset 16
	.loc 1 200 9
	ldr	r3, .L92
	ldrb	r3, [r3]	@ zero_extendqisi2
	.loc 1 200 8
	cmp	r3, #0
	beq	.L87
	.loc 1 202 16
	movs	r3, #8
	b	.L91
.L87:
	.loc 1 205 24
	ldr	r3, .L92+4
	movs	r2, #1
	strb	r2, [r3]
	.loc 1 208 9
	movs	r0, #0
	bl	sdh_request_observer_notify
	mov	r3, r0
	.loc 1 208 8 discriminator 1
	cmp	r3, #17
	bne	.L89
	.loc 1 211 16
	movs	r3, #0
	b	.L91
.L89:
	.loc 1 215 5
	movs	r0, #0
	bl	sdh_state_observer_notify
	.loc 1 217 30
	ldr	r3, .L92+8
	ldr	r3, [r3]
	str	r3, [sp]
	.loc 1 232 20
	mov	r3, sp
	ldr	r1, .L92+12
	mov	r0, r3
	bl	sd_softdevice_enable
	str	r0, [sp, #4]
	.loc 1 235 8
	ldr	r3, [sp, #4]
	cmp	r3, #0
	beq	.L90
	.loc 1 237 16
	ldr	r3, [sp, #4]
	b	.L91
.L90:
	.loc 1 240 25
	ldr	r3, .L92
	movs	r2, #1
	strb	r2, [r3]
	.loc 1 241 25
	ldr	r3, .L92+4
	movs	r2, #0
	strb	r2, [r3]
	.loc 1 242 25
	ldr	r3, .L92+16
	movs	r2, #0
	strb	r2, [r3]
	.loc 1 247 5
	bl	swi_interrupt_priority_workaround
	.loc 1 252 5
	bl	softdevices_evt_irq_enable
	.loc 1 255 5
	movs	r0, #1
	bl	sdh_state_observer_notify
	.loc 1 257 12
	movs	r3, #0
.L91:
	.loc 1 258 1
	mov	r0, r3
	add	sp, sp, #12
	.cfi_def_cfa_offset 4
	@ sp needed
	ldr	pc, [sp], #4
.L93:
	.align	2
.L92:
	.word	m_nrf_sdh_enabled
	.word	m_nrf_sdh_continue
	.word	.LC0
	.word	app_error_fault_handler
	.word	m_nrf_sdh_suspended
	.cfi_endproc
.LFE215:
	.size	nrf_sdh_enable_request, .-nrf_sdh_enable_request
	.section	.text.nrf_sdh_disable_request,"ax",%progbits
	.align	1
	.global	nrf_sdh_disable_request
	.syntax unified
	.thumb
	.thumb_func
	.type	nrf_sdh_disable_request, %function
nrf_sdh_disable_request:
.LFB216:
	.loc 1 262 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	.cfi_def_cfa_offset 4
	.cfi_offset 14, -4
	sub	sp, sp, #12
	.cfi_def_cfa_offset 16
	.loc 1 265 9
	ldr	r3, .L99
	ldrb	r3, [r3]	@ zero_extendqisi2
	eor	r3, r3, #1
	uxtb	r3, r3
	.loc 1 265 8
	cmp	r3, #0
	beq	.L95
	.loc 1 267 16
	movs	r3, #8
	b	.L96
.L95:
	.loc 1 270 24
	ldr	r3, .L99+4
	movs	r2, #1
	strb	r2, [r3]
	.loc 1 273 9
	movs	r0, #1
	bl	sdh_request_observer_notify
	mov	r3, r0
	.loc 1 273 8 discriminator 1
	cmp	r3, #17
	bne	.L97
	.loc 1 276 16
	movs	r3, #0
	b	.L96
.L97:
	.loc 1 280 5
	movs	r0, #2
	bl	sdh_state_observer_notify
	.loc 1 282 16
	bl	sd_softdevice_disable
	str	r0, [sp, #4]
	.loc 1 283 8
	ldr	r3, [sp, #4]
	cmp	r3, #0
	beq	.L98
	.loc 1 285 16
	ldr	r3, [sp, #4]
	b	.L96
.L98:
	.loc 1 288 24
	ldr	r3, .L99
	movs	r2, #0
	strb	r2, [r3]
	.loc 1 289 24
	ldr	r3, .L99+4
	movs	r2, #0
	strb	r2, [r3]
	.loc 1 291 5
	bl	softdevice_evt_irq_disable
	.loc 1 294 5
	movs	r0, #3
	bl	sdh_state_observer_notify
	.loc 1 296 12
	movs	r3, #0
.L96:
	.loc 1 297 1
	mov	r0, r3
	add	sp, sp, #12
	.cfi_def_cfa_offset 4
	@ sp needed
	ldr	pc, [sp], #4
.L100:
	.align	2
.L99:
	.word	m_nrf_sdh_enabled
	.word	m_nrf_sdh_continue
	.cfi_endproc
.LFE216:
	.size	nrf_sdh_disable_request, .-nrf_sdh_disable_request
	.section	.text.nrf_sdh_request_continue,"ax",%progbits
	.align	1
	.global	nrf_sdh_request_continue
	.syntax unified
	.thumb
	.thumb_func
	.type	nrf_sdh_request_continue, %function
nrf_sdh_request_continue:
.LFB217:
	.loc 1 301 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 3, -8
	.cfi_offset 14, -4
	.loc 1 302 9
	ldr	r3, .L105
	ldrb	r3, [r3]	@ zero_extendqisi2
	eor	r3, r3, #1
	uxtb	r3, r3
	.loc 1 302 8
	cmp	r3, #0
	beq	.L102
	.loc 1 304 16
	movs	r3, #8
	b	.L103
.L102:
	.loc 1 307 9
	ldr	r3, .L105+4
	ldrb	r3, [r3]	@ zero_extendqisi2
	.loc 1 307 8
	cmp	r3, #0
	beq	.L104
	.loc 1 309 16
	bl	nrf_sdh_disable_request
	mov	r3, r0
	b	.L103
.L104:
	.loc 1 313 16
	bl	nrf_sdh_enable_request
	mov	r3, r0
.L103:
	.loc 1 315 1
	mov	r0, r3
	pop	{r3, pc}
.L106:
	.align	2
.L105:
	.word	m_nrf_sdh_continue
	.word	m_nrf_sdh_enabled
	.cfi_endproc
.LFE217:
	.size	nrf_sdh_request_continue, .-nrf_sdh_request_continue
	.section	.text.nrf_sdh_is_enabled,"ax",%progbits
	.align	1
	.global	nrf_sdh_is_enabled
	.syntax unified
	.thumb
	.thumb_func
	.type	nrf_sdh_is_enabled, %function
nrf_sdh_is_enabled:
.LFB218:
	.loc 1 319 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.loc 1 320 12
	ldr	r3, .L109
	ldrb	r3, [r3]	@ zero_extendqisi2
	.loc 1 321 1
	mov	r0, r3
	bx	lr
.L110:
	.align	2
.L109:
	.word	m_nrf_sdh_enabled
	.cfi_endproc
.LFE218:
	.size	nrf_sdh_is_enabled, .-nrf_sdh_is_enabled
	.section	.text.nrf_sdh_suspend,"ax",%progbits
	.align	1
	.global	nrf_sdh_suspend
	.syntax unified
	.thumb
	.thumb_func
	.type	nrf_sdh_suspend, %function
nrf_sdh_suspend:
.LFB219:
	.loc 1 325 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 3, -8
	.cfi_offset 14, -4
	.loc 1 326 9
	ldr	r3, .L115
	ldrb	r3, [r3]	@ zero_extendqisi2
	eor	r3, r3, #1
	uxtb	r3, r3
	.loc 1 326 8
	cmp	r3, #0
	bne	.L114
	.loc 1 331 5
	bl	softdevice_evt_irq_disable
	.loc 1 332 25
	ldr	r3, .L115+4
	movs	r2, #1
	strb	r2, [r3]
	b	.L111
.L114:
	.loc 1 328 9
	nop
.L111:
	.loc 1 333 1
	pop	{r3, pc}
.L116:
	.align	2
.L115:
	.word	m_nrf_sdh_enabled
	.word	m_nrf_sdh_suspended
	.cfi_endproc
.LFE219:
	.size	nrf_sdh_suspend, .-nrf_sdh_suspend
	.section	.text.nrf_sdh_resume,"ax",%progbits
	.align	1
	.global	nrf_sdh_resume
	.syntax unified
	.thumb
	.thumb_func
	.type	nrf_sdh_resume, %function
nrf_sdh_resume:
.LFB220:
	.loc 1 337 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 3, -8
	.cfi_offset 14, -4
	.loc 1 338 10
	ldr	r3, .L122
	ldrb	r3, [r3]	@ zero_extendqisi2
	eor	r3, r3, #1
	uxtb	r3, r3
	.loc 1 338 8
	cmp	r3, #0
	bne	.L121
	.loc 1 338 36 discriminator 1
	ldr	r3, .L122+4
	ldrb	r3, [r3]	@ zero_extendqisi2
	eor	r3, r3, #1
	uxtb	r3, r3
	.loc 1 338 32 discriminator 1
	cmp	r3, #0
	bne	.L121
	.loc 1 348 5
	movs	r0, #22
	bl	__NVIC_SetPendingIRQ
	.loc 1 351 5
	bl	softdevices_evt_irq_enable
	.loc 1 353 25
	ldr	r3, .L122
	movs	r2, #0
	strb	r2, [r3]
	b	.L117
.L121:
	.loc 1 340 9
	nop
.L117:
	.loc 1 354 1
	pop	{r3, pc}
.L123:
	.align	2
.L122:
	.word	m_nrf_sdh_suspended
	.word	m_nrf_sdh_enabled
	.cfi_endproc
.LFE220:
	.size	nrf_sdh_resume, .-nrf_sdh_resume
	.section	.text.nrf_sdh_is_suspended,"ax",%progbits
	.align	1
	.global	nrf_sdh_is_suspended
	.syntax unified
	.thumb
	.thumb_func
	.type	nrf_sdh_is_suspended, %function
nrf_sdh_is_suspended:
.LFB221:
	.loc 1 358 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.loc 1 359 13
	ldr	r3, .L129
	ldrb	r3, [r3]	@ zero_extendqisi2
	eor	r3, r3, #1
	uxtb	r3, r3
	.loc 1 359 33
	cmp	r3, #0
	bne	.L125
	.loc 1 359 33 is_stmt 0 discriminator 2
	ldr	r3, .L129+4
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L126
.L125:
	.loc 1 359 33 discriminator 3
	movs	r3, #1
	.loc 1 359 33
	b	.L127
.L126:
	.loc 1 359 33 discriminator 4
	movs	r3, #0
.L127:
	.loc 1 359 33 discriminator 6
	and	r3, r3, #1
	uxtb	r3, r3
	.loc 1 360 1 is_stmt 1
	mov	r0, r3
	bx	lr
.L130:
	.align	2
.L129:
	.word	m_nrf_sdh_enabled
	.word	m_nrf_sdh_suspended
	.cfi_endproc
.LFE221:
	.size	nrf_sdh_is_suspended, .-nrf_sdh_is_suspended
	.section	.text.nrf_sdh_evts_poll,"ax",%progbits
	.align	1
	.global	nrf_sdh_evts_poll
	.syntax unified
	.thumb
	.thumb_func
	.type	nrf_sdh_evts_poll, %function
nrf_sdh_evts_poll:
.LFB222:
	.loc 1 364 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	.cfi_def_cfa_offset 4
	.cfi_offset 14, -4
	sub	sp, sp, #20
	.cfi_def_cfa_offset 24
	.loc 1 368 10
	mov	r3, sp
	ldr	r1, .L134
	mov	r0, r3
	bl	nrf_section_iter_init
	.loc 1 368 5
	b	.L132
.L133:
.LBB12:
	.loc 1 375 51
	mov	r3, sp
	mov	r0, r3
	bl	nrf_section_iter_get
	str	r0, [sp, #12]
	.loc 1 376 20
	ldr	r3, [sp, #12]
	ldr	r3, [r3]
	str	r3, [sp, #8]
	.loc 1 378 27
	ldr	r3, [sp, #12]
	ldr	r2, [r3, #4]
	.loc 1 378 9
	ldr	r3, [sp, #8]
	mov	r0, r2
	blx	r3
.LVL2:
.LBE12:
	.loc 1 370 10
	mov	r3, sp
	mov	r0, r3
	bl	nrf_section_iter_next
.L132:
	.loc 1 369 10
	mov	r3, sp
	mov	r0, r3
	bl	nrf_section_iter_get
	mov	r3, r0
	.loc 1 369 38 discriminator 1
	cmp	r3, #0
	bne	.L133
	.loc 1 380 1
	nop
	nop
	add	sp, sp, #20
	.cfi_def_cfa_offset 4
	@ sp needed
	ldr	pc, [sp], #4
.L135:
	.align	2
.L134:
	.word	sdh_stack_observers
	.cfi_endproc
.LFE222:
	.size	nrf_sdh_evts_poll, .-nrf_sdh_evts_poll
	.section	.text.SWI2_EGU2_IRQHandler,"ax",%progbits
	.align	1
	.global	SWI2_EGU2_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	SWI2_EGU2_IRQHandler, %function
SWI2_EGU2_IRQHandler:
.LFB223:
	.loc 1 386 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 3, -8
	.cfi_offset 14, -4
	.loc 1 387 5
	bl	nrf_sdh_evts_poll
	.loc 1 388 1
	nop
	pop	{r3, pc}
	.cfi_endproc
.LFE223:
	.size	SWI2_EGU2_IRQHandler, .-SWI2_EGU2_IRQHandler
	.text
.Letext0:
	.file 7 "C:/Program Files/SEGGER/SEGGER Embedded Studio 8.24/include/stdint.h"
	.file 8 "C:/Program Files/SEGGER/SEGGER Embedded Studio 8.24/include/string.h"
	.file 9 "../../../nRF5_SDK_14.2.0/components/libraries/util/sdk_errors.h"
	.file 10 "../../../nRF5_SDK_14.2.0/components/device/nrf52.h"
	.file 11 "C:\\Users\\tmoussa\\Desktop\\UWB\\DS-TWR decwave - indoor localization\\nRF5_SDK_14.2.0\\components\\softdevice\\common\\nrf_sdh.h"
	.file 12 "../../../nRF5_SDK_14.2.0/components/libraries/util/app_util_platform.h"
	.file 13 "../../../nRF5_SDK_14.2.0/components/libraries/util/app_error_weak.h"
	.section	.debug_info,"",%progbits
.Ldebug_info0:
	.4byte	0x1868
	.2byte	0x4
	.4byte	.Ldebug_abbrev0
	.byte	0x4
	.uleb128 0x1
	.4byte	.LASF346
	.byte	0xc
	.4byte	.LASF347
	.4byte	.LASF348
	.4byte	.Ldebug_ranges0+0
	.4byte	0
	.4byte	.Ldebug_line0
	.uleb128 0x2
	.byte	0x4
	.byte	0x5
	.ascii	"int\000"
	.uleb128 0x3
	.byte	0x1
	.byte	0x8
	.4byte	.LASF0
	.uleb128 0x3
	.byte	0x4
	.byte	0x7
	.4byte	.LASF1
	.uleb128 0x3
	.byte	0x1
	.byte	0x6
	.4byte	.LASF2
	.uleb128 0x4
	.4byte	.LASF5
	.byte	0x7
	.2byte	0x111
	.byte	0x29
	.4byte	0x53
	.uleb128 0x5
	.4byte	0x41
	.uleb128 0x3
	.byte	0x1
	.byte	0x8
	.4byte	.LASF3
	.uleb128 0x3
	.byte	0x2
	.byte	0x5
	.4byte	.LASF4
	.uleb128 0x4
	.4byte	.LASF6
	.byte	0x7
	.2byte	0x113
	.byte	0x29
	.4byte	0x6e
	.uleb128 0x3
	.byte	0x2
	.byte	0x7
	.4byte	.LASF7
	.uleb128 0x4
	.4byte	.LASF8
	.byte	0x7
	.2byte	0x114
	.byte	0x29
	.4byte	0x82
	.uleb128 0x3
	.byte	0x4
	.byte	0x5
	.4byte	.LASF9
	.uleb128 0x4
	.4byte	.LASF10
	.byte	0x7
	.2byte	0x115
	.byte	0x29
	.4byte	0xa5
	.uleb128 0x5
	.4byte	0x89
	.uleb128 0x6
	.4byte	0x96
	.uleb128 0x6
	.4byte	0x89
	.uleb128 0x3
	.byte	0x4
	.byte	0x7
	.4byte	.LASF11
	.uleb128 0x3
	.byte	0x8
	.byte	0x5
	.4byte	.LASF12
	.uleb128 0x3
	.byte	0x8
	.byte	0x7
	.4byte	.LASF13
	.uleb128 0x7
	.4byte	.LASF14
	.byte	0x8
	.byte	0x2e
	.byte	0x1d
	.4byte	0x33
	.uleb128 0x7
	.4byte	.LASF15
	.byte	0x9
	.byte	0x9d
	.byte	0x12
	.4byte	0x89
	.uleb128 0x3
	.byte	0x8
	.byte	0x4
	.4byte	.LASF16
	.uleb128 0x8
	.byte	0x5
	.byte	0x1
	.4byte	0x3a
	.byte	0xa
	.byte	0x4a
	.byte	0xe
	.4byte	0x202
	.uleb128 0x9
	.4byte	.LASF17
	.sleb128 -15
	.uleb128 0x9
	.4byte	.LASF18
	.sleb128 -14
	.uleb128 0x9
	.4byte	.LASF19
	.sleb128 -13
	.uleb128 0x9
	.4byte	.LASF20
	.sleb128 -12
	.uleb128 0x9
	.4byte	.LASF21
	.sleb128 -11
	.uleb128 0x9
	.4byte	.LASF22
	.sleb128 -10
	.uleb128 0x9
	.4byte	.LASF23
	.sleb128 -5
	.uleb128 0x9
	.4byte	.LASF24
	.sleb128 -4
	.uleb128 0x9
	.4byte	.LASF25
	.sleb128 -2
	.uleb128 0x9
	.4byte	.LASF26
	.sleb128 -1
	.uleb128 0xa
	.4byte	.LASF27
	.byte	0
	.uleb128 0xa
	.4byte	.LASF28
	.byte	0x1
	.uleb128 0xa
	.4byte	.LASF29
	.byte	0x2
	.uleb128 0xa
	.4byte	.LASF30
	.byte	0x3
	.uleb128 0xa
	.4byte	.LASF31
	.byte	0x4
	.uleb128 0xa
	.4byte	.LASF32
	.byte	0x5
	.uleb128 0xa
	.4byte	.LASF33
	.byte	0x6
	.uleb128 0xa
	.4byte	.LASF34
	.byte	0x7
	.uleb128 0xa
	.4byte	.LASF35
	.byte	0x8
	.uleb128 0xa
	.4byte	.LASF36
	.byte	0x9
	.uleb128 0xa
	.4byte	.LASF37
	.byte	0xa
	.uleb128 0xa
	.4byte	.LASF38
	.byte	0xb
	.uleb128 0xa
	.4byte	.LASF39
	.byte	0xc
	.uleb128 0xa
	.4byte	.LASF40
	.byte	0xd
	.uleb128 0xa
	.4byte	.LASF41
	.byte	0xe
	.uleb128 0xa
	.4byte	.LASF42
	.byte	0xf
	.uleb128 0xa
	.4byte	.LASF43
	.byte	0x10
	.uleb128 0xa
	.4byte	.LASF44
	.byte	0x11
	.uleb128 0xa
	.4byte	.LASF45
	.byte	0x12
	.uleb128 0xa
	.4byte	.LASF46
	.byte	0x13
	.uleb128 0xa
	.4byte	.LASF47
	.byte	0x14
	.uleb128 0xa
	.4byte	.LASF48
	.byte	0x15
	.uleb128 0xa
	.4byte	.LASF49
	.byte	0x16
	.uleb128 0xa
	.4byte	.LASF50
	.byte	0x17
	.uleb128 0xa
	.4byte	.LASF51
	.byte	0x18
	.uleb128 0xa
	.4byte	.LASF52
	.byte	0x19
	.uleb128 0xa
	.4byte	.LASF53
	.byte	0x1a
	.uleb128 0xa
	.4byte	.LASF54
	.byte	0x1b
	.uleb128 0xa
	.4byte	.LASF55
	.byte	0x1c
	.uleb128 0xa
	.4byte	.LASF56
	.byte	0x1d
	.uleb128 0xa
	.4byte	.LASF57
	.byte	0x20
	.uleb128 0xa
	.4byte	.LASF58
	.byte	0x21
	.uleb128 0xa
	.4byte	.LASF59
	.byte	0x22
	.uleb128 0xa
	.4byte	.LASF60
	.byte	0x23
	.uleb128 0xa
	.4byte	.LASF61
	.byte	0x24
	.uleb128 0xa
	.4byte	.LASF62
	.byte	0x25
	.uleb128 0xa
	.4byte	.LASF63
	.byte	0x26
	.byte	0
	.uleb128 0x7
	.4byte	.LASF64
	.byte	0xa
	.byte	0x7e
	.byte	0x3
	.4byte	0xd9
	.uleb128 0xb
	.2byte	0xe04
	.byte	0x2
	.2byte	0x19b
	.byte	0x9
	.4byte	0x2d8
	.uleb128 0xc
	.4byte	.LASF65
	.byte	0x2
	.2byte	0x19d
	.byte	0x12
	.4byte	0x2e8
	.byte	0
	.uleb128 0xc
	.4byte	.LASF66
	.byte	0x2
	.2byte	0x19e
	.byte	0x12
	.4byte	0x2ed
	.byte	0x20
	.uleb128 0xc
	.4byte	.LASF67
	.byte	0x2
	.2byte	0x19f
	.byte	0x12
	.4byte	0x2e8
	.byte	0x80
	.uleb128 0xc
	.4byte	.LASF68
	.byte	0x2
	.2byte	0x1a0
	.byte	0x12
	.4byte	0x2ed
	.byte	0xa0
	.uleb128 0xd
	.4byte	.LASF69
	.byte	0x2
	.2byte	0x1a1
	.byte	0x12
	.4byte	0x2e8
	.2byte	0x100
	.uleb128 0xd
	.4byte	.LASF70
	.byte	0x2
	.2byte	0x1a2
	.byte	0x12
	.4byte	0x2ed
	.2byte	0x120
	.uleb128 0xd
	.4byte	.LASF71
	.byte	0x2
	.2byte	0x1a3
	.byte	0x12
	.4byte	0x2e8
	.2byte	0x180
	.uleb128 0xd
	.4byte	.LASF72
	.byte	0x2
	.2byte	0x1a4
	.byte	0x12
	.4byte	0x2ed
	.2byte	0x1a0
	.uleb128 0xd
	.4byte	.LASF73
	.byte	0x2
	.2byte	0x1a5
	.byte	0x12
	.4byte	0x2e8
	.2byte	0x200
	.uleb128 0xd
	.4byte	.LASF74
	.byte	0x2
	.2byte	0x1a6
	.byte	0x12
	.4byte	0x2fd
	.2byte	0x220
	.uleb128 0xe
	.ascii	"IP\000"
	.byte	0x2
	.2byte	0x1a7
	.byte	0x12
	.4byte	0x31d
	.2byte	0x300
	.uleb128 0xd
	.4byte	.LASF75
	.byte	0x2
	.2byte	0x1a8
	.byte	0x12
	.4byte	0x322
	.2byte	0x3f0
	.uleb128 0xd
	.4byte	.LASF76
	.byte	0x2
	.2byte	0x1a9
	.byte	0x12
	.4byte	0x96
	.2byte	0xe00
	.byte	0
	.uleb128 0xf
	.4byte	0x96
	.4byte	0x2e8
	.uleb128 0x10
	.4byte	0x33
	.byte	0x7
	.byte	0
	.uleb128 0x5
	.4byte	0x2d8
	.uleb128 0xf
	.4byte	0x89
	.4byte	0x2fd
	.uleb128 0x10
	.4byte	0x33
	.byte	0x17
	.byte	0
	.uleb128 0xf
	.4byte	0x89
	.4byte	0x30d
	.uleb128 0x10
	.4byte	0x33
	.byte	0x37
	.byte	0
	.uleb128 0xf
	.4byte	0x4e
	.4byte	0x31d
	.uleb128 0x10
	.4byte	0x33
	.byte	0xef
	.byte	0
	.uleb128 0x5
	.4byte	0x30d
	.uleb128 0xf
	.4byte	0x89
	.4byte	0x333
	.uleb128 0x11
	.4byte	0x33
	.2byte	0x283
	.byte	0
	.uleb128 0x4
	.4byte	.LASF77
	.byte	0x2
	.2byte	0x1aa
	.byte	0x4
	.4byte	0x20e
	.uleb128 0x12
	.byte	0x8c
	.byte	0x2
	.2byte	0x1bd
	.byte	0x9
	.4byte	0x471
	.uleb128 0xc
	.4byte	.LASF78
	.byte	0x2
	.2byte	0x1bf
	.byte	0x12
	.4byte	0x9b
	.byte	0
	.uleb128 0xc
	.4byte	.LASF79
	.byte	0x2
	.2byte	0x1c0
	.byte	0x12
	.4byte	0x96
	.byte	0x4
	.uleb128 0xc
	.4byte	.LASF80
	.byte	0x2
	.2byte	0x1c1
	.byte	0x12
	.4byte	0x96
	.byte	0x8
	.uleb128 0xc
	.4byte	.LASF81
	.byte	0x2
	.2byte	0x1c2
	.byte	0x12
	.4byte	0x96
	.byte	0xc
	.uleb128 0x13
	.ascii	"SCR\000"
	.byte	0x2
	.2byte	0x1c3
	.byte	0x12
	.4byte	0x96
	.byte	0x10
	.uleb128 0x13
	.ascii	"CCR\000"
	.byte	0x2
	.2byte	0x1c4
	.byte	0x12
	.4byte	0x96
	.byte	0x14
	.uleb128 0x13
	.ascii	"SHP\000"
	.byte	0x2
	.2byte	0x1c5
	.byte	0x12
	.4byte	0x481
	.byte	0x18
	.uleb128 0xc
	.4byte	.LASF82
	.byte	0x2
	.2byte	0x1c6
	.byte	0x12
	.4byte	0x96
	.byte	0x24
	.uleb128 0xc
	.4byte	.LASF83
	.byte	0x2
	.2byte	0x1c7
	.byte	0x12
	.4byte	0x96
	.byte	0x28
	.uleb128 0xc
	.4byte	.LASF84
	.byte	0x2
	.2byte	0x1c8
	.byte	0x12
	.4byte	0x96
	.byte	0x2c
	.uleb128 0xc
	.4byte	.LASF85
	.byte	0x2
	.2byte	0x1c9
	.byte	0x12
	.4byte	0x96
	.byte	0x30
	.uleb128 0xc
	.4byte	.LASF86
	.byte	0x2
	.2byte	0x1ca
	.byte	0x12
	.4byte	0x96
	.byte	0x34
	.uleb128 0xc
	.4byte	.LASF87
	.byte	0x2
	.2byte	0x1cb
	.byte	0x12
	.4byte	0x96
	.byte	0x38
	.uleb128 0xc
	.4byte	.LASF88
	.byte	0x2
	.2byte	0x1cc
	.byte	0x12
	.4byte	0x96
	.byte	0x3c
	.uleb128 0x13
	.ascii	"PFR\000"
	.byte	0x2
	.2byte	0x1cd
	.byte	0x12
	.4byte	0x49b
	.byte	0x40
	.uleb128 0x13
	.ascii	"DFR\000"
	.byte	0x2
	.2byte	0x1ce
	.byte	0x12
	.4byte	0x9b
	.byte	0x48
	.uleb128 0x13
	.ascii	"ADR\000"
	.byte	0x2
	.2byte	0x1cf
	.byte	0x12
	.4byte	0x9b
	.byte	0x4c
	.uleb128 0xc
	.4byte	.LASF89
	.byte	0x2
	.2byte	0x1d0
	.byte	0x12
	.4byte	0x4b5
	.byte	0x50
	.uleb128 0xc
	.4byte	.LASF90
	.byte	0x2
	.2byte	0x1d1
	.byte	0x12
	.4byte	0x4cf
	.byte	0x60
	.uleb128 0xc
	.4byte	.LASF66
	.byte	0x2
	.2byte	0x1d2
	.byte	0x12
	.4byte	0x4d4
	.byte	0x74
	.uleb128 0xc
	.4byte	.LASF91
	.byte	0x2
	.2byte	0x1d3
	.byte	0x12
	.4byte	0x96
	.byte	0x88
	.byte	0
	.uleb128 0xf
	.4byte	0x4e
	.4byte	0x481
	.uleb128 0x10
	.4byte	0x33
	.byte	0xb
	.byte	0
	.uleb128 0x5
	.4byte	0x471
	.uleb128 0xf
	.4byte	0x9b
	.4byte	0x496
	.uleb128 0x10
	.4byte	0x33
	.byte	0x1
	.byte	0
	.uleb128 0x6
	.4byte	0x486
	.uleb128 0x5
	.4byte	0x496
	.uleb128 0xf
	.4byte	0x9b
	.4byte	0x4b0
	.uleb128 0x10
	.4byte	0x33
	.byte	0x3
	.byte	0
	.uleb128 0x6
	.4byte	0x4a0
	.uleb128 0x5
	.4byte	0x4b0
	.uleb128 0xf
	.4byte	0x9b
	.4byte	0x4ca
	.uleb128 0x10
	.4byte	0x33
	.byte	0x4
	.byte	0
	.uleb128 0x6
	.4byte	0x4ba
	.uleb128 0x5
	.4byte	0x4ca
	.uleb128 0xf
	.4byte	0x89
	.4byte	0x4e4
	.uleb128 0x10
	.4byte	0x33
	.byte	0x4
	.byte	0
	.uleb128 0x4
	.4byte	.LASF92
	.byte	0x2
	.2byte	0x1d4
	.byte	0x3
	.4byte	0x340
	.uleb128 0x14
	.byte	0x4
	.4byte	0x41
	.uleb128 0x15
	.byte	0x8
	.byte	0x4
	.byte	0x3d
	.byte	0x9
	.4byte	0x51b
	.uleb128 0x16
	.4byte	.LASF93
	.byte	0x4
	.byte	0x3f
	.byte	0xc
	.4byte	0x51b
	.byte	0
	.uleb128 0x16
	.4byte	.LASF94
	.byte	0x4
	.byte	0x40
	.byte	0xc
	.4byte	0x51b
	.byte	0x4
	.byte	0
	.uleb128 0x17
	.byte	0x4
	.uleb128 0x7
	.4byte	.LASF95
	.byte	0x4
	.byte	0x41
	.byte	0x3
	.4byte	0x4f7
	.uleb128 0x15
	.byte	0xc
	.byte	0x4
	.byte	0x45
	.byte	0x9
	.4byte	0x54d
	.uleb128 0x16
	.4byte	.LASF96
	.byte	0x4
	.byte	0x48
	.byte	0x1d
	.4byte	0x51d
	.byte	0
	.uleb128 0x16
	.4byte	.LASF97
	.byte	0x4
	.byte	0x52
	.byte	0x1d
	.4byte	0xba
	.byte	0x8
	.byte	0
	.uleb128 0x7
	.4byte	.LASF98
	.byte	0x4
	.byte	0x53
	.byte	0x3
	.4byte	0x529
	.uleb128 0x6
	.4byte	0x54d
	.uleb128 0x15
	.byte	0x8
	.byte	0x4
	.byte	0x57
	.byte	0x9
	.4byte	0x582
	.uleb128 0x16
	.4byte	.LASF99
	.byte	0x4
	.byte	0x59
	.byte	0x1f
	.4byte	0x582
	.byte	0
	.uleb128 0x16
	.4byte	.LASF100
	.byte	0x4
	.byte	0x62
	.byte	0x1f
	.4byte	0x51b
	.byte	0x4
	.byte	0
	.uleb128 0x14
	.byte	0x4
	.4byte	0x559
	.uleb128 0x7
	.4byte	.LASF101
	.byte	0x4
	.byte	0x63
	.byte	0x3
	.4byte	0x55e
	.uleb128 0x6
	.4byte	0x588
	.uleb128 0x8
	.byte	0x7
	.byte	0x1
	.4byte	0x53
	.byte	0xb
	.byte	0x5a
	.byte	0x1
	.4byte	0x5b4
	.uleb128 0xa
	.4byte	.LASF102
	.byte	0
	.uleb128 0xa
	.4byte	.LASF103
	.byte	0x1
	.byte	0
	.uleb128 0x7
	.4byte	.LASF104
	.byte	0xb
	.byte	0x5d
	.byte	0x3
	.4byte	0x599
	.uleb128 0x7
	.4byte	.LASF105
	.byte	0xb
	.byte	0x65
	.byte	0x10
	.4byte	0x5cc
	.uleb128 0x14
	.byte	0x4
	.4byte	0x5d2
	.uleb128 0x18
	.4byte	0x5e6
	.4byte	0x5e6
	.uleb128 0x19
	.4byte	0x5b4
	.uleb128 0x19
	.4byte	0x51b
	.byte	0
	.uleb128 0x3
	.byte	0x1
	.byte	0x2
	.4byte	.LASF106
	.uleb128 0x15
	.byte	0x8
	.byte	0xb
	.byte	0x68
	.byte	0x9
	.4byte	0x611
	.uleb128 0x16
	.4byte	.LASF107
	.byte	0xb
	.byte	0x6a
	.byte	0x1f
	.4byte	0x5c0
	.byte	0
	.uleb128 0x16
	.4byte	.LASF108
	.byte	0xb
	.byte	0x6b
	.byte	0x1f
	.4byte	0x51b
	.byte	0x4
	.byte	0
	.uleb128 0x6
	.4byte	0x5ed
	.uleb128 0x7
	.4byte	.LASF109
	.byte	0xb
	.byte	0x6c
	.byte	0x9
	.4byte	0x611
	.uleb128 0x8
	.byte	0x7
	.byte	0x1
	.4byte	0x53
	.byte	0xb
	.byte	0x8e
	.byte	0x1
	.4byte	0x649
	.uleb128 0xa
	.4byte	.LASF110
	.byte	0
	.uleb128 0xa
	.4byte	.LASF111
	.byte	0x1
	.uleb128 0xa
	.4byte	.LASF112
	.byte	0x2
	.uleb128 0xa
	.4byte	.LASF113
	.byte	0x3
	.byte	0
	.uleb128 0x7
	.4byte	.LASF114
	.byte	0xb
	.byte	0x93
	.byte	0x3
	.4byte	0x622
	.uleb128 0x7
	.4byte	.LASF115
	.byte	0xb
	.byte	0x96
	.byte	0x10
	.4byte	0x661
	.uleb128 0x14
	.byte	0x4
	.4byte	0x667
	.uleb128 0x1a
	.4byte	0x677
	.uleb128 0x19
	.4byte	0x649
	.uleb128 0x19
	.4byte	0x51b
	.byte	0
	.uleb128 0x15
	.byte	0x8
	.byte	0xb
	.byte	0x99
	.byte	0x9
	.4byte	0x69b
	.uleb128 0x16
	.4byte	.LASF107
	.byte	0xb
	.byte	0x9b
	.byte	0x23
	.4byte	0x655
	.byte	0
	.uleb128 0x16
	.4byte	.LASF108
	.byte	0xb
	.byte	0x9c
	.byte	0x23
	.4byte	0x51b
	.byte	0x4
	.byte	0
	.uleb128 0x6
	.4byte	0x677
	.uleb128 0x7
	.4byte	.LASF116
	.byte	0xb
	.byte	0x9d
	.byte	0x9
	.4byte	0x69b
	.uleb128 0x7
	.4byte	.LASF117
	.byte	0xb
	.byte	0xbb
	.byte	0x10
	.4byte	0x6b8
	.uleb128 0x14
	.byte	0x4
	.4byte	0x6be
	.uleb128 0x1a
	.4byte	0x6c9
	.uleb128 0x19
	.4byte	0x51b
	.byte	0
	.uleb128 0x15
	.byte	0x8
	.byte	0xb
	.byte	0xbe
	.byte	0x9
	.4byte	0x6ed
	.uleb128 0x16
	.4byte	.LASF107
	.byte	0xb
	.byte	0xc0
	.byte	0x21
	.4byte	0x6ac
	.byte	0
	.uleb128 0x16
	.4byte	.LASF108
	.byte	0xb
	.byte	0xc1
	.byte	0x21
	.4byte	0x51b
	.byte	0x4
	.byte	0
	.uleb128 0x6
	.4byte	0x6c9
	.uleb128 0x7
	.4byte	.LASF118
	.byte	0xb
	.byte	0xc2
	.byte	0x9
	.4byte	0x6ed
	.uleb128 0x1b
	.4byte	.LASF191
	.byte	0x7
	.byte	0x1
	.4byte	0x53
	.byte	0x5
	.byte	0x69
	.byte	0x6
	.4byte	0x813
	.uleb128 0xa
	.4byte	.LASF119
	.byte	0x20
	.uleb128 0xa
	.4byte	.LASF120
	.byte	0x21
	.uleb128 0xa
	.4byte	.LASF121
	.byte	0x22
	.uleb128 0xa
	.4byte	.LASF122
	.byte	0x23
	.uleb128 0xa
	.4byte	.LASF123
	.byte	0x24
	.uleb128 0xa
	.4byte	.LASF124
	.byte	0x25
	.uleb128 0xa
	.4byte	.LASF125
	.byte	0x26
	.uleb128 0xa
	.4byte	.LASF126
	.byte	0x27
	.uleb128 0xa
	.4byte	.LASF127
	.byte	0x28
	.uleb128 0xa
	.4byte	.LASF128
	.byte	0x29
	.uleb128 0xa
	.4byte	.LASF129
	.byte	0x2a
	.uleb128 0xa
	.4byte	.LASF130
	.byte	0x2b
	.uleb128 0xa
	.4byte	.LASF131
	.byte	0x2c
	.uleb128 0xa
	.4byte	.LASF132
	.byte	0x2d
	.uleb128 0xa
	.4byte	.LASF133
	.byte	0x2e
	.uleb128 0xa
	.4byte	.LASF134
	.byte	0x2f
	.uleb128 0xa
	.4byte	.LASF135
	.byte	0x30
	.uleb128 0xa
	.4byte	.LASF136
	.byte	0x31
	.uleb128 0xa
	.4byte	.LASF137
	.byte	0x32
	.uleb128 0xa
	.4byte	.LASF138
	.byte	0x33
	.uleb128 0xa
	.4byte	.LASF139
	.byte	0x34
	.uleb128 0xa
	.4byte	.LASF140
	.byte	0x35
	.uleb128 0xa
	.4byte	.LASF141
	.byte	0x36
	.uleb128 0xa
	.4byte	.LASF142
	.byte	0x37
	.uleb128 0xa
	.4byte	.LASF143
	.byte	0x38
	.uleb128 0xa
	.4byte	.LASF144
	.byte	0x39
	.uleb128 0xa
	.4byte	.LASF145
	.byte	0x3a
	.uleb128 0xa
	.4byte	.LASF146
	.byte	0x3b
	.uleb128 0xa
	.4byte	.LASF147
	.byte	0x3c
	.uleb128 0xa
	.4byte	.LASF148
	.byte	0x3d
	.uleb128 0xa
	.4byte	.LASF149
	.byte	0x3e
	.uleb128 0xa
	.4byte	.LASF150
	.byte	0x3f
	.uleb128 0xa
	.4byte	.LASF151
	.byte	0x40
	.uleb128 0xa
	.4byte	.LASF152
	.byte	0x41
	.uleb128 0xa
	.4byte	.LASF153
	.byte	0x42
	.uleb128 0xa
	.4byte	.LASF154
	.byte	0x43
	.uleb128 0xa
	.4byte	.LASF155
	.byte	0x44
	.uleb128 0xa
	.4byte	.LASF156
	.byte	0x45
	.uleb128 0xa
	.4byte	.LASF157
	.byte	0x46
	.uleb128 0xa
	.4byte	.LASF158
	.byte	0x47
	.uleb128 0xa
	.4byte	.LASF159
	.byte	0x48
	.uleb128 0xa
	.4byte	.LASF160
	.byte	0x49
	.uleb128 0xa
	.4byte	.LASF161
	.byte	0x4a
	.byte	0
	.uleb128 0x4
	.4byte	.LASF162
	.byte	0x5
	.2byte	0x129
	.byte	0x1a
	.4byte	0x4e
	.uleb128 0x12
	.byte	0xc
	.byte	0x5
	.2byte	0x12c
	.byte	0x9
	.4byte	0x863
	.uleb128 0xc
	.4byte	.LASF163
	.byte	0x5
	.2byte	0x12e
	.byte	0x11
	.4byte	0x41
	.byte	0
	.uleb128 0xc
	.4byte	.LASF164
	.byte	0x5
	.2byte	0x12f
	.byte	0x11
	.4byte	0x41
	.byte	0x1
	.uleb128 0xc
	.4byte	.LASF165
	.byte	0x5
	.2byte	0x130
	.byte	0x11
	.4byte	0x89
	.byte	0x4
	.uleb128 0xc
	.4byte	.LASF166
	.byte	0x5
	.2byte	0x131
	.byte	0x11
	.4byte	0x89
	.byte	0x8
	.byte	0
	.uleb128 0x4
	.4byte	.LASF167
	.byte	0x5
	.2byte	0x132
	.byte	0x3
	.4byte	0x820
	.uleb128 0x12
	.byte	0xc
	.byte	0x5
	.2byte	0x135
	.byte	0x9
	.4byte	0x8b3
	.uleb128 0xc
	.4byte	.LASF163
	.byte	0x5
	.2byte	0x137
	.byte	0x11
	.4byte	0x41
	.byte	0
	.uleb128 0xc
	.4byte	.LASF164
	.byte	0x5
	.2byte	0x138
	.byte	0x11
	.4byte	0x41
	.byte	0x1
	.uleb128 0xc
	.4byte	.LASF168
	.byte	0x5
	.2byte	0x139
	.byte	0x11
	.4byte	0x89
	.byte	0x4
	.uleb128 0xc
	.4byte	.LASF165
	.byte	0x5
	.2byte	0x13a
	.byte	0x11
	.4byte	0x89
	.byte	0x8
	.byte	0
	.uleb128 0x4
	.4byte	.LASF169
	.byte	0x5
	.2byte	0x13b
	.byte	0x3
	.4byte	0x870
	.uleb128 0x1c
	.byte	0xc
	.byte	0x5
	.2byte	0x141
	.byte	0x3
	.4byte	0x8e5
	.uleb128 0x1d
	.4byte	.LASF170
	.byte	0x5
	.2byte	0x143
	.byte	0x23
	.4byte	0x863
	.uleb128 0x1d
	.4byte	.LASF171
	.byte	0x5
	.2byte	0x144
	.byte	0x23
	.4byte	0x8b3
	.byte	0
	.uleb128 0x12
	.byte	0x10
	.byte	0x5
	.2byte	0x13e
	.byte	0x9
	.4byte	0x90c
	.uleb128 0xc
	.4byte	.LASF172
	.byte	0x5
	.2byte	0x140
	.byte	0x23
	.4byte	0x41
	.byte	0
	.uleb128 0xc
	.4byte	.LASF173
	.byte	0x5
	.2byte	0x145
	.byte	0x5
	.4byte	0x8c0
	.byte	0x4
	.byte	0
	.uleb128 0x4
	.4byte	.LASF174
	.byte	0x5
	.2byte	0x146
	.byte	0x3
	.4byte	0x8e5
	.uleb128 0x6
	.4byte	0x90c
	.uleb128 0x12
	.byte	0x4
	.byte	0x5
	.2byte	0x14e
	.byte	0x5
	.4byte	0x937
	.uleb128 0xc
	.4byte	.LASF175
	.byte	0x5
	.2byte	0x150
	.byte	0x1d
	.4byte	0x937
	.byte	0
	.byte	0
	.uleb128 0x14
	.byte	0x4
	.4byte	0x90c
	.uleb128 0x12
	.byte	0x4
	.byte	0x5
	.2byte	0x152
	.byte	0x5
	.4byte	0x956
	.uleb128 0xc
	.4byte	.LASF165
	.byte	0x5
	.2byte	0x154
	.byte	0x1d
	.4byte	0x89
	.byte	0
	.byte	0
	.uleb128 0x1c
	.byte	0x4
	.byte	0x5
	.2byte	0x14c
	.byte	0x3
	.4byte	0x97b
	.uleb128 0x1d
	.4byte	.LASF176
	.byte	0x5
	.2byte	0x151
	.byte	0x7
	.4byte	0x91e
	.uleb128 0x1d
	.4byte	.LASF177
	.byte	0x5
	.2byte	0x155
	.byte	0x7
	.4byte	0x93d
	.byte	0
	.uleb128 0x12
	.byte	0x8
	.byte	0x5
	.2byte	0x149
	.byte	0x9
	.4byte	0x9a2
	.uleb128 0xc
	.4byte	.LASF178
	.byte	0x5
	.2byte	0x14b
	.byte	0x19
	.4byte	0x41
	.byte	0
	.uleb128 0xc
	.4byte	.LASF173
	.byte	0x5
	.2byte	0x156
	.byte	0x5
	.4byte	0x956
	.byte	0x4
	.byte	0
	.uleb128 0x4
	.4byte	.LASF179
	.byte	0x5
	.2byte	0x157
	.byte	0x3
	.4byte	0x97b
	.uleb128 0x4
	.4byte	.LASF180
	.byte	0x5
	.2byte	0x165
	.byte	0x36
	.4byte	0x9bc
	.uleb128 0x14
	.byte	0x4
	.4byte	0x9c2
	.uleb128 0x18
	.4byte	0x9d1
	.4byte	0x9d1
	.uleb128 0x19
	.4byte	0x41
	.byte	0
	.uleb128 0x14
	.byte	0x4
	.4byte	0x9a2
	.uleb128 0x4
	.4byte	.LASF181
	.byte	0x5
	.2byte	0x168
	.byte	0x11
	.4byte	0x9e4
	.uleb128 0xf
	.4byte	0x41
	.4byte	0x9f4
	.uleb128 0x10
	.4byte	0x33
	.byte	0xf
	.byte	0
	.uleb128 0x4
	.4byte	.LASF182
	.byte	0x5
	.2byte	0x169
	.byte	0x11
	.4byte	0x9e4
	.uleb128 0x4
	.4byte	.LASF183
	.byte	0x5
	.2byte	0x16a
	.byte	0x11
	.4byte	0x9e4
	.uleb128 0x12
	.byte	0x30
	.byte	0x5
	.2byte	0x16d
	.byte	0x9
	.4byte	0xa43
	.uleb128 0x13
	.ascii	"key\000"
	.byte	0x5
	.2byte	0x16f
	.byte	0x18
	.4byte	0x9d7
	.byte	0
	.uleb128 0xc
	.4byte	.LASF184
	.byte	0x5
	.2byte	0x170
	.byte	0x18
	.4byte	0x9f4
	.byte	0x10
	.uleb128 0xc
	.4byte	.LASF185
	.byte	0x5
	.2byte	0x171
	.byte	0x18
	.4byte	0xa01
	.byte	0x20
	.byte	0
	.uleb128 0x4
	.4byte	.LASF186
	.byte	0x5
	.2byte	0x172
	.byte	0x3
	.4byte	0xa0e
	.uleb128 0x12
	.byte	0xc
	.byte	0x5
	.2byte	0x176
	.byte	0x9
	.4byte	0xa85
	.uleb128 0xc
	.4byte	.LASF187
	.byte	0x5
	.2byte	0x178
	.byte	0x1f
	.4byte	0xa85
	.byte	0
	.uleb128 0xc
	.4byte	.LASF188
	.byte	0x5
	.2byte	0x179
	.byte	0x1f
	.4byte	0xa8b
	.byte	0x4
	.uleb128 0xc
	.4byte	.LASF189
	.byte	0x5
	.2byte	0x17a
	.byte	0x1f
	.4byte	0xa91
	.byte	0x8
	.byte	0
	.uleb128 0x14
	.byte	0x4
	.4byte	0x9e4
	.uleb128 0x14
	.byte	0x4
	.4byte	0x9e4
	.uleb128 0x14
	.byte	0x4
	.4byte	0xa01
	.uleb128 0x4
	.4byte	.LASF190
	.byte	0x5
	.2byte	0x17b
	.byte	0x3
	.4byte	0xa50
	.uleb128 0x1b
	.4byte	.LASF192
	.byte	0x7
	.byte	0x1
	.4byte	0x53
	.byte	0x6
	.byte	0xb4
	.byte	0x6
	.4byte	0xad5
	.uleb128 0xa
	.4byte	.LASF193
	.byte	0x10
	.uleb128 0xa
	.4byte	.LASF194
	.byte	0x11
	.uleb128 0xa
	.4byte	.LASF195
	.byte	0x12
	.uleb128 0xa
	.4byte	.LASF196
	.byte	0x13
	.uleb128 0xa
	.4byte	.LASF197
	.byte	0x14
	.byte	0
	.uleb128 0x15
	.byte	0x4
	.byte	0x6
	.byte	0xe3
	.byte	0x9
	.4byte	0xb13
	.uleb128 0x16
	.4byte	.LASF198
	.byte	0x6
	.byte	0xe5
	.byte	0xb
	.4byte	0x41
	.byte	0
	.uleb128 0x16
	.4byte	.LASF199
	.byte	0x6
	.byte	0xe6
	.byte	0xb
	.4byte	0x41
	.byte	0x1
	.uleb128 0x16
	.4byte	.LASF200
	.byte	0x6
	.byte	0xed
	.byte	0xb
	.4byte	0x41
	.byte	0x2
	.uleb128 0x16
	.4byte	.LASF201
	.byte	0x6
	.byte	0xff
	.byte	0xb
	.4byte	0x41
	.byte	0x3
	.byte	0
	.uleb128 0x4
	.4byte	.LASF202
	.byte	0x6
	.2byte	0x101
	.byte	0x3
	.4byte	0xad5
	.uleb128 0x6
	.4byte	0xb13
	.uleb128 0x4
	.4byte	.LASF203
	.byte	0x6
	.2byte	0x113
	.byte	0x10
	.4byte	0xb32
	.uleb128 0x14
	.byte	0x4
	.4byte	0xb38
	.uleb128 0x1a
	.4byte	0xb4d
	.uleb128 0x19
	.4byte	0x89
	.uleb128 0x19
	.4byte	0x89
	.uleb128 0x19
	.4byte	0x89
	.byte	0
	.uleb128 0x8
	.byte	0x7
	.byte	0x1
	.4byte	0x53
	.byte	0xc
	.byte	0x5c
	.byte	0x1
	.4byte	0xb80
	.uleb128 0xa
	.4byte	.LASF204
	.byte	0
	.uleb128 0xa
	.4byte	.LASF205
	.byte	0x2
	.uleb128 0xa
	.4byte	.LASF206
	.byte	0x4
	.uleb128 0xa
	.4byte	.LASF207
	.byte	0x6
	.uleb128 0xa
	.4byte	.LASF208
	.byte	0x7
	.uleb128 0xa
	.4byte	.LASF209
	.byte	0xf
	.byte	0
	.uleb128 0x1e
	.4byte	.LASF210
	.byte	0x1
	.byte	0x4b
	.byte	0x1
	.4byte	0xb8c
	.uleb128 0x14
	.byte	0x4
	.4byte	0x616
	.uleb128 0x1e
	.4byte	.LASF211
	.byte	0x1
	.byte	0x4b
	.byte	0x1
	.4byte	0x51b
	.uleb128 0x1f
	.4byte	.LASF214
	.byte	0x1
	.byte	0x4b
	.byte	0x1
	.4byte	0x559
	.uleb128 0x5
	.byte	0x3
	.4byte	sdh_req_observers
	.uleb128 0x1e
	.4byte	.LASF212
	.byte	0x1
	.byte	0x4e
	.byte	0x1
	.4byte	0xbbc
	.uleb128 0x14
	.byte	0x4
	.4byte	0x6a0
	.uleb128 0x1e
	.4byte	.LASF213
	.byte	0x1
	.byte	0x4e
	.byte	0x1
	.4byte	0x51b
	.uleb128 0x1f
	.4byte	.LASF215
	.byte	0x1
	.byte	0x4e
	.byte	0x1
	.4byte	0x559
	.uleb128 0x5
	.byte	0x3
	.4byte	sdh_state_observers
	.uleb128 0x1e
	.4byte	.LASF216
	.byte	0x1
	.byte	0x51
	.byte	0x1
	.4byte	0xbec
	.uleb128 0x14
	.byte	0x4
	.4byte	0x6f2
	.uleb128 0x1e
	.4byte	.LASF217
	.byte	0x1
	.byte	0x51
	.byte	0x1
	.4byte	0x51b
	.uleb128 0x1f
	.4byte	.LASF218
	.byte	0x1
	.byte	0x51
	.byte	0x1
	.4byte	0x559
	.uleb128 0x5
	.byte	0x3
	.4byte	sdh_stack_observers
	.uleb128 0x1f
	.4byte	.LASF219
	.byte	0x1
	.byte	0x54
	.byte	0xd
	.4byte	0x5e6
	.uleb128 0x5
	.byte	0x3
	.4byte	m_nrf_sdh_enabled
	.uleb128 0x1f
	.4byte	.LASF220
	.byte	0x1
	.byte	0x55
	.byte	0xd
	.4byte	0x5e6
	.uleb128 0x5
	.byte	0x3
	.4byte	m_nrf_sdh_suspended
	.uleb128 0x1f
	.4byte	.LASF221
	.byte	0x1
	.byte	0x56
	.byte	0xd
	.4byte	0x5e6
	.uleb128 0x5
	.byte	0x3
	.4byte	m_nrf_sdh_continue
	.uleb128 0x20
	.4byte	.LASF222
	.byte	0xd
	.byte	0x4b
	.byte	0x6
	.4byte	0xc62
	.uleb128 0x19
	.4byte	0x89
	.uleb128 0x19
	.4byte	0x89
	.uleb128 0x19
	.4byte	0x89
	.byte	0
	.uleb128 0x20
	.4byte	.LASF223
	.byte	0x4
	.byte	0xb9
	.byte	0x6
	.4byte	0xc74
	.uleb128 0x19
	.4byte	0xc74
	.byte	0
	.uleb128 0x14
	.byte	0x4
	.4byte	0x588
	.uleb128 0x20
	.4byte	.LASF224
	.byte	0x4
	.byte	0xb2
	.byte	0x6
	.4byte	0xc91
	.uleb128 0x19
	.4byte	0xc74
	.uleb128 0x19
	.4byte	0x582
	.byte	0
	.uleb128 0x21
	.4byte	.LASF227
	.byte	0x1
	.2byte	0x181
	.byte	0x6
	.4byte	.LFB223
	.4byte	.LFE223-.LFB223
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x22
	.4byte	.LASF349
	.byte	0x1
	.2byte	0x16b
	.byte	0x6
	.4byte	.LFB222
	.4byte	.LFE222-.LFB222
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xcf6
	.uleb128 0x23
	.4byte	.LASF225
	.byte	0x1
	.2byte	0x16d
	.byte	0x18
	.4byte	0x588
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x24
	.4byte	.LBB12
	.4byte	.LBE12-.LBB12
	.uleb128 0x23
	.4byte	.LASF226
	.byte	0x1
	.2byte	0x174
	.byte	0x27
	.4byte	0xbec
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0x23
	.4byte	.LASF107
	.byte	0x1
	.2byte	0x175
	.byte	0x27
	.4byte	0x6ac
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.byte	0
	.byte	0
	.uleb128 0x25
	.4byte	.LASF230
	.byte	0x1
	.2byte	0x165
	.byte	0x6
	.4byte	0x5e6
	.4byte	.LFB221
	.4byte	.LFE221-.LFB221
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x21
	.4byte	.LASF228
	.byte	0x1
	.2byte	0x150
	.byte	0x6
	.4byte	.LFB220
	.4byte	.LFE220-.LFB220
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x21
	.4byte	.LASF229
	.byte	0x1
	.2byte	0x144
	.byte	0x6
	.4byte	.LFB219
	.4byte	.LFE219-.LFB219
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x25
	.4byte	.LASF231
	.byte	0x1
	.2byte	0x13e
	.byte	0x6
	.4byte	0x5e6
	.4byte	.LFB218
	.4byte	.LFE218-.LFB218
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x26
	.4byte	.LASF232
	.byte	0x1
	.2byte	0x12c
	.byte	0xc
	.4byte	0xc6
	.4byte	.LFB217
	.4byte	.LFE217-.LFB217
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x27
	.4byte	.LASF234
	.byte	0x1
	.2byte	0x105
	.byte	0xc
	.4byte	0xc6
	.4byte	.LFB216
	.4byte	.LFE216-.LFB216
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xd8d
	.uleb128 0x23
	.4byte	.LASF233
	.byte	0x1
	.2byte	0x107
	.byte	0x10
	.4byte	0xc6
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.byte	0
	.uleb128 0x28
	.4byte	.LASF235
	.byte	0x1
	.byte	0xc4
	.byte	0xc
	.4byte	0xc6
	.4byte	.LFB215
	.4byte	.LFE215-.LFB215
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xdc6
	.uleb128 0x1f
	.4byte	.LASF233
	.byte	0x1
	.byte	0xc6
	.byte	0x10
	.4byte	0xc6
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0x1f
	.4byte	.LASF236
	.byte	0x1
	.byte	0xd9
	.byte	0x1e
	.4byte	0xb20
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.byte	0
	.uleb128 0x29
	.4byte	.LASF237
	.byte	0x1
	.byte	0xae
	.byte	0xd
	.4byte	.LFB214
	.4byte	.LFE214-.LFB214
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x29
	.4byte	.LASF238
	.byte	0x1
	.byte	0xa1
	.byte	0xd
	.4byte	.LFB213
	.4byte	.LFE213-.LFB213
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x29
	.4byte	.LASF239
	.byte	0x1
	.byte	0x95
	.byte	0xd
	.4byte	.LFB212
	.4byte	.LFE212-.LFB212
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x2a
	.4byte	.LASF338
	.byte	0x1
	.byte	0x80
	.byte	0xd
	.4byte	.LFB211
	.4byte	.LFE211-.LFB211
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xe59
	.uleb128 0x2b
	.ascii	"evt\000"
	.byte	0x1
	.byte	0x80
	.byte	0x3b
	.4byte	0x649
	.uleb128 0x2
	.byte	0x91
	.sleb128 -25
	.uleb128 0x1f
	.4byte	.LASF225
	.byte	0x1
	.byte	0x82
	.byte	0x18
	.4byte	0x588
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x24
	.4byte	.LBB11
	.4byte	.LBE11-.LBB11
	.uleb128 0x1f
	.4byte	.LASF226
	.byte	0x1
	.byte	0x8a
	.byte	0x27
	.4byte	0xbbc
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0x1f
	.4byte	.LASF107
	.byte	0x1
	.byte	0x8b
	.byte	0x27
	.4byte	0x655
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.byte	0
	.byte	0
	.uleb128 0x2c
	.4byte	.LASF240
	.byte	0x1
	.byte	0x5d
	.byte	0x13
	.4byte	0xc6
	.4byte	.LFB210
	.4byte	.LFE210-.LFB210
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xeba
	.uleb128 0x2b
	.ascii	"req\000"
	.byte	0x1
	.byte	0x5d
	.byte	0x41
	.4byte	0x5b4
	.uleb128 0x2
	.byte	0x91
	.sleb128 -25
	.uleb128 0x1f
	.4byte	.LASF225
	.byte	0x1
	.byte	0x5f
	.byte	0x18
	.4byte	0x588
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x24
	.4byte	.LBB10
	.4byte	.LBE10-.LBB10
	.uleb128 0x1f
	.4byte	.LASF226
	.byte	0x1
	.byte	0x67
	.byte	0x25
	.4byte	0xb8c
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0x1f
	.4byte	.LASF107
	.byte	0x1
	.byte	0x68
	.byte	0x25
	.4byte	0x5c0
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.byte	0
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF241
	.byte	0x6
	.2byte	0x158
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB209
	.4byte	.LFE209-.LFB209
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xee5
	.uleb128 0x2e
	.4byte	.LASF242
	.byte	0x6
	.2byte	0x158
	.byte	0x1
	.4byte	0x89
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF243
	.byte	0x6
	.2byte	0x14e
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB208
	.4byte	.LFE208-.LFB208
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xf10
	.uleb128 0x2e
	.4byte	.LASF244
	.byte	0x6
	.2byte	0x14e
	.byte	0x1
	.4byte	0x4f1
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2f
	.4byte	.LASF250
	.byte	0x6
	.2byte	0x146
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB207
	.4byte	.LFE207-.LFB207
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x2d
	.4byte	.LASF245
	.byte	0x6
	.2byte	0x136
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB206
	.4byte	.LFE206-.LFB206
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xf61
	.uleb128 0x2e
	.4byte	.LASF246
	.byte	0x6
	.2byte	0x136
	.byte	0x1
	.4byte	0xf61
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2e
	.4byte	.LASF247
	.byte	0x6
	.2byte	0x136
	.byte	0x1
	.4byte	0xb25
	.uleb128 0x1
	.byte	0x51
	.byte	0
	.uleb128 0x14
	.byte	0x4
	.4byte	0xb20
	.uleb128 0x2d
	.4byte	.LASF248
	.byte	0x5
	.2byte	0x39a
	.byte	0x2
	.4byte	0x89
	.4byte	.LFB205
	.4byte	.LFE205-.LFB205
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xf92
	.uleb128 0x2e
	.4byte	.LASF249
	.byte	0x5
	.2byte	0x39a
	.byte	0x2
	.4byte	0xf92
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x14
	.byte	0x4
	.4byte	0x919
	.uleb128 0x2f
	.4byte	.LASF251
	.byte	0x5
	.2byte	0x37a
	.byte	0x2
	.4byte	0x89
	.4byte	.LFB204
	.4byte	.LFE204-.LFB204
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x2d
	.4byte	.LASF252
	.byte	0x5
	.2byte	0x36d
	.byte	0x2
	.4byte	0x89
	.4byte	.LFB203
	.4byte	.LFE203-.LFB203
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xfda
	.uleb128 0x2e
	.4byte	.LASF253
	.byte	0x5
	.2byte	0x36d
	.byte	0x2
	.4byte	0x9af
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF254
	.byte	0x5
	.2byte	0x357
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB202
	.4byte	.LFE202-.LFB202
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x1032
	.uleb128 0x2e
	.4byte	.LASF255
	.byte	0x5
	.2byte	0x357
	.byte	0x1
	.4byte	0x89
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2e
	.4byte	.LASF256
	.byte	0x5
	.2byte	0x357
	.byte	0x1
	.4byte	0x89
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2e
	.4byte	.LASF257
	.byte	0x5
	.2byte	0x357
	.byte	0x1
	.4byte	0x89
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2e
	.4byte	.LASF258
	.byte	0x5
	.2byte	0x357
	.byte	0x1
	.4byte	0x89
	.uleb128 0x1
	.byte	0x53
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF259
	.byte	0x5
	.2byte	0x345
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB201
	.4byte	.LFE201-.LFB201
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x105d
	.uleb128 0x2e
	.4byte	.LASF260
	.byte	0x5
	.2byte	0x345
	.byte	0x1
	.4byte	0x89
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF261
	.byte	0x5
	.2byte	0x327
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB200
	.4byte	.LFE200-.LFB200
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x10a6
	.uleb128 0x2e
	.4byte	.LASF262
	.byte	0x5
	.2byte	0x327
	.byte	0x1
	.4byte	0x10a6
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2e
	.4byte	.LASF263
	.byte	0x5
	.2byte	0x327
	.byte	0x1
	.4byte	0x10ac
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2e
	.4byte	.LASF264
	.byte	0x5
	.2byte	0x327
	.byte	0x1
	.4byte	0x89
	.uleb128 0x1
	.byte	0x52
	.byte	0
	.uleb128 0x14
	.byte	0x4
	.4byte	0x89
	.uleb128 0x14
	.byte	0x4
	.4byte	0xa0
	.uleb128 0x2d
	.4byte	.LASF265
	.byte	0x5
	.2byte	0x304
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB199
	.4byte	.LFE199-.LFB199
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x10dd
	.uleb128 0x2e
	.4byte	.LASF266
	.byte	0x5
	.2byte	0x304
	.byte	0x1
	.4byte	0x10dd
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x14
	.byte	0x4
	.4byte	0x75
	.uleb128 0x2d
	.4byte	.LASF267
	.byte	0x5
	.2byte	0x2f9
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB198
	.4byte	.LFE198-.LFB198
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x110e
	.uleb128 0x2e
	.4byte	.LASF268
	.byte	0x5
	.2byte	0x2f9
	.byte	0x1
	.4byte	0x10a6
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF269
	.byte	0x5
	.2byte	0x2ee
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB197
	.4byte	.LFE197-.LFB197
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x1148
	.uleb128 0x2e
	.4byte	.LASF270
	.byte	0x5
	.2byte	0x2ee
	.byte	0x1
	.4byte	0x41
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2e
	.4byte	.LASF271
	.byte	0x5
	.2byte	0x2ee
	.byte	0x1
	.4byte	0x1148
	.uleb128 0x1
	.byte	0x51
	.byte	0
	.uleb128 0x14
	.byte	0x4
	.4byte	0xa97
	.uleb128 0x2d
	.4byte	.LASF272
	.byte	0x5
	.2byte	0x2dd
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB196
	.4byte	.LFE196-.LFB196
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x1179
	.uleb128 0x2e
	.4byte	.LASF273
	.byte	0x5
	.2byte	0x2dd
	.byte	0x1
	.4byte	0x1179
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x14
	.byte	0x4
	.4byte	0xa43
	.uleb128 0x2d
	.4byte	.LASF274
	.byte	0x5
	.2byte	0x2cd
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB195
	.4byte	.LFE195-.LFB195
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x11b9
	.uleb128 0x2e
	.4byte	.LASF275
	.byte	0x5
	.2byte	0x2cd
	.byte	0x1
	.4byte	0x41
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2e
	.4byte	.LASF276
	.byte	0x5
	.2byte	0x2cd
	.byte	0x1
	.4byte	0x41
	.uleb128 0x1
	.byte	0x51
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF277
	.byte	0x5
	.2byte	0x2ae
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB194
	.4byte	.LFE194-.LFB194
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x11f3
	.uleb128 0x2e
	.4byte	.LASF278
	.byte	0x5
	.2byte	0x2ae
	.byte	0x1
	.4byte	0x41
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2e
	.4byte	.LASF279
	.byte	0x5
	.2byte	0x2ae
	.byte	0x1
	.4byte	0x10a6
	.uleb128 0x1
	.byte	0x51
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF280
	.byte	0x5
	.2byte	0x2a4
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB193
	.4byte	.LFE193-.LFB193
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x122d
	.uleb128 0x2e
	.4byte	.LASF278
	.byte	0x5
	.2byte	0x2a4
	.byte	0x1
	.4byte	0x41
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2e
	.4byte	.LASF281
	.byte	0x5
	.2byte	0x2a4
	.byte	0x1
	.4byte	0x89
	.uleb128 0x1
	.byte	0x51
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF282
	.byte	0x5
	.2byte	0x29a
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB192
	.4byte	.LFE192-.LFB192
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x1258
	.uleb128 0x2e
	.4byte	.LASF278
	.byte	0x5
	.2byte	0x29a
	.byte	0x1
	.4byte	0x41
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF283
	.byte	0x5
	.2byte	0x291
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB191
	.4byte	.LFE191-.LFB191
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x1283
	.uleb128 0x2e
	.4byte	.LASF278
	.byte	0x5
	.2byte	0x291
	.byte	0x1
	.4byte	0x41
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF284
	.byte	0x5
	.2byte	0x288
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB190
	.4byte	.LFE190-.LFB190
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x12cc
	.uleb128 0x2e
	.4byte	.LASF285
	.byte	0x5
	.2byte	0x288
	.byte	0x1
	.4byte	0x41
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2e
	.4byte	.LASF286
	.byte	0x5
	.2byte	0x288
	.byte	0x1
	.4byte	0x12cc
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2e
	.4byte	.LASF287
	.byte	0x5
	.2byte	0x288
	.byte	0x1
	.4byte	0x12cc
	.uleb128 0x1
	.byte	0x52
	.byte	0
	.uleb128 0x14
	.byte	0x4
	.4byte	0x12d3
	.uleb128 0x30
	.uleb128 0x5
	.4byte	0x12d2
	.uleb128 0x2d
	.4byte	.LASF288
	.byte	0x5
	.2byte	0x27d
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB189
	.4byte	.LFE189-.LFB189
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x1303
	.uleb128 0x2e
	.4byte	.LASF289
	.byte	0x5
	.2byte	0x27d
	.byte	0x1
	.4byte	0x89
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF290
	.byte	0x5
	.2byte	0x275
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB188
	.4byte	.LFE188-.LFB188
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x132e
	.uleb128 0x2e
	.4byte	.LASF291
	.byte	0x5
	.2byte	0x275
	.byte	0x1
	.4byte	0x89
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF292
	.byte	0x5
	.2byte	0x26d
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB187
	.4byte	.LFE187-.LFB187
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x1359
	.uleb128 0x2e
	.4byte	.LASF293
	.byte	0x5
	.2byte	0x26d
	.byte	0x1
	.4byte	0x10a6
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2f
	.4byte	.LASF294
	.byte	0x5
	.2byte	0x265
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB186
	.4byte	.LFE186-.LFB186
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x2d
	.4byte	.LASF295
	.byte	0x5
	.2byte	0x249
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB185
	.4byte	.LFE185-.LFB185
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x139b
	.uleb128 0x2e
	.4byte	.LASF296
	.byte	0x5
	.2byte	0x249
	.byte	0x1
	.4byte	0x10a6
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2f
	.4byte	.LASF297
	.byte	0x5
	.2byte	0x23e
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB184
	.4byte	.LFE184-.LFB184
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x2f
	.4byte	.LASF298
	.byte	0x5
	.2byte	0x233
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB183
	.4byte	.LFE183-.LFB183
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x2d
	.4byte	.LASF299
	.byte	0x5
	.2byte	0x227
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB182
	.4byte	.LFE182-.LFB182
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x13f4
	.uleb128 0x2e
	.4byte	.LASF300
	.byte	0x5
	.2byte	0x227
	.byte	0x1
	.4byte	0x41
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF301
	.byte	0x5
	.2byte	0x21c
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB181
	.4byte	.LFE181-.LFB181
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x142e
	.uleb128 0x2e
	.4byte	.LASF302
	.byte	0x5
	.2byte	0x21c
	.byte	0x1
	.4byte	0x89
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2e
	.4byte	.LASF303
	.byte	0x5
	.2byte	0x21c
	.byte	0x1
	.4byte	0x10a6
	.uleb128 0x1
	.byte	0x51
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF304
	.byte	0x5
	.2byte	0x213
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB180
	.4byte	.LFE180-.LFB180
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x1468
	.uleb128 0x2e
	.4byte	.LASF302
	.byte	0x5
	.2byte	0x213
	.byte	0x1
	.4byte	0x89
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2e
	.4byte	.LASF305
	.byte	0x5
	.2byte	0x213
	.byte	0x1
	.4byte	0x89
	.uleb128 0x1
	.byte	0x51
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF306
	.byte	0x5
	.2byte	0x20a
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB179
	.4byte	.LFE179-.LFB179
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x14a2
	.uleb128 0x2e
	.4byte	.LASF302
	.byte	0x5
	.2byte	0x20a
	.byte	0x1
	.4byte	0x89
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2e
	.4byte	.LASF305
	.byte	0x5
	.2byte	0x20a
	.byte	0x1
	.4byte	0x89
	.uleb128 0x1
	.byte	0x51
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF307
	.byte	0x5
	.2byte	0x201
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB178
	.4byte	.LFE178-.LFB178
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x14dc
	.uleb128 0x2e
	.4byte	.LASF308
	.byte	0x5
	.2byte	0x201
	.byte	0x1
	.4byte	0x41
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2e
	.4byte	.LASF309
	.byte	0x5
	.2byte	0x201
	.byte	0x1
	.4byte	0x10a6
	.uleb128 0x1
	.byte	0x51
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF310
	.byte	0x5
	.2byte	0x1f8
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB177
	.4byte	.LFE177-.LFB177
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x1516
	.uleb128 0x2e
	.4byte	.LASF308
	.byte	0x5
	.2byte	0x1f8
	.byte	0x1
	.4byte	0x41
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2e
	.4byte	.LASF311
	.byte	0x5
	.2byte	0x1f8
	.byte	0x1
	.4byte	0x89
	.uleb128 0x1
	.byte	0x51
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF312
	.byte	0x5
	.2byte	0x1ef
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB176
	.4byte	.LFE176-.LFB176
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x1550
	.uleb128 0x2e
	.4byte	.LASF308
	.byte	0x5
	.2byte	0x1ef
	.byte	0x1
	.4byte	0x41
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2e
	.4byte	.LASF313
	.byte	0x5
	.2byte	0x1ef
	.byte	0x1
	.4byte	0x89
	.uleb128 0x1
	.byte	0x51
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF314
	.byte	0x5
	.2byte	0x1e6
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB175
	.4byte	.LFE175-.LFB175
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x157b
	.uleb128 0x2e
	.4byte	.LASF315
	.byte	0x5
	.2byte	0x1e6
	.byte	0x1
	.4byte	0x41
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF316
	.byte	0x5
	.2byte	0x1dd
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB174
	.4byte	.LFE174-.LFB174
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x15a6
	.uleb128 0x2e
	.4byte	.LASF317
	.byte	0x5
	.2byte	0x1dd
	.byte	0x1
	.4byte	0x41
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2f
	.4byte	.LASF318
	.byte	0x5
	.2byte	0x1d2
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB173
	.4byte	.LFE173-.LFB173
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x2d
	.4byte	.LASF319
	.byte	0x5
	.2byte	0x1cc
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB172
	.4byte	.LFE172-.LFB172
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x15e8
	.uleb128 0x2e
	.4byte	.LASF320
	.byte	0x5
	.2byte	0x1cc
	.byte	0x1
	.4byte	0x41
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF321
	.byte	0x5
	.2byte	0x1c3
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB171
	.4byte	.LFE171-.LFB171
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x1613
	.uleb128 0x2e
	.4byte	.LASF322
	.byte	0x5
	.2byte	0x1c3
	.byte	0x1
	.4byte	0x89
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF323
	.byte	0x5
	.2byte	0x1bb
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB170
	.4byte	.LFE170-.LFB170
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x163e
	.uleb128 0x2e
	.4byte	.LASF324
	.byte	0x5
	.2byte	0x1bb
	.byte	0x1
	.4byte	0x10a6
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF325
	.byte	0x5
	.2byte	0x1b3
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB169
	.4byte	.LFE169-.LFB169
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x1678
	.uleb128 0x2e
	.4byte	.LASF326
	.byte	0x5
	.2byte	0x1b3
	.byte	0x1
	.4byte	0x4f1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2e
	.4byte	.LASF327
	.byte	0x5
	.2byte	0x1b3
	.byte	0x1
	.4byte	0x41
	.uleb128 0x1
	.byte	0x51
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF328
	.byte	0x5
	.2byte	0x1a9
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB168
	.4byte	.LFE168-.LFB168
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x16a3
	.uleb128 0x2e
	.4byte	.LASF329
	.byte	0x5
	.2byte	0x1a9
	.byte	0x1
	.4byte	0x4f1
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF330
	.byte	0x5
	.2byte	0x1a1
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB167
	.4byte	.LFE167-.LFB167
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x16ce
	.uleb128 0x2e
	.4byte	.LASF331
	.byte	0x5
	.2byte	0x1a1
	.byte	0x1
	.4byte	0x4f1
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF332
	.byte	0x5
	.2byte	0x199
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB166
	.4byte	.LFE166-.LFB166
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x16f9
	.uleb128 0x2e
	.4byte	.LASF333
	.byte	0x5
	.2byte	0x199
	.byte	0x1
	.4byte	0x16f9
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x14
	.byte	0x4
	.4byte	0x813
	.uleb128 0x2d
	.4byte	.LASF334
	.byte	0x5
	.2byte	0x191
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB165
	.4byte	.LFE165-.LFB165
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x172a
	.uleb128 0x2e
	.4byte	.LASF333
	.byte	0x5
	.2byte	0x191
	.byte	0x1
	.4byte	0x16f9
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF335
	.byte	0x5
	.2byte	0x188
	.byte	0x1
	.4byte	0x89
	.4byte	.LFB164
	.4byte	.LFE164-.LFB164
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x1755
	.uleb128 0x2e
	.4byte	.LASF333
	.byte	0x5
	.2byte	0x188
	.byte	0x1
	.4byte	0x16f9
	.uleb128 0x1
	.byte	0x50
	.byte	0
	.uleb128 0x31
	.4byte	.LASF336
	.byte	0x4
	.byte	0xc2
	.byte	0x16
	.4byte	0x51b
	.4byte	.LFB163
	.4byte	.LFE163-.LFB163
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x177f
	.uleb128 0x32
	.4byte	.LASF337
	.byte	0x4
	.byte	0xc2
	.byte	0x46
	.4byte	0x177f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -4
	.byte	0
	.uleb128 0x14
	.byte	0x4
	.4byte	0x594
	.uleb128 0x33
	.4byte	.LASF339
	.byte	0x2
	.2byte	0x716
	.byte	0x16
	.4byte	.LFB128
	.4byte	.LFE128-.LFB128
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x17bd
	.uleb128 0x2e
	.4byte	.LASF340
	.byte	0x2
	.2byte	0x716
	.byte	0x33
	.4byte	0x202
	.uleb128 0x2
	.byte	0x91
	.sleb128 -1
	.uleb128 0x2e
	.4byte	.LASF164
	.byte	0x2
	.2byte	0x716
	.byte	0x42
	.4byte	0x89
	.uleb128 0x2
	.byte	0x91
	.sleb128 -8
	.byte	0
	.uleb128 0x33
	.4byte	.LASF341
	.byte	0x2
	.2byte	0x6e0
	.byte	0x16
	.4byte	.LFB125
	.4byte	.LFE125-.LFB125
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x17e5
	.uleb128 0x2e
	.4byte	.LASF340
	.byte	0x2
	.2byte	0x6e0
	.byte	0x35
	.4byte	0x202
	.uleb128 0x2
	.byte	0x91
	.sleb128 -1
	.byte	0
	.uleb128 0x33
	.4byte	.LASF342
	.byte	0x2
	.2byte	0x6ba
	.byte	0x16
	.4byte	.LFB123
	.4byte	.LFE123-.LFB123
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x182f
	.uleb128 0x2e
	.4byte	.LASF340
	.byte	0x2
	.2byte	0x6ba
	.byte	0x32
	.4byte	0x202
	.uleb128 0x2
	.byte	0x91
	.sleb128 -1
	.uleb128 0x34
	.4byte	0x1857
	.4byte	.LBB6
	.4byte	.LBE6-.LBB6
	.byte	0x2
	.2byte	0x6bf
	.byte	0x5
	.uleb128 0x34
	.4byte	0x1861
	.4byte	.LBB8
	.4byte	.LBE8-.LBB8
	.byte	0x2
	.2byte	0x6c0
	.byte	0x5
	.byte	0
	.uleb128 0x33
	.4byte	.LASF343
	.byte	0x2
	.2byte	0x694
	.byte	0x16
	.4byte	.LFB121
	.4byte	.LFE121-.LFB121
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x1857
	.uleb128 0x2e
	.4byte	.LASF340
	.byte	0x2
	.2byte	0x694
	.byte	0x31
	.4byte	0x202
	.uleb128 0x2
	.byte	0x91
	.sleb128 -1
	.byte	0
	.uleb128 0x35
	.4byte	.LASF344
	.byte	0x3
	.2byte	0x10d
	.byte	0x1b
	.byte	0x3
	.uleb128 0x35
	.4byte	.LASF345
	.byte	0x3
	.2byte	0x102
	.byte	0x1b
	.byte	0x3
	.byte	0
	.section	.debug_abbrev,"",%progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0xe
	.uleb128 0x13
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1b
	.uleb128 0xe
	.uleb128 0x2134
	.uleb128 0x19
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x10
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x35
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x4
	.byte	0x1
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0x28
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1c
	.uleb128 0xd
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0x28
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1c
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x13
	.byte	0x1
	.uleb128 0xb
	.uleb128 0x5
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x11
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0x13
	.byte	0x1
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0x13
	.byte	0x1
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x17
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x18
	.uleb128 0x15
	.byte	0x1
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x19
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1a
	.uleb128 0x15
	.byte	0x1
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1b
	.uleb128 0x4
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1c
	.uleb128 0x17
	.byte	0x1
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1d
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1e
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x1f
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x20
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x21
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x2116
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x22
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x2116
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x23
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x24
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.byte	0
	.byte	0
	.uleb128 0x25
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x2117
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x26
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x2116
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x27
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x2116
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x28
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x2116
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x29
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x2116
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x2a
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x2116
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2b
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x2c
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x2116
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2d
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x2117
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2e
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x2f
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x2117
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x30
	.uleb128 0x26
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x31
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x2117
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x32
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x33
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x2117
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x34
	.uleb128 0x1d
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x58
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0x5
	.uleb128 0x57
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x35
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x20
	.uleb128 0xb
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_pubnames,"",%progbits
	.4byte	0x1199
	.2byte	0x2
	.4byte	.Ldebug_info0
	.4byte	0x186c
	.4byte	0xe7
	.ascii	"Reset_IRQn\000"
	.4byte	0xed
	.ascii	"NonMaskableInt_IRQn\000"
	.4byte	0xf3
	.ascii	"HardFault_IRQn\000"
	.4byte	0xf9
	.ascii	"MemoryManagement_IRQn\000"
	.4byte	0xff
	.ascii	"BusFault_IRQn\000"
	.4byte	0x105
	.ascii	"UsageFault_IRQn\000"
	.4byte	0x10b
	.ascii	"SVCall_IRQn\000"
	.4byte	0x111
	.ascii	"DebugMonitor_IRQn\000"
	.4byte	0x117
	.ascii	"PendSV_IRQn\000"
	.4byte	0x11d
	.ascii	"SysTick_IRQn\000"
	.4byte	0x123
	.ascii	"POWER_CLOCK_IRQn\000"
	.4byte	0x129
	.ascii	"RADIO_IRQn\000"
	.4byte	0x12f
	.ascii	"UARTE0_UART0_IRQn\000"
	.4byte	0x135
	.ascii	"SPIM0_SPIS0_TWIM0_TWIS0_SPI0_TWI0_IRQn\000"
	.4byte	0x13b
	.ascii	"SPIM1_SPIS1_TWIM1_TWIS1_SPI1_TWI1_IRQn\000"
	.4byte	0x141
	.ascii	"NFCT_IRQn\000"
	.4byte	0x147
	.ascii	"GPIOTE_IRQn\000"
	.4byte	0x14d
	.ascii	"SAADC_IRQn\000"
	.4byte	0x153
	.ascii	"TIMER0_IRQn\000"
	.4byte	0x159
	.ascii	"TIMER1_IRQn\000"
	.4byte	0x15f
	.ascii	"TIMER2_IRQn\000"
	.4byte	0x165
	.ascii	"RTC0_IRQn\000"
	.4byte	0x16b
	.ascii	"TEMP_IRQn\000"
	.4byte	0x171
	.ascii	"RNG_IRQn\000"
	.4byte	0x177
	.ascii	"ECB_IRQn\000"
	.4byte	0x17d
	.ascii	"CCM_AAR_IRQn\000"
	.4byte	0x183
	.ascii	"WDT_IRQn\000"
	.4byte	0x189
	.ascii	"RTC1_IRQn\000"
	.4byte	0x18f
	.ascii	"QDEC_IRQn\000"
	.4byte	0x195
	.ascii	"COMP_LPCOMP_IRQn\000"
	.4byte	0x19b
	.ascii	"SWI0_EGU0_IRQn\000"
	.4byte	0x1a1
	.ascii	"SWI1_EGU1_IRQn\000"
	.4byte	0x1a7
	.ascii	"SWI2_EGU2_IRQn\000"
	.4byte	0x1ad
	.ascii	"SWI3_EGU3_IRQn\000"
	.4byte	0x1b3
	.ascii	"SWI4_EGU4_IRQn\000"
	.4byte	0x1b9
	.ascii	"SWI5_EGU5_IRQn\000"
	.4byte	0x1bf
	.ascii	"TIMER3_IRQn\000"
	.4byte	0x1c5
	.ascii	"TIMER4_IRQn\000"
	.4byte	0x1cb
	.ascii	"PWM0_IRQn\000"
	.4byte	0x1d1
	.ascii	"PDM_IRQn\000"
	.4byte	0x1d7
	.ascii	"MWU_IRQn\000"
	.4byte	0x1dd
	.ascii	"PWM1_IRQn\000"
	.4byte	0x1e3
	.ascii	"PWM2_IRQn\000"
	.4byte	0x1e9
	.ascii	"SPIM2_SPIS2_SPI2_IRQn\000"
	.4byte	0x1ef
	.ascii	"RTC2_IRQn\000"
	.4byte	0x1f5
	.ascii	"I2S_IRQn\000"
	.4byte	0x1fb
	.ascii	"FPU_IRQn\000"
	.4byte	0x5a7
	.ascii	"NRF_SDH_EVT_ENABLE_REQUEST\000"
	.4byte	0x5ad
	.ascii	"NRF_SDH_EVT_DISABLE_REQUEST\000"
	.4byte	0x630
	.ascii	"NRF_SDH_EVT_STATE_ENABLE_PREPARE\000"
	.4byte	0x636
	.ascii	"NRF_SDH_EVT_STATE_ENABLED\000"
	.4byte	0x63c
	.ascii	"NRF_SDH_EVT_STATE_DISABLE_PREPARE\000"
	.4byte	0x642
	.ascii	"NRF_SDH_EVT_STATE_DISABLED\000"
	.4byte	0x710
	.ascii	"SD_PPI_CHANNEL_ENABLE_GET\000"
	.4byte	0x716
	.ascii	"SD_PPI_CHANNEL_ENABLE_SET\000"
	.4byte	0x71c
	.ascii	"SD_PPI_CHANNEL_ENABLE_CLR\000"
	.4byte	0x722
	.ascii	"SD_PPI_CHANNEL_ASSIGN\000"
	.4byte	0x728
	.ascii	"SD_PPI_GROUP_TASK_ENABLE\000"
	.4byte	0x72e
	.ascii	"SD_PPI_GROUP_TASK_DISABLE\000"
	.4byte	0x734
	.ascii	"SD_PPI_GROUP_ASSIGN\000"
	.4byte	0x73a
	.ascii	"SD_PPI_GROUP_GET\000"
	.4byte	0x740
	.ascii	"SD_FLASH_PAGE_ERASE\000"
	.4byte	0x746
	.ascii	"SD_FLASH_WRITE\000"
	.4byte	0x74c
	.ascii	"SD_FLASH_PROTECT\000"
	.4byte	0x752
	.ascii	"SD_MUTEX_NEW\000"
	.4byte	0x758
	.ascii	"SD_MUTEX_ACQUIRE\000"
	.4byte	0x75e
	.ascii	"SD_MUTEX_RELEASE\000"
	.4byte	0x764
	.ascii	"SD_RAND_APPLICATION_POOL_CAPACITY_GET\000"
	.4byte	0x76a
	.ascii	"SD_RAND_APPLICATION_BYTES_AVAILABLE_GET\000"
	.4byte	0x770
	.ascii	"SD_RAND_APPLICATION_VECTOR_GET\000"
	.4byte	0x776
	.ascii	"SD_POWER_MODE_SET\000"
	.4byte	0x77c
	.ascii	"SD_POWER_SYSTEM_OFF\000"
	.4byte	0x782
	.ascii	"SD_POWER_RESET_REASON_GET\000"
	.4byte	0x788
	.ascii	"SD_POWER_RESET_REASON_CLR\000"
	.4byte	0x78e
	.ascii	"SD_POWER_POF_ENABLE\000"
	.4byte	0x794
	.ascii	"SD_POWER_POF_THRESHOLD_SET\000"
	.4byte	0x79a
	.ascii	"SD_POWER_RAM_POWER_SET\000"
	.4byte	0x7a0
	.ascii	"SD_POWER_RAM_POWER_CLR\000"
	.4byte	0x7a6
	.ascii	"SD_POWER_RAM_POWER_GET\000"
	.4byte	0x7ac
	.ascii	"SD_POWER_GPREGRET_SET\000"
	.4byte	0x7b2
	.ascii	"SD_POWER_GPREGRET_CLR\000"
	.4byte	0x7b8
	.ascii	"SD_POWER_GPREGRET_GET\000"
	.4byte	0x7be
	.ascii	"SD_POWER_DCDC_MODE_SET\000"
	.4byte	0x7c4
	.ascii	"SD_APP_EVT_WAIT\000"
	.4byte	0x7ca
	.ascii	"SD_CLOCK_HFCLK_REQUEST\000"
	.4byte	0x7d0
	.ascii	"SD_CLOCK_HFCLK_RELEASE\000"
	.4byte	0x7d6
	.ascii	"SD_CLOCK_HFCLK_IS_RUNNING\000"
	.4byte	0x7dc
	.ascii	"SD_RADIO_NOTIFICATION_CFG_SET\000"
	.4byte	0x7e2
	.ascii	"SD_ECB_BLOCK_ENCRYPT\000"
	.4byte	0x7e8
	.ascii	"SD_ECB_BLOCKS_ENCRYPT\000"
	.4byte	0x7ee
	.ascii	"SD_RADIO_SESSION_OPEN\000"
	.4byte	0x7f4
	.ascii	"SD_RADIO_SESSION_CLOSE\000"
	.4byte	0x7fa
	.ascii	"SD_RADIO_REQUEST\000"
	.4byte	0x800
	.ascii	"SD_EVT_GET\000"
	.4byte	0x806
	.ascii	"SD_TEMP_GET\000"
	.4byte	0x80c
	.ascii	"SVC_SOC_LAST\000"
	.4byte	0xab6
	.ascii	"SD_SOFTDEVICE_ENABLE\000"
	.4byte	0xabc
	.ascii	"SD_SOFTDEVICE_DISABLE\000"
	.4byte	0xac2
	.ascii	"SD_SOFTDEVICE_IS_ENABLED\000"
	.4byte	0xac8
	.ascii	"SD_SOFTDEVICE_VECTOR_TABLE_BASE_SET\000"
	.4byte	0xace
	.ascii	"SVC_SDM_LAST\000"
	.4byte	0xb5b
	.ascii	"APP_IRQ_PRIORITY_HIGHEST\000"
	.4byte	0xb61
	.ascii	"APP_IRQ_PRIORITY_HIGH\000"
	.4byte	0xb67
	.ascii	"APP_IRQ_PRIORITY_MID\000"
	.4byte	0xb6d
	.ascii	"APP_IRQ_PRIORITY_LOW\000"
	.4byte	0xb73
	.ascii	"APP_IRQ_PRIORITY_LOWEST\000"
	.4byte	0xb79
	.ascii	"APP_IRQ_PRIORITY_THREAD\000"
	.4byte	0xb9e
	.ascii	"sdh_req_observers\000"
	.4byte	0xbce
	.ascii	"sdh_state_observers\000"
	.4byte	0xbfe
	.ascii	"sdh_stack_observers\000"
	.4byte	0xc10
	.ascii	"m_nrf_sdh_enabled\000"
	.4byte	0xc22
	.ascii	"m_nrf_sdh_suspended\000"
	.4byte	0xc34
	.ascii	"m_nrf_sdh_continue\000"
	.4byte	0xc10
	.ascii	"m_nrf_sdh_enabled\000"
	.4byte	0xc22
	.ascii	"m_nrf_sdh_suspended\000"
	.4byte	0xc34
	.ascii	"m_nrf_sdh_continue\000"
	.4byte	0xc46
	.ascii	"app_error_fault_handler\000"
	.4byte	0xc62
	.ascii	"nrf_section_iter_next\000"
	.4byte	0xc7a
	.ascii	"nrf_section_iter_init\000"
	.4byte	0xc91
	.ascii	"SWI2_EGU2_IRQHandler\000"
	.4byte	0xca4
	.ascii	"nrf_sdh_evts_poll\000"
	.4byte	0xcf6
	.ascii	"nrf_sdh_is_suspended\000"
	.4byte	0xd0d
	.ascii	"nrf_sdh_resume\000"
	.4byte	0xd20
	.ascii	"nrf_sdh_suspend\000"
	.4byte	0xd33
	.ascii	"nrf_sdh_is_enabled\000"
	.4byte	0xd4a
	.ascii	"nrf_sdh_request_continue\000"
	.4byte	0xd61
	.ascii	"nrf_sdh_disable_request\000"
	.4byte	0xd8d
	.ascii	"nrf_sdh_enable_request\000"
	.4byte	0xdc6
	.ascii	"swi_interrupt_priority_workaround\000"
	.4byte	0xdd8
	.ascii	"softdevice_evt_irq_disable\000"
	.4byte	0xdea
	.ascii	"softdevices_evt_irq_enable\000"
	.4byte	0xdfc
	.ascii	"sdh_state_observer_notify\000"
	.4byte	0xe59
	.ascii	"sdh_request_observer_notify\000"
	.4byte	0xeba
	.ascii	"sd_softdevice_vector_table_base_set\000"
	.4byte	0xee5
	.ascii	"sd_softdevice_is_enabled\000"
	.4byte	0xf10
	.ascii	"sd_softdevice_disable\000"
	.4byte	0xf27
	.ascii	"sd_softdevice_enable\000"
	.4byte	0xf67
	.ascii	"sd_radio_request\000"
	.4byte	0xf98
	.ascii	"sd_radio_session_close\000"
	.4byte	0xfaf
	.ascii	"sd_radio_session_open\000"
	.4byte	0xfda
	.ascii	"sd_flash_protect\000"
	.4byte	0x1032
	.ascii	"sd_flash_page_erase\000"
	.4byte	0x105d
	.ascii	"sd_flash_write\000"
	.4byte	0x10b2
	.ascii	"sd_temp_get\000"
	.4byte	0x10e3
	.ascii	"sd_evt_get\000"
	.4byte	0x110e
	.ascii	"sd_ecb_blocks_encrypt\000"
	.4byte	0x114e
	.ascii	"sd_ecb_block_encrypt\000"
	.4byte	0x117f
	.ascii	"sd_radio_notification_cfg_set\000"
	.4byte	0x11b9
	.ascii	"sd_ppi_group_get\000"
	.4byte	0x11f3
	.ascii	"sd_ppi_group_assign\000"
	.4byte	0x122d
	.ascii	"sd_ppi_group_task_disable\000"
	.4byte	0x1258
	.ascii	"sd_ppi_group_task_enable\000"
	.4byte	0x1283
	.ascii	"sd_ppi_channel_assign\000"
	.4byte	0x12d8
	.ascii	"sd_ppi_channel_enable_clr\000"
	.4byte	0x1303
	.ascii	"sd_ppi_channel_enable_set\000"
	.4byte	0x132e
	.ascii	"sd_ppi_channel_enable_get\000"
	.4byte	0x1359
	.ascii	"sd_app_evt_wait\000"
	.4byte	0x1370
	.ascii	"sd_clock_hfclk_is_running\000"
	.4byte	0x139b
	.ascii	"sd_clock_hfclk_release\000"
	.4byte	0x13b2
	.ascii	"sd_clock_hfclk_request\000"
	.4byte	0x13c9
	.ascii	"sd_power_dcdc_mode_set\000"
	.4byte	0x13f4
	.ascii	"sd_power_gpregret_get\000"
	.4byte	0x142e
	.ascii	"sd_power_gpregret_clr\000"
	.4byte	0x1468
	.ascii	"sd_power_gpregret_set\000"
	.4byte	0x14a2
	.ascii	"sd_power_ram_power_get\000"
	.4byte	0x14dc
	.ascii	"sd_power_ram_power_clr\000"
	.4byte	0x1516
	.ascii	"sd_power_ram_power_set\000"
	.4byte	0x1550
	.ascii	"sd_power_pof_threshold_set\000"
	.4byte	0x157b
	.ascii	"sd_power_pof_enable\000"
	.4byte	0x15a6
	.ascii	"sd_power_system_off\000"
	.4byte	0x15bd
	.ascii	"sd_power_mode_set\000"
	.4byte	0x15e8
	.ascii	"sd_power_reset_reason_clr\000"
	.4byte	0x1613
	.ascii	"sd_power_reset_reason_get\000"
	.4byte	0x163e
	.ascii	"sd_rand_application_vector_get\000"
	.4byte	0x1678
	.ascii	"sd_rand_application_bytes_available_get\000"
	.4byte	0x16a3
	.ascii	"sd_rand_application_pool_capacity_get\000"
	.4byte	0x16ce
	.ascii	"sd_mutex_release\000"
	.4byte	0x16ff
	.ascii	"sd_mutex_acquire\000"
	.4byte	0x172a
	.ascii	"sd_mutex_new\000"
	.4byte	0x1755
	.ascii	"nrf_section_iter_get\000"
	.4byte	0x1785
	.ascii	"__NVIC_SetPriority\000"
	.4byte	0x17bd
	.ascii	"__NVIC_SetPendingIRQ\000"
	.4byte	0x17e5
	.ascii	"__NVIC_DisableIRQ\000"
	.4byte	0x182f
	.ascii	"__NVIC_EnableIRQ\000"
	.4byte	0x1857
	.ascii	"__DSB\000"
	.4byte	0x1861
	.ascii	"__ISB\000"
	.4byte	0
	.section	.debug_pubtypes,"",%progbits
	.4byte	0x3ed
	.2byte	0x2
	.4byte	.Ldebug_info0
	.4byte	0x186c
	.4byte	0x25
	.ascii	"int\000"
	.4byte	0x2c
	.ascii	"char\000"
	.4byte	0x33
	.ascii	"unsigned int\000"
	.4byte	0x3a
	.ascii	"signed char\000"
	.4byte	0x53
	.ascii	"unsigned char\000"
	.4byte	0x41
	.ascii	"uint8_t\000"
	.4byte	0x5a
	.ascii	"short int\000"
	.4byte	0x6e
	.ascii	"short unsigned int\000"
	.4byte	0x61
	.ascii	"uint16_t\000"
	.4byte	0x82
	.ascii	"long int\000"
	.4byte	0x75
	.ascii	"int32_t\000"
	.4byte	0xa5
	.ascii	"long unsigned int\000"
	.4byte	0x89
	.ascii	"uint32_t\000"
	.4byte	0xac
	.ascii	"long long int\000"
	.4byte	0xb3
	.ascii	"long long unsigned int\000"
	.4byte	0xba
	.ascii	"size_t\000"
	.4byte	0xc6
	.ascii	"ret_code_t\000"
	.4byte	0xd2
	.ascii	"double\000"
	.4byte	0x202
	.ascii	"IRQn_Type\000"
	.4byte	0x333
	.ascii	"NVIC_Type\000"
	.4byte	0x4e4
	.ascii	"SCB_Type\000"
	.4byte	0x51d
	.ascii	"nrf_section_t\000"
	.4byte	0x54d
	.ascii	"nrf_section_set_t\000"
	.4byte	0x588
	.ascii	"nrf_section_iter_t\000"
	.4byte	0x5b4
	.ascii	"nrf_sdh_req_evt_t\000"
	.4byte	0x5e6
	.ascii	"_Bool\000"
	.4byte	0x5c0
	.ascii	"nrf_sdh_req_evt_handler_t\000"
	.4byte	0x616
	.ascii	"nrf_sdh_req_observer_t\000"
	.4byte	0x649
	.ascii	"nrf_sdh_state_evt_t\000"
	.4byte	0x655
	.ascii	"nrf_sdh_state_evt_handler_t\000"
	.4byte	0x6a0
	.ascii	"nrf_sdh_state_observer_t\000"
	.4byte	0x6ac
	.ascii	"nrf_sdh_stack_evt_handler_t\000"
	.4byte	0x6f2
	.ascii	"nrf_sdh_stack_observer_t\000"
	.4byte	0x6fe
	.ascii	"NRF_SOC_SVCS\000"
	.4byte	0x813
	.ascii	"nrf_mutex_t\000"
	.4byte	0x863
	.ascii	"nrf_radio_request_earliest_t\000"
	.4byte	0x8b3
	.ascii	"nrf_radio_request_normal_t\000"
	.4byte	0x90c
	.ascii	"nrf_radio_request_t\000"
	.4byte	0x9a2
	.ascii	"nrf_radio_signal_callback_return_param_t\000"
	.4byte	0x9af
	.ascii	"nrf_radio_signal_callback_t\000"
	.4byte	0x9d7
	.ascii	"soc_ecb_key_t\000"
	.4byte	0x9f4
	.ascii	"soc_ecb_cleartext_t\000"
	.4byte	0xa01
	.ascii	"soc_ecb_ciphertext_t\000"
	.4byte	0xa43
	.ascii	"nrf_ecb_hal_data_t\000"
	.4byte	0xa97
	.ascii	"nrf_ecb_hal_data_block_t\000"
	.4byte	0xaa4
	.ascii	"NRF_SD_SVCS\000"
	.4byte	0xb13
	.ascii	"nrf_clock_lf_cfg_t\000"
	.4byte	0xb25
	.ascii	"nrf_fault_handler_t\000"
	.4byte	0
	.section	.debug_aranges,"",%progbits
	.4byte	0x21c
	.2byte	0x2
	.4byte	.Ldebug_info0
	.byte	0x4
	.byte	0
	.2byte	0
	.2byte	0
	.4byte	.LFB121
	.4byte	.LFE121-.LFB121
	.4byte	.LFB123
	.4byte	.LFE123-.LFB123
	.4byte	.LFB125
	.4byte	.LFE125-.LFB125
	.4byte	.LFB128
	.4byte	.LFE128-.LFB128
	.4byte	.LFB163
	.4byte	.LFE163-.LFB163
	.4byte	.LFB164
	.4byte	.LFE164-.LFB164
	.4byte	.LFB165
	.4byte	.LFE165-.LFB165
	.4byte	.LFB166
	.4byte	.LFE166-.LFB166
	.4byte	.LFB167
	.4byte	.LFE167-.LFB167
	.4byte	.LFB168
	.4byte	.LFE168-.LFB168
	.4byte	.LFB169
	.4byte	.LFE169-.LFB169
	.4byte	.LFB170
	.4byte	.LFE170-.LFB170
	.4byte	.LFB171
	.4byte	.LFE171-.LFB171
	.4byte	.LFB172
	.4byte	.LFE172-.LFB172
	.4byte	.LFB173
	.4byte	.LFE173-.LFB173
	.4byte	.LFB174
	.4byte	.LFE174-.LFB174
	.4byte	.LFB175
	.4byte	.LFE175-.LFB175
	.4byte	.LFB176
	.4byte	.LFE176-.LFB176
	.4byte	.LFB177
	.4byte	.LFE177-.LFB177
	.4byte	.LFB178
	.4byte	.LFE178-.LFB178
	.4byte	.LFB179
	.4byte	.LFE179-.LFB179
	.4byte	.LFB180
	.4byte	.LFE180-.LFB180
	.4byte	.LFB181
	.4byte	.LFE181-.LFB181
	.4byte	.LFB182
	.4byte	.LFE182-.LFB182
	.4byte	.LFB183
	.4byte	.LFE183-.LFB183
	.4byte	.LFB184
	.4byte	.LFE184-.LFB184
	.4byte	.LFB185
	.4byte	.LFE185-.LFB185
	.4byte	.LFB186
	.4byte	.LFE186-.LFB186
	.4byte	.LFB187
	.4byte	.LFE187-.LFB187
	.4byte	.LFB188
	.4byte	.LFE188-.LFB188
	.4byte	.LFB189
	.4byte	.LFE189-.LFB189
	.4byte	.LFB190
	.4byte	.LFE190-.LFB190
	.4byte	.LFB191
	.4byte	.LFE191-.LFB191
	.4byte	.LFB192
	.4byte	.LFE192-.LFB192
	.4byte	.LFB193
	.4byte	.LFE193-.LFB193
	.4byte	.LFB194
	.4byte	.LFE194-.LFB194
	.4byte	.LFB195
	.4byte	.LFE195-.LFB195
	.4byte	.LFB196
	.4byte	.LFE196-.LFB196
	.4byte	.LFB197
	.4byte	.LFE197-.LFB197
	.4byte	.LFB198
	.4byte	.LFE198-.LFB198
	.4byte	.LFB199
	.4byte	.LFE199-.LFB199
	.4byte	.LFB200
	.4byte	.LFE200-.LFB200
	.4byte	.LFB201
	.4byte	.LFE201-.LFB201
	.4byte	.LFB202
	.4byte	.LFE202-.LFB202
	.4byte	.LFB203
	.4byte	.LFE203-.LFB203
	.4byte	.LFB204
	.4byte	.LFE204-.LFB204
	.4byte	.LFB205
	.4byte	.LFE205-.LFB205
	.4byte	.LFB206
	.4byte	.LFE206-.LFB206
	.4byte	.LFB207
	.4byte	.LFE207-.LFB207
	.4byte	.LFB208
	.4byte	.LFE208-.LFB208
	.4byte	.LFB209
	.4byte	.LFE209-.LFB209
	.4byte	.LFB210
	.4byte	.LFE210-.LFB210
	.4byte	.LFB211
	.4byte	.LFE211-.LFB211
	.4byte	.LFB212
	.4byte	.LFE212-.LFB212
	.4byte	.LFB213
	.4byte	.LFE213-.LFB213
	.4byte	.LFB214
	.4byte	.LFE214-.LFB214
	.4byte	.LFB215
	.4byte	.LFE215-.LFB215
	.4byte	.LFB216
	.4byte	.LFE216-.LFB216
	.4byte	.LFB217
	.4byte	.LFE217-.LFB217
	.4byte	.LFB218
	.4byte	.LFE218-.LFB218
	.4byte	.LFB219
	.4byte	.LFE219-.LFB219
	.4byte	.LFB220
	.4byte	.LFE220-.LFB220
	.4byte	.LFB221
	.4byte	.LFE221-.LFB221
	.4byte	.LFB222
	.4byte	.LFE222-.LFB222
	.4byte	.LFB223
	.4byte	.LFE223-.LFB223
	.4byte	0
	.4byte	0
	.section	.debug_ranges,"",%progbits
.Ldebug_ranges0:
	.4byte	.LFB121
	.4byte	.LFE121
	.4byte	.LFB123
	.4byte	.LFE123
	.4byte	.LFB125
	.4byte	.LFE125
	.4byte	.LFB128
	.4byte	.LFE128
	.4byte	.LFB163
	.4byte	.LFE163
	.4byte	.LFB164
	.4byte	.LFE164
	.4byte	.LFB165
	.4byte	.LFE165
	.4byte	.LFB166
	.4byte	.LFE166
	.4byte	.LFB167
	.4byte	.LFE167
	.4byte	.LFB168
	.4byte	.LFE168
	.4byte	.LFB169
	.4byte	.LFE169
	.4byte	.LFB170
	.4byte	.LFE170
	.4byte	.LFB171
	.4byte	.LFE171
	.4byte	.LFB172
	.4byte	.LFE172
	.4byte	.LFB173
	.4byte	.LFE173
	.4byte	.LFB174
	.4byte	.LFE174
	.4byte	.LFB175
	.4byte	.LFE175
	.4byte	.LFB176
	.4byte	.LFE176
	.4byte	.LFB177
	.4byte	.LFE177
	.4byte	.LFB178
	.4byte	.LFE178
	.4byte	.LFB179
	.4byte	.LFE179
	.4byte	.LFB180
	.4byte	.LFE180
	.4byte	.LFB181
	.4byte	.LFE181
	.4byte	.LFB182
	.4byte	.LFE182
	.4byte	.LFB183
	.4byte	.LFE183
	.4byte	.LFB184
	.4byte	.LFE184
	.4byte	.LFB185
	.4byte	.LFE185
	.4byte	.LFB186
	.4byte	.LFE186
	.4byte	.LFB187
	.4byte	.LFE187
	.4byte	.LFB188
	.4byte	.LFE188
	.4byte	.LFB189
	.4byte	.LFE189
	.4byte	.LFB190
	.4byte	.LFE190
	.4byte	.LFB191
	.4byte	.LFE191
	.4byte	.LFB192
	.4byte	.LFE192
	.4byte	.LFB193
	.4byte	.LFE193
	.4byte	.LFB194
	.4byte	.LFE194
	.4byte	.LFB195
	.4byte	.LFE195
	.4byte	.LFB196
	.4byte	.LFE196
	.4byte	.LFB197
	.4byte	.LFE197
	.4byte	.LFB198
	.4byte	.LFE198
	.4byte	.LFB199
	.4byte	.LFE199
	.4byte	.LFB200
	.4byte	.LFE200
	.4byte	.LFB201
	.4byte	.LFE201
	.4byte	.LFB202
	.4byte	.LFE202
	.4byte	.LFB203
	.4byte	.LFE203
	.4byte	.LFB204
	.4byte	.LFE204
	.4byte	.LFB205
	.4byte	.LFE205
	.4byte	.LFB206
	.4byte	.LFE206
	.4byte	.LFB207
	.4byte	.LFE207
	.4byte	.LFB208
	.4byte	.LFE208
	.4byte	.LFB209
	.4byte	.LFE209
	.4byte	.LFB210
	.4byte	.LFE210
	.4byte	.LFB211
	.4byte	.LFE211
	.4byte	.LFB212
	.4byte	.LFE212
	.4byte	.LFB213
	.4byte	.LFE213
	.4byte	.LFB214
	.4byte	.LFE214
	.4byte	.LFB215
	.4byte	.LFE215
	.4byte	.LFB216
	.4byte	.LFE216
	.4byte	.LFB217
	.4byte	.LFE217
	.4byte	.LFB218
	.4byte	.LFE218
	.4byte	.LFB219
	.4byte	.LFE219
	.4byte	.LFB220
	.4byte	.LFE220
	.4byte	.LFB221
	.4byte	.LFE221
	.4byte	.LFB222
	.4byte	.LFE222
	.4byte	.LFB223
	.4byte	.LFE223
	.4byte	0
	.4byte	0
	.section	.debug_line,"",%progbits
.Ldebug_line0:
	.section	.debug_str,"MS",%progbits,1
.LASF255:
	.ascii	"block_cfg0\000"
.LASF103:
	.ascii	"NRF_SDH_EVT_DISABLE_REQUEST\000"
.LASF257:
	.ascii	"block_cfg2\000"
.LASF258:
	.ascii	"block_cfg3\000"
.LASF163:
	.ascii	"hfclk\000"
.LASF295:
	.ascii	"sd_clock_hfclk_is_running\000"
.LASF276:
	.ascii	"distance\000"
.LASF173:
	.ascii	"params\000"
.LASF328:
	.ascii	"sd_rand_application_bytes_available_get\000"
.LASF217:
	.ascii	"__stop_sdh_stack_observers\000"
.LASF321:
	.ascii	"sd_power_reset_reason_clr\000"
.LASF133:
	.ascii	"SD_RAND_APPLICATION_POOL_CAPACITY_GET\000"
.LASF199:
	.ascii	"rc_ctiv\000"
.LASF341:
	.ascii	"__NVIC_SetPendingIRQ\000"
.LASF116:
	.ascii	"nrf_sdh_state_observer_t\000"
.LASF306:
	.ascii	"sd_power_gpregret_set\000"
.LASF339:
	.ascii	"__NVIC_SetPriority\000"
.LASF206:
	.ascii	"APP_IRQ_PRIORITY_MID\000"
.LASF284:
	.ascii	"sd_ppi_channel_assign\000"
.LASF336:
	.ascii	"nrf_section_iter_get\000"
.LASF262:
	.ascii	"p_dst\000"
.LASF291:
	.ascii	"channel_enable_set_msk\000"
.LASF207:
	.ascii	"APP_IRQ_PRIORITY_LOW\000"
.LASF233:
	.ascii	"ret_code\000"
.LASF56:
	.ascii	"PDM_IRQn\000"
.LASF32:
	.ascii	"NFCT_IRQn\000"
.LASF44:
	.ascii	"RTC1_IRQn\000"
.LASF22:
	.ascii	"UsageFault_IRQn\000"
.LASF303:
	.ascii	"p_gpregret\000"
.LASF1:
	.ascii	"unsigned int\000"
.LASF182:
	.ascii	"soc_ecb_cleartext_t\000"
.LASF99:
	.ascii	"p_set\000"
.LASF177:
	.ascii	"extend\000"
.LASF139:
	.ascii	"SD_POWER_RESET_REASON_CLR\000"
.LASF162:
	.ascii	"nrf_mutex_t\000"
.LASF60:
	.ascii	"SPIM2_SPIS2_SPI2_IRQn\000"
.LASF51:
	.ascii	"SWI4_EGU4_IRQn\000"
.LASF85:
	.ascii	"DFSR\000"
.LASF331:
	.ascii	"p_pool_capacity\000"
.LASF36:
	.ascii	"TIMER1_IRQn\000"
.LASF94:
	.ascii	"p_end\000"
.LASF120:
	.ascii	"SD_PPI_CHANNEL_ENABLE_SET\000"
.LASF195:
	.ascii	"SD_SOFTDEVICE_IS_ENABLED\000"
.LASF265:
	.ascii	"sd_temp_get\000"
.LASF62:
	.ascii	"I2S_IRQn\000"
.LASF184:
	.ascii	"cleartext\000"
.LASF309:
	.ascii	"p_ram_power\000"
.LASF107:
	.ascii	"handler\000"
.LASF259:
	.ascii	"sd_flash_page_erase\000"
.LASF196:
	.ascii	"SD_SOFTDEVICE_VECTOR_TABLE_BASE_SET\000"
.LASF285:
	.ascii	"channel_num\000"
.LASF344:
	.ascii	"__DSB\000"
.LASF98:
	.ascii	"nrf_section_set_t\000"
.LASF304:
	.ascii	"sd_power_gpregret_clr\000"
.LASF311:
	.ascii	"ram_powerclr\000"
.LASF42:
	.ascii	"CCM_AAR_IRQn\000"
.LASF323:
	.ascii	"sd_power_reset_reason_get\000"
.LASF58:
	.ascii	"PWM1_IRQn\000"
.LASF124:
	.ascii	"SD_PPI_GROUP_TASK_DISABLE\000"
.LASF346:
	.ascii	"GNU C99 14.2.1 20241119 -fmessage-length=0 -std=gnu"
	.ascii	"99 -mcpu=cortex-m4 -mlittle-endian -mfloat-abi=hard"
	.ascii	" -mabi=aapcs -mfpu=fpv4-sp-d16 -mthumb -munaligned-"
	.ascii	"access -mtp=soft -mfp16-format=ieee -gdwarf-4 -g2 -"
	.ascii	"gpubnames -fomit-frame-pointer -ffunction-sections "
	.ascii	"-fdata-sections -fshort-enums -fno-common\000"
.LASF179:
	.ascii	"nrf_radio_signal_callback_return_param_t\000"
.LASF241:
	.ascii	"sd_softdevice_vector_table_base_set\000"
.LASF166:
	.ascii	"timeout_us\000"
.LASF204:
	.ascii	"APP_IRQ_PRIORITY_HIGHEST\000"
.LASF237:
	.ascii	"swi_interrupt_priority_workaround\000"
.LASF224:
	.ascii	"nrf_section_iter_init\000"
.LASF249:
	.ascii	"p_request\000"
.LASF144:
	.ascii	"SD_POWER_RAM_POWER_GET\000"
.LASF20:
	.ascii	"MemoryManagement_IRQn\000"
.LASF200:
	.ascii	"rc_temp_ctiv\000"
.LASF348:
	.ascii	"C:\\Users\\tmoussa\\Desktop\\UWB\\DS-TWR decwave - "
	.ascii	"indoor localization\\devices\\Tag\\SES\000"
.LASF96:
	.ascii	"section\000"
.LASF314:
	.ascii	"sd_power_pof_threshold_set\000"
.LASF152:
	.ascii	"SD_CLOCK_HFCLK_IS_RUNNING\000"
.LASF10:
	.ascii	"uint32_t\000"
.LASF313:
	.ascii	"ram_powerset\000"
.LASF48:
	.ascii	"SWI1_EGU1_IRQn\000"
.LASF140:
	.ascii	"SD_POWER_POF_ENABLE\000"
.LASF89:
	.ascii	"MMFR\000"
.LASF192:
	.ascii	"NRF_SD_SVCS\000"
.LASF105:
	.ascii	"nrf_sdh_req_evt_handler_t\000"
.LASF138:
	.ascii	"SD_POWER_RESET_REASON_GET\000"
.LASF65:
	.ascii	"ISER\000"
.LASF121:
	.ascii	"SD_PPI_CHANNEL_ENABLE_CLR\000"
.LASF155:
	.ascii	"SD_ECB_BLOCKS_ENCRYPT\000"
.LASF111:
	.ascii	"NRF_SDH_EVT_STATE_ENABLED\000"
.LASF219:
	.ascii	"m_nrf_sdh_enabled\000"
.LASF229:
	.ascii	"nrf_sdh_suspend\000"
.LASF253:
	.ascii	"p_radio_signal_callback\000"
.LASF180:
	.ascii	"nrf_radio_signal_callback_t\000"
.LASF112:
	.ascii	"NRF_SDH_EVT_STATE_DISABLE_PREPARE\000"
.LASF308:
	.ascii	"index\000"
.LASF215:
	.ascii	"sdh_state_observers\000"
.LASF239:
	.ascii	"softdevices_evt_irq_enable\000"
.LASF70:
	.ascii	"RESERVED2\000"
.LASF160:
	.ascii	"SD_TEMP_GET\000"
.LASF13:
	.ascii	"long long unsigned int\000"
.LASF266:
	.ascii	"p_temp\000"
.LASF312:
	.ascii	"sd_power_ram_power_set\000"
.LASF218:
	.ascii	"sdh_stack_observers\000"
.LASF301:
	.ascii	"sd_power_gpregret_get\000"
.LASF158:
	.ascii	"SD_RADIO_REQUEST\000"
.LASF347:
	.ascii	"C:\\Users\\tmoussa\\Desktop\\UWB\\DS-TWR decwave - "
	.ascii	"indoor localization\\nRF5_SDK_14.2.0\\components\\s"
	.ascii	"oftdevice\\common\\nrf_sdh.c\000"
.LASF27:
	.ascii	"POWER_CLOCK_IRQn\000"
.LASF64:
	.ascii	"IRQn_Type\000"
.LASF254:
	.ascii	"sd_flash_protect\000"
.LASF127:
	.ascii	"SD_FLASH_PAGE_ERASE\000"
.LASF305:
	.ascii	"gpregret_msk\000"
.LASF14:
	.ascii	"size_t\000"
.LASF274:
	.ascii	"sd_radio_notification_cfg_set\000"
.LASF125:
	.ascii	"SD_PPI_GROUP_ASSIGN\000"
.LASF104:
	.ascii	"nrf_sdh_req_evt_t\000"
.LASF93:
	.ascii	"p_start\000"
.LASF286:
	.ascii	"evt_endpoint\000"
.LASF57:
	.ascii	"MWU_IRQn\000"
.LASF106:
	.ascii	"_Bool\000"
.LASF119:
	.ascii	"SD_PPI_CHANNEL_ENABLE_GET\000"
.LASF172:
	.ascii	"request_type\000"
.LASF134:
	.ascii	"SD_RAND_APPLICATION_BYTES_AVAILABLE_GET\000"
.LASF88:
	.ascii	"AFSR\000"
.LASF271:
	.ascii	"p_data_blocks\000"
.LASF310:
	.ascii	"sd_power_ram_power_clr\000"
.LASF244:
	.ascii	"p_softdevice_enabled\000"
.LASF246:
	.ascii	"p_clock_lf_cfg\000"
.LASF53:
	.ascii	"TIMER3_IRQn\000"
.LASF136:
	.ascii	"SD_POWER_MODE_SET\000"
.LASF130:
	.ascii	"SD_MUTEX_NEW\000"
.LASF197:
	.ascii	"SVC_SDM_LAST\000"
.LASF222:
	.ascii	"app_error_fault_handler\000"
.LASF102:
	.ascii	"NRF_SDH_EVT_ENABLE_REQUEST\000"
.LASF190:
	.ascii	"nrf_ecb_hal_data_block_t\000"
.LASF84:
	.ascii	"HFSR\000"
.LASF165:
	.ascii	"length_us\000"
.LASF236:
	.ascii	"clock_lf_cfg\000"
.LASF0:
	.ascii	"char\000"
.LASF161:
	.ascii	"SVC_SOC_LAST\000"
.LASF135:
	.ascii	"SD_RAND_APPLICATION_VECTOR_GET\000"
.LASF194:
	.ascii	"SD_SOFTDEVICE_DISABLE\000"
.LASF280:
	.ascii	"sd_ppi_group_assign\000"
.LASF81:
	.ascii	"AIRCR\000"
.LASF38:
	.ascii	"RTC0_IRQn\000"
.LASF267:
	.ascii	"sd_evt_get\000"
.LASF322:
	.ascii	"reset_reason_clr_msk\000"
.LASF191:
	.ascii	"NRF_SOC_SVCS\000"
.LASF250:
	.ascii	"sd_softdevice_disable\000"
.LASF131:
	.ascii	"SD_MUTEX_ACQUIRE\000"
.LASF5:
	.ascii	"uint8_t\000"
.LASF212:
	.ascii	"__start_sdh_state_observers\000"
.LASF329:
	.ascii	"p_bytes_available\000"
.LASF159:
	.ascii	"SD_EVT_GET\000"
.LASF223:
	.ascii	"nrf_section_iter_next\000"
.LASF299:
	.ascii	"sd_power_dcdc_mode_set\000"
.LASF148:
	.ascii	"SD_POWER_DCDC_MODE_SET\000"
.LASF118:
	.ascii	"nrf_sdh_stack_observer_t\000"
.LASF338:
	.ascii	"sdh_state_observer_notify\000"
.LASF154:
	.ascii	"SD_ECB_BLOCK_ENCRYPT\000"
.LASF238:
	.ascii	"softdevice_evt_irq_disable\000"
.LASF12:
	.ascii	"long long int\000"
.LASF39:
	.ascii	"TEMP_IRQn\000"
.LASF17:
	.ascii	"Reset_IRQn\000"
.LASF153:
	.ascii	"SD_RADIO_NOTIFICATION_CFG_SET\000"
.LASF55:
	.ascii	"PWM0_IRQn\000"
.LASF132:
	.ascii	"SD_MUTEX_RELEASE\000"
.LASF83:
	.ascii	"CFSR\000"
.LASF28:
	.ascii	"RADIO_IRQn\000"
.LASF317:
	.ascii	"pof_enable\000"
.LASF100:
	.ascii	"p_item\000"
.LASF151:
	.ascii	"SD_CLOCK_HFCLK_RELEASE\000"
.LASF260:
	.ascii	"page_number\000"
.LASF337:
	.ascii	"p_iter\000"
.LASF230:
	.ascii	"nrf_sdh_is_suspended\000"
.LASF247:
	.ascii	"fault_handler\000"
.LASF227:
	.ascii	"SWI2_EGU2_IRQHandler\000"
.LASF21:
	.ascii	"BusFault_IRQn\000"
.LASF208:
	.ascii	"APP_IRQ_PRIORITY_LOWEST\000"
.LASF283:
	.ascii	"sd_ppi_group_task_enable\000"
.LASF316:
	.ascii	"sd_power_pof_enable\000"
.LASF117:
	.ascii	"nrf_sdh_stack_evt_handler_t\000"
.LASF97:
	.ascii	"item_size\000"
.LASF203:
	.ascii	"nrf_fault_handler_t\000"
.LASF252:
	.ascii	"sd_radio_session_open\000"
.LASF169:
	.ascii	"nrf_radio_request_normal_t\000"
.LASF264:
	.ascii	"size\000"
.LASF35:
	.ascii	"TIMER0_IRQn\000"
.LASF141:
	.ascii	"SD_POWER_POF_THRESHOLD_SET\000"
.LASF174:
	.ascii	"nrf_radio_request_t\000"
.LASF228:
	.ascii	"nrf_sdh_resume\000"
.LASF225:
	.ascii	"iter\000"
.LASF318:
	.ascii	"sd_power_system_off\000"
.LASF342:
	.ascii	"__NVIC_DisableIRQ\000"
.LASF149:
	.ascii	"SD_APP_EVT_WAIT\000"
.LASF289:
	.ascii	"channel_enable_clr_msk\000"
.LASF67:
	.ascii	"ICER\000"
.LASF71:
	.ascii	"ICPR\000"
.LASF73:
	.ascii	"IABR\000"
.LASF345:
	.ascii	"__ISB\000"
.LASF231:
	.ascii	"nrf_sdh_is_enabled\000"
.LASF49:
	.ascii	"SWI2_EGU2_IRQn\000"
.LASF281:
	.ascii	"channel_msk\000"
.LASF176:
	.ascii	"request\000"
.LASF294:
	.ascii	"sd_app_evt_wait\000"
.LASF220:
	.ascii	"m_nrf_sdh_suspended\000"
.LASF297:
	.ascii	"sd_clock_hfclk_release\000"
.LASF235:
	.ascii	"nrf_sdh_enable_request\000"
.LASF147:
	.ascii	"SD_POWER_GPREGRET_GET\000"
.LASF95:
	.ascii	"nrf_section_t\000"
.LASF335:
	.ascii	"sd_mutex_new\000"
.LASF213:
	.ascii	"__stop_sdh_state_observers\000"
.LASF272:
	.ascii	"sd_ecb_block_encrypt\000"
.LASF6:
	.ascii	"uint16_t\000"
.LASF340:
	.ascii	"IRQn\000"
.LASF232:
	.ascii	"nrf_sdh_request_continue\000"
.LASF320:
	.ascii	"power_mode\000"
.LASF76:
	.ascii	"STIR\000"
.LASF178:
	.ascii	"callback_action\000"
.LASF243:
	.ascii	"sd_softdevice_is_enabled\000"
.LASF268:
	.ascii	"p_evt_id\000"
.LASF193:
	.ascii	"SD_SOFTDEVICE_ENABLE\000"
.LASF234:
	.ascii	"nrf_sdh_disable_request\000"
.LASF189:
	.ascii	"p_ciphertext\000"
.LASF3:
	.ascii	"unsigned char\000"
.LASF122:
	.ascii	"SD_PPI_CHANNEL_ASSIGN\000"
.LASF142:
	.ascii	"SD_POWER_RAM_POWER_SET\000"
.LASF34:
	.ascii	"SAADC_IRQn\000"
.LASF270:
	.ascii	"block_count\000"
.LASF66:
	.ascii	"RESERVED0\000"
.LASF68:
	.ascii	"RESERVED1\000"
.LASF82:
	.ascii	"SHCSR\000"
.LASF72:
	.ascii	"RESERVED3\000"
.LASF74:
	.ascii	"RESERVED4\000"
.LASF75:
	.ascii	"RESERVED5\000"
.LASF4:
	.ascii	"short int\000"
.LASF202:
	.ascii	"nrf_clock_lf_cfg_t\000"
.LASF325:
	.ascii	"sd_rand_application_vector_get\000"
.LASF101:
	.ascii	"nrf_section_iter_t\000"
.LASF15:
	.ascii	"ret_code_t\000"
.LASF307:
	.ascii	"sd_power_ram_power_get\000"
.LASF9:
	.ascii	"long int\000"
.LASF333:
	.ascii	"p_mutex\000"
.LASF59:
	.ascii	"PWM2_IRQn\000"
.LASF123:
	.ascii	"SD_PPI_GROUP_TASK_ENABLE\000"
.LASF327:
	.ascii	"length\000"
.LASF248:
	.ascii	"sd_radio_request\000"
.LASF61:
	.ascii	"RTC2_IRQn\000"
.LASF168:
	.ascii	"distance_us\000"
.LASF164:
	.ascii	"priority\000"
.LASF298:
	.ascii	"sd_clock_hfclk_request\000"
.LASF47:
	.ascii	"SWI0_EGU0_IRQn\000"
.LASF33:
	.ascii	"GPIOTE_IRQn\000"
.LASF30:
	.ascii	"SPIM0_SPIS0_TWIM0_TWIS0_SPI0_TWI0_IRQn\000"
.LASF245:
	.ascii	"sd_softdevice_enable\000"
.LASF175:
	.ascii	"p_next\000"
.LASF240:
	.ascii	"sdh_request_observer_notify\000"
.LASF18:
	.ascii	"NonMaskableInt_IRQn\000"
.LASF40:
	.ascii	"RNG_IRQn\000"
.LASF46:
	.ascii	"COMP_LPCOMP_IRQn\000"
.LASF211:
	.ascii	"__stop_sdh_req_observers\000"
.LASF302:
	.ascii	"gpregret_id\000"
.LASF330:
	.ascii	"sd_rand_application_pool_capacity_get\000"
.LASF226:
	.ascii	"p_observer\000"
.LASF37:
	.ascii	"TIMER2_IRQn\000"
.LASF137:
	.ascii	"SD_POWER_SYSTEM_OFF\000"
.LASF157:
	.ascii	"SD_RADIO_SESSION_CLOSE\000"
.LASF109:
	.ascii	"nrf_sdh_req_observer_t\000"
.LASF170:
	.ascii	"earliest\000"
.LASF198:
	.ascii	"source\000"
.LASF156:
	.ascii	"SD_RADIO_SESSION_OPEN\000"
.LASF77:
	.ascii	"NVIC_Type\000"
.LASF92:
	.ascii	"SCB_Type\000"
.LASF269:
	.ascii	"sd_ecb_blocks_encrypt\000"
.LASF186:
	.ascii	"nrf_ecb_hal_data_t\000"
.LASF87:
	.ascii	"BFAR\000"
.LASF205:
	.ascii	"APP_IRQ_PRIORITY_HIGH\000"
.LASF41:
	.ascii	"ECB_IRQn\000"
.LASF80:
	.ascii	"VTOR\000"
.LASF143:
	.ascii	"SD_POWER_RAM_POWER_CLR\000"
.LASF261:
	.ascii	"sd_flash_write\000"
.LASF115:
	.ascii	"nrf_sdh_state_evt_handler_t\000"
.LASF26:
	.ascii	"SysTick_IRQn\000"
.LASF79:
	.ascii	"ICSR\000"
.LASF11:
	.ascii	"long unsigned int\000"
.LASF242:
	.ascii	"address\000"
.LASF300:
	.ascii	"dcdc_mode\000"
.LASF209:
	.ascii	"APP_IRQ_PRIORITY_THREAD\000"
.LASF8:
	.ascii	"int32_t\000"
.LASF288:
	.ascii	"sd_ppi_channel_enable_clr\000"
.LASF78:
	.ascii	"CPUID\000"
.LASF290:
	.ascii	"sd_ppi_channel_enable_set\000"
.LASF150:
	.ascii	"SD_CLOCK_HFCLK_REQUEST\000"
.LASF343:
	.ascii	"__NVIC_EnableIRQ\000"
.LASF171:
	.ascii	"normal\000"
.LASF24:
	.ascii	"DebugMonitor_IRQn\000"
.LASF275:
	.ascii	"type\000"
.LASF279:
	.ascii	"p_channel_msk\000"
.LASF319:
	.ascii	"sd_power_mode_set\000"
.LASF43:
	.ascii	"WDT_IRQn\000"
.LASF145:
	.ascii	"SD_POWER_GPREGRET_SET\000"
.LASF23:
	.ascii	"SVCall_IRQn\000"
.LASF277:
	.ascii	"sd_ppi_group_get\000"
.LASF181:
	.ascii	"soc_ecb_key_t\000"
.LASF278:
	.ascii	"group_num\000"
.LASF282:
	.ascii	"sd_ppi_group_task_disable\000"
.LASF69:
	.ascii	"ISPR\000"
.LASF129:
	.ascii	"SD_FLASH_PROTECT\000"
.LASF214:
	.ascii	"sdh_req_observers\000"
.LASF126:
	.ascii	"SD_PPI_GROUP_GET\000"
.LASF52:
	.ascii	"SWI5_EGU5_IRQn\000"
.LASF110:
	.ascii	"NRF_SDH_EVT_STATE_ENABLE_PREPARE\000"
.LASF210:
	.ascii	"__start_sdh_req_observers\000"
.LASF221:
	.ascii	"m_nrf_sdh_continue\000"
.LASF188:
	.ascii	"p_cleartext\000"
.LASF315:
	.ascii	"threshold\000"
.LASF90:
	.ascii	"ISAR\000"
.LASF334:
	.ascii	"sd_mutex_acquire\000"
.LASF293:
	.ascii	"p_channel_enable\000"
.LASF296:
	.ascii	"p_is_running\000"
.LASF29:
	.ascii	"UARTE0_UART0_IRQn\000"
.LASF183:
	.ascii	"soc_ecb_ciphertext_t\000"
.LASF54:
	.ascii	"TIMER4_IRQn\000"
.LASF2:
	.ascii	"signed char\000"
.LASF187:
	.ascii	"p_key\000"
.LASF114:
	.ascii	"nrf_sdh_state_evt_t\000"
.LASF185:
	.ascii	"ciphertext\000"
.LASF263:
	.ascii	"p_src\000"
.LASF7:
	.ascii	"short unsigned int\000"
.LASF324:
	.ascii	"p_reset_reason\000"
.LASF108:
	.ascii	"p_context\000"
.LASF19:
	.ascii	"HardFault_IRQn\000"
.LASF201:
	.ascii	"accuracy\000"
.LASF292:
	.ascii	"sd_ppi_channel_enable_get\000"
.LASF113:
	.ascii	"NRF_SDH_EVT_STATE_DISABLED\000"
.LASF16:
	.ascii	"double\000"
.LASF216:
	.ascii	"__start_sdh_stack_observers\000"
.LASF146:
	.ascii	"SD_POWER_GPREGRET_CLR\000"
.LASF287:
	.ascii	"task_endpoint\000"
.LASF332:
	.ascii	"sd_mutex_release\000"
.LASF86:
	.ascii	"MMFAR\000"
.LASF128:
	.ascii	"SD_FLASH_WRITE\000"
.LASF25:
	.ascii	"PendSV_IRQn\000"
.LASF326:
	.ascii	"p_buff\000"
.LASF63:
	.ascii	"FPU_IRQn\000"
.LASF45:
	.ascii	"QDEC_IRQn\000"
.LASF167:
	.ascii	"nrf_radio_request_earliest_t\000"
.LASF273:
	.ascii	"p_ecb_data\000"
.LASF349:
	.ascii	"nrf_sdh_evts_poll\000"
.LASF50:
	.ascii	"SWI3_EGU3_IRQn\000"
.LASF256:
	.ascii	"block_cfg1\000"
.LASF251:
	.ascii	"sd_radio_session_close\000"
.LASF91:
	.ascii	"CPACR\000"
.LASF31:
	.ascii	"SPIM1_SPIS1_TWIM1_TWIS1_SPI1_TWI1_IRQn\000"
	.ident	"GCC: (based on arm-14.2.Rel1 source release) 14.2.1 20241119"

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
	.file	"ble_location_data.c"
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 1 "C:\\Users\\tmoussa\\Desktop\\UWB\\DS-TWR decwave - indoor localization\\devices\\Tag\\ble\\ble_location_data.c"
	.section .rodata
	.align	2
.LC0:
	.ascii	"POS:x=%.2f,y=%.2f,z=%.2f\000"
	.align	2
.LC1:
	.ascii	"POS:invalid\000"
	.align	2
.LC2:
	.ascii	"|DIST:\000"
	.align	2
.LC3:
	.ascii	",\000"
	.align	2
.LC4:
	.ascii	"A%d=%.2f\000"
	.section	.text.ble_location_data_format,"ax",%progbits
	.align	1
	.global	ble_location_data_format
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_location_data_format, %function
ble_location_data_format:
.LFB12:
	.loc 1 27 1
	.cfi_startproc
	@ args = 12, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	.cfi_def_cfa_offset 20
	.cfi_offset 4, -20
	.cfi_offset 5, -16
	.cfi_offset 6, -12
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	sub	sp, sp, #68
	.cfi_def_cfa_offset 88
	str	r0, [sp, #44]
	str	r2, [sp, #36]
	str	r3, [sp, #32]
	mov	r3, r1	@ movhi
	strh	r3, [sp, #42]	@ movhi
	.loc 1 28 8
	ldr	r3, [sp, #44]
	cmp	r3, #0
	beq	.L2
	.loc 1 28 24 discriminator 1
	ldrh	r3, [sp, #42]
	cmp	r3, #0
	bne	.L3
.L2:
	.loc 1 30 16
	movs	r3, #0
	b	.L4
.L3:
	.loc 1 33 9
	movs	r3, #0
	str	r3, [sp, #60]
	.loc 1 34 33
	ldrh	r3, [sp, #42]
	.loc 1 34 9
	subs	r3, r3, #1
	str	r3, [sp, #56]
	.loc 1 37 8
	ldr	r3, [sp, #36]
	cmp	r3, #0
	beq	.L5
	.loc 1 37 37 discriminator 1
	ldr	r3, [sp, #36]
	ldrb	r3, [r3, #28]	@ zero_extendqisi2
	.loc 1 37 26 discriminator 1
	cmp	r3, #0
	beq	.L5
	.loc 1 39 19
	ldr	r3, [sp, #56]
	str	r3, [sp, #28]
	.loc 1 40 35
	ldr	r3, [sp, #36]
	ldr	r3, [r3]	@ float
	.loc 1 39 19
	mov	r0, r3	@ float
	bl	__aeabi_f2d
	mov	r4, r0
	mov	r5, r1
	.loc 1 40 48
	ldr	r3, [sp, #36]
	ldr	r3, [r3, #4]	@ float
	.loc 1 39 19
	mov	r0, r3	@ float
	bl	__aeabi_f2d
	mov	r6, r0
	mov	r7, r1
	.loc 1 40 61
	ldr	r3, [sp, #36]
	ldr	r3, [r3, #8]	@ float
	.loc 1 39 19
	mov	r0, r3	@ float
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r3, r1
	strd	r2, [sp, #16]
	strd	r6, [sp, #8]
	strd	r4, [sp]
	ldr	r2, .L26
	ldr	r1, [sp, #28]
	ldr	r0, [sp, #44]
	bl	snprintf
	str	r0, [sp, #60]
	.loc 1 41 12
	ldr	r3, [sp, #60]
	cmp	r3, #0
	blt	.L6
	.loc 1 41 25 discriminator 1
	ldr	r2, [sp, #60]
	ldr	r3, [sp, #56]
	cmp	r2, r3
	blt	.L7
.L6:
	.loc 1 43 23
	ldr	r3, [sp, #44]
	movs	r2, #0
	strb	r2, [r3]
	.loc 1 44 20
	movs	r3, #0
	b	.L4
.L7:
	.loc 1 46 19
	ldr	r2, [sp, #56]
	ldr	r3, [sp, #60]
	subs	r3, r2, r3
	str	r3, [sp, #56]
	b	.L8
.L5:
	.loc 1 50 19
	ldr	r3, [sp, #56]
	ldr	r2, .L26+4
	mov	r1, r3
	ldr	r0, [sp, #44]
	bl	snprintf
	str	r0, [sp, #60]
	.loc 1 51 12
	ldr	r3, [sp, #60]
	cmp	r3, #0
	blt	.L9
	.loc 1 51 25 discriminator 1
	ldr	r2, [sp, #60]
	ldr	r3, [sp, #56]
	cmp	r2, r3
	blt	.L10
.L9:
	.loc 1 53 23
	ldr	r3, [sp, #44]
	movs	r2, #0
	strb	r2, [r3]
	.loc 1 54 20
	movs	r3, #0
	b	.L4
.L10:
	.loc 1 56 19
	ldr	r2, [sp, #56]
	ldr	r3, [sp, #60]
	subs	r3, r2, r3
	str	r3, [sp, #56]
.L8:
	.loc 1 60 8
	ldr	r3, [sp, #32]
	cmp	r3, #0
	beq	.L11
	.loc 1 60 25 discriminator 1
	ldr	r3, [sp, #92]
	cmp	r3, #0
	beq	.L11
	.loc 1 60 46 discriminator 2
	ldr	r3, [sp, #96]
	cmp	r3, #0
	beq	.L11
	.loc 1 60 72 discriminator 3
	ldrb	r3, [sp, #88]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L11
.LBB2:
	.loc 1 62 14
	movs	r3, #0
	strb	r3, [sp, #55]
	.loc 1 63 13
	movs	r3, #0
	str	r3, [sp, #48]
.LBB3:
	.loc 1 66 22
	movs	r3, #0
	strb	r3, [sp, #54]
	.loc 1 66 9
	b	.L12
.L16:
	.loc 1 68 31
	ldrb	r3, [sp, #54]	@ zero_extendqisi2
	ldr	r2, [sp, #96]
	add	r3, r3, r2
	ldrb	r3, [r3]	@ zero_extendqisi2
	.loc 1 68 16
	cmp	r3, #0
	beq	.L13
	.loc 1 68 47 discriminator 1
	ldrb	r3, [sp, #54]	@ zero_extendqisi2
	lsls	r3, r3, #2
	ldr	r2, [sp, #92]
	add	r3, r3, r2
	vldr.32	s15, [r3]
	.loc 1 68 35 discriminator 1
	vcmpe.f32	s15, #0
	vmrs	APSR_nzcv, FPSCR
	ble	.L13
	.loc 1 70 36
	movs	r3, #1
	strb	r3, [sp, #55]
	.loc 1 71 17
	b	.L15
.L13:
	.loc 1 66 48 discriminator 2
	ldrb	r3, [sp, #54]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [sp, #54]
.L12:
	.loc 1 66 31 discriminator 1
	ldrb	r2, [sp, #54]	@ zero_extendqisi2
	ldrb	r3, [sp, #88]	@ zero_extendqisi2
	cmp	r2, r3
	bcc	.L16
.L15:
.LBE3:
	.loc 1 75 12
	ldrb	r3, [sp, #55]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L11
.LBB4:
	.loc 1 77 28
	ldr	r3, [sp, #60]
	ldr	r2, [sp, #44]
	add	r3, r3, r2
	ldr	r1, [sp, #56]
	ldr	r2, .L26+8
	mov	r0, r3
	bl	snprintf
	str	r0, [sp, #48]
	.loc 1 78 16
	ldr	r3, [sp, #48]
	cmp	r3, #0
	blt	.L17
	.loc 1 78 34 discriminator 1
	ldr	r2, [sp, #48]
	ldr	r3, [sp, #56]
	cmp	r2, r3
	blt	.L18
.L17:
	.loc 1 80 23
	ldr	r3, [sp, #60]
	ldr	r2, [sp, #44]
	add	r3, r3, r2
	.loc 1 80 33
	movs	r2, #0
	strb	r2, [r3]
	.loc 1 81 24
	ldr	r3, [sp, #60]
	uxth	r3, r3
	b	.L4
.L18:
	.loc 1 83 23
	ldr	r2, [sp, #56]
	ldr	r3, [sp, #48]
	subs	r3, r2, r3
	str	r3, [sp, #56]
	.loc 1 84 21
	ldr	r2, [sp, #60]
	ldr	r3, [sp, #48]
	add	r3, r3, r2
	str	r3, [sp, #60]
	.loc 1 86 18
	movs	r3, #1
	strb	r3, [sp, #53]
.LBB5:
	.loc 1 87 26
	movs	r3, #0
	strb	r3, [sp, #52]
	.loc 1 87 13
	b	.L19
.L23:
	.loc 1 89 35
	ldrb	r3, [sp, #52]	@ zero_extendqisi2
	ldr	r2, [sp, #96]
	add	r3, r3, r2
	ldrb	r3, [r3]	@ zero_extendqisi2
	.loc 1 89 20
	cmp	r3, #0
	beq	.L20
	.loc 1 89 51 discriminator 1
	ldrb	r3, [sp, #52]	@ zero_extendqisi2
	lsls	r3, r3, #2
	ldr	r2, [sp, #92]
	add	r3, r3, r2
	vldr.32	s15, [r3]
	.loc 1 89 39 discriminator 1
	vcmpe.f32	s15, #0
	vmrs	APSR_nzcv, FPSCR
	ble	.L20
	.loc 1 91 25
	ldrb	r3, [sp, #53]
	eor	r3, r3, #1
	uxtb	r3, r3
	.loc 1 91 24
	cmp	r3, #0
	beq	.L22
	.loc 1 93 40
	ldr	r3, [sp, #60]
	ldr	r2, [sp, #44]
	add	r3, r3, r2
	ldr	r1, [sp, #56]
	ldr	r2, .L26+12
	mov	r0, r3
	bl	snprintf
	str	r0, [sp, #48]
	.loc 1 94 28
	ldr	r3, [sp, #48]
	cmp	r3, #0
	blt	.L11
	.loc 1 94 46 discriminator 1
	ldr	r2, [sp, #48]
	ldr	r3, [sp, #56]
	cmp	r2, r3
	bge	.L11
	.loc 1 98 35
	ldr	r2, [sp, #56]
	ldr	r3, [sp, #48]
	subs	r3, r2, r3
	str	r3, [sp, #56]
	.loc 1 99 33
	ldr	r2, [sp, #60]
	ldr	r3, [sp, #48]
	add	r3, r3, r2
	str	r3, [sp, #60]
.L22:
	.loc 1 102 36
	ldr	r3, [sp, #60]
	ldr	r2, [sp, #44]
	adds	r4, r2, r3
	ldr	r5, [sp, #56]
	ldrb	r3, [sp, #52]	@ zero_extendqisi2
	adds	r6, r3, #1
	.loc 1 103 60
	ldrb	r3, [sp, #52]	@ zero_extendqisi2
	lsls	r3, r3, #2
	ldr	r2, [sp, #92]
	add	r3, r3, r2
	ldr	r3, [r3]	@ float
	.loc 1 102 36
	mov	r0, r3	@ float
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r3, r1
	strd	r2, [sp]
	mov	r3, r6
	ldr	r2, .L26+16
	mov	r1, r5
	mov	r0, r4
	bl	snprintf
	str	r0, [sp, #48]
	.loc 1 104 24
	ldr	r3, [sp, #48]
	cmp	r3, #0
	blt	.L11
	.loc 1 104 42 discriminator 1
	ldr	r2, [sp, #48]
	ldr	r3, [sp, #56]
	cmp	r2, r3
	bge	.L11
	.loc 1 108 31
	ldr	r2, [sp, #56]
	ldr	r3, [sp, #48]
	subs	r3, r2, r3
	str	r3, [sp, #56]
	.loc 1 109 29
	ldr	r2, [sp, #60]
	ldr	r3, [sp, #48]
	add	r3, r3, r2
	str	r3, [sp, #60]
	.loc 1 110 27
	movs	r3, #0
	strb	r3, [sp, #53]
.L20:
	.loc 1 87 69 discriminator 2
	ldrb	r3, [sp, #52]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [sp, #52]
.L19:
	.loc 1 87 50 discriminator 1
	ldrb	r2, [sp, #52]	@ zero_extendqisi2
	ldrb	r3, [sp, #88]	@ zero_extendqisi2
	cmp	r2, r3
	bcs	.L11
	.loc 1 87 50 is_stmt 0 discriminator 3
	ldr	r3, [sp, #56]
	cmp	r3, #0
	bgt	.L23
.L11:
.LBE5:
.LBE4:
.LBE2:
	.loc 1 117 11 is_stmt 1
	ldr	r3, [sp, #60]
	ldr	r2, [sp, #44]
	add	r3, r3, r2
	.loc 1 117 21
	movs	r2, #0
	strb	r2, [r3]
	.loc 1 119 12
	ldr	r3, [sp, #60]
	uxth	r3, r3
.L4:
	.loc 1 120 1
	mov	r0, r3
	add	sp, sp, #68
	.cfi_def_cfa_offset 20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L27:
	.align	2
.L26:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.cfi_endproc
.LFE12:
	.size	ble_location_data_format, .-ble_location_data_format
	.text
.Letext0:
	.file 2 "C:/Program Files/SEGGER/SEGGER Embedded Studio 8.24/include/stdint.h"
	.file 3 "./../filters/ekf.h"
	.file 4 "./../core/types.h"
	.file 5 "C:/Program Files/SEGGER/SEGGER Embedded Studio 8.24/include/stdio.h"
	.section	.debug_info,"",%progbits
.Ldebug_info0:
	.4byte	0x359
	.2byte	0x4
	.4byte	.Ldebug_abbrev0
	.byte	0x4
	.uleb128 0x1
	.4byte	.LASF45
	.byte	0xc
	.4byte	.LASF46
	.4byte	.LASF47
	.4byte	.Ldebug_ranges0+0
	.4byte	0
	.4byte	.Ldebug_line0
	.uleb128 0x2
	.byte	0x4
	.byte	0x5
	.ascii	"int\000"
	.uleb128 0x3
	.byte	0x4
	.4byte	0x39
	.uleb128 0x4
	.byte	0x1
	.byte	0x8
	.4byte	.LASF0
	.uleb128 0x5
	.4byte	0x32
	.uleb128 0x4
	.byte	0x4
	.byte	0x7
	.4byte	.LASF1
	.uleb128 0x3
	.byte	0x4
	.4byte	0x32
	.uleb128 0x4
	.byte	0x1
	.byte	0x6
	.4byte	.LASF2
	.uleb128 0x6
	.4byte	.LASF4
	.byte	0x2
	.2byte	0x111
	.byte	0x29
	.4byte	0x5f
	.uleb128 0x4
	.byte	0x1
	.byte	0x8
	.4byte	.LASF3
	.uleb128 0x6
	.4byte	.LASF5
	.byte	0x2
	.2byte	0x112
	.byte	0x29
	.4byte	0x73
	.uleb128 0x4
	.byte	0x2
	.byte	0x5
	.4byte	.LASF6
	.uleb128 0x6
	.4byte	.LASF7
	.byte	0x2
	.2byte	0x113
	.byte	0x29
	.4byte	0x87
	.uleb128 0x4
	.byte	0x2
	.byte	0x7
	.4byte	.LASF8
	.uleb128 0x4
	.byte	0x4
	.byte	0x5
	.4byte	.LASF9
	.uleb128 0x6
	.4byte	.LASF10
	.byte	0x2
	.2byte	0x115
	.byte	0x29
	.4byte	0xa2
	.uleb128 0x4
	.byte	0x4
	.byte	0x7
	.4byte	.LASF11
	.uleb128 0x4
	.byte	0x8
	.byte	0x5
	.4byte	.LASF12
	.uleb128 0x4
	.byte	0x8
	.byte	0x7
	.4byte	.LASF13
	.uleb128 0x7
	.4byte	.LASF14
	.byte	0x3
	.byte	0x1b
	.byte	0x1e
	.4byte	0xc8
	.uleb128 0x5
	.4byte	0xb7
	.uleb128 0x8
	.4byte	.LASF48
	.byte	0x28
	.byte	0x4
	.byte	0x24
	.byte	0x10
	.4byte	0x16c
	.uleb128 0x9
	.4byte	.LASF15
	.byte	0x4
	.byte	0x25
	.byte	0xe
	.4byte	0x7a
	.byte	0
	.uleb128 0xa
	.ascii	"x\000"
	.byte	0x4
	.byte	0x26
	.byte	0xb
	.4byte	0x16c
	.byte	0x4
	.uleb128 0xa
	.ascii	"y\000"
	.byte	0x4
	.byte	0x26
	.byte	0xe
	.4byte	0x16c
	.byte	0x8
	.uleb128 0xa
	.ascii	"z\000"
	.byte	0x4
	.byte	0x26
	.byte	0x11
	.4byte	0x16c
	.byte	0xc
	.uleb128 0x9
	.4byte	.LASF16
	.byte	0x4
	.byte	0x27
	.byte	0xa
	.4byte	0x178
	.byte	0x10
	.uleb128 0x9
	.4byte	.LASF17
	.byte	0x4
	.byte	0x28
	.byte	0xd
	.4byte	0x52
	.byte	0x11
	.uleb128 0x9
	.4byte	.LASF18
	.byte	0x4
	.byte	0x29
	.byte	0xe
	.4byte	0x95
	.byte	0x14
	.uleb128 0x9
	.4byte	.LASF19
	.byte	0x4
	.byte	0x2a
	.byte	0xd
	.4byte	0x66
	.byte	0x18
	.uleb128 0x9
	.4byte	.LASF20
	.byte	0x4
	.byte	0x2b
	.byte	0xd
	.4byte	0x52
	.byte	0x1a
	.uleb128 0x9
	.4byte	.LASF21
	.byte	0x4
	.byte	0x2c
	.byte	0xe
	.4byte	0x95
	.byte	0x1c
	.uleb128 0x9
	.4byte	.LASF22
	.byte	0x4
	.byte	0x2d
	.byte	0xb
	.4byte	0x16c
	.byte	0x20
	.uleb128 0x9
	.4byte	.LASF23
	.byte	0x4
	.byte	0x2e
	.byte	0xd
	.4byte	0x52
	.byte	0x24
	.byte	0
	.uleb128 0x4
	.byte	0x4
	.byte	0x4
	.4byte	.LASF24
	.uleb128 0x5
	.4byte	0x16c
	.uleb128 0x4
	.byte	0x1
	.byte	0x2
	.4byte	.LASF25
	.uleb128 0x5
	.4byte	0x178
	.uleb128 0xb
	.byte	0x20
	.byte	0x4
	.byte	0x32
	.byte	0x9
	.4byte	0x1fd
	.uleb128 0xa
	.ascii	"x\000"
	.byte	0x4
	.byte	0x33
	.byte	0xb
	.4byte	0x16c
	.byte	0
	.uleb128 0xa
	.ascii	"y\000"
	.byte	0x4
	.byte	0x33
	.byte	0xe
	.4byte	0x16c
	.byte	0x4
	.uleb128 0xa
	.ascii	"z\000"
	.byte	0x4
	.byte	0x33
	.byte	0x11
	.4byte	0x16c
	.byte	0x8
	.uleb128 0x9
	.4byte	.LASF26
	.byte	0x4
	.byte	0x34
	.byte	0xb
	.4byte	0x16c
	.byte	0xc
	.uleb128 0x9
	.4byte	.LASF27
	.byte	0x4
	.byte	0x34
	.byte	0x17
	.4byte	0x16c
	.byte	0x10
	.uleb128 0x9
	.4byte	.LASF28
	.byte	0x4
	.byte	0x34
	.byte	0x23
	.4byte	0x16c
	.byte	0x14
	.uleb128 0x9
	.4byte	.LASF29
	.byte	0x4
	.byte	0x35
	.byte	0xe
	.4byte	0x95
	.byte	0x18
	.uleb128 0x9
	.4byte	.LASF30
	.byte	0x4
	.byte	0x36
	.byte	0xa
	.4byte	0x178
	.byte	0x1c
	.uleb128 0x9
	.4byte	.LASF31
	.byte	0x4
	.byte	0x37
	.byte	0xd
	.4byte	0x52
	.byte	0x1d
	.byte	0
	.uleb128 0x7
	.4byte	.LASF32
	.byte	0x4
	.byte	0x38
	.byte	0x3
	.4byte	0x184
	.uleb128 0x5
	.4byte	0x1fd
	.uleb128 0xc
	.4byte	.LASF49
	.byte	0x5
	.byte	0x72
	.byte	0x8
	.4byte	0x25
	.4byte	0x22f
	.uleb128 0xd
	.4byte	0x45
	.uleb128 0xd
	.4byte	0x3e
	.uleb128 0xd
	.4byte	0x2c
	.uleb128 0xe
	.byte	0
	.uleb128 0xf
	.4byte	.LASF50
	.byte	0x1
	.byte	0x14
	.byte	0xa
	.4byte	0x7a
	.4byte	.LFB12
	.4byte	.LFE12-.LFB12
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x344
	.uleb128 0x10
	.4byte	.LASF33
	.byte	0x1
	.byte	0x14
	.byte	0x29
	.4byte	0x45
	.uleb128 0x2
	.byte	0x91
	.sleb128 -44
	.uleb128 0x10
	.4byte	.LASF34
	.byte	0x1
	.byte	0x15
	.byte	0x2d
	.4byte	0x7a
	.uleb128 0x2
	.byte	0x91
	.sleb128 -46
	.uleb128 0x10
	.4byte	.LASF35
	.byte	0x1
	.byte	0x16
	.byte	0x36
	.4byte	0x344
	.uleb128 0x2
	.byte	0x91
	.sleb128 -52
	.uleb128 0x10
	.4byte	.LASF36
	.byte	0x1
	.byte	0x17
	.byte	0x39
	.4byte	0x34a
	.uleb128 0x2
	.byte	0x91
	.sleb128 -56
	.uleb128 0x10
	.4byte	.LASF37
	.byte	0x1
	.byte	0x18
	.byte	0x2c
	.4byte	0x52
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x10
	.4byte	.LASF38
	.byte	0x1
	.byte	0x19
	.byte	0x31
	.4byte	0x350
	.uleb128 0x2
	.byte	0x91
	.sleb128 4
	.uleb128 0x10
	.4byte	.LASF39
	.byte	0x1
	.byte	0x1a
	.byte	0x30
	.4byte	0x356
	.uleb128 0x2
	.byte	0x91
	.sleb128 8
	.uleb128 0x11
	.4byte	.LASF40
	.byte	0x1
	.byte	0x21
	.byte	0x9
	.4byte	0x25
	.uleb128 0x2
	.byte	0x91
	.sleb128 -28
	.uleb128 0x11
	.4byte	.LASF41
	.byte	0x1
	.byte	0x22
	.byte	0x9
	.4byte	0x25
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x12
	.4byte	.LBB2
	.4byte	.LBE2-.LBB2
	.uleb128 0x11
	.4byte	.LASF42
	.byte	0x1
	.byte	0x3e
	.byte	0xe
	.4byte	0x178
	.uleb128 0x2
	.byte	0x91
	.sleb128 -33
	.uleb128 0x11
	.4byte	.LASF43
	.byte	0x1
	.byte	0x3f
	.byte	0xd
	.4byte	0x25
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x13
	.4byte	.LBB3
	.4byte	.LBE3-.LBB3
	.4byte	0x312
	.uleb128 0x14
	.ascii	"i\000"
	.byte	0x1
	.byte	0x42
	.byte	0x16
	.4byte	0x52
	.uleb128 0x2
	.byte	0x91
	.sleb128 -34
	.byte	0
	.uleb128 0x12
	.4byte	.LBB4
	.4byte	.LBE4-.LBB4
	.uleb128 0x11
	.4byte	.LASF44
	.byte	0x1
	.byte	0x56
	.byte	0x12
	.4byte	0x178
	.uleb128 0x2
	.byte	0x91
	.sleb128 -35
	.uleb128 0x12
	.4byte	.LBB5
	.4byte	.LBE5-.LBB5
	.uleb128 0x14
	.ascii	"i\000"
	.byte	0x1
	.byte	0x57
	.byte	0x1a
	.4byte	0x52
	.uleb128 0x2
	.byte	0x91
	.sleb128 -36
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x3
	.byte	0x4
	.4byte	0x209
	.uleb128 0x3
	.byte	0x4
	.4byte	0xc3
	.uleb128 0x3
	.byte	0x4
	.4byte	0x173
	.uleb128 0x3
	.byte	0x4
	.4byte	0x17f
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
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x4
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
	.uleb128 0x5
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x6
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
	.uleb128 0x13
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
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
	.uleb128 0x9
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
	.uleb128 0xa
	.uleb128 0xd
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
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xb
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
	.uleb128 0xc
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
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0xf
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
	.uleb128 0x10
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
	.uleb128 0x11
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
	.uleb128 0x12
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0x34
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
	.byte	0
	.section	.debug_pubnames,"",%progbits
	.4byte	0x38
	.2byte	0x2
	.4byte	.Ldebug_info0
	.4byte	0x35d
	.4byte	0x20e
	.ascii	"snprintf\000"
	.4byte	0x22f
	.ascii	"ble_location_data_format\000"
	.4byte	0
	.section	.debug_pubtypes,"",%progbits
	.4byte	0x140
	.2byte	0x2
	.4byte	.Ldebug_info0
	.4byte	0x35d
	.4byte	0x25
	.ascii	"int\000"
	.4byte	0x32
	.ascii	"char\000"
	.4byte	0x3e
	.ascii	"unsigned int\000"
	.4byte	0x4b
	.ascii	"signed char\000"
	.4byte	0x5f
	.ascii	"unsigned char\000"
	.4byte	0x52
	.ascii	"uint8_t\000"
	.4byte	0x73
	.ascii	"short int\000"
	.4byte	0x66
	.ascii	"int16_t\000"
	.4byte	0x87
	.ascii	"short unsigned int\000"
	.4byte	0x7a
	.ascii	"uint16_t\000"
	.4byte	0x8e
	.ascii	"long int\000"
	.4byte	0xa2
	.ascii	"long unsigned int\000"
	.4byte	0x95
	.ascii	"uint32_t\000"
	.4byte	0xa9
	.ascii	"long long int\000"
	.4byte	0xb0
	.ascii	"long long unsigned int\000"
	.4byte	0xb7
	.ascii	"anchor_info_t\000"
	.4byte	0x16c
	.ascii	"float\000"
	.4byte	0x178
	.ascii	"_Bool\000"
	.4byte	0xc8
	.ascii	"anchor_info_s\000"
	.4byte	0x1fd
	.ascii	"position_t\000"
	.4byte	0
	.section	.debug_aranges,"",%progbits
	.4byte	0x1c
	.2byte	0x2
	.4byte	.Ldebug_info0
	.byte	0x4
	.byte	0
	.2byte	0
	.2byte	0
	.4byte	.LFB12
	.4byte	.LFE12-.LFB12
	.4byte	0
	.4byte	0
	.section	.debug_ranges,"",%progbits
.Ldebug_ranges0:
	.4byte	.LFB12
	.4byte	.LFE12
	.4byte	0
	.4byte	0
	.section	.debug_line,"",%progbits
.Ldebug_line0:
	.section	.debug_str,"MS",%progbits,1
.LASF19:
	.ascii	"last_rssi_dbm\000"
.LASF18:
	.ascii	"slot_start_us\000"
.LASF34:
	.ascii	"buffer_size\000"
.LASF20:
	.ascii	"quality_score\000"
.LASF28:
	.ascii	"variance_z\000"
.LASF31:
	.ascii	"num_anchors_used\000"
.LASF9:
	.ascii	"long int\000"
.LASF49:
	.ascii	"snprintf\000"
.LASF8:
	.ascii	"short unsigned int\000"
.LASF48:
	.ascii	"anchor_info_s\000"
.LASF14:
	.ascii	"anchor_info_t\000"
.LASF32:
	.ascii	"position_t\000"
.LASF36:
	.ascii	"anchors\000"
.LASF21:
	.ascii	"last_range_time_us\000"
.LASF43:
	.ascii	"dist_written\000"
.LASF24:
	.ascii	"float\000"
.LASF41:
	.ascii	"remaining\000"
.LASF40:
	.ascii	"written\000"
.LASF3:
	.ascii	"unsigned char\000"
.LASF47:
	.ascii	"C:\\Users\\tmoussa\\Desktop\\UWB\\DS-TWR decwave - "
	.ascii	"indoor localization\\devices\\Tag\\SES\000"
.LASF29:
	.ascii	"timestamp_us\000"
.LASF23:
	.ascii	"consecutive_failures\000"
.LASF39:
	.ascii	"distance_valid\000"
.LASF46:
	.ascii	"C:\\Users\\tmoussa\\Desktop\\UWB\\DS-TWR decwave - "
	.ascii	"indoor localization\\devices\\Tag\\ble\\ble_locatio"
	.ascii	"n_data.c\000"
.LASF11:
	.ascii	"long unsigned int\000"
.LASF35:
	.ascii	"position\000"
.LASF1:
	.ascii	"unsigned int\000"
.LASF13:
	.ascii	"long long unsigned int\000"
.LASF4:
	.ascii	"uint8_t\000"
.LASF15:
	.ascii	"anchor_id\000"
.LASF5:
	.ascii	"int16_t\000"
.LASF2:
	.ascii	"signed char\000"
.LASF17:
	.ascii	"slot_order\000"
.LASF12:
	.ascii	"long long int\000"
.LASF42:
	.ascii	"has_valid_distance\000"
.LASF22:
	.ascii	"last_distance_m\000"
.LASF6:
	.ascii	"short int\000"
.LASF50:
	.ascii	"ble_location_data_format\000"
.LASF33:
	.ascii	"buffer\000"
.LASF7:
	.ascii	"uint16_t\000"
.LASF44:
	.ascii	"first\000"
.LASF30:
	.ascii	"is_valid\000"
.LASF10:
	.ascii	"uint32_t\000"
.LASF37:
	.ascii	"anchor_count\000"
.LASF0:
	.ascii	"char\000"
.LASF45:
	.ascii	"GNU C99 14.2.1 20241119 -fmessage-length=0 -std=gnu"
	.ascii	"99 -mcpu=cortex-m4 -mlittle-endian -mfloat-abi=hard"
	.ascii	" -mabi=aapcs -mfpu=fpv4-sp-d16 -mthumb -munaligned-"
	.ascii	"access -mtp=soft -mfp16-format=ieee -gdwarf-4 -g2 -"
	.ascii	"gpubnames -fomit-frame-pointer -ffunction-sections "
	.ascii	"-fdata-sections -fshort-enums -fno-common\000"
.LASF38:
	.ascii	"distances\000"
.LASF26:
	.ascii	"variance_x\000"
.LASF27:
	.ascii	"variance_y\000"
.LASF16:
	.ascii	"is_active\000"
.LASF25:
	.ascii	"_Bool\000"
	.global	__aeabi_f2d
	.ident	"GCC: (based on arm-14.2.Rel1 source release) 14.2.1 20241119"

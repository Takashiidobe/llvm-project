// RUN: llvm-mc -triple thumbv8-none-linux-gnu -mattr=+rdm -show-encoding < %s | FileCheck %s --check-prefix=CHECK-THUMB
// RUN: llvm-mc -triple armv8-none-linux-gnu -mattr=+rdm -show-encoding < %s | FileCheck %s --check-prefix=CHECK-ARM
// RUN: not llvm-mc -triple thumbv8-none-linux-gnu -mattr=+neon -show-encoding < %s 2>&1 | FileCheck %s --check-prefix=CHECK-NO-RDM
// RUN: not llvm-mc -triple armv8-none-linux-gnu -mattr=+neon -show-encoding < %s 2>&1 | FileCheck %s --check-prefix=CHECK-NO-RDM

  .text
  vqrdmlah.s16 d0, d1, d2
  vqrdmlah.s32 q0, q1, q2
  vqrdmlah.s16 d0, d1, d2[0]
  vqrdmlsh.s16 d0, d1, d2
  vqrdmlsh.s32 q0, q1, q2
  vqrdmlsh.s32 q0, q1, d2[0]

// CHECK-THUMB: vqrdmlah.s16 d0, d1, d2 @ encoding: [0x11,0xff,0x12,0x0b]
// CHECK-THUMB: vqrdmlah.s32 q0, q1, q2 @ encoding: [0x22,0xff,0x54,0x0b]
// CHECK-THUMB: vqrdmlah.s16 d0, d1, d2[0] @ encoding: [0x91,0xef,0x42,0x0e]
// CHECK-THUMB: vqrdmlsh.s16 d0, d1, d2 @ encoding: [0x11,0xff,0x12,0x0c]
// CHECK-THUMB: vqrdmlsh.s32 q0, q1, q2 @ encoding: [0x22,0xff,0x54,0x0c]
// CHECK-THUMB: vqrdmlsh.s32 q0, q1, d2[0] @ encoding: [0xa2,0xff,0x42,0x0f]

// CHECK-ARM: vqrdmlah.s16 d0, d1, d2 @ encoding: [0x12,0x0b,0x11,0xf3]
// CHECK-ARM: vqrdmlah.s32 q0, q1, q2 @ encoding: [0x54,0x0b,0x22,0xf3]
// CHECK-ARM: vqrdmlah.s16 d0, d1, d2[0] @ encoding: [0x42,0x0e,0x91,0xf2]
// CHECK-ARM: vqrdmlsh.s16 d0, d1, d2 @ encoding: [0x12,0x0c,0x11,0xf3]
// CHECK-ARM: vqrdmlsh.s32 q0, q1, q2 @ encoding: [0x54,0x0c,0x22,0xf3]
// CHECK-ARM: vqrdmlsh.s32 q0, q1, d2[0] @ encoding: [0x42,0x0f,0xa2,0xf3]

// CHECK-NO-RDM: error: instruction requires: rdm

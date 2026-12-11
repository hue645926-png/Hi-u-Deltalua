// HeroSkin_4 / MontgomeryMultiply64: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00013_MontgomeryMultiply64.ifx.
// CFG: M00013_MontgomeryMultiply64.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 13 · 279 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    v0 = new System.UInt32[66];
    v1 = 0;
    goto L167;   // 167
L7:
    v2 = ((I8)0);
    v3 = ((U8)a0[v1]);
    v4 = 0;
    goto L45;   // 45
L18:
    v5 = ((((U8)v0[v4]) + (v3 * ((U8)a1[v4]))) + v2);
    v0[v4] = ((U4)v5);
    v2 = (v5 >>> 32);
    v4 = (v4 + 1);
L45:
    v17 = (v4 < 64);
    var __condition50 = v17;
    if (__condition50) goto L18;
L51:
    v6 = (((U8)v0[64]) + v2);
    v0[64] = ((U4)v6);
    v0[65] = ((U4)(v6 >>> 32));
    v7 = ((U4)(((U8)v0[0]) * ((U8)a3)));
    v8 = (((U8)v0[0]) + (((U8)v7) * ((U8)a2[0])));
    v9 = (v8 >>> 32);
    v4 = 1;
    goto L129;   // 129
L99:
    v10 = ((((U8)v0[v4]) + (((U8)v7) * ((U8)a2[v4]))) + v9);
    v0[(v4 - 1)] = ((U4)v10);
    v9 = (v10 >>> 32);
    v4 = (v4 + 1);
L129:
    v17 = (v4 < 64);
    var __condition134 = v17;
    if (__condition134) goto L99;
L135:
    v11 = (((U8)v0[64]) + v9);
    v0[63] = ((U4)v11);
    v0[64] = ((U4)(((U8)v0[65]) + (v11 >>> 32)));
    v0[65] = 0;
    v1 = (v1 + 1);
L167:
    v17 = (v1 < 64);
    var __condition172 = v17;
    if (__condition172) goto L7;
L173:
    v12 = new System.UInt32[64];
    v13 = ((I8)0);
    v1 = 0;
    goto L227;   // 227
L182:
    v14 = ((((U8)v0[v1]) - ((U8)a2[v1])) - v13);
    v17 = ((v14 < ((I8)0)) == 0);
    var __condition202 = v17;
    if (__condition202) goto L215;
L203:
    v12[v1] = ((U4)(v14 + 4294967296L));
    v13 = ((I8)1);
    goto L223;   // 223
L215:
    v12[v1] = ((U4)v14);
    v13 = ((I8)0);
L223:
    v1 = (v1 + 1);
L227:
    v17 = (v1 < 64);
    var __condition232 = v17;
    if (__condition232) goto L182;
L233:
    var __condition237 = v0[64] >u 0;
    if (__condition237) goto L245;
L238:
    var __edge0_0 = ((v13 == ((I8)0)) == 0);
    __stack0 = __edge0_0;
    goto L246;   // 246
L245:
    var __edge1_0 = 0;
    __stack0 = __edge1_0;
L246:
    v17 = __stack0;
    var __condition248 = v17;
    if (__condition248) goto L252;
L249:
    v16 = v12;
    goto L277;   // 277
L252:
    v15 = new System.UInt32[64];
    v1 = 0;
    goto L268;   // 268
L258:
    v15[v1] = v0[v1];
    v1 = (v1 + 1);
L268:
    v17 = (v1 < 64);
    var __condition273 = v17;
    if (__condition273) goto L258;
L274:
    v16 = v15;
    goto L277;   // 277
L277:
return v16;

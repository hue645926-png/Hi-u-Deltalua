// HeroSkin_4 / WrapExchangeKeyRSA: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00010_WrapExchangeKeyRSA.ifx.
// CFG: M00010_WrapExchangeKeyRSA.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 10 · 144 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    v0 = new System.Byte[256];
    v0[0] = 0;
    v0[1] = 2;
    v1 = (253 - ((I4)a0.Length));
    v2 = new System.Byte[v1];
    a1.GetBytes(v2); // metadata: void
    v3 = 0;
    goto L56;   // 56
L27:
    v4 = v2[v3];
    v14 = ((v4 == 0) == 0);
    var __condition38 = v14;
    if (__condition38) goto L46;
L39:
    v4 = ((U1)((v3 & 126) | 1));
L46:
    v0[(2 + v3)] = v4;
    v3 = (v3 + 1);
L56:
    v14 = (v3 < v1);
    var __condition61 = v14;
    if (__condition61) goto L27;
L62:
    v0[(2 + v1)] = 0;
    System.Buffer.BlockCopy(a0, 0, v0, (3 + v1), ((I4)a0.Length)); // metadata: void
    var call_79 = M00011_BigEndianBytesToLimbs(v0); // VM call; one return from target VM Ret operand
    v5 = call_79;
    var call_82 = "e4aca6581f38f9755c1240e80825e19a4d8452e4ae53faebf9ed19f49414cf828c0565b731ea558daeb0c9c8694529dabb14d325dd8aa1e39e2d0f2879aca3843a88f5621eeb7dbeac53f95737528092e197bdfd2b973d3676632ed20fdc34abd4885e9c4bcf84310c62ff8d3b7a0fae2bd6d6686b08e8743be11f5e753d7c31936c16ee54ad7e4167d6b86d3a3c57cffbe2612317de2294feb3c9789bc862c72075099780718ce92376f3c016d5e1e5b1f1062ed7e58866ce6d29f2d4cad6baba07b3a961b3f812ce6f52ce46d3545cab698f7cb4af40a00d573c33fcff2652f3fe1e28f09267c000241e953580c8f36573f8ed452d7562a375e8508a27afb5" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    var call_83 = M00012_HexTo64Limbs(call_82); // VM call; one return from target VM Ret operand
    v6 = call_83;
    var call_86 = "19664c5cf27d793923d700a9f8e67fdbef8b6bf09bdf5eb35107d866fe1b03e45b3e9bbaad029ec2e33b01a6d961670520213f64180d61d3925b1e135fb2984fea0b303ea585d690c8c508e92c796db8e8ab881b04c8dd22438df6789177d4fc5bd5f263554b6d6493c3c347e07691955839eab86fa6001e6fa8a6a8c13b29a88449efcb127f8058c19ac18ec7c2936d47eee5ed8c0e94f4334752fbf7043d9eefb4c7cec8207926cd8dfd9fcbc02380a4530afac7a7ccccafc03ba4d73eb15a5e8f93ec117ad8f0df0bbeec0a41dc6714a7c797e0b2c0958702f4e2fa53ee2d6254fb188baf9f88c6dcde36115b36daf92d9a7fafb926d1199af3ac70a094e3" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    var call_87 = M00012_HexTo64Limbs(call_86); // VM call; one return from target VM Ret operand
    v7 = call_87;
    v8 = new System.UInt32[64];
    v8[0] = 1;
    var call_100 = M00013_MontgomeryMultiply64(v5, v7, v6, 230750563); // VM call; one return from target VM Ret operand
    v9 = call_100;
    v10 = v9;
    v3 = 0;
    goto L117;   // 117
L107:
    var call_111 = M00013_MontgomeryMultiply64(v10, v10, v6, 230750563); // VM call; one return from target VM Ret operand
    v10 = call_111;
    v3 = (v3 + 1);
L117:
    v14 = (v3 < 16);
    var __condition122 = v14;
    if (__condition122) goto L107;
L123:
    var call_127 = M00013_MontgomeryMultiply64(v10, v9, v6, 230750563); // VM call; one return from target VM Ret operand
    v10 = call_127;
    var call_133 = M00013_MontgomeryMultiply64(v10, v8, v6, 230750563); // VM call; one return from target VM Ret operand
    v11 = call_133;
    var call_136 = M00014_LimbsToBigEndianBytes(v11); // VM call; one return from target VM Ret operand
    v12 = call_136;
    var call_139 = M00009_BytesToLowerHex(v12); // VM call; one return from target VM Ret operand
    v13 = call_139;
    goto L142;   // 142
L142:
return v13;

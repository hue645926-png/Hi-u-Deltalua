-- Tool By : t.me/xvaluex 
-- Official channel: t.me/UltimateEngine
-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Recovered = {}

-- Original source =?, lines 5-7.
-- First live path: PRIMARY._G[string:__ReleasePufferDownloader]
Recovered.ReleasePufferDownloader = function()
  local L0_1, L1_1
  L0_1 = Module
  L0_1 = L0_1.LitePackage
  L1_1 = L0_1
  L0_1 = L0_1.ReleasePufferDownloader
  L0_1(L1_1)
end

-- Original source =?, lines 5-14.
-- First live path: PRIMARY.debug.registry[number:1137].<upvalue:(*no name)>
Recovered.no_name = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  if A0_1 == L1_1 then
    L1_1 = _UPVALUE1_.ULuautils
    L1_1 = L1_1.IsLuaSLootingLogActive
    L2_1 = _UPVALUE1_.ELogLevel
    L2_1 = L2_1.Display
    return L1_1(L2_1)
  else
    L1_1 = _UPVALUE2_
    if A0_1 == L1_1 then
      L1_1 = _UPVALUE1_.ULuautils
      L1_1 = L1_1.IsLuaSLootingLogActive
      L2_1 = _UPVALUE1_.ELogLevel
      L2_1 = L2_1.Warning
      return L1_1(L2_1)
    else
      L1_1 = _UPVALUE3_
      if A0_1 == L1_1 then
        L1_1 = _UPVALUE1_.ULuautils
        L1_1 = L1_1.IsLuaSLootingLogActive
        L2_1 = _UPVALUE1_.ELogLevel
        L2_1 = L2_1.Error
        return L1_1(L2_1)
      end
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 8-10.
-- First live path: PRIMARY._G[string:OnCSPlayerInfoGetDownloadCosParamsRes].<upvalue:(*no name)>
Recovered.OnCSPlayerInfoGetDownloadCosParamsRes = function(...)
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = print
  L1_1 = ""
  L2_1 = "[LogUploadServer]"
  L3_1 = ...
  L0_1(L1_1, L2_1, L3_1)
end

-- Original source =?, lines 9-430.
-- First live path: PRIMARY._G[string:dflove_dump_primary_bytecode]
Recovered.dflove_dump_primary_bytecode = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1, L56_1, L57_1, L58_1, L59_1, L60_1, L61_1, L62_1, L63_1, L64_1, L65_1, L66_1, L67_1, L68_1, L69_1, L70_1, L71_1, L72_1, L73_1, L74_1, L75_1, L76_1, L77_1, L78_1, L79_1, L80_1, L81_1, L82_1, L83_1, L84_1, L85_1, L86_1
  if not A1_1 then
    L2_1 = {}
    A1_1 = L2_1
  end
  L2_1 = A1_1.max_nodes
  if not L2_1 then
    L2_1 = 500000
  end
  L3_1 = A1_1.max_table_entries
  if not L3_1 then
    L3_1 = 1000000
  end
  L4_1 = A1_1.max_thread_frames
  if not L4_1 then
    L4_1 = 256
  end
  L5_1 = A1_1.max_frame_locals
  if not L5_1 then
    L5_1 = 512
  end
  L6_1 = assert
  L7_1 = _G
  L7_1 = L7_1.dflove_dump_function
  L8_1 = "dflove proto bridge is not installed"
  L6_1 = L6_1(L7_1, L8_1)

  function L7_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = A0_1
    L2_2 = "/"
    L3_2 = A0_2
    L1_2 = L1_2 .. L2_2 .. L3_2
    return L1_2
  end

  function L8_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = tostring
    L2_2 = A0_2 or L2_2
    if not A0_2 then
      L2_2 = ""
    end
    L1_2 = L1_2(L2_2)
    L3_2 = L1_2
    L2_2 = L1_2.gsub
    L4_2 = "\\"
    L5_2 = "\\\\"
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L1_2 = L2_2
    L3_2 = L1_2
    L2_2 = L1_2.gsub
    L4_2 = "\t"
    L5_2 = "\\t"
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L1_2 = L2_2
    L3_2 = L1_2
    L2_2 = L1_2.gsub
    L4_2 = "\r"
    L5_2 = "\\r"
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L1_2 = L2_2
    L3_2 = L1_2
    L2_2 = L1_2.gsub
    L4_2 = "\n"
    L5_2 = "\\n"
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L1_2 = L2_2
    return L1_2
  end

  function L9_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = #A0_2
    if 1024 < L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.sub
      L3_2 = 1
      L4_2 = 1024
      L1_2 = L1_2(L2_2, L3_2, L4_2)
      L2_2 = "<path-truncated>"
      L1_2 = L1_2 .. L2_2
      return L1_2
    end
    return A0_2
  end

  function L10_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    L1_2 = pcall
    L2_2 = tostring
    L3_2 = A0_2
    L1_2, L2_2 = L1_2(L2_2, L3_2)
    if not L1_2 then
      L3_2 = "<tostring-error>"
      return L3_2
    end
    L4_2 = L2_2
    L3_2 = L2_2.gsub
    L5_2 = "[%z\001-\031\127]"
    L6_2 = "?"
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L2_2 = L3_2
    L3_2 = #L2_2
    if 80 < L3_2 then
      L4_2 = L2_2
      L3_2 = L2_2.sub
      L5_2 = 1
      L6_2 = 80
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      L4_2 = "<truncated>"
      L2_2 = L3_2 .. L4_2
    end
    return L2_2
  end

  function L11_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = tostring
    L2_2 = A0_2 or L2_2
    if not A0_2 then
      L2_2 = "unknown"
    end
    L1_2 = L1_2(L2_2)
    L3_2 = L1_2
    L2_2 = L1_2.gsub
    L4_2 = "^@"
    L5_2 = ""
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L1_2 = L2_2
    L3_2 = L1_2
    L2_2 = L1_2.gsub
    L4_2 = "[^%w%._%-]"
    L5_2 = "_"
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L1_2 = L2_2
    L3_2 = L1_2
    L2_2 = L1_2.gsub
    L4_2 = "_+"
    L5_2 = "_"
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L1_2 = L2_2
    if L1_2 == "" then
      L1_2 = "unknown"
    end
    L2_2 = #L1_2
    if 80 < L2_2 then
      L3_2 = L1_2
      L2_2 = L1_2.sub
      L4_2 = -80
      L2_2 = L2_2(L3_2, L4_2)
      L1_2 = L2_2
    end
    return L1_2
  end

  function L12_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L2_2 = io
    L2_2 = L2_2.open
    L3_2 = A0_2
    L4_2 = "wb"
    L2_2, L3_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      L4_2 = nil
      L5_2 = L3_2
      return L4_2, L5_2
    end
    L5_2 = L2_2
    L4_2 = L2_2.write
    L6_2 = A1_2
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    L7_2 = L2_2
    L6_2 = L2_2.close
    L6_2(L7_2)
    if not L4_2 then
      L6_2 = nil
      L7_2 = L5_2
      return L6_2, L7_2
    end
    L6_2 = true
    return L6_2
  end

  L13_1 = assert
  L14_1 = io
  L14_1 = L14_1.open
  L15_1 = L7_1
  L16_1 = "functions.tsv"
  L15_1 = L15_1(L16_1)
  L16_1 = "wb"
  L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1, L56_1, L57_1, L58_1, L59_1, L60_1, L61_1, L62_1, L63_1, L64_1, L65_1, L66_1, L67_1, L68_1, L69_1, L70_1, L71_1, L72_1, L73_1, L74_1, L75_1, L76_1, L77_1, L78_1, L79_1, L80_1, L81_1, L82_1, L83_1, L84_1, L85_1, L86_1 = L14_1(L15_1, L16_1)
  L13_1 = L13_1(L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1, L56_1, L57_1, L58_1, L59_1, L60_1, L61_1, L62_1, L63_1, L64_1, L65_1, L66_1, L67_1, L68_1, L69_1, L70_1, L71_1, L72_1, L73_1, L74_1, L75_1, L76_1, L77_1, L78_1, L79_1, L80_1, L81_1, L82_1, L83_1, L84_1, L85_1, L86_1)
  L14_1 = assert
  L15_1 = io
  L15_1 = L15_1.open
  L16_1 = L7_1
  L17_1 = "sources.tsv"
  L16_1 = L16_1(L17_1)
  L17_1 = "wb"
  L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1, L56_1, L57_1, L58_1, L59_1, L60_1, L61_1, L62_1, L63_1, L64_1, L65_1, L66_1, L67_1, L68_1, L69_1, L70_1, L71_1, L72_1, L73_1, L74_1, L75_1, L76_1, L77_1, L78_1, L79_1, L80_1, L81_1, L82_1, L83_1, L84_1, L85_1, L86_1 = L15_1(L16_1, L17_1)
  L14_1 = L14_1(L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1, L56_1, L57_1, L58_1, L59_1, L60_1, L61_1, L62_1, L63_1, L64_1, L65_1, L66_1, L67_1, L68_1, L69_1, L70_1, L71_1, L72_1, L73_1, L74_1, L75_1, L76_1, L77_1, L78_1, L79_1, L80_1, L81_1, L82_1, L83_1, L84_1, L85_1, L86_1)
  L15_1 = assert
  L16_1 = io
  L16_1 = L16_1.open
  L17_1 = L7_1
  L18_1 = "modules.tsv"
  L17_1 = L17_1(L18_1)
  L18_1 = "wb"
  L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1, L56_1, L57_1, L58_1, L59_1, L60_1, L61_1, L62_1, L63_1, L64_1, L65_1, L66_1, L67_1, L68_1, L69_1, L70_1, L71_1, L72_1, L73_1, L74_1, L75_1, L76_1, L77_1, L78_1, L79_1, L80_1, L81_1, L82_1, L83_1, L84_1, L85_1, L86_1 = L16_1(L17_1, L18_1)
  L15_1 = L15_1(L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1, L56_1, L57_1, L58_1, L59_1, L60_1, L61_1, L62_1, L63_1, L64_1, L65_1, L66_1, L67_1, L68_1, L69_1, L70_1, L71_1, L72_1, L73_1, L74_1, L75_1, L76_1, L77_1, L78_1, L79_1, L80_1, L81_1, L82_1, L83_1, L84_1, L85_1, L86_1)
  L16_1 = assert
  L17_1 = io
  L17_1 = L17_1.open
  L18_1 = L7_1
  L19_1 = "errors.tsv"
  L18_1 = L18_1(L19_1)
  L19_1 = "wb"
  L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1, L56_1, L57_1, L58_1, L59_1, L60_1, L61_1, L62_1, L63_1, L64_1, L65_1, L66_1, L67_1, L68_1, L69_1, L70_1, L71_1, L72_1, L73_1, L74_1, L75_1, L76_1, L77_1, L78_1, L79_1, L80_1, L81_1, L82_1, L83_1, L84_1, L85_1, L86_1 = L17_1(L18_1, L19_1)
  L16_1 = L16_1(L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1, L56_1, L57_1, L58_1, L59_1, L60_1, L61_1, L62_1, L63_1, L64_1, L65_1, L66_1, L67_1, L68_1, L69_1, L70_1, L71_1, L72_1, L73_1, L74_1, L75_1, L76_1, L77_1, L78_1, L79_1, L80_1, L81_1, L82_1, L83_1, L84_1, L85_1, L86_1)
  L18_1 = L13_1
  L17_1 = L13_1.write
  L19_1 = "id\tidentity\tsource\tshort_src\tlinedefined\tlastlinedefined"
  L20_1 = "\tnups\tnparams\tisvararg\tname\tnamewhat\tfirst_path"
  L21_1 = "\tbytecode_file\tbytecode_size\tstatus\terror\n"
  L17_1(L18_1, L19_1, L20_1, L21_1)
  L18_1 = L14_1
  L17_1 = L14_1.write
  L19_1 = "source\tfunction_count\tdumped_count\tbytecode_bytes\n"
  L17_1(L18_1, L19_1)
  L18_1 = L15_1
  L17_1 = L15_1.write
  L19_1 = "name\ttype\tidentity\n"
  L17_1(L18_1, L19_1)
  L18_1 = L16_1
  L17_1 = L16_1.write
  L19_1 = "scope\toperation\tdetail\n"
  L17_1(L18_1, L19_1)
  L17_1 = {}
  L18_1 = {}
  L19_1 = 1
  L20_1 = 0
  L21_1 = {}
  L22_1 = {}
  L23_1 = 0
  L24_1 = 0
  L25_1 = 0
  L26_1 = 0
  L27_1 = 0
  L28_1 = 0
  L29_1 = 0
  L30_1 = 0
  L31_1 = 0
  L32_1 = 0
  L33_1 = 0

  function L34_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
    L3_2 = _UPVALUE0_
    L3_2 = L3_2 + 1
    _UPVALUE0_ = L3_2
    L3_2 = _UPVALUE1_
    L4_2 = L3_2
    L3_2 = L3_2.write
    L5_2 = _UPVALUE2_
    L6_2 = A0_2
    L5_2 = L5_2(L6_2)
    L6_2 = "\t"
    L7_2 = _UPVALUE2_
    L8_2 = A1_2
    L7_2 = L7_2(L8_2)
    L8_2 = "\t"
    L9_2 = _UPVALUE2_
    L10_2 = A2_2
    L9_2 = L9_2(L10_2)
    L10_2 = "\n"
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  end

  function L35_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2
    L2_2 = type
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    if L2_2 ~= "table" and L2_2 ~= "function" and L2_2 ~= "thread" and L2_2 ~= "userdata" then
      return
    end
    L3_2 = _UPVALUE1_[A0_2]
    if L3_2 then
      L3_2 = _UPVALUE2_
      L3_2 = L3_2 + 1
      _UPVALUE2_ = L3_2
      return
    end
    L3_2 = _UPVALUE3_
    L4_2 = _UPVALUE4_
    if L3_2 >= L4_2 then
      L3_2 = _UPVALUE5_
      L3_2 = L3_2 + 1
      _UPVALUE5_ = L3_2
      return
    end
    _UPVALUE1_[A0_2] = true
    L3_2 = _UPVALUE3_
    L3_2 = L3_2 + 1
    _UPVALUE3_ = L3_2
    L3_2 = _UPVALUE6_
    L3_2 = L3_2 + 1
    _UPVALUE6_ = L3_2
    L3_2 = _UPVALUE6_
    _UPVALUE7_[L3_2] = A0_2
    L3_2 = _UPVALUE6_
    L4_2 = _UPVALUE9_
    L5_2 = A1_2
    L4_2 = L4_2(L5_2)
    _UPVALUE8_[L3_2] = L4_2
  end

  function L36_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2, L42_2, L43_2, L44_2, L45_2, L46_2
    L2_2 = _UPVALUE0_
    L2_2 = L2_2 + 1
    _UPVALUE0_ = L2_2
    L2_2 = pcall
    L3_2 = debug
    L3_2 = L3_2.getinfo
    L4_2 = A0_2
    L5_2 = "nSlu"
    L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
    if not L2_2 or not L3_2 then
      L4_2 = _UPVALUE2_
      L5_2 = A1_2
      L6_2 = "debug.getinfo"
      L7_2 = L3_2
      L4_2(L5_2, L6_2, L7_2)
      return
    end
    L4_2 = L3_2.what
    if L4_2 == "Lua" then
      L4_2 = _UPVALUE3_
      L4_2 = L4_2 + 1
      _UPVALUE3_ = L4_2
      L4_2 = L3_2.source
      if not L4_2 then
        L4_2 = ""
      end
      L5_2 = _UPVALUE4_[L4_2]
      if not L5_2 then
        L6_2 = {}
        L6_2.functions = 0
        L6_2.dumped = 0
        L6_2.bytes = 0
        L5_2 = L6_2
        _UPVALUE4_[L4_2] = L5_2
      end
      L6_2 = L5_2.functions
      L6_2 = L6_2 + 1
      L5_2.functions = L6_2
      L6_2 = string
      L6_2 = L6_2.format
      L7_2 = "bytecode/%06d_%s_L%d-%d.luac"
      L8_2 = _UPVALUE3_
      L9_2 = _UPVALUE5_
      L10_2 = L3_2.short_src
      if L10_2 ~= "" then
        L10_2 = L3_2.short_src
        if L10_2 then
          goto lbl_54
        end
      end
      L10_2 = L4_2
      ::lbl_54::
      L9_2 = L9_2(L10_2)
      L10_2 = L3_2.linedefined
      if not L10_2 then
        L10_2 = -1
      end
      L11_2 = L3_2.lastlinedefined
      if not L11_2 then
        L11_2 = -1
      end
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
      L7_2 = pcall
      L8_2 = _UPVALUE6_
      L9_2 = A0_2
      L10_2 = false
      L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2, L10_2)
      L10_2 = "error"
      L11_2 = ""
      L12_2 = 0
      if L7_2 then
        L13_2 = type
        L14_2 = L8_2
        L13_2 = L13_2(L14_2)
        if L13_2 == "string" then
          L13_2 = _UPVALUE7_
          L14_2 = _UPVALUE8_
          L15_2 = L6_2
          L14_2 = L14_2(L15_2)
          L15_2 = L8_2
          L13_2, L14_2 = L13_2(L14_2, L15_2)
          if L13_2 then
            L10_2 = "dumped"
            L12_2 = #L8_2
            L15_2 = _UPVALUE9_
            L15_2 = L15_2 + 1
            _UPVALUE9_ = L15_2
            L15_2 = _UPVALUE10_
            L15_2 = L15_2 + L12_2
            _UPVALUE10_ = L15_2
            L15_2 = L5_2.dumped
            L15_2 = L15_2 + 1
            L5_2.dumped = L15_2
            L15_2 = L5_2.bytes
            L15_2 = L15_2 + L12_2
            L5_2.bytes = L15_2
          else
            L15_2 = tostring
            L16_2 = L14_2
            L15_2 = L15_2(L16_2)
            L11_2 = L15_2
            L15_2 = _UPVALUE2_
            L16_2 = A1_2
            L17_2 = "write bytecode"
            L18_2 = L11_2
            L15_2(L16_2, L17_2, L18_2)
          end
      end
      else
        L13_2 = tostring
        L14_2 = L9_2 or L14_2
        if not L7_2 or not L9_2 then
          L14_2 = L8_2
        end
        L13_2 = L13_2(L14_2)
        L11_2 = L13_2
        L13_2 = _UPVALUE2_
        L14_2 = A1_2
        L15_2 = "dflove_dump_function"
        L16_2 = L11_2
        L13_2(L14_2, L15_2, L16_2)
      end
      L13_2 = _UPVALUE11_
      L14_2 = L13_2
      L13_2 = L13_2.write
      L15_2 = _UPVALUE3_
      L16_2 = "\t"
      L17_2 = _UPVALUE12_
      L18_2 = A0_2
      L17_2 = L17_2(L18_2)
      L18_2 = "\t"
      L19_2 = _UPVALUE12_
      L20_2 = L4_2
      L19_2 = L19_2(L20_2)
      L20_2 = "\t"
      L21_2 = _UPVALUE12_
      L22_2 = L3_2.short_src
      if not L22_2 then
        L22_2 = ""
      end
      L21_2 = L21_2(L22_2)
      L22_2 = "\t"
      L23_2 = L3_2.linedefined
      if not L23_2 then
        L23_2 = -1
      end
      L24_2 = "\t"
      L25_2 = L3_2.lastlinedefined
      if not L25_2 then
        L25_2 = -1
      end
      L26_2 = "\t"
      L27_2 = L3_2.nups
      if not L27_2 then
        L27_2 = -1
      end
      L28_2 = "\t"
      L29_2 = L3_2.nparams
      if not L29_2 then
        L29_2 = -1
      end
      L30_2 = "\t"
      L31_2 = L3_2.isvararg
      if L31_2 then
        L31_2 = "true"
        if L31_2 then
          goto lbl_171
        end
      end
      L31_2 = "false"
      ::lbl_171::
      L32_2 = "\t"
      L33_2 = _UPVALUE12_
      L34_2 = L3_2.name
      if not L34_2 then
        L34_2 = ""
      end
      L33_2 = L33_2(L34_2)
      L34_2 = "\t"
      L35_2 = _UPVALUE12_
      L36_2 = L3_2.namewhat
      if not L36_2 then
        L36_2 = ""
      end
      L35_2 = L35_2(L36_2)
      L36_2 = "\t"
      L37_2 = _UPVALUE12_
      L38_2 = A1_2
      L37_2 = L37_2(L38_2)
      L38_2 = "\t"
      L39_2 = _UPVALUE12_
      L40_2 = L6_2
      L39_2 = L39_2(L40_2)
      L40_2 = "\t"
      L41_2 = L12_2
      L42_2 = "\t"
      L43_2 = L10_2
      L44_2 = "\t"
      L45_2 = _UPVALUE12_
      L46_2 = L11_2
      L45_2 = L45_2(L46_2)
      L46_2 = "\n"
      L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2, L42_2, L43_2, L44_2, L45_2, L46_2)
      L13_2 = _UPVALUE3_
      L13_2 = L13_2 % 128
      if L13_2 == 0 then
        L13_2 = _UPVALUE11_
        L14_2 = L13_2
        L13_2 = L13_2.flush
        L13_2(L14_2)
        L13_2 = _UPVALUE13_
        L14_2 = L13_2
        L13_2 = L13_2.flush
        L13_2(L14_2)
      end
    end
    L4_2 = debug
    L4_2 = L4_2.getupvalue
    if L4_2 then
      L4_2 = 1
      L5_2 = 1024
      L6_2 = 1
      for L7_2 = L4_2, L5_2, L6_2 do
        L8_2 = pcall
        L9_2 = debug
        L9_2 = L9_2.getupvalue
        L10_2 = A0_2
        L11_2 = L7_2
        L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2)
        if not L8_2 then
          L11_2 = _UPVALUE2_
          L12_2 = A1_2
          L13_2 = "debug.getupvalue"
          L14_2 = L9_2
          L11_2(L12_2, L13_2, L14_2)
          break
        end
        if L9_2 == nil then
          break
        end
        L11_2 = _UPVALUE14_
        L12_2 = L10_2
        L13_2 = _UPVALUE15_
        L14_2 = A1_2
        L15_2 = ".<upvalue:"
        L16_2 = _UPVALUE12_
        L17_2 = L9_2
        L16_2 = L16_2(L17_2)
        L17_2 = ">"
        L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2
        L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2, L42_2, L43_2, L44_2, L45_2, L46_2 = L13_2(L14_2)
        L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2, L42_2, L43_2, L44_2, L45_2, L46_2)
      end
    end
  end

  function L37_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
    L2_2 = 0
    L3_2 = _UPVALUE0_
    L3_2 = L3_2 - 1
    L4_2 = 1
    for L5_2 = L2_2, L3_2, L4_2 do
      L6_2 = pcall
      L7_2 = debug
      L7_2 = L7_2.getinfo
      L8_2 = A0_2
      L9_2 = L5_2
      L10_2 = "f"
      L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      if not L6_2 then
        L8_2 = _UPVALUE2_
        L9_2 = A1_2
        L10_2 = "thread debug.getinfo"
        L11_2 = L7_2
        L8_2(L9_2, L10_2, L11_2)
        break
      end
      if not L7_2 then
        break
      end
      L8_2 = L7_2.func
      if L8_2 then
        L8_2 = _UPVALUE3_
        L9_2 = L7_2.func
        L10_2 = A1_2
        L11_2 = ".<frame:"
        L12_2 = L5_2
        L13_2 = ">"
        L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
        L8_2(L9_2, L10_2)
      end
      L8_2 = debug
      L8_2 = L8_2.getlocal
      if L8_2 then
        L8_2 = 1
        L9_2 = _UPVALUE4_
        L10_2 = 1
        for L11_2 = L8_2, L9_2, L10_2 do
          L12_2 = pcall
          L13_2 = debug
          L13_2 = L13_2.getlocal
          L14_2 = A0_2
          L15_2 = L5_2
          L16_2 = L11_2
          L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
          if not L12_2 then
            L15_2 = _UPVALUE2_
            L16_2 = A1_2
            L17_2 = "thread debug.getlocal"
            L18_2 = L13_2
            L15_2(L16_2, L17_2, L18_2)
            break
          end
          if L13_2 == nil then
            break
          end
          L15_2 = _UPVALUE3_
          L16_2 = L14_2
          L17_2 = _UPVALUE5_
          L18_2 = A1_2
          L19_2 = ".<frame:"
          L20_2 = L5_2
          L21_2 = ":local:"
          L22_2 = _UPVALUE6_
          L23_2 = L13_2
          L22_2 = L22_2(L23_2)
          L23_2 = ">"
          L18_2 = L18_2 .. L19_2 .. L20_2 .. L21_2 .. L22_2 .. L23_2
          L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L17_2(L18_2)
          L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
        end
      end
    end
  end

  L38_1 = L35_1
  L39_1 = _G
  L40_1 = "PRIMARY._G"
  L38_1(L39_1, L40_1)
  L38_1 = package
  if L38_1 then
    L38_1 = L35_1
    L39_1 = package
    L39_1 = L39_1.loaded
    L40_1 = "PRIMARY.package.loaded"
    L38_1(L39_1, L40_1)
    L38_1 = L35_1
    L39_1 = package
    L39_1 = L39_1.preload
    L40_1 = "PRIMARY.package.preload"
    L38_1(L39_1, L40_1)
    L38_1 = type
    L39_1 = package
    L39_1 = L39_1.loaded
    L38_1 = L38_1(L39_1)
    if L38_1 == "table" then
      L38_1 = pairs
      L39_1 = package
      L39_1 = L39_1.loaded
      L38_1, L39_1, L40_1 = L38_1(L39_1)
      for L41_1, L42_1 in L38_1, L39_1, L40_1 do
        L44_1 = L15_1
        L43_1 = L15_1.write
        L45_1 = L8_1
        L46_1 = L41_1
        L45_1 = L45_1(L46_1)
        L46_1 = "\t"
        L47_1 = L8_1
        L48_1 = type
        L49_1 = L42_1
        L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1, L56_1, L57_1, L58_1, L59_1, L60_1, L61_1, L62_1, L63_1, L64_1, L65_1, L66_1, L67_1, L68_1, L69_1, L70_1, L71_1, L72_1, L73_1, L74_1, L75_1, L76_1, L77_1, L78_1, L79_1, L80_1, L81_1, L82_1, L83_1, L84_1, L85_1, L86_1 = L48_1(L49_1)
        L47_1 = L47_1(L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1, L56_1, L57_1, L58_1, L59_1, L60_1, L61_1, L62_1, L63_1, L64_1, L65_1, L66_1, L67_1, L68_1, L69_1, L70_1, L71_1, L72_1, L73_1, L74_1, L75_1, L76_1, L77_1, L78_1, L79_1, L80_1, L81_1, L82_1, L83_1, L84_1, L85_1, L86_1)
        L48_1 = "\t"
        L49_1 = L8_1
        L50_1 = L42_1
        L49_1 = L49_1(L50_1)
        L50_1 = "\n"
        L43_1(L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1)
      end
    end
  end
  L38_1 = debug
  if L38_1 then
    L38_1 = debug
    L38_1 = L38_1.getregistry
    if L38_1 then
      L38_1 = pcall
      L39_1 = debug
      L39_1 = L39_1.getregistry
      L38_1, L39_1 = L38_1(L39_1)
      if L38_1 then
        L40_1 = L35_1
        L41_1 = L39_1
        L42_1 = "PRIMARY.debug.registry"
        L40_1(L41_1, L42_1)
      else
        L40_1 = L34_1
        L41_1 = "PRIMARY.debug.registry"
        L42_1 = "debug.getregistry"
        L43_1 = L39_1
        L40_1(L41_1, L42_1, L43_1)
      end
    end
  end
  while L19_1 <= L20_1 do
    L38_1 = L17_1[L19_1]
    L39_1 = L18_1[L19_1]
    L17_1[L19_1] = nil
    L18_1[L19_1] = nil
    L19_1 = L19_1 + 1
    L24_1 = L24_1 + 1
    L40_1 = type
    L41_1 = L38_1
    L40_1 = L40_1(L41_1)
    L41_1 = pcall
    L42_1 = debug
    L42_1 = L42_1.getmetatable
    L43_1 = L38_1
    L41_1, L42_1 = L41_1(L42_1, L43_1)
    if L41_1 and L42_1 ~= nil then
      L43_1 = L35_1
      L44_1 = L42_1
      L45_1 = L39_1
      L46_1 = ".<metatable>"
      L45_1 = L45_1 .. L46_1
      L43_1(L44_1, L45_1)
    elseif not L41_1 then
      L43_1 = L34_1
      L44_1 = L39_1
      L45_1 = "debug.getmetatable"
      L46_1 = L42_1
      L43_1(L44_1, L45_1, L46_1)
    end
    if L40_1 == "table" then
      L43_1 = nil
      L44_1 = 0
      while L3_1 > L44_1 do
        L45_1 = pcall
        L46_1 = next
        L47_1 = L38_1
        L48_1 = L43_1
        L45_1, L46_1, L47_1 = L45_1(L46_1, L47_1, L48_1)
        if not L45_1 then
          L48_1 = L34_1
          L49_1 = L39_1
          L50_1 = "next"
          L51_1 = L46_1
          L48_1(L49_1, L50_1, L51_1)
          break
        end
        if L46_1 == nil then
          break
        end
        L44_1 = L44_1 + 1
        L27_1 = L27_1 + 1
        L48_1 = L9_1
        L49_1 = L39_1
        L50_1 = "["
        L51_1 = type
        L52_1 = L46_1
        L51_1 = L51_1(L52_1)
        L52_1 = ":"
        L53_1 = L10_1
        L54_1 = L46_1
        L53_1 = L53_1(L54_1)
        L54_1 = "]"
        L49_1 = L49_1 .. L50_1 .. L51_1 .. L52_1 .. L53_1 .. L54_1
        L48_1 = L48_1(L49_1)
        L49_1 = L35_1
        L50_1 = L46_1
        L51_1 = L48_1
        L52_1 = ".<key>"
        L51_1 = L51_1 .. L52_1
        L49_1(L50_1, L51_1)
        L49_1 = L35_1
        L50_1 = L47_1
        L51_1 = L48_1
        L49_1(L50_1, L51_1)
        L43_1 = L46_1
      end
      if L3_1 <= L44_1 then
        L28_1 = L28_1 + 1
      end
    elseif L40_1 == "function" then
      L43_1 = L36_1
      L44_1 = L38_1
      L45_1 = L39_1
      L43_1(L44_1, L45_1)
    elseif L40_1 == "thread" then
      L43_1 = L37_1
      L44_1 = L38_1
      L45_1 = L39_1
      L43_1(L44_1, L45_1)
    elseif L40_1 == "userdata" then
      L43_1 = debug
      L43_1 = L43_1.getuservalue
      if L43_1 then
        L43_1 = pcall
        L44_1 = debug
        L44_1 = L44_1.getuservalue
        L45_1 = L38_1
        L43_1, L44_1 = L43_1(L44_1, L45_1)
        if L43_1 and L44_1 ~= nil then
          L45_1 = L35_1
          L46_1 = L44_1
          L47_1 = L39_1
          L48_1 = ".<uservalue>"
          L47_1 = L47_1 .. L48_1
          L45_1(L46_1, L47_1)
        elseif not L43_1 then
          L45_1 = L34_1
          L46_1 = L39_1
          L47_1 = "debug.getuservalue"
          L48_1 = L44_1
          L45_1(L46_1, L47_1, L48_1)
        end
      end
    end
  end
  L38_1 = {}
  L39_1 = pairs
  L40_1 = L22_1
  L39_1, L40_1, L41_1 = L39_1(L40_1)
  for L42_1 in L39_1, L40_1, L41_1 do
    L43_1 = #L38_1
    L43_1 = L43_1 + 1
    L38_1[L43_1] = L42_1
  end
  L39_1 = table
  L39_1 = L39_1.sort
  L40_1 = L38_1
  L39_1(L40_1)
  L39_1 = ipairs
  L40_1 = L38_1
  L39_1, L40_1, L41_1 = L39_1(L40_1)
  for L42_1, L43_1 in L39_1, L40_1, L41_1 do
    L44_1 = L22_1[L43_1]
    L46_1 = L14_1
    L45_1 = L14_1.write
    L47_1 = L8_1
    L48_1 = L43_1
    L47_1 = L47_1(L48_1)
    L48_1 = "\t"
    L49_1 = L44_1.functions
    L50_1 = "\t"
    L51_1 = L44_1.dumped
    L52_1 = "\t"
    L53_1 = L44_1.bytes
    L54_1 = "\n"
    L45_1(L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1)
  end
  L40_1 = L13_1
  L39_1 = L13_1.close
  L39_1(L40_1)
  L40_1 = L14_1
  L39_1 = L14_1.close
  L39_1(L40_1)
  L40_1 = L15_1
  L39_1 = L15_1.close
  L39_1(L40_1)
  L40_1 = L16_1
  L39_1 = L16_1.close
  L39_1(L40_1)
  L39_1 = assert
  L40_1 = io
  L40_1 = L40_1.open
  L41_1 = L7_1
  L42_1 = "summary.txt"
  L41_1 = L41_1(L42_1)
  L42_1 = "wb"
  L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1, L56_1, L57_1, L58_1, L59_1, L60_1, L61_1, L62_1, L63_1, L64_1, L65_1, L66_1, L67_1, L68_1, L69_1, L70_1, L71_1, L72_1, L73_1, L74_1, L75_1, L76_1, L77_1, L78_1, L79_1, L80_1, L81_1, L82_1, L83_1, L84_1, L85_1, L86_1 = L40_1(L41_1, L42_1)
  L39_1 = L39_1(L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1, L56_1, L57_1, L58_1, L59_1, L60_1, L61_1, L62_1, L63_1, L64_1, L65_1, L66_1, L67_1, L68_1, L69_1, L70_1, L71_1, L72_1, L73_1, L74_1, L75_1, L76_1, L77_1, L78_1, L79_1, L80_1, L81_1, L82_1, L83_1, L84_1, L85_1, L86_1)
  L41_1 = L39_1
  L40_1 = L39_1.write
  L42_1 = "output_root="
  L43_1 = A0_1
  L44_1 = "\n"
  L45_1 = "timestamp_utc="
  L46_1 = os
  L46_1 = L46_1.date
  L47_1 = "!%Y-%m-%dT%H:%M:%SZ"
  L46_1 = L46_1(L47_1)
  L47_1 = "\n"
  L48_1 = "max_nodes="
  L49_1 = L2_1
  L50_1 = "\n"
  L51_1 = "enqueued_nodes="
  L52_1 = L23_1
  L53_1 = "\n"
  L54_1 = "processed_nodes="
  L55_1 = L24_1
  L56_1 = "\n"
  L57_1 = "dropped_nodes="
  L58_1 = L25_1
  L59_1 = "\n"
  L60_1 = "references="
  L61_1 = L26_1
  L62_1 = "\n"
  L63_1 = "table_entries="
  L64_1 = L27_1
  L65_1 = "\n"
  L66_1 = "table_limits="
  L67_1 = L28_1
  L68_1 = "\n"
  L69_1 = "functions="
  L70_1 = L29_1
  L71_1 = "\n"
  L72_1 = "lua_functions="
  L73_1 = L30_1
  L74_1 = "\n"
  L75_1 = "bytecode_dumps="
  L76_1 = L31_1
  L77_1 = "\n"
  L78_1 = "bytecode_bytes="
  L79_1 = L32_1
  L80_1 = "\n"
  L81_1 = "unique_sources="
  L82_1 = #L38_1
  L83_1 = "\n"
  L84_1 = "errors="
  L85_1 = L33_1
  L86_1 = "\n"
  L40_1(L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1, L56_1, L57_1, L58_1, L59_1, L60_1, L61_1, L62_1, L63_1, L64_1, L65_1, L66_1, L67_1, L68_1, L69_1, L70_1, L71_1, L72_1, L73_1, L74_1, L75_1, L76_1, L77_1, L78_1, L79_1, L80_1, L81_1, L82_1, L83_1, L84_1, L85_1, L86_1)
  L41_1 = L39_1
  L40_1 = L39_1.close
  L40_1(L41_1)
  L40_1 = string
  L40_1 = L40_1.format
  L41_1 = "bytecode root=%s nodes=%d dropped=%d lua_functions=%d dumps=%d "
  L42_1 = "bytes=%d sources=%d errors=%d"
  L41_1 = L41_1 .. L42_1
  L42_1 = A0_1
  L43_1 = L24_1
  L44_1 = L25_1
  L45_1 = L30_1
  L46_1 = L31_1
  L47_1 = L32_1
  L48_1 = #L38_1
  L49_1 = L33_1
  return L40_1(L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1)
end

-- Original source =?, lines 19-69.
-- First live path: PRIMARY._G[string:RuntimeIconTool][string:SetItemIcon]
Recovered.RuntimeIconTool_SetItemIcon = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  if A1_1 == nil then
    return
  end
  if A0_1 == nil then
    L3_1 = RuntimeIconTool
    L3_1 = L3_1.SetIconByDesc
    L4_1 = nil
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
    return
  end
  L3_1 = setdefault
  L4_1 = A2_1
  L5_1 = _UPVALUE1_
  L5_1, L6_1, L7_1, L8_1, L9_1 = L5_1()
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  A2_1 = L3_1
  L4_1 = A0_1
  L3_1 = A0_1.IsUseRenderTexture
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1.GetFeatureType
    L3_1 = L3_1(L4_1)
    L4_1 = EFeatureType
    L4_1 = L4_1.HeroProps
    if L3_1 == L4_1 then
      L3_1 = RuntimeIconTool
      L3_1 = L3_1.SetHeroItemIconByDesc
      L5_1 = A0_1
      L4_1 = A0_1.GetFeature
      L6_1 = EFeatureType
      L6_1 = L6_1.HeroProps
      L4_1 = L4_1(L5_1, L6_1)
      L5_1 = L4_1
      L4_1 = L4_1.GetStructForRHI
      L4_1 = L4_1(L5_1)
      L5_1 = A1_1
      L3_1(L4_1, L5_1)
      return
    end
    L4_1 = A0_1
    L3_1 = A0_1.IsMPHeroItem
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = _UPVALUE2_.MPHeroItemSkin_To_Desc
      L4_1 = A0_1
      L3_1 = L3_1(L4_1)
      L4_1 = RuntimeIconTool
      L4_1 = L4_1.SetIconByDesc
      L5_1 = L3_1
      L6_1 = A1_1
      L7_1 = nil
      L8_1 = nil
      L9_1 = A2_1
      L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
      return
    end
    L4_1 = A0_1
    L3_1 = A0_1.GetRawDescObj
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L4_1 = A0_1.IsVehicleFeatureType
      if L4_1 then
        L5_1 = A0_1
        L4_1 = A0_1.IsVehicleFeatureType
        L4_1 = L4_1(L5_1)
        if L4_1 then
          L4_1 = RuntimeIconTool
          L4_1 = L4_1.SetVehicleIconByDesc
          L5_1 = L3_1
          L6_1 = A1_1
          L7_1 = A2_1
          L4_1(L5_1, L6_1, L7_1)
      end
      else
        L4_1 = _UPVALUE2_.IsFoldedWeaponIconByItembase
        L5_1 = A0_1
        L4_1 = L4_1(L5_1)
        A2_1.bIsFoldWeapon = L4_1
        L4_1 = RuntimeIconTool
        L4_1 = L4_1.SetIconByDesc
        L5_1 = L3_1
        L6_1 = A1_1
        L7_1 = nil
        L8_1 = nil
        L9_1 = A2_1
        L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
      end
    else
      L5_1 = A0_1
      L4_1 = A0_1.GetRawPropInfo
      L4_1 = L4_1(L5_1)
      L5_1 = RuntimeIconTool
      L5_1 = L5_1.SetIconByPropInfo
      L6_1 = L4_1
      L7_1 = A1_1
      L8_1 = A2_1
      L5_1(L6_1, L7_1, L8_1)
    end
  else
    L3_1 = RuntimeIconTool
    L3_1 = L3_1.SetStaticIcon
    L4_1 = _UPVALUE3_.GetIconPath_Item
    L5_1 = A0_1
    L6_1 = A2_1
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = A1_1
    L6_1 = A2_1
    L3_1(L4_1, L5_1, L6_1)
  end
end

-- Original source =?, lines 21-23.
-- First live path: PRIMARY.debug.registry[number:1].<frame:3:local:(*temporary)>
Recovered.recovered_function = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "/"
  L3_1 = A0_1
  L1_1 = L1_1 .. L2_1 .. L3_1
  return L1_1
end

-- Original source =?, lines 25-32.
-- First live path: PRIMARY.debug.registry[number:1].<frame:3:local:(*temporary)>
Recovered.recovered_function__L25_32 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = tostring
  L2_1 = A0_1 or L2_1
  if not A0_1 then
    L2_1 = ""
  end
  L1_1 = L1_1(L2_1)
  L3_1 = L1_1
  L2_1 = L1_1.gsub
  L4_1 = "\\"
  L5_1 = "\\\\"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L1_1 = L2_1
  L3_1 = L1_1
  L2_1 = L1_1.gsub
  L4_1 = "\t"
  L5_1 = "\\t"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L1_1 = L2_1
  L3_1 = L1_1
  L2_1 = L1_1.gsub
  L4_1 = "\r"
  L5_1 = "\\r"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L1_1 = L2_1
  L3_1 = L1_1
  L2_1 = L1_1.gsub
  L4_1 = "\n"
  L5_1 = "\\n"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L1_1 = L2_1
  return L1_1
end

-- Original source =?, lines 31-33.
-- First live path: PRIMARY._G[string:DFMGameHud_UFalloutDirectionPanelHudView_OnHudStateChanged_BS]
Recovered.DFMGameHud_UFalloutDirectionPanelHudView_OnHudStateChanged_BS = function(A0_1, A1_1)
  local L2_1
  L2_1 = MTFlag_Replace
  return L2_1
end

-- Original source =?, lines 34-39.
-- First live path: PRIMARY.debug.registry[number:1].<frame:3:local:(*temporary)>
Recovered.recovered_function__L34_39 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = #A0_1
  if 1024 < L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.sub
    L3_1 = 1
    L4_1 = 1024
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    L2_1 = "<path-truncated>"
    L1_1 = L1_1 .. L2_1
    return L1_1
  end
  return A0_1
end

-- Original source =?, lines 36-49.
-- First live path: PRIMARY._G[string:DFMGameplay_ABreakableItemBase_BreakSelfWithoutRemnant_BS]
Recovered.DFMGameplay_ABreakableItemBase_BreakSelfWithoutRemnant_BS = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = logerror
  L4_1 = "[HotFix] DFMGameplay_ABreakableItemBase_BreakSelfWithoutRemnant_BS: skip"
  L3_1(L4_1)
  L3_1 = X2M
  L4_1 = A0_1
  L5_1 = "ABreakableItemBase"
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = MTIsValid
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L4_1 = L3_1.ShouldRunServerLogic
    if L4_1 then
      L5_1 = L3_1
      L4_1 = L3_1.ShouldRunServerLogic
      L4_1 = L4_1(L5_1)
      if not L4_1 then
        L4_1 = logerror
        L5_1 = "[HotFix] DFMGameplay_ABreakableItemBase_BreakSelfWithoutRemnant_BS: replaced"
        L4_1(L5_1)
        L4_1 = MTFlag_Replace
        return L4_1
      end
    end
  end
  L4_1 = MTFlag_Replace
  return L4_1
end

-- Original source =?, lines 41-51.
-- First live path: PRIMARY.debug.registry[number:1].<frame:3:local:(*temporary)>
Recovered.recovered_function__L41_51 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = pcall
  L2_1 = tostring
  L3_1 = A0_1
  L1_1, L2_1 = L1_1(L2_1, L3_1)
  if not L1_1 then
    L3_1 = "<tostring-error>"
    return L3_1
  end
  L4_1 = L2_1
  L3_1 = L2_1.gsub
  L5_1 = "[%z\001-\031\127]"
  L6_1 = "?"
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  L2_1 = L3_1
  L3_1 = #L2_1
  if 80 < L3_1 then
    L4_1 = L2_1
    L3_1 = L2_1.sub
    L5_1 = 1
    L6_1 = 80
    L3_1 = L3_1(L4_1, L5_1, L6_1)
    L4_1 = "<truncated>"
    L2_1 = L3_1 .. L4_1
  end
  return L2_1
end

-- Original source =?, lines 51-71.
-- First live path: PRIMARY._G[string:DFGameLoading_USeamlessFlow_PreloadSeamlessRes_LoadNecessaryLevel_BS]
Recovered.DFGameLoading_USeamlessFlow_PreloadSeamlessRes_LoadNecessaryLevel_BS = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = X2U
  L2_1 = A0_1
  L3_1 = "USeamlessFlow_PreloadSeamlessRes"
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = X2M
  L3_1 = A0_1
  L4_1 = "USeamlessFlow_PreloadSeamlessRes"
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = MTIsValid
  L4_1 = L1_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = MTIsValid
    L4_1 = L2_1
    L3_1 = L3_1(L4_1)
    if L3_1 then
      goto lbl_24
    end
  end
  L3_1 = logerror
  L4_1 = "[HotFix] LoadNecessaryLevel_BS: self is invalid, skip"
  L3_1(L4_1)
  L3_1 = MTFlag_PreProc
  do return L3_1 end
  ::lbl_24::
  L3_1 = L2_1.IrisEnterSubsystem
  if L3_1 then
    L3_1.LastEnterStageType = 2
  end
  L4_1 = logerror
  L5_1 = "[HotFix] LoadNecessaryLevel_BS: directly call OnLoadNecessaryLevelCompleted and replace native"
  L4_1(L5_1)
  L5_1 = L1_1
  L4_1 = L1_1.OnLoadNecessaryLevelCompleted
  L4_1(L5_1)
  L4_1 = MTFlag_Replace
  return L4_1
end

-- Original source =?, lines 53-65.
-- First live path: PRIMARY.debug.registry[number:1].<frame:3:local:(*temporary)>
Recovered.recovered_function__L53_65 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = tostring
  L2_1 = A0_1 or L2_1
  if not A0_1 then
    L2_1 = "unknown"
  end
  L1_1 = L1_1(L2_1)
  L3_1 = L1_1
  L2_1 = L1_1.gsub
  L4_1 = "^@"
  L5_1 = ""
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L1_1 = L2_1
  L3_1 = L1_1
  L2_1 = L1_1.gsub
  L4_1 = "[^%w%._%-]"
  L5_1 = "_"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L1_1 = L2_1
  L3_1 = L1_1
  L2_1 = L1_1.gsub
  L4_1 = "_+"
  L5_1 = "_"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L1_1 = L2_1
  if L1_1 == "" then
    L1_1 = "unknown"
  end
  L2_1 = #L1_1
  if 80 < L2_1 then
    L3_1 = L1_1
    L2_1 = L1_1.sub
    L4_1 = -80
    L2_1 = L2_1(L3_1, L4_1)
    L1_1 = L2_1
  end
  return L1_1
end

-- Original source =?, lines 67-67.
-- First live path: PRIMARY.debug.registry[number:3894].<upvalue:(*no name)>
Recovered.no_name__L67_67 = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "[GuideEvtLogic]"
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 67-78.
-- First live path: PRIMARY.debug.registry[number:1].<frame:3:local:(*temporary)>
Recovered.recovered_function__L67_78 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = io
  L2_1 = L2_1.open
  L3_1 = A0_1
  L4_1 = "wb"
  L2_1, L3_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    L4_1 = nil
    L5_1 = L3_1
    return L4_1, L5_1
  end
  L5_1 = L2_1
  L4_1 = L2_1.write
  L6_1 = A1_1
  L4_1, L5_1 = L4_1(L5_1, L6_1)
  L7_1 = L2_1
  L6_1 = L2_1.close
  L6_1(L7_1)
  if not L4_1 then
    L6_1 = nil
    L7_1 = L5_1
    return L6_1, L7_1
  end
  L6_1 = true
  return L6_1
end

-- Original source =?, lines 72-75.
-- First live path: PRIMARY._G[string:RuntimeIconTool][string:SetStaticIcon]
Recovered.RuntimeIconTool_SetStaticIcon = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = setdefault
  L4_1 = A2_1
  L5_1 = _UPVALUE1_
  L5_1, L6_1, L7_1 = L5_1()
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
  A2_1 = L3_1
  L3_1 = _UPVALUE2_.Get
  L3_1 = L3_1()
  L3_1 = L3_1.RuntimeIconMaker
  L4_1 = L3_1
  L3_1 = L3_1.RequestStaticIcon
  L5_1 = _UPVALUE3_.GetIconPath_SoftObjectPath
  L6_1 = A0_1
  L5_1 = L5_1(L6_1)
  L6_1 = A1_1
  L7_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 74-78.
-- First live path: PRIMARY.debug.registry[number:4689].<upvalue:(*no name)>
Recovered.no_name__L74_78 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = {}
  L2_1 = TryInsertIfMeetGuideStageStartCondition
  L3_1 = L1_1
  L4_1 = A0_1
  L2_1(L3_1, L4_1)
  L2_1 = TryStartGuideStage
  L3_1 = L1_1
  L2_1(L3_1)
end

-- Original source =?, lines 78-114.
-- First live path: PRIMARY._G[string:RuntimeIconTool][string:SetIconByDesc]
Recovered.RuntimeIconTool_SetIconByDesc = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L5_1 = setdefault
  L6_1 = A4_1
  L7_1 = _UPVALUE1_
  L7_1, L8_1, L9_1, L10_1 = L7_1()
  L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
  A4_1 = L5_1
  if A2_1 == true then
    A4_1.bWhiteIcon = A2_1
  end
  if A3_1 == true then
    A4_1.bShadowIcon = A3_1
  end
  if A0_1 then
    L5_1 = A4_1.bIsHandleWeaponSkinStaticIcon
    if L5_1 == false then
      L5_1 = _UPVALUE2_.GetWeaponSkinModuleState
      L6_1 = A0_1
      L5_1 = L5_1(L6_1)
      if L5_1 ~= 1 then
        L5_1 = _UPVALUE3_.Acquire
        L6_1 = false
        L5_1 = L5_1(L6_1)
        L6_1 = isvalid
        L7_1 = L5_1
        L6_1 = L6_1(L7_1)
        if L6_1 then
          L6_1 = _UPVALUE3_.BuildFromModularWeaponDesc
          L7_1 = L5_1
          L8_1 = A0_1
          L6_1(L7_1, L8_1)
          L7_1 = L5_1
          L6_1 = L5_1.SetSkin
          L8_1 = 0
          L9_1 = 0
          L6_1(L7_1, L8_1, L9_1)
          L6_1 = _UPVALUE4_.Get
          L6_1 = L6_1()
          L6_1 = L6_1.RuntimeIconMaker
          L7_1 = L6_1
          L6_1 = L6_1.RequestRuntimeIcon
          L8_1 = L5_1
          L9_1 = A1_1
          L10_1 = A4_1
          L6_1(L7_1, L8_1, L9_1, L10_1)
          L6_1 = _UPVALUE3_.Recycle
          L7_1 = L5_1
          L6_1(L7_1)
          return
        end
      end
    end
  end
  L5_1 = _UPVALUE4_.Get
  L5_1 = L5_1()
  L5_1 = L5_1.RuntimeIconMaker
  L6_1 = L5_1
  L5_1 = L5_1.RequestRuntimeIcon
  L7_1 = A0_1
  L8_1 = A1_1
  L9_1 = A4_1
  L5_1(L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 82-86.
-- First live path: PRIMARY.debug.registry[number:2373].<upvalue:(*no name)>
Recovered.no_name__L82_86 = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  if L0_1 then
    L0_1 = _UPVALUE1_.loginfo
    L1_1 = "GVoiceLogic.info "
    L2_1 = ...
    L0_1(L1_1, L2_1)
  end
end

-- Original source =?, lines 88-108.
-- First live path: PRIMARY._G[string:DFGameLoading_USeamlessFlow_GetOn_Run_BS]
Recovered.DFGameLoading_USeamlessFlow_GetOn_Run_BS = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = X2M
  L2_1 = A0_1
  L3_1 = "USeamlessFlow_GetOn"
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = MTIsValid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = logerror
    L3_1 = "[HotFix] USeamlessFlow_GetOn::Run_BS: selfByMeta is invalid, skip force LastEnterStageType"
    L2_1(L3_1)
    L2_1 = MTFlag_PreProc
    return L2_1
  end
  L2_1 = L1_1.IrisEnterSubsystem
  L3_1 = MTIsValid
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = logerror
    L4_1 = "[HotFix] USeamlessFlow_GetOn::Run_BS: IrisEnterSubsystem is invalid, skip force LastEnterStageType"
    L3_1(L4_1)
    L3_1 = MTFlag_PreProc
    return L3_1
  end
  L2_1.LastEnterStageType = 4
  L3_1 = logerror
  L4_1 = "[HotFix] USeamlessFlow_GetOn::Run_BS: force LastEnterStageType = 4 (EIrisEnterStageType::GetOn)"
  L3_1(L4_1)
  L3_1 = MTFlag_PreProc
  return L3_1
end

-- Original source =?, lines 92-100.
-- First live path: PRIMARY._G[string:LuaGlobalEvents][string:evtOnTransitionChanged][string:_registry_map_][function:function: 0000000165144EC0].<key>
Recovered.LuaGlobalEvents_evtOnTransitionChanged_registry_map = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = _ENV
  if not L2_1 or A0_1 then
    return
  end
  L2_1 = _UPVALUE1_
  L2_1()
  L2_1 = _UPVALUE2_
  L3_1 = "transition_guard"
  L4_1 = "re-raise after uncover, reason="
  L5_1 = _UPVALUE3_.tostring
  L6_1 = A1_1
  L5_1, L6_1 = L5_1(L6_1)
  L2_1(L3_1, L4_1, L5_1, L6_1)
end

-- Original source =?, lines 92-127.
-- First live path: PRIMARY.debug.registry[number:1742]
Recovered.recovered_function__L92_127 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = _ENV
  L3_1 = "TransitionLogic._OnGPGameLoadingFinished"
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.EDFLFR_Success
  if A0_1 == L2_1 then
    return
  end
  L2_1 = _UPVALUE1_.EDFLFR_Break
  if A0_1 == L2_1 and A1_1 then
    L2_1 = _UPVALUE2_.string
    L2_1 = L2_1.find
    L3_1 = A1_1
    L4_1 = "NewFlowComing:"
    L2_1 = L2_1(L3_1, L4_1)
    if L2_1 then
      L2_1 = _ENV
      L3_1 = "TransitionLogic._OnGPGameLoadingFinished: Break due to NewFlowComing, skip fallback!"
      L4_1 = A1_1
      L2_1(L3_1, L4_1)
      return
    end
  end
  L2_1 = _UPVALUE2_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.GetCurrentGameFlow
  L2_1 = L2_1(L3_1)
  L3_1 = _ENV
  L4_1 = "TransitionLogic._OnGPGameLoadingFinished"
  L5_1 = L2_1
  L6_1 = A1_1
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = _UPVALUE3_.LobbyToGame
  if L2_1 ~= L3_1 then
    L3_1 = _UPVALUE3_.Lobby
    if L2_1 ~= L3_1 then
      goto lbl_53
    end
  end
  L3_1 = _UPVALUE2_.Module
  L3_1 = L3_1.Transition
  L3_1 = L3_1.Config
  L3_1 = L3_1.flowEvtOnGPGameLoadingFailed
  L4_1 = L3_1
  L3_1 = L3_1.Invoke
  L5_1 = ""
  L6_1 = _UPVALUE2_.GGameLevelUrl
  L6_1 = L6_1.Hall
  L7_1 = "Loading2Lobby"
  L8_1 = _UPVALUE4_.EGPLD_MainHall
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
  ::lbl_53::
  L3_1 = _UPVALUE1_.EDFLFR_TargetLevelInvalid
  if A0_1 == L3_1 then
    L3_1 = _ENV
    L4_1 = "TransitionLogic._OnGPGameLoadingFinished TargetLevel Invalid!"
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
    L3_1 = ""
    L4_1 = _UPVALUE2_.VersionUtil
    L4_1 = L4_1.IsShipping
    L4_1 = L4_1()
    if not L4_1 then
      L3_1 = A1_1
    end
    L4_1 = _UPVALUE2_.StringUtil
    L4_1 = L4_1.Key2StrFormat
    L5_1 = _UPVALUE2_.Module
    L5_1 = L5_1.Transition
    L5_1 = L5_1.Config
    L5_1 = L5_1.Loc
    L5_1 = L5_1.TargetLevelResInvalid
    L6_1 = {}
    L6_1.Reason = L3_1
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = _UPVALUE2_.Module
    L5_1 = L5_1.CommonTips
    L6_1 = L5_1
    L5_1 = L5_1.ShowSimpleTip
    L7_1 = L4_1
    L8_1 = 5
    L5_1(L6_1, L7_1, L8_1)
  end
end

-- Original source =?, lines 98-110.
-- First live path: PRIMARY.debug.registry[number:2882].<upvalue:DeepLinkField>[string:_callBackTable][number:4].<upvalue:callback>
Recovered.callBackTable = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = _ENV
  L3_1 = "LoginModule:fURLCallbackIns, lastUrl:"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.import
  L3_1 = "DFMGameLogin"
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1.Get
  L4_1 = _UPVALUE1_.GetGameInstance
  L4_1, L5_1, L6_1, L7_1 = L4_1()
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
  if L3_1 then
    L5_1 = L3_1
    L4_1 = L3_1.GetHandleGameCenter
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L4_1 = _UPVALUE1_.Server
      L4_1 = L4_1.SDKInfoServer
      L5_1 = L4_1
      L4_1 = L4_1.SetLaunchForm
      L6_1 = A1_1
      L4_1(L5_1, L6_1)
      L4_1 = _UPVALUE1_.Server
      L4_1 = L4_1.SDKInfoServer
      L5_1 = L4_1
      L4_1 = L4_1.GetLaunchChannelId
      L4_1 = L4_1(L5_1)
      L5_1 = _UPVALUE1_.Server
      L5_1 = L5_1.AccountServer
      L6_1 = L5_1
      L5_1 = L5_1.ReportAccountLaunchId
      L7_1 = L4_1
      L5_1(L6_1, L7_1)
      L5_1 = _UPVALUE1_.Server
      L5_1 = L5_1.SDKInfoServer
      L6_1 = L5_1
      L5_1 = L5_1.SetLaunchForm
      L7_1 = 0
      L5_1(L6_1, L7_1)
    end
  end
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.Team
  L5_1 = L4_1
  L4_1 = L4_1.JoinTeamFromMiniProgram
  L6_1 = A1_1
  return L4_1(L5_1, L6_1)
end

-- Original source =?, lines 109-115.
-- First live path: PRIMARY._G[string:Facade][string:UIManager][string:CommitTransition]
Recovered.Facade_UIManager_CommitTransition = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L5_1 = _ENV
  if L5_1 then
    L5_1 = _UPVALUE1_.ETransitionChangeReason
    if L5_1 then
      L5_1 = _UPVALUE1_.ETransitionChangeReason
      L5_1 = L5_1.AssetLoading
      if A4_1 == L5_1 then
        return
      end
    end
  end
  L5_1 = _UPVALUE2_
  L6_1 = A0_1
  L7_1 = A1_1
  L8_1 = A2_1
  L9_1 = A3_1
  L10_1 = A4_1
  return L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
end

-- Original source =?, lines 111-119.
-- First live path: PRIMARY._G[string:DFMGameHud_ULootingFalloutBarMobileHudController_OnInit_BS]
Recovered.DFMGameHud_ULootingFalloutBarMobileHudController_OnInit_BS = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = X2M
  L2_1 = A0_1
  L3_1 = "ULootingFalloutBarMobileHudController"
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = MTIsValid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = logerror
    L3_1 = "[HotFix] ULootingFalloutBarMobileHudController:OnInit_BS selfByMeta: "
    L2_1(L3_1)
    L3_1 = L1_1
    L2_1 = L1_1.HideSelf
    L4_1 = false
    L2_1(L3_1, L4_1)
  end
  L2_1 = MTFlag_Replace
  return L2_1
end

-- Original source =?, lines 113-120.
-- First live path: PRIMARY.debug.registry[number:1].<frame:3:local:(*temporary)>
Recovered.recovered_function__L113_120 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L3_1 = _ENV
  L3_1 = L3_1 + 1
  _ENV = L3_1
  L3_1 = _UPVALUE1_
  L4_1 = L3_1
  L3_1 = L3_1.write
  L5_1 = _UPVALUE2_
  L6_1 = A0_1
  L5_1 = L5_1(L6_1)
  L6_1 = "\t"
  L7_1 = _UPVALUE2_
  L8_1 = A1_1
  L7_1 = L7_1(L8_1)
  L8_1 = "\t"
  L9_1 = _UPVALUE2_
  L10_1 = A2_1
  L9_1 = L9_1(L10_1)
  L10_1 = "\n"
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
end

-- Original source =?, lines 118-123.
-- First live path: PRIMARY._G[string:RuntimeIconTool][string:SetIconByPropInfo]
Recovered.RuntimeIconTool_SetIconByPropInfo = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = PropInfo_To_Desc
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE1_.RuntimeIconTool
  L4_1 = L4_1.SetIconByDesc
  L5_1 = L3_1
  L6_1 = A1_1
  L7_1 = nil
  L8_1 = nil
  L9_1 = A2_1
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 121-181.
-- First live path: PRIMARY._G[string:DFMGameHud_ULootingFalloutBarMobileHudController_OnStartInGame_BS]
Recovered.DFMGameHud_ULootingFalloutBarMobileHudController_OnStartInGame_BS = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = logerror
    L2_1 = "[HotFix] ULootingFalloutBarMobileHudController:OnStartInGame_BS SelfPtr invalid"
    L1_1(L2_1)
    L1_1 = MTFlag_Replace
    return L1_1
  end
  L1_1 = A0_1.BoundHealthComp
  L2_1 = isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = MTFlag_Replace
    return L2_1
  end
  L2_1 = X2M
  L3_1 = A0_1
  L4_1 = "ULootingFalloutBarMobileHudController"
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = MTIsValid
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = logerror
    L4_1 = "[HotFix] ULootingFalloutBarMobileHudController:OnStartInGame_BS X2M failed"
    L3_1(L4_1)
    L3_1 = MTFlag_Replace
    return L3_1
  end
  L4_1 = L2_1
  L3_1 = L2_1.GetLocalPlayerCharacter
  L3_1 = L3_1(L4_1)
  L4_1 = MTIsValid
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = logerror
    L5_1 = "[HotFix] ULootingFalloutBarMobileHudController:OnStartInGame_BS GetLocalPlayerCharacter failed"
    L4_1(L5_1)
    L4_1 = MTFlag_Replace
    return L4_1
  end
  L5_1 = L3_1
  L4_1 = L3_1.GetHealthComp
  L4_1 = L4_1(L5_1)
  L5_1 = MTIsValid
  L6_1 = L4_1
  L5_1 = L5_1(L6_1)
  if not L5_1 then
    L5_1 = logerror
    L6_1 = "[HotFix] ULootingFalloutBarMobileHudController:OnStartInGame_BS GetHealthComp failed"
    L5_1(L6_1)
    L5_1 = MTFlag_Replace
    return L5_1
  end
  L5_1 = X2U
  L6_1 = L4_1
  L7_1 = "UGPHealthDataComponent"
  L5_1 = L5_1(L6_1, L7_1)
  L6_1 = isvalid
  L7_1 = L5_1
  L6_1 = L6_1(L7_1)
  if not L6_1 then
    L6_1 = logerror
    L7_1 = "[HotFix] ULootingFalloutBarMobileHudController:OnStartInGame_BS X2U healthComp failed"
    L6_1(L7_1)
    L6_1 = MTFlag_Replace
    return L6_1
  end
  L6_1 = logerror
  L7_1 = "[HotFix] ULootingFalloutBarMobileHudController:OnStartInGame_BS healthComp ok, do bind"
  L6_1(L7_1)
  L6_1 = L5_1.OwnerFalloutChanged
  L7_1 = L6_1
  L6_1 = L6_1.Add

  function L8_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2, L5_2, L6_2, L7_2
    L3_2 = isvalid
    L4_2 = A0_1
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A0_1
      L4_2 = L3_2
      L3_2 = L3_2.OnFalloutValueChanged
      L5_2 = A0_2
      L6_2 = A1_2
      L7_2 = A2_2
      L3_2(L4_2, L5_2, L6_2, L7_2)
    end
  end

  L6_1(L7_1, L8_1)
  A0_1.BoundHealthComp = L5_1
  L7_1 = L2_1
  L6_1 = L2_1.EvaluateVisibility
  L6_1(L7_1)
  L6_1 = MTFlag_Replace
  return L6_1
end

-- Original source =?, lines 122-145.
-- First live path: PRIMARY.debug.registry[number:1].<frame:3:local:(*temporary)>
Recovered.recovered_function__L122_145 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = type
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  if L2_1 ~= "table" and L2_1 ~= "function" and L2_1 ~= "thread" and L2_1 ~= "userdata" then
    return
  end
  L3_1 = _UPVALUE1_[A0_1]
  if L3_1 then
    L3_1 = _UPVALUE2_
    L3_1 = L3_1 + 1
    _UPVALUE2_ = L3_1
    return
  end
  L3_1 = _UPVALUE3_
  L4_1 = _UPVALUE4_
  if L3_1 >= L4_1 then
    L3_1 = _UPVALUE5_
    L3_1 = L3_1 + 1
    _UPVALUE5_ = L3_1
    return
  end
  _UPVALUE1_[A0_1] = true
  L3_1 = _UPVALUE3_
  L3_1 = L3_1 + 1
  _UPVALUE3_ = L3_1
  L3_1 = _UPVALUE6_
  L3_1 = L3_1 + 1
  _UPVALUE6_ = L3_1
  L3_1 = _UPVALUE6_
  _UPVALUE7_[L3_1] = A0_1
  L3_1 = _UPVALUE6_
  L4_1 = _UPVALUE9_
  L5_1 = A1_1
  L4_1 = L4_1(L5_1)
  _UPVALUE8_[L3_1] = L4_1
end

-- Original source =?, lines 126-129.
-- First live path: PRIMARY._G[string:RuntimeIconTool][string:SetVehicleIconByDesc]
Recovered.RuntimeIconTool_SetVehicleIconByDesc = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = setdefault
  L4_1 = A2_1
  L5_1 = _UPVALUE1_
  L5_1, L6_1, L7_1 = L5_1()
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
  A2_1 = L3_1
  L3_1 = _UPVALUE2_.Get
  L3_1 = L3_1()
  L3_1 = L3_1.RuntimeIconMaker
  L4_1 = L3_1
  L3_1 = L3_1.RequestRuntimeIcon_Vehicle
  L5_1 = A0_1
  L6_1 = A1_1
  L7_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 132-134.
-- First live path: PRIMARY._G[string:RuntimeIconTool][string:SetHeroItemIconByDesc]
Recovered.RuntimeIconTool_SetHeroItemIconByDesc = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = Get
  L2_1 = L2_1()
  L2_1 = L2_1.RuntimeIconMaker
  L3_1 = L2_1
  L2_1 = L2_1.RequestRuntimeIcon_HeroItem
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 138-152.
-- First live path: PRIMARY._G[string:RuntimeIconTool][string:PreLoadItemIcon]
Recovered.RuntimeIconTool_PreLoadItemIcon = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  if A0_1 == nil then
    return
  end
  L2_1 = A0_1
  L1_1 = A0_1.IsUseRenderTexture
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = Get
    L1_1 = L1_1()
    L1_1 = L1_1.RuntimeIconMaker
    L2_1 = L1_1
    L1_1 = L1_1.PreLoadRuntimeIcon
    L4_1 = A0_1
    L3_1 = A0_1.GetRawDescObj
    L3_1, L4_1 = L3_1(L4_1)
    L1_1(L2_1, L3_1, L4_1)
  else
    L1_1 = Get
    L1_1 = L1_1()
    L1_1 = L1_1.RuntimeIconMaker
    L2_1 = L1_1
    L1_1 = L1_1.PreLoadStaticIcon
    L3_1 = A0_1.itemIconPath
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 147-250.
-- First live path: PRIMARY.debug.registry[number:1].<frame:3:local:(*temporary)>
Recovered.recovered_function__L147_250 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1
  L2_1 = _ENV
  L2_1 = L2_1 + 1
  _ENV = L2_1
  L2_1 = _UPVALUE1_.pcall
  L3_1 = _UPVALUE1_.debug
  L3_1 = L3_1.getinfo
  L4_1 = A0_1
  L5_1 = "nSlu"
  L2_1, L3_1 = L2_1(L3_1, L4_1, L5_1)
  if not L2_1 or not L3_1 then
    L4_1 = _UPVALUE2_
    L5_1 = A1_1
    L6_1 = "debug.getinfo"
    L7_1 = L3_1
    L4_1(L5_1, L6_1, L7_1)
    return
  end
  L4_1 = L3_1.what
  if L4_1 == "Lua" then
    L4_1 = _UPVALUE3_
    L4_1 = L4_1 + 1
    _UPVALUE3_ = L4_1
    L4_1 = L3_1.source
    if not L4_1 then
      L4_1 = ""
    end
    L5_1 = _UPVALUE4_[L4_1]
    if not L5_1 then
      L6_1 = {}
      L6_1.functions = 0
      L6_1.dumped = 0
      L6_1.bytes = 0
      L5_1 = L6_1
      _UPVALUE4_[L4_1] = L5_1
    end
    L6_1 = L5_1.functions
    L6_1 = L6_1 + 1
    L5_1.functions = L6_1
    L6_1 = _UPVALUE1_.string
    L6_1 = L6_1.format
    L7_1 = "bytecode/%06d_%s_L%d-%d.luac"
    L8_1 = _UPVALUE3_
    L9_1 = _UPVALUE5_
    L10_1 = L3_1.short_src
    if L10_1 ~= "" then
      L10_1 = L3_1.short_src
      if L10_1 then
        goto lbl_54
      end
    end
    L10_1 = L4_1
    ::lbl_54::
    L9_1 = L9_1(L10_1)
    L10_1 = L3_1.linedefined
    if not L10_1 then
      L10_1 = -1
    end
    L11_1 = L3_1.lastlinedefined
    if not L11_1 then
      L11_1 = -1
    end
    L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1)
    L7_1 = _UPVALUE1_.pcall
    L8_1 = _UPVALUE6_
    L9_1 = A0_1
    L10_1 = false
    L7_1, L8_1, L9_1 = L7_1(L8_1, L9_1, L10_1)
    L10_1 = "error"
    L11_1 = ""
    L12_1 = 0
    if L7_1 then
      L13_1 = _UPVALUE1_.type
      L14_1 = L8_1
      L13_1 = L13_1(L14_1)
      if L13_1 == "string" then
        L13_1 = _UPVALUE7_
        L14_1 = _UPVALUE8_
        L15_1 = L6_1
        L14_1 = L14_1(L15_1)
        L15_1 = L8_1
        L13_1, L14_1 = L13_1(L14_1, L15_1)
        if L13_1 then
          L10_1 = "dumped"
          L12_1 = #L8_1
          L15_1 = _UPVALUE9_
          L15_1 = L15_1 + 1
          _UPVALUE9_ = L15_1
          L15_1 = _UPVALUE10_
          L15_1 = L15_1 + L12_1
          _UPVALUE10_ = L15_1
          L15_1 = L5_1.dumped
          L15_1 = L15_1 + 1
          L5_1.dumped = L15_1
          L15_1 = L5_1.bytes
          L15_1 = L15_1 + L12_1
          L5_1.bytes = L15_1
        else
          L15_1 = _UPVALUE1_.tostring
          L16_1 = L14_1
          L15_1 = L15_1(L16_1)
          L11_1 = L15_1
          L15_1 = _UPVALUE2_
          L16_1 = A1_1
          L17_1 = "write bytecode"
          L18_1 = L11_1
          L15_1(L16_1, L17_1, L18_1)
        end
    end
    else
      L13_1 = _UPVALUE1_.tostring
      L14_1 = L9_1 or L14_1
      if not L7_1 or not L9_1 then
        L14_1 = L8_1
      end
      L13_1 = L13_1(L14_1)
      L11_1 = L13_1
      L13_1 = _UPVALUE2_
      L14_1 = A1_1
      L15_1 = "dflove_dump_function"
      L16_1 = L11_1
      L13_1(L14_1, L15_1, L16_1)
    end
    L13_1 = _UPVALUE11_
    L14_1 = L13_1
    L13_1 = L13_1.write
    L15_1 = _UPVALUE3_
    L16_1 = "\t"
    L17_1 = _UPVALUE12_
    L18_1 = A0_1
    L17_1 = L17_1(L18_1)
    L18_1 = "\t"
    L19_1 = _UPVALUE12_
    L20_1 = L4_1
    L19_1 = L19_1(L20_1)
    L20_1 = "\t"
    L21_1 = _UPVALUE12_
    L22_1 = L3_1.short_src
    if not L22_1 then
      L22_1 = ""
    end
    L21_1 = L21_1(L22_1)
    L22_1 = "\t"
    L23_1 = L3_1.linedefined
    if not L23_1 then
      L23_1 = -1
    end
    L24_1 = "\t"
    L25_1 = L3_1.lastlinedefined
    if not L25_1 then
      L25_1 = -1
    end
    L26_1 = "\t"
    L27_1 = L3_1.nups
    if not L27_1 then
      L27_1 = -1
    end
    L28_1 = "\t"
    L29_1 = L3_1.nparams
    if not L29_1 then
      L29_1 = -1
    end
    L30_1 = "\t"
    L31_1 = L3_1.isvararg
    if L31_1 then
      L31_1 = "true"
      if L31_1 then
        goto lbl_171
      end
    end
    L31_1 = "false"
    ::lbl_171::
    L32_1 = "\t"
    L33_1 = _UPVALUE12_
    L34_1 = L3_1.name
    if not L34_1 then
      L34_1 = ""
    end
    L33_1 = L33_1(L34_1)
    L34_1 = "\t"
    L35_1 = _UPVALUE12_
    L36_1 = L3_1.namewhat
    if not L36_1 then
      L36_1 = ""
    end
    L35_1 = L35_1(L36_1)
    L36_1 = "\t"
    L37_1 = _UPVALUE12_
    L38_1 = A1_1
    L37_1 = L37_1(L38_1)
    L38_1 = "\t"
    L39_1 = _UPVALUE12_
    L40_1 = L6_1
    L39_1 = L39_1(L40_1)
    L40_1 = "\t"
    L41_1 = L12_1
    L42_1 = "\t"
    L43_1 = L10_1
    L44_1 = "\t"
    L45_1 = _UPVALUE12_
    L46_1 = L11_1
    L45_1 = L45_1(L46_1)
    L46_1 = "\n"
    L13_1(L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1)
    L13_1 = _UPVALUE3_
    L13_1 = L13_1 % 128
    if L13_1 == 0 then
      L13_1 = _UPVALUE11_
      L14_1 = L13_1
      L13_1 = L13_1.flush
      L13_1(L14_1)
      L13_1 = _UPVALUE13_
      L14_1 = L13_1
      L13_1 = L13_1.flush
      L13_1(L14_1)
    end
  end
  L4_1 = _UPVALUE1_.debug
  L4_1 = L4_1.getupvalue
  if L4_1 then
    L4_1 = 1
    L5_1 = 1024
    L6_1 = 1
    for L7_1 = L4_1, L5_1, L6_1 do
      L8_1 = _UPVALUE1_.pcall
      L9_1 = _UPVALUE1_.debug
      L9_1 = L9_1.getupvalue
      L10_1 = A0_1
      L11_1 = L7_1
      L8_1, L9_1, L10_1 = L8_1(L9_1, L10_1, L11_1)
      if not L8_1 then
        L11_1 = _UPVALUE2_
        L12_1 = A1_1
        L13_1 = "debug.getupvalue"
        L14_1 = L9_1
        L11_1(L12_1, L13_1, L14_1)
        break
      end
      if L9_1 == nil then
        break
      end
      L11_1 = _UPVALUE14_
      L12_1 = L10_1
      L13_1 = _UPVALUE15_
      L14_1 = A1_1
      L15_1 = ".<upvalue:"
      L16_1 = _UPVALUE12_
      L17_1 = L9_1
      L16_1 = L16_1(L17_1)
      L17_1 = ">"
      L14_1 = L14_1 .. L15_1 .. L16_1 .. L17_1
      L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1 = L13_1(L14_1)
      L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1)
    end
  end
end

-- Original source =?, lines 155-157.
-- First live path: PRIMARY._G[string:RuntimeIconTool][string:ClearDFMImage]
Recovered.RuntimeIconTool_ClearDFMImage = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Get
  L1_1 = L1_1()
  L1_1 = L1_1.RuntimeIconMaker
  L2_1 = L1_1
  L1_1 = L1_1.ClearDFMImage
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 160-261.
-- First live path: PRIMARY._G[string:RuntimeIconTool][string:UpdateRTIConfig]
Recovered.RuntimeIconTool_UpdateRTIConfig = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = loginfo
  L1_1 = "RuntimeIconTool.UpdateRTIConfig=========================Begin CurrentGameFlow:"
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.GetCurrentGameFlow
  L2_1, L3_1, L4_1, L5_1, L6_1 = L2_1(L3_1)
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1)
  L0_1 = logerror
  L1_1 = "RuntimeIconTool lua fix 20260618"
  L0_1(L1_1)
  L0_1 = false
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentGameFlow
  L1_1 = L1_1(L2_1)
  L2_1 = EGameFlowStageType
  L2_1 = L2_1.Game
  if L1_1 == L2_1 then
    L0_1 = true
  end
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentGameFlow
  L1_1 = L1_1(L2_1)
  L2_1 = EGameFlowStageType
  L2_1 = L2_1.GameSettlement
  if L1_1 == L2_1 then
    L0_1 = true
  end
  L1_1 = _UPVALUE1_.Get
  L1_1 = L1_1()
  L2_1 = L1_1
  L1_1 = L1_1.SetIsInGameAndClearRTI
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.UpdateConfig
  L2_1 = L0_1
  L1_1(L2_1)
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentGameFlow
  L1_1 = L1_1(L2_1)
  L2_1 = EGameFlowStageType
  L2_1 = L2_1.Login
  if L1_1 == L2_1 then
    return
  end
  L1_1 = _UPVALUE1_.Get
  L1_1 = L1_1()
  L2_1 = L1_1
  L1_1 = L1_1.GetRuntimeIconManager
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.RTIConfigParam
  L2_1.FrontendMaxNum = 3
  L2_1.FrontendAtlasSize = 2048
  L2_1.InGameMaxNum = 4
  L2_1.InGameAtlasSize = 1024
  L3_1 = IsHD
  L3_1 = L3_1()
  if L3_1 then
    L3_1 = loginfo
    L4_1 = "RuntimeIconTool.UpdateRTIConfig====PC"
    L3_1(L4_1)
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.RTIEnableCVarPostprocessingColorGradingLazyLut 0"
    L3_1(L4_1, L5_1)
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.RTILightExposureCoef 1000"
    L3_1(L4_1, L5_1)
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.RTILightExposureCoefSky 1"
    L3_1(L4_1, L5_1)
    L3_1 = _UPVALUE3_.FindConsoleVariable_Int32
    L4_1 = "r.RTILiteRendererType"
    L3_1 = L3_1(L4_1)
    if L3_1 == 2 then
      L4_1 = UKismetSystemLibrary
      L4_1 = L4_1.ExecuteConsoleCommand
      L5_1 = GetGameInstance
      L5_1 = L5_1()
      L6_1 = "r.RTILightExposureCoef 1200"
      L4_1(L5_1, L6_1)
      L4_1 = UKismetSystemLibrary
      L4_1 = L4_1.ExecuteConsoleCommand
      L5_1 = GetGameInstance
      L5_1 = L5_1()
      L6_1 = "r.RTILightExposureCoefSky 1.2"
      L4_1(L5_1, L6_1)
    end
  else
    L3_1 = loginfo
    L4_1 = "RuntimeIconTool.UpdateRTIConfig====Mobile"
    L3_1(L4_1)
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.RTIEnableCVarPostprocessingColorGradingLazyLut 1"
    L3_1(L4_1, L5_1)
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.RTILightExposureCoef 500"
    L3_1(L4_1, L5_1)
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.RTILightExposureCoefSky 0.5"
    L3_1(L4_1, L5_1)
  end
  L4_1 = L1_1
  L3_1 = L1_1.IsFrontend
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = loginfo
    L4_1 = "RuntimeIconTool.UpdateRTIConfig====Frontend"
    L3_1(L4_1)
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.RTIMerge 1"
    L3_1(L4_1, L5_1)
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.RTIDownsampled 1"
    L3_1(L4_1, L5_1)
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.RTICaptureStepFrameNum 1"
    L3_1(L4_1, L5_1)
    L3_1 = IsHD
    L3_1 = L3_1()
    if L3_1 then
      L3_1 = IsXSS
      L3_1 = L3_1()
      if L3_1 then
        L3_1 = UKismetSystemLibrary
        L3_1 = L3_1.ExecuteConsoleCommand
        L4_1 = GetGameInstance
        L4_1 = L4_1()
        L5_1 = "r.RTICreateWeaponMaxNumOneFrame 9"
        L3_1(L4_1, L5_1)
        L3_1 = UKismetSystemLibrary
        L3_1 = L3_1.ExecuteConsoleCommand
        L4_1 = GetGameInstance
        L4_1 = L4_1()
        L5_1 = "r.RTITotalCreateWeaponMaxNum 9"
        L3_1(L4_1, L5_1)
      else
        L3_1 = UKismetSystemLibrary
        L3_1 = L3_1.ExecuteConsoleCommand
        L4_1 = GetGameInstance
        L4_1 = L4_1()
        L5_1 = "r.RTICreateWeaponMaxNumOneFrame 16"
        L3_1(L4_1, L5_1)
      end
    else
      L3_1 = UKismetSystemLibrary
      L3_1 = L3_1.ExecuteConsoleCommand
      L4_1 = GetGameInstance
      L4_1 = L4_1()
      L5_1 = "r.RTICreateWeaponMaxNumOneFrame 8"
      L3_1(L4_1, L5_1)
    end
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.RTIEnableDebugWidget 1"
    L3_1(L4_1, L5_1)
  else
    L3_1 = loginfo
    L4_1 = "RuntimeIconTool.UpdateRTIConfig====InGame"
    L3_1(L4_1)
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.RTIMerge 2"
    L3_1(L4_1, L5_1)
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.RTIDownsampled 0"
    L3_1(L4_1, L5_1)
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.RTICaptureStepFrameNum 2"
    L3_1(L4_1, L5_1)
    L3_1 = IsHD
    L3_1 = L3_1()
    if L3_1 then
      L3_1 = UKismetSystemLibrary
      L3_1 = L3_1.ExecuteConsoleCommand
      L4_1 = GetGameInstance
      L4_1 = L4_1()
      L5_1 = "r.RTICreateWeaponMaxNumOneFrame 4"
      L3_1(L4_1, L5_1)
    else
      L3_1 = UKismetSystemLibrary
      L3_1 = L3_1.ExecuteConsoleCommand
      L4_1 = GetGameInstance
      L4_1 = L4_1()
      L5_1 = "r.RTICreateWeaponMaxNumOneFrame 2"
      L3_1(L4_1, L5_1)
    end
  end
  L3_1 = RuntimeIconTool
  L3_1 = L3_1.UpdateRTIConfig_Misc
  L4_1 = L0_1
  L3_1(L4_1)
  L3_1 = RuntimeIconTool
  L3_1 = L3_1.UpdateRTIConfig_LowMemory
  L3_1()
  L3_1 = RuntimeIconTool
  L3_1 = L3_1.HandleRTICompress
  L4_1 = L0_1
  L3_1(L4_1)
  L3_1 = loginfo
  L4_1 = "RuntimeIconTool.UpdateRTIConfig=========================End===================================="
  L3_1(L4_1)
end

-- Original source =?, lines 199-238.
-- First live path: PRIMARY.debug.registry[number:1734]
Recovered.recovered_function__L199_238 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = _ENV
  L1_1 = "TransitionLogic._OnEnterTargetLevel"
  L0_1(L1_1)
  L0_1 = true
  _UPVALUE1_ = L0_1
  L0_1 = _UPVALUE2_.SwitchFpsOp
  L1_1 = false
  L0_1(L1_1)
  L0_1 = _UPVALUE3_.PLATFORM_ANDROID
  if not L0_1 then
    L0_1 = _UPVALUE3_.PLATFORM_IOS
    if not L0_1 then
      goto lbl_74
    end
  end
  L0_1 = 0
  L1_1 = _UPVALUE3_.isvalid
  L2_1 = _UPVALUE4_
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE4_
    L2_1 = L1_1
    L1_1 = L1_1.IsPendingLoadMP
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = _UPVALUE4_
      L2_1 = L1_1
      L1_1 = L1_1.GetPendingLoadMapName
      L3_1 = ""
      L1_1, L2_1 = L1_1(L2_1, L3_1)
      L3_1 = _ENV
      L4_1 = "TransitionLogic._OnEnterTargetLevel Mp"
      L5_1 = L1_1
      L6_1 = "MapName"
      L7_1 = L2_1
      L3_1(L4_1, L5_1, L6_1, L7_1)
      if L2_1 then
        L3_1 = _UPVALUE3_.string
        L3_1 = L3_1.lower
        L4_1 = L2_1
        L3_1 = L3_1(L4_1)
        L4_1 = _UPVALUE3_.string
        L4_1 = L4_1.find
        L5_1 = L3_1
        L6_1 = "retrowar"
        L4_1 = L4_1(L5_1, L6_1)
        if L4_1 then
          L0_1 = 1
        end
      end
    end
  end
  L1_1 = _UPVALUE3_.GetGameInstance
  L1_1 = L1_1()
  L2_1 = _UPVALUE3_.isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = _UPVALUE3_.UKismetSystemLibrary
    L2_1 = L2_1.ExecuteConsoleCommand
    L3_1 = L1_1
    L4_1 = "p.SkipInvalidHitResualt "
    L5_1 = L0_1
    L4_1 = L4_1 .. L5_1
    L5_1 = nil
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = _UPVALUE5_
    L3_1 = "TransitionLogic._OnEnterTargetLevel p.SkipInvalidHitResualt "
    L4_1 = L0_1
    L3_1 = L3_1 .. L4_1
    L2_1(L3_1)
  else
    L2_1 = _UPVALUE5_
    L3_1 = "TransitionLogic._OnEnterTargetLevel: gameInstance is invalid!"
    L2_1(L3_1)
  end
  ::lbl_74::
  L0_1 = _UPVALUE3_.GetGameInstance
  L0_1 = L0_1()
  L1_1 = _UPVALUE3_.isvalid
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE3_.UKismetSystemLibrary
    L1_1 = L1_1.ExecuteConsoleCommand
    L2_1 = L0_1
    L3_1 = "ReleaseUObjectHashTables"
    L1_1(L2_1, L3_1)
  else
    L1_1 = _UPVALUE5_
    L2_1 = "TransitionLogic._OnEnterTargetLevel: gameInstance is invalid for ReleaseUObjectHashTables!"
    L1_1(L2_1)
  end
end

-- Original source =?, lines 205-242.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:Init]
Recovered.LiteDownloadManager_Init = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = _ENV
  if L1_1 == true then
    L2_1 = A0_1
    L1_1 = A0_1.ResetData
    L1_1(L2_1)
    L2_1 = A0_1
    L1_1 = A0_1.CheckAndInitLitePackCustomConfig
    L1_1(L2_1)
    L2_1 = A0_1
    L1_1 = A0_1.ReloadLiteConfig
    L3_1 = false
    L1_1(L2_1, L3_1)
    L2_1 = A0_1
    L1_1 = A0_1.RegisterMapModuleInfo
    L1_1(L2_1)
    L1_1 = false
    _ENV = L1_1
    L1_1 = false
    L2_1 = _UPVALUE1_.IsShipping
    L2_1 = L2_1()
    if L2_1 == false then
      L3_1 = _UPVALUE2_
      L4_1 = L3_1
      L3_1 = L3_1.GetSavedPath
      L5_1 = false
      L6_1 = "Puffer"
      L3_1 = L3_1(L4_1, L5_1, L6_1)
      L4_1 = L3_1
      L5_1 = "/fullpackage.txt"
      L4_1 = L4_1 .. L5_1
      L5_1 = _UPVALUE3_.Ext_FileExists
      L6_1 = L4_1
      L5_1 = L5_1(L6_1)
    end
    L3_1 = _UPVALUE4_
    L4_1 = "[LiteDownloadManager] Init bDebugfullpackage:"
    L5_1 = _UPVALUE5_.tostring
    L6_1 = L1_1
    L5_1 = L5_1(L6_1)
    L4_1 = L4_1 .. L5_1
    L3_1(L4_1)
    L3_1 = _UPVALUE7_
    L4_1 = L3_1
    L3_1 = L3_1.IsMobileFullPackage
    L3_1 = L3_1(L4_1)
    if not L3_1 then
      L3_1 = L1_1
    end
    _UPVALUE6_ = L3_1
    L3_1 = _UPVALUE5_.Facade
    L3_1 = L3_1.ConfigManager
    L4_1 = L3_1
    L3_1 = L3_1.SetBoolean
    L5_1 = "AutoBeginDownloadHD"
    L6_1 = false
    L3_1(L4_1, L5_1, L6_1)
    L3_1 = _UPVALUE7_
    L4_1 = L3_1
    L3_1 = L3_1.RegisterEngineOpenLevelCallBack
    L3_1(L4_1)
    L3_1 = _UPVALUE8_
    if L3_1 then
      L3_1 = _UPVALUE8_.GetResourceLimit
      L3_1 = L3_1()
      if L3_1 <= 0 then
        L3_1 = 1024
        L4_1 = _UPVALUE4_
        L5_1 = "[LiteDownloadManager] Init GetResourceLimit <= 0 "
        L4_1(L5_1)
      end
      L4_1 = L3_1 * 0.5
      L5_1 = _UPVALUE4_
      L6_1 = "[LiteDownloadManager] pak.ReaderReleaseThreshold : "
      L7_1 = _UPVALUE5_.tostring
      L8_1 = L4_1
      L7_1 = L7_1(L8_1)
      L6_1 = L6_1 .. L7_1
      L5_1(L6_1)
      L5_1 = _UPVALUE9_.ExecuteConsoleCommand
      L6_1 = _UPVALUE5_.GetGameInstance
      L6_1 = L6_1()
      L7_1 = "pak.ReaderReleaseThreshold "
      L8_1 = _UPVALUE5_.tostring
      L9_1 = L4_1
      L8_1 = L8_1(L9_1)
      L7_1 = L7_1 .. L8_1
      L5_1(L6_1, L7_1)
    end
  end
end

-- Original source =?, lines 211-284.
-- First live path: PRIMARY._G[string:SOL_ASOLEventVolumeBox_OnRep_IsEventSeqPlayed_BS]
Recovered.SOL_ASOLEventVolumeBox_OnRep_IsEventSeqPlayed_BS = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L2_1 = A0_1
  L1_1 = A0_1.HasAuthority
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = A0_1.bIsEventSeqPlayed
  if not L1_1 then
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = tostring
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_[L1_1]
  if L2_1 then
    L2_1 = MTFlag_PreProc
    return L2_1
  end
  L2_1 = A0_1.NeedUnloadSubWorlds
  if L2_1 == nil then
    L3_1 = MTFlag_PreProc
    return L3_1
  end
  L3_1 = {}
  L5_1 = L2_1
  L4_1 = L2_1.Num
  L4_1 = L4_1(L5_1)
  L5_1 = 0
  L6_1 = L4_1 - 1
  L7_1 = 1
  for L8_1 = L5_1, L6_1, L7_1 do
    L10_1 = L2_1
    L9_1 = L2_1.Get
    L11_1 = L8_1
    L9_1 = L9_1(L10_1, L11_1)
    if L9_1 ~= nil then
      L10_1 = tostring
      L11_1 = L9_1
      L10_1 = L10_1(L11_1)
      if L10_1 ~= "" and L10_1 ~= "None" then
        L11_1 = table
        L11_1 = L11_1.insert
        L12_1 = L3_1
        L13_1 = L9_1
        L11_1(L12_1, L13_1)
      end
    end
  end
  L5_1 = #L3_1
  if L5_1 == 0 then
    L5_1 = MTFlag_PreProc
    return L5_1
  end
  _UPVALUE1_[L1_1] = true
  L5_1 = Timer
  L5_1 = L5_1.DelayCall
  L6_1 = 1.0

  function L7_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
    L0_2 = GetWorld
    L0_2 = L0_2()
    L1_2 = isvalid
    L2_2 = L0_2
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      return
    end
    L1_2 = L0_2.WorldComposition
    L2_2 = isvalid
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      return
    end
    L2_2 = ipairs
    L3_2 = _UPVALUE1_
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = logerror
      L8_2 = "[SOLEventBoxHotfix] DelayedUnload RemoveStreamingScene SubWorld="
      L9_2 = tostring
      L10_2 = L6_2
      L9_2 = L9_2(L10_2)
      L8_2 = L8_2 .. L9_2
      L7_2(L8_2)
      L7_2 = pcall
      
      function L8_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = _UPVALUE0_
        L1_3 = L0_3
        L0_3 = L0_3.RemoveStreamingScene
        L2_3 = {}
        L3_3 = _UPVALUE1_
        L2_3[1] = L3_3
        L3_3 = false
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L7_2(L8_2)
    end
  end

  L8_1 = nil
  L5_1(L6_1, L7_1, L8_1)
  L5_1 = MTFlag_PreProc
  return L5_1
end

-- Original source =?, lines 240-252.
-- First live path: PRIMARY.debug.registry[number:1744]
Recovered.recovered_function__L240_252 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = _ENV
  L1_1 = "TransitionLogic._OnGPGameLoadingStart"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_
  L1_1 = L0_1
  L0_1 = L0_1.GetLoadingContext
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1.LoadingDestination
  L2_1 = _UPVALUE2_.EGPLD_SOLGame
  if L1_1 >= L2_1 then
    L1_1 = _UPVALUE3_.TimeUtil
    L1_1 = L1_1.GetCurrentTime
    L1_1 = L1_1()
    L2_1 = _ENV
    L3_1 = "TransitionLogic. LoadingTimeRecord startTime"
    L4_1 = L1_1
    L5_1 = L0_1.MatchModeId
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = {}
    _UPVALUE4_ = L2_1
    _UPVALUE4_.startTime = L1_1
    L2_1 = _UPVALUE3_.tonumber
    L3_1 = L0_1.MatchModeId
    L2_1 = L2_1(L3_1)
    _UPVALUE4_.MatchModeId = L2_1
  end
end

-- Original source =?, lines 244-249.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ReInit]
Recovered.LiteDownloadManager_ReInit = function(A0_1)
  local L1_1, L2_1
  L1_1 = true
  _ENV = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Init
  L1_1(L2_1)
  L1_1 = _UPVALUE1_
  L2_1 = "[LiteDownloadManager] ReInit"
  L1_1(L2_1)
end

-- Original source =?, lines 244-258.
-- First live path: PRIMARY.debug.registry[number:2393]
Recovered.recovered_function__L244_258 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = _ENV
  L2_1 = "GVoiceLogic._OnGVoiceDownloaderResult bSuc"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  if A0_1 then
    L1_1 = _UPVALUE1_.import
    L2_1 = "GameSDKManager"
    L1_1 = L1_1(L2_1)
    L2_1 = L1_1.Get
    L3_1 = _UPVALUE1_.GetGameInstance
    L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1 = L3_1()
    L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
    L4_1 = L2_1
    L3_1 = L2_1.GetSavedPath
    L5_1 = false
    L6_1 = _UPVALUE2_
    L3_1 = L3_1(L4_1, L5_1, L6_1)
    L5_1 = L2_1
    L4_1 = L2_1.GetSavedPath
    L6_1 = true
    L7_1 = _UPVALUE3_
    L4_1 = L4_1(L5_1, L6_1, L7_1)
    L5_1 = _ENV
    L6_1 = "GVoiceLogic._OnGVoiceDownloaderResult downloadPath"
    L7_1 = L3_1
    L5_1(L6_1, L7_1)
    L5_1 = _ENV
    L6_1 = "GVoiceLogic._OnGVoiceDownloaderResult unzipPath"
    L7_1 = L4_1
    L5_1(L6_1, L7_1)
    L5_1 = _UPVALUE1_.import
    L6_1 = "ZipLibrary"
    L5_1 = L5_1(L6_1)
    L6_1 = L5_1.UnzipArchiveSimple
    L7_1 = L3_1
    L8_1 = L4_1
    L6_1 = L6_1(L7_1, L8_1)
    L7_1 = L6_1.OnFilesUnzippedDynamicEvent
    L8_1 = L7_1
    L7_1 = L7_1.Add
    L9_1 = _UPVALUE4_._OnGVoiceUnzipProgress
    L7_1(L8_1, L9_1)
  end
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.GVoice
  L1_1 = L1_1.Config
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtOnGVoiceDownloaderResult
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 251-253.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetAllPakNames]
Recovered.LiteDownloadManager_GetAllPakNames = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetAllPakNames
  return L1_1(L2_1)
end

-- Original source =?, lines 252-294.
-- First live path: PRIMARY.debug.registry[number:1].<frame:2>
Recovered.recovered_function__L252_294 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
  L2_1 = 0
  L3_1 = _ENV
  L3_1 = L3_1 - 1
  L4_1 = 1
  for L5_1 = L2_1, L3_1, L4_1 do
    L6_1 = _UPVALUE1_.pcall
    L7_1 = _UPVALUE1_.debug
    L7_1 = L7_1.getinfo
    L8_1 = A0_1
    L9_1 = L5_1
    L10_1 = "f"
    L6_1, L7_1 = L6_1(L7_1, L8_1, L9_1, L10_1)
    if not L6_1 then
      L8_1 = _UPVALUE2_
      L9_1 = A1_1
      L10_1 = "thread debug.getinfo"
      L11_1 = L7_1
      L8_1(L9_1, L10_1, L11_1)
      break
    end
    if not L7_1 then
      break
    end
    L8_1 = L7_1.func
    if L8_1 then
      L8_1 = _UPVALUE3_
      L9_1 = L7_1.func
      L10_1 = A1_1
      L11_1 = ".<frame:"
      L12_1 = L5_1
      L13_1 = ">"
      L10_1 = L10_1 .. L11_1 .. L12_1 .. L13_1
      L8_1(L9_1, L10_1)
    end
    L8_1 = _UPVALUE1_.debug
    L8_1 = L8_1.getlocal
    if L8_1 then
      L8_1 = 1
      L9_1 = _UPVALUE4_
      L10_1 = 1
      for L11_1 = L8_1, L9_1, L10_1 do
        L12_1 = _UPVALUE1_.pcall
        L13_1 = _UPVALUE1_.debug
        L13_1 = L13_1.getlocal
        L14_1 = A0_1
        L15_1 = L5_1
        L16_1 = L11_1
        L12_1, L13_1, L14_1 = L12_1(L13_1, L14_1, L15_1, L16_1)
        if not L12_1 then
          L15_1 = _UPVALUE2_
          L16_1 = A1_1
          L17_1 = "thread debug.getlocal"
          L18_1 = L13_1
          L15_1(L16_1, L17_1, L18_1)
          break
        end
        if L13_1 == nil then
          break
        end
        L15_1 = _UPVALUE3_
        L16_1 = L14_1
        L17_1 = _UPVALUE5_
        L18_1 = A1_1
        L19_1 = ".<frame:"
        L20_1 = L5_1
        L21_1 = ":local:"
        L22_1 = _UPVALUE6_
        L23_1 = L13_1
        L22_1 = L22_1(L23_1)
        L23_1 = ">"
        L18_1 = L18_1 .. L19_1 .. L20_1 .. L21_1 .. L22_1 .. L23_1
        L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1 = L17_1(L18_1)
        L15_1(L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1)
      end
    end
  end
end

-- Original source =?, lines 254-276.
-- First live path: PRIMARY.debug.registry[number:1736]
Recovered.recovered_function__L254_276 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = "TransitionLogic._OnGameLoadingEnd"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_
  if L0_1 then
    L0_1 = false
    _UPVALUE1_ = L0_1
    L0_1 = _UPVALUE2_.SwitchFpsOp
    L1_1 = true
    L0_1(L1_1)
  end
  L0_1 = _UPVALUE3_
  if L0_1 then
    L0_1 = _UPVALUE4_.TimeUtil
    L0_1 = L0_1.GetCurrentTime
    L0_1 = L0_1()
    _UPVALUE3_.endTime = L0_1
    L1_1 = _UPVALUE4_.Server
    L1_1 = L1_1.AccountServer
    L2_1 = L1_1
    L1_1 = L1_1.GetPlayerId
    L1_1 = L1_1(L2_1)
    _UPVALUE3_.PlayerId = L1_1
    _UPVALUE3_.Result = 1
    L1_1 = _UPVALUE4_.Server
    L1_1 = L1_1.MatchServer
    L2_1 = L1_1
    L1_1 = L1_1.GetDsRoomId
    L1_1 = L1_1(L2_1)
    _UPVALUE3_.RoomId = L1_1
    L1_1 = _ENV
    L2_1 = "TransitionLogic._OnLoadingViewClosed loadingTime"
    L3_1 = L0_1
    L4_1 = _UPVALUE3_.MatchModeId
    L1_1(L2_1, L3_1, L4_1)
    L1_1 = _UPVALUE4_.LogAnalysisTool
    L1_1 = L1_1.DoSendLoadingTimeRecord
    L2_1 = _UPVALUE3_
    L1_1(L2_1)
    L1_1 = nil
    _UPVALUE3_ = L1_1
  end
end

-- Original source =?, lines 260-264.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetMountGameMode]
Recovered.LiteDownloadManager_SetMountGameMode = function(A0_1, A1_1)
  local L2_1
  L2_1 = _ENV
  if L2_1 == true then
  end
end

-- Original source =?, lines 264-282.
-- First live path: PRIMARY._G[string:RuntimeIconTool][string:UpdateRTIConfig_Misc]
Recovered.RuntimeIconTool_UpdateRTIConfig_Misc = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = UWidgetLayoutLibrary
  L1_1 = L1_1.GetViewportSize
  L2_1 = GetGameInstance
  L2_1, L3_1, L4_1, L5_1, L6_1, L7_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
  L2_1 = L1_1.X
  L2_1 = L2_1 / 4
  L3_1 = UKismetSystemLibrary
  L3_1 = L3_1.ExecuteConsoleCommand
  L4_1 = GetGameInstance
  L4_1 = L4_1()
  L5_1 = string
  L5_1 = L5_1.format
  L6_1 = "r.RTIRotateMaxSize %f"
  L7_1 = L2_1
  L5_1, L6_1, L7_1 = L5_1(L6_1, L7_1)
  L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = IsInEditor
  L3_1 = L3_1()
  if L3_1 then
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.RTIShowLog 1"
    L3_1(L4_1, L5_1)
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.RTIForceHandleWeaponSkinStaticIcon 0"
    L3_1(L4_1, L5_1)
  else
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "log LogRuntimeIconMaker Fatal"
    L3_1(L4_1, L5_1)
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "log LogDFMImage Fatal"
    L3_1(L4_1, L5_1)
  end
  L3_1 = VersionUtil
  L3_1 = L3_1.IsShipping
  L3_1 = L3_1()
  if L3_1 == false then
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.PrintSafeZone 1"
    L3_1(L4_1, L5_1)
  end
end

-- Original source =?, lines 279-283.
-- First live path: PRIMARY.debug.registry[number:1746]
Recovered.recovered_function__L279_283 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "TransitionLogic._OnNeedCheckMapReleaseMemory mapid:"
  L3_1 = _UPVALUE1_.tostring
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  L2_1 = L2_1 .. L3_1
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.LitePackage
  L2_1 = L1_1
  L1_1 = L1_1.UnMountMapPakByMapId
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 281-295.
-- First live path: PRIMARY._G[string:OnCSPlayerInfoGetDownloadCosParamsRes]
Recovered.OnCSPlayerInfoGetDownloadCosParamsRes__L281_295 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  if A0_1 then
    L1_1 = A0_1.result
    if L1_1 == 0 then
      L1_1 = _ENV
      L2_1 = "OnCSPlayerInfoGetDownloadCosParamsRes Suceess"
      L1_1(L2_1)
      L1_1 = A0_1.app_id
      L2_1 = A0_1.secret_id
      L3_1 = A0_1.secret_key
      L4_1 = A0_1.bucket_name
      L5_1 = A0_1.host_name
      L6_1 = _UPVALUE1_.UMetaperfUploader
      L6_1 = L6_1.SetMetaperfDownloadNtf
      L7_1 = L1_1
      L8_1 = L2_1
      L9_1 = L3_1
      L10_1 = L4_1
      L11_1 = L5_1
      L6_1(L7_1, L8_1, L9_1, L10_1, L11_1)
      L6_1 = _UPVALUE1_.UKismetSystemLibrary
      L6_1 = L6_1.ExecuteConsoleCommand
      L7_1 = _UPVALUE1_.GetGameInstance
      L7_1 = L7_1()
      L8_1 = "MetaPerfGetCOSControl LUA"
      L9_1 = nil
      L6_1(L7_1, L8_1, L9_1)
    end
  end
end

-- Original source =?, lines 285-328.
-- First live path: PRIMARY._G[string:RuntimeIconTool][string:UpdateRTIConfig_LowMemory]
Recovered.RuntimeIconTool_UpdateRTIConfig_LowMemory = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = IsHD
  L0_1 = L0_1()
  if not L0_1 then
    L0_1 = IsInEditor
    L0_1 = L0_1()
    if not L0_1 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L0_1 = _UPVALUE1_.Get
  L0_1 = L0_1()
  L1_1 = L0_1
  L0_1 = L0_1.GetRuntimeIconManager
  L0_1 = L0_1(L1_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.GetConsoleVariableIntValue
  L2_1 = "r.GUILowMemoryEnable"
  L1_1 = L1_1(L2_1)
  if L1_1 == 1 then
    L2_1 = loginfo
    L3_1 = "RuntimeIconTool.UpdateRTIConfig_LowMemory====IsLowMemory"
    L2_1(L3_1)
    L2_1 = L0_1.RTIConfigParam
    L2_1.FrontendMaxNum = 3
    L2_1.FrontendAtlasSize = 1024
    L2_1.InGameMaxNum = 4
    L2_1.InGameAtlasSize = 512
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.RTITotalCreateWeaponMaxNum 4"
    L3_1(L4_1, L5_1)
    L3_1 = UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.RTIForceUseLowMeshIcon 1"
    L3_1(L4_1, L5_1)
  end
  L2_1 = _UPVALUE2_
  L3_1 = L2_1
  L2_1 = L2_1.GetDeviceLevel
  L2_1 = L2_1(L3_1)
  if L2_1 <= 1 then
    L2_1 = UKismetSystemLibrary
    L2_1 = L2_1.ExecuteConsoleCommand
    L3_1 = GetGameInstance
    L3_1 = L3_1()
    L4_1 = "r.RTIForceShadowIcon 0"
    L2_1(L3_1, L4_1)
  end
  L2_1 = _UPVALUE2_
  L3_1 = L2_1
  L2_1 = L2_1.GetDeviceLevel
  L2_1 = L2_1(L3_1)
  if L2_1 == 0 then
    L2_1 = UKismetSystemLibrary
    L2_1 = L2_1.ExecuteConsoleCommand
    L3_1 = GetGameInstance
    L3_1 = L3_1()
    L4_1 = "r.RTIForceWhiteStaticIcon 1"
    L2_1(L3_1, L4_1)
    L2_1 = UKismetSystemLibrary
    L2_1 = L2_1.ExecuteConsoleCommand
    L3_1 = GetGameInstance
    L3_1 = L3_1()
    L4_1 = "r.RTIForceUseLowMeshIcon 1"
    L2_1(L3_1, L4_1)
    L3_1 = L0_1
    L2_1 = L0_1.IsFrontend
    L2_1 = L2_1(L3_1)
    if L2_1 == false then
      L2_1 = UKismetSystemLibrary
      L2_1 = L2_1.ExecuteConsoleCommand
      L3_1 = GetGameInstance
      L3_1 = L3_1()
      L4_1 = "r.RTICreateWeaponMaxNumOneFrame 1"
      L2_1(L3_1, L4_1)
    end
  end
end

-- Original source =?, lines 286-336.
-- First live path: PRIMARY.debug.registry[number:1748]
Recovered.recovered_function__L286_336 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = _ENV
  L3_1 = "TransitionLogic._OnIrisEnterStageChange, new:"
  L4_1 = A0_1
  L5_1 = "old:"
  L6_1 = A1_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
  L2_1 = _UPVALUE1_.Match
  if A0_1 == L2_1 then
    L2_1 = _UPVALUE2_.ProcessReleaseResourceOnSOLMatchSuccess
    L2_1()
  end
  L2_1 = _UPVALUE1_.GetOn
  if A0_1 == L2_1 then
    L2_1 = _UPVALUE3_.SwitchFpsOp
    L3_1 = false
    L2_1(L3_1)
    L2_1 = _UPVALUE4_.Module
    L2_1 = L2_1.Guide
    L3_1 = L2_1
    L2_1 = L2_1.SendClientCommonEventLog
    L4_1 = _UPVALUE4_.Module
    L4_1 = L4_1.Guide
    L4_1 = L4_1.Config
    L4_1 = L4_1.ESpecCommonEventLogId
    L4_1 = L4_1.SeamlessOnBoard
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE5_
    L3_1 = "TransitionLogic._OnIrisEnterStageChange, Facade.UIManager:Reset()"
    L2_1(L3_1)
    L2_1 = _UPVALUE4_.Facade
    L2_1 = L2_1.UIManager
    L3_1 = L2_1
    L2_1 = L2_1.Reset
    L2_1(L3_1)
    L2_1 = _UPVALUE6_.Get
    L2_1 = L2_1()
    L3_1 = L2_1
    L2_1 = L2_1.ClearRTI
    L2_1(L3_1)
    L2_1 = _UPVALUE4_.Facade
    L2_1 = L2_1.LevelLoadManager
    L3_1 = L2_1
    L2_1 = L2_1.AsyncOperateStreamLevelsBySubStage
    L4_1 = _UPVALUE4_.ESubStage
    L4_1 = L4_1.SandBoxMap
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = _UPVALUE4_.Facade
    L2_1 = L2_1.LevelLoadManager
    L3_1 = L2_1
    L2_1 = L2_1.AsyncOperateStreamLevelsBySubStage
    L4_1 = _UPVALUE4_.ESubStage
    L4_1 = L4_1.MainFlowLobby
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = _UPVALUE4_.Facade
    L2_1 = L2_1.LevelLoadManager
    L3_1 = L2_1
    L2_1 = L2_1.AsyncOperateStreamLevelsBySubStage
    L4_1 = _UPVALUE4_.ESubStage
    L4_1 = L4_1.HallMain
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = _UPVALUE4_.Facade
    L2_1 = L2_1.LevelLoadManager
    L3_1 = L2_1
    L2_1 = L2_1.AsyncOperateStreamLevelsBySubStage
    L4_1 = _UPVALUE4_.ESubStage
    L4_1 = L4_1.HallHero
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = _UPVALUE4_.Facade
    L2_1 = L2_1.LevelLoadManager
    L3_1 = L2_1
    L2_1 = L2_1.AsyncOperateStreamLevelsBySubStage
    L4_1 = _UPVALUE4_.ESubStage
    L4_1 = L4_1.HallWeaponShow
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = _UPVALUE4_.Facade
    L2_1 = L2_1.LevelLoadManager
    L3_1 = L2_1
    L2_1 = L2_1.AsyncOperateStreamLevelsBySubStage
    L4_1 = _UPVALUE4_.ESubStage
    L4_1 = L4_1.HallCollectionNew
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = _UPVALUE4_.Facade
    L2_1 = L2_1.LevelLoadManager
    L3_1 = L2_1
    L2_1 = L2_1.AsyncOperateStreamLevelsBySubStage
    L4_1 = _UPVALUE4_.ESubStage
    L4_1 = L4_1.WeaponAssemble
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = _UPVALUE4_.Facade
    L2_1 = L2_1.LevelLoadManager
    L3_1 = L2_1
    L2_1 = L2_1.AsyncOperateStreamLevelsBySubStage
    L4_1 = _UPVALUE4_.ESubStage
    L4_1 = L4_1.HallMatch
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = _UPVALUE4_.Facade
    L2_1 = L2_1.LevelLoadManager
    L3_1 = L2_1
    L2_1 = L2_1.AsyncOperateStreamLevelsBySubStage
    L4_1 = _UPVALUE4_.ESubStage
    L4_1 = L4_1.HallBattlePass
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
    return
  end
  L2_1 = _UPVALUE1_.Finish
  if A0_1 ~= L2_1 then
    L2_1 = _UPVALUE1_.Fail
    if A0_1 ~= L2_1 then
      goto lbl_112
    end
  end
  L2_1 = _UPVALUE3_.SwitchFpsOp
  L3_1 = true
  L2_1(L3_1)
  do return end
  ::lbl_112::
end

-- Original source =?, lines 330-354.
-- First live path: PRIMARY._G[string:RuntimeIconTool][string:HandleRTICompress]
Recovered.RuntimeIconTool_HandleRTICompress = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = loginfo
  L2_1 = "RuntimeIconTool.HandleRTICompress====bIsInGame:"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = GetGameInstance
  L2_1 = L2_1()
  L3_1 = "r.RTIMergeMaxSize 512"
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Get
  L1_1 = L1_1()
  L2_1 = L1_1
  L1_1 = L1_1.GetRuntimeIconManager
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.RTIConfigParam
  L1_1.FrontendMaxNum = 3
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = IsInEditor
    L1_1 = L1_1()
    if not L1_1 then
      goto lbl_26
    end
  end
  do return end
  ::lbl_26::
  if A0_1 then
    return
  end
  L1_1 = _UPVALUE2_.FindConsoleVariable_Int32
  L2_1 = "r.RTICompress"
  L1_1 = L1_1(L2_1)
  if L1_1 == 1 then
    L2_1 = UKismetSystemLibrary
    L2_1 = L2_1.ExecuteConsoleCommand
    L3_1 = GetGameInstance
    L3_1 = L3_1()
    L4_1 = "r.RTIMergeMaxSize 256"
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE1_.Get
    L2_1 = L2_1()
    L3_1 = L2_1
    L2_1 = L2_1.GetRuntimeIconManager
    L2_1 = L2_1(L3_1)
    L2_1 = L2_1.RTIConfigParam
    L2_1.FrontendMaxNum = 2
  end
  L2_1 = loginfo
  L3_1 = "RuntimeIconTool.HandleRTICompress====bIsInGame:"
  L4_1 = A0_1
  L5_1 = "    RTICompress:"
  L6_1 = L1_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
end

-- Original source =?, lines 330-392.
-- First live path: PRIMARY._G[string:SOL_ASOLEventVolumeBox_CheckNeedSwitchPRTWhenReconnect_BS]
Recovered.SOL_ASOLEventVolumeBox_CheckNeedSwitchPRTWhenReconnect_BS = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = DFHD_LUA
  if L1_1 == 0 then
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L2_1 = A0_1
  L1_1 = A0_1.HasAuthority
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = A0_1.bIsEventSeqPlayed
  if not L1_1 then
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = tostring
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_[L1_1]
  if L2_1 then
    L2_1 = MTFlag_PreProc
    return L2_1
  end
  L2_1 = A0_1.NeedUnloadPRT
  if not L2_1 then
    L2_1 = ""
  end
  if L2_1 == "" then
    L3_1 = MTFlag_PreProc
    return L3_1
  end
  _UPVALUE1_[L1_1] = true
  L3_1 = Timer
  L3_1 = L3_1.DelayCall
  L4_1 = 1.0

  function L5_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
    L0_2 = GetWorld
    L0_2 = L0_2()
    L1_2 = isvalid
    L2_2 = L0_2
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      return
    end
    L1_2 = UGameplayStatics
    L1_2 = L1_2.GetActorOfClass
    L2_2 = L0_2
    L3_2 = _UPVALUE1_
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = isvalid
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = logerror
      L3_2 = "[SOLBoxPRTHotfix] DelayedUnloadPRT no ANZSkyBoxActor found"
      L2_2(L3_2)
      return
    end
    L3_2 = L1_2
    L2_2 = L1_2.GetComponentByClass
    L4_2 = _UPVALUE2_
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = isvalid
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = logerror
      L4_2 = "[SOLBoxPRTHotfix] DelayedUnloadPRT no UNZSkyBoxComponent found"
      L3_2(L4_2)
      return
    end
    L3_2 = logerror
    L4_2 = "[SOLBoxPRTHotfix] DelayedUnloadPRT (PC) NeedUnloadPRT="
    L5_2 = _UPVALUE3_
    L4_2 = L4_2 .. L5_2
    L3_2(L4_2)
    L3_2 = pcall
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = _UPVALUE0_
      L1_3 = L0_3
      L0_3 = L0_3.ChangeAdditionalGIMapDirectoryState
      L2_3 = _UPVALUE1_
      L3_3 = false
      L4_3 = true
      L0_3(L1_3, L2_3, L3_3, L4_3)
    end
    
    L3_2(L4_2)
  end

  L6_1 = nil
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = MTFlag_PreProc
  return L3_1
end

-- Original source =?, lines 350-352.
-- First live path: PRIMARY.debug.registry[number:2395]
Recovered.recovered_function__L350_352 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = Module
  L3_1 = L3_1.GVoice
  L3_1 = L3_1.Config
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtOnGVoiceDownloaderProgress
  L4_1 = L3_1
  L3_1 = L3_1.Invoke
  L5_1 = A0_1
  L6_1 = A1_1
  L7_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 394-401.
-- First live path: PRIMARY._G[string:DFMAbility_ADFMWeaponThrowableStunGrenade_OnRep_MovementStateRepData_ES]
Recovered.DFMAbility_ADFMWeaponThrowableStunGrenade_OnRep_MovementStateRepData_ES = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.MovementStateRepData
  L1_1 = L1_1.MovementState
  if L1_1 == 2 then
    L1_1 = A0_1.ProjectileMovementComponent
    if L1_1 then
      L1_1 = A0_1.ProjectileMovementComponent
      L1_1.bIgnoreServerFix = true
      L1_1 = print
      L2_1 = "DFMAbility_ADFMWeaponThrowableStunGrenade_OnRep_MovementStateRepData_ES Ignore ServerFix"
      L1_1(L2_1)
    end
  end
  L1_1 = MTFlag_PreProc
  return L1_1
end

-- Original source =?, lines 403-516.
-- First live path: PRIMARY._G[string:SOL_URadiationSourceComponent_OnRep_FalloutLevel_ES]
Recovered.SOL_URadiationSourceComponent_OnRep_FalloutLevel_ES = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = A0_1.FalloutLevel
  if not L1_1 then
    L1_1 = 0
  end
  L2_1 = A0_1.bAudioEnabled
  if not L2_1 then
    L2_1 = tostring
    L3_1 = A0_1
    L2_1 = L2_1(L3_1)
    _UPVALUE1_[L2_1] = nil
    L2_1 = MTFlag_PreProc
    return L2_1
  end
  L2_1 = 0
  L3_1 = _UPVALUE2_
  L3_1 = L1_1 & L3_1
  if L3_1 ~= 0 then
    L2_1 = _UPVALUE2_
  else
    L3_1 = _UPVALUE3_
    L3_1 = L1_1 & L3_1
    if L3_1 ~= 0 then
      L2_1 = _UPVALUE3_
    else
      L3_1 = _UPVALUE4_
      L3_1 = L1_1 & L3_1
      if L3_1 ~= 0 then
        L2_1 = _UPVALUE4_
      end
    end
  end
  if L2_1 == 0 then
    L3_1 = tostring
    L4_1 = A0_1
    L3_1 = L3_1(L4_1)
    _UPVALUE1_[L3_1] = nil
    L3_1 = MTFlag_PreProc
    return L3_1
  end
  L3_1 = tostring
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE1_[L3_1]
  if L4_1 == L2_1 then
    L4_1 = MTFlag_PreProc
    return L4_1
  end
  L4_1 = A0_1.FalloutAudioMap
  if L4_1 == nil then
    L5_1 = MTFlag_PreProc
    return L5_1
  end
  L6_1 = L4_1
  L5_1 = L4_1.Get
  L7_1 = L2_1
  L5_1, L6_1 = L5_1(L6_1, L7_1)
  if not L6_1 or L5_1 == nil then
    L7_1 = logerror
    L8_1 = string
    L8_1 = L8_1.format
    L9_1 = "[RadSrcHotfix] ES no FalloutAudioMap entry for HitLevel=%d, skip"
    L10_1 = L2_1
    L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1 = L8_1(L9_1, L10_1)
    L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1)
    L7_1 = MTFlag_PreProc
    return L7_1
  end
  L8_1 = L4_1
  L7_1 = L4_1.Get
  L9_1 = _UPVALUE5_
  L7_1, L8_1 = L7_1(L8_1, L9_1)
  L9_1 = L8_1
  L11_1 = A0_1
  L10_1 = A0_1.GetOwner
  L10_1 = L10_1(L11_1)
  L11_1 = logerror
  L12_1 = string
  L12_1 = L12_1.format
  L13_1 = "[RadSrcHotfix] ES trojan-capacitor Owner=%s FalloutLevel=0x%x HitLevel=%d HadCap=%s"
  L14_1 = tostring
  L15_1 = L10_1 or L15_1
  if not L10_1 then
    L15_1 = "NullOwner"
  end
  L14_1 = L14_1(L15_1)
  L15_1 = L1_1
  L16_1 = L2_1
  L17_1 = tostring
  L18_1 = L9_1
  L17_1, L18_1 = L17_1(L18_1)
  L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1 = L12_1(L13_1, L14_1, L15_1, L16_1, L17_1, L18_1)
  L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1)
  L11_1 = _UPVALUE1_[L3_1]
  if L11_1 ~= nil then
    L12_1 = pcall
    
    function L13_1()
      local L0_2, L1_2, L2_2, L3_2
      L0_2 = A0_1
      L1_2 = L0_2
      L0_2 = L0_2.SetAudioEnable
      L2_2 = false
      L3_2 = -1.0
      L0_2(L1_2, L2_2, L3_2)
    end
    
    L12_1(L13_1)
  end
  L13_1 = L4_1
  L12_1 = L4_1.Add
  L14_1 = _UPVALUE5_
  L15_1 = L5_1
  L12_1(L13_1, L14_1, L15_1)
  L12_1 = L1_1
  L13_1 = _UPVALUE5_
  L13_1 = L1_1 | L13_1
  A0_1.FalloutLevel = L13_1
  L13_1 = pcall

  function L14_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.SetAudioEnable
    L2_2 = true
    L3_2 = -1.0
    L0_2(L1_2, L2_2, L3_2)
  end

  L13_1 = L13_1(L14_1)
  if L13_1 then
    _UPVALUE1_[L3_1] = L2_1
    L14_1 = logerror
    L15_1 = string
    L15_1 = L15_1.format
    L16_1 = "[RadSrcHotfix] ES SetAudioEnable triggered, native should play via trojan-capacitor (HitLevel=%d)"
    L17_1 = L2_1
    L15_1, L16_1, L17_1, L18_1 = L15_1(L16_1, L17_1)
    L14_1(L15_1, L16_1, L17_1, L18_1)
  else
    L14_1 = logerror
    L15_1 = "[RadSrcHotfix] ES SetAudioEnable call failed"
    L14_1(L15_1)
  end
  if L9_1 and L7_1 ~= nil then
    L15_1 = L4_1
    L14_1 = L4_1.Add
    L16_1 = _UPVALUE5_
    L17_1 = L7_1
    L14_1(L15_1, L16_1, L17_1)
  else
    L15_1 = L4_1
    L14_1 = L4_1.Remove
    L16_1 = _UPVALUE5_
    L14_1(L15_1, L16_1)
  end
  A0_1.FalloutLevel = L12_1
  L14_1 = MTFlag_PreProc
  return L14_1
end

-- Original source =?, lines 437-528.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:MountMapPakByMapId]
Recovered.LiteDownloadManager_MountMapPakByMapId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1
  L2_1 = _ENV
  L3_1 = "[LiteDownloadManager] MountMapPakByMapId:"
  L4_1 = _UPVALUE1_.tostring
  L5_1 = A1_1
  L4_1 = L4_1(L5_1)
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)
  L2_1 = false
  if A1_1 ~= nil then
    L3_1 = _UPVALUE1_.IsMobile
    L3_1 = L3_1()
    if L3_1 then
      L3_1 = _UPVALUE2_
      if L3_1 then
        goto lbl_19
      end
    end
  end
  L2_1 = true
  ::lbl_19::
  if L2_1 == false then
    L3_1 = _UPVALUE1_.tonumber
    L4_1 = A1_1
    L3_1 = L3_1(L4_1)
    if L3_1 == nil or L3_1 <= 0 then
      L2_1 = true
    end
  end
  if L2_1 then
    L3_1 = true
    _UPVALUE3_ = L3_1
    L3_1 = _ENV
    L4_1 = "[LiteDownloadManager] ENABLE_MAP_LAZY_MOUNT MountMapPakByMapId ENABLE_MAP_LAZY_MOUNT = false or mapid not correctly, do MountDownloadedPak"
    L3_1(L4_1)
    L4_1 = A0_1
    L3_1 = A0_1.MountDownloadedPak
    L3_1(L4_1)
    return
  end
  L3_1 = _UPVALUE1_.tonumber
  L4_1 = A1_1
  L3_1 = L3_1(L4_1)
  L4_1 = _ENV
  L5_1 = "[LiteDownloadManager] ENABLE_MAP_LAZY_MOUNT MountMapPakByMapId lastMountedMapId="
  L6_1 = _UPVALUE4_
  L7_1 = " mapid="
  L8_1 = A1_1
  L5_1 = L5_1 .. L6_1 .. L7_1 .. L8_1
  L4_1(L5_1)
  L4_1 = _UPVALUE4_
  if L4_1 ~= 0 then
    L4_1 = _UPVALUE4_
    if L4_1 ~= L3_1 then
      L5_1 = A0_1
      L4_1 = A0_1.UnMountMapPakByMapId
      L6_1 = _UPVALUE4_
      L4_1(L5_1, L6_1)
    end
  end
  L5_1 = A0_1
  L4_1 = A0_1.GetModuleNameByMapId
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 == nil then
    L5_1 = true
    _UPVALUE3_ = L5_1
    L6_1 = A0_1
    L5_1 = A0_1.MountDownloadedPak
    L5_1(L6_1)
    return
  end
  L5_1 = _UPVALUE5_
  L6_1 = L5_1
  L5_1 = L5_1.GetModuleStateForceByModuleName
  L7_1 = L4_1
  L5_1 = L5_1(L6_1, L7_1)
  if L5_1 ~= 1 then
    L6_1 = _ENV
    L7_1 = "[LiteDownloadManager] MountMapPakByMapId map is not downloaded"
    L6_1(L7_1)
    L6_1 = true
    _UPVALUE3_ = L6_1
    L7_1 = A0_1
    L6_1 = A0_1.MountDownloadedPak
    L6_1(L7_1)
    return
  else
    L6_1 = _ENV
    L7_1 = "[LiteDownloadManager] MountMapPakByMapId map already downloaded"
    L6_1(L7_1)
  end
  L7_1 = A0_1
  L6_1 = A0_1.GetPakNamesByModuleName
  L8_1 = L4_1
  L9_1 = true
  L6_1 = L6_1(L7_1, L8_1, L9_1)
  L7_1 = _UPVALUE6_.IsShipping
  L7_1 = L7_1()
  L8_1 = _UPVALUE7_
  L9_1 = L8_1
  L8_1 = L8_1.GetSavedPath
  L10_1 = L7_1
  L11_1 = "Puffer"
  L8_1 = L8_1(L9_1, L10_1, L11_1)
  L9_1 = _UPVALUE1_.pairs
  L10_1 = L6_1
  L9_1, L10_1, L11_1 = L9_1(L10_1)
  for L12_1, L13_1 in L9_1, L10_1, L11_1 do
    L14_1 = _UPVALUE1_.string
    L14_1 = L14_1.find
    L15_1 = L13_1
    L16_1 = "%.pak$"
    L14_1 = L14_1(L15_1, L16_1)
    if L14_1 then
      L14_1 = L8_1
      L15_1 = "/"
      L16_1 = L13_1
      L14_1 = L14_1 .. L15_1 .. L16_1
      L15_1 = false
      L16_1 = _UPVALUE1_.ipairs
      L17_1 = _UPVALUE8_
      L16_1, L17_1, L18_1 = L16_1(L17_1)
      for L19_1, L20_1 in L16_1, L17_1, L18_1 do
        if L20_1 == L14_1 then
          L15_1 = true
          break
        end
      end
      if L15_1 == false then
        L16_1 = _UPVALUE9_.Ext_FileExists
        L17_1 = L14_1
        L16_1 = L16_1(L17_1)
        if L16_1 then
          L17_1 = _UPVALUE1_.string
          L17_1 = L17_1.find
          L18_1 = L14_1
          L19_1 = "%d+%.%d+.%d+.%d+.(%d+)_"
          L17_1, L18_1, L19_1 = L17_1(L18_1, L19_1)
          L20_1 = L19_1 or L20_1
          if not L19_1 then
            L20_1 = 5
          end
          L21_1 = _UPVALUE10_.MountPak
          L22_1 = L14_1
          L23_1 = L20_1
          L24_1 = ""
          L21_1 = L21_1(L22_1, L23_1, L24_1)
          if L21_1 then
            _UPVALUE11_[L13_1] = true
            L22_1 = _UPVALUE1_.table
            L22_1 = L22_1.insert
            L23_1 = _UPVALUE8_
            L24_1 = L14_1
            L22_1(L23_1, L24_1)
            _UPVALUE4_ = L3_1
          else
            L22_1 = _UPVALUE1_.table
            L22_1 = L22_1.insert
            L23_1 = _UPVALUE12_
            L24_1 = L14_1
            L22_1(L23_1, L24_1)
            L23_1 = A0_1
            L22_1 = A0_1.ReportPakMountFailed
            L24_1 = L13_1
            L25_1 = "map mount failed"
            L22_1(L23_1, L24_1, L25_1)
            L22_1 = _ENV
            L23_1 = "[LiteDownloadManager] ENABLE_MAP_LAZY_MOUNT MountDownloadedPak >> MountMapPakByMapId ReportPakMountFailed"
            L24_1 = L13_1
            L23_1 = L23_1 .. L24_1
            L22_1(L23_1)
          end
          L22_1 = _ENV
          L23_1 = "[LiteDownloadManager] ENABLE_MAP_LAZY_MOUNT MountDownloadedPak >> MountMapPakByMapId MountPak ExtenPak:"
          L24_1 = L14_1
          L25_1 = ", result :"
          L26_1 = L21_1
          L27_1 = "lastMountedMapId:"
          L28_1 = _UPVALUE4_
          L22_1(L23_1, L24_1, L25_1, L26_1, L27_1, L28_1)
        else
          L18_1 = A0_1
          L17_1 = A0_1.ReportPakMountFailed
          L19_1 = L13_1
          L20_1 = "bExists == false"
          L17_1(L18_1, L19_1, L20_1)
          L17_1 = _ENV
          L18_1 = "[LiteDownloadManager] ENABLE_MAP_LAZY_MOUNT MountDownloadedPak >> MountMapPakByMapId MountPak ExtenPak bExists = false filePath:"
          L19_1 = L14_1
          L17_1(L18_1, L19_1)
        end
      end
    end
  end
end

-- Original source =?, lines 463-473.
-- First live path: PRIMARY.debug.registry[number:1729]
Recovered.recovered_function__L463_473 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "OnSendUploadTlog"
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.pb
  L2_1 = L2_1.ClientCOSUploadFlow
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.AccountServer
  L4_1 = L3_1
  L3_1 = L3_1.GetPlayerId
  L3_1 = L3_1(L4_1)
  L2_1.PlayerId = L3_1
  L3_1 = A1_1.filetype
  L2_1.FileType = L3_1
  L3_1 = A1_1.upload_path
  L2_1.UploadPath = L3_1
  L3_1 = A1_1.bucket_name_app_id
  L2_1.BucketNameAppId = L3_1
  L3_1 = A1_1.fail
  L2_1.Fail = L3_1
  L3_1 = A1_1.requestId
  L2_1.ErrMsg = L3_1
  L3_1 = _UPVALUE2_.AddTglog
  L4_1 = L2_1
  L3_1(L4_1)
end

-- Original source =?, lines 520-552.
-- First live path: PRIMARY._G[string:SOL_UInteractorOptExecuteComponent_CapacitorLock_Reset_BS]
Recovered.SOL_UInteractorOptExecuteComponent_CapacitorLock_Reset_BS = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = isinvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = MTFlag_Replace
    return L1_1
  end
  L1_1 = X2M
  L2_1 = A0_1
  L3_1 = "UInteractorOptExecuteComponent_CapacitorLock"
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = A0_1.ClearExecuteEndTH
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.ClearExecuteEndTH
    L2_1(L3_1)
  end
  L2_1 = A0_1.ClearMesh
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.ClearMesh
    L2_1(L3_1)
  end
  L2_1 = X2M
  L3_1 = GetWorld
  L3_1 = L3_1()
  L4_1 = "UWorld"
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = isvalid
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = X2M
    L4_1 = L1_1.KeyMeshShowTimerHandle
    L5_1 = "FTimerHandle"
    L3_1 = L3_1(L4_1, L5_1)
    L4_1 = isvalid
    L5_1 = L3_1
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L5_1 = L3_1
      L4_1 = L3_1.IsValid
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L4_1 = X2M
        L6_1 = L2_1
        L5_1 = L2_1.GetTimerManager
        L5_1 = L5_1(L6_1)
        L6_1 = "FTimerManager"
        L4_1 = L4_1(L5_1, L6_1)
        L5_1 = isvalid
        L6_1 = L4_1
        L5_1 = L5_1(L6_1)
        if L5_1 then
          L6_1 = L4_1
          L5_1 = L4_1.ClearTimer
          L7_1 = L3_1
          L5_1(L6_1, L7_1)
          L5_1 = logerror
          L6_1 = "[HotFix] CapacitorLock::Reset ClearTimer KeyMeshShowTimerHandle done"
          L5_1(L6_1)
        end
      end
    end
  end
  L3_1 = print
  L4_1 = "[HotFix] CapacitorLock::Reset replaced (no SetHiddenInGame(true))"
  L3_1(L4_1)
  L3_1 = MTFlag_Replace
  return L3_1
end

-- Original source =?, lines 530-534.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:UnMountMapPakByMapId]
Recovered.LiteDownloadManager_UnMountMapPakByMapId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  L3_1 = "[LiteDownloadManager] EmptyFunction UnMountMapPakByMapId:"
  L4_1 = _UPVALUE1_.tostring
  L5_1 = A1_1
  L4_1 = L4_1(L5_1)
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)
end

-- Original source =?, lines 536-545.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ReportPakDeleteToCrashSight]
Recovered.LiteDownloadManager_ReportPakDeleteToCrashSight = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L3_1 = import
  L4_1 = "DFMCrashSight"
  L3_1 = L3_1(L4_1)
  L4_1 = L3_1.ReportException
  L5_1 = 6
  L6_1 = "PakDelete"
  L7_1 = A2_1
  L8_1 = A1_1 or L8_1
  if not A1_1 then
    L8_1 = ""
  end
  L9_1 = "{\"tracelyl\":\"errorlyl\"}"
  L10_1 = false
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
end

-- Original source =?, lines 548-571.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckMD5Reported]
Recovered.LiteDownloadManager_CheckMD5Reported = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L3_1 = A0_1.dictHasBeenReportMD5
  if L3_1 == nil then
    L3_1 = {}
    A0_1.dictHasBeenReportMD5 = L3_1
    L3_1 = GetAppVersion
    L3_1 = L3_1()
    L4_1 = _UPVALUE1_.string
    L4_1 = L4_1.format
    L5_1 = "ReportMD5Info_%s"
    L6_1 = L3_1
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = _UPVALUE1_.Facade
    L5_1 = L5_1.ConfigManager
    L6_1 = L5_1
    L5_1 = L5_1.GetString
    L7_1 = L4_1
    L8_1 = ""
    L5_1 = L5_1(L6_1, L7_1, L8_1)
    L6_1 = _UPVALUE2_
    L7_1 = "[LiteDownloadManager] CheckMD5Reported:"
    L8_1 = L5_1
    L7_1 = L7_1 .. L8_1
    L6_1(L7_1)
    L6_1 = ","
    L7_1 = _UPVALUE1_.string
    L7_1 = L7_1.gmatch
    L8_1 = L5_1
    L9_1 = "([^"
    L10_1 = L6_1
    L11_1 = "]+)"
    L9_1 = L9_1 .. L10_1 .. L11_1
    L7_1, L8_1, L9_1 = L7_1(L8_1, L9_1)
    for L10_1 in L7_1, L8_1, L9_1 do
      L11_1 = _UPVALUE1_.table
      L11_1 = L11_1.insert
      L12_1 = A0_1.dictHasBeenReportMD5
      L14_1 = L10_1
      L13_1 = L10_1.match
      L15_1 = "^%s*(.-)%s*$"
      L13_1, L14_1, L15_1 = L13_1(L14_1, L15_1)
      L11_1(L12_1, L13_1, L14_1, L15_1)
    end
  end
  L3_1 = false
  L4_1 = _UPVALUE1_.ipairs
  L5_1 = A0_1.dictHasBeenReportMD5
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    if L8_1 == A1_1 then
      L3_1 = true
      break
    end
  end
  L4_1 = _UPVALUE3_
  L5_1 = "[LiteDownloadManager] CheckMD5Reported reprotstate info:"
  L6_1 = A1_1
  L7_1 = " reported:"
  L8_1 = _UPVALUE1_.tostring
  L9_1 = L3_1
  L8_1 = L8_1(L9_1)
  L5_1 = L5_1 .. L6_1 .. L7_1 .. L8_1
  L4_1(L5_1)
  return L3_1
end

-- Original source =?, lines 559-668.
-- First live path: PRIMARY._G[string:SOL_UBlackOpsSoloComponent_ProcessStageInner_BS]
Recovered.SOL_UBlackOpsSoloComponent_ProcessStageInner_BS = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = A0_1.ClientStage
  L2_1 = _UPVALUE1_.Elevator
  if L1_1 ~= L2_1 then
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = X2M
  L2_1 = A0_1
  L3_1 = "UBlackOpsSoloComponent"
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = MTIsValid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = MTFlag_PreProc
    return L2_1
  end
  L2_1 = L1_1.bReconnectResumeRan
  if not L2_1 then
    L2_1 = MTFlag_PreProc
    return L2_1
  end
  L2_1 = tostring
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE2_[L2_1]
  if L3_1 then
    L3_1 = MTFlag_Replace
    return L3_1
  end
  _UPVALUE2_[L2_1] = true
  L3_1 = logerror
  L4_1 = "[HotFix] BlackOpsSolo::ProcessStageInner Elevator on Reconnect, REPLACE, defer Play() until ready"
  L3_1(L4_1)
  L3_1 = A0_1.OwnerPlayer
  L4_1 = isvalid
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L4_1 = X2M
    L5_1 = L3_1
    L6_1 = "ASOLCharacter"
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = MTIsValid
    L6_1 = L4_1
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L6_1 = L4_1
      L5_1 = L4_1.SetTPPMeshCastShadow
      L7_1 = false
      L8_1 = "EBlackOpsSoloStage::Elevator"
      L5_1(L6_1, L7_1, L8_1)
    end
  end
  L4_1 = A0_1.CachedSequenceFreeMove
  L5_1 = isvalid
  L6_1 = L4_1
  L5_1 = L5_1(L6_1)
  if L5_1 then
    L6_1 = L4_1
    L5_1 = L4_1.PreloadLevels
    L5_1(L6_1)
  end
  L6_1 = L1_1
  L5_1 = L1_1.ClientTeleportPlayerToStart
  L7_1 = _UPVALUE1_.Elevator
  L5_1(L6_1, L7_1)
  L5_1 = A0_1.CachedCutsceneElevator
  L6_1 = isvalid
  L7_1 = L5_1
  L6_1 = L6_1(L7_1)
  if not L6_1 then
    _UPVALUE2_[L2_1] = nil
    L6_1 = MTFlag_Replace
    return L6_1
  end
  L6_1 = require
  L7_1 = "DFM.YxFramework.Managers.Timer.Timer"
  L6_1 = L6_1(L7_1)
  L7_1 = 0
  L8_1 = 100

  function L9_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2
    L0_2 = _UPVALUE0_
    L0_2 = L0_2 + 1
    _UPVALUE0_ = L0_2
    L0_2 = isvalid
    L1_2 = A0_1
    L0_2 = L0_2(L1_2)
    if not L0_2 then
      L0_2 = logerror
      L1_2 = "[HotFix] BlackOpsSolo TryPlay: SelfPtr invalid, abort"
      L0_2(L1_2)
      L0_2 = _UPVALUE4_
      _UPVALUE3_[L0_2] = nil
      return
    end
    L0_2 = isvalid
    L1_2 = _UPVALUE5_
    L0_2 = L0_2(L1_2)
    if not L0_2 then
      L0_2 = logerror
      L1_2 = "[HotFix] BlackOpsSolo TryPlay: CutsceneElevator invalid, skip"
      L0_2(L1_2)
      L0_2 = _UPVALUE4_
      _UPVALUE3_[L0_2] = nil
      return
    end
    L0_2 = A0_1.ClientStage
    L1_2 = _UPVALUE6_.Elevator
    if L0_2 ~= L1_2 then
      L0_2 = logerror
      L1_2 = "[HotFix] BlackOpsSolo TryPlay: ClientStage changed, skip"
      L0_2(L1_2)
      L0_2 = _UPVALUE4_
      _UPVALUE3_[L0_2] = nil
      return
    end
    L0_2 = _UPVALUE5_.PrespawnComponent
    L1_2 = false
    L2_2 = isvalid
    L3_2 = L0_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = X2M
      L3_2 = L0_2
      L4_2 = "UGPSequencePreSpawnComponent"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = MTIsValid
      L4_2 = L2_2
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L4_2 = L2_2
        L3_2 = L2_2.IsLoading
        L3_2 = L3_2(L4_2)
        L1_2 = L3_2
      end
    end
    if L1_2 then
      L2_2 = _UPVALUE0_
      L3_2 = _UPVALUE7_
      if L2_2 < L3_2 then
        L2_2 = _UPVALUE0_
        L2_2 = L2_2 % 5
        if L2_2 == 0 then
          L2_2 = logerror
          L3_2 = "[HotFix] BlackOpsSolo TryPlay: Prespawn still loading, attempt="
          L4_2 = _UPVALUE0_
          L3_2 = L3_2 .. L4_2
          L2_2(L3_2)
        end
        L2_2 = _UPVALUE8_.DelayCall
        L3_2 = 0.1
        L4_2 = _UPVALUE9_
        L2_2(L3_2, L4_2)
        return
      end
    end
    if L1_2 then
      L2_2 = logerror
      L3_2 = "[HotFix] BlackOpsSolo TryPlay: Max attempts reached, force Play anyway"
      L2_2(L3_2)
    end
    L2_2 = _UPVALUE5_.OnEndSequence
    L3_2 = L2_2
    L2_2 = L2_2.Add
    
    function L4_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = isvalid
      L2_3 = A0_1
      L1_3 = L1_3(L2_3)
      if L1_3 then
        L1_3 = A0_1
        L2_3 = L1_3
        L1_3 = L1_3.ClientOnElevatorStageEnd
        L3_3 = A0_3
        L1_3(L2_3, L3_3)
      end
    end
    
    L2_2(L3_2, L4_2)
    L2_2 = _UPVALUE5_
    A0_1.CachedCurrentPlayingCutscene = L2_2
    L2_2 = _UPVALUE5_
    L3_2 = L2_2
    L2_2 = L2_2.Play
    L2_2(L3_2)
    L2_2 = _UPVALUE4_
    _UPVALUE3_[L2_2] = nil
    L2_2 = logerror
    L3_2 = "[HotFix] BlackOpsSolo TryPlay: CutsceneElevator->Play() done attempt="
    L4_2 = _UPVALUE0_
    L3_2 = L3_2 .. L4_2
    L2_2(L3_2)
  end

  L10_1 = L6_1.DelayCall
  L11_1 = 0.1
  L12_1 = L9_1
  L10_1(L11_1, L12_1)
  L10_1 = MTFlag_Replace
  return L10_1
end

-- Original source =?, lines 573-600.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:AddMD5Reported]
Recovered.LiteDownloadManager_AddMD5Reported = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L3_1 = GetAppVersion
  L3_1 = L3_1()
  L4_1 = _UPVALUE1_.string
  L4_1 = L4_1.format
  L5_1 = "ReportMD5Info_%s"
  L6_1 = L3_1
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = A0_1.dictHasBeenReportMD5
  if L5_1 == nil then
    L5_1 = {}
    A0_1.dictHasBeenReportMD5 = L5_1
    L5_1 = _UPVALUE1_.Facade
    L5_1 = L5_1.ConfigManager
    L6_1 = L5_1
    L5_1 = L5_1.GetString
    L7_1 = L4_1
    L8_1 = ""
    L5_1 = L5_1(L6_1, L7_1, L8_1)
    L6_1 = _UPVALUE2_
    L7_1 = "[LiteDownloadManager] CheckMD5Reported:"
    L8_1 = L5_1
    L7_1 = L7_1 .. L8_1
    L6_1(L7_1)
    L6_1 = ","
    L7_1 = _UPVALUE1_.string
    L7_1 = L7_1.gmatch
    L8_1 = L5_1
    L9_1 = "([^"
    L10_1 = L6_1
    L11_1 = "]+)"
    L9_1 = L9_1 .. L10_1 .. L11_1
    L7_1, L8_1, L9_1 = L7_1(L8_1, L9_1)
    for L10_1 in L7_1, L8_1, L9_1 do
      L11_1 = _UPVALUE1_.table
      L11_1 = L11_1.insert
      L12_1 = A0_1.dictHasBeenReportMD5
      L14_1 = L10_1
      L13_1 = L10_1.match
      L15_1 = "^%s*(.-)%s*$"
      L13_1, L14_1, L15_1 = L13_1(L14_1, L15_1)
      L11_1(L12_1, L13_1, L14_1, L15_1)
    end
  end
  L5_1 = _UPVALUE1_.table
  L5_1 = L5_1.insert
  L6_1 = A0_1.dictHasBeenReportMD5
  L7_1 = A1_1
  L5_1(L6_1, L7_1)
  L5_1 = ""
  L6_1 = _UPVALUE1_.ipairs
  L7_1 = A0_1.dictHasBeenReportMD5
  L6_1, L7_1, L8_1 = L6_1(L7_1)
  for L9_1, L10_1 in L6_1, L7_1, L8_1 do
    if L5_1 == "" then
      L5_1 = L10_1
    else
      L11_1 = L5_1
      L12_1 = ","
      L13_1 = L10_1
      L5_1 = L11_1 .. L12_1 .. L13_1
    end
  end
  L6_1 = _UPVALUE2_
  L7_1 = "[LiteDownloadManager] AddMD5Reported:"
  L8_1 = L5_1
  L7_1 = L7_1 .. L8_1
  L6_1(L7_1)
  L6_1 = _UPVALUE1_.Facade
  L6_1 = L6_1.ConfigManager
  L7_1 = L6_1
  L6_1 = L6_1.SetString
  L8_1 = L4_1
  L9_1 = L5_1 or L9_1
  if not L5_1 then
    L9_1 = ""
  end
  L6_1(L7_1, L8_1, L9_1)
end

-- Original source =?, lines 602-618.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ReportPakDownloadMD5ToCrashSight]
Recovered.LiteDownloadManager_ReportPakDownloadMD5ToCrashSight = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L4_1 = A0_1
  L3_1 = A0_1.CheckMD5Reported
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  if L3_1 then
    return
  end
  L5_1 = A0_1
  L4_1 = A0_1.AddMD5Reported
  L6_1 = A1_1
  L7_1 = A2_1
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = import
  L5_1 = "DFMCrashSight"
  L4_1 = L4_1(L5_1)
  L5_1 = L4_1.ReportException
  L6_1 = 6
  L7_1 = "PufferDownloadMD5"
  L8_1 = A2_1
  L9_1 = A1_1 or L9_1
  if not A1_1 then
    L9_1 = ""
  end
  L10_1 = "{\"tracelyl\":\"errorlyl\"}"
  L11_1 = false
  L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
end

-- Original source =?, lines 607-615.
-- First live path: PRIMARY.debug.registry[number:281]
Recovered.recovered_function__L607_615 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = UKismetSystemLibrary
  L0_1 = L0_1.ExecuteConsoleCommand
  L1_1 = GetGameInstance
  L1_1 = L1_1()
  L2_1 = "gc.ForceCollectGarbage"
  L3_1 = nil
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_
  L1_1 = "MatchServer:OnPlayerEnterIrisReady::无缝入局表演完成,准备连接DS"
  L0_1(L1_1)
  L0_1 = Facade
  L0_1 = L0_1.ProtoManager
  L1_1 = L0_1
  L0_1 = L0_1.GetDNSResolvedAsync
  L0_1 = L0_1(L1_1)
  if L0_1 == true then
    L0_1 = _UPVALUE2_
    L1_1 = L0_1
    L0_1 = L0_1._ParseDsInfoAsync
    L2_1 = _UPVALUE2_.dsIpList
    L3_1 = _UPVALUE2_.dsIp
    L4_1 = _UPVALUE2_.dsPort
    L5_1 = EDnsResloveSeed
    L5_1 = L5_1.StartMatch
    L6_1 = _UPVALUE2_.dsEchoIpList
    L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1)
  else
    L0_1 = _UPVALUE2_
    L1_1 = L0_1
    L0_1 = L0_1.StartMatch
    L2_1 = _UPVALUE2_.dsIp
    L3_1 = _UPVALUE2_.dsPort
    L4_1 = _UPVALUE2_.dsMapId
    L5_1 = _UPVALUE2_.dsPlayerToken
    L6_1 = _UPVALUE2_.dsDomain
    L7_1 = _UPVALUE2_.dsIpList
    L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
  end
end

-- Original source =?, lines 613-624.
-- First live path: PRIMARY.debug.registry[number:1738]
Recovered.recovered_function__L613_624 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = "TransitionLogic._OnGPLoadingViewVisible"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.import
  L1_1 = "DFMGameLoadingManager"
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1.GetGameLoadingManager
  L2_1 = _UPVALUE1_.GetGameInstance
  L2_1, L3_1, L4_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.SetCloseLoadingViewAfterLoading
    L4_1 = true
    L2_1(L3_1, L4_1)
    L3_1 = L1_1
    L2_1 = L1_1.StopPreShowLoadingView
    L2_1(L3_1)
  end
  L2_1 = _UPVALUE2_._OnLoadingViewVisible
  L2_1()
end

-- Original source =?, lines 620-629.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ReportPakFixInfoToCrashSight]
Recovered.LiteDownloadManager_ReportPakFixInfoToCrashSight = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = import
  L3_1 = "DFMCrashSight"
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1.ReportException
  L4_1 = 6
  L5_1 = "PakFixCheck"
  L6_1 = "reason"
  L7_1 = A1_1 or L7_1
  if not A1_1 then
    L7_1 = ""
  end
  L8_1 = "{\"tracelyl\":\"errorlyl\"}"
  L9_1 = false
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 631-644.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ReportPakMountFailed]
Recovered.LiteDownloadManager_ReportPakMountFailed = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  if A2_1 == nil then
    A2_1 = "reason"
  end
  L3_1 = import
  L4_1 = "DFMCrashSight"
  L3_1 = L3_1(L4_1)
  L4_1 = L3_1.ReportException
  L5_1 = 6
  L6_1 = "PakMountFailed"
  L7_1 = A2_1
  L8_1 = A1_1 or L8_1
  if not A1_1 then
    L8_1 = ""
  end
  L9_1 = "{\"tracelyl\":\"errorlyl\"}"
  L10_1 = false
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
end

-- Original source =?, lines 636-650.
-- First live path: PRIMARY.debug.registry[number:1740]
Recovered.recovered_function__L636_650 = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "TransitionLogic._OnLoadingViewClosed"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.SetEnableWorldRendering
  L2_1 = true
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentGameFlow
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE2_.LobbyToGame
  if L0_1 ~= L1_1 then
    L1_1 = _UPVALUE2_.SafeHouseToGame
    if L0_1 ~= L1_1 then
      L1_1 = _UPVALUE2_.Game
      if L0_1 ~= L1_1 then
        goto lbl_26
      end
    end
  end
  L1_1 = _UPVALUE3_._SwitchBinkInGame
  L2_1 = true
  L1_1(L2_1)
  goto lbl_29
  ::lbl_26::
  L1_1 = _UPVALUE3_._SwitchBinkInGame
  L2_1 = false
  L1_1(L2_1)
  ::lbl_29::
end

-- Original source =?, lines 642-650.
-- First live path: PRIMARY.debug.registry[number:2365]
Recovered.recovered_function__L642_650 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = Module
  L3_1 = L3_1.GVoice
  L3_1 = L3_1.Config
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtGVoiceRoomStateChanage
  L4_1 = L3_1
  L3_1 = L3_1.Invoke
  L5_1 = A0_1
  L6_1 = A1_1
  L7_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = EGVoiceRoomChannel
  L3_1 = L3_1.Moss
  if A1_1 ~= L3_1 and not A2_1 then
    L3_1 = _UPVALUE1_
    if L3_1 then
      L3_1 = _UPVALUE1_
      L4_1 = L3_1
      L3_1 = L3_1.IsInAnyRoom
      L3_1 = L3_1(L4_1)
      if not L3_1 then
        L3_1 = _UPVALUE2_.CloseSpeakerListPanel
        L3_1()
        L3_1 = Module
        L3_1 = L3_1.GVoice
        L3_1 = L3_1.Field
        L4_1 = L3_1
        L3_1 = L3_1.ResetSpeakerState
        L3_1(L4_1)
      end
    end
  end
end

-- Original source =?, lines 654-656.
-- First live path: PRIMARY.debug.registry[number:2367]
Recovered.recovered_function__L654_656 = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Module
  L1_1 = L1_1.GVoice
  L1_1 = L1_1.Config
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtGVoiceSpeakStateChange
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 663-688.
-- First live path: PRIMARY.debug.registry[number:2369]
Recovered.recovered_function__L663_688 = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L4_1 = Module
  L4_1 = L4_1.GVoice
  L4_1 = L4_1.Config
  L4_1 = L4_1.Events
  L4_1 = L4_1.evtGVoiceRoomMemberRoomStateChange
  L5_1 = L4_1
  L4_1 = L4_1.Invoke
  L6_1 = A0_1
  L7_1 = A1_1
  L8_1 = A2_1
  L9_1 = A3_1
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
  L4_1 = IsConsole
  L4_1 = L4_1()
  if L4_1 then
    L4_1 = EGVoiceRoomMemberState
    L4_1 = L4_1.kCompleteCodeRoomMemberInRoom
    if A3_1 == L4_1 then
      L4_1 = Server
      L4_1 = L4_1.AccountServer
      L5_1 = L4_1
      L4_1 = L4_1.GetPlayerId
      L4_1 = L4_1(L5_1)
      if A2_1 ~= L4_1 then
        L4_1 = _UPVALUE1_.ConsoleSetPlayerMuteState
        L5_1 = A2_1
        L6_1 = true
        L4_1(L5_1, L6_1)
        L4_1 = _UPVALUE1_._CheckVoicePermissionWithPlayer
        L5_1 = ULuautils
        L5_1 = L5_1.GetUInt64StrToInt64
        L6_1 = A2_1
        L5_1 = L5_1(L6_1)
        
        function L6_1(A0_2)
          local L1_2, L2_2, L3_2
          if A0_2 then
            L1_2 = _UPVALUE0_.ConsoleSetPlayerMuteState
            L2_2 = _UPVALUE1_
            L3_2 = false
            L1_2(L2_2, L3_2)
          end
        end
        
        L4_1(L5_1, L6_1)
      end
    end
  end
  L4_1 = EGVoiceRoomMemberState
  L4_1 = L4_1.kCompleteCodeRoomMemberOutRoom
  if A3_1 == L4_1 then
    L4_1 = _UPVALUE1_._OnGVoiceRoomMemberSpeakStateChange
    L5_1 = A0_1
    L6_1 = A1_1
    L7_1 = A2_1
    L8_1 = false
    L4_1(L5_1, L6_1, L7_1, L8_1)
  else
    L4_1 = EGVoiceRoomMemberState
    L4_1 = L4_1.kCompleteCodeRoomMemberInRoom
    if A3_1 == L4_1 then
      L4_1 = _UPVALUE1_._CheckForibidRoomMembersVoice
      L5_1 = A0_1
      L6_1 = A1_1
      L7_1 = A2_1
      L4_1(L5_1, L6_1, L7_1)
    end
  end
  L4_1 = EGVoiceRoomMemberState
  L4_1 = L4_1.kCompleteCodeRoomMemberMicOpen
  if A3_1 ~= L4_1 then
    L4_1 = EGVoiceRoomMemberState
    L4_1 = L4_1.kCompleteCodeRoomMemberMicClose
    if A3_1 ~= L4_1 then
      goto lbl_72
    end
  end
  L4_1 = Module
  L4_1 = L4_1.GVoice
  L4_1 = L4_1.Field
  L5_1 = L4_1
  L4_1 = L4_1.SetRoomMemberMicroState
  L6_1 = A2_1
  L7_1 = A3_1
  L4_1(L5_1, L6_1, L7_1)
  ::lbl_72::
end

-- Original source =?, lines 667-671.
-- First live path: PRIMARY.debug.registry[number:21020]
Recovered.recovered_function__L667_671 = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "TransitionLogic._OnSeamlessEnterMapOpen"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.SetEnableWorldRendering
  L2_1 = false
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 673-676.
-- First live path: PRIMARY.debug.registry[number:21022]
Recovered.recovered_function__L673_676 = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "TransitionLogic._OnSeamlessEnterMapClose"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.SetEnableWorldRendering
  L2_1 = true
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 679-803.
-- First live path: PRIMARY._G[string:SOL_UBlackOpsSoloComponent_BeginPlay_ES]
Recovered.SOL_UBlackOpsSoloComponent_BeginPlay_ES = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = GetGameInstance
  L1_1 = L1_1()
  if not L1_1 then
    L2_1 = MTFlag_PreProc
    return L2_1
  end
  L2_1 = _UPVALUE1_.GetPlayerController
  L3_1 = L1_1
  L4_1 = 0
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = isvalid
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = MTFlag_PreProc
    return L3_1
  end
  L4_1 = L2_1
  L3_1 = L2_1.K2_GetPawn
  L3_1 = L3_1(L4_1)
  L4_1 = A0_1.OwnerPlayer
  if L3_1 ~= L4_1 then
    L3_1 = MTFlag_PreProc
    return L3_1
  end
  L3_1 = tostring
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE2_[L3_1]
  if L4_1 ~= nil then
    L4_1 = MTFlag_PreProc
    return L4_1
  end

  function L4_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L0_2 = isvalid
    L1_2 = A0_1
    L0_2 = L0_2(L1_2)
    if not L0_2 then
      return
    end
    L0_2 = A0_1.ClientStage
    L1_2 = A0_1.ServerStage
    L2_2 = logerror
    L3_2 = string
    L3_2 = L3_2.format
    L4_2 = "[HotFix] BlackOps OnNetReconnectSuccess: ClientStage=%s, ServerStage=%s"
    L5_2 = tostring
    L6_2 = L0_2
    L5_2 = L5_2(L6_2)
    L6_2 = tostring
    L7_2 = L1_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
    if L0_2 then
      L2_2 = _UPVALUE2_.None
      if L0_2 ~= L2_2 then
        L2_2 = logerror
        L3_2 = string
        L3_2 = L3_2.format
        L4_2 = "[HotFix][A] Teleport stage=%s (8 retries)"
        L5_2 = tostring
        L6_2 = L0_2
        L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
        L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
        L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
        L2_2 = 0
        
        function L3_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3
          L0_3 = isvalid
          L1_3 = A0_1
          L0_3 = L0_3(L1_3)
          if not L0_3 then
            return
          end
          L0_3 = _UPVALUE2_
          if 8 <= L0_3 then
            return
          end
          L0_3 = _UPVALUE2_
          L0_3 = L0_3 + 1
          _UPVALUE2_ = L0_3
          L0_3 = X2M
          L1_3 = A0_1
          L2_3 = "UBlackOpsSoloComponent"
          L0_3 = L0_3(L1_3, L2_3)
          L1_3 = MTIsValid
          L2_3 = L0_3
          L1_3 = L1_3(L2_3)
          if L1_3 then
            L2_3 = L0_3
            L1_3 = L0_3.ClientTeleportPlayerToStart
            L3_3 = A0_1.ClientStage
            L1_3(L2_3, L3_3)
            L1_3 = logerror
            L2_3 = string
            L2_3 = L2_3.format
            L3_3 = "[HotFix][A] Teleport fired times=%d/8"
            L4_3 = _UPVALUE2_
            L2_3, L3_3, L4_3 = L2_3(L3_3, L4_3)
            L1_3(L2_3, L3_3, L4_3)
          end
          L1_3 = Timer
          L1_3 = L1_3.DelayCall
          L2_3 = 0.1
          L3_3 = _UPVALUE3_
          L1_3(L2_3, L3_3)
        end
        
        L4_2 = Timer
        L4_2 = L4_2.DelayCall
        L5_2 = 0.05
        L6_2 = L3_2
        L4_2(L5_2, L6_2)
      end
    end
    L2_2 = 0
    
    function L3_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L0_3 = isvalid
      L1_3 = A0_1
      L0_3 = L0_3(L1_3)
      if not L0_3 then
        return
      end
      L0_3 = _UPVALUE2_
      if 5 <= L0_3 then
        L0_3 = logerror
        L1_3 = "[HotFix][B] reach max retry, give up"
        L0_3(L1_3)
        return
      end
      L0_3 = A0_1.ClientStage
      L1_3 = A0_1.ServerStage
      if L0_3 then
        L2_3 = _UPVALUE3_.None
        if L0_3 ~= L2_3 then
          goto lbl_22
        end
      end
      do return end
      ::lbl_22::
      if L0_3 == L1_3 then
        L2_3 = logerror
        L3_3 = string
        L3_3 = L3_3.format
        L4_3 = "[HotFix][B] stage already in sync (Client=Server=%s), stop"
        L5_3 = tostring
        L6_3 = L0_3
        L5_3, L6_3, L7_3, L8_3 = L5_3(L6_3)
        L3_3, L4_3, L5_3, L6_3, L7_3, L8_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3)
        L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
        return
      end
      L2_3 = _UPVALUE2_
      L2_3 = L2_3 + 1
      _UPVALUE2_ = L2_3
      L2_3 = logerror
      L3_3 = string
      L3_3 = L3_3.format
      L4_3 = "[HotFix][B] retry=%d/5, resend SendStageToServer(%s) (Server=%s)"
      L5_3 = _UPVALUE2_
      L6_3 = tostring
      L7_3 = L0_3
      L6_3 = L6_3(L7_3)
      L7_3 = tostring
      L8_3 = L1_3
      L7_3, L8_3 = L7_3(L8_3)
      L3_3, L4_3, L5_3, L6_3, L7_3, L8_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3)
      L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
      L2_3 = A0_1
      L3_3 = L2_3
      L2_3 = L2_3.SendStageToServer
      L4_3 = L0_3
      L2_3(L3_3, L4_3)
      L2_3 = Timer
      L2_3 = L2_3.DelayCall
      L3_3 = 0.3
      L4_3 = _UPVALUE4_
      L2_3(L3_3, L4_3)
    end
    
    L4_2 = Timer
    L4_2 = L4_2.DelayCall
    L5_2 = 0.5
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L4_2 = 0
    
    function L5_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = isvalid
      L1_3 = A0_1
      L0_3 = L0_3(L1_3)
      if not L0_3 then
        return
      end
      L0_3 = _UPVALUE2_
      if 5 <= L0_3 then
        L0_3 = logerror
        L1_3 = "[HotFix][C] reach max retry, give up"
        L0_3(L1_3)
        return
      end
      L0_3 = X2M
      L1_3 = A0_1
      L2_3 = "UBlackOpsSoloComponent"
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = MTIsValid
      L2_3 = L0_3
      L1_3 = L1_3(L2_3)
      if not L1_3 then
        L1_3 = Timer
        L1_3 = L1_3.DelayCall
        L2_3 = 0.3
        L3_3 = _UPVALUE3_
        L1_3(L2_3, L3_3)
        return
      end
      L1_3 = L0_3.CachedChoice
      if L1_3 then
        L2_3 = _UPVALUE4_.None
        if L1_3 ~= L2_3 then
          goto lbl_36
        end
      end
      do return end
      ::lbl_36::
      L2_3 = _UPVALUE2_
      L2_3 = L2_3 + 1
      _UPVALUE2_ = L2_3
      L2_3 = logerror
      L3_3 = string
      L3_3 = L3_3.format
      L4_3 = "[HotFix][C] retry=%d/5, resend SendResultToServer(%s)"
      L5_3 = _UPVALUE2_
      L6_3 = tostring
      L7_3 = L1_3
      L6_3, L7_3 = L6_3(L7_3)
      L3_3, L4_3, L5_3, L6_3, L7_3 = L3_3(L4_3, L5_3, L6_3, L7_3)
      L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
      L2_3 = A0_1
      L3_3 = L2_3
      L2_3 = L2_3.SendResultToServer
      L4_3 = L1_3
      L2_3(L3_3, L4_3)
      L2_3 = Timer
      L2_3 = L2_3.DelayCall
      L3_3 = 0.3
      L4_3 = _UPVALUE3_
      L2_3(L3_3, L4_3)
    end
    
    L6_2 = Timer
    L6_2 = L6_2.DelayCall
    L7_2 = 0.5
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end

  L5_1 = _UPVALUE5_.Get
  L6_1 = L1_1
  L5_1 = L5_1(L6_1)
  L6_1 = isvalid
  L7_1 = L5_1
  L6_1 = L6_1(L7_1)
  if not L6_1 then
    L6_1 = MTFlag_PreProc
    return L6_1
  end
  L6_1 = L5_1.OnNetReconnectSuccess
  L7_1 = L6_1
  L6_1 = L6_1.Add
  L8_1 = L4_1
  L6_1(L7_1, L8_1)
  _UPVALUE2_[L3_1] = L4_1
  L6_1 = logerror
  L7_1 = "[HotFix] UBlackOpsSoloComponent::BeginPlay_ES bind OK, key="
  L8_1 = L3_1
  L7_1 = L7_1 .. L8_1
  L6_1(L7_1)
  L6_1 = MTFlag_PreProc
  return L6_1
end

-- Original source =?, lines 687-690.
-- First live path: PRIMARY.debug.registry[number:1051]
Recovered.recovered_function__L687_690 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "[LoginModule] _OnCultureChanged"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1.SetLIUILanguage
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 691-712.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetSystemDownloadModuleName]
Recovered.LiteDownloadManager_GetSystemDownloadModuleName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = A0_1
  L2_1 = A0_1.IsHDDownloadStatus
  L2_1 = L2_1(L3_1)
  L3_1 = nil
  L4_1 = EDownloadSystem
  L4_1 = L4_1.SafeHouse
  if A1_1 == L4_1 then
    L3_1 = "SafeHouseOnly"
  else
    L4_1 = EDownloadSystem
    L4_1 = L4_1.SOLModule
    if A1_1 == L4_1 then
      L3_1 = "SOLOnly"
    else
      L4_1 = EDownloadSystem
      L4_1 = L4_1.MPModule
      if A1_1 == L4_1 then
        L3_1 = "MPOnly"
      else
        L4_1 = EDownloadSystem
        L4_1 = L4_1.MusicPlayer
        if A1_1 == L4_1 then
          L3_1 = "LobbyMusicExtend"
        end
      end
    end
  end
  if L3_1 ~= nil and L2_1 then
    L5_1 = A0_1
    L4_1 = A0_1.GetHDRuntimeNameByModuleName
    L6_1 = L3_1
    L4_1 = L4_1(L5_1, L6_1)
    L3_1 = L4_1
    if L3_1 == "LobbyMusicExtend" then
      L3_1 = "RuntimeLobbyMusicAudio"
      L5_1 = A0_1
      L4_1 = A0_1.RegisterRuntimeMultiModuleByChildModule
      L6_1 = L3_1
      L7_1 = {}
      L8_1 = "LobbyMusicExtend"
      L9_1 = "LobbyMusicExtendHD"
      L7_1[1] = L8_1
      L7_1[2] = L9_1
      L8_1 = true
      L4_1(L5_1, L6_1, L7_1, L8_1)
    end
  end
  return L3_1
end

-- Original source =?, lines 695-700.
-- First live path: PRIMARY.debug.registry[number:2371]
Recovered.recovered_function__L695_700 = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L4_1 = Module
  L4_1 = L4_1.GVoice
  L4_1 = L4_1.Config
  L4_1 = L4_1.Events
  L4_1 = L4_1.evtGVoiceRoomMemberSpeakStateChange
  L5_1 = L4_1
  L4_1 = L4_1.Invoke
  L6_1 = A0_1
  L7_1 = A1_1
  L8_1 = A2_1
  L9_1 = A3_1
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
  L4_1 = EGVoiceRoomChannel
  L4_1 = L4_1.Moss
  if A1_1 ~= L4_1 then
    L4_1 = _UPVALUE1_.UpdateSpeakerListPanel
    L5_1 = A0_1
    L6_1 = A1_1
    L7_1 = A2_1
    L8_1 = A3_1
    L4_1(L5_1, L6_1, L7_1, L8_1)
  end
end

-- Original source =?, lines 705-722.
-- First live path: PRIMARY.debug.registry[number:2373]
Recovered.recovered_function__L705_722 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = kEventMicStateOpenSucc
  if A0_1 == L2_1 then
    L2_1 = _UPVALUE1_.Module
    L2_1 = L2_1.GVoice
    L2_1 = L2_1.Config
    L2_1 = L2_1.Events
    L2_1 = L2_1.evtMicrophoneDeviceChange
    L3_1 = L2_1
    L2_1 = L2_1.Invoke
    L4_1 = true
    L2_1(L3_1, L4_1)
  else
    L2_1 = kEventMicStateNoOpen
    if A0_1 == L2_1 then
      L2_1 = _UPVALUE1_.Module
      L2_1 = L2_1.GVoice
      L2_1 = L2_1.Config
      L2_1 = L2_1.Events
      L2_1 = L2_1.evtMicrophoneDeviceChange
      L3_1 = L2_1
      L2_1 = L2_1.Invoke
      L4_1 = false
      L2_1(L3_1, L4_1)
    else
      L2_1 = kEventSpeakerStateOpenSucc
      if A0_1 == L2_1 then
      else
        L2_1 = kEventSpeakerStateNoOpen
        if A0_1 == L2_1 then
        else
          L2_1 = kEventBluetoothHeadsetDisconnected
          if A0_1 == L2_1 then
            L2_1 = _UPVALUE2_
            L3_1 = "GVoiceLogic._OnGVoiceEvent kEventBluetoothHeadsetDisconnected"
            L2_1(L3_1)
            L2_1 = false
            _UPVALUE3_ = L2_1
          else
            L2_1 = kEventBluetoothHeadsetConnected
            if A0_1 == L2_1 then
              L2_1 = _UPVALUE2_
              L3_1 = "GVoiceLogic._OnGVoiceEvent kEventBluetoothHeadsetConnected"
              L2_1(L3_1)
              L2_1 = _UPVALUE4_._RequestBlueToothPermission
              L2_1()
            end
          end
        end
      end
    end
  end
end

-- Original source =?, lines 714-721.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetPakFileCorrectlySize]
Recovered.LiteDownloadManager_GetPakFileCorrectlySize = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = nil
  L3_1 = _ENV
  if L3_1 ~= nil then
    L2_1 = _ENV[A1_1]
  end
  return L2_1
end

-- Original source =?, lines 733-736.
-- First live path: PRIMARY.debug.registry[number:2375]
Recovered.recovered_function__L733_736 = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "GVoiceLogic._OnGVoiceStreamSpeechToText:"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.GVoice
  L1_1 = L1_1.Config
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtGVoiceStreamSpeechToText
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 733-759.
-- First live path: PRIMARY.debug.registry[number:20325][string:_event_handle_map_][table:table: 00000000EB2E9280].<key>[string:_registry_map_][function:function: 0000000165144AC0].<key>
Recovered.event_handle_map_registry_map = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L2_1 = EStackAction
  L2_1 = L2_1.Pop
  if A1_1 == L2_1 then
    L2_1 = _UPVALUE1_.IsMobileV2Login
    L2_1 = L2_1()
    if L2_1 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L2_1 = _UPVALUE1_._OS_HallMainInGuardByNavId
  if not L2_1 then
    return
  end
  L3_1 = pairs
  L4_1 = L2_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = Facade
    L8_1 = L8_1.UIManager
    L9_1 = L8_1
    L8_1 = L8_1.GetStackUIByUINavId
    L10_1 = L6_1
    L8_1 = L8_1(L9_1, L10_1)
    if L8_1 then
      L9_1 = getfromweak
      L10_1 = L8_1
      L9_1 = L9_1(L10_1)
      if L9_1 then
        goto lbl_31
      end
    end
    L9_1 = nil
    ::lbl_31::
    if L9_1 then
      L10_1 = hasdestroy
      L11_1 = L9_1
      L10_1 = L10_1(L11_1)
      if not L10_1 then
        L10_1 = Facade
        L10_1 = L10_1.UIManager
        L11_1 = L10_1
        L10_1 = L10_1.GetCurrentStackUI
        L10_1 = L10_1(L11_1)
        if L10_1 then
          L11_1 = getfromweak
          L12_1 = L10_1
          L11_1 = L11_1(L12_1)
          if L11_1 then
            goto lbl_50
          end
        end
        L11_1 = nil
        ::lbl_50::
        if L11_1 == L9_1 then
          L12_1 = L7_1.animField
          L12_1 = L9_1[L12_1]
          if not L12_1 then
            L12_1 = L7_1.animField
            L13_1 = L12_1
            L12_1 = L12_1.gsub
            L14_1 = "_in$"
            L15_1 = "_In"
            L12_1 = L12_1(L13_1, L14_1, L15_1)
            L12_1 = L9_1[L12_1]
          end
          if L12_1 then
            L13_1 = L9_1.PlayWidgetAnimAt
            if L13_1 then
              L13_1 = L12_1.GetEndTime
              if L13_1 then
                L9_1._OS_SnappingHallMainIn = true
                L14_1 = L9_1
                L13_1 = L9_1.PlayWidgetAnimAt
                L15_1 = L12_1
                L17_1 = L12_1
                L16_1 = L12_1.GetEndTime
                L16_1, L17_1 = L16_1(L17_1)
                L13_1(L14_1, L15_1, L16_1, L17_1)
                L9_1._OS_HallMainInSnapped = true
                L9_1._OS_SnappingHallMainIn = false
                L13_1 = _UPVALUE2_
                L14_1 = "[HALL-INANIM-GUARD]"
                L15_1 = L7_1.tag
                L16_1 = "snap Main_in to end, reason=stack top pop"
                L13_1(L14_1, L15_1, L16_1)
              end
            end
          end
        end
      end
    end
  end
end

-- Original source =?, lines 737-749.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetPakFileCorrectlyMD5ToPuffer]
Recovered.LiteDownloadManager_GetPakFileCorrectlyMD5ToPuffer = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = nil
  L3_1 = IsMobile
  L3_1 = L3_1()
  if not L3_1 then
    L3_1 = _WITH_EDITOR
    if not L3_1 then
      goto lbl_16
    end
  end
  L3_1 = A0_1.bResetPakFileSizeAndMD5
  if L3_1 ~= true then
    L4_1 = A0_1
    L3_1 = A0_1.ResetPaksFileSizeAndMD5
    L3_1(L4_1)
    A0_1.bResetPakFileSizeAndMD5 = true
  end
  L2_1 = _UPVALUE1_[A1_1]
  ::lbl_16::
  return L2_1
end

-- Original source =?, lines 742-745.
-- First live path: PRIMARY.debug.registry[number:2377]
Recovered.recovered_function__L742_745 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = _ENV
  L4_1 = "GVoiceLogic._OnGVoiceUploadVoiceFile:"
  L5_1 = _UPVALUE1_.tostring
  L6_1 = A0_1
  L5_1 = L5_1(L6_1)
  L6_1 = " filePath:"
  L7_1 = A1_1
  L8_1 = " fileId:"
  L9_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.GVoice
  L3_1 = L3_1.Config
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtGVoiceUploadVoiceFile
  L4_1 = L3_1
  L3_1 = L3_1.Invoke
  L5_1 = A0_1
  L6_1 = A1_1
  L7_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 751-753.
-- First live path: PRIMARY.debug.registry[number:2379]
Recovered.recovered_function__L751_753 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = Module
  L3_1 = L3_1.GVoice
  L3_1 = L3_1.Config
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtGVoiceDownloadVoiceFile
  L4_1 = L3_1
  L3_1 = L3_1.Invoke
  L5_1 = A0_1
  L6_1 = A1_1
  L7_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 757-759.
-- First live path: PRIMARY.debug.registry[number:2381]
Recovered.recovered_function__L757_759 = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Module
  L1_1 = L1_1.GVoice
  L1_1 = L1_1.Config
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtPlayRecordedFileDelegate
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 757-771.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetNeedFixPaks]
Recovered.LiteDownloadManager_GetNeedFixPaks = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L1_1 = _ENV
  if L1_1 == false then
    L1_1 = nil
    return L1_1
  end
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ConfigManager
  L2_1 = L1_1
  L1_1 = L1_1.GetString
  L3_1 = "NeedFixPaks"
  L4_1 = ""
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  L2_1 = _UPVALUE2_
  L3_1 = "[LiteDownloadManager] GetNeedFixPaks:"
  L4_1 = L1_1
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)
  L2_1 = {}
  L3_1 = ","
  L4_1 = _UPVALUE1_.string
  L4_1 = L4_1.gmatch
  L5_1 = L1_1
  L6_1 = "([^"
  L7_1 = L3_1
  L8_1 = "]+)"
  L6_1 = L6_1 .. L7_1 .. L8_1
  L4_1, L5_1, L6_1 = L4_1(L5_1, L6_1)
  for L7_1 in L4_1, L5_1, L6_1 do
    L8_1 = _UPVALUE1_.table
    L8_1 = L8_1.insert
    L9_1 = L2_1
    L11_1 = L7_1
    L10_1 = L7_1.match
    L12_1 = "^%s*(.-)%s*$"
    L10_1, L11_1, L12_1 = L10_1(L11_1, L12_1)
    L8_1(L9_1, L10_1, L11_1, L12_1)
  end
  return L2_1
end

-- Original source =?, lines 773-785.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetNeedFixPak]
Recovered.LiteDownloadManager_SetNeedFixPak = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = ""
  L3_1 = ipairs
  L4_1 = A1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    if L2_1 == "" then
      L2_1 = L7_1
    else
      L8_1 = L2_1
      L9_1 = ","
      L10_1 = L7_1
      L2_1 = L8_1 .. L9_1 .. L10_1
    end
  end
  L3_1 = _UPVALUE1_
  L4_1 = "[LiteDownloadManager] SetNeedFixPak:"
  L5_1 = L2_1
  L4_1 = L4_1 .. L5_1
  L3_1(L4_1)
  L3_1 = Facade
  L3_1 = L3_1.ConfigManager
  L4_1 = L3_1
  L3_1 = L3_1.SetString
  L5_1 = "NeedFixPaks"
  L6_1 = L2_1 or L6_1
  if not L2_1 then
    L6_1 = ""
  end
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 787-790.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetNeedFixPakFinished]
Recovered.LiteDownloadManager_SetNeedFixPakFinished = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = false
  _ENV = L1_1
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ConfigManager
  L2_1 = L1_1
  L1_1 = L1_1.SetString
  L3_1 = "NeedFixPaks"
  L4_1 = ""
  L1_1(L2_1, L3_1, L4_1)
end

-- Original source =?, lines 792-794.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetLaunchFixPak]
Recovered.LiteDownloadManager_SetLaunchFixPak = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Facade
  L1_1 = L1_1.ConfigManager
  L2_1 = L1_1
  L1_1 = L1_1.SetBoolean
  L3_1 = "LaunchFixPak"
  L4_1 = true
  L1_1(L2_1, L3_1, L4_1)
end

-- Original source =?, lines 796-798.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetLaunchFixPak]
Recovered.LiteDownloadManager_GetLaunchFixPak = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Facade
  L1_1 = L1_1.ConfigManager
  L2_1 = L1_1
  L1_1 = L1_1.GetBoolean
  L3_1 = "LaunchFixPak"
  L4_1 = false
  return L1_1(L2_1, L3_1, L4_1)
end

-- Original source =?, lines 800-802.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetLaunchFixPakFinished]
Recovered.LiteDownloadManager_SetLaunchFixPakFinished = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Facade
  L1_1 = L1_1.ConfigManager
  L2_1 = L1_1
  L1_1 = L1_1.SetBoolean
  L3_1 = "LaunchFixPak"
  L4_1 = false
  L1_1(L2_1, L3_1, L4_1)
end

-- Original source =?, lines 805-828.
-- First live path: PRIMARY._G[string:SOL_UBlackOpsSoloComponent_EndPlay_BS]
Recovered.SOL_UBlackOpsSoloComponent_EndPlay_BS = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = isvalid
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = MTFlag_PreProc
    return L2_1
  end
  L2_1 = tostring
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_[L2_1]
  if L3_1 == nil then
    L4_1 = MTFlag_PreProc
    return L4_1
  end
  L4_1 = GetGameInstance
  L4_1 = L4_1()
  if L4_1 then
    L5_1 = _UPVALUE2_.Get
    L6_1 = L4_1
    L5_1 = L5_1(L6_1)
    L6_1 = isvalid
    L7_1 = L5_1
    L6_1 = L6_1(L7_1)
    if L6_1 then
      L6_1 = L5_1.OnNetReconnectSuccess
      L7_1 = L6_1
      L6_1 = L6_1.Remove
      L8_1 = L3_1
      L6_1(L7_1, L8_1)
    end
  end
  _UPVALUE1_[L2_1] = nil
  L5_1 = logerror
  L6_1 = "[HotFix] UBlackOpsSoloComponent::EndPlay_BS unbind OK, key="
  L7_1 = L2_1
  L6_1 = L6_1 .. L7_1
  L5_1(L6_1)
  L5_1 = MTFlag_PreProc
  return L5_1
end

-- Original source =?, lines 809-871.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetModuleStateByModuleName]
Recovered.LiteDownloadManager_GetModuleStateByModuleName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  if A1_1 ~= nil and A1_1 ~= "" then
    L3_1 = A0_1
    L2_1 = A0_1.IsMobileFullPackage
    L2_1 = L2_1(L3_1)
    if L2_1 ~= true then
      goto lbl_11
    end
  end
  L2_1 = 1
  do return L2_1 end
  ::lbl_11::
  L2_1 = IsMobile
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE1_
    if L2_1 ~= nil then
      L2_1 = _UPVALUE1_.ModuleName
      if L2_1 == A1_1 then
        L2_1 = 2
        return L2_1
    end
    else
      L2_1 = _UPVALUE2_
      L3_1 = L2_1
      L2_1 = L2_1.GetModuleStateByModuleName
      L4_1 = A1_1
      L2_1 = L2_1(L3_1, L4_1)
      if L2_1 == 1 then
        L3_1 = A0_1.CachedMountModuleNames
        if L3_1 == nil then
          L3_1 = {}
          A0_1.CachedMountModuleNames = L3_1
        end
        L3_1 = A0_1.CachedMountModuleNames
        L3_1 = L3_1[A1_1]
        if L3_1 == true then
          return L2_1
        end
        L3_1 = true
        L5_1 = A0_1
        L4_1 = A0_1.GetPakNamesByModuleName
        L6_1 = A1_1
        L7_1 = true
        L4_1 = L4_1(L5_1, L6_1, L7_1)
        L5_1 = pairs
        L6_1 = L4_1
        L5_1, L6_1, L7_1 = L5_1(L6_1)
        for L8_1, L9_1 in L5_1, L6_1, L7_1 do
          L10_1 = string
          L10_1 = L10_1.find
          L11_1 = L9_1
          L12_1 = "%.pak$"
          L10_1 = L10_1(L11_1, L12_1)
          if L10_1 then
            L10_1 = false
            L11_1 = nil
            L12_1 = A0_1.quickNowVersionPakToPakNumber
            if L12_1 ~= nil then
              L12_1 = A0_1.quickNowVersionPakToPakNumber
              L11_1 = L12_1[L9_1]
            end
            if L11_1 == nil then
              L13_1 = L9_1
              L12_1 = L9_1.match
              L14_1 = "pakchunk(%d+)"
              L12_1 = L12_1(L13_1, L14_1)
              L11_1 = L12_1
            end
            L12_1 = table
            L12_1 = L12_1.contains
            L13_1 = _UPVALUE3_
            L14_1 = L11_1
            L12_1 = L12_1(L13_1, L14_1)
            if L12_1 == true then
              L10_1 = true
              L12_1 = _UPVALUE4_
              L13_1 = "[LiteDownloadManager] GetModuleStateByModuleName modulePaks ignore pakName:"
              L14_1 = L9_1
              L13_1 = L13_1 .. L14_1
              L12_1(L13_1)
            end
            L12_1 = _UPVALUE4_
            L13_1 = "[LiteDownloadManager] GetModuleStateByModuleName modulePaks pak check:"
            L14_1 = L9_1
            L13_1 = L13_1 .. L14_1
            L12_1(L13_1)
            if L10_1 == false then
              L12_1 = _UPVALUE5_[L9_1]
              if L12_1 ~= true then
                L3_1 = false
                L12_1 = _UPVALUE4_
                L13_1 = "[LiteDownloadManager] GetModuleStateByModuleName modulePaks pak not mount:"
                L14_1 = L9_1
                L13_1 = L13_1 .. L14_1
                L12_1(L13_1)
              end
            end
          end
        end
        if L3_1 == false then
          L2_1 = 2
        else
          L5_1 = A0_1.CachedMountModuleNames
          L5_1[A1_1] = true
        end
      end
      return L2_1
    end
  else
    L2_1 = 1
    return L2_1
  end
end

-- Original source =?, lines 834-849.
-- First live path: PRIMARY._G[string:SOL_USOLMapInfoSystem_OnRep_AZHighValueZoneInfoArray_ES].<upvalue:(*no name)>.<upvalue:(*no name)>
Recovered.SOL_USOLMapInfoSystem_OnRep_AZHighValueZoneInfoArray_ES = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = GetGameInstance
  L0_1 = L0_1()
  if not L0_1 then
    L1_1 = nil
    return L1_1
  end
  L1_1 = _UPVALUE1_.GetPlayerController
  L2_1 = L0_1
  L3_1 = 0
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = nil
    return L2_1
  end
  L2_1 = L1_1.PlayerState
  L3_1 = isvalid
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = nil
    return L3_1
  end
  return L2_1
end

-- Original source =?, lines 851-910.
-- First live path: PRIMARY._G[string:SOL_USOLMapInfoSystem_OnRep_AZHighValueZoneInfoArray_ES].<upvalue:(*no name)>
Recovered.SOL_USOLMapInfoSystem_OnRep_AZHighValueZoneInfoArray_ES__L851_910 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
  if A0_1 == nil or A1_1 == nil then
    return
  end
  L2_1 = _ENV
  L2_1 = L2_1()
  if L2_1 == nil then
    return
  end
  L3_1 = L2_1.MemberInfoList
  if L3_1 == nil then
    return
  end
  L5_1 = L3_1
  L4_1 = L3_1.Num
  L4_1 = L4_1(L5_1)
  L5_1 = 0
  L6_1 = L4_1 - 1
  L7_1 = 1
  for L8_1 = L5_1, L6_1, L7_1 do
    L10_1 = L3_1
    L9_1 = L3_1.Get
    L11_1 = L8_1
    L9_1 = L9_1(L10_1, L11_1)
    if L9_1 ~= nil then
      L10_1 = L9_1.PS
      L11_1 = _UPVALUE1_.isvalid
      L12_1 = L10_1
      L11_1 = L11_1(L12_1)
      if L11_1 then
        L11_1 = L10_1.MapInfoComp
        L12_1 = _UPVALUE1_.isvalid
        L13_1 = L11_1
        L12_1 = L12_1(L13_1)
        if L12_1 then
          L12_1 = L11_1.MapSignInfo
          if L12_1 ~= nil then
            L13_1 = L12_1.bEnable
            if L13_1 == true then
              L13_1 = L12_1.SignedItemName
              if L13_1 == A0_1 then
                L13_1 = L12_1.Location
                L14_1 = false
                if L13_1 ~= nil then
                  L15_1 = L13_1.Equals
                  if L15_1 ~= nil then
                    L16_1 = L13_1
                    L15_1 = L13_1.Equals
                    L17_1 = A1_1
                    L18_1 = 0.0
                    L15_1 = L15_1(L16_1, L17_1, L18_1)
                    L14_1 = L15_1
                  end
                end
                if L14_1 ~= true then
                  L12_1.Location = A1_1
                  L16_1 = L11_1
                  L15_1 = L11_1.RefreshMapSign
                  L15_1(L16_1)
                  L15_1 = _UPVALUE1_.logerror
                  L16_1 = _UPVALUE1_.string
                  L16_1 = L16_1.format
                  L17_1 = "[HotFix][SOLMapInfo] SyncMapSignInfo PS=%s Icon=%s NewLoc=(%s,%s,%s)"
                  L18_1 = _UPVALUE1_.tostring
                  L19_1 = L10_1
                  L18_1 = L18_1(L19_1)
                  L19_1 = _UPVALUE1_.tostring
                  L20_1 = A0_1
                  L19_1 = L19_1(L20_1)
                  L20_1 = _UPVALUE1_.tostring
                  L21_1 = A1_1.X
                  L20_1 = L20_1(L21_1)
                  L21_1 = _UPVALUE1_.tostring
                  L22_1 = A1_1.Y
                  L21_1 = L21_1(L22_1)
                  L22_1 = _UPVALUE1_.tostring
                  L23_1 = A1_1.Z
                  L22_1, L23_1 = L22_1(L23_1)
                  L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1 = L16_1(L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1)
                  L15_1(L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1)
                end
              end
            end
          end
        end
      end
    end
  end
end

-- Original source =?, lines 855-858.
-- First live path: PRIMARY.debug.registry[number:3901]
Recovered.recovered_function__L855_858 = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnGuideSolPlayerFreeOperate"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_._DoGuideSolPlayerFreeOperate
  L0_1()
end

-- Original source =?, lines 860-862.
-- First live path: PRIMARY.debug.registry[number:20384]
Recovered.recovered_function__L860_862 = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.ShowTip
  L1_1(L2_1)
end

-- Original source =?, lines 864-866.
-- First live path: PRIMARY.debug.registry[number:4099]
Recovered.recovered_function__L864_866 = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.HideTip
  L1_1(L2_1)
end

-- Original source =?, lines 873-875.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetModuleStateInfoByItemIDs]
Recovered.LiteDownloadManager_GetModuleStateInfoByItemIDs = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.GetModuleStateInfoArrayByItemIDs
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 877-879.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetModuleStateByModuleName]
Recovered.LiteDownloadManager_SetModuleStateByModuleName = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = _ENV
  L4_1 = L3_1
  L3_1 = L3_1.SetModuleStateByModuleName
  L5_1 = A1_1
  L6_1 = A2_1
  return L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 881-883.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:AddGameEvent]
Recovered.LiteDownloadManager_AddGameEvent = function(A0_1)
  local L1_1
end

-- Original source =?, lines 885-887.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:OnStartMatching]
Recovered.LiteDownloadManager_OnStartMatching = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "[LiteDownloadManager] OnStartMatching MountMapPaks."
  L1_1(L2_1)
end

-- Original source =?, lines 889-898.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ResetEvent]
Recovered.LiteDownloadManager_ResetEvent = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = OnLiteDownloadProgress
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _UPVALUE1_.CreateCPlusCallBack
  L4_1 = A0_1.OnLiteDownloadProgress
  L5_1 = A0_1
  L3_1, L4_1, L5_1 = L3_1(L4_1, L5_1)
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = OnLiteDownloadReturn
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _UPVALUE1_.CreateCPlusCallBack
  L4_1 = A0_1.OnLiteDownloadReturn
  L5_1 = A0_1
  L3_1, L4_1, L5_1 = L3_1(L4_1, L5_1)
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = OnLiteModuleCheckResult
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _UPVALUE1_.CreateCPlusCallBack
  L4_1 = A0_1.OnLiteModuleCheckResult
  L5_1 = A0_1
  L3_1, L4_1, L5_1 = L3_1(L4_1, L5_1)
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = OnEngineBeforeOpenLevel
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _UPVALUE1_.CreateCPlusCallBack
  L4_1 = A0_1.OnEngineBeforeOpenLevel
  L5_1 = A0_1
  L3_1, L4_1, L5_1 = L3_1(L4_1, L5_1)
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = OnPakCombineResult
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _UPVALUE1_.CreateCPlusCallBack
  L4_1 = A0_1.OnBefoeLoginPakCombineResult
  L5_1 = A0_1
  L3_1, L4_1, L5_1 = L3_1(L4_1, L5_1)
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.LitePackage
  L3_1 = L3_1.Config
  L3_1 = L3_1.evtCurrentDownloadQuestNeedMoveNext
  L4_1 = A0_1.OnCurrentDownloadQuestNeedMoveNext
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
end

-- Original source =?, lines 900-905.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:RemoveEvent]
Recovered.LiteDownloadManager_RemoveEvent = function(A0_1)
  local L1_1, L2_1
  L1_1 = OnLiteDownloadProgress
  L2_1 = L1_1
  L1_1 = L1_1.Clear
  L1_1(L2_1)
  L1_1 = OnLiteDownloadReturn
  L2_1 = L1_1
  L1_1 = L1_1.Clear
  L1_1(L2_1)
  L1_1 = OnLiteModuleCheckResult
  L2_1 = L1_1
  L1_1 = L1_1.Clear
  L1_1(L2_1)
  L1_1 = OnPakCombineResult
  L2_1 = L1_1
  L1_1 = L1_1.Clear
  L1_1(L2_1)
end

-- Original source =?, lines 907-987.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ResetData]
Recovered.LiteDownloadManager_ResetData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
  L1_1 = {}
  A0_1.SortedDownloadTable = L1_1
  L1_1 = {}
  A0_1.SortedInMPDownloadTable = L1_1
  L1_1 = 0
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.TableManager
  L3_1 = L2_1
  L2_1 = L2_1.GetTable
  L4_1 = "LitePackageDownload"
  L5_1 = true
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  _ENV = L2_1
  L2_1 = _UPVALUE2_.IsShipping
  L2_1 = L2_1()
  L3_1 = _ENV
  if L3_1 then
    L3_1 = _UPVALUE1_.pairs
    L4_1 = _ENV
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = true
      if L2_1 then
        L9_1 = L7_1.MapOrModeDownload
        if L9_1 == 3 then
          L8_1 = false
        end
      end
      if L8_1 then
        L1_1 = L1_1 + 1
        L9_1 = _UPVALUE3_
        L10_1 = L9_1
        L9_1 = L9_1.New
        L11_1 = L7_1
        L9_1 = L9_1(L10_1, L11_1)
        L10_1 = A0_1.SortedDownloadTable
        L10_1[L1_1] = L9_1
        L10_1 = A0_1.SortedInMPDownloadTable
        L10_1[L1_1] = L9_1
        L10_1 = L7_1.QuestID
        L11_1 = L7_1.ModuleKey
        _UPVALUE4_[L10_1] = L11_1
        L10_1 = L7_1.ModuleKey
        L11_1 = L7_1.QuestID
        _UPVALUE5_[L10_1] = L11_1
        L10_1 = L7_1.ModuleKey
        _UPVALUE6_[L10_1] = 0
        L10_1 = L7_1.ModuleKey
        _UPVALUE7_[L10_1] = 0
        L10_1 = L7_1.ModuleKey
        _UPVALUE8_[L10_1] = 0
        L10_1 = L7_1.ModuleKey
        _UPVALUE9_[L10_1] = 0
        L10_1 = L7_1.ModuleKey
        L11_1 = {}
        _UPVALUE10_[L10_1] = L11_1
        L10_1 = L7_1.MapOrModeDownload
        L10_1 = L10_1 == 1
        if L10_1 then
          L11_1 = _UPVALUE11_
          L12_1 = "[LiteDownloadManager]:ResetData add to MapIDToModuleNameMap, moduleName:"
          L13_1 = L7_1.ModuleKey
          L14_1 = " mapOrModeDownload:"
          L15_1 = L7_1.MapOrModeDownload
          L16_1 = " mapOrModeParams:"
          L17_1 = L7_1.MapOrModeParams
          L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
          L11_1 = _UPVALUE1_.table
          L11_1 = L11_1.insert
          L12_1 = _UPVALUE12_
          L13_1 = L7_1.ModuleKey
          L11_1(L12_1, L13_1)
          L11_1 = L7_1.ModuleKey
          L12_1 = {}
          _UPVALUE13_[L11_1] = L12_1
          L11_1 = _UPVALUE1_.table
          L11_1 = L11_1.insert
          L12_1 = L7_1.ModuleKey
          L12_1 = _UPVALUE13_[L12_1]
          L13_1 = L7_1.MapOrModeParams
          L11_1(L12_1, L13_1)
          L11_1 = L7_1.MapOrModeParams
          L12_1 = L7_1.ModuleKey
          _UPVALUE14_[L11_1] = L12_1
          L11_1 = {}
          L12_1 = _UPVALUE1_.string
          L12_1 = L12_1.gmatch
          L13_1 = L7_1.MapOrModeParams
          L14_1 = "[^,]+"
          L12_1, L13_1, L14_1 = L12_1(L13_1, L14_1)
          for L15_1 in L12_1, L13_1, L14_1 do
            L16_1 = _UPVALUE1_.table
            L16_1 = L16_1.insert
            L17_1 = L11_1
            L18_1 = L15_1
            L16_1(L17_1, L18_1)
          end
          L12_1 = _UPVALUE1_.ipairs
          L13_1 = L11_1
          L12_1, L13_1, L14_1 = L12_1(L13_1)
          for L15_1, L16_1 in L12_1, L13_1, L14_1 do
            L17_1 = L7_1.ModuleKey
            _UPVALUE14_[L16_1] = L17_1
          end
        end
        L11_1 = L7_1.RelatedHDQuest
        if L11_1 then
          L11_1 = L7_1.RelatedHDQuest
          if L11_1 ~= "" then
            L12_1 = A0_1
            L11_1 = A0_1.split
            L13_1 = L7_1.RelatedHDQuest
            L14_1 = ","
            L11_1 = L11_1(L12_1, L13_1, L14_1)
            L12_1 = {}
            L13_1 = _UPVALUE1_.pairs
            L14_1 = L11_1
            L13_1, L14_1, L15_1 = L13_1(L14_1)
            for L16_1, L17_1 in L13_1, L14_1, L15_1 do
              L18_1 = _UPVALUE1_.table
              L18_1 = L18_1.insert
              L19_1 = L12_1
              L20_1 = _UPVALUE1_.tonumber
              L21_1 = L17_1
              L20_1, L21_1 = L20_1(L21_1)
              L18_1(L19_1, L20_1, L21_1)
            end
            L13_1 = L7_1.ModuleKey
            _UPVALUE15_[L13_1] = L12_1
          end
        end
        L11_1 = L7_1.IsShow
        if L11_1 then
          L11_1 = L7_1.IsShow
          if L11_1 == 1 then
            L11_1 = _UPVALUE1_.table
            L11_1 = L11_1.insert
            L12_1 = _UPVALUE16_
            L13_1 = L7_1.ModuleKey
            L11_1(L12_1, L13_1)
          end
        end
      end
    end
  end
  L3_1 = _UPVALUE1_.table
  L3_1 = L3_1.sort
  L4_1 = A0_1.SortedDownloadTable

  function L5_1(A0_2, A1_2)
    local L2_2, L3_2
    L2_2 = A0_2.Priority
    L3_2 = A1_2.Priority
    L2_2 = L2_2 > L3_2
    return L2_2
  end

  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_.table
  L3_1 = L3_1.sort
  L4_1 = A0_1.SortedInMPDownloadTable

  function L5_1(A0_2, A1_2)
    local L2_2, L3_2
    L2_2 = A0_2.PriorityInMP
    if L2_2 ~= nil then
      L2_2 = A1_2.PriorityInMP
      if L2_2 ~= nil then
        goto lbl_14
      end
    end
    L2_2 = A0_2.Priority
    L3_2 = A1_2.Priority
    L2_2 = L2_2 > L3_2
    do return L2_2 end
    ::lbl_14::
    L2_2 = A0_2.PriorityInMP
    L3_2 = A1_2.PriorityInMP
    L2_2 = L2_2 > L3_2
    return L2_2
  end

  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 912-917.
-- First live path: PRIMARY._G[string:SOL_USOLMapInfoSystem_OnRep_AZHighValueZoneInfoArray_BS]
Recovered.SOL_USOLMapInfoSystem_OnRep_AZHighValueZoneInfoArray_BS = function(A0_1)
  local L1_1, L2_1
  GInHighValueOnRep = true
  L1_1 = logerror
  L2_1 = "[HotFix] SOL_USOLMapInfoSystem_OnRep_AZHighValueZoneInfoArray_BS PreProc"
  L1_1(L2_1)
  L1_1 = MTFlag_PreProc
  return L1_1
end

-- Original source =?, lines 919-944.
-- First live path: PRIMARY._G[string:SOL_USOLMapInfoSystem_OnRep_AZHighValueZoneInfoArray_ES]
Recovered.SOL_USOLMapInfoSystem_OnRep_AZHighValueZoneInfoArray_ES__L919_944 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  GInHighValueOnRep = false
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = A0_1.AZHighValueZoneInfoArray
  if L1_1 == nil then
    L2_1 = MTFlag_PreProc
    return L2_1
  end
  L3_1 = L1_1
  L2_1 = L1_1.Num
  L2_1 = L2_1(L3_1)
  L3_1 = 0
  L4_1 = L2_1 - 1
  L5_1 = 1
  for L6_1 = L3_1, L4_1, L5_1 do
    L8_1 = L1_1
    L7_1 = L1_1.Get
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    if L7_1 ~= nil then
      L8_1 = L7_1.IconName
      L9_1 = L7_1.DSLoc
      L10_1 = _UPVALUE1_
      L11_1 = L8_1
      L12_1 = L9_1
      L10_1(L11_1, L12_1)
    end
  end
  L3_1 = logerror
  L4_1 = "[HotFix] SOL_USOLMapInfoSystem_OnRep_AZHighValueZoneInfoArray_ES PreProc"
  L3_1(L4_1)
  L3_1 = MTFlag_PreProc
  return L3_1
end

-- Original source =?, lines 936-995.
-- First live path: PRIMARY._G[string:_checkBackpackRepairGuide]
Recovered.checkBackpackRepairGuide = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L0_1 = CheckMeetGuideStageStartCondition
  L1_1 = _UPVALUE1_.EGuideStage
  L1_1 = L1_1.solRepairEquipment
  L0_1 = L0_1(L1_1)
  if not L0_1 then
    return
  end

  function L0_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
    L0_2 = _UPVALUE0_.Server
    L0_2 = L0_2.InventoryServer
    L1_2 = L0_2
    L0_2 = L0_2.GetSlot
    L2_2 = _UPVALUE0_.ESlotType
    L2_2 = L2_2.Helmet
    L3_2 = _UPVALUE0_.ESlotGroup
    L3_2 = L3_2.Player
    L0_2 = L0_2(L1_2, L2_2, L3_2)
    if L0_2 then
      L2_2 = L0_2
      L1_2 = L0_2.GetEquipItem
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L3_2 = L1_2
        L2_2 = L1_2.GetFeature
        L2_2 = L2_2(L3_2)
        if L2_2 then
          L3_2 = L2_2.maxDurability
          if 0 < L3_2 then
            L3_2 = L2_2.curDurability
            L4_2 = L2_2.maxDurability
            L3_2 = L3_2 / L4_2
            L4_2 = _UPVALUE1_.guideArmorPercent
            if L3_2 < L4_2 then
              L3_2 = true
              L4_2 = 0
              return L3_2, L4_2
            end
          end
        end
      end
    end
    L1_2 = _UPVALUE0_.Server
    L1_2 = L1_2.InventoryServer
    L2_2 = L1_2
    L1_2 = L1_2.GetSlot
    L3_2 = _UPVALUE0_.ESlotType
    L3_2 = L3_2.BreastPlate
    L4_2 = _UPVALUE0_.ESlotGroup
    L4_2 = L4_2.Player
    L1_2 = L1_2(L2_2, L3_2, L4_2)
    if L1_2 then
      L3_2 = L1_2
      L2_2 = L1_2.GetEquipItem
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L4_2 = L2_2
        L3_2 = L2_2.GetFeature
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L4_2 = L3_2.maxDurability
          if 0 < L4_2 then
            L4_2 = L3_2.curDurability
            L5_2 = L3_2.maxDurability
            L4_2 = L4_2 / L5_2
            L5_2 = _UPVALUE1_.guideArmorPercent
            if L4_2 < L5_2 then
              L4_2 = true
              L5_2 = 0
              return L4_2, L5_2
            end
          end
        end
      end
    end
    L2_2 = false
    return L2_2
  end

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    L1_2 = _UPVALUE0_.ipairs
    L2_2 = _UPVALUE0_.AllContainerSlots
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = _UPVALUE0_.Server
      L6_2 = L6_2.InventoryServer
      L7_2 = L6_2
      L6_2 = L6_2.GetSlot
      L8_2 = L5_2
      L9_2 = _UPVALUE0_.ESlotGroup
      L9_2 = L9_2.Player
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      if L6_2 then
        L8_2 = L6_2
        L7_2 = L6_2.HasItemByItemID
        L9_2 = A0_2
        L7_2 = L7_2(L8_2, L9_2)
        if L7_2 then
          L7_2 = true
          return L7_2
        end
      end
    end
  end

  function L2_1(A0_2)
    local L1_2
    L1_2 = true
    return L1_2
  end

  L3_1 = L0_1
  L3_1, L4_1 = L3_1()
  if L3_1 then
    L5_1 = L2_1
    L6_1 = L4_1
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L5_1 = {}
      L6_1 = _UPVALUE2_.table
      L6_1 = L6_1.insert
      L7_1 = L5_1
      L8_1 = _UPVALUE1_.TableGuideStageConfig
      L9_1 = _UPVALUE1_.EGuideStage
      L9_1 = L9_1.solRepairEquipment
      L8_1 = L8_1[L9_1]
      L6_1(L7_1, L8_1)
      L6_1 = TryStartGuideStage
      L7_1 = L5_1
      L6_1(L7_1)
    end
  end
end

-- Original source =?, lines 946-952.
-- First live path: PRIMARY._G[string:DFMGameplay_UMapIconViewController_SetIconTracked_BS]
Recovered.DFMGameplay_UMapIconViewController_SetIconTracked_BS = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = GInHighValueOnRep
  if L2_1 == true then
    L2_1 = logerror
    L3_1 = "[HotFix] DFMGameplay_UMapIconViewController_SetIconTracked_BS Replace"
    L2_1(L3_1)
    L2_1 = MTFlag_Replace
    return L2_1
  end
  L2_1 = MTFlag_PreProc
  return L2_1
end

-- Original source =?, lines 956-971.
-- First live path: PRIMARY._G[string:DFMAbility_UDFMFreezeValueComponent_BeginPlay_ES]
Recovered.DFMAbility_UDFMFreezeValueComponent_BeginPlay_ES = function(A0_1)
  local L1_1, L2_1
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L2_1 = A0_1
  L1_1 = A0_1.OnRep_FreezeValueSyncData
  L1_1(L2_1)
  L1_1 = logerror
  L2_1 = "[HotFix] UDFMFreezeValueComponent::BeginPlay_ES force OnRep_FreezeValueSyncData"
  L1_1(L2_1)
  L1_1 = MTFlag_PreProc
  return L1_1
end

-- Original source =?, lines 973-979.
-- First live path: PRIMARY._G[string:DFMGlobalDefines_UDFStreamMediaImage_CheckMediaStall_BS]
Recovered.DFMGlobalDefines_UDFStreamMediaImage_CheckMediaStall_BS = function(A0_1)
  local L1_1, L2_1
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = isvalid
    L2_1 = A0_1.MediaPlayer
    L1_1 = L1_1(L2_1)
    if L1_1 then
      goto lbl_16
    end
  end
  L1_1 = print
  L2_1 = "DFMGlobalDefines_UDFStreamMediaImage_CheckMediaStall_BS MediaPlayer is invalid"
  L1_1(L2_1)
  L1_1 = MTFlag_Replace
  do return L1_1 end
  ::lbl_16::
  L1_1 = MTFlag_PreProc
  return L1_1
end

-- Original source =?, lines 981-987.
-- First live path: PRIMARY._G[string:DFMGlobalDefines_UDFStreamMediaImage_ClearMemory_ES]
Recovered.DFMGlobalDefines_UDFStreamMediaImage_ClearMemory_ES = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = print
  L2_1 = "DFMGlobalDefines_UDFStreamMediaImage_ClearMemory_ES SelfPtr: "
  L3_1 = tostring
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  L2_1 = L2_1 .. L3_1
  L1_1(L2_1)
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = isvalid
    L2_1 = A0_1.MediaPlayer
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = A0_1.MediaPlayer
      L2_1 = L1_1
      L1_1 = L1_1.SetLooping
      L3_1 = false
      L1_1(L2_1, L3_1)
    end
  end
  L1_1 = MTFlag_PreProc
  return L1_1
end

-- Original source =?, lines 989-1011.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:InitRuntimeBaseModule]
Recovered.LiteDownloadManager_InitRuntimeBaseModule = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = A0_1
  L1_1 = A0_1.GetLitePackCustomModulesByTriggleModule
  L3_1 = _ENV
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 ~= nil then
    L2_1 = _UPVALUE1_
    L3_1 = "[LiteDownloadManager] InitRuntimeBaseModule BaseModule:"
    L4_1 = _ENV
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE2_.table
    L2_1 = L2_1.insert
    L3_1 = L1_1
    L4_1 = _ENV
    L2_1(L3_1, L4_1)
    L3_1 = A0_1
    L2_1 = A0_1.RegisterRuntimeMultiModuleByChildModule
    L4_1 = _ENV
    L5_1 = L1_1
    L6_1 = true
    L2_1(L3_1, L4_1, L5_1, L6_1)
  end
  L3_1 = A0_1
  L2_1 = A0_1.GetLitePackCustomModulesByTriggleModule
  L4_1 = _UPVALUE3_
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 ~= nil then
    L3_1 = _UPVALUE1_
    L4_1 = "[LiteDownloadManager] InitRuntimeBaseModule BaseModule_MP:"
    L5_1 = _UPVALUE4_
    L3_1(L4_1, L5_1)
    L3_1 = _UPVALUE2_.table
    L3_1 = L3_1.insert
    L4_1 = L2_1
    L5_1 = _UPVALUE4_
    L3_1(L4_1, L5_1)
    L4_1 = A0_1
    L3_1 = A0_1.RegisterRuntimeMultiModuleByChildModule
    L5_1 = _UPVALUE4_
    L6_1 = L2_1
    L7_1 = true
    L3_1(L4_1, L5_1, L6_1, L7_1)
  end
  L4_1 = A0_1
  L3_1 = A0_1.GetLitePackCustomModulesByTriggleModule
  L5_1 = _UPVALUE5_
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 ~= nil then
    L4_1 = _UPVALUE1_
    L5_1 = "[LiteDownloadManager] InitRuntimeBaseModule BaseModule_SOL:"
    L6_1 = _UPVALUE5_
    L4_1(L5_1, L6_1)
    L4_1 = _UPVALUE2_.table
    L4_1 = L4_1.insert
    L5_1 = L3_1
    L6_1 = _UPVALUE5_
    L4_1(L5_1, L6_1)
    L5_1 = A0_1
    L4_1 = A0_1.RegisterRuntimeMultiModuleByChildModule
    L6_1 = _UPVALUE5_
    L7_1 = L3_1
    L8_1 = true
    L4_1(L5_1, L6_1, L7_1, L8_1)
  end
end

-- Original source =?, lines 1013-1035.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckAndInitLitePackCustomConfig]
Recovered.LiteDownloadManager_CheckAndInitLitePackCustomConfig = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "LitePackCustomizeConfig"
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 == nil then
    L2_1 = _UPVALUE1_
    L3_1 = "[LiteDownloadManager] CheckAndInitLitePackCustomConfig liteCustomConfig is nil"
    L2_1(L3_1)
    return
  end
  L2_1 = pairs
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.ModuleKey
    if L7_1 ~= "DamIrisPRT" then
      L7_1 = L6_1.ModuleKey
      if L7_1 ~= "DamIrisHQLayer" then
        goto lbl_23
      end
    end
    L6_1.TriggleModuleKey = "SOLOnly"
    ::lbl_23::
    L7_1 = L6_1.TriggleModuleKey
    L7_1 = _UPVALUE2_[L7_1]
    if L7_1 == nil then
      L7_1 = L6_1.TriggleModuleKey
      L8_1 = {}
      _UPVALUE2_[L7_1] = L8_1
      L7_1 = L6_1.CheckState
      L8_1 = {}
      _UPVALUE3_[L7_1] = L8_1
    end
    L7_1 = table
    L7_1 = L7_1.insert
    L8_1 = L6_1.TriggleModuleKey
    L8_1 = _UPVALUE2_[L8_1]
    L9_1 = L6_1
    L7_1(L8_1, L9_1)
    L7_1 = table
    L7_1 = L7_1.insert
    L8_1 = L6_1.CheckState
    L8_1 = _UPVALUE3_[L8_1]
    L9_1 = L6_1
    L7_1(L8_1, L9_1)
    L7_1 = _UPVALUE1_
    L8_1 = "[LiteDownloadManager] CheckAndInitLitePackCustomConfig TriggleModuleKey:"
    L9_1 = L6_1.TriggleModuleKey
    L10_1 = " ModuleKey:"
    L11_1 = L6_1.ModuleKey
    L12_1 = " CheckState:"
    L13_1 = L6_1.CheckState
    L14_1 = " TriggerDeviceLevel:"
    L15_1 = L6_1.TriggerDeviceLevel
    L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
  end
end

-- Original source =?, lines 1017-1079.
-- First live path: PRIMARY._G[string:DFGameLoading_USeamlessFlow_PreloadSeamlessRes_PrepareSeamlessRes_ES]
Recovered.DFGameLoading_USeamlessFlow_PreloadSeamlessRes_PrepareSeamlessRes_ES = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = logerror
    L2_1 = "[HotFix] PrepareSeamlessRes_ES: SelfPtr invalid, skip"
    L1_1(L2_1)
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = X2M
  L2_1 = A0_1
  L3_1 = "USeamlessFlow_PreloadSeamlessRes"
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = MTIsValid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = logerror
    L3_1 = "[HotFix] PrepareSeamlessRes_ES: selfByMeta invalid, skip"
    L2_1(L3_1)
    L2_1 = MTFlag_PreProc
    return L2_1
  end
  L2_1 = L1_1.IrisEnterSubsystem
  L3_1 = MTIsValid
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = logerror
    L4_1 = "[HotFix] PrepareSeamlessRes_ES: IrisEnterSubsystem invalid, skip"
    L3_1(L4_1)
    L3_1 = MTFlag_PreProc
    return L3_1
  end
  L3_1 = X2U
  L4_1 = L2_1
  L5_1 = "UDFMIrisEnterSubsystem"
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = isvalid
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = logerror
    L5_1 = "[HotFix] PrepareSeamlessRes_ES: X2U IrisEnterSubsystem failed, skip"
    L4_1(L5_1)
    L4_1 = MTFlag_PreProc
    return L4_1
  end
  L4_1 = L3_1.MatchSucceedData
  if L4_1 == nil then
    L5_1 = logerror
    L6_1 = "[HotFix] PrepareSeamlessRes_ES: MatchSucceedData is nil, skip"
    L5_1(L6_1)
    L5_1 = MTFlag_PreProc
    return L5_1
  end
  L5_1 = L4_1.QuestId
  if not L5_1 then
    L5_1 = 0
  end
  L6_1 = L4_1.StageName
  if not L6_1 then
    L6_1 = ""
  end
  L7_1 = L4_1.PrepareIntroEventObjectiveId
  if not L7_1 then
    L7_1 = 0
  end
  L8_1 = L4_1.EventIds
  L9_1 = L4_1.EventCourseId
  if not L9_1 then
    L9_1 = 0
  end
  L10_1 = L4_1.map_name
  if not L10_1 then
    L10_1 = ""
  end
  L11_1 = logerror
  L12_1 = string
  L12_1 = L12_1.format
  L13_1 = "[HotFix] PrepareSeamlessRes_ES call PrepareIntroEvent QuestId=%d StageName=%s ObjectiveId=%d EventCourseId=%d Map=%s"
  L14_1 = L5_1
  L15_1 = tostring
  L16_1 = L6_1
  L15_1 = L15_1(L16_1)
  L16_1 = L7_1
  L17_1 = L9_1
  L18_1 = tostring
  L19_1 = L10_1
  L18_1, L19_1 = L18_1(L19_1)
  L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1 = L12_1(L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1)
  L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1)
  L11_1 = pcall

  function L12_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L0_2 = UE
    L0_2 = L0_2.DFMIrisEnterSeamlessGameplayHelper
    L0_2 = L0_2.PrepareIntroEvent
    L1_2 = A0_1
    L2_2 = _UPVALUE2_
    L3_2 = _UPVALUE3_
    L4_2 = _UPVALUE4_
    L5_2 = _UPVALUE5_
    L6_2 = _UPVALUE6_
    L7_2 = _UPVALUE7_
    L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  end

  L11_1, L12_1 = L11_1(L12_1)
  if not L11_1 then
    L13_1 = logerror
    L14_1 = "[HotFix] PrepareSeamlessRes_ES PrepareIntroEvent call failed: "
    L15_1 = tostring
    L16_1 = L12_1
    L15_1 = L15_1(L16_1)
    L14_1 = L14_1 .. L15_1
    L13_1(L14_1)
  end
  L13_1 = MTFlag_PreProc
  return L13_1
end

-- Original source =?, lines 1037-1080.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetLitePackCustomModulesByTriggleModule]
Recovered.LiteDownloadManager_GetLitePackCustomModulesByTriggleModule = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
  L2_1 = {}
  L3_1 = _ENV[A1_1]
  if L3_1 ~= nil then
    L4_1 = 0
    L5_1 = _UPVALUE1_.Get
    L6_1 = _UPVALUE2_.GetWorld
    L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1 = L6_1()
    L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1)
    L5_1 = _UPVALUE2_.PLATFORM_IOS
    if L5_1 then
      L5_1 = _UPVALUE1_.GetDeviceLevelByQcc
      L6_1 = "level6"
      L5_1 = L5_1(L6_1)
      L4_1 = L5_1
    else
      L5_1 = _UPVALUE2_.PLATFORM_ANDROID
      if L5_1 then
        L5_1 = _UPVALUE1_.GetDeviceLevelByQcc
        L6_1 = "level6"
        L5_1 = L5_1(L6_1)
        L4_1 = L5_1
        if L4_1 == 0 then
          L5_1 = _UPVALUE1_.GetDeviceLevelByQcc
          L6_1 = "level6_regex"
          L5_1 = L5_1(L6_1)
          L4_1 = L5_1
          L5_1 = _UPVALUE3_
          L6_1 = "[LiteDownloadManager] GetLitePackCustomModuleByTriggleModule APMLevel level6_regex:"
          L7_1 = L4_1
          L5_1(L6_1, L7_1)
        end
      else
        L4_1 = 4
      end
    end
    L5_1 = _UPVALUE3_
    L6_1 = "[LiteDownloadManager] GetLitePackCustomModuleByTriggleModule APMLevel:"
    L7_1 = L4_1
    L5_1(L6_1, L7_1)
    L5_1 = _UPVALUE2_.pairs
    L6_1 = L3_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = L9_1.TriggerDeviceLevel
      if L4_1 >= L10_1 then
        L10_1 = _UPVALUE2_.table
        L10_1 = L10_1.insert
        L11_1 = L2_1
        L12_1 = L9_1.ModuleKey
        L10_1(L11_1, L12_1)
        L10_1 = _UPVALUE3_
        L11_1 = "[LiteDownloadManager] GetLitePackCustomModuleByTriggleModule Add TriggleModuleKey:"
        L12_1 = A1_1
        L13_1 = " ModuleKey:"
        L14_1 = L9_1.ModuleKey
        L15_1 = " TriggerDeviceLevel:"
        L16_1 = L9_1.TriggerDeviceLevel
        L17_1 = " APMLevel:"
        L18_1 = L4_1
        L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1)
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 1082-1105.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetLitePackCustomModulesByCheckState]
Recovered.LiteDownloadManager_GetLitePackCustomModulesByCheckState = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
  L2_1 = {}
  L3_1 = _ENV[A1_1]
  if L3_1 ~= nil then
    L4_1 = 0
    L5_1 = _UPVALUE1_.Get
    L6_1 = _UPVALUE2_.GetWorld
    L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1 = L6_1()
    L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1)
    L5_1 = _UPVALUE2_.PLATFORM_IOS
    if L5_1 then
      L5_1 = _UPVALUE1_.GetDeviceLevelByQcc
      L6_1 = "level6"
      L5_1 = L5_1(L6_1)
      L4_1 = L5_1
    else
      L5_1 = _UPVALUE2_.PLATFORM_ANDROID
      if L5_1 then
        L5_1 = _UPVALUE1_.GetDeviceLevelByQcc
        L6_1 = "level6"
        L5_1 = L5_1(L6_1)
        L4_1 = L5_1
      else
        L4_1 = 4
      end
    end
    L5_1 = _UPVALUE2_.pairs
    L6_1 = L3_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = L9_1.TriggerDeviceLevel
      if L4_1 >= L10_1 then
        L10_1 = _UPVALUE2_.table
        L10_1 = L10_1.insert
        L11_1 = L2_1
        L12_1 = L9_1.ModuleKey
        L10_1(L11_1, L12_1)
        L10_1 = _UPVALUE3_
        L11_1 = "[LiteDownloadManager] GetLitePackCustomModulesByCheckState Add TriggleModuleKey:"
        L12_1 = _UPVALUE2_.triggleModuleKey
        L13_1 = " ModuleKey:"
        L14_1 = L9_1.ModuleKey
        L15_1 = " TriggerDeviceLevel:"
        L16_1 = L9_1.TriggerDeviceLevel
        L17_1 = " APMLevel:"
        L18_1 = L4_1
        L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1)
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 1107-1127.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:RegisterMapModuleInfo]
Recovered.LiteDownloadManager_RegisterMapModuleInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "MapPakSelectorTable"
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 ~= nil then
    L3_1 = L1_1
    L2_1 = L1_1.LessGCPairs
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = L6_1.ModuleName
      L8_1 = {}
      _UPVALUE1_[L7_1] = L8_1
      L7_1 = _UPVALUE2_
      L8_1 = "[LiteDownloadManager] RegisterMapModuleInfo ModuleName:"
      L9_1 = L6_1.ModuleName
      L8_1 = L8_1 .. L9_1
      L7_1(L8_1)
      L7_1 = L6_1.ModuleName
      if L7_1 ~= nil then
        L7_1 = L6_1.ModuleList
        if L7_1 ~= nil then
          L7_1 = pairs
          L8_1 = L6_1.ModuleList
          L7_1, L8_1, L9_1 = L7_1(L8_1)
          for L10_1, L11_1 in L7_1, L8_1, L9_1 do
            L12_1 = table
            L12_1 = L12_1.insert
            L13_1 = L6_1.ModuleName
            L13_1 = _UPVALUE1_[L13_1]
            L14_1 = L11_1
            L12_1(L13_1, L14_1)
            L12_1 = _UPVALUE3_
            L13_1 = "[LiteDownloadManager] RegisterMapModuleInfo ModuleName:"
            L14_1 = L6_1.ModuleName
            L15_1 = ", add child module:"
            L16_1 = L11_1
            L13_1 = L13_1 .. L14_1 .. L15_1 .. L16_1
            L12_1(L13_1)
          end
        end
      end
    end
  else
    L2_1 = _UPVALUE3_
    L3_1 = "[LiteDownloadManager] RegisterMapModuleInfo pakSelectorTableAllDataTable is nil"
    L2_1(L3_1)
  end
end

-- Original source =?, lines 1115-1160.
-- First live path: PRIMARY._G[string:DFGameLoading_USeamlessFlowBase_CloseTimeoutTimer_BS]
Recovered.DFGameLoading_USeamlessFlowBase_CloseTimeoutTimer_BS = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = logerror
    L2_1 = "[HotFix] USeamlessFlowBase::CloseTimeoutTimer_BS: SelfPtr invalid, skip"
    L1_1(L2_1)
    L1_1 = MTFlag_Replace
    return L1_1
  end
  L1_1 = X2M
  L2_1 = A0_1
  L3_1 = "USeamlessFlowBase"
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = MTIsValid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = logerror
    L3_1 = "[HotFix] USeamlessFlowBase::CloseTimeoutTimer_BS: selfByMeta invalid, skip"
    L2_1(L3_1)
    L2_1 = MTFlag_Replace
    return L2_1
  end
  L2_1 = L1_1.TimeoutTimer
  if L2_1 == nil then
    L3_1 = logerror
    L4_1 = "[HotFix] USeamlessFlowBase::CloseTimeoutTimer_BS: TimeoutTimer is nil, skip"
    L3_1(L4_1)
    L3_1 = MTFlag_Replace
    return L3_1
  end
  L3_1 = L1_1.IrisEnterSubsystem
  L4_1 = MTIsValid
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = logerror
    L5_1 = "[HotFix] USeamlessFlowBase::CloseTimeoutTimer_BS: IrisEnterSubsystem invalid, replace and skip"
    L4_1(L5_1)
    L4_1 = MTFlag_Replace
    return L4_1
  end
  L4_1 = pcall

  function L5_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE1_
    _UPVALUE0_.StageTimeoutHandle = L0_2
  end

  L4_1, L5_1 = L4_1(L5_1)
  if not L4_1 then
    L6_1 = logerror
    L7_1 = "[HotFix] USeamlessFlowBase::CloseTimeoutTimer_BS: assign StageTimeoutHandle failed: "
    L8_1 = tostring
    L9_1 = L5_1
    L8_1 = L8_1(L9_1)
    L7_1 = L7_1 .. L8_1
    L6_1(L7_1)
    L6_1 = MTFlag_Replace
    return L6_1
  end
  L6_1 = logerror
  L7_1 = "[HotFix] USeamlessFlowBase::CloseTimeoutTimer_BS: StageTimeoutHandle <- TimeoutTimer, let native ClearTimer continue"
  L6_1(L7_1)
  L6_1 = MTFlag_PreProc
  return L6_1
end

-- Original source =?, lines 1129-1173.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckAndRegisterLowMapModule]
Recovered.LiteDownloadManager_CheckAndRegisterLowMapModule = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
  L1_1 = {}
  L2_1 = _ENV
  L3_1 = _UPVALUE1_
  L4_1 = _UPVALUE2_
  L5_1 = _UPVALUE3_
  L6_1 = "SafeHouseOnly"
  L1_1[1] = L2_1
  L1_1[2] = L3_1
  L1_1[3] = L4_1
  L1_1[4] = L5_1
  L1_1[5] = L6_1
  L2_1 = _UPVALUE4_.pairs
  L3_1 = _UPVALUE5_
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = _UPVALUE4_.table
    L7_1 = L7_1.insert
    L8_1 = L1_1
    L9_1 = L6_1
    L7_1(L8_1, L9_1)
  end
  L2_1 = _UPVALUE4_.pairs
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = {}
    L8_1 = _UPVALUE6_
    L9_1 = "[LiteDownloadManager] RegisterMapModuleInfo ModuleName:"
    L10_1 = L6_1
    L9_1 = L9_1 .. L10_1
    L8_1(L9_1)
    L9_1 = A0_1
    L8_1 = A0_1.GetAllChildModuleAndExten
    L10_1 = L6_1
    L8_1 = L8_1(L9_1, L10_1)
    if L8_1 ~= nil then
      L9_1 = #L8_1
      if 0 < L9_1 then
        L9_1 = _UPVALUE4_.ipairs
        L10_1 = L8_1
        L9_1, L10_1, L11_1 = L9_1(L10_1)
        for L12_1, L13_1 in L9_1, L10_1, L11_1 do
          L14_1 = _UPVALUE4_.table
          L14_1 = L14_1.contains
          L15_1 = L7_1
          L16_1 = L13_1
          L14_1 = L14_1(L15_1, L16_1)
          if L14_1 == false then
            L14_1 = _UPVALUE4_.table
            L14_1 = L14_1.insert
            L15_1 = L7_1
            L16_1 = L13_1
            L14_1(L15_1, L16_1)
            L14_1 = _UPVALUE7_
            L15_1 = "[LiteDownloadManager] RegisterLowMapModule ---- multiModuleName:"
            L16_1 = L6_1
            L17_1 = ", extenmodule:"
            L18_1 = L13_1
            L14_1(L15_1, L16_1, L17_1, L18_1)
          end
        end
        L10_1 = A0_1
        L9_1 = A0_1.GetChildModuleNamesByMultiModule
        L11_1 = L6_1
        L9_1 = L9_1(L10_1, L11_1)
        L10_1 = _UPVALUE4_.ipairs
        L11_1 = L9_1
        L10_1, L11_1, L12_1 = L10_1(L11_1)
        for L13_1, L14_1 in L10_1, L11_1, L12_1 do
          L15_1 = _UPVALUE4_.table
          L15_1 = L15_1.contains
          L16_1 = L7_1
          L17_1 = L14_1
          L15_1 = L15_1(L16_1, L17_1)
          if L15_1 == false then
            L15_1 = _UPVALUE4_.table
            L15_1 = L15_1.insert
            L16_1 = L7_1
            L17_1 = L14_1
            L15_1(L16_1, L17_1)
            L15_1 = _UPVALUE7_
            L16_1 = "[LiteDownloadManager] RegisterLowMapModule ---- multiModuleName:"
            L17_1 = L6_1
            L18_1 = ", childModule:"
            L19_1 = L14_1
            L15_1(L16_1, L17_1, L18_1, L19_1)
          end
        end
        L10_1 = _UPVALUE4_.IsBuildRegionGlobal
        L10_1 = L10_1()
        if not L10_1 then
          L10_1 = _UPVALUE4_.IsBuildRegionGA
          L10_1 = L10_1()
          if not L10_1 then
            goto lbl_124
          end
        end
        L10_1 = _UPVALUE1_
        if L6_1 ~= L10_1 then
          L10_1 = _ENV
          if L6_1 ~= L10_1 then
            goto lbl_124
          end
        end
        L11_1 = A0_1
        L10_1 = A0_1.GetLitePackCustomModulesByTriggleModule
        L12_1 = L6_1
        L10_1 = L10_1(L11_1, L12_1)
        if L10_1 ~= nil then
          L11_1 = _UPVALUE4_.pairs
          L12_1 = L10_1
          L11_1, L12_1, L13_1 = L11_1(L12_1)
          for L14_1, L15_1 in L11_1, L12_1, L13_1 do
            L16_1 = _UPVALUE4_.table
            L16_1 = L16_1.insert
            L17_1 = L7_1
            L18_1 = L15_1
            L16_1(L17_1, L18_1)
            L16_1 = _UPVALUE7_
            L17_1 = "[LiteDownloadManager] RegisterLowMapModule sol or mp multiModuleName:"
            L18_1 = L6_1
            L19_1 = " add customModuleName:"
            L20_1 = L15_1
            L16_1(L17_1, L18_1, L19_1, L20_1)
          end
        end
        ::lbl_124::
        L10_1 = #L7_1
        if 0 < L10_1 then
          L11_1 = A0_1
          L10_1 = A0_1.RegisterRuntimeMultiModuleByChildModule
          L12_1 = L6_1
          L13_1 = L7_1
          L14_1 = true
          L10_1(L11_1, L12_1, L13_1, L14_1)
        end
      end
    end
  end
end

-- Original source =?, lines 1163-1187.
-- First live path: PRIMARY._G[string:DFGameLoading_USeamlessFlow_PreloadSeamlessRes_Run_ES]
Recovered.DFGameLoading_USeamlessFlow_PreloadSeamlessRes_Run_ES = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = logerror
    L2_1 = "[HotFix] USeamlessFlow_PreloadSeamlessRes::Run_ES: SelfPtr invalid, skip"
    L1_1(L2_1)
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = X2M
  L2_1 = A0_1
  L3_1 = "USeamlessFlow_PreloadSeamlessRes"
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = MTIsValid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = logerror
    L3_1 = "[HotFix] USeamlessFlow_PreloadSeamlessRes::Run_ES: selfByMeta invalid, skip CloseTimeoutTimer"
    L2_1(L3_1)
    L2_1 = MTFlag_PreProc
    return L2_1
  end
  L2_1 = pcall

  function L3_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_
    L1_2 = L0_2
    L0_2 = L0_2.CloseTimeoutTimer
    L0_2(L1_2)
  end

  L2_1, L3_1 = L2_1(L3_1)
  if not L2_1 then
    L4_1 = logerror
    L5_1 = "[HotFix] USeamlessFlow_PreloadSeamlessRes::Run_ES: CloseTimeoutTimer call failed: "
    L6_1 = tostring
    L7_1 = L3_1
    L6_1 = L6_1(L7_1)
    L5_1 = L5_1 .. L6_1
    L4_1(L5_1)
  else
    L4_1 = logerror
    L5_1 = "[HotFix] USeamlessFlow_PreloadSeamlessRes::Run_ES: CloseTimeoutTimer called at end of Run()"
    L4_1(L5_1)
  end
  L4_1 = MTFlag_PreProc
  return L4_1
end

-- Original source =?, lines 1175-1183.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ReloadLiteConfig]
Recovered.LiteDownloadManager_ReloadLiteConfig = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.ReloadLiteConfig
  L2_1(L3_1)
  if A1_1 then
    L3_1 = A0_1
    L2_1 = A0_1.CheckAndRegisterLowMapModule
    L2_1(L3_1)
    L3_1 = A0_1
    L2_1 = A0_1.InitRuntimeBaseModule
    L2_1(L3_1)
  end
  L2_1 = _UPVALUE1_
  L3_1 = "[LiteDownloadManager] LiteDownloadManager:ReloadLiteConfig()"
  L2_1(L3_1)
end

-- Original source =?, lines 1185-1187.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GenerateAllModulePaksForWholePackage]
Recovered.LiteDownloadManager_GenerateAllModulePaksForWholePackage = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GenerateAllModulePaksForWholePackage
  L1_1(L2_1)
end

-- Original source =?, lines 1189-1198.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetFileSize]
Recovered.LiteDownloadManager_GetFileSize = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = io
  L2_1 = L2_1.open
  L3_1 = A1_1
  L4_1 = "rb"
  L2_1, L3_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    L4_1 = 0
    return L4_1
  end
  L5_1 = L2_1
  L4_1 = L2_1.seek
  L6_1 = "end"
  L4_1 = L4_1(L5_1, L6_1)
  L6_1 = L2_1
  L5_1 = L2_1.close
  L5_1(L6_1)
  return L4_1
end

-- Original source =?, lines 1198-1265.
-- First live path: PRIMARY._G[string:DFMAbility_UDFMWeaponDataComponentFlameThrower_IsOwnerThirdPersonMode_BS]
Recovered.DFMAbility_UDFMWeaponDataComponentFlameThrower_IsOwnerThirdPersonMode_BS = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L2_1 = logerror
  L3_1 = "[HotFix][IsOwnerThirdPersonMode_BS] >>> ENTER, self="
  L4_1 = A0_1
  L5_1 = ", WeaponMode="
  L6_1 = A1_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
  L2_1 = _UPVALUE1_.EWeapMode_OwnerThirdPerson
  if A1_1 ~= L2_1 then
    L2_1 = logerror
    L3_1 = "[HotFix][IsOwnerThirdPersonMode_BS] EarlyExit: WeaponMode mismatch (got "
    L4_1 = A1_1
    L5_1 = ", expect EWeapMode_OwnerThirdPerson="
    L6_1 = _UPVALUE1_.EWeapMode_OwnerThirdPerson
    L7_1 = ") -> return false"
    L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
    L2_1 = false
    L3_1 = MTFlag_Replace
    return L2_1, L3_1
  end
  L2_1 = logerror
  L3_1 = "[HotFix][IsOwnerThirdPersonMode_BS] Step1 OK: WeaponMode == EWeapMode_OwnerThirdPerson"
  L2_1(L3_1)
  L2_1 = isvalid
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = logerror
    L3_1 = "[HotFix][IsOwnerThirdPersonMode_BS] EarlyExit: self is INVALID -> return false"
    L2_1(L3_1)
    L2_1 = false
    L3_1 = MTFlag_Replace
    return L2_1, L3_1
  end
  L2_1 = logerror
  L3_1 = "[HotFix][IsOwnerThirdPersonMode_BS] Step2 OK: self isvalid"
  L2_1(L3_1)
  L2_1 = A0_1.FlamethrowerFireLine3P
  L3_1 = logerror
  L4_1 = "[HotFix][IsOwnerThirdPersonMode_BS] FireLine3P fetched: "
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  L3_1 = isvalid
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = logerror
    L4_1 = "[HotFix][IsOwnerThirdPersonMode_BS] EarlyExit: FlamethrowerFireLine3P is INVALID -> return false"
    L3_1(L4_1)
    L3_1 = false
    L4_1 = MTFlag_Replace
    return L3_1, L4_1
  end
  L3_1 = logerror
  L4_1 = "[HotFix][IsOwnerThirdPersonMode_BS] Step3 OK: FireLine3P isvalid, bIsPlaying="
  L5_1 = L2_1.bIsPlaying
  L3_1(L4_1, L5_1)
  L3_1 = L2_1.CreatedBulletTracerSPList
  L4_1 = isvalid
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L5_1 = L3_1
    L4_1 = L3_1.Num
    L4_1 = L4_1(L5_1)
    if not (L4_1 <= 0) then
      goto lbl_73
    end
  end
  L4_1 = logerror
  L5_1 = "[HotFix][IsOwnerThirdPersonMode_BS] EarlyExit: SPList nil or empty -> return false"
  L4_1(L5_1)
  L4_1 = false
  L5_1 = MTFlag_Replace
  do return L4_1, L5_1 end
  ::lbl_73::
  L4_1 = X2M
  L5_1 = L2_1
  L6_1 = "UGPAbilityEffectProxy"
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = MTIsValid
  L6_1 = L4_1
  L5_1 = L5_1(L6_1)
  if not L5_1 then
    L5_1 = logerror
    L6_1 = "[HotFix][IsOwnerThirdPersonMode_BS] EarlyExit: FireLine3PByMeta INVALID -> return false"
    L5_1(L6_1)
    L5_1 = false
    L6_1 = MTFlag_Replace
    return L5_1, L6_1
  end
  L5_1 = L4_1.BulletTracerIndex
  if not L5_1 then
    L5_1 = 0
  end
  L7_1 = L3_1
  L6_1 = L3_1.Num
  L6_1 = L6_1(L7_1)
  L7_1 = L5_1 % L6_1
  L9_1 = L3_1
  L8_1 = L3_1.Get
  L10_1 = L7_1
  L8_1 = L8_1(L9_1, L10_1)
  L9_1 = logerror
  L10_1 = "[HotFix][IsOwnerThirdPersonMode_BS] CurItem fetched: ToPlayIndex="
  L11_1 = L7_1
  L12_1 = ", Count="
  L13_1 = L6_1
  L9_1(L10_1, L11_1, L12_1, L13_1)
  if not L8_1 then
    L9_1 = logerror
    L10_1 = "[HotFix][IsOwnerThirdPersonMode_BS] EarlyExit: CurItem nil -> return false"
    L9_1(L10_1)
    L9_1 = false
    L10_1 = MTFlag_Replace
    return L9_1, L10_1
  end
  L9_1 = L8_1.CreatedPSC
  L10_1 = logerror
  L11_1 = "[HotFix][IsOwnerThirdPersonMode_BS] CreatedPSC fetched: "
  L12_1 = L9_1
  L10_1(L11_1, L12_1)
  L10_1 = isvalid
  L11_1 = L9_1
  L10_1 = L10_1(L11_1)
  if not L10_1 then
    L10_1 = logerror
    L11_1 = "[HotFix][IsOwnerThirdPersonMode_BS] EarlyExit: CreatedPSC is INVALID -> return false"
    L10_1(L11_1)
    L10_1 = false
    L11_1 = MTFlag_Replace
    return L10_1, L11_1
  end
  L10_1 = logerror
  L11_1 = "[HotFix][IsOwnerThirdPersonMode_BS] Step4 OK: CreatedPSC isvalid"
  L10_1(L11_1)
  L10_1 = logerror
  L11_1 = "[HotFix][IsOwnerThirdPersonMode_BS] <<< ALL OK -> return TRUE"
  L10_1(L11_1)
  L10_1 = true
  L11_1 = MTFlag_Replace
  return L10_1, L11_1
end

-- Original source =?, lines 1200-1202.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ResetMapleMaxSpeed]
Recovered.LiteDownloadManager_ResetMapleMaxSpeed = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.SetDownloadMaxSpeed
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1204-1206.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetImmDLMaxTask]
Recovered.LiteDownloadManager_SetImmDLMaxTask = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.SetImmDLMaxTask
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1208-1210.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetImmDLMaxDownloadsPerTask]
Recovered.LiteDownloadManager_SetImmDLMaxDownloadsPerTask = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.SetImmDLMaxDownloadsPerTask
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1212-1220.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ProcessPakDebug]
Recovered.LiteDownloadManager_ProcessPakDebug = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L1_1 = ScanExtenPakFiles
  L2_1 = "PakDebug"
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.pairs
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    if L6_1 then
      L7_1 = MountPak
      L8_1 = L6_1
      L9_1 = 100
      L10_1 = ""
      L7_1 = L7_1(L8_1, L9_1, L10_1)
      L8_1 = _UPVALUE2_
      L9_1 = "[LiteDownloadManager] ProcessPakDebug >> MountPak ExtenPak:"
      L10_1 = L6_1
      L11_1 = ", result :"
      L12_1 = L7_1
      L8_1(L9_1, L10_1, L11_1, L12_1)
    end
  end
end

-- Original source =?, lines 1223-1240.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckPredownloadMD5]
Recovered.LiteDownloadManager_CheckPredownloadMD5 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L1_1 = _ENV
  if L1_1 then
    L1_1 = _UPVALUE1_
    if L1_1 == nil then
      L1_1 = _UPVALUE2_
      L2_1 = "[LiteDownloadManager] CheckPredownloadMD5 md5 is nil"
      L1_1(L2_1)
    else
      L1_1 = _UPVALUE2_
      L2_1 = "[LiteDownloadManager] CheckPredownloadMD5 begin check"
      L1_1(L2_1)
      L1_1 = _UPVALUE3_.IsShipping
      L1_1 = L1_1()
      L2_1 = _UPVALUE4_
      L3_1 = L2_1
      L2_1 = L2_1.GetSavedPath
      L4_1 = L1_1
      L5_1 = "Puffer"
      L2_1 = L2_1(L3_1, L4_1, L5_1)
      L3_1 = _UPVALUE5_.ScanPakFilesByPath
      L4_1 = L2_1
      L3_1 = L3_1(L4_1)
      L4_1 = _UPVALUE6_.pairs
      L5_1 = L3_1
      L4_1, L5_1, L6_1 = L4_1(L5_1)
      for L7_1, L8_1 in L4_1, L5_1, L6_1 do
        if L8_1 then
          L9_1 = _UPVALUE1_.CalcFileMD5
          L10_1 = L8_1
          L9_1 = L9_1(L10_1)
          L10_1 = _UPVALUE2_
          L11_1 = "[LiteDownloadManager:CheckPredownloadMD5] file:"
          L12_1 = L8_1
          L13_1 = ", md5:"
          L14_1 = L9_1
          L11_1 = L11_1 .. L12_1 .. L13_1 .. L14_1
          L10_1(L11_1)
        end
      end
    end
  end
end

-- Original source =?, lines 1242-1306.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckAndSetWholePackageStatesByFileNames]
Recovered.LiteDownloadManager_CheckAndSetWholePackageStatesByFileNames = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
  L1_1 = {}
  L2_1 = {}
  L3_1 = IsShipping
  L3_1 = L3_1()
  L4_1 = _UPVALUE1_
  L5_1 = L4_1
  L4_1 = L4_1.GetSavedPath
  L6_1 = L3_1
  L7_1 = "Puffer"
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  L5_1 = _UPVALUE2_.ScanPakFilesByPath
  L6_1 = L4_1
  L5_1 = L5_1(L6_1)
  L6_1 = L4_1
  L7_1 = "//puffer_set_file_state.df"
  L6_1 = L6_1 .. L7_1
  L7_1 = _UPVALUE3_.Ext_FileExists
  L8_1 = L6_1
  L7_1 = L7_1(L8_1)
  if L6_1 ~= nil and L7_1 then
    L8_1 = _UPVALUE4_.io
    L8_1 = L8_1.lines
    L9_1 = L6_1
    L8_1, L9_1, L10_1 = L8_1(L9_1)
    for L11_1 in L8_1, L9_1, L10_1 do
      if L11_1 ~= nil then
        L12_1 = nil
        L13_1 = nil
        L14_1 = "(.-)=(.*)"
        L15_1 = _UPVALUE4_.string
        L15_1 = L15_1.gmatch
        L16_1 = L11_1
        L17_1 = L14_1
        L15_1, L16_1, L17_1 = L15_1(L16_1, L17_1)
        for L18_1, L19_1 in L15_1, L16_1, L17_1 do
          L12_1 = L18_1
          L20_1 = _UPVALUE4_.string
          L20_1 = L20_1.gsub
          L21_1 = L19_1
          L22_1 = "%s+"
          L23_1 = ""
          L20_1 = L20_1(L21_1, L22_1, L23_1)
          L13_1 = L20_1
          break
        end
        L15_1 = 0
        L16_1 = _UPVALUE4_.pairs
        L17_1 = L5_1
        L16_1, L17_1, L18_1 = L16_1(L17_1)
        for L19_1, L20_1 in L16_1, L17_1, L18_1 do
          if L20_1 then
            L21_1 = _UPVALUE4_.string
            L21_1 = L21_1.gsub
            L22_1 = L12_1
            L23_1 = "[%(%)%.%%%+%-%*%?%[%^%$%]]"
            L24_1 = "%%%0"
            L21_1 = L21_1(L22_1, L23_1, L24_1)
            L22_1 = _UPVALUE4_.string
            L22_1 = L22_1.find
            L23_1 = L20_1
            L24_1 = L21_1
            L22_1 = L22_1(L23_1, L24_1)
            if L22_1 ~= nil then
              L22_1 = _UPVALUE2_.GetExtenFileSize
              L23_1 = L20_1
              L22_1 = L22_1(L23_1)
              L15_1 = L22_1
            end
          end
        end
        L16_1 = _UPVALUE4_.tostring
        L17_1 = L15_1
        L16_1 = L16_1(L17_1)
        if L13_1 == L16_1 then
          L17_1 = _UPVALUE4_.table
          L17_1 = L17_1.insert
          L18_1 = L1_1
          L19_1 = L12_1
          L17_1(L18_1, L19_1)
          L17_1 = _UPVALUE4_.table
          L17_1 = L17_1.insert
          L18_1 = L2_1
          L19_1 = L15_1
          L17_1(L18_1, L19_1)
          L17_1 = _UPVALUE5_
          L18_1 = "[LiteDownloadManager] CheckAndSetWholePackageStatesByFileNames PakName:"
          L19_1 = L12_1
          L20_1 = ", fileSize:"
          L21_1 = L13_1
          L22_1 = ", localSize:"
          L23_1 = L15_1
          L24_1 = " set file is ready"
          L17_1(L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1)
        else
          L17_1 = _UPVALUE5_
          L18_1 = "[LiteDownloadManager] CheckAndSetWholePackageStatesByFileNames PakName:"
          L19_1 = L12_1
          L20_1 = ", fileSize:"
          L21_1 = L13_1
          L22_1 = ", localSize:"
          L23_1 = L15_1
          L24_1 = " file need download"
          L17_1(L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1)
        end
      end
    end
    L9_1 = A0_1
    L8_1 = A0_1.DeleteFileByPakName
    L10_1 = L6_1
    L8_1(L9_1, L10_1)
  else
    L8_1 = _UPVALUE5_
    L9_1 = "[LiteDownloadManager] CheckAndSetWholePackageStatesByFileNames puffer_set_file_state is not exists, skip"
    L8_1(L9_1)
  end
  L8_1 = {}
  L9_1 = {}
  L10_1 = _UPVALUE4_.pairs
  L11_1 = L1_1
  L10_1, L11_1, L12_1 = L10_1(L11_1)
  for L13_1, L14_1 in L10_1, L11_1, L12_1 do
    L16_1 = A0_1
    L15_1 = A0_1.GetPakFileCorrectlyMD5
    L17_1 = L14_1
    L15_1 = L15_1(L16_1, L17_1)
    if L15_1 ~= nil then
      L16_1 = _UPVALUE4_.table
      L16_1 = L16_1.insert
      L17_1 = L8_1
      L18_1 = L14_1
      L16_1(L17_1, L18_1)
      L16_1 = _UPVALUE4_.string
      L16_1 = L16_1.upper
      L17_1 = L15_1
      L16_1 = L16_1(L17_1)
      L17_1 = _UPVALUE4_.table
      L17_1 = L17_1.insert
      L18_1 = L9_1
      L19_1 = L16_1
      L17_1(L18_1, L19_1)
      L17_1 = _UPVALUE6_
      L18_1 = L17_1
      L17_1 = L17_1.SetCachFileStatusByFileName
      L19_1 = L14_1
      L20_1 = L16_1
      L17_1(L18_1, L19_1, L20_1)
      L17_1 = _UPVALUE5_
      L18_1 = "LiteDownloadManager:CheckAndSetWholePackageStatesByFileNames pakName:"
      L19_1 = L14_1
      L20_1 = " md5:"
      L21_1 = L16_1
      L18_1 = L18_1 .. L19_1 .. L20_1 .. L21_1
      L17_1(L18_1)
    end
  end
end

-- Original source =?, lines 1274-1301.
-- First live path: PRIMARY._G[string:Breakthrough_AGameState_Breakthrough_BeginPlay_ES].<upvalue:(*no name)>
Recovered.Breakthrough_AGameState_Breakthrough_BeginPlay_ES = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = GetWorld
  L0_1 = L0_1()
  L1_1 = isvalid
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = nil
    return L1_1
  end
  L1_1 = pcall

  function L2_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = L0_1.WorldComposition
    L1_2 = isvalid
    L2_2 = L0_2
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L1_2 = nil
      return L1_2
    end
    L1_2 = L0_2.MainWorld
    if L1_2 == nil then
      L2_2 = nil
      return L2_2
    end
    L2_2 = tostring
    L3_2 = L1_2
    return L2_2(L3_2)
  end

  L1_1, L2_1 = L1_1(L2_1)
  if not L1_1 or L2_1 == nil or L2_1 == "" or L2_1 == "None" or L2_1 == "nil" then
    L3_1 = nil
    return L3_1
  end
  L3_1 = string
  L3_1 = L3_1.find
  L4_1 = L2_1
  L5_1 = "Colosseum"
  L6_1 = 1
  L7_1 = true
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
  if L3_1 ~= nil then
    return L2_1
  end
  L3_1 = nil
  return L3_1
end

-- Original source =?, lines 1303-1313.
-- First live path: PRIMARY._G[string:Breakthrough_AGameState_Breakthrough_BeginPlay_ES]
Recovered.Breakthrough_AGameState_Breakthrough_BeginPlay_ES__L1303_1313 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = _ENV
  L1_1 = L1_1()
  if L1_1 == nil then
    L2_1 = _UPVALUE1_.MTFlag_PreProc
    return L2_1
  end
  L2_1 = _UPVALUE1_.import
  L3_1 = "KismetSystemLibrary"
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1.ExecuteConsoleCommand
  L4_1 = _UPVALUE1_.GetGameInstance
  L4_1 = L4_1()
  L5_1 = _UPVALUE2_
  L6_1 = nil
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = _UPVALUE1_.logerror
  L4_1 = "[ColosseumCDLOD] applied "
  L5_1 = _UPVALUE2_
  L6_1 = ", MainWorld="
  L7_1 = L1_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = _UPVALUE1_.MTFlag_PreProc
  return L3_1
end

-- Original source =?, lines 1308-1321.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckToCalcChildModuleState]
Recovered.LiteDownloadManager_CheckToCalcChildModuleState = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = _ENV
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.GetAllChildModuleName
    L1_1 = L1_1(L2_1)
    L2_1 = _UPVALUE1_.pairs
    L3_1 = L1_1
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      if L6_1 ~= nil then
        L7_1 = _UPVALUE2_
        L8_1 = L7_1
        L7_1 = L7_1.GetModuleStateForceByModuleName
        L9_1 = L6_1
        L7_1 = L7_1(L8_1, L9_1)
        L9_1 = A0_1
        L8_1 = A0_1.SetModuleStateByModuleName
        L10_1 = L6_1
        L11_1 = L7_1
        L8_1(L9_1, L10_1, L11_1)
        L8_1 = _UPVALUE3_
        L9_1 = "[LiteDownloadManager] CheckToCalcChildModuleState calc childmodule:"
        L10_1 = L6_1
        L11_1 = ", state:"
        L12_1 = _UPVALUE1_.tostring
        L13_1 = L7_1
        L12_1 = L12_1(L13_1)
        L9_1 = L9_1 .. L10_1 .. L11_1 .. L12_1
        L8_1(L9_1)
      end
    end
    L2_1 = false
    _ENV = L2_1
  end
end

-- Original source =?, lines 1315-1338.
-- First live path: PRIMARY._G[string:SOL_AInteractor_Oscilloscope_OnRep_OperatingPlayerUin_BS]
Recovered.SOL_AInteractor_Oscilloscope_OnRep_OperatingPlayerUin_BS = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = logerror
  L2_1 = "SOL_AInteractor_Oscilloscope_OnRep_OperatingPlayerUin_BS1:"
  L3_1 = A0_1.OperatingPlayerUin
  L2_1 = L2_1 .. L3_1
  L1_1(L2_1)
  L1_1 = A0_1.bIsCompleted
  if L1_1 then
    L1_1 = logerror
    L2_1 = "SOL_AInteractor_Oscilloscope_OnRep_OperatingPlayerUin_BS2: bIsCompleted = true"
    L1_1(L2_1)
  else
    L1_1 = logerror
    L2_1 = "SOL_AInteractor_Oscilloscope_OnRep_OperatingPlayerUin_BS2: bIsCompleted = false"
    L1_1(L2_1)
  end
  L1_1 = isvalid
  L2_1 = A0_1.Success_MeshComp
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = A0_1.OperatingPlayerUin
    if L1_1 == 0 then
      L1_1 = A0_1.bIsCompleted
      if not L1_1 then
        L1_1 = A0_1.Success_MeshComp
        L1_1 = L1_1.bHiddenInGame
        if not L1_1 then
          L1_1 = logerror
          L2_1 = "SOL_AInteractor_Oscilloscope_OnRep_OperatingPlayerUin_BS3:Success_MeshComp SetHiddenInGame"
          L1_1(L2_1)
          L1_1 = A0_1.Success_MeshComp
          L2_1 = L1_1
          L1_1 = L1_1.SetHiddenInGame
          L3_1 = true
          L4_1 = false
          L1_1(L2_1, L3_1, L4_1)
        else
          L1_1 = logerror
          L2_1 = "SOL_AInteractor_Oscilloscope_OnRep_OperatingPlayerUin_BS3:Success_MeshComp SetHiddenInGame Faild"
          L1_1(L2_1)
        end
      end
    end
  else
    L1_1 = logerror
    L2_1 = "SOL_AInteractor_Oscilloscope_OnRep_OperatingPlayerUin_BS3:Success_MeshComp NotValid"
    L1_1(L2_1)
  end
  L1_1 = MTFlag_PreProc
  return L1_1
end

-- Original source =?, lines 1323-1332.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CalcChildModuleState]
Recovered.LiteDownloadManager_CalcChildModuleState = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L2_1 = A0_1
  L1_1 = A0_1.GetAllChildModuleName
  L1_1 = L1_1(L2_1)
  L2_1 = pairs
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    if L6_1 ~= nil then
      L7_1 = _UPVALUE1_
      L8_1 = L7_1
      L7_1 = L7_1.GetModuleStateForceByModuleName
      L9_1 = L6_1
      L7_1 = L7_1(L8_1, L9_1)
      L9_1 = A0_1
      L8_1 = A0_1.SetModuleStateByModuleName
      L10_1 = L6_1
      L11_1 = L7_1
      L8_1(L9_1, L10_1, L11_1)
      L8_1 = _UPVALUE2_
      L9_1 = "[LiteDownloadManager] CalcChildModuleState calc childmodule:"
      L10_1 = L6_1
      L11_1 = ", state:"
      L12_1 = tostring
      L13_1 = L7_1
      L12_1 = L12_1(L13_1)
      L9_1 = L9_1 .. L10_1 .. L11_1 .. L12_1
      L8_1(L9_1)
    end
  end
end

-- Original source =?, lines 1335-1383.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:StartCheckModuleInfosAsync]
Recovered.LiteDownloadManager_StartCheckModuleInfosAsync = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L3_1 = A0_1
  L2_1 = A0_1.IsSupportLitePackage
  L2_1 = L2_1(L3_1)
  if L2_1 == false then
    return
  end
  L2_1 = A0_1.SortedDownloadTable
  if L2_1 == nil then
    return
  end
  L2_1 = _ENV
  if L2_1 then
    return
  end
  L2_1 = _UPVALUE1_
  L3_1 = "[LiteDownloadManager] StartCheckModuleInfosAsync"
  L2_1(L3_1)
  L2_1 = {}
  _UPVALUE2_ = L2_1
  L2_1 = true
  _ENV = L2_1
  L2_1 = _UPVALUE3_.pairs
  L3_1 = A0_1.SortedDownloadTable
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = _UPVALUE3_.table
    L7_1 = L7_1.insert
    L8_1 = _UPVALUE2_
    L9_1 = L6_1.ModuleKey
    L7_1(L8_1, L9_1)
  end
  L2_1 = _UPVALUE3_.pairs
  L3_1 = _UPVALUE4_
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = _UPVALUE3_.table
    L7_1 = L7_1.insert
    L8_1 = _UPVALUE2_
    L9_1 = L6_1
    L7_1(L8_1, L9_1)
  end
  L2_1 = _UPVALUE5_
  if L2_1 then
    L2_1 = _UPVALUE3_.table
    L2_1 = L2_1.insert
    L3_1 = _UPVALUE2_
    L4_1 = _UPVALUE5_
    L2_1(L3_1, L4_1)
  end
  L2_1 = _UPVALUE3_.table
  L2_1 = L2_1.insert
  L3_1 = _UPVALUE2_
  L4_1 = "BeforeLoginHD"
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE3_.table
  L2_1 = L2_1.insert
  L3_1 = _UPVALUE2_
  L4_1 = "OtherBeforeLoginHD"
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE3_.table
  L2_1 = L2_1.insert
  L3_1 = _UPVALUE2_
  L4_1 = "MPAnim"
  L2_1(L3_1, L4_1)
  if A1_1 == nil or A1_1 == false then
    L3_1 = A0_1
    L2_1 = A0_1.GetAllChildModuleName
    L2_1 = L2_1(L3_1)
    L3_1 = _UPVALUE3_.pairs
    L4_1 = L2_1
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = _UPVALUE3_.table
      L8_1 = L8_1.insert
      L9_1 = _UPVALUE2_
      L10_1 = L7_1
      L8_1(L9_1, L10_1)
    end
  end
  L2_1 = _UPVALUE2_[1]
  L4_1 = A0_1
  L3_1 = A0_1.CheckModuleAsync
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 1344-1361.
-- First live path: PRIMARY._G[string:DFMQuest_ADFMSoloQuestClientProxy_OnSolRefreshSoloQuestMarker_BS]
Recovered.DFMQuest_ADFMSoloQuestClientProxy_OnSolRefreshSoloQuestMarker_BS = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = MTFlag_Replace
    return L1_1
  end
  L1_1 = true
  _UPVALUE1_ = L1_1
  L1_1 = pcall

  function L2_1()
    local L0_2, L1_2
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.OnRep_MarkerInfo
    L0_2(L1_2)
  end

  L1_1, L2_1 = L1_1(L2_1)
  L3_1 = false
  _UPVALUE1_ = L3_1
  if not L1_1 then
    L3_1 = logerror
    L4_1 = "DFMQuest_ADFMSoloQuestClientProxy_OnSolRefreshSoloQuestMarker_BS: OnRep_MarkerInfo error: "
    L5_1 = tostring
    L6_1 = L2_1
    L5_1 = L5_1(L6_1)
    L4_1 = L4_1 .. L5_1
    L3_1(L4_1)
  else
    L3_1 = print
    L4_1 = "DFMQuest_ADFMSoloQuestClientProxy_OnSolRefreshSoloQuestMarker_BS: OnRep_MarkerInfo success"
    L3_1(L4_1)
  end
  L3_1 = MTFlag_Replace
  return L3_1
end

-- Original source =?, lines 1363-1371.
-- First live path: PRIMARY._G[string:DFMQuest_ADFMSoloQuestClientProxy_UpdateQuestTipUI_BS]
Recovered.DFMQuest_ADFMSoloQuestClientProxy_UpdateQuestTipUI_BS = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = _ENV
  if L2_1 then
    L2_1 = _UPVALUE1_.print
    L3_1 = "DFMQuest_ADFMSoloQuestClientProxy_UpdateQuestTipUI_BS: skipped (in OnSolRefreshSoloQuestMarker path)"
    L2_1(L3_1)
    L2_1 = _UPVALUE1_.MTFlag_Replace
    return L2_1
  end
  L2_1 = _UPVALUE1_.MTFlag_PreProc
  return L2_1
end

-- Original source =?, lines 1385-1418.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckAllChildModuleInfosAsync]
Recovered.LiteDownloadManager_CheckAllChildModuleInfosAsync = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = A0_1
  L1_1 = A0_1.IsSupportLitePackage
  L1_1 = L1_1(L2_1)
  if L1_1 == false then
    return
  end
  L1_1 = _ENV
  L2_1 = "[LiteDownloadManager] CheckAllChildModuleInfosAsync"
  L1_1(L2_1)
  L1_1 = {}
  _UPVALUE1_ = L1_1
  L1_1 = _UPVALUE1_
  L1_1 = #L1_1
  L2_1 = _UPVALUE2_.table
  L2_1 = L2_1.insert
  L3_1 = _UPVALUE1_
  L4_1 = "Weapon"
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE2_.table
  L2_1 = L2_1.insert
  L3_1 = _UPVALUE1_
  L4_1 = "OtherWeapon"
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE2_.table
  L2_1 = L2_1.insert
  L3_1 = _UPVALUE1_
  L4_1 = "BeforeLoginHD"
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE2_.table
  L2_1 = L2_1.insert
  L3_1 = _UPVALUE1_
  L4_1 = "OtherBeforeLoginHD"
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1.GetAllChildModuleName
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE2_.pairs
  L4_1 = L2_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = _UPVALUE2_.table
    L8_1 = L8_1.insert
    L9_1 = _UPVALUE1_
    L10_1 = L7_1
    L8_1(L9_1, L10_1)
  end
  L3_1 = _UPVALUE2_.pairs
  L4_1 = _UPVALUE3_
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = _UPVALUE2_.table
    L8_1 = L8_1.insert
    L9_1 = _UPVALUE1_
    L10_1 = L7_1
    L8_1(L9_1, L10_1)
  end
  L3_1 = _UPVALUE4_
  if L3_1 then
    L3_1 = _UPVALUE2_.table
    L3_1 = L3_1.insert
    L4_1 = _UPVALUE1_
    L5_1 = _UPVALUE4_
    L3_1(L4_1, L5_1)
  end
  if L1_1 <= 0 then
    L3_1 = _UPVALUE1_[1]
    L5_1 = A0_1
    L4_1 = A0_1.CheckModuleAsync
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
  end
end

-- Original source =?, lines 1392-1421.
-- First live path: PRIMARY._G[string:SOL_ASOLEventVolumeBox_LoadEventLevelsInInterface_BS]
Recovered.SOL_ASOLEventVolumeBox_LoadEventLevelsInInterface_BS = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1, A7_1)
  local L8_1, L9_1, L10_1, L11_1, L12_1
  L8_1 = isvalid
  L9_1 = A0_1
  L8_1 = L8_1(L9_1)
  if not L8_1 then
    L8_1 = MTFlag_PreProc
    return L8_1
  end
  L9_1 = A0_1
  L8_1 = A0_1.HasAuthority
  L8_1 = L8_1(L9_1)
  if L8_1 then
    L8_1 = MTFlag_PreProc
    return L8_1
  end
  if A3_1 == nil then
    L8_1 = MTFlag_PreProc
    return L8_1
  end
  L8_1 = tostring
  L9_1 = A3_1
  L8_1 = L8_1(L9_1)
  if L8_1 == "" then
    L9_1 = MTFlag_PreProc
    return L9_1
  end
  L9_1 = logerror
  L10_1 = string
  L10_1 = L10_1.format
  L11_1 = "[HotFix][SOLEventBox] LoadEventLevelsInInterface_BS trigger CollectGarbage (queued at frame end), LoadSubWorld=%s"
  L12_1 = L8_1
  L10_1, L11_1, L12_1 = L10_1(L11_1, L12_1)
  L9_1(L10_1, L11_1, L12_1)
  L9_1 = _UPVALUE1_.ImmediateFullGC
  L10_1 = false
  L11_1 = true
  L12_1 = true
  L9_1(L10_1, L11_1, L12_1)
  L9_1 = MTFlag_PreProc
  return L9_1
end

-- Original source =?, lines 1420-1422.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetAllChildModuleName]
Recovered.LiteDownloadManager_GetAllChildModuleName = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetAllChildModuleName
  return L1_1(L2_1)
end

-- Original source =?, lines 1424-1430.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckModuleAsync]
Recovered.LiteDownloadManager_CheckModuleAsync = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  if A1_1 == nil then
    return
  end
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.CheckModuleState
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1424-1445.
-- First live path: PRIMARY._G[string:DFGameLoading_UGPFlow_WaitingForGameStatePrepared_SOL_CheckTargetMapAllowedPostL<truncated>]
Recovered.DFGameLoading_UGPFlow_WaitingForGameStatePrepared_SOL_CheckTargetMapAllowedPostL_truncated = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = logerror
  L2_1 = "[HotFix] DFGameLoading_UGPFlow_WaitingForGameStatePrepared_SOL_CheckTargetMapAllowedPostLoading_BS 1"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.GetGameState
  L2_1 = GetWorld
  L2_1, L3_1, L4_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  L2_1 = isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = logerror
    L3_1 = "[HotFix] DFGameLoading_UGPFlow_WaitingForGameStatePrepared_SOL_CheckTargetMapAllowedPostLoading_BS return default call"
    L2_1(L3_1)
    L2_1 = MTFlag_PreProc
    return L2_1
  end
  L2_1 = _UPVALUE2_.SetCurrentStubFlag
  L3_1 = MTFlag_Disable
  L2_1(L3_1)
  L2_1 = X2M
  L3_1 = A0_1
  L4_1 = "UGPFlow_WaitingForGameStatePrepared"
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = MTIsValid
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L4_1 = L2_1
    L3_1 = L2_1.SOL_CheckTargetMapAllowedPostLoading
    L3_1(L4_1)
  end
  L3_1 = _UPVALUE2_.SetCurrentStubFlag
  L4_1 = MTFlag_Replace
  L3_1(L4_1)
  L3_1 = logerror
  L4_1 = "[HotFix] DFGameLoading_UGPFlow_WaitingForGameStatePrepared_SOL_CheckTargetMapAllowedPostLoading_BS: override return true -> false"
  L3_1(L4_1)
  L3_1 = false
  L4_1 = MTFlag_Replace
  return L3_1, L4_1
end

-- Original source =?, lines 1429-1492.
-- First live path: PRIMARY.debug.registry[number:20362]
Recovered.recovered_function__L1429_1492 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1
  L2_1 = {}
  L3_1 = Server
  L3_1 = L3_1.InventoryServer
  L4_1 = L3_1
  L3_1 = L3_1.GetItemsIterator
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L9_1 = L7_1
    L8_1 = L7_1.IsBullet
    L8_1 = L8_1(L9_1)
    if L8_1 then
      L8_1 = L7_1.gid
      L9_1 = L7_1.num
      L2_1[L8_1] = L9_1
    end
  end
  L3_1 = {}
  L4_1 = ESlotType
  L4_1 = L4_1.ChestHangingContainer
  L5_1 = ESlotType
  L5_1 = L5_1.Pocket
  L6_1 = ESlotType
  L6_1 = L6_1.BagContainer
  L7_1 = ESlotType
  L7_1 = L7_1.SafeBoxContainer
  L3_1[1] = L4_1
  L3_1[2] = L5_1
  L3_1[3] = L6_1
  L3_1[4] = L7_1
  L4_1 = 0
  L5_1 = ipairs
  L6_1 = L3_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = Server
    L10_1 = L10_1.InventoryServer
    L11_1 = L10_1
    L10_1 = L10_1.GetSlot
    L12_1 = L9_1
    L10_1 = L10_1(L11_1, L12_1)
    L12_1 = L10_1
    L11_1 = L10_1.GetTotalCapacity
    L11_1 = L11_1(L12_1)
    L13_1 = L10_1
    L12_1 = L10_1.GetUsedCapacity
    L12_1 = L12_1(L13_1)
    L11_1 = L11_1 - L12_1
    L4_1 = L4_1 + L11_1
  end
  L5_1 = {}
  L6_1 = Facade
  L6_1 = L6_1.GameFlowManager
  L7_1 = L6_1
  L6_1 = L6_1.GetCharacter
  L6_1 = L6_1(L7_1)
  L7_1 = 0
  L8_1 = ipairs
  L9_1 = A1_1
  L8_1, L9_1, L10_1 = L8_1(L9_1)
  for L11_1, L12_1 in L8_1, L9_1, L10_1 do
    L13_1 = _UPVALUE1_.GetItemConfigById
    L14_1 = L12_1.ItemId
    L13_1 = L13_1(L14_1)
    if L13_1 ~= nil then
      L14_1 = L13_1.MaxStackCount
      L15_1 = pairs
      L16_1 = L2_1
      L15_1, L16_1, L17_1 = L15_1(L16_1)
      for L18_1, L19_1 in L15_1, L16_1, L17_1 do
        L21_1 = A0_1
        L20_1 = A0_1.GetItemDataByGid
        L22_1 = L18_1
        L20_1 = L20_1(L21_1, L22_1)
        if L20_1 then
          L21_1 = L20_1.id
          if L21_1 then
            goto lbl_73
          end
        end
        L21_1 = L5_1[L18_1]
        ::lbl_73::
        if L20_1 then
          L22_1 = L12_1.ItemId
          if L21_1 == L22_1 and L19_1 < L14_1 then
            L22_1 = 0
            L23_1 = A0_1.CombineItemCheckParam
            L24_1 = L12_1.ItemId
            L23_1.ItemId = L24_1
            L23_1 = A0_1.CombineItemCheckParam
            L23_1.bIsSearched = true
            L23_1 = A0_1.CombineItemCheckParam
            L23_1.bIsRawBinded = false
            L23_1 = A0_1.CombineItemCheckParam
            L24_1 = L12_1.BindPlayerId
            L23_1.BindPlayerId = L24_1
            L23_1 = A0_1.CombineItemCheckParam
            L24_1 = L12_1.ContainPlayerIds
            L23_1.ContainPlayerIds = L24_1
            L23_1 = _UPVALUE2_.CheckTwoItemsCanCombine_Lua
            L24_1 = L6_1
            L25_1 = A0_1.CombineItemCheckParam
            L27_1 = L20_1
            L26_1 = L20_1.GetRawCppInfo
            L26_1 = L26_1(L27_1)
            L27_1 = L2_1[L18_1]
            L28_1 = L22_1
            L23_1 = L23_1(L24_1, L25_1, L26_1, L27_1, L28_1)
            if L23_1 then
              L23_1 = math
              L23_1 = L23_1.min
              L24_1 = L14_1 - L19_1
              L25_1 = L12_1.Num
              L23_1 = L23_1(L24_1, L25_1)
              L24_1 = L2_1[L18_1]
              L24_1 = L24_1 + L23_1
              L2_1[L18_1] = L24_1
              L24_1 = L12_1.Num
              L24_1 = L24_1 - L23_1
              L12_1.Num = L24_1
              L7_1 = L7_1 + L23_1
              L24_1 = L12_1.Num
              if L24_1 <= 0 then
                break
              end
            end
          end
        end
      end
      while true do
        L15_1 = L12_1.Num
        if not (0 < L15_1 and 0 < L4_1) then
          break
        end
        L15_1 = math
        L15_1 = L15_1.min
        L16_1 = L12_1.Num
        L17_1 = L14_1
        L15_1 = L15_1(L16_1, L17_1)
        L16_1 = L12_1.Num
        L16_1 = L16_1 - L15_1
        L12_1.Num = L16_1
        L7_1 = L7_1 + L15_1
        L4_1 = L4_1 - 1
        L16_1 = L12_1.Guid
        L2_1[L16_1] = L15_1
        L16_1 = L12_1.Guid
        L17_1 = L12_1.ItemId
        L5_1[L16_1] = L17_1
      end
    else
      L14_1 = _UPVALUE3_
      L15_1 = "LootingServer:CheckCanUnequipAmmo Guid="
      L16_1 = L12_1.Guid
      L17_1 = "ItemId ="
      L18_1 = L12_1.ItemId
      L19_1 = "sourceItemCfg is nil"
      L14_1(L15_1, L16_1, L17_1, L18_1, L19_1)
    end
  end
  return L7_1
end

-- Original source =?, lines 1433-1444.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckModuleAsyncWithQueue]
Recovered.LiteDownloadManager_CheckModuleAsyncWithQueue = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  if A1_1 == nil then
    return
  end
  L2_1 = table
  L2_1 = L2_1.contains
  L3_1 = _UPVALUE1_
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 == true then
    return
  end
  L2_1 = table
  L2_1 = L2_1.insert
  L3_1 = _UPVALUE1_
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE2_
  L3_1 = L2_1
  L2_1 = L2_1.CheckModuleState
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1447-1449.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ReportPreDownloadEvent]
Recovered.LiteDownloadManager_ReportPreDownloadEvent = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1, A7_1, A8_1, A9_1, A10_1, A11_1, A12_1)
  local L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
  L13_1 = _ENV
  L14_1 = L13_1
  L13_1 = L13_1.ReportPreDownloadEvent
  L15_1 = A1_1
  L16_1 = A2_1
  L17_1 = A3_1
  L18_1 = A4_1
  L19_1 = A5_1
  L20_1 = A6_1
  L21_1 = A7_1
  L22_1 = A8_1
  L23_1 = A9_1
  L24_1 = A10_1
  L25_1 = A11_1
  L26_1 = A12_1
  L13_1(L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1)
end

-- Original source =?, lines 1447-1466.
-- First live path: PRIMARY._G[string:SOL_UInteractorOscilloscopePawnAnimComponent_OnEnterOperate_BS]
Recovered.SOL_UInteractorOscilloscopePawnAnimComponent_OnEnterOperate_BS = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = isvalid
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = MTFlag_PreProc
    return L2_1
  end
  L2_1 = isvalid
  L3_1 = A1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = MTFlag_PreProc
    return L2_1
  end
  L2_1 = isvalid
  L3_1 = A0_1.CachedOperator
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = logerror
    L3_1 = "UInteractorOscilloscopePawnAnimComponent::OnEnterOperate [LuaLog]: CachedOperator Uin="
    L4_1 = A0_1.CachedOperator
    L5_1 = L4_1
    L4_1 = L4_1.GetUin
    L4_1 = L4_1(L5_1)
    L5_1 = " Character Uin="
    L7_1 = A1_1
    L6_1 = A1_1.GetUin
    L6_1 = L6_1(L7_1)
    L3_1 = L3_1 .. L4_1 .. L5_1 .. L6_1
    L2_1(L3_1)
  end
  L2_1 = isvalid
  L3_1 = A0_1.CachedOperator
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = A0_1.bInOperating
    if not L2_1 then
      L2_1 = A0_1.CachedOperator
      if L2_1 ~= A1_1 then
        L2_1 = logerror
        L3_1 = "UInteractorOscilloscopePawnAnimComponent::OnEnterOperate [LuaLog]: pending recover detected, force OnEndAnimFinished for previous operator"
        L2_1(L3_1)
        L2_1 = pcall
        
        function L3_1()
          local L0_2, L1_2
          L0_2 = A0_1
          L1_2 = L0_2
          L0_2 = L0_2.OnEndAnimFinished
          L0_2(L1_2)
        end
        
        L2_1, L3_1 = L2_1(L3_1)
        if not L2_1 then
          L4_1 = logerror
          L5_1 = "UInteractorOscilloscopePawnAnimComponent::OnEnterOperate [LuaLog]: OnEndAnimFinished error: "
          L6_1 = tostring
          L7_1 = L3_1
          L6_1 = L6_1(L7_1)
          L5_1 = L5_1 .. L6_1
          L4_1(L5_1)
        end
      end
    end
  end
  L2_1 = MTFlag_PreProc
  return L2_1
end

-- Original source =?, lines 1451-1453.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ReportPreDownloadEventTGPA]
Recovered.LiteDownloadManager_ReportPreDownloadEventTGPA = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1, A7_1, A8_1, A9_1, A10_1, A11_1, A12_1)
  local L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
  L13_1 = _ENV
  L14_1 = L13_1
  L13_1 = L13_1.ReportPreDownloadEventTGPA
  L15_1 = A1_1
  L16_1 = A2_1
  L17_1 = A3_1
  L18_1 = A4_1
  L19_1 = A5_1
  L20_1 = A6_1
  L21_1 = A7_1
  L22_1 = A8_1
  L23_1 = A9_1
  L24_1 = A10_1
  L25_1 = A11_1
  L26_1 = A12_1
  L13_1(L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1)
end

-- Original source =?, lines 1455-1457.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetPreDownloadState]
Recovered.LiteDownloadManager_GetPreDownloadState = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetPreDownloadState
  return L1_1(L2_1)
end

-- Original source =?, lines 1459-1461.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetPreDownloadStateProgress]
Recovered.LiteDownloadManager_GetPreDownloadStateProgress = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetPreDownloadStateProgress
  return L1_1(L2_1)
end

-- Original source =?, lines 1463-1465.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:RegisterTgpaCallBack]
Recovered.LiteDownloadManager_RegisterTgpaCallBack = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.RegisterTgpaCallBack
  L1_1(L2_1)
end

-- Original source =?, lines 1467-1469.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:UnRegisterTgpaCallBack]
Recovered.LiteDownloadManager_UnRegisterTgpaCallBack = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.UnRegisterTgpaCallBack
  L1_1(L2_1)
end

-- Original source =?, lines 1471-1473.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:LiteGetDataFromTGPA]
Recovered.LiteDownloadManager_LiteGetDataFromTGPA = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = _ENV
  L4_1 = L3_1
  L3_1 = L3_1.LiteGetDataFromTGPA
  L5_1 = A1_1
  L6_1 = A2_1
  return L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 1475-1525.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckAndSetPreDownload]
Recovered.LiteDownloadManager_CheckAndSetPreDownload = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
  L1_1 = {}
  L2_1 = {}
  L3_1 = IsShipping
  L3_1 = L3_1()
  L4_1 = _UPVALUE1_
  L5_1 = L4_1
  L4_1 = L4_1.GetSavedPath
  L6_1 = L3_1
  L7_1 = "Puffer"
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  L5_1 = _UPVALUE2_.ScanPakFilesByPath
  L6_1 = L4_1
  L5_1 = L5_1(L6_1)
  L6_1 = L4_1
  L7_1 = "//puffer_set_file_state.df"
  L6_1 = L6_1 .. L7_1
  if L6_1 ~= nil then
    L7_1 = _UPVALUE3_.io
    L7_1 = L7_1.lines
    L8_1 = L6_1
    L7_1, L8_1, L9_1 = L7_1(L8_1)
    for L10_1 in L7_1, L8_1, L9_1 do
      if L10_1 ~= nil then
        L11_1 = nil
        L12_1 = nil
        L13_1 = "(.-)=(.*)"
        L14_1 = _UPVALUE3_.string
        L14_1 = L14_1.gmatch
        L15_1 = L10_1
        L16_1 = L13_1
        L14_1, L15_1, L16_1 = L14_1(L15_1, L16_1)
        for L17_1, L18_1 in L14_1, L15_1, L16_1 do
          L11_1 = L17_1
          L19_1 = _UPVALUE3_.string
          L19_1 = L19_1.gsub
          L20_1 = L18_1
          L21_1 = "%s+"
          L22_1 = ""
          L19_1 = L19_1(L20_1, L21_1, L22_1)
          L12_1 = L19_1
          break
        end
        L14_1 = 0
        L15_1 = _UPVALUE3_.pairs
        L16_1 = L5_1
        L15_1, L16_1, L17_1 = L15_1(L16_1)
        for L18_1, L19_1 in L15_1, L16_1, L17_1 do
          if L19_1 then
            L20_1 = _UPVALUE3_.string
            L20_1 = L20_1.gsub
            L21_1 = L11_1
            L22_1 = "[%(%)%.%%%+%-%*%?%[%^%$%]]"
            L23_1 = "%%%0"
            L20_1 = L20_1(L21_1, L22_1, L23_1)
            L21_1 = _UPVALUE3_.string
            L21_1 = L21_1.find
            L22_1 = L19_1
            L23_1 = L20_1
            L21_1 = L21_1(L22_1, L23_1)
            if L21_1 ~= nil then
              L21_1 = _UPVALUE2_.GetExtenFileSize
              L22_1 = L19_1
              L21_1 = L21_1(L22_1)
              L14_1 = L21_1
            end
          end
        end
        L15_1 = _UPVALUE3_.tostring
        L16_1 = L14_1
        L15_1 = L15_1(L16_1)
        if L12_1 == L15_1 then
          L16_1 = _UPVALUE3_.table
          L16_1 = L16_1.insert
          L17_1 = L1_1
          L18_1 = L11_1
          L16_1(L17_1, L18_1)
          L16_1 = _UPVALUE3_.table
          L16_1 = L16_1.insert
          L17_1 = L2_1
          L18_1 = L14_1
          L16_1(L17_1, L18_1)
          L16_1 = _UPVALUE4_
          L17_1 = "[LiteDownloadManager] CheckAndSetPreDownload PakName:"
          L18_1 = L11_1
          L19_1 = ", fileSize:"
          L20_1 = L12_1
          L21_1 = ", localSize:"
          L22_1 = L14_1
          L23_1 = " set file is ready"
          L16_1(L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1)
        else
          L16_1 = _UPVALUE4_
          L17_1 = "[LiteDownloadManager] CheckAndSetPreDownload PakName:"
          L18_1 = L11_1
          L19_1 = ", fileSize:"
          L20_1 = L12_1
          L21_1 = ", localSize:"
          L22_1 = L14_1
          L23_1 = " file need download"
          L16_1(L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1)
        end
      end
    end
  else
    L7_1 = _UPVALUE4_
    L8_1 = "[LiteDownloadManager] CheckAndSetPreDownload puffer_set_file_state is not exists, skip"
    L7_1(L8_1)
  end
  L7_1 = _UPVALUE5_
  L8_1 = L7_1
  L7_1 = L7_1.CheckAndSetWholePackageStatesByFileNames
  L9_1 = L1_1
  L7_1(L8_1, L9_1)
end

-- Original source =?, lines 1494-1692.
-- First live path: PRIMARY.debug.registry[number:20160]
Recovered.recovered_function__L1494_1692 = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1)
  local L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1
  L6_1 = _ENV
  L7_1 = "LootingServer:CheckToUnequipAmmoHasEnoughSpace"
  L8_1 = A1_1
  L9_1 = #A2_1
  L10_1 = #A4_1
  L11_1 = A5_1.bAllowToDropAmmo
  L12_1 = A5_1.TargetQuality
  L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  L6_1 = A5_1.bAllowToDropAmmo
  if L6_1 then
    L6_1 = true
    return L6_1
  end
  L6_1 = #A4_1
  if L6_1 == 0 then
    L6_1 = true
    return L6_1
  end
  L6_1 = _UPVALUE1_.Facade
  L6_1 = L6_1.GameFlowManager
  L7_1 = L6_1
  L6_1 = L6_1.GetCharacter
  L6_1 = L6_1(L7_1)
  L7_1 = _UPVALUE1_.isvalid
  L8_1 = L6_1
  L7_1 = L7_1(L8_1)
  if not L7_1 then
    L7_1 = _ENV
    L8_1 = "LootingServer:CheckToUnequipAmmoHasEnoughSpace unable to find InvMgr"
    L7_1(L8_1)
    L7_1 = false
    return L7_1
  end
  L8_1 = A0_1
  L7_1 = A0_1.GetItemDataByGid
  L9_1 = A1_1
  L7_1 = L7_1(L8_1, L9_1)
  if L7_1 then
    L8_1 = L7_1.InSlot
    if L8_1 then
      goto lbl_46
    end
  end
  L8_1 = _ENV
  L9_1 = "LootingServer:CheckToUnequipAmmoHasEnoughSpace unable to find gun item"
  L8_1(L9_1)
  L8_1 = false
  do return L8_1 end
  ::lbl_46::
  L8_1 = L7_1.InSlot
  L8_1 = L8_1.SlotType
  L9_1 = _UPVALUE1_.ESlotType
  L9_1 = L9_1.NearbyPickups
  if L8_1 == L9_1 then
    L8_1 = _ENV
    L9_1 = "LootingServer:CheckToUnequipAmmoHasEnoughSpace gun is pickup"
    L8_1(L9_1)
    L8_1 = true
    return L8_1
  end
  L8_1 = {}

  function L9_1(A0_2)
    local L1_2, L2_2, L3_2
    if not A0_2 then
      return
    end
    L1_2 = _UPVALUE0_[A0_2]
    if not L1_2 then
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.GetItemDataByGid
      L3_2 = A0_2
      L1_2 = L1_2(L2_2, L3_2)
      _UPVALUE0_[A0_2] = L1_2
    end
    L1_2 = _UPVALUE0_[A0_2]
    return L1_2
  end

  L10_1 = A5_1.bEquipFirst
  if L10_1 then
    L10_1 = 1
    L11_1 = #A2_1
    L12_1 = 1
    for L13_1 = L10_1, L11_1, L12_1 do
      L14_1 = L9_1
      L15_1 = A2_1[L13_1]
      L14_1 = L14_1(L15_1)
      if L14_1 then
        L15_1 = L14_1.InSlot
        if L15_1 then
          goto lbl_80
        end
      end
      L15_1 = _ENV
      L16_1 = "LootingServer:CheckToUnequipAmmoHasEnoughSpace unable to find item for ammo to equip, gid="
      L17_1 = A2_1[L13_1]
      L15_1(L16_1, L17_1)
      L15_1 = false
      do return L15_1 end
      ::lbl_80::
      L16_1 = L14_1
      L15_1 = L14_1.IsSearched
      L15_1 = L15_1(L16_1)
      if not L15_1 then
        L15_1 = _ENV
        L16_1 = "LootingServer:CheckToUnequipAmmoHasEnoughSpace ammo to equip is not searched, gid="
        L17_1 = A2_1[L13_1]
        L15_1(L16_1, L17_1)
        L15_1 = false
        return L15_1
      end
    end
  end
  L10_1 = 1
  L11_1 = #A4_1
  L12_1 = 1
  for L13_1 = L10_1, L11_1, L12_1 do
    L14_1 = _UPVALUE2_.GetItemConfigById
    L15_1 = A4_1[L13_1]
    L15_1 = L15_1.ItemId
    L14_1 = L14_1(L15_1)
    if not L14_1 then
      L15_1 = _ENV
      L16_1 = "LootingServer:CheckToUnequipAmmoHasEnoughSpace ammo to unequip is not valid, gid="
      L17_1 = A4_1[L13_1]
      L17_1 = L17_1.Guid
      L18_1 = "itemId="
      L19_1 = A4_1[L13_1]
      L19_1 = L19_1.ItemId
      L15_1(L16_1, L17_1, L18_1, L19_1)
      L15_1 = false
      return L15_1
    end
  end
  L10_1 = {}
  L11_1 = {}
  L12_1 = {}
  L13_1 = {}

  function L14_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L1_2 = _UPVALUE0_[A0_2]
    if L1_2 then
      return
    end
    L1_2 = {}
    _UPVALUE0_[A0_2] = L1_2
    L2_2 = A0_2
    L1_2 = A0_2.GetTotalCapacity
    L1_2 = L1_2(L2_2)
    L3_2 = A0_2
    L2_2 = A0_2.GetUsedCapacity
    L2_2 = L2_2(L3_2)
    L1_2 = L1_2 - L2_2
    _UPVALUE1_[A0_2] = L1_2
    L1_2 = _UPVALUE2_.pairs
    L3_2 = A0_2
    L2_2 = A0_2.GetItems_RefConst
    L2_2, L3_2, L4_2, L5_2, L6_2, L7_2 = L2_2(L3_2)
    L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = _UPVALUE0_[A0_2]
      L7_2 = L5_2.gid
      L6_2[L7_2] = true
      L6_2 = L5_2.gid
      L7_2 = L5_2.id
      _UPVALUE3_[L6_2] = L7_2
      L6_2 = L5_2.gid
      L7_2 = L5_2.num
      _UPVALUE4_[L6_2] = L7_2
      L6_2 = L5_2.gid
      _UPVALUE5_[L6_2] = L5_2
    end
  end

  L15_1 = A5_1.bEquipFirst
  if L15_1 then
    L15_1 = 1
    L16_1 = #A2_1
    L17_1 = 1
    for L18_1 = L15_1, L16_1, L17_1 do
      L19_1 = A2_1[L18_1]
      L20_1 = A3_1[L18_1]
      L21_1 = L9_1
      L22_1 = L19_1
      L21_1 = L21_1(L22_1)
      L22_1 = L14_1
      L23_1 = L21_1.InSlot
      L22_1(L23_1)
      if not (L20_1 <= 0) then
        L22_1 = L13_1[L19_1]
        if not (L20_1 >= L22_1) then
          goto lbl_142
        end
      end
      L22_1 = L21_1.InSlot
      L22_1 = L10_1[L22_1]
      L23_1 = L21_1.gid
      L22_1[L23_1] = nil
      goto lbl_145
      ::lbl_142::
      L22_1 = L13_1[L19_1]
      L22_1 = L22_1 - L20_1
      L13_1[L19_1] = L22_1
      ::lbl_145::
    end
  end
  L15_1 = true
  L16_1 = 1
  L17_1 = #A4_1
  L18_1 = 1
  for L19_1 = L16_1, L17_1, L18_1 do
    L20_1 = A4_1[L19_1]
    L21_1 = L20_1.ItemId
    L22_1 = _UPVALUE2_.GetItemConfigById
    L23_1 = L21_1
    L22_1 = L22_1(L23_1)
    L23_1 = _UPVALUE1_.math
    L23_1 = L23_1.max
    L24_1 = L22_1.MaxStackCount
    L25_1 = 1
    L23_1 = L23_1(L24_1, L25_1)
    L24_1 = {}
    L25_1 = L7_1.InSlot
    L25_1 = L25_1.SlotType
    L26_1 = _UPVALUE1_.ESlotType
    L26_1 = L26_1.NearbyPickups
    if L25_1 ~= L26_1 then
      L25_1 = L7_1.InSlot
      L26_1 = L25_1
      L25_1 = L25_1.IsEquipableSlot
      L25_1 = L25_1(L26_1)
      if not L25_1 then
        L25_1 = _UPVALUE1_.table
        L25_1 = L25_1.insert
        L26_1 = L24_1
        L27_1 = L7_1.InSlot
        L25_1(L26_1, L27_1)
      end
    end
    L25_1 = {}
    L26_1 = _UPVALUE1_.ESlotType
    L26_1 = L26_1.Pocket
    L27_1 = _UPVALUE1_.ESlotType
    L27_1 = L27_1.ChestHangingContainer
    L28_1 = _UPVALUE1_.ESlotType
    L28_1 = L28_1.BagContainer
    L25_1[1] = L26_1
    L25_1[2] = L27_1
    L25_1[3] = L28_1
    L26_1 = L25_1
    L27_1 = L7_1.InSlot
    L28_1 = L27_1
    L27_1 = L27_1.GetSlotGroup
    L27_1 = L27_1(L28_1)
    L28_1 = _UPVALUE1_.ESlotGroup
    L28_1 = L28_1.DeadBody
    if L27_1 == L28_1 then
      L27_1 = _UPVALUE1_.ipairs
      L28_1 = L26_1
      L27_1, L28_1, L29_1 = L27_1(L28_1)
      for L30_1, L31_1 in L27_1, L28_1, L29_1 do
        L32_1 = _UPVALUE1_.Server
        L32_1 = L32_1.InventoryServer
        L33_1 = L32_1
        L32_1 = L32_1.GetSlot
        L34_1 = L31_1
        L35_1 = _UPVALUE1_.ESlotGroup
        L35_1 = L35_1.DeadBody
        L32_1 = L32_1(L33_1, L34_1, L35_1)
        L33_1 = _UPVALUE1_.table
        L33_1 = L33_1.insert
        L34_1 = L24_1
        L35_1 = L32_1
        L33_1(L34_1, L35_1)
      end
    end
    L27_1 = A5_1.bTriggerByRoulette
    L27_1 = not L27_1
    if L27_1 then
      L28_1 = _UPVALUE1_.Server
      L28_1 = L28_1.InventoryServer
      L29_1 = L28_1
      L28_1 = L28_1.GetSlot
      L30_1 = _UPVALUE1_.ESlotType
      L30_1 = L30_1.SafeBoxContainer
      L28_1 = L28_1(L29_1, L30_1)
      L29_1 = _UPVALUE1_.table
      L29_1 = L29_1.insert
      L30_1 = L24_1
      L31_1 = L28_1
      L29_1(L30_1, L31_1)
    end
    L28_1 = A5_1.bTriggerByRoulette
    if not L28_1 then
      L28_1 = _UPVALUE1_.table
      L28_1 = L28_1.contains
      L29_1 = L26_1
      L30_1 = A5_1.SourcePos
      L28_1 = L28_1(L29_1, L30_1)
      if L28_1 then
        L28_1 = _UPVALUE1_.Server
        L28_1 = L28_1.InventoryServer
        L29_1 = L28_1
        L28_1 = L28_1.GetSlot
        L30_1 = A5_1.SourcePos
        L28_1 = L28_1(L29_1, L30_1)
        L29_1 = _UPVALUE1_.table
        L29_1 = L29_1.insert
        L30_1 = L24_1
        L31_1 = L28_1
        L29_1(L30_1, L31_1)
      end
    end
    L28_1 = _UPVALUE1_.ipairs
    L29_1 = L26_1
    L28_1, L29_1, L30_1 = L28_1(L29_1)
    for L31_1, L32_1 in L28_1, L29_1, L30_1 do
      L33_1 = _UPVALUE1_.Server
      L33_1 = L33_1.InventoryServer
      L34_1 = L33_1
      L33_1 = L33_1.GetSlot
      L35_1 = L32_1
      L33_1 = L33_1(L34_1, L35_1)
      L34_1 = _UPVALUE1_.table
      L34_1 = L34_1.insert
      L35_1 = L24_1
      L36_1 = L33_1
      L34_1(L35_1, L36_1)
    end
    L29_1 = A0_1
    L28_1 = A0_1.GetCurrentInteractorType
    L28_1 = L28_1(L29_1)
    L29_1 = _UPVALUE1_.EGamePickupType
    L29_1 = L29_1.NearbyDeadBody
    if L28_1 == L29_1 then
      L29_1 = _UPVALUE1_.ipairs
      L30_1 = L26_1
      L29_1, L30_1, L31_1 = L29_1(L30_1)
      for L32_1, L33_1 in L29_1, L30_1, L31_1 do
        L34_1 = _UPVALUE1_.Server
        L34_1 = L34_1.InventoryServer
        L35_1 = L34_1
        L34_1 = L34_1.GetSlot
        L36_1 = L33_1
        L37_1 = _UPVALUE1_.ESlotGroup
        L37_1 = L37_1.DeadBody
        L34_1 = L34_1(L35_1, L36_1, L37_1)
        L35_1 = _UPVALUE1_.table
        L35_1 = L35_1.insert
        L36_1 = L24_1
        L37_1 = L34_1
        L35_1(L36_1, L37_1)
      end
    else
      L29_1 = _UPVALUE1_.EGamePickupType
      L29_1 = L29_1.SceneBox
      if L28_1 == L29_1 then
        L29_1 = _UPVALUE1_.Server
        L29_1 = L29_1.InventoryServer
        L30_1 = L29_1
        L29_1 = L29_1.GetSlot
        L31_1 = _UPVALUE1_.ESlotType
        L31_1 = L31_1.NearbyContainer
        L32_1 = _UPVALUE1_.ESlotGroup
        L32_1 = L32_1.Nearby
        L29_1 = L29_1(L30_1, L31_1, L32_1)
        L30_1 = _UPVALUE1_.table
        L30_1 = L30_1.insert
        L31_1 = L24_1
        L32_1 = L29_1
        L30_1(L31_1, L32_1)
      else
        L29_1 = _UPVALUE1_.EGamePickupType
        L29_1 = L29_1.DropContainer
        if L28_1 == L29_1 then
          L30_1 = A0_1
          L29_1 = A0_1.GetCurrentInteractingBox
          L29_1 = L29_1(L30_1)
          L30_1 = _UPVALUE1_.ipairs
          L31_1 = L29_1.LootBoxRepData
          L31_1 = L31_1.SpaceRepData
          L30_1, L31_1, L32_1 = L30_1(L31_1)
          for L33_1, L34_1 in L30_1, L31_1, L32_1 do
            L35_1 = _UPVALUE1_.Server
            L35_1 = L35_1.InventoryServer
            L36_1 = L35_1
            L35_1 = L35_1.GetSlot
            L37_1 = L34_1.SpaceType
            L38_1 = _UPVALUE1_.ESlotGroup
            L38_1 = L38_1.Nearby
            L35_1 = L35_1(L36_1, L37_1, L38_1)
            L37_1 = L35_1
            L36_1 = L35_1.IsEquipableSlot
            L36_1 = L36_1(L37_1)
            if not L36_1 then
              L36_1 = _UPVALUE1_.table
              L36_1 = L36_1.insert
              L37_1 = L24_1
              L38_1 = L35_1
              L36_1(L37_1, L38_1)
            end
          end
        end
      end
    end
    L29_1 = _UPVALUE1_.table
    L29_1 = L29_1.unique
    L30_1 = L24_1
    L31_1 = true
    L29_1 = L29_1(L30_1, L31_1)
    L24_1 = L29_1
    L29_1 = 1
    L30_1 = L20_1.Num
    L31_1 = _UPVALUE1_.ipairs
    L32_1 = L24_1
    L31_1, L32_1, L33_1 = L31_1(L32_1)
    for L34_1, L35_1 in L31_1, L32_1, L33_1 do
      L36_1 = L14_1
      L37_1 = L35_1
      L36_1(L37_1)
      while 0 < L30_1 do
        L36_1 = 0
        L37_1 = 0
        L38_1 = _UPVALUE1_.pairs
        L39_1 = L10_1[L35_1]
        L38_1, L39_1, L40_1 = L38_1(L39_1)
        for L41_1, L42_1 in L38_1, L39_1, L40_1 do
          L43_1 = L12_1[L41_1]
          if L43_1 == L21_1 then
            L43_1 = L13_1[L41_1]
            if L23_1 > L43_1 then
              L43_1 = L13_1[L41_1]
              if not (L37_1 < L43_1) then
                L43_1 = L13_1[L41_1]
                if L43_1 ~= L37_1 then
                  goto lbl_425
                end
                L43_1 = _UPVALUE1_.GreaterThanBetweenUInt64s
                L44_1 = L41_1
                L45_1 = L36_1
                L43_1 = L43_1(L44_1, L45_1)
                if not L43_1 then
                  goto lbl_425
                end
              end
              L43_1 = 0
              L44_1 = A0_1.CombineItemCheckParam
              L45_1 = L20_1.ItemId
              L44_1.ItemId = L45_1
              L44_1 = A0_1.CombineItemCheckParam
              L44_1.bIsSearched = true
              L44_1 = A0_1.CombineItemCheckParam
              L44_1.bIsRawBinded = false
              L44_1 = A0_1.CombineItemCheckParam
              L45_1 = L20_1.BindPlayerId
              L44_1.BindPlayerId = L45_1
              L44_1 = A0_1.CombineItemCheckParam
              L45_1 = L20_1.ContainPlayerIds
              L44_1.ContainPlayerIds = L45_1
              L44_1 = L8_1[L41_1]
              if L44_1 then
                L44_1 = _UPVALUE3_.CheckTwoItemsCanCombine_Lua
                L45_1 = L6_1
                L46_1 = A0_1.CombineItemCheckParam
                L47_1 = L8_1[L41_1]
                L48_1 = L47_1
                L47_1 = L47_1.GetRawCppInfo
                L47_1 = L47_1(L48_1)
                L48_1 = L13_1[L41_1]
                L49_1 = L43_1
                L44_1 = L44_1(L45_1, L46_1, L47_1, L48_1, L49_1)
                if L44_1 then
                  L36_1 = L41_1
                  L37_1 = L13_1[L41_1]
                end
              end
              L44_1 = L8_1[L41_1]
              if not L44_1 then
                L44_1 = _ENV
                L45_1 = "LootingServer:CheckToUnequipAmmoHasEnoughSpace item in slot but not found in itemGid2Item, gid="
                L46_1 = L41_1
                L44_1(L45_1, L46_1)
              end
            end
          end
          ::lbl_425::
        end
        if L36_1 == 0 then
          break
        end
        L38_1 = _UPVALUE1_.math
        L38_1 = L38_1.min
        L39_1 = L23_1 - L37_1
        L40_1 = L30_1
        L38_1 = L38_1(L39_1, L40_1)
        if L38_1 <= 0 then
          L39_1 = _ENV
          L40_1 = "LootingServer:CheckToUnequipAmmoHasEnoughSpace combineNum <= 0, combineNum="
          L41_1 = L38_1
          L42_1 = "gid="
          L43_1 = A4_1[L19_1]
          L43_1 = L43_1.Guid
          L39_1(L40_1, L41_1, L42_1, L43_1)
          break
        end
        L39_1 = L13_1[L36_1]
        L39_1 = L39_1 + L38_1
        L13_1[L36_1] = L39_1
        L30_1 = L30_1 - L38_1
      end
      while 0 < L30_1 do
        L36_1 = L11_1[L35_1]
        if not (0 < L36_1) then
          break
        end
        L36_1 = _UPVALUE1_.math
        L36_1 = L36_1.min
        L37_1 = L23_1
        L38_1 = L30_1
        L36_1 = L36_1(L37_1, L38_1)
        if L36_1 <= 0 then
          L37_1 = _ENV
          L38_1 = "LootingServer:CheckToUnequipAmmoHasEnoughSpace newItemNum <= 0, newItemNum="
          L39_1 = L36_1
          L40_1 = "gid="
          L41_1 = A4_1[L19_1]
          L41_1 = L41_1.Guid
          L37_1(L38_1, L39_1, L40_1, L41_1)
          break
        end
        L37_1 = L29_1
        L29_1 = L29_1 + 1
        L38_1 = L10_1[L35_1]
        L38_1[L37_1] = true
        L38_1 = L11_1[L35_1]
        L38_1 = L38_1 - 1
        L11_1[L35_1] = L38_1
        L12_1[L37_1] = L21_1
        L13_1[L37_1] = L36_1
        L30_1 = L30_1 - L36_1
      end
      if L30_1 <= 0 then
        break
      end
    end
    if 0 < L30_1 then
      L31_1 = _UPVALUE4_
      L32_1 = "LootingServer:CheckToUnequipAmmoHasEnoughSpace ammoItemNum > 0, ammoItemNum="
      L33_1 = L30_1
      L34_1 = "gid="
      L35_1 = A4_1[L19_1]
      L35_1 = L35_1.Guid
      L31_1(L32_1, L33_1, L34_1, L35_1)
      L15_1 = false
      break
    end
  end
  return L15_1
end

-- Original source =?, lines 1500-1694.
-- First live path: PRIMARY._G[string:SOL_UCharacterFalloutComponent_BeginPlay_ES]
Recovered.SOL_UCharacterFalloutComponent_BeginPlay_ES = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = tostring
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_[L1_1]
  if L2_1 then
    L2_1 = MTFlag_PreProc
    return L2_1
  end
  L2_1 = _UPVALUE2_.GetMapID
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  if L2_1 ~= 8901 then
    L3_1 = MTFlag_PreProc
    return L3_1
  end
  L3_1 = logerror
  L4_1 = string
  L4_1 = L4_1.format
  L5_1 = "[HotFix] UCharacterFalloutComponent::BeginPlay_ES enter, MapID=%d, Self=%s"
  L6_1 = L2_1
  L7_1 = tostring
  L8_1 = A0_1
  L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L7_1(L8_1)
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
  L3_1 = pcall

  function L4_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
    L0_2 = A0_1.FalloutMaxValueMap
    if L0_2 == nil then
      return
    end
    L1_2 = 0
    L2_2 = 3
    L3_2 = 1
    for L4_2 = L1_2, L2_2, L3_2 do
      L6_2 = L0_2
      L5_2 = L0_2.Get
      L7_2 = L4_2
      L5_2, L6_2 = L5_2(L6_2, L7_2)
      if L6_2 and L5_2 ~= nil then
        L8_2 = L0_2
        L7_2 = L0_2.Add
        L9_2 = L4_2
        L10_2 = L5_2 * 2.0
        L7_2(L8_2, L9_2, L10_2)
        L7_2 = logerror
        L8_2 = string
        L8_2 = L8_2.format
        L9_2 = "[HotFix] FalloutMaxValueMap[%d] %.2f -> %.2f"
        L10_2 = L4_2
        L11_2 = L5_2
        L12_2 = L5_2 * 2.0
        L8_2, L9_2, L10_2, L11_2, L12_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
        L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
      end
    end
  end

  L3_1, L4_1 = L3_1(L4_1)
  if not L3_1 then
    L5_1 = logerror
    L6_1 = "[HotFix] UCharacterFalloutComponent::BeginPlay_ES FalloutMaxValueMap doubling failed: "
    L7_1 = tostring
    L8_1 = L4_1
    L7_1 = L7_1(L8_1)
    L6_1 = L6_1 .. L7_1
    L5_1(L6_1)
  end
  L5_1 = pcall

  function L6_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
    L0_2 = A0_1.FalloutLevelConfigMap
    if L0_2 == nil then
      return
    end
    L1_2 = 0
    L2_2 = 3
    L3_2 = 1
    for L4_2 = L1_2, L2_2, L3_2 do
      L6_2 = L0_2
      L5_2 = L0_2.Get
      L7_2 = L4_2
      L5_2, L6_2 = L5_2(L6_2, L7_2)
      if L6_2 and L5_2 ~= nil then
        L7_2 = L5_2.FalloutLowerlimits
        if L7_2 ~= nil then
          L8_2 = {}
          L9_2 = {}
          L10_2 = 0
          L11_2 = 31
          L12_2 = 1
          for L13_2 = L10_2, L11_2, L12_2 do
            L14_2 = nil
            L15_2 = pcall
            
            function L16_2()
              local L0_3, L1_3, L2_3
              L0_3 = _UPVALUE1_
              L1_3 = L0_3
              L0_3 = L0_3.Get
              L2_3 = _UPVALUE2_
              L0_3 = L0_3(L1_3, L2_3)
              _UPVALUE0_ = L0_3
            end
            
            L15_2 = L15_2(L16_2)
            if not L15_2 or L14_2 == nil then
              break
            end
            L16_2 = L14_2 or L16_2
            if L13_2 ~= 0 or not L14_2 then
              L16_2 = L14_2 * 2.0
            end
            L17_2 = L13_2 + 1
            L8_2[L17_2] = L16_2
            L17_2 = #L9_2
            L17_2 = L17_2 + 1
            L18_2 = string
            L18_2 = L18_2.format
            L19_2 = "[%d]%.2f->%.2f"
            L20_2 = L13_2
            L21_2 = L14_2
            L22_2 = L16_2
            L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
            L9_2[L17_2] = L18_2
          end
          L10_2 = #L8_2
          if 0 < L10_2 then
            L10_2 = pcall
            
            function L11_2()
              local L0_3, L1_3
              L0_3 = _UPVALUE1_
              _UPVALUE0_.FalloutLowerlimits = L0_3
            end
            
            L10_2, L11_2 = L10_2(L11_2)
            if L10_2 then
              L12_2 = logerror
              L13_2 = string
              L13_2 = L13_2.format
              L14_2 = "[HotFix] FalloutLevelConfigMap[%d].FalloutLowerlimits assign-table OK: %s"
              L15_2 = L4_2
              L16_2 = table
              L16_2 = L16_2.concat
              L17_2 = L9_2
              L18_2 = ","
              L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L16_2(L17_2, L18_2)
              L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
              L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
            else
              L12_2 = logerror
              L13_2 = string
              L13_2 = L13_2.format
              L14_2 = "[HotFix] FalloutLevelConfigMap[%d].FalloutLowerlimits assign-table FAILED: %s"
              L15_2 = L4_2
              L16_2 = tostring
              L17_2 = L11_2
              L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L16_2(L17_2)
              L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
              L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
            end
          end
        end
        L8_2 = pcall
        
        function L9_2()
          local L0_3, L1_3, L2_3, L3_3
          L0_3 = L0_2
          L1_3 = L0_3
          L0_3 = L0_3.Add
          L2_3 = _UPVALUE1_
          L3_3 = _UPVALUE2_
          L0_3(L1_3, L2_3, L3_3)
        end
        
        L8_2(L9_2)
      end
    end
  end

  L5_1, L6_1 = L5_1(L6_1)
  if not L5_1 then
    L7_1 = logerror
    L8_1 = "[HotFix] UCharacterFalloutComponent::BeginPlay_ES FalloutLevelConfigMap doubling failed: "
    L9_1 = tostring
    L10_1 = L6_1
    L9_1 = L9_1(L10_1)
    L8_1 = L8_1 .. L9_1
    L7_1(L8_1)
  end
  L7_1 = pcall

  function L8_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.GetOwner
    L0_2 = L0_2(L1_2)
    L1_2 = isvalid
    L2_2 = L0_2
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L1_2 = logerror
      L2_2 = "[HotFix] UCharacterFalloutComponent::BeginPlay_ES MaxFalloutValue: GetOwner invalid"
      L1_2(L2_2)
      return
    end
    L2_2 = L0_2
    L1_2 = L0_2.GetHealthComp
    L1_2 = L1_2(L2_2)
    L2_2 = isvalid
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = logerror
      L3_2 = "[HotFix] UCharacterFalloutComponent::BeginPlay_ES MaxFalloutValue: GetHealthComp invalid"
      L2_2(L3_2)
      return
    end
    L3_2 = L1_2
    L2_2 = L1_2.GetMaxFalloutValue
    L2_2 = L2_2(L3_2)
    if L2_2 == nil or L2_2 <= 0.0 then
      L3_2 = logerror
      L4_2 = string
      L4_2 = L4_2.format
      L5_2 = "[HotFix] MaxFalloutValue invalid before set: %s, skip."
      L6_2 = tostring
      L7_2 = L2_2
      L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
      L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
      L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
      return
    end
    L3_2 = L2_2 * 2.0
    L5_2 = L1_2
    L4_2 = L1_2.SetMaxFalloutValue
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L5_2 = L1_2
    L4_2 = L1_2.GetMaxFalloutValue
    L4_2 = L4_2(L5_2)
    L5_2 = logerror
    L6_2 = string
    L6_2 = L6_2.format
    L7_2 = "[HotFix] UCharacterFalloutComponent::BeginPlay_ES MaxFalloutValue: before=%.2f -> set=%.2f -> readback=%.2f (NOTE: replicated attribute, may be overwritten by server OnRep)"
    L8_2 = L2_2
    L9_2 = L3_2
    L10_2 = L4_2 or L10_2
    if not L4_2 then
      L10_2 = -1
    end
    L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  end

  L7_1, L8_1 = L7_1(L8_1)
  if not L7_1 then
    L9_1 = logerror
    L10_1 = "[HotFix] UCharacterFalloutComponent::BeginPlay_ES MaxFalloutValue doubling failed: "
    L11_1 = tostring
    L12_1 = L8_1
    L11_1 = L11_1(L12_1)
    L10_1 = L10_1 .. L11_1
    L9_1(L10_1)
  end
  L9_1 = pcall

  function L10_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L0_2 = A0_1.FalloutThresholdForVO
    if L0_2 == nil or L0_2 <= 0.0 then
      L1_2 = logerror
      L2_2 = string
      L2_2 = L2_2.format
      L3_2 = "[HotFix] FalloutThresholdForVO invalid before set: %s, skip."
      L4_2 = tostring
      L5_2 = L0_2
      L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
      L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
      L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
      return
    end
    L1_2 = L0_2 * 2.0
    A0_1.FalloutThresholdForVO = L1_2
    L2_2 = A0_1.FalloutThresholdForVO
    L3_2 = logerror
    L4_2 = string
    L4_2 = L4_2.format
    L5_2 = "[HotFix] UCharacterFalloutComponent::BeginPlay_ES FalloutThresholdForVO: before=%.2f -> set=%.2f -> readback=%.2f"
    L6_2 = L0_2
    L7_2 = L1_2
    L8_2 = L2_2 or L8_2
    if not L2_2 then
      L8_2 = -1
    end
    L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  end

  L9_1, L10_1 = L9_1(L10_1)
  if not L9_1 then
    L11_1 = logerror
    L12_1 = "[HotFix] UCharacterFalloutComponent::BeginPlay_ES FalloutThresholdForVO doubling failed: "
    L13_1 = tostring
    L14_1 = L10_1
    L13_1 = L13_1(L14_1)
    L12_1 = L12_1 .. L13_1
    L11_1(L12_1)
  end
  _UPVALUE1_[L1_1] = true
  L11_1 = logerror
  L12_1 = string
  L12_1 = L12_1.format
  L13_1 = "[HotFix] UCharacterFalloutComponent::BeginPlay_ES MapID=%d done (per-instance once), Self=%s"
  L14_1 = L2_1
  L15_1 = tostring
  L16_1 = A0_1
  L15_1, L16_1 = L15_1(L16_1)
  L12_1, L13_1, L14_1, L15_1, L16_1 = L12_1(L13_1, L14_1, L15_1, L16_1)
  L11_1(L12_1, L13_1, L14_1, L15_1, L16_1)
  L11_1 = MTFlag_PreProc
  return L11_1
end

-- Original source =?, lines 1535-1537.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:IsSupportLitePackage]
Recovered.LiteDownloadManager_IsSupportLitePackage = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.IsSupportLitePackage
  return L1_1(L2_1)
end

-- Original source =?, lines 1539-1541.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:IsSimulateLitePack]
Recovered.LiteDownloadManager_IsSimulateLitePack = function(A0_1)
  local L1_1
  L1_1 = _WITH_EDITOR
  L1_1 = L1_1 == 1 and L1_1
  return L1_1
end

-- Original source =?, lines 1543-1545.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetSimulateVersion]
Recovered.LiteDownloadManager_SetSimulateVersion = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.SetSimulateVersion
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1548-1550.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetDeviceFreeSpace]
Recovered.LiteDownloadManager_GetDeviceFreeSpace = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetDeviceFreeSpace
  return L1_1(L2_1)
end

-- Original source =?, lines 1553-1555.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetNetworkState]
Recovered.LiteDownloadManager_GetNetworkState = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetNetworkState
  return L1_1(L2_1)
end

-- Original source =?, lines 1558-1560.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:IsTickFromBGD]
Recovered.LiteDownloadManager_IsTickFromBGD = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.IsTickFromBGD
  return L1_1(L2_1)
end

-- Original source =?, lines 1563-1565.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetPufferInitErrorCode]
Recovered.LiteDownloadManager_GetPufferInitErrorCode = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetPufferInitErrorCode
  return L1_1(L2_1)
end

-- Original source =?, lines 1567-1569.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GMSwicthEditorLitePackage]
Recovered.LiteDownloadManager_GMSwicthEditorLitePackage = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.GMSwicthEditorLitePackage
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1571-1573.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GMEnableEditorDownload]
Recovered.LiteDownloadManager_GMEnableEditorDownload = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.GMEnableEditorDownload
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1575-1577.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CreateMgrTimer]
Recovered.LiteDownloadManager_CreateMgrTimer = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.CreateMgrTimer
  L1_1(L2_1)
end

-- Original source =?, lines 1579-1581.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ClearMgrTimer]
Recovered.LiteDownloadManager_ClearMgrTimer = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.ClearMgrTimer
  L1_1(L2_1)
end

-- Original source =?, lines 1583-1585.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:IsPufferInitSucceed]
Recovered.LiteDownloadManager_IsPufferInitSucceed = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.IsPufferInitSucceed
  return L1_1(L2_1)
end

-- Original source =?, lines 1587-1589.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:InitPufferDownloader]
Recovered.LiteDownloadManager_InitPufferDownloader = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.InitPufferDownloader
  L1_1(L2_1)
end

-- Original source =?, lines 1591-1594.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ReleasePufferDownloader]
Recovered.LiteDownloadManager_ReleasePufferDownloader = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.ReleasePufferDownloader
  L1_1(L2_1)
  A0_1.NeedCachDownlaodQuest = nil
end

-- Original source =?, lines 1624-1654.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:DeleteFileByPakName]
Recovered.LiteDownloadManager_DeleteFileByPakName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = true
  L3_1 = ipairs
  L4_1 = _UPVALUE1_
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = string
    L8_1 = L8_1.find
    L9_1 = L7_1
    L10_1 = A1_1
    L8_1 = L8_1(L9_1, L10_1)
    if L8_1 ~= nil then
      L2_1 = false
    end
  end
  if L2_1 == false then
    L4_1 = A0_1
    L3_1 = A0_1.ReportPakDeleteToCrashSight
    L5_1 = A1_1
    L6_1 = "PakMounted"
    L3_1(L4_1, L5_1, L6_1)
    L3_1 = false
    return L3_1
  end
  L3_1 = A0_1.pufferPath
  if L3_1 == nil then
    L3_1 = _UPVALUE2_.IsShipping
    L3_1 = L3_1()
    L4_1 = _UPVALUE3_
    L5_1 = L4_1
    L4_1 = L4_1.GetSavedPath
    L6_1 = L3_1
    L7_1 = "Puffer"
    L4_1 = L4_1(L5_1, L6_1, L7_1)
    A0_1.pufferPath = L4_1
  end
  L3_1 = A0_1.pufferPath
  L4_1 = "/"
  L5_1 = A1_1
  L3_1 = L3_1 .. L4_1 .. L5_1
  L4_1 = _UPVALUE4_.UnMountPak
  L5_1 = L3_1
  L4_1(L5_1)
  L4_1 = _UPVALUE5_
  L5_1 = L4_1
  L4_1 = L4_1.DeleteFileByPakName
  L6_1 = A1_1
  return L4_1(L5_1, L6_1)
end

-- Original source =?, lines 1656-1676.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:IsAllQuestDownloaded]
Recovered.LiteDownloadManager_IsAllQuestDownloaded = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = A0_1
  L1_1 = A0_1.ISQuestsHasBeenChecked
  L1_1 = L1_1(L2_1)
  if L1_1 == false then
    L1_1 = false
    return L1_1
  end
  L1_1 = {}
  L2_1 = pairs
  L3_1 = A0_1.SortedDownloadTable
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L8_1 = A0_1
    L7_1 = A0_1.IsModuleShow
    L9_1 = L6_1.ModuleKey
    L7_1 = L7_1(L8_1, L9_1)
    if L7_1 then
      L8_1 = table
      L8_1 = L8_1.insert
      L9_1 = L1_1
      L10_1 = L6_1.ModuleKey
      L8_1(L9_1, L10_1)
    end
  end
  L2_1 = pairs
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L8_1 = A0_1
    L7_1 = A0_1.IsDownloadedByModuleName
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    if L7_1 == false then
      L7_1 = false
      return L7_1
    end
  end
  L2_1 = true
  return L2_1
end

-- Original source =?, lines 1678-1686.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:IsMapResoureReady]
Recovered.LiteDownloadManager_IsMapResoureReady = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = pairs
  L3_1 = _UPVALUE1_
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    if L5_1 == A1_1 then
    end
  end
  L2_1 = true
  return L2_1
end

-- Original source =?, lines 1688-1702.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetDownloadConfigByModuleName]
Recovered.LiteDownloadManager_GetDownloadConfigByModuleName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = string
  L2_1 = L2_1.find
  L3_1 = A1_1
  L4_1 = "HDRuntime"
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 ~= nil then
    L3_1 = _UPVALUE1_
    L4_1 = "[LiteDownloadManager] GetDownloadConfigByModuleName:"
    L5_1 = A1_1
    L4_1 = L4_1 .. L5_1
    L3_1(L4_1)
    L4_1 = A0_1
    L3_1 = A0_1.GetLowModuleName
    L5_1 = A1_1
    L3_1 = L3_1(L4_1, L5_1)
    A1_1 = L3_1
  end
  L3_1 = pairs
  L4_1 = A0_1.SortedDownloadTable
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.ModuleKey
    if L8_1 == A1_1 then
      return L7_1
    end
  end
  L3_1 = nil
  return L3_1
end

-- Original source =?, lines 1704-1725.
-- First live path: PRIMARY.debug.registry[number:1143]
Recovered.recovered_function__L1704_1725 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = _ENV
  L3_1 = "LootingServer:_OnNotifyItemSourceInvalid"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1.GetItemDataByGid
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L3_1 = L2_1.InSlot
    if L3_1 then
      goto lbl_15
    end
  end
  L3_1 = false
  do return L3_1 end
  ::lbl_15::
  L3_1 = L2_1.InSlot
  L5_1 = L3_1
  L4_1 = L3_1.GetItemLocation
  L6_1 = L2_1
  L4_1 = L4_1(L5_1, L6_1)
  L6_1 = L3_1
  L5_1 = L3_1.RemoveItem
  L7_1 = L2_1
  L5_1(L6_1, L7_1)
  L5_1 = {}
  L5_1.item = L2_1
  L5_1.OldLoc = L4_1
  L5_1.NewLoc = nil
  L5_1.bInternal = false
  L6_1 = _UPVALUE1_.PropChangeType
  L6_1 = L6_1.Del
  L5_1.Reason = L6_1
  L7_1 = A0_1
  L6_1 = A0_1.AddPendingItemMoveEvent
  L8_1 = L5_1
  L6_1(L7_1, L8_1)
end

-- Original source =?, lines 1704-1803.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetDownloadedQuestIDs]
Recovered.LiteDownloadManager_GetDownloadedQuestIDs = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
  L2_1 = A0_1
  L1_1 = A0_1.IsSupportLitePackage
  L1_1 = L1_1(L2_1)
  L2_1 = false
  L3_1 = DFHD_LUA
  if L3_1 ~= 1 then
    L4_1 = A0_1
    L3_1 = A0_1.IsMobileFullPackage
    L3_1 = L3_1(L4_1)
    if L3_1 ~= true then
      goto lbl_16
    end
  end
  L4_1 = A0_1
  L3_1 = A0_1.IsSimulateLitePack
  L3_1 = L3_1(L4_1)
  if L3_1 == false then
    L2_1 = true
  end
  ::lbl_16::
  L3_1 = IsInEditor
  L3_1 = L3_1()
  if L3_1 then
    L2_1 = true
  end
  L3_1 = {}
  L5_1 = A0_1
  L4_1 = A0_1.GetNeedFixPaks
  L4_1 = L4_1(L5_1)
  if L4_1 ~= nil then
    L5_1 = {}
    A0_1.dictNeedFixPakName = L5_1
    L5_1 = pairs
    L6_1 = L4_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L11_1 = L9_1
      L10_1 = L9_1.match
      L12_1 = "([^/\\]+)$"
      L10_1 = L10_1(L11_1, L12_1)
      L11_1 = A0_1.dictNeedFixPakName
      L11_1[L10_1] = true
    end
  end
  L5_1 = {}
  L6_1 = ipairs
  L7_1 = _UPVALUE1_
  L6_1, L7_1, L8_1 = L6_1(L7_1)
  for L9_1, L10_1 in L6_1, L7_1, L8_1 do
    L11_1 = string
    L11_1 = L11_1.match
    L12_1 = L10_1
    L13_1 = "([^/]+)$"
    L11_1 = L11_1(L12_1, L13_1)
    L5_1[L11_1] = true
  end
  L6_1 = {}
  L7_1 = ipairs
  L8_1 = _UPVALUE2_
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    L12_1 = string
    L12_1 = L12_1.match
    L13_1 = L11_1
    L14_1 = "([^/]+)$"
    L12_1 = L12_1(L13_1, L14_1)
    L6_1[L12_1] = true
    L13_1 = _UPVALUE3_
    L14_1 = "[LiteDownloadManager] GetDownloadedQuestIDs pak mount failed:"
    L15_1 = L12_1
    L14_1 = L14_1 .. L15_1
    L13_1(L14_1)
  end
  A0_1.cantReportOfNeedFixOrMount = false
  L7_1 = pairs
  L8_1 = _UPVALUE4_
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    if L1_1 ~= false and L2_1 ~= true then
      L13_1 = A0_1
      L12_1 = A0_1.IsDownloadedByQuestID
      L14_1 = L10_1
      L12_1 = L12_1(L13_1, L14_1)
      if not L12_1 then
        goto lbl_189
      end
    end
    L13_1 = A0_1
    L12_1 = A0_1.GetPakNamesByModuleName
    L14_1 = L11_1
    L15_1 = true
    L12_1 = L12_1(L13_1, L14_1, L15_1)
    L13_1 = true
    L14_1 = pairs
    L15_1 = L12_1
    L14_1, L15_1, L16_1 = L14_1(L15_1)
    for L17_1, L18_1 in L14_1, L15_1, L16_1 do
      L19_1 = string
      L19_1 = L19_1.find
      L20_1 = L18_1
      L21_1 = "%.pak$"
      L19_1 = L19_1(L20_1, L21_1)
      if L19_1 then
        L19_1 = A0_1.dictNeedFixPakName
        if L19_1 ~= nil then
          L19_1 = A0_1.dictNeedFixPakName
          L19_1 = L19_1[L18_1]
          if L19_1 == true then
            L13_1 = false
            A0_1.cantReportOfNeedFixOrMount = true
            L20_1 = A0_1
            L19_1 = A0_1.SetLaunchFixPak
            L19_1(L20_1)
            L19_1 = _UPVALUE3_
            L20_1 = "[LiteDownloadManager] GetDownloadedQuestIDs pak need fix, pakName:"
            L21_1 = L18_1
            L20_1 = L20_1 .. L21_1
            L19_1(L20_1)
            L19_1 = A0_1.blackQuestIDS
            if L19_1 == nil then
              L19_1 = {}
              A0_1.blackQuestIDS = L19_1
            end
            L19_1 = table
            L19_1 = L19_1.insert
            L20_1 = A0_1.blackQuestIDS
            L21_1 = L10_1
            L19_1(L20_1, L21_1)
          end
        end
        if L5_1 ~= nil then
          L19_1 = true
          L20_1 = IsMobile
          L20_1 = L20_1()
          if L20_1 then
            L20_1 = _UPVALUE5_
            if L20_1 then
              L21_1 = L18_1
              L20_1 = L18_1.match
              L22_1 = "pakchunk(%d+)"
              L20_1 = L20_1(L21_1, L22_1)
              L21_1 = table
              L21_1 = L21_1.contains
              L22_1 = _UPVALUE6_
              L23_1 = L20_1
              L21_1 = L21_1(L22_1, L23_1)
              if L21_1 == true then
                L21_1 = L6_1[L18_1]
                if L21_1 ~= true then
                  L19_1 = false
                  L21_1 = _UPVALUE3_
                  L22_1 = "[LiteDownloadManager] ENABLE_MAP_LAZY_MOUNT GetDownloadedQuestIDs ignore check mount:"
                  L23_1 = L18_1
                  L22_1 = L22_1 .. L23_1
                  L21_1(L22_1)
                end
              end
            end
          end
          L20_1 = L6_1[L18_1]
          if L20_1 == true then
            L20_1 = A0_1.blackQuestIDS
            if L20_1 == nil then
              L20_1 = {}
              A0_1.blackQuestIDS = L20_1
            end
            L20_1 = table
            L20_1 = L20_1.insert
            L21_1 = A0_1.blackQuestIDS
            L22_1 = L10_1
            L20_1(L21_1, L22_1)
          end
          if L19_1 == true then
            L20_1 = L5_1[L18_1]
            if L20_1 ~= true then
              L13_1 = false
              A0_1.cantReportOfNeedFixOrMount = true
              L20_1 = _UPVALUE3_
              L21_1 = "[LiteDownloadManager] GetDownloadedQuestIDs nowMountedPaks[pakName] ~= true, pakName:"
              L22_1 = L18_1
              L21_1 = L21_1 .. L22_1
              L20_1(L21_1)
            end
          end
        end
      end
    end
    if L13_1 then
      L14_1 = table
      L14_1 = L14_1.insert
      L15_1 = L3_1
      L16_1 = L10_1
      L14_1(L15_1, L16_1)
    end
    ::lbl_189::
  end
  return L3_1
end

-- Original source =?, lines 1736-1780.
-- First live path: PRIMARY._G[string:DFGameLoading_USeamlessFlow_WaitAllPlayerReady_Run_ES]
Recovered.DFGameLoading_USeamlessFlow_WaitAllPlayerReady_Run_ES = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = logerror
    L2_1 = "[HotFix] WaitAllPlayerReady::Run_ES: SelfPtr invalid, skip"
    L1_1(L2_1)
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = GetWorld
  L1_1 = L1_1()
  L2_1 = isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = logerror
    L3_1 = "[HotFix] WaitAllPlayerReady::Run_ES: World invalid, skip"
    L2_1(L3_1)
    L2_1 = MTFlag_PreProc
    return L2_1
  end
  L2_1 = _UPVALUE1_.GetGameState
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L3_1 = isvalid
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = logerror
    L4_1 = "[HotFix] WaitAllPlayerReady::Run_ES: GameState invalid, skip"
    L3_1(L4_1)
    L3_1 = MTFlag_PreProc
    return L3_1
  end
  L3_1 = false
  L4_1 = pcall

  function L5_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_
    L1_2 = L0_2
    L0_2 = L0_2.GetPlayerCanAbseil
    return L0_2(L1_2)
  end

  L4_1, L5_1 = L4_1(L5_1)
  if not L4_1 then
    L6_1 = logerror
    L7_1 = "[HotFix] WaitAllPlayerReady::Run_ES: GetPlayerCanAbseil call failed: "
    L8_1 = tostring
    L9_1 = L5_1
    L8_1 = L8_1(L9_1)
    L7_1 = L7_1 .. L8_1
    L6_1(L7_1)
    L6_1 = MTFlag_PreProc
    return L6_1
  end
  if L5_1 then
    L6_1 = true
    if L6_1 then
      goto lbl_57
      L3_1 = L6_1 or L3_1
    end
  end
  L3_1 = false
  ::lbl_57::
  if not L3_1 then
    L6_1 = MTFlag_PreProc
    return L6_1
  end
  L6_1 = logerror
  L7_1 = "[HotFix] WaitAllPlayerReady::Run_ES: GetPlayerCanAbseil()==true, short-circuit via OnDSNotifyAllPlayerReady"
  L6_1(L7_1)
  L6_1 = pcall

  function L7_1()
    local L0_2, L1_2
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.OnDSNotifyAllPlayerReady
    L0_2(L1_2)
  end

  L6_1, L7_1 = L6_1(L7_1)
  if not L6_1 then
    L8_1 = logerror
    L9_1 = "[HotFix] WaitAllPlayerReady::Run_ES: OnDSNotifyAllPlayerReady call failed: "
    L10_1 = tostring
    L11_1 = L7_1
    L10_1 = L10_1(L11_1)
    L9_1 = L9_1 .. L10_1
    L8_1(L9_1)
  end
  L8_1 = MTFlag_PreProc
  return L8_1
end

-- Original source =?, lines 1805-1812.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetCantReportReason]
Recovered.LiteDownloadManager_GetCantReportReason = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.GetDownloadedQuestIDs
  L1_1(L2_1)
  L1_1 = A0_1.cantReportOfNeedFixOrMount
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.ResetAllDownloadedQuestIDs
    L1_1(L2_1)
  end
  L1_1 = A0_1.cantReportOfNeedFixOrMount
  L1_1 = L1_1 == true
  return L1_1
end

-- Original source =?, lines 1811-1859.
-- First live path: PRIMARY._G[string:SOL_UCharacterFalloutComponent_OnCharacterFalloutChanged_BS]
Recovered.SOL_UCharacterFalloutComponent_OnCharacterFalloutChanged_BS = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
  L4_1 = isvalid
  L5_1 = A0_1
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = MTFlag_PreProc
    return L4_1
  end
  L4_1 = -1
  L5_1 = pcall

  function L6_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE1_.GetMapID
    L1_2 = A0_1
    L0_2 = L0_2(L1_2)
    _UPVALUE0_ = L0_2
  end

  L5_1, L6_1 = L5_1(L6_1)
  if not L5_1 then
    L7_1 = logerror
    L8_1 = "[HotFix] OnCharacterFalloutChanged_BS GetMapID failed: "
    L9_1 = tostring
    L10_1 = L6_1
    L9_1 = L9_1(L10_1)
    L8_1 = L8_1 .. L9_1
    L7_1(L8_1)
    L7_1 = MTFlag_PreProc
    return L7_1
  end
  if L4_1 ~= 8901 then
    L7_1 = MTFlag_PreProc
    return L7_1
  end
  L7_1 = 200.0
  L8_1 = nil
  L9_1 = pcall

  function L10_1()
    local L0_2, L1_2, L2_2
    L0_2 = X2M
    L1_2 = A0_1
    L2_2 = "UCharacterFalloutComponent"
    L0_2 = L0_2(L1_2, L2_2)
    _UPVALUE0_ = L0_2
  end

  L9_1, L10_1 = L9_1(L10_1)
  if not L9_1 or L8_1 == nil then
    L11_1 = logerror
    L12_1 = string
    L12_1 = L12_1.format
    L13_1 = "[HotFix] OnCharacterFalloutChanged_BS X2M failed, fallback to PreProc. err=%s"
    L14_1 = tostring
    L15_1 = L10_1
    L14_1, L15_1, L16_1, L17_1, L18_1, L19_1 = L14_1(L15_1)
    L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1 = L12_1(L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1)
    L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1)
    L11_1 = MTFlag_PreProc
    return L11_1
  end
  L11_1 = pcall

  function L12_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = _UPVALUE0_
    L1_2 = L0_2
    L0_2 = L0_2.OnCharacterFalloutChanged_Client
    L2_2 = _UPVALUE1_
    L3_2 = _UPVALUE2_
    L0_2(L1_2, L2_2, L3_2)
  end

  L11_1, L12_1 = L11_1(L12_1)
  if not L11_1 then
    L13_1 = logerror
    L14_1 = string
    L14_1 = L14_1.format
    L15_1 = "[HotFix] OnCharacterFalloutChanged_BS X2M call _Client failed, fallback to PreProc. err=%s"
    L16_1 = tostring
    L17_1 = L12_1
    L16_1, L17_1, L18_1, L19_1 = L16_1(L17_1)
    L14_1, L15_1, L16_1, L17_1, L18_1, L19_1 = L14_1(L15_1, L16_1, L17_1, L18_1, L19_1)
    L13_1(L14_1, L15_1, L16_1, L17_1, L18_1, L19_1)
    L13_1 = MTFlag_PreProc
    return L13_1
  end
  L13_1 = logerror
  L14_1 = string
  L14_1 = L14_1.format
  L15_1 = "[HotFix] OnCharacterFalloutChanged_BS MapID=%d FalloutValue=%.2f MaxFalloutValue overridden %.2f -> %.2f (via X2M _Client)"
  L16_1 = L4_1
  L17_1 = A2_1
  L18_1 = A3_1
  L19_1 = L7_1
  L14_1, L15_1, L16_1, L17_1, L18_1, L19_1 = L14_1(L15_1, L16_1, L17_1, L18_1, L19_1)
  L13_1(L14_1, L15_1, L16_1, L17_1, L18_1, L19_1)
  L13_1 = MTFlag_Replace
  return L13_1
end

-- Original source =?, lines 1814-1825.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetModuleNameByMapId]
Recovered.LiteDownloadManager_GetModuleNameByMapId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = _UPVALUE1_.tostring
  L3_1 = A1_1
  L2_1 = L2_1(L3_1)
  L2_1 = _ENV[L2_1]
  L4_1 = A0_1
  L3_1 = A0_1.IsHDDownloadStatus
  L3_1 = L3_1(L4_1)
  if L3_1 and L2_1 ~= nil then
    L3_1 = _UPVALUE2_[L2_1]
    if L3_1 ~= nil then
      L3_1 = _UPVALUE3_
      L4_1 = "[LiteDownloadManager] GetModuleNameByMapId:"
      L5_1 = A1_1
      L6_1 = ", hd collection modulename:"
      L7_1 = _UPVALUE2_[L2_1]
      L3_1(L4_1, L5_1, L6_1, L7_1)
      L3_1 = _UPVALUE2_[L2_1]
      return L3_1
    end
  end
  L3_1 = _UPVALUE3_
  L4_1 = "[LiteDownloadManager] GetModuleNameByMapId:"
  L5_1 = A1_1
  L6_1 = ", modulename:"
  L7_1 = L2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
  return L2_1
end

-- Original source =?, lines 1827-1829.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:RegisterRuntimeMultiModule]
Recovered.LiteDownloadManager_RegisterRuntimeMultiModule = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1
  L4_1 = _ENV
  L5_1 = L4_1
  L4_1 = L4_1.RegisterRuntimeMultiModule
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = A3_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
end

-- Original source =?, lines 1831-1880.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetAllChildModuleAndExten]
Recovered.LiteDownloadManager_GetAllChildModuleAndExten = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
  L2_1 = {}
  L4_1 = A0_1
  L3_1 = A0_1.GetChildModuleNamesByMultiModule
  L5_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 ~= nil then
    L4_1 = #L3_1
    if 0 < L4_1 then
      L4_1 = ipairs
      L5_1 = L3_1
      L4_1, L5_1, L6_1 = L4_1(L5_1)
      for L7_1, L8_1 in L4_1, L5_1, L6_1 do
        L9_1 = string
        L9_1 = L9_1.find
        L10_1 = L8_1
        L11_1 = "Map"
        L9_1 = L9_1(L10_1, L11_1)
        if L9_1 then
          L9_1 = _UPVALUE1_
          L10_1 = "[LiteDownloadManager] GetAllChildModuleAndExten childModule:"
          L11_1 = L8_1
          L10_1 = L10_1 .. L11_1
          L9_1(L10_1)
          L9_1 = _UPVALUE2_[L8_1]
          if L9_1 ~= nil then
            L10_1 = ipairs
            L11_1 = L9_1
            L10_1, L11_1, L12_1 = L10_1(L11_1)
            for L13_1, L14_1 in L10_1, L11_1, L12_1 do
              L15_1 = table
              L15_1 = L15_1.insert
              L16_1 = L2_1
              L17_1 = L14_1
              L15_1(L16_1, L17_1)
              L15_1 = _UPVALUE1_
              L16_1 = "[LiteDownloadManager] GetAllChildModuleAndExten childModule:"
              L17_1 = L8_1
              L18_1 = ", extenmodule:"
              L19_1 = L14_1
              L15_1(L16_1, L17_1, L18_1, L19_1)
            end
          end
        end
        L9_1 = IsBuildRegionGlobal
        L9_1 = L9_1()
        if not L9_1 then
          L9_1 = IsBuildRegionGA
          L9_1 = L9_1()
          if not L9_1 then
            goto lbl_82
          end
        end
        L9_1 = _UPVALUE3_
        if A1_1 ~= L9_1 then
          L9_1 = _UPVALUE4_
          if A1_1 ~= L9_1 then
            goto lbl_82
          end
        end
        L10_1 = A0_1
        L9_1 = A0_1.GetLitePackCustomModulesByTriggleModule
        L11_1 = A1_1
        L9_1 = L9_1(L10_1, L11_1)
        if L9_1 ~= nil then
          L10_1 = pairs
          L11_1 = L9_1
          L10_1, L11_1, L12_1 = L10_1(L11_1)
          for L13_1, L14_1 in L10_1, L11_1, L12_1 do
            L15_1 = table
            L15_1 = L15_1.insert
            L16_1 = L2_1
            L17_1 = L14_1
            L15_1(L16_1, L17_1)
            L15_1 = _UPVALUE1_
            L16_1 = "[LiteDownloadManager] GetAllChildModuleAndExten sol or mp multiModuleName:"
            L17_1 = A1_1
            L18_1 = " add customModuleName:"
            L19_1 = L14_1
            L15_1(L16_1, L17_1, L18_1, L19_1)
          end
        end
        ::lbl_82::
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 1862-1872.
-- First live path: PRIMARY._G[string:BattleField_UBattleFieldMapMarkerIconHUDController_OnInit_BS]
Recovered.BattleField_UBattleFieldMapMarkerIconHUDController_OnInit_BS = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = logerror
  L2_1 = "[HotFix] BattleField_UBattleFieldMapMarkerIconHUDController_OnInit_BS 111"
  L1_1(L2_1)
  L1_1 = X2M
  L2_1 = A0_1
  L3_1 = "UMapIconViewController"
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = MTIsValid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L1_1.bSkipDistanceCulling = true
    L2_1 = logerror
    L3_1 = "[HotFix] BattleField_UBattleFieldMapMarkerIconHUDController_OnInit_BS 222 444 "
    L4_1 = L1_1.bSkipDistanceCulling
    L2_1(L3_1, L4_1)
  end
  L2_1 = logerror
  L3_1 = "[HotFix] BattleField_UBattleFieldMapMarkerIconHUDController_OnInit_BS 333"
  L2_1(L3_1)
  L2_1 = MTFlag_PreProc
  return L2_1
end

-- Original source =?, lines 1874-1884.
-- First live path: PRIMARY._G[string:DFMGameplay_UVehicleMapIconViewController_OnInit_BS]
Recovered.DFMGameplay_UVehicleMapIconViewController_OnInit_BS = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = logerror
  L2_1 = "[HotFix] DFMGameplay_UVehicleMapIconViewController_OnInit_BS 111"
  L1_1(L2_1)
  L1_1 = X2M
  L2_1 = A0_1
  L3_1 = "UMapIconViewController"
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = MTIsValid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L1_1.bSkipDistanceCulling = true
    L2_1 = logerror
    L3_1 = "[HotFix] DFMGameplay_UVehicleMapIconViewController_OnInit_BS 222 444 "
    L4_1 = L1_1.bSkipDistanceCulling
    L2_1(L3_1, L4_1)
  end
  L2_1 = logerror
  L3_1 = "[HotFix] DFMGameplay_UVehicleMapIconViewController_OnInit_BS 333"
  L2_1(L3_1)
  L2_1 = MTFlag_PreProc
  return L2_1
end

-- Original source =?, lines 1882-1909.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:RegisterRuntimeMultiModuleByChildModule]
Recovered.LiteDownloadManager_RegisterRuntimeMultiModuleByChildModule = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
  L4_1 = A0_1.runtimeModuleInfos
  if L4_1 == nil then
    L4_1 = {}
    A0_1.runtimeModuleInfos = L4_1
  end
  L4_1 = table
  L4_1 = L4_1.contains
  L5_1 = A0_1.runtimeModuleInfos
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 == false then
    L4_1 = A0_1.runtimeModuleInfos
    L5_1 = {}
    L4_1[A1_1] = L5_1
  end
  L4_1 = {}
  L5_1 = ipairs
  L6_1 = A2_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L11_1 = A0_1
    L10_1 = A0_1.GetAllChildModuleAndExten
    L12_1 = L9_1
    L10_1 = L10_1(L11_1, L12_1)
    if L10_1 ~= nil then
      L11_1 = #L10_1
      if 0 < L11_1 then
        L11_1 = ipairs
        L12_1 = L10_1
        L11_1, L12_1, L13_1 = L11_1(L12_1)
        for L14_1, L15_1 in L11_1, L12_1, L13_1 do
          L16_1 = table
          L16_1 = L16_1.contains
          L17_1 = L4_1
          L18_1 = L15_1
          L16_1 = L16_1(L17_1, L18_1)
          if L16_1 == false then
            L16_1 = table
            L16_1 = L16_1.insert
            L17_1 = L4_1
            L18_1 = L15_1
            L16_1(L17_1, L18_1)
          end
        end
      end
    end
    L11_1 = table
    L11_1 = L11_1.insert
    L12_1 = L4_1
    L13_1 = L9_1
    L11_1(L12_1, L13_1)
    L11_1 = _UPVALUE1_
    L12_1 = "[LiteDownloadManager] RegisterRuntimeMultiModuleByChildModule multiModuleName:"
    L13_1 = A1_1
    L14_1 = ", childModule:"
    L15_1 = L9_1
    L11_1(L12_1, L13_1, L14_1, L15_1)
  end
  L5_1 = A0_1.runtimeModuleInfos
  L5_1[A1_1] = L4_1
  L5_1 = _UPVALUE2_
  L6_1 = L5_1
  L5_1 = L5_1.RegisterRuntimeMultiModuleByChildModule
  L7_1 = A1_1
  L8_1 = L4_1
  L9_1 = A3_1
  L5_1(L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 1890-1925.
-- First live path: PRIMARY._G[string:SOL_UInteractExecutor_DeconPanel_GetTitle_Implementation_BS]
Recovered.SOL_UInteractExecutor_DeconPanel_GetTitle_Implementation_BS = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L4_1 = isvalid
  L5_1 = A0_1
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = MTFlag_PreProc
    return L4_1
  end
  L4_1 = tostring
  L5_1 = A0_1
  L4_1 = L4_1(L5_1)
  L5_1 = _UPVALUE1_[L4_1]
  if L5_1 then
    L5_1 = MTFlag_PreProc
    return L5_1
  end
  L5_1 = import
  L6_1 = "KismetTextLibrary"
  L5_1 = L5_1(L6_1)
  L6_1 = "/Game/StringTables/STForMaps/Common/Base/LOC_MAPS_OtherBP.LOC_MAPS_OtherBP"
  L7_1 = "BP_DeocnRoom_Working"
  L8_1 = "BP_DeocnRoom_Cooling"
  L9_1 = L5_1.TextFromStringTable
  L10_1 = L6_1
  L11_1 = L7_1
  L9_1 = L9_1(L10_1, L11_1)
  L10_1 = L5_1.TextFromStringTable
  L11_1 = L6_1
  L12_1 = L8_1
  L10_1 = L10_1(L11_1, L12_1)
  L11_1 = logerror
  L12_1 = "[HotFix] DeconPanel::GetTitle_BS WorkingText="
  L13_1 = tostring
  L14_1 = L9_1
  L13_1 = L13_1(L14_1)
  L14_1 = ", CooldownText="
  L15_1 = tostring
  L16_1 = L10_1
  L15_1 = L15_1(L16_1)
  L12_1 = L12_1 .. L13_1 .. L14_1 .. L15_1
  L11_1(L12_1)
  if L9_1 ~= nil then
    A0_1.WorkingTitlePrefix = L9_1
  end
  if L10_1 ~= nil then
    A0_1.CooldownTitlePrefix = L10_1
  end
  _UPVALUE1_[L4_1] = true
  L11_1 = logerror
  L12_1 = "[HotFix] DeconPanel::GetTitle_BS localized prefix done, key="
  L13_1 = L4_1
  L12_1 = L12_1 .. L13_1
  L11_1(L12_1)
  L11_1 = MTFlag_PreProc
  return L11_1
end

-- Original source =?, lines 1912-1925.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetRegisterRuntimeChildModules]
Recovered.LiteDownloadManager_GetRegisterRuntimeChildModules = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = nil
  L3_1 = A0_1.runtimeModuleInfos
  if L3_1 == nil then
    L3_1 = {}
    A0_1.runtimeModuleInfos = L3_1
  end
  L3_1 = A0_1.runtimeModuleInfos
  L3_1 = L3_1[A1_1]
  if L3_1 ~= nil then
    L3_1 = A0_1.runtimeModuleInfos
    L2_1 = L3_1[A1_1]
  else
  end
  return L2_1
end

-- Original source =?, lines 1927-1930.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetChildModuleNamesByMultiModule]
Recovered.LiteDownloadManager_GetChildModuleNamesByMultiModule = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.GetChildModuleNamesByMultiModule
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  return L2_1
end

-- Original source =?, lines 1932-1948.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckReviewVersion]
Recovered.LiteDownloadManager_CheckReviewVersion = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = PLATFORM_IOS
  if not L2_1 then
    L2_1 = IsInEditor
    L2_1 = L2_1()
    if not L2_1 then
      goto lbl_40
    end
  end
  L2_1 = _UPVALUE1_.IsInReview
  L2_1 = L2_1()
  L3_1 = _UPVALUE1_.IsShipping
  L3_1 = L3_1()
  if L2_1 and L3_1 then
    L4_1 = table
    L4_1 = L4_1.contains
    L5_1 = _UPVALUE2_
    L6_1 = A1_1
    L4_1 = L4_1(L5_1, L6_1)
    if L4_1 then
      L4_1 = "BeforeLogin"
      L6_1 = A0_1
      L5_1 = A0_1.IsDownloadedByModuleName
      L7_1 = L4_1
      L5_1 = L5_1(L6_1, L7_1)
      if L5_1 == false then
        L6_1 = _UPVALUE3_
        L7_1 = "[LiteDownloadManager] LiteDownloadManager:CheckReviewVersion, register common res."
        L6_1(L7_1)
        L7_1 = A0_1
        L6_1 = A0_1.RegisterRuntimeMultiModuleByChildModule
        L8_1 = A1_1
        L9_1 = {}
        L10_1 = A1_1
        L11_1 = L4_1
        L9_1[1] = L10_1
        L9_1[2] = L11_1
        L10_1 = false
        L6_1(L7_1, L8_1, L9_1, L10_1)
      end
    end
  end
  ::lbl_40::
end

-- Original source =?, lines 1937-1974.
-- First live path: PRIMARY._G[string:SOL_AInteractor_KnifeSwitch_OnNetReconnectSuccess_BS].<upvalue:(*no name)>
Recovered.SOL_AInteractor_KnifeSwitch_OnNetReconnectSuccess_BS = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L2_1 = tostring
  L3_1 = A1_1
  L2_1 = L2_1(L3_1)
  L3_1 = import
  L4_1 = "GPBattleFieldSystem"
  L3_1 = L3_1(L4_1)
  L4_1 = isvalid
  L5_1 = A0_1
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = logerror
    L5_1 = "[KnifeSwitchHotfix]["
    L6_1 = L2_1
    L7_1 = "] GetLocalPlayerPawn: WorldContext invalid"
    L5_1 = L5_1 .. L6_1 .. L7_1
    L4_1(L5_1)
    L4_1 = nil
    return L4_1
  end
  L4_1 = nil
  L5_1 = pcall

  function L6_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE1_.Get
    L1_2 = A0_1
    L0_2 = L0_2(L1_2)
    _UPVALUE0_ = L0_2
  end

  L5_1, L6_1 = L5_1(L6_1)
  if not L5_1 then
    L7_1 = logerror
    L8_1 = "[KnifeSwitchHotfix]["
    L9_1 = L2_1
    L10_1 = "] GetLocalPlayerPawn: BFS.Get pcall failed: "
    L11_1 = tostring
    L12_1 = L6_1
    L11_1 = L11_1(L12_1)
    L8_1 = L8_1 .. L9_1 .. L10_1 .. L11_1
    L7_1(L8_1)
    L7_1 = nil
    return L7_1
  end
  L7_1 = print
  L8_1 = "[KnifeSwitchHotfix]["
  L9_1 = L2_1
  L10_1 = "] GetLocalPlayerPawn: BFS="
  L11_1 = tostring
  L12_1 = L4_1
  L11_1 = L11_1(L12_1)
  L8_1 = L8_1 .. L9_1 .. L10_1 .. L11_1
  L7_1(L8_1)
  L7_1 = isvalid
  L8_1 = L4_1
  L7_1 = L7_1(L8_1)
  if not L7_1 then
    L7_1 = logerror
    L8_1 = "[KnifeSwitchHotfix]["
    L9_1 = L2_1
    L10_1 = "] GetLocalPlayerPawn: BFS invalid"
    L8_1 = L8_1 .. L9_1 .. L10_1
    L7_1(L8_1)
    L7_1 = nil
    return L7_1
  end
  L7_1 = nil
  L8_1 = pcall

  function L9_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE1_
    L1_2 = L0_2
    L0_2 = L0_2.GetCurrentLocalPlayerPawn
    L0_2 = L0_2(L1_2)
    _UPVALUE0_ = L0_2
  end

  L8_1, L9_1 = L8_1(L9_1)
  if not L8_1 then
    L10_1 = logerror
    L11_1 = "[KnifeSwitchHotfix]["
    L12_1 = L2_1
    L13_1 = "] GetLocalPlayerPawn: BFS:GetCurrentLocalPlayerPawn pcall failed: "
    L14_1 = tostring
    L15_1 = L9_1
    L14_1 = L14_1(L15_1)
    L11_1 = L11_1 .. L12_1 .. L13_1 .. L14_1
    L10_1(L11_1)
    L10_1 = nil
    return L10_1
  end
  L10_1 = print
  L11_1 = "[KnifeSwitchHotfix]["
  L12_1 = L2_1
  L13_1 = "] GetLocalPlayerPawn: Pawn="
  L14_1 = tostring
  L15_1 = L7_1
  L14_1 = L14_1(L15_1)
  L11_1 = L11_1 .. L12_1 .. L13_1 .. L14_1
  L10_1(L11_1)
  L10_1 = isvalid
  L11_1 = L7_1
  L10_1 = L10_1(L11_1)
  if not L10_1 then
    L10_1 = logerror
    L11_1 = "[KnifeSwitchHotfix]["
    L12_1 = L2_1
    L13_1 = "] GetLocalPlayerPawn: Pawn invalid"
    L11_1 = L11_1 .. L12_1 .. L13_1
    L10_1(L11_1)
    L10_1 = nil
    return L10_1
  end
  return L7_1
end

-- Original source =?, lines 1951-1995.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckBaseModuleState]
Recovered.LiteDownloadManager_CheckBaseModuleState = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L3_1 = A0_1
  L2_1 = A0_1.CheckModuleNameNotRumtimeSpecial
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 == true then
    L4_1 = A0_1
    L3_1 = A0_1.GetModuleStateByModuleName
    L5_1 = _ENV
    L3_1 = L3_1(L4_1, L5_1)
    L5_1 = A0_1
    L4_1 = A0_1.GetModuleStateByModuleName
    L6_1 = _UPVALUE1_
    L4_1 = L4_1(L5_1, L6_1)
    L6_1 = A0_1
    L5_1 = A0_1.GetModuleStateByModuleName
    L7_1 = _UPVALUE2_
    L5_1 = L5_1(L6_1, L7_1)
    L6_1 = _UPVALUE3_.EPufferDownloadState
    L6_1 = L6_1.Ready
    if L3_1 == L6_1 then
      L6_1 = _UPVALUE3_.EPufferDownloadState
      L6_1 = L6_1.Ready
      if L4_1 == L6_1 then
        L6_1 = _UPVALUE3_.EPufferDownloadState
        L6_1 = L6_1.Ready
        if L5_1 == L6_1 then
          goto lbl_117
        end
      end
    end
    L6_1 = {}
    L7_1 = _ENV
    L8_1 = _UPVALUE1_
    L9_1 = _UPVALUE2_
    L6_1[1] = L7_1
    L6_1[2] = L8_1
    L6_1[3] = L9_1
    if A1_1 ~= "" then
      L7_1 = _UPVALUE3_.table
      L7_1 = L7_1.insert
      L8_1 = L6_1
      L9_1 = A1_1
      L7_1(L8_1, L9_1)
    end
    L8_1 = A0_1
    L7_1 = A0_1.IsDownloadingByModuleName
    L9_1 = _ENV
    L7_1 = L7_1(L8_1, L9_1)
    if not L7_1 then
      L8_1 = A0_1
      L7_1 = A0_1.IsDownloadingByModuleName
      L9_1 = _UPVALUE1_
      L7_1 = L7_1(L8_1, L9_1)
      if not L7_1 then
        L8_1 = A0_1
        L7_1 = A0_1.IsDownloadingByModuleName
        L9_1 = _UPVALUE2_
        L7_1 = L7_1(L8_1, L9_1)
      end
    end
    if L7_1 == false then
      L8_1 = _UPVALUE4_
      L9_1 = "[LiteDownloadManager] CheckBaseModuleState download BaseModule:"
      L10_1 = _ENV
      L9_1 = L9_1 .. L10_1
      L8_1(L9_1)
      L9_1 = A0_1
      L8_1 = A0_1.CheckAndDownloadAll
      L10_1 = L6_1
      L11_1 = _UPVALUE3_.EDownloadTrigger
      L11_1 = L11_1.None
      L12_1 = _UPVALUE3_.EDownloadStyle
      L12_1 = L12_1.Auto
      L8_1(L9_1, L10_1, L11_1, L12_1)
    else
      L8_1 = A0_1.addBaseWaitModule
      if L8_1 == nil then
        A0_1.addBaseWaitModule = A1_1
        L8_1 = _UPVALUE5_
        L9_1 = L8_1
        L8_1 = L8_1.New
        L10_1 = A0_1
        L11_1 = A1_1
        L8_1 = L8_1(L9_1, L10_1, L11_1)
        L10_1 = L8_1
        L9_1 = L8_1.SetDownloadTriggle
        L11_1 = _UPVALUE6_.DownloadTrigger
        L9_1(L10_1, L11_1)
        L10_1 = L8_1
        L9_1 = L8_1.SetDownloadStyle
        L11_1 = _UPVALUE6_.DownloadStyle
        L9_1(L10_1, L11_1)
        L10_1 = L8_1
        L9_1 = L8_1.SetQuestCombine
        L11_1 = _UPVALUE6_.OpenCombineToggle
        L9_1(L10_1, L11_1)
        L9_1 = _UPVALUE3_.table
        L9_1 = L9_1.insert
        L10_1 = _UPVALUE7_
        L11_1 = L8_1
        L9_1(L10_1, L11_1)
        L9_1 = _UPVALUE4_
        L10_1 = "[LiteDownloadManager] CheckBaseModuleState add moduleName to queue:"
        L11_1 = A1_1
        L10_1 = L10_1 .. L11_1
        L9_1(L10_1)
      end
      L8_1 = _UPVALUE4_
      L9_1 = "[LiteDownloadManager] CheckBaseModuleState BaseModule is downloading wait to finished"
      L8_1(L9_1)
    end
    L8_1 = _UPVALUE3_.os
    L8_1 = L8_1.clock
    L8_1 = L8_1()
    L9_1 = A0_1._lastShaderNeedWaitInvokeTime
    if L9_1 then
      L9_1 = A0_1._lastShaderNeedWaitInvokeTime
      L9_1 = L8_1 - L9_1
      if not (2 <= L9_1) then
        goto lbl_115
      end
    end
    A0_1._lastShaderNeedWaitInvokeTime = L8_1
    L9_1 = _UPVALUE3_.Module
    L9_1 = L9_1.LitePackage
    L9_1 = L9_1.Config
    L9_1 = L9_1.evtNowDownloadShaderNeedWait
    L10_1 = L9_1
    L9_1 = L9_1.Invoke
    L9_1(L10_1)
    ::lbl_115::
    L9_1 = false
    return L9_1
  end
  ::lbl_117::
  L3_1 = true
  return L3_1
end

-- Original source =?, lines 1982-2026.
-- First live path: PRIMARY._G[string:DFMGameHud_UKnifeSwitchHudView_OnShow_ES].<upvalue:(*no name)>.<upvalue:(*no name)>
Recovered.DFMGameHud_UKnifeSwitchHudView_OnShow_ES = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L2_1 = tostring
  L3_1 = A1_1
  L2_1 = L2_1(L3_1)
  L3_1 = isvalid
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = logerror
    L4_1 = "[KnifeSwitchHotfix]["
    L5_1 = L2_1
    L6_1 = "] GetGPPCByMeta: Pawn invalid"
    L4_1 = L4_1 .. L5_1 .. L6_1
    L3_1(L4_1)
    L3_1 = nil
    return L3_1
  end
  L3_1 = nil
  L4_1 = pcall

  function L5_1()
    local L0_2, L1_2
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.GetController
    L0_2 = L0_2(L1_2)
    _UPVALUE0_ = L0_2
  end

  L4_1, L5_1 = L4_1(L5_1)
  if not L4_1 then
    L6_1 = logerror
    L7_1 = "[KnifeSwitchHotfix]["
    L8_1 = L2_1
    L9_1 = "] GetGPPCByMeta: Pawn:GetController pcall failed: "
    L10_1 = tostring
    L11_1 = L5_1
    L10_1 = L10_1(L11_1)
    L7_1 = L7_1 .. L8_1 .. L9_1 .. L10_1
    L6_1(L7_1)
    L6_1 = nil
    return L6_1
  end
  L6_1 = print
  L7_1 = "[KnifeSwitchHotfix]["
  L8_1 = L2_1
  L9_1 = "] GetGPPCByMeta: Controller="
  L10_1 = tostring
  L11_1 = L3_1
  L10_1 = L10_1(L11_1)
  L7_1 = L7_1 .. L8_1 .. L9_1 .. L10_1
  L6_1(L7_1)
  L6_1 = isvalid
  L7_1 = L3_1
  L6_1 = L6_1(L7_1)
  if not L6_1 then
    L6_1 = logerror
    L7_1 = "[KnifeSwitchHotfix]["
    L8_1 = L2_1
    L9_1 = "] GetGPPCByMeta: Controller invalid"
    L7_1 = L7_1 .. L8_1 .. L9_1
    L6_1(L7_1)
    L6_1 = nil
    return L6_1
  end
  L6_1 = nil
  L7_1 = pcall

  function L8_1()
    local L0_2, L1_2, L2_2
    L0_2 = X2M
    L1_2 = _UPVALUE2_
    L2_2 = "AGPPlayerController"
    L0_2 = L0_2(L1_2, L2_2)
    _UPVALUE0_ = L0_2
  end

  L7_1, L8_1 = L7_1(L8_1)
  if not L7_1 then
    L9_1 = logerror
    L10_1 = "[KnifeSwitchHotfix]["
    L11_1 = L2_1
    L12_1 = "] GetGPPCByMeta: X2M(AGPPlayerController) pcall failed: "
    L13_1 = tostring
    L14_1 = L8_1
    L13_1 = L13_1(L14_1)
    L10_1 = L10_1 .. L11_1 .. L12_1 .. L13_1
    L9_1(L10_1)
    L9_1 = nil
    return L9_1
  end
  L9_1 = print
  L10_1 = "[KnifeSwitchHotfix]["
  L11_1 = L2_1
  L12_1 = "] GetGPPCByMeta: GPPCByMeta="
  L13_1 = tostring
  L14_1 = L6_1
  L13_1 = L13_1(L14_1)
  L10_1 = L10_1 .. L11_1 .. L12_1 .. L13_1
  L9_1(L10_1)
  L9_1 = MTIsValid
  L10_1 = L6_1
  L9_1 = L9_1(L10_1)
  if not L9_1 then
    L9_1 = logerror
    L10_1 = "[KnifeSwitchHotfix]["
    L11_1 = L2_1
    L12_1 = "] GetGPPCByMeta: MTIsValid failed (X2M Convert Error / class chain mismatch?)"
    L10_1 = L10_1 .. L11_1 .. L12_1
    L9_1(L10_1)
    L9_1 = nil
    return L9_1
  end
  return L6_1
end

-- Original source =?, lines 1997-2067.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:DownloadByModuleName]
Recovered.LiteDownloadManager_DownloadByModuleName = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L6_1 = A0_1
  L5_1 = A0_1.CheckBaseModuleState
  L7_1 = A1_1
  L5_1 = L5_1(L6_1, L7_1)
  if L5_1 == false then
    L6_1 = _ENV
    L7_1 = "[LiteDownloadManager] DownloadByModuleName  CheckBaseModuleState = false"
    L6_1(L7_1)
    return
  end
  if A2_1 == nil then
    A2_1 = true
  end
  if A3_1 == nil then
    L6_1 = _UPVALUE1_.EDownloadTrigger
    A3_1 = L6_1.None
  end
  if A4_1 == nil then
    L6_1 = _UPVALUE1_.EDownloadStyle
    A4_1 = L6_1.Manual
  end
  if A1_1 ~= nil then
    L7_1 = A0_1
    L6_1 = A0_1.IsDownloadedByModuleName
    L8_1 = A1_1
    L6_1 = L6_1(L7_1, L8_1)
    if L6_1 == true then
      return
    end
    L6_1 = _UPVALUE2_
    if L6_1 ~= nil then
      L6_1 = _UPVALUE2_.ModuleName
      if L6_1 == A1_1 then
        L6_1 = _UPVALUE3_
        L7_1 = "module "
        L8_1 = A1_1
        L9_1 = " already downloading"
        L7_1 = L7_1 .. L8_1 .. L9_1
        L6_1(L7_1)
        return
      end
    end
    L6_1 = _UPVALUE4_
    L7_1 = L6_1
    L6_1 = L6_1.New
    L8_1 = A0_1
    L9_1 = A1_1
    L6_1 = L6_1(L7_1, L8_1, L9_1)
    L8_1 = L6_1
    L7_1 = L6_1.SetQuestCombine
    L9_1 = A2_1
    L7_1(L8_1, L9_1)
    L8_1 = L6_1
    L7_1 = L6_1.SetDownloadTriggle
    L9_1 = A3_1
    L7_1(L8_1, L9_1)
    L8_1 = L6_1
    L7_1 = L6_1.SetDownloadStyle
    L9_1 = A4_1
    L7_1(L8_1, L9_1)
    L7_1 = _UPVALUE2_
    if L7_1 ~= nil then
      L7_1 = _UPVALUE1_.table
      L7_1 = L7_1.insert
      L8_1 = _UPVALUE5_
      L9_1 = 1
      L10_1 = L6_1
      L7_1(L8_1, L9_1, L10_1)
      L7_1 = _UPVALUE4_
      L8_1 = L7_1
      L7_1 = L7_1.New
      L9_1 = A0_1
      L10_1 = _UPVALUE2_.ModuleName
      L7_1 = L7_1(L8_1, L9_1, L10_1)
      L9_1 = L7_1
      L8_1 = L7_1.SetDownloadTriggle
      L10_1 = _UPVALUE2_.DownloadTrigger
      L8_1(L9_1, L10_1)
      L9_1 = L7_1
      L8_1 = L7_1.SetDownloadStyle
      L10_1 = _UPVALUE2_.DownloadStyle
      L8_1(L9_1, L10_1)
      L9_1 = L7_1
      L8_1 = L7_1.SetQuestCombine
      L10_1 = _UPVALUE2_.OpenCombineToggle
      L8_1(L9_1, L10_1)
      L8_1 = _UPVALUE1_.table
      L8_1 = L8_1.insert
      L9_1 = _UPVALUE5_
      L10_1 = 2
      L11_1 = L7_1
      L8_1(L9_1, L10_1, L11_1)
      L8_1 = _UPVALUE2_
      L9_1 = L8_1
      L8_1 = L8_1.SetStop
      L8_1(L9_1)
      L8_1 = _UPVALUE2_.ModuleName
      _UPVALUE6_[L8_1] = 2
      L8_1 = _UPVALUE5_
      L8_1 = #L8_1
      L9_1 = 3
      L10_1 = -1
      for L11_1 = L8_1, L9_1, L10_1 do
        L12_1 = _UPVALUE5_[L11_1]
        L12_1 = L12_1.ModuleName
        if L12_1 == A1_1 then
          L12_1 = _UPVALUE1_.table
          L12_1 = L12_1.remove
          L13_1 = _UPVALUE5_
          L14_1 = L11_1
          L12_1(L13_1, L14_1)
          L12_1 = _ENV
          L13_1 = "[LiteDownloadManager] DownloadByModuleName remove old quest. index:"
          L14_1 = _UPVALUE1_.tostring
          L15_1 = L11_1
          L14_1 = L14_1(L15_1)
          L13_1 = L13_1 .. L14_1
          L12_1(L13_1)
        end
      end
      L8_1 = _UPVALUE7_
      L9_1 = L8_1
      L8_1 = L8_1.StopAll
      L8_1(L9_1)
      L8_1 = _UPVALUE3_
      L9_1 = "[LiteDownloadManager] drmdbg :curdownlaodQuestName ~= nil stopmodulename:"
      L10_1 = _UPVALUE2_.ModuleName
      L9_1 = L9_1 .. L10_1
      L8_1(L9_1)
    else
      _UPVALUE2_ = L6_1
      L7_1 = _UPVALUE2_
      L8_1 = L7_1
      L7_1 = L7_1.SetOldVersionPakNames
      L9_1 = A0_1.dictLastVersionPaks
      L7_1(L8_1, L9_1)
      L7_1 = _UPVALUE2_
      L8_1 = L7_1
      L7_1 = L7_1.SetPatchPakNames
      L9_1 = A0_1.dickCombineMainfestPaks
      L7_1(L8_1, L9_1)
      L7_1 = _UPVALUE2_
      L8_1 = L7_1
      L7_1 = L7_1.SetCombinePath
      L9_1 = A0_1.combinePath
      L7_1(L8_1, L9_1)
      L7_1 = _UPVALUE2_
      L8_1 = L7_1
      L7_1 = L7_1.MoveNext
      L7_1(L8_1)
      L8_1 = A0_1
      L7_1 = A0_1.CheckModuleSizeInfo
      L9_1 = A1_1
      L7_1(L8_1, L9_1)
      L7_1 = _UPVALUE7_
      L8_1 = L7_1
      L7_1 = L7_1.StartDownload
      L9_1 = A1_1
      L7_1(L8_1, L9_1)
      _UPVALUE6_[A1_1] = 1
      L7_1 = _UPVALUE3_
      L8_1 = "[LiteDownloadManager] drmdbg :DownloadCombineByModuleName:"
      L9_1 = A1_1
      L8_1 = L8_1 .. L9_1
      L7_1(L8_1)
      L8_1 = A0_1
      L7_1 = A0_1.DoReportBeginDownloadEvent
      L9_1 = _UPVALUE2_
      L7_1(L8_1, L9_1)
    end
  end
end

-- Original source =?, lines 2031-2072.
-- First live path: PRIMARY._G[string:DFMGameHud_UKnifeSwitchHudView_OnShow_ES].<upvalue:(*no name)>
Recovered.DFMGameHud_UKnifeSwitchHudView_OnShow_ES__L2031_2072 = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L4_1 = tostring
  L5_1 = A3_1
  L4_1 = L4_1(L5_1)
  L5_1 = print
  L6_1 = "[KnifeSwitchHotfix]["
  L7_1 = L4_1
  L8_1 = "] TrySetIgnoreLookInput ENTER bIgnore="
  L9_1 = tostring
  L10_1 = A1_1
  L9_1 = L9_1(L10_1)
  L10_1 = " Reason=\""
  L11_1 = tostring
  L12_1 = A2_1
  L11_1 = L11_1(L12_1)
  L12_1 = "\""
  L6_1 = L6_1 .. L7_1 .. L8_1 .. L9_1 .. L10_1 .. L11_1 .. L12_1
  L5_1(L6_1)
  L5_1 = _UPVALUE1_
  L6_1 = A0_1
  L7_1 = A3_1
  L5_1 = L5_1(L6_1, L7_1)
  L6_1 = isvalid
  L7_1 = L5_1
  L6_1 = L6_1(L7_1)
  if not L6_1 then
    L6_1 = logerror
    L7_1 = "[KnifeSwitchHotfix]["
    L8_1 = L4_1
    L9_1 = "] TrySetIgnoreLookInput early-return: LocalPawn invalid"
    L7_1 = L7_1 .. L8_1 .. L9_1
    L6_1(L7_1)
    L6_1 = false
    return L6_1
  end
  L6_1 = _UPVALUE2_
  L7_1 = L5_1
  L8_1 = A3_1
  L6_1 = L6_1(L7_1, L8_1)
  L7_1 = MTIsValid
  L8_1 = L6_1
  L7_1 = L7_1(L8_1)
  if not L7_1 then
    L7_1 = logerror
    L8_1 = "[KnifeSwitchHotfix]["
    L9_1 = L4_1
    L10_1 = "] TrySetIgnoreLookInput early-return: GPPCByMeta invalid"
    L8_1 = L8_1 .. L9_1 .. L10_1
    L7_1(L8_1)
    L7_1 = false
    return L7_1
  end
  L7_1 = L6_1.SetIgnoreLookInputWithReason
  if not L7_1 then
    L7_1 = logerror
    L8_1 = "[KnifeSwitchHotfix]["
    L9_1 = L4_1
    L10_1 = "] TrySetIgnoreLookInput early-return: SetIgnoreLookInputWithReason not found on GPPCByMeta (Meta)"
    L8_1 = L8_1 .. L9_1 .. L10_1
    L7_1(L8_1)
    L7_1 = false
    return L7_1
  end
  L7_1 = print
  L8_1 = "[KnifeSwitchHotfix]["
  L9_1 = L4_1
  L10_1 = "] TrySetIgnoreLookInput symbol resolved, about to call(bIgnore="
  L11_1 = tostring
  L12_1 = A1_1
  L11_1 = L11_1(L12_1)
  L12_1 = ")"
  L8_1 = L8_1 .. L9_1 .. L10_1 .. L11_1 .. L12_1
  L7_1(L8_1)
  L7_1 = pcall

  function L8_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = _UPVALUE0_
    L1_2 = L0_2
    L0_2 = L0_2.SetIgnoreLookInputWithReason
    L2_2 = _UPVALUE1_
    L3_2 = _UPVALUE2_
    L0_2(L1_2, L2_2, L3_2)
  end

  L7_1, L8_1 = L7_1(L8_1)
  if not L7_1 then
    L9_1 = logerror
    L10_1 = "[KnifeSwitchHotfix]["
    L11_1 = L4_1
    L12_1 = "] SetIgnoreLookInputWithReason("
    L13_1 = tostring
    L14_1 = A1_1
    L13_1 = L13_1(L14_1)
    L14_1 = ") pcall failed: "
    L15_1 = tostring
    L16_1 = L8_1
    L15_1 = L15_1(L16_1)
    L10_1 = L10_1 .. L11_1 .. L12_1 .. L13_1 .. L14_1 .. L15_1
    L9_1(L10_1)
    L9_1 = false
    return L9_1
  end
  L9_1 = print
  L10_1 = "[KnifeSwitchHotfix]["
  L11_1 = L4_1
  L12_1 = "] TrySetIgnoreLookInput SUCCESS: SetIgnoreLookInputWithReason("
  L13_1 = tostring
  L14_1 = A1_1
  L13_1 = L13_1(L14_1)
  L14_1 = ", \""
  L15_1 = tostring
  L16_1 = A2_1
  L15_1 = L15_1(L16_1)
  L16_1 = "\") called OK"
  L10_1 = L10_1 .. L11_1 .. L12_1 .. L13_1 .. L14_1 .. L15_1 .. L16_1
  L9_1(L10_1)
  L9_1 = true
  return L9_1
end

-- Original source =?, lines 2070-2088.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckModuleSizeInfo]
Recovered.LiteDownloadManager_CheckModuleSizeInfo = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  if A1_1 ~= nil then
    L2_1 = false
    L3_1 = pairs
    L4_1 = _UPVALUE1_
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      if L6_1 == A1_1 then
        L2_1 = true
        break
      end
    end
    if L2_1 == false then
      _UPVALUE1_[A1_1] = 0
      L3_1 = _UPVALUE2_
      L4_1 = "[LiteDownloadManager] CheckModuleSizeInfo ModuleNowSize 0 moduleName:"
      L5_1 = A1_1
      L4_1 = L4_1 .. L5_1
      L3_1(L4_1)
      _UPVALUE3_[A1_1] = 0
      L3_1 = _UPVALUE2_
      L4_1 = "[LiteDownloadManager] CheckModuleSizeInfo ModuleTotalSize 0 moduleName:"
      L5_1 = A1_1
      L4_1 = L4_1 .. L5_1
      L3_1(L4_1)
    end
  end
end

-- Original source =?, lines 2081-2106.
-- First live path: PRIMARY._G[string:DFMGameHud_UKnifeSwitchHudView_OnShow_ES]
Recovered.DFMGameHud_UKnifeSwitchHudView_OnShow_ES__L2081_2106 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = print
  L2_1 = "[KnifeSwitchHotfix][OnShow_ES] ENTER Self="
  L3_1 = tostring
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  L4_1 = " g_LookInputDisabled="
  L5_1 = tostring
  L6_1 = _UPVALUE1_
  L5_1 = L5_1(L6_1)
  L2_1 = L2_1 .. L3_1 .. L4_1 .. L5_1
  L1_1(L2_1)
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = logerror
    L2_1 = "[KnifeSwitchHotfix][OnShow_ES] early-return: SelfPtr invalid"
    L1_1(L2_1)
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = _UPVALUE1_
  if L1_1 then
    L1_1 = print
    L2_1 = "[KnifeSwitchHotfix][OnShow_ES] skip: already disabled (idempotent)"
    L1_1(L2_1)
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = _UPVALUE2_
  L2_1 = A0_1
  L3_1 = true
  L4_1 = _UPVALUE3_
  L5_1 = "OnShow_ES"
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  if L1_1 then
    L2_1 = true
    _UPVALUE1_ = L2_1
    L2_1 = print
    L3_1 = "[KnifeSwitchHotfix][OnShow_ES] g_LookInputDisabled -> true"
    L2_1(L3_1)
  else
    L2_1 = logerror
    L3_1 = "[KnifeSwitchHotfix][OnShow_ES] TrySetIgnoreLookInput failed, flag stays false"
    L2_1(L3_1)
  end
  L2_1 = MTFlag_PreProc
  return L2_1
end

-- Original source =?, lines 2085-2198.
-- First live path: PRIMARY.debug.registry[number:6447]
Recovered.recovered_function__L2085_2198 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Config
  L2_1 = L2_1.bDebugHudState
  if L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "_OnHudModified"
    L4_1 = A0_1
    L5_1 = A1_1
    L2_1(L3_1, L4_1, L5_1)
  end
  L2_1 = Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L3_1 = IsHD
  L3_1 = L3_1()
  if L3_1 then
    L3_1 = "MobileHUD_BigMap"
    if L3_1 then
      goto lbl_23
    end
  end
  L3_1 = "MobileHUD_BigMap"
  ::lbl_23::
  if A0_1 == L3_1 then
    if A1_1 then
      L3_1 = _UPVALUE2_.EGuideEvent
      L3_1 = L3_1.evtGuideMiniMapOpen
      L4_1 = L3_1
      L3_1 = L3_1.Invoke
      L3_1(L4_1)
      L3_1 = _UPVALUE3_.SetPopTipsInGameVisibility
      L4_1 = "miniMap"
      L5_1 = false
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE3_.SetPopButtonInGameVisibility
      L4_1 = "miniMap"
      L5_1 = false
      L3_1(L4_1, L5_1)
      L2_1.miniMapInGameOpenState = true
    else
      L3_1 = L2_1.miniMapInGameOpenState
      if L3_1 then
        L3_1 = _UPVALUE2_.EGuideEvent
        L3_1 = L3_1.evtGuideMiniMapClose
        L4_1 = L3_1
        L3_1 = L3_1.Invoke
        L3_1(L4_1)
        L3_1 = _UPVALUE3_.SetPopTipsInGameVisibility
        L4_1 = "miniMap"
        L5_1 = true
        L3_1(L4_1, L5_1)
        L3_1 = _UPVALUE3_.SetPopButtonInGameVisibility
        L4_1 = "miniMap"
        L5_1 = true
        L3_1(L4_1, L5_1)
        L2_1.miniMapInGameOpenState = false
      end
    end
  elseif A0_1 == "GHS_RealOpenBag" then
    if A1_1 then
      L3_1 = _UPVALUE3_.SetPopTipsInGameVisibility
      L4_1 = "looting"
      L5_1 = false
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE3_.SetPopButtonInGameVisibility
      L4_1 = "looting"
      L5_1 = false
      L3_1(L4_1, L5_1)
      L2_1.lootingInGameOpenState = true
    else
      L3_1 = L2_1.lootingInGameOpenState
      if L3_1 then
        L3_1 = _UPVALUE3_.SetPopTipsInGameVisibility
        L4_1 = "looting"
        L5_1 = true
        L3_1(L4_1, L5_1)
        L3_1 = _UPVALUE3_.SetPopButtonInGameVisibility
        L4_1 = "looting"
        L5_1 = true
        L3_1(L4_1, L5_1)
        L2_1.lootingInGameOpenState = false
      end
    end
  elseif A0_1 == "GHS_SOLCaptureView" then
    if A1_1 then
      L3_1 = _UPVALUE3_.SetPopTipsInGameVisibility
      L4_1 = "solCaptureView"
      L5_1 = false
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE3_.SetPopButtonInGameVisibility
      L4_1 = "solCaptureView"
      L5_1 = false
      L3_1(L4_1, L5_1)
      L2_1.solCaptureInGameOpenState = true
    else
      L3_1 = L2_1.solCaptureInGameOpenState
      if L3_1 then
        L3_1 = _UPVALUE3_.SetPopTipsInGameVisibility
        L4_1 = "solCaptureView"
        L5_1 = true
        L3_1(L4_1, L5_1)
        L3_1 = _UPVALUE3_.SetPopButtonInGameVisibility
        L4_1 = "solCaptureView"
        L5_1 = true
        L3_1(L4_1, L5_1)
        L2_1.solCaptureInGameOpenState = false
      end
    end
  elseif A0_1 == "GHS_TeamInfoDetail" then
    if A1_1 then
      L3_1 = _UPVALUE3_.SetPopTipsInGameVisibility
      L4_1 = "teamInfoDetail"
      L5_1 = false
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE3_.SetPopButtonInGameVisibility
      L4_1 = "teamInfoDetail"
      L5_1 = false
      L3_1(L4_1, L5_1)
      L2_1.teamInfoDetailInGameOpenState = true
    else
      L3_1 = L2_1.teamInfoDetailInGameOpenState
      if L3_1 then
        L3_1 = _UPVALUE3_.SetPopTipsInGameVisibility
        L4_1 = "teamInfoDetail"
        L5_1 = true
        L3_1(L4_1, L5_1)
        L3_1 = _UPVALUE3_.SetPopButtonInGameVisibility
        L4_1 = "teamInfoDetail"
        L5_1 = true
        L3_1(L4_1, L5_1)
        L2_1.teamInfoDetailInGameOpenState = false
      end
    end
  elseif A0_1 == "GHS_LoadingHideAllHUD" then
    if A1_1 then
      L3_1 = _UPVALUE3_.SetPopTipsInGameVisibility
      L4_1 = "loading"
      L5_1 = false
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE3_.SetPopWindowInGameVisibility
      L4_1 = "loading"
      L5_1 = false
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE3_.SetPopButtonInGameVisibility
      L4_1 = "loading"
      L5_1 = false
      L3_1(L4_1, L5_1)
      L2_1.loadingHideAllState = true
    else
      L3_1 = _UPVALUE3_.SetPopTipsInGameVisibility
      L4_1 = "loading"
      L5_1 = true
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE3_.SetPopWindowInGameVisibility
      L4_1 = "loading"
      L5_1 = true
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE3_.SetPopButtonInGameVisibility
      L4_1 = "loading"
      L5_1 = true
      L3_1(L4_1, L5_1)
      L2_1.loadingHideAllState = false
    end
  elseif A0_1 == "GHS_Aiming" and A1_1 then
    L3_1 = Module
    L3_1 = L3_1.Guide
    L4_1 = L3_1
    L3_1 = L3_1.IsNewPlayerMatchFinish
    L3_1 = L3_1(L4_1)
    if not L3_1 then
      L3_1 = _UPVALUE1_
      L4_1 = "OnHUDStateChanged EnterAimState"
      L3_1(L4_1)
      L3_1 = _UPVALUE3_.DoSendGuideSpecLog
      L4_1 = _UPVALUE2_.ESpecCommonEventLogId
      L4_1 = L4_1.EnterAimState
      L3_1(L4_1)
    else
    end
  end
  L3_1 = _UPVALUE3_.IsSOLMode
  L3_1 = L3_1()
  if L3_1 and A0_1 == "GHS_LiveSpectate" then
    if A1_1 then
      L3_1 = L2_1.solDyingViewState
      if not L3_1 then
        L2_1.solDyingViewState = true
        L3_1 = {}
        L4_1 = DFHD_LUA
        if L4_1 == 1 then
          L4_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
          L5_1 = _UPVALUE2_.EGuideStage
          L5_1 = L5_1.solFirstDying
          L4_1 = L4_1(L5_1)
          if L4_1 then
            L4_1 = _UPVALUE4_
            L5_1 = L4_1
            L4_1 = L4_1.Get
            L4_1 = L4_1(L5_1)
            L5_1 = L4_1
            L4_1 = L4_1.GetGPCharacter
            L4_1 = L4_1(L5_1)
            if L4_1 then
              L6_1 = L4_1
              L5_1 = L4_1.IsCanBeRescue
              L7_1 = false
              L8_1 = true
              L9_1 = false
              L10_1 = false
              L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
              if L5_1 then
                L5_1 = table
                L5_1 = L5_1.insert
                L6_1 = L3_1
                L7_1 = _UPVALUE2_.TableGuideStageConfig
                L8_1 = _UPVALUE2_.EGuideStage
                L8_1 = L8_1.solFirstDying
                L7_1 = L7_1[L8_1]
                L5_1(L6_1, L7_1)
              end
            end
          end
        else
          L4_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
          L5_1 = _UPVALUE2_.EGuideStage
          L5_1 = L5_1.solFirstDying
          L4_1 = L4_1(L5_1)
          if L4_1 then
            L4_1 = _UPVALUE4_
            L5_1 = L4_1
            L4_1 = L4_1.Get
            L4_1 = L4_1(L5_1)
            L5_1 = L4_1
            L4_1 = L4_1.GetGPCharacter
            L4_1 = L4_1(L5_1)
            if L4_1 then
              L6_1 = L4_1
              L5_1 = L4_1.IsCanBeRescue
              L7_1 = false
              L8_1 = true
              L9_1 = false
              L10_1 = false
              L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
              if L5_1 then
                L5_1 = table
                L5_1 = L5_1.insert
                L6_1 = L3_1
                L7_1 = _UPVALUE2_.TableGuideStageConfig
                L8_1 = _UPVALUE2_.EGuideStage
                L8_1 = L8_1.solFirstDying
                L7_1 = L7_1[L8_1]
                L5_1(L6_1, L7_1)
              end
            end
          end
        end
        L4_1 = _UPVALUE3_.TryStartGuideStage
        L5_1 = L3_1
        L4_1(L5_1)
      end
    else
      L3_1 = L2_1.solDyingViewState
      if L3_1 then
        L2_1.solDyingViewState = false
      end
    end
  end
end

-- Original source =?, lines 2090-2096.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:DownloadForceByModuleName]
Recovered.LiteDownloadManager_DownloadForceByModuleName = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  if A1_1 ~= nil then
    L4_1 = A0_1
    L3_1 = A0_1.CheckModuleSizeInfo
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
    L3_1 = _ENV
    L4_1 = L3_1
    L3_1 = L3_1.StartDownloadForce
    L5_1 = A1_1
    L6_1 = A2_1
    L3_1(L4_1, L5_1, L6_1)
    _UPVALUE1_[A1_1] = 1
  end
end

-- Original source =?, lines 2098-2100.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:DownloadLazyByModuleName]
Recovered.LiteDownloadManager_DownloadLazyByModuleName = function(A0_1, A1_1)
end

-- Original source =?, lines 2098-2103.
-- First live path: PRIMARY.debug.registry[number:2385]
Recovered.recovered_function__L2098_2103 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = Module
  L3_1 = L3_1.GVoice
  L3_1 = L3_1.Config
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtOnGVoiceDevice
  L4_1 = L3_1
  L3_1 = L3_1.Invoke
  L5_1 = A0_1
  L6_1 = A1_1
  L7_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = Module
  L3_1 = L3_1.GVoice
  L3_1 = L3_1.Config
  L3_1 = L3_1.GCloudVoiceCompleteCode
  L3_1 = L3_1.GV_ON_DEVICE_EVENT_DEFAULTCHANGE
  if A0_1 == L3_1 then
    L3_1 = _UPVALUE1_.SelectDevice
    L4_1 = A1_1
    L5_1 = A2_1
    L3_1(L4_1, L5_1)
  end
end

-- Original source =?, lines 2102-2139.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CancelByModuleName]
Recovered.LiteDownloadManager_CancelByModuleName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  if A1_1 ~= nil then
    L2_1 = _ENV
    if L2_1 ~= nil then
      L2_1 = ModuleName
      if A1_1 == L2_1 then
        L2_1 = _ENV
        L3_1 = L2_1
        L2_1 = L2_1.SetStop
        L2_1(L3_1)
        L2_1 = _UPVALUE1_
        L3_1 = L2_1
        L2_1 = L2_1.StopAll
        L2_1(L3_1)
        _UPVALUE2_[A1_1] = 0
    end
    else
      L2_1 = -1
      L3_1 = 1
      L4_1 = _UPVALUE3_
      L4_1 = #L4_1
      L5_1 = 1
      for L6_1 = L3_1, L4_1, L5_1 do
        L7_1 = _UPVALUE3_[L6_1]
        L7_1 = L7_1.ModuleName
        if L7_1 == A1_1 then
          L2_1 = L6_1
        end
      end
      if 0 < L2_1 then
        L3_1 = _UPVALUE4_.table
        L3_1 = L3_1.remove
        L4_1 = _UPVALUE3_
        L5_1 = L2_1
        L3_1(L4_1, L5_1)
      end
      _UPVALUE2_[A1_1] = 0
    end
    L2_1 = A0_1.CachModuleToDownload
    if L2_1 ~= nil then
      L2_1 = A0_1.CachModuleToDownload
      L2_1 = #L2_1
      if 0 < L2_1 then
        L2_1 = -1
        L3_1 = 1
        L4_1 = A0_1.CachModuleToDownload
        L4_1 = #L4_1
        L5_1 = 1
        for L6_1 = L3_1, L4_1, L5_1 do
          L7_1 = A0_1.CachModuleToDownload
          L7_1 = L7_1[L6_1]
          if L7_1 == A1_1 then
            L2_1 = L6_1
          end
        end
        if 0 < L2_1 then
          L3_1 = _UPVALUE4_.table
          L3_1 = L3_1.remove
          L4_1 = A0_1.CachModuleToDownload
          L5_1 = L2_1
          L3_1(L4_1, L5_1)
          L3_1 = _UPVALUE5_
          L4_1 = "[LiteDownloadManager] CancelByModuleName remove cachtodownload:"
          L5_1 = A1_1
          L4_1 = L4_1 .. L5_1
          L3_1(L4_1)
        end
      end
    end
  end
end

-- Original source =?, lines 2108-2111.
-- First live path: PRIMARY.debug.registry[number:2387]
Recovered.recovered_function__L2108_2111 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = Module
  L2_1 = L2_1.GVoice
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.SetDeviceCount
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = Module
  L2_1 = L2_1.GVoice
  L2_1 = L2_1.Config
  L2_1 = L2_1.Events
  L2_1 = L2_1.evtOnGVoiceGetDeviceCount
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 2110-2110.
-- First live path: PRIMARY._G[string:Server][string:MatchServer][string:_fPreEnterGame].<upvalue:(*no name)>.<upvalue:callback>.<upvalue:(*no name)>.<upvalue:(*no name)>[string:Excutor]
Recovered.MatchServer_fPreEnterGame_Excutor = function()
  local L0_1, L1_1
end

-- Original source =?, lines 2111-2174.
-- First live path: PRIMARY._G[string:Server][string:MatchServer][string:_fPreEnterGame].<upvalue:(*no name)>.<upvalue:callback>.<upvalue:(*no name)>.<upvalue:(*no name)>[string:OnFulilledFuns][number:1].<upvalue:OnFulfilled>
Recovered.MatchServer_fPreEnterGame_OnFulilledFuns = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "MatchServer:_OnCSPrepareJoinMatchNtf gameplayConfigLevelLoadPromise"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Promise
  L2_1 = L1_1
  L1_1 = L1_1.NewIns

  function L3_1()
    local L0_2, L1_2
  end

  L1_1 = L1_1(L2_1, L3_1)
  L3_1 = L1_1
  L2_1 = L1_1.Then

  function L4_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L0_2 = _UPVALUE0_.UE
    L0_2 = L0_2.HUDStateManager
    L0_2 = L0_2.Get
    L1_2 = _UPVALUE0_.GetWorld
    L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2 = L1_2()
    L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
    L2_2 = L0_2
    L1_2 = L0_2.AddState
    L3_2 = _UPVALUE0_.UE
    L3_2 = L3_2.GameHUDSate
    L3_2 = L3_2.GHS_GlobalHideAllHUD
    L4_2 = false
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = _ENV
    L2_2 = "MatchServer:_OnCSPrepareJoinMatchNtf seamlessEntryPromise"
    L1_2(L2_2)
    L1_2 = _UPVALUE2_
    if L1_2 then
      L1_2 = _UPVALUE0_.Server
      L1_2 = L1_2.GuideServer
      L2_2 = L1_2
      L1_2 = L1_2.GetMatchCount
      L3_2 = _UPVALUE0_.MatchGameRule
      L3_2 = L3_2.SOLGameRule
      L1_2 = L1_2(L2_2, L3_2)
      L2_2 = _UPVALUE3_
      L3_2 = L2_2
      L2_2 = L2_2.Get
      L4_2 = _UPVALUE0_.GetWorld
      L4_2, L5_2, L6_2, L7_2 = L4_2()
      L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      L2_2.CurrentPlayedMatchNum = L1_2
      L2_2 = _UPVALUE3_
      L3_2 = L2_2
      L2_2 = L2_2.Get
      L4_2 = _UPVALUE0_.GetWorld
      L4_2, L5_2, L6_2, L7_2 = L4_2()
      L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      L2_2 = L2_2.bCanUseSeamlessTravelAfterLoadGameplayConfig
      _UPVALUE4_.UseSeamlessTravel = L2_2
      L2_2 = _UPVALUE3_.EnableNewSeamlessTravel
      L2_2 = L2_2()
      if L2_2 then
        L2_2 = _UPVALUE5_.ReadyToGame
        L3_2 = _UPVALUE0_.GetWorld
        L3_2 = L3_2()
        L4_2 = 999
        L5_2 = "QStage_999_1"
        L6_2 = 3
        L2_2(L3_2, L4_2, L5_2, L6_2)
      else
        L2_2 = _UPVALUE5_.RealMatchSucceed
        L3_2 = _UPVALUE0_.GetWorld
        L3_2 = L3_2()
        L4_2 = 999
        L5_2 = "QStage_999_1"
        L6_2 = 3
        L2_2(L3_2, L4_2, L5_2, L6_2)
      end
      L2_2 = _UPVALUE0_.LogAnalysisTool
      L2_2 = L2_2.DoSendBeginSeamlessLog
      L2_2()
      L2_2 = _UPVALUE4_.UseSeamlessTravel
      if L2_2 then
        L2_2 = _UPVALUE0_.UKismetSystemLibrary
        L2_2 = L2_2.ExecuteConsoleCommand
        L3_2 = _UPVALUE0_.GetGameInstance
        L3_2 = L3_2()
        L4_2 = "OpenWorld.PendingUnloadTimeLimit 0.01"
        L5_2 = nil
        L2_2(L3_2, L4_2, L5_2)
        L2_2 = _UPVALUE0_.Facade
        L2_2 = L2_2.LevelLoadManager
        L3_2 = L2_2
        L2_2 = L2_2.AsyncOperateStreamLevelsBySubStage
        L4_2 = _UPVALUE0_.ESubStage
        L4_2 = L4_2.HallMain
        L5_2 = false
        L6_2 = nil
        L7_2 = nil
        L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
        L2_2 = _UPVALUE0_.Timer
        L2_2 = L2_2.DelayCall
        L3_2 = 1
        
        function L4_2()
          local L0_3, L1_3, L2_3, L3_3
          L0_3 = _UPVALUE0_.UKismetSystemLibrary
          L0_3 = L0_3.ExecuteConsoleCommand
          L1_3 = _UPVALUE0_.GetGameInstance
          L1_3 = L1_3()
          L2_3 = "gc.ForceCollectGarbage"
          L3_3 = nil
          L0_3(L1_3, L2_3, L3_3)
        end
        
        L2_2(L3_2, L4_2)
        L2_2 = _UPVALUE0_.Timer
        L2_2 = L2_2.DelayCall
        L3_2 = 4
        
        function L4_2()
          local L0_3, L1_3, L2_3, L3_3
          L0_3 = _UPVALUE0_.UKismetSystemLibrary
          L0_3 = L0_3.ExecuteConsoleCommand
          L1_3 = _UPVALUE0_.GetGameInstance
          L1_3 = L1_3()
          L2_3 = "gc.ForceCollectGarbage"
          L3_3 = nil
          L0_3(L1_3, L2_3, L3_3)
        end
        
        L2_2(L3_2, L4_2)
      end
    end
    _UPVALUE4_._bSeamlessEntryPromiseCall = true
    L1_2 = _UPVALUE6_
    L2_2 = "MatchServer:OnCSPrepareJoinMatchNtf(), set _bSeamlessEntryPromiseCall:"
    L3_2 = _UPVALUE4_._bSeamlessEntryPromiseCall
    L4_2 = ", _bSeamlessEntrySquadPickFinish:"
    L5_2 = _UPVALUE4_._bSeamlessEntrySquadPickFinish
    L1_2(L2_2, L3_2, L4_2, L5_2)
    L1_2 = _UPVALUE4_._bSeamlessEntrySquadPickFinish
    if L1_2 then
      L1_2 = _UPVALUE3_.EnableNewSeamlessTravel
      L1_2 = L1_2()
      if L1_2 then
        L1_2 = _UPVALUE5_.NotifySeamlessGetOnReady
        L2_2 = _UPVALUE0_.GetWorld
        L2_2, L3_2, L4_2, L5_2, L6_2, L7_2 = L2_2()
        L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
        L1_2 = _ENV
        L2_2 = "MatchServer:OnCSPrepareJoinMatchNtf(), UDFMIrisEnterSubsystem.EnableNewSeamlessTravel() ,gameplayconfig finish, go to next Flow"
        L1_2(L2_2)
      else
        L1_2 = _UPVALUE3_
        L2_2 = L1_2
        L1_2 = L1_2.Get
        L3_2 = _UPVALUE0_.GetWorld
        L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2()
        L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
        L2_2 = L1_2
        L1_2 = L1_2.TrySwitchNextStage
        L1_2 = L1_2(L2_2)
        L2_2 = _ENV
        L3_2 = "MatchServer:OnCSPrepareJoinMatchNtf(), TrySwitchNextStage in gameplayconfig callback, result="
        L4_2 = L1_2
        L2_2(L3_2, L4_2)
      end
      L1_2 = _UPVALUE0_.Server
      L1_2 = L1_2.MatchServer
      L1_2 = L1_2.Events
      L1_2 = L1_2.evtRealBoarding
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L1_2(L2_2)
    end
  end

  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.Timer
  L2_1 = L2_1.DelayCall
  L3_1 = 0.01

  function L4_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_
    L1_2 = L0_2
    L0_2 = L0_2.Resolve
    L0_2(L1_2)
    L0_2 = _UPVALUE1_.Events
    L0_2 = L0_2.evtGameplayConfigLoaded
    L1_2 = L0_2
    L0_2 = L0_2.Invoke
    L0_2(L1_2)
    L0_2 = A0_1
    if L0_2 then
      L0_2 = A0_1
      L0_2()
    end
  end

  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 2113-2144.
-- First live path: PRIMARY._G[string:DFMGameHud_UKnifeSwitchHudView_OnHide_BS]
Recovered.DFMGameHud_UKnifeSwitchHudView_OnHide_BS = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = print
  L2_1 = "[KnifeSwitchHotfix][OnHide_BS] ENTER Self="
  L3_1 = tostring
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  L4_1 = " g_LookInputDisabled="
  L5_1 = tostring
  L6_1 = _UPVALUE1_
  L5_1 = L5_1(L6_1)
  L2_1 = L2_1 .. L3_1 .. L4_1 .. L5_1
  L1_1(L2_1)
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = logerror
    L2_1 = "[KnifeSwitchHotfix][OnHide_BS] early-return: SelfPtr invalid"
    L1_1(L2_1)
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = _UPVALUE1_
  if not L1_1 then
    L1_1 = print
    L2_1 = "[KnifeSwitchHotfix][OnHide_BS] skip: not currently disabled (idempotent)"
    L1_1(L2_1)
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = _UPVALUE2_
  L2_1 = A0_1
  L3_1 = false
  L4_1 = _UPVALUE3_
  L5_1 = "OnHide_BS"
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  if L1_1 then
    L2_1 = false
    _UPVALUE1_ = L2_1
    L2_1 = print
    L3_1 = "[KnifeSwitchHotfix][OnHide_BS] g_LookInputDisabled -> false"
    L2_1(L3_1)
  else
    L2_1 = false
    _UPVALUE1_ = L2_1
    L2_1 = logerror
    L3_1 = "[KnifeSwitchHotfix][OnHide_BS] TrySetIgnoreLookInput failed, "
    L4_1 = "but force g_LookInputDisabled -> false to avoid sticky state"
    L3_1 = L3_1 .. L4_1
    L2_1(L3_1)
  end
  L2_1 = MTFlag_PreProc
  return L2_1
end

-- Original source =?, lines 2119-2121.
-- First live path: PRIMARY.debug.registry[number:2389]
Recovered.recovered_function__L2119_2121 = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L5_1 = Module
  L5_1 = L5_1.GVoice
  L5_1 = L5_1.Config
  L5_1 = L5_1.Events
  L5_1 = L5_1.evtOnTextTranslated
  L6_1 = L5_1
  L5_1 = L5_1.Invoke
  L7_1 = A0_1
  L8_1 = A1_1
  L9_1 = A2_1
  L10_1 = A3_1
  L11_1 = A4_1
  L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
end

-- Original source =?, lines 2129-2143.
-- First live path: PRIMARY.debug.registry[number:2391]
Recovered.recovered_function__L2129_2143 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "GVoiceLogic._OnGVoiceApplicationActive bActive:"
  L3_1 = _UPVALUE1_.tostring
  L4_1 = A0_1
  L3_1, L4_1 = L3_1(L4_1)
  L1_1(L2_1, L3_1, L4_1)
  if A0_1 then
    L1_1 = _UPVALUE2_.ResumeVoiceEngine
    L1_1()
  else
    L1_1 = _UPVALUE2_.PauseVoiceEngine
    L1_1()
  end
  L1_1 = _UPVALUE2_._CheckBlueToothState
  L2_1 = A0_1
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.GVoice
  L1_1 = L1_1.Config
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtOnGVoiceApplicationActive
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.NetworkBusiness
  L2_1 = L1_1
  L1_1 = L1_1.OnApplicationActive
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  if A0_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.GCloudSDK
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.GetWebBrowserOpengingState
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = _UPVALUE1_.Module
      L1_1 = L1_1.GCloudSDK
      L1_1 = L1_1.Field
      L2_1 = L1_1
      L1_1 = L1_1.SetWebBrowserOpengingState
      L3_1 = false
      L1_1(L2_1, L3_1)
    end
  end
end

-- Original source =?, lines 2138-2154.
-- First live path: PRIMARY.debug.registry[number:1129]
Recovered.recovered_function__L2138_2154 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1._OnClientInventoryManagerInit
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1.CheckServerEnabled
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    return
  end
  L2_1 = _ENV
  L3_1 = "_OnInventoryClientInitialize"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1.ResetLootingServerData
  L2_1(L3_1)
  L2_1 = A0_1._cachedData
  L2_1.InvMgr = A1_1
  L2_1 = A0_1.DELAY_FETCH_PLAYER_ITEMS
  if L2_1 then
    L2_1 = _UPVALUE1_.LuaTickController
    L3_1 = L2_1
    L2_1 = L2_1.Get
    L2_1 = L2_1(L3_1)
    L3_1 = L2_1
    L2_1 = L2_1.RegisterTick
    L4_1 = A0_1
    L2_1(L3_1, L4_1)
  else
    L3_1 = A0_1
    L2_1 = A0_1.FetchPlayerItems
    L2_1(L3_1)
  end
  L3_1 = A0_1
  L2_1 = A0_1._TrySendNightVisionInfo
  L2_1(L3_1)
end

-- Original source =?, lines 2141-2149.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:DownloadByQuestID]
Recovered.LiteDownloadManager_DownloadByQuestID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV[A1_1]
  if L2_1 ~= nil then
    L4_1 = A0_1
    L3_1 = A0_1.IsDownloadedByQuestID
    L5_1 = A1_1
    L3_1 = L3_1(L4_1, L5_1)
    if L3_1 == false then
      L3_1 = _UPVALUE1_
      L4_1 = L3_1
      L3_1 = L3_1.StartDownload
      L5_1 = L2_1
      L3_1(L4_1, L5_1)
      _UPVALUE2_[L2_1] = 1
    end
  end
end

-- Original source =?, lines 2146-2155.
-- First live path: PRIMARY._G[string:GPGameplay_UModularWeaponMeshProxy_CreateDynamicSkeletalMeshComponent_BS]
Recovered.GPGameplay_UModularWeaponMeshProxy_CreateDynamicSkeletalMeshComponent_BS = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1)
  local L6_1, L7_1, L8_1, L9_1, L10_1
  L6_1 = A0_1.MainWeaponMeshSkeletalComponent
  L7_1 = isvalid
  L8_1 = L6_1
  L7_1 = L7_1(L8_1)
  if not L7_1 then
    L7_1 = logerror
    L8_1 = "[HotFix] GPGameplay_UModularWeaponMeshProxy_CreateDynamicSkeletalMeshComponent_BS return replace "
    L9_1 = tostring
    L10_1 = A4_1
    L9_1 = L9_1(L10_1)
    L8_1 = L8_1 .. L9_1
    L7_1(L8_1)
    L7_1 = nil
    L8_1 = MTFlag_Replace
    return L7_1, L8_1
  end
  L7_1 = nil
  L8_1 = MTFlag_PreProc
  return L7_1, L8_1
end

-- Original source =?, lines 2151-2158.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CancelByQuestID]
Recovered.LiteDownloadManager_CancelByQuestID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV[A1_1]
  if L2_1 ~= nil then
    L3_1 = _UPVALUE1_
    L4_1 = L3_1
    L3_1 = L3_1.StopAll
    L3_1(L4_1)
    _UPVALUE2_[L2_1] = 0
  end
end

-- Original source =?, lines 2160-2177.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CancelAll]
Recovered.LiteDownloadManager_CancelAll = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = _ENV
  if L1_1 ~= nil then
    L1_1 = _ENV
    L2_1 = L1_1
    L1_1 = L1_1.SetStop
    L1_1(L2_1)
    L1_1 = _ENV
    L2_1 = L1_1
    L1_1 = L1_1.RevertModule
    L1_1(L2_1)
    L1_1 = _UPVALUE1_
    L2_1 = "[LiteDownloadManager] CancelAll to RevertModule"
    L1_1(L2_1)
    L1_1 = ModuleName
    _UPVALUE2_[L1_1] = 0
  end
  L1_1 = _UPVALUE3_.pairs
  L2_1 = _UPVALUE2_
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    _UPVALUE2_[L4_1] = 0
  end
  L1_1 = _UPVALUE3_.table
  L1_1 = L1_1.empty
  L2_1 = _UPVALUE4_
  L1_1(L2_1)
  L1_1 = _UPVALUE5_
  L2_1 = L1_1
  L1_1 = L1_1.StopAll
  L1_1(L2_1)
  L1_1 = _UPVALUE1_
  L2_1 = "[LiteDownloadManager] CancelAll StopAll"
  L1_1(L2_1)
end

-- Original source =?, lines 2160-2288.
-- First live path: PRIMARY._G[string:SOL_UInteractorKnifeSwitchPawnAnimComponent_ClientBeginExecute_Implementation_BS]
Recovered.SOL_UInteractorKnifeSwitchPawnAnimComponent_ClientBeginExecute_Implementation_BS = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1
  L1_1 = print
  L2_1 = "[KnifeSwitchHotfix][ClientBeginExecute_BS] ENTER Self="
  L3_1 = tostring
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  L2_1 = L2_1 .. L3_1
  L1_1(L2_1)
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = logerror
    L2_1 = "[KnifeSwitchHotfix][ClientBeginExecute_BS] early-return: SelfPtr invalid"
    L1_1(L2_1)
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = nil
  L2_1 = pcall

  function L3_1()
    local L0_2, L1_2
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.GetOwner
    L0_2 = L0_2(L1_2)
    _UPVALUE0_ = L0_2
  end

  L2_1, L3_1 = L2_1(L3_1)
  if not L2_1 then
    L4_1 = logerror
    L5_1 = "[KnifeSwitchHotfix][ClientBeginExecute_BS] GetOwner pcall failed: "
    L6_1 = tostring
    L7_1 = L3_1
    L6_1 = L6_1(L7_1)
    L5_1 = L5_1 .. L6_1
    L4_1(L5_1)
    L4_1 = MTFlag_PreProc
    return L4_1
  end
  L4_1 = isvalid
  L5_1 = L1_1
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = logerror
    L5_1 = "[KnifeSwitchHotfix][ClientBeginExecute_BS] Owner invalid -> let native run"
    L4_1(L5_1)
    L4_1 = MTFlag_PreProc
    return L4_1
  end
  L4_1 = nil
  L5_1 = pcall

  function L6_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE1_.OperatingPlayerUin
    _UPVALUE0_ = L0_2
  end

  L5_1, L6_1 = L5_1(L6_1)
  if not L5_1 then
    L7_1 = logerror
    L8_1 = "[KnifeSwitchHotfix][ClientBeginExecute_BS] read Owner.OperatingPlayerUin pcall failed: "
    L9_1 = tostring
    L10_1 = L6_1
    L9_1 = L9_1(L10_1)
    L8_1 = L8_1 .. L9_1
    L7_1(L8_1)
    L7_1 = MTFlag_PreProc
    return L7_1
  end
  if L4_1 == nil then
    L7_1 = logerror
    L8_1 = "[KnifeSwitchHotfix][ClientBeginExecute_BS] OperatingPlayerUin is nil -> let native run"
    L7_1(L8_1)
    L7_1 = MTFlag_PreProc
    return L7_1
  end
  L7_1 = nil
  L8_1 = pcall

  function L9_1()
    local L0_2, L1_2
    L0_2 = A0_1.CachedCharacter
    _UPVALUE0_ = L0_2
  end

  L8_1, L9_1 = L8_1(L9_1)
  if not L8_1 then
    L10_1 = logerror
    L11_1 = "[KnifeSwitchHotfix][ClientBeginExecute_BS] read SelfPtr.CachedCharacter pcall failed: "
    L12_1 = tostring
    L13_1 = L9_1
    L12_1 = L12_1(L13_1)
    L11_1 = L11_1 .. L12_1
    L10_1(L11_1)
    L10_1 = MTFlag_PreProc
    return L10_1
  end
  L10_1 = isvalid
  L11_1 = L7_1
  L10_1 = L10_1(L11_1)
  if not L10_1 then
    L10_1 = print
    L11_1 = "[KnifeSwitchHotfix][ClientBeginExecute_BS] Character invalid -> let native run (will warn)"
    L10_1(L11_1)
    L10_1 = MTFlag_PreProc
    return L10_1
  end
  L10_1 = nil
  L11_1 = pcall

  function L12_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE1_
    L1_2 = L0_2
    L0_2 = L0_2.GetUin
    L0_2 = L0_2(L1_2)
    _UPVALUE0_ = L0_2
  end

  L11_1, L12_1 = L11_1(L12_1)
  if not L11_1 then
    L13_1 = logerror
    L14_1 = "[KnifeSwitchHotfix][ClientBeginExecute_BS] Character:GetUin pcall failed: "
    L15_1 = tostring
    L16_1 = L12_1
    L15_1 = L15_1(L16_1)
    L14_1 = L14_1 .. L15_1
    L13_1(L14_1)
    L13_1 = MTFlag_PreProc
    return L13_1
  end
  if L10_1 == nil then
    L13_1 = logerror
    L14_1 = "[KnifeSwitchHotfix][ClientBeginExecute_BS] CharacterUin is nil -> let native run"
    L13_1(L14_1)
    L13_1 = MTFlag_PreProc
    return L13_1
  end
  L13_1 = false
  L14_1 = ""
  if L4_1 == 0 then
    L13_1 = true
    L14_1 = "OperatingPlayerUin==0 (server already exited operation)"
  elseif L4_1 ~= L10_1 then
    L13_1 = true
    L15_1 = "OperatingPlayerUin("
    L16_1 = tostring
    L17_1 = L4_1
    L16_1 = L16_1(L17_1)
    L17_1 = ") ~= CharacterUin("
    L18_1 = tostring
    L19_1 = L10_1
    L18_1 = L18_1(L19_1)
    L19_1 = ") (occupied by another player)"
    L14_1 = L15_1 .. L16_1 .. L17_1 .. L18_1 .. L19_1
  end
  if L13_1 then
    L15_1 = logerror
    L16_1 = "[KnifeSwitchHotfix][ClientBeginExecute_BS] orphan RPC detected, SKIP native to prevent FPP triplet leak. "
    L17_1 = "Reason="
    L18_1 = L14_1
    L19_1 = ", Owner="
    L20_1 = tostring
    L21_1 = L1_1
    L20_1 = L20_1(L21_1)
    L21_1 = ", Character="
    L22_1 = tostring
    L23_1 = L7_1
    L22_1 = L22_1(L23_1)
    L23_1 = ", CharacterUin="
    L24_1 = tostring
    L25_1 = L10_1
    L24_1 = L24_1(L25_1)
    L25_1 = ", OperatingPlayerUin="
    L26_1 = tostring
    L27_1 = L4_1
    L26_1 = L26_1(L27_1)
    L16_1 = L16_1 .. L17_1 .. L18_1 .. L19_1 .. L20_1 .. L21_1 .. L22_1 .. L23_1 .. L24_1 .. L25_1 .. L26_1
    L15_1(L16_1)
    L15_1 = _UPVALUE1_
    L16_1 = A0_1
    L17_1 = "ClientBeginExecute_BS"
    L15_1 = L15_1(L16_1, L17_1)
    L16_1 = isvalid
    L17_1 = L15_1
    L16_1 = L16_1(L17_1)
    if L16_1 and L7_1 == L15_1 then
      L16_1 = nil
      L17_1 = pcall
      
      function L18_1()
        local L0_2, L1_2
        L0_2 = _UPVALUE1_.HUDName
        _UPVALUE0_ = L0_2
      end
      
      L17_1(L18_1)
      L17_1 = nil
      L18_1 = pcall
      
      function L19_1()
        local L0_2, L1_2
        L0_2 = _UPVALUE1_
        L1_2 = L0_2
        L0_2 = L0_2.GetController
        L0_2 = L0_2(L1_2)
        _UPVALUE0_ = L0_2
      end
      
      L18_1(L19_1)
      L18_1 = isvalid
      L19_1 = L17_1
      L18_1 = L18_1(L19_1)
      if L18_1 then
        L18_1 = nil
        L19_1 = pcall
        
        function L20_1()
          local L0_2, L1_2
          L0_2 = _UPVALUE1_
          L1_2 = L0_2
          L0_2 = L0_2.GetHUD
          L0_2 = L0_2(L1_2)
          _UPVALUE0_ = L0_2
        end
        
        L19_1(L20_1)
        L19_1 = isvalid
        L20_1 = L18_1
        L19_1 = L19_1(L20_1)
        if L19_1 and L16_1 ~= nil then
          L19_1 = pcall
          
          function L20_1()
            local L0_2, L1_2, L2_2, L3_2, L4_2
            L0_2 = _UPVALUE0_
            L1_2 = L0_2
            L0_2 = L0_2.RemoveHudOrState
            L2_2 = _UPVALUE1_
            L3_2 = false
            L4_2 = false
            L0_2(L1_2, L2_2, L3_2, L4_2)
          end
          
          L19_1, L20_1 = L19_1(L20_1)
          if not L19_1 then
            L21_1 = logerror
            L22_1 = "[KnifeSwitchHotfix][ClientBeginExecute_BS] RemoveHudOrState pcall failed: "
            L23_1 = tostring
            L24_1 = L20_1
            L23_1 = L23_1(L24_1)
            L22_1 = L22_1 .. L23_1
            L21_1(L22_1)
          else
            L21_1 = print
            L22_1 = "[KnifeSwitchHotfix][ClientBeginExecute_BS] RemoveHudOrState OK, HUDName="
            L23_1 = tostring
            L24_1 = L16_1
            L23_1 = L23_1(L24_1)
            L24_1 = " (orphan ShowPanel HUD cleaned up before Disable native)"
            L22_1 = L22_1 .. L23_1 .. L24_1
            L21_1(L22_1)
          end
        end
      end
    end
    L16_1 = MTFlag_Replace
    return L16_1
  end
  L15_1 = print
  L16_1 = "[KnifeSwitchHotfix][ClientBeginExecute_BS] healthy RPC, let native run. "
  L17_1 = "OperatingPlayerUin="
  L18_1 = tostring
  L19_1 = L4_1
  L18_1 = L18_1(L19_1)
  L19_1 = ", CharacterUin="
  L20_1 = tostring
  L21_1 = L10_1
  L20_1 = L20_1(L21_1)
  L16_1 = L16_1 .. L17_1 .. L18_1 .. L19_1 .. L20_1
  L15_1(L16_1)
  L15_1 = MTFlag_PreProc
  return L15_1
end

-- Original source =?, lines 2165-2168.
-- First live path: PRIMARY._G[string:GetOnHudInit]
Recovered.GetOnHudInit = function()
  local L0_1, L1_1
  L0_1 = require
  L1_1 = "DFM.BusinessEntrance.EntranceGlobalEvents"
  L0_1(L1_1)
  L0_1 = EntranceGlobalEvents
  L0_1 = L0_1.evtHudInit
  return L0_1
end

-- Original source =?, lines 2170-2173.
-- First live path: PRIMARY._G[string:GetOnLobbyBusinessInit]
Recovered.GetOnLobbyBusinessInit = function()
  local L0_1, L1_1
  L0_1 = require
  L1_1 = "DFM.BusinessEntrance.EntranceGlobalEvents"
  L0_1(L1_1)
  L0_1 = EntranceGlobalEvents
  L0_1 = L0_1.evtLobbyBusinessInit
  return L0_1
end

-- Original source =?, lines 2175-2178.
-- First live path: PRIMARY._G[string:GetOnLoginBusinessInit]
Recovered.GetOnLoginBusinessInit = function()
  local L0_1, L1_1
  L0_1 = require
  L1_1 = "DFM.BusinessEntrance.EntranceGlobalEvents"
  L0_1(L1_1)
  L0_1 = EntranceGlobalEvents
  L0_1 = L0_1.evtLoginBusinessInit
  return L0_1
end

-- Original source =?, lines 2176-2194.
-- First live path: PRIMARY._G[string:Server][string:MatchServer][string:_fPreEnterGame].<upvalue:(*no name)>.<upvalue:callback>.<upvalue:(*no name)>
Recovered.Server_MatchServer_fPreEnterGame = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "MatchServer:_OnCSPrepareJoinMatchNtf LoadGameplayConfig"
  L1_1(L2_1)

  function L1_1()
    local L0_2, L1_2, L2_2
    L0_2 = _ENV
    L1_2 = "MatchServer:_OnCSPrepareJoinMatchNtf Do GameplayConfigLoadedCallback"
    L0_2(L1_2)
    L0_2 = _UPVALUE1_._gameplayConfigLoadCompleteHandle
    if L0_2 then
      L0_2 = _UPVALUE2_
      L1_2 = L0_2
      L0_2 = L0_2.Get
      L2_2 = _UPVALUE3_.GetWorld
      L2_2 = L2_2()
      L0_2 = L0_2(L1_2, L2_2)
      L0_2 = L0_2.OnGameplayConfigLoadCompleteEvent
      L1_2 = L0_2
      L0_2 = L0_2.Remove
      L2_2 = _UPVALUE1_._gameplayConfigLoadCompleteHandle
      L0_2 = L0_2(L1_2, L2_2)
      _UPVALUE1_._gameplayConfigLoadCompleteHandle = L0_2
    end
    L0_2 = _UPVALUE3_.type
    L1_2 = A0_1
    L0_2 = L0_2(L1_2)
    L0_2 = L0_2 == "function" and L0_2
    A0_1 = L0_2
    L0_2 = _UPVALUE5_
    L1_2 = L0_2
    L0_2 = L0_2.Resolve
    L2_2 = A0_1
    L0_2(L1_2, L2_2)
  end

  L2_1 = _UPVALUE2_
  L3_1 = L2_1
  L2_1 = L2_1.Get
  L4_1 = _UPVALUE3_.GetWorld
  L4_1, L5_1 = L4_1()
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L2_1 = L2_1.bGameplayConfigLoadComplete
  if not L2_1 then
    L3_1 = _UPVALUE5_
    if L3_1 then
      goto lbl_22
    end
  end
  L3_1 = _ENV
  L4_1 = "MatchServer:_OnCSPrepareJoinMatchNtf GameplayConfigLoadedCallback"
  L3_1(L4_1)
  L3_1 = L1_1
  L3_1()
  goto lbl_35
  ::lbl_22::
  L3_1 = _ENV
  L4_1 = "MatchServer:_OnCSPrepareJoinMatchNtf OnGameplayConfigLoadCompleteEvent"
  L3_1(L4_1)
  L3_1 = _UPVALUE2_
  L4_1 = L3_1
  L3_1 = L3_1.Get
  L5_1 = _UPVALUE3_.GetWorld
  L5_1 = L5_1()
  L3_1 = L3_1(L4_1, L5_1)
  L3_1 = L3_1.OnGameplayConfigLoadCompleteEvent
  L4_1 = L3_1
  L3_1 = L3_1.Add
  L5_1 = L1_1
  L3_1 = L3_1(L4_1, L5_1)
  _UPVALUE1_._gameplayConfigLoadCompleteHandle = L3_1
  ::lbl_35::
end

-- Original source =?, lines 2179-2181.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ClearQuestToDownload]
Recovered.LiteDownloadManager_ClearQuestToDownload = function(A0_1)
  local L1_1
  A0_1.CachModuleToDownload = nil
end

-- Original source =?, lines 2183-2206.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CachQuestToDownload]
Recovered.LiteDownloadManager_CachQuestToDownload = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = A0_1.CachModuleToDownload
  if L1_1 ~= nil then
    L1_1 = A0_1.CachModuleToDownload
    L1_1 = #L1_1
    if 0 < L1_1 then
      return
    end
  end
  L1_1 = {}
  A0_1.CachModuleToDownload = L1_1
  L1_1 = _ENV
  if L1_1 ~= nil then
    L1_1 = DownloadStyle
    L2_1 = _UPVALUE1_.EDownloadStyle
    L2_1 = L2_1.Manual
    if L1_1 == L2_1 then
      L1_1 = _UPVALUE1_.table
      L1_1 = L1_1.insert
      L2_1 = A0_1.CachModuleToDownload
      L3_1 = ModuleName
      L1_1(L2_1, L3_1)
      L1_1 = _UPVALUE2_
      L2_1 = "[LiteDownloadManager] CachQuestToDownload, add curdownlaodQuest, moduleName:"
      L3_1 = ModuleName
      L2_1 = L2_1 .. L3_1
      L1_1(L2_1)
    end
  end
  L1_1 = _UPVALUE3_
  if L1_1 ~= nil then
    L1_1 = _UPVALUE3_
    L1_1 = #L1_1
    if 0 < L1_1 then
      L1_1 = _UPVALUE1_.pairs
      L2_1 = _UPVALUE3_
      L1_1, L2_1, L3_1 = L1_1(L2_1)
      for L4_1, L5_1 in L1_1, L2_1, L3_1 do
        L6_1 = L5_1.DownloadStyle
        L7_1 = _UPVALUE1_.EDownloadStyle
        L7_1 = L7_1.Manual
        if L6_1 == L7_1 then
          L6_1 = _UPVALUE1_.table
          L6_1 = L6_1.insert
          L7_1 = A0_1.CachModuleToDownload
          L8_1 = L5_1.ModuleName
          L6_1(L7_1, L8_1)
          L6_1 = _UPVALUE2_
          L7_1 = "[LiteDownloadManager] CachQuestToDownload, add moduleName:"
          L8_1 = L5_1.ModuleName
          L7_1 = L7_1 .. L8_1
          L6_1(L7_1)
        end
      end
    end
  end
end

-- Original source =?, lines 2189-2204.
-- First live path: PRIMARY.debug.registry[number:1127]
Recovered.recovered_function__L2189_2204 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.IsInOBMode
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    return
  end
  L2_1 = A0_1
  L1_1 = A0_1.IsUsingFastArrayReplication
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.IncrementalUpdateOBPlayerData
    L1_1(L2_1)
  else
    L1_1 = Facade
    L1_1 = L1_1.GameFlowManager
    L2_1 = L1_1
    L1_1 = L1_1.GetOBInvMgr
    L1_1 = L1_1(L2_1)
    L2_1 = isvalid
    L3_1 = L1_1
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L3_1 = A0_1
      L2_1 = A0_1._InitTargetSpace
      L4_1 = L1_1.InventoryRepData
      L4_1 = L4_1.SpaceRepData
      L6_1 = A0_1
      L5_1 = A0_1.GetSelfSlotGroup
      L5_1, L6_1 = L5_1(L6_1)
      L2_1(L3_1, L4_1, L5_1, L6_1)
    end
    L2_1 = Server
    L2_1 = L2_1.InventoryServer
    L3_1 = L2_1
    L2_1 = L2_1.CalculateLootingAllCarryItemsWeight
    L2_1(L3_1)
  end
end

-- Original source =?, lines 2200-2208.
-- First live path: PRIMARY.debug.registry[number:3894]
Recovered.recovered_function__L2200_2208 = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnLoadingViewVisible"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L0_1 = L0_1.loadingHideAllState
  if not L0_1 then
    L0_1 = _UPVALUE2_.SetPopTipsInGameVisibility
    L1_1 = "loading"
    L2_1 = false
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE2_.SetPopWindowInGameVisibility
    L1_1 = "loading"
    L2_1 = false
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE2_.SetPopButtonInGameVisibility
    L1_1 = "loading"
    L2_1 = false
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE1_.Module
    L0_1 = L0_1.Guide
    L0_1 = L0_1.Field
    L0_1.loadingHideAllState = true
  end
end

-- Original source =?, lines 2208-2362.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckWIFIDownloadQuests]
Recovered.LiteDownloadManager_CheckWIFIDownloadQuests = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1
  L2_1 = {}
  L3_1 = A0_1.CachModuleToDownload
  if L3_1 ~= nil then
    L3_1 = A0_1.CachModuleToDownload
    L3_1 = #L3_1
    if 0 < L3_1 then
      L3_1 = pairs
      L4_1 = A0_1.CachModuleToDownload
      L3_1, L4_1, L5_1 = L3_1(L4_1)
      for L6_1, L7_1 in L3_1, L4_1, L5_1 do
        L9_1 = A0_1
        L8_1 = A0_1.GetModuleStateByModuleName
        L10_1 = L7_1
        L8_1 = L8_1(L9_1, L10_1)
        L9_1 = EPufferDownloadState
        L9_1 = L9_1.Ready
        if L8_1 ~= L9_1 then
          L9_1 = table
          L9_1 = L9_1.insert
          L10_1 = L2_1
          L11_1 = L7_1
          L9_1(L10_1, L11_1)
          L9_1 = _UPVALUE1_
          L10_1 = "[LiteDownloadManager] CheckWIFIDownloadQuests, add CachModuleToDownload, moduleName:"
          L11_1 = L7_1
          L10_1 = L10_1 .. L11_1
          L9_1(L10_1)
        end
      end
    end
  end
  L3_1 = _UPVALUE2_.GetDownloadType
  L3_1 = L3_1()
  if L3_1 ~= 3 then
    L4_1 = true
    L5_1 = _UPVALUE3_.GetLauncherParamsByKey
    L6_1 = "openWIFIDownload"
    L5_1 = L5_1(L6_1)
    if L5_1 == "yes" then
      L6_1 = _UPVALUE1_
      L7_1 = "[LiteDownloadManager] CheckWIFIDownloadQuests , openWifiDownloadByLauncher."
      L6_1(L7_1)
    elseif L5_1 == "no" then
      L4_1 = false
    else
      L6_1 = _UPVALUE3_.IsShipping
      L6_1 = L6_1()
      if L6_1 == false then
        L4_1 = false
      end
    end
    L7_1 = A0_1
    L6_1 = A0_1.GetNetworkState
    L6_1 = L6_1(L7_1)
    if L3_1 == 1 and L6_1 ~= 1 then
      L7_1 = _UPVALUE1_
      L8_1 = "[LiteDownloadManager] CheckWIFIDownloadQuests , bDownloadType == 1  not wifi."
      L7_1(L8_1)
      L4_1 = false
    end
    L7_1 = _UPVALUE4_
    L8_1 = L7_1
    L7_1 = L7_1.GetDeviceFreeSpace
    L7_1 = L7_1(L8_1)
    L8_1 = _UPVALUE5_
    L8_1 = L7_1 / L8_1
    L9_1 = _UPVALUE6_
    if L8_1 < L9_1 then
      L9_1 = _UPVALUE1_
      L10_1 = "[LiteDownloadManager] CheckWIFIDownloadQuests , freespace check failed. spaceGB:"
      L11_1 = L8_1
      L10_1 = L10_1 .. L11_1
      L9_1(L10_1)
      L4_1 = false
    end
    L9_1 = _UPVALUE7_
    if L9_1 == -1 then
      L9_1 = _UPVALUE8_.Get
      L10_1 = GetWorld
      L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1 = L10_1()
      L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1)
      L9_1 = PLATFORM_IOS
      if L9_1 then
        L9_1 = _UPVALUE8_.GetDeviceLevelByQcc
        L10_1 = "level6"
        L9_1 = L9_1(L10_1)
        _UPVALUE7_ = L9_1
      else
        L9_1 = PLATFORM_ANDROID
        if L9_1 then
          L9_1 = _UPVALUE8_.GetDeviceLevelByQcc
          L10_1 = "level6"
          L9_1 = L9_1(L10_1)
          _UPVALUE7_ = L9_1
        else
          L9_1 = 4
          _UPVALUE7_ = L9_1
        end
      end
    end
    L9_1 = _UPVALUE1_
    L10_1 = "[LiteDownloadManager] CheckWIFIDownloadQuests , LITE_APMLevel:"
    L11_1 = _UPVALUE7_
    L10_1 = L10_1 .. L11_1
    L9_1(L10_1)
    L9_1 = _UPVALUE7_
    L10_1 = _UPVALUE9_
    if L9_1 <= L10_1 then
      L9_1 = _UPVALUE1_
      L10_1 = "[LiteDownloadManager] CheckWIFIDownloadQuests , LITE_APMLevel >= LITE_HD_WIFI_LOBBY_DOWNLOAD_MODEL_LEVEL."
      L9_1(L10_1)
      L4_1 = false
    end
    if L4_1 then
      L9_1 = 0
      L10_1 = nil
      if A1_1 == 1 then
        L10_1 = A0_1.SortedDownloadTable
        L11_1 = tonumber
        L12_1 = Server
        L12_1 = L12_1.HeroServer
        L13_1 = L12_1
        L12_1 = L12_1.GetCurUsedHeroFashionId
        L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1 = L12_1(L13_1)
        L11_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1)
        L9_1 = L11_1
        L11_1 = _UPVALUE1_
        L12_1 = "[LiteDownloadManager] CheckWIFIDownloadQuests use sol, needDownloadRoleID:"
        L13_1 = L9_1
        L12_1 = L12_1 .. L13_1
        L11_1(L12_1)
      else
        L10_1 = A0_1.SortedInMPDownloadTable
        L11_1 = tonumber
        L12_1 = Server
        L12_1 = L12_1.HeroServer
        L13_1 = L12_1
        L12_1 = L12_1.GetCurUsedHeroFashionId
        L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1 = L12_1(L13_1)
        L11_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1)
        L9_1 = L11_1
        L11_1 = _UPVALUE1_
        L12_1 = "[LiteDownloadManager] CheckWIFIDownloadQuests use mp, needDownloadRoleID:"
        L13_1 = L9_1
        L12_1 = L12_1 .. L13_1
        L11_1(L12_1)
      end
      L11_1 = 0
      L12_1 = 0
      L13_1 = pairs
      L14_1 = L10_1
      L13_1, L14_1, L15_1 = L13_1(L14_1)
      for L16_1, L17_1 in L13_1, L14_1, L15_1 do
        L18_1 = L17_1.TriggerStyle
        L19_1 = _UPVALUE10_
        if L18_1 == L19_1 then
          L18_1 = false
          L19_1 = L17_1.ModuleKey
          L21_1 = A0_1
          L20_1 = A0_1.IsHDDownloadStatus
          L20_1 = L20_1(L21_1)
          if L20_1 then
            L21_1 = A0_1
            L20_1 = A0_1.GetHDRuntimeNameByModuleName
            L22_1 = L17_1.ModuleKey
            L20_1 = L20_1(L21_1, L22_1)
            L19_1 = L20_1
            L21_1 = A0_1
            L20_1 = A0_1.IsDownloadedByModuleName
            L22_1 = L19_1
            L20_1 = L20_1(L21_1, L22_1)
            L18_1 = L20_1
          else
            L21_1 = A0_1
            L20_1 = A0_1.IsDownloadedByModuleName
            L22_1 = L17_1.ModuleKey
            L20_1 = L20_1(L21_1, L22_1)
            L18_1 = L20_1
          end
          L21_1 = A0_1
          L20_1 = A0_1.IsModuleShow
          L22_1 = L17_1.ModuleKey
          L20_1 = L20_1(L21_1, L22_1)
          L21_1 = L17_1.ModuleKey
          L22_1 = _UPVALUE11_
          if L21_1 ~= L22_1 then
            L21_1 = L17_1.ModuleKey
            L22_1 = _UPVALUE12_
            if L21_1 ~= L22_1 then
              goto lbl_191
            end
          end
          L20_1 = true
          ::lbl_191::
          L21_1 = L17_1.AutoDownloadTrigger
          L21_1 = L21_1 ~= nil
          L22_1 = _UPVALUE1_
          L23_1 = "[LiteDownloadManager] CheckWIFIDownloadQuests , check modulename:"
          L24_1 = L17_1.ModuleKey
          L25_1 = ", v.AutoDownloadTrigge:"
          L26_1 = tostring
          L27_1 = L17_1.AutoDownloadTrigger
          L26_1 = L26_1(L27_1)
          L23_1 = L23_1 .. L24_1 .. L25_1 .. L26_1
          L22_1(L23_1)
          if L18_1 == false and L20_1 and L21_1 then
            L23_1 = A0_1
            L22_1 = A0_1.GetNowSizeByModuleName
            L24_1 = L19_1
            L22_1 = L22_1(L23_1, L24_1)
            L24_1 = A0_1
            L23_1 = A0_1.GetTotalSizeByModuleName
            L25_1 = L19_1
            L23_1 = L23_1(L24_1, L25_1)
            L11_1 = L11_1 + L22_1
            L12_1 = L12_1 + L23_1
            L24_1 = L12_1 - L11_1
            L25_1 = _UPVALUE5_
            L24_1 = L24_1 / L25_1
            L25_1 = _UPVALUE6_
            L25_1 = L25_1 + L24_1
            if L8_1 > L25_1 then
              L25_1 = table
              L25_1 = L25_1.insert
              L26_1 = L2_1
              L27_1 = L19_1
              L25_1(L26_1, L27_1)
              L25_1 = _UPVALUE1_
              L26_1 = "[LiteDownloadManager] CheckWIFIDownloadQuests , check modulename:"
              L27_1 = L17_1.ModuleKey
              L26_1 = L26_1 .. L27_1
              L25_1(L26_1)
            else
              L25_1 = _UPVALUE1_
              L26_1 = "[LiteDownloadManager] CheckWIFIDownloadQuests , space not enough"
              L25_1(L26_1)
            end
          end
        end
      end
      L13_1 = IsBuildRegionCN
      L13_1 = L13_1()
      if L13_1 and L9_1 ~= nil and 0 < L9_1 then
        L14_1 = A0_1
        L13_1 = A0_1.GetDownloadCategary
        L15_1 = L9_1
        L13_1 = L13_1(L14_1, L15_1)
        L14_1 = _UPVALUE1_
        L15_1 = "[LiteDownloadManager] CheckWIFIDownloadQuests add roleModuleName:"
        L16_1 = L13_1
        L15_1 = L15_1 .. L16_1
        L14_1(L15_1)
        L15_1 = A0_1
        L14_1 = A0_1.GetModuleStateByModuleName
        L16_1 = L13_1
        L14_1 = L14_1(L15_1, L16_1)
        L15_1 = EPufferDownloadState
        L15_1 = L15_1.Ready
        if L14_1 ~= L15_1 then
          L15_1 = table
          L15_1 = L15_1.insert
          L16_1 = L2_1
          L17_1 = 1
          L18_1 = L13_1
          L15_1(L16_1, L17_1, L18_1)
        end
      end
      L13_1 = Facade
      L13_1 = L13_1.ConfigManager
      L14_1 = L13_1
      L13_1 = L13_1.GetBoolean
      L15_1 = "AutoBeginDownloadHD"
      L16_1 = false
      L13_1 = L13_1(L14_1, L15_1, L16_1)
      if L13_1 then
        L14_1 = _UPVALUE13_
        if L14_1 == nil then
          L15_1 = A0_1
          L14_1 = A0_1.RegisterHDDownloadCollection
          L14_1(L15_1)
        end
        L14_1 = _UPVALUE1_
        L15_1 = "[LiteDownloadManager] CheckWIFIDownloadQuests bNeedAutoDownloadHD:"
        L16_1 = _UPVALUE13_
        L15_1 = L15_1 .. L16_1
        L14_1(L15_1)
        L14_1 = table
        L14_1 = L14_1.insert
        L15_1 = L2_1
        L16_1 = 1
        L17_1 = _UPVALUE13_
        L14_1(L15_1, L16_1, L17_1)
      end
    end
  end
  L4_1 = #L2_1
  L5_1 = _UPVALUE14_
  L6_1 = "[LiteDownloadManager] CheckWIFIDownloadQuests , need_download_modules.count:"
  L7_1 = L4_1
  L6_1 = L6_1 .. L7_1
  L5_1(L6_1)
  if 0 < L4_1 then
    L6_1 = A0_1
    L5_1 = A0_1.CheckAndDownloadAll
    L7_1 = L2_1
    L8_1 = EDownloadTrigger
    L8_1 = L8_1.WIFTAuto
    L9_1 = EDownloadStyle
    L9_1 = L9_1.Auto
    L5_1(L6_1, L7_1, L8_1, L9_1)
  end
end

-- Original source =?, lines 2209-2214.
-- First live path: PRIMARY._G[string:Server][string:MatchServer][string:_fPreEnterGame].<upvalue:(*no name)>.<upvalue:callback>.<upvalue:(*no name)>
Recovered.Server_MatchServer_fPreEnterGame__L2209_2214 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = "MatchServer:OnCSPrepareJoinMatchNtf, PopAllUI"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.PopAllUI
  L2_1 = true
  L3_1 = true
  L4_1 = _UPVALUE1_.MapPopAllUIReason2Str
  L4_1 = L4_1.PrepareJoinMatchNtf
  L0_1(L1_1, L2_1, L3_1, L4_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.CloseAllPopUI
  L0_1(L1_1)
end

-- Original source =?, lines 2210-2218.
-- First live path: PRIMARY.debug.registry[number:3896]
Recovered.recovered_function__L2210_2218 = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnLoadingViewClosed"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L0_1 = L0_1.loadingHideAllState
  if L0_1 then
    L0_1 = _UPVALUE2_.SetPopTipsInGameVisibility
    L1_1 = "loading"
    L2_1 = true
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE2_.SetPopWindowInGameVisibility
    L1_1 = "loading"
    L2_1 = true
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE2_.SetPopButtonInGameVisibility
    L1_1 = "loading"
    L2_1 = true
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE1_.Module
    L0_1 = L0_1.Guide
    L0_1 = L0_1.Field
    L0_1.loadingHideAllState = false
  end
end

-- Original source =?, lines 2215-2238.
-- First live path: PRIMARY._G[string:Server][string:MatchServer][string:_fPreEnterGame].<upvalue:(*no name)>.<upvalue:callback>.<upvalue:(*no name)>
Recovered.Server_MatchServer_fPreEnterGame__L2215_2238 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = _ENV
  L0_1()
  L0_1 = _UPVALUE1_
  if L0_1 then
    L0_1 = _UPVALUE2_.Facade
    L0_1 = L0_1.UIManager
    L1_1 = L0_1
    L0_1 = L0_1.GetIsJumpRollbackTransition
    L0_1 = L0_1(L1_1)
    if L0_1 then
      L0_1 = _UPVALUE2_.Facade
      L0_1 = L0_1.UIManager
      L1_1 = L0_1
      L0_1 = L0_1.CommitTransition
      L2_1 = false
      L3_1 = nil
      L4_1 = nil
      L5_1 = _UPVALUE2_.ETransitionChangeReason
      L5_1 = L5_1.ProtoWaiting
      L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
      L0_1 = _UPVALUE2_.Facade
      L0_1 = L0_1.UIManager
      L1_1 = L0_1
      L0_1 = L0_1.SetIsJumpRollbackTransition
      L2_1 = false
      L0_1(L1_1, L2_1)
    end
  end
  L0_1 = _UPVALUE2_.Server
  L0_1 = L0_1.MatchServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtBeginSeamless
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  _UPVALUE3_._bIsSeamlessTravel = true
  _UPVALUE3_._bSeamlessEntrySquadPickFinish = true
  L0_1 = _UPVALUE4_
  L1_1 = "MatchServer:OnCSPrepareJoinMatchNtf, SquadPick Finish, SeamlessEntryPromiseCall="
  L2_1 = _UPVALUE3_._bSeamlessEntryPromiseCall
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE3_._bSeamlessEntryPromiseCall
  if L0_1 then
    L0_1 = _UPVALUE5_.EnableNewSeamlessTravel
    L0_1 = L0_1()
    if L0_1 then
      L0_1 = _UPVALUE6_.NotifySeamlessGetOnReady
      L1_1 = _UPVALUE2_.GetWorld
      L1_1, L2_1, L3_1, L4_1, L5_1 = L1_1()
      L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
      L0_1 = _UPVALUE4_
      L1_1 = "MatchServer:OnCSPrepareJoinMatchNtf(), UDFMIrisEnterSubsystem.EnableNewSeamlessTravel() , in squad pick finish, go to next Flow"
      L0_1(L1_1)
    else
      L0_1 = _UPVALUE5_
      L1_1 = L0_1
      L0_1 = L0_1.Get
      L2_1 = _UPVALUE2_.GetWorld
      L2_1, L3_1, L4_1, L5_1 = L2_1()
      L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
      L1_1 = L0_1
      L0_1 = L0_1.TrySwitchNextStage
      L0_1 = L0_1(L1_1)
      L1_1 = _UPVALUE4_
      L2_1 = "MatchServer:OnCSPrepareJoinMatchNtf(), TrySwitchNextStage, in squad pick finish, result="
      L3_1 = L0_1
      L1_1(L2_1, L3_1)
    end
    L0_1 = _UPVALUE2_.Server
    L0_1 = L0_1.MatchServer
    L0_1 = L0_1.Events
    L0_1 = L0_1.evtRealBoarding
    L1_1 = L0_1
    L0_1 = L0_1.Invoke
    L0_1(L1_1)
  end
  L0_1 = _UPVALUE2_.Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.EnterSubStage
  L2_1 = _UPVALUE2_.ESubStage
  L2_1 = L2_1.None
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 2239-2274.
-- First live path: PRIMARY._G[string:Server][string:MatchServer][string:_fPreEnterGame].<upvalue:(*no name)>.<upvalue:callback>
Recovered.Server_MatchServer_fPreEnterGame__L2239_2274 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = _ENV
  L2_1 = "MatchServer:OnCSPrepareJoinMatchNtf, fInternalPreEnterGame"
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.IsSeamlessTravelEnabled
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = _UPVALUE2_
    L1_1(L2_1)
  else
    L1_1 = _UPVALUE3_.Facade
    L1_1 = L1_1.GameFlowManager
    L2_1 = L1_1
    L1_1 = L1_1.EnterSubStage
    L3_1 = _UPVALUE3_.ESubStage
    L3_1 = L3_1.None
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE3_.CreateCallBack
    
    function L2_1(A0_2)
      local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
      L1_2 = _UPVALUE0_.Facade
      L1_2 = L1_2.UIManager
      L2_2 = L1_2
      L1_2 = L1_2.CommitTransition
      L3_2 = true
      L4_2 = nil
      L5_2 = nil
      L6_2 = _UPVALUE0_.ETransitionChangeReason
      L6_2 = L6_2.ProtoWaiting
      L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
      L1_2 = A0_2._isPlayEndCalledOnce
      if L1_2 then
        L1_2 = _UPVALUE1_
        L2_2 = "MatchServer:OnCSPrepareJoinMatchNtf, fPlayEndCallback is called once!!!"
        L1_2(L2_2)
        return
      end
      A0_2._isPlayEndCalledOnce = true
      L1_2 = _UPVALUE1_
      L2_2 = "MatchServer:OnCSPrepareJoinMatchNtf, fPlayEndCallback"
      L1_2(L2_2)
      A0_2._isSOLEventVideoPlayEnd = true
      L1_2 = A0_2._isReceivePlayerJoinMatch
      if L1_2 then
        L2_2 = A0_2
        L1_2 = A0_2.DoStartMatch
        L4_2 = A0_2
        L3_2 = A0_2.GetStartMatchInfo
        L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
        L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
      else
        L2_2 = A0_2
        L1_2 = A0_2.TrySwitchLoadingState
        L1_2(L2_2)
      end
      L1_2 = A0_2._fPlayEndDelayHandle
      if L1_2 then
        L1_2 = _UPVALUE0_.Timer
        L1_2 = L1_2.CancelDelay
        L2_2 = A0_2._fPlayEndDelayHandle
        L1_2(L2_2)
        A0_2._fPlayEndDelayHandle = nil
      end
    end
    
    L3_1 = A0_1
    L1_1 = L1_1(L2_1, L3_1)
    L2_1 = _UPVALUE3_.CreateCallBack
    
    function L3_1(A0_2, A1_2)
      local L2_2, L3_2, L4_2
      L2_2 = _ENV
      L3_2 = "MatchServer:OnCSPrepareJoinMatchNtf, fOnGetTotalTime"
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
      L2_2 = _UPVALUE1_.Timer
      L2_2 = L2_2.DelayCall
      L3_2 = A1_2 + 2
      L4_2 = _UPVALUE2_
      L2_2 = L2_2(L3_2, L4_2)
      A0_2._fPlayEndDelayHandle = L2_2
    end
    
    L4_1 = A0_1
    L2_1 = L2_1(L3_1, L4_1)
    L3_1 = _UPVALUE5_
    L3_1()
    A0_1._isPlayEndCalledOnce = false
    L3_1 = A0_1.Events
    L3_1 = L3_1.evtShowSOLEventVideoWidget
    L4_1 = L3_1
    L3_1 = L3_1.Invoke
    L5_1 = _UPVALUE6_.iris_event_ids
    L6_1 = L1_1
    L7_1 = L2_1
    L3_1(L4_1, L5_1, L6_1, L7_1)
  end
end

-- Original source =?, lines 2241-2322.
-- First live path: PRIMARY.debug.registry[number:1135]
Recovered.recovered_function__L2241_2322 = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L5_1 = A0_1
  L4_1 = A0_1.CheckServerEnabled
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    return
  end
  if A2_1 == 0 then
    return
  end
  L4_1 = _ENV
  L5_1 = "_OnClientPickupChanged"
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = A3_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
  L5_1 = A0_1
  L4_1 = A0_1.GetCurrentInteractorType
  L4_1 = L4_1(L5_1)
  L5_1 = _UPVALUE1_.EGamePickupType
  L5_1 = L5_1.NearbyPickups
  if L4_1 ~= L5_1 then
    L5_1 = _ENV
    L6_1 = "_OnClientPickupChanged discard if not in NearbyPickups view."
    L5_1(L6_1)
    return
  end
  L6_1 = A0_1
  L5_1 = A0_1.GetItemDataByGid
  L7_1 = A2_1
  L5_1 = L5_1(L6_1, L7_1)
  L6_1 = false
  if L5_1 then
    L7_1 = L5_1.InSlot
    if L7_1 then
      L7_1 = L5_1.InSlot
      L7_1 = L7_1.SlotType
      L8_1 = _UPVALUE1_.ESlotType
      L8_1 = L8_1.NearbyPickups
      if L7_1 == L8_1 then
        L6_1 = true
      end
    end
  end
  L7_1 = _UPVALUE1_.Server
  L7_1 = L7_1.InventoryServer
  L8_1 = L7_1
  L7_1 = L7_1.GetSlot
  L9_1 = _UPVALUE1_.ESlotType
  L9_1 = L9_1.NearbyPickups
  L10_1 = _UPVALUE1_.ESlotGroup
  L10_1 = L10_1.Nearby
  L7_1 = L7_1(L8_1, L9_1, L10_1)
  L8_1 = {}
  L8_1.bInternal = false
  L9_1 = {}
  L10_1 = _UPVALUE2_.Delete
  if A1_1 == L10_1 then
    if L6_1 then
      L10_1 = A0_1._nearbyPickupMapping
      L10_1[A2_1] = nil
      L8_1.item = L5_1
      L11_1 = L7_1
      L10_1 = L7_1.GetItemLocation
      L12_1 = L5_1
      L10_1 = L10_1(L11_1, L12_1)
      L8_1.OldLoc = L10_1
      L10_1 = _UPVALUE1_.PropChangeType
      L10_1 = L10_1.Del
      L8_1.Reason = L10_1
      L11_1 = L7_1
      L10_1 = L7_1.RemoveItem
      L12_1 = L5_1
      L10_1(L11_1, L12_1)
      L10_1 = _UPVALUE1_.table
      L10_1 = L10_1.insert
      L11_1 = L9_1
      L12_1 = L8_1
      L10_1(L11_1, L12_1)
    end
  else
    L10_1 = _UPVALUE2_.Add
    if A1_1 == L10_1 then
      if L6_1 then
        goto lbl_161
      end
      L10_1 = true
      L12_1 = A3_1
      L11_1 = A3_1.GetPickupItemInfo
      L11_1 = L11_1(L12_1)
      L12_1 = L11_1.AttachPosition
      L13_1 = _UPVALUE1_.ESlotType
      L13_1 = L13_1.ChestHanging
      if L12_1 ~= L13_1 then
        L12_1 = L11_1.AttachPosition
        L13_1 = _UPVALUE1_.ESlotType
        L13_1 = L13_1.Bag
        if L12_1 ~= L13_1 then
          goto lbl_102
        end
      end
      L12_1 = A3_1.IsEquipContainerEmpty
      if L12_1 then
        L13_1 = A3_1
        L12_1 = A3_1.IsEquipContainerEmpty
        L12_1 = L12_1(L13_1)
        if not L12_1 then
          L10_1 = false
        end
      end
      ::lbl_102::
      if L10_1 then
        L13_1 = A0_1
        L12_1 = A0_1._PreProcessNearbySlot
        L12_1(L13_1)
        L12_1 = A0_1._nearbyPickupMapping
        L12_1[A2_1] = A3_1
        L13_1 = A0_1
        L12_1 = A0_1._ObtainPropChange
        L14_1 = _UPVALUE1_.PropChangeType
        L14_1 = L14_1.Add
        L15_1 = L5_1
        L16_1 = L11_1
        L17_1 = _UPVALUE1_.ESlotGroup
        L17_1 = L17_1.Nearby
        L12_1 = L12_1(L13_1, L14_1, L15_1, L16_1, L17_1)
        L14_1 = A0_1
        L13_1 = A0_1._ProcessPropChange_Delete
        L15_1 = L12_1
        L16_1 = L9_1
        L13_1(L14_1, L15_1, L16_1)
        L14_1 = A0_1
        L13_1 = A0_1._ProcessPropChange_Add
        L15_1 = L12_1
        L16_1 = L9_1
        L17_1 = _UPVALUE1_.ESlotType
        L17_1 = L17_1.NearbyPickups
        L13_1(L14_1, L15_1, L16_1, L17_1)
        L14_1 = A0_1
        L13_1 = A0_1._FreePropChange
        L15_1 = L12_1
        L13_1(L14_1, L15_1)
        L14_1 = A0_1
        L13_1 = A0_1._PostProcessNearbySlot
        L13_1(L14_1)
      end
    else
      L10_1 = _UPVALUE2_.Modified
      if A1_1 == L10_1 and L6_1 then
        L11_1 = A0_1
        L10_1 = A0_1._PreProcessNearbySlot
        L10_1(L11_1)
        L10_1 = A0_1._nearbyPickupMapping
        L10_1[A2_1] = A3_1
        L11_1 = A3_1
        L10_1 = A3_1.GetPickupItemInfo
        L10_1 = L10_1(L11_1)
        L12_1 = L5_1
        L11_1 = L5_1.SetRawCppInfo
        L13_1 = L10_1
        L11_1(L12_1, L13_1)
        L8_1.item = L5_1
        L12_1 = L7_1
        L11_1 = L7_1.GetItemLocation
        L13_1 = L5_1
        L11_1 = L11_1(L12_1, L13_1)
        L8_1.NewLoc = L11_1
        L11_1 = _UPVALUE1_.PropChangeType
        L11_1 = L11_1.Modify
        L8_1.Reason = L11_1
        L11_1 = _UPVALUE1_.table
        L11_1 = L11_1.insert
        L12_1 = L9_1
        L13_1 = L8_1
        L11_1(L12_1, L13_1)
        L12_1 = A0_1
        L11_1 = A0_1._PostProcessNearbySlot
        L11_1(L12_1)
      end
    end
  end
  ::lbl_161::
  L10_1 = #L9_1
  if 0 < L10_1 then
    L10_1 = _ENV
    L11_1 = "_OnClientPickupChanged do refresh"
    L12_1 = A1_1
    L13_1 = A2_1
    L14_1 = A3_1
    L10_1(L11_1, L12_1, L13_1, L14_1)
    L11_1 = A0_1
    L10_1 = A0_1.AddPendingItemMoveEvents
    L12_1 = L9_1
    L10_1(L11_1, L12_1)
  end
end

-- Original source =?, lines 2275-2283.
-- First live path: PRIMARY.debug.registry[number:2383]
Recovered.recovered_function__L2275_2283 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = _ENV
  L3_1 = "GVoiceLogic._OnReportPlayer code:"
  L4_1 = _UPVALUE1_.tostring
  L5_1 = A0_1
  L4_1 = L4_1(L5_1)
  L5_1 = " info:"
  L6_1 = _UPVALUE1_.tostring
  L7_1 = A1_1
  L6_1, L7_1 = L6_1(L7_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 2294-2360.
-- First live path: PRIMARY._G[string:SOL_UInteractorKnifeSwitchPawnAnimComponent_PlayStartAnimation_BS]
Recovered.SOL_UInteractorKnifeSwitchPawnAnimComponent_PlayStartAnimation_BS = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = logerror
    L2_1 = "[KnifeSwitchHotfix][PlayStartAnimation_BS] early-return: SelfPtr invalid"
    L1_1(L2_1)
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = nil
  L2_1 = pcall

  function L3_1()
    local L0_2, L1_2
    L0_2 = A0_1.CachedOperator
    _UPVALUE0_ = L0_2
  end

  L2_1, L3_1 = L2_1(L3_1)
  if not L2_1 then
    L4_1 = logerror
    L5_1 = "[KnifeSwitchHotfix][PlayStartAnimation_BS] read CachedOperator pcall failed: "
    L6_1 = tostring
    L7_1 = L3_1
    L6_1 = L6_1(L7_1)
    L5_1 = L5_1 .. L6_1
    L4_1(L5_1)
    L4_1 = MTFlag_PreProc
    return L4_1
  end
  L4_1 = isvalid
  L5_1 = L1_1
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = MTFlag_PreProc
    return L4_1
  end
  L4_1 = nil
  L5_1 = pcall

  function L6_1()
    local L0_2, L1_2
    L0_2 = A0_1.CachedCharacter
    _UPVALUE0_ = L0_2
  end

  L5_1, L6_1 = L5_1(L6_1)
  if not L5_1 then
    L7_1 = logerror
    L8_1 = "[KnifeSwitchHotfix][PlayStartAnimation_BS] read CachedCharacter pcall failed: "
    L9_1 = tostring
    L10_1 = L6_1
    L9_1 = L9_1(L10_1)
    L8_1 = L8_1 .. L9_1
    L7_1(L8_1)
    L7_1 = MTFlag_PreProc
    return L7_1
  end
  if L1_1 == L4_1 then
    L7_1 = print
    L8_1 = "[KnifeSwitchHotfix][PlayStartAnimation_BS] same operator re-entering, skip cleanup. Op="
    L9_1 = tostring
    L10_1 = L1_1
    L9_1 = L9_1(L10_1)
    L8_1 = L8_1 .. L9_1
    L7_1(L8_1)
    L7_1 = MTFlag_PreProc
    return L7_1
  end
  L7_1 = print
  L8_1 = "[KnifeSwitchHotfix][PlayStartAnimation_BS] residual CachedOperator detected (cross-operator). "
  L9_1 = "CachedOperator="
  L10_1 = tostring
  L11_1 = L1_1
  L10_1 = L10_1(L11_1)
  L11_1 = ", CachedCharacter="
  L12_1 = tostring
  L13_1 = L4_1
  L12_1 = L12_1(L13_1)
  L8_1 = L8_1 .. L9_1 .. L10_1 .. L11_1 .. L12_1
  L7_1(L8_1)
  L7_1 = nil
  L8_1 = pcall

  function L9_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE1_
    L1_2 = L0_2
    L0_2 = L0_2.GetUin
    L0_2 = L0_2(L1_2)
    _UPVALUE0_ = L0_2
  end

  L8_1(L9_1)
  L8_1 = nil
  L9_1 = isvalid
  L10_1 = L4_1
  L9_1 = L9_1(L10_1)
  if L9_1 then
    L9_1 = pcall
    
    function L10_1()
      local L0_2, L1_2
      L0_2 = _UPVALUE1_
      L1_2 = L0_2
      L0_2 = L0_2.GetUin
      L0_2 = L0_2(L1_2)
      _UPVALUE0_ = L0_2
    end
    
    L9_1(L10_1)
  end
  L9_1 = logerror
  L10_1 = "[KnifeSwitchHotfix][PlayStartAnimation_BS] force OnEndAnimFinished for previous operator. "
  L11_1 = "PrevUin="
  L12_1 = tostring
  L13_1 = L7_1
  L12_1 = L12_1(L13_1)
  L13_1 = ", NewUin="
  L14_1 = tostring
  L15_1 = L8_1
  L14_1 = L14_1(L15_1)
  L10_1 = L10_1 .. L11_1 .. L12_1 .. L13_1 .. L14_1
  L9_1(L10_1)
  L9_1 = pcall

  function L10_1()
    local L0_2, L1_2
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.OnEndAnimFinished
    L0_2(L1_2)
  end

  L9_1, L10_1 = L9_1(L10_1)
  if not L9_1 then
    L11_1 = logerror
    L12_1 = "[KnifeSwitchHotfix][PlayStartAnimation_BS] OnEndAnimFinished pcall failed: "
    L13_1 = tostring
    L14_1 = L10_1
    L13_1 = L13_1(L14_1)
    L12_1 = L12_1 .. L13_1
    L11_1(L12_1)
  else
    L11_1 = print
    L12_1 = "[KnifeSwitchHotfix][PlayStartAnimation_BS] OnEndAnimFinished invoked OK, residual cleared."
    L11_1(L12_1)
  end
  L11_1 = MTFlag_PreProc
  return L11_1
end

-- Original source =?, lines 2318-2321.
-- First live path: PRIMARY._G[string:Server][string:MatchServer][string:_fPreEnterGame]
Recovered.Server_MatchServer_fPreEnterGame__L2318_2321 = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "MatchServer:OnCSPrepareJoinMatchNtf, fPreEnterGame SOL"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_
  L0_1()
end

-- Original source =?, lines 2324-2341.
-- First live path: PRIMARY.debug.registry[number:1131]
Recovered.recovered_function__L2324_2341 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = isvalid
  L3_1 = A1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    return
  end
  L3_1 = A0_1
  L2_1 = A0_1.GetCurrentInteractorType
  L2_1 = L2_1(L3_1)
  if L2_1 == nil then
    L3_1 = A1_1
    L2_1 = A1_1.GetPickupItemInfo
    L2_1 = L2_1(L3_1)
    L3_1 = L2_1.ItemGid
    L5_1 = A0_1
    L4_1 = A0_1.GetItemDataByGid
    L6_1 = L3_1
    L4_1 = L4_1(L5_1, L6_1)
    if L4_1 then
      L5_1 = L4_1.InSlot
      if L5_1 then
        L5_1 = L4_1.InSlot
        L5_1 = L5_1.SlotType
        L6_1 = ESlotType
        L6_1 = L6_1.NearbyPickups
        if L5_1 == L6_1 then
          L6_1 = A0_1
          L5_1 = A0_1.GetChangeType
          L7_1 = L4_1
          L8_1 = L2_1
          L9_1 = ESlotGroup
          L9_1 = L9_1.Nearby
          L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1)
          L6_1 = PropChangeType
          L6_1 = L6_1.PropChangeNone
          if L5_1 ~= L6_1 then
            L7_1 = A0_1
            L6_1 = A0_1._ObtainPropChange
            L8_1 = L5_1
            L9_1 = L4_1
            L10_1 = L2_1
            L11_1 = ESlotGroup
            L11_1 = L11_1.Nearby
            L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1)
            L8_1 = A0_1
            L7_1 = A0_1._ProcessPropChangeList
            L9_1 = {}
            L10_1 = L6_1
            L9_1[1] = L10_1
            L7_1(L8_1, L9_1)
            L8_1 = A0_1
            L7_1 = A0_1._FreePropChange
            L9_1 = L6_1
            L7_1(L8_1, L9_1)
          end
        end
      end
    end
  end
end

-- Original source =?, lines 2364-2443.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckAndDownloadAll]
Recovered.LiteDownloadManager_CheckAndDownloadAll = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  if A1_1 ~= nil then
    L4_1 = #A1_1
    if not (L4_1 <= 0) then
      goto lbl_7
    end
  end
  do return end
  ::lbl_7::
  if A2_1 == nil then
    L4_1 = EDownloadTrigger
    A2_1 = L4_1.None
  end
  if A3_1 == nil then
    L4_1 = EDownloadStyle
    A3_1 = L4_1.Manual
  end
  L4_1 = table
  L4_1 = L4_1.empty
  L5_1 = _UPVALUE1_
  L4_1(L5_1)
  L4_1 = _UPVALUE2_
  if L4_1 ~= nil then
    L4_1 = _UPVALUE2_.ModuleName
    _UPVALUE3_ = L4_1
  else
    L4_1 = nil
    _UPVALUE3_ = L4_1
  end
  L4_1 = pairs
  L5_1 = _UPVALUE4_
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = _UPVALUE3_
    if L7_1 ~= L9_1 then
      _UPVALUE4_[L7_1] = 0
    end
  end
  L4_1 = false
  L6_1 = A0_1
  L5_1 = A0_1.GetModuleStateByModuleName
  L7_1 = _UPVALUE5_
  L5_1 = L5_1(L6_1, L7_1)
  L6_1 = EPufferDownloadState
  L6_1 = L6_1.Ready
  if L5_1 ~= L6_1 then
    L6_1 = table
    L6_1 = L6_1.insert
    L7_1 = A1_1
    L8_1 = 1
    L9_1 = _UPVALUE5_
    L6_1(L7_1, L8_1, L9_1)
    L4_1 = true
    L6_1 = _UPVALUE6_
    L7_1 = "[LiteDownloadManager] CheckAndDownloadAll add BaseModule:"
    L8_1 = _UPVALUE5_
    L7_1 = L7_1 .. L8_1
    L6_1(L7_1)
  end
  L7_1 = A0_1
  L6_1 = A0_1.GetModuleStateByModuleName
  L8_1 = _UPVALUE7_
  L6_1 = L6_1(L7_1, L8_1)
  L7_1 = EPufferDownloadState
  L7_1 = L7_1.Ready
  if L6_1 ~= L7_1 then
    L7_1 = table
    L7_1 = L7_1.insert
    L8_1 = A1_1
    L9_1 = 1
    L10_1 = _UPVALUE7_
    L7_1(L8_1, L9_1, L10_1)
    L4_1 = true
    L7_1 = _UPVALUE6_
    L8_1 = "[LiteDownloadManager] CheckAndDownloadAll add BaseModule_SOL"
    L7_1(L8_1)
  end
  L8_1 = A0_1
  L7_1 = A0_1.GetModuleStateByModuleName
  L9_1 = _UPVALUE8_
  L7_1 = L7_1(L8_1, L9_1)
  L8_1 = EPufferDownloadState
  L8_1 = L8_1.Ready
  if L7_1 ~= L8_1 then
    L8_1 = table
    L8_1 = L8_1.insert
    L9_1 = A1_1
    L10_1 = 1
    L11_1 = _UPVALUE8_
    L8_1(L9_1, L10_1, L11_1)
    L4_1 = true
    L8_1 = _UPVALUE6_
    L9_1 = "[LiteDownloadManager] CheckAndDownloadAll add BaseModule_MP"
    L8_1(L9_1)
  end
  if L4_1 then
    L8_1 = os
    L8_1 = L8_1.clock
    L8_1 = L8_1()
    L9_1 = A0_1._lastShaderNeedWaitInvokeTime
    if L9_1 then
      L9_1 = A0_1._lastShaderNeedWaitInvokeTime
      L9_1 = L8_1 - L9_1
      if not (2 <= L9_1) then
        goto lbl_110
      end
    end
    A0_1._lastShaderNeedWaitInvokeTime = L8_1
    L9_1 = Module
    L9_1 = L9_1.LitePackage
    L9_1 = L9_1.Config
    L9_1 = L9_1.evtNowDownloadShaderNeedWait
    L10_1 = L9_1
    L9_1 = L9_1.Invoke
    L9_1(L10_1)
  end
  ::lbl_110::
  L8_1 = ipairs
  L9_1 = A1_1
  L8_1, L9_1, L10_1 = L8_1(L9_1)
  for L11_1, L12_1 in L8_1, L9_1, L10_1 do
    L13_1 = _UPVALUE3_
    if L12_1 ~= L13_1 then
      _UPVALUE4_[L12_1] = 2
      L13_1 = _UPVALUE9_
      L14_1 = L13_1
      L13_1 = L13_1.New
      L15_1 = A0_1
      L16_1 = L12_1
      L13_1 = L13_1(L14_1, L15_1, L16_1)
      L15_1 = L13_1
      L14_1 = L13_1.SetQuestCombine
      L16_1 = true
      L14_1(L15_1, L16_1)
      L15_1 = L13_1
      L14_1 = L13_1.SetDownloadTriggle
      L16_1 = A2_1
      L14_1(L15_1, L16_1)
      L15_1 = L13_1
      L14_1 = L13_1.SetDownloadStyle
      L16_1 = A3_1
      L14_1(L15_1, L16_1)
      L14_1 = table
      L14_1 = L14_1.insert
      L15_1 = _UPVALUE1_
      L16_1 = L13_1
      L14_1(L15_1, L16_1)
    end
  end
  L8_1 = A1_1[1]
  L9_1 = _UPVALUE3_
  if L9_1 == nil then
    L10_1 = A0_1
    L9_1 = A0_1.RunQuestCheck
    L9_1(L10_1)
  else
    L9_1 = _UPVALUE3_
    if L8_1 ~= L9_1 then
      L9_1 = _UPVALUE2_
      if L9_1 ~= nil then
        L9_1 = _UPVALUE2_
        L10_1 = L9_1
        L9_1 = L9_1.SetStop
        L9_1(L10_1)
      end
      L9_1 = _UPVALUE10_
      L10_1 = L9_1
      L9_1 = L9_1.StopAll
      L9_1(L10_1)
    end
  end
end

-- Original source =?, lines 2366-2480.
-- First live path: PRIMARY._G[string:SOL_AInteractor_KnifeSwitch_OnNetReconnectSuccess_BS]
Recovered.SOL_AInteractor_KnifeSwitch_OnNetReconnectSuccess_BS__L2366_2480 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
  L1_1 = logerror
  L2_1 = "[KnifeSwitchHotfix][OnNetReconnectSuccess_BS] Enter HotFix"
  L1_1(L2_1)
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = logerror
    L2_1 = "[KnifeSwitchHotfix][OnNetReconnectSuccess_BS] early-return: SelfPtr invalid"
    L1_1(L2_1)
    L1_1 = MTFlag_PreProc
    return L1_1
  end
  L1_1 = nil
  L2_1 = pcall

  function L3_1()
    local L0_2, L1_2
    L0_2 = A0_1.OperatingPlayerUin
    _UPVALUE0_ = L0_2
  end

  L2_1(L3_1)
  L2_1 = nil
  L3_1 = pcall

  function L4_1()
    local L0_2, L1_2
    L0_2 = A0_1.bIsSwitcherOn
    _UPVALUE0_ = L0_2
  end

  L3_1(L4_1)
  L3_1 = nil
  L4_1 = pcall

  function L5_1()
    local L0_2, L1_2
    L0_2 = A0_1.KnifeSwitchPawnAnimComp
    _UPVALUE0_ = L0_2
  end

  L4_1, L5_1 = L4_1(L5_1)
  if not L4_1 then
    L6_1 = logerror
    L7_1 = "[KnifeSwitchHotfix][OnNetReconnectSuccess_BS] read KnifeSwitchPawnAnimComp pcall failed: "
    L8_1 = tostring
    L9_1 = L5_1
    L8_1 = L8_1(L9_1)
    L7_1 = L7_1 .. L8_1
    L6_1(L7_1)
    L6_1 = MTFlag_PreProc
    return L6_1
  end
  L6_1 = isvalid
  L7_1 = L3_1
  L6_1 = L6_1(L7_1)
  if not L6_1 then
    L6_1 = MTFlag_PreProc
    return L6_1
  end
  L6_1 = nil
  L7_1 = pcall

  function L8_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE1_.CachedOperator
    _UPVALUE0_ = L0_2
  end

  L7_1, L8_1 = L7_1(L8_1)
  if not L7_1 then
    L9_1 = logerror
    L10_1 = "[KnifeSwitchHotfix][OnNetReconnectSuccess_BS] read CachedOperator pcall failed: "
    L11_1 = tostring
    L12_1 = L8_1
    L11_1 = L11_1(L12_1)
    L10_1 = L10_1 .. L11_1
    L9_1(L10_1)
    L9_1 = MTFlag_PreProc
    return L9_1
  end
  L9_1 = isvalid
  L10_1 = L6_1
  L9_1 = L9_1(L10_1)
  if not L9_1 then
    L9_1 = MTFlag_PreProc
    return L9_1
  end
  L9_1 = _UPVALUE1_
  L10_1 = A0_1
  L11_1 = "OnNetReconnectSuccess_BS"
  L9_1 = L9_1(L10_1, L11_1)
  L10_1 = isvalid
  L11_1 = L9_1
  L10_1 = L10_1(L11_1)
  if not L10_1 then
    L10_1 = MTFlag_PreProc
    return L10_1
  end
  if L6_1 ~= L9_1 then
    L10_1 = MTFlag_PreProc
    return L10_1
  end
  L10_1 = logerror
  L11_1 = "[KnifeSwitchHotfix][OnNetReconnectSuccess_BS] residual CachedOperator==LocalPawn detected, "
  L12_1 = "force OnEndAnimFinished to clean FPP triplet locally. "
  L13_1 = "OperatingPlayerUin="
  L14_1 = tostring
  L15_1 = L1_1
  L14_1 = L14_1(L15_1)
  L15_1 = ", bIsSwitcherOn="
  L16_1 = tostring
  L17_1 = L2_1
  L16_1 = L16_1(L17_1)
  L17_1 = ", CachedOperator="
  L18_1 = tostring
  L19_1 = L6_1
  L18_1 = L18_1(L19_1)
  L11_1 = L11_1 .. L12_1 .. L13_1 .. L14_1 .. L15_1 .. L16_1 .. L17_1 .. L18_1
  L10_1(L11_1)
  L10_1 = pcall

  function L11_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_
    L1_2 = L0_2
    L0_2 = L0_2.OnEndAnimFinished
    L0_2(L1_2)
  end

  L10_1, L11_1 = L10_1(L11_1)
  if not L10_1 then
    L12_1 = logerror
    L13_1 = "[KnifeSwitchHotfix][OnNetReconnectSuccess_BS] OnEndAnimFinished pcall failed: "
    L14_1 = tostring
    L15_1 = L11_1
    L14_1 = L14_1(L15_1)
    L13_1 = L13_1 .. L14_1
    L12_1(L13_1)
    L12_1 = MTFlag_PreProc
    return L12_1
  end
  L12_1 = print
  L13_1 = "[KnifeSwitchHotfix][OnNetReconnectSuccess_BS] OnEndAnimFinished invoked OK, "
  L14_1 = "FPP triplet cleaned locally, native will continue (PreProc)."
  L13_1 = L13_1 .. L14_1
  L12_1(L13_1)
  L12_1 = nil
  L13_1 = pcall

  function L14_1()
    local L0_2, L1_2
    L0_2 = A0_1.HUDName
    _UPVALUE0_ = L0_2
  end

  L13_1(L14_1)
  L13_1 = nil
  L14_1 = pcall

  function L15_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE1_
    L1_2 = L0_2
    L0_2 = L0_2.GetController
    L0_2 = L0_2(L1_2)
    _UPVALUE0_ = L0_2
  end

  L14_1(L15_1)
  L14_1 = isvalid
  L15_1 = L13_1
  L14_1 = L14_1(L15_1)
  if L14_1 and L12_1 ~= nil then
    L14_1 = nil
    L15_1 = pcall
    
    function L16_1()
      local L0_2, L1_2
      L0_2 = _UPVALUE1_
      L1_2 = L0_2
      L0_2 = L0_2.GetHUD
      L0_2 = L0_2(L1_2)
      _UPVALUE0_ = L0_2
    end
    
    L15_1(L16_1)
    L15_1 = isvalid
    L16_1 = L14_1
    L15_1 = L15_1(L16_1)
    if L15_1 then
      L15_1 = pcall
      
      function L16_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2
        L0_2 = _UPVALUE0_
        L1_2 = L0_2
        L0_2 = L0_2.RemoveHudOrState
        L2_2 = _UPVALUE1_
        L3_2 = false
        L4_2 = false
        L0_2(L1_2, L2_2, L3_2, L4_2)
      end
      
      L15_1, L16_1 = L15_1(L16_1)
      if not L15_1 then
        L17_1 = logerror
        L18_1 = "[KnifeSwitchHotfix][OnNetReconnectSuccess_BS] RemoveHudOrState pcall failed: "
        L19_1 = tostring
        L20_1 = L16_1
        L19_1 = L19_1(L20_1)
        L18_1 = L18_1 .. L19_1
        L17_1(L18_1)
      else
        L17_1 = print
        L18_1 = "[KnifeSwitchHotfix][OnNetReconnectSuccess_BS] RemoveHudOrState OK, HUDName="
        L19_1 = tostring
        L20_1 = L12_1
        L19_1 = L19_1(L20_1)
        L18_1 = L18_1 .. L19_1
        L17_1(L18_1)
      end
    end
  end
  L14_1 = MTFlag_PreProc
  return L14_1
end

-- Original source =?, lines 2422-2440.
-- First live path: PRIMARY.debug.registry[number:1123]
Recovered.recovered_function__L2422_2440 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = A0_1
  L2_1 = A0_1.CheckServerEnabled
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    return
  end
  L3_1 = A0_1
  L2_1 = A0_1.GetCurrentInteractingBox
  L2_1 = L2_1(L3_1)
  L3_1 = isvalid
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    return
  end
  L3_1 = L2_1.InventoryGID
  if L3_1 ~= A1_1 then
    return
  end
  L4_1 = A0_1
  L3_1 = A0_1.GetSlotGroupByLootObj
  L5_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1)
  L5_1 = A0_1
  L4_1 = A0_1._InitTargetSpace
  L6_1 = L2_1.LootBoxRepData
  L6_1 = L6_1.SpaceRepData
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = L2_1.ExtraRepInfo
  if L4_1 then
    L4_1 = L2_1.ExtraRepInfo
    L4_1 = L4_1.bFirstOpen
    if L4_1 then
      L4_1 = isvalid
      L5_1 = L2_1.DeadBody
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L4_1 = A0_1.Events
        L4_1 = L4_1.evtShowLootingMezzanine
        L5_1 = L4_1
        L4_1 = L4_1.Invoke
        L6_1 = true
        L4_1(L5_1, L6_1)
      else
        L4_1 = L2_1.GetIsInterlayeropenBox
        if L4_1 then
          L5_1 = L2_1
          L4_1 = L2_1.GetIsInterlayeropenBox
          L4_1 = L4_1(L5_1)
          if L4_1 then
            L4_1 = A0_1.Events
            L4_1 = L4_1.evtShowLootingMezzanine
            L5_1 = L4_1
            L4_1 = L4_1.Invoke
            L6_1 = false
            L4_1(L5_1, L6_1)
          end
        end
      end
    end
  end
end

-- Original source =?, lines 2442-2474.
-- First live path: PRIMARY.debug.registry[number:1121]
Recovered.recovered_function__L2442_2474 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L4_1 = A0_1
  L3_1 = A0_1.CheckServerEnabled
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    return
  end
  L4_1 = A0_1
  L3_1 = A0_1.GetCurrentInteractingBox
  L3_1 = L3_1(L4_1)
  L4_1 = isvalid
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    return
  end
  L4_1 = L3_1.InventoryGID
  if L4_1 ~= A1_1 then
    return
  end
  if not A2_1 then
    L5_1 = A0_1
    L4_1 = A0_1.IsUsingFastArrayReplication
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L4_1 = A0_1.USE_DELAY_RELOAD_CONTAINER
      if L4_1 then
        L4_1 = A0_1._needReloadContainerGid
        if L4_1 then
          L4_1 = A0_1._needReloadContainerGid
          if A1_1 == L4_1 then
            A0_1._needReloadContainerGid = nil
            L4_1 = Timer
            L4_1 = L4_1.DelayCall
            L5_1 = 0.1
            L6_1 = A0_1.MarkNeedReloadAllItems
            L7_1 = A0_1
            L8_1 = "DiffReplicate"
            L4_1(L5_1, L6_1, L7_1, L8_1)
          end
        end
      end
      return
    end
  end
  L5_1 = A0_1
  L4_1 = A0_1.GetCurrentInteractorType
  L4_1 = L4_1(L5_1)
  L5_1 = EGamePickupType
  L5_1 = L5_1.SceneBox
  if L4_1 == L5_1 then
    L6_1 = A0_1
    L5_1 = A0_1._OnPickupContainerDirty
    L7_1 = L3_1
    L8_1 = ESlotGroup
    L8_1 = L8_1.Nearby
    L5_1(L6_1, L7_1, L8_1)
    L5_1 = A0_1.Events
    L5_1 = L5_1.evtBoxDataChange
    L6_1 = L5_1
    L5_1 = L5_1.Invoke
    L7_1 = L3_1
    L5_1(L6_1, L7_1)
  else
    L5_1 = EGamePickupType
    L5_1 = L5_1.DropContainer
    if L4_1 == L5_1 then
      L6_1 = A0_1
      L5_1 = A0_1._OnPickupContainerDirty
      L7_1 = L3_1
      L8_1 = ESlotGroup
      L8_1 = L8_1.Nearby
      L5_1(L6_1, L7_1, L8_1)
      L5_1 = A0_1.Events
      L5_1 = L5_1.evtBoxDataChange
      L6_1 = L5_1
      L5_1 = L5_1.Invoke
      L7_1 = L3_1
      L5_1(L6_1, L7_1)
    else
      L5_1 = EGamePickupType
      L5_1 = L5_1.NearbyDeadBody
      if L4_1 == L5_1 then
        L6_1 = A0_1
        L5_1 = A0_1._OnPickupContainerDirty
        L7_1 = L3_1
        L8_1 = ESlotGroup
        L8_1 = L8_1.DeadBody
        L5_1(L6_1, L7_1, L8_1)
        L5_1 = A0_1.Events
        L5_1 = L5_1.evtBoxDataChange
        L6_1 = L5_1
        L5_1 = L5_1.Invoke
        L7_1 = L3_1
        L5_1(L6_1, L7_1)
      end
    end
  end
end

-- Original source =?, lines 2445-2462.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:IsDownloadedByQuestID]
Recovered.LiteDownloadManager_IsDownloadedByQuestID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = DFHD_LUA
  if L2_1 ~= 1 then
    L3_1 = A0_1
    L2_1 = A0_1.IsSupportLitePackage
    L2_1 = L2_1(L3_1)
    if L2_1 ~= false then
      L3_1 = A0_1
      L2_1 = A0_1.IsMobileFullPackage
      L2_1 = L2_1(L3_1)
      if L2_1 ~= true then
        goto lbl_18
      end
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1.IsSimulateLitePack
  L2_1 = L2_1(L3_1)
  if L2_1 == false then
    L2_1 = true
    return L2_1
  end
  ::lbl_18::
  L2_1 = _UPVALUE1_[A1_1]
  L3_1 = pairs
  L4_1 = _UPVALUE2_
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    if L6_1 == L2_1 then
      return L7_1
    end
  end
  L3_1 = false
  return L3_1
end

-- Original source =?, lines 2464-2467.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:IsDownloadingByQuestID]
Recovered.LiteDownloadManager_IsDownloadingByQuestID = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = _ENV[A1_1]
  L3_1 = _UPVALUE1_[L2_1]
  L3_1 = L3_1 == 1
  return L3_1
end

-- Original source =?, lines 2469-2483.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:IsWaitingByQuestID]
Recovered.LiteDownloadManager_IsWaitingByQuestID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = _ENV[A1_1]
  L3_1 = _UPVALUE1_[L2_1]
  L3_1 = L3_1 == 2
  if L3_1 == false then
    L4_1 = _UPVALUE2_
    L4_1 = #L4_1
    if 1 <= L4_1 then
      L4_1 = 1
      L5_1 = _UPVALUE2_
      L5_1 = #L5_1
      L6_1 = 1
      for L7_1 = L4_1, L5_1, L6_1 do
        L8_1 = _UPVALUE2_[L7_1]
        L8_1 = L8_1.ModuleName
        if L8_1 == L2_1 then
          L3_1 = true
          break
        end
      end
    end
  end
  return L3_1
end

-- Original source =?, lines 2480-2515.
-- First live path: PRIMARY.debug.registry[number:1133]
Recovered.recovered_function__L2480_2515 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1
  L4_1 = A0_1
  L3_1 = A0_1.CheckServerEnabled
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    return
  end
  L3_1 = A1_1.UseItemState
  L4_1 = Finish
  if L3_1 ~= L4_1 then
    L3_1 = A1_1.NextReloadExtraDelay
    if 0 < L3_1 and A2_1 then
      L3_1 = _UPVALUE1_.Facade
      L3_1 = L3_1.GameFlowManager
      L4_1 = L3_1
      L3_1 = L3_1.GetOBOrLocalPlayerState
      L3_1 = L3_1(L4_1)
      if L3_1 then
        L4_1 = L3_1.Uin
        L6_1 = A2_1
        L5_1 = A2_1.GetUin
        L5_1 = L5_1(L6_1)
        if L4_1 == L5_1 then
          L4_1 = _UPVALUE2_.IsLootPanelOrBag
          L4_1 = L4_1()
          if L4_1 then
            L4_1 = _UPVALUE1_.LuaGlobalEvents
            L4_1 = L4_1.evtServerShowTip
            L5_1 = L4_1
            L4_1 = L4_1.Invoke
            L6_1 = _UPVALUE1_.StringUtil
            L6_1 = L6_1.Key2StrFormat
            L7_1 = _UPVALUE1_.ServerTipCode
            L7_1 = L7_1.BulletCoolDown
            L8_1 = {}
            L9_1 = _UPVALUE1_.string
            L9_1 = L9_1.format
            L10_1 = "%.1f"
            L11_1 = A1_1.NextReloadExtraDelay
            L9_1 = L9_1(L10_1, L11_1)
            L8_1.seconds = L9_1
            L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1 = L6_1(L7_1, L8_1)
            L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1)
          end
        end
      end
    end
  end
  L3_1 = _UPVALUE1_.ItemBase
  L3_1 = L3_1.bMirrorPreUseItemInfoToItem
  if not L3_1 then
    L3_1 = {}
    L5_1 = A0_1
    L4_1 = A0_1.GetSelfSlotGroup
    L4_1 = L4_1(L5_1)
    L5_1 = _UPVALUE1_.ESlotGroup
    L5_1 = L5_1.DeadBody
    L6_1 = _UPVALUE1_.ESlotGroup
    L6_1 = L6_1.Nearby
    L3_1[1] = L4_1
    L3_1[2] = L5_1
    L3_1[3] = L6_1
    L4_1 = A1_1.UseItemGids
    L5_1 = _UPVALUE1_.ipairs
    L6_1 = L3_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = _UPVALUE1_.pairs
      L11_1 = _UPVALUE3_
      L10_1, L11_1, L12_1 = L10_1(L11_1)
      for L13_1, L14_1 in L10_1, L11_1, L12_1 do
        L15_1 = _UPVALUE1_.Server
        L15_1 = L15_1.InventoryServer
        L16_1 = L15_1
        L15_1 = L15_1.GetSlot
        L17_1 = L14_1
        L18_1 = L9_1
        L15_1 = L15_1(L16_1, L17_1, L18_1)
        L17_1 = L15_1
        L16_1 = L15_1.GetItems_RefConst
        L16_1 = L16_1(L17_1)
        L17_1 = _UPVALUE1_.ipairs
        L18_1 = L16_1
        L17_1, L18_1, L19_1 = L17_1(L18_1)
        for L20_1, L21_1 in L17_1, L18_1, L19_1 do
          L22_1 = _UPVALUE1_.pairs
          L23_1 = L4_1
          L22_1, L23_1, L24_1 = L22_1(L23_1)
          for L25_1, L26_1 in L22_1, L23_1, L24_1 do
            L27_1 = L21_1.gid
            if L27_1 == L26_1 then
              L28_1 = L21_1
              L27_1 = L21_1.SetItemUseInfo
              L29_1 = A1_1
              L27_1(L28_1, L29_1)
            end
          end
        end
      end
    end
  end
end

-- Original source =?, lines 2482-2529.
-- First live path: PRIMARY._G[string:SOL_AInteractor_KnifeSwitch_ClientOpenKnifeSwitchPanel_BS]
Recovered.SOL_AInteractor_KnifeSwitch_ClientOpenKnifeSwitchPanel_BS = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
  L2_1 = isvalid
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = logerror
    L3_1 = "[KnifeSwitchHotfix][ClientOpenKnifeSwitchPanel_BS] early-return: SelfPtr invalid"
    L2_1(L3_1)
    L2_1 = MTFlag_PreProc
    return L2_1
  end
  L2_1 = nil
  L3_1 = pcall

  function L4_1()
    local L0_2, L1_2
    L0_2 = A0_1.OperatingPlayerUin
    _UPVALUE0_ = L0_2
  end

  L3_1, L4_1 = L3_1(L4_1)
  if not L3_1 then
    L5_1 = logerror
    L6_1 = "[KnifeSwitchHotfix][ClientOpenKnifeSwitchPanel_BS] read OperatingPlayerUin pcall failed: "
    L7_1 = tostring
    L8_1 = L4_1
    L7_1 = L7_1(L8_1)
    L6_1 = L6_1 .. L7_1
    L5_1(L6_1)
    L5_1 = MTFlag_PreProc
    return L5_1
  end
  if L2_1 == nil then
    L5_1 = logerror
    L6_1 = "[KnifeSwitchHotfix][ClientOpenKnifeSwitchPanel_BS] OperatingPlayerUin is nil -> let native run"
    L5_1(L6_1)
    L5_1 = MTFlag_PreProc
    return L5_1
  end
  L5_1 = nil
  L6_1 = pcall

  function L7_1()
    local L0_2, L1_2
    L0_2 = A0_1.bIsSwitcherOn
    _UPVALUE0_ = L0_2
  end

  L6_1(L7_1)
  if L2_1 == 0 and L5_1 == false then
    L6_1 = nil
    L7_1 = isvalid
    L8_1 = A1_1
    L7_1 = L7_1(L8_1)
    if L7_1 then
      L7_1 = pcall
      
      function L8_1()
        local L0_2, L1_2
        L0_2 = _UPVALUE1_
        L1_2 = L0_2
        L0_2 = L0_2.GetUin
        L0_2 = L0_2(L1_2)
        _UPVALUE0_ = L0_2
      end
      
      L7_1(L8_1)
    end
    L7_1 = logerror
    L8_1 = "[KnifeSwitchHotfix][ClientOpenKnifeSwitchPanel_BS] orphan ShowPanel RPC detected, "
    L9_1 = "REPLACE native to prevent HUD permanent residue. "
    L10_1 = "Reason=OperatingPlayerUin==0 (server already exited operation). "
    L11_1 = "Self="
    L12_1 = tostring
    L13_1 = A0_1
    L12_1 = L12_1(L13_1)
    L13_1 = ", InOptCharacter="
    L14_1 = tostring
    L15_1 = A1_1
    L14_1 = L14_1(L15_1)
    L15_1 = ", CharacterUin="
    L16_1 = tostring
    L17_1 = L6_1
    L16_1 = L16_1(L17_1)
    L17_1 = ", bIsSwitcherOn="
    L18_1 = tostring
    L19_1 = L5_1
    L18_1 = L18_1(L19_1)
    L8_1 = L8_1 .. L9_1 .. L10_1 .. L11_1 .. L12_1 .. L13_1 .. L14_1 .. L15_1 .. L16_1 .. L17_1 .. L18_1
    L7_1(L8_1)
    L7_1 = MTFlag_Replace
    return L7_1
  end
  L6_1 = print
  L7_1 = "[KnifeSwitchHotfix][ClientOpenKnifeSwitchPanel_BS] healthy RPC, let native run. "
  L8_1 = "OperatingPlayerUin="
  L9_1 = tostring
  L10_1 = L2_1
  L9_1 = L9_1(L10_1)
  L7_1 = L7_1 .. L8_1 .. L9_1
  L6_1(L7_1)
  L6_1 = MTFlag_PreProc
  return L6_1
end

-- Original source =?, lines 2485-2534.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:IsDownloadedByModuleName]
Recovered.LiteDownloadManager_IsDownloadedByModuleName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L2_1 = DFHD_LUA
  if L2_1 ~= 1 then
    L3_1 = A0_1
    L2_1 = A0_1.IsSupportLitePackage
    L2_1 = L2_1(L3_1)
    if L2_1 ~= false then
      L3_1 = A0_1
      L2_1 = A0_1.IsMobileFullPackage
      L2_1 = L2_1(L3_1)
      if L2_1 ~= true then
        goto lbl_18
      end
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1.IsSimulateLitePack
  L2_1 = L2_1(L3_1)
  if L2_1 == false then
    L2_1 = true
    return L2_1
  end
  ::lbl_18::
  if A1_1 == nil then
    L2_1 = true
    return L2_1
  end
  L2_1 = _UPVALUE1_
  if L2_1 ~= nil then
    L2_1 = _UPVALUE1_.ModuleName
    if L2_1 == A1_1 then
      L2_1 = false
      return L2_1
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1.GetModuleStateByModuleName
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = EPufferDownloadState
  L3_1 = L3_1.Ready
  if L2_1 == L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1.GetPakNamesByModuleName
    L5_1 = A1_1
    L6_1 = true
    L3_1 = L3_1(L4_1, L5_1, L6_1)
    L4_1 = true
    L5_1 = pairs
    L6_1 = L3_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = string
      L10_1 = L10_1.find
      L11_1 = L9_1
      L12_1 = "%.pak$"
      L10_1 = L10_1(L11_1, L12_1)
      if L10_1 then
        L10_1 = A0_1.dictNeedFixPakName
        if L10_1 ~= nil then
          L10_1 = A0_1.dictNeedFixPakName
          L10_1 = L10_1[L9_1]
          if L10_1 == true then
            L4_1 = false
            L11_1 = A0_1
            L10_1 = A0_1.SetLaunchFixPak
            L10_1(L11_1)
            L10_1 = _UPVALUE2_
            L11_1 = "[LiteDownloadManager] IsDownloadedByModuleName pak need fix, pakName:"
            L12_1 = L9_1
            L11_1 = L11_1 .. L12_1
            L10_1(L11_1)
          end
        end
      end
    end
    if L4_1 == true then
      L5_1 = true
      return L5_1
    end
  elseif L2_1 == 0 then
    L4_1 = A0_1
    L3_1 = A0_1.CheckModuleAsyncWithQueue
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
  end
  L3_1 = EPufferDownloadState
  L3_1 = L3_1.Ready
  L3_1 = L2_1 == L3_1
  return L3_1
end

-- Original source =?, lines 2536-2538.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:IsDownloadingByModuleName]
Recovered.LiteDownloadManager_IsDownloadingByModuleName = function(A0_1, A1_1)
  local L2_1
  L2_1 = _ENV[A1_1]
  L2_1 = L2_1 == 1
  return L2_1
end

-- Original source =?, lines 2536-2544.
-- First live path: PRIMARY._G[string:GPGameplay_UWeaponDataComponentAmmo_ApplyAmmoOverrides_BS]
Recovered.GPGameplay_UWeaponDataComponentAmmo_ApplyAmmoOverrides_BS = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV[A1_1]
  if L2_1 then
    L2_1 = _UPVALUE1_.logerror
    L3_1 = "GPGameplay_UWeaponDataComponentAmmo_ApplyAmmoOverrides_BS Reset LastAmmoId for "
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
    A0_1.LastAmmoId = 0
  end
  L2_1 = _UPVALUE1_.MTFlag_PreProc
  return L2_1
end

-- Original source =?, lines 2540-2553.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:IsWaitingByModuleName]
Recovered.LiteDownloadManager_IsWaitingByModuleName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = _ENV[A1_1]
  L2_1 = L2_1 == 2
  if L2_1 == false then
    L3_1 = _UPVALUE1_
    L3_1 = #L3_1
    if 1 <= L3_1 then
      L3_1 = 1
      L4_1 = _UPVALUE1_
      L4_1 = #L4_1
      L5_1 = 1
      for L6_1 = L3_1, L4_1, L5_1 do
        L7_1 = _UPVALUE1_[L6_1]
        L7_1 = L7_1.ModuleName
        if L7_1 == A1_1 then
          L2_1 = true
          break
        end
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 2555-2557.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:IsFinishedByModuleName]
Recovered.LiteDownloadManager_IsFinishedByModuleName = function(A0_1, A1_1)
  local L2_1
  L2_1 = _ENV[A1_1]
  L2_1 = L2_1 == 3
  return L2_1
end

-- Original source =?, lines 2559-2565.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:IsQuestDownloading]
Recovered.LiteDownloadManager_IsQuestDownloading = function(A0_1)
  local L1_1
  L1_1 = _ENV
  if L1_1 ~= nil then
    L1_1 = true
    return L1_1
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 2567-2574.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetCachNowSize]
Recovered.LiteDownloadManager_SetCachNowSize = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1.GetNowSizeByModuleName
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = A0_1.lastUpdateCatchSize
  if L3_1 ~= A1_1 then
    A0_1.lastUpdateCatchSize = A1_1
    _ENV[A1_1] = L2_1
  end
end

-- Original source =?, lines 2574-2609.
-- First live path: PRIMARY._G[string:DFMAbility_UDFMCruiseMissileFuncComponent_OnWeaponAdd_BS].<upvalue:(*no name)>
Recovered.DFMAbility_UDFMCruiseMissileFuncComponent_OnWeaponAdd_BS = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L2_1 = tostring
  L3_1 = A1_1
  L2_1 = L2_1(L3_1)
  L3_1 = logerror
  L4_1 = "[CruiseMissilePanelHotFix]["
  L5_1 = L2_1
  L6_1 = "] ENTER Self="
  L7_1 = tostring
  L8_1 = A0_1
  L7_1 = L7_1(L8_1)
  L4_1 = L4_1 .. L5_1 .. L6_1 .. L7_1
  L3_1(L4_1)
  L3_1 = isvalid
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = logerror
    L4_1 = "[CruiseMissilePanelHotFix]["
    L5_1 = L2_1
    L6_1 = "] skip: SelfPtr invalid"
    L4_1 = L4_1 .. L5_1 .. L6_1
    L3_1(L4_1)
    return
  end
  L3_1 = A0_1.CharacterOwner
  L4_1 = isvalid
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = logerror
    L5_1 = "[CruiseMissilePanelHotFix]["
    L6_1 = L2_1
    L7_1 = "] skip: CharacterOwner invalid"
    L5_1 = L5_1 .. L6_1 .. L7_1
    L4_1(L5_1)
    return
  end
  L4_1 = L3_1.GetCurrentClientCharacterAvatarID
  if not L4_1 then
    L4_1 = logerror
    L5_1 = "[CruiseMissilePanelHotFix]["
    L6_1 = L2_1
    L7_1 = "] skip: CharacterOwner has no GetCurrentClientCharacterAvatarID (not AGPCharacter), Owner="
    L8_1 = tostring
    L9_1 = L3_1
    L8_1 = L8_1(L9_1)
    L5_1 = L5_1 .. L6_1 .. L7_1 .. L8_1
    L4_1(L5_1)
    return
  end
  L5_1 = L3_1
  L4_1 = L3_1.GetCurrentClientCharacterAvatarID
  L4_1 = L4_1(L5_1)
  L5_1 = A0_1.ViewPanelName
  L6_1 = logerror
  L7_1 = "[CruiseMissilePanelHotFix]["
  L8_1 = L2_1
  L9_1 = "] AvatarID="
  L10_1 = tostring
  L11_1 = L4_1
  L10_1 = L10_1(L11_1)
  L11_1 = " (target="
  L12_1 = tostring
  L13_1 = _UPVALUE1_
  L12_1 = L12_1(L13_1)
  L13_1 = "), CurViewPanelName="
  L14_1 = tostring
  L15_1 = L5_1
  L14_1 = L14_1(L15_1)
  L7_1 = L7_1 .. L8_1 .. L9_1 .. L10_1 .. L11_1 .. L12_1 .. L13_1 .. L14_1
  L6_1(L7_1)
  L6_1 = _UPVALUE1_
  if L4_1 == L6_1 then
    L6_1 = _UPVALUE2_
    A0_1.ViewPanelName = L6_1
    L6_1 = logerror
    L7_1 = "[CruiseMissilePanelHotFix]["
    L8_1 = L2_1
    L9_1 = "] HIT: ViewPanelName "
    L10_1 = tostring
    L11_1 = L5_1
    L10_1 = L10_1(L11_1)
    L11_1 = " -> "
    L12_1 = tostring
    L13_1 = A0_1.ViewPanelName
    L12_1 = L12_1(L13_1)
    L7_1 = L7_1 .. L8_1 .. L9_1 .. L10_1 .. L11_1 .. L12_1
    L6_1(L7_1)
  else
    L6_1 = logerror
    L7_1 = "[CruiseMissilePanelHotFix]["
    L8_1 = L2_1
    L9_1 = "] miss: AvatarID not target, keep "
    L10_1 = tostring
    L11_1 = L5_1
    L10_1 = L10_1(L11_1)
    L7_1 = L7_1 .. L8_1 .. L9_1 .. L10_1
    L6_1(L7_1)
  end
end

-- Original source =?, lines 2576-2582.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetCachNowSize]
Recovered.LiteDownloadManager_GetCachNowSize = function(A0_1, A1_1)
  local L2_1
  L2_1 = _ENV[A1_1]
  if L2_1 == nil then
    L2_1 = 0
  end
  return L2_1
end

-- Original source =?, lines 2579-2597.
-- First live path: PRIMARY.debug.registry[number:20795]
Recovered.recovered_function__L2579_2597 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L3_1 = _ENV
  L4_1 = "[SyncMapSign] MatchServer:_OnSeamlessMapSignChange!"
  L3_1(L4_1)
  L3_1 = _UPVALUE1_.logtable
  L4_1 = A2_1
  L3_1(L4_1)

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = _ENV
    L2_2 = "[SyncMapSign] MatchServer:OnCSMatchRoomSyncMemberOptionRes, "
    L3_2 = A0_2.result
    L1_2(L2_2, L3_2)
  end

  L4_1 = _UPVALUE1_.pb
  L4_1 = L4_1.CSMatchRoomSyncMemberOptionReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L4_1.option_type = A1_1
  L5_1 = A0_1.DSRoomIDForSync
  L4_1.ds_room_id = L5_1
  L5_1 = ""
  L6_1 = 1
  L7_1 = #A2_1
  L8_1 = 1
  for L9_1 = L6_1, L7_1, L8_1 do
    L10_1 = L5_1
    L11_1 = _UPVALUE1_.string
    L11_1 = L11_1.char
    L12_1 = A2_1[L9_1]
    L11_1 = L11_1(L12_1)
    L5_1 = L10_1 .. L11_1
  end
  L4_1.data = L5_1
  L6_1 = _ENV
  L7_1 = "[SyncMapSign] send, ds_room_id="
  L8_1 = L4_1.ds_room_id
  L6_1(L7_1, L8_1)
  L7_1 = L4_1
  L6_1 = L4_1.Request
  L8_1 = L3_1
  L6_1(L7_1, L8_1)
end

-- Original source =?, lines 2584-2602.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetToCombinePakIndexByPakName]
Recovered.LiteDownloadManager_GetToCombinePakIndexByPakName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = A0_1.QuickAllPakNameToPakIndex
  if L2_1 == nil then
    L2_1 = {}
    A0_1.QuickAllPakNameToPakIndex = L2_1
  end
  L2_1 = A0_1.QuickAllPakNameToPakIndex
  L2_1 = L2_1[A1_1]
  if L2_1 ~= nil then
    return L2_1
  else
    L3_1 = string
    L3_1 = L3_1.find
    L4_1 = A1_1
    L5_1 = "%.pak$"
    L3_1 = L3_1(L4_1, L5_1)
    if L3_1 then
      L4_1 = A1_1
      L3_1 = A1_1.match
      L5_1 = "%-([Pp]akchunk[^]-]-optional[^]-]-)%-"
      L3_1 = L3_1(L4_1, L5_1)
      if not L3_1 then
        L4_1 = A1_1
        L3_1 = A1_1.match
        L5_1 = "%-([Pp]akchunk[^]-]-)%-"
        L3_1 = L3_1(L4_1, L5_1)
      end
      L4_1 = A0_1.QuickAllPakNameToPakIndex
      L4_1[A1_1] = L3_1
      return L3_1
    end
  end
  L3_1 = nil
  return L3_1
end

-- Original source =?, lines 2604-2625.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetNowVersionPakNameByPakIndex]
Recovered.LiteDownloadManager_GetNowVersionPakNameByPakIndex = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = nil
  L3_1 = A0_1.dictNowVersionPakIndexAndPakName
  if L3_1 == nil then
    L4_1 = A0_1
    L3_1 = A0_1.GetAllPakNames
    L3_1 = L3_1(L4_1)
    L4_1 = {}
    A0_1.dictNowVersionPakIndexAndPakName = L4_1
    L4_1 = pairs
    L5_1 = L3_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = string
      L9_1 = L9_1.find
      L10_1 = L8_1
      L11_1 = "%.pak$"
      L9_1 = L9_1(L10_1, L11_1)
      if L9_1 then
        L10_1 = A0_1
        L9_1 = A0_1.GetToCombinePakIndexByPakName
        L11_1 = L8_1
        L9_1 = L9_1(L10_1, L11_1)
        L10_1 = A0_1.dictNowVersionPakIndexAndPakName
        L10_1[L9_1] = L8_1
      end
    end
  end
  L3_1 = A0_1.dictNowVersionPakIndexAndPakName
  L3_1 = L3_1[A1_1]
  if L3_1 ~= nil then
    L3_1 = A0_1.dictNowVersionPakIndexAndPakName
    L2_1 = L3_1[A1_1]
  end
  return L2_1
end

-- Original source =?, lines 2611-2614.
-- First live path: PRIMARY._G[string:DFMAbility_UDFMCruiseMissileFuncComponent_WeaponAttaching_BS]
Recovered.DFMAbility_UDFMCruiseMissileFuncComponent_WeaponAttaching_BS = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = A0_1
  L3_1 = "WeaponAttaching_BS"
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.MTFlag_PreProc
  return L1_1
end

-- Original source =?, lines 2616-2619.
-- First live path: PRIMARY._G[string:DFMAbility_UDFMCruiseMissileFuncComponent_OnWeaponAdd_BS]
Recovered.DFMAbility_UDFMCruiseMissileFuncComponent_OnWeaponAdd_BS__L2616_2619 = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = A0_1
  L3_1 = "OnWeaponAdd_BS"
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.MTFlag_PreProc
  return L1_1
end

-- Original source =?, lines 2621-2624.
-- First live path: PRIMARY._G[string:DFMAbility_UDFMCruiseMissileFuncComponent_OnWeaponRemove_BS]
Recovered.DFMAbility_UDFMCruiseMissileFuncComponent_OnWeaponRemove_BS = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = A0_1
  L3_1 = "OnWeaponRemove_BS"
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.MTFlag_PreProc
  return L1_1
end

-- Original source =?, lines 2627-2642.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetPatchPakNameByPakIndex]
Recovered.LiteDownloadManager_GetPatchPakNameByPakIndex = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = nil
  L3_1 = A0_1.dickCombineMainfestPaks
  if L3_1 ~= nil then
    L3_1 = pairs
    L4_1 = A0_1.dickCombineMainfestPaks
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L9_1 = A0_1
      L8_1 = A0_1.GetToCombinePakIndexByPakName
      L10_1 = L7_1
      L8_1 = L8_1(L9_1, L10_1)
      if A1_1 == L8_1 then
        L9_1 = A0_1.combinePath
        L10_1 = "/patch/"
        L11_1 = L7_1
        L2_1 = L9_1 .. L10_1 .. L11_1
        L9_1 = _UPVALUE1_
        L10_1 = "[LiteDownloadManager] GetPatchPakNameByPakIndex ret:"
        L11_1 = L2_1
        L10_1 = L10_1 .. L11_1
        L9_1(L10_1)
        break
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 2627-2798.
-- First live path: PRIMARY._G[string:MetaDorianDriver][string:Init]
Recovered.MetaDorianDriver_Init = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = print
  L2_1 = "MetaDorianDriver:Init()..."
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.GetStubModuleNum
  L1_1 = L1_1()
  L2_1 = _UPVALUE1_.GetStubFuncNum
  L2_1 = L2_1()
  L3_1 = _UPVALUE1_.GetRTTITypeNum
  L3_1 = L3_1()
  L4_1 = logerror
  L5_1 = "ma3MetaDorianDriver:Init() StubModuleNum: "
  L6_1 = L1_1
  L5_1 = L5_1 .. L6_1
  L4_1(L5_1)
  L4_1 = logerror
  L5_1 = "ma3MetaDorianDriver:Init() StubFuncNum: "
  L6_1 = L2_1
  L5_1 = L5_1 .. L6_1
  L4_1(L5_1)
  L4_1 = logerror
  L5_1 = "ma3MetaDorianDriver:Init() RTTITypeNum: "
  L6_1 = L3_1
  L5_1 = L5_1 .. L6_1
  L4_1(L5_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFMGameHud"
  L6_1 = "UFalloutDirectionPanelHudView::OnHudStateChanged_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFMGameplay"
  L6_1 = "ABreakableItemBase::BreakSelfWithoutRemnant_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFGameLoading"
  L6_1 = "USeamlessFlow_PreloadSeamlessRes::LoadNecessaryLevel_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFGameLoading"
  L6_1 = "USeamlessFlow_GetOn::Run_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFMGameHud"
  L6_1 = "ULootingFalloutBarMobileHudController::OnInit_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFMGameHud"
  L6_1 = "ULootingFalloutBarMobileHudController::OnStartInGame_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "SOL"
  L6_1 = "ASOLEventVolumeBox::OnRep_IsEventSeqPlayed_BS"
  L4_1(L5_1, L6_1)
  L4_1 = DFHD_LUA
  if L4_1 == 1 then
    L4_1 = _UPVALUE1_.AddDorianFunction
    L5_1 = "SOL"
    L6_1 = "ASOLEventVolumeBox::CheckNeedSwitchPRTWhenReconnect_BS"
    L4_1(L5_1, L6_1)
  end
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFMAbility"
  L6_1 = "ADFMWeaponThrowableStunGrenade::OnRep_MovementStateRepData_ES"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "SOL"
  L6_1 = "URadiationSourceComponent::OnRep_FalloutLevel_ES"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "SOL"
  L6_1 = "UInteractorOptExecuteComponent_CapacitorLock::Reset_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "SOL"
  L6_1 = "UBlackOpsSoloComponent::ProcessStageInner_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "SOL"
  L6_1 = "UBlackOpsSoloComponent::BeginPlay_ES"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "SOL"
  L6_1 = "UBlackOpsSoloComponent::EndPlay_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "SOL"
  L6_1 = "USOLMapInfoSystem::OnRep_AZHighValueZoneInfoArray_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "SOL"
  L6_1 = "USOLMapInfoSystem::OnRep_AZHighValueZoneInfoArray_ES"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFMGameplay"
  L6_1 = "UMapIconViewController::SetIconTracked_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFMAbility"
  L6_1 = "UDFMFreezeValueComponent::BeginPlay_ES"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFMGlobalDefines"
  L6_1 = "UDFStreamMediaImage::CheckMediaStall_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFMGlobalDefines"
  L6_1 = "UDFStreamMediaImage::ClearMemory_ES"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFMAbility"
  L6_1 = "UDFMWeaponDataComponentFlameThrower::IsOwnerThirdPersonMode_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "Breakthrough"
  L6_1 = "AGameState_Breakthrough::BeginPlay_ES"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "SOL"
  L6_1 = "AInteractor_Oscilloscope::OnRep_OperatingPlayerUin_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFGameLoading"
  L6_1 = "USeamlessFlow_PreloadSeamlessRes::PrepareSeamlessRes_ES"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFGameLoading"
  L6_1 = "USeamlessFlowBase::CloseTimeoutTimer_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFGameLoading"
  L6_1 = "USeamlessFlow_PreloadSeamlessRes::Run_ES"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFMQuest"
  L6_1 = "ADFMSoloQuestClientProxy::OnSolRefreshSoloQuestMarker_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFMQuest"
  L6_1 = "ADFMSoloQuestClientProxy::UpdateQuestTipUI_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "SOL"
  L6_1 = "ASOLEventVolumeBox::LoadEventLevelsInInterface_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFGameLoading"
  L6_1 = "UGPFlow_WaitingForGameStatePrepared::SOL_CheckTargetMapAllowedPostLoading_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFGameLoading"
  L6_1 = "USeamlessFlow_WaitAllPlayerReady::Run_ES"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "SOL"
  L6_1 = "UInteractorOscilloscopePawnAnimComponent::OnEnterOperate_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "SOL"
  L6_1 = "UCharacterFalloutComponent::BeginPlay_ES"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "SOL"
  L6_1 = "UCharacterFalloutComponent::OnCharacterFalloutChanged_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "BattleField"
  L6_1 = "UBattleFieldMapMarkerIconHUDController::OnInit_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFMGameplay"
  L6_1 = "UVehicleMapIconViewController::OnInit_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "SOL"
  L6_1 = "UInteractExecutor_DeconPanel::GetTitle_Implementation_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFMGameHud"
  L6_1 = "UKnifeSwitchHudView::OnShow_ES"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFMGameHud"
  L6_1 = "UKnifeSwitchHudView::OnHide_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "GPGameplay"
  L6_1 = "UModularWeaponMeshProxy::CreateDynamicSkeletalMeshComponent_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "SOL"
  L6_1 = "UInteractorKnifeSwitchPawnAnimComponent::ClientBeginExecute_Implementation_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "SOL"
  L6_1 = "UInteractorKnifeSwitchPawnAnimComponent::PlayStartAnimation_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "SOL"
  L6_1 = "AInteractor_KnifeSwitch::OnNetReconnectSuccess_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "SOL"
  L6_1 = "AInteractor_KnifeSwitch::ClientOpenKnifeSwitchPanel_BS"
  L4_1(L5_1, L6_1)
  L4_1 = logerror
  L5_1 = "GPGameplay_UWeaponDataComponentAmmo_ApplyAmmoOverrides_BS Inject"
  L4_1(L5_1)
  L4_1 = ipairs
  L5_1 = _UPVALUE2_
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    _UPVALUE3_[L8_1] = true
  end
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "GPGameplay"
  L6_1 = "UWeaponDataComponentAmmo::ApplyAmmoOverrides_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFMAbility"
  L6_1 = "UDFMCruiseMissileFuncComponent::WeaponAttaching_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFMAbility"
  L6_1 = "UDFMCruiseMissileFuncComponent::OnWeaponAdd_BS"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.AddDorianFunction
  L5_1 = "DFMAbility"
  L6_1 = "UDFMCruiseMissileFuncComponent::OnWeaponRemove_BS"
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 2644-2659.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetCachedPakNameByPakIndex]
Recovered.LiteDownloadManager_GetCachedPakNameByPakIndex = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = nil
  L3_1 = A0_1.dickCombineCachedMainfestPaks
  if L3_1 ~= nil then
    L3_1 = pairs
    L4_1 = A0_1.dickCombineCachedMainfestPaks
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L9_1 = A0_1
      L8_1 = A0_1.GetToCombinePakIndexByPakName
      L10_1 = L7_1
      L8_1 = L8_1(L9_1, L10_1)
      if A1_1 == L8_1 then
        L9_1 = A0_1.combinePath
        L10_1 = "/cached/"
        L11_1 = L7_1
        L2_1 = L9_1 .. L10_1 .. L11_1
        L9_1 = _UPVALUE1_
        L10_1 = "[LiteDownloadManager] GetCachedPakNameByPakIndex ret:"
        L11_1 = L2_1
        L10_1 = L10_1 .. L11_1
        L9_1(L10_1)
        break
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 2661-2687.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetOldVersionPakNameByPakIndex]
Recovered.LiteDownloadManager_GetOldVersionPakNameByPakIndex = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L2_1 = nil
  L3_1 = A0_1.pufferPath
  if L3_1 == nil then
    L3_1 = IsShipping
    L3_1 = L3_1()
    L4_1 = _UPVALUE1_
    L5_1 = L4_1
    L4_1 = L4_1.GetSavedPath
    L6_1 = L3_1
    L7_1 = "Puffer"
    L4_1 = L4_1(L5_1, L6_1, L7_1)
    A0_1.pufferPath = L4_1
  end
  L3_1 = A0_1.lastVersionAllPaks
  if L3_1 ~= nil then
    L3_1 = _UPVALUE2_.pairs
    L4_1 = A0_1.lastVersionAllPaks
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L9_1 = A0_1
      L8_1 = A0_1.GetToCombinePakIndexByPakName
      L10_1 = L7_1
      L8_1 = L8_1(L9_1, L10_1)
      if A1_1 == L8_1 then
        L9_1 = A0_1.pufferPath
        L10_1 = "/"
        L11_1 = L7_1
        L9_1 = L9_1 .. L10_1 .. L11_1
        L10_1 = _UPVALUE3_.Ext_FileExists
        L11_1 = L9_1
        L10_1 = L10_1(L11_1)
        if L10_1 then
          L2_1 = L7_1
          L11_1 = _UPVALUE4_
          L12_1 = "[LiteDownloadManager] GetOldVersionPakNameByPakIndex pakname:"
          L13_1 = L7_1
          L14_1 = " bFileExist: true"
          L12_1 = L12_1 .. L13_1 .. L14_1
          L11_1(L12_1)
          break
        end
        L11_1 = _UPVALUE4_
        L12_1 = "[LiteDownloadManager] GetOldVersionPakNameByPakIndex pakname:"
        L13_1 = L7_1
        L14_1 = " bFileExist: false"
        L12_1 = L12_1 .. L13_1 .. L14_1
        L11_1(L12_1)
        break
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 2689-2730.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetRealSizeToDownloadByModuleName]
Recovered.LiteDownloadManager_GetRealSizeToDownloadByModuleName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L2_1 = A0_1.DictRealSizeCalcModuleInfo
  if L2_1 == nil then
    L3_1 = A0_1
    L2_1 = A0_1.GetRealSizeTotalByModuleName
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
  end
  L2_1 = A0_1.DictRealSizeCalcModuleInfo
  L2_1 = L2_1[A1_1]
  L3_1 = 0
  L4_1 = 0
  if L2_1 ~= nil then
    L5_1 = 1
    L6_1 = #L2_1
    L7_1 = 1
    for L8_1 = L5_1, L6_1, L7_1 do
      L9_1 = L2_1[L8_1]
      L10_1 = _ENV
      L11_1 = L10_1
      L10_1 = L10_1.GetFileStateAndSize
      L12_1 = L9_1
      L10_1, L11_1, L12_1 = L10_1(L11_1, L12_1)
      L4_1 = L4_1 + L12_1
      L14_1 = A0_1
      L13_1 = A0_1.CheckPakNameIsInCombined
      L15_1 = L9_1
      L13_1 = L13_1(L14_1, L15_1)
      if L13_1 == true or L10_1 == true then
        L3_1 = L3_1 + L12_1
      else
        L3_1 = L3_1 + L11_1
      end
    end
  end
  L5_1 = L4_1 - L3_1
  if L4_1 > L3_1 then
    L6_1 = L4_1 - L3_1
    L7_1 = A0_1.DictRealTotalSize
    if L7_1 ~= nil then
      L7_1 = A0_1.DictRealTotalSize
      L7_1[A1_1] = L6_1
    end
  end
  if L5_1 == nil then
    L5_1 = 0
  end
  L6_1 = _UPVALUE1_
  L7_1 = _UPVALUE2_.string
  L7_1 = L7_1.format
  L8_1 = "[LiteDownloadManager] GetRealSizeToDownloadByModuleName moduleName:%s ret:%s"
  L9_1 = A1_1
  L10_1 = _UPVALUE2_.tostring
  L11_1 = L5_1
  L10_1, L11_1, L12_1, L13_1, L14_1, L15_1 = L10_1(L11_1)
  L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
  L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
  return L5_1
end

-- Original source =?, lines 2732-2818.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetRealSizeTotalByModuleName]
Recovered.LiteDownloadManager_GetRealSizeTotalByModuleName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
  L2_1 = A0_1.DictRealSizeCalcModuleInfo
  if L2_1 == nil then
    L2_1 = {}
    A0_1.DictRealSizeCalcModuleInfo = L2_1
    L2_1 = {}
    A0_1.DictRealTotalSize = L2_1
  end
  L2_1 = A0_1.DictRealSizeCalcModuleInfo
  L2_1 = L2_1[A1_1]
  if L2_1 == nil then
    L2_1 = A0_1.DictRealSizeCalcModuleInfo
    L3_1 = {}
    L2_1[A1_1] = L3_1
    L2_1 = _ENV
    L3_1 = L2_1
    L2_1 = L2_1.GetPakNamesByModuleName
    L4_1 = A1_1
    L5_1 = true
    L2_1 = L2_1(L3_1, L4_1, L5_1)
    L3_1 = 0
    L4_1 = 0
    if L2_1 ~= nil then
      L5_1 = 1
      L6_1 = #L2_1
      L7_1 = 1
      for L8_1 = L5_1, L6_1, L7_1 do
        L9_1 = L2_1[L8_1]
        L11_1 = A0_1
        L10_1 = A0_1.GetToCombinePakIndexByPakName
        L12_1 = L9_1
        L10_1 = L10_1(L11_1, L12_1)
        L11_1 = _UPVALUE1_
        L12_1 = "[LiteDownloadManager] GetRealSizeTotalByModuleName pakIndex:"
        L13_1 = _UPVALUE2_.tostring
        L14_1 = L10_1
        L13_1 = L13_1(L14_1)
        L12_1 = L12_1 .. L13_1
        L11_1(L12_1)
        L12_1 = A0_1
        L11_1 = A0_1.GetOldVersionPakNameByPakIndex
        L13_1 = L10_1
        L11_1 = L11_1(L12_1, L13_1)
        L13_1 = A0_1
        L12_1 = A0_1.GetPatchPakNameByPakIndex
        L14_1 = L10_1
        L12_1 = L12_1(L13_1, L14_1)
        L14_1 = A0_1
        L13_1 = A0_1.GetCachedPakNameByPakIndex
        L15_1 = L10_1
        L13_1 = L13_1(L14_1, L15_1)
        if L11_1 ~= nil and (L12_1 ~= nil or L13_1 ~= nil) then
          L14_1 = _UPVALUE1_
          L15_1 = "[LiteDownloadManager] GetRealSizeTotalByModuleName pakName:"
          L16_1 = L9_1
          L17_1 = " , replace to:"
          L18_1 = L12_1
          L15_1 = L15_1 .. L16_1 .. L17_1 .. L18_1
          L14_1(L15_1)
          if L12_1 ~= nil then
            L14_1 = _UPVALUE2_.table
            L14_1 = L14_1.contains
            L15_1 = A0_1.DictRealSizeCalcModuleInfo
            L15_1 = L15_1[A1_1]
            L16_1 = L12_1
            L14_1 = L14_1(L15_1, L16_1)
            if L14_1 then
              L14_1 = _UPVALUE1_
              L15_1 = "[LiteDownloadManager] GetRealSizeTotalByModuleName contains patchPakName:"
              L16_1 = L12_1
              L15_1 = L15_1 .. L16_1
              L14_1(L15_1)
            else
              L14_1 = _UPVALUE2_.table
              L14_1 = L14_1.insert
              L15_1 = A0_1.DictRealSizeCalcModuleInfo
              L15_1 = L15_1[A1_1]
              L16_1 = L12_1
              L14_1(L15_1, L16_1)
            end
            L14_1 = _ENV
            L15_1 = L14_1
            L14_1 = L14_1.GetFileStateAndSize
            L16_1 = L12_1
            L14_1, L15_1, L16_1 = L14_1(L15_1, L16_1)
            L4_1 = L4_1 + L16_1
            if L14_1 == true then
              L3_1 = L3_1 + L16_1
            else
              L3_1 = L3_1 + L15_1
            end
          end
          if L13_1 ~= nil then
            L14_1 = _UPVALUE2_.table
            L14_1 = L14_1.contains
            L15_1 = A0_1.DictRealSizeCalcModuleInfo
            L15_1 = L15_1[A1_1]
            L16_1 = L13_1
            L14_1 = L14_1(L15_1, L16_1)
            if L14_1 then
              L14_1 = _UPVALUE1_
              L15_1 = "[LiteDownloadManager] GetRealSizeTotalByModuleName contains catchedPakName:"
              L16_1 = L13_1
              L15_1 = L15_1 .. L16_1
              L14_1(L15_1)
            else
              L14_1 = _UPVALUE2_.table
              L14_1 = L14_1.insert
              L15_1 = A0_1.DictRealSizeCalcModuleInfo
              L15_1 = L15_1[A1_1]
              L16_1 = L13_1
              L14_1(L15_1, L16_1)
            end
            L14_1 = _ENV
            L15_1 = L14_1
            L14_1 = L14_1.GetFileStateAndSize
            L16_1 = L13_1
            L14_1, L15_1, L16_1 = L14_1(L15_1, L16_1)
            L4_1 = L4_1 + L16_1
            if L14_1 == true then
              L3_1 = L3_1 + L16_1
            else
              L3_1 = L3_1 + L15_1
            end
          end
        else
          L14_1 = _UPVALUE2_.table
          L14_1 = L14_1.contains
          L15_1 = A0_1.DictRealSizeCalcModuleInfo
          L15_1 = L15_1[A1_1]
          L16_1 = L9_1
          L14_1 = L14_1(L15_1, L16_1)
          if L14_1 then
            L14_1 = _UPVALUE1_
            L15_1 = "[LiteDownloadManager] GetRealSizeTotalByModuleName contains pakName:"
            L16_1 = L9_1
            L15_1 = L15_1 .. L16_1
            L14_1(L15_1)
          else
            L14_1 = _UPVALUE2_.table
            L14_1 = L14_1.insert
            L15_1 = A0_1.DictRealSizeCalcModuleInfo
            L15_1 = L15_1[A1_1]
            L16_1 = L9_1
            L14_1(L15_1, L16_1)
          end
          L14_1 = _ENV
          L15_1 = L14_1
          L14_1 = L14_1.GetFileStateAndSize
          L16_1 = L9_1
          L14_1, L15_1, L16_1 = L14_1(L15_1, L16_1)
          L4_1 = L4_1 + L16_1
          L18_1 = A0_1
          L17_1 = A0_1.CheckPakNameIsInCombined
          L19_1 = L9_1
          L17_1 = L17_1(L18_1, L19_1)
          if L17_1 == true or L14_1 == true then
            L3_1 = L3_1 + L16_1
          else
            L3_1 = L3_1 + L15_1
          end
        end
      end
      if L4_1 > L3_1 then
        L5_1 = A0_1.DictRealTotalSize
        L6_1 = L4_1 - L3_1
        L5_1[A1_1] = L6_1
      end
    end
  end
  L2_1 = A0_1.DictRealTotalSize
  L2_1 = L2_1[A1_1]
  if L2_1 == nil then
    L4_1 = A0_1
    L3_1 = A0_1.GetTotalSizeByModuleName
    L5_1 = A1_1
    return L3_1(L4_1, L5_1)
  end
  return L2_1
end

-- Original source =?, lines 2762-2801.
-- First live path: PRIMARY.debug.registry[number:1137]
Recovered.recovered_function__L2762_2801 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L4_1 = A0_1
  L3_1 = A0_1.IsUsingFastArrayReplication
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    return
  end
  L3_1 = _ENV
  L4_1 = _UPVALUE1_
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE2_.tostring
    L4_1 = _UPVALUE3_.GetItemName
    L5_1 = _UPVALUE2_.tonumber
    L7_1 = A2_1
    L6_1 = A2_1.GetIdName
    L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L6_1(L7_1)
    L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
    L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
    L4_1 = _UPVALUE1_
    L5_1 = "LootingServer:_OnItemArrayPostReplicatedAdd"
    L6_1 = A1_1
    L7_1 = L3_1
    L8_1 = A2_1.ItemGid
    L4_1(L5_1, L6_1, L7_1, L8_1)
  end
  L4_1 = A0_1
  L3_1 = A0_1.CheckServerEnabled
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = _UPVALUE4_
    L4_1 = "LootingServer:_OnItemArrayPostReplicatedAdd blocked because server not enabled"
    L3_1(L4_1)
    return
  end
  L3_1 = _UPVALUE2_.isvalid
  L4_1 = A1_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = _UPVALUE4_
    L4_1 = "LootingServer:_OnItemArrayPostReplicatedAdd lootObj is invalid"
    L3_1(L4_1)
    return
  end
  L4_1 = A0_1
  L3_1 = A0_1.GetSlotGroupByLootObj
  L5_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = _UPVALUE2_.ESlotGroup
  L4_1 = L4_1.None
  if L3_1 == L4_1 then
    L4_1 = _UPVALUE4_
    L5_1 = "LootingServer:_OnItemArrayPostReplicatedAdd fail to find slotGroup for lootObj"
    L4_1(L5_1)
    return
  end
  L5_1 = A0_1
  L4_1 = A0_1.GetSelfSlotGroup
  L4_1 = L4_1(L5_1)
  if L3_1 == L4_1 then
    L4_1 = A0_1._bHasFetchedPlayerItems
    if not L4_1 then
      L4_1 = _UPVALUE4_
      L5_1 = "LootingServer:_OnItemArrayPostReplicatedAdd has not ever fetched player items"
      L4_1(L5_1)
      return
    end
  end
  L5_1 = A0_1
  L4_1 = A0_1.GetItemDataByGid
  L6_1 = A2_1.ItemGid
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 then
    L5_1 = L4_1.modifyTimeStamp
    L6_1 = A2_1.ModifyTimeStamp
    if L5_1 >= L6_1 then
      L5_1 = _UPVALUE4_
      L6_1 = "LootingServer:_OnItemArrayPostReplicatedAdd oldItemData is more advanced than itemInfo"
      L5_1(L6_1)
      return
    end
  end
  L6_1 = A0_1
  L5_1 = A0_1._InitConfigForItemInfo
  L7_1 = A2_1
  L5_1(L6_1, L7_1)
  L6_1 = A0_1
  L5_1 = A0_1.GetChangeType
  L7_1 = L4_1
  L8_1 = A2_1
  L9_1 = L3_1
  L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1)
  L7_1 = A0_1
  L6_1 = A0_1._ObtainPropChange
  L8_1 = L5_1
  L9_1 = L4_1
  L10_1 = A2_1
  L11_1 = L3_1
  L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1)
  L8_1 = A0_1
  L7_1 = A0_1._AddPropChangeToList
  L9_1 = L6_1
  L7_1(L8_1, L9_1)
  L7_1 = _UPVALUE2_.LuaTickController
  L8_1 = L7_1
  L7_1 = L7_1.Get
  L7_1 = L7_1(L8_1)
  L8_1 = L7_1
  L7_1 = L7_1.RegisterTick
  L9_1 = A0_1
  L7_1(L8_1, L9_1)
end

-- Original source =?, lines 2803-2867.
-- First live path: PRIMARY.debug.registry[number:1139]
Recovered.recovered_function__L2803_2867 = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L4_1 = setdefault
  L5_1 = A3_1
  L6_1 = false
  L4_1 = L4_1(L5_1, L6_1)
  A3_1 = L4_1
  L4_1 = isvalid
  L5_1 = A1_1
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L4_1 = iscppvalid
    L5_1 = A2_1
    L4_1 = L4_1(L5_1)
    if L4_1 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  L5_1 = A0_1
  L4_1 = A0_1.IsUsingFastArrayReplication
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    return
  end
  L4_1 = _UPVALUE1_
  L5_1 = _UPVALUE2_
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L4_1 = tostring
    L5_1 = _UPVALUE3_.GetItemName
    L6_1 = tonumber
    L8_1 = A2_1
    L7_1 = A2_1.GetIdName
    L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L7_1(L8_1)
    L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
    L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
    L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
    L5_1 = _UPVALUE2_
    L6_1 = "LootingServer:_OnItemArrayPreReplicatedRemove"
    L7_1 = A1_1
    L8_1 = L4_1
    L9_1 = A2_1.ItemGid
    L5_1(L6_1, L7_1, L8_1, L9_1)
  end
  L5_1 = A0_1
  L4_1 = A0_1.CheckServerEnabled
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = _UPVALUE4_
    L5_1 = "LootingServer:_OnItemArrayPreReplicatedRemove blocked because server not enabled"
    L4_1(L5_1)
    return
  end
  L4_1 = isvalid
  L5_1 = A1_1
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = _UPVALUE4_
    L5_1 = "LootingServer:_OnItemArrayPreReplicatedRemove lootObj is invalid"
    L4_1(L5_1)
    return
  end
  L5_1 = A0_1
  L4_1 = A0_1.GetSlotGroupByLootObj
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = ESlotGroup
  L5_1 = L5_1.None
  if L4_1 == L5_1 then
    L5_1 = _UPVALUE4_
    L6_1 = "LootingServer:_OnItemArrayPreReplicatedRemove fail to find slotGroup for lootObj"
    L5_1(L6_1)
    return
  end
  L6_1 = A0_1
  L5_1 = A0_1.GetSelfSlotGroup
  L5_1 = L5_1(L6_1)
  if L4_1 == L5_1 then
    L5_1 = A0_1._bHasFetchedPlayerItems
    if not L5_1 then
      L5_1 = _UPVALUE4_
      L6_1 = "LootingServer:_OnItemArrayPreReplicatedRemove has not ever fetched player items"
      L5_1(L6_1)
      return
    end
  end
  L6_1 = A0_1
  L5_1 = A0_1.GetItemDataByGid
  L7_1 = A2_1.ItemGid
  L5_1 = L5_1(L6_1, L7_1)
  if L5_1 then
    L6_1 = L5_1.modifyTimeStamp
    L7_1 = A2_1.ModifyTimeStamp
    if L6_1 > L7_1 then
      L6_1 = _UPVALUE4_
      L7_1 = "LootingServer:_OnItemArrayPreReplicatedRemove oldItemData is more advanced than itemInfo"
      L6_1(L7_1)
      return
    end
  end
  if not A3_1 then
    L6_1 = false
    L8_1 = A0_1
    L7_1 = A0_1.GetSlotTypesByGroup
    L9_1 = L4_1
    L11_1 = A0_1
    L10_1 = A0_1.GetCurrentInteractorType
    L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L10_1(L11_1)
    L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
    L8_1 = pairs
    L9_1 = L7_1
    L8_1, L9_1, L10_1 = L8_1(L9_1)
    for L11_1, L12_1 in L8_1, L9_1, L10_1 do
      L13_1 = Server
      L13_1 = L13_1.InventoryServer
      L14_1 = L13_1
      L13_1 = L13_1.GetSlot
      L15_1 = L12_1
      L16_1 = L4_1
      L13_1 = L13_1(L14_1, L15_1, L16_1)
      if L13_1 then
        L15_1 = L13_1
        L14_1 = L13_1.HasItemByGid
        L16_1 = A2_1.ItemGid
        L14_1 = L14_1(L15_1, L16_1)
        if L14_1 then
          L6_1 = true
          break
        end
      end
    end
    if not L6_1 then
      L8_1 = _UPVALUE5_
      L8_1 = L8_1()
      L10_1 = L8_1
      L9_1 = L8_1.InitFromOtherItemInfo
      L11_1 = A2_1
      L9_1(L10_1, L11_1)
      L9_1 = Timer
      L9_1 = L9_1.DelayCall
      L10_1 = 0.1
      
      function L11_1(A0_2, A1_2)
        local L2_2, L3_2, L4_2, L5_2, L6_2
        L3_2 = A0_2
        L2_2 = A0_2._OnItemArrayPreReplicatedRemove
        L4_2 = A1_2
        L5_2 = _UPVALUE0_
        L6_2 = true
        L2_2(L3_2, L4_2, L5_2, L6_2)
      end
      
      L12_1 = A0_1
      L13_1 = A1_1
      L9_1(L10_1, L11_1, L12_1, L13_1)
      L9_1 = _UPVALUE4_
      L10_1 = "LootingServer:_OnItemArrayPreReplicatedRemove LootObj doesn't have item, delay process"
      L9_1(L10_1)
      return
    end
  end
  L7_1 = A0_1
  L6_1 = A0_1._InitConfigForItemInfo
  L8_1 = A2_1
  L6_1(L7_1, L8_1)
  L7_1 = A0_1
  L6_1 = A0_1._ObtainPropChange
  L8_1 = PropChangeType
  L8_1 = L8_1.Del
  L10_1 = A0_1
  L9_1 = A0_1.GetItemDataByGid
  L11_1 = A2_1.ItemGid
  L9_1 = L9_1(L10_1, L11_1)
  L10_1 = nil
  L11_1 = L4_1
  L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1)
  L8_1 = A0_1
  L7_1 = A0_1._AddPropChangeToList
  L9_1 = L6_1
  L7_1(L8_1, L9_1)
  L7_1 = LuaTickController
  L8_1 = L7_1
  L7_1 = L7_1.Get
  L7_1 = L7_1(L8_1)
  L8_1 = L7_1
  L7_1 = L7_1.RegisterTick
  L9_1 = A0_1
  L7_1(L8_1, L9_1)
end

-- Original source =?, lines 2837-2849.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetCachRealTotalSize]
Recovered.LiteDownloadManager_GetCachRealTotalSize = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = A0_1.DictCachRealTotalSize
  if L2_1 == nil then
    L2_1 = {}
    A0_1.DictCachRealTotalSize = L2_1
  end
  L2_1 = A0_1.DictCachRealTotalSize
  L2_1 = L2_1[A1_1]
  if L2_1 == nil then
    L4_1 = A0_1
    L3_1 = A0_1.GetRemainderSizeByModuleName
    L5_1 = A1_1
    L3_1 = L3_1(L4_1, L5_1)
    L2_1 = L3_1
    L3_1 = A0_1.DictCachRealTotalSize
    L3_1[A1_1] = L2_1
  end
  return L2_1
end

-- Original source =?, lines 2851-2861.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetCachRealTotalSize]
Recovered.LiteDownloadManager_SetCachRealTotalSize = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A0_1.DictCachRealTotalSize
  if L2_1 == nil then
    L2_1 = {}
    A0_1.DictCachRealTotalSize = L2_1
  end
  L3_1 = A0_1
  L2_1 = A0_1.GetRemainderSizeByModuleName
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 ~= nil then
    L3_1 = A0_1.DictCachRealTotalSize
    L3_1[A1_1] = L2_1
  end
end

-- Original source =?, lines 2863-2886.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetDeleteSizeByModuleName]
Recovered.LiteDownloadManager_GetDeleteSizeByModuleName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L2_1 = 0
  L4_1 = A0_1
  L3_1 = A0_1.GetPakNamesByModuleName
  L5_1 = A1_1
  L6_1 = true
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  L4_1 = pairs
  L5_1 = L3_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = string
    L9_1 = L9_1.find
    L10_1 = L8_1
    L11_1 = "%.bin$"
    L9_1 = L9_1(L10_1, L11_1)
    if L9_1 then
      L10_1 = A0_1
      L9_1 = A0_1.GetPufferFileStateAndSize
      L11_1 = L8_1
      L9_1, L10_1, L11_1 = L9_1(L10_1, L11_1)
      L2_1 = L2_1 + L11_1
    else
      L10_1 = L8_1
      L9_1 = L8_1.match
      L11_1 = "pakchunk(%d+)"
      L9_1 = L9_1(L10_1, L11_1)
      L10_1 = table
      L10_1 = L10_1.contains
      L11_1 = _UPVALUE1_
      L12_1 = L9_1
      L10_1 = L10_1(L11_1, L12_1)
      if L10_1 == true then
        L11_1 = A0_1
        L10_1 = A0_1.GetHDPakNameByPakID
        L12_1 = L9_1
        L10_1 = L10_1(L11_1, L12_1)
        L12_1 = A0_1
        L11_1 = A0_1.GetPufferFileStateAndSize
        L13_1 = L8_1
        L11_1, L12_1, L13_1 = L11_1(L12_1, L13_1)
        L2_1 = L2_1 + L13_1
        if L10_1 ~= nil then
          L15_1 = A0_1
          L14_1 = A0_1.GetPufferFileStateAndSize
          L16_1 = L10_1
          L14_1, L15_1, L16_1 = L14_1(L15_1, L16_1)
          L2_1 = L2_1 + L16_1
        end
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 2869-2908.
-- First live path: PRIMARY.debug.registry[number:1141]
Recovered.recovered_function__L2869_2908 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L4_1 = A0_1
  L3_1 = A0_1.IsUsingFastArrayReplication
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    return
  end
  L3_1 = _ENV
  L4_1 = _UPVALUE1_
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE2_.tostring
    L4_1 = _UPVALUE3_.GetItemName
    L5_1 = _UPVALUE2_.tonumber
    L7_1 = A2_1
    L6_1 = A2_1.GetIdName
    L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L6_1(L7_1)
    L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
    L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
    L4_1 = _UPVALUE1_
    L5_1 = "LootingServer:_OnItemArrayPostReplicatedChange"
    L6_1 = A1_1
    L7_1 = L3_1
    L8_1 = A2_1.ItemGid
    L4_1(L5_1, L6_1, L7_1, L8_1)
  end
  L4_1 = A0_1
  L3_1 = A0_1.CheckServerEnabled
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = _UPVALUE4_
    L4_1 = "LootingServer:_OnItemArrayPostReplicatedChange blocked because server not enabled"
    L3_1(L4_1)
    return
  end
  L3_1 = _UPVALUE2_.isvalid
  L4_1 = A1_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = _UPVALUE4_
    L4_1 = "LootingServer:_OnItemArrayPostReplicatedChange lootObj is invalid"
    L3_1(L4_1)
    return
  end
  L4_1 = A0_1
  L3_1 = A0_1.GetSlotGroupByLootObj
  L5_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = _UPVALUE2_.ESlotGroup
  L4_1 = L4_1.None
  if L3_1 == L4_1 then
    L4_1 = _UPVALUE4_
    L5_1 = "LootingServer:_OnItemArrayPostReplicatedChange fail to find slotGroup for lootObj"
    L4_1(L5_1)
    return
  end
  L5_1 = A0_1
  L4_1 = A0_1.GetSelfSlotGroup
  L4_1 = L4_1(L5_1)
  if L3_1 == L4_1 then
    L4_1 = A0_1._bHasFetchedPlayerItems
    if not L4_1 then
      L4_1 = _UPVALUE4_
      L5_1 = "LootingServer:_OnItemArrayPostReplicatedChange has not ever fetched player items"
      L4_1(L5_1)
      return
    end
  end
  L5_1 = A0_1
  L4_1 = A0_1.GetItemDataByGid
  L6_1 = A2_1.ItemGid
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 then
    L5_1 = L4_1.modifyTimeStamp
    L6_1 = A2_1.ModifyTimeStamp
    if L5_1 >= L6_1 then
      L5_1 = _UPVALUE4_
      L6_1 = "LootingServer:_OnItemArrayPostReplicatedChange oldItemData is more advanced than itemInfo"
      L5_1(L6_1)
      return
    end
  end
  L6_1 = A0_1
  L5_1 = A0_1._InitConfigForItemInfo
  L7_1 = A2_1
  L5_1(L6_1, L7_1)
  L6_1 = A0_1
  L5_1 = A0_1.GetChangeType
  L7_1 = L4_1
  L8_1 = A2_1
  L9_1 = L3_1
  L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1)
  L7_1 = A0_1
  L6_1 = A0_1._ObtainPropChange
  L8_1 = L5_1
  L9_1 = L4_1
  L10_1 = A2_1
  L11_1 = L3_1
  L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1)
  L8_1 = A0_1
  L7_1 = A0_1._AddPropChangeToList
  L9_1 = L6_1
  L7_1(L8_1, L9_1)
  L7_1 = _UPVALUE2_.LuaTickController
  L8_1 = L7_1
  L7_1 = L7_1.Get
  L7_1 = L7_1(L8_1)
  L8_1 = L7_1
  L7_1 = L7_1.RegisterTick
  L9_1 = A0_1
  L7_1(L8_1, L9_1)
end

-- Original source =?, lines 2889-2899.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetRemainderSizeByModuleNameWithCach]
Recovered.LiteDownloadManager_GetRemainderSizeByModuleNameWithCach = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = A0_1.DictModuleRemainderSize
  if L2_1 then
    L2_1 = A0_1.DictModuleRemainderSize
    L2_1 = L2_1[A1_1]
    if L2_1 ~= nil then
      L3_1 = _ENV
      L4_1 = "[LiteDownloadManager] GetRemainderSizeByModuleNameWithCach cachedSize:"
      L5_1 = _UPVALUE1_.tostring
      L6_1 = L2_1
      L5_1 = L5_1(L6_1)
      L6_1 = ", moduleName:"
      L7_1 = A1_1
      L4_1 = L4_1 .. L5_1 .. L6_1 .. L7_1
      L3_1(L4_1)
      return L2_1
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1.GetRemainderSizeByModuleName
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 2901-3014.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetRemainderSizeByModuleName]
Recovered.LiteDownloadManager_GetRemainderSizeByModuleName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
  L2_1 = _ENV
  L2_1 = L2_1 == nil
  L4_1 = A0_1
  L3_1 = A0_1.IsQuestDownloading
  L3_1 = L3_1(L4_1)
  if not L3_1 or L2_1 then
    L3_1 = A0_1.DictModuleRemainderSize
    if not L3_1 then
      L3_1 = {}
    end
    A0_1.DictModuleRemainderSize = L3_1
    L3_1 = A0_1.DictModuleRemainderSize
    L3_1 = L3_1[A1_1]
    if L3_1 ~= nil then
      return L3_1
    end
  end
  L3_1 = A0_1.DictModuleNameAndPaks
  if L3_1 == nil then
    L3_1 = {}
    A0_1.DictModuleNameAndPaks = L3_1
  end
  L3_1 = 0
  L4_1 = 0
  L5_1 = {}
  L6_1 = A0_1.DictModuleNameAndPaks
  L6_1 = L6_1[A1_1]
  if L6_1 == nil then
    L8_1 = A0_1
    L7_1 = A0_1.GetPakNamesByModuleName
    L9_1 = A1_1
    L10_1 = true
    L7_1 = L7_1(L8_1, L9_1, L10_1)
    L6_1 = L7_1
    L7_1 = A0_1.DictModuleNameAndPaks
    L8_1 = {}
    L7_1[A1_1] = L8_1
    L7_1 = _UPVALUE1_
    L8_1 = "[LiteDownloadManager] GetRemainderSizeByModuleName moduleName:"
    L9_1 = A1_1
    L8_1 = L8_1 .. L9_1
    L7_1(L8_1)
    L7_1 = _UPVALUE2_.pairs
    L8_1 = L6_1
    L7_1, L8_1, L9_1 = L7_1(L8_1)
    for L10_1, L11_1 in L7_1, L8_1, L9_1 do
      L12_1 = _UPVALUE2_.string
      L12_1 = L12_1.find
      L13_1 = L11_1
      L14_1 = ".pak"
      L15_1 = 1
      L16_1 = true
      L12_1 = L12_1(L13_1, L14_1, L15_1, L16_1)
      if L12_1 then
        L12_1 = L5_1[L11_1]
        if L12_1 ~= true then
          L13_1 = A0_1
          L12_1 = A0_1.GetToCombinePakIndexByPakName
          L14_1 = L11_1
          L12_1 = L12_1(L13_1, L14_1)
          L14_1 = A0_1
          L13_1 = A0_1.GetOldVersionPakNameByPakIndex
          L15_1 = L12_1
          L13_1 = L13_1(L14_1, L15_1)
          L15_1 = A0_1
          L14_1 = A0_1.GetPatchPakNameByPakIndex
          L16_1 = L12_1
          L14_1 = L14_1(L15_1, L16_1)
          L16_1 = A0_1
          L15_1 = A0_1.GetCachedPakNameByPakIndex
          L17_1 = L12_1
          L15_1 = L15_1(L16_1, L17_1)
          if L13_1 ~= nil and (L14_1 ~= nil or L15_1 ~= nil) then
            if L14_1 ~= nil then
              L16_1 = _UPVALUE1_
              L17_1 = "[LiteDownloadManager] GetRemainderSizeByModuleName pakName:"
              L18_1 = L11_1
              L19_1 = " , replace to patchPakName:"
              L20_1 = L14_1
              L17_1 = L17_1 .. L18_1 .. L19_1 .. L20_1
              L16_1(L17_1)
              L5_1[L14_1] = true
              L16_1 = _UPVALUE2_.table
              L16_1 = L16_1.insert
              L17_1 = A0_1.DictModuleNameAndPaks
              L17_1 = L17_1[A1_1]
              L18_1 = L14_1
              L16_1(L17_1, L18_1)
            end
            if L15_1 ~= nil then
              L16_1 = _UPVALUE1_
              L17_1 = "[LiteDownloadManager] GetRemainderSizeByModuleName pakName:"
              L18_1 = L11_1
              L19_1 = " , replace to catchedPakName:"
              L20_1 = L15_1
              L17_1 = L17_1 .. L18_1 .. L19_1 .. L20_1
              L16_1(L17_1)
              L5_1[L15_1] = true
              L16_1 = _UPVALUE2_.table
              L16_1 = L16_1.insert
              L17_1 = A0_1.DictModuleNameAndPaks
              L17_1 = L17_1[A1_1]
              L18_1 = L15_1
              L16_1(L17_1, L18_1)
            end
          else
            L5_1[L11_1] = true
            L16_1 = _UPVALUE2_.table
            L16_1 = L16_1.insert
            L17_1 = A0_1.DictModuleNameAndPaks
            L17_1 = L17_1[A1_1]
            L18_1 = L11_1
            L16_1(L17_1, L18_1)
          end
      end
      else
        L5_1[L11_1] = true
        L12_1 = _UPVALUE2_.table
        L12_1 = L12_1.insert
        L13_1 = A0_1.DictModuleNameAndPaks
        L13_1 = L13_1[A1_1]
        L14_1 = L11_1
        L12_1(L13_1, L14_1)
      end
    end
    L7_1 = A0_1.DictModuleNameAndPaks
    L6_1 = L7_1[A1_1]
  end
  L7_1 = A0_1.combinePath
  L8_1 = _UPVALUE2_.pairs
  L9_1 = L6_1
  L8_1, L9_1, L10_1 = L8_1(L9_1)
  for L11_1, L12_1 in L8_1, L9_1, L10_1 do
    L13_1 = nil
    if L7_1 ~= nil then
      L14_1 = _UPVALUE2_.string
      L14_1 = L14_1.find
      L15_1 = L12_1
      L16_1 = L7_1
      L17_1 = 1
      L18_1 = true
      L14_1 = L14_1(L15_1, L16_1, L17_1, L18_1)
      L13_1 = L14_1
    end
    if L13_1 then
      L15_1 = A0_1
      L14_1 = A0_1.GetPufferFileStateAndSizeWithCachAndModuleName
      L16_1 = L12_1
      L17_1 = A1_1
      L14_1, L15_1, L16_1 = L14_1(L15_1, L16_1, L17_1)
      L3_1 = L3_1 + L16_1
      L17_1 = false
      if L14_1 == false then
        L19_1 = A0_1
        L18_1 = A0_1.GetToCombinePakIndexByPakName
        L20_1 = L12_1
        L18_1 = L18_1(L19_1, L20_1)
        L20_1 = A0_1
        L19_1 = A0_1.GetNowVersionPakNameByPakIndex
        L21_1 = L18_1
        L19_1 = L19_1(L20_1, L21_1)
        L21_1 = A0_1
        L20_1 = A0_1.CheckPakNameIsInCombined
        L22_1 = L19_1
        L20_1 = L20_1(L21_1, L22_1)
        L17_1 = L20_1
      end
      if L14_1 or L17_1 then
        L4_1 = L4_1 + L16_1
      else
        L4_1 = L4_1 + L15_1
      end
    else
      L15_1 = A0_1
      L14_1 = A0_1.GetPufferFileStateAndSizeWithCachAndModuleName
      L16_1 = L12_1
      L17_1 = A1_1
      L14_1, L15_1, L16_1 = L14_1(L15_1, L16_1, L17_1)
      L17_1 = false
      if L14_1 == false then
        L19_1 = A0_1
        L18_1 = A0_1.CheckPakNameIsInCombined
        L20_1 = L12_1
        L18_1 = L18_1(L19_1, L20_1)
        L17_1 = L18_1
      end
      L3_1 = L3_1 + L16_1
      if L14_1 == true or L17_1 == true then
        L4_1 = L4_1 + L16_1
      else
        L4_1 = L4_1 + L15_1
      end
    end
  end
  L8_1 = L3_1 - L4_1
  if L8_1 <= 0 then
    L8_1 = 0
  end
  L10_1 = A0_1
  L9_1 = A0_1.IsQuestDownloading
  L9_1 = L9_1(L10_1)
  if L9_1 or L2_1 then
    L9_1 = A0_1.DictModuleRemainderSize
    if L9_1 == nil then
      L9_1 = {}
      A0_1.DictModuleRemainderSize = L9_1
    end
    L9_1 = A0_1.DictModuleRemainderSize
    L9_1[A1_1] = L8_1
  end
  return L8_1
end

-- Original source =?, lines 3016-3119.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetMultiModuleRemainderSize]
Recovered.LiteDownloadManager_GetMultiModuleRemainderSize = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
  if A1_1 ~= nil then
    L2_1 = #A1_1
    if not (L2_1 <= 0) then
      goto lbl_8
    end
  end
  L2_1 = 0
  do return L2_1 end
  ::lbl_8::
  L2_1 = A0_1.DictModuleNameAndPaks
  if L2_1 == nil then
    L2_1 = {}
    A0_1.DictModuleNameAndPaks = L2_1
  end
  L2_1 = 0
  L3_1 = 0
  L4_1 = {}
  L5_1 = pairs
  L6_1 = A1_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = A0_1.DictModuleNameAndPaks
    L10_1 = L10_1[L9_1]
    if L10_1 == nil then
      L12_1 = A0_1
      L11_1 = A0_1.GetPakNamesByModuleName
      L13_1 = L9_1
      L14_1 = true
      L11_1 = L11_1(L12_1, L13_1, L14_1)
      L10_1 = L11_1
      L11_1 = A0_1.DictModuleNameAndPaks
      L12_1 = {}
      L11_1[L9_1] = L12_1
      L11_1 = pairs
      L12_1 = L10_1
      L11_1, L12_1, L13_1 = L11_1(L12_1)
      for L14_1, L15_1 in L11_1, L12_1, L13_1 do
        L17_1 = A0_1
        L16_1 = A0_1.GetToCombinePakIndexByPakName
        L18_1 = L15_1
        L16_1 = L16_1(L17_1, L18_1)
        L18_1 = A0_1
        L17_1 = A0_1.GetOldVersionPakNameByPakIndex
        L19_1 = L16_1
        L17_1 = L17_1(L18_1, L19_1)
        L19_1 = A0_1
        L18_1 = A0_1.GetPatchPakNameByPakIndex
        L20_1 = L16_1
        L18_1 = L18_1(L19_1, L20_1)
        L20_1 = A0_1
        L19_1 = A0_1.GetCachedPakNameByPakIndex
        L21_1 = L16_1
        L19_1 = L19_1(L20_1, L21_1)
        if L17_1 ~= nil and (L18_1 ~= nil or L19_1 ~= nil) then
          if L18_1 ~= nil then
            L20_1 = _UPVALUE1_
            L21_1 = "[LiteDownloadManager] GetMultiModuleRemainderSize pakName:"
            L22_1 = L15_1
            L23_1 = " , replace to patchPakName:"
            L24_1 = L18_1
            L21_1 = L21_1 .. L22_1 .. L23_1 .. L24_1
            L20_1(L21_1)
            L20_1 = table
            L20_1 = L20_1.insert
            L21_1 = A0_1.DictModuleNameAndPaks
            L21_1 = L21_1[L9_1]
            L22_1 = L18_1
            L20_1(L21_1, L22_1)
          end
          if L19_1 ~= nil then
            L20_1 = _UPVALUE1_
            L21_1 = "[LiteDownloadManager] GetMultiModuleRemainderSize pakName:"
            L22_1 = L15_1
            L23_1 = " , replace to catchedPakName:"
            L24_1 = L19_1
            L21_1 = L21_1 .. L22_1 .. L23_1 .. L24_1
            L20_1(L21_1)
            L20_1 = table
            L20_1 = L20_1.insert
            L21_1 = A0_1.DictModuleNameAndPaks
            L21_1 = L21_1[L9_1]
            L22_1 = L19_1
            L20_1(L21_1, L22_1)
          end
        else
          L20_1 = table
          L20_1 = L20_1.insert
          L21_1 = A0_1.DictModuleNameAndPaks
          L21_1 = L21_1[L9_1]
          L22_1 = L15_1
          L20_1(L21_1, L22_1)
        end
      end
      L11_1 = A0_1.DictModuleNameAndPaks
      L10_1 = L11_1[L9_1]
    end
    L11_1 = A0_1.combinePath
    L12_1 = pairs
    L13_1 = L10_1
    L12_1, L13_1, L14_1 = L12_1(L13_1)
    for L15_1, L16_1 in L12_1, L13_1, L14_1 do
      L17_1 = L4_1[L16_1]
      if L17_1 ~= true then
        L17_1 = nil
        if L11_1 ~= nil then
          L18_1 = string
          L18_1 = L18_1.find
          L19_1 = L16_1
          L20_1 = L11_1
          L21_1 = 1
          L22_1 = true
          L18_1 = L18_1(L19_1, L20_1, L21_1, L22_1)
          L17_1 = L18_1
        end
        if L17_1 then
          L19_1 = A0_1
          L18_1 = A0_1.GetPufferFileStateAndSizeWithCachDeep
          L20_1 = L16_1
          L18_1, L19_1, L20_1 = L18_1(L19_1, L20_1)
          L2_1 = L2_1 + L20_1
          L21_1 = false
          if L18_1 == false then
            L23_1 = A0_1
            L22_1 = A0_1.GetToCombinePakIndexByPakName
            L24_1 = L16_1
            L22_1 = L22_1(L23_1, L24_1)
            L24_1 = A0_1
            L23_1 = A0_1.GetNowVersionPakNameByPakIndex
            L25_1 = L22_1
            L23_1 = L23_1(L24_1, L25_1)
            L25_1 = A0_1
            L24_1 = A0_1.CheckPakNameIsInCombined
            L26_1 = L23_1
            L24_1 = L24_1(L25_1, L26_1)
            L21_1 = L24_1
          end
          if L18_1 or L21_1 then
            L3_1 = L3_1 + L20_1
          else
            L3_1 = L3_1 + L19_1
          end
        else
          L19_1 = A0_1
          L18_1 = A0_1.GetPufferFileStateAndSizeWithCachDeep
          L20_1 = L16_1
          L18_1, L19_1, L20_1 = L18_1(L19_1, L20_1)
          L2_1 = L2_1 + L20_1
          L21_1 = false
          if L18_1 == false then
            L23_1 = A0_1
            L22_1 = A0_1.CheckPakNameIsInCombined
            L24_1 = L16_1
            L22_1 = L22_1(L23_1, L24_1)
            L21_1 = L22_1
          end
          if L18_1 == true or L21_1 == true then
            L3_1 = L3_1 + L20_1
          else
            L3_1 = L3_1 + L19_1
          end
        end
        L4_1[L16_1] = true
      else
      end
    end
  end
  L5_1 = L2_1 - L3_1
  if L5_1 <= 0 then
    L5_1 = 0
  end
  return L5_1
end

-- Original source =?, lines 3036-3038.
-- First live path: PRIMARY.debug.registry[number:1145]
Recovered.recovered_function__L3036_3038 = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1._TrySendNightVisionInfo
  L1_1(L2_1)
end

-- Original source =?, lines 3094-3100.
-- First live path: PRIMARY.debug.registry[number:3907]
Recovered.recovered_function__L3094_3100 = function()
  local L0_1, L1_1
  bLocalFocus = true
  L0_1 = _UPVALUE1_.IsGameAndSolMode
  L0_1 = L0_1()
  if not L0_1 then
    return
  end
  L0_1 = RemoveInGameGuideDelegate_SOL
  L0_1()
  L0_1 = AddInGameGuideDelegate_SOL
  L0_1()
end

-- Original source =?, lines 3102-3107.
-- First live path: PRIMARY.debug.registry[number:3909]
Recovered.recovered_function__L3102_3107 = function()
  local L0_1, L1_1
  bLocalFocus = false
  L0_1 = _UPVALUE1_.IsGameAndSolMode
  L0_1 = L0_1()
  if not L0_1 then
    return
  end
  L0_1 = RemoveInGameGuideDelegate_SOL
  L0_1()
end

-- Original source =?, lines 3109-3137.
-- First live path: PRIMARY.debug.registry[number:9059]
Recovered.recovered_function__L3109_3137 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = isvalid
  L4_1 = _UPVALUE1_.cacheHealthCom
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    return
  end
  L3_1 = _UPVALUE2_.IsGameAndSolMode
  L3_1 = L3_1()
  if not L3_1 then
    return
  end
  L3_1 = Module
  L3_1 = L3_1.Guide
  L3_1 = L3_1.Field
  L4_1 = L3_1.inGamePlayerHealth
  L3_1.inGamePlayerHealth = A1_1
  L3_1.inGamePlayerMaxHealth = A2_1
  if A1_1 < L4_1 then
    L5_1 = A1_1 / A2_1
    L6_1 = _UPVALUE1_.guideHealthPercent
    if L5_1 <= L6_1 then
      L5_1 = {}
      L6_1 = IsHD
      L6_1 = L6_1()
      if L6_1 then
        L6_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
        L7_1 = _UPVALUE3_.EGuideStage
        L7_1 = L7_1.solScriptMatchPlayerStateHealthHD
        L6_1 = L6_1(L7_1)
        if L6_1 then
          L6_1 = table
          L6_1 = L6_1.insert
          L7_1 = L5_1
          L8_1 = _UPVALUE3_.TableGuideStageConfig
          L9_1 = _UPVALUE3_.EGuideStage
          L9_1 = L9_1.solScriptMatchPlayerStateHealthHD
          L8_1 = L8_1[L9_1]
          L6_1(L7_1, L8_1)
        end
      else
        L6_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
        L7_1 = _UPVALUE3_.EGuideStage
        L7_1 = L7_1.playerStateHealth
        L6_1 = L6_1(L7_1)
        if L6_1 then
          L6_1 = table
          L6_1 = L6_1.insert
          L7_1 = L5_1
          L8_1 = _UPVALUE3_.TableGuideStageConfig
          L9_1 = _UPVALUE3_.EGuideStage
          L9_1 = L9_1.playerStateHealth
          L8_1 = L8_1[L9_1]
          L6_1(L7_1, L8_1)
        end
      end
      L6_1 = _UPVALUE2_.TryStartGuideStage
      L7_1 = L5_1
      L6_1(L7_1)
    end
  end
end

-- Original source =?, lines 3121-3123.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetDownlaodSpeed]
Recovered.LiteDownloadManager_GetDownlaodSpeed = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetDownloadSpeed
  return L1_1(L2_1)
end

-- Original source =?, lines 3125-3164.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetDownloadProgressInfoByModuleName]
Recovered.LiteDownloadManager_GetDownloadProgressInfoByModuleName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = _ENV[A1_1]
  L4_1 = A0_1
  L3_1 = A0_1.GetRemainderSizeByModuleNameWithCach
  L5_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1)
  L5_1 = A0_1
  L4_1 = A0_1.GetCachRealTotalSize
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  L2_1 = L4_1 - L3_1
  if L2_1 < 0 then
    L2_1 = 0
  end
  if L4_1 < L2_1 then
    L2_1 = L4_1
  end
  L5_1 = _UPVALUE1_[A1_1]
  if L5_1 == nil then
    L6_1 = {}
    _UPVALUE1_[A1_1] = L6_1
    L6_1 = _UPVALUE1_[A1_1]
    L6_1.FormatSize = "- / -MB"
    L6_1 = _UPVALUE1_[A1_1]
    L6_1.PercentValue = 0.0
    L6_1 = _UPVALUE1_[A1_1]
    L6_1.FormatNowSize = "-MB"
    L6_1 = _UPVALUE1_[A1_1]
    L6_1.FormatTotal2SubSize = "-MB"
    L5_1 = _UPVALUE1_[A1_1]
  end
  if L4_1 ~= nil and 0 < L4_1 then
    L6_1 = _UPVALUE2_.math
    L6_1 = L6_1.round
    L7_1 = L2_1 / L4_1
    L7_1 = L7_1 * 1000
    L6_1 = L6_1(L7_1)
    L6_1 = L6_1 / 10
    L7_1 = _UPVALUE2_.string
    L7_1 = L7_1.format
    L8_1 = "%.1f / %.1fMB (%.1f%%)"
    L9_1 = _UPVALUE3_
    L9_1 = L2_1 / L9_1
    L10_1 = _UPVALUE3_
    L10_1 = L4_1 / L10_1
    L11_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1)
    L5_1.FormatSize = L7_1
    L5_1.PercentValue = L6_1
    L8_1 = _UPVALUE2_.string
    L8_1 = L8_1.format
    L9_1 = "%.1fMB"
    L10_1 = _UPVALUE3_
    L10_1 = L2_1 / L10_1
    L8_1 = L8_1(L9_1, L10_1)
    L5_1.FormatNowSize = L8_1
    L8_1 = _UPVALUE2_.string
    L8_1 = L8_1.format
    L9_1 = "%.1fMB"
    L10_1 = L4_1 - L2_1
    L11_1 = _UPVALUE3_
    L10_1 = L10_1 / L11_1
    L8_1 = L8_1(L9_1, L10_1)
    L5_1.FormatTotal2SubSize = L8_1
  end
  return L5_1
end

-- Original source =?, lines 3139-3158.
-- First live path: PRIMARY.debug.registry[number:7633]
Recovered.recovered_function__L3139_3158 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = _ENV
  L4_1 = "_OnCharacterIsAliveStateChanged"
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = _UPVALUE1_.isvalid
  L4_1 = _UPVALUE2_.cacheHealthCom
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = _UPVALUE1_.error
    L4_1 = "_OnCharacterIsAliveStateChanged, cacheHealthCom is invalid"
    L3_1(L4_1)
    return
  end
  L3_1 = _UPVALUE3_.IsGameAndSolMode
  L3_1 = L3_1()
  if not L3_1 then
    return
  end
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Guide
  L3_1 = L3_1.Field
  L3_1 = L3_1.InGameIsAliveState
  L4_1 = L3_1
  L3_1 = L3_1.Set
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE4_.ECharacterLiveStatus_ImpendingDeath
  if A1_1 == L3_1 then
    L3_1 = _UPVALUE3_.DoStopAllGuide
    L4_1 = true
    L3_1(L4_1)
  end
end

-- Original source =?, lines 3170-3190.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetDownlaodedProgress]
Recovered.LiteDownloadManager_GetDownlaodedProgress = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = -1
  L2_1 = _ENV
  if L2_1 == true then
    L2_1 = 0
    L3_1 = _UPVALUE1_.pairs
    L4_1 = _UPVALUE2_
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L2_1 = L2_1 + L7_1
    end
    L3_1 = 0
    L4_1 = _UPVALUE1_.pairs
    L5_1 = _UPVALUE3_
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L3_1 = L3_1 + L8_1
    end
    if 0 < L2_1 then
      L1_1 = L3_1 / L2_1
    end
  end
  return L1_1
end

-- Original source =?, lines 3173-3183.
-- First live path: PRIMARY.debug.registry[number:4689].<upvalue:(*no name)>
Recovered.no_name__L3173_3183 = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1
  L4_1 = Timer
  L4_1 = L4_1.DelayCall
  L5_1 = A0_1

  function L6_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = Server
    L0_2 = L0_2.InventoryServer
    L1_2 = L0_2
    L0_2 = L0_2.GetSlot
    L2_2 = _UPVALUE1_
    L3_2 = _UPVALUE2_
    L0_2 = L0_2(L1_2, L2_2, L3_2)
    if L0_2 then
      L2_2 = L0_2
      L1_2 = L0_2.GetEquipItem
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L2_2 = _UPVALUE3_
        L2_2()
      end
    end
  end

  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 3185-3205.
-- First live path: PRIMARY.debug.registry[number:4689]
Recovered.recovered_function__L3185_3205 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L3_1 = _ENV
  L4_1 = "_OnHelmetArmorInfoChanged"
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = _UPVALUE1_.isvalid
  L4_1 = _UPVALUE2_.cacheHealthCom
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    return
  end
  L3_1 = A1_1
  L4_1 = A2_1
  L5_1 = _UPVALUE1_.Module
  L5_1 = L5_1.Guide
  L5_1 = L5_1.Field
  L6_1 = L5_1.inGamePlayerHelmetArmor
  L5_1.inGamePlayerHelmetArmor = L3_1
  L5_1.inGamePlayerHelmetMaxArmor = A2_1
  if L3_1 < L6_1 then
    L7_1 = L3_1 / L4_1
    L8_1 = _UPVALUE2_.guideArmorPercent
    if L7_1 <= L8_1 then
      L7_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
      L8_1 = _UPVALUE4_.EGuideStage
      L8_1 = L8_1.playerStateArmor
      L7_1 = L7_1(L8_1)
      if L7_1 then
        L7_1 = _UPVALUE5_
        L8_1 = 0.1
        L9_1 = _UPVALUE1_.ESlotType
        L9_1 = L9_1.Helmet
        L10_1 = _UPVALUE1_.ESlotGroup
        L10_1 = L10_1.Player
        
        function L11_1()
          local L0_2, L1_2
          L0_2 = _UPVALUE0_
          L1_2 = _UPVALUE1_.EGuideStage
          L1_2 = L1_2.playerStateArmor
          L0_2(L1_2)
        end
        
        L7_1(L8_1, L9_1, L10_1, L11_1)
      end
    end
  end
end

-- Original source =?, lines 3192-3196.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ReportDLCUpdateEvent]
Recovered.LiteDownloadManager_ReportDLCUpdateEvent = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1, A7_1, A8_1, A9_1, A10_1)
  local L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
  L11_1 = _ENV
  L12_1 = L11_1
  L11_1 = L11_1.ReportDLCUpdateEvent
  L13_1 = A1_1
  L14_1 = A2_1
  L15_1 = A3_1
  L16_1 = A4_1
  L17_1 = A5_1
  L18_1 = A6_1
  L19_1 = A7_1
  L20_1 = A8_1
  L21_1 = A9_1
  L22_1 = A10_1
  L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1)
end

-- Original source =?, lines 3198-3200.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetReportServerFlag]
Recovered.LiteDownloadManager_SetReportServerFlag = function(A0_1, A1_1)
  A0_1.bFlag = A1_1
end

-- Original source =?, lines 3202-3204.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetFakeProgressFromCPP]
Recovered.LiteDownloadManager_GetFakeProgressFromCPP = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.GetFakeProgressWithPercent
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3207-3227.
-- First live path: PRIMARY.debug.registry[number:8904]
Recovered.recovered_function__L3207_3227 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L3_1 = isvalid
  L4_1 = _UPVALUE1_.cacheHealthCom
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    return
  end
  L3_1 = A1_1
  L4_1 = A2_1
  L5_1 = Module
  L5_1 = L5_1.Guide
  L5_1 = L5_1.Field
  L6_1 = L5_1.inGamePlayerArmor
  L5_1.inGamePlayerArmor = L3_1
  L5_1.inGamePlayerMaxArmor = A2_1
  if L3_1 < L6_1 then
    L7_1 = L3_1 / L4_1
    L8_1 = _UPVALUE1_.guideArmorPercent
    if L7_1 <= L8_1 then
      L7_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
      L8_1 = _UPVALUE3_.EGuideStage
      L8_1 = L8_1.playerStateArmor
      L7_1 = L7_1(L8_1)
      if L7_1 then
        L7_1 = _UPVALUE4_
        L8_1 = 0.1
        L9_1 = ESlotType
        L9_1 = L9_1.BreastPlate
        L10_1 = ESlotGroup
        L10_1 = L10_1.Player
        
        function L11_1()
          local L0_2, L1_2
          L0_2 = _UPVALUE0_
          L1_2 = _UPVALUE1_.EGuideStage
          L1_2 = L1_2.playerStateArmor
          L0_2(L1_2)
        end
        
        L7_1(L8_1, L9_1, L10_1, L11_1)
      end
    end
  end
end

-- Original source =?, lines 3208-3220.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ResetAllDownloadedQuestIDs]
Recovered.LiteDownloadManager_ResetAllDownloadedQuestIDs = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = A0_1.bFlag
  if L1_1 ~= true then
    L1_1 = DFHD_LUA
    if not L1_1 then
      goto lbl_37
    end
  end
  L2_1 = A0_1
  L1_1 = A0_1.GetDownloadedQuestIDs
  L1_1 = L1_1(L2_1)
  L2_1 = Server
  L2_1 = L2_1.LitePackServer
  if L2_1 ~= nil then
    L2_1 = Server
    L2_1 = L2_1.LitePackServer
    L2_1 = L2_1.bValid
    if L2_1 == true then
      L2_1 = Server
      L2_1 = L2_1.LitePackServer
      L3_1 = L2_1
      L2_1 = L2_1.SetQuestIDBlackList
      L4_1 = A0_1.blackQuestIDS
      L2_1(L3_1, L4_1)
      L2_1 = Server
      L2_1 = L2_1.LitePackServer
      L3_1 = L2_1
      L2_1 = L2_1.ResetAllDownloadedQuestIDs
      L4_1 = L1_1
      L2_1(L3_1, L4_1)
    end
  end
  L2_1 = IsMobile
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = A0_1.cantReportOfNeedFixOrMount
    if L2_1 then
      L3_1 = A0_1
      L2_1 = A0_1.MountDownloadedPak
      L2_1(L3_1)
    end
  end
  ::lbl_37::
end

-- Original source =?, lines 3222-3225.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ResetAllDownloadedQuestIDsWithNoServer]
Recovered.LiteDownloadManager_ResetAllDownloadedQuestIDsWithNoServer = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L2_1 = A0_1
  L1_1 = A0_1.GetDownloadedQuestIDs
  L1_1 = L1_1(L2_1)
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.ResetDownloadedQuestIDs
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3227-3273.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:RunQuestCheck]
Recovered.LiteDownloadManager_RunQuestCheck = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = _ENV
  L2_1 = "[LiteDownloadManager]:RunQuestCheck"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_
  if L1_1 == nil then
    L1_1 = _UPVALUE2_
    L1_1 = #L1_1
    if 0 < L1_1 then
      L1_1 = _UPVALUE2_[1]
      L2_1 = _UPVALUE3_.table
      L2_1 = L2_1.remove
      L3_1 = _UPVALUE2_
      L4_1 = 1
      L2_1(L3_1, L4_1)
      L3_1 = L1_1
      L2_1 = L1_1.SetOldVersionPakNames
      L4_1 = A0_1.dictLastVersionPaks
      L2_1(L3_1, L4_1)
      L3_1 = L1_1
      L2_1 = L1_1.SetPatchPakNames
      L4_1 = A0_1.dickCombineMainfestPaks
      L2_1(L3_1, L4_1)
      L3_1 = L1_1
      L2_1 = L1_1.SetCombinePath
      L4_1 = A0_1.combinePath
      L2_1(L3_1, L4_1)
      L3_1 = L1_1
      L2_1 = L1_1.MoveNext
      L2_1(L3_1)
      L3_1 = A0_1
      L2_1 = A0_1.DownloadQuest
      L4_1 = L1_1
      L2_1(L3_1, L4_1)
    end
  else
    L1_1 = _UPVALUE1_
    L2_1 = L1_1
    L1_1 = L1_1.SetOldVersionPakNames
    L3_1 = A0_1.dictLastVersionPaks
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE1_
    L2_1 = L1_1
    L1_1 = L1_1.SetPatchPakNames
    L3_1 = A0_1.dickCombineMainfestPaks
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE1_
    L2_1 = L1_1
    L1_1 = L1_1.SetCombinePath
    L3_1 = A0_1.combinePath
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE1_
    L2_1 = L1_1
    L1_1 = L1_1.MoveNext
    L1_1 = L1_1(L2_1)
    if L1_1 == 1 then
      L3_1 = A0_1
      L2_1 = A0_1.DownloadQuest
      L4_1 = _UPVALUE1_
      L2_1(L3_1, L4_1)
    else
      L2_1 = _UPVALUE1_.ModuleName
      _UPVALUE4_[L2_1] = 0
      L3_1 = _UPVALUE1_.NowBeginCheckMD5
      if L3_1 ~= true then
        L3_1 = _UPVALUE1_.NowBeginCombine
        if L3_1 ~= true then
          goto lbl_77
        end
      end
      L3_1 = A0_1.NeedCachDownlaodQuest
      if L3_1 == nil then
        L3_1 = {}
        A0_1.NeedCachDownlaodQuest = L3_1
      end
      L3_1 = _UPVALUE1_
      L4_1 = _UPVALUE3_.table
      L4_1 = L4_1.insert
      L5_1 = A0_1.NeedCachDownlaodQuest
      L6_1 = L3_1
      L4_1(L5_1, L6_1)
      L4_1 = _UPVALUE5_
      L5_1 = "[LiteDownloadManager] RunQuestCheck table.insert NeedCachDownlaodQuest:"
      L6_1 = L2_1
      L5_1 = L5_1 .. L6_1
      L4_1(L5_1)
      ::lbl_77::
      L3_1 = nil
      _UPVALUE1_ = L3_1
    end
    L2_1 = _UPVALUE1_
    if L2_1 == nil then
      L2_1 = _UPVALUE2_
      L2_1 = #L2_1
      if 0 < L2_1 then
        L2_1 = _UPVALUE2_[1]
        L3_1 = _UPVALUE3_.table
        L3_1 = L3_1.remove
        L4_1 = _UPVALUE2_
        L5_1 = 1
        L3_1(L4_1, L5_1)
        L4_1 = L2_1
        L3_1 = L2_1.SetOldVersionPakNames
        L5_1 = A0_1.dictLastVersionPaks
        L3_1(L4_1, L5_1)
        L4_1 = L2_1
        L3_1 = L2_1.SetPatchPakNames
        L5_1 = A0_1.dickCombineMainfestPaks
        L3_1(L4_1, L5_1)
        L4_1 = L2_1
        L3_1 = L2_1.SetCombinePath
        L5_1 = A0_1.combinePath
        L3_1(L4_1, L5_1)
        L4_1 = L2_1
        L3_1 = L2_1.MoveNext
        L3_1(L4_1)
        L4_1 = A0_1
        L3_1 = A0_1.DownloadQuest
        L5_1 = L2_1
        L3_1(L4_1, L5_1)
      end
    end
  end
end

-- Original source =?, lines 3272-3294.
-- First live path: PRIMARY.debug.registry[number:8577]
Recovered.recovered_function__L3272_3294 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = IsGameAndSolMode
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = _UPVALUE1_.table
  L2_1 = L2_1.insert
  L3_1 = L1_1.inGameBuffList
  L4_1 = A0_1.BuffID
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE2_.BuffIdToGuideStageId
  L3_1 = {}
  L4_1 = A0_1.BuffID
  L4_1 = L2_1[L4_1]
  if L4_1 then
    L5_1 = CheckMeetGuideStageStartCondition
    L6_1 = L4_1
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L5_1 = _UPVALUE1_.table
      L5_1 = L5_1.insert
      L6_1 = L3_1
      L7_1 = _UPVALUE2_.TableGuideStageConfig
      L7_1 = L7_1[L4_1]
      L5_1(L6_1, L7_1)
    end
  end
  L5_1 = _UPVALUE2_.PartDeBuffIds
  if not L5_1 then
    L5_1 = {}
  end
  L6_1 = CheckMeetGuideStageStartCondition
  L7_1 = _UPVALUE2_.EGuideStage
  L7_1 = L7_1.solPhysicalNegativeState
  L6_1 = L6_1(L7_1)
  if L6_1 then
    L6_1 = _UPVALUE1_.table
    L6_1 = L6_1.contains
    L7_1 = L5_1
    L8_1 = A0_1.BuffID
    L6_1 = L6_1(L7_1, L8_1)
    if L6_1 then
      L6_1 = _UPVALUE1_.table
      L6_1 = L6_1.insert
      L7_1 = L3_1
      L8_1 = _UPVALUE2_.TableGuideStageConfig
      L9_1 = _UPVALUE2_.EGuideStage
      L9_1 = L9_1.solPhysicalNegativeState
      L8_1 = L8_1[L9_1]
      L6_1(L7_1, L8_1)
    end
  end
  L6_1 = TryStartGuideStage
  L7_1 = L3_1
  L6_1(L7_1)
end

-- Original source =?, lines 3275-3287.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:DownloadQuest]
Recovered.LiteDownloadManager_DownloadQuest = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  L3_1 = "[LiteDownloadManager]:DownloadQuest"
  L2_1(L3_1)
  if A1_1 ~= nil then
    _UPVALUE1_ = A1_1
    L2_1 = A1_1.ModuleName
    _UPVALUE2_ = L2_1
    L4_1 = A0_1
    L3_1 = A0_1.CheckModuleSizeInfo
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
    L3_1 = _UPVALUE3_
    L4_1 = L3_1
    L3_1 = L3_1.StartDownload
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
    _UPVALUE4_[L2_1] = 1
    L4_1 = A0_1
    L3_1 = A0_1.DoReportBeginDownloadEvent
    L5_1 = _UPVALUE1_
    L3_1(L4_1, L5_1)
  end
end

-- Original source =?, lines 3289-3328.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckLocalSize]
Recovered.LiteDownloadManager_CheckLocalSize = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L2_1 = A0_1.bResetPakFileSizeAndMD5
  if L2_1 ~= true then
    L3_1 = A0_1
    L2_1 = A0_1.ResetPaksFileSizeAndMD5
    L2_1(L3_1)
    A0_1.bResetPakFileSizeAndMD5 = true
  end
  L2_1 = A0_1.bResetLocalModuleInfo
  if L2_1 ~= true then
    L3_1 = A0_1
    L2_1 = A0_1.ResetModulePakNames
    L2_1(L3_1)
    A0_1.bResetLocalModuleInfo = true
  end
  L2_1 = true
  L3_1 = 0
  L4_1 = 0
  L5_1 = _ENV[A1_1]
  if L5_1 ~= nil then
    L6_1 = _UPVALUE1_.IsShipping
    L6_1 = L6_1()
    L7_1 = _UPVALUE2_
    L8_1 = L7_1
    L7_1 = L7_1.GetSavedPath
    L9_1 = L6_1
    L10_1 = "Puffer"
    L7_1 = L7_1(L8_1, L9_1, L10_1)
    L8_1 = _UPVALUE3_.pairs
    L9_1 = L5_1
    L8_1, L9_1, L10_1 = L8_1(L9_1)
    for L11_1, L12_1 in L8_1, L9_1, L10_1 do
      L13_1 = _UPVALUE4_[L12_1]
      if not L13_1 then
        L13_1 = 0
      end
      L4_1 = L4_1 + L13_1
      L14_1 = L7_1
      L15_1 = "//"
      L16_1 = L12_1
      L14_1 = L14_1 .. L15_1 .. L16_1
      L15_1 = _UPVALUE5_.Ext_FileExists
      L16_1 = L14_1
      L15_1 = L15_1(L16_1)
      if L15_1 == false then
        L2_1 = false
      else
        L16_1 = _UPVALUE6_.GetExtenFileSize
        L17_1 = L14_1
        L16_1 = L16_1(L17_1)
        L3_1 = L3_1 + L16_1
      end
    end
  end
  L6_1 = L2_1
  L7_1 = L3_1
  L8_1 = L4_1
  return L6_1, L7_1, L8_1
end

-- Original source =?, lines 3296-3302.
-- First live path: PRIMARY.debug.registry[number:8905]
Recovered.recovered_function__L3296_3302 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = IsGameAndSolMode
  L3_1 = L3_1()
  if not L3_1 then
    return
  end
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Guide
  L3_1 = L3_1.Field
  L4_1 = _UPVALUE1_.table
  L4_1 = L4_1.removebyvalue
  L5_1 = L3_1.inGameBuffList
  L6_1 = A0_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 3330-3354.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:OnLiteDownloadProgress]
Recovered.LiteDownloadManager_OnLiteDownloadProgress = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1
  L4_1 = _ENV
  if L4_1 ~= nil then
    L4_1 = ModuleName
    if A1_1 == L4_1 then
    end
  end
  L4_1 = _UPVALUE1_.table
  L4_1 = L4_1.contains
  L5_1 = _UPVALUE2_
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 == false then
    _UPVALUE2_[A1_1] = A2_1
  else
    L4_1 = _UPVALUE2_[A1_1]
    if A2_1 > L4_1 then
      _UPVALUE2_[A1_1] = A2_1
    end
  end
  _UPVALUE3_[A1_1] = A3_1
  L5_1 = A0_1
  L4_1 = A0_1.CheckModuleNameNotRumtimeSpecial
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 then
    L5_1 = A0_1
    L4_1 = A0_1.GetRemainderSizeByModuleName
    L6_1 = A1_1
    L4_1(L5_1, L6_1)
  end
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.LitePackage
  L4_1 = L4_1.Config
  L4_1 = L4_1.evtDownloadManagerNtfModuleDownloadProgress
  L5_1 = L4_1
  L4_1 = L4_1.Invoke
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = A3_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
end

-- Original source =?, lines 3356-3373.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckModuleNameNotRumtimeSpecial]
Recovered.LiteDownloadManager_CheckModuleNameNotRumtimeSpecial = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = string
  L2_1 = L2_1.find
  L3_1 = A1_1
  L4_1 = "RuntimeUpdateCombinePakKey"
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 ~= nil then
    L3_1 = false
    return L3_1
  end
  L3_1 = _UPVALUE1_
  if A1_1 ~= L3_1 then
    L3_1 = _UPVALUE2_
    if A1_1 ~= L3_1 then
      L3_1 = _UPVALUE3_
      if A1_1 ~= L3_1 then
        goto lbl_21
      end
    end
  end
  L3_1 = false
  do return L3_1 end
  ::lbl_21::
  if A1_1 ~= "RuntimeBeforeLogin" and A1_1 ~= "RuntimeBeforeLoginWholePackage" and A1_1 ~= "RuntimeLitePackModuleConfig" and A1_1 ~= "RuntimePakFixed" then
    L3_1 = true
    return L3_1
  end
  L3_1 = false
  return L3_1
end

-- Original source =?, lines 3375-3392.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckModuleNameNeedToMount]
Recovered.LiteDownloadManager_CheckModuleNameNeedToMount = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = string
  L2_1 = L2_1.find
  L3_1 = A1_1
  L4_1 = "RuntimeUpdateCombinePakKey"
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 ~= nil then
    L3_1 = false
    return L3_1
  end
  if A1_1 == "RuntimeBeforeLogin" or A1_1 == "RuntimeBeforeLoginWholePackage" or A1_1 == "RuntimeLitePackModuleConfig" or A1_1 == "RuntimePakFixed" then
    L3_1 = false
    return L3_1
  end
  L3_1 = _UPVALUE1_
  if A1_1 ~= L3_1 then
    L3_1 = _UPVALUE2_
    if A1_1 ~= L3_1 then
      L3_1 = _UPVALUE3_
      if A1_1 ~= L3_1 then
        goto lbl_31
      end
    end
  end
  L3_1 = true
  do return L3_1 end
  ::lbl_31::
  L3_1 = true
  return L3_1
end

-- Original source =?, lines 3394-3447.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:OnLiteDownloadReturn]
Recovered.LiteDownloadManager_OnLiteDownloadReturn = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L4_1 = A2_1
  L5_1 = A2_1
  L6_1 = _ENV
  if L6_1 ~= nil then
    L6_1 = ModuleName
    if A1_1 == L6_1 then
      L6_1 = _ENV
      L7_1 = L6_1
      L6_1 = L6_1.SetDownloadResult
      L8_1 = A1_1
      L9_1 = A2_1
      L10_1 = A3_1
      L6_1(L7_1, L8_1, L9_1, L10_1)
    end
  end
  L6_1 = false
  L7_1 = _UPVALUE1_.pairs
  L8_1 = _UPVALUE2_
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    L12_1 = L11_1.ModuleName
    if L12_1 == A1_1 then
      L6_1 = true
    end
  end
  if A2_1 and A1_1 ~= "RuntimeLitePackModuleConfig" and A1_1 ~= "RuntimeBeforeLogin" then
    L8_1 = A0_1
    L7_1 = A0_1.RefreshHDDownloadCollection
    L7_1(L8_1)
    L7_1 = _UPVALUE3_
    L8_1 = "[LiteDownloadManager] drmdbg OnLiteDownloadReturn moduleName:"
    L9_1 = A1_1
    L10_1 = ", bSuccess:"
    L11_1 = A2_1
    L12_1 = ", errorCode:"
    L13_1 = A3_1
    L14_1 = ", questAllPakReady:"
    L15_1 = L5_1
    L16_1 = "RefreshHDDownloadCollection"
    L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
  end
  L7_1 = _ENV
  if L7_1 ~= nil then
    L7_1 = ModuleName
    if A1_1 == L7_1 then
      L8_1 = A0_1
      L7_1 = A0_1.RunQuestCheck
      L7_1(L8_1)
  end
  else
    L7_1 = _ENV
    if L7_1 == nil then
      L8_1 = A0_1
      L7_1 = A0_1.RunQuestCheck
      L7_1(L8_1)
    end
  end
  L7_1 = _UPVALUE3_
  L8_1 = "[LiteDownloadManager] drmdbg OnLiteDownloadReturn moduleName:"
  L9_1 = A1_1
  L10_1 = ", bSuccess:"
  L11_1 = A2_1
  L12_1 = ", errorCode:"
  L13_1 = A3_1
  L14_1 = ", questAllPakReady:"
  L15_1 = L5_1
  L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
  if A1_1 == "RuntimeLitePackModuleConfig" or A1_1 == "RuntimePakFixed" then
    L7_1 = _UPVALUE1_.Module
    L7_1 = L7_1.LitePackage
    L7_1 = L7_1.Config
    L7_1 = L7_1.evtDownloadManagerNtfModuleDownloadResult
    L8_1 = L7_1
    L7_1 = L7_1.Invoke
    L9_1 = A1_1
    L10_1 = L4_1
    L11_1 = A3_1
    L7_1(L8_1, L9_1, L10_1, L11_1)
  end
end

-- Original source =?, lines 3451-3533.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:OnLiteModuleCheckResult]
Recovered.LiteDownloadManager_OnLiteModuleCheckResult = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1)
  local L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  if 0 < A4_1 then
    if A2_1 then
      _ENV[A1_1] = true
    else
      _ENV[A1_1] = false
    end
  else
    _ENV[A1_1] = false
    L7_1 = A0_1
    L6_1 = A0_1.CheckLocalSize
    L8_1 = A1_1
    L6_1, L7_1, L8_1 = L6_1(L7_1, L8_1)
    A3_1 = L7_1
    A4_1 = L8_1
    if L6_1 then
      _ENV[A1_1] = true
      L9_1 = _UPVALUE1_
      L10_1 = "[LiteDownloadManager] OnLiteModuleCheckResult moduleName:"
      L11_1 = A1_1
      L12_1 = ", check local file is ready. totalSizeLocal:"
      L13_1 = L7_1
      L14_1 = ", readyTotalSizeLocal:"
      L15_1 = L8_1
      L10_1 = L10_1 .. L11_1 .. L12_1 .. L13_1 .. L14_1 .. L15_1
      L9_1(L10_1)
    else
      _ENV[A1_1] = false
      L9_1 = _UPVALUE1_
      L10_1 = "[LiteDownloadManager] OnLiteModuleCheckResult moduleName:"
      L11_1 = A1_1
      L12_1 = ", check local file is not ready. totalSizeLocal:"
      L13_1 = L7_1
      L14_1 = ", readyTotalSizeLocal:"
      L15_1 = L8_1
      L10_1 = L10_1 .. L11_1 .. L12_1 .. L13_1 .. L14_1 .. L15_1
      L9_1(L10_1)
    end
  end
  L6_1 = _UPVALUE2_
  if L6_1 ~= nil then
    L6_1 = _UPVALUE2_.ModuleName
    if L6_1 == A1_1 then
      L6_1 = _UPVALUE2_
      L7_1 = L6_1
      L6_1 = L6_1.GetQuestStateSize
      L6_1, L7_1, L8_1 = L6_1(L7_1)
      A4_1 = L8_1
      A3_1 = L7_1
    end
  end
  L6_1 = _UPVALUE3_.table
  L6_1 = L6_1.contains
  L7_1 = _UPVALUE4_
  L8_1 = A1_1
  L6_1 = L6_1(L7_1, L8_1)
  if L6_1 then
    L6_1 = _UPVALUE4_[A1_1]
    if A3_1 > L6_1 then
      _UPVALUE4_[A1_1] = A3_1
    end
  else
    _UPVALUE4_[A1_1] = A3_1
  end
  _UPVALUE5_[A1_1] = A4_1
  L6_1 = _UPVALUE3_.Module
  L6_1 = L6_1.LitePackage
  L6_1 = L6_1.Config
  L6_1 = L6_1.evtDownloadManagerNtfModuleCheckResult
  L7_1 = L6_1
  L6_1 = L6_1.Invoke
  L8_1 = A1_1
  L9_1 = A2_1
  L10_1 = A3_1
  L11_1 = A4_1
  L12_1 = A5_1
  L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  L6_1 = _UPVALUE6_
  if L6_1 == true then
    L6_1 = -1
    L7_1 = 1
    L8_1 = _UPVALUE7_
    L8_1 = #L8_1
    L9_1 = 1
    for L10_1 = L7_1, L8_1, L9_1 do
      L11_1 = _UPVALUE7_[L10_1]
      if L11_1 == A1_1 then
        L6_1 = L10_1
      end
    end
    if 0 < L6_1 then
      L7_1 = _UPVALUE3_.table
      L7_1 = L7_1.remove
      L8_1 = _UPVALUE7_
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
    end
    L7_1 = _UPVALUE7_
    L7_1 = #L7_1
    if L7_1 <= 0 then
      L7_1 = true
      _UPVALUE8_ = L7_1
      L7_1 = false
      _UPVALUE6_ = L7_1
      L8_1 = A0_1
      L7_1 = A0_1.CheckModuleNameNotRumtimeSpecial
      L9_1 = A1_1
      L7_1 = L7_1(L8_1, L9_1)
      if L7_1 then
        L8_1 = A0_1
        L7_1 = A0_1.ResetAllDownloadedQuestIDs
        L7_1(L8_1)
      end
      L7_1 = _UPVALUE1_
      L8_1 = "[LiteDownloadManager] OnLiteModuleCheckResult all module checked."
      L7_1(L8_1)
      L7_1 = _UPVALUE3_.Module
      L7_1 = L7_1.LitePackage
      L7_1 = L7_1.Config
      L7_1 = L7_1.evtDownloadManagerNtfAllModuleChecked
      L8_1 = L7_1
      L7_1 = L7_1.Invoke
      L7_1(L8_1)
      L8_1 = A0_1
      L7_1 = A0_1.RefreshHDDownloadFlag
      L7_1(L8_1)
      L7_1 = _UPVALUE9_
      L8_1 = "[LiteDownloadManager] OnLiteModuleCheckResult all module checked. RefreshHDDownloadCollection"
      L7_1(L8_1)
      L8_1 = A0_1
      L7_1 = A0_1.RefreshHDDownloadCollection
      L7_1(L8_1)
      L8_1 = A0_1
      L7_1 = A0_1.MountDownloadedPak
      L7_1(L8_1)
    elseif L6_1 ~= -1 then
      L7_1 = _UPVALUE7_[1]
      L9_1 = A0_1
      L8_1 = A0_1.CheckModuleAsync
      L10_1 = L7_1
      L8_1(L9_1, L10_1)
    end
  end
end

-- Original source =?, lines 3535-3537.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:OnBefoeLoginPakCombineResult]
Recovered.LiteDownloadManager_OnBefoeLoginPakCombineResult = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1)
  local L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L7_1 = Module
  L7_1 = L7_1.LitePackage
  L7_1 = L7_1.Config
  L7_1 = L7_1.evtOnBeforeLoginPakCombined
  L8_1 = L7_1
  L7_1 = L7_1.Invoke
  L9_1 = A1_1
  L10_1 = A2_1
  L11_1 = A3_1
  L12_1 = A4_1
  L13_1 = A5_1
  L14_1 = A6_1
  L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
end

-- Original source =?, lines 3539-3578.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:OnEngineBeforeOpenLevel]
Recovered.LiteDownloadManager_OnEngineBeforeOpenLevel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L2_1 = _ENV
  L3_1 = "[LiteDownloadManager] OnEngineBeforeOpenLevel OpenLevelName:"
  L4_1 = _UPVALUE1_.tostring
  L5_1 = A1_1
  L4_1 = L4_1(L5_1)
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)
  if A1_1 == "/Game/Maps/Loading/LoadingMap" or A1_1 == "/Game/Maps/Iris_Entry/Iris_Entry" then
    L2_1 = _ENV
    L3_1 = "[LiteDownloadManager] OnEngineBeforeOpenLevel enter LoadingMap or Iris_Entry return."
    L2_1(L3_1)
    return
  end
  L2_1 = 0
  L3_1 = false
  L4_1 = _UPVALUE1_.string
  L4_1 = L4_1.find
  L5_1 = A1_1
  L6_1 = "MapId="
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 then
    L4_1 = _UPVALUE1_.string
    L4_1 = L4_1.match
    L5_1 = A1_1
    L6_1 = "MapId=(%d+)"
    L4_1 = L4_1(L5_1, L6_1)
    L2_1 = L4_1
  else
    L4_1 = _UPVALUE1_.Facade
    L4_1 = L4_1.TableManager
    L5_1 = L4_1
    L4_1 = L4_1.GetTable
    L6_1 = "MapConfig"
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = _UPVALUE1_.pairs
    L6_1 = L4_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = L9_1.LevelName
      if L10_1 == A1_1 then
        L3_1 = true
        L10_1 = _UPVALUE1_.tonumber
        L11_1 = L9_1.MapID
        L10_1 = L10_1(L11_1)
        L12_1 = A0_1
        L11_1 = A0_1.GetModuleNameByMapId
        L13_1 = L10_1
        L11_1 = L11_1(L12_1, L13_1)
        if L11_1 ~= nil and L11_1 ~= "" then
          L2_1 = L10_1
          L12_1 = _ENV
          L13_1 = "[LiteDownloadManager] OnEngineBeforeOpenLevel get needMountMapId:"
          L14_1 = _UPVALUE1_.tostring
          L15_1 = L2_1
          L14_1 = L14_1(L15_1)
          L13_1 = L13_1 .. L14_1
          L12_1(L13_1)
          break
        end
      end
    end
    if L3_1 and L2_1 <= 0 then
      L5_1 = _ENV
      L6_1 = "[LiteDownloadManager] OnEngineBeforeOpenLevel MapConfig has OpenLevelName but All mapID has no moudlename:"
      L7_1 = _UPVALUE1_.tostring
      L8_1 = A1_1
      L7_1 = L7_1(L8_1)
      L6_1 = L6_1 .. L7_1
      L5_1(L6_1)
      L6_1 = A0_1
      L5_1 = A0_1.MountMapPakByMapId
      L7_1 = 0
      L5_1(L6_1, L7_1)
      return
    end
  end
  L4_1 = _ENV
  L5_1 = "[LiteDownloadManager] OnEngineBeforeOpenLevel needMountMapId:"
  L6_1 = _UPVALUE1_.tostring
  L7_1 = L2_1
  L6_1 = L6_1(L7_1)
  L5_1 = L5_1 .. L6_1
  L4_1(L5_1)
  L5_1 = A0_1
  L4_1 = A0_1.MountMapPakByMapId
  L6_1 = L2_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 3580-3582.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:OnCurrentDownloadQuestNeedMoveNext]
Recovered.LiteDownloadManager_OnCurrentDownloadQuestNeedMoveNext = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.RunQuestCheck
  L1_1(L2_1)
end

-- Original source =?, lines 3585-3597.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetToReportDownloadedQuest]
Recovered.LiteDownloadManager_GetToReportDownloadedQuest = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = A0_1
  L1_1 = A0_1.GetDownloadedQuestIDs
  L1_1 = L1_1(L2_1)
  L2_1 = ""
  L3_1 = ipairs
  L4_1 = L1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    if 1 < L6_1 then
      L8_1 = L2_1
      L9_1 = ","
      L2_1 = L8_1 .. L9_1
    end
    L8_1 = L2_1
    L9_1 = tostring
    L10_1 = L7_1
    L9_1 = L9_1(L10_1)
    L2_1 = L8_1 .. L9_1
  end
  return L2_1
end

-- Original source =?, lines 3599-3626.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:DoReportBeginDownloadEvent]
Recovered.LiteDownloadManager_DoReportBeginDownloadEvent = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
  L2_1 = pb
  if L2_1 == nil or A1_1 == nil then
    return
  end
  L2_1 = A1_1.ModuleName
  L3_1 = A1_1.DownloadStyle
  L4_1 = A1_1.DownloadTrigger
  L5_1 = 0
  L7_1 = A0_1
  L6_1 = A0_1.GetLowModuleName
  L8_1 = L2_1
  L6_1 = L6_1(L7_1, L8_1)
  L7_1 = _UPVALUE1_[L6_1]
  if L7_1 then
    L5_1 = _UPVALUE1_[L6_1]
  end
  L8_1 = A0_1
  L7_1 = A0_1.GetToReportDownloadedQuest
  L7_1 = L7_1(L8_1)
  L8_1 = _UPVALUE2_
  L9_1 = L8_1
  L8_1 = L8_1.GetDeviceName
  L8_1 = L8_1(L9_1)
  L9_1 = _UPVALUE2_
  L10_1 = L9_1
  L9_1 = L9_1.GetDeviceFreeSpace
  L9_1 = L9_1(L10_1)
  L10_1 = string
  L10_1 = L10_1.format
  L11_1 = "%dGB"
  L12_1 = math
  L12_1 = L12_1.ceil
  L13_1 = _UPVALUE3_
  L13_1 = L9_1 / L13_1
  L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1 = L12_1(L13_1)
  L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1)
  L11_1 = _UPVALUE4_.DoSendLiteDownloadEvent
  L12_1 = L5_1
  L13_1 = L2_1
  L14_1 = L3_1
  L15_1 = L4_1
  L16_1 = 0
  L17_1 = L7_1
  L18_1 = 0
  L19_1 = L8_1
  L20_1 = L10_1
  L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1)
  L11_1 = _UPVALUE5_
  L12_1 = string
  L12_1 = L12_1.format
  L13_1 = "[LiteDownloadManager] DoReportBeginDownloadEvent:%s DownloadStyle:%s DownloadTrigger:%s"
  L14_1 = L2_1
  L15_1 = L3_1
  L16_1 = L4_1
  L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1 = L12_1(L13_1, L14_1, L15_1, L16_1)
  L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1)
end

-- Original source =?, lines 3628-3659.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:DoReportFinishedDownloadEvent]
Recovered.LiteDownloadManager_DoReportFinishedDownloadEvent = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
  L4_1 = pb
  if L4_1 == nil then
    return
  end
  L4_1 = A1_1
  L5_1 = EDownloadStyle
  L5_1 = L5_1.Manual
  L6_1 = EDownloadTrigger
  L6_1 = L6_1.None
  L7_1 = _UPVALUE1_
  if L7_1 ~= nil then
    L4_1 = _UPVALUE1_.ModuleName
    L5_1 = _UPVALUE1_.DownloadStyle
    L6_1 = _UPVALUE1_.DownloadTrigger
  end
  L7_1 = 0
  L9_1 = A0_1
  L8_1 = A0_1.GetLowModuleName
  L10_1 = L4_1
  L8_1 = L8_1(L9_1, L10_1)
  L9_1 = _UPVALUE2_[L8_1]
  if L9_1 then
    L7_1 = _UPVALUE2_[L8_1]
  end
  L10_1 = A0_1
  L9_1 = A0_1.GetToReportDownloadedQuest
  L9_1 = L9_1(L10_1)
  L10_1 = _UPVALUE3_
  L11_1 = L10_1
  L10_1 = L10_1.GetDeviceName
  L10_1 = L10_1(L11_1)
  L11_1 = _UPVALUE3_
  L12_1 = L11_1
  L11_1 = L11_1.GetDeviceFreeSpace
  L11_1 = L11_1(L12_1)
  L12_1 = string
  L12_1 = L12_1.format
  L13_1 = "%dGB"
  L14_1 = math
  L14_1 = L14_1.ceil
  L15_1 = _UPVALUE4_
  L15_1 = L11_1 / L15_1
  L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1 = L14_1(L15_1)
  L12_1 = L12_1(L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1)
  L13_1 = _UPVALUE5_.DoSendLiteDownloadEvent
  L14_1 = L7_1
  L15_1 = L4_1
  L16_1 = L5_1
  L17_1 = L6_1
  L18_1 = A2_1
  L19_1 = L9_1
  L20_1 = A3_1
  L21_1 = L10_1
  L22_1 = L12_1
  L13_1(L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1)
end

-- Original source =?, lines 3661-3678.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckIsMapsDownload]
Recovered.LiteDownloadManager_CheckIsMapsDownload = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L3_1 = _ENV
  L4_1 = "LitePackageModule:CheckIsMapsDownload"
  L5_1 = A2_1
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_.logtable
  L4_1 = A1_1
  L5_1 = true
  L3_1(L4_1, L5_1)
  L4_1 = A0_1
  L3_1 = A0_1.IsSupportLitePackage
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE1_.pairs
    L4_1 = A1_1 or L4_1
    if not A1_1 then
      L4_1 = {}
    end
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L9_1 = A0_1
      L8_1 = A0_1.GetModuleNameByMapId
      L10_1 = L7_1
      L8_1 = L8_1(L9_1, L10_1)
      L10_1 = A0_1
      L9_1 = A0_1.IsDownloadedByModuleName
      L11_1 = L8_1
      L9_1 = L9_1(L10_1, L11_1)
      if L9_1 then
        L10_1 = true
        return L10_1
      end
    end
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.Social
    L4_1 = L3_1
    L3_1 = L3_1.ShowNotDownloadTips
    L5_1 = A1_1[1]
    L6_1 = nil
    L7_1 = A2_1
    L3_1(L4_1, L5_1, L6_1, L7_1)
    L3_1 = false
    return L3_1
  else
    L3_1 = true
    return L3_1
  end
end

-- Original source =?, lines 3680-3689.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetLowModuleName]
Recovered.LiteDownloadManager_GetLowModuleName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A1_1
  L4_1 = A0_1
  L3_1 = A0_1.IsHDDownloadStatus
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _ENV[A1_1]
    if L3_1 ~= nil then
      L2_1 = _ENV[A1_1]
    end
  end
  return L2_1
end

-- Original source =?, lines 3691-3700.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetQuestNameByMapId]
Recovered.LiteDownloadManager_GetQuestNameByMapId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  L3_1 = "LitePackageModule:GetQuestNameByMapId"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1.GetModuleNameByMapId
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L4_1 = A0_1
  L3_1 = A0_1.IsHDDownloadStatus
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE1_[L2_1]
    if L3_1 ~= nil then
      L2_1 = _UPVALUE1_[L2_1]
    end
  end
  L4_1 = A0_1
  L3_1 = A0_1.GetQuestNameByModuleName
  L5_1 = L2_1
  return L3_1(L4_1, L5_1)
end

-- Original source =?, lines 3702-3720.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetQuestIdByMapId]
Recovered.LiteDownloadManager_GetQuestIdByMapId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = _ENV
  L3_1 = "LitePackageModule:GetQuestIdByMapId"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1.GetModuleNameByMapId
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L4_1 = A0_1
  L3_1 = A0_1.IsHDDownloadStatus
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE1_[L2_1]
    if L3_1 ~= nil then
      L2_1 = _UPVALUE1_[L2_1]
    end
  end
  if L2_1 then
    L3_1 = _UPVALUE2_.pairs
    L4_1 = _UPVALUE2_.Module
    L4_1 = L4_1.LitePackage
    L4_1 = L4_1.Config
    L4_1 = L4_1.LitePackageDownloadTable
    if not L4_1 then
      L4_1 = {}
    end
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = L7_1.ModuleKey
      if L8_1 == L2_1 then
        L8_1 = L7_1.QuestID
        return L8_1
      end
    end
  else
    L3_1 = _UPVALUE3_
    L4_1 = "LiteDownloadManager:GetQuestIdByMapId moduleName is nil!!!"
    L3_1(L4_1)
    L3_1 = 0
    return L3_1
  end
end

-- Original source =?, lines 3722-3735.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetQuestNameByModuleName]
Recovered.LiteDownloadManager_GetQuestNameByModuleName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = _ENV
  L3_1 = "LitePackageModule:GetQuestNameByModuleName "
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  if A1_1 then
    L2_1 = _UPVALUE1_.tostring
    L3_1 = A1_1
    L2_1 = L2_1(L3_1)
    A1_1 = L2_1
    L2_1 = _UPVALUE1_.pairs
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.LitePackage
    L3_1 = L3_1.Config
    L3_1 = L3_1.LitePackageDownloadTable
    if not L3_1 then
      L3_1 = {}
    end
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = _UPVALUE1_.tostring
      L8_1 = L6_1.ModuleKey
      L7_1 = L7_1(L8_1)
      if L7_1 == A1_1 then
        L7_1 = L6_1.QuestName
        return L7_1
      end
    end
  else
    L2_1 = _UPVALUE2_
    L3_1 = "LiteDownloadManager:GetQuestNameByModuleName moduleName is nil!!!"
    L2_1(L3_1)
    L2_1 = ""
    return L2_1
  end
end

-- Original source =?, lines 3737-3748.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:parse_multimodule_info]
Recovered.LiteDownloadManager_parse_multimodule_info = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L2_1 = {}
  L4_1 = A1_1
  L3_1 = A1_1.gmatch
  L5_1 = "MultiModule=%(MultiModuleName=\"(.-)\".-ChildModules=%((.-)%)%)"
  L3_1, L4_1, L5_1 = L3_1(L4_1, L5_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = {}
    L10_1 = L7_1
    L9_1 = L7_1.gmatch
    L11_1 = "\"([^\"]+)\""
    L9_1, L10_1, L11_1 = L9_1(L10_1, L11_1)
    for L12_1 in L9_1, L10_1, L11_1 do
      L13_1 = table
      L13_1 = L13_1.insert
      L14_1 = L8_1
      L15_1 = L12_1
      L13_1(L14_1, L15_1)
    end
    L2_1[L6_1] = L8_1
  end
  return L2_1
end

-- Original source =?, lines 3750-3761.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:parse_module_paks]
Recovered.LiteDownloadManager_parse_module_paks = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L2_1 = {}
  L4_1 = A1_1
  L3_1 = A1_1.gmatch
  L5_1 = "moduleInfo=%(ModuleName=\"(.-)\".-PakList=%((.-)%)%)"
  L3_1, L4_1, L5_1 = L3_1(L4_1, L5_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = {}
    L10_1 = L7_1
    L9_1 = L7_1.gmatch
    L11_1 = "\"([^\"]+)\""
    L9_1, L10_1, L11_1 = L9_1(L10_1, L11_1)
    for L12_1 in L9_1, L10_1, L11_1 do
      L13_1 = table
      L13_1 = L13_1.insert
      L14_1 = L8_1
      L15_1 = L12_1
      L13_1(L14_1, L15_1)
    end
    L2_1[L6_1] = L8_1
  end
  return L2_1
end

-- Original source =?, lines 3764-3775.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:generate_final_module_paks]
Recovered.LiteDownloadManager_generate_final_module_paks = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
  L3_1 = {}
  L4_1 = pairs
  L5_1 = A1_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = {}
    L3_1[L7_1] = L9_1
    L9_1 = ipairs
    L10_1 = L8_1
    L9_1, L10_1, L11_1 = L9_1(L10_1)
    for L12_1, L13_1 in L9_1, L10_1, L11_1 do
      L14_1 = ipairs
      L15_1 = A2_1[L13_1]
      if not L15_1 then
        L15_1 = {}
      end
      L14_1, L15_1, L16_1 = L14_1(L15_1)
      for L17_1, L18_1 in L14_1, L15_1, L16_1 do
        L19_1 = table
        L19_1 = L19_1.insert
        L20_1 = L3_1[L7_1]
        L21_1 = L18_1
        L19_1(L20_1, L21_1)
      end
    end
  end
  return L3_1
end

-- Original source =?, lines 3777-3801.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ResetModulePakNames]
Recovered.LiteDownloadManager_ResetModulePakNames = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L1_1 = IsShipping
  L1_1 = L1_1()
  L2_1 = _UPVALUE1_
  L3_1 = L2_1
  L2_1 = L2_1.GetSavedPath
  L4_1 = L1_1
  L5_1 = "Puffer"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = L2_1
  L4_1 = "//LiteMultiModuleInfo.ini"
  L3_1 = L3_1 .. L4_1
  L4_1 = _UPVALUE2_.io
  L4_1 = L4_1.open
  L5_1 = L3_1
  L6_1 = "r"
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = ""
  if L4_1 then
    L7_1 = L4_1
    L6_1 = L4_1.read
    L8_1 = "*all"
    L6_1 = L6_1(L7_1, L8_1)
    L5_1 = L6_1
    L7_1 = L4_1
    L6_1 = L4_1.close
    L6_1(L7_1)
  end
  L6_1 = L2_1
  L7_1 = "//LiteModuleInfo.ini"
  L6_1 = L6_1 .. L7_1
  L7_1 = _UPVALUE2_.io
  L7_1 = L7_1.open
  L8_1 = L6_1
  L9_1 = "r"
  L7_1 = L7_1(L8_1, L9_1)
  L8_1 = ""
  if L7_1 then
    L10_1 = L7_1
    L9_1 = L7_1.read
    L11_1 = "*all"
    L9_1 = L9_1(L10_1, L11_1)
    L8_1 = L9_1
    L10_1 = L7_1
    L9_1 = L7_1.close
    L9_1(L10_1)
  end
  if L5_1 ~= "" and L8_1 ~= "" then
    L10_1 = A0_1
    L9_1 = A0_1.parse_multimodule_info
    L11_1 = L5_1
    L9_1 = L9_1(L10_1, L11_1)
    L11_1 = A0_1
    L10_1 = A0_1.parse_module_paks
    L12_1 = L8_1
    L10_1 = L10_1(L11_1, L12_1)
    L12_1 = A0_1
    L11_1 = A0_1.generate_final_module_paks
    L13_1 = L9_1
    L14_1 = L10_1
    L11_1 = L11_1(L12_1, L13_1, L14_1)
    _UPVALUE3_ = L11_1
  end
end

-- Original source =?, lines 3810-3846.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ResetPaksFileSizeAndMD5]
Recovered.LiteDownloadManager_ResetPaksFileSizeAndMD5 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
  L1_1 = IsShipping
  L1_1 = L1_1()
  L2_1 = _UPVALUE1_
  L3_1 = L2_1
  L2_1 = L2_1.GetSavedPath
  L4_1 = L1_1
  L5_1 = "Puffer"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = _UPVALUE2_.ScanPakFilesByPath
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  L4_1 = L2_1
  L5_1 = "//puffer_file_info.df"
  L4_1 = L4_1 .. L5_1
  L5_1 = _UPVALUE3_.Ext_FileExists
  L6_1 = L4_1
  L5_1 = L5_1(L6_1)
  if L5_1 then
    L6_1 = _UPVALUE4_
    L7_1 = "[LiteDownloadManager] ResetPaksFileSizeAndMD5 file bExists: true"
    L6_1(L7_1)
    L6_1 = _UPVALUE5_.io
    L6_1 = L6_1.lines
    L7_1 = L4_1
    L6_1, L7_1, L8_1 = L6_1(L7_1)
    for L9_1 in L6_1, L7_1, L8_1 do
      L11_1 = A0_1
      L10_1 = A0_1.split
      L12_1 = L9_1
      L13_1 = "="
      L10_1 = L10_1(L11_1, L12_1, L13_1)
      L11_1 = #L10_1
      if L11_1 == 2 then
        L11_1 = L10_1[1]
        L12_1 = L11_1
        L11_1 = L11_1.match
        L13_1 = "^%s*(.-)%s*$"
        L11_1 = L11_1(L12_1, L13_1)
        L13_1 = A0_1
        L12_1 = A0_1.split
        L14_1 = L10_1[2]
        L15_1 = ","
        L12_1 = L12_1(L13_1, L14_1, L15_1)
        L13_1 = #L12_1
        if 2 <= L13_1 then
          L13_1 = _UPVALUE5_.tonumber
          L14_1 = L12_1[1]
          L15_1 = L14_1
          L14_1 = L14_1.match
          L16_1 = "^%s*(.-)%s*$"
          L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1 = L14_1(L15_1, L16_1)
          L13_1 = L13_1(L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1)
          L14_1 = L12_1[2]
          L15_1 = L14_1
          L14_1 = L14_1.match
          L16_1 = "^%s*(.-)%s*$"
          L14_1 = L14_1(L15_1, L16_1)
          _UPVALUE6_[L11_1] = L13_1
          _UPVALUE7_[L11_1] = L14_1
          L15_1 = #L12_1
          if 3 <= L15_1 then
            L15_1 = L12_1[3]
            L16_1 = L15_1
            L15_1 = L15_1.match
            L17_1 = "^%s*(.-)%s*$"
            L15_1 = L15_1(L16_1, L17_1)
            _UPVALUE8_[L11_1] = L15_1
            L16_1 = _UPVALUE4_
            L17_1 = "[LiteDownloadManager] ResetPaksFileSizeAndMD5 filename:"
            L18_1 = L11_1
            L19_1 = ", md5topuffer:"
            L20_1 = L15_1
            L17_1 = L17_1 .. L18_1 .. L19_1 .. L20_1
            L16_1(L17_1)
          end
          L15_1 = _UPVALUE4_
          L16_1 = "[LiteDownloadManager] ResetPaksFileSizeAndMD5 filename:"
          L17_1 = L11_1
          L18_1 = ", size:"
          L19_1 = L13_1
          L20_1 = ", hash:"
          L21_1 = L14_1
          L16_1 = L16_1 .. L17_1 .. L18_1 .. L19_1 .. L20_1 .. L21_1
          L15_1(L16_1)
        end
      end
    end
    A0_1.bResetPakFileSizeAndMD5 = true
  else
    L6_1 = _UPVALUE4_
    L7_1 = "[LiteDownloadManager] ResetPaksFileSizeAndMD5 file bExists: false"
    L6_1(L7_1)
  end
end

-- Original source =?, lines 3848-3854.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:split]
Recovered.LiteDownloadManager_split = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L3_1 = {}
  L4_1 = string
  L4_1 = L4_1.gmatch
  L5_1 = A1_1
  L6_1 = "([^"
  L7_1 = A2_1
  L8_1 = "]+)"
  L6_1 = L6_1 .. L7_1 .. L8_1
  L4_1, L5_1, L6_1 = L4_1(L5_1, L6_1)
  for L7_1 in L4_1, L5_1, L6_1 do
    L8_1 = table
    L8_1 = L8_1.insert
    L9_1 = L3_1
    L10_1 = L7_1
    L8_1(L9_1, L10_1)
  end
  return L3_1
end

-- Original source =?, lines 3868-3870.
-- First live path: PRIMARY._G[string:__cmdtomountpaks]
Recovered.cmdtomountpaks = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.MountMapPakByMapId
  L2_1 = 0
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 3870-3899.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetMapModeHDResDownloaded]
Recovered.LiteDownloadManager_GetMapModeHDResDownloaded = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L3_1 = true
  L4_1 = {}
  L5_1 = pairs
  L6_1 = A0_1.SortedDownloadTable
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = L9_1.HDStyle
    if L10_1 ~= nil then
      L10_1 = L9_1.HDStyle
      if 1 < L10_1 then
        if A2_1 == 1 then
          L10_1 = L9_1.HDStyle
          L11_1 = _UPVALUE1_
          if L10_1 == L11_1 then
            L10_1 = table
            L10_1 = L10_1.insert
            L11_1 = L4_1
            L12_1 = L9_1.ModuleKey
            L10_1(L11_1, L12_1)
            L10_1 = _UPVALUE2_
            L11_1 = "[LiteDownloadManager] GetMapModeHDResDownloaded , check modulename:"
            L12_1 = L9_1.ModuleKey
            L11_1 = L11_1 .. L12_1
            L10_1(L11_1)
        end
        elseif A2_1 == 2 then
          L10_1 = L9_1.HDStyle
          L11_1 = _UPVALUE3_
          if L10_1 == L11_1 then
            L10_1 = table
            L10_1 = L10_1.insert
            L11_1 = L4_1
            L12_1 = L9_1.ModuleKey
            L10_1(L11_1, L12_1)
            L10_1 = _UPVALUE2_
            L11_1 = "[LiteDownloadManager] GetMapModeHDResDownloaded , check modulename:"
            L12_1 = L9_1.ModuleKey
            L11_1 = L11_1 .. L12_1
            L10_1(L11_1)
          end
        end
      end
    end
  end
  L5_1 = #L4_1
  if 0 < L5_1 then
    L5_1 = pairs
    L6_1 = L4_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L11_1 = A0_1
      L10_1 = A0_1.GetModuleStateByModuleName
      L12_1 = L9_1
      L10_1 = L10_1(L11_1, L12_1)
      L11_1 = EPufferDownloadState
      L11_1 = L11_1.Ready
      if L10_1 ~= L11_1 then
        L3_1 = false
        break
      end
    end
  end
  L5_1 = _UPVALUE2_
  L6_1 = "[LiteDownloadManager] GetMapModeHDResDownloaded , check ret:"
  L7_1 = tostring
  L8_1 = L3_1
  L7_1 = L7_1(L8_1)
  L6_1 = L6_1 .. L7_1
  L5_1(L6_1)
  return L3_1
end

-- Original source =?, lines 3884-3888.
-- First live path: PRIMARY.debug.registry[number:3903]
Recovered.recovered_function__L3884_3888 = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSeamlessEnterFirstSeqStart"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnSeamlessEnterFirstSeqStart
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.StopLoadingViewControl
  L1_1 = "_OnSeamlessEnterFirstSeqStart"
  L0_1(L1_1)
end

-- Original source =?, lines 3890-3916.
-- First live path: PRIMARY.debug.registry[number:3905]
Recovered.recovered_function__L3890_3916 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = Server
  L2_1 = L2_1.MatchServer
  L3_1 = L2_1
  L2_1 = L2_1.CheckIsEnableSeamless
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_
  L4_1 = L3_1
  L3_1 = L3_1.Get
  L5_1 = GetWorld
  L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L5_1()
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L5_1 = L3_1
  L4_1 = L3_1.EnableNewSeamlessTravel
  L4_1 = L4_1(L5_1)
  L5_1 = _UPVALUE2_
  L6_1 = "_OnIrisEnterStageChange"
  L7_1 = A0_1
  L8_1 = A1_1
  L9_1 = L2_1
  L10_1 = L4_1
  L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
  L5_1 = Module
  L5_1 = L5_1.Guide
  L5_1 = L5_1.Field
  L5_1 = L5_1.IrisEnterStageState
  L6_1 = L5_1
  L5_1 = L5_1.Set
  L7_1 = {}
  L7_1.current = A0_1
  L7_1.last = A1_1
  L5_1(L6_1, L7_1)
  if not L4_1 then
    L5_1 = _UPVALUE3_.None
    if A1_1 ~= L5_1 then
      L5_1 = _UPVALUE3_.Fail
      if A0_1 == L5_1 then
        L5_1 = _UPVALUE4_.EGuideEvent
        L5_1 = L5_1.evtOnIrisEnterStageChange
        L6_1 = L5_1
        L5_1 = L5_1.Invoke
        L5_1(L6_1)
        L5_1 = _UPVALUE5_.StopNewPlayerLoadingViewControl
        L6_1 = "_OnIrisEnterStageChange "
        L5_1(L6_1)
      end
    end
  else
    L5_1 = _UPVALUE3_.Fail
    if A0_1 ~= L5_1 then
      L5_1 = _UPVALUE3_.Abseil
      if A0_1 ~= L5_1 then
        L5_1 = _UPVALUE3_.Finish
        if A0_1 ~= L5_1 then
          goto lbl_56
        end
      end
    end
    L5_1 = _UPVALUE5_.StopLoadingViewControl
    L6_1 = "_OnIrisEnterStageChange "
    L5_1(L6_1)
  end
  ::lbl_56::
end

-- Original source =?, lines 3901-3903.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckFileIsInPuffer]
Recovered.LiteDownloadManager_CheckFileIsInPuffer = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.CheckFileIsInPuffer
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3905-3907.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:MergePaks]
Recovered.LiteDownloadManager_MergePaks = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1
  L5_1 = MergePaks
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = A3_1
  L9_1 = A4_1
  return L5_1(L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 3909-3911.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:MergePaksAsync]
Recovered.LiteDownloadManager_MergePaksAsync = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1
  L5_1 = MergePaksAsync
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = A3_1
  L9_1 = A4_1
  return L5_1(L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 3913-3915.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:MergePaksAsyncChecked]
Recovered.LiteDownloadManager_MergePaksAsyncChecked = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1)
  local L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L7_1 = MergePaksAsyncChecked
  L8_1 = A1_1
  L9_1 = A2_1
  L10_1 = A3_1
  L11_1 = A4_1
  L12_1 = A5_1
  L13_1 = A6_1
  return L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
end

-- Original source =?, lines 3917-3919.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:MergePaksAsyncChecked2]
Recovered.LiteDownloadManager_MergePaksAsyncChecked2 = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1, A7_1, A8_1)
  local L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L9_1 = MergePaksAsyncChecked2
  L10_1 = A1_1
  L11_1 = A2_1
  L12_1 = A3_1
  L13_1 = A4_1
  L14_1 = A5_1
  L15_1 = A6_1
  L16_1 = A7_1
  L17_1 = A8_1
  return L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
end

-- Original source =?, lines 3921-3923.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:PreprocessPaksCachedAsync]
Recovered.LiteDownloadManager_PreprocessPaksCachedAsync = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1)
  local L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L7_1 = PreprocessPaksAsync
  L8_1 = A1_1
  L9_1 = A2_1
  L10_1 = A3_1
  L11_1 = A4_1
  L12_1 = A5_1
  L13_1 = A6_1
  return L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
end

-- Original source =?, lines 3925-3927.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetPreprocessPaksWorkload]
Recovered.LiteDownloadManager_GetPreprocessPaksWorkload = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1)
  local L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L7_1 = GetPreprocessPaksWorkload
  L8_1 = A1_1
  L9_1 = A2_1
  L10_1 = A3_1
  L11_1 = A4_1
  L12_1 = A5_1
  L13_1 = A6_1
  return L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
end

-- Original source =?, lines 3929-3931.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetCombinePakNames]
Recovered.LiteDownloadManager_SetCombinePakNames = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.SetCombinePakNames
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3933-3935.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:AddCombineInfoToQueue]
Recovered.LiteDownloadManager_AddCombineInfoToQueue = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.AddCombineInfoToQueue
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3937-3939.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetLoginCombineFlag]
Recovered.LiteDownloadManager_SetLoginCombineFlag = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.SetLoginCombineFlag
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3941-3943.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetAsyncMergeTaskMaxNum]
Recovered.LiteDownloadManager_SetAsyncMergeTaskMaxNum = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.SetAsyncMergeTaskMaxNum
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3945-3947.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetNumWorkerThreads]
Recovered.LiteDownloadManager_GetNumWorkerThreads = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetNumWorkerThreads
  return L1_1(L2_1)
end

-- Original source =?, lines 3949-3951.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetModuleDownloadedToTips]
Recovered.LiteDownloadManager_SetModuleDownloadedToTips = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = _ENV
  L4_1 = L3_1
  L3_1 = L3_1.SetModuleDownloadedToTips
  L5_1 = A1_1
  L6_1 = A2_1
  return L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 3953-3955.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetNotificationTitle]
Recovered.LiteDownloadManager_SetNotificationTitle = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.SetNotificationTitle
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3957-3959.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckAndShowLocalNotification]
Recovered.LiteDownloadManager_CheckAndShowLocalNotification = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.CheckAndShowLocalNotification
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3961-3963.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetCurQuestTitle]
Recovered.LiteDownloadManager_SetCurQuestTitle = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.SetCurQuestTitle
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3966-3983.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetNextLoginToSetCombinedPaks]
Recovered.LiteDownloadManager_SetNextLoginToSetCombinedPaks = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  if A1_1 then
    L2_1 = Facade
    L2_1 = L2_1.ConfigManager
    L3_1 = L2_1
    L2_1 = L2_1.SetString
    L4_1 = _UPVALUE1_
    L5_1 = ""
    L2_1(L3_1, L4_1, L5_1)
  end
  A0_1.NextLoginToSetCombinedPaksCouldBeDeleted = false
end

-- Original source =?, lines 3985-4005.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetNextLoginToSetCombinedPaks]
Recovered.LiteDownloadManager_GetNextLoginToSetCombinedPaks = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = _ENV
  if L2_1 == false then
    L2_1 = nil
    return L2_1
  end
  L2_1 = _UPVALUE1_
  L3_1 = "[LiteDownloadManager] GetNextLoginToSetCombinedPaks."
  L2_1(L3_1)
  L3_1 = A0_1
  L2_1 = A0_1.CheckAndInitPakCombined
  L2_1(L3_1)
  L2_1 = _UPVALUE2_
  L3_1 = L2_1
  L2_1 = L2_1.GetAllPakCombined
  L2_1 = L2_1(L3_1)
  return L2_1
end

-- Original source =?, lines 4009-4033.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetBaseHDResDownloaded]
Recovered.LiteDownloadManager_GetBaseHDResDownloaded = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = true
  L2_1 = {}
  L3_1 = pairs
  L4_1 = A0_1.SortedDownloadTable
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.HDStyle
    if L8_1 ~= nil then
      L8_1 = L7_1.HDStyle
      L9_1 = _UPVALUE1_
      if L8_1 == L9_1 then
        L8_1 = table
        L8_1 = L8_1.insert
        L9_1 = L2_1
        L10_1 = L7_1.ModuleKey
        L8_1(L9_1, L10_1)
        L8_1 = _UPVALUE2_
        L9_1 = "[LiteDownloadManager] GetBaseHDResDownloaded , check modulename:"
        L10_1 = L7_1.ModuleKey
        L9_1 = L9_1 .. L10_1
        L8_1(L9_1)
      end
    end
  end
  L3_1 = #L2_1
  if 0 < L3_1 then
    L3_1 = pairs
    L4_1 = L2_1
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L9_1 = A0_1
      L8_1 = A0_1.GetModuleStateByModuleName
      L10_1 = L7_1
      L8_1 = L8_1(L9_1, L10_1)
      L9_1 = EPufferDownloadState
      L9_1 = L9_1.Ready
      if L8_1 ~= L9_1 then
        L1_1 = false
        break
      end
    end
  end
  L3_1 = _UPVALUE2_
  L4_1 = "[LiteDownloadManager] GetBaseHDResDownloaded , check ret:"
  L5_1 = tostring
  L6_1 = L1_1
  L5_1 = L5_1(L6_1)
  L4_1 = L4_1 .. L5_1
  L3_1(L4_1)
  return L1_1
end

-- Original source =?, lines 4037-4055.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetWeaponPartModuleKey]
Recovered.LiteDownloadManager_GetWeaponPartModuleKey = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = "None"
  L2_1 = {}
  L3_1 = pairs
  L4_1 = A0_1.SortedDownloadTable
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.Category
    if L8_1 ~= nil then
      L8_1 = L7_1.Category
      L9_1 = _UPVALUE1_
      if L8_1 == L9_1 then
        L8_1 = table
        L8_1 = L8_1.insert
        L9_1 = L2_1
        L10_1 = L7_1.ModuleKey
        L8_1(L9_1, L10_1)
        L8_1 = _UPVALUE2_
        L9_1 = "[LiteDownloadManager] GetWeaponPartItemResDownloaded , check modulename:"
        L10_1 = L7_1.ModuleKey
        L9_1 = L9_1 .. L10_1
        L8_1(L9_1)
      end
    end
  end
  L3_1 = #L2_1
  if 0 < L3_1 then
    L1_1 = L2_1[1]
  end
  L3_1 = _UPVALUE2_
  L4_1 = "[LiteDownloadManager] GetWeaponPartItemResDownloaded , check ret:"
  L5_1 = tostring
  L6_1 = L1_1
  L5_1 = L5_1(L6_1)
  L4_1 = L4_1 .. L5_1
  L3_1(L4_1)
  return L1_1
end

-- Original source =?, lines 4059-4080.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetRuntimeWeaponPartModuleKey]
Recovered.LiteDownloadManager_GetRuntimeWeaponPartModuleKey = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = "None"
  L2_1 = {}
  L3_1 = pairs
  L4_1 = A0_1.SortedDownloadTable
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.Category
    if L8_1 ~= nil then
      L8_1 = L7_1.Category
      L9_1 = _UPVALUE1_
      if L8_1 == L9_1 then
        L8_1 = table
        L8_1 = L8_1.insert
        L9_1 = L2_1
        L10_1 = L7_1.ModuleKey
        L8_1(L9_1, L10_1)
        L8_1 = _UPVALUE2_
        L9_1 = "[LiteDownloadManager] GetRuntimeWeaponPartModuleKey , check modulename:"
        L10_1 = L7_1.ModuleKey
        L9_1 = L9_1 .. L10_1
        L8_1(L9_1)
      end
    end
  end
  L3_1 = #L2_1
  if L3_1 <= 1 then
    L1_1 = L2_1[1]
  else
    L1_1 = "RuntimeWeaponPartModule"
    L4_1 = A0_1
    L3_1 = A0_1.RegisterRuntimeMultiModuleByChildModule
    L5_1 = L1_1
    L6_1 = L2_1
    L7_1 = true
    L3_1(L4_1, L5_1, L6_1, L7_1)
  end
  L3_1 = _UPVALUE2_
  L4_1 = "[LiteDownloadManager] GetRuntimeWeaponPartModuleKey , check ret:"
  L5_1 = tostring
  L6_1 = L1_1
  L5_1 = L5_1(L6_1)
  L4_1 = L4_1 .. L5_1
  L3_1(L4_1)
  return L1_1
end

-- Original source =?, lines 4084-4104.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:NewGetWeaponPartModuleKeys]
Recovered.LiteDownloadManager_NewGetWeaponPartModuleKeys = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = {}
  L2_1 = {}
  L3_1 = pairs
  L4_1 = A0_1.SortedDownloadTable
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.Category
    if L8_1 ~= nil then
      L8_1 = L7_1.Category
      L9_1 = _UPVALUE1_
      if L8_1 == L9_1 then
        L8_1 = table
        L8_1 = L8_1.insert
        L9_1 = L2_1
        L10_1 = L7_1.ModuleKey
        L8_1(L9_1, L10_1)
        L8_1 = _UPVALUE2_
        L9_1 = "[LiteDownloadManager] NewGetWeaponPartModuleKeys , check modulename:"
        L10_1 = L7_1.ModuleKey
        L9_1 = L9_1 .. L10_1
        L8_1(L9_1)
      end
    end
  end
  L3_1 = #L2_1
  if 0 < L3_1 then
    L3_1 = pairs
    L4_1 = L2_1
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = table
      L8_1 = L8_1.insert
      L9_1 = L1_1
      L10_1 = L7_1
      L8_1(L9_1, L10_1)
      L8_1 = _UPVALUE2_
      L9_1 = "[LiteDownloadManager] NewGetWeaponPartModuleKeys , add module:"
      L10_1 = tostring
      L11_1 = L7_1
      L10_1 = L10_1(L11_1)
      L9_1 = L9_1 .. L10_1
      L8_1(L9_1)
    end
  end
  return L1_1
end

-- Original source =?, lines 4106-4113.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:IsModuleShow]
Recovered.LiteDownloadManager_IsModuleShow = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = pairs
  L3_1 = _UPVALUE1_
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    if A1_1 == L6_1 then
      L7_1 = true
      return L7_1
    end
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 4117-4141.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetWeaponPartItemResDownloaded]
Recovered.LiteDownloadManager_GetWeaponPartItemResDownloaded = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = true
  L2_1 = {}
  L3_1 = pairs
  L4_1 = A0_1.SortedDownloadTable
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.Category
    if L8_1 ~= nil then
      L8_1 = L7_1.Category
      L9_1 = _UPVALUE1_
      if L8_1 == L9_1 then
        L8_1 = table
        L8_1 = L8_1.insert
        L9_1 = L2_1
        L10_1 = L7_1.ModuleKey
        L8_1(L9_1, L10_1)
        L8_1 = _UPVALUE2_
        L9_1 = "[LiteDownloadManager] GetWeaponPartItemResDownloaded , check modulename:"
        L10_1 = L7_1.ModuleKey
        L9_1 = L9_1 .. L10_1
        L8_1(L9_1)
      end
    end
  end
  L3_1 = #L2_1
  if 0 < L3_1 then
    L3_1 = pairs
    L4_1 = L2_1
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L9_1 = A0_1
      L8_1 = A0_1.GetModuleStateByModuleName
      L10_1 = L7_1
      L8_1 = L8_1(L9_1, L10_1)
      L9_1 = EPufferDownloadState
      L9_1 = L9_1.Ready
      if L8_1 ~= L9_1 then
        L1_1 = false
        break
      end
    end
  end
  L3_1 = _UPVALUE2_
  L4_1 = "[LiteDownloadManager] GetWeaponPartItemResDownloaded , check ret:"
  L5_1 = tostring
  L6_1 = L1_1
  L5_1 = L5_1(L6_1)
  L4_1 = L4_1 .. L5_1
  L3_1(L4_1)
  return L1_1
end

-- Original source =?, lines 4139-4142.
-- First live path: PRIMARY.debug.registry[number:3899]
Recovered.recovered_function__L4139_4142 = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSeamlessSequencePreSpawn"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnSeamlessSequencePreSpawn
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4144-4156.
-- First live path: PRIMARY._G[string:Co_PreloadItemIdAndCategoryCache]
Recovered.Co_PreloadItemIdAndCategoryCache = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = _ENV
  L2_1 = "[LiteDownloadManager] Co_PreloadItemIdAndCategoryCache start"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "OperatorCommercial"
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = _UPVALUE1_.isinvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L3_1 = L1_1
    L2_1 = L1_1.LessGCPairs
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = _UPVALUE1_.tonumber
      L8_1 = L6_1.Id
      L7_1 = L7_1(L8_1)
      L8_1 = L6_1.Category
      A0_1[L7_1] = L8_1
      L8_1 = _UPVALUE1_.co_yield
      L9_1 = _UPVALUE1_.CoWaitForSeconds
      L10_1 = 0.01
      L9_1, L10_1 = L9_1(L10_1)
      L8_1(L9_1, L10_1)
    end
  end
  L2_1 = _ENV
  L3_1 = "[LiteDownloadManager] Co_PreloadItemIdAndCategoryCache Finish"
  L2_1(L3_1)
end

-- Original source =?, lines 4158-4671.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetDownloadCategary]
Recovered.LiteDownloadManager_GetDownloadCategary = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1
  L2_1 = IsInEditor
  L2_1 = L2_1()
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.IsSimulateLitePack
    L2_1 = L2_1(L3_1)
    if L2_1 == false then
      L2_1 = "None"
      return L2_1
    end
  end
  L2_1 = A0_1.cachItemIdAndCategary
  if L2_1 == nil then
    L2_1 = {}
    A0_1.cachItemIdAndCategary = L2_1
    L2_1 = LiteCoTaskManager
    L3_1 = L2_1
    L2_1 = L2_1.StartCoroutine
    L4_1 = Co_PreloadItemIdAndCategoryCache
    L5_1 = A0_1.cachItemIdAndCategary
    L2_1(L3_1, L4_1, L5_1)
  end
  L2_1 = tonumber
  L3_1 = A1_1
  L2_1 = L2_1(L3_1)
  L3_1 = A0_1.cachItemIdAndCategary
  L3_1 = L3_1[L2_1]
  if L3_1 ~= nil then
    return L3_1
  end
  L4_1 = ItemBase
  L5_1 = L4_1
  L4_1 = L4_1.NewIns
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = L4_1.itemMainType
  L6_1 = EItemType
  L6_1 = L6_1.WeaponSkin
  if L5_1 == L6_1 then
    L5_1 = "InFashion"
    L6_1 = Facade
    L6_1 = L6_1.TableManager
    L7_1 = L6_1
    L6_1 = L6_1.GetTable
    L8_1 = "PakSelectorTable"
    L6_1 = L6_1(L7_1, L8_1)
    L7_1 = isinvalid
    L8_1 = L6_1
    L7_1 = L7_1(L8_1)
    if L7_1 then
      L7_1 = _UPVALUE1_
      L8_1 = "[LiteDownloadManager.GetDownloadCategary] EItemType.WeaponSkin PakSelectorTable is nil iItemID:"
      L9_1 = A1_1
      L8_1 = L8_1 .. L9_1
      L7_1(L8_1)
      return L5_1
    end
    L7_1 = {}
    L8_1 = L4_1.itemSubType
    L9_1 = ItemConfig
    L9_1 = L9_1.EWeaponItemType
    L9_1 = L9_1.HeroProp
    if L8_1 == L9_1 then
      L8_1 = Facade
      L8_1 = L8_1.TableManager
      L9_1 = L8_1
      L8_1 = L8_1.GetRowByKey
      L10_1 = "ArmProp/ArmedPropSkinDataTable"
      L11_1 = tostring
      L12_1 = L2_1
      L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L11_1(L12_1)
      L8_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
      if L8_1 ~= nil then
        L2_1 = L8_1.DefaultSkinApperaranceID
        L9_1 = _UPVALUE1_
        L10_1 = "[LiteDownloadManager.GetDownloadCategary] EItemType.WeaponSkin ItemConfig.EWeaponItemType.HeroProp change id to DefaultSkinApperaranceID:"
        L11_1 = L2_1
        L10_1 = L10_1 .. L11_1
        L9_1(L10_1)
      end
    end
    L9_1 = L6_1
    L8_1 = L6_1.LessGCPairs
    L8_1, L9_1, L10_1 = L8_1(L9_1)
    for L11_1, L12_1 in L8_1, L9_1, L10_1 do
      L13_1 = tonumber
      L14_1 = L12_1.Id
      L13_1 = L13_1(L14_1)
      if L13_1 == L2_1 then
        L14_1 = L12_1.ModuleList
        if L14_1 ~= nil then
          L14_1 = pairs
          L15_1 = L12_1.ModuleList
          L14_1, L15_1, L16_1 = L14_1(L15_1)
          for L17_1, L18_1 in L14_1, L15_1, L16_1 do
            L5_1 = L18_1
            L19_1 = table
            L19_1 = L19_1.insert
            L20_1 = L7_1
            L21_1 = L18_1
            L19_1(L20_1, L21_1)
            L19_1 = _UPVALUE2_
            L20_1 = "[LiteDownloadManager:GetDownloadCategary] EItemType.WeaponSkin iItemID:"
            L21_1 = A1_1
            L22_1 = ", add child module:"
            L23_1 = L18_1
            L20_1 = L20_1 .. L21_1 .. L22_1 .. L23_1
            L19_1(L20_1)
          end
        end
        break
      end
    end
    L8_1 = Facade
    L8_1 = L8_1.TableManager
    L9_1 = L8_1
    L8_1 = L8_1.GetRowByKey
    L10_1 = "WeaponSkin/WeaponSkinDataTable"
    L11_1 = tostring
    L12_1 = L2_1
    L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L11_1(L12_1)
    L8_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
    L9_1 = {}
    if L8_1 then
      L10_1 = L8_1.ExtraSkinApperaranceId
      if L10_1 then
        L10_1 = pairs
        L11_1 = L8_1.ExtraSkinApperaranceId
        L10_1, L11_1, L12_1 = L10_1(L11_1)
        for L13_1, L14_1 in L10_1, L11_1, L12_1 do
          L15_1 = table
          L15_1 = L15_1.insert
          L16_1 = L9_1
          L17_1 = L14_1
          L15_1(L16_1, L17_1)
          L15_1 = _UPVALUE2_
          L16_1 = "[LiteDownloadManager:GetDownloadCategary] EItemType.WeaponSkin iItemID:"
          L17_1 = A1_1
          L18_1 = ", add extraskinid :"
          L19_1 = tostring
          L20_1 = L14_1
          L19_1 = L19_1(L20_1)
          L16_1 = L16_1 .. L17_1 .. L18_1 .. L19_1
          L15_1(L16_1)
        end
      end
    end
    L10_1 = #L9_1
    if 0 < L10_1 then
      L10_1 = pairs
      L11_1 = L9_1
      L10_1, L11_1, L12_1 = L10_1(L11_1)
      for L13_1, L14_1 in L10_1, L11_1, L12_1 do
        L16_1 = L6_1
        L15_1 = L6_1.LessGCPairs
        L15_1, L16_1, L17_1 = L15_1(L16_1)
        for L18_1, L19_1 in L15_1, L16_1, L17_1 do
          L20_1 = tonumber
          L21_1 = L19_1.Id
          L20_1 = L20_1(L21_1)
          if L20_1 == L14_1 then
            L21_1 = L19_1.ModuleList
            if L21_1 ~= nil then
              L21_1 = pairs
              L22_1 = L19_1.ModuleList
              L21_1, L22_1, L23_1 = L21_1(L22_1)
              for L24_1, L25_1 in L21_1, L22_1, L23_1 do
                L5_1 = L25_1
                L26_1 = table
                L26_1 = L26_1.insert
                L27_1 = L7_1
                L28_1 = L25_1
                L26_1(L27_1, L28_1)
                L26_1 = _UPVALUE2_
                L27_1 = "[LiteDownloadManager:GetDownloadCategary] "
                L28_1 = "iItemID:"
                L29_1 = A1_1
                L30_1 = " has extraskinid:"
                L31_1 = tostring
                L32_1 = L14_1
                L31_1 = L31_1(L32_1)
                L32_1 = ", add ExtraSkinApperaranceId child module:"
                L33_1 = L25_1
                L27_1 = L27_1 .. L28_1 .. L29_1 .. L30_1 .. L31_1 .. L32_1 .. L33_1
                L26_1(L27_1)
              end
            end
            break
          end
        end
      end
    end
    if L8_1 then
      L10_1 = L8_1.BaseWeaponId
      if L10_1 then
        L10_1 = {}
        L11_1 = {}
        L12_1 = tonumber
        L13_1 = L8_1.BaseWeaponId
        L12_1 = L12_1(L13_1)
        L13_1 = _UPVALUE1_
        L14_1 = "[LiteDownloadManager:GetDownloadCategary] EItemType.WeaponSkin iItemID:"
        L15_1 = A1_1
        L16_1 = " has BaseWeaponId:"
        L17_1 = tostring
        L18_1 = L12_1
        L17_1 = L17_1(L18_1)
        L14_1 = L14_1 .. L15_1 .. L16_1 .. L17_1
        L13_1(L14_1)
        L13_1 = _UPVALUE3_.GetPossiblePartInstallList
        L14_1 = L12_1
        L15_1 = L10_1
        L13_1 = L13_1(L14_1, L15_1)
        L10_1 = L13_1
        if L10_1 ~= nil then
          L13_1 = _UPVALUE1_
          L14_1 = "[LiteDownloadManager.GetDownloadCategary] EItemType.WeaponSkin weaponParts count:"
          L15_1 = tostring
          L16_1 = #L10_1
          L15_1 = L15_1(L16_1)
          L14_1 = L14_1 .. L15_1
          L13_1(L14_1)
          L13_1 = pairs
          L14_1 = L10_1
          L13_1, L14_1, L15_1 = L13_1(L14_1)
          for L16_1, L17_1 in L13_1, L14_1, L15_1 do
            L18_1 = tostring
            L19_1 = L17_1
            L18_1 = L18_1(L19_1)
            L18_1 = L6_1[L18_1]
            if L18_1 ~= nil then
              L19_1 = L18_1.ModuleList
              if L19_1 ~= nil then
                L19_1 = pairs
                L20_1 = L18_1.ModuleList
                L19_1, L20_1, L21_1 = L19_1(L20_1)
                for L22_1, L23_1 in L19_1, L20_1, L21_1 do
                  L24_1 = L11_1[L23_1]
                  if L24_1 ~= true then
                    L5_1 = L23_1
                    L24_1 = table
                    L24_1 = L24_1.insert
                    L25_1 = L7_1
                    L26_1 = L23_1
                    L24_1(L25_1, L26_1)
                    L11_1[L23_1] = true
                    L24_1 = _UPVALUE2_
                    L25_1 = "[LiteDownloadManager.GetDownloadCategary] EItemType.WeaponSkin get weaponParts partID:"
                    L26_1 = tostring
                    L27_1 = L17_1
                    L26_1 = L26_1(L27_1)
                    L27_1 = ", add child module:"
                    L28_1 = L23_1
                    L25_1 = L25_1 .. L26_1 .. L27_1 .. L28_1
                    L24_1(L25_1)
                  end
                end
              end
            end
          end
        end
      end
    end
    if L7_1 ~= nil then
      L10_1 = #L7_1
      if 1 < L10_1 then
        L10_1 = "RuntimeItemModule_"
        L11_1 = A1_1
        L10_1 = L10_1 .. L11_1
        L12_1 = A0_1
        L11_1 = A0_1.RegisterRuntimeMultiModuleByChildModule
        L13_1 = L10_1
        L14_1 = L7_1
        L15_1 = true
        L11_1(L12_1, L13_1, L14_1, L15_1)
        L5_1 = L10_1
      end
    end
    L10_1 = _UPVALUE2_
    L11_1 = "[LiteDownloadManager:GetDownloadCategary] EItemType.WeaponSkin:"
    L12_1 = A1_1
    L13_1 = ", modulename ret:"
    L14_1 = L5_1
    L11_1 = L11_1 .. L12_1 .. L13_1 .. L14_1
    L10_1(L11_1)
    L10_1 = A0_1.cachItemIdAndCategary
    L10_1[L2_1] = L5_1
    return L5_1
  else
    L5_1 = L4_1.itemMainType
    L6_1 = EItemType
    L6_1 = L6_1.Receiver
    if L5_1 == L6_1 then
      L5_1 = "None"
      L6_1 = Facade
      L6_1 = L6_1.TableManager
      L7_1 = L6_1
      L6_1 = L6_1.GetTable
      L8_1 = "PakSelectorTable"
      L6_1 = L6_1(L7_1, L8_1)
      L7_1 = isinvalid
      L8_1 = L6_1
      L7_1 = L7_1(L8_1)
      if L7_1 then
        return L5_1
      end
      L7_1 = {}
      L8_1 = {}
      L9_1 = {}
      L10_1 = _UPVALUE3_.GetPossiblePartInstallList
      L11_1 = L2_1
      L12_1 = L8_1
      L10_1 = L10_1(L11_1, L12_1)
      L8_1 = L10_1
      L10_1 = _UPVALUE1_
      L11_1 = "[LiteDownloadManager.GetDownloadCategary] EItemType.Receiver, numberItemID:"
      L12_1 = tostring
      L13_1 = L2_1
      L12_1 = L12_1(L13_1)
      L11_1 = L11_1 .. L12_1
      L10_1(L11_1)
      if L8_1 ~= nil then
        L10_1 = _UPVALUE1_
        L11_1 = "[LiteDownloadManager.GetDownloadCategary] EItemType.Receiver, weaponParts count:"
        L12_1 = tostring
        L13_1 = #L8_1
        L12_1 = L12_1(L13_1)
        L11_1 = L11_1 .. L12_1
        L10_1(L11_1)
        L10_1 = pairs
        L11_1 = L8_1
        L10_1, L11_1, L12_1 = L10_1(L11_1)
        for L13_1, L14_1 in L10_1, L11_1, L12_1 do
          L15_1 = tostring
          L16_1 = L14_1
          L15_1 = L15_1(L16_1)
          L15_1 = L6_1[L15_1]
          if L15_1 ~= nil then
            L16_1 = L15_1.ModuleList
            if L16_1 ~= nil then
              L16_1 = pairs
              L17_1 = L15_1.ModuleList
              L16_1, L17_1, L18_1 = L16_1(L17_1)
              for L19_1, L20_1 in L16_1, L17_1, L18_1 do
                L21_1 = L9_1[L20_1]
                if L21_1 ~= true then
                  L5_1 = L20_1
                  L21_1 = table
                  L21_1 = L21_1.insert
                  L22_1 = L7_1
                  L23_1 = L20_1
                  L21_1(L22_1, L23_1)
                  L9_1[L20_1] = true
                  L21_1 = _UPVALUE2_
                  L22_1 = "[LiteDownloadManager.GetDownloadCategary] EItemType.Receiver get weaponParts partID:"
                  L23_1 = tostring
                  L24_1 = L14_1
                  L23_1 = L23_1(L24_1)
                  L24_1 = ", add child module:"
                  L25_1 = L20_1
                  L22_1 = L22_1 .. L23_1 .. L24_1 .. L25_1
                  L21_1(L22_1)
                end
              end
            end
          end
        end
      else
        L10_1 = tostring
        L11_1 = L2_1
        L10_1 = L10_1(L11_1)
        L10_1 = L6_1[L10_1]
        if L10_1 ~= nil then
          L11_1 = L10_1.ModuleList
          if L11_1 ~= nil then
            L11_1 = pairs
            L12_1 = L10_1.ModuleList
            L11_1, L12_1, L13_1 = L11_1(L12_1)
            for L14_1, L15_1 in L11_1, L12_1, L13_1 do
              L5_1 = L15_1
              L16_1 = table
              L16_1 = L16_1.insert
              L17_1 = L7_1
              L18_1 = L15_1
              L16_1(L17_1, L18_1)
              L16_1 = _UPVALUE2_
              L17_1 = "[LiteDownloadManager.GetDownloadCategary] EItemType.Receiver "
              L18_1 = "iItemID:"
              L19_1 = A1_1
              L20_1 = ", add child module:"
              L21_1 = L15_1
              L17_1 = L17_1 .. L18_1 .. L19_1 .. L20_1 .. L21_1
              L16_1(L17_1)
            end
        end
        else
          L11_1 = _UPVALUE1_
          L12_1 = "[LiteDownloadManager.GetDownloadCategary] EItemType.Receiver itemPakInfo not found iItemID:"
          L13_1 = tostring
          L14_1 = L2_1
          L13_1 = L13_1(L14_1)
          L12_1 = L12_1 .. L13_1
          L11_1(L12_1)
        end
      end
      if L7_1 ~= nil then
        L10_1 = #L7_1
        if 1 < L10_1 then
          L10_1 = "RuntimeItemModule_"
          L11_1 = A1_1
          L10_1 = L10_1 .. L11_1
          L12_1 = A0_1
          L11_1 = A0_1.RegisterRuntimeMultiModuleByChildModule
          L13_1 = L10_1
          L14_1 = L7_1
          L15_1 = true
          L11_1(L12_1, L13_1, L14_1, L15_1)
          L5_1 = L10_1
        end
      end
      L10_1 = A0_1.cachItemIdAndCategary
      L10_1[L2_1] = L5_1
      return L5_1
    else
      L5_1 = L4_1.itemMainType
      L6_1 = EItemType
      L6_1 = L6_1.Adapter
      if L5_1 == L6_1 then
        L5_1 = L4_1.itemSubType
        L6_1 = ItemConfig
        L6_1 = L6_1.EAdapterItemType
        L6_1 = L6_1.Pendant
        if L5_1 ~= L6_1 then
          L5_1 = "WeaponPart"
          L6_1 = Facade
          L6_1 = L6_1.TableManager
          L7_1 = L6_1
          L6_1 = L6_1.GetTable
          L8_1 = "PakSelectorTable"
          L6_1 = L6_1(L7_1, L8_1)
          L7_1 = isinvalid
          L8_1 = L6_1
          L7_1 = L7_1(L8_1)
          if L7_1 then
            L7_1 = _UPVALUE1_
            L8_1 = "[LitePackageLogic.GetDownloadCategary] PakSelectorTable is nil iItemID:"
            L9_1 = A1_1
            L8_1 = L8_1 .. L9_1
            L7_1(L8_1)
            return L5_1
          end
          L7_1 = {}
          L8_1 = tostring
          L9_1 = A1_1
          L8_1 = L8_1(L9_1)
          L8_1 = L6_1[L8_1]
          if L8_1 ~= nil then
            L9_1 = L8_1.ModuleList
            if L9_1 ~= nil then
              L9_1 = pairs
              L10_1 = L8_1.ModuleList
              L9_1, L10_1, L11_1 = L9_1(L10_1)
              for L12_1, L13_1 in L9_1, L10_1, L11_1 do
                L5_1 = L13_1
                L14_1 = table
                L14_1 = L14_1.insert
                L15_1 = L7_1
                L16_1 = L13_1
                L14_1(L15_1, L16_1)
                L14_1 = _UPVALUE2_
                L15_1 = "[LiteDownloadManager:GetDownloadCategary] "
                L16_1 = "iItemID:"
                L17_1 = A1_1
                L18_1 = ", add child module:"
                L19_1 = L13_1
                L15_1 = L15_1 .. L16_1 .. L17_1 .. L18_1 .. L19_1
                L14_1(L15_1)
              end
            end
          end
          if L7_1 ~= nil then
            L9_1 = #L7_1
            if 1 < L9_1 then
              L9_1 = "RuntimeItemModule_"
              L10_1 = A1_1
              L9_1 = L9_1 .. L10_1
              L11_1 = A0_1
              L10_1 = A0_1.RegisterRuntimeMultiModuleByChildModule
              L12_1 = L9_1
              L13_1 = L7_1
              L14_1 = true
              L10_1(L11_1, L12_1, L13_1, L14_1)
              L5_1 = L9_1
            end
          end
          L9_1 = _UPVALUE2_
          L10_1 = "[LiteDownloadManager:GetDownloadCategary] EItemType.Adapter not Pendant:"
          L11_1 = A1_1
          L12_1 = ", modulename ret:"
          L13_1 = L5_1
          L10_1 = L10_1 .. L11_1 .. L12_1 .. L13_1
          L9_1(L10_1)
          L9_1 = A0_1.cachItemIdAndCategary
          L9_1[L2_1] = L5_1
          return L5_1
      end
      else
        L5_1 = L4_1.itemMainType
        L6_1 = EItemType
        L6_1 = L6_1.Adapter
        if L5_1 == L6_1 then
          L5_1 = L4_1.itemSubType
          L6_1 = ItemConfig
          L6_1 = L6_1.EAdapterItemType
          L6_1 = L6_1.Pendant
          if L5_1 == L6_1 then
            L5_1 = "InFashion"
            L6_1 = Facade
            L6_1 = L6_1.TableManager
            L7_1 = L6_1
            L6_1 = L6_1.GetTable
            L8_1 = "PakSelectorTable"
            L6_1 = L6_1(L7_1, L8_1)
            L7_1 = isinvalid
            L8_1 = L6_1
            L7_1 = L7_1(L8_1)
            if L7_1 then
              L7_1 = _UPVALUE1_
              L8_1 = "[LitePackageLogic.GetDownloadCategary] PakSelectorTable is nil iItemID:"
              L9_1 = A1_1
              L8_1 = L8_1 .. L9_1
              L7_1(L8_1)
              return L5_1
            end
            L7_1 = {}
            L9_1 = L6_1
            L8_1 = L6_1.LessGCPairs
            L8_1, L9_1, L10_1 = L8_1(L9_1)
            for L11_1, L12_1 in L8_1, L9_1, L10_1 do
              L13_1 = tonumber
              L14_1 = L12_1.Id
              L13_1 = L13_1(L14_1)
              if L13_1 == L2_1 then
                L14_1 = L12_1.ModuleList
                if L14_1 ~= nil then
                  L14_1 = pairs
                  L15_1 = L12_1.ModuleList
                  L14_1, L15_1, L16_1 = L14_1(L15_1)
                  for L17_1, L18_1 in L14_1, L15_1, L16_1 do
                    L5_1 = L18_1
                    L19_1 = table
                    L19_1 = L19_1.insert
                    L20_1 = L7_1
                    L21_1 = L18_1
                    L19_1(L20_1, L21_1)
                    L19_1 = _UPVALUE2_
                    L20_1 = "[LiteDownloadManager:GetDownloadCategary] "
                    L21_1 = "iItemID:"
                    L22_1 = A1_1
                    L23_1 = ", add child module:"
                    L24_1 = L18_1
                    L20_1 = L20_1 .. L21_1 .. L22_1 .. L23_1 .. L24_1
                    L19_1(L20_1)
                  end
                end
                break
              end
            end
            if L7_1 ~= nil then
              L8_1 = #L7_1
              if 1 < L8_1 then
                L8_1 = "RuntimeItemModule_"
                L9_1 = A1_1
                L8_1 = L8_1 .. L9_1
                L10_1 = A0_1
                L9_1 = A0_1.RegisterRuntimeMultiModuleByChildModule
                L11_1 = L8_1
                L12_1 = L7_1
                L13_1 = true
                L9_1(L10_1, L11_1, L12_1, L13_1)
                L5_1 = L8_1
              end
            end
            L8_1 = _UPVALUE2_
            L9_1 = "[LiteDownloadManager:GetDownloadCategary] EItemType.Adapter and Pendant:"
            L10_1 = A1_1
            L11_1 = ", modulename ret:"
            L12_1 = L5_1
            L9_1 = L9_1 .. L10_1 .. L11_1 .. L12_1
            L8_1(L9_1)
            L8_1 = A0_1.cachItemIdAndCategary
            L8_1[L2_1] = L5_1
            return L5_1
        end
        else
          L5_1 = L4_1.itemMainType
          L6_1 = EItemType
          L6_1 = L6_1.HeroAccessory
          if L5_1 == L6_1 then
            L5_1 = L4_1.itemSubType
            L6_1 = EHeroAccessroy
            L6_1 = L6_1.SparyPaint
            if L5_1 == L6_1 then
              L5_1 = "UICustomized"
              L6_1 = Facade
              L6_1 = L6_1.TableManager
              L7_1 = L6_1
              L6_1 = L6_1.GetTable
              L8_1 = "OperatorCommercial"
              L6_1 = L6_1(L7_1, L8_1)
              L7_1 = isinvalid
              L8_1 = L6_1
              L7_1 = L7_1(L8_1)
              if L7_1 then
                L7_1 = _UPVALUE1_
                L8_1 = "[LitePackageLogic.GetDownloadCategary] OperatorCommercial is nil iItemID:"
                L9_1 = A1_1
                L8_1 = L8_1 .. L9_1
                L7_1(L8_1)
                return L5_1
              end
              L8_1 = L6_1
              L7_1 = L6_1.LessGCPairs
              L7_1, L8_1, L9_1 = L7_1(L8_1)
              for L10_1, L11_1 in L7_1, L8_1, L9_1 do
                L12_1 = tonumber
                L13_1 = L11_1.Id
                L12_1 = L12_1(L13_1)
                if L12_1 == L2_1 then
                  L5_1 = L11_1.Category
                end
              end
              L7_1 = _UPVALUE2_
              L8_1 = "[LiteDownloadManager:GetDownloadCategary] EItemType.HeroAccessory and SparyPaint:"
              L9_1 = A1_1
              L10_1 = ", modulename ret:"
              L11_1 = L5_1
              L8_1 = L8_1 .. L9_1 .. L10_1 .. L11_1
              L7_1(L8_1)
              L7_1 = A0_1.cachItemIdAndCategary
              L7_1[L2_1] = L5_1
              return L5_1
          end
          else
            L5_1 = L4_1.itemMainType
            L6_1 = EItemType
            L6_1 = L6_1.HeroAccessory
            if L5_1 == L6_1 then
              L5_1 = L4_1.itemSubType
              L6_1 = EHeroAccessroy
              L6_1 = L6_1.SoldierProp
              if L5_1 == L6_1 then
                L5_1 = "InFashionMa1"
                L6_1 = Facade
                L6_1 = L6_1.TableManager
                L7_1 = L6_1
                L6_1 = L6_1.GetTable
                L8_1 = "OperatorCommercial"
                L6_1 = L6_1(L7_1, L8_1)
                L7_1 = isinvalid
                L8_1 = L6_1
                L7_1 = L7_1(L8_1)
                if L7_1 then
                  L7_1 = _UPVALUE1_
                  L8_1 = "[LitePackageLogic.GetDownloadCategary] OperatorCommercial is nil iItemID:"
                  L9_1 = A1_1
                  L8_1 = L8_1 .. L9_1
                  L7_1(L8_1)
                  return L5_1
                end
                L8_1 = L6_1
                L7_1 = L6_1.LessGCPairs
                L7_1, L8_1, L9_1 = L7_1(L8_1)
                for L10_1, L11_1 in L7_1, L8_1, L9_1 do
                  L12_1 = tonumber
                  L13_1 = L11_1.Id
                  L12_1 = L12_1(L13_1)
                  if L12_1 == L2_1 then
                    L5_1 = L11_1.Category
                  end
                end
                L7_1 = _UPVALUE2_
                L8_1 = "[LiteDownloadManager:GetDownloadCategary] EItemType.HeroAccessory and SoldierProp:"
                L9_1 = A1_1
                L10_1 = ", modulename ret:"
                L11_1 = L5_1
                L8_1 = L8_1 .. L9_1 .. L10_1 .. L11_1
                L7_1(L8_1)
                L7_1 = A0_1.cachItemIdAndCategary
                L7_1[L2_1] = L5_1
                return L5_1
            end
            else
              L5_1 = L4_1.itemMainType
              L6_1 = EItemType
              L6_1 = L6_1.HeroAccessory
              if L5_1 == L6_1 then
                L5_1 = L4_1.itemSubType
                L6_1 = EHeroAccessroy
                L6_1 = L6_1.Gesture
                if L5_1 == L6_1 then
                  L5_1 = "Character"
                  L6_1 = Facade
                  L6_1 = L6_1.TableManager
                  L7_1 = L6_1
                  L6_1 = L6_1.GetTable
                  L8_1 = "OperatorCommercial"
                  L6_1 = L6_1(L7_1, L8_1)
                  L7_1 = isinvalid
                  L8_1 = L6_1
                  L7_1 = L7_1(L8_1)
                  if L7_1 then
                    L7_1 = _UPVALUE1_
                    L8_1 = "[LitePackageLogic.GetDownloadCategary] OperatorCommercial is nil iItemID:"
                    L9_1 = A1_1
                    L8_1 = L8_1 .. L9_1
                    L7_1(L8_1)
                    return L5_1
                  end
                  L8_1 = L6_1
                  L7_1 = L6_1.LessGCPairs
                  L7_1, L8_1, L9_1 = L7_1(L8_1)
                  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
                    L12_1 = tonumber
                    L13_1 = L11_1.Id
                    L12_1 = L12_1(L13_1)
                    if L12_1 == L2_1 then
                      L5_1 = L11_1.Category
                    end
                  end
                  L7_1 = _UPVALUE2_
                  L8_1 = "[LiteDownloadManager:GetDownloadCategary] EItemType.HeroAccessory and Gesture:"
                  L9_1 = A1_1
                  L10_1 = ", modulename ret:"
                  L11_1 = L5_1
                  L8_1 = L8_1 .. L9_1 .. L10_1 .. L11_1
                  L7_1(L8_1)
                  L7_1 = A0_1.cachItemIdAndCategary
                  L7_1[L2_1] = L5_1
                  return L5_1
              end
              else
                L5_1 = L4_1.itemMainType
                L6_1 = EItemType
                L6_1 = L6_1.SocialAppearance
                if L5_1 == L6_1 then
                  L5_1 = L4_1.itemSubType
                  L6_1 = ESocialAppearanceType
                  L6_1 = L6_1.SocialAvatarTab
                  if L5_1 == L6_1 then
                    L5_1 = "Character"
                    L6_1 = Facade
                    L6_1 = L6_1.TableManager
                    L7_1 = L6_1
                    L6_1 = L6_1.GetTable
                    L8_1 = "SocialCustomizationPakPolicy"
                    L6_1 = L6_1(L7_1, L8_1)
                    L7_1 = isinvalid
                    L8_1 = L6_1
                    L7_1 = L7_1(L8_1)
                    if L7_1 then
                      L7_1 = _UPVALUE1_
                      L8_1 = "[LitePackageLogic.GetDownloadCategary] SocialCustomizationPakPolicy is nil iItemID:"
                      L9_1 = A1_1
                      L8_1 = L8_1 .. L9_1
                      L7_1(L8_1)
                      return L5_1
                    end
                    L7_1 = pairs
                    L8_1 = L6_1
                    L7_1, L8_1, L9_1 = L7_1(L8_1)
                    for L10_1, L11_1 in L7_1, L8_1, L9_1 do
                      L12_1 = tonumber
                      L13_1 = L11_1.Id
                      L12_1 = L12_1(L13_1)
                      if L12_1 == L2_1 then
                        L5_1 = L11_1.Category
                      end
                    end
                    L7_1 = _UPVALUE2_
                    L8_1 = "[LiteDownloadManager:GetDownloadCategary] EItemType.SocialAppearance and SocialAvatarTab:"
                    L9_1 = A1_1
                    L10_1 = ", modulename ret:"
                    L11_1 = L5_1
                    L8_1 = L8_1 .. L9_1 .. L10_1 .. L11_1
                    L7_1(L8_1)
                    L7_1 = A0_1.cachItemIdAndCategary
                    L7_1[L2_1] = L5_1
                    return L5_1
                end
                else
                  L5_1 = L4_1.itemMainType
                  L6_1 = EItemType
                  L6_1 = L6_1.SocialAppearance
                  if L5_1 == L6_1 then
                    L5_1 = L4_1.itemSubType
                    L6_1 = ESocialAppearanceType
                    L6_1 = L6_1.SocialMilitaryTab
                    if L5_1 == L6_1 then
                      L5_1 = "Character"
                      L6_1 = Facade
                      L6_1 = L6_1.TableManager
                      L7_1 = L6_1
                      L6_1 = L6_1.GetTable
                      L8_1 = "SocialCustomizationPakPolicy"
                      L6_1 = L6_1(L7_1, L8_1)
                      L7_1 = isinvalid
                      L8_1 = L6_1
                      L7_1 = L7_1(L8_1)
                      if L7_1 then
                        L7_1 = _UPVALUE1_
                        L8_1 = "[LitePackageLogic.GetDownloadCategary] SocialCustomizationPakPolicy is nil iItemID:"
                        L9_1 = A1_1
                        L8_1 = L8_1 .. L9_1
                        L7_1(L8_1)
                        return L5_1
                      end
                      L7_1 = pairs
                      L8_1 = L6_1
                      L7_1, L8_1, L9_1 = L7_1(L8_1)
                      for L10_1, L11_1 in L7_1, L8_1, L9_1 do
                        L12_1 = tonumber
                        L13_1 = L11_1.Id
                        L12_1 = L12_1(L13_1)
                        if L12_1 == L2_1 then
                          L5_1 = L11_1.Category
                        end
                      end
                      L7_1 = _UPVALUE2_
                      L8_1 = "[LiteDownloadManager:GetDownloadCategary] EItemType.SocialAppearance and SocialMilitaryTab:"
                      L9_1 = A1_1
                      L10_1 = ", modulename ret:"
                      L11_1 = L5_1
                      L8_1 = L8_1 .. L9_1 .. L10_1 .. L11_1
                      L7_1(L8_1)
                      L7_1 = A0_1.cachItemIdAndCategary
                      L7_1[L2_1] = L5_1
                      return L5_1
                  end
                  else
                    L5_1 = L4_1.itemMainType
                    L6_1 = EItemType
                    L6_1 = L6_1.HeroAccessory
                    if L5_1 == L6_1 then
                      L5_1 = L4_1.itemSubType
                      L6_1 = EHeroAccessroy
                      L6_1 = L6_1.Card
                      if L5_1 == L6_1 then
                        L5_1 = "Character"
                        L6_1 = Facade
                        L6_1 = L6_1.TableManager
                        L7_1 = L6_1
                        L6_1 = L6_1.GetTable
                        L8_1 = "OperatorCommercial"
                        L6_1 = L6_1(L7_1, L8_1)
                        L7_1 = isinvalid
                        L8_1 = L6_1
                        L7_1 = L7_1(L8_1)
                        if L7_1 then
                          L7_1 = _UPVALUE1_
                          L8_1 = "[LitePackageLogic.GetDownloadCategary] OperatorCommercial is nil iItemID:"
                          L9_1 = A1_1
                          L8_1 = L8_1 .. L9_1
                          L7_1(L8_1)
                          return L5_1
                        end
                        L8_1 = L6_1
                        L7_1 = L6_1.LessGCPairs
                        L7_1, L8_1, L9_1 = L7_1(L8_1)
                        for L10_1, L11_1 in L7_1, L8_1, L9_1 do
                          L12_1 = tonumber
                          L13_1 = L11_1.Id
                          L12_1 = L12_1(L13_1)
                          if L12_1 == L2_1 then
                            L5_1 = L11_1.Category
                          end
                        end
                        L7_1 = _UPVALUE2_
                        L8_1 = "[LiteDownloadManager:GetDownloadCategary] EItemType.Adapter and Pendant:"
                        L9_1 = A1_1
                        L10_1 = ", modulename ret:"
                        L11_1 = L5_1
                        L8_1 = L8_1 .. L9_1 .. L10_1 .. L11_1
                        L7_1(L8_1)
                        L7_1 = A0_1.cachItemIdAndCategary
                        L7_1[L2_1] = L5_1
                        return L5_1
                    end
                    else
                      L5_1 = L4_1.itemMainType
                      L6_1 = EItemType
                      L6_1 = L6_1.HeroAccessory
                      if L5_1 == L6_1 then
                        L5_1 = L4_1.itemSubType
                        L6_1 = EHeroAccessroy
                        L6_1 = L6_1.Lines
                        if L5_1 == L6_1 then
                          L5_1 = "Character"
                          L6_1 = Facade
                          L6_1 = L6_1.TableManager
                          L7_1 = L6_1
                          L6_1 = L6_1.GetTable
                          L8_1 = "OperatorCommercial"
                          L6_1 = L6_1(L7_1, L8_1)
                          L7_1 = isinvalid
                          L8_1 = L6_1
                          L7_1 = L7_1(L8_1)
                          if L7_1 then
                            L7_1 = _UPVALUE1_
                            L8_1 = "[LitePackageLogic.GetDownloadCategary] OperatorCommercial is nil iItemID:"
                            L9_1 = A1_1
                            L8_1 = L8_1 .. L9_1
                            L7_1(L8_1)
                            return L5_1
                          end
                          L8_1 = L6_1
                          L7_1 = L6_1.LessGCPairs
                          L7_1, L8_1, L9_1 = L7_1(L8_1)
                          for L10_1, L11_1 in L7_1, L8_1, L9_1 do
                            L12_1 = tonumber
                            L13_1 = L11_1.Id
                            L12_1 = L12_1(L13_1)
                            if L12_1 == L2_1 then
                              L5_1 = L11_1.Category
                            end
                          end
                          L7_1 = _UPVALUE2_
                          L8_1 = "[LiteDownloadManager:GetDownloadCategary] EItemType.Adapter and VO:"
                          L9_1 = A1_1
                          L10_1 = ", modulename ret:"
                          L11_1 = L5_1
                          L8_1 = L8_1 .. L9_1 .. L10_1 .. L11_1
                          L7_1(L8_1)
                          L7_1 = A0_1.cachItemIdAndCategary
                          L7_1[L2_1] = L5_1
                          return L5_1
                      end
                      else
                        L5_1 = L4_1.itemMainType
                        L6_1 = EItemType
                        L6_1 = L6_1.Hero
                        if L5_1 == L6_1 then
                          L5_1 = "Character"
                          return L5_1
                        else
                          L5_1 = L4_1.itemMainType
                          L6_1 = EItemType
                          L6_1 = L6_1.Fashion
                          if L5_1 == L6_1 then
                            L5_1 = "Fashion"
                            L6_1 = Facade
                            L6_1 = L6_1.TableManager
                            L7_1 = L6_1
                            L6_1 = L6_1.GetTable
                            L8_1 = "PakSelectorTable"
                            L6_1 = L6_1(L7_1, L8_1)
                            L7_1 = isinvalid
                            L8_1 = L6_1
                            L7_1 = L7_1(L8_1)
                            if L7_1 then
                              L7_1 = _UPVALUE1_
                              L8_1 = "[LitePackageLogic.GetDownloadCategary] PakSelectorTable is nil iItemID:"
                              L9_1 = A1_1
                              L8_1 = L8_1 .. L9_1
                              L7_1(L8_1)
                              return L5_1
                            end
                            L7_1 = {}
                            L9_1 = L6_1
                            L8_1 = L6_1.LessGCPairs
                            L8_1, L9_1, L10_1 = L8_1(L9_1)
                            for L11_1, L12_1 in L8_1, L9_1, L10_1 do
                              L13_1 = tonumber
                              L14_1 = L12_1.Id
                              L13_1 = L13_1(L14_1)
                              if L13_1 == L2_1 then
                                L14_1 = L12_1.ModuleList
                                if L14_1 ~= nil then
                                  L14_1 = pairs
                                  L15_1 = L12_1.ModuleList
                                  L14_1, L15_1, L16_1 = L14_1(L15_1)
                                  for L17_1, L18_1 in L14_1, L15_1, L16_1 do
                                    L5_1 = L18_1
                                    L19_1 = table
                                    L19_1 = L19_1.insert
                                    L20_1 = L7_1
                                    L21_1 = L18_1
                                    L19_1(L20_1, L21_1)
                                    L19_1 = _UPVALUE2_
                                    L20_1 = "[LiteDownloadManager:GetDownloadCategary] "
                                    L21_1 = "iItemID:"
                                    L22_1 = A1_1
                                    L23_1 = ", add child module:"
                                    L24_1 = L18_1
                                    L20_1 = L20_1 .. L21_1 .. L22_1 .. L23_1 .. L24_1
                                    L19_1(L20_1)
                                  end
                                end
                                break
                              end
                            end
                            if L7_1 ~= nil then
                              L8_1 = #L7_1
                              if 1 < L8_1 then
                                L8_1 = "RuntimeItemModule_"
                                L9_1 = A1_1
                                L8_1 = L8_1 .. L9_1
                                L10_1 = A0_1
                                L9_1 = A0_1.RegisterRuntimeMultiModuleByChildModule
                                L11_1 = L8_1
                                L12_1 = L7_1
                                L13_1 = true
                                L9_1(L10_1, L11_1, L12_1, L13_1)
                                L5_1 = L8_1
                              end
                            end
                            L8_1 = _UPVALUE2_
                            L9_1 = "[LiteDownloadManager:GetDownloadCategary] EItemType.Fashion:"
                            L10_1 = A1_1
                            L11_1 = ", modulename ret:"
                            L12_1 = L5_1
                            L9_1 = L9_1 .. L10_1 .. L11_1 .. L12_1
                            L8_1(L9_1)
                            L8_1 = A0_1.cachItemIdAndCategary
                            L8_1[L2_1] = L5_1
                            return L5_1
                          else
                            L5_1 = L4_1.itemMainType
                            L6_1 = EItemType
                            L6_1 = L6_1.HeroAccessory
                            if L5_1 == L6_1 then
                              L5_1 = L4_1.itemSubType
                              L6_1 = EHeroAccessroy
                              L6_1 = L6_1.AnimShow
                              if L5_1 == L6_1 then
                                L5_1 = "Character"
                                L6_1 = Facade
                                L6_1 = L6_1.TableManager
                                L7_1 = L6_1
                                L6_1 = L6_1.GetTable
                                L8_1 = "OperatorCommercial"
                                L6_1 = L6_1(L7_1, L8_1)
                                L7_1 = isinvalid
                                L8_1 = L6_1
                                L7_1 = L7_1(L8_1)
                                if L7_1 then
                                  L7_1 = _UPVALUE1_
                                  L8_1 = "[LitePackageLogic.GetDownloadCategary] OperatorCommercial is nil iItemID:"
                                  L9_1 = A1_1
                                  L8_1 = L8_1 .. L9_1
                                  L7_1(L8_1)
                                  return L5_1
                                end
                                L8_1 = L6_1
                                L7_1 = L6_1.LessGCPairs
                                L7_1, L8_1, L9_1 = L7_1(L8_1)
                                for L10_1, L11_1 in L7_1, L8_1, L9_1 do
                                  L12_1 = tonumber
                                  L13_1 = L11_1.Id
                                  L12_1 = L12_1(L13_1)
                                  if L12_1 == L2_1 then
                                    L5_1 = L11_1.Category
                                  end
                                end
                                L7_1 = _UPVALUE2_
                                L8_1 = "[LiteDownloadManager:GetDownloadCategary] EItemType.HeroAccessory and AnimShow:"
                                L9_1 = A1_1
                                L10_1 = ", modulename ret:"
                                L11_1 = L5_1
                                L8_1 = L8_1 .. L9_1 .. L10_1 .. L11_1
                                L7_1(L8_1)
                                L7_1 = A0_1.cachItemIdAndCategary
                                L7_1[L2_1] = L5_1
                                return L5_1
                            end
                            else
                              L5_1 = L4_1.itemMainType
                              L6_1 = EItemType
                              L6_1 = L6_1.Vehicle
                              if L5_1 == L6_1 then
                                L6_1 = A0_1
                                L5_1 = A0_1._InternalGetDownloadCategaryByVehicleItemID
                                L7_1 = A1_1
                                return L5_1(L6_1, L7_1)
                              else
                                L5_1 = L4_1.itemMainType
                                L6_1 = EItemType
                                L6_1 = L6_1.VehicleSkin
                                if L5_1 == L6_1 then
                                  L5_1 = "VehiclesFashion"
                                  L6_1 = Facade
                                  L6_1 = L6_1.TableManager
                                  L7_1 = L6_1
                                  L6_1 = L6_1.GetTable
                                  L8_1 = "PakSelectorTable"
                                  L6_1 = L6_1(L7_1, L8_1)
                                  L7_1 = isinvalid
                                  L8_1 = L6_1
                                  L7_1 = L7_1(L8_1)
                                  if L7_1 then
                                    L7_1 = _UPVALUE1_
                                    L8_1 = "[LitePackageLogic.GetDownloadCategary] PakSelectorTable is nil iItemID:"
                                    L9_1 = A1_1
                                    L8_1 = L8_1 .. L9_1
                                    L7_1(L8_1)
                                    return L5_1
                                  end
                                  L7_1 = {}
                                  L9_1 = L6_1
                                  L8_1 = L6_1.LessGCPairs
                                  L8_1, L9_1, L10_1 = L8_1(L9_1)
                                  for L11_1, L12_1 in L8_1, L9_1, L10_1 do
                                    L13_1 = tonumber
                                    L14_1 = L12_1.Id
                                    L13_1 = L13_1(L14_1)
                                    if L13_1 == L2_1 then
                                      L14_1 = L12_1.ModuleList
                                      if L14_1 ~= nil then
                                        L14_1 = pairs
                                        L15_1 = L12_1.ModuleList
                                        L14_1, L15_1, L16_1 = L14_1(L15_1)
                                        for L17_1, L18_1 in L14_1, L15_1, L16_1 do
                                          L5_1 = L18_1
                                          L19_1 = table
                                          L19_1 = L19_1.insert
                                          L20_1 = L7_1
                                          L21_1 = L18_1
                                          L19_1(L20_1, L21_1)
                                          L19_1 = _UPVALUE2_
                                          L20_1 = "[LiteDownloadManager:GetDownloadCategary] "
                                          L21_1 = "iItemID:"
                                          L22_1 = A1_1
                                          L23_1 = ", add child module:"
                                          L24_1 = L18_1
                                          L20_1 = L20_1 .. L21_1 .. L22_1 .. L23_1 .. L24_1
                                          L19_1(L20_1)
                                        end
                                      end
                                      break
                                    end
                                  end
                                  L8_1 = _UPVALUE4_.GetItemIdBySkinID
                                  L9_1 = A1_1
                                  L8_1 = L8_1(L9_1)
                                  L10_1 = A0_1
                                  L9_1 = A0_1._InternalGetDownloadCategaryByVehicleItemID
                                  L11_1 = L8_1
                                  L9_1 = L9_1(L10_1, L11_1)
                                  if L9_1 ~= nil then
                                    L10_1 = table
                                    L10_1 = L10_1.insert
                                    L11_1 = L7_1
                                    L12_1 = L9_1
                                    L10_1(L11_1, L12_1)
                                  end
                                  if L7_1 ~= nil then
                                    L10_1 = #L7_1
                                    if 1 < L10_1 then
                                      L10_1 = "RuntimeItemModule_"
                                      L11_1 = A1_1
                                      L10_1 = L10_1 .. L11_1
                                      L12_1 = A0_1
                                      L11_1 = A0_1.RegisterRuntimeMultiModuleByChildModule
                                      L13_1 = L10_1
                                      L14_1 = L7_1
                                      L15_1 = true
                                      L11_1(L12_1, L13_1, L14_1, L15_1)
                                      L5_1 = L10_1
                                    end
                                  end
                                  L10_1 = _UPVALUE2_
                                  L11_1 = "[LiteDownloadManager:GetDownloadCategary] EItemType.VehicleSkin:"
                                  L12_1 = A1_1
                                  L13_1 = ", modulename ret:"
                                  L14_1 = L5_1
                                  L11_1 = L11_1 .. L12_1 .. L13_1 .. L14_1
                                  L10_1(L11_1)
                                  L10_1 = A0_1.cachItemIdAndCategary
                                  L10_1[L2_1] = L5_1
                                  return L5_1
                                else
                                  L5_1 = L4_1.itemMainType
                                  L6_1 = EItemType
                                  L6_1 = L6_1.CollectionProp
                                  if L5_1 == L6_1 then
                                    L5_1 = "None"
                                    return L5_1
                                  else
                                    L5_1 = L4_1.itemMainType
                                    L6_1 = EItemType
                                    L6_1 = L6_1.Equipment
                                    if L5_1 == L6_1 then
                                      L5_1 = L4_1.itemSubType
                                      L6_1 = EEquipmentType
                                      L6_1 = L6_1.Helmet
                                      if L5_1 == L6_1 then
                                        L5_1 = REGION_OVERSEAS
                                        if L5_1 then
                                          L6_1 = A0_1
                                          L5_1 = A0_1._InternalGetEquipmentCategory
                                          L7_1 = L2_1
                                          return L5_1(L6_1, L7_1)
                                        else
                                          L5_1 = "OtherEquipment"
                                          return L5_1
                                        end
                                    end
                                    else
                                      L5_1 = L4_1.itemMainType
                                      L6_1 = EItemType
                                      L6_1 = L6_1.Medicine
                                      if L5_1 == L6_1 then
                                        L5_1 = "OtherProp"
                                        return L5_1
                                      else
                                        L5_1 = L4_1.itemMainType
                                        L6_1 = EItemType
                                        L6_1 = L6_1.Equipment
                                        if L5_1 == L6_1 then
                                          L5_1 = L4_1.itemSubType
                                          L6_1 = EEquipmentType
                                          L6_1 = L6_1.BreastPlate
                                          if L5_1 == L6_1 then
                                            L5_1 = REGION_OVERSEAS
                                            if L5_1 then
                                              L6_1 = A0_1
                                              L5_1 = A0_1._InternalGetEquipmentCategory
                                              L7_1 = L2_1
                                              return L5_1(L6_1, L7_1)
                                            else
                                              L5_1 = "OtherEquipment"
                                              return L5_1
                                            end
                                        end
                                        else
                                          L5_1 = L4_1.itemMainType
                                          L6_1 = EItemType
                                          L6_1 = L6_1.Equipment
                                          if L5_1 == L6_1 then
                                            L5_1 = L4_1.itemSubType
                                            L6_1 = EEquipmentType
                                            L6_1 = L6_1.ChestHanging
                                            if L5_1 == L6_1 then
                                              L5_1 = REGION_OVERSEAS
                                              if L5_1 then
                                                L6_1 = A0_1
                                                L5_1 = A0_1._InternalGetEquipmentCategory
                                                L7_1 = L2_1
                                                return L5_1(L6_1, L7_1)
                                              else
                                                L5_1 = "OtherEquipment"
                                                return L5_1
                                              end
                                          end
                                          else
                                            L5_1 = L4_1.itemMainType
                                            L6_1 = EItemType
                                            L6_1 = L6_1.Equipment
                                            if L5_1 == L6_1 then
                                              L5_1 = L4_1.itemSubType
                                              L6_1 = EEquipmentType
                                              L6_1 = L6_1.Bag
                                              if L5_1 == L6_1 then
                                                L5_1 = REGION_OVERSEAS
                                                if L5_1 then
                                                  L6_1 = A0_1
                                                  L5_1 = A0_1._InternalGetEquipmentCategory
                                                  L7_1 = L2_1
                                                  return L5_1(L6_1, L7_1)
                                                else
                                                  L5_1 = "OtherEquipment"
                                                  return L5_1
                                                end
                                            end
                                            elseif A1_1 == 17888808889 then
                                              L5_1 = "None"
                                              return L5_1
                                            else
                                              L5_1 = "None"
                                              return L5_1
                                            end
                                          end
                                        end
                                      end
                                    end
                                  end
                                end
                              end
                            end
                          end
                        end
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end

-- Original source =?, lines 4673-4686.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:_InternalGetEquipmentCategory]
Recovered.LiteDownloadManager_InternalGetEquipmentCategory = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = Facade
  L2_1 = L2_1.TableManager
  L3_1 = L2_1
  L2_1 = L2_1.GetTable
  L4_1 = "EquipmentItemPakPolicy"
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = isinvalid
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "EquipmentPakPolicyDataTable is nil"
    L3_1(L4_1)
    L3_1 = "OtherEquipment"
    return L3_1
  end
  L3_1 = pairs
  L4_1 = L2_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = tonumber
    L9_1 = L7_1.Id
    L8_1 = L8_1(L9_1)
    if L8_1 == A1_1 then
      L9_1 = L7_1.Category
      return L9_1
    end
  end
  L3_1 = "OtherEquipment"
  return L3_1
end

-- Original source =?, lines 4688-4706.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:_InternalGetDownloadCategaryByVehicleItemID]
Recovered.LiteDownloadManager_InternalGetDownloadCategaryByVehicleItemID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = "Vehicles"
  L3_1 = GetVehicleIDByVehicleItemID
  L4_1 = A1_1
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE1_.Facade
  L4_1 = L4_1.TableManager
  L5_1 = L4_1
  L4_1 = L4_1.GetTable
  L6_1 = "Vehicle/VehiclePakPolicy"
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = _UPVALUE1_.isinvalid
  L6_1 = L4_1
  L5_1 = L5_1(L6_1)
  if L5_1 then
    L5_1 = _UPVALUE2_
    L6_1 = "[LitePackageLogic.GetDownloadCategary] Vehicle/VehiclePakPolicy is nil iItemID:"
    L7_1 = A1_1
    L8_1 = ", vehicleID: "
    L9_1 = L3_1
    L5_1(L6_1, L7_1, L8_1, L9_1)
    return L2_1
  end
  L5_1 = _UPVALUE1_.pairs
  L6_1 = L4_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = _UPVALUE1_.tonumber
    L11_1 = L9_1.Id
    L10_1 = L10_1(L11_1)
    if L10_1 == L3_1 then
      L2_1 = L9_1.Category
    end
  end
  L5_1 = _UPVALUE3_
  L6_1 = "[LiteDownloadManager:GetDownloadCategary] EItemType.Vehicle:"
  L7_1 = A1_1
  L8_1 = ", modulename ret:"
  L9_1 = L2_1
  L6_1 = L6_1 .. L7_1 .. L8_1 .. L9_1
  L5_1(L6_1)
  return L2_1
end

-- Original source =?, lines 4733-4737.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:RefreshHDDownloadCollection]
Recovered.LiteDownloadManager_RefreshHDDownloadCollection = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.IsHDDownloadStatus
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.RegisterHDDownloadCollection
    L1_1(L2_1)
  end
end

-- Original source =?, lines 4739-4767.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:RefreshHDDownloadFlag]
Recovered.LiteDownloadManager_RefreshHDDownloadFlag = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L1_1 = {}
  L2_1 = IsBuildRegionCN
  L2_1 = L2_1()
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.IsDownloadedByModuleName
    L4_1 = "OtherBeforeLoginHD"
    L2_1 = L2_1(L3_1, L4_1)
    if not L2_1 then
      L2_1 = table
      L2_1 = L2_1.insert
      L3_1 = L1_1
      L4_1 = "OtherBeforeLoginHD"
      L2_1(L3_1, L4_1)
    end
  else
    L3_1 = A0_1
    L2_1 = A0_1.IsDownloadedByModuleName
    L4_1 = "OtherBeforeLoginHD"
    L2_1 = L2_1(L3_1, L4_1)
    if not L2_1 then
      L2_1 = table
      L2_1 = L2_1.insert
      L3_1 = L1_1
      L4_1 = "OtherBeforeLoginHD"
      L2_1(L3_1, L4_1)
    end
  end
  L2_1 = pairs
  L3_1 = _UPVALUE1_
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L8_1 = A0_1
    L7_1 = A0_1.IsDownloadedByModuleName
    L9_1 = L5_1
    L7_1 = L7_1(L8_1, L9_1)
    if L7_1 then
      L7_1 = pairs
      L8_1 = L6_1
      L7_1, L8_1, L9_1 = L7_1(L8_1)
      for L10_1, L11_1 in L7_1, L8_1, L9_1 do
        L12_1 = _UPVALUE2_[L11_1]
        L14_1 = A0_1
        L13_1 = A0_1.IsDownloadedByModuleName
        L15_1 = L12_1
        L13_1 = L13_1(L14_1, L15_1)
        if not L13_1 then
          L13_1 = table
          L13_1 = L13_1.insert
          L14_1 = L1_1
          L15_1 = L12_1
          L13_1(L14_1, L15_1)
        end
      end
    end
  end
  L2_1 = #L1_1
  if L2_1 <= 0 then
    L4_1 = A0_1
    L3_1 = A0_1.SetHDDownloadFlagStr
    L5_1 = true
    L3_1(L4_1, L5_1)
  end
end

-- Original source =?, lines 4769-4837.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:RegisterHDDownloadCollection]
Recovered.LiteDownloadManager_RegisterHDDownloadCollection = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L1_1 = _ENV
  if L1_1 ~= nil then
    L2_1 = A0_1
    L1_1 = A0_1.IsDownloadingByModuleName
    L3_1 = _ENV
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L2_1 = _UPVALUE1_
      L3_1 = "[LiteDownloadManager] RegisterHDDownloadCollection check but hd is downloading."
      L2_1(L3_1)
      return
    end
  end
  L1_1 = {}
  L2_1 = {}
  _UPVALUE2_ = L2_1
  L2_1 = _UPVALUE3_.IsBuildRegionCN
  L2_1 = L2_1()
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.IsDownloadedByModuleName
    L4_1 = "OtherBeforeLoginHD"
    L2_1 = L2_1(L3_1, L4_1)
    if not L2_1 then
      L2_1 = _UPVALUE3_.table
      L2_1 = L2_1.insert
      L3_1 = L1_1
      L4_1 = "OtherBeforeLoginHD"
      L2_1(L3_1, L4_1)
      L2_1 = _UPVALUE4_
      L3_1 = "[LiteDownloadManager] drmdbg RegisterHDDownloadCollection BeforeLoginHD"
      L2_1(L3_1)
    end
  else
    L3_1 = A0_1
    L2_1 = A0_1.IsDownloadedByModuleName
    L4_1 = "OtherBeforeLoginHD"
    L2_1 = L2_1(L3_1, L4_1)
    if not L2_1 then
      L2_1 = _UPVALUE3_.table
      L2_1 = L2_1.insert
      L3_1 = L1_1
      L4_1 = "OtherBeforeLoginHD"
      L2_1(L3_1, L4_1)
      L2_1 = _UPVALUE4_
      L3_1 = "[LiteDownloadManager] drmdbg RegisterHDDownloadCollection OtherBeforeLoginHD"
      L2_1(L3_1)
    end
  end
  L2_1 = nil
  L3_1 = _UPVALUE5_
  if L3_1 ~= nil then
    L3_1 = _UPVALUE5_.ModuleName
    if L3_1 ~= nil then
      L3_1 = _ENV
      L4_1 = _UPVALUE5_.ModuleName
      if L3_1 ~= L4_1 then
        L2_1 = _UPVALUE5_.ModuleName
        L3_1 = _UPVALUE4_
        L4_1 = "[LiteDownloadManager] drmdbg RegisterHDDownloadCollection add curdownlaodQuest.ModuleName"
        L5_1 = L2_1
        L4_1 = L4_1 .. L5_1
        L3_1(L4_1)
      end
    end
  end
  L3_1 = _UPVALUE3_.pairs
  L4_1 = _UPVALUE6_
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L9_1 = A0_1
    L8_1 = A0_1.IsDownloadedByModuleName
    L10_1 = L6_1
    L8_1 = L8_1(L9_1, L10_1)
    if L8_1 or L2_1 == L6_1 then
      L8_1 = _UPVALUE3_.pairs
      L9_1 = L7_1
      L8_1, L9_1, L10_1 = L8_1(L9_1)
      for L11_1, L12_1 in L8_1, L9_1, L10_1 do
        L13_1 = _UPVALUE7_[L12_1]
        L15_1 = A0_1
        L14_1 = A0_1.IsDownloadedByModuleName
        L16_1 = L13_1
        L14_1 = L14_1(L15_1, L16_1)
        if not L14_1 then
          L14_1 = _UPVALUE3_.table
          L14_1 = L14_1.insert
          L15_1 = L1_1
          L16_1 = L13_1
          L14_1(L15_1, L16_1)
          L14_1 = _UPVALUE4_
          L15_1 = "[LiteDownloadManager] drmdbg RegisterHDDownloadCollection"
          L16_1 = L13_1
          L14_1(L15_1, L16_1)
        end
      end
    end
  end
  L4_1 = A0_1
  L3_1 = A0_1.GetAllChildModuleName
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE3_.pairs
  L5_1 = L3_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    if L8_1 ~= nil then
      L9_1 = _UPVALUE3_.string
      L9_1 = L9_1.find
      L10_1 = L8_1
      L11_1 = _UPVALUE8_
      L9_1 = L9_1(L10_1, L11_1)
      if L9_1 then
        L9_1 = _UPVALUE3_.string
        L9_1 = L9_1.sub
        L10_1 = L8_1
        L11_1 = 0
        L12_1 = _UPVALUE3_.string
        L12_1 = L12_1.len
        L13_1 = L8_1
        L12_1 = L12_1(L13_1)
        L12_1 = L12_1 - 2
        L9_1 = L9_1(L10_1, L11_1, L12_1)
        L11_1 = A0_1
        L10_1 = A0_1.GetModuleStateByModuleName
        L12_1 = L9_1
        L10_1 = L10_1(L11_1, L12_1)
        L11_1 = _UPVALUE1_
        L12_1 = "[LiteDownloadManager] RegisterHDDownloadCollection calc lowModule:"
        L13_1 = L9_1
        L14_1 = ", state:"
        L15_1 = _UPVALUE3_.tostring
        L16_1 = L10_1
        L15_1 = L15_1(L16_1)
        L12_1 = L12_1 .. L13_1 .. L14_1 .. L15_1
        L11_1(L12_1)
        L11_1 = _UPVALUE3_.EPufferDownloadState
        L11_1 = L11_1.Ready
        if L10_1 == L11_1 then
          L11_1 = _UPVALUE3_.table
          L11_1 = L11_1.insert
          L12_1 = L1_1
          L13_1 = L8_1
          L11_1(L12_1, L13_1)
          L11_1 = _UPVALUE1_
          L12_1 = "[LiteDownloadManager] RegisterHDDownloadCollection add module HD:"
          L13_1 = L8_1
          L12_1 = L12_1 .. L13_1
          L11_1(L12_1)
        end
      end
    end
  end
  L4_1 = "HDRuntimeCollection"
  _ENV = L4_1
  _UPVALUE2_ = L1_1
  L4_1 = _UPVALUE3_.LiteDownloadManager
  L5_1 = L4_1
  L4_1 = L4_1.RegisterRuntimeMultiModuleByChildModule
  L6_1 = _ENV
  L7_1 = L1_1
  L8_1 = true
  L4_1(L5_1, L6_1, L7_1, L8_1)
  L4_1 = _ENV
  _UPVALUE9_[L4_1] = 0
  L4_1 = _ENV
  _UPVALUE10_[L4_1] = 0
  L4_1 = _ENV
  _UPVALUE11_[L4_1] = 0
  L4_1 = _ENV
  L5_1 = {}
  _UPVALUE12_[L4_1] = L5_1
  L5_1 = A0_1
  L4_1 = A0_1.CheckModuleAsync
  L6_1 = _ENV
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 4832-4856.
-- First live path: PRIMARY.debug.registry[number:3912]
Recovered.recovered_function__L4832_4856 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = _ENV
  L2_1 = "_OnInputTypeChanged"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Gamepad
  if A0_1 == L1_1 then
    L1_1 = _UPVALUE2_.Module
    L1_1 = L1_1.Guide
    L2_1 = L1_1
    L1_1 = L1_1.IsGuiding
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = _UPVALUE2_.Module
      L1_1 = L1_1.Guide
      L1_1 = L1_1.Field
      L2_1 = L1_1
      L1_1 = L1_1.GetCurGuideId
      L1_1 = L1_1(L2_1)
      if not L1_1 then
        return
      end
      L2_1 = _UPVALUE2_.Module
      L2_1 = L2_1.Guide
      L2_1 = L2_1.Field
      L3_1 = L2_1
      L2_1 = L2_1.GetGuideCfg
      L4_1 = L1_1
      L2_1 = L2_1(L3_1, L4_1)
      if not L2_1 then
        return
      end
      L3_1 = _UPVALUE2_.Module
      L3_1 = L3_1.Guide
      L3_1 = L3_1.Field
      L4_1 = L3_1
      L3_1 = L3_1.GetGuideStageCfg
      L5_1 = L2_1.GuideStageId
      L3_1 = L3_1(L4_1, L5_1)
      L4_1 = _ENV
      L5_1 = "_OnInputTypeChanged, cur guide data:"
      L6_1 = L1_1
      L7_1 = L2_1.GuideStageId
      L8_1 = _UPVALUE2_.table
      L8_1 = L8_1.contains
      L9_1 = L3_1.DisableInputType
      L10_1 = A0_1
      L8_1, L9_1, L10_1 = L8_1(L9_1, L10_1)
      L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
      L4_1 = _UPVALUE2_.table
      L4_1 = L4_1.contains
      L5_1 = L3_1.DisableInputType
      L6_1 = A0_1
      L4_1 = L4_1(L5_1, L6_1)
      if L4_1 then
        L4_1 = _UPVALUE3_.DoForceEndGuideStage
        L5_1 = L2_1.GuideStageId
        L4_1(L5_1)
      end
    end
  end
  L1_1 = _UPVALUE2_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurGuideData
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.OnInputTypeChanged
    L4_1 = A0_1
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 4839-4865.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:RegisterHDDownloadStatusMultiModule]
Recovered.LiteDownloadManager_RegisterHDDownloadStatusMultiModule = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L1_1 = {}
  _ENV = L1_1
  L1_1 = {}
  _UPVALUE1_ = L1_1
  L1_1 = {}
  _UPVALUE2_ = L1_1
  L1_1 = _UPVALUE3_.pairs
  L2_1 = _UPVALUE4_
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = {}
    L7_1 = {}
    L8_1 = _UPVALUE3_.table
    L8_1 = L8_1.insert
    L9_1 = L6_1
    L10_1 = L4_1
    L8_1(L9_1, L10_1)
    L8_1 = _UPVALUE3_.pairs
    L9_1 = L5_1
    L8_1, L9_1, L10_1 = L8_1(L9_1)
    for L11_1, L12_1 in L8_1, L9_1, L10_1 do
      L13_1 = _UPVALUE5_[L12_1]
      L14_1 = _UPVALUE3_.table
      L14_1 = L14_1.insert
      L15_1 = L6_1
      L16_1 = L13_1
      L14_1(L15_1, L16_1)
      L14_1 = _UPVALUE3_.table
      L14_1 = L14_1.insert
      L15_1 = L7_1
      L16_1 = L13_1
      L14_1(L15_1, L16_1)
    end
    L8_1 = "HDRuntime"
    L9_1 = L4_1
    L8_1 = L8_1 .. L9_1
    L9_1 = _UPVALUE3_.LiteDownloadManager
    L10_1 = L9_1
    L9_1 = L9_1.RegisterRuntimeMultiModuleByChildModule
    L11_1 = L8_1
    L12_1 = L6_1
    L13_1 = true
    L9_1(L10_1, L11_1, L12_1, L13_1)
    _ENV[L4_1] = L8_1
    _UPVALUE1_[L8_1] = L4_1
    _UPVALUE2_[L8_1] = L7_1
    _UPVALUE6_[L8_1] = 0
    _UPVALUE7_[L8_1] = 0
    _UPVALUE8_[L8_1] = 0
    L9_1 = {}
    _UPVALUE9_[L8_1] = L9_1
  end
end

-- Original source =?, lines 4867-4871.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckHDCollectionHasbeenUpdate]
Recovered.LiteDownloadManager_CheckHDCollectionHasbeenUpdate = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  if L1_1 == nil then
    L2_1 = A0_1
    L1_1 = A0_1.RegisterHDDownloadCollection
    L1_1(L2_1)
  end
end

-- Original source =?, lines 4873-4880.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:DownloadHDCollection]
Recovered.LiteDownloadManager_DownloadHDCollection = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  if L1_1 == nil then
    L2_1 = A0_1
    L1_1 = A0_1.RegisterHDDownloadCollection
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ConfigManager
  L2_1 = L1_1
  L1_1 = L1_1.SetBoolean
  L3_1 = "AutoBeginDownloadHD"
  L4_1 = true
  L1_1(L2_1, L3_1, L4_1)
  L2_1 = A0_1
  L1_1 = A0_1.DownloadByModuleName
  L3_1 = _ENV
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 4882-4886.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CancelDownloadHDCollection]
Recovered.LiteDownloadManager_CancelDownloadHDCollection = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.IsDownloadingByModuleName
  L3_1 = _ENV
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.CancelByModuleName
    L3_1 = _ENV
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 4888-4891.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:IsHDBeginDownload]
Recovered.LiteDownloadManager_IsHDBeginDownload = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Facade
  L1_1 = L1_1.ConfigManager
  L2_1 = L1_1
  L1_1 = L1_1.GetBoolean
  L3_1 = "HasBeenDownloadHDSHE4"
  L4_1 = false
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  return L1_1
end

-- Original source =?, lines 4893-4898.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetHDRuntimeNameByModuleName]
Recovered.LiteDownloadManager_GetHDRuntimeNameByModuleName = function(A0_1, A1_1)
  local L2_1
  L2_1 = _ENV[A1_1]
  if L2_1 then
    L2_1 = _ENV[A1_1]
    return L2_1
  end
  return A1_1
end

-- Original source =?, lines 4900-4903.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetHDDownloadFlagStr]
Recovered.LiteDownloadManager_SetHDDownloadFlagStr = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = Facade
  L2_1 = L2_1.ConfigManager
  L3_1 = L2_1
  L2_1 = L2_1.SetBoolean
  L4_1 = _UPVALUE1_
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE2_
  L3_1 = "[LiteDownloadManager] drmdbg SetHDDownloadFlagStr set"
  L4_1 = _UPVALUE1_
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 4905-4909.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:IsHDDownloadStatus]
Recovered.LiteDownloadManager_IsHDDownloadStatus = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Facade
  L1_1 = L1_1.ConfigManager
  L2_1 = L1_1
  L1_1 = L1_1.GetBoolean
  L3_1 = _UPVALUE1_
  L4_1 = false
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  return L1_1
end

-- Original source =?, lines 4911-4917.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetCurrDownloadModuleName]
Recovered.LiteDownloadManager_GetCurrDownloadModuleName = function(A0_1)
  local L1_1
  L1_1 = _ENV
  if L1_1 ~= nil then
    L1_1 = ModuleName
    return L1_1
  end
  L1_1 = nil
  return L1_1
end

-- Original source =?, lines 4919-4921.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetHDCollectionModuleName]
Recovered.LiteDownloadManager_GetHDCollectionModuleName = function(A0_1)
  local L1_1
  L1_1 = _ENV
  return L1_1
end

-- Original source =?, lines 4924-4926.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ReportDownloadSelectEvent]
Recovered.LiteDownloadManager_ReportDownloadSelectEvent = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L5_1 = _ENV
  L6_1 = L5_1
  L5_1 = L5_1.ReportDownloadSelectEvent
  L7_1 = A1_1
  L8_1 = A2_1
  L9_1 = A3_1
  L10_1 = A4_1
  L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
end

-- Original source =?, lines 4929-4942.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:InitCombinedCountInfo]
Recovered.LiteDownloadManager_InitCombinedCountInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = {}
  L2_1 = Facade
  L2_1 = L2_1.ConfigManager
  L3_1 = L2_1
  L2_1 = L2_1.GetString
  L4_1 = "CombinePakCountInfo"
  L5_1 = ""
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = _UPVALUE1_
  L4_1 = "[LiteDownloadManager] InitCombinedCountInfo:"
  L5_1 = L2_1
  L4_1 = L4_1 .. L5_1
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1.split
  L5_1 = L2_1
  L6_1 = ","
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  if L3_1 ~= nil then
    L4_1 = #L3_1
    if 0 < L4_1 then
      L4_1 = pairs
      L5_1 = L3_1
      L4_1, L5_1, L6_1 = L4_1(L5_1)
      for L7_1, L8_1 in L4_1, L5_1, L6_1 do
        L9_1 = table
        L9_1 = L9_1.insert
        L10_1 = L1_1
        L11_1 = L8_1
        L9_1(L10_1, L11_1)
      end
    end
  end
  return L1_1
end

-- Original source =?, lines 4944-4963.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetPakCombinedCount]
Recovered.LiteDownloadManager_GetPakCombinedCount = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = IsInEditor
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = Facade
    L2_1 = L2_1.ConfigManager
    L3_1 = L2_1
    L2_1 = L2_1.SetString
    L4_1 = "CombinePakCountInfo"
    L5_1 = ""
    L2_1(L3_1, L4_1, L5_1)
  end
  L2_1 = 0
  L3_1 = A0_1.DictPakCombineCount
  if L3_1 == nil then
    L4_1 = A0_1
    L3_1 = A0_1.InitCombinedCountInfo
    L3_1 = L3_1(L4_1)
    A0_1.DictPakCombineCount = L3_1
  end
  L3_1 = A0_1.DictPakCombineCount
  if L3_1 ~= nil then
    L3_1 = pairs
    L4_1 = A0_1.DictPakCombineCount
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      if A1_1 == L7_1 then
        L2_1 = L2_1 + 1
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 4965-4985.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetPakCombinedCount]
Recovered.LiteDownloadManager_SetPakCombinedCount = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = A0_1.DictPakCombineCount
  if L2_1 == nil then
    L3_1 = A0_1
    L2_1 = A0_1.InitCombinedCountInfo
    L2_1 = L2_1(L3_1)
    A0_1.DictPakCombineCount = L2_1
  end
  L2_1 = A0_1.DictPakCombineCount
  if L2_1 ~= nil then
    L2_1 = table
    L2_1 = L2_1.insert
    L3_1 = A0_1.DictPakCombineCount
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
  end
  L2_1 = ""
  L3_1 = ipairs
  L4_1 = A0_1.DictPakCombineCount
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    if L2_1 == "" then
      L2_1 = L7_1
    else
      L8_1 = L2_1
      L9_1 = ","
      L10_1 = L7_1
      L2_1 = L8_1 .. L9_1 .. L10_1
    end
  end
  L3_1 = _UPVALUE1_
  L4_1 = "[LiteDownloadManager] SetPakCombinedCount:"
  L5_1 = L2_1
  L4_1 = L4_1 .. L5_1
  L3_1(L4_1)
  L3_1 = Facade
  L3_1 = L3_1.ConfigManager
  L4_1 = L3_1
  L3_1 = L3_1.SetString
  L5_1 = "CombinePakCountInfo"
  L6_1 = L2_1 or L6_1
  if not L2_1 then
    L6_1 = ""
  end
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 4987-5034.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckAndSetPakFileStateToNeedDownload]
Recovered.LiteDownloadManager_CheckAndSetPakFileStateToNeedDownload = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
  L1_1 = IsShipping
  L1_1 = L1_1()
  L2_1 = _UPVALUE1_
  L3_1 = L2_1
  L2_1 = L2_1.GetSavedPath
  L4_1 = L1_1
  L5_1 = "Puffer"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = {}
  L5_1 = A0_1
  L4_1 = A0_1.GetAllPakNames
  L4_1 = L4_1(L5_1)
  L6_1 = A0_1
  L5_1 = A0_1.GetNextLoginToSetCombinedPaks
  L5_1 = L5_1(L6_1)
  L6_1 = _UPVALUE2_.pairs
  L7_1 = L4_1
  L6_1, L7_1, L8_1 = L6_1(L7_1)
  for L9_1, L10_1 in L6_1, L7_1, L8_1 do
    L11_1 = _UPVALUE2_.string
    L11_1 = L11_1.find
    L12_1 = L10_1
    L13_1 = "%.pak$"
    L11_1 = L11_1(L12_1, L13_1)
    if L11_1 then
      L12_1 = A0_1
      L11_1 = A0_1.GetPufferFileStateAndSize
      L13_1 = L10_1
      L11_1, L12_1, L13_1 = L11_1(L12_1, L13_1)
      L14_1 = false
      if L5_1 ~= nil then
        L15_1 = #L5_1
        if 0 < L15_1 then
          L15_1 = _UPVALUE2_.pairs
          L16_1 = L5_1
          L15_1, L16_1, L17_1 = L15_1(L16_1)
          for L18_1, L19_1 in L15_1, L16_1, L17_1 do
            if L19_1 == L10_1 then
              L14_1 = true
              break
            end
          end
        end
      end
      if L11_1 == true or L14_1 then
        L15_1 = L2_1
        L16_1 = "/"
        L17_1 = L10_1
        L15_1 = L15_1 .. L16_1 .. L17_1
        L16_1 = _UPVALUE3_.Ext_FileExists
        L17_1 = L15_1
        L16_1 = L16_1(L17_1)
        if L16_1 == false then
          L17_1 = _UPVALUE2_.table
          L17_1 = L17_1.insert
          L18_1 = L3_1
          L19_1 = L15_1
          L17_1(L18_1, L19_1)
          L17_1 = _UPVALUE4_
          L18_1 = "[LiteDownloadManager] CheckAndSetPakFileStateToNeedDownload add pakName:"
          L19_1 = L10_1
          L18_1 = L18_1 .. L19_1
          L17_1(L18_1)
        end
      end
    end
  end
  if L3_1 ~= nil then
    L6_1 = #L3_1
    if 0 < L6_1 then
      L7_1 = A0_1
      L6_1 = A0_1.GetNeedFixPaks
      L6_1 = L6_1(L7_1)
      if L6_1 == nil then
        L7_1 = {}
        L6_1 = L7_1
      end
      L7_1 = _UPVALUE2_.ipairs
      L8_1 = L3_1
      L7_1, L8_1, L9_1 = L7_1(L8_1)
      for L10_1, L11_1 in L7_1, L8_1, L9_1 do
        L12_1 = _UPVALUE2_.table
        L12_1 = L12_1.insert
        L13_1 = L6_1
        L14_1 = L11_1
        L12_1(L13_1, L14_1)
        L12_1 = _UPVALUE4_
        L13_1 = "[LiteDownloadManager] CheckAndSetPakFileStateToNeedDownload add fix pakPath:"
        L14_1 = L11_1
        L13_1 = L13_1 .. L14_1
        L12_1(L13_1)
      end
      L8_1 = A0_1
      L7_1 = A0_1.SetNeedFixPak
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
      L8_1 = A0_1
      L7_1 = A0_1.SetLaunchFixPak
      L7_1(L8_1)
    end
  end
end

-- Original source =?, lines 5036-5041.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:ReportPakMergeEvent]
Recovered.LiteDownloadManager_ReportPakMergeEvent = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1, A7_1)
  local L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
  L9_1 = A0_1
  L8_1 = A0_1.GetNetworkState
  L8_1 = L8_1(L9_1)
  L9_1 = _ENV
  L10_1 = L9_1
  L9_1 = L9_1.GetDeviceFreeSpace
  L9_1 = L9_1(L10_1)
  L10_1 = _UPVALUE1_.string
  L10_1 = L10_1.format
  L11_1 = "%dGB"
  L12_1 = _UPVALUE1_.math
  L12_1 = L12_1.ceil
  L13_1 = _UPVALUE2_
  L13_1 = L9_1 / L13_1
  L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1 = L12_1(L13_1)
  L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1)
  L11_1 = _ENV
  L12_1 = L11_1
  L11_1 = L11_1.ReportPakMergeEvent
  L13_1 = A1_1
  L14_1 = L8_1
  L15_1 = A2_1
  L16_1 = A3_1
  L17_1 = A4_1
  L18_1 = A5_1
  L19_1 = A6_1
  L20_1 = L10_1
  L21_1 = A7_1
  L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1)
end

-- Original source =?, lines 5043-5080.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckAndSetCombinedPaksToPuffer]
Recovered.LiteDownloadManager_CheckAndSetCombinedPaksToPuffer = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
  L2_1 = A0_1
  L1_1 = A0_1.GetNextLoginToSetCombinedPaks
  L1_1 = L1_1(L2_1)
  if L1_1 ~= nil then
    L2_1 = #L1_1
    if 0 < L2_1 then
      L3_1 = A0_1
      L2_1 = A0_1.SetCombinePakNames
      L4_1 = L1_1
      L2_1(L3_1, L4_1)
      L2_1 = 0
      L3_1 = {}
      L4_1 = {}
      L5_1 = {}
      L6_1 = IsShipping
      L6_1 = L6_1()
      L7_1 = _UPVALUE1_
      L8_1 = L7_1
      L7_1 = L7_1.GetSavedPath
      L9_1 = L6_1
      L10_1 = "Puffer"
      L7_1 = L7_1(L8_1, L9_1, L10_1)
      L8_1 = _UPVALUE2_.pairs
      L9_1 = L1_1
      L8_1, L9_1, L10_1 = L8_1(L9_1)
      for L11_1, L12_1 in L8_1, L9_1, L10_1 do
        L13_1 = L7_1
        L14_1 = "/"
        L15_1 = L12_1
        L13_1 = L13_1 .. L14_1 .. L15_1
        L14_1 = _UPVALUE3_.Ext_FileExists
        L15_1 = L13_1
        L14_1 = L14_1(L15_1)
        if L14_1 == true then
          L16_1 = A0_1
          L15_1 = A0_1.GetPakFileCorrectlyMD5ToPuffer
          L17_1 = L12_1
          L15_1 = L15_1(L16_1, L17_1)
          if L15_1 ~= nil then
            L16_1 = _UPVALUE2_.table
            L16_1 = L16_1.insert
            L17_1 = L3_1
            L18_1 = L12_1
            L16_1(L17_1, L18_1)
            L16_1 = _UPVALUE2_.string
            L16_1 = L16_1.upper
            L17_1 = L15_1
            L16_1 = L16_1(L17_1)
            L17_1 = _UPVALUE2_.table
            L17_1 = L17_1.insert
            L18_1 = L4_1
            L19_1 = L16_1
            L17_1(L18_1, L19_1)
            L17_1 = _UPVALUE4_
            L18_1 = L17_1
            L17_1 = L17_1.SetCachFileStatusByFileName
            L19_1 = L12_1
            L20_1 = L16_1
            L17_1(L18_1, L19_1, L20_1)
            L17_1 = _UPVALUE5_
            L18_1 = "LiteDownloadManager:CheckAndSetCombinedPaksToPuffer pakName:"
            L19_1 = L12_1
            L20_1 = " md5:"
            L21_1 = L16_1
            L18_1 = L18_1 .. L19_1 .. L20_1 .. L21_1
            L17_1(L18_1)
          end
        else
          L15_1 = _UPVALUE5_
          L16_1 = "LiteDownloadManager:CheckAndSetCombinedPaksToPuffer but pak be deleted. pakName:"
          L17_1 = L12_1
          L16_1 = L16_1 .. L17_1
          L15_1(L16_1)
        end
      end
      L8_1 = _UPVALUE5_
      L9_1 = "LiteDownloadManager:CheckAndSetCombinedPaksToPuffer needSetPaks:"
      L10_1 = _UPVALUE2_.tostring
      L11_1 = #L3_1
      L10_1 = L10_1(L11_1)
      L9_1 = L9_1 .. L10_1
      L8_1(L9_1)
      L8_1 = _UPVALUE5_
      L9_1 = "LiteDownloadManager:CheckAndSetCombinedPaksToPuffer needSetPaksMd5:"
      L10_1 = _UPVALUE2_.tostring
      L11_1 = #L4_1
      L10_1 = L10_1(L11_1)
      L9_1 = L9_1 .. L10_1
      L8_1(L9_1)
      A0_1.NextLoginToSetCombinedPaksCouldBeDeleted = true
    end
  end
end

-- Original source =?, lines 5082-5107.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckAndDeleteNextLoginSetCombinedPaks]
Recovered.LiteDownloadManager_CheckAndDeleteNextLoginSetCombinedPaks = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = A0_1.NextLoginToSetCombinedPaksCouldBeDeleted
  if L1_1 == true then
    A0_1.NextLoginToSetCombinedPaksCouldBeDeleted = false
    L1_1 = false
    L3_1 = A0_1
    L2_1 = A0_1.GetNextLoginToSetCombinedPaks
    L2_1 = L2_1(L3_1)
    if L2_1 ~= nil then
      L3_1 = #L2_1
      if 0 < L3_1 then
        L1_1 = true
        L3_1 = pairs
        L4_1 = L2_1
        L3_1, L4_1, L5_1 = L3_1(L4_1)
        for L6_1, L7_1 in L3_1, L4_1, L5_1 do
          L9_1 = A0_1
          L8_1 = A0_1.GetPufferFileStateAndSize
          L10_1 = L7_1
          L8_1, L9_1, L10_1 = L8_1(L9_1, L10_1)
          if L8_1 == false then
            L1_1 = false
            L11_1 = _UPVALUE1_
            L12_1 = "[LiteDownloadManager] CheckAndDeleteNextLoginSetCombinedPaks bAllFileSetReady = false, pakName:"
            L13_1 = L7_1
            L12_1 = L12_1 .. L13_1
            L11_1(L12_1)
            break
          end
        end
      end
    end
    if L1_1 then
      L4_1 = A0_1
      L3_1 = A0_1.SetNextLoginToSetCombinedPaks
      L5_1 = true
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE1_
      L4_1 = "[LiteDownloadManager] CheckAndDeleteNextLoginSetCombinedPaks SetNextLoginToSetCombinedPaks nilPaks"
      L3_1(L4_1)
    end
  end
end

-- Original source =?, lines 5109-5225.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetModuleDownloaded]
Recovered.LiteDownloadManager_SetModuleDownloaded = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L4_1 = _ENV
  L5_1 = _UPVALUE1_.string
  L5_1 = L5_1.format
  L6_1 = "[LiteDownloadManager] SetModuleDownloaded moduleName:%s, bDownloaded:%s"
  L7_1 = A1_1
  L8_1 = _UPVALUE1_.tostring
  L9_1 = A2_1
  L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1 = L8_1(L9_1)
  L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
  _UPVALUE2_[A1_1] = 0
  L4_1 = _UPVALUE3_
  if L4_1 ~= nil then
    L4_1 = _UPVALUE3_.ModuleName
    if L4_1 == A1_1 then
      L4_1 = 1
      L5_1 = _UPVALUE1_.bSuccess
      if L5_1 then
        L4_1 = 2
      end
      L6_1 = A0_1
      L5_1 = A0_1.DoReportFinishedDownloadEvent
      L7_1 = A1_1
      L8_1 = L4_1
      L9_1 = A3_1
      L5_1(L6_1, L7_1, L8_1, L9_1)
      L5_1 = nil
      _UPVALUE3_ = L5_1
    end
  end
  if A2_1 then
    L4_1 = true
    _UPVALUE4_ = L4_1
    _UPVALUE5_[A1_1] = true
    L5_1 = A0_1
    L4_1 = A0_1.SetModuleStateByModuleName
    L6_1 = A1_1
    L7_1 = 1
    L4_1(L5_1, L6_1, L7_1)
    L5_1 = A0_1
    L4_1 = A0_1.GetRegisterRuntimeChildModules
    L6_1 = A1_1
    L4_1 = L4_1(L5_1, L6_1)
    if L4_1 ~= nil then
      L5_1 = _UPVALUE1_.ipairs
      L6_1 = L4_1
      L5_1, L6_1, L7_1 = L5_1(L6_1)
      for L8_1, L9_1 in L5_1, L6_1, L7_1 do
        L11_1 = A0_1
        L10_1 = A0_1.GetModuleStateByModuleName
        L12_1 = L9_1
        L10_1 = L10_1(L11_1, L12_1)
        L11_1 = _UPVALUE1_.EPufferDownloadState
        L11_1 = L11_1.Ready
        if L10_1 ~= L11_1 then
          L12_1 = A0_1
          L11_1 = A0_1.SetModuleStateByModuleName
          L13_1 = L9_1
          L14_1 = 1
          L11_1(L12_1, L13_1, L14_1)
          _UPVALUE5_[L9_1] = true
          L11_1 = _UPVALUE6_
          L12_1 = "[LiteDownloadManager] SetModuleDownloaded SetModuleStateByModuleName childModule:"
          L13_1 = L9_1
          L12_1 = L12_1 .. L13_1
          L11_1(L12_1)
        else
          L11_1 = _UPVALUE6_
          L12_1 = "[LiteDownloadManager] SetModuleDownloaded childModuleState already = 1:"
          L13_1 = L9_1
          L12_1 = L12_1 .. L13_1
          L11_1(L12_1)
        end
      end
    else
      L6_1 = A0_1
      L5_1 = A0_1.GetChildModuleNamesByMultiModule
      L7_1 = A1_1
      L5_1 = L5_1(L6_1, L7_1)
      L4_1 = L5_1
      if L4_1 ~= nil then
        L5_1 = _UPVALUE1_.ipairs
        L6_1 = L4_1
        L5_1, L6_1, L7_1 = L5_1(L6_1)
        for L8_1, L9_1 in L5_1, L6_1, L7_1 do
          L11_1 = A0_1
          L10_1 = A0_1.GetModuleStateByModuleName
          L12_1 = L9_1
          L10_1 = L10_1(L11_1, L12_1)
          L11_1 = _UPVALUE1_.EPufferDownloadState
          L11_1 = L11_1.Ready
          if L10_1 ~= L11_1 then
            L12_1 = A0_1
            L11_1 = A0_1.SetModuleStateByModuleName
            L13_1 = L9_1
            L14_1 = 1
            L11_1(L12_1, L13_1, L14_1)
            _UPVALUE5_[L9_1] = true
            L11_1 = _UPVALUE6_
            L12_1 = "[LiteDownloadManager] SetModuleDownloaded GetChildModuleNamesByMultiModule SetModuleStateByModuleName childModule:"
            L13_1 = L9_1
            L12_1 = L12_1 .. L13_1
            L11_1(L12_1)
          end
        end
      end
    end
    L6_1 = A0_1
    L5_1 = A0_1.IsHDDownloadStatus
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L5_1 = _UPVALUE7_
      if A1_1 == L5_1 then
        L6_1 = A0_1
        L5_1 = A0_1.RefreshHDDownloadCollection
        L5_1(L6_1)
      end
      L5_1 = _UPVALUE8_[A1_1]
      if L5_1 ~= nil then
        _UPVALUE5_[L5_1] = true
        L7_1 = A0_1
        L6_1 = A0_1.CheckModuleAsync
        L8_1 = L5_1
        L6_1(L7_1, L8_1)
      end
      L6_1 = _UPVALUE9_[A1_1]
      if L6_1 ~= nil then
        L7_1 = _UPVALUE1_.pairs
        L8_1 = L6_1
        L7_1, L8_1, L9_1 = L7_1(L8_1)
        for L10_1, L11_1 in L7_1, L8_1, L9_1 do
          if L11_1 then
            _UPVALUE5_[L11_1] = true
            L13_1 = A0_1
            L12_1 = A0_1.CheckModuleAsync
            L14_1 = L11_1
            L12_1(L13_1, L14_1)
            L12_1 = _ENV
            L13_1 = "[LiteDownloadManager] drmdbg SetModuleDownloaded check "
            L14_1 = L11_1
            L12_1(L13_1, L14_1)
          end
        end
      end
    else
      L6_1 = A0_1
      L5_1 = A0_1.RefreshHDDownloadCollection
      L5_1(L6_1)
    end
    L5_1 = _UPVALUE7_
    if A1_1 ~= L5_1 then
      L5_1 = _UPVALUE10_
      if A1_1 ~= L5_1 then
        goto lbl_163
      end
    end
    L5_1 = _UPVALUE1_.pairs
    L6_1 = _UPVALUE11_
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      _UPVALUE5_[L9_1] = true
      L11_1 = A0_1
      L10_1 = A0_1.CheckModuleAsync
      L12_1 = L9_1
      L10_1(L11_1, L12_1)
      L10_1 = _ENV
      L11_1 = "[LiteDownloadManager] drmdbg SetModuleDownloaded check "
      L12_1 = L9_1
      L10_1(L11_1, L12_1)
    end
    L6_1 = A0_1
    L5_1 = A0_1.StartCheckModuleInfosAsync
    L5_1(L6_1)
    ::lbl_163::
    L5_1 = _UPVALUE10_
    if A1_1 ~= L5_1 then
      L5_1 = _UPVALUE12_
      if A1_1 ~= L5_1 then
        L5_1 = _UPVALUE13_
        if A1_1 ~= L5_1 then
          goto lbl_211
        end
      end
    end
    L5_1 = _UPVALUE6_
    L6_1 = "[LiteDownloadManager] SetModuleDownloaded MPModule downloaded, check MapCrackedModule"
    L5_1(L6_1)
    L5_1 = _UPVALUE14_
    L6_1 = L5_1
    L5_1 = L5_1.GetModuleStateForceByModuleName
    L7_1 = _UPVALUE15_
    L5_1 = L5_1(L6_1, L7_1)
    if L5_1 == 1 then
      L7_1 = A0_1
      L6_1 = A0_1.SetModuleStateByModuleName
      L8_1 = _UPVALUE15_
      L9_1 = 1
      L6_1(L7_1, L8_1, L9_1)
      L6_1 = _UPVALUE15_
      _UPVALUE5_[L6_1] = true
    end
    L6_1 = _UPVALUE14_
    L7_1 = L6_1
    L6_1 = L6_1.GetModuleStateForceByModuleName
    L8_1 = _UPVALUE16_
    L6_1 = L6_1(L7_1, L8_1)
    if L6_1 == 1 then
      L8_1 = A0_1
      L7_1 = A0_1.SetModuleStateByModuleName
      L9_1 = _UPVALUE16_
      L10_1 = 1
      L7_1(L8_1, L9_1, L10_1)
      L7_1 = _UPVALUE16_
      _UPVALUE5_[L7_1] = true
    end
    L7_1 = _UPVALUE14_
    L8_1 = L7_1
    L7_1 = L7_1.GetModuleStateForceByModuleName
    L9_1 = _UPVALUE17_
    L7_1 = L7_1(L8_1, L9_1)
    if L6_1 == 1 then
      L9_1 = A0_1
      L8_1 = A0_1.SetModuleStateByModuleName
      L10_1 = _UPVALUE17_
      L11_1 = 1
      L8_1(L9_1, L10_1, L11_1)
      L8_1 = _UPVALUE17_
      _UPVALUE5_[L8_1] = true
    end
    ::lbl_211::
    L6_1 = A0_1
    L5_1 = A0_1.CheckModuleNameNeedToMount
    L7_1 = A1_1
    L5_1 = L5_1(L6_1, L7_1)
    if L5_1 then
      L6_1 = A0_1
      L5_1 = A0_1.MountDownloadedPak
      L5_1(L6_1)
    end
  end
  L5_1 = A0_1
  L4_1 = A0_1.CheckModuleNameNotRumtimeSpecial
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 then
    L4_1 = _ENV
    L5_1 = "[LiteDownloadManager] SetModuleDownloaded ResetAllDownloadedQuestIDs"
    L4_1(L5_1)
    L5_1 = A0_1
    L4_1 = A0_1.ResetAllDownloadedQuestIDs
    L4_1(L5_1)
  end
  if A2_1 then
    L4_1 = _UPVALUE7_
    if A1_1 == L4_1 then
      L5_1 = A0_1
      L4_1 = A0_1.SetHDDownloadFlagStr
      L6_1 = true
      L4_1(L5_1, L6_1)
      L4_1 = _UPVALUE1_.Module
      L4_1 = L4_1.LitePackage
      L4_1 = L4_1.Config
      L4_1 = L4_1.evtHDDownloadCollectionFinish
      L5_1 = L4_1
      L4_1 = L4_1.Invoke
      L4_1(L5_1)
      L4_1 = _UPVALUE1_.Module
      L4_1 = L4_1.LitePackage
      L5_1 = L4_1
      L4_1 = L4_1.InitPackageReddot
      L4_1(L5_1)
      L4_1 = _ENV
      L5_1 = "[LiteDownloadManager] SetModuleDownloaded sHDDownloadCollection"
      L6_1 = _UPVALUE7_
      L7_1 = "download success"
      L4_1(L5_1, L6_1, L7_1)
    end
  end
end

-- Original source =?, lines 5227-5246.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckMPModuleMapState]
Recovered.LiteDownloadManager_CheckMPModuleMapState = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = _ENV
  L2_1 = "[LiteDownloadManager] CheckMPCrackedMapState"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_
  L2_1 = L1_1
  L1_1 = L1_1.GetModuleStateForceByModuleName
  L3_1 = _UPVALUE2_
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 == 1 then
    L3_1 = A0_1
    L2_1 = A0_1.SetModuleStateByModuleName
    L4_1 = _UPVALUE2_
    L5_1 = 1
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = _UPVALUE2_
    _UPVALUE3_[L2_1] = true
  end
  L2_1 = _UPVALUE1_
  L3_1 = L2_1
  L2_1 = L2_1.GetModuleStateForceByModuleName
  L4_1 = _UPVALUE4_
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 == 1 then
    L4_1 = A0_1
    L3_1 = A0_1.SetModuleStateByModuleName
    L5_1 = _UPVALUE4_
    L6_1 = 1
    L3_1(L4_1, L5_1, L6_1)
    L3_1 = _UPVALUE4_
    _UPVALUE3_[L3_1] = true
  end
  L3_1 = _UPVALUE1_
  L4_1 = L3_1
  L3_1 = L3_1.GetModuleStateForceByModuleName
  L5_1 = _UPVALUE5_
  L3_1 = L3_1(L4_1, L5_1)
  if L2_1 == 1 then
    L5_1 = A0_1
    L4_1 = A0_1.SetModuleStateByModuleName
    L6_1 = _UPVALUE5_
    L7_1 = 1
    L4_1(L5_1, L6_1, L7_1)
    L4_1 = _UPVALUE5_
    _UPVALUE3_[L4_1] = true
  end
end

-- Original source =?, lines 5248-5256.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetModuleTotalSize]
Recovered.LiteDownloadManager_SetModuleTotalSize = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = table
  L3_1 = L3_1.contains
  L4_1 = _UPVALUE1_
  L5_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 == false then
    L3_1 = nowSize
    _UPVALUE1_[A1_1] = L3_1
  else
    L3_1 = nowSize
    L4_1 = _UPVALUE1_[A1_1]
    if L3_1 > L4_1 then
      L3_1 = nowSize
      _UPVALUE1_[A1_1] = L3_1
    end
  end
end

-- Original source =?, lines 5258-5266.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetModuleNowSize]
Recovered.LiteDownloadManager_SetModuleNowSize = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = table
  L3_1 = L3_1.contains
  L4_1 = _UPVALUE1_
  L5_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 == false then
    _UPVALUE1_[A1_1] = A2_1
  else
    L3_1 = _UPVALUE1_[A1_1]
    if A2_1 > L3_1 then
      _UPVALUE1_[A1_1] = A2_1
    end
  end
end

-- Original source =?, lines 5268-5270.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetPufferFileSize]
Recovered.LiteDownloadManager_GetPufferFileSize = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.GetFileSize
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 5272-5274.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetPufferFileStateAndSize]
Recovered.LiteDownloadManager_GetPufferFileStateAndSize = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.GetFileStateAndSize
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 5276-5302.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetPufferFileStateAndSizeWithCach]
Recovered.LiteDownloadManager_GetPufferFileStateAndSizeWithCach = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = _ENV[A1_1]
  L3_1 = _UPVALUE1_.None
  if L2_1 ~= L3_1 then
    L3_1 = true
    L4_1 = L2_1
    L5_1 = L2_1
    return L3_1, L4_1, L5_1
  else
    L3_1 = _UPVALUE2_[A1_1]
    L4_1 = _UPVALUE3_[A1_1]
    L6_1 = A0_1
    L5_1 = A0_1.IsQuestDownloading
    L5_1 = L5_1(L6_1)
    if not L5_1 then
      L5_1 = _UPVALUE1_.None
      if L3_1 ~= L5_1 then
        L5_1 = _UPVALUE1_.None
        if L4_1 ~= L5_1 then
          goto lbl_37
        end
      end
    end
    L5_1 = _UPVALUE4_
    L6_1 = L5_1
    L5_1 = L5_1.GetFileStateAndSize
    L7_1 = A1_1
    L5_1, L6_1, L7_1 = L5_1(L6_1, L7_1)
    _UPVALUE2_[A1_1] = L6_1
    _UPVALUE3_[A1_1] = L7_1
    if L5_1 then
      _ENV[A1_1] = L7_1
      _UPVALUE2_[A1_1] = L7_1
    end
    L8_1 = L5_1
    L9_1 = L6_1
    L10_1 = L7_1
    do return L8_1, L9_1, L10_1 end
    goto lbl_45
    ::lbl_37::
    L5_1 = L3_1 == L4_1
    L6_1 = L5_1
    L7_1 = L3_1
    L8_1 = L4_1
    return L6_1, L7_1, L8_1
  end
  ::lbl_45::
end

-- Original source =?, lines 5304-5336.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetPufferFileStateAndSizeWithCachAndModuleName]
Recovered.LiteDownloadManager_GetPufferFileStateAndSizeWithCachAndModuleName = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L3_1 = _ENV[A1_1]
  L4_1 = _UPVALUE1_.None
  if L3_1 ~= L4_1 then
    L4_1 = true
    L5_1 = L3_1
    L6_1 = L3_1
    return L4_1, L5_1, L6_1
  else
    L4_1 = _UPVALUE2_[A1_1]
    L5_1 = _UPVALUE3_[A1_1]
    L6_1 = _UPVALUE4_
    if L6_1 ~= nil then
      L6_1 = _UPVALUE4_.ModuleName
      if L6_1 == A2_1 then
        goto lbl_32
      end
    end
    L6_1 = _UPVALUE1_.None
    if L4_1 ~= L6_1 then
      L6_1 = _UPVALUE1_.None
      if L5_1 ~= L6_1 then
        L6_1 = L4_1 == L5_1
        L7_1 = L6_1
        L8_1 = L4_1
        L9_1 = L5_1
        return L7_1, L8_1, L9_1
      end
    end
    ::lbl_32::
    L7_1 = A0_1
    L6_1 = A0_1.IsQuestDownloading
    L6_1 = L6_1(L7_1)
    if not L6_1 then
      L6_1 = _UPVALUE1_.None
      if L4_1 ~= L6_1 then
        L6_1 = _UPVALUE1_.None
        if L5_1 ~= L6_1 then
          goto lbl_57
        end
      end
    end
    L6_1 = _UPVALUE5_
    L7_1 = L6_1
    L6_1 = L6_1.GetFileStateAndSize
    L8_1 = A1_1
    L6_1, L7_1, L8_1 = L6_1(L7_1, L8_1)
    _UPVALUE2_[A1_1] = L7_1
    _UPVALUE3_[A1_1] = L8_1
    if L6_1 then
      _ENV[A1_1] = L8_1
      _UPVALUE2_[A1_1] = L8_1
    end
    L9_1 = L6_1
    L10_1 = L7_1
    L11_1 = L8_1
    do return L9_1, L10_1, L11_1 end
    goto lbl_65
    ::lbl_57::
    L6_1 = L4_1 == L5_1
    L7_1 = L6_1
    L8_1 = L4_1
    L9_1 = L5_1
    return L7_1, L8_1, L9_1
  end
  ::lbl_65::
end

-- Original source =?, lines 5338-5364.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetPufferFileStateAndSizeWithCachDeep]
Recovered.LiteDownloadManager_GetPufferFileStateAndSizeWithCachDeep = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = _ENV[A1_1]
  L3_1 = _UPVALUE1_.None
  if L2_1 ~= L3_1 then
    L3_1 = _UPVALUE2_
    L4_1 = _UPVALUE1_.string
    L4_1 = L4_1.format
    L5_1 = "[LiteDownloadManager] GetPufferFileStateAndSizeWithCachDeep PakName:%s cachTotalSize:%s"
    L6_1 = A1_1
    L7_1 = _UPVALUE1_.tostring
    L8_1 = L2_1
    L7_1, L8_1, L9_1, L10_1, L11_1 = L7_1(L8_1)
    L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
    L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
    L3_1 = true
    L4_1 = L2_1
    L5_1 = L2_1
    return L3_1, L4_1, L5_1
  else
    L3_1 = _UPVALUE3_[A1_1]
    L4_1 = _UPVALUE4_[A1_1]
    L5_1 = _UPVALUE1_.None
    if L3_1 ~= L5_1 then
      L5_1 = _UPVALUE1_.None
      if L4_1 ~= L5_1 then
        L5_1 = L3_1 == L4_1
        L6_1 = _UPVALUE5_
        L7_1 = _UPVALUE1_.string
        L7_1 = L7_1.format
        L8_1 = "[LiteDownloadManager] GetPufferFileStateAndSizeWithCachDeep use cach PakName:%s cachTotalSize:%s"
        L9_1 = A1_1
        L10_1 = _UPVALUE1_.tostring
        L11_1 = L4_1
        L10_1, L11_1 = L10_1(L11_1)
        L7_1, L8_1, L9_1, L10_1, L11_1 = L7_1(L8_1, L9_1, L10_1, L11_1)
        L6_1(L7_1, L8_1, L9_1, L10_1, L11_1)
        L6_1 = L5_1
        L7_1 = L3_1
        L8_1 = L4_1
        return L6_1, L7_1, L8_1
    end
    else
      L5_1 = _UPVALUE6_
      L6_1 = L5_1
      L5_1 = L5_1.GetFileStateAndSize
      L7_1 = A1_1
      L5_1, L6_1, L7_1 = L5_1(L6_1, L7_1)
      _UPVALUE3_[A1_1] = L6_1
      _UPVALUE4_[A1_1] = L7_1
      if L5_1 then
        _ENV[A1_1] = L7_1
        _UPVALUE3_[A1_1] = L7_1
      end
      L8_1 = L5_1
      L9_1 = L6_1
      L10_1 = L7_1
      return L8_1, L9_1, L10_1
    end
  end
end

-- Original source =?, lines 5366-5368.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetHDCollectionNeedDownloadSize]
Recovered.LiteDownloadManager_GetHDCollectionNeedDownloadSize = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L2_1 = A0_1
  L1_1 = A0_1.GetTotalSizeByModuleName
  L3_1 = _ENV
  L1_1 = L1_1(L2_1, L3_1)
  L3_1 = A0_1
  L2_1 = A0_1.GetNowSizeByModuleName
  L4_1 = _ENV
  L2_1 = L2_1(L3_1, L4_1)
  L1_1 = L1_1 - L2_1
  return L1_1
end

-- Original source =?, lines 5370-5375.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetPakNamesByModuleName]
Recovered.LiteDownloadManager_GetPakNamesByModuleName = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  if A2_1 == nil then
    A2_1 = false
  end
  L3_1 = _ENV
  L4_1 = L3_1
  L3_1 = L3_1.GetPakNamesByModuleName
  L5_1 = A1_1
  L6_1 = A2_1
  return L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 5377-5379.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetCombineInfo]
Recovered.LiteDownloadManager_SetCombineInfo = function(A0_1, A1_1)
  A0_1.combinePath = A1_1
end

-- Original source =?, lines 5381-5432.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CalcLastVersionPakInfos]
Recovered.LiteDownloadManager_CalcLastVersionPakInfos = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L1_1 = A0_1.combinePath
  if L1_1 == nil then
    L1_1 = _ENV
    L2_1 = "[LiteDownloadManager] CalcLastVersionPakInfos but self.combinePath is not set"
    L1_1(L2_1)
    return
  end
  A0_1.dictLastVersionBeforeLoginPaks = nil
  A0_1.dictLastVersionNotBeforeLoginPaks = nil
  L1_1 = _UPVALUE1_.IsShipping
  L1_1 = L1_1()
  L2_1 = _UPVALUE2_
  L3_1 = L2_1
  L2_1 = L2_1.GetSavedPath
  L4_1 = L1_1
  L5_1 = "Puffer"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = L2_1
  L4_1 = "/"
  L5_1 = A0_1.combinePath
  L6_1 = "/puffer_file_info.df"
  L3_1 = L3_1 .. L4_1 .. L5_1 .. L6_1
  L4_1 = {}
  A0_1.dictLastVersionPaks = L4_1
  L4_1 = {}
  A0_1.dictLastVersionPaksMD5 = L4_1
  L4_1 = _UPVALUE3_.Ext_FileExists
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L5_1 = _UPVALUE4_.io
    L5_1 = L5_1.lines
    L6_1 = L3_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1 in L5_1, L6_1, L7_1 do
      L10_1 = A0_1
      L9_1 = A0_1.split
      L11_1 = L8_1
      L12_1 = "="
      L9_1 = L9_1(L10_1, L11_1, L12_1)
      L10_1 = #L9_1
      if L10_1 == 2 then
        L10_1 = L9_1[1]
        L11_1 = L10_1
        L10_1 = L10_1.match
        L12_1 = "^%s*(.-)%s*$"
        L10_1 = L10_1(L11_1, L12_1)
        L12_1 = A0_1
        L11_1 = A0_1.split
        L13_1 = L9_1[2]
        L14_1 = ","
        L11_1 = L11_1(L12_1, L13_1, L14_1)
        L12_1 = #L11_1
        if L12_1 == 2 then
          L12_1 = _UPVALUE4_.tonumber
          L13_1 = L11_1[1]
          L14_1 = L13_1
          L13_1 = L13_1.match
          L15_1 = "^%s*(.-)%s*$"
          L13_1, L14_1, L15_1, L16_1 = L13_1(L14_1, L15_1)
          L12_1 = L12_1(L13_1, L14_1, L15_1, L16_1)
          L13_1 = L11_1[2]
          L14_1 = L13_1
          L13_1 = L13_1.match
          L15_1 = "^%s*(.-)%s*$"
          L13_1 = L13_1(L14_1, L15_1)
          _UPVALUE5_[L10_1] = L12_1
          L14_1 = _UPVALUE4_.table
          L14_1 = L14_1.insert
          L15_1 = A0_1.dictLastVersionPaks
          L16_1 = L10_1
          L14_1(L15_1, L16_1)
          L14_1 = A0_1.dictLastVersionPaksMD5
          L14_1[L10_1] = L13_1
        end
      end
    end
  end
  L5_1 = L2_1
  L6_1 = "/"
  L7_1 = A0_1.combinePath
  L8_1 = "/patch/manifest.txt"
  L5_1 = L5_1 .. L6_1 .. L7_1 .. L8_1
  L7_1 = A0_1
  L6_1 = A0_1.readFileToTable
  L8_1 = L5_1
  L6_1, L7_1 = L6_1(L7_1, L8_1)
  A0_1.dickCombineMainfestPaksMD5 = L7_1
  A0_1.dickCombineMainfestPaks = L6_1
  L6_1 = L2_1
  L7_1 = "/"
  L8_1 = A0_1.combinePath
  L9_1 = "/cached/manifest.txt"
  L6_1 = L6_1 .. L7_1 .. L8_1 .. L9_1
  L8_1 = A0_1
  L7_1 = A0_1.readFileToTable
  L9_1 = L6_1
  L7_1, L8_1 = L7_1(L8_1, L9_1)
  A0_1.dickCombineCachedMainfestPaksMD5 = L8_1
  A0_1.dickCombineCachedMainfestPaks = L7_1
  A0_1.hasBeenCalcLastVersionPakInfos = true
end

-- Original source =?, lines 5434-5448.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetLastVersionPakByPakIndex]
Recovered.LiteDownloadManager_GetLastVersionPakByPakIndex = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = A0_1.quickOldPakIndexAndPakName
  if L2_1 == nil then
    L2_1 = {}
    A0_1.quickOldPakIndexAndPakName = L2_1
    L3_1 = A0_1
    L2_1 = A0_1.GetLastVersionAllPaks
    L2_1 = L2_1(L3_1)
    L3_1 = pairs
    L4_1 = L2_1
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = string
      L8_1 = L8_1.find
      L9_1 = L7_1
      L10_1 = "%.pak$"
      L8_1 = L8_1(L9_1, L10_1)
      if L8_1 then
        L9_1 = A0_1
        L8_1 = A0_1.GetToCombinePakIndexByPakName
        L10_1 = L7_1
        L8_1 = L8_1(L9_1, L10_1)
        L9_1 = A0_1.quickOldPakIndexAndPakName
        L9_1[L8_1] = L7_1
      end
    end
  end
  L2_1 = A0_1.quickOldPakIndexAndPakName
  L2_1 = L2_1[A1_1]
  return L2_1
end

-- Original source =?, lines 5450-5466.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetLastVersionAllPaks]
Recovered.LiteDownloadManager_GetLastVersionAllPaks = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = A0_1.hasBeenCalcLastVersionPakInfos
  if L1_1 ~= true then
    L2_1 = A0_1
    L1_1 = A0_1.CalcLastVersionPakInfos
    L1_1(L2_1)
  end
  L1_1 = A0_1.lastVersionAllPaks
  if L1_1 == nil then
    L1_1 = {}
    A0_1.lastVersionAllPaks = L1_1
    L1_1 = A0_1.dictLastVersionPaks
    if L1_1 ~= nil then
      L1_1 = ipairs
      L2_1 = A0_1.dictLastVersionPaks
      L1_1, L2_1, L3_1 = L1_1(L2_1)
      for L4_1, L5_1 in L1_1, L2_1, L3_1 do
        L6_1 = table
        L6_1 = L6_1.insert
        L7_1 = A0_1.lastVersionAllPaks
        L8_1 = L5_1
        L6_1(L7_1, L8_1)
      end
    end
  end
  L1_1 = A0_1.lastVersionAllPaks
  return L1_1
end

-- Original source =?, lines 5468-5481.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetLastVersionPakCorrectlyMD5]
Recovered.LiteDownloadManager_GetLastVersionPakCorrectlyMD5 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = nil
  L3_1 = IsMobile
  L3_1 = L3_1()
  if not L3_1 then
    L3_1 = _WITH_EDITOR
    if not L3_1 then
      goto lbl_19
    end
  end
  L3_1 = A0_1.hasBeenCalcLastVersionPakInfos
  if L3_1 ~= true then
    L4_1 = A0_1
    L3_1 = A0_1.CalcLastVersionPakInfos
    L3_1(L4_1)
  end
  L3_1 = A0_1.dictLastVersionPaksMD5
  if L3_1 ~= nil then
    L3_1 = A0_1.dictLastVersionPaksMD5
    L2_1 = L3_1[A1_1]
  end
  ::lbl_19::
  return L2_1
end

-- Original source =?, lines 5483-5496.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetPathPakCorrectlyMD5]
Recovered.LiteDownloadManager_GetPathPakCorrectlyMD5 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = nil
  L3_1 = IsMobile
  L3_1 = L3_1()
  if not L3_1 then
    L3_1 = _WITH_EDITOR
    if not L3_1 then
      goto lbl_19
    end
  end
  L3_1 = A0_1.hasBeenCalcLastVersionPakInfos
  if L3_1 ~= true then
    L4_1 = A0_1
    L3_1 = A0_1.CalcLastVersionPakInfos
    L3_1(L4_1)
  end
  L3_1 = A0_1.dickCombineMainfestPaksMD5
  if L3_1 ~= nil then
    L3_1 = A0_1.dickCombineMainfestPaksMD5
    L2_1 = L3_1[A1_1]
  end
  ::lbl_19::
  return L2_1
end

-- Original source =?, lines 5498-5511.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetCachedPakCorrectlyMD5]
Recovered.LiteDownloadManager_GetCachedPakCorrectlyMD5 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = nil
  L3_1 = IsMobile
  L3_1 = L3_1()
  if not L3_1 then
    L3_1 = _WITH_EDITOR
    if not L3_1 then
      goto lbl_19
    end
  end
  L3_1 = A0_1.hasBeenCalcLastVersionPakInfos
  if L3_1 ~= true then
    L4_1 = A0_1
    L3_1 = A0_1.CalcLastVersionPakInfos
    L3_1(L4_1)
  end
  L3_1 = A0_1.dickCombineCachedMainfestPaksMD5
  if L3_1 ~= nil then
    L3_1 = A0_1.dickCombineCachedMainfestPaksMD5
    L2_1 = L3_1[A1_1]
  end
  ::lbl_19::
  return L2_1
end

-- Original source =?, lines 5513-5515.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetAllCombineMainfestPaks]
Recovered.LiteDownloadManager_GetAllCombineMainfestPaks = function(A0_1)
  local L1_1
  L1_1 = A0_1.dickCombineMainfestPaks
  return L1_1
end

-- Original source =?, lines 5517-5519.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetAllCombineCachedMainfestPaks]
Recovered.LiteDownloadManager_GetAllCombineCachedMainfestPaks = function(A0_1)
  local L1_1
  L1_1 = A0_1.dickCombineCachedMainfestPaks
  return L1_1
end

-- Original source =?, lines 5521-5531.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:loadJson]
Recovered.LiteDownloadManager_loadJson = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = io
  L2_1 = L2_1.open
  L3_1 = A1_1
  L4_1 = "r"
  L2_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    L3_1 = ""
    return L3_1
  end
  L4_1 = L2_1
  L3_1 = L2_1.read
  L5_1 = "*all"
  L3_1 = L3_1(L4_1, L5_1)
  L5_1 = L2_1
  L4_1 = L2_1.close
  L4_1(L5_1)
  return L3_1
end

-- Original source =?, lines 5534-5560.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:readFileToTable]
Recovered.LiteDownloadManager_readFileToTable = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L2_1 = {}
  L3_1 = {}
  L4_1 = io
  L4_1 = L4_1.open
  L5_1 = A1_1
  L6_1 = "r"
  L4_1 = L4_1(L5_1, L6_1)
  if not L4_1 then
    return L2_1
  end
  L6_1 = L4_1
  L5_1 = L4_1.lines
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1 in L5_1, L6_1, L7_1 do
    if L8_1 ~= nil and L8_1 ~= "" then
      L10_1 = A0_1
      L9_1 = A0_1.strip
      L11_1 = L8_1
      L9_1 = L9_1(L10_1, L11_1)
      L8_1 = L9_1
      L10_1 = A0_1
      L9_1 = A0_1.split
      L11_1 = L8_1
      L12_1 = ","
      L9_1 = L9_1(L10_1, L11_1, L12_1)
      if L9_1 ~= nil then
        L10_1 = #L9_1
        if 2 <= L10_1 then
          L10_1 = L9_1[1]
          L11_1 = L9_1[2]
          L12_1 = string
          L12_1 = L12_1.sub
          L13_1 = L10_1
          L14_1 = -4
          L12_1 = L12_1(L13_1, L14_1)
          if L12_1 == ".pak" then
            L12_1 = table
            L12_1 = L12_1.insert
            L13_1 = L2_1
            L14_1 = L10_1
            L12_1(L13_1, L14_1)
            L3_1[L10_1] = L11_1
          end
        end
      end
    end
  end
  L6_1 = L4_1
  L5_1 = L4_1.close
  L5_1(L6_1)
  L5_1 = L2_1
  L6_1 = L3_1
  return L5_1, L6_1
end

-- Original source =?, lines 5563-5567.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:strip]
Recovered.LiteDownloadManager_strip = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L3_1 = A1_1
  L2_1 = A1_1.gsub
  L4_1 = "^%s+"
  L5_1 = ""
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  A1_1 = L2_1
  L3_1 = A1_1
  L2_1 = A1_1.gsub
  L4_1 = "%s+$"
  L5_1 = ""
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  A1_1 = L2_1
  return A1_1
end

-- Original source =?, lines 5569-5602.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetBGDEnabled]
Recovered.LiteDownloadManager_SetBGDEnabled = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.SetBGDEnabled
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.IsMobile
  L2_1 = L2_1()
  if L2_1 and A1_1 then
    L2_1 = _UPVALUE1_.Module
    L2_1 = L2_1.Permission
    L3_1 = L2_1
    L2_1 = L2_1.IfPermissionGranted
    L4_1 = _UPVALUE2_.Notifications
    L2_1 = L2_1(L3_1, L4_1)
    if L2_1 then
      L2_1 = _UPVALUE3_
      L3_1 = "[LiteDownloadManager] ReqPermisson has Notifications permission"
      L2_1(L3_1)
      L2_1 = _UPVALUE1_.import
      L3_1 = "DFMGamePush"
      L2_1 = L2_1(L3_1)
      L3_1 = L2_1.Get
      L4_1 = _UPVALUE1_.GetGameInstance
      L4_1, L5_1, L6_1 = L4_1()
      L3_1 = L3_1(L4_1, L5_1, L6_1)
      L5_1 = L3_1
      L4_1 = L3_1.RegisterPush
      L6_1 = ""
      L4_1(L5_1, L6_1)
    else
      L2_1 = _UPVALUE1_.Facade
      L2_1 = L2_1.ConfigManager
      L3_1 = L2_1
      L2_1 = L2_1.GetBoolean
      L4_1 = "ReqNotificationPermisson"
      L5_1 = false
      L2_1 = L2_1(L3_1, L4_1, L5_1)
      if not L2_1 then
        L2_1 = _UPVALUE3_
        L3_1 = "[LiteDownloadManager] ReqPermisson no Notifications permission and req"
        L2_1(L3_1)
        L2_1 = _UPVALUE1_.Module
        L2_1 = L2_1.Permission
        L3_1 = L2_1
        L2_1 = L2_1.IsFirstTimeRequest
        L4_1 = _UPVALUE2_.Notifications
        L2_1 = L2_1(L3_1, L4_1)
        if L2_1 then
          L2_1 = _UPVALUE3_
          L3_1 = "[LiteDownloadManager] ReqPermisson IsFirstTimeRequest"
          L2_1(L3_1)
          L2_1 = _UPVALUE1_.Facade
          L2_1 = L2_1.ConfigManager
          L3_1 = L2_1
          L2_1 = L2_1.SetBoolean
          L4_1 = "ReqNotificationPermisson"
          L5_1 = true
          L2_1(L3_1, L4_1, L5_1)
          
          function L2_1(A0_2, A1_2)
            local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
            L2_2 = _UPVALUE0_
            L3_2 = _UPVALUE1_.string
            L3_2 = L3_2.format
            L4_2 = "[LiteDownloadManager] OnPermissionRequest permissionType:"
            L5_2 = _UPVALUE1_.tostring
            L6_2 = A0_2
            L5_2 = L5_2(L6_2)
            L6_2 = ", isGranted:"
            L7_2 = _UPVALUE1_.tostring
            L8_2 = A1_2
            L7_2 = L7_2(L8_2)
            L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
            L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L3_2(L4_2)
            L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
            if A1_2 then
              L2_2 = _UPVALUE2_.Notifications
              if A0_2 == L2_2 then
                L2_2 = _UPVALUE3_
                L3_2 = "[LiteDownloadManager] OnPermissionRequest Notifications isGranted"
                L2_2(L3_2)
                L2_2 = _UPVALUE1_.import
                L3_2 = "DFMGamePush"
                L2_2 = L2_2(L3_2)
                L3_2 = L2_2.Get
                L4_2 = _UPVALUE1_.GetGameInstance
                L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2()
                L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
                L5_2 = L3_2
                L4_2 = L3_2.RegisterPush
                L6_2 = ""
                L4_2(L5_2, L6_2)
              end
            end
          end
          
          L3_1 = _UPVALUE1_.Module
          L3_1 = L3_1.Permission
          L4_1 = L3_1
          L3_1 = L3_1.AsyncRequestPermissions
          L5_1 = _UPVALUE2_.Notifications
          L6_1 = L2_1
          L3_1(L4_1, L5_1, L6_1)
        end
      else
        L2_1 = _UPVALUE3_
        L3_1 = "[LiteDownloadManager] ReqPermisson no Notifications permission"
        L2_1(L3_1)
      end
    end
  end
end

-- Original source =?, lines 5606-5611.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetAllPakFixDeep]
Recovered.LiteDownloadManager_SetAllPakFixDeep = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = IsMobile
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = Facade
    L2_1 = L2_1.ConfigManager
    L3_1 = L2_1
    L2_1 = L2_1.SetBoolean
    L4_1 = _UPVALUE1_
    L5_1 = A1_1
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = _UPVALUE2_
    L3_1 = "[LiteDownloadManager] SetAllPakFixDeep bNeedFix:"
    L4_1 = tostring
    L5_1 = A1_1
    L4_1 = L4_1(L5_1)
    L3_1 = L3_1 .. L4_1
    L2_1(L3_1)
  end
end

-- Original source =?, lines 5613-5621.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetAllPakFixDeep]
Recovered.LiteDownloadManager_GetAllPakFixDeep = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = false
  L2_1 = IsMobile
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = Facade
    L2_1 = L2_1.ConfigManager
    L3_1 = L2_1
    L2_1 = L2_1.GetBoolean
    L4_1 = _UPVALUE1_
    L5_1 = false
    L2_1 = L2_1(L3_1, L4_1, L5_1)
    L1_1 = L2_1
  end
  L2_1 = _UPVALUE2_
  L3_1 = "[LiteDownloadManager] GetAllPakFixDeep ret:"
  L4_1 = tostring
  L5_1 = L1_1
  L4_1 = L4_1(L5_1)
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)
  return L1_1
end

-- Original source =?, lines 5627-5657.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetDeletePaksByModuleNames]
Recovered.LiteDownloadManager_SetDeletePaksByModuleNames = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L2_1 = _ENV
  L3_1 = "[LiteDownloadManager] SetDeletePaksByModuleNames SetDeletePaksByModuleNames. #moduleNames:"
  L4_1 = _UPVALUE1_.tostring
  L5_1 = #A1_1
  L4_1 = L4_1(L5_1)
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)
  if A1_1 ~= nil then
    L2_1 = #A1_1
    if not (L2_1 <= 0) then
      goto lbl_14
    end
  end
  do return end
  ::lbl_14::
  L2_1 = _UPVALUE1_.IsMobile
  L2_1 = L2_1()
  if not L2_1 then
    L2_1 = _UPVALUE1_.IsInEditor
    L2_1 = L2_1()
    if not L2_1 then
      goto lbl_77
    end
  end
  L2_1 = ""
  L3_1 = _UPVALUE1_.ipairs
  L4_1 = A1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1
    L9_1 = _UPVALUE1_.string
    L9_1 = L9_1.find
    L10_1 = L7_1
    L11_1 = "HDRuntime"
    L9_1 = L9_1(L10_1, L11_1)
    if L9_1 then
      L10_1 = _UPVALUE1_.string
      L10_1 = L10_1.sub
      L11_1 = L7_1
      L12_1 = 10
      L13_1 = _UPVALUE1_.string
      L13_1 = L13_1.len
      L14_1 = L7_1
      L13_1, L14_1 = L13_1(L14_1)
      L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1)
      L8_1 = L10_1
    end
    L11_1 = A0_1
    L10_1 = A0_1.GetDownloadConfigByModuleName
    L12_1 = L8_1
    L10_1 = L10_1(L11_1, L12_1)
    if L10_1 ~= nil then
      if L2_1 == "" then
        L2_1 = L8_1
      else
        L11_1 = L2_1
        L12_1 = ","
        L13_1 = L8_1
        L2_1 = L11_1 .. L12_1 .. L13_1
      end
      L11_1 = _UPVALUE2_
      L12_1 = "[LiteDownloadManager] SetDeletePaksByModuleNames wait to delete moduleName:"
      L13_1 = L8_1
      L12_1 = L12_1 .. L13_1
      L11_1(L12_1)
    else
      L11_1 = _UPVALUE2_
      L12_1 = "[LiteDownloadManager] SetDeletePaksByModuleNames cloud't delete moduleName:"
      L13_1 = L8_1
      L12_1 = L12_1 .. L13_1
      L11_1(L12_1)
    end
  end
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ConfigManager
  L4_1 = L3_1
  L3_1 = L3_1.SetString
  L5_1 = _UPVALUE3_
  L6_1 = L2_1
  L3_1(L4_1, L5_1, L6_1)
  ::lbl_77::
end

-- Original source =?, lines 5659-5682.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetAllMediasInBeforelogin]
Recovered.LiteDownloadManager_GetAllMediasInBeforelogin = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L1_1 = {}
  L2_1 = {}
  L3_1 = "BeforeLogin"
  L2_1[1] = L3_1
  L3_1 = pairs
  L4_1 = A0_1.SortedDownloadTable
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.MapOrModeDownload
    if L8_1 == 1 then
      L8_1 = table
      L8_1 = L8_1.insert
      L9_1 = L2_1
      L10_1 = L7_1.ModuleKey
      L8_1(L9_1, L10_1)
    end
  end
  L3_1 = pairs
  L4_1 = L2_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L9_1 = A0_1
    L8_1 = A0_1.GetPakNamesByModuleName
    L10_1 = L7_1
    L11_1 = true
    L8_1 = L8_1(L9_1, L10_1, L11_1)
    if L8_1 ~= nil then
      L9_1 = #L8_1
      if 0 < L9_1 then
        L9_1 = pairs
        L10_1 = L8_1
        L9_1, L10_1, L11_1 = L9_1(L10_1)
        for L12_1, L13_1 in L9_1, L10_1, L11_1 do
          L14_1 = string
          L14_1 = L14_1.find
          L15_1 = L13_1
          L16_1 = "%.bin$"
          L14_1 = L14_1(L15_1, L16_1)
          if L14_1 then
            L14_1 = table
            L14_1 = L14_1.insert
            L15_1 = L1_1
            L16_1 = L13_1
            L14_1(L15_1, L16_1)
            L14_1 = _UPVALUE1_
            L15_1 = "[LiteDownloadManager] GetAllMediasInBeforelogin add media:"
            L16_1 = L13_1
            L15_1 = L15_1 .. L16_1
            L14_1(L15_1)
          end
        end
      end
    end
  end
  return L1_1
end

-- Original source =?, lines 5684-5699.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetHDPakNameByPakID]
Recovered.LiteDownloadManager_GetHDPakNameByPakID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L2_1 = nil
  L4_1 = A0_1
  L3_1 = A0_1.GetAllPakNames
  L3_1 = L3_1(L4_1)
  L4_1 = pairs
  L5_1 = L3_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = string
    L9_1 = L9_1.find
    L10_1 = L8_1
    L11_1 = "%.pak$"
    L9_1 = L9_1(L10_1, L11_1)
    if L9_1 then
      L10_1 = L8_1
      L9_1 = L8_1.match
      L11_1 = "pakchunk(%d+)optional"
      L9_1 = L9_1(L10_1, L11_1)
      if L9_1 ~= nil and L9_1 == A1_1 then
        L10_1 = _UPVALUE1_
        L11_1 = "[LiteDownloadManager] GetHDPakNameByPakID pakIDHD:"
        L12_1 = L9_1
        L11_1 = L11_1 .. L12_1
        L10_1(L11_1)
        L2_1 = L8_1
        break
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 5702-5767.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:StartDeletePaksByModuleNames]
Recovered.LiteDownloadManager_StartDeletePaksByModuleNames = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
  L1_1 = IsMobile
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = IsInEditor
    L1_1 = L1_1()
    if not L1_1 then
      goto lbl_170
    end
  end
  L1_1 = Facade
  L1_1 = L1_1.ConfigManager
  L2_1 = L1_1
  L1_1 = L1_1.GetString
  L3_1 = _UPVALUE1_
  L4_1 = ""
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  if L1_1 ~= "" then
    L3_1 = A0_1
    L2_1 = A0_1.split
    L4_1 = L1_1
    L5_1 = ","
    L2_1 = L2_1(L3_1, L4_1, L5_1)
    L3_1 = Facade
    L3_1 = L3_1.ConfigManager
    L4_1 = L3_1
    L3_1 = L3_1.SetString
    L5_1 = _UPVALUE1_
    L6_1 = ""
    L3_1(L4_1, L5_1, L6_1)
    L4_1 = A0_1
    L3_1 = A0_1.GetNextLoginToSetCombinedPaks
    L3_1 = L3_1(L4_1)
    L5_1 = A0_1
    L4_1 = A0_1.GetAllMediasInBeforelogin
    L4_1 = L4_1(L5_1)
    L5_1 = {}
    L6_1 = ipairs
    L7_1 = L2_1
    L6_1, L7_1, L8_1 = L6_1(L7_1)
    for L9_1, L10_1 in L6_1, L7_1, L8_1 do
      L12_1 = A0_1
      L11_1 = A0_1.GetPakNamesByModuleName
      L13_1 = L10_1
      L14_1 = true
      L11_1 = L11_1(L12_1, L13_1, L14_1)
      if L11_1 ~= nil then
        L12_1 = #L11_1
        if 0 < L12_1 then
          L12_1 = pairs
          L13_1 = L11_1
          L12_1, L13_1, L14_1 = L12_1(L13_1)
          for L15_1, L16_1 in L12_1, L13_1, L14_1 do
            L17_1 = string
            L17_1 = L17_1.find
            L18_1 = L16_1
            L19_1 = "%.pak$"
            L17_1 = L17_1(L18_1, L19_1)
            if L17_1 then
              L17_1 = false
              if L3_1 ~= nil then
                L18_1 = #L3_1
                if 0 < L18_1 then
                  L18_1 = pairs
                  L19_1 = L3_1
                  L18_1, L19_1, L20_1 = L18_1(L19_1)
                  for L21_1, L22_1 in L18_1, L19_1, L20_1 do
                    if L22_1 == L16_1 then
                      L17_1 = true
                      break
                    end
                  end
                end
              end
              if L17_1 == false then
                L19_1 = L16_1
                L18_1 = L16_1.match
                L20_1 = "pakchunk(%d+)"
                L18_1 = L18_1(L19_1, L20_1)
                L19_1 = table
                L19_1 = L19_1.contains
                L20_1 = _UPVALUE2_
                L21_1 = L18_1
                L19_1 = L19_1(L20_1, L21_1)
                if L19_1 then
                  L19_1 = table
                  L19_1 = L19_1.insert
                  L20_1 = L5_1
                  L21_1 = L16_1
                  L19_1(L20_1, L21_1)
                  L19_1 = _UPVALUE3_
                  L20_1 = "[LiteDownloadManager] StartDeletePaksByModuleNames wait to delete pakName:"
                  L21_1 = L16_1
                  L20_1 = L20_1 .. L21_1
                  L19_1(L20_1)
                  L20_1 = A0_1
                  L19_1 = A0_1.GetHDPakNameByPakID
                  L21_1 = L18_1
                  L19_1 = L19_1(L20_1, L21_1)
                  if L19_1 ~= nil then
                    L20_1 = table
                    L20_1 = L20_1.insert
                    L21_1 = L5_1
                    L22_1 = L19_1
                    L20_1(L21_1, L22_1)
                    L20_1 = _UPVALUE3_
                    L21_1 = "[LiteDownloadManager] StartDeletePaksByModuleNames wait to delete hdPakName:"
                    L22_1 = L19_1
                    L21_1 = L21_1 .. L22_1
                    L20_1(L21_1)
                  end
                else
                  L19_1 = _UPVALUE3_
                  L20_1 = "[LiteDownloadManager] StartDeletePaksByModuleNames ignore pakName:"
                  L21_1 = L16_1
                  L20_1 = L20_1 .. L21_1
                  L19_1(L20_1)
                end
              end
            else
              L17_1 = string
              L17_1 = L17_1.find
              L18_1 = L16_1
              L19_1 = "%.bin"
              L17_1 = L17_1(L18_1, L19_1)
              if L17_1 then
                L17_1 = false
                L18_1 = pairs
                L19_1 = L4_1
                L18_1, L19_1, L20_1 = L18_1(L19_1)
                for L21_1, L22_1 in L18_1, L19_1, L20_1 do
                  if L22_1 == L16_1 then
                    L17_1 = true
                  end
                end
                if L17_1 == false then
                  L18_1 = table
                  L18_1 = L18_1.insert
                  L19_1 = L5_1
                  L20_1 = L16_1
                  L18_1(L19_1, L20_1)
                  L18_1 = _UPVALUE3_
                  L19_1 = "[LiteDownloadManager] StartDeletePaksByModuleNames wait to delete media res:"
                  L20_1 = L16_1
                  L19_1 = L19_1 .. L20_1
                  L18_1(L19_1)
                end
              end
            end
          end
        end
      end
    end
    L6_1 = #L5_1
    if 0 < L6_1 then
      L6_1 = ipairs
      L7_1 = L5_1
      L6_1, L7_1, L8_1 = L6_1(L7_1)
      for L9_1, L10_1 in L6_1, L7_1, L8_1 do
        L12_1 = A0_1
        L11_1 = A0_1.DeleteFileByPakName
        L13_1 = L10_1
        L11_1 = L11_1(L12_1, L13_1)
        L12_1 = _UPVALUE3_
        L13_1 = "[LiteDownloadManager] StartDeletePaksByModuleNames delete pakName:"
        L14_1 = L10_1
        L15_1 = ", result:"
        L16_1 = tostring
        L17_1 = L11_1
        L16_1 = L16_1(L17_1)
        L13_1 = L13_1 .. L14_1 .. L15_1 .. L16_1
        L12_1(L13_1)
      end
    end
  end
  ::lbl_170::
end

-- Original source =?, lines 5771-5809.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetHDResourceSize]
Recovered.LiteDownloadManager_GetHDResourceSize = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L1_1 = 0
  L2_1 = IsMobile
  L2_1 = L2_1()
  if not L2_1 then
    L2_1 = IsInEditor
    L2_1 = L2_1()
    if not L2_1 then
      goto lbl_68
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1.GetAllPakNames
  L2_1 = L2_1(L3_1)
  L3_1 = {}
  L4_1 = pairs
  L5_1 = L2_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = string
    L9_1 = L9_1.find
    L10_1 = L8_1
    L11_1 = "%.pak$"
    L9_1 = L9_1(L10_1, L11_1)
    if L9_1 then
      L3_1[L8_1] = true
    end
  end
  L4_1 = _UPVALUE1_.IsShipping
  L4_1 = L4_1()
  L5_1 = _UPVALUE2_
  L6_1 = L5_1
  L5_1 = L5_1.GetSavedPath
  L7_1 = L4_1
  L8_1 = "Puffer"
  L5_1 = L5_1(L6_1, L7_1, L8_1)
  L6_1 = _UPVALUE3_.ScanPakFilesByPath
  L7_1 = L5_1
  L6_1 = L6_1(L7_1)
  L7_1 = pairs
  L8_1 = L6_1
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    if L11_1 then
      L13_1 = L11_1
      L12_1 = L11_1.match
      L14_1 = "[^/\\]+$"
      L12_1 = L12_1(L13_1, L14_1)
      if L12_1 then
        L13_1 = L3_1[L12_1]
        if L13_1 == true then
          L13_1 = false
          L15_1 = L12_1
          L14_1 = L12_1.match
          L16_1 = "pakchunk(%d+).-optional"
          L14_1 = L14_1(L15_1, L16_1)
          if L14_1 ~= nil then
            L13_1 = true
          end
          if L13_1 == true then
            L16_1 = A0_1
            L15_1 = A0_1.GetPufferFileStateAndSize
            L17_1 = L12_1
            L15_1, L16_1, L17_1 = L15_1(L16_1, L17_1)
            if L15_1 == true then
              L1_1 = L1_1 + L16_1
            end
          end
        end
      end
    end
  end
  ::lbl_68::
  L2_1 = _UPVALUE4_
  L3_1 = "[LiteDownloadManager] GetHDResourceSize() retNowSize:"
  L4_1 = tostring
  L5_1 = L1_1
  L4_1 = L4_1(L5_1)
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)
  return L1_1
end

-- Original source =?, lines 5812-5817.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetDeleteHDRes]
Recovered.LiteDownloadManager_SetDeleteHDRes = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = IsMobile
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = Facade
    L2_1 = L2_1.ConfigManager
    L3_1 = L2_1
    L2_1 = L2_1.SetBoolean
    L4_1 = _UPVALUE1_
    L5_1 = A1_1
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = Facade
    L2_1 = L2_1.ConfigManager
    L3_1 = L2_1
    L2_1 = L2_1.SetUserBoolean
    L4_1 = "UserNeedCheckAndDownloadHDSHE4"
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
  end
end

-- Original source =?, lines 5820-5888.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckAndStartDeleteHDRes]
Recovered.LiteDownloadManager_CheckAndStartDeleteHDRes = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
  L1_1 = IsMobile
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = Facade
    L1_1 = L1_1.ConfigManager
    L2_1 = L1_1
    L1_1 = L1_1.GetBoolean
    L3_1 = _UPVALUE1_
    L4_1 = false
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    L2_1 = _UPVALUE2_
    L3_1 = string
    L3_1 = L3_1.format
    L4_1 = "[LiteDownloadManager] CheckAndStartDeleteHDRes bNeedDeletHD:%s"
    L5_1 = tostring
    L6_1 = L1_1
    L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1 = L5_1(L6_1)
    L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1)
    L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1)
    if L1_1 == true then
      L3_1 = A0_1
      L2_1 = A0_1.SetDeleteHDRes
      L4_1 = false
      L2_1(L3_1, L4_1)
      L3_1 = A0_1
      L2_1 = A0_1.SetHDDownloadFlagStr
      L4_1 = false
      L2_1(L3_1, L4_1)
      L2_1 = Facade
      L2_1 = L2_1.ConfigManager
      L3_1 = L2_1
      L2_1 = L2_1.SetBoolean
      L4_1 = "LITE_HAS_BEEN_DELETE_HD"
      L5_1 = true
      L2_1(L3_1, L4_1, L5_1)
      L3_1 = A0_1
      L2_1 = A0_1.GetAllPakNames
      L2_1 = L2_1(L3_1)
      L3_1 = {}
      L4_1 = pairs
      L5_1 = L2_1
      L4_1, L5_1, L6_1 = L4_1(L5_1)
      for L7_1, L8_1 in L4_1, L5_1, L6_1 do
        L9_1 = string
        L9_1 = L9_1.find
        L10_1 = L8_1
        L11_1 = "%.pak$"
        L9_1 = L9_1(L10_1, L11_1)
        if L9_1 then
          L3_1[L8_1] = true
        end
      end
      L4_1 = _UPVALUE3_.IsShipping
      L4_1 = L4_1()
      L5_1 = _UPVALUE4_
      L6_1 = L5_1
      L5_1 = L5_1.GetSavedPath
      L7_1 = L4_1
      L8_1 = "Puffer"
      L5_1 = L5_1(L6_1, L7_1, L8_1)
      L6_1 = _UPVALUE5_.ScanPakFilesByPath
      L7_1 = L5_1
      L6_1 = L6_1(L7_1)
      L8_1 = A0_1
      L7_1 = A0_1.GetNextLoginToSetCombinedPaks
      L7_1 = L7_1(L8_1)
      L8_1 = pairs
      L9_1 = L6_1
      L8_1, L9_1, L10_1 = L8_1(L9_1)
      for L11_1, L12_1 in L8_1, L9_1, L10_1 do
        if L12_1 then
          L14_1 = L12_1
          L13_1 = L12_1.match
          L15_1 = "[^/\\]+$"
          L13_1 = L13_1(L14_1, L15_1)
          if L13_1 then
            L14_1 = L3_1[L13_1]
            if L14_1 == true then
              L14_1 = false
              L16_1 = L13_1
              L15_1 = L13_1.match
              L17_1 = "pakchunk(%d+).-optional"
              L15_1 = L15_1(L16_1, L17_1)
              if L15_1 ~= nil then
                L14_1 = true
                L16_1 = _UPVALUE2_
                L17_1 = string
                L17_1 = L17_1.format
                L18_1 = "[LiteDownloadManager] CheckAndStartDeleteHDRes is HD:"
                L19_1 = L13_1
                L18_1 = L18_1 .. L19_1
                L17_1, L18_1, L19_1, L20_1, L21_1, L22_1 = L17_1(L18_1)
                L16_1(L17_1, L18_1, L19_1, L20_1, L21_1, L22_1)
              else
                L16_1 = string
                L16_1 = L16_1.find
                L17_1 = L13_1
                L18_1 = "pakchunk116"
                L16_1 = L16_1(L17_1, L18_1)
                if L16_1 then
                  L14_1 = true
                  L17_1 = _UPVALUE2_
                  L18_1 = string
                  L18_1 = L18_1.format
                  L19_1 = "[LiteDownloadManager] CheckAndStartDeleteHDRes is HD:"
                  L20_1 = L13_1
                  L19_1 = L19_1 .. L20_1
                  L18_1, L19_1, L20_1, L21_1, L22_1 = L18_1(L19_1)
                  L17_1(L18_1, L19_1, L20_1, L21_1, L22_1)
                else
                  L17_1 = _UPVALUE2_
                  L18_1 = string
                  L18_1 = L18_1.format
                  L19_1 = "[LiteDownloadManager] CheckAndStartDeleteHDRes not HD:"
                  L20_1 = L13_1
                  L19_1 = L19_1 .. L20_1
                  L18_1, L19_1, L20_1, L21_1, L22_1 = L18_1(L19_1)
                  L17_1(L18_1, L19_1, L20_1, L21_1, L22_1)
                end
              end
              L16_1 = false
              if L7_1 ~= nil then
                L17_1 = #L7_1
                if 0 < L17_1 then
                  L17_1 = pairs
                  L18_1 = L7_1
                  L17_1, L18_1, L19_1 = L17_1(L18_1)
                  for L20_1, L21_1 in L17_1, L18_1, L19_1 do
                    if L21_1 == L13_1 then
                      L16_1 = true
                      break
                    end
                  end
                end
              end
              if L16_1 == true then
                L14_1 = false
                L17_1 = _UPVALUE2_
                L18_1 = string
                L18_1 = L18_1.format
                L19_1 = "[LiteDownloadManager] CheckAndStartDeleteHDRes bisInCombined = true. ignoe:"
                L20_1 = L13_1
                L19_1 = L19_1 .. L20_1
                L18_1, L19_1, L20_1, L21_1, L22_1 = L18_1(L19_1)
                L17_1(L18_1, L19_1, L20_1, L21_1, L22_1)
              end
              if L14_1 == true then
                L17_1 = _UPVALUE2_
                L18_1 = string
                L18_1 = L18_1.format
                L19_1 = "[LiteDownloadManager] CheckAndStartDeleteHDRes delete HD shortPakName: %s"
                L20_1 = L13_1
                L18_1, L19_1, L20_1, L21_1, L22_1 = L18_1(L19_1, L20_1)
                L17_1(L18_1, L19_1, L20_1, L21_1, L22_1)
                L18_1 = A0_1
                L17_1 = A0_1.DeleteFileByPakName
                L19_1 = L13_1
                L17_1(L18_1, L19_1)
              end
            end
          end
        end
      end
    end
  end
end

-- Original source =?, lines 5890-5894.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetPufferSavedPath]
Recovered.LiteDownloadManager_GetPufferSavedPath = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = IsShipping
  L1_1 = L1_1()
  L2_1 = _UPVALUE1_
  L3_1 = L2_1
  L2_1 = L2_1.GetSavedPath
  L4_1 = L1_1
  L5_1 = "Puffer"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  return L2_1
end

-- Original source =?, lines 5897-5917.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CombineSingleFile]
Recovered.LiteDownloadManager_CombineSingleFile = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  if A1_1 == nil or A2_1 == nil then
    L3_1 = _ENV
    L4_1 = "[LiteDownloadManager] CombineSingleFile diffPakFullPath == nil or targetPakFullPath == nil"
    L3_1(L4_1)
    L3_1 = false
    return L3_1
  end
  L3_1 = _UPVALUE1_.Ext_FileExists
  L4_1 = A2_1
  L3_1 = L3_1(L4_1)
  if L3_1 == true then
    L4_1 = _ENV
    L5_1 = "[LiteDownloadManager] CombineSingleFile targetExist == true"
    L4_1(L5_1)
    L4_1 = false
    return L4_1
  end
  L4_1 = _UPVALUE2_.os
  L4_1 = L4_1.rename
  L5_1 = A1_1
  L6_1 = A2_1
  L4_1, L5_1 = L4_1(L5_1, L6_1)
  if L4_1 then
    L6_1 = _ENV
    L7_1 = "[LiteDownloadManager] CombineSingleFile success targetPakFullPath:"
    L8_1 = _UPVALUE2_.tostring
    L9_1 = A2_1
    L8_1 = L8_1(L9_1)
    L7_1 = L7_1 .. L8_1
    L6_1(L7_1)
    L6_1 = true
    return L6_1
  else
    L6_1 = _ENV
    L7_1 = "[LiteDownloadManager] CombineSingleFile failed errMsg:"
    L8_1 = _UPVALUE2_.tostring
    L9_1 = L5_1
    L8_1 = L8_1(L9_1)
    L7_1 = L7_1 .. L8_1
    L6_1(L7_1)
    L6_1 = false
    return L6_1
  end
end

-- Original source =?, lines 5919-5932.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckAndInitCachedSuccessPak]
Recovered.LiteDownloadManager_CheckAndInitCachedSuccessPak = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = A0_1.CachedSuccessPaks
  if L1_1 == nil then
    A0_1.CachedSuccessPaks = true
    L1_1 = {}
    A0_1.dictCachedSuccessPaks = L1_1
    L1_1 = GetAppVersion
    L1_1 = L1_1()
    L2_1 = _UPVALUE1_.string
    L2_1 = L2_1.format
    L3_1 = "CachedSuccessPaks_%s"
    L4_1 = L1_1
    L2_1 = L2_1(L3_1, L4_1)
    L3_1 = _UPVALUE1_.Facade
    L3_1 = L3_1.ConfigManager
    L4_1 = L3_1
    L3_1 = L3_1.GetString
    L5_1 = L2_1
    L6_1 = ""
    L3_1 = L3_1(L4_1, L5_1, L6_1)
    L4_1 = _UPVALUE2_
    L5_1 = "[LiteDownloadManager] CheckAndInitCachedSuccessPak:"
    L6_1 = L3_1
    L5_1 = L5_1 .. L6_1
    L4_1(L5_1)
    L4_1 = ","
    L5_1 = _UPVALUE1_.string
    L5_1 = L5_1.gmatch
    L6_1 = L3_1
    L7_1 = "([^"
    L8_1 = L4_1
    L9_1 = "]+)"
    L7_1 = L7_1 .. L8_1 .. L9_1
    L5_1, L6_1, L7_1 = L5_1(L6_1, L7_1)
    for L8_1 in L5_1, L6_1, L7_1 do
      L9_1 = _UPVALUE1_.table
      L9_1 = L9_1.insert
      L10_1 = A0_1.dictCachedSuccessPaks
      L12_1 = L8_1
      L11_1 = L8_1.match
      L13_1 = "^%s*(.-)%s*$"
      L11_1, L12_1, L13_1 = L11_1(L12_1, L13_1)
      L9_1(L10_1, L11_1, L12_1, L13_1)
    end
  end
end

-- Original source =?, lines 5934-5946.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetCachedSuccessPak]
Recovered.LiteDownloadManager_GetCachedSuccessPak = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L3_1 = A0_1
  L2_1 = A0_1.CheckAndInitCachedSuccessPak
  L2_1(L3_1)
  L2_1 = false
  L3_1 = ipairs
  L4_1 = A0_1.dictCachedSuccessPaks
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    if L7_1 == A1_1 then
      L2_1 = true
      break
    end
  end
  return L2_1
end

-- Original source =?, lines 5948-5968.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:AddCachedSuccessPak]
Recovered.LiteDownloadManager_AddCachedSuccessPak = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = A0_1
  L2_1 = A0_1.CheckAndInitCachedSuccessPak
  L2_1(L3_1)
  L2_1 = false
  L3_1 = ipairs
  L4_1 = A0_1.dictCachedSuccessPaks
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    if L7_1 == A1_1 then
      L2_1 = true
      break
    end
  end
  if L2_1 == false then
    L3_1 = _UPVALUE1_.GetAppVersion
    L3_1 = L3_1()
    L4_1 = string
    L4_1 = L4_1.format
    L5_1 = "CachedSuccessPaks_%s"
    L6_1 = L3_1
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = table
    L5_1 = L5_1.insert
    L6_1 = A0_1.dictCachedSuccessPaks
    L7_1 = A1_1
    L5_1(L6_1, L7_1)
    L5_1 = _UPVALUE2_
    L6_1 = L5_1
    L5_1 = L5_1.GetStringByLuaArrary
    L7_1 = A0_1.dictCachedSuccessPaks
    L5_1 = L5_1(L6_1, L7_1)
    L6_1 = _UPVALUE3_
    L7_1 = "[LiteDownloadManager] AddMD5Reported:"
    L8_1 = L5_1
    L7_1 = L7_1 .. L8_1
    L6_1(L7_1)
    L6_1 = Facade
    L6_1 = L6_1.ConfigManager
    L7_1 = L6_1
    L6_1 = L6_1.SetString
    L8_1 = L4_1
    L9_1 = L5_1 or L9_1
    if not L5_1 then
      L9_1 = ""
    end
    L6_1(L7_1, L8_1, L9_1)
  end
end

-- Original source =?, lines 5984-5986.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetCombinePath]
Recovered.LiteDownloadManager_GetCombinePath = function(A0_1)
  local L1_1
  L1_1 = A0_1.combinePath
  return L1_1
end

-- Original source =?, lines 5988-5991.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetCombinePatchPath]
Recovered.LiteDownloadManager_GetCombinePatchPath = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = string
  L1_1 = L1_1.format
  L2_1 = "%s/patch"
  L3_1 = A0_1.combinePath
  L1_1 = L1_1(L2_1, L3_1)
  return L1_1
end

-- Original source =?, lines 5993-5996.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetCombineCachedPath]
Recovered.LiteDownloadManager_GetCombineCachedPath = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = string
  L1_1 = L1_1.format
  L2_1 = "%s/cached"
  L3_1 = A0_1.combinePath
  L1_1 = L1_1(L2_1, L3_1)
  return L1_1
end

-- Original source =?, lines 5998-6002.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetCombinePatchFullPath]
Recovered.LiteDownloadManager_GetCombinePatchFullPath = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L2_1 = A0_1
  L1_1 = A0_1.GetPufferSavedPath
  L1_1 = L1_1(L2_1)
  L2_1 = string
  L2_1 = L2_1.format
  L3_1 = "%s/%s/patch"
  L4_1 = L1_1
  L5_1 = A0_1.combinePath
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  return L2_1
end

-- Original source =?, lines 6004-6008.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetCombineCachedFullPath]
Recovered.LiteDownloadManager_GetCombineCachedFullPath = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L2_1 = A0_1
  L1_1 = A0_1.GetPufferSavedPath
  L1_1 = L1_1(L2_1)
  L2_1 = string
  L2_1 = L2_1.format
  L3_1 = "%s/%s/cached"
  L4_1 = L1_1
  L5_1 = A0_1.combinePath
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  return L2_1
end

-- Original source =?, lines 6010-6013.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetCombinePatchMainfestFileName]
Recovered.LiteDownloadManager_GetCombinePatchMainfestFileName = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = string
  L1_1 = L1_1.format
  L2_1 = "%s/patch/manifest.txt"
  L3_1 = A0_1.combinePath
  L1_1 = L1_1(L2_1, L3_1)
  return L1_1
end

-- Original source =?, lines 6015-6018.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetCombineCachedMainfestFileName]
Recovered.LiteDownloadManager_GetCombineCachedMainfestFileName = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = string
  L1_1 = L1_1.format
  L2_1 = "%s/cached/manifest.txt"
  L3_1 = A0_1.combinePath
  L1_1 = L1_1(L2_1, L3_1)
  return L1_1
end

-- Original source =?, lines 6020-6023.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetCombineLocalVersionFileName]
Recovered.LiteDownloadManager_GetCombineLocalVersionFileName = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = string
  L1_1 = L1_1.format
  L2_1 = "%s/puffer_file_info.df"
  L3_1 = A0_1.combinePath
  L1_1 = L1_1(L2_1, L3_1)
  return L1_1
end

-- Original source =?, lines 6025-6028.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetCombineCachFileName]
Recovered.LiteDownloadManager_GetCombineCachFileName = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = string
  L1_1 = L1_1.format
  L2_1 = "%s/cached/cached.dat"
  L3_1 = A0_1.combinePath
  L1_1 = L1_1(L2_1, L3_1)
  return L1_1
end

-- Original source =?, lines 6030-6058.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckPakNameIsInCombined]
Recovered.LiteDownloadManager_CheckPakNameIsInCombined = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1.CheckPakNameIsInCombinedNew
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = A0_1.nowCombineOldPak
  if L3_1 == A1_1 then
    L2_1 = true
  end
  return L2_1
end

-- Original source =?, lines 6061-6100.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckAndSetCombineInfoToQueue]
Recovered.LiteDownloadManager_CheckAndSetCombineInfoToQueue = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  if A1_1 ~= nil then
    L2_1 = #A1_1
    if not (L2_1 < 8) then
      goto lbl_7
    end
  end
  do return end
  ::lbl_7::
  L2_1 = A0_1.CombinePakWithPatchPakPathAsyncQueue
  if L2_1 == nil then
    L2_1 = {}
    A0_1.CombinePakWithPatchPakPathAsyncQueue = L2_1
  end
  L2_1 = IsMobile
  L2_1 = L2_1()
  if not L2_1 then
    L2_1 = IsInEditor
    L2_1 = L2_1()
    if not L2_1 then
      goto lbl_66
    end
  end
  L2_1 = A1_1[8]
  L3_1 = _UPVALUE1_
  L4_1 = "[LiteDownloadManager] CheckAndSetCombineInfoToQueue: "
  L5_1 = L2_1
  L4_1 = L4_1 .. L5_1
  L3_1(L4_1)
  L3_1 = false
  L5_1 = A0_1
  L4_1 = A0_1.CheckPakNameIsInCombined
  L6_1 = L2_1
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 == true then
    L3_1 = true
    L5_1 = _UPVALUE2_
    L6_1 = "[LiteDownloadManager] CheckAndSetCombineInfoToQueue CheckPakNameIsInCombined bHasBeenPakCombined = true."
    L5_1(L6_1)
  end
  L5_1 = A0_1.nowCombineOutPak
  if L2_1 == L5_1 then
    L3_1 = true
    L5_1 = _UPVALUE1_
    L6_1 = "[LiteDownloadManager] CheckAndSetCombineInfoToQueue outPakName == self.nowCombineOutPak: "
    L5_1(L6_1)
  else
    L5_1 = ipairs
    L6_1 = A0_1.CombinePakWithPatchPakPathAsyncQueue
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = _UPVALUE1_
      L11_1 = "[LiteDownloadManager] CheckAndSetCombineInfoToQueue infos[8]: "
      L12_1 = L9_1[8]
      L11_1 = L11_1 .. L12_1
      L10_1(L11_1)
      L10_1 = L9_1[8]
      if L2_1 == L10_1 then
        L3_1 = true
      end
    end
  end
  if L3_1 == false then
    L5_1 = table
    L5_1 = L5_1.insert
    L6_1 = A0_1.CombinePakWithPatchPakPathAsyncQueue
    L7_1 = A1_1
    L5_1(L6_1, L7_1)
  end
  ::lbl_66::
  L3_1 = A0_1
  L2_1 = A0_1.CheckCombinePakWithPatchPakQuest
  L2_1(L3_1)
end

-- Original source =?, lines 6102-6151.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckCombinePakWithPatchPakQuest]
Recovered.LiteDownloadManager_CheckCombinePakWithPatchPakQuest = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L1_1 = _ENV
  L2_1 = "[LiteDownloadManager] CheckCombinePakWithPatchPakQuest."
  L1_1(L2_1)
  L1_1 = A0_1.nowCombineOutPak
  if L1_1 == nil then
    L1_1 = A0_1.CombinePakWithPatchPakPathAsyncQueue
    L1_1 = #L1_1
    if 0 < L1_1 then
      L1_1 = A0_1.CombinePakWithPatchPakPathAsyncQueue
      L1_1 = L1_1[1]
      if L1_1 ~= nil then
        L2_1 = #L1_1
        if 6 <= L2_1 then
          L2_1 = _UPVALUE1_.table
          L2_1 = L2_1.remove
          L3_1 = A0_1.CombinePakWithPatchPakPathAsyncQueue
          L4_1 = 1
          L2_1(L3_1, L4_1)
          L2_1 = L1_1[5]
          A0_1.nowCombineOldPak = L2_1
          L2_1 = L1_1[6]
          A0_1.nowCombinePatchPak = L2_1
          L2_1 = L1_1[7]
          A0_1.nowCombineCachedPak = L2_1
          L2_1 = L1_1[8]
          A0_1.nowCombineOutPak = L2_1
          L3_1 = A0_1
          L2_1 = A0_1.GetLastVersionPakCorrectlyMD5
          L4_1 = L1_1[5]
          L2_1 = L2_1(L3_1, L4_1)
          L4_1 = A0_1
          L3_1 = A0_1.GetPathPakCorrectlyMD5
          L5_1 = L1_1[6]
          L3_1 = L3_1(L4_1, L5_1)
          L5_1 = A0_1
          L4_1 = A0_1.GetCachedPakCorrectlyMD5
          L6_1 = L1_1[7]
          L4_1 = L4_1(L5_1, L6_1)
          L6_1 = A0_1
          L5_1 = A0_1.GetPakFileCorrectlyMD5
          L7_1 = L1_1[8]
          L5_1 = L5_1(L6_1, L7_1)
          L6_1 = false
          if L2_1 == nil or L3_1 == nil or L4_1 == nil or L5_1 == nil then
            L6_1 = true
            if L2_1 == nil then
              L2_1 = ""
            end
            if L3_1 == nil then
              L3_1 = ""
            end
            if L4_1 == nil then
              L4_1 = ""
            end
            if L5_1 == nil then
              L5_1 = ""
            end
          end
          L8_1 = A0_1
          L7_1 = A0_1.SetPakCombinedCount
          L9_1 = L1_1[5]
          L7_1(L8_1, L9_1)
          L8_1 = A0_1
          L7_1 = A0_1.MergePaksAsyncChecked2
          L9_1 = L1_1[1]
          L10_1 = L2_1
          L11_1 = L1_1[2]
          L12_1 = L3_1
          L13_1 = L1_1[3]
          L14_1 = L4_1
          L15_1 = L1_1[4]
          L16_1 = L5_1
          L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
          L8_1 = _UPVALUE1_.string
          L8_1 = L8_1.format
          L9_1 = "%s,%s,%s,%s,%s,%s,%s,%s"
          L10_1 = L1_1[1]
          L11_1 = L2_1
          L12_1 = L1_1[2]
          L13_1 = L3_1
          L14_1 = L1_1[3]
          L15_1 = L4_1
          L16_1 = L1_1[4]
          L17_1 = L5_1
          L8_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
          L9_1 = _UPVALUE2_
          L10_1 = "[LiteDownloadManager] CheckCombinePakWithPatchPakQuest info:"
          L11_1 = L8_1
          L10_1 = L10_1 .. L11_1
          L9_1(L10_1)
          if L7_1 ~= nil then
            L9_1 = _UPVALUE2_
            L10_1 = "[LiteDownloadManager] CheckCombinePakWithPatchPakQuest: nowCombineOutPak: "
            L11_1 = A0_1.nowCombineOutPak
            L10_1 = L10_1 .. L11_1
            L9_1(L10_1)
            L9_1 = _UPVALUE1_.os
            L9_1 = L9_1.time
            L9_1 = L9_1()
            A0_1.nowMergeBeginTime = L9_1
            L9_1 = L7_1.OnMergeComplete2
            L10_1 = L9_1
            L9_1 = L9_1.Add
            L11_1 = A0_1.OnCombineResult
            L12_1 = A0_1
            L9_1(L10_1, L11_1, L12_1)
          end
        end
      end
    end
  end
end

-- Original source =?, lines 6153-6236.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:OnCombineResult]
Recovered.LiteDownloadManager_OnCombineResult = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1)
  local L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
  L7_1 = string
  L7_1 = L7_1.format
  L8_1 = "[LiteDownloadManager] OnCombineResult OnCombineResult:ErrCode:%s, OutputPakFile:%s, OutputPakFileMD5:%s"
  L9_1 = tostring
  L10_1 = A1_1
  L9_1 = L9_1(L10_1)
  L10_1 = A5_1
  L11_1 = A6_1
  L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1)
  L8_1 = _UPVALUE1_
  L9_1 = L7_1
  L8_1(L9_1)
  L8_1 = string
  L8_1 = L8_1.match
  L9_1 = A2_1
  L10_1 = "([^/]+)$"
  L8_1 = L8_1(L9_1, L10_1)
  L10_1 = A0_1
  L9_1 = A0_1.DeleteFileByPakName
  L11_1 = L8_1
  L9_1(L10_1, L11_1)
  if A3_1 ~= nil then
    L9_1 = string
    L9_1 = L9_1.match
    L10_1 = A3_1
    L11_1 = "([^/]+)$"
    L9_1 = L9_1(L10_1, L11_1)
    if L9_1 ~= nil then
      L10_1 = A0_1.combinePath
      L11_1 = "/patch/"
      L12_1 = L9_1
      L10_1 = L10_1 .. L11_1 .. L12_1
      L12_1 = A0_1
      L11_1 = A0_1.DeleteFileByPakName
      L13_1 = L10_1
      L11_1(L12_1, L13_1)
    end
    L10_1 = _UPVALUE1_
    L11_1 = "allardwang:-->PatchPakFile: "
    L12_1 = A3_1
    L11_1 = L11_1 .. L12_1
    L10_1(L11_1)
  end
  if A4_1 ~= nil then
    L9_1 = string
    L9_1 = L9_1.match
    L10_1 = A4_1
    L11_1 = "([^/]+)$"
    L9_1 = L9_1(L10_1, L11_1)
    if L9_1 ~= nil then
      L10_1 = A0_1.combinePath
      L11_1 = "/cached/"
      L12_1 = L9_1
      L10_1 = L10_1 .. L11_1 .. L12_1
      L12_1 = A0_1
      L11_1 = A0_1.DeleteFileByPakName
      L13_1 = L10_1
      L11_1(L12_1, L13_1)
    end
    L10_1 = _UPVALUE1_
    L11_1 = "allardwang:-->CachedPakFile: "
    L12_1 = A4_1
    L11_1 = L11_1 .. L12_1
    L10_1(L11_1)
  end
  L9_1 = true
  if A1_1 == 0 then
    L11_1 = A0_1
    L10_1 = A0_1.GetPakFileCorrectlyMD5
    L12_1 = A0_1.nowCombineOutPak
    L10_1 = L10_1(L11_1, L12_1)
    L11_1 = string
    L11_1 = L11_1.format
    L12_1 = "[LiteDownloadManager] OnCombineResult correctlyMD5:%s, OutputPakFileMD5:%s"
    L13_1 = L10_1
    L14_1 = A6_1
    L11_1 = L11_1(L12_1, L13_1, L14_1)
    L12_1 = _UPVALUE2_
    L13_1 = L11_1
    L12_1(L13_1)
    if L10_1 == A6_1 then
      L9_1 = false
      L13_1 = A0_1
      L12_1 = A0_1.AddPakToCombined
      L14_1 = A0_1.nowCombineOutPak
      L12_1(L13_1, L14_1)
      L13_1 = A0_1
      L12_1 = A0_1.FlushPakCombined
      L12_1(L13_1)
      L13_1 = A0_1
      L12_1 = A0_1.SetPakCheckMD5Result
      L14_1 = A0_1.nowCombineOutPak
      L12_1(L13_1, L14_1)
    else
    end
  end
  L10_1 = ""
  L11_1 = ""
  L12_1 = os
  L12_1 = L12_1.time
  L12_1 = L12_1()
  L13_1 = A0_1.nowMergeBeginTime
  if L13_1 ~= nil then
    L13_1 = tostring
    L14_1 = A0_1.nowMergeBeginTime
    L13_1 = L13_1(L14_1)
    L10_1 = L13_1
  end
  if L12_1 ~= nil then
    L13_1 = tostring
    L14_1 = L12_1
    L13_1 = L13_1(L14_1)
    L11_1 = L13_1
  end
  L14_1 = A0_1
  L13_1 = A0_1.ReportPakMergeEvent
  L15_1 = 1
  L16_1 = A1_1
  L17_1 = A0_1.nowCombineOutPak
  L18_1 = A6_1
  L19_1 = L10_1
  L20_1 = L11_1
  L21_1 = ""
  L13_1(L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1)
  L13_1 = A0_1.nowCombineOutPak
  A0_1.nowCombineOutPak = nil
  L14_1 = A0_1.CombinePakWithPatchPakPathAsyncQueue
  L14_1 = #L14_1
  if 0 < L14_1 then
    L15_1 = A0_1
    L14_1 = A0_1.CheckCombinePakWithPatchPakQuest
    L14_1(L15_1)
  end
  L14_1 = Module
  L14_1 = L14_1.LitePackage
  L14_1 = L14_1.Config
  L14_1 = L14_1.evtOnPakCombineResult
  L15_1 = L14_1
  L14_1 = L14_1.Invoke
  L16_1 = A1_1
  L17_1 = L13_1
  L14_1(L15_1, L16_1, L17_1)
end

-- Original source =?, lines 6238-6249.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckAndSetCombinePakNames]
Recovered.LiteDownloadManager_CheckAndSetCombinePakNames = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = A0_1.combinedPakNames
  if L1_1 ~= nil then
    L1_1 = A0_1.combinedPakNames
    L1_1 = #L1_1
    if 0 < L1_1 then
      L1_1 = _ENV
      L2_1 = "[LiteDownloadManager] CheckAndSetCombinePakNames SetCombinePakNames num:"
      L3_1 = _UPVALUE1_.tostring
      L4_1 = A0_1.combinedPakNames
      L4_1 = #L4_1
      L3_1 = L3_1(L4_1)
      L2_1 = L2_1 .. L3_1
      L1_1(L2_1)
      L2_1 = A0_1
      L1_1 = A0_1.SetCombinePakNames
      L3_1 = A0_1.combinedPakNames
      L1_1(L2_1, L3_1)
      L2_1 = A0_1
      L1_1 = A0_1.SetNextLoginToSetCombinedPaks
      L3_1 = A0_1.combinedPakNames
      L1_1(L2_1, L3_1)
  end
  else
    L1_1 = _ENV
    L2_1 = "[LiteDownloadManager] CheckAndSetCombinePakNames SetCombinePakNames failed. num:"
    L3_1 = _UPVALUE1_.tostring
    L4_1 = A0_1.combinedPakNames
    L4_1 = #L4_1
    L3_1 = L3_1(L4_1)
    L2_1 = L2_1 .. L3_1
    L1_1(L2_1)
  end
end

-- Original source =?, lines 6251-6274.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:SetPakCheckMD5Result]
Recovered.LiteDownloadManager_SetPakCheckMD5Result = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L3_1 = A0_1
  L2_1 = A0_1.CheckAndInitPakCheckMD5Result
  L2_1(L3_1)
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.AddPakMD5Checked
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.GetPakMD5CheckedString
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_
  L4_1 = "[LiteDownloadManager] SetPakCheckMD5Result:"
  L5_1 = L2_1
  L4_1 = L4_1 .. L5_1
  L3_1(L4_1)
  L3_1 = _UPVALUE2_.Facade
  L3_1 = L3_1.ConfigManager
  L4_1 = L3_1
  L3_1 = L3_1.SetString
  L5_1 = _UPVALUE3_
  L6_1 = L2_1 or L6_1
  if not L2_1 then
    L6_1 = ""
  end
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 6276-6281.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:AddPakCheckMD5Temp]
Recovered.LiteDownloadManager_AddPakCheckMD5Temp = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1.CheckAndInitPakCheckMD5Result
  L2_1(L3_1)
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.AddPakMD5Checked
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_
  L3_1 = "[LiteDownloadManager] AddPakCheckMD5Temp newPakName:"
  L4_1 = A1_1
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)
end

-- Original source =?, lines 6283-6288.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:FlushCheckMD5TempToIni]
Recovered.LiteDownloadManager_FlushCheckMD5TempToIni = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetPakMD5CheckedString
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_
  L3_1 = "[LiteDownloadManager] SetPakCheckMD5Result:"
  L4_1 = L1_1
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)
  L2_1 = _UPVALUE2_.Facade
  L2_1 = L2_1.ConfigManager
  L3_1 = L2_1
  L2_1 = L2_1.SetString
  L4_1 = _UPVALUE3_
  L5_1 = L1_1 or L5_1
  if not L1_1 then
    L5_1 = ""
  end
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 6290-6310.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckAndInitPakCheckMD5Result]
Recovered.LiteDownloadManager_CheckAndInitPakCheckMD5Result = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = A0_1.initPakCheckMD5
  if L1_1 == nil then
    A0_1.initPakCheckMD5 = true
    L1_1 = Facade
    L1_1 = L1_1.ConfigManager
    L2_1 = L1_1
    L1_1 = L1_1.GetString
    L3_1 = _UPVALUE1_
    L4_1 = ""
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    L2_1 = _UPVALUE2_
    L3_1 = "[LiteDownloadManager] InitPakCheckMD5Result:"
    L4_1 = L1_1
    L3_1 = L3_1 .. L4_1
    L2_1(L3_1)
    L2_1 = _UPVALUE3_
    L3_1 = L2_1
    L2_1 = L2_1.InitPakMD5Checked
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 6313-6331.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetPakHasBeenCheckMD5]
Recovered.LiteDownloadManager_GetPakHasBeenCheckMD5 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1.CheckAndInitPakCheckMD5Result
  L2_1(L3_1)
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.HasPakMD5Checked
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 6334-6339.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:AddNetWorkControlEvent]
Recovered.LiteDownloadManager_AddNetWorkControlEvent = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Module
  L1_1 = L1_1.NetworkControl
  L2_1 = L1_1
  L1_1 = L1_1.GetNetworkControlEvent
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = A0_1.onNetworlCtrlChange
    if not L1_1 then
      L1_1 = Module
      L1_1 = L1_1.NetworkControl
      L2_1 = L1_1
      L1_1 = L1_1.GetNetworkControlEvent
      L1_1 = L1_1(L2_1)
      L2_1 = L1_1
      L1_1 = L1_1.Add
      L3_1 = CreateCPlusCallBack
      L4_1 = A0_1.OnNetworkCtrlChange
      L5_1 = A0_1
      L3_1, L4_1, L5_1 = L3_1(L4_1, L5_1)
      L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
      A0_1.onNetworlCtrlChange = L1_1
      L1_1 = _UPVALUE1_
      L2_1 = "[LiteDownloadManager] AddNetWorkControlEvent."
      L1_1(L2_1)
    end
  end
end

-- Original source =?, lines 6341-6364.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:OnNetworkCtrlChange]
Recovered.LiteDownloadManager_OnNetworkCtrlChange = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  if A2_1 then
    L3_1 = IsBuildRegionCN
    L3_1 = L3_1()
    if L3_1 then
      L4_1 = A0_1
      L3_1 = A0_1.ResetMapleMaxSpeed
      L5_1 = _UPVALUE1_
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE2_
      L4_1 = "[LiteDownloadManager] OnNetworkCtrlChange CN PufferMaxSpeed:"
      L5_1 = tonumber
      L6_1 = _UPVALUE1_
      L5_1 = L5_1(L6_1)
      L4_1 = L4_1 .. L5_1
      L3_1(L4_1)
    else
      L4_1 = A0_1
      L3_1 = A0_1.ResetMapleMaxSpeed
      L5_1 = _UPVALUE3_
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE2_
      L4_1 = "[LiteDownloadManager] OnNetworkCtrlChange GLOBAL PufferMaxSpeed:"
      L5_1 = tonumber
      L6_1 = _UPVALUE3_
      L5_1 = L5_1(L6_1)
      L4_1 = L4_1 .. L5_1
      L3_1(L4_1)
    end
  else
    L3_1 = _UPVALUE4_.GetMapleIns
    L4_1 = GetGameInstance
    L4_1, L5_1, L6_1, L7_1, L8_1 = L4_1()
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
    if L3_1 then
      L5_1 = L3_1
      L4_1 = L3_1.IsMapleInited
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L5_1 = L3_1
        L4_1 = L3_1.GetCustomData
        L6_1 = "PufferMaxSpeed"
        L4_1 = L4_1(L5_1, L6_1)
        if L4_1 ~= "" then
          L5_1 = _UPVALUE2_
          L6_1 = "[LiteDownloadManager] OnNetworkCtrlChange PufferMaxSpeed:"
          L7_1 = L4_1
          L6_1 = L6_1 .. L7_1
          L5_1(L6_1)
          L5_1 = tonumber
          L6_1 = L4_1
          L5_1 = L5_1(L6_1)
          L7_1 = A0_1
          L6_1 = A0_1.ResetMapleMaxSpeed
          L8_1 = L5_1
          L6_1(L7_1, L8_1)
        end
      end
    end
  end
end

-- Original source =?, lines 6366-6373.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckAndInitPakCombined]
Recovered.LiteDownloadManager_CheckAndInitPakCombined = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = A0_1.initPakCombined
  if L1_1 == nil then
    A0_1.initPakCombined = true
    L1_1 = Facade
    L1_1 = L1_1.ConfigManager
    L2_1 = L1_1
    L1_1 = L1_1.GetString
    L3_1 = _UPVALUE1_
    L4_1 = ""
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    L2_1 = _UPVALUE2_
    L3_1 = "[LiteDownloadManager] CheckAndInitPakCombined:"
    L4_1 = L1_1
    L3_1 = L3_1 .. L4_1
    L2_1(L3_1)
    L2_1 = _UPVALUE3_
    L3_1 = L2_1
    L2_1 = L2_1.InitPakCombined
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 6375-6382.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckPakNameIsInCombinedNew]
Recovered.LiteDownloadManager_CheckPakNameIsInCombinedNew = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  if A1_1 == nil then
    L2_1 = false
    return L2_1
  end
  L3_1 = A0_1
  L2_1 = A0_1.CheckAndInitPakCombined
  L2_1(L3_1)
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.HasPakInCombined
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 6384-6388.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:AddPakToCombined]
Recovered.LiteDownloadManager_AddPakToCombined = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  L3_1 = "[LiteDownloadManager] AddPakToCombined:"
  L4_1 = _UPVALUE1_.tostring
  L5_1 = A1_1
  L4_1 = L4_1(L5_1)
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)
  L3_1 = A0_1
  L2_1 = A0_1.CheckAndInitPakCombined
  L2_1(L3_1)
  L2_1 = _UPVALUE2_
  L3_1 = L2_1
  L2_1 = L2_1.AddPakInCombined
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 6390-6395.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:FlushPakCombined]
Recovered.LiteDownloadManager_FlushPakCombined = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L3_1 = A0_1
  L2_1 = A0_1.CheckAndInitPakCombined
  L2_1(L3_1)
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.GetPakCombinedString
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_
  L4_1 = "[LiteDownloadManager] FlushPakCombined:"
  L5_1 = L2_1
  L4_1 = L4_1 .. L5_1
  L3_1(L4_1)
  L3_1 = _UPVALUE2_.Facade
  L3_1 = L3_1.ConfigManager
  L4_1 = L3_1
  L3_1 = L3_1.SetString
  L5_1 = _UPVALUE3_
  L6_1 = L2_1 or L6_1
  if not L2_1 then
    L6_1 = ""
  end
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 6397-6412.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckWeaponSkinNotDownloadedAtAll]
Recovered.LiteDownloadManager_CheckWeaponSkinNotDownloadedAtAll = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  if not A1_1 then
    L2_1 = _ENV
    L3_1 = "[LiteDownloadManager] CheckWeaponSkinNotDownloadedAtAll weaponSkinId is nil"
    L2_1(L3_1)
    L2_1 = false
    return L2_1
  end
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.TableManager
  L3_1 = L2_1
  L2_1 = L2_1.GetRowByKey
  L4_1 = "WeaponSkin/WeaponSkinDataTable"
  L5_1 = _UPVALUE1_.tostring
  L6_1 = A1_1
  L5_1, L6_1 = L5_1(L6_1)
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1)
  if not L2_1 then
    L3_1 = _ENV
    L4_1 = "[LiteDownloadManager] CheckWeaponSkinNotDownloadedAtAll weaponSkinConfig is nil weaponSkinId:"
    L5_1 = _UPVALUE1_.tostring
    L6_1 = A1_1
    L5_1 = L5_1(L6_1)
    L4_1 = L4_1 .. L5_1
    L3_1(L4_1)
    L3_1 = false
    return L3_1
  end
  L3_1 = L2_1 or L3_1
  if L2_1 then
    L3_1 = L2_1.BaseWeaponId
  end
  L4_1 = _UPVALUE1_.LiteDownloadManager
  L5_1 = L4_1
  L4_1 = L4_1.CheckResourceDownloadedByItemId
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  if not L4_1 then
    L4_1 = _UPVALUE1_.LiteDownloadManager
    L5_1 = L4_1
    L4_1 = L4_1.CheckResourceDownloadedByItemId
    L6_1 = L3_1
    L4_1 = L4_1(L5_1, L6_1)
    if not L4_1 then
      L4_1 = true
      return L4_1
    end
  end
  L4_1 = false
  return L4_1
end

-- Original source =?, lines 6414-6428.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:CheckResourceDownloadedByItemId]
Recovered.LiteDownloadManager_CheckResourceDownloadedByItemId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  if not A1_1 then
    L2_1 = _ENV
    L3_1 = "[LiteDownloadManager] CheckResourceDownloadedByItemId itemId is nil"
    L2_1(L3_1)
    L2_1 = false
    return L2_1
  end
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.ExpansionPackCoordinator
  L3_1 = L2_1
  L2_1 = L2_1.GetDownloadCategary
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    L3_1 = false
    return L3_1
  end
  L3_1 = _UPVALUE1_.IsMobile
  L3_1 = L3_1()
  if L3_1 then
    L3_1 = _UPVALUE1_.LiteDownloadManager
    L4_1 = L3_1
    L3_1 = L3_1.GetModuleStateByModuleName
    L5_1 = L2_1
    L3_1 = L3_1(L4_1, L5_1)
    L3_1 = L3_1 == 1
    return L3_1
  else
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.ExpansionPackCoordinator
    L4_1 = L3_1
    L3_1 = L3_1.IsDownloadedByModuleName
    L5_1 = L2_1
    return L3_1(L4_1, L5_1)
  end
end

-- Original source =?, lines 6435-6507.
-- First live path: PRIMARY._G[string:LiteDownloadManager][string:GetAggregatedDownloadProgressInfo]
Recovered.LiteDownloadManager_GetAggregatedDownloadProgressInfo = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L2_1 = {}
  L2_1.NowSize = 0
  L2_1.TotalSize = 0
  L2_1.Percent = 0
  L2_1.AllDownloaded = true
  L2_1.AnyDownloading = false
  L2_1.AnyWaiting = false
  L2_1.AnyCheckingMD5 = false
  if A1_1 ~= nil then
    L3_1 = #A1_1
    if L3_1 ~= 0 then
      goto lbl_15
    end
  end
  do return L2_1 end
  ::lbl_15::
  L3_1 = 0
  L4_1 = 0
  L5_1 = ipairs
  L6_1 = A1_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    if L9_1 ~= nil and L9_1 ~= "" and L9_1 ~= "None" then
      L11_1 = A0_1
      L10_1 = A0_1.IsDownloadedByModuleName
      L12_1 = L9_1
      L10_1 = L10_1(L11_1, L12_1)
      if not L10_1 then
        L2_1.AllDownloaded = false
      end
      L12_1 = A0_1
      L11_1 = A0_1.IsDownloadingByModuleName
      L13_1 = L9_1
      L11_1 = L11_1(L12_1, L13_1)
      if L11_1 then
        L2_1.AnyDownloading = true
      end
      L12_1 = A0_1
      L11_1 = A0_1.IsWaitingByModuleName
      L13_1 = L9_1
      L11_1 = L11_1(L12_1, L13_1)
      if L11_1 then
        L2_1.AnyWaiting = true
      end
      L12_1 = A0_1
      L11_1 = A0_1.GetCachRealTotalSize
      L13_1 = L9_1
      L11_1 = L11_1(L12_1, L13_1)
      L13_1 = A0_1
      L12_1 = A0_1.GetRemainderSizeByModuleName
      L14_1 = L9_1
      L12_1 = L12_1(L13_1, L14_1)
      L14_1 = A0_1
      L13_1 = A0_1.GetTotalSizeByModuleName
      L15_1 = L9_1
      L13_1 = L13_1(L14_1, L15_1)
      L14_1 = L11_1
      L14_1 = L13_1 or L14_1
      if (L14_1 == nil or L14_1 <= 0) and not L13_1 then
        L14_1 = 0
      end
      L15_1 = 0
      if 0 < L14_1 and L12_1 ~= nil and L12_1 < L14_1 then
        L15_1 = L14_1 - L12_1
      end
      if L10_1 then
        L14_1 = L13_1 or L14_1
        if L14_1 <= 0 and (not (L13_1 and 0 < L13_1) or not L13_1) then
          L14_1 = 1
        end
        L15_1 = L14_1
      elseif (L12_1 == nil or L12_1 <= 0) and 0 < L14_1 then
        L2_1.AnyCheckingMD5 = true
        L15_1 = L14_1
      end
      L3_1 = L3_1 + L15_1
      L4_1 = L4_1 + L14_1
    end
  end
  if L4_1 <= 0 then
    L4_1 = 1
  end
  if L3_1 > L4_1 then
    L3_1 = L4_1
  end
  L2_1.NowSize = L3_1
  L2_1.TotalSize = L4_1
  L5_1 = math
  L5_1 = L5_1.round
  L6_1 = L3_1 / L4_1
  L6_1 = L6_1 * 1000
  L5_1 = L5_1(L6_1)
  L5_1 = L5_1 / 10
  L2_1.Percent = L5_1
  return L2_1
end

return Recovered

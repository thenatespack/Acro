// Generated from mesh_skin.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: d21968a5d3125906
// glsl-fnv1a64: 5f2e617ff78cfba5

diagnostic(off, derivative_uniformity);

struct type_21 {
    member: mat4x4<f32>,
    member_1: mat4x4<f32>,
    member_2: mat4x4<f32>,
    member_3: mat4x4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
    member_8: vec4<f32>,
    member_9: vec4<f32>,
    member_10: vec4<f32>,
    member_11: vec4<f32>,
    member_12: vec4<f32>,
    member_13: vec4<f32>,
    member_14: array<mat4x4<f32>, 4>,
    member_15: array<mat4x4<f32>, 8>,
    member_16: vec4<f32>,
    member_17: vec4<f32>,
    member_18: vec4<f32>,
    member_19: vec4<f32>,
    member_20: vec4<f32>,
    member_21: vec4<f32>,
    member_22: vec4<f32>,
    member_23: vec4<f32>,
    member_24: vec4<f32>,
    member_25: vec4<f32>,
    member_26: array<vec4<f32>, 8>,
    member_27: array<vec4<f32>, 4>,
    member_28: array<vec4<f32>, 4>,
    member_29: vec4<f32>,
    member_30: mat4x4<f32>,
    member_31: vec4<f32>,
    member_32: vec4<f32>,
    member_33: vec4<f32>,
    member_34: vec4<f32>,
}

struct type_39 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_45 {
    member: array<vec4<f32>, 1024>,
}

struct type_49 {
    member: array<vec4<u32>, 1024>,
}

struct type_52 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
}

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @location(1) member_1: vec2<f32>,
}

@group(0) @binding(0) 
var<uniform> global: type_21;
@group(1) @binding(1) 
var global_1: sampler_comparison;
@group(1) @binding(0) 
var global_2: texture_depth_2d;
var<private> global_3: vec4<f32>;
@group(2) @binding(14) 
var global_4: texture_2d<f32>;
@group(2) @binding(17) 
var global_5: sampler;
@group(2) @binding(15) 
var global_6: texture_2d<f32>;
@group(2) @binding(23) 
var global_7: sampler;
@group(2) @binding(2) 
var<uniform> global_8: type_39;
var<private> global_9: vec3<f32>;
var<private> global_10: vec4<f32>;
var<private> global_11: vec3<f32>;
var<private> global_12: vec3<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
@group(2) @binding(11) 
var global_15: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_16: type_45;
var<private> global_17: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_18: type_45;
@group(2) @binding(5) 
var<uniform> global_19: type_45;
@group(2) @binding(6) 
var<uniform> global_20: type_49;
@group(2) @binding(7) 
var<uniform> global_21: type_49;
@group(3) @binding(0) 
var<uniform> global_22: type_52;
var<private> global_23: bool;
var<private> global_24: vec2<f32>;
@group(2) @binding(9) 
var global_25: texture_2d<f32>;
var<private> global_26: vec4<f32>;
@group(2) @binding(12) 
var global_27: texture_2d<f32>;
var<private> global_28: vec4<f32>;
@group(2) @binding(10) 
var global_29: texture_2d<f32>;
@group(2) @binding(13) 
var global_30: texture_2d<f32>;
var<private> global_31: vec4<f32>;
var<private> global_32: vec2<f32>;
var<private> global_33: vec4<f32>;
var<private> global_34: vec4<f32>;

fn function_() {
    var local: array<vec3<f32>, 2>;
    var local_1: array<vec3<f32>, 2>;
    var local_2: array<vec3<f32>, 2>;
    var local_3: array<vec3<f32>, 2>;
    var local_4: array<vec4<i32>, 6>;
    var local_5: array<vec4<i32>, 6>;
    var local_6: array<f32, 9>;
    var local_7: array<vec2<f32>, 3>;
    var local_8: array<vec2<f32>, 3>;
    var local_9: array<vec2<f32>, 3>;
    var local_10: array<vec2<f32>, 3>;
    var local_11: array<vec3<f32>, 6>;
    var local_12: array<vec3<f32>, 6>;
    var local_13: array<vec2<f32>, 3>;
    var local_14: array<vec2<f32>, 3>;
    var local_15: array<vec2<f32>, 3>;
    var local_16: array<vec2<f32>, 3>;
    var local_17: array<vec3<f32>, 6>;
    var local_18: array<vec3<f32>, 6>;
    var local_19: array<f32, 4>;
    var local_20: array<f32, 4>;
    var local_21: array<vec2<f32>, 3>;
    var local_22: array<vec2<f32>, 3>;
    var local_23: array<vec2<f32>, 3>;
    var local_24: array<vec2<f32>, 3>;
    var local_25: array<vec3<f32>, 6>;
    var local_26: array<vec3<f32>, 6>;
    var local_27: array<vec2<f32>, 3>;
    var local_28: array<vec2<f32>, 3>;
    var local_29: array<vec2<f32>, 3>;
    var local_30: array<vec2<f32>, 3>;
    var local_31: array<f32, 4>;
    var local_32: array<f32, 4>;
    var local_33: array<f32, 9>;
    var local_34: array<vec2<f32>, 3>;
    var local_35: array<vec2<f32>, 3>;
    var local_36: array<vec2<f32>, 3>;
    var local_37: array<vec2<f32>, 3>;
    var local_38: array<vec3<f32>, 6>;
    var local_39: array<vec3<f32>, 6>;
    var local_40: array<f32, 9>;
    var local_41: array<vec2<f32>, 3>;
    var local_42: array<vec2<f32>, 3>;
    var local_43: array<vec2<f32>, 3>;
    var local_44: array<vec2<f32>, 3>;
    var local_45: array<vec3<f32>, 4>;
    var local_46: array<vec3<f32>, 4>;
    var phi_22792_: vec2<f32>;
    var phi_22793_: vec2<f32>;
    var phi_22794_: vec2<f32>;
    var phi_22795_: vec2<f32>;
    var phi_22796_: vec2<f32>;
    var phi_22797_: vec2<f32>;
    var phi_22798_: vec2<f32>;
    var phi_22799_: vec2<f32>;
    var phi_22800_: vec2<f32>;
    var phi_22801_: vec4<f32>;
    var phi_22802_: vec4<f32>;
    var phi_22803_: vec4<f32>;
    var phi_22974_: vec4<f32>;
    var phi_22952_: vec2<f32>;
    var phi_22925_: vec4<f32>;
    var phi_22905_: vec2<f32>;
    var phi_22880_: vec4<f32>;
    var phi_22861_: vec2<f32>;
    var phi_22842_: vec3<f32>;
    var phi_22822_: vec3<f32>;
    var phi_22804_: vec4<f32>;
    var phi_22807_: vec3<f32>;
    var phi_22805_: f32;
    var local_47: vec3<f32>;
    var phi_23691_: vec2<f32>;
    var phi_23626_: f32;
    var phi_23117_: vec3<f32>;
    var phi_22810_: vec3<f32>;
    var phi_22837_: vec3<f32>;
    var phi_23518_: vec4<f32>;
    var phi_22819_: vec3<f32>;
    var phi_22811_: vec3<f32>;
    var phi_22892_: vec2<f32>;
    var phi_22893_: vec3<f32>;
    var phi_22943_: vec3<f32>;
    var phi_22936_: vec2<f32>;
    var phi_22937_: vec3<f32>;
    var phi_22992_: vec3<f32>;
    var phi_22985_: vec2<f32>;
    var phi_22986_: vec3<f32>;
    var phi_22993_: vec3<f32>;
    var phi_22813_: vec2<f32>;
    var phi_22814_: vec3<f32>;
    var phi_22999_: vec3<f32>;
    var phi_22998_: vec3<f32>;
    var phi_22997_: vec3<f32>;
    var phi_22994_: f32;
    var phi_5577_: bool;
    var phi_23766_: vec3<f32>;
    var phi_23000_: i32;
    var phi_7813_: bool;
    var local_48: i32;
    var local_49: i32;
    var phi_23002_: f32;
    var local_50: i32;
    var local_51: i32;
    var phi_8003_: bool;
    var phi_8010_: bool;
    var phi_8017_: bool;
    var local_52: i32;
    var local_53: i32;
    var local_54: i32;
    var local_55: f32;
    var phi_23019_: vec2<f32>;
    var phi_23017_: f32;
    var phi_23016_: f32;
    var phi_23015_: i32;
    var local_56: f32;
    var local_57: f32;
    var phi_23007_: f32;
    var phi_23004_: i32;
    var phi_23013_: f32;
    var phi_23010_: i32;
    var local_58: f32;
    var phi_23014_: f32;
    var phi_23018_: f32;
    var phi_23020_: f32;
    var local_59: i32;
    var local_60: i32;
    var local_61: i32;
    var local_62: bool;
    var phi_23031_: f32;
    var phi_8482_: bool;
    var phi_8489_: bool;
    var phi_8496_: bool;
    var local_63: f32;
    var phi_23049_: vec2<f32>;
    var phi_23047_: f32;
    var phi_23046_: f32;
    var phi_23045_: i32;
    var local_64: f32;
    var local_65: f32;
    var phi_23037_: f32;
    var phi_23034_: i32;
    var phi_23043_: f32;
    var phi_23040_: i32;
    var local_66: f32;
    var phi_23044_: f32;
    var phi_23048_: f32;
    var phi_23050_: f32;
    var phi_23076_: f32;
    var phi_23073_: vec3<f32>;
    var phi_23075_: f32;
    var phi_23072_: vec3<f32>;
    var phi_23078_: vec3<f32>;
    var phi_23077_: f32;
    var phi_23811_: f32;
    var phi_23748_: vec3<f32>;
    var phi_23376_: vec4<f32>;
    var phi_23462_: vec4<f32>;
    var phi_23463_: vec4<f32>;
    var phi_23464_: vec4<f32>;
    var phi_23465_: f32;
    var phi_23490_: vec4<f32>;
    var phi_23502_: vec4<f32>;
    var phi_23503_: vec4<f32>;
    var phi_23504_: vec4<f32>;
    var phi_23563_: f32;
    var phi_23825_: f32;
    var phi_24525_: vec3<f32>;
    var phi_24524_: i32;
    var local_67: vec3<f32>;
    var phi_24526_: vec3<f32>;
    var phi_24536_: vec3<f32>;
    var phi_24533_: u32;
    var phi_9405_: bool;
    var phi_9412_: bool;
    var phi_9419_: bool;
    var phi_9426_: bool;
    var phi_24962_: vec2<f32>;
    var phi_24960_: f32;
    var phi_24959_: f32;
    var phi_24958_: i32;
    var local_68: f32;
    var local_69: f32;
    var phi_24950_: f32;
    var phi_24947_: i32;
    var phi_24956_: f32;
    var phi_24953_: i32;
    var local_70: f32;
    var phi_24957_: f32;
    var phi_24961_: f32;
    var phi_9498_: bool;
    var phi_24930_: i32;
    var phi_24929_: i32;
    var phi_24927_: f32;
    var phi_24946_: vec2<f32>;
    var phi_24944_: f32;
    var phi_24943_: f32;
    var phi_24942_: i32;
    var local_71: f32;
    var local_72: f32;
    var phi_24934_: f32;
    var phi_24931_: i32;
    var phi_24940_: f32;
    var phi_24937_: i32;
    var local_73: f32;
    var phi_24941_: f32;
    var phi_24945_: f32;
    var phi_24963_: f32;
    var phi_25029_: vec3<f32>;
    var phi_24535_: vec3<f32>;
    var phi_23593_: vec4<f32>;
    var phi_23607_: vec4<f32>;
    var phi_23608_: vec4<f32>;
    var phi_23609_: vec4<f32>;
    var phi_23827_: f32;
    var phi_23826_: f32;
    var phi_24426_: vec2<f32>;
    var phi_24427_: vec3<f32>;
    var phi_24428_: vec3<f32>;
    var phi_24429_: vec3<f32>;
    var phi_24433_: vec3<f32>;
    var phi_24432_: vec3<f32>;
    var phi_24431_: vec3<f32>;
    var local_74: vec3<f32>;
    var phi_10596_: bool;
    var local_75: vec3<f32>;
    var local_76: vec3<f32>;
    var local_77: vec3<f32>;
    var phi_24437_: vec2<f32>;
    var phi_24444_: f32;
    var phi_24442_: f32;
    var phi_24438_: vec3<f32>;
    var phi_24447_: vec3<f32>;
    var phi_24446_: i32;
    var local_78: vec3<f32>;
    var phi_24448_: i32;
    var phi_24449_: i32;
    var phi_24455_: i32;
    var phi_24456_: i32;
    var phi_24469_: vec3<f32>;
    var phi_24462_: vec3<f32>;
    var phi_24496_: vec3<f32>;
    var phi_24482_: vec3<f32>;
    var phi_24478_: u32;
    var phi_24495_: vec3<f32>;
    var phi_24481_: vec3<f32>;
    var phi_24479_: vec2<f32>;
    var phi_23828_: vec3<f32>;
    var phi_14483_: bool;
    var phi_23829_: f32;
    var phi_23830_: f32;
    var phi_23831_: i32;
    var phi_23837_: vec3<f32>;
    var phi_23839_: vec3<f32>;
    var phi_23841_: vec3<f32>;
    var phi_23843_: vec3<f32>;
    var phi_23842_: i32;
    var local_79: vec3<f32>;
    var phi_23844_: vec3<f32>;
    var phi_23850_: f32;
    var phi_23851_: vec3<f32>;
    var phi_14612_: bool;
    var phi_14618_: bool;
    var phi_23856_: i32;
    var phi_16303_: bool;
    var local_80: i32;
    var local_81: i32;
    var local_82: i32;
    var phi_16492_: bool;
    var phi_16499_: bool;
    var phi_16506_: bool;
    var local_83: i32;
    var local_84: i32;
    var phi_23858_: f32;
    var local_85: f32;
    var phi_23874_: vec2<f32>;
    var phi_23872_: f32;
    var phi_23871_: f32;
    var phi_23870_: i32;
    var local_86: f32;
    var local_87: f32;
    var phi_23862_: f32;
    var phi_23859_: i32;
    var phi_23868_: f32;
    var phi_23865_: i32;
    var local_88: f32;
    var phi_23869_: f32;
    var phi_23873_: f32;
    var phi_23875_: f32;
    var phi_23878_: vec3<f32>;
    var phi_23877_: vec3<f32>;
    var phi_23876_: i32;
    var local_89: mat4x4<f32>;
    var phi_17014_: bool;
    var phi_17021_: bool;
    var phi_17028_: bool;
    var local_90: i32;
    var local_91: i32;
    var local_92: mat4x4<f32>;
    var local_93: mat4x4<f32>;
    var local_94: mat4x4<f32>;
    var phi_23891_: f32;
    var local_95: f32;
    var phi_23907_: vec2<f32>;
    var phi_23905_: f32;
    var phi_23904_: f32;
    var phi_23903_: i32;
    var local_96: f32;
    var local_97: f32;
    var phi_23895_: f32;
    var phi_23892_: i32;
    var phi_23901_: f32;
    var phi_23898_: i32;
    var local_98: f32;
    var phi_23902_: f32;
    var phi_23906_: f32;
    var phi_23908_: f32;
    var phi_23931_: vec3<f32>;
    var phi_23932_: vec3<f32>;
    var phi_24034_: vec3<f32>;
    var phi_24076_: vec3<f32>;
    var phi_24035_: vec3<f32>;
    var phi_23964_: u32;
    var phi_17766_: bool;
    var phi_17773_: bool;
    var phi_17780_: bool;
    var phi_17787_: bool;
    var phi_24112_: vec2<f32>;
    var phi_24110_: f32;
    var phi_24109_: f32;
    var phi_24108_: i32;
    var local_99: f32;
    var local_100: f32;
    var phi_24100_: f32;
    var phi_24097_: i32;
    var phi_24106_: f32;
    var phi_24103_: i32;
    var local_101: f32;
    var phi_24107_: f32;
    var phi_24111_: f32;
    var phi_17859_: bool;
    var phi_24080_: i32;
    var phi_24079_: i32;
    var phi_24077_: f32;
    var phi_24096_: vec2<f32>;
    var phi_24094_: f32;
    var phi_24093_: f32;
    var phi_24092_: i32;
    var local_102: f32;
    var local_103: f32;
    var phi_24084_: f32;
    var phi_24081_: i32;
    var phi_24090_: f32;
    var phi_24087_: i32;
    var local_104: f32;
    var phi_24091_: f32;
    var phi_24095_: f32;
    var phi_24113_: f32;
    var phi_24114_: f32;
    var phi_24116_: vec3<f32>;
    var phi_24115_: i32;
    var local_105: vec3<f32>;
    var phi_24117_: vec3<f32>;
    var phi_24164_: f32;
    var phi_24165_: vec3<f32>;
    var phi_14730_: bool;
    var phi_19219_: bool;
    var phi_19226_: bool;
    var phi_19233_: bool;
    var phi_19240_: bool;
    var phi_24226_: vec2<f32>;
    var phi_24224_: f32;
    var phi_24223_: f32;
    var phi_24222_: i32;
    var local_106: f32;
    var local_107: f32;
    var phi_24214_: f32;
    var phi_24211_: i32;
    var phi_24220_: f32;
    var phi_24217_: i32;
    var local_108: f32;
    var phi_24221_: f32;
    var phi_24225_: f32;
    var phi_19312_: bool;
    var phi_24194_: i32;
    var phi_24193_: i32;
    var phi_24191_: f32;
    var phi_24210_: vec2<f32>;
    var phi_24208_: f32;
    var phi_24207_: f32;
    var phi_24206_: i32;
    var local_109: f32;
    var local_110: f32;
    var phi_24198_: f32;
    var phi_24195_: i32;
    var phi_24204_: f32;
    var phi_24201_: i32;
    var local_111: f32;
    var phi_24205_: f32;
    var phi_24209_: f32;
    var phi_24227_: f32;
    var phi_24230_: vec3<f32>;
    var phi_24229_: vec3<f32>;
    var phi_24228_: i32;
    var local_112: bool;
    var phi_20268_: bool;
    var phi_20275_: bool;
    var phi_20282_: bool;
    var phi_20289_: bool;
    var phi_24266_: vec2<f32>;
    var phi_24264_: f32;
    var phi_24263_: f32;
    var phi_24262_: i32;
    var local_113: f32;
    var local_114: f32;
    var phi_24254_: f32;
    var phi_24251_: i32;
    var phi_24260_: f32;
    var phi_24257_: i32;
    var local_115: f32;
    var phi_24261_: f32;
    var phi_24265_: f32;
    var local_116: u32;
    var phi_20361_: bool;
    var phi_24234_: i32;
    var phi_24233_: i32;
    var phi_24231_: f32;
    var phi_24250_: vec2<f32>;
    var phi_24248_: f32;
    var phi_24247_: f32;
    var phi_24246_: i32;
    var local_117: f32;
    var local_118: f32;
    var phi_24238_: f32;
    var phi_24235_: i32;
    var phi_24244_: f32;
    var phi_24241_: i32;
    var local_119: f32;
    var phi_24245_: f32;
    var phi_24249_: f32;
    var phi_24267_: f32;
    var phi_24308_: vec3<f32>;
    var phi_24309_: vec3<f32>;
    var phi_25134_: vec3<f32>;
    var phi_24045_: vec3<f32>;
    var phi_24033_: vec3<f32>;
    var phi_24000_: vec3<f32>;
    var phi_23999_: i32;
    var local_120: vec3<f32>;
    var phi_24001_: i32;
    var phi_24002_: i32;
    var phi_24008_: i32;
    var phi_24009_: i32;
    var phi_24022_: vec3<f32>;
    var phi_24015_: vec3<f32>;
    var phi_24023_: vec2<f32>;
    var phi_24697_: vec3<f32>;
    var phi_24537_: vec3<f32>;
    var phi_24692_: vec3<f32>;
    var phi_24534_: vec3<f32>;
    var phi_24685_: f32;
    var phi_24688_: f32;
    var phi_24703_: vec3<f32>;
    var phi_6059_: bool;
    var phi_24704_: f32;
    var phi_24926_: vec2<f32>;
    var local_121: vec2<f32>;
    var local_122: f32;
    var local_123: f32;
    var local_124: vec3<f32>;
    var local_125: f32;
    var local_126: f32;
    var local_127: vec3<f32>;
    var local_128: vec3<f32>;
    var local_129: vec3<f32>;
    var local_130: f32;
    var local_131: vec3<f32>;
    var local_132: vec3<f32>;
    var local_133: f32;
    var local_134: vec3<f32>;
    var local_135: vec3<f32>;
    var local_136: vec3<f32>;
    var local_137: f32;
    var local_138: f32;
    var local_139: f32;
    var local_140: f32;
    var local_141: vec3<f32>;
    var local_142: vec3<f32>;
    var local_143: f32;
    var local_144: f32;
    var local_145: vec3<f32>;
    var local_146: vec3<f32>;
    var local_147: vec3<f32>;

    let _e394 = global_8.member_2;
    let _e396 = global_24;
    let _e400 = global_8.member_2[2u];
    let _e403 = global_8.member_3;
    let _e408 = global_8.member_3[2u];
    let _e410 = vec2<f32>((dot(_e394.xy, _e396) + _e400), (dot(_e403.xy, _e396) + _e408));
    let _e413 = global_8.member_7[0u];
    let _e414 = (_e413 > 0f);
    if _e414 {
        let _e417 = global_8.member_7[1u];
        let _e418 = global_12;
        let _e419 = global_13;
        let _e420 = global_14;
        let _e423 = global_9;
        let _e426 = normalize((transpose(mat3x3<f32>(_e418, _e419, _e420)) * normalize(_e423)));
        let _e429 = max((abs(_e426) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e430 = (_e429 * _e429);
        let _e438 = (_e430 / vec3(max(((_e430.x + _e430.y) + _e430.z), 0.00000001f)));
        let _e439 = global_11;
        let _e440 = (_e439 * _e413);
        let _e441 = dpdx(_e439);
        let _e442 = (_e441 * _e413);
        let _e443 = dpdy(_e439);
        let _e444 = (_e443 * _e413);
        let _e446 = global_8.member_7;
        let _e447 = _e446.zw;
        let _e450 = ((_e417 > 0.5f) && (_e417 < 1.5f));
        if _e450 {
            phi_22792_ = _e440.yz;
        } else {
            phi_22792_ = vec2<f32>(_e440.z, -(_e440.y));
        }
        let _e457 = phi_22792_;
        let _e458 = (_e457 + _e447);
        let _e459 = (_e417 > 1.5f);
        if _e459 {
            phi_22793_ = _e440.zx;
        } else {
            phi_22793_ = _e440.xz;
        }
        let _e463 = phi_22793_;
        let _e464 = (_e463 + _e447);
        if _e450 {
            phi_22794_ = _e440.yx;
        } else {
            phi_22794_ = vec2<f32>(_e440.x, -(_e440.y));
        }
        let _e471 = phi_22794_;
        let _e472 = (_e471 + _e447);
        if _e450 {
            phi_22795_ = _e442.yz;
        } else {
            phi_22795_ = vec2<f32>(_e442.z, -(_e442.y));
        }
        let _e479 = phi_22795_;
        if _e450 {
            phi_22796_ = _e444.yz;
        } else {
            phi_22796_ = vec2<f32>(_e444.z, -(_e444.y));
        }
        let _e486 = phi_22796_;
        let _e491 = vec4<f32>(_e479.x, _e479.y, _e486.x, _e486.y);
        if _e459 {
            phi_22797_ = _e442.zx;
        } else {
            phi_22797_ = _e442.xz;
        }
        let _e495 = phi_22797_;
        if _e459 {
            phi_22798_ = _e444.zx;
        } else {
            phi_22798_ = _e444.xz;
        }
        let _e499 = phi_22798_;
        let _e504 = vec4<f32>(_e495.x, _e495.y, _e499.x, _e499.y);
        if _e450 {
            phi_22799_ = _e442.yx;
        } else {
            phi_22799_ = vec2<f32>(_e442.x, -(_e442.y));
        }
        let _e511 = phi_22799_;
        if _e450 {
            phi_22800_ = _e444.yx;
        } else {
            phi_22800_ = vec2<f32>(_e444.x, -(_e444.y));
        }
        let _e518 = phi_22800_;
        let _e523 = vec4<f32>(_e511.x, _e511.y, _e518.x, _e518.y);
        phi_22801_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e438.x > 0f) {
            let _e528 = textureSampleGrad(global_25, global_5, _e458, _e491.xy, _e491.zw);
            phi_22801_ = (_e528 * _e438.x);
        }
        let _e531 = phi_22801_;
        phi_22802_ = _e531;
        if (_e438.y > 0f) {
            let _e536 = textureSampleGrad(global_25, global_5, _e464, _e504.xy, _e504.zw);
            phi_22802_ = (_e531 + (_e536 * _e438.y));
        }
        let _e540 = phi_22802_;
        phi_22803_ = _e540;
        if (_e438.z > 0f) {
            let _e545 = textureSampleGrad(global_25, global_5, _e472, _e523.xy, _e523.zw);
            phi_22803_ = (_e540 + (_e545 * _e438.z));
        }
        let _e549 = phi_22803_;
        phi_22974_ = _e523;
        phi_22952_ = _e472;
        phi_22925_ = _e504;
        phi_22905_ = _e464;
        phi_22880_ = _e491;
        phi_22861_ = _e458;
        phi_22842_ = _e438;
        phi_22822_ = _e426;
        phi_22804_ = _e549;
    } else {
        let _e550 = textureSample(global_25, global_5, _e410);
        phi_22974_ = vec4<f32>();
        phi_22952_ = vec2<f32>();
        phi_22925_ = vec4<f32>();
        phi_22905_ = vec2<f32>();
        phi_22880_ = vec4<f32>();
        phi_22861_ = vec2<f32>();
        phi_22842_ = vec3<f32>();
        phi_22822_ = vec3<f32>();
        phi_22804_ = _e550;
    }
    let _e552 = phi_22974_;
    let _e554 = phi_22952_;
    let _e556 = phi_22925_;
    let _e558 = phi_22905_;
    let _e560 = phi_22880_;
    let _e562 = phi_22861_;
    let _e564 = phi_22842_;
    let _e566 = phi_22822_;
    let _e568 = phi_22804_;
    let _e569 = global_26;
    let _e570 = _e569.xyz;
    let _e572 = global_8.member;
    let _e575 = _e568.xyz;
    let _e576 = ((_e570 * _e572.xyz) * _e575);
    let _e578 = global_26[3u];
    let _e581 = global_8.member[3u];
    let _e587 = global_8.member_1[0u];
    phi_22807_ = _e576;
    if (_e587 > 0.5f) {
        let _e589 = global_17;
        let _e592 = floor((_e589.xz * vec2<f32>(0.5f, 0.5f)));
        let _e596 = abs((_e592.x + _e592.y));
        phi_22807_ = (_e576 * select(0.75f, 1f, ((_e596 - (floor((_e596 / 2f)) * 2f)) < 0.5f)));
    }
    let _e605 = phi_22807_;
    let _e608 = global_8.member_3[3u];
    phi_23691_ = vec2<f32>(0f, 0f);
    phi_23626_ = 0f;
    phi_23117_ = _e605;
    if (_e608 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e613 = global_8.member_2[3u];
                let _e615 = vec4<f32>(_e613, _e608, 0f, 0f).xyy;
                let _e617 = floor((_e615 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e619 = (_e615 - (_e617 * 65536f));
                let _e621 = floor((_e619 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e623 = (_e619 - (_e621 * 256f));
                let _e635 = (_e617.y - 128f);
                let _e642 = (floor((_e635 * 0.03125f)) * 0.33333334f);
                let _e646 = global_9;
                let _e647 = normalize(_e646);
                let _e648 = global_10;
                let _e649 = _e648.xyz;
                let _e650 = dot(_e647, _e649);
                let _e656 = ((_e650 / max(length((_e649 - (_e647 * _e650))), 0.000001f)) * 25.5f);
                local_47 = ((vec3<f32>(_e623.x, _e621.x, _e617.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_121 = (vec2<f32>(_e623.y, _e621.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e656) < -2f) {
                    phi_22805_ = 0f;
                    break;
                }
                let _e659 = global_11;
                let _e660 = (_e659 * (4f * exp2(((_e635 - (floor((_e635 / 32f)) * 32f)) * 0.33333334f))));
                let _e661 = floor(_e660);
                let _e662 = (_e660 - _e661);
                let _e666 = ((_e662 * _e662) * (vec3<f32>(3f, 3f, 3f) - (_e662 * 2f)));
                let _e668 = bitcast<vec3<u32>>(vec3<i32>(_e661));
                let _e677 = ((((_e668.x * 1597334677u) ^ (_e668.y * 3812015801u)) ^ (_e668.z * 2798796415u)) * 1597334677u);
                let _e686 = bitcast<vec3<u32>>(vec3<i32>((_e661 + vec3<f32>(1f, 0f, 0f))));
                let _e695 = ((((_e686.x * 1597334677u) ^ (_e686.y * 3812015801u)) ^ (_e686.z * 2798796415u)) * 1597334677u);
                let _e706 = bitcast<vec3<u32>>(vec3<i32>((_e661 + vec3<f32>(0f, 1f, 0f))));
                let _e715 = ((((_e706.x * 1597334677u) ^ (_e706.y * 3812015801u)) ^ (_e706.z * 2798796415u)) * 1597334677u);
                let _e724 = bitcast<vec3<u32>>(vec3<i32>((_e661 + vec3<f32>(1f, 1f, 0f))));
                let _e733 = ((((_e724.x * 1597334677u) ^ (_e724.y * 3812015801u)) ^ (_e724.z * 2798796415u)) * 1597334677u);
                let _e745 = bitcast<vec3<u32>>(vec3<i32>((_e661 + vec3<f32>(0f, 0f, 1f))));
                let _e754 = ((((_e745.x * 1597334677u) ^ (_e745.y * 3812015801u)) ^ (_e745.z * 2798796415u)) * 1597334677u);
                let _e763 = bitcast<vec3<u32>>(vec3<i32>((_e661 + vec3<f32>(1f, 0f, 1f))));
                let _e772 = ((((_e763.x * 1597334677u) ^ (_e763.y * 3812015801u)) ^ (_e763.z * 2798796415u)) * 1597334677u);
                let _e782 = bitcast<vec3<u32>>(vec3<i32>((_e661 + vec3<f32>(0f, 1f, 1f))));
                let _e791 = ((((_e782.x * 1597334677u) ^ (_e782.y * 3812015801u)) ^ (_e782.z * 2798796415u)) * 1597334677u);
                let _e800 = bitcast<vec3<u32>>(vec3<i32>((_e661 + vec3<f32>(1f, 1f, 1f))));
                let _e809 = ((((_e800.x * 1597334677u) ^ (_e800.y * 3812015801u)) ^ (_e800.z * 2798796415u)) * 1597334677u);
                let _e822 = ((_e660 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e823 = floor(_e822);
                let _e824 = (_e822 - _e823);
                let _e828 = ((_e824 * _e824) * (vec3<f32>(3f, 3f, 3f) - (_e824 * 2f)));
                let _e830 = bitcast<vec3<u32>>(vec3<i32>(_e823));
                let _e839 = ((((_e830.x * 1597334677u) ^ (_e830.y * 3812015801u)) ^ (_e830.z * 2798796415u)) * 1597334677u);
                let _e848 = bitcast<vec3<u32>>(vec3<i32>((_e823 + vec3<f32>(1f, 0f, 0f))));
                let _e857 = ((((_e848.x * 1597334677u) ^ (_e848.y * 3812015801u)) ^ (_e848.z * 2798796415u)) * 1597334677u);
                let _e868 = bitcast<vec3<u32>>(vec3<i32>((_e823 + vec3<f32>(0f, 1f, 0f))));
                let _e877 = ((((_e868.x * 1597334677u) ^ (_e868.y * 3812015801u)) ^ (_e868.z * 2798796415u)) * 1597334677u);
                let _e886 = bitcast<vec3<u32>>(vec3<i32>((_e823 + vec3<f32>(1f, 1f, 0f))));
                let _e895 = ((((_e886.x * 1597334677u) ^ (_e886.y * 3812015801u)) ^ (_e886.z * 2798796415u)) * 1597334677u);
                let _e907 = bitcast<vec3<u32>>(vec3<i32>((_e823 + vec3<f32>(0f, 0f, 1f))));
                let _e916 = ((((_e907.x * 1597334677u) ^ (_e907.y * 3812015801u)) ^ (_e907.z * 2798796415u)) * 1597334677u);
                let _e925 = bitcast<vec3<u32>>(vec3<i32>((_e823 + vec3<f32>(1f, 0f, 1f))));
                let _e934 = ((((_e925.x * 1597334677u) ^ (_e925.y * 3812015801u)) ^ (_e925.z * 2798796415u)) * 1597334677u);
                let _e944 = bitcast<vec3<u32>>(vec3<i32>((_e823 + vec3<f32>(0f, 1f, 1f))));
                let _e953 = ((((_e944.x * 1597334677u) ^ (_e944.y * 3812015801u)) ^ (_e944.z * 2798796415u)) * 1597334677u);
                let _e962 = bitcast<vec3<u32>>(vec3<i32>((_e823 + vec3<f32>(1f, 1f, 1f))));
                let _e971 = ((((_e962.x * 1597334677u) ^ (_e962.y * 3812015801u)) ^ (_e962.z * 2798796415u)) * 1597334677u);
                let _e984 = mix(0.45f, 0.05f, _e642);
                phi_22805_ = smoothstep(-(_e984), _e984, ((_e656 + -24.45f) + ((((mix(mix(mix((f32(((_e677 ^ (_e677 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e695 ^ (_e695 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e666.x), mix((f32(((_e715 ^ (_e715 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e733 ^ (_e733 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e666.x), _e666.y), mix(mix((f32(((_e754 ^ (_e754 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e772 ^ (_e772 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e666.x), mix((f32(((_e791 ^ (_e791 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e809 ^ (_e809 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e666.x), _e666.y), _e666.z) * 0.65f) + (mix(mix(mix((f32(((_e839 ^ (_e839 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e857 ^ (_e857 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e828.x), mix((f32(((_e877 ^ (_e877 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e895 ^ (_e895 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e828.x), _e828.y), mix(mix((f32(((_e916 ^ (_e916 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e934 ^ (_e934 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e828.x), mix((f32(((_e953 ^ (_e953 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e971 ^ (_e971 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e828.x), _e828.y), _e828.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e642))));
                break;
            }
        }
        let _e993 = phi_22805_;
        let _e995 = local_47;
        let _e8693 = local_121;
        phi_23691_ = _e8693;
        phi_23626_ = _e993;
        phi_23117_ = mix(_e605, ((_e570 * _e995) * mix(vec3<f32>(1f, 1f, 1f), (_e575 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e993));
    }
    let _e1003 = phi_23691_;
    let _e1005 = phi_23626_;
    let _e1007 = phi_23117_;
    let _e1008 = global_9;
    let _e1009 = normalize(_e1008);
    let _e1012 = global_8.member_6[3u];
    let _e1013 = (_e1012 < -0.5f);
    phi_23518_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_22819_ = _e566;
    phi_22811_ = _e1009;
    if _e1013 {
        let _e1014 = textureSample(global_27, global_5, _e396);
        let _e1015 = global_10;
        let _e1016 = _e1015.xyz;
        let _e1019 = (_e1016 - (_e1009 * dot(_e1009, _e1016)));
        phi_22810_ = _e1009;
        if (dot(_e1019, _e1019) > 0.000000000001f) {
            let _e1022 = normalize(_e1019);
            let _e1025 = global_10[3u];
            phi_22810_ = normalize((((_e1022 * ((_e1014.x * 2f) - 1f)) + ((cross(_e1009, _e1022) * select(1f, -1f, (_e1025 < 0f))) * ((_e1014.y * 2f) - 1f))) + (_e1009 * ((_e1014.z * 2f) - 1f))));
        }
        let _e1045 = phi_22810_;
        phi_22837_ = _e566;
        if _e414 {
            let _e1046 = global_12;
            let _e1047 = global_13;
            let _e1048 = global_14;
            phi_22837_ = normalize((transpose(mat3x3<f32>(_e1046, _e1047, _e1048)) * _e1045));
        }
        let _e1054 = phi_22837_;
        phi_23518_ = _e1014;
        phi_22819_ = _e1054;
        phi_22811_ = _e1045;
    }
    let _e1056 = phi_23518_;
    let _e1058 = phi_22819_;
    let _e1060 = phi_22811_;
    let _e1063 = global_8.member_6[1u];
    let _e1064 = (_e1063 > 0.5f);
    if (_e1064 && _e414) {
        let _e1068 = global_8.member_7[1u];
        let _e1071 = ((_e1068 > 0.5f) && (_e1068 < 1.5f));
        let _e1073 = sign((_e1058 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_22943_ = vec3<f32>(0f, 0f, 0f);
        if (_e564.x > 0f) {
            let _e1076 = vec3(_e1071);
            let _e1077 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1076);
            let _e1078 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1076);
            let _e1080 = vec3<f32>(_e1073.x, 0f, 0f);
            let _e1083 = textureSampleGrad(global_15, global_5, _e562, _e560.xy, _e560.zw);
            let _e1086 = global_8.member_6[2u];
            if (_e1086 > 0.5f) {
                if (_e1086 > 1.5f) {
                    phi_22892_ = _e1083.xw;
                } else {
                    phi_22892_ = _e1083.xy;
                }
                let _e1092 = phi_22892_;
                let _e1094 = ((_e1092 * 2f) - vec2<f32>(1f, 1f));
                phi_22893_ = vec3<f32>(_e1094.x, _e1094.y, sqrt(clamp((1f - dot(_e1094, _e1094)), 0f, 1f)));
            } else {
                phi_22893_ = ((_e1083.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1106 = phi_22893_;
            let _e1109 = global_8.member_4[2u];
            let _e1111 = (_e1106.xy * _e1109);
            let _e1116 = vec3<f32>(_e1111.x, _e1106.y, _e1106.z);
            let _e1126 = (vec3<f32>(dot(_e1058, _e1077), dot(_e1058, _e1078), dot(_e1058, _e1080)) + vec3<f32>(0f, 0f, 1f));
            let _e1127 = (vec3<f32>(_e1116.x, _e1111.y, _e1116.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1133 = (((_e1126 * dot(_e1126, _e1127)) / vec3(_e1126.z)) - _e1127);
            phi_22943_ = ((((_e1077 * _e1133.x) + (_e1078 * _e1133.y)) + (_e1080 * _e1133.z)) * _e564.x);
        }
        let _e1144 = phi_22943_;
        phi_22992_ = _e1144;
        if (_e564.y > 0f) {
            let _e1148 = vec3((_e1068 > 1.5f));
            let _e1149 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1148);
            let _e1150 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1148);
            let _e1152 = vec3<f32>(0f, _e1073.y, 0f);
            let _e1155 = textureSampleGrad(global_15, global_5, _e558, _e556.xy, _e556.zw);
            let _e1158 = global_8.member_6[2u];
            if (_e1158 > 0.5f) {
                if (_e1158 > 1.5f) {
                    phi_22936_ = _e1155.xw;
                } else {
                    phi_22936_ = _e1155.xy;
                }
                let _e1164 = phi_22936_;
                let _e1166 = ((_e1164 * 2f) - vec2<f32>(1f, 1f));
                phi_22937_ = vec3<f32>(_e1166.x, _e1166.y, sqrt(clamp((1f - dot(_e1166, _e1166)), 0f, 1f)));
            } else {
                phi_22937_ = ((_e1155.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1178 = phi_22937_;
            let _e1181 = global_8.member_4[2u];
            let _e1183 = (_e1178.xy * _e1181);
            let _e1188 = vec3<f32>(_e1183.x, _e1178.y, _e1178.z);
            let _e1198 = (vec3<f32>(dot(_e1058, _e1149), dot(_e1058, _e1150), dot(_e1058, _e1152)) + vec3<f32>(0f, 0f, 1f));
            let _e1199 = (vec3<f32>(_e1188.x, _e1183.y, _e1188.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1205 = (((_e1198 * dot(_e1198, _e1199)) / vec3(_e1198.z)) - _e1199);
            phi_22992_ = (_e1144 + ((((_e1149 * _e1205.x) + (_e1150 * _e1205.y)) + (_e1152 * _e1205.z)) * _e564.y));
        }
        let _e1217 = phi_22992_;
        phi_22993_ = _e1217;
        if (_e564.z > 0f) {
            let _e1220 = vec3(_e1071);
            let _e1221 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1220);
            let _e1222 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1220);
            let _e1224 = vec3<f32>(0f, 0f, _e1073.z);
            let _e1227 = textureSampleGrad(global_15, global_5, _e554, _e552.xy, _e552.zw);
            let _e1230 = global_8.member_6[2u];
            if (_e1230 > 0.5f) {
                if (_e1230 > 1.5f) {
                    phi_22985_ = _e1227.xw;
                } else {
                    phi_22985_ = _e1227.xy;
                }
                let _e1236 = phi_22985_;
                let _e1238 = ((_e1236 * 2f) - vec2<f32>(1f, 1f));
                phi_22986_ = vec3<f32>(_e1238.x, _e1238.y, sqrt(clamp((1f - dot(_e1238, _e1238)), 0f, 1f)));
            } else {
                phi_22986_ = ((_e1227.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1250 = phi_22986_;
            let _e1253 = global_8.member_4[2u];
            let _e1255 = (_e1250.xy * _e1253);
            let _e1260 = vec3<f32>(_e1255.x, _e1250.y, _e1250.z);
            let _e1270 = (vec3<f32>(dot(_e1058, _e1221), dot(_e1058, _e1222), dot(_e1058, _e1224)) + vec3<f32>(0f, 0f, 1f));
            let _e1271 = (vec3<f32>(_e1260.x, _e1255.y, _e1260.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1277 = (((_e1270 * dot(_e1270, _e1271)) / vec3(_e1270.z)) - _e1271);
            phi_22993_ = (_e1217 + ((((_e1221 * _e1277.x) + (_e1222 * _e1277.y)) + (_e1224 * _e1277.z)) * _e564.z));
        }
        let _e1289 = phi_22993_;
        let _e1290 = global_12;
        let _e1291 = global_13;
        let _e1292 = global_14;
        let _e1295 = cross(_e1290, _e1291);
        phi_22997_ = normalize(((mat3x3<f32>(cross(_e1291, _e1292), cross(_e1292, _e1290), _e1295) * _e1289) * select(1f, -1f, (dot(_e1295, _e1292) < 0f))));
    } else {
        phi_22998_ = _e1060;
        if _e1064 {
            let _e1303 = global_10;
            let _e1304 = _e1303.xyz;
            let _e1307 = (_e1304 - (_e1060 * dot(_e1060, _e1304)));
            phi_22999_ = _e1060;
            if (dot(_e1307, _e1307) > 0.000000000001f) {
                let _e1310 = normalize(_e1307);
                let _e1313 = global_10[3u];
                let _e1317 = textureSample(global_15, global_5, _e410);
                let _e1320 = global_8.member_6[2u];
                if (_e1320 > 0.5f) {
                    if (_e1320 > 1.5f) {
                        phi_22813_ = _e1317.xw;
                    } else {
                        phi_22813_ = _e1317.xy;
                    }
                    let _e1326 = phi_22813_;
                    let _e1328 = ((_e1326 * 2f) - vec2<f32>(1f, 1f));
                    phi_22814_ = vec3<f32>(_e1328.x, _e1328.y, sqrt(clamp((1f - dot(_e1328, _e1328)), 0f, 1f)));
                } else {
                    phi_22814_ = ((_e1317.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1340 = phi_22814_;
                let _e1343 = global_8.member_4[2u];
                let _e1345 = (_e1340.xy * _e1343);
                phi_22999_ = normalize((((_e1310 * _e1345.x) + ((cross(_e1060, _e1310) * select(1f, -1f, (_e1313 < 0f))) * _e1345.y)) + (_e1060 * _e1340.z)));
            }
            let _e1356 = phi_22999_;
            phi_22998_ = _e1356;
        }
        let _e1358 = phi_22998_;
        phi_22997_ = _e1358;
    }
    let _e1360 = phi_22997_;
    let _e1363 = global_8.member_5[3u];
    let _e1364 = (_e1363 > 0.5f);
    if _e1364 {
        let _e1367 = global_8.member_1[2u];
        phi_22994_ = clamp(_e1367, 0f, 1f);
    } else {
        phi_22994_ = 0f;
    }
    let _e1370 = phi_22994_;
    phi_5577_ = _e1364;
    if _e1364 {
        let _e1371 = global_23;
        phi_5577_ = !(_e1371);
    }
    let _e1374 = phi_5577_;
    phi_23766_ = _e1360;
    if (_e1374 && (_e1370 <= 0f)) {
        phi_23766_ = -(_e1360);
    }
    let _e1379 = phi_23766_;
    let _e1381 = global.member_4;
    let _e1383 = normalize(_e1381.xyz);
    let _e1385 = global.member_6;
    let _e1386 = _e1385.xyz;
    let _e1387 = global_17;
    let _e1388 = (_e1386 - _e1387);
    let _e1389 = normalize(_e1388);
    let _e1391 = normalize((_e1383 + _e1389));
    let _e1392 = global_23;
    let _e1394 = (_e1009 * select(-1f, 1f, _e1392));
    let _e1396 = global_28[0u];
    let _e1397 = (_e1396 > 0.5f);
    let _e1400 = global.member_5[3u];
    phi_23811_ = 1f;
    phi_23748_ = _e1007;
    if ((_e1400 > 0.5f) && _e1397) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1406 = global.member_21[0u];
                let _e1407 = i32(_e1406);
                let _e1409 = global.member_20;
                let _e1414 = global.member_20[3u];
                let _e1415 = (dot(_e1409.xyz, _e1387) + _e1414);
                phi_23000_ = 0i;
                loop {
                    let _e1417 = phi_23000_;
                    local_48 = _e1417;
                    local_49 = _e1417;
                    local_50 = _e1417;
                    local_51 = _e1417;
                    local_52 = _e1417;
                    local_53 = _e1417;
                    local_54 = _e1417;
                    local_59 = _e1417;
                    local_60 = _e1417;
                    local_61 = _e1417;
                    let _e1419 = (_e1417 < (_e1407 - 1i));
                    phi_7813_ = _e1419;
                    if _e1419 {
                        let _e1422 = global.member_16[_e1417];
                        phi_7813_ = (_e1415 > _e1422);
                    }
                    let _e1425 = phi_7813_;
                    if _e1425 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_23000_ = (_e1417 + 1i);
                    }
                }
                let _e1429 = local_48;
                let _e1431 = global.member_16[_e1429];
                if (_e1415 > _e1431) {
                    phi_23078_ = vec3<f32>(1f, 1f, 1f);
                    phi_23077_ = 1f;
                    break;
                }
                let _e1433 = dot(_e1394, _e1383);
                let _e1437 = sqrt(max((1f - (_e1433 * _e1433)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1441 = global.member_25[2u];
                        let _e1442 = (_e1441 <= 0f);
                        local_55 = _e1441;
                        local_62 = _e1442;
                        local_63 = _e1441;
                        if _e1442 {
                            let _e1445 = global.member_22[2u];
                            phi_23002_ = _e1445;
                            break;
                        }
                        let _e1448 = global.member_14[0i];
                        let _e1451 = local_49;
                        let _e1453 = global.member_14[_e1451];
                        let _e1473 = global.member_25[3u];
                        phi_23002_ = max((_e1473 * (length(vec3<f32>(_e1453[0].x, _e1453[1].x, _e1453[2].x)) / length(vec3<f32>(_e1448[0].x, _e1448[1].x, _e1448[2].x)))), min(_e1473, 1f));
                        break;
                    }
                }
                let _e1478 = phi_23002_;
                let _e1481 = local_50;
                let _e1483 = global.member_18[_e1481];
                let _e1488 = (_e1387 + (_e1394 * (_e1483 * (1f + (_e1478 * _e1437)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1492 = local_51;
                        let _e1494 = global.member_14[_e1492];
                        let _e1499 = (_e1494 * vec4<f32>(_e1488.x, _e1488.y, _e1488.z, 1f));
                        let _e1501 = (_e1499.x < 0f);
                        phi_8003_ = _e1501;
                        if !(_e1501) {
                            phi_8003_ = (_e1499.x > 1f);
                        }
                        let _e1505 = phi_8003_;
                        phi_8010_ = _e1505;
                        if !(_e1505) {
                            phi_8010_ = (_e1499.y < 0f);
                        }
                        let _e1510 = phi_8010_;
                        phi_8017_ = _e1510;
                        if !(_e1510) {
                            phi_8017_ = (_e1499.y > 1f);
                        }
                        let _e1515 = phi_8017_;
                        if _e1515 {
                            phi_23020_ = 1f;
                            break;
                        }
                        let _e1517 = local_52;
                        let _e1521 = local_53;
                        let _e1527 = global.member_23;
                        let _e1528 = _e1527.xy;
                        let _e1529 = (vec2<f32>(f32((_e1517 & 1i)), f32((_e1521 >> bitcast<u32>(1i)))) * _e1528);
                        let _e1534 = local_54;
                        let _e1536 = global.member_19[_e1534];
                        let _e1537 = (min(_e1499.z, 1f) - _e1536);
                        let _e1540 = (_e1529 + (_e1499.xy * _e1528));
                        let _e1542 = global.member_22;
                        let _e1543 = _e1542.xy;
                        let _e1544 = (_e1543 * 0.5f);
                        let _e1545 = (_e1529 + _e1544);
                        let _e1547 = ((_e1529 + _e1528) - _e1544);
                        let _e1552 = vec4<f32>(_e1545.x, _e1545.y, _e1547.x, _e1547.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1555 = local_55;
                                let _e1556 = i32(_e1555);
                                if (_e1556 > 0i) {
                                    let _e1559 = global_3;
                                    let _e1565 = (fract((52.982918f * fract(dot(_e1559.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_23019_ = vec2<f32>(cos(_e1565), sin(_e1565));
                                    phi_23017_ = 0f;
                                    phi_23016_ = 0f;
                                    phi_23015_ = 0i;
                                    loop {
                                        let _e1572 = phi_23019_;
                                        let _e1574 = phi_23017_;
                                        let _e1576 = phi_23016_;
                                        let _e1578 = phi_23015_;
                                        local_56 = _e1576;
                                        local_57 = _e1574;
                                        if (_e1578 < _e1556) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1582 = ((f32(_e1578) + 0.5f) * (1f / f32(_e1556)));
                                            let _e1586 = (1f - (0.5f * _e1582));
                                            let _e1591 = clamp((_e1540 + ((_e1572 * sqrt(_e1582)) * (_e1543 * _e1478))), _e1552.xy, _e1552.zw);
                                            let _e1596 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1591.x, _e1591.y, _e1537).xy, _e1537);
                                            phi_23019_ = vec2<f32>(((_e1572.x * -0.7373688f) - (_e1572.y * 0.6754903f)), ((_e1572.x * 0.6754903f) + (_e1572.y * -0.7373688f)));
                                            phi_23017_ = (_e1574 + _e1586);
                                            phi_23016_ = (_e1576 + (_e1586 * _e1596));
                                            phi_23015_ = (_e1578 + 1i);
                                        }
                                    }
                                    let _e1611 = local_56;
                                    let _e1613 = local_57;
                                    phi_23018_ = (_e1611 / _e1613);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1618 = global.member_22[2u];
                                        let _e1619 = i32(_e1618);
                                        if (_e1619 <= 0i) {
                                            let _e1623 = clamp(_e1540, _e1552.xy, _e1552.zw);
                                            let _e1628 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1623.x, _e1623.y, _e1537).xy, _e1537);
                                            phi_23014_ = _e1628;
                                            break;
                                        }
                                        let _e1630 = ((_e1540 / _e1543) + vec2<f32>(0.5f, 0.5f));
                                        let _e1631 = floor(_e1630);
                                        let _e1632 = (_e1630 - _e1631);
                                        let _e1634 = (_e1619 == 1i);
                                        if _e1634 {
                                            let _e1635 = (_e1632 * 2f);
                                            local_43[0i] = (vec2<f32>(3f, 3f) - _e1635);
                                            local_43[1i] = (vec2<f32>(1f, 1f) + _e1635);
                                            let _e1641 = local_43[0i];
                                            local_44[0i] = (((vec2<f32>(2f, 2f) - _e1632) / _e1641) - vec2<f32>(1f, 1f));
                                            let _e1645 = local_43[1i];
                                            local_44[1i] = ((_e1632 / _e1645) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1649 = (_e1632 * 3f);
                                            local_43[0i] = (vec2<f32>(4f, 4f) - _e1649);
                                            local_43[1i] = vec2<f32>(7f, 7f);
                                            local_43[2i] = (vec2<f32>(1f, 1f) + _e1649);
                                            let _e1657 = local_43[0i];
                                            local_44[0i] = (((vec2<f32>(3f, 3f) - (_e1632 * 2f)) / _e1657) - vec2<f32>(2f, 2f));
                                            let _e1662 = local_43[1i];
                                            local_44[1i] = ((vec2<f32>(3f, 3f) + _e1632) / _e1662);
                                            let _e1665 = local_43[2i];
                                            local_44[2i] = ((_e1632 / _e1665) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1670 = select(3i, 2i, _e1634);
                                        phi_23007_ = 0f;
                                        phi_23004_ = 0i;
                                        loop {
                                            let _e1672 = phi_23007_;
                                            let _e1674 = phi_23004_;
                                            local_58 = _e1672;
                                            if (_e1674 < _e1670) {
                                                phi_23013_ = _e1672;
                                                phi_23010_ = 0i;
                                                loop {
                                                    let _e1677 = phi_23013_;
                                                    let _e1679 = phi_23010_;
                                                    local_122 = _e1677;
                                                    if (_e1679 < _e1670) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1683 = local_44[_e1679][0u];
                                                        let _e1686 = local_44[_e1674][1u];
                                                        let _e1692 = clamp((_e1543 * ((_e1631 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1683, _e1686))), _e1552.xy, _e1552.zw);
                                                        let _e1695 = local_43[_e1679][0u];
                                                        let _e1698 = local_43[_e1674][1u];
                                                        let _e1704 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1692.x, _e1692.y, _e1537).xy, _e1537);
                                                        phi_23013_ = (_e1677 + ((_e1695 * _e1698) * _e1704));
                                                        phi_23010_ = (_e1679 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8740 = local_122;
                                                phi_23007_ = _e8740;
                                                phi_23004_ = (_e1674 + 1i);
                                            }
                                        }
                                        let _e1710 = local_58;
                                        phi_23014_ = (_e1710 * select(0.0069444445f, 0.0625f, _e1634));
                                        break;
                                    }
                                }
                                let _e1713 = phi_23014_;
                                phi_23018_ = _e1713;
                                break;
                            }
                        }
                        let _e1715 = phi_23018_;
                        phi_23020_ = _e1715;
                        break;
                    }
                }
                let _e1717 = phi_23020_;
                local_45 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1719 = local_59;
                let _e1721 = local_45[_e1719];
                let _e1724 = local_60;
                let _e1726 = global.member_17[_e1724];
                phi_23075_ = _e1717;
                phi_23072_ = _e1721;
                if (_e1415 > _e1726) {
                    let _e1730 = ((_e1415 - _e1726) / (_e1431 - _e1726));
                    let _e1732 = local_61;
                    let _e1733 = (_e1732 + 1i);
                    if (_e1733 < _e1407) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1737 = local_62;
                                if _e1737 {
                                    let _e1740 = global.member_22[2u];
                                    phi_23031_ = _e1740;
                                    break;
                                }
                                let _e1743 = global.member_14[0i];
                                let _e1746 = global.member_14[_e1733];
                                let _e1766 = global.member_25[3u];
                                phi_23031_ = max((_e1766 * (length(vec3<f32>(_e1746[0].x, _e1746[1].x, _e1746[2].x)) / length(vec3<f32>(_e1743[0].x, _e1743[1].x, _e1743[2].x)))), min(_e1766, 1f));
                                break;
                            }
                        }
                        let _e1771 = phi_23031_;
                        let _e1774 = global.member_18[_e1733];
                        let _e1779 = (_e1387 + (_e1394 * (_e1774 * (1f + (_e1771 * _e1437)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1783 = global.member_14[_e1733];
                                let _e1788 = (_e1783 * vec4<f32>(_e1779.x, _e1779.y, _e1779.z, 1f));
                                let _e1790 = (_e1788.x < 0f);
                                phi_8482_ = _e1790;
                                if !(_e1790) {
                                    phi_8482_ = (_e1788.x > 1f);
                                }
                                let _e1794 = phi_8482_;
                                phi_8489_ = _e1794;
                                if !(_e1794) {
                                    phi_8489_ = (_e1788.y < 0f);
                                }
                                let _e1799 = phi_8489_;
                                phi_8496_ = _e1799;
                                if !(_e1799) {
                                    phi_8496_ = (_e1788.y > 1f);
                                }
                                let _e1804 = phi_8496_;
                                if _e1804 {
                                    phi_23050_ = 1f;
                                    break;
                                }
                                let _e1812 = global.member_23;
                                let _e1813 = _e1812.xy;
                                let _e1814 = (vec2<f32>(f32((_e1733 & 1i)), f32((_e1733 >> bitcast<u32>(1i)))) * _e1813);
                                let _e1819 = global.member_19[_e1733];
                                let _e1820 = (min(_e1788.z, 1f) - _e1819);
                                let _e1823 = (_e1814 + (_e1788.xy * _e1813));
                                let _e1825 = global.member_22;
                                let _e1826 = _e1825.xy;
                                let _e1827 = (_e1826 * 0.5f);
                                let _e1828 = (_e1814 + _e1827);
                                let _e1830 = ((_e1814 + _e1813) - _e1827);
                                let _e1835 = vec4<f32>(_e1828.x, _e1828.y, _e1830.x, _e1830.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1838 = local_63;
                                        let _e1839 = i32(_e1838);
                                        if (_e1839 > 0i) {
                                            let _e1842 = global_3;
                                            let _e1848 = (fract((52.982918f * fract(dot(_e1842.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_23049_ = vec2<f32>(cos(_e1848), sin(_e1848));
                                            phi_23047_ = 0f;
                                            phi_23046_ = 0f;
                                            phi_23045_ = 0i;
                                            loop {
                                                let _e1855 = phi_23049_;
                                                let _e1857 = phi_23047_;
                                                let _e1859 = phi_23046_;
                                                let _e1861 = phi_23045_;
                                                local_64 = _e1859;
                                                local_65 = _e1857;
                                                if (_e1861 < _e1839) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1865 = ((f32(_e1861) + 0.5f) * (1f / f32(_e1839)));
                                                    let _e1869 = (1f - (0.5f * _e1865));
                                                    let _e1874 = clamp((_e1823 + ((_e1855 * sqrt(_e1865)) * (_e1826 * _e1771))), _e1835.xy, _e1835.zw);
                                                    let _e1879 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1874.x, _e1874.y, _e1820).xy, _e1820);
                                                    phi_23049_ = vec2<f32>(((_e1855.x * -0.7373688f) - (_e1855.y * 0.6754903f)), ((_e1855.x * 0.6754903f) + (_e1855.y * -0.7373688f)));
                                                    phi_23047_ = (_e1857 + _e1869);
                                                    phi_23046_ = (_e1859 + (_e1869 * _e1879));
                                                    phi_23045_ = (_e1861 + 1i);
                                                }
                                            }
                                            let _e1894 = local_64;
                                            let _e1896 = local_65;
                                            phi_23048_ = (_e1894 / _e1896);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1901 = global.member_22[2u];
                                                let _e1902 = i32(_e1901);
                                                if (_e1902 <= 0i) {
                                                    let _e1906 = clamp(_e1823, _e1835.xy, _e1835.zw);
                                                    let _e1911 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1906.x, _e1906.y, _e1820).xy, _e1820);
                                                    phi_23044_ = _e1911;
                                                    break;
                                                }
                                                let _e1913 = ((_e1823 / _e1826) + vec2<f32>(0.5f, 0.5f));
                                                let _e1914 = floor(_e1913);
                                                let _e1915 = (_e1913 - _e1914);
                                                let _e1917 = (_e1902 == 1i);
                                                if _e1917 {
                                                    let _e1918 = (_e1915 * 2f);
                                                    local_41[0i] = (vec2<f32>(3f, 3f) - _e1918);
                                                    local_41[1i] = (vec2<f32>(1f, 1f) + _e1918);
                                                    let _e1924 = local_41[0i];
                                                    local_42[0i] = (((vec2<f32>(2f, 2f) - _e1915) / _e1924) - vec2<f32>(1f, 1f));
                                                    let _e1928 = local_41[1i];
                                                    local_42[1i] = ((_e1915 / _e1928) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1932 = (_e1915 * 3f);
                                                    local_41[0i] = (vec2<f32>(4f, 4f) - _e1932);
                                                    local_41[1i] = vec2<f32>(7f, 7f);
                                                    local_41[2i] = (vec2<f32>(1f, 1f) + _e1932);
                                                    let _e1940 = local_41[0i];
                                                    local_42[0i] = (((vec2<f32>(3f, 3f) - (_e1915 * 2f)) / _e1940) - vec2<f32>(2f, 2f));
                                                    let _e1945 = local_41[1i];
                                                    local_42[1i] = ((vec2<f32>(3f, 3f) + _e1915) / _e1945);
                                                    let _e1948 = local_41[2i];
                                                    local_42[2i] = ((_e1915 / _e1948) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1953 = select(3i, 2i, _e1917);
                                                phi_23037_ = 0f;
                                                phi_23034_ = 0i;
                                                loop {
                                                    let _e1955 = phi_23037_;
                                                    let _e1957 = phi_23034_;
                                                    local_66 = _e1955;
                                                    if (_e1957 < _e1953) {
                                                        phi_23043_ = _e1955;
                                                        phi_23040_ = 0i;
                                                        loop {
                                                            let _e1960 = phi_23043_;
                                                            let _e1962 = phi_23040_;
                                                            local_123 = _e1960;
                                                            if (_e1962 < _e1953) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1966 = local_42[_e1962][0u];
                                                                let _e1969 = local_42[_e1957][1u];
                                                                let _e1975 = clamp((_e1826 * ((_e1914 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1966, _e1969))), _e1835.xy, _e1835.zw);
                                                                let _e1978 = local_41[_e1962][0u];
                                                                let _e1981 = local_41[_e1957][1u];
                                                                let _e1987 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1975.x, _e1975.y, _e1820).xy, _e1820);
                                                                phi_23043_ = (_e1960 + ((_e1978 * _e1981) * _e1987));
                                                                phi_23040_ = (_e1962 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8765 = local_123;
                                                        phi_23037_ = _e8765;
                                                        phi_23034_ = (_e1957 + 1i);
                                                    }
                                                }
                                                let _e1993 = local_66;
                                                phi_23044_ = (_e1993 * select(0.0069444445f, 0.0625f, _e1917));
                                                break;
                                            }
                                        }
                                        let _e1996 = phi_23044_;
                                        phi_23048_ = _e1996;
                                        break;
                                    }
                                }
                                let _e1998 = phi_23048_;
                                phi_23050_ = _e1998;
                                break;
                            }
                        }
                        let _e2000 = phi_23050_;
                        local_46 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2003 = local_46[_e1733];
                        phi_23076_ = mix(_e1717, _e2000, _e1730);
                        phi_23073_ = mix(_e1721, _e2003, vec3(_e1730));
                    } else {
                        phi_23076_ = mix(_e1717, 1f, _e1730);
                        phi_23073_ = _e1721;
                    }
                    let _e2008 = phi_23076_;
                    let _e2010 = phi_23073_;
                    phi_23075_ = _e2008;
                    phi_23072_ = _e2010;
                }
                let _e2012 = phi_23075_;
                let _e2014 = phi_23072_;
                let _e2017 = global.member_22[3u];
                phi_23078_ = select(vec3<f32>(1f, 1f, 1f), _e2014, vec3((_e2017 > 0.5f)));
                phi_23077_ = _e2012;
                break;
            }
        }
        let _e2022 = phi_23078_;
        let _e2024 = phi_23077_;
        phi_23811_ = _e2024;
        phi_23748_ = (_e1007 * _e2022);
    }
    let _e2027 = phi_23811_;
    let _e2029 = phi_23748_;
    let _e2031 = global.member_5;
    let _e2035 = global.member_4[3u];
    let _e2036 = (_e2031.xyz * _e2035);
    if (_e1012 > 0.5f) {
        phi_23465_ = 1f;
    } else {
        let _e2040 = global_8.member_4[3u];
        if _e414 {
            phi_23376_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e564.x > 0f) {
                let _e2045 = textureSampleGrad(global_27, global_5, _e562, _e560.xy, _e560.zw);
                phi_23376_ = (_e2045 * _e564.x);
            }
            let _e2048 = phi_23376_;
            phi_23462_ = _e2048;
            if (_e564.y > 0f) {
                let _e2053 = textureSampleGrad(global_27, global_5, _e558, _e556.xy, _e556.zw);
                phi_23462_ = (_e2048 + (_e2053 * _e564.y));
            }
            let _e2057 = phi_23462_;
            phi_23463_ = _e2057;
            if (_e564.z > 0f) {
                let _e2062 = textureSampleGrad(global_27, global_5, _e554, _e552.xy, _e552.zw);
                phi_23463_ = (_e2057 + (_e2062 * _e564.z));
            }
            let _e2066 = phi_23463_;
            phi_23464_ = _e2066;
        } else {
            let _e2067 = textureSample(global_27, global_5, _e410);
            phi_23464_ = _e2067;
        }
        let _e2069 = phi_23464_;
        phi_23465_ = (1f + (_e2040 * (_e2069.x - 1f)));
    }
    let _e2075 = phi_23465_;
    phi_23563_ = _e2075;
    if _e1013 {
        let _e2078 = global_8.member_4[3u];
        if _e414 {
            phi_23490_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e564.x > 0f) {
                let _e2083 = textureSampleGrad(global_29, global_5, _e562, _e560.xy, _e560.zw);
                phi_23490_ = (_e2083 * _e564.x);
            }
            let _e2086 = phi_23490_;
            phi_23502_ = _e2086;
            if (_e564.y > 0f) {
                let _e2091 = textureSampleGrad(global_29, global_5, _e558, _e556.xy, _e556.zw);
                phi_23502_ = (_e2086 + (_e2091 * _e564.y));
            }
            let _e2095 = phi_23502_;
            phi_23503_ = _e2095;
            if (_e564.z > 0f) {
                let _e2100 = textureSampleGrad(global_29, global_5, _e554, _e552.xy, _e552.zw);
                phi_23503_ = (_e2095 + (_e2100 * _e564.z));
            }
            let _e2104 = phi_23503_;
            phi_23504_ = _e2104;
        } else {
            let _e2105 = textureSample(global_29, global_5, _e410);
            phi_23504_ = _e2105;
        }
        let _e2107 = phi_23504_;
        phi_23563_ = ((1f + (_e2078 * (_e2107.x - 1f))) * _e1056.w);
    }
    let _e2115 = phi_23563_;
    let _e2117 = global_10[3u];
    let _e2118 = abs(_e2117);
    phi_23825_ = _e2115;
    if (_e2118 > 0f) {
        phi_23825_ = (_e2115 * min(_e2118, 1f));
    }
    let _e2123 = phi_23825_;
    if !(_e1364) {
        let _e2125 = dot(_e1379, _e1383);
        let _e2132 = global_8.member_1[3u];
        let _e2136 = global_8.member_1[2u];
        let _e2143 = global.member_29[0u];
        if (_e2143 > 0.5f) {
            let _e2146 = global.member_29;
            let _e2153 = ((_e2146.z * _e1379.x) - (_e2146.w * _e1379.z));
            let _e2157 = ((_e2146.w * _e1379.x) + (_e2146.z * _e1379.z));
            let _e2161 = (1.092548f * _e2153);
            local_40 = array<f32, 9>(0.282095f, (0.488603f * _e1379.y), (0.488603f * _e2157), (0.488603f * _e2153), (_e2161 * _e1379.y), ((1.092548f * _e1379.y) * _e2157), (0.315392f * (((3f * _e2157) * _e2157) - 1f)), (_e2161 * _e2157), (0.546274f * ((_e2153 * _e2153) - (_e1379.y * _e1379.y))));
            phi_24525_ = vec3<f32>(0f, 0f, 0f);
            phi_24524_ = 0i;
            loop {
                let _e2176 = phi_24525_;
                let _e2178 = phi_24524_;
                local_67 = _e2176;
                if (_e2178 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2182 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e2178, 0i)), 0i);
                    let _e2185 = local_40[_e2178];
                    phi_24525_ = (_e2176 + (_e2182.xyz * _e2185));
                    phi_24524_ = (_e2178 + 1i);
                }
            }
            let _e2190 = local_67;
            let _e2194 = global.member_29[1u];
            phi_24526_ = (max(_e2190, vec3<f32>(0f, 0f, 0f)) * _e2194);
        } else {
            let _e2197 = global.member_9;
            let _e2200 = global.member_8;
            let _e2209 = global.member_8[3u];
            phi_24526_ = (mix(_e2197.xyz, _e2200.xyz, vec3(((_e1379.y * 0.5f) + 0.5f))) * _e2209);
        }
        let _e2212 = phi_24526_;
        let _e2218 = ((_e2029 * ((_e2212 * _e2123) + ((_e2036 * max(_e2125, 0f)) * _e2027))) + ((_e2036 * ((pow(max(dot(_e1379, _e1391), 0f), _e2132) * _e2136) * step(0f, _e2125))) * _e2027));
        let _e2221 = global.member_13[3u];
        phi_24535_ = _e2218;
        if (_e2221 > 0.5f) {
            let _e2224 = global.member_11;
            let _e2229 = global.member_11[3u];
            let _e2231 = global_3;
            let _e2232 = _e2231.xy;
            let _e2234 = global.member_12;
            let _e2239 = global.member_13;
            let _e2242 = clamp(floor((_e2232 * _e2234.xy)), vec2<f32>(0f, 0f), (_e2239.xy - vec2<f32>(1f, 1f)));
            let _e2247 = global.member_12[2u];
            let _e2251 = global.member_12[3u];
            let _e2256 = global.member_13[2u];
            let _e2261 = global.member_13[1u];
            let _e2267 = global.member_13[0u];
            let _e2271 = u32(((((clamp(floor(((log2(max((dot(_e2224.xyz, _e1387) + _e2229), 0.000001f)) * _e2247) + _e2251)), 0f, (_e2256 - 1f)) * _e2261) + _e2242.y) * _e2267) + _e2242.x));
            let _e2278 = global_20.member[(_e2271 >> bitcast<u32>(2i))][(_e2271 & 3u)];
            let _e2279 = (_e2278 & 65535u);
            phi_24536_ = _e2218;
            phi_24533_ = _e2279;
            loop {
                let _e2283 = phi_24536_;
                let _e2285 = phi_24533_;
                local_127 = _e2283;
                if (_e2285 < (_e2279 + (_e2278 >> bitcast<u32>(16i)))) {
                    let _e2288 = (_e2285 / 3u);
                    let _e2295 = global_21.member[(_e2288 >> bitcast<u32>(2i))][(_e2288 & 3u)];
                    let _e2301 = ((_e2295 >> bitcast<u32>(((_e2285 - (_e2288 * 3u)) * 10u))) & 1023u);
                    let _e2304 = global_16.member[_e2301];
                    let _e2306 = (_e2304.xyz - _e1387);
                    let _e2307 = dot(_e2306, _e2306);
                    let _e2309 = (_e2307 * _e2304.w);
                    let _e2312 = clamp((1f - (_e2309 * _e2309)), 0f, 1f);
                    let _e2315 = (_e2306 * inverseSqrt(max(_e2307, 0.00000001f)));
                    let _e2318 = global_18.member[_e2301];
                    let _e2321 = global_19.member[_e2301];
                    let _e2329 = clamp(((dot(-(_e2315), _e2321.xyz) * _e2318.w) + _e2321.w), 0f, 1f);
                    let _e2336 = (_e2318.xyz * ((((_e2312 * _e2312) * _e2329) * _e2329) / max(_e2307, 0.0001f)));
                    phi_25029_ = _e2336;
                    if _e1397 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2340 = global.member_21[2u];
                                let _e2341 = u32(_e2340);
                                if (_e2301 < _e2341) {
                                    let _e2345 = global.member_26[_e2301];
                                    let _e2348 = global.member_15[_e2301];
                                    let _e2357 = (_e2345.z * max((_e2348 * vec4<f32>(_e1387.x, _e1387.y, _e1387.z, 1f)).w, 0f));
                                    let _e2360 = global.member_25[0u];
                                    let _e2366 = global.member_25[1u];
                                    let _e2369 = ((_e1387 + (_e1394 * (_e2357 * _e2360))) + (_e2315 * (_e2357 * _e2366)));
                                    let _e2374 = (_e2348 * vec4<f32>(_e2369.x, _e2369.y, _e2369.z, 1f));
                                    if (_e2374.w <= 0f) {
                                        phi_24963_ = 1f;
                                        break;
                                    }
                                    let _e2379 = (_e2374.xyz / vec3(_e2374.w));
                                    let _e2381 = (_e2379.x < 0f);
                                    phi_9405_ = _e2381;
                                    if !(_e2381) {
                                        phi_9405_ = (_e2379.x > 1f);
                                    }
                                    let _e2385 = phi_9405_;
                                    phi_9412_ = _e2385;
                                    if !(_e2385) {
                                        phi_9412_ = (_e2379.y < 0f);
                                    }
                                    let _e2390 = phi_9412_;
                                    phi_9419_ = _e2390;
                                    if !(_e2390) {
                                        phi_9419_ = (_e2379.y > 1f);
                                    }
                                    let _e2395 = phi_9419_;
                                    phi_9426_ = _e2395;
                                    if !(_e2395) {
                                        phi_9426_ = (_e2379.z > 1f);
                                    }
                                    let _e2400 = phi_9426_;
                                    if _e2400 {
                                        phi_24963_ = 1f;
                                        break;
                                    }
                                    let _e2403 = _e2345.xy;
                                    let _e2405 = global.member_23;
                                    let _e2406 = _e2405.zw;
                                    let _e2409 = global.member_25[3u];
                                    let _e2411 = (_e2403 + (_e2379.xy * _e2406));
                                    let _e2413 = global.member_22;
                                    let _e2414 = _e2413.xy;
                                    let _e2415 = (_e2414 * 0.5f);
                                    let _e2416 = (_e2403 + _e2415);
                                    let _e2418 = ((_e2403 + _e2406) - _e2415);
                                    let _e2423 = vec4<f32>(_e2416.x, _e2416.y, _e2418.x, _e2418.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2427 = global.member_25[2u];
                                            let _e2428 = i32(_e2427);
                                            if (_e2428 > 0i) {
                                                let _e2435 = (fract((52.982918f * fract(dot(_e2232, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_24962_ = vec2<f32>(cos(_e2435), sin(_e2435));
                                                phi_24960_ = 0f;
                                                phi_24959_ = 0f;
                                                phi_24958_ = 0i;
                                                loop {
                                                    let _e2442 = phi_24962_;
                                                    let _e2444 = phi_24960_;
                                                    let _e2446 = phi_24959_;
                                                    let _e2448 = phi_24958_;
                                                    local_68 = _e2446;
                                                    local_69 = _e2444;
                                                    if (_e2448 < _e2428) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2452 = ((f32(_e2448) + 0.5f) * (1f / f32(_e2428)));
                                                        let _e2456 = (1f - (0.5f * _e2452));
                                                        let _e2461 = clamp((_e2411 + ((_e2442 * sqrt(_e2452)) * (_e2414 * _e2409))), _e2423.xy, _e2423.zw);
                                                        let _e2466 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2461.x, _e2461.y, _e2379.z).xy, _e2379.z);
                                                        phi_24962_ = vec2<f32>(((_e2442.x * -0.7373688f) - (_e2442.y * 0.6754903f)), ((_e2442.x * 0.6754903f) + (_e2442.y * -0.7373688f)));
                                                        phi_24960_ = (_e2444 + _e2456);
                                                        phi_24959_ = (_e2446 + (_e2456 * _e2466));
                                                        phi_24958_ = (_e2448 + 1i);
                                                    }
                                                }
                                                let _e2481 = local_68;
                                                let _e2483 = local_69;
                                                phi_24961_ = (_e2481 / _e2483);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2488 = global.member_22[2u];
                                                    let _e2489 = i32(_e2488);
                                                    if (_e2489 <= 0i) {
                                                        let _e2493 = clamp(_e2411, _e2423.xy, _e2423.zw);
                                                        let _e2498 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2493.x, _e2493.y, _e2379.z).xy, _e2379.z);
                                                        phi_24957_ = _e2498;
                                                        break;
                                                    }
                                                    let _e2500 = ((_e2411 / _e2414) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2501 = floor(_e2500);
                                                    let _e2502 = (_e2500 - _e2501);
                                                    let _e2504 = (_e2489 == 1i);
                                                    if _e2504 {
                                                        let _e2505 = (_e2502 * 2f);
                                                        local_36[0i] = (vec2<f32>(3f, 3f) - _e2505);
                                                        local_36[1i] = (vec2<f32>(1f, 1f) + _e2505);
                                                        let _e2511 = local_36[0i];
                                                        local_37[0i] = (((vec2<f32>(2f, 2f) - _e2502) / _e2511) - vec2<f32>(1f, 1f));
                                                        let _e2515 = local_36[1i];
                                                        local_37[1i] = ((_e2502 / _e2515) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2519 = (_e2502 * 3f);
                                                        local_36[0i] = (vec2<f32>(4f, 4f) - _e2519);
                                                        local_36[1i] = vec2<f32>(7f, 7f);
                                                        local_36[2i] = (vec2<f32>(1f, 1f) + _e2519);
                                                        let _e2527 = local_36[0i];
                                                        local_37[0i] = (((vec2<f32>(3f, 3f) - (_e2502 * 2f)) / _e2527) - vec2<f32>(2f, 2f));
                                                        let _e2532 = local_36[1i];
                                                        local_37[1i] = ((vec2<f32>(3f, 3f) + _e2502) / _e2532);
                                                        let _e2535 = local_36[2i];
                                                        local_37[2i] = ((_e2502 / _e2535) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2540 = select(3i, 2i, _e2504);
                                                    phi_24950_ = 0f;
                                                    phi_24947_ = 0i;
                                                    loop {
                                                        let _e2542 = phi_24950_;
                                                        let _e2544 = phi_24947_;
                                                        local_70 = _e2542;
                                                        if (_e2544 < _e2540) {
                                                            phi_24956_ = _e2542;
                                                            phi_24953_ = 0i;
                                                            loop {
                                                                let _e2547 = phi_24956_;
                                                                let _e2549 = phi_24953_;
                                                                local_125 = _e2547;
                                                                if (_e2549 < _e2540) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2553 = local_37[_e2549][0u];
                                                                    let _e2556 = local_37[_e2544][1u];
                                                                    let _e2562 = clamp((_e2414 * ((_e2501 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2553, _e2556))), _e2423.xy, _e2423.zw);
                                                                    let _e2565 = local_36[_e2549][0u];
                                                                    let _e2568 = local_36[_e2544][1u];
                                                                    let _e2574 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2562.x, _e2562.y, _e2379.z).xy, _e2379.z);
                                                                    phi_24956_ = (_e2547 + ((_e2565 * _e2568) * _e2574));
                                                                    phi_24953_ = (_e2549 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e8812 = local_125;
                                                            phi_24950_ = _e8812;
                                                            phi_24947_ = (_e2544 + 1i);
                                                        }
                                                    }
                                                    let _e2580 = local_70;
                                                    phi_24957_ = (_e2580 * select(0.0069444445f, 0.0625f, _e2504));
                                                    break;
                                                }
                                            }
                                            let _e2583 = phi_24957_;
                                            phi_24961_ = _e2583;
                                            break;
                                        }
                                    }
                                    let _e2585 = phi_24961_;
                                    phi_24963_ = _e2585;
                                    break;
                                }
                                let _e2586 = (_e2301 - _e2341);
                                let _e2589 = global.member_21[3u];
                                if (_e2586 >= u32(_e2589)) {
                                    phi_24963_ = 1f;
                                    break;
                                }
                                let _e2594 = global.member_27[_e2586];
                                let _e2597 = global.member_28[_e2586];
                                let _e2599 = _e2594.xyz;
                                let _e2602 = (_e2594.w * length((_e1387 - _e2599)));
                                let _e2605 = global.member_25[0u];
                                let _e2611 = global.member_25[1u];
                                let _e2615 = (((_e1387 + (_e1394 * (_e2602 * _e2605))) + (_e2315 * (_e2602 * _e2611))) - _e2599);
                                let _e2616 = abs(_e2615);
                                let _e2619 = (_e2616.x >= _e2616.y);
                                phi_9498_ = _e2619;
                                if _e2619 {
                                    phi_9498_ = (_e2616.x >= _e2616.z);
                                }
                                let _e2623 = phi_9498_;
                                if _e2623 {
                                    phi_24929_ = select(1i, 0i, (_e2615.x > 0f));
                                    phi_24927_ = _e2616.x;
                                } else {
                                    let _e2628 = (_e2616.y >= _e2616.z);
                                    if _e2628 {
                                        phi_24930_ = select(3i, 2i, (_e2615.y > 0f));
                                    } else {
                                        phi_24930_ = select(5i, 4i, (_e2615.z > 0f));
                                    }
                                    let _e2636 = phi_24930_;
                                    phi_24929_ = _e2636;
                                    phi_24927_ = select(_e2616.z, _e2616.y, _e2628);
                                }
                                let _e2639 = phi_24929_;
                                let _e2641 = phi_24927_;
                                if (_e2641 <= 0f) {
                                    phi_24963_ = 1f;
                                    break;
                                }
                                local_38 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2644 = local_38[_e2639];
                                local_39 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2647 = local_39[_e2639];
                                let _e2652 = global.member_24[2u];
                                let _e2655 = (vec2<f32>(dot(_e2615, _e2644), dot(_e2615, _e2647)) / vec2((_e2641 * _e2652)));
                                let _e2659 = (_e2597.z + (_e2597.w / _e2641));
                                if (_e2659 > 1f) {
                                    phi_24963_ = 1f;
                                    break;
                                }
                                let _e2674 = global.member_24;
                                let _e2675 = _e2674.xy;
                                let _e2677 = (_e2597.xy + (vec2<f32>(f32((_e2639 - (i32(floor((f32(_e2639) / f32(3i)))) * 3i))), f32((_e2639 / 3i))) * _e2675));
                                let _e2687 = global.member_25[3u];
                                let _e2689 = (_e2677 + (vec2<f32>((0.5f + (0.5f * _e2655.x)), (0.5f - (0.5f * _e2655.y))) * _e2675));
                                let _e2691 = global.member_22;
                                let _e2692 = _e2691.xy;
                                let _e2693 = (_e2692 * 0.5f);
                                let _e2694 = (_e2677 + _e2693);
                                let _e2696 = ((_e2677 + _e2675) - _e2693);
                                let _e2701 = vec4<f32>(_e2694.x, _e2694.y, _e2696.x, _e2696.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2705 = global.member_25[2u];
                                        let _e2706 = i32(_e2705);
                                        if (_e2706 > 0i) {
                                            let _e2713 = (fract((52.982918f * fract(dot(_e2232, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_24946_ = vec2<f32>(cos(_e2713), sin(_e2713));
                                            phi_24944_ = 0f;
                                            phi_24943_ = 0f;
                                            phi_24942_ = 0i;
                                            loop {
                                                let _e2720 = phi_24946_;
                                                let _e2722 = phi_24944_;
                                                let _e2724 = phi_24943_;
                                                let _e2726 = phi_24942_;
                                                local_71 = _e2724;
                                                local_72 = _e2722;
                                                if (_e2726 < _e2706) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2730 = ((f32(_e2726) + 0.5f) * (1f / f32(_e2706)));
                                                    let _e2734 = (1f - (0.5f * _e2730));
                                                    let _e2739 = clamp((_e2689 + ((_e2720 * sqrt(_e2730)) * (_e2692 * _e2687))), _e2701.xy, _e2701.zw);
                                                    let _e2744 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2739.x, _e2739.y, _e2659).xy, _e2659);
                                                    phi_24946_ = vec2<f32>(((_e2720.x * -0.7373688f) - (_e2720.y * 0.6754903f)), ((_e2720.x * 0.6754903f) + (_e2720.y * -0.7373688f)));
                                                    phi_24944_ = (_e2722 + _e2734);
                                                    phi_24943_ = (_e2724 + (_e2734 * _e2744));
                                                    phi_24942_ = (_e2726 + 1i);
                                                }
                                            }
                                            let _e2759 = local_71;
                                            let _e2761 = local_72;
                                            phi_24945_ = (_e2759 / _e2761);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2766 = global.member_22[2u];
                                                let _e2767 = i32(_e2766);
                                                if (_e2767 <= 0i) {
                                                    let _e2771 = clamp(_e2689, _e2701.xy, _e2701.zw);
                                                    let _e2776 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2771.x, _e2771.y, _e2659).xy, _e2659);
                                                    phi_24941_ = _e2776;
                                                    break;
                                                }
                                                let _e2778 = ((_e2689 / _e2692) + vec2<f32>(0.5f, 0.5f));
                                                let _e2779 = floor(_e2778);
                                                let _e2780 = (_e2778 - _e2779);
                                                let _e2782 = (_e2767 == 1i);
                                                if _e2782 {
                                                    let _e2783 = (_e2780 * 2f);
                                                    local_34[0i] = (vec2<f32>(3f, 3f) - _e2783);
                                                    local_34[1i] = (vec2<f32>(1f, 1f) + _e2783);
                                                    let _e2789 = local_34[0i];
                                                    local_35[0i] = (((vec2<f32>(2f, 2f) - _e2780) / _e2789) - vec2<f32>(1f, 1f));
                                                    let _e2793 = local_34[1i];
                                                    local_35[1i] = ((_e2780 / _e2793) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2797 = (_e2780 * 3f);
                                                    local_34[0i] = (vec2<f32>(4f, 4f) - _e2797);
                                                    local_34[1i] = vec2<f32>(7f, 7f);
                                                    local_34[2i] = (vec2<f32>(1f, 1f) + _e2797);
                                                    let _e2805 = local_34[0i];
                                                    local_35[0i] = (((vec2<f32>(3f, 3f) - (_e2780 * 2f)) / _e2805) - vec2<f32>(2f, 2f));
                                                    let _e2810 = local_34[1i];
                                                    local_35[1i] = ((vec2<f32>(3f, 3f) + _e2780) / _e2810);
                                                    let _e2813 = local_34[2i];
                                                    local_35[2i] = ((_e2780 / _e2813) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2818 = select(3i, 2i, _e2782);
                                                phi_24934_ = 0f;
                                                phi_24931_ = 0i;
                                                loop {
                                                    let _e2820 = phi_24934_;
                                                    let _e2822 = phi_24931_;
                                                    local_73 = _e2820;
                                                    if (_e2822 < _e2818) {
                                                        phi_24940_ = _e2820;
                                                        phi_24937_ = 0i;
                                                        loop {
                                                            let _e2825 = phi_24940_;
                                                            let _e2827 = phi_24937_;
                                                            local_126 = _e2825;
                                                            if (_e2827 < _e2818) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2831 = local_35[_e2827][0u];
                                                                let _e2834 = local_35[_e2822][1u];
                                                                let _e2840 = clamp((_e2692 * ((_e2779 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2831, _e2834))), _e2701.xy, _e2701.zw);
                                                                let _e2843 = local_34[_e2827][0u];
                                                                let _e2846 = local_34[_e2822][1u];
                                                                let _e2852 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2840.x, _e2840.y, _e2659).xy, _e2659);
                                                                phi_24940_ = (_e2825 + ((_e2843 * _e2846) * _e2852));
                                                                phi_24937_ = (_e2827 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8831 = local_126;
                                                        phi_24934_ = _e8831;
                                                        phi_24931_ = (_e2822 + 1i);
                                                    }
                                                }
                                                let _e2858 = local_73;
                                                phi_24941_ = (_e2858 * select(0.0069444445f, 0.0625f, _e2782));
                                                break;
                                            }
                                        }
                                        let _e2861 = phi_24941_;
                                        phi_24945_ = _e2861;
                                        break;
                                    }
                                }
                                let _e2863 = phi_24945_;
                                phi_24963_ = _e2863;
                                break;
                            }
                        }
                        let _e2865 = phi_24963_;
                        phi_25029_ = (_e2336 * _e2865);
                    }
                    let _e2868 = phi_25029_;
                    let _e2869 = dot(_e1379, _e2315);
                    local_124 = (_e2283 + (((_e2029 * max(_e2869, 0f)) * _e2868) + (_e2868 * ((pow(max(dot(_e1379, normalize((_e2315 + _e1389))), 0f), _e2132) * _e2136) * step(0f, _e2869)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8798 = local_124;
                    phi_24536_ = _e8798;
                    phi_24533_ = (_e2285 + bitcast<u32>(1i));
                }
            }
            let _e8842 = local_127;
            phi_24535_ = _e8842;
        }
        let _e2887 = phi_24535_;
        phi_24692_ = vec3<f32>(0f, 0f, 0f);
        phi_24534_ = _e2887;
    } else {
        if _e414 {
            phi_23593_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e564.x > 0f) {
                let _e2892 = textureSampleGrad(global_29, global_5, _e562, _e560.xy, _e560.zw);
                phi_23593_ = (_e2892 * _e564.x);
            }
            let _e2895 = phi_23593_;
            phi_23607_ = _e2895;
            if (_e564.y > 0f) {
                let _e2900 = textureSampleGrad(global_29, global_5, _e558, _e556.xy, _e556.zw);
                phi_23607_ = (_e2895 + (_e2900 * _e564.y));
            }
            let _e2904 = phi_23607_;
            phi_23608_ = _e2904;
            if (_e564.z > 0f) {
                let _e2909 = textureSampleGrad(global_29, global_5, _e554, _e552.xy, _e552.zw);
                phi_23608_ = (_e2904 + (_e2909 * _e564.z));
            }
            let _e2913 = phi_23608_;
            phi_23609_ = _e2913;
        } else {
            let _e2914 = textureSample(global_29, global_5, _e410);
            phi_23609_ = _e2914;
        }
        let _e2916 = phi_23609_;
        let _e2919 = global_8.member_4[0u];
        let _e2922 = clamp((_e2919 * _e2916.z), 0f, 1f);
        let _e2925 = global_8.member_4[1u];
        let _e2928 = clamp((_e2925 * _e2916.y), 0.045f, 1f);
        phi_23827_ = _e2922;
        phi_23826_ = _e2928;
        if (_e1005 > 0f) {
            phi_23827_ = mix(_e2922, _e1003.y, _e1005);
            phi_23826_ = mix(_e2928, max(_e1003.x, 0.045f), _e1005);
        }
        let _e2936 = phi_23827_;
        let _e2938 = phi_23826_;
        let _e2941 = global_22.member_1[2u];
        if (_e2941 > 0.5f) {
            let _e2944 = ((_e396 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e2945 = length(_e2944);
            let _e2948 = global_22.member_4[3u];
            let _e2951 = global_22.member_5[3u];
            let _e2952 = (_e2945 > 1f);
            if _e2952 {
                phi_24426_ = (_e2944 / vec2(_e2945));
            } else {
                phi_24426_ = _e2944;
            }
            let _e2956 = phi_24426_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e2960 = asin(min(length(_e2956), 1f));
                    let _e2962 = asin(clamp(_e2948, 0.05f, 0.95f));
                    let _e2964 = min((_e2960 / _e2962), 1f);
                    let _e2966 = (1f - (_e2964 * _e2964));
                    let _e2972 = atan2(_e2956.y, (_e2956.x + 0.000000001f));
                    let _e2973 = sin(_e2960);
                    let _e2974 = cos(_e2972);
                    let _e2976 = sin(_e2972);
                    let _e2978 = cos(_e2960);
                    let _e2979 = vec3<f32>((_e2973 * _e2974), (_e2973 * _e2976), _e2978);
                    let _e2980 = (1f + ((0.08f * _e2966) * _e2966));
                    let _e2981 = (_e2979 * _e2980);
                    local_74 = _e2981;
                    local_75 = _e2981;
                    local_76 = _e2981;
                    local_77 = _e2981;
                    if (_e2960 >= _e2962) {
                        phi_24427_ = _e2979;
                        break;
                    }
                    phi_24427_ = normalize((_e2979 + ((vec3<f32>((_e2978 * _e2974), (_e2978 * _e2976), -(_e2973)) * (((0.32f * _e2964) * _e2966) / _e2962)) / vec3(_e2980))));
                    break;
                }
            }
            let _e2996 = phi_24427_;
            phi_24428_ = _e2996;
            if _e2952 {
                phi_24428_ = vec3<f32>(_e2996.x, _e2996.y, -(_e2996.z));
            }
            let _e3003 = phi_24428_;
            let _e3004 = global_10;
            let _e3005 = _e3004.xyz;
            if (dot(_e3005, _e3005) < 0.000000000001f) {
                let _e3010 = normalize((cross(_e1394, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_24433_ = _e1394;
                phi_24432_ = _e3010;
                phi_24431_ = cross(_e3010, _e1394);
            } else {
                let _e3012 = normalize(_e3005);
                let _e3015 = (_e1394 - (_e3012 * _e3003.x));
                let _e3016 = length(_e3015);
                let _e3017 = _e3003.yz;
                let _e3021 = (_e3017 / vec2(max(length(_e3017), 0.000001f)));
                if (_e3016 > 0.000001f) {
                    phi_24429_ = (_e3015 / vec3(_e3016));
                } else {
                    phi_24429_ = _e1394;
                }
                let _e3026 = phi_24429_;
                let _e3027 = cross(_e3012, _e3026);
                phi_24433_ = ((_e3026 * _e3021.y) + (_e3027 * _e3021.x));
                phi_24432_ = ((_e3026 * _e3021.x) - (_e3027 * _e3021.y));
                phi_24431_ = _e3012;
            }
            let _e3037 = phi_24433_;
            let _e3039 = phi_24432_;
            let _e3041 = phi_24431_;
            let _e3048 = global_22.member_6[2u];
            let _e3049 = (1.08f - _e3048);
            let _e3050 = (_e2945 < 1f);
            phi_10596_ = _e3050;
            if _e3050 {
                let _e3052 = local_74;
                phi_10596_ = (_e3052.z > _e3049);
            }
            let _e3056 = phi_10596_;
            if _e3056 {
                let _e3058 = refract(-(vec3<f32>(dot(_e1389, _e3041), dot(_e1389, _e3039), dot(_e1389, _e3037))), _e3003, 0.74850297f);
                phi_24437_ = _e2944;
                if (_e3058.z < -0.001f) {
                    let _e3062 = local_75;
                    let _e3068 = local_77;
                    phi_24437_ = (_e3062.xy + (_e3058.xy * ((_e3049 - _e3068.z) / _e3058.z)));
                }
                let _e3075 = phi_24437_;
                let _e3078 = length(_e3075);
                let _e3079 = smoothstep((_e2948 - 0.035f), (_e2948 + 0.015f), _e3078);
                let _e3081 = global_22.member_4;
                let _e3082 = _e3081.xyz;
                let _e3083 = (_e3078 / _e2948);
                let _e3087 = atan2(_e3075.y, (_e3075.x + 0.000000001f));
                let _e3090 = vec2<f32>(cos(_e3087), sin(_e3087));
                let _e3091 = (_e3090 * 26f);
                let _e3095 = vec3<f32>(_e3091.x, _e3091.y, (_e3083 * 2.2f));
                let _e3096 = floor(_e3095);
                let _e3097 = (_e3095 - _e3096);
                let _e3101 = ((_e3097 * _e3097) * (vec3<f32>(3f, 3f, 3f) - (_e3097 * 2f)));
                let _e3103 = bitcast<vec3<u32>>(vec3<i32>(_e3096));
                let _e3112 = ((((_e3103.x * 1597334677u) ^ (_e3103.y * 3812015801u)) ^ (_e3103.z * 2798796415u)) * 1597334677u);
                let _e3121 = bitcast<vec3<u32>>(vec3<i32>((_e3096 + vec3<f32>(1f, 0f, 0f))));
                let _e3130 = ((((_e3121.x * 1597334677u) ^ (_e3121.y * 3812015801u)) ^ (_e3121.z * 2798796415u)) * 1597334677u);
                let _e3141 = bitcast<vec3<u32>>(vec3<i32>((_e3096 + vec3<f32>(0f, 1f, 0f))));
                let _e3150 = ((((_e3141.x * 1597334677u) ^ (_e3141.y * 3812015801u)) ^ (_e3141.z * 2798796415u)) * 1597334677u);
                let _e3159 = bitcast<vec3<u32>>(vec3<i32>((_e3096 + vec3<f32>(1f, 1f, 0f))));
                let _e3168 = ((((_e3159.x * 1597334677u) ^ (_e3159.y * 3812015801u)) ^ (_e3159.z * 2798796415u)) * 1597334677u);
                let _e3180 = bitcast<vec3<u32>>(vec3<i32>((_e3096 + vec3<f32>(0f, 0f, 1f))));
                let _e3189 = ((((_e3180.x * 1597334677u) ^ (_e3180.y * 3812015801u)) ^ (_e3180.z * 2798796415u)) * 1597334677u);
                let _e3198 = bitcast<vec3<u32>>(vec3<i32>((_e3096 + vec3<f32>(1f, 0f, 1f))));
                let _e3207 = ((((_e3198.x * 1597334677u) ^ (_e3198.y * 3812015801u)) ^ (_e3198.z * 2798796415u)) * 1597334677u);
                let _e3217 = bitcast<vec3<u32>>(vec3<i32>((_e3096 + vec3<f32>(0f, 1f, 1f))));
                let _e3226 = ((((_e3217.x * 1597334677u) ^ (_e3217.y * 3812015801u)) ^ (_e3217.z * 2798796415u)) * 1597334677u);
                let _e3235 = bitcast<vec3<u32>>(vec3<i32>((_e3096 + vec3<f32>(1f, 1f, 1f))));
                let _e3244 = ((((_e3235.x * 1597334677u) ^ (_e3235.y * 3812015801u)) ^ (_e3235.z * 2798796415u)) * 1597334677u);
                let _e3256 = (_e3090 * 61f);
                let _e3261 = vec3<f32>(_e3256.x, _e3256.y, ((_e3083 * 4f) + 7f));
                let _e3262 = floor(_e3261);
                let _e3263 = (_e3261 - _e3262);
                let _e3267 = ((_e3263 * _e3263) * (vec3<f32>(3f, 3f, 3f) - (_e3263 * 2f)));
                let _e3269 = bitcast<vec3<u32>>(vec3<i32>(_e3262));
                let _e3278 = ((((_e3269.x * 1597334677u) ^ (_e3269.y * 3812015801u)) ^ (_e3269.z * 2798796415u)) * 1597334677u);
                let _e3287 = bitcast<vec3<u32>>(vec3<i32>((_e3262 + vec3<f32>(1f, 0f, 0f))));
                let _e3296 = ((((_e3287.x * 1597334677u) ^ (_e3287.y * 3812015801u)) ^ (_e3287.z * 2798796415u)) * 1597334677u);
                let _e3307 = bitcast<vec3<u32>>(vec3<i32>((_e3262 + vec3<f32>(0f, 1f, 0f))));
                let _e3316 = ((((_e3307.x * 1597334677u) ^ (_e3307.y * 3812015801u)) ^ (_e3307.z * 2798796415u)) * 1597334677u);
                let _e3325 = bitcast<vec3<u32>>(vec3<i32>((_e3262 + vec3<f32>(1f, 1f, 0f))));
                let _e3334 = ((((_e3325.x * 1597334677u) ^ (_e3325.y * 3812015801u)) ^ (_e3325.z * 2798796415u)) * 1597334677u);
                let _e3346 = bitcast<vec3<u32>>(vec3<i32>((_e3262 + vec3<f32>(0f, 0f, 1f))));
                let _e3355 = ((((_e3346.x * 1597334677u) ^ (_e3346.y * 3812015801u)) ^ (_e3346.z * 2798796415u)) * 1597334677u);
                let _e3364 = bitcast<vec3<u32>>(vec3<i32>((_e3262 + vec3<f32>(1f, 0f, 1f))));
                let _e3373 = ((((_e3364.x * 1597334677u) ^ (_e3364.y * 3812015801u)) ^ (_e3364.z * 2798796415u)) * 1597334677u);
                let _e3383 = bitcast<vec3<u32>>(vec3<i32>((_e3262 + vec3<f32>(0f, 1f, 1f))));
                let _e3392 = ((((_e3383.x * 1597334677u) ^ (_e3383.y * 3812015801u)) ^ (_e3383.z * 2798796415u)) * 1597334677u);
                let _e3401 = bitcast<vec3<u32>>(vec3<i32>((_e3262 + vec3<f32>(1f, 1f, 1f))));
                let _e3410 = ((((_e3401.x * 1597334677u) ^ (_e3401.y * 3812015801u)) ^ (_e3401.z * 2798796415u)) * 1597334677u);
                let _e3423 = (_e3090 * 9f);
                let _e3428 = vec3<f32>(_e3423.x, _e3423.y, ((_e3083 * 7f) + 3f));
                let _e3429 = floor(_e3428);
                let _e3430 = (_e3428 - _e3429);
                let _e3434 = ((_e3430 * _e3430) * (vec3<f32>(3f, 3f, 3f) - (_e3430 * 2f)));
                let _e3436 = bitcast<vec3<u32>>(vec3<i32>(_e3429));
                let _e3445 = ((((_e3436.x * 1597334677u) ^ (_e3436.y * 3812015801u)) ^ (_e3436.z * 2798796415u)) * 1597334677u);
                let _e3454 = bitcast<vec3<u32>>(vec3<i32>((_e3429 + vec3<f32>(1f, 0f, 0f))));
                let _e3463 = ((((_e3454.x * 1597334677u) ^ (_e3454.y * 3812015801u)) ^ (_e3454.z * 2798796415u)) * 1597334677u);
                let _e3474 = bitcast<vec3<u32>>(vec3<i32>((_e3429 + vec3<f32>(0f, 1f, 0f))));
                let _e3483 = ((((_e3474.x * 1597334677u) ^ (_e3474.y * 3812015801u)) ^ (_e3474.z * 2798796415u)) * 1597334677u);
                let _e3492 = bitcast<vec3<u32>>(vec3<i32>((_e3429 + vec3<f32>(1f, 1f, 0f))));
                let _e3501 = ((((_e3492.x * 1597334677u) ^ (_e3492.y * 3812015801u)) ^ (_e3492.z * 2798796415u)) * 1597334677u);
                let _e3513 = bitcast<vec3<u32>>(vec3<i32>((_e3429 + vec3<f32>(0f, 0f, 1f))));
                let _e3522 = ((((_e3513.x * 1597334677u) ^ (_e3513.y * 3812015801u)) ^ (_e3513.z * 2798796415u)) * 1597334677u);
                let _e3531 = bitcast<vec3<u32>>(vec3<i32>((_e3429 + vec3<f32>(1f, 0f, 1f))));
                let _e3540 = ((((_e3531.x * 1597334677u) ^ (_e3531.y * 3812015801u)) ^ (_e3531.z * 2798796415u)) * 1597334677u);
                let _e3550 = bitcast<vec3<u32>>(vec3<i32>((_e3429 + vec3<f32>(0f, 1f, 1f))));
                let _e3559 = ((((_e3550.x * 1597334677u) ^ (_e3550.y * 3812015801u)) ^ (_e3550.z * 2798796415u)) * 1597334677u);
                let _e3568 = bitcast<vec3<u32>>(vec3<i32>((_e3429 + vec3<f32>(1f, 1f, 1f))));
                let _e3577 = ((((_e3568.x * 1597334677u) ^ (_e3568.y * 3812015801u)) ^ (_e3568.z * 2798796415u)) * 1597334677u);
                let _e3607 = global_22.member_6[0u];
                let _e3619 = global_22.member_5;
                let _e3627 = (_e2944 / vec2(max(_e2945, 0.0001f)));
                let _e3628 = (_e3627 * 6f);
                let _e3633 = vec3<f32>(_e3628.x, _e3628.y, ((_e2945 * 2.2f) + 1.7f));
                let _e3634 = floor(_e3633);
                let _e3635 = (_e3633 - _e3634);
                let _e3639 = ((_e3635 * _e3635) * (vec3<f32>(3f, 3f, 3f) - (_e3635 * 2f)));
                let _e3641 = bitcast<vec3<u32>>(vec3<i32>(_e3634));
                let _e3650 = ((((_e3641.x * 1597334677u) ^ (_e3641.y * 3812015801u)) ^ (_e3641.z * 2798796415u)) * 1597334677u);
                let _e3659 = bitcast<vec3<u32>>(vec3<i32>((_e3634 + vec3<f32>(1f, 0f, 0f))));
                let _e3668 = ((((_e3659.x * 1597334677u) ^ (_e3659.y * 3812015801u)) ^ (_e3659.z * 2798796415u)) * 1597334677u);
                let _e3679 = bitcast<vec3<u32>>(vec3<i32>((_e3634 + vec3<f32>(0f, 1f, 0f))));
                let _e3688 = ((((_e3679.x * 1597334677u) ^ (_e3679.y * 3812015801u)) ^ (_e3679.z * 2798796415u)) * 1597334677u);
                let _e3697 = bitcast<vec3<u32>>(vec3<i32>((_e3634 + vec3<f32>(1f, 1f, 0f))));
                let _e3706 = ((((_e3697.x * 1597334677u) ^ (_e3697.y * 3812015801u)) ^ (_e3697.z * 2798796415u)) * 1597334677u);
                let _e3718 = bitcast<vec3<u32>>(vec3<i32>((_e3634 + vec3<f32>(0f, 0f, 1f))));
                let _e3727 = ((((_e3718.x * 1597334677u) ^ (_e3718.y * 3812015801u)) ^ (_e3718.z * 2798796415u)) * 1597334677u);
                let _e3736 = bitcast<vec3<u32>>(vec3<i32>((_e3634 + vec3<f32>(1f, 0f, 1f))));
                let _e3745 = ((((_e3736.x * 1597334677u) ^ (_e3736.y * 3812015801u)) ^ (_e3736.z * 2798796415u)) * 1597334677u);
                let _e3755 = bitcast<vec3<u32>>(vec3<i32>((_e3634 + vec3<f32>(0f, 1f, 1f))));
                let _e3764 = ((((_e3755.x * 1597334677u) ^ (_e3755.y * 3812015801u)) ^ (_e3755.z * 2798796415u)) * 1597334677u);
                let _e3773 = bitcast<vec3<u32>>(vec3<i32>((_e3634 + vec3<f32>(1f, 1f, 1f))));
                let _e3782 = ((((_e3773.x * 1597334677u) ^ (_e3773.y * 3812015801u)) ^ (_e3773.z * 2798796415u)) * 1597334677u);
                let _e3793 = (_e3627 * 15f);
                let _e3798 = vec3<f32>(_e3793.x, _e3793.y, ((_e2945 * 5f) + 9.3f));
                let _e3799 = floor(_e3798);
                let _e3800 = (_e3798 - _e3799);
                let _e3804 = ((_e3800 * _e3800) * (vec3<f32>(3f, 3f, 3f) - (_e3800 * 2f)));
                let _e3806 = bitcast<vec3<u32>>(vec3<i32>(_e3799));
                let _e3815 = ((((_e3806.x * 1597334677u) ^ (_e3806.y * 3812015801u)) ^ (_e3806.z * 2798796415u)) * 1597334677u);
                let _e3824 = bitcast<vec3<u32>>(vec3<i32>((_e3799 + vec3<f32>(1f, 0f, 0f))));
                let _e3833 = ((((_e3824.x * 1597334677u) ^ (_e3824.y * 3812015801u)) ^ (_e3824.z * 2798796415u)) * 1597334677u);
                let _e3844 = bitcast<vec3<u32>>(vec3<i32>((_e3799 + vec3<f32>(0f, 1f, 0f))));
                let _e3853 = ((((_e3844.x * 1597334677u) ^ (_e3844.y * 3812015801u)) ^ (_e3844.z * 2798796415u)) * 1597334677u);
                let _e3862 = bitcast<vec3<u32>>(vec3<i32>((_e3799 + vec3<f32>(1f, 1f, 0f))));
                let _e3871 = ((((_e3862.x * 1597334677u) ^ (_e3862.y * 3812015801u)) ^ (_e3862.z * 2798796415u)) * 1597334677u);
                let _e3883 = bitcast<vec3<u32>>(vec3<i32>((_e3799 + vec3<f32>(0f, 0f, 1f))));
                let _e3892 = ((((_e3883.x * 1597334677u) ^ (_e3883.y * 3812015801u)) ^ (_e3883.z * 2798796415u)) * 1597334677u);
                let _e3901 = bitcast<vec3<u32>>(vec3<i32>((_e3799 + vec3<f32>(1f, 0f, 1f))));
                let _e3910 = ((((_e3901.x * 1597334677u) ^ (_e3901.y * 3812015801u)) ^ (_e3901.z * 2798796415u)) * 1597334677u);
                let _e3920 = bitcast<vec3<u32>>(vec3<i32>((_e3799 + vec3<f32>(0f, 1f, 1f))));
                let _e3929 = ((((_e3920.x * 1597334677u) ^ (_e3920.y * 3812015801u)) ^ (_e3920.z * 2798796415u)) * 1597334677u);
                let _e3938 = bitcast<vec3<u32>>(vec3<i32>((_e3799 + vec3<f32>(1f, 1f, 1f))));
                let _e3947 = ((((_e3938.x * 1597334677u) ^ (_e3938.y * 3812015801u)) ^ (_e3938.z * 2798796415u)) * 1597334677u);
                let _e3977 = global_22.member_6[1u];
                phi_24444_ = _e3079;
                phi_24442_ = (1f - _e3079);
                phi_24438_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e3082 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e3112 ^ (_e3112 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3130 ^ (_e3130 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3101.x), mix((f32(((_e3150 ^ (_e3150 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3168 ^ (_e3168 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3101.x), _e3101.y), mix(mix((f32(((_e3189 ^ (_e3189 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3207 ^ (_e3207 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3101.x), mix((f32(((_e3226 ^ (_e3226 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3244 ^ (_e3244 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3101.x), _e3101.y), _e3101.z) * 0.65f) + (mix(mix(mix((f32(((_e3278 ^ (_e3278 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3296 ^ (_e3296 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3267.x), mix((f32(((_e3316 ^ (_e3316 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3334 ^ (_e3334 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3267.x), _e3267.y), mix(mix((f32(((_e3355 ^ (_e3355 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3373 ^ (_e3373 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3267.x), mix((f32(((_e3392 ^ (_e3392 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3410 ^ (_e3410 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3267.x), _e3267.y), _e3267.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e3445 ^ (_e3445 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3463 ^ (_e3463 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3434.x), mix((f32(((_e3483 ^ (_e3483 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3501 ^ (_e3501 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3434.x), _e3434.y), mix(mix((f32(((_e3522 ^ (_e3522 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3540 ^ (_e3540 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3434.x), mix((f32(((_e3559 ^ (_e3559 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3577 ^ (_e3577 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3434.x), _e3434.y), _e3434.z)))), ((_e3082 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e3083 - (_e2951 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e3607 * 0.85f) * smoothstep(0.72f, 1f, _e3083)))), vec3(smoothstep((_e2951 - 0.025f), (_e2951 + 0.025f), _e3083))), (mix((_e3619.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e2945)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e3650 ^ (_e3650 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3668 ^ (_e3668 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3639.x), mix((f32(((_e3688 ^ (_e3688 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3706 ^ (_e3706 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3639.x), _e3639.y), mix(mix((f32(((_e3727 ^ (_e3727 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3745 ^ (_e3745 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3639.x), mix((f32(((_e3764 ^ (_e3764 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3782 ^ (_e3782 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3639.x), _e3639.y), _e3639.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e3815 ^ (_e3815 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3833 ^ (_e3833 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3804.x), mix((f32(((_e3853 ^ (_e3853 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3871 ^ (_e3871 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3804.x), _e3804.y), mix(mix((f32(((_e3892 ^ (_e3892 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3910 ^ (_e3910 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3804.x), mix((f32(((_e3929 ^ (_e3929 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3947 ^ (_e3947 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3804.x), _e3804.y), _e3804.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e2945))) * smoothstep((_e2948 + 0.08f), 0.95f, _e2945)) * _e3977) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e3607))), vec3(_e3079));
            } else {
                let _e3990 = global_22.member_5;
                let _e3998 = (_e2944 / vec2(max(_e2945, 0.0001f)));
                let _e3999 = (_e3998 * 6f);
                let _e4004 = vec3<f32>(_e3999.x, _e3999.y, ((_e2945 * 2.2f) + 1.7f));
                let _e4005 = floor(_e4004);
                let _e4006 = (_e4004 - _e4005);
                let _e4010 = ((_e4006 * _e4006) * (vec3<f32>(3f, 3f, 3f) - (_e4006 * 2f)));
                let _e4012 = bitcast<vec3<u32>>(vec3<i32>(_e4005));
                let _e4021 = ((((_e4012.x * 1597334677u) ^ (_e4012.y * 3812015801u)) ^ (_e4012.z * 2798796415u)) * 1597334677u);
                let _e4030 = bitcast<vec3<u32>>(vec3<i32>((_e4005 + vec3<f32>(1f, 0f, 0f))));
                let _e4039 = ((((_e4030.x * 1597334677u) ^ (_e4030.y * 3812015801u)) ^ (_e4030.z * 2798796415u)) * 1597334677u);
                let _e4050 = bitcast<vec3<u32>>(vec3<i32>((_e4005 + vec3<f32>(0f, 1f, 0f))));
                let _e4059 = ((((_e4050.x * 1597334677u) ^ (_e4050.y * 3812015801u)) ^ (_e4050.z * 2798796415u)) * 1597334677u);
                let _e4068 = bitcast<vec3<u32>>(vec3<i32>((_e4005 + vec3<f32>(1f, 1f, 0f))));
                let _e4077 = ((((_e4068.x * 1597334677u) ^ (_e4068.y * 3812015801u)) ^ (_e4068.z * 2798796415u)) * 1597334677u);
                let _e4089 = bitcast<vec3<u32>>(vec3<i32>((_e4005 + vec3<f32>(0f, 0f, 1f))));
                let _e4098 = ((((_e4089.x * 1597334677u) ^ (_e4089.y * 3812015801u)) ^ (_e4089.z * 2798796415u)) * 1597334677u);
                let _e4107 = bitcast<vec3<u32>>(vec3<i32>((_e4005 + vec3<f32>(1f, 0f, 1f))));
                let _e4116 = ((((_e4107.x * 1597334677u) ^ (_e4107.y * 3812015801u)) ^ (_e4107.z * 2798796415u)) * 1597334677u);
                let _e4126 = bitcast<vec3<u32>>(vec3<i32>((_e4005 + vec3<f32>(0f, 1f, 1f))));
                let _e4135 = ((((_e4126.x * 1597334677u) ^ (_e4126.y * 3812015801u)) ^ (_e4126.z * 2798796415u)) * 1597334677u);
                let _e4144 = bitcast<vec3<u32>>(vec3<i32>((_e4005 + vec3<f32>(1f, 1f, 1f))));
                let _e4153 = ((((_e4144.x * 1597334677u) ^ (_e4144.y * 3812015801u)) ^ (_e4144.z * 2798796415u)) * 1597334677u);
                let _e4164 = (_e3998 * 15f);
                let _e4169 = vec3<f32>(_e4164.x, _e4164.y, ((_e2945 * 5f) + 9.3f));
                let _e4170 = floor(_e4169);
                let _e4171 = (_e4169 - _e4170);
                let _e4175 = ((_e4171 * _e4171) * (vec3<f32>(3f, 3f, 3f) - (_e4171 * 2f)));
                let _e4177 = bitcast<vec3<u32>>(vec3<i32>(_e4170));
                let _e4186 = ((((_e4177.x * 1597334677u) ^ (_e4177.y * 3812015801u)) ^ (_e4177.z * 2798796415u)) * 1597334677u);
                let _e4195 = bitcast<vec3<u32>>(vec3<i32>((_e4170 + vec3<f32>(1f, 0f, 0f))));
                let _e4204 = ((((_e4195.x * 1597334677u) ^ (_e4195.y * 3812015801u)) ^ (_e4195.z * 2798796415u)) * 1597334677u);
                let _e4215 = bitcast<vec3<u32>>(vec3<i32>((_e4170 + vec3<f32>(0f, 1f, 0f))));
                let _e4224 = ((((_e4215.x * 1597334677u) ^ (_e4215.y * 3812015801u)) ^ (_e4215.z * 2798796415u)) * 1597334677u);
                let _e4233 = bitcast<vec3<u32>>(vec3<i32>((_e4170 + vec3<f32>(1f, 1f, 0f))));
                let _e4242 = ((((_e4233.x * 1597334677u) ^ (_e4233.y * 3812015801u)) ^ (_e4233.z * 2798796415u)) * 1597334677u);
                let _e4254 = bitcast<vec3<u32>>(vec3<i32>((_e4170 + vec3<f32>(0f, 0f, 1f))));
                let _e4263 = ((((_e4254.x * 1597334677u) ^ (_e4254.y * 3812015801u)) ^ (_e4254.z * 2798796415u)) * 1597334677u);
                let _e4272 = bitcast<vec3<u32>>(vec3<i32>((_e4170 + vec3<f32>(1f, 0f, 1f))));
                let _e4281 = ((((_e4272.x * 1597334677u) ^ (_e4272.y * 3812015801u)) ^ (_e4272.z * 2798796415u)) * 1597334677u);
                let _e4291 = bitcast<vec3<u32>>(vec3<i32>((_e4170 + vec3<f32>(0f, 1f, 1f))));
                let _e4300 = ((((_e4291.x * 1597334677u) ^ (_e4291.y * 3812015801u)) ^ (_e4291.z * 2798796415u)) * 1597334677u);
                let _e4309 = bitcast<vec3<u32>>(vec3<i32>((_e4170 + vec3<f32>(1f, 1f, 1f))));
                let _e4318 = ((((_e4309.x * 1597334677u) ^ (_e4309.y * 3812015801u)) ^ (_e4309.z * 2798796415u)) * 1597334677u);
                let _e4348 = global_22.member_6[1u];
                let _e4356 = global_22.member_6[0u];
                phi_24444_ = 1f;
                phi_24442_ = 0f;
                phi_24438_ = (mix((_e3990.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e2945)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e4021 ^ (_e4021 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4039 ^ (_e4039 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4010.x), mix((f32(((_e4059 ^ (_e4059 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4077 ^ (_e4077 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4010.x), _e4010.y), mix(mix((f32(((_e4098 ^ (_e4098 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4116 ^ (_e4116 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4010.x), mix((f32(((_e4135 ^ (_e4135 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4153 ^ (_e4153 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4010.x), _e4010.y), _e4010.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e4186 ^ (_e4186 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4204 ^ (_e4204 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4175.x), mix((f32(((_e4224 ^ (_e4224 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4242 ^ (_e4242 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4175.x), _e4175.y), mix(mix((f32(((_e4263 ^ (_e4263 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4281 ^ (_e4281 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4175.x), mix((f32(((_e4300 ^ (_e4300 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4318 ^ (_e4318 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4175.x), _e4175.y), _e4175.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e2945))) * smoothstep((_e2948 + 0.08f), 0.95f, _e2945)) * _e4348) * 1.4f), 0f, 0.8f))) * (1f - ((_e4356 * 0.35f) * (1f - smoothstep(_e2948, (_e2948 + 0.07f), _e2945)))));
            }
            let _e4365 = phi_24444_;
            let _e4367 = phi_24442_;
            let _e4369 = phi_24438_;
            let _e4386 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e2944.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e2944.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e2944.y))))), 0.2f, _e2952);
            let _e4387 = mix(1f, _e4386, 0.6f);
            let _e4388 = dot(_e1394, _e1383);
            let _e4405 = mix(_e1394, _e3037, vec3(_e4367));
            let _e4407 = reflect(-(_e1389), _e1394);
            let _e4410 = global.member_29[0u];
            let _e4411 = (_e4410 > 0.5f);
            if _e4411 {
                let _e4413 = global.member_29;
                let _e4420 = ((_e4413.z * _e4405.x) - (_e4413.w * _e4405.z));
                let _e4424 = ((_e4413.w * _e4405.x) + (_e4413.z * _e4405.z));
                let _e4428 = (1.092548f * _e4420);
                local_33 = array<f32, 9>(0.282095f, (0.488603f * _e4405.y), (0.488603f * _e4424), (0.488603f * _e4420), (_e4428 * _e4405.y), ((1.092548f * _e4405.y) * _e4424), (0.315392f * (((3f * _e4424) * _e4424) - 1f)), (_e4428 * _e4424), (0.546274f * ((_e4420 * _e4420) - (_e4405.y * _e4405.y))));
                phi_24447_ = vec3<f32>(0f, 0f, 0f);
                phi_24446_ = 0i;
                loop {
                    let _e4443 = phi_24447_;
                    let _e4445 = phi_24446_;
                    local_78 = _e4443;
                    if (_e4445 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4449 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e4445, 0i)), 0i);
                        let _e4452 = local_33[_e4445];
                        phi_24447_ = (_e4443 + (_e4449.xyz * _e4452));
                        phi_24446_ = (_e4445 + 1i);
                    }
                }
                let _e4457 = local_78;
                let _e4461 = global.member_29[1u];
                let _e4479 = vec2<f32>(((atan2(((_e4413.z * _e4407.x) - (_e4413.w * _e4407.z)), -(((_e4413.w * _e4407.x) + (_e4413.z * _e4407.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4407.y, -1f, 1f)) * 0.31830987f));
                let _e4481 = ((_e4479 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e4482 = floor(_e4481);
                let _e4483 = (_e4481 - _e4482);
                let _e4485 = i32(_e4482.x);
                let _e4487 = i32(_e4482.y);
                phi_24448_ = _e4485;
                if (_e4485 < 0i) {
                    phi_24448_ = (_e4485 + 512i);
                }
                let _e4491 = phi_24448_;
                phi_24449_ = _e4491;
                if (_e4491 >= 512i) {
                    phi_24449_ = (_e4491 - 512i);
                }
                let _e4495 = phi_24449_;
                let _e4496 = (_e4495 + 1i);
                let _e4498 = select(_e4496, 0i, (_e4496 == 512i));
                let _e4500 = min((_e4487 + 1i), 255i);
                let _e4501 = max(_e4487, 0i);
                let _e4503 = textureLoad(global_4, vec2<i32>(_e4495, _e4501), 0i);
                let _e4506 = textureLoad(global_4, vec2<i32>(_e4498, _e4501), 0i);
                let _e4509 = textureLoad(global_4, vec2<i32>(_e4495, _e4500), 0i);
                let _e4512 = textureLoad(global_4, vec2<i32>(_e4498, _e4500), 0i);
                let _e4515 = vec3(_e4483.x);
                let _e4522 = ((_e4479 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e4523 = floor(_e4522);
                let _e4524 = (_e4522 - _e4523);
                let _e4526 = i32(_e4523.x);
                let _e4528 = i32(_e4523.y);
                phi_24455_ = _e4526;
                if (_e4526 < 0i) {
                    phi_24455_ = (_e4526 + 256i);
                }
                let _e4532 = phi_24455_;
                phi_24456_ = _e4532;
                if (_e4532 >= 256i) {
                    phi_24456_ = (_e4532 - 256i);
                }
                let _e4536 = phi_24456_;
                let _e4537 = (_e4536 + 1i);
                let _e4539 = select(_e4537, 0i, (_e4537 == 256i));
                let _e4541 = min((_e4528 + 1i), 127i);
                let _e4542 = max(_e4528, 0i);
                let _e4545 = textureLoad(global_4, (vec2<i32>(0i, 256i) + vec2<i32>(_e4536, _e4542)), 0i);
                let _e4549 = textureLoad(global_4, (vec2<i32>(0i, 256i) + vec2<i32>(_e4539, _e4542)), 0i);
                let _e4553 = textureLoad(global_4, (vec2<i32>(0i, 256i) + vec2<i32>(_e4536, _e4541)), 0i);
                let _e4557 = textureLoad(global_4, (vec2<i32>(0i, 256i) + vec2<i32>(_e4539, _e4541)), 0i);
                let _e4560 = vec3(_e4524.x);
                phi_24469_ = (mix(mix(mix(_e4503.xyz, _e4506.xyz, _e4515), mix(_e4509.xyz, _e4512.xyz, _e4515), vec3(_e4483.y)), mix(mix(_e4545.xyz, _e4549.xyz, _e4560), mix(_e4553.xyz, _e4557.xyz, _e4560), vec3(_e4524.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e4461);
                phi_24462_ = (max(_e4457, vec3<f32>(0f, 0f, 0f)) * _e4461);
            } else {
                let _e4569 = global.member_9;
                let _e4570 = _e4569.xyz;
                let _e4572 = global.member_8;
                let _e4573 = _e4572.xyz;
                let _e4581 = global.member_8[3u];
                let _e4582 = (mix(_e4570, _e4573, vec3(((_e4405.y * 0.5f) + 0.5f))) * _e4581);
                phi_24469_ = mix((mix(_e4570, _e4573, vec3(((_e4407.y * 0.5f) + 0.5f))) * _e4581), _e4582, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_24462_ = _e4582;
            }
            let _e4591 = phi_24469_;
            let _e4593 = phi_24462_;
            let _e4596 = ((((vec3(((max(((dot(_e3037, _e1383) * 0.65f) + (_e4388 * 0.35f)), 0f) * _e4367) + (max(((_e4388 + 0.3f) * 0.7692308f), 0f) * _e4365))) * _e2036) * _e2027) * _e4387) + ((_e4593 * _e2123) * _e4386));
            let _e4598 = max(dot(_e1394, _e1389), 0.0001f);
            let _e4599 = clamp(_e4388, 0f, 1f);
            let _e4607 = clamp(dot(_e1394, _e1391), 0f, 1f);
            let _e4610 = (((_e4607 * _e4607) * -0.999976f) + 1f);
            let _e4616 = sqrt((((_e4598 * _e4598) * 0.999976f) + 0.00002401f));
            let _e4632 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1389, _e1391), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e4610) * _e4610) * max(((_e4599 * _e4616) + (_e4598 * sqrt((((_e4599 * _e4599) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e4599) * _e2036) * _e2027) * _e4387);
            let _e4635 = global.member_13[3u];
            phi_24495_ = _e4596;
            phi_24481_ = _e4632;
            if (_e4635 > 0.5f) {
                let _e4638 = global.member_11;
                let _e4643 = global.member_11[3u];
                let _e4645 = global_3;
                let _e4648 = global.member_12;
                let _e4653 = global.member_13;
                let _e4656 = clamp(floor((_e4645.xy * _e4648.xy)), vec2<f32>(0f, 0f), (_e4653.xy - vec2<f32>(1f, 1f)));
                let _e4661 = global.member_12[2u];
                let _e4665 = global.member_12[3u];
                let _e4670 = global.member_13[2u];
                let _e4675 = global.member_13[1u];
                let _e4681 = global.member_13[0u];
                let _e4685 = u32(((((clamp(floor(((log2(max((dot(_e4638.xyz, _e1387) + _e4643), 0.000001f)) * _e4661) + _e4665)), 0f, (_e4670 - 1f)) * _e4675) + _e4656.y) * _e4681) + _e4656.x));
                let _e4692 = global_20.member[(_e4685 >> bitcast<u32>(2i))][(_e4685 & 3u)];
                let _e4693 = (_e4692 & 65535u);
                phi_24496_ = _e4596;
                phi_24482_ = _e4632;
                phi_24478_ = _e4693;
                loop {
                    let _e4697 = phi_24496_;
                    let _e4699 = phi_24482_;
                    let _e4701 = phi_24478_;
                    local_128 = _e4697;
                    local_129 = _e4699;
                    if (_e4701 < (_e4693 + (_e4692 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4704 = (_e4701 / 3u);
                        let _e4711 = global_21.member[(_e4704 >> bitcast<u32>(2i))][(_e4704 & 3u)];
                        let _e4717 = ((_e4711 >> bitcast<u32>(((_e4701 - (_e4704 * 3u)) * 10u))) & 1023u);
                        let _e4720 = global_16.member[_e4717];
                        let _e4722 = (_e4720.xyz - _e1387);
                        let _e4723 = dot(_e4722, _e4722);
                        let _e4725 = (_e4723 * _e4720.w);
                        let _e4728 = clamp((1f - (_e4725 * _e4725)), 0f, 1f);
                        let _e4731 = (_e4722 * inverseSqrt(max(_e4723, 0.00000001f)));
                        let _e4734 = global_18.member[_e4717];
                        let _e4737 = global_19.member[_e4717];
                        let _e4745 = clamp(((dot(-(_e4731), _e4737.xyz) * _e4734.w) + _e4737.w), 0f, 1f);
                        let _e4753 = ((_e4734.xyz * ((((_e4728 * _e4728) * _e4745) * _e4745) / max(_e4723, 0.0001f))) * _e4387);
                        let _e4754 = dot(_e1394, _e4731);
                        let _e4770 = normalize((_e4731 + _e1389));
                        let _e4771 = clamp(_e4754, 0f, 1f);
                        let _e4779 = clamp(dot(_e1394, _e4770), 0f, 1f);
                        let _e4782 = (((_e4779 * _e4779) * -0.999976f) + 1f);
                        phi_24496_ = (_e4697 + (vec3(((max(((dot(_e3037, _e4731) * 0.65f) + (_e4754 * 0.35f)), 0f) * _e4367) + (max(((_e4754 + 0.3f) * 0.7692308f), 0f) * _e4365))) * _e4753));
                        phi_24482_ = (_e4699 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1389, _e4770), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e4782) * _e4782) * max(((_e4771 * _e4616) + (_e4598 * sqrt((((_e4771 * _e4771) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e4771) * _e4753));
                        phi_24478_ = (_e4701 + bitcast<u32>(1i));
                    }
                }
                let _e8879 = local_128;
                phi_24495_ = _e8879;
                let _e8882 = local_129;
                phi_24481_ = _e8882;
            }
            let _e4803 = phi_24495_;
            let _e4805 = phi_24481_;
            if _e4411 {
                let _e4810 = textureSample(global_6, global_7, (((vec2<f32>(_e4598, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_24479_ = _e4810.xy;
            } else {
                phi_24479_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e4598))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e4820 = phi_24479_;
            let _e4825 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e4820.x) + vec3(_e4820.y));
            let _e4829 = (_e4805 + ((_e4825 * _e4591) * mix(1f, _e4386, 0.7f)));
            phi_24697_ = _e4829;
            phi_24537_ = ((((_e4369 * _e2029) * _e4803) * (vec3<f32>(1f, 1f, 1f) - _e4825)) + _e4829);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4837 = global_22.member_3[1u];
                    let _e4840 = global_22.member_3[0u];
                    if ((_e4840 <= 0f) || (_e4837 <= 0f)) {
                        phi_23828_ = _e1379;
                        break;
                    }
                    let _e4844 = global_11;
                    let _e4845 = dpdx(_e4844);
                    let _e4846 = dpdy(_e4844);
                    let _e4850 = (max(length(_e4845), length(_e4846)) * _e4837);
                    let _e4852 = (1f - smoothstep(0.25f, 0.7f, _e4850));
                    if (_e4852 <= 0f) {
                        phi_23828_ = _e1379;
                        break;
                    }
                    let _e4854 = (_e4844 * _e4837);
                    let _e4855 = floor(_e4854);
                    let _e4856 = (_e4854 - _e4855);
                    let _e4860 = ((_e4856 * _e4856) * (vec3<f32>(3f, 3f, 3f) - (_e4856 * 2f)));
                    let _e4865 = bitcast<vec3<u32>>(vec3<i32>(_e4855));
                    let _e4874 = ((((_e4865.x * 1597334677u) ^ (_e4865.y * 3812015801u)) ^ (_e4865.z * 2798796415u)) * 1597334677u);
                    let _e4879 = f32(((_e4874 ^ (_e4874 >> bitcast<u32>(16i))) & 65535u));
                    let _e4880 = (_e4879 * 0.000015259022f);
                    let _e4883 = bitcast<vec3<u32>>(vec3<i32>((_e4855 + vec3<f32>(1f, 0f, 0f))));
                    let _e4892 = ((((_e4883.x * 1597334677u) ^ (_e4883.y * 3812015801u)) ^ (_e4883.z * 2798796415u)) * 1597334677u);
                    let _e4898 = (f32(((_e4892 ^ (_e4892 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4901 = bitcast<vec3<u32>>(vec3<i32>((_e4855 + vec3<f32>(0f, 1f, 0f))));
                    let _e4910 = ((((_e4901.x * 1597334677u) ^ (_e4901.y * 3812015801u)) ^ (_e4901.z * 2798796415u)) * 1597334677u);
                    let _e4916 = (f32(((_e4910 ^ (_e4910 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4919 = bitcast<vec3<u32>>(vec3<i32>((_e4855 + vec3<f32>(1f, 1f, 0f))));
                    let _e4928 = ((((_e4919.x * 1597334677u) ^ (_e4919.y * 3812015801u)) ^ (_e4919.z * 2798796415u)) * 1597334677u);
                    let _e4934 = (f32(((_e4928 ^ (_e4928 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4937 = bitcast<vec3<u32>>(vec3<i32>((_e4855 + vec3<f32>(0f, 0f, 1f))));
                    let _e4946 = ((((_e4937.x * 1597334677u) ^ (_e4937.y * 3812015801u)) ^ (_e4937.z * 2798796415u)) * 1597334677u);
                    let _e4952 = (f32(((_e4946 ^ (_e4946 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4955 = bitcast<vec3<u32>>(vec3<i32>((_e4855 + vec3<f32>(1f, 0f, 1f))));
                    let _e4964 = ((((_e4955.x * 1597334677u) ^ (_e4955.y * 3812015801u)) ^ (_e4955.z * 2798796415u)) * 1597334677u);
                    let _e4970 = (f32(((_e4964 ^ (_e4964 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4973 = bitcast<vec3<u32>>(vec3<i32>((_e4855 + vec3<f32>(0f, 1f, 1f))));
                    let _e4982 = ((((_e4973.x * 1597334677u) ^ (_e4973.y * 3812015801u)) ^ (_e4973.z * 2798796415u)) * 1597334677u);
                    let _e4988 = (f32(((_e4982 ^ (_e4982 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4991 = bitcast<vec3<u32>>(vec3<i32>((_e4855 + vec3<f32>(1f, 1f, 1f))));
                    let _e5000 = ((((_e4991.x * 1597334677u) ^ (_e4991.y * 3812015801u)) ^ (_e4991.z * 2798796415u)) * 1597334677u);
                    let _e5007 = (_e4898 - _e4880);
                    let _e5008 = (_e4916 - _e4880);
                    let _e5009 = (_e4952 - _e4880);
                    let _e5010 = (_e4880 - _e4898);
                    let _e5012 = ((_e5010 - _e4916) + _e4934);
                    let _e5015 = (((_e4880 - _e4916) - _e4952) + _e4988);
                    let _e5017 = ((_e5010 - _e4952) + _e4970);
                    let _e5025 = ((((((((_e4879 * -0.000015259022f) + _e4898) + _e4916) - _e4934) + _e4952) - _e4970) - _e4988) + (f32(((_e5000 ^ (_e5000 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e5035 = (_e5012 * _e4860.x);
                    let _e5038 = (_e5015 * _e4860.y);
                    let _e5041 = (_e5017 * _e4860.z);
                    let _e5045 = ((_e5025 * _e4860.x) * _e4860.y);
                    let _e5047 = (((((((_e4880 + (_e5007 * _e4860.x)) + (_e5008 * _e4860.y)) + (_e5009 * _e4860.z)) + (_e5035 * _e4860.y)) + (_e5038 * _e4860.z)) + (_e5041 * _e4860.x)) + (_e5045 * _e4860.z));
                    let _e5065 = (((_e4856 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e4856)) * vec3<f32>((((_e5007 + (_e5012 * _e4860.y)) + _e5041) + ((_e5025 * _e4860.y) * _e4860.z)), (((_e5008 + (_e5015 * _e4860.z)) + _e5035) + ((_e5025 * _e4860.z) * _e4860.x)), (((_e5009 + (_e5017 * _e4860.x)) + _e5038) + _e5045)));
                    let _e5070 = (1f - _e5047);
                    let _e5077 = ((_e4854 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e5078 = floor(_e5077);
                    let _e5079 = (_e5077 - _e5078);
                    let _e5083 = ((_e5079 * _e5079) * (vec3<f32>(3f, 3f, 3f) - (_e5079 * 2f)));
                    let _e5088 = bitcast<vec3<u32>>(vec3<i32>(_e5078));
                    let _e5097 = ((((_e5088.x * 1597334677u) ^ (_e5088.y * 3812015801u)) ^ (_e5088.z * 2798796415u)) * 1597334677u);
                    let _e5102 = f32(((_e5097 ^ (_e5097 >> bitcast<u32>(16i))) & 65535u));
                    let _e5103 = (_e5102 * 0.000015259022f);
                    let _e5106 = bitcast<vec3<u32>>(vec3<i32>((_e5078 + vec3<f32>(1f, 0f, 0f))));
                    let _e5115 = ((((_e5106.x * 1597334677u) ^ (_e5106.y * 3812015801u)) ^ (_e5106.z * 2798796415u)) * 1597334677u);
                    let _e5121 = (f32(((_e5115 ^ (_e5115 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5124 = bitcast<vec3<u32>>(vec3<i32>((_e5078 + vec3<f32>(0f, 1f, 0f))));
                    let _e5133 = ((((_e5124.x * 1597334677u) ^ (_e5124.y * 3812015801u)) ^ (_e5124.z * 2798796415u)) * 1597334677u);
                    let _e5139 = (f32(((_e5133 ^ (_e5133 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5142 = bitcast<vec3<u32>>(vec3<i32>((_e5078 + vec3<f32>(1f, 1f, 0f))));
                    let _e5151 = ((((_e5142.x * 1597334677u) ^ (_e5142.y * 3812015801u)) ^ (_e5142.z * 2798796415u)) * 1597334677u);
                    let _e5157 = (f32(((_e5151 ^ (_e5151 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5160 = bitcast<vec3<u32>>(vec3<i32>((_e5078 + vec3<f32>(0f, 0f, 1f))));
                    let _e5169 = ((((_e5160.x * 1597334677u) ^ (_e5160.y * 3812015801u)) ^ (_e5160.z * 2798796415u)) * 1597334677u);
                    let _e5175 = (f32(((_e5169 ^ (_e5169 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5178 = bitcast<vec3<u32>>(vec3<i32>((_e5078 + vec3<f32>(1f, 0f, 1f))));
                    let _e5187 = ((((_e5178.x * 1597334677u) ^ (_e5178.y * 3812015801u)) ^ (_e5178.z * 2798796415u)) * 1597334677u);
                    let _e5193 = (f32(((_e5187 ^ (_e5187 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5196 = bitcast<vec3<u32>>(vec3<i32>((_e5078 + vec3<f32>(0f, 1f, 1f))));
                    let _e5205 = ((((_e5196.x * 1597334677u) ^ (_e5196.y * 3812015801u)) ^ (_e5196.z * 2798796415u)) * 1597334677u);
                    let _e5211 = (f32(((_e5205 ^ (_e5205 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5214 = bitcast<vec3<u32>>(vec3<i32>((_e5078 + vec3<f32>(1f, 1f, 1f))));
                    let _e5223 = ((((_e5214.x * 1597334677u) ^ (_e5214.y * 3812015801u)) ^ (_e5214.z * 2798796415u)) * 1597334677u);
                    let _e5233 = (_e5103 - _e5121);
                    let _e5235 = ((_e5233 - _e5139) + _e5157);
                    let _e5238 = (((_e5103 - _e5139) - _e5175) + _e5211);
                    let _e5240 = ((_e5233 - _e5175) + _e5193);
                    let _e5248 = ((((((((_e5102 * -0.000015259022f) + _e5121) + _e5139) - _e5157) + _e5175) - _e5193) - _e5211) + (f32(((_e5223 ^ (_e5223 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e5274 = (((_e5079 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e5079)) * vec3<f32>(((((_e5121 - _e5103) + (_e5235 * _e5083.y)) + (_e5240 * _e5083.z)) + ((_e5248 * _e5083.y) * _e5083.z)), ((((_e5139 - _e5103) + (_e5238 * _e5083.z)) + (_e5235 * _e5083.x)) + ((_e5248 * _e5083.z) * _e5083.x)), ((((_e5175 - _e5103) + (_e5240 * _e5083.x)) + (_e5238 * _e5083.y)) + ((_e5248 * _e5083.x) * _e5083.y))));
                    let _e5288 = (((vec4<f32>(_e5047, _e5065.x, _e5065.y, _e5065.z).yzw * (((4f * _e5070) * _e5070) * _e5070)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e5274.x, _e5274.y, _e5274.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e4850 * 2.9f))))) * ((0.25f * _e4840) * _e4852));
                    let _e5291 = dpdx(_e1387);
                    let _e5292 = dpdy(_e1387);
                    let _e5293 = cross(_e5292, _e1379);
                    let _e5295 = dot(_e5291, _e5293);
                    let _e5296 = abs(_e5295);
                    if (_e5296 < 0.00000000000000000001f) {
                        phi_23828_ = _e1379;
                        break;
                    }
                    phi_23828_ = normalize(((_e1379 * _e5296) - (((_e5293 * dot(_e5288, _e4845)) + (cross(_e1379, _e5291) * dot(_e5288, _e4846))) * sign(_e5295))));
                    break;
                }
            }
            let _e5307 = phi_23828_;
            let _e5309 = max(dot(_e5307, _e1389), 0.0001f);
            let _e5313 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e2029, vec3(_e2936));
            let _e5316 = global_22.member[3u];
            let _e5318 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e5316), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e5319 = (_e5316 > 0f);
            phi_14483_ = _e5319;
            if _e5319 {
                let _e5322 = global_22.member_1[0u];
                phi_14483_ = (_e5322 > 0f);
            }
            let _e5325 = phi_14483_;
            let _e5328 = global_22.member_1[3u];
            let _e5330 = (_e5325 && (_e5328 <= 0.5f));
            if _e5325 {
                let _e5333 = global_22.member_1[1u];
                phi_23829_ = _e5333;
            } else {
                phi_23829_ = 0f;
            }
            let _e5335 = phi_23829_;
            let _e5336 = (_e5335 > 0f);
            phi_23830_ = 0f;
            if (_e5330 || _e5336) {
                let _e5338 = fwidth(_e1394);
                let _e5340 = fwidth(_e1387);
                phi_23830_ = clamp((length(_e5338) / max(length(_e5340), 0.0000001f)), 0f, 400f);
            }
            let _e5346 = phi_23830_;
            let _e5347 = max(_e5346, 2f);
            if _e5330 {
                let _e5349 = global_22.member;
                let _e5353 = global_22.member_1[0u];
                phi_23831_ = 0i;
                loop {
                    let _e5358 = phi_23831_;
                    if (_e5358 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5362 = (((_e5349.xyz * (_e5353 * 0.5f)) * _e5346) * select(1.72f, 0.52f, (_e5358 == 0i)));
                        let _e5363 = (_e5362 * 1.3556262f);
                        local_3[_e5358] = cos(_e5363);
                        local_2[_e5358] = sin(_e5363);
                        let _e5368 = (_e5362 * 2.85697f);
                        local_1[_e5358] = cos(_e5368);
                        local[_e5358] = sin(_e5368);
                        phi_23831_ = (_e5358 + 1i);
                    }
                }
            }
            if _e5330 {
                phi_23837_ = normalize(mix(_e5307, _e1394, vec3(_e5318.x)));
            } else {
                phi_23837_ = _e5307;
            }
            let _e5379 = phi_23837_;
            if _e5330 {
                phi_23839_ = normalize(mix(_e5307, _e1394, vec3((_e5318.y * 0.6f))));
            } else {
                phi_23839_ = _e5307;
            }
            let _e5386 = phi_23839_;
            if _e5330 {
                phi_23841_ = normalize(mix(_e5307, _e1394, vec3((_e5318.z * 0.4f))));
            } else {
                phi_23841_ = _e5307;
            }
            let _e5393 = phi_23841_;
            let _e5395 = dot(_e5386, _e1383);
            let _e5397 = vec3<f32>(dot(_e5379, _e1383), _e5395, dot(_e5393, _e1383));
            if _e5330 {
                let _e5398 = clamp(_e5397, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e5402 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e5398 * _e5398)), vec3<f32>(0f, 0f, 0f)));
                phi_23843_ = vec3<f32>(0f, 0f, 0f);
                phi_23842_ = 0i;
                loop {
                    let _e5404 = phi_23843_;
                    let _e5406 = phi_23842_;
                    local_79 = _e5404;
                    if (_e5406 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5411 = local_3[_e5406];
                        let _e5414 = local_2[_e5406];
                        let _e5418 = local_3[_e5406];
                        let _e5420 = local_2[_e5406];
                        let _e5428 = local_1[_e5406];
                        let _e5431 = local[_e5406];
                        let _e5435 = local_1[_e5406];
                        let _e5437 = local[_e5406];
                        phi_23843_ = (_e5404 + ((((max(_e5398, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e5398 * _e5411) - (_e5402 * _e5414)), vec3<f32>(0f, 0f, 0f)) + max(((_e5398 * _e5418) + (_e5402 * _e5420)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e5398 * _e5428) - (_e5402 * _e5431)), vec3<f32>(0f, 0f, 0f)) + max(((_e5398 * _e5435) + (_e5402 * _e5437)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e5406 == 0i))));
                        phi_23842_ = (_e5406 + 1i);
                    }
                }
                let _e5451 = local_79;
                phi_23844_ = mix(max(_e5397, vec3<f32>(0f, 0f, 0f)), _e5451, _e5318);
            } else {
                phi_23844_ = vec3(max(_e5395, 0f));
            }
            let _e5456 = phi_23844_;
            let _e5458 = ((_e5456 * _e2036) * _e2027);
            switch bitcast<i32>(0u) {
                default: {
                    let _e5461 = clamp(dot(_e5307, _e1383), 0f, 1f);
                    if (_e5461 <= 0f) {
                        phi_23851_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e5464 = clamp(dot(_e5307, _e1391), 0f, 1f);
                    let _e5474 = global_22.member_2[0u];
                    let _e5476 = clamp((_e2938 * _e5474), 0.045f, 1f);
                    let _e5477 = (_e5476 * _e5476);
                    let _e5478 = (_e5477 * _e5477);
                    let _e5479 = (_e5464 * _e5464);
                    let _e5482 = ((_e5479 * (_e5478 - 1f)) + 1f);
                    let _e5486 = (_e5309 * _e5309);
                    let _e5487 = (1f - _e5478);
                    let _e5492 = (_e5461 * _e5461);
                    let _e5500 = ((_e5478 / ((3.1415927f * _e5482) * _e5482)) * (0.5f / max(((_e5461 * sqrt(((_e5486 * _e5487) + _e5478))) + (_e5309 * sqrt(((_e5492 * _e5487) + _e5478)))), 0.00001f)));
                    let _e5503 = global_22.member_2[3u];
                    phi_23850_ = _e5500;
                    if (_e5503 > 0.5f) {
                        let _e5507 = global_22.member_2[1u];
                        let _e5509 = clamp((_e2938 * _e5507), 0.045f, 1f);
                        let _e5510 = (_e5509 * _e5509);
                        let _e5511 = (_e5510 * _e5510);
                        let _e5514 = ((_e5479 * (_e5511 - 1f)) + 1f);
                        let _e5518 = (1f - _e5511);
                        let _e5533 = global_22.member_2[2u];
                        phi_23850_ = mix(_e5500, ((_e5511 / ((3.1415927f * _e5514) * _e5514)) * (0.5f / max(((_e5461 * sqrt(((_e5486 * _e5518) + _e5511))) + (_e5309 * sqrt(((_e5492 * _e5518) + _e5511)))), 0.00001f))), _e5533);
                    }
                    let _e5536 = phi_23850_;
                    phi_23851_ = ((_e5313 + ((vec3<f32>(1f, 1f, 1f) - _e5313) * pow((1f - clamp(dot(_e1389, _e1391), 0f, 1f)), 5f))) * ((_e5536 * 3.1415927f) * _e5461));
                    break;
                }
            }
            let _e5541 = phi_23851_;
            let _e5543 = ((_e5541 * _e2036) * _e2027);
            phi_14612_ = _e5336;
            if _e5336 {
                phi_14612_ = (dot(_e1394, _e1383) < 0.1f);
            }
            let _e5547 = phi_14612_;
            phi_14618_ = _e5547;
            if _e5547 {
                phi_14618_ = (_e2035 > 0f);
            }
            let _e5550 = phi_14618_;
            phi_24034_ = _e5458;
            if _e5550 {
                if _e1397 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e5554 = global.member_21[0u];
                            let _e5555 = i32(_e5554);
                            if ((_e1400 < 0.5f) || (_e5555 == 0i)) {
                                let _e5562 = global_22.member_1[1u];
                                let _e5565 = ((1200f / _e5347) / (0.6f + (6f * _e5562)));
                                let _e5567 = (-(_e5565) * _e5565);
                                phi_23931_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5567 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5567 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5567 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5567 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5567 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5567 * 0.13495277f))));
                                break;
                            }
                            let _e5592 = global.member_20;
                            let _e5597 = global.member_20[3u];
                            let _e5598 = (dot(_e5592.xyz, _e1387) + _e5597);
                            phi_23856_ = 0i;
                            loop {
                                let _e5600 = phi_23856_;
                                local_80 = _e5600;
                                local_81 = _e5600;
                                local_82 = _e5600;
                                local_83 = _e5600;
                                local_84 = _e5600;
                                local_90 = _e5600;
                                local_91 = _e5600;
                                let _e5602 = (_e5600 < (_e5555 - 1i));
                                phi_16303_ = _e5602;
                                if _e5602 {
                                    let _e5605 = global.member_16[_e5600];
                                    phi_16303_ = (_e5598 > _e5605);
                                }
                                let _e5608 = phi_16303_;
                                if _e5608 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_23856_ = (_e5600 + 1i);
                                }
                            }
                            let _e5612 = local_80;
                            let _e5614 = global.member_16[_e5612];
                            if (_e5598 > _e5614) {
                                let _e5619 = global_22.member_1[1u];
                                let _e5622 = ((1200f / _e5347) / (0.6f + (6f * _e5619)));
                                let _e5624 = (-(_e5622) * _e5622);
                                phi_23931_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5624 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5624 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5624 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5624 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5624 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5624 * 0.13495277f))));
                                break;
                            }
                            let _e5650 = local_81;
                            let _e5652 = global.member_18[_e5650];
                            let _e5656 = (_e1387 - (_e1394 * max((_e5652 * 2f), 0.004f)));
                            let _e5658 = (_e5656 + (_e1383 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e5662 = local_82;
                                    let _e5664 = global.member_14[_e5662];
                                    let _e5669 = (_e5664 * vec4<f32>(_e5658.x, _e5658.y, _e5658.z, 1f));
                                    let _e5671 = (_e5669.x < 0f);
                                    phi_16492_ = _e5671;
                                    local_89 = _e5664;
                                    local_92 = _e5664;
                                    local_93 = _e5664;
                                    local_94 = _e5664;
                                    if !(_e5671) {
                                        phi_16492_ = (_e5669.x > 1f);
                                    }
                                    let _e5675 = phi_16492_;
                                    phi_16499_ = _e5675;
                                    if !(_e5675) {
                                        phi_16499_ = (_e5669.y < 0f);
                                    }
                                    let _e5680 = phi_16499_;
                                    phi_16506_ = _e5680;
                                    if !(_e5680) {
                                        phi_16506_ = (_e5669.y > 1f);
                                    }
                                    let _e5685 = phi_16506_;
                                    if _e5685 {
                                        phi_23875_ = 1f;
                                        break;
                                    }
                                    let _e5687 = local_83;
                                    let _e5691 = local_84;
                                    let _e5697 = global.member_23;
                                    let _e5698 = _e5697.xy;
                                    let _e5699 = (vec2<f32>(f32((_e5687 & 1i)), f32((_e5691 >> bitcast<u32>(1i)))) * _e5698);
                                    let _e5701 = min(_e5669.z, 1f);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e5705 = global.member_25[2u];
                                            local_85 = _e5705;
                                            if (_e5705 <= 0f) {
                                                let _e5709 = global.member_22[2u];
                                                phi_23858_ = _e5709;
                                                break;
                                            }
                                            let _e5712 = global.member_14[0i];
                                            let _e5732 = global.member_25[3u];
                                            phi_23858_ = max((_e5732 * (length(vec3<f32>(_e5664[0].x, _e5664[1].x, _e5664[2].x)) / length(vec3<f32>(_e5712[0].x, _e5712[1].x, _e5712[2].x)))), min(_e5732, 1f));
                                            break;
                                        }
                                    }
                                    let _e5737 = phi_23858_;
                                    let _e5740 = (_e5699 + (_e5669.xy * _e5698));
                                    let _e5742 = global.member_22;
                                    let _e5743 = _e5742.xy;
                                    let _e5744 = (_e5743 * 0.5f);
                                    let _e5745 = (_e5699 + _e5744);
                                    let _e5747 = ((_e5699 + _e5698) - _e5744);
                                    let _e5752 = vec4<f32>(_e5745.x, _e5745.y, _e5747.x, _e5747.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e5755 = local_85;
                                            let _e5756 = i32(_e5755);
                                            if (_e5756 > 0i) {
                                                let _e5759 = global_3;
                                                let _e5765 = (fract((52.982918f * fract(dot(_e5759.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_23874_ = vec2<f32>(cos(_e5765), sin(_e5765));
                                                phi_23872_ = 0f;
                                                phi_23871_ = 0f;
                                                phi_23870_ = 0i;
                                                loop {
                                                    let _e5772 = phi_23874_;
                                                    let _e5774 = phi_23872_;
                                                    let _e5776 = phi_23871_;
                                                    let _e5778 = phi_23870_;
                                                    local_86 = _e5776;
                                                    local_87 = _e5774;
                                                    if (_e5778 < _e5756) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e5782 = ((f32(_e5778) + 0.5f) * (1f / f32(_e5756)));
                                                        let _e5786 = (1f - (0.5f * _e5782));
                                                        let _e5791 = clamp((_e5740 + ((_e5772 * sqrt(_e5782)) * (_e5743 * _e5737))), _e5752.xy, _e5752.zw);
                                                        let _e5796 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5791.x, _e5791.y, _e5701).xy, _e5701);
                                                        phi_23874_ = vec2<f32>(((_e5772.x * -0.7373688f) - (_e5772.y * 0.6754903f)), ((_e5772.x * 0.6754903f) + (_e5772.y * -0.7373688f)));
                                                        phi_23872_ = (_e5774 + _e5786);
                                                        phi_23871_ = (_e5776 + (_e5786 * _e5796));
                                                        phi_23870_ = (_e5778 + 1i);
                                                    }
                                                }
                                                let _e5811 = local_86;
                                                let _e5813 = local_87;
                                                phi_23873_ = (_e5811 / _e5813);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e5818 = global.member_22[2u];
                                                    let _e5819 = i32(_e5818);
                                                    if (_e5819 <= 0i) {
                                                        let _e5823 = clamp(_e5740, _e5752.xy, _e5752.zw);
                                                        let _e5828 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5823.x, _e5823.y, _e5701).xy, _e5701);
                                                        phi_23869_ = _e5828;
                                                        break;
                                                    }
                                                    let _e5830 = ((_e5740 / _e5743) + vec2<f32>(0.5f, 0.5f));
                                                    let _e5831 = floor(_e5830);
                                                    let _e5832 = (_e5830 - _e5831);
                                                    let _e5834 = (_e5819 == 1i);
                                                    if _e5834 {
                                                        let _e5835 = (_e5832 * 2f);
                                                        local_29[0i] = (vec2<f32>(3f, 3f) - _e5835);
                                                        local_29[1i] = (vec2<f32>(1f, 1f) + _e5835);
                                                        let _e5841 = local_29[0i];
                                                        local_30[0i] = (((vec2<f32>(2f, 2f) - _e5832) / _e5841) - vec2<f32>(1f, 1f));
                                                        let _e5845 = local_29[1i];
                                                        local_30[1i] = ((_e5832 / _e5845) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e5849 = (_e5832 * 3f);
                                                        local_29[0i] = (vec2<f32>(4f, 4f) - _e5849);
                                                        local_29[1i] = vec2<f32>(7f, 7f);
                                                        local_29[2i] = (vec2<f32>(1f, 1f) + _e5849);
                                                        let _e5857 = local_29[0i];
                                                        local_30[0i] = (((vec2<f32>(3f, 3f) - (_e5832 * 2f)) / _e5857) - vec2<f32>(2f, 2f));
                                                        let _e5862 = local_29[1i];
                                                        local_30[1i] = ((vec2<f32>(3f, 3f) + _e5832) / _e5862);
                                                        let _e5865 = local_29[2i];
                                                        local_30[2i] = ((_e5832 / _e5865) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e5870 = select(3i, 2i, _e5834);
                                                    phi_23862_ = 0f;
                                                    phi_23859_ = 0i;
                                                    loop {
                                                        let _e5872 = phi_23862_;
                                                        let _e5874 = phi_23859_;
                                                        local_88 = _e5872;
                                                        if (_e5874 < _e5870) {
                                                            phi_23868_ = _e5872;
                                                            phi_23865_ = 0i;
                                                            loop {
                                                                let _e5877 = phi_23868_;
                                                                let _e5879 = phi_23865_;
                                                                local_130 = _e5877;
                                                                if (_e5879 < _e5870) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e5883 = local_30[_e5879][0u];
                                                                    let _e5886 = local_30[_e5874][1u];
                                                                    let _e5892 = clamp((_e5743 * ((_e5831 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5883, _e5886))), _e5752.xy, _e5752.zw);
                                                                    let _e5895 = local_29[_e5879][0u];
                                                                    let _e5898 = local_29[_e5874][1u];
                                                                    let _e5904 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5892.x, _e5892.y, _e5701).xy, _e5701);
                                                                    phi_23868_ = (_e5877 + ((_e5895 * _e5898) * _e5904));
                                                                    phi_23865_ = (_e5879 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e8920 = local_130;
                                                            phi_23862_ = _e8920;
                                                            phi_23859_ = (_e5874 + 1i);
                                                        }
                                                    }
                                                    let _e5910 = local_88;
                                                    phi_23869_ = (_e5910 * select(0.0069444445f, 0.0625f, _e5834));
                                                    break;
                                                }
                                            }
                                            let _e5913 = phi_23869_;
                                            phi_23873_ = _e5913;
                                            break;
                                        }
                                    }
                                    let _e5915 = phi_23873_;
                                    phi_23875_ = _e5915;
                                    break;
                                }
                            }
                            let _e5917 = phi_23875_;
                            if (_e5917 <= 0f) {
                                phi_23931_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_23878_ = vec3<f32>(1f, 1f, 1f);
                            phi_23877_ = vec3<f32>(0f, 0f, 0f);
                            phi_23876_ = 0i;
                            loop {
                                let _e5920 = phi_23878_;
                                let _e5922 = phi_23877_;
                                let _e5924 = phi_23876_;
                                local_134 = _e5922;
                                if (_e5924 < 4i) {
                                    local_31 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e5927 = local_31[_e5924];
                                    let _e5931 = global_22.member_1[1u];
                                    let _e5934 = ((_e5927 * 1000f) / (0.6f + (6f * _e5931)));
                                    let _e5936 = (-(_e5934) * _e5934);
                                    let _e5959 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5936 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5936 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5936 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5936 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5936 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5936 * 0.13495277f))));
                                    local_32 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e5962 = local_32[_e5924];
                                    let _e5964 = (_e5656 + (_e1383 * _e5962));
                                    local_131 = _e5959;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e5971 = local_89;
                                            let _e5972 = (_e5971 * vec4<f32>(_e5964.x, _e5964.y, _e5964.z, 1f));
                                            let _e5974 = (_e5972.x < 0f);
                                            phi_17014_ = _e5974;
                                            if !(_e5974) {
                                                phi_17014_ = (_e5972.x > 1f);
                                            }
                                            let _e5978 = phi_17014_;
                                            phi_17021_ = _e5978;
                                            if !(_e5978) {
                                                phi_17021_ = (_e5972.y < 0f);
                                            }
                                            let _e5983 = phi_17021_;
                                            phi_17028_ = _e5983;
                                            if !(_e5983) {
                                                phi_17028_ = (_e5972.y > 1f);
                                            }
                                            let _e5988 = phi_17028_;
                                            if _e5988 {
                                                phi_23908_ = 1f;
                                                break;
                                            }
                                            let _e5990 = local_90;
                                            let _e5994 = local_91;
                                            let _e6000 = global.member_23;
                                            let _e6001 = _e6000.xy;
                                            let _e6002 = (vec2<f32>(f32((_e5990 & 1i)), f32((_e5994 >> bitcast<u32>(1i)))) * _e6001);
                                            let _e6004 = min(_e5972.z, 1f);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6008 = global.member_25[2u];
                                                    local_95 = _e6008;
                                                    if (_e6008 <= 0f) {
                                                        let _e6012 = global.member_22[2u];
                                                        phi_23891_ = _e6012;
                                                        break;
                                                    }
                                                    let _e6015 = global.member_14[0i];
                                                    let _e6017 = local_92;
                                                    let _e6021 = local_93;
                                                    let _e6025 = local_94;
                                                    let _e6041 = global.member_25[3u];
                                                    phi_23891_ = max((_e6041 * (length(vec3<f32>(_e6017[0].x, _e6021[1].x, _e6025[2].x)) / length(vec3<f32>(_e6015[0].x, _e6015[1].x, _e6015[2].x)))), min(_e6041, 1f));
                                                    break;
                                                }
                                            }
                                            let _e6046 = phi_23891_;
                                            let _e6049 = (_e6002 + (_e5972.xy * _e6001));
                                            let _e6051 = global.member_22;
                                            let _e6052 = _e6051.xy;
                                            let _e6053 = (_e6052 * 0.5f);
                                            let _e6054 = (_e6002 + _e6053);
                                            let _e6056 = ((_e6002 + _e6001) - _e6053);
                                            let _e6061 = vec4<f32>(_e6054.x, _e6054.y, _e6056.x, _e6056.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6064 = local_95;
                                                    let _e6065 = i32(_e6064);
                                                    if (_e6065 > 0i) {
                                                        let _e6068 = global_3;
                                                        let _e6074 = (fract((52.982918f * fract(dot(_e6068.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                        phi_23907_ = vec2<f32>(cos(_e6074), sin(_e6074));
                                                        phi_23905_ = 0f;
                                                        phi_23904_ = 0f;
                                                        phi_23903_ = 0i;
                                                        loop {
                                                            let _e6081 = phi_23907_;
                                                            let _e6083 = phi_23905_;
                                                            let _e6085 = phi_23904_;
                                                            let _e6087 = phi_23903_;
                                                            local_96 = _e6085;
                                                            local_97 = _e6083;
                                                            if (_e6087 < _e6065) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e6091 = ((f32(_e6087) + 0.5f) * (1f / f32(_e6065)));
                                                                let _e6095 = (1f - (0.5f * _e6091));
                                                                let _e6100 = clamp((_e6049 + ((_e6081 * sqrt(_e6091)) * (_e6052 * _e6046))), _e6061.xy, _e6061.zw);
                                                                let _e6105 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6100.x, _e6100.y, _e6004).xy, _e6004);
                                                                phi_23907_ = vec2<f32>(((_e6081.x * -0.7373688f) - (_e6081.y * 0.6754903f)), ((_e6081.x * 0.6754903f) + (_e6081.y * -0.7373688f)));
                                                                phi_23905_ = (_e6083 + _e6095);
                                                                phi_23904_ = (_e6085 + (_e6095 * _e6105));
                                                                phi_23903_ = (_e6087 + 1i);
                                                            }
                                                        }
                                                        let _e6120 = local_96;
                                                        let _e6122 = local_97;
                                                        phi_23906_ = (_e6120 / _e6122);
                                                        break;
                                                    }
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e6127 = global.member_22[2u];
                                                            let _e6128 = i32(_e6127);
                                                            if (_e6128 <= 0i) {
                                                                let _e6132 = clamp(_e6049, _e6061.xy, _e6061.zw);
                                                                let _e6137 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6132.x, _e6132.y, _e6004).xy, _e6004);
                                                                phi_23902_ = _e6137;
                                                                break;
                                                            }
                                                            let _e6139 = ((_e6049 / _e6052) + vec2<f32>(0.5f, 0.5f));
                                                            let _e6140 = floor(_e6139);
                                                            let _e6141 = (_e6139 - _e6140);
                                                            let _e6143 = (_e6128 == 1i);
                                                            if _e6143 {
                                                                let _e6144 = (_e6141 * 2f);
                                                                local_27[0i] = (vec2<f32>(3f, 3f) - _e6144);
                                                                local_27[1i] = (vec2<f32>(1f, 1f) + _e6144);
                                                                let _e6150 = local_27[0i];
                                                                local_28[0i] = (((vec2<f32>(2f, 2f) - _e6141) / _e6150) - vec2<f32>(1f, 1f));
                                                                let _e6154 = local_27[1i];
                                                                local_28[1i] = ((_e6141 / _e6154) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e6158 = (_e6141 * 3f);
                                                                local_27[0i] = (vec2<f32>(4f, 4f) - _e6158);
                                                                local_27[1i] = vec2<f32>(7f, 7f);
                                                                local_27[2i] = (vec2<f32>(1f, 1f) + _e6158);
                                                                let _e6166 = local_27[0i];
                                                                local_28[0i] = (((vec2<f32>(3f, 3f) - (_e6141 * 2f)) / _e6166) - vec2<f32>(2f, 2f));
                                                                let _e6171 = local_27[1i];
                                                                local_28[1i] = ((vec2<f32>(3f, 3f) + _e6141) / _e6171);
                                                                let _e6174 = local_27[2i];
                                                                local_28[2i] = ((_e6141 / _e6174) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e6179 = select(3i, 2i, _e6143);
                                                            phi_23895_ = 0f;
                                                            phi_23892_ = 0i;
                                                            loop {
                                                                let _e6181 = phi_23895_;
                                                                let _e6183 = phi_23892_;
                                                                local_98 = _e6181;
                                                                if (_e6183 < _e6179) {
                                                                    phi_23901_ = _e6181;
                                                                    phi_23898_ = 0i;
                                                                    loop {
                                                                        let _e6186 = phi_23901_;
                                                                        let _e6188 = phi_23898_;
                                                                        local_133 = _e6186;
                                                                        if (_e6188 < _e6179) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e6192 = local_28[_e6188][0u];
                                                                            let _e6195 = local_28[_e6183][1u];
                                                                            let _e6201 = clamp((_e6052 * ((_e6140 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6192, _e6195))), _e6061.xy, _e6061.zw);
                                                                            let _e6204 = local_27[_e6188][0u];
                                                                            let _e6207 = local_27[_e6183][1u];
                                                                            let _e6213 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6201.x, _e6201.y, _e6004).xy, _e6004);
                                                                            phi_23901_ = (_e6186 + ((_e6204 * _e6207) * _e6213));
                                                                            phi_23898_ = (_e6188 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e8954 = local_133;
                                                                    phi_23895_ = _e8954;
                                                                    phi_23892_ = (_e6183 + 1i);
                                                                }
                                                            }
                                                            let _e6219 = local_98;
                                                            phi_23902_ = (_e6219 * select(0.0069444445f, 0.0625f, _e6143));
                                                            break;
                                                        }
                                                    }
                                                    let _e6222 = phi_23902_;
                                                    phi_23906_ = _e6222;
                                                    break;
                                                }
                                            }
                                            let _e6224 = phi_23906_;
                                            phi_23908_ = _e6224;
                                            break;
                                        }
                                    }
                                    let _e6226 = phi_23908_;
                                    local_132 = (_e5922 + ((_e5920 - _e5959) * _e6226));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e8930 = local_131;
                                    phi_23878_ = _e8930;
                                    let _e8933 = local_132;
                                    phi_23877_ = _e8933;
                                    phi_23876_ = (_e5924 + 1i);
                                }
                            }
                            let _e8964 = local_134;
                            phi_23931_ = _e8964;
                            break;
                        }
                    }
                    let _e6231 = phi_23931_;
                    phi_23932_ = _e6231;
                } else {
                    let _e6235 = global_22.member_1[1u];
                    let _e6238 = ((1200f / _e5347) / (0.6f + (6f * _e6235)));
                    let _e6240 = (-(_e6238) * _e6238);
                    phi_23932_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6240 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6240 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6240 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6240 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6240 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6240 * 0.13495277f))));
                }
                let _e6265 = phi_23932_;
                let _e6266 = dot(_e1394, _e1383);
                phi_24034_ = (_e5458 + ((_e6265 * _e2036) * (((smoothstep(0.1f, -0.3f, _e6266) * clamp((0.3f - _e6266), 0f, 1f)) * _e5335) * 2f)));
            }
            let _e6277 = phi_24034_;
            let _e6280 = global.member_13[3u];
            phi_24045_ = _e5543;
            phi_24033_ = _e6277;
            if (_e6280 > 0.5f) {
                let _e6283 = global.member_11;
                let _e6288 = global.member_11[3u];
                let _e6290 = global_3;
                let _e6291 = _e6290.xy;
                let _e6293 = global.member_12;
                let _e6298 = global.member_13;
                let _e6301 = clamp(floor((_e6291 * _e6293.xy)), vec2<f32>(0f, 0f), (_e6298.xy - vec2<f32>(1f, 1f)));
                let _e6306 = global.member_12[2u];
                let _e6310 = global.member_12[3u];
                let _e6315 = global.member_13[2u];
                let _e6320 = global.member_13[1u];
                let _e6326 = global.member_13[0u];
                let _e6330 = u32(((((clamp(floor(((log2(max((dot(_e6283.xyz, _e1387) + _e6288), 0.000001f)) * _e6306) + _e6310)), 0f, (_e6315 - 1f)) * _e6320) + _e6301.y) * _e6326) + _e6301.x));
                let _e6337 = global_20.member[(_e6330 >> bitcast<u32>(2i))][(_e6330 & 3u)];
                let _e6338 = (_e6337 & 65535u);
                phi_24076_ = _e5543;
                phi_24035_ = _e6277;
                phi_23964_ = _e6338;
                loop {
                    let _e6342 = phi_24076_;
                    let _e6344 = phi_24035_;
                    let _e6346 = phi_23964_;
                    local_146 = _e6342;
                    local_147 = _e6344;
                    if (_e6346 < (_e6338 + (_e6337 >> bitcast<u32>(16i)))) {
                        let _e6349 = (_e6346 / 3u);
                        let _e6356 = global_21.member[(_e6349 >> bitcast<u32>(2i))][(_e6349 & 3u)];
                        let _e6362 = ((_e6356 >> bitcast<u32>(((_e6346 - (_e6349 * 3u)) * 10u))) & 1023u);
                        let _e6365 = global_16.member[_e6362];
                        let _e6367 = (_e6365.xyz - _e1387);
                        let _e6368 = dot(_e6367, _e6367);
                        let _e6370 = (_e6368 * _e6365.w);
                        let _e6373 = clamp((1f - (_e6370 * _e6370)), 0f, 1f);
                        let _e6376 = (_e6367 * inverseSqrt(max(_e6368, 0.00000001f)));
                        let _e6379 = global_18.member[_e6362];
                        let _e6382 = global_19.member[_e6362];
                        let _e6390 = clamp(((dot(-(_e6376), _e6382.xyz) * _e6379.w) + _e6382.w), 0f, 1f);
                        let _e6397 = (_e6379.xyz * ((((_e6373 * _e6373) * _e6390) * _e6390) / max(_e6368, 0.0001f)));
                        if _e1397 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e6401 = global.member_21[2u];
                                    let _e6402 = u32(_e6401);
                                    if (_e6362 < _e6402) {
                                        let _e6406 = global.member_26[_e6362];
                                        let _e6409 = global.member_15[_e6362];
                                        let _e6418 = (_e6406.z * max((_e6409 * vec4<f32>(_e1387.x, _e1387.y, _e1387.z, 1f)).w, 0f));
                                        let _e6421 = global.member_25[0u];
                                        let _e6427 = global.member_25[1u];
                                        let _e6430 = ((_e1387 + (_e1394 * (_e6418 * _e6421))) + (_e6376 * (_e6418 * _e6427)));
                                        let _e6435 = (_e6409 * vec4<f32>(_e6430.x, _e6430.y, _e6430.z, 1f));
                                        if (_e6435.w <= 0f) {
                                            phi_24113_ = 1f;
                                            break;
                                        }
                                        let _e6440 = (_e6435.xyz / vec3(_e6435.w));
                                        let _e6442 = (_e6440.x < 0f);
                                        phi_17766_ = _e6442;
                                        if !(_e6442) {
                                            phi_17766_ = (_e6440.x > 1f);
                                        }
                                        let _e6446 = phi_17766_;
                                        phi_17773_ = _e6446;
                                        if !(_e6446) {
                                            phi_17773_ = (_e6440.y < 0f);
                                        }
                                        let _e6451 = phi_17773_;
                                        phi_17780_ = _e6451;
                                        if !(_e6451) {
                                            phi_17780_ = (_e6440.y > 1f);
                                        }
                                        let _e6456 = phi_17780_;
                                        phi_17787_ = _e6456;
                                        if !(_e6456) {
                                            phi_17787_ = (_e6440.z > 1f);
                                        }
                                        let _e6461 = phi_17787_;
                                        if _e6461 {
                                            phi_24113_ = 1f;
                                            break;
                                        }
                                        let _e6464 = _e6406.xy;
                                        let _e6466 = global.member_23;
                                        let _e6467 = _e6466.zw;
                                        let _e6470 = global.member_25[3u];
                                        let _e6472 = (_e6464 + (_e6440.xy * _e6467));
                                        let _e6474 = global.member_22;
                                        let _e6475 = _e6474.xy;
                                        let _e6476 = (_e6475 * 0.5f);
                                        let _e6477 = (_e6464 + _e6476);
                                        let _e6479 = ((_e6464 + _e6467) - _e6476);
                                        let _e6484 = vec4<f32>(_e6477.x, _e6477.y, _e6479.x, _e6479.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e6488 = global.member_25[2u];
                                                let _e6489 = i32(_e6488);
                                                if (_e6489 > 0i) {
                                                    let _e6496 = (fract((52.982918f * fract(dot(_e6291, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                    phi_24112_ = vec2<f32>(cos(_e6496), sin(_e6496));
                                                    phi_24110_ = 0f;
                                                    phi_24109_ = 0f;
                                                    phi_24108_ = 0i;
                                                    loop {
                                                        let _e6503 = phi_24112_;
                                                        let _e6505 = phi_24110_;
                                                        let _e6507 = phi_24109_;
                                                        let _e6509 = phi_24108_;
                                                        local_99 = _e6507;
                                                        local_100 = _e6505;
                                                        if (_e6509 < _e6489) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e6513 = ((f32(_e6509) + 0.5f) * (1f / f32(_e6489)));
                                                            let _e6517 = (1f - (0.5f * _e6513));
                                                            let _e6522 = clamp((_e6472 + ((_e6503 * sqrt(_e6513)) * (_e6475 * _e6470))), _e6484.xy, _e6484.zw);
                                                            let _e6527 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6522.x, _e6522.y, _e6440.z).xy, _e6440.z);
                                                            phi_24112_ = vec2<f32>(((_e6503.x * -0.7373688f) - (_e6503.y * 0.6754903f)), ((_e6503.x * 0.6754903f) + (_e6503.y * -0.7373688f)));
                                                            phi_24110_ = (_e6505 + _e6517);
                                                            phi_24109_ = (_e6507 + (_e6517 * _e6527));
                                                            phi_24108_ = (_e6509 + 1i);
                                                        }
                                                    }
                                                    let _e6542 = local_99;
                                                    let _e6544 = local_100;
                                                    phi_24111_ = (_e6542 / _e6544);
                                                    break;
                                                }
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e6549 = global.member_22[2u];
                                                        let _e6550 = i32(_e6549);
                                                        if (_e6550 <= 0i) {
                                                            let _e6554 = clamp(_e6472, _e6484.xy, _e6484.zw);
                                                            let _e6559 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6554.x, _e6554.y, _e6440.z).xy, _e6440.z);
                                                            phi_24107_ = _e6559;
                                                            break;
                                                        }
                                                        let _e6561 = ((_e6472 / _e6475) + vec2<f32>(0.5f, 0.5f));
                                                        let _e6562 = floor(_e6561);
                                                        let _e6563 = (_e6561 - _e6562);
                                                        let _e6565 = (_e6550 == 1i);
                                                        if _e6565 {
                                                            let _e6566 = (_e6563 * 2f);
                                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e6566);
                                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e6566);
                                                            let _e6572 = local_23[0i];
                                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e6563) / _e6572) - vec2<f32>(1f, 1f));
                                                            let _e6576 = local_23[1i];
                                                            local_24[1i] = ((_e6563 / _e6576) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e6580 = (_e6563 * 3f);
                                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e6580);
                                                            local_23[1i] = vec2<f32>(7f, 7f);
                                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e6580);
                                                            let _e6588 = local_23[0i];
                                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e6563 * 2f)) / _e6588) - vec2<f32>(2f, 2f));
                                                            let _e6593 = local_23[1i];
                                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e6563) / _e6593);
                                                            let _e6596 = local_23[2i];
                                                            local_24[2i] = ((_e6563 / _e6596) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e6601 = select(3i, 2i, _e6565);
                                                        phi_24100_ = 0f;
                                                        phi_24097_ = 0i;
                                                        loop {
                                                            let _e6603 = phi_24100_;
                                                            let _e6605 = phi_24097_;
                                                            local_101 = _e6603;
                                                            if (_e6605 < _e6601) {
                                                                phi_24106_ = _e6603;
                                                                phi_24103_ = 0i;
                                                                loop {
                                                                    let _e6608 = phi_24106_;
                                                                    let _e6610 = phi_24103_;
                                                                    local_137 = _e6608;
                                                                    if (_e6610 < _e6601) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e6614 = local_24[_e6610][0u];
                                                                        let _e6617 = local_24[_e6605][1u];
                                                                        let _e6623 = clamp((_e6475 * ((_e6562 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6614, _e6617))), _e6484.xy, _e6484.zw);
                                                                        let _e6626 = local_23[_e6610][0u];
                                                                        let _e6629 = local_23[_e6605][1u];
                                                                        let _e6635 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6623.x, _e6623.y, _e6440.z).xy, _e6440.z);
                                                                        phi_24106_ = (_e6608 + ((_e6626 * _e6629) * _e6635));
                                                                        phi_24103_ = (_e6610 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8986 = local_137;
                                                                phi_24100_ = _e8986;
                                                                phi_24097_ = (_e6605 + 1i);
                                                            }
                                                        }
                                                        let _e6641 = local_101;
                                                        phi_24107_ = (_e6641 * select(0.0069444445f, 0.0625f, _e6565));
                                                        break;
                                                    }
                                                }
                                                let _e6644 = phi_24107_;
                                                phi_24111_ = _e6644;
                                                break;
                                            }
                                        }
                                        let _e6646 = phi_24111_;
                                        phi_24113_ = _e6646;
                                        break;
                                    }
                                    let _e6647 = (_e6362 - _e6402);
                                    let _e6650 = global.member_21[3u];
                                    if (_e6647 >= u32(_e6650)) {
                                        phi_24113_ = 1f;
                                        break;
                                    }
                                    let _e6655 = global.member_27[_e6647];
                                    let _e6658 = global.member_28[_e6647];
                                    let _e6660 = _e6655.xyz;
                                    let _e6663 = (_e6655.w * length((_e1387 - _e6660)));
                                    let _e6666 = global.member_25[0u];
                                    let _e6672 = global.member_25[1u];
                                    let _e6676 = (((_e1387 + (_e1394 * (_e6663 * _e6666))) + (_e6376 * (_e6663 * _e6672))) - _e6660);
                                    let _e6677 = abs(_e6676);
                                    let _e6680 = (_e6677.x >= _e6677.y);
                                    phi_17859_ = _e6680;
                                    if _e6680 {
                                        phi_17859_ = (_e6677.x >= _e6677.z);
                                    }
                                    let _e6684 = phi_17859_;
                                    if _e6684 {
                                        phi_24079_ = select(1i, 0i, (_e6676.x > 0f));
                                        phi_24077_ = _e6677.x;
                                    } else {
                                        let _e6689 = (_e6677.y >= _e6677.z);
                                        if _e6689 {
                                            phi_24080_ = select(3i, 2i, (_e6676.y > 0f));
                                        } else {
                                            phi_24080_ = select(5i, 4i, (_e6676.z > 0f));
                                        }
                                        let _e6697 = phi_24080_;
                                        phi_24079_ = _e6697;
                                        phi_24077_ = select(_e6677.z, _e6677.y, _e6689);
                                    }
                                    let _e6700 = phi_24079_;
                                    let _e6702 = phi_24077_;
                                    if (_e6702 <= 0f) {
                                        phi_24113_ = 1f;
                                        break;
                                    }
                                    local_25 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e6705 = local_25[_e6700];
                                    local_26 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e6708 = local_26[_e6700];
                                    let _e6713 = global.member_24[2u];
                                    let _e6716 = (vec2<f32>(dot(_e6676, _e6705), dot(_e6676, _e6708)) / vec2((_e6702 * _e6713)));
                                    let _e6720 = (_e6658.z + (_e6658.w / _e6702));
                                    if (_e6720 > 1f) {
                                        phi_24113_ = 1f;
                                        break;
                                    }
                                    let _e6735 = global.member_24;
                                    let _e6736 = _e6735.xy;
                                    let _e6738 = (_e6658.xy + (vec2<f32>(f32((_e6700 - (i32(floor((f32(_e6700) / f32(3i)))) * 3i))), f32((_e6700 / 3i))) * _e6736));
                                    let _e6748 = global.member_25[3u];
                                    let _e6750 = (_e6738 + (vec2<f32>((0.5f + (0.5f * _e6716.x)), (0.5f - (0.5f * _e6716.y))) * _e6736));
                                    let _e6752 = global.member_22;
                                    let _e6753 = _e6752.xy;
                                    let _e6754 = (_e6753 * 0.5f);
                                    let _e6755 = (_e6738 + _e6754);
                                    let _e6757 = ((_e6738 + _e6736) - _e6754);
                                    let _e6762 = vec4<f32>(_e6755.x, _e6755.y, _e6757.x, _e6757.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6766 = global.member_25[2u];
                                            let _e6767 = i32(_e6766);
                                            if (_e6767 > 0i) {
                                                let _e6774 = (fract((52.982918f * fract(dot(_e6291, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_24096_ = vec2<f32>(cos(_e6774), sin(_e6774));
                                                phi_24094_ = 0f;
                                                phi_24093_ = 0f;
                                                phi_24092_ = 0i;
                                                loop {
                                                    let _e6781 = phi_24096_;
                                                    let _e6783 = phi_24094_;
                                                    let _e6785 = phi_24093_;
                                                    let _e6787 = phi_24092_;
                                                    local_102 = _e6785;
                                                    local_103 = _e6783;
                                                    if (_e6787 < _e6767) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6791 = ((f32(_e6787) + 0.5f) * (1f / f32(_e6767)));
                                                        let _e6795 = (1f - (0.5f * _e6791));
                                                        let _e6800 = clamp((_e6750 + ((_e6781 * sqrt(_e6791)) * (_e6753 * _e6748))), _e6762.xy, _e6762.zw);
                                                        let _e6805 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6800.x, _e6800.y, _e6720).xy, _e6720);
                                                        phi_24096_ = vec2<f32>(((_e6781.x * -0.7373688f) - (_e6781.y * 0.6754903f)), ((_e6781.x * 0.6754903f) + (_e6781.y * -0.7373688f)));
                                                        phi_24094_ = (_e6783 + _e6795);
                                                        phi_24093_ = (_e6785 + (_e6795 * _e6805));
                                                        phi_24092_ = (_e6787 + 1i);
                                                    }
                                                }
                                                let _e6820 = local_102;
                                                let _e6822 = local_103;
                                                phi_24095_ = (_e6820 / _e6822);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6827 = global.member_22[2u];
                                                    let _e6828 = i32(_e6827);
                                                    if (_e6828 <= 0i) {
                                                        let _e6832 = clamp(_e6750, _e6762.xy, _e6762.zw);
                                                        let _e6837 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6832.x, _e6832.y, _e6720).xy, _e6720);
                                                        phi_24091_ = _e6837;
                                                        break;
                                                    }
                                                    let _e6839 = ((_e6750 / _e6753) + vec2<f32>(0.5f, 0.5f));
                                                    let _e6840 = floor(_e6839);
                                                    let _e6841 = (_e6839 - _e6840);
                                                    let _e6843 = (_e6828 == 1i);
                                                    if _e6843 {
                                                        let _e6844 = (_e6841 * 2f);
                                                        local_21[0i] = (vec2<f32>(3f, 3f) - _e6844);
                                                        local_21[1i] = (vec2<f32>(1f, 1f) + _e6844);
                                                        let _e6850 = local_21[0i];
                                                        local_22[0i] = (((vec2<f32>(2f, 2f) - _e6841) / _e6850) - vec2<f32>(1f, 1f));
                                                        let _e6854 = local_21[1i];
                                                        local_22[1i] = ((_e6841 / _e6854) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e6858 = (_e6841 * 3f);
                                                        local_21[0i] = (vec2<f32>(4f, 4f) - _e6858);
                                                        local_21[1i] = vec2<f32>(7f, 7f);
                                                        local_21[2i] = (vec2<f32>(1f, 1f) + _e6858);
                                                        let _e6866 = local_21[0i];
                                                        local_22[0i] = (((vec2<f32>(3f, 3f) - (_e6841 * 2f)) / _e6866) - vec2<f32>(2f, 2f));
                                                        let _e6871 = local_21[1i];
                                                        local_22[1i] = ((vec2<f32>(3f, 3f) + _e6841) / _e6871);
                                                        let _e6874 = local_21[2i];
                                                        local_22[2i] = ((_e6841 / _e6874) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e6879 = select(3i, 2i, _e6843);
                                                    phi_24084_ = 0f;
                                                    phi_24081_ = 0i;
                                                    loop {
                                                        let _e6881 = phi_24084_;
                                                        let _e6883 = phi_24081_;
                                                        local_104 = _e6881;
                                                        if (_e6883 < _e6879) {
                                                            phi_24090_ = _e6881;
                                                            phi_24087_ = 0i;
                                                            loop {
                                                                let _e6886 = phi_24090_;
                                                                let _e6888 = phi_24087_;
                                                                local_138 = _e6886;
                                                                if (_e6888 < _e6879) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e6892 = local_22[_e6888][0u];
                                                                    let _e6895 = local_22[_e6883][1u];
                                                                    let _e6901 = clamp((_e6753 * ((_e6840 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6892, _e6895))), _e6762.xy, _e6762.zw);
                                                                    let _e6904 = local_21[_e6888][0u];
                                                                    let _e6907 = local_21[_e6883][1u];
                                                                    let _e6913 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6901.x, _e6901.y, _e6720).xy, _e6720);
                                                                    phi_24090_ = (_e6886 + ((_e6904 * _e6907) * _e6913));
                                                                    phi_24087_ = (_e6888 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9005 = local_138;
                                                            phi_24084_ = _e9005;
                                                            phi_24081_ = (_e6883 + 1i);
                                                        }
                                                    }
                                                    let _e6919 = local_104;
                                                    phi_24091_ = (_e6919 * select(0.0069444445f, 0.0625f, _e6843));
                                                    break;
                                                }
                                            }
                                            let _e6922 = phi_24091_;
                                            phi_24095_ = _e6922;
                                            break;
                                        }
                                    }
                                    let _e6924 = phi_24095_;
                                    phi_24113_ = _e6924;
                                    break;
                                }
                            }
                            let _e6926 = phi_24113_;
                            phi_24114_ = _e6926;
                        } else {
                            phi_24114_ = 1f;
                        }
                        let _e6928 = phi_24114_;
                        let _e6930 = dot(_e5386, _e6376);
                        let _e6932 = vec3<f32>(dot(_e5379, _e6376), _e6930, dot(_e5393, _e6376));
                        if _e5330 {
                            let _e6933 = clamp(_e6932, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e6937 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e6933 * _e6933)), vec3<f32>(0f, 0f, 0f)));
                            phi_24116_ = vec3<f32>(0f, 0f, 0f);
                            phi_24115_ = 0i;
                            loop {
                                let _e6939 = phi_24116_;
                                let _e6941 = phi_24115_;
                                local_105 = _e6939;
                                if (_e6941 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6946 = local_3[_e6941];
                                    let _e6949 = local_2[_e6941];
                                    let _e6953 = local_3[_e6941];
                                    let _e6955 = local_2[_e6941];
                                    let _e6963 = local_1[_e6941];
                                    let _e6966 = local[_e6941];
                                    let _e6970 = local_1[_e6941];
                                    let _e6972 = local[_e6941];
                                    phi_24116_ = (_e6939 + ((((max(_e6933, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e6933 * _e6946) - (_e6937 * _e6949)), vec3<f32>(0f, 0f, 0f)) + max(((_e6933 * _e6953) + (_e6937 * _e6955)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e6933 * _e6963) - (_e6937 * _e6966)), vec3<f32>(0f, 0f, 0f)) + max(((_e6933 * _e6970) + (_e6937 * _e6972)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e6941 == 0i))));
                                    phi_24115_ = (_e6941 + 1i);
                                }
                            }
                            let _e6986 = local_105;
                            phi_24117_ = mix(max(_e6932, vec3<f32>(0f, 0f, 0f)), _e6986, _e5318);
                        } else {
                            phi_24117_ = vec3(max(_e6930, 0f));
                        }
                        let _e6991 = phi_24117_;
                        let _e6994 = (_e6344 + ((_e6991 * _e6397) * _e6928));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6997 = normalize((_e6376 + _e1389));
                                let _e6999 = clamp(dot(_e5307, _e6376), 0f, 1f);
                                if (_e6999 <= 0f) {
                                    phi_24165_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e7002 = clamp(dot(_e5307, _e6997), 0f, 1f);
                                let _e7012 = global_22.member_2[0u];
                                let _e7014 = clamp((_e2938 * _e7012), 0.045f, 1f);
                                let _e7015 = (_e7014 * _e7014);
                                let _e7016 = (_e7015 * _e7015);
                                let _e7017 = (_e7002 * _e7002);
                                let _e7020 = ((_e7017 * (_e7016 - 1f)) + 1f);
                                let _e7024 = (_e5309 * _e5309);
                                let _e7025 = (1f - _e7016);
                                let _e7030 = (_e6999 * _e6999);
                                let _e7038 = ((_e7016 / ((3.1415927f * _e7020) * _e7020)) * (0.5f / max(((_e6999 * sqrt(((_e7024 * _e7025) + _e7016))) + (_e5309 * sqrt(((_e7030 * _e7025) + _e7016)))), 0.00001f)));
                                let _e7041 = global_22.member_2[3u];
                                phi_24164_ = _e7038;
                                if (_e7041 > 0.5f) {
                                    let _e7045 = global_22.member_2[1u];
                                    let _e7047 = clamp((_e2938 * _e7045), 0.045f, 1f);
                                    let _e7048 = (_e7047 * _e7047);
                                    let _e7049 = (_e7048 * _e7048);
                                    let _e7052 = ((_e7017 * (_e7049 - 1f)) + 1f);
                                    let _e7056 = (1f - _e7049);
                                    let _e7071 = global_22.member_2[2u];
                                    phi_24164_ = mix(_e7038, ((_e7049 / ((3.1415927f * _e7052) * _e7052)) * (0.5f / max(((_e6999 * sqrt(((_e7024 * _e7056) + _e7049))) + (_e5309 * sqrt(((_e7030 * _e7056) + _e7049)))), 0.00001f))), _e7071);
                                }
                                let _e7074 = phi_24164_;
                                phi_24165_ = ((_e5313 + ((vec3<f32>(1f, 1f, 1f) - _e5313) * pow((1f - clamp(dot(_e1389, _e6997), 0f, 1f)), 5f))) * ((_e7074 * 3.1415927f) * _e6999));
                                break;
                            }
                        }
                        let _e7079 = phi_24165_;
                        local_135 = (_e6342 + ((_e7079 * _e6397) * _e6928));
                        phi_14730_ = _e5336;
                        if _e5336 {
                            phi_14730_ = (dot(_e1394, _e6376) < 0.1f);
                        }
                        let _e7086 = phi_14730_;
                        phi_25134_ = _e6994;
                        if _e7086 {
                            if _e1397 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7090 = global.member_21[2u];
                                        let _e7093 = global.member_21[3u];
                                        if (_e6362 >= u32((_e7090 + _e7093))) {
                                            let _e7100 = global_22.member_1[1u];
                                            let _e7103 = ((1200f / _e5347) / (0.6f + (6f * _e7100)));
                                            let _e7105 = (-(_e7103) * _e7103);
                                            phi_24308_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e7105 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e7105 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e7105 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e7105 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e7105 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e7105 * 0.13495277f))));
                                            break;
                                        }
                                        let _e7130 = (_e1387 - (_e1394 * 0.004f));
                                        let _e7132 = (_e7130 + (_e6376 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7134 = u32(_e7090);
                                                let _e7135 = (_e6362 < _e7134);
                                                local_112 = _e7135;
                                                local_116 = _e7134;
                                                if _e7135 {
                                                    let _e7138 = global.member_26[_e6362];
                                                    let _e7141 = global.member_15[_e6362];
                                                    let _e7150 = (_e7138.z * max((_e7141 * vec4<f32>(_e7132.x, _e7132.y, _e7132.z, 1f)).w, 0f));
                                                    let _e7153 = global.member_25[0u];
                                                    let _e7159 = global.member_25[1u];
                                                    let _e7162 = ((_e7132 + (_e1394 * (_e7150 * _e7153))) + (_e6376 * (_e7150 * _e7159)));
                                                    let _e7167 = (_e7141 * vec4<f32>(_e7162.x, _e7162.y, _e7162.z, 1f));
                                                    if (_e7167.w <= 0f) {
                                                        phi_24227_ = 1f;
                                                        break;
                                                    }
                                                    let _e7172 = (_e7167.xyz / vec3(_e7167.w));
                                                    let _e7174 = (_e7172.x < 0f);
                                                    phi_19219_ = _e7174;
                                                    if !(_e7174) {
                                                        phi_19219_ = (_e7172.x > 1f);
                                                    }
                                                    let _e7178 = phi_19219_;
                                                    phi_19226_ = _e7178;
                                                    if !(_e7178) {
                                                        phi_19226_ = (_e7172.y < 0f);
                                                    }
                                                    let _e7183 = phi_19226_;
                                                    phi_19233_ = _e7183;
                                                    if !(_e7183) {
                                                        phi_19233_ = (_e7172.y > 1f);
                                                    }
                                                    let _e7188 = phi_19233_;
                                                    phi_19240_ = _e7188;
                                                    if !(_e7188) {
                                                        phi_19240_ = (_e7172.z > 1f);
                                                    }
                                                    let _e7193 = phi_19240_;
                                                    if _e7193 {
                                                        phi_24227_ = 1f;
                                                        break;
                                                    }
                                                    let _e7196 = _e7138.xy;
                                                    let _e7198 = global.member_23;
                                                    let _e7199 = _e7198.zw;
                                                    let _e7202 = global.member_25[3u];
                                                    let _e7204 = (_e7196 + (_e7172.xy * _e7199));
                                                    let _e7206 = global.member_22;
                                                    let _e7207 = _e7206.xy;
                                                    let _e7208 = (_e7207 * 0.5f);
                                                    let _e7209 = (_e7196 + _e7208);
                                                    let _e7211 = ((_e7196 + _e7199) - _e7208);
                                                    let _e7216 = vec4<f32>(_e7209.x, _e7209.y, _e7211.x, _e7211.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e7220 = global.member_25[2u];
                                                            let _e7221 = i32(_e7220);
                                                            if (_e7221 > 0i) {
                                                                let _e7228 = (fract((52.982918f * fract(dot(_e6291, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                phi_24226_ = vec2<f32>(cos(_e7228), sin(_e7228));
                                                                phi_24224_ = 0f;
                                                                phi_24223_ = 0f;
                                                                phi_24222_ = 0i;
                                                                loop {
                                                                    let _e7235 = phi_24226_;
                                                                    let _e7237 = phi_24224_;
                                                                    let _e7239 = phi_24223_;
                                                                    let _e7241 = phi_24222_;
                                                                    local_106 = _e7239;
                                                                    local_107 = _e7237;
                                                                    if (_e7241 < _e7221) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e7245 = ((f32(_e7241) + 0.5f) * (1f / f32(_e7221)));
                                                                        let _e7249 = (1f - (0.5f * _e7245));
                                                                        let _e7254 = clamp((_e7204 + ((_e7235 * sqrt(_e7245)) * (_e7207 * _e7202))), _e7216.xy, _e7216.zw);
                                                                        let _e7259 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7254.x, _e7254.y, _e7172.z).xy, _e7172.z);
                                                                        phi_24226_ = vec2<f32>(((_e7235.x * -0.7373688f) - (_e7235.y * 0.6754903f)), ((_e7235.x * 0.6754903f) + (_e7235.y * -0.7373688f)));
                                                                        phi_24224_ = (_e7237 + _e7249);
                                                                        phi_24223_ = (_e7239 + (_e7249 * _e7259));
                                                                        phi_24222_ = (_e7241 + 1i);
                                                                    }
                                                                }
                                                                let _e7274 = local_106;
                                                                let _e7276 = local_107;
                                                                phi_24225_ = (_e7274 / _e7276);
                                                                break;
                                                            }
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e7281 = global.member_22[2u];
                                                                    let _e7282 = i32(_e7281);
                                                                    if (_e7282 <= 0i) {
                                                                        let _e7286 = clamp(_e7204, _e7216.xy, _e7216.zw);
                                                                        let _e7291 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7286.x, _e7286.y, _e7172.z).xy, _e7172.z);
                                                                        phi_24221_ = _e7291;
                                                                        break;
                                                                    }
                                                                    let _e7293 = ((_e7204 / _e7207) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e7294 = floor(_e7293);
                                                                    let _e7295 = (_e7293 - _e7294);
                                                                    let _e7297 = (_e7282 == 1i);
                                                                    if _e7297 {
                                                                        let _e7298 = (_e7295 * 2f);
                                                                        local_15[0i] = (vec2<f32>(3f, 3f) - _e7298);
                                                                        local_15[1i] = (vec2<f32>(1f, 1f) + _e7298);
                                                                        let _e7304 = local_15[0i];
                                                                        local_16[0i] = (((vec2<f32>(2f, 2f) - _e7295) / _e7304) - vec2<f32>(1f, 1f));
                                                                        let _e7308 = local_15[1i];
                                                                        local_16[1i] = ((_e7295 / _e7308) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e7312 = (_e7295 * 3f);
                                                                        local_15[0i] = (vec2<f32>(4f, 4f) - _e7312);
                                                                        local_15[1i] = vec2<f32>(7f, 7f);
                                                                        local_15[2i] = (vec2<f32>(1f, 1f) + _e7312);
                                                                        let _e7320 = local_15[0i];
                                                                        local_16[0i] = (((vec2<f32>(3f, 3f) - (_e7295 * 2f)) / _e7320) - vec2<f32>(2f, 2f));
                                                                        let _e7325 = local_15[1i];
                                                                        local_16[1i] = ((vec2<f32>(3f, 3f) + _e7295) / _e7325);
                                                                        let _e7328 = local_15[2i];
                                                                        local_16[2i] = ((_e7295 / _e7328) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e7333 = select(3i, 2i, _e7297);
                                                                    phi_24214_ = 0f;
                                                                    phi_24211_ = 0i;
                                                                    loop {
                                                                        let _e7335 = phi_24214_;
                                                                        let _e7337 = phi_24211_;
                                                                        local_108 = _e7335;
                                                                        if (_e7337 < _e7333) {
                                                                            phi_24220_ = _e7335;
                                                                            phi_24217_ = 0i;
                                                                            loop {
                                                                                let _e7340 = phi_24220_;
                                                                                let _e7342 = phi_24217_;
                                                                                local_139 = _e7340;
                                                                                if (_e7342 < _e7333) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e7346 = local_16[_e7342][0u];
                                                                                    let _e7349 = local_16[_e7337][1u];
                                                                                    let _e7355 = clamp((_e7207 * ((_e7294 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7346, _e7349))), _e7216.xy, _e7216.zw);
                                                                                    let _e7358 = local_15[_e7342][0u];
                                                                                    let _e7361 = local_15[_e7337][1u];
                                                                                    let _e7367 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7355.x, _e7355.y, _e7172.z).xy, _e7172.z);
                                                                                    phi_24220_ = (_e7340 + ((_e7358 * _e7361) * _e7367));
                                                                                    phi_24217_ = (_e7342 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e9033 = local_139;
                                                                            phi_24214_ = _e9033;
                                                                            phi_24211_ = (_e7337 + 1i);
                                                                        }
                                                                    }
                                                                    let _e7373 = local_108;
                                                                    phi_24221_ = (_e7373 * select(0.0069444445f, 0.0625f, _e7297));
                                                                    break;
                                                                }
                                                            }
                                                            let _e7376 = phi_24221_;
                                                            phi_24225_ = _e7376;
                                                            break;
                                                        }
                                                    }
                                                    let _e7378 = phi_24225_;
                                                    phi_24227_ = _e7378;
                                                    break;
                                                }
                                                let _e7379 = (_e6362 - _e7134);
                                                if (_e7379 >= u32(_e7093)) {
                                                    phi_24227_ = 1f;
                                                    break;
                                                }
                                                let _e7384 = global.member_27[_e7379];
                                                let _e7387 = global.member_28[_e7379];
                                                let _e7389 = _e7384.xyz;
                                                let _e7392 = (_e7384.w * length((_e7132 - _e7389)));
                                                let _e7395 = global.member_25[0u];
                                                let _e7401 = global.member_25[1u];
                                                let _e7405 = (((_e7132 + (_e1394 * (_e7392 * _e7395))) + (_e6376 * (_e7392 * _e7401))) - _e7389);
                                                let _e7406 = abs(_e7405);
                                                let _e7409 = (_e7406.x >= _e7406.y);
                                                phi_19312_ = _e7409;
                                                if _e7409 {
                                                    phi_19312_ = (_e7406.x >= _e7406.z);
                                                }
                                                let _e7413 = phi_19312_;
                                                if _e7413 {
                                                    phi_24193_ = select(1i, 0i, (_e7405.x > 0f));
                                                    phi_24191_ = _e7406.x;
                                                } else {
                                                    let _e7418 = (_e7406.y >= _e7406.z);
                                                    if _e7418 {
                                                        phi_24194_ = select(3i, 2i, (_e7405.y > 0f));
                                                    } else {
                                                        phi_24194_ = select(5i, 4i, (_e7405.z > 0f));
                                                    }
                                                    let _e7426 = phi_24194_;
                                                    phi_24193_ = _e7426;
                                                    phi_24191_ = select(_e7406.z, _e7406.y, _e7418);
                                                }
                                                let _e7429 = phi_24193_;
                                                let _e7431 = phi_24191_;
                                                if (_e7431 <= 0f) {
                                                    phi_24227_ = 1f;
                                                    break;
                                                }
                                                local_17 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e7434 = local_17[_e7429];
                                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e7437 = local_18[_e7429];
                                                let _e7442 = global.member_24[2u];
                                                let _e7445 = (vec2<f32>(dot(_e7405, _e7434), dot(_e7405, _e7437)) / vec2((_e7431 * _e7442)));
                                                let _e7449 = (_e7387.z + (_e7387.w / _e7431));
                                                if (_e7449 > 1f) {
                                                    phi_24227_ = 1f;
                                                    break;
                                                }
                                                let _e7464 = global.member_24;
                                                let _e7465 = _e7464.xy;
                                                let _e7467 = (_e7387.xy + (vec2<f32>(f32((_e7429 - (i32(floor((f32(_e7429) / f32(3i)))) * 3i))), f32((_e7429 / 3i))) * _e7465));
                                                let _e7477 = global.member_25[3u];
                                                let _e7479 = (_e7467 + (vec2<f32>((0.5f + (0.5f * _e7445.x)), (0.5f - (0.5f * _e7445.y))) * _e7465));
                                                let _e7481 = global.member_22;
                                                let _e7482 = _e7481.xy;
                                                let _e7483 = (_e7482 * 0.5f);
                                                let _e7484 = (_e7467 + _e7483);
                                                let _e7486 = ((_e7467 + _e7465) - _e7483);
                                                let _e7491 = vec4<f32>(_e7484.x, _e7484.y, _e7486.x, _e7486.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e7495 = global.member_25[2u];
                                                        let _e7496 = i32(_e7495);
                                                        if (_e7496 > 0i) {
                                                            let _e7503 = (fract((52.982918f * fract(dot(_e6291, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                            phi_24210_ = vec2<f32>(cos(_e7503), sin(_e7503));
                                                            phi_24208_ = 0f;
                                                            phi_24207_ = 0f;
                                                            phi_24206_ = 0i;
                                                            loop {
                                                                let _e7510 = phi_24210_;
                                                                let _e7512 = phi_24208_;
                                                                let _e7514 = phi_24207_;
                                                                let _e7516 = phi_24206_;
                                                                local_109 = _e7514;
                                                                local_110 = _e7512;
                                                                if (_e7516 < _e7496) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7520 = ((f32(_e7516) + 0.5f) * (1f / f32(_e7496)));
                                                                    let _e7524 = (1f - (0.5f * _e7520));
                                                                    let _e7529 = clamp((_e7479 + ((_e7510 * sqrt(_e7520)) * (_e7482 * _e7477))), _e7491.xy, _e7491.zw);
                                                                    let _e7534 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7529.x, _e7529.y, _e7449).xy, _e7449);
                                                                    phi_24210_ = vec2<f32>(((_e7510.x * -0.7373688f) - (_e7510.y * 0.6754903f)), ((_e7510.x * 0.6754903f) + (_e7510.y * -0.7373688f)));
                                                                    phi_24208_ = (_e7512 + _e7524);
                                                                    phi_24207_ = (_e7514 + (_e7524 * _e7534));
                                                                    phi_24206_ = (_e7516 + 1i);
                                                                }
                                                            }
                                                            let _e7549 = local_109;
                                                            let _e7551 = local_110;
                                                            phi_24209_ = (_e7549 / _e7551);
                                                            break;
                                                        }
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e7556 = global.member_22[2u];
                                                                let _e7557 = i32(_e7556);
                                                                if (_e7557 <= 0i) {
                                                                    let _e7561 = clamp(_e7479, _e7491.xy, _e7491.zw);
                                                                    let _e7566 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7561.x, _e7561.y, _e7449).xy, _e7449);
                                                                    phi_24205_ = _e7566;
                                                                    break;
                                                                }
                                                                let _e7568 = ((_e7479 / _e7482) + vec2<f32>(0.5f, 0.5f));
                                                                let _e7569 = floor(_e7568);
                                                                let _e7570 = (_e7568 - _e7569);
                                                                let _e7572 = (_e7557 == 1i);
                                                                if _e7572 {
                                                                    let _e7573 = (_e7570 * 2f);
                                                                    local_13[0i] = (vec2<f32>(3f, 3f) - _e7573);
                                                                    local_13[1i] = (vec2<f32>(1f, 1f) + _e7573);
                                                                    let _e7579 = local_13[0i];
                                                                    local_14[0i] = (((vec2<f32>(2f, 2f) - _e7570) / _e7579) - vec2<f32>(1f, 1f));
                                                                    let _e7583 = local_13[1i];
                                                                    local_14[1i] = ((_e7570 / _e7583) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e7587 = (_e7570 * 3f);
                                                                    local_13[0i] = (vec2<f32>(4f, 4f) - _e7587);
                                                                    local_13[1i] = vec2<f32>(7f, 7f);
                                                                    local_13[2i] = (vec2<f32>(1f, 1f) + _e7587);
                                                                    let _e7595 = local_13[0i];
                                                                    local_14[0i] = (((vec2<f32>(3f, 3f) - (_e7570 * 2f)) / _e7595) - vec2<f32>(2f, 2f));
                                                                    let _e7600 = local_13[1i];
                                                                    local_14[1i] = ((vec2<f32>(3f, 3f) + _e7570) / _e7600);
                                                                    let _e7603 = local_13[2i];
                                                                    local_14[2i] = ((_e7570 / _e7603) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e7608 = select(3i, 2i, _e7572);
                                                                phi_24198_ = 0f;
                                                                phi_24195_ = 0i;
                                                                loop {
                                                                    let _e7610 = phi_24198_;
                                                                    let _e7612 = phi_24195_;
                                                                    local_111 = _e7610;
                                                                    if (_e7612 < _e7608) {
                                                                        phi_24204_ = _e7610;
                                                                        phi_24201_ = 0i;
                                                                        loop {
                                                                            let _e7615 = phi_24204_;
                                                                            let _e7617 = phi_24201_;
                                                                            local_140 = _e7615;
                                                                            if (_e7617 < _e7608) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e7621 = local_14[_e7617][0u];
                                                                                let _e7624 = local_14[_e7612][1u];
                                                                                let _e7630 = clamp((_e7482 * ((_e7569 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7621, _e7624))), _e7491.xy, _e7491.zw);
                                                                                let _e7633 = local_13[_e7617][0u];
                                                                                let _e7636 = local_13[_e7612][1u];
                                                                                let _e7642 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7630.x, _e7630.y, _e7449).xy, _e7449);
                                                                                phi_24204_ = (_e7615 + ((_e7633 * _e7636) * _e7642));
                                                                                phi_24201_ = (_e7617 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e9052 = local_140;
                                                                        phi_24198_ = _e9052;
                                                                        phi_24195_ = (_e7612 + 1i);
                                                                    }
                                                                }
                                                                let _e7648 = local_111;
                                                                phi_24205_ = (_e7648 * select(0.0069444445f, 0.0625f, _e7572));
                                                                break;
                                                            }
                                                        }
                                                        let _e7651 = phi_24205_;
                                                        phi_24209_ = _e7651;
                                                        break;
                                                    }
                                                }
                                                let _e7653 = phi_24209_;
                                                phi_24227_ = _e7653;
                                                break;
                                            }
                                        }
                                        let _e7655 = phi_24227_;
                                        if (_e7655 <= 0f) {
                                            phi_24308_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_24230_ = vec3<f32>(1f, 1f, 1f);
                                        phi_24229_ = vec3<f32>(0f, 0f, 0f);
                                        phi_24228_ = 0i;
                                        loop {
                                            let _e7658 = phi_24230_;
                                            let _e7660 = phi_24229_;
                                            let _e7662 = phi_24228_;
                                            local_145 = _e7660;
                                            if (_e7662 < 4i) {
                                                local_19 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e7665 = local_19[_e7662];
                                                let _e7669 = global_22.member_1[1u];
                                                let _e7672 = ((_e7665 * 1000f) / (0.6f + (6f * _e7669)));
                                                let _e7674 = (-(_e7672) * _e7672);
                                                let _e7697 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e7674 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e7674 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e7674 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e7674 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e7674 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e7674 * 0.13495277f))));
                                                local_20 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e7700 = local_20[_e7662];
                                                let _e7702 = (_e7130 + (_e6376 * _e7700));
                                                local_141 = _e7697;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e7705 = local_112;
                                                        if _e7705 {
                                                            let _e7708 = global.member_26[_e6362];
                                                            let _e7711 = global.member_15[_e6362];
                                                            let _e7720 = (_e7708.z * max((_e7711 * vec4<f32>(_e7702.x, _e7702.y, _e7702.z, 1f)).w, 0f));
                                                            let _e7723 = global.member_25[0u];
                                                            let _e7729 = global.member_25[1u];
                                                            let _e7732 = ((_e7702 + (_e1394 * (_e7720 * _e7723))) + (_e6376 * (_e7720 * _e7729)));
                                                            let _e7737 = (_e7711 * vec4<f32>(_e7732.x, _e7732.y, _e7732.z, 1f));
                                                            if (_e7737.w <= 0f) {
                                                                phi_24267_ = 1f;
                                                                break;
                                                            }
                                                            let _e7742 = (_e7737.xyz / vec3(_e7737.w));
                                                            let _e7744 = (_e7742.x < 0f);
                                                            phi_20268_ = _e7744;
                                                            if !(_e7744) {
                                                                phi_20268_ = (_e7742.x > 1f);
                                                            }
                                                            let _e7748 = phi_20268_;
                                                            phi_20275_ = _e7748;
                                                            if !(_e7748) {
                                                                phi_20275_ = (_e7742.y < 0f);
                                                            }
                                                            let _e7753 = phi_20275_;
                                                            phi_20282_ = _e7753;
                                                            if !(_e7753) {
                                                                phi_20282_ = (_e7742.y > 1f);
                                                            }
                                                            let _e7758 = phi_20282_;
                                                            phi_20289_ = _e7758;
                                                            if !(_e7758) {
                                                                phi_20289_ = (_e7742.z > 1f);
                                                            }
                                                            let _e7763 = phi_20289_;
                                                            if _e7763 {
                                                                phi_24267_ = 1f;
                                                                break;
                                                            }
                                                            let _e7766 = _e7708.xy;
                                                            let _e7768 = global.member_23;
                                                            let _e7769 = _e7768.zw;
                                                            let _e7772 = global.member_25[3u];
                                                            let _e7774 = (_e7766 + (_e7742.xy * _e7769));
                                                            let _e7776 = global.member_22;
                                                            let _e7777 = _e7776.xy;
                                                            let _e7778 = (_e7777 * 0.5f);
                                                            let _e7779 = (_e7766 + _e7778);
                                                            let _e7781 = ((_e7766 + _e7769) - _e7778);
                                                            let _e7786 = vec4<f32>(_e7779.x, _e7779.y, _e7781.x, _e7781.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e7790 = global.member_25[2u];
                                                                    let _e7791 = i32(_e7790);
                                                                    if (_e7791 > 0i) {
                                                                        let _e7798 = (fract((52.982918f * fract(dot(_e6291, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                        phi_24266_ = vec2<f32>(cos(_e7798), sin(_e7798));
                                                                        phi_24264_ = 0f;
                                                                        phi_24263_ = 0f;
                                                                        phi_24262_ = 0i;
                                                                        loop {
                                                                            let _e7805 = phi_24266_;
                                                                            let _e7807 = phi_24264_;
                                                                            let _e7809 = phi_24263_;
                                                                            let _e7811 = phi_24262_;
                                                                            local_113 = _e7809;
                                                                            local_114 = _e7807;
                                                                            if (_e7811 < _e7791) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e7815 = ((f32(_e7811) + 0.5f) * (1f / f32(_e7791)));
                                                                                let _e7819 = (1f - (0.5f * _e7815));
                                                                                let _e7824 = clamp((_e7774 + ((_e7805 * sqrt(_e7815)) * (_e7777 * _e7772))), _e7786.xy, _e7786.zw);
                                                                                let _e7829 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7824.x, _e7824.y, _e7742.z).xy, _e7742.z);
                                                                                phi_24266_ = vec2<f32>(((_e7805.x * -0.7373688f) - (_e7805.y * 0.6754903f)), ((_e7805.x * 0.6754903f) + (_e7805.y * -0.7373688f)));
                                                                                phi_24264_ = (_e7807 + _e7819);
                                                                                phi_24263_ = (_e7809 + (_e7819 * _e7829));
                                                                                phi_24262_ = (_e7811 + 1i);
                                                                            }
                                                                        }
                                                                        let _e7844 = local_113;
                                                                        let _e7846 = local_114;
                                                                        phi_24265_ = (_e7844 / _e7846);
                                                                        break;
                                                                    }
                                                                    switch bitcast<i32>(0u) {
                                                                        default: {
                                                                            let _e7851 = global.member_22[2u];
                                                                            let _e7852 = i32(_e7851);
                                                                            if (_e7852 <= 0i) {
                                                                                let _e7856 = clamp(_e7774, _e7786.xy, _e7786.zw);
                                                                                let _e7861 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7856.x, _e7856.y, _e7742.z).xy, _e7742.z);
                                                                                phi_24261_ = _e7861;
                                                                                break;
                                                                            }
                                                                            let _e7863 = ((_e7774 / _e7777) + vec2<f32>(0.5f, 0.5f));
                                                                            let _e7864 = floor(_e7863);
                                                                            let _e7865 = (_e7863 - _e7864);
                                                                            let _e7867 = (_e7852 == 1i);
                                                                            if _e7867 {
                                                                                let _e7868 = (_e7865 * 2f);
                                                                                local_9[0i] = (vec2<f32>(3f, 3f) - _e7868);
                                                                                local_9[1i] = (vec2<f32>(1f, 1f) + _e7868);
                                                                                let _e7874 = local_9[0i];
                                                                                local_10[0i] = (((vec2<f32>(2f, 2f) - _e7865) / _e7874) - vec2<f32>(1f, 1f));
                                                                                let _e7878 = local_9[1i];
                                                                                local_10[1i] = ((_e7865 / _e7878) + vec2<f32>(1f, 1f));
                                                                            } else {
                                                                                let _e7882 = (_e7865 * 3f);
                                                                                local_9[0i] = (vec2<f32>(4f, 4f) - _e7882);
                                                                                local_9[1i] = vec2<f32>(7f, 7f);
                                                                                local_9[2i] = (vec2<f32>(1f, 1f) + _e7882);
                                                                                let _e7890 = local_9[0i];
                                                                                local_10[0i] = (((vec2<f32>(3f, 3f) - (_e7865 * 2f)) / _e7890) - vec2<f32>(2f, 2f));
                                                                                let _e7895 = local_9[1i];
                                                                                local_10[1i] = ((vec2<f32>(3f, 3f) + _e7865) / _e7895);
                                                                                let _e7898 = local_9[2i];
                                                                                local_10[2i] = ((_e7865 / _e7898) + vec2<f32>(2f, 2f));
                                                                            }
                                                                            let _e7903 = select(3i, 2i, _e7867);
                                                                            phi_24254_ = 0f;
                                                                            phi_24251_ = 0i;
                                                                            loop {
                                                                                let _e7905 = phi_24254_;
                                                                                let _e7907 = phi_24251_;
                                                                                local_115 = _e7905;
                                                                                if (_e7907 < _e7903) {
                                                                                    phi_24260_ = _e7905;
                                                                                    phi_24257_ = 0i;
                                                                                    loop {
                                                                                        let _e7910 = phi_24260_;
                                                                                        let _e7912 = phi_24257_;
                                                                                        local_143 = _e7910;
                                                                                        if (_e7912 < _e7903) {
                                                                                            continue;
                                                                                        } else {
                                                                                            break;
                                                                                        }
                                                                                        continuing {
                                                                                            let _e7916 = local_10[_e7912][0u];
                                                                                            let _e7919 = local_10[_e7907][1u];
                                                                                            let _e7925 = clamp((_e7777 * ((_e7864 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7916, _e7919))), _e7786.xy, _e7786.zw);
                                                                                            let _e7928 = local_9[_e7912][0u];
                                                                                            let _e7931 = local_9[_e7907][1u];
                                                                                            let _e7937 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7925.x, _e7925.y, _e7742.z).xy, _e7742.z);
                                                                                            phi_24260_ = (_e7910 + ((_e7928 * _e7931) * _e7937));
                                                                                            phi_24257_ = (_e7912 + 1i);
                                                                                        }
                                                                                    }
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e9080 = local_143;
                                                                                    phi_24254_ = _e9080;
                                                                                    phi_24251_ = (_e7907 + 1i);
                                                                                }
                                                                            }
                                                                            let _e7943 = local_115;
                                                                            phi_24261_ = (_e7943 * select(0.0069444445f, 0.0625f, _e7867));
                                                                            break;
                                                                        }
                                                                    }
                                                                    let _e7946 = phi_24261_;
                                                                    phi_24265_ = _e7946;
                                                                    break;
                                                                }
                                                            }
                                                            let _e7948 = phi_24265_;
                                                            phi_24267_ = _e7948;
                                                            break;
                                                        }
                                                        let _e7950 = local_116;
                                                        let _e7951 = (_e6362 - _e7950);
                                                        if (_e7951 >= u32(_e7093)) {
                                                            phi_24267_ = 1f;
                                                            break;
                                                        }
                                                        let _e7956 = global.member_27[_e7951];
                                                        let _e7959 = global.member_28[_e7951];
                                                        let _e7961 = _e7956.xyz;
                                                        let _e7964 = (_e7956.w * length((_e7702 - _e7961)));
                                                        let _e7967 = global.member_25[0u];
                                                        let _e7973 = global.member_25[1u];
                                                        let _e7977 = (((_e7702 + (_e1394 * (_e7964 * _e7967))) + (_e6376 * (_e7964 * _e7973))) - _e7961);
                                                        let _e7978 = abs(_e7977);
                                                        let _e7981 = (_e7978.x >= _e7978.y);
                                                        phi_20361_ = _e7981;
                                                        if _e7981 {
                                                            phi_20361_ = (_e7978.x >= _e7978.z);
                                                        }
                                                        let _e7985 = phi_20361_;
                                                        if _e7985 {
                                                            phi_24233_ = select(1i, 0i, (_e7977.x > 0f));
                                                            phi_24231_ = _e7978.x;
                                                        } else {
                                                            let _e7990 = (_e7978.y >= _e7978.z);
                                                            if _e7990 {
                                                                phi_24234_ = select(3i, 2i, (_e7977.y > 0f));
                                                            } else {
                                                                phi_24234_ = select(5i, 4i, (_e7977.z > 0f));
                                                            }
                                                            let _e7998 = phi_24234_;
                                                            phi_24233_ = _e7998;
                                                            phi_24231_ = select(_e7978.z, _e7978.y, _e7990);
                                                        }
                                                        let _e8001 = phi_24233_;
                                                        let _e8003 = phi_24231_;
                                                        if (_e8003 <= 0f) {
                                                            phi_24267_ = 1f;
                                                            break;
                                                        }
                                                        local_11 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e8006 = local_11[_e8001];
                                                        local_12 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e8009 = local_12[_e8001];
                                                        let _e8014 = global.member_24[2u];
                                                        let _e8017 = (vec2<f32>(dot(_e7977, _e8006), dot(_e7977, _e8009)) / vec2((_e8003 * _e8014)));
                                                        let _e8021 = (_e7959.z + (_e7959.w / _e8003));
                                                        if (_e8021 > 1f) {
                                                            phi_24267_ = 1f;
                                                            break;
                                                        }
                                                        let _e8036 = global.member_24;
                                                        let _e8037 = _e8036.xy;
                                                        let _e8039 = (_e7959.xy + (vec2<f32>(f32((_e8001 - (i32(floor((f32(_e8001) / f32(3i)))) * 3i))), f32((_e8001 / 3i))) * _e8037));
                                                        let _e8049 = global.member_25[3u];
                                                        let _e8051 = (_e8039 + (vec2<f32>((0.5f + (0.5f * _e8017.x)), (0.5f - (0.5f * _e8017.y))) * _e8037));
                                                        let _e8053 = global.member_22;
                                                        let _e8054 = _e8053.xy;
                                                        let _e8055 = (_e8054 * 0.5f);
                                                        let _e8056 = (_e8039 + _e8055);
                                                        let _e8058 = ((_e8039 + _e8037) - _e8055);
                                                        let _e8063 = vec4<f32>(_e8056.x, _e8056.y, _e8058.x, _e8058.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e8067 = global.member_25[2u];
                                                                let _e8068 = i32(_e8067);
                                                                if (_e8068 > 0i) {
                                                                    let _e8075 = (fract((52.982918f * fract(dot(_e6291, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                    phi_24250_ = vec2<f32>(cos(_e8075), sin(_e8075));
                                                                    phi_24248_ = 0f;
                                                                    phi_24247_ = 0f;
                                                                    phi_24246_ = 0i;
                                                                    loop {
                                                                        let _e8082 = phi_24250_;
                                                                        let _e8084 = phi_24248_;
                                                                        let _e8086 = phi_24247_;
                                                                        let _e8088 = phi_24246_;
                                                                        local_117 = _e8086;
                                                                        local_118 = _e8084;
                                                                        if (_e8088 < _e8068) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e8092 = ((f32(_e8088) + 0.5f) * (1f / f32(_e8068)));
                                                                            let _e8096 = (1f - (0.5f * _e8092));
                                                                            let _e8101 = clamp((_e8051 + ((_e8082 * sqrt(_e8092)) * (_e8054 * _e8049))), _e8063.xy, _e8063.zw);
                                                                            let _e8106 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8101.x, _e8101.y, _e8021).xy, _e8021);
                                                                            phi_24250_ = vec2<f32>(((_e8082.x * -0.7373688f) - (_e8082.y * 0.6754903f)), ((_e8082.x * 0.6754903f) + (_e8082.y * -0.7373688f)));
                                                                            phi_24248_ = (_e8084 + _e8096);
                                                                            phi_24247_ = (_e8086 + (_e8096 * _e8106));
                                                                            phi_24246_ = (_e8088 + 1i);
                                                                        }
                                                                    }
                                                                    let _e8121 = local_117;
                                                                    let _e8123 = local_118;
                                                                    phi_24249_ = (_e8121 / _e8123);
                                                                    break;
                                                                }
                                                                switch bitcast<i32>(0u) {
                                                                    default: {
                                                                        let _e8128 = global.member_22[2u];
                                                                        let _e8129 = i32(_e8128);
                                                                        if (_e8129 <= 0i) {
                                                                            let _e8133 = clamp(_e8051, _e8063.xy, _e8063.zw);
                                                                            let _e8138 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8133.x, _e8133.y, _e8021).xy, _e8021);
                                                                            phi_24245_ = _e8138;
                                                                            break;
                                                                        }
                                                                        let _e8140 = ((_e8051 / _e8054) + vec2<f32>(0.5f, 0.5f));
                                                                        let _e8141 = floor(_e8140);
                                                                        let _e8142 = (_e8140 - _e8141);
                                                                        let _e8144 = (_e8129 == 1i);
                                                                        if _e8144 {
                                                                            let _e8145 = (_e8142 * 2f);
                                                                            local_7[0i] = (vec2<f32>(3f, 3f) - _e8145);
                                                                            local_7[1i] = (vec2<f32>(1f, 1f) + _e8145);
                                                                            let _e8151 = local_7[0i];
                                                                            local_8[0i] = (((vec2<f32>(2f, 2f) - _e8142) / _e8151) - vec2<f32>(1f, 1f));
                                                                            let _e8155 = local_7[1i];
                                                                            local_8[1i] = ((_e8142 / _e8155) + vec2<f32>(1f, 1f));
                                                                        } else {
                                                                            let _e8159 = (_e8142 * 3f);
                                                                            local_7[0i] = (vec2<f32>(4f, 4f) - _e8159);
                                                                            local_7[1i] = vec2<f32>(7f, 7f);
                                                                            local_7[2i] = (vec2<f32>(1f, 1f) + _e8159);
                                                                            let _e8167 = local_7[0i];
                                                                            local_8[0i] = (((vec2<f32>(3f, 3f) - (_e8142 * 2f)) / _e8167) - vec2<f32>(2f, 2f));
                                                                            let _e8172 = local_7[1i];
                                                                            local_8[1i] = ((vec2<f32>(3f, 3f) + _e8142) / _e8172);
                                                                            let _e8175 = local_7[2i];
                                                                            local_8[2i] = ((_e8142 / _e8175) + vec2<f32>(2f, 2f));
                                                                        }
                                                                        let _e8180 = select(3i, 2i, _e8144);
                                                                        phi_24238_ = 0f;
                                                                        phi_24235_ = 0i;
                                                                        loop {
                                                                            let _e8182 = phi_24238_;
                                                                            let _e8184 = phi_24235_;
                                                                            local_119 = _e8182;
                                                                            if (_e8184 < _e8180) {
                                                                                phi_24244_ = _e8182;
                                                                                phi_24241_ = 0i;
                                                                                loop {
                                                                                    let _e8187 = phi_24244_;
                                                                                    let _e8189 = phi_24241_;
                                                                                    local_144 = _e8187;
                                                                                    if (_e8189 < _e8180) {
                                                                                        continue;
                                                                                    } else {
                                                                                        break;
                                                                                    }
                                                                                    continuing {
                                                                                        let _e8193 = local_8[_e8189][0u];
                                                                                        let _e8196 = local_8[_e8184][1u];
                                                                                        let _e8202 = clamp((_e8054 * ((_e8141 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8193, _e8196))), _e8063.xy, _e8063.zw);
                                                                                        let _e8205 = local_7[_e8189][0u];
                                                                                        let _e8208 = local_7[_e8184][1u];
                                                                                        let _e8214 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8202.x, _e8202.y, _e8021).xy, _e8021);
                                                                                        phi_24244_ = (_e8187 + ((_e8205 * _e8208) * _e8214));
                                                                                        phi_24241_ = (_e8189 + 1i);
                                                                                    }
                                                                                }
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e9100 = local_144;
                                                                                phi_24238_ = _e9100;
                                                                                phi_24235_ = (_e8184 + 1i);
                                                                            }
                                                                        }
                                                                        let _e8220 = local_119;
                                                                        phi_24245_ = (_e8220 * select(0.0069444445f, 0.0625f, _e8144));
                                                                        break;
                                                                    }
                                                                }
                                                                let _e8223 = phi_24245_;
                                                                phi_24249_ = _e8223;
                                                                break;
                                                            }
                                                        }
                                                        let _e8225 = phi_24249_;
                                                        phi_24267_ = _e8225;
                                                        break;
                                                    }
                                                }
                                                let _e8227 = phi_24267_;
                                                local_142 = (_e7660 + ((_e7658 - _e7697) * _e8227));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9062 = local_141;
                                                phi_24230_ = _e9062;
                                                let _e9065 = local_142;
                                                phi_24229_ = _e9065;
                                                phi_24228_ = (_e7662 + 1i);
                                            }
                                        }
                                        let _e9110 = local_145;
                                        phi_24308_ = _e9110;
                                        break;
                                    }
                                }
                                let _e8232 = phi_24308_;
                                phi_24309_ = _e8232;
                            } else {
                                let _e8236 = global_22.member_1[1u];
                                let _e8239 = ((1200f / _e5347) / (0.6f + (6f * _e8236)));
                                let _e8241 = (-(_e8239) * _e8239);
                                phi_24309_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8241 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8241 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8241 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8241 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8241 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8241 * 0.13495277f))));
                            }
                            let _e8266 = phi_24309_;
                            let _e8267 = dot(_e1394, _e6376);
                            phi_25134_ = (_e6994 + ((_e8266 * _e6397) * (((smoothstep(0.1f, -0.3f, _e8267) * clamp((0.3f - _e8267), 0f, 1f)) * _e5335) * 2f)));
                        }
                        let _e8278 = phi_25134_;
                        local_136 = _e8278;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8969 = local_135;
                        phi_24076_ = _e8969;
                        let _e8972 = local_136;
                        phi_24035_ = _e8972;
                        phi_23964_ = (_e6346 + bitcast<u32>(1i));
                    }
                }
                let _e9115 = local_146;
                phi_24045_ = _e9115;
                let _e9118 = local_147;
                phi_24033_ = _e9118;
            }
            let _e8282 = phi_24045_;
            let _e8284 = phi_24033_;
            let _e8287 = global_22.member_2[0u];
            let _e8290 = global_22.member_2[1u];
            let _e8293 = global_22.member_2[2u];
            let _e8296 = clamp((_e2938 * mix(_e8287, _e8290, _e8293)), 0.045f, 1f);
            let _e8298 = reflect(-(_e1389), _e5307);
            let _e8301 = global.member_29[0u];
            let _e8302 = (_e8301 > 0.5f);
            if _e8302 {
                let _e8304 = global.member_29;
                let _e8311 = ((_e8304.z * _e5307.x) - (_e8304.w * _e5307.z));
                let _e8315 = ((_e8304.w * _e5307.x) + (_e8304.z * _e5307.z));
                let _e8319 = (1.092548f * _e8311);
                local_6 = array<f32, 9>(0.282095f, (0.488603f * _e5307.y), (0.488603f * _e8315), (0.488603f * _e8311), (_e8319 * _e5307.y), ((1.092548f * _e5307.y) * _e8315), (0.315392f * (((3f * _e8315) * _e8315) - 1f)), (_e8319 * _e8315), (0.546274f * ((_e8311 * _e8311) - (_e5307.y * _e5307.y))));
                phi_24000_ = vec3<f32>(0f, 0f, 0f);
                phi_23999_ = 0i;
                loop {
                    let _e8334 = phi_24000_;
                    let _e8336 = phi_23999_;
                    local_120 = _e8334;
                    if (_e8336 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8340 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e8336, 0i)), 0i);
                        let _e8343 = local_6[_e8336];
                        phi_24000_ = (_e8334 + (_e8340.xyz * _e8343));
                        phi_23999_ = (_e8336 + 1i);
                    }
                }
                let _e8348 = local_120;
                let _e8352 = global.member_29[1u];
                let _e8370 = vec2<f32>(((atan2(((_e8304.z * _e8298.x) - (_e8304.w * _e8298.z)), -(((_e8304.w * _e8298.x) + (_e8304.z * _e8298.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e8298.y, -1f, 1f)) * 0.31830987f));
                let _e8371 = (_e8296 * 5f);
                let _e8373 = min(i32(_e8371), 4i);
                local_4 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e8375 = local_4[_e8373];
                let _e8379 = ((_e8370 * vec2<f32>(_e8375.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e8380 = floor(_e8379);
                let _e8381 = (_e8379 - _e8380);
                let _e8383 = i32(_e8380.x);
                let _e8385 = i32(_e8380.y);
                phi_24001_ = _e8383;
                if (_e8383 < 0i) {
                    phi_24001_ = (_e8383 + _e8375.z);
                }
                let _e8390 = phi_24001_;
                phi_24002_ = _e8390;
                if (_e8390 >= _e8375.z) {
                    phi_24002_ = (_e8390 - _e8375.z);
                }
                let _e8395 = phi_24002_;
                let _e8396 = (_e8395 + 1i);
                let _e8398 = select(_e8396, 0i, (_e8396 == _e8375.z));
                let _e8402 = min((_e8385 + 1i), (_e8375.w - 1i));
                let _e8403 = max(_e8385, 0i);
                let _e8404 = _e8375.xy;
                let _e8407 = textureLoad(global_4, (_e8404 + vec2<i32>(_e8395, _e8403)), 0i);
                let _e8411 = textureLoad(global_4, (_e8404 + vec2<i32>(_e8398, _e8403)), 0i);
                let _e8415 = textureLoad(global_4, (_e8404 + vec2<i32>(_e8395, _e8402)), 0i);
                let _e8419 = textureLoad(global_4, (_e8404 + vec2<i32>(_e8398, _e8402)), 0i);
                let _e8422 = vec3(_e8381.x);
                local_5 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e8430 = local_5[(_e8373 + 1i)];
                let _e8434 = ((_e8370 * vec2<f32>(_e8430.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e8435 = floor(_e8434);
                let _e8436 = (_e8434 - _e8435);
                let _e8438 = i32(_e8435.x);
                let _e8440 = i32(_e8435.y);
                phi_24008_ = _e8438;
                if (_e8438 < 0i) {
                    phi_24008_ = (_e8438 + _e8430.z);
                }
                let _e8445 = phi_24008_;
                phi_24009_ = _e8445;
                if (_e8445 >= _e8430.z) {
                    phi_24009_ = (_e8445 - _e8430.z);
                }
                let _e8450 = phi_24009_;
                let _e8451 = (_e8450 + 1i);
                let _e8453 = select(_e8451, 0i, (_e8451 == _e8430.z));
                let _e8457 = min((_e8440 + 1i), (_e8430.w - 1i));
                let _e8458 = max(_e8440, 0i);
                let _e8459 = _e8430.xy;
                let _e8462 = textureLoad(global_4, (_e8459 + vec2<i32>(_e8450, _e8458)), 0i);
                let _e8466 = textureLoad(global_4, (_e8459 + vec2<i32>(_e8453, _e8458)), 0i);
                let _e8470 = textureLoad(global_4, (_e8459 + vec2<i32>(_e8450, _e8457)), 0i);
                let _e8474 = textureLoad(global_4, (_e8459 + vec2<i32>(_e8453, _e8457)), 0i);
                let _e8477 = vec3(_e8436.x);
                phi_24022_ = (mix(mix(mix(_e8407.xyz, _e8411.xyz, _e8422), mix(_e8415.xyz, _e8419.xyz, _e8422), vec3(_e8381.y)), mix(mix(_e8462.xyz, _e8466.xyz, _e8477), mix(_e8470.xyz, _e8474.xyz, _e8477), vec3(_e8436.y)), vec3((_e8371 - f32(_e8373)))) * _e8352);
                phi_24015_ = (max(_e8348, vec3<f32>(0f, 0f, 0f)) * _e8352);
            } else {
                let _e8489 = global.member_9;
                let _e8490 = _e8489.xyz;
                let _e8492 = global.member_8;
                let _e8493 = _e8492.xyz;
                let _e8501 = global.member_8[3u];
                let _e8502 = (mix(_e8490, _e8493, vec3(((_e5307.y * 0.5f) + 0.5f))) * _e8501);
                phi_24022_ = mix((mix(_e8490, _e8493, vec3(((_e8298.y * 0.5f) + 0.5f))) * _e8501), _e8502, vec3(_e8296));
                phi_24015_ = _e8502;
            }
            let _e8512 = phi_24022_;
            let _e8514 = phi_24015_;
            if _e8302 {
                let _e8519 = textureSample(global_6, global_7, (((vec2<f32>(_e5309, _e8296) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_24023_ = _e8519.xy;
            } else {
                let _e8522 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e8296) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_24023_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e8522.x * _e8522.x), exp2((-9.28f * _e5309))) * _e8522.x) + _e8522.y)) + _e8522.zw);
            }
            let _e8535 = phi_24023_;
            let _e8540 = ((_e5313 * _e8535.x) + vec3(_e8535.y));
            let _e8549 = (_e8282 + ((_e8540 * _e8512) * _e2123));
            phi_24697_ = _e8549;
            phi_24537_ = (((_e2029 * (1f - _e2936)) * ((_e8284 * (vec3<f32>(1f, 1f, 1f) - _e5313)) + (((vec3<f32>(1f, 1f, 1f) - _e8540) * _e8514) * _e2123))) + _e8549);
        }
        let _e8553 = phi_24697_;
        let _e8555 = phi_24537_;
        phi_24692_ = _e8553;
        phi_24534_ = _e8555;
    }
    let _e8557 = phi_24692_;
    let _e8559 = phi_24534_;
    let _e8562 = global_8.member_1[1u];
    let _e8566 = global_8.member_5;
    let _e8568 = textureSample(global_30, global_5, _e410);
    let _e8571 = global_28;
    let _e8577 = -(length(_e1388));
    let _e8580 = global.member_7[3u];
    let _e8586 = global.member_9[3u];
    phi_24688_ = (1f - exp((_e8577 * _e8580)));
    if (_e8586 != 0f) {
        let _e8590 = (_e8586 * (_e1387 - _e1386).y);
        if (abs(_e8590) < 0.0001f) {
            phi_24685_ = (1f - (0.5f * _e8590));
        } else {
            phi_24685_ = ((1f - exp(min(-(_e8590), 60f))) / _e8590);
        }
        let _e8601 = phi_24685_;
        let _e8605 = global.member_6[1u];
        let _e8608 = global.member_6[3u];
        phi_24688_ = (1f - exp(((_e8577 * (_e8580 * exp(min((-(_e8586) * (_e8605 - _e8608)), 30f)))) * _e8601)));
    }
    let _e8619 = phi_24688_;
    let _e8621 = global.member_7;
    let _e8624 = mix((mix(_e8559, _e2029, vec3(_e8562)) + ((_e8566.xyz * _e8568.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8571.yzw))), _e8621.xyz, vec3(_e8619));
    let _e8627 = global.member_33[3u];
    phi_24703_ = _e8624;
    if (_e8627 > 0.5f) {
        phi_24703_ = (_e8624 / (vec3<f32>(1f, 1f, 1f) + _e8624));
    }
    let _e8632 = phi_24703_;
    let _e8635 = global_22.member_1[3u];
    let _e8636 = (_e8635 > 0.5f);
    phi_6059_ = _e8636;
    if _e8636 {
        phi_6059_ = (_e8627 < 0.5f);
    }
    let _e8639 = phi_6059_;
    phi_24704_ = ((_e578 * _e581) * _e568.w);
    if _e8639 {
        phi_24704_ = (-1f - max(dot((_e8557 * (1f - _e8619)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e8646 = phi_24704_;
    global_31 = vec4<f32>(_e8632.x, _e8632.y, _e8632.z, _e8646);
    let _e8651 = global_33;
    let _e8652 = global_34;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8652.w <= 0f) {
                phi_24926_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_24926_ = (((_e8652.xy / vec2(_e8652.w)) - (_e8651.xy / vec2(_e8651.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8666 = phi_24926_;
    global_32 = _e8666;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @builtin(front_facing) param_8: bool, @location(2) param_9: vec2<f32>, @location(3) param_10: vec4<f32>, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    global_12 = param_4;
    global_13 = param_5;
    global_14 = param_6;
    global_17 = param_7;
    global_23 = param_8;
    global_24 = param_9;
    global_26 = param_10;
    global_28 = param_11;
    global_33 = param_12;
    global_34 = param_13;
    function_();
    let _e30 = global_31;
    let _e31 = global_32;
    return FragmentOutput(_e30, _e31);
}

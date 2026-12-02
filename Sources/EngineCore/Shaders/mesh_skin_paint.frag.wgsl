// Generated from mesh_skin_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: e75583fd69a5603c
// glsl-fnv1a64: 9c11c4f7a825546e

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
var<private> global_27: vec4<f32>;
@group(2) @binding(12) 
var global_28: texture_2d<f32>;
var<private> global_29: vec4<f32>;
@group(2) @binding(10) 
var global_30: texture_2d<f32>;
var<private> global_31: vec4<f32>;
@group(2) @binding(13) 
var global_32: texture_2d<f32>;
var<private> global_33: vec4<f32>;
var<private> global_34: vec2<f32>;
var<private> global_35: vec4<f32>;
var<private> global_36: vec4<f32>;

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
    var phi_22811_: vec2<f32>;
    var phi_22812_: vec2<f32>;
    var phi_22813_: vec2<f32>;
    var phi_22814_: vec2<f32>;
    var phi_22815_: vec2<f32>;
    var phi_22816_: vec2<f32>;
    var phi_22817_: vec2<f32>;
    var phi_22818_: vec2<f32>;
    var phi_22819_: vec2<f32>;
    var phi_22820_: vec4<f32>;
    var phi_22821_: vec4<f32>;
    var phi_22822_: vec4<f32>;
    var phi_22993_: vec4<f32>;
    var phi_22971_: vec2<f32>;
    var phi_22944_: vec4<f32>;
    var phi_22924_: vec2<f32>;
    var phi_22899_: vec4<f32>;
    var phi_22880_: vec2<f32>;
    var phi_22861_: vec3<f32>;
    var phi_22841_: vec3<f32>;
    var phi_22823_: vec4<f32>;
    var phi_22826_: vec3<f32>;
    var phi_22824_: f32;
    var local_47: vec3<f32>;
    var phi_23710_: vec2<f32>;
    var phi_23645_: f32;
    var phi_23136_: vec3<f32>;
    var phi_22829_: vec3<f32>;
    var phi_22856_: vec3<f32>;
    var phi_23537_: vec4<f32>;
    var phi_22838_: vec3<f32>;
    var phi_22830_: vec3<f32>;
    var phi_22911_: vec2<f32>;
    var phi_22912_: vec3<f32>;
    var phi_22962_: vec3<f32>;
    var phi_22955_: vec2<f32>;
    var phi_22956_: vec3<f32>;
    var phi_23011_: vec3<f32>;
    var phi_23004_: vec2<f32>;
    var phi_23005_: vec3<f32>;
    var phi_23012_: vec3<f32>;
    var phi_22832_: vec2<f32>;
    var phi_22833_: vec3<f32>;
    var phi_23018_: vec3<f32>;
    var phi_23017_: vec3<f32>;
    var phi_23016_: vec3<f32>;
    var phi_23013_: f32;
    var phi_5586_: bool;
    var phi_23785_: vec3<f32>;
    var phi_23019_: i32;
    var phi_7832_: bool;
    var local_48: i32;
    var local_49: i32;
    var phi_23021_: f32;
    var local_50: i32;
    var local_51: i32;
    var phi_8022_: bool;
    var phi_8029_: bool;
    var phi_8036_: bool;
    var local_52: i32;
    var local_53: i32;
    var local_54: i32;
    var local_55: f32;
    var phi_23038_: vec2<f32>;
    var phi_23036_: f32;
    var phi_23035_: f32;
    var phi_23034_: i32;
    var local_56: f32;
    var local_57: f32;
    var phi_23026_: f32;
    var phi_23023_: i32;
    var phi_23032_: f32;
    var phi_23029_: i32;
    var local_58: f32;
    var phi_23033_: f32;
    var phi_23037_: f32;
    var phi_23039_: f32;
    var local_59: i32;
    var local_60: i32;
    var local_61: i32;
    var local_62: bool;
    var phi_23050_: f32;
    var phi_8501_: bool;
    var phi_8508_: bool;
    var phi_8515_: bool;
    var local_63: f32;
    var phi_23068_: vec2<f32>;
    var phi_23066_: f32;
    var phi_23065_: f32;
    var phi_23064_: i32;
    var local_64: f32;
    var local_65: f32;
    var phi_23056_: f32;
    var phi_23053_: i32;
    var phi_23062_: f32;
    var phi_23059_: i32;
    var local_66: f32;
    var phi_23063_: f32;
    var phi_23067_: f32;
    var phi_23069_: f32;
    var phi_23095_: f32;
    var phi_23092_: vec3<f32>;
    var phi_23094_: f32;
    var phi_23091_: vec3<f32>;
    var phi_23097_: vec3<f32>;
    var phi_23096_: f32;
    var phi_23830_: f32;
    var phi_23767_: vec3<f32>;
    var phi_23395_: vec4<f32>;
    var phi_23481_: vec4<f32>;
    var phi_23482_: vec4<f32>;
    var phi_23483_: vec4<f32>;
    var phi_23484_: f32;
    var phi_23509_: vec4<f32>;
    var phi_23521_: vec4<f32>;
    var phi_23522_: vec4<f32>;
    var phi_23523_: vec4<f32>;
    var phi_23582_: f32;
    var phi_23844_: f32;
    var phi_24544_: vec3<f32>;
    var phi_24543_: i32;
    var local_67: vec3<f32>;
    var phi_24545_: vec3<f32>;
    var phi_24555_: vec3<f32>;
    var phi_24552_: u32;
    var phi_9424_: bool;
    var phi_9431_: bool;
    var phi_9438_: bool;
    var phi_9445_: bool;
    var phi_24981_: vec2<f32>;
    var phi_24979_: f32;
    var phi_24978_: f32;
    var phi_24977_: i32;
    var local_68: f32;
    var local_69: f32;
    var phi_24969_: f32;
    var phi_24966_: i32;
    var phi_24975_: f32;
    var phi_24972_: i32;
    var local_70: f32;
    var phi_24976_: f32;
    var phi_24980_: f32;
    var phi_9517_: bool;
    var phi_24949_: i32;
    var phi_24948_: i32;
    var phi_24946_: f32;
    var phi_24965_: vec2<f32>;
    var phi_24963_: f32;
    var phi_24962_: f32;
    var phi_24961_: i32;
    var local_71: f32;
    var local_72: f32;
    var phi_24953_: f32;
    var phi_24950_: i32;
    var phi_24959_: f32;
    var phi_24956_: i32;
    var local_73: f32;
    var phi_24960_: f32;
    var phi_24964_: f32;
    var phi_24982_: f32;
    var phi_25048_: vec3<f32>;
    var phi_24554_: vec3<f32>;
    var phi_23612_: vec4<f32>;
    var phi_23626_: vec4<f32>;
    var phi_23627_: vec4<f32>;
    var phi_23628_: vec4<f32>;
    var phi_23846_: f32;
    var phi_23845_: f32;
    var phi_24445_: vec2<f32>;
    var phi_24446_: vec3<f32>;
    var phi_24447_: vec3<f32>;
    var phi_24448_: vec3<f32>;
    var phi_24452_: vec3<f32>;
    var phi_24451_: vec3<f32>;
    var phi_24450_: vec3<f32>;
    var local_74: vec3<f32>;
    var phi_10615_: bool;
    var local_75: vec3<f32>;
    var local_76: vec3<f32>;
    var local_77: vec3<f32>;
    var phi_24456_: vec2<f32>;
    var phi_24463_: f32;
    var phi_24461_: f32;
    var phi_24457_: vec3<f32>;
    var phi_24466_: vec3<f32>;
    var phi_24465_: i32;
    var local_78: vec3<f32>;
    var phi_24467_: i32;
    var phi_24468_: i32;
    var phi_24474_: i32;
    var phi_24475_: i32;
    var phi_24488_: vec3<f32>;
    var phi_24481_: vec3<f32>;
    var phi_24515_: vec3<f32>;
    var phi_24501_: vec3<f32>;
    var phi_24497_: u32;
    var phi_24514_: vec3<f32>;
    var phi_24500_: vec3<f32>;
    var phi_24498_: vec2<f32>;
    var phi_23847_: vec3<f32>;
    var phi_14502_: bool;
    var phi_23848_: f32;
    var phi_23849_: f32;
    var phi_23850_: i32;
    var phi_23856_: vec3<f32>;
    var phi_23858_: vec3<f32>;
    var phi_23860_: vec3<f32>;
    var phi_23862_: vec3<f32>;
    var phi_23861_: i32;
    var local_79: vec3<f32>;
    var phi_23863_: vec3<f32>;
    var phi_23869_: f32;
    var phi_23870_: vec3<f32>;
    var phi_14631_: bool;
    var phi_14637_: bool;
    var phi_23875_: i32;
    var phi_16322_: bool;
    var local_80: i32;
    var local_81: i32;
    var local_82: i32;
    var phi_16511_: bool;
    var phi_16518_: bool;
    var phi_16525_: bool;
    var local_83: i32;
    var local_84: i32;
    var phi_23877_: f32;
    var local_85: f32;
    var phi_23893_: vec2<f32>;
    var phi_23891_: f32;
    var phi_23890_: f32;
    var phi_23889_: i32;
    var local_86: f32;
    var local_87: f32;
    var phi_23881_: f32;
    var phi_23878_: i32;
    var phi_23887_: f32;
    var phi_23884_: i32;
    var local_88: f32;
    var phi_23888_: f32;
    var phi_23892_: f32;
    var phi_23894_: f32;
    var phi_23897_: vec3<f32>;
    var phi_23896_: vec3<f32>;
    var phi_23895_: i32;
    var local_89: mat4x4<f32>;
    var phi_17033_: bool;
    var phi_17040_: bool;
    var phi_17047_: bool;
    var local_90: i32;
    var local_91: i32;
    var local_92: mat4x4<f32>;
    var local_93: mat4x4<f32>;
    var local_94: mat4x4<f32>;
    var phi_23910_: f32;
    var local_95: f32;
    var phi_23926_: vec2<f32>;
    var phi_23924_: f32;
    var phi_23923_: f32;
    var phi_23922_: i32;
    var local_96: f32;
    var local_97: f32;
    var phi_23914_: f32;
    var phi_23911_: i32;
    var phi_23920_: f32;
    var phi_23917_: i32;
    var local_98: f32;
    var phi_23921_: f32;
    var phi_23925_: f32;
    var phi_23927_: f32;
    var phi_23950_: vec3<f32>;
    var phi_23951_: vec3<f32>;
    var phi_24053_: vec3<f32>;
    var phi_24095_: vec3<f32>;
    var phi_24054_: vec3<f32>;
    var phi_23983_: u32;
    var phi_17785_: bool;
    var phi_17792_: bool;
    var phi_17799_: bool;
    var phi_17806_: bool;
    var phi_24131_: vec2<f32>;
    var phi_24129_: f32;
    var phi_24128_: f32;
    var phi_24127_: i32;
    var local_99: f32;
    var local_100: f32;
    var phi_24119_: f32;
    var phi_24116_: i32;
    var phi_24125_: f32;
    var phi_24122_: i32;
    var local_101: f32;
    var phi_24126_: f32;
    var phi_24130_: f32;
    var phi_17878_: bool;
    var phi_24099_: i32;
    var phi_24098_: i32;
    var phi_24096_: f32;
    var phi_24115_: vec2<f32>;
    var phi_24113_: f32;
    var phi_24112_: f32;
    var phi_24111_: i32;
    var local_102: f32;
    var local_103: f32;
    var phi_24103_: f32;
    var phi_24100_: i32;
    var phi_24109_: f32;
    var phi_24106_: i32;
    var local_104: f32;
    var phi_24110_: f32;
    var phi_24114_: f32;
    var phi_24132_: f32;
    var phi_24133_: f32;
    var phi_24135_: vec3<f32>;
    var phi_24134_: i32;
    var local_105: vec3<f32>;
    var phi_24136_: vec3<f32>;
    var phi_24183_: f32;
    var phi_24184_: vec3<f32>;
    var phi_14749_: bool;
    var phi_19238_: bool;
    var phi_19245_: bool;
    var phi_19252_: bool;
    var phi_19259_: bool;
    var phi_24245_: vec2<f32>;
    var phi_24243_: f32;
    var phi_24242_: f32;
    var phi_24241_: i32;
    var local_106: f32;
    var local_107: f32;
    var phi_24233_: f32;
    var phi_24230_: i32;
    var phi_24239_: f32;
    var phi_24236_: i32;
    var local_108: f32;
    var phi_24240_: f32;
    var phi_24244_: f32;
    var phi_19331_: bool;
    var phi_24213_: i32;
    var phi_24212_: i32;
    var phi_24210_: f32;
    var phi_24229_: vec2<f32>;
    var phi_24227_: f32;
    var phi_24226_: f32;
    var phi_24225_: i32;
    var local_109: f32;
    var local_110: f32;
    var phi_24217_: f32;
    var phi_24214_: i32;
    var phi_24223_: f32;
    var phi_24220_: i32;
    var local_111: f32;
    var phi_24224_: f32;
    var phi_24228_: f32;
    var phi_24246_: f32;
    var phi_24249_: vec3<f32>;
    var phi_24248_: vec3<f32>;
    var phi_24247_: i32;
    var local_112: bool;
    var phi_20287_: bool;
    var phi_20294_: bool;
    var phi_20301_: bool;
    var phi_20308_: bool;
    var phi_24285_: vec2<f32>;
    var phi_24283_: f32;
    var phi_24282_: f32;
    var phi_24281_: i32;
    var local_113: f32;
    var local_114: f32;
    var phi_24273_: f32;
    var phi_24270_: i32;
    var phi_24279_: f32;
    var phi_24276_: i32;
    var local_115: f32;
    var phi_24280_: f32;
    var phi_24284_: f32;
    var local_116: u32;
    var phi_20380_: bool;
    var phi_24253_: i32;
    var phi_24252_: i32;
    var phi_24250_: f32;
    var phi_24269_: vec2<f32>;
    var phi_24267_: f32;
    var phi_24266_: f32;
    var phi_24265_: i32;
    var local_117: f32;
    var local_118: f32;
    var phi_24257_: f32;
    var phi_24254_: i32;
    var phi_24263_: f32;
    var phi_24260_: i32;
    var local_119: f32;
    var phi_24264_: f32;
    var phi_24268_: f32;
    var phi_24286_: f32;
    var phi_24327_: vec3<f32>;
    var phi_24328_: vec3<f32>;
    var phi_25153_: vec3<f32>;
    var phi_24064_: vec3<f32>;
    var phi_24052_: vec3<f32>;
    var phi_24019_: vec3<f32>;
    var phi_24018_: i32;
    var local_120: vec3<f32>;
    var phi_24020_: i32;
    var phi_24021_: i32;
    var phi_24027_: i32;
    var phi_24028_: i32;
    var phi_24041_: vec3<f32>;
    var phi_24034_: vec3<f32>;
    var phi_24042_: vec2<f32>;
    var phi_24716_: vec3<f32>;
    var phi_24556_: vec3<f32>;
    var phi_24711_: vec3<f32>;
    var phi_24553_: vec3<f32>;
    var phi_24704_: f32;
    var phi_24707_: f32;
    var phi_24722_: vec3<f32>;
    var phi_6078_: bool;
    var phi_24723_: f32;
    var phi_24945_: vec2<f32>;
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

    let _e396 = global_8.member_2;
    let _e398 = global_24;
    let _e402 = global_8.member_2[2u];
    let _e405 = global_8.member_3;
    let _e410 = global_8.member_3[2u];
    let _e412 = vec2<f32>((dot(_e396.xy, _e398) + _e402), (dot(_e405.xy, _e398) + _e410));
    let _e415 = global_8.member_7[0u];
    let _e416 = (_e415 > 0f);
    if _e416 {
        let _e419 = global_8.member_7[1u];
        let _e420 = global_12;
        let _e421 = global_13;
        let _e422 = global_14;
        let _e425 = global_9;
        let _e428 = normalize((transpose(mat3x3<f32>(_e420, _e421, _e422)) * normalize(_e425)));
        let _e431 = max((abs(_e428) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e432 = (_e431 * _e431);
        let _e440 = (_e432 / vec3(max(((_e432.x + _e432.y) + _e432.z), 0.00000001f)));
        let _e441 = global_11;
        let _e442 = (_e441 * _e415);
        let _e443 = dpdx(_e441);
        let _e444 = (_e443 * _e415);
        let _e445 = dpdy(_e441);
        let _e446 = (_e445 * _e415);
        let _e448 = global_8.member_7;
        let _e449 = _e448.zw;
        let _e452 = ((_e419 > 0.5f) && (_e419 < 1.5f));
        if _e452 {
            phi_22811_ = _e442.yz;
        } else {
            phi_22811_ = vec2<f32>(_e442.z, -(_e442.y));
        }
        let _e459 = phi_22811_;
        let _e460 = (_e459 + _e449);
        let _e461 = (_e419 > 1.5f);
        if _e461 {
            phi_22812_ = _e442.zx;
        } else {
            phi_22812_ = _e442.xz;
        }
        let _e465 = phi_22812_;
        let _e466 = (_e465 + _e449);
        if _e452 {
            phi_22813_ = _e442.yx;
        } else {
            phi_22813_ = vec2<f32>(_e442.x, -(_e442.y));
        }
        let _e473 = phi_22813_;
        let _e474 = (_e473 + _e449);
        if _e452 {
            phi_22814_ = _e444.yz;
        } else {
            phi_22814_ = vec2<f32>(_e444.z, -(_e444.y));
        }
        let _e481 = phi_22814_;
        if _e452 {
            phi_22815_ = _e446.yz;
        } else {
            phi_22815_ = vec2<f32>(_e446.z, -(_e446.y));
        }
        let _e488 = phi_22815_;
        let _e493 = vec4<f32>(_e481.x, _e481.y, _e488.x, _e488.y);
        if _e461 {
            phi_22816_ = _e444.zx;
        } else {
            phi_22816_ = _e444.xz;
        }
        let _e497 = phi_22816_;
        if _e461 {
            phi_22817_ = _e446.zx;
        } else {
            phi_22817_ = _e446.xz;
        }
        let _e501 = phi_22817_;
        let _e506 = vec4<f32>(_e497.x, _e497.y, _e501.x, _e501.y);
        if _e452 {
            phi_22818_ = _e444.yx;
        } else {
            phi_22818_ = vec2<f32>(_e444.x, -(_e444.y));
        }
        let _e513 = phi_22818_;
        if _e452 {
            phi_22819_ = _e446.yx;
        } else {
            phi_22819_ = vec2<f32>(_e446.x, -(_e446.y));
        }
        let _e520 = phi_22819_;
        let _e525 = vec4<f32>(_e513.x, _e513.y, _e520.x, _e520.y);
        phi_22820_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e440.x > 0f) {
            let _e530 = textureSampleGrad(global_25, global_5, _e460, _e493.xy, _e493.zw);
            phi_22820_ = (_e530 * _e440.x);
        }
        let _e533 = phi_22820_;
        phi_22821_ = _e533;
        if (_e440.y > 0f) {
            let _e538 = textureSampleGrad(global_25, global_5, _e466, _e506.xy, _e506.zw);
            phi_22821_ = (_e533 + (_e538 * _e440.y));
        }
        let _e542 = phi_22821_;
        phi_22822_ = _e542;
        if (_e440.z > 0f) {
            let _e547 = textureSampleGrad(global_25, global_5, _e474, _e525.xy, _e525.zw);
            phi_22822_ = (_e542 + (_e547 * _e440.z));
        }
        let _e551 = phi_22822_;
        phi_22993_ = _e525;
        phi_22971_ = _e474;
        phi_22944_ = _e506;
        phi_22924_ = _e466;
        phi_22899_ = _e493;
        phi_22880_ = _e460;
        phi_22861_ = _e440;
        phi_22841_ = _e428;
        phi_22823_ = _e551;
    } else {
        let _e552 = textureSample(global_25, global_5, _e412);
        phi_22993_ = vec4<f32>();
        phi_22971_ = vec2<f32>();
        phi_22944_ = vec4<f32>();
        phi_22924_ = vec2<f32>();
        phi_22899_ = vec4<f32>();
        phi_22880_ = vec2<f32>();
        phi_22861_ = vec3<f32>();
        phi_22841_ = vec3<f32>();
        phi_22823_ = _e552;
    }
    let _e554 = phi_22993_;
    let _e556 = phi_22971_;
    let _e558 = phi_22944_;
    let _e560 = phi_22924_;
    let _e562 = phi_22899_;
    let _e564 = phi_22880_;
    let _e566 = phi_22861_;
    let _e568 = phi_22841_;
    let _e570 = phi_22823_;
    let _e571 = global_26;
    let _e572 = _e571.xyz;
    let _e574 = global_8.member;
    let _e577 = _e570.xyz;
    let _e580 = global_26[3u];
    let _e583 = global_8.member[3u];
    let _e587 = global_27;
    let _e589 = (((_e572 * _e574.xyz) * _e577) * _e587.xyz);
    let _e591 = global_27[3u];
    let _e595 = global_8.member_1[0u];
    phi_22826_ = _e589;
    if (_e595 > 0.5f) {
        let _e597 = global_17;
        let _e600 = floor((_e597.xz * vec2<f32>(0.5f, 0.5f)));
        let _e604 = abs((_e600.x + _e600.y));
        phi_22826_ = (_e589 * select(0.75f, 1f, ((_e604 - (floor((_e604 / 2f)) * 2f)) < 0.5f)));
    }
    let _e613 = phi_22826_;
    let _e616 = global_8.member_3[3u];
    phi_23710_ = vec2<f32>(0f, 0f);
    phi_23645_ = 0f;
    phi_23136_ = _e613;
    if (_e616 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e621 = global_8.member_2[3u];
                let _e623 = vec4<f32>(_e621, _e616, 0f, 0f).xyy;
                let _e625 = floor((_e623 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e627 = (_e623 - (_e625 * 65536f));
                let _e629 = floor((_e627 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e631 = (_e627 - (_e629 * 256f));
                let _e643 = (_e625.y - 128f);
                let _e650 = (floor((_e643 * 0.03125f)) * 0.33333334f);
                let _e654 = global_9;
                let _e655 = normalize(_e654);
                let _e656 = global_10;
                let _e657 = _e656.xyz;
                let _e658 = dot(_e655, _e657);
                let _e664 = ((_e658 / max(length((_e657 - (_e655 * _e658))), 0.000001f)) * 25.5f);
                local_47 = ((vec3<f32>(_e631.x, _e629.x, _e625.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_121 = (vec2<f32>(_e631.y, _e629.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e664) < -2f) {
                    phi_22824_ = 0f;
                    break;
                }
                let _e667 = global_11;
                let _e668 = (_e667 * (4f * exp2(((_e643 - (floor((_e643 / 32f)) * 32f)) * 0.33333334f))));
                let _e669 = floor(_e668);
                let _e670 = (_e668 - _e669);
                let _e674 = ((_e670 * _e670) * (vec3<f32>(3f, 3f, 3f) - (_e670 * 2f)));
                let _e676 = bitcast<vec3<u32>>(vec3<i32>(_e669));
                let _e685 = ((((_e676.x * 1597334677u) ^ (_e676.y * 3812015801u)) ^ (_e676.z * 2798796415u)) * 1597334677u);
                let _e694 = bitcast<vec3<u32>>(vec3<i32>((_e669 + vec3<f32>(1f, 0f, 0f))));
                let _e703 = ((((_e694.x * 1597334677u) ^ (_e694.y * 3812015801u)) ^ (_e694.z * 2798796415u)) * 1597334677u);
                let _e714 = bitcast<vec3<u32>>(vec3<i32>((_e669 + vec3<f32>(0f, 1f, 0f))));
                let _e723 = ((((_e714.x * 1597334677u) ^ (_e714.y * 3812015801u)) ^ (_e714.z * 2798796415u)) * 1597334677u);
                let _e732 = bitcast<vec3<u32>>(vec3<i32>((_e669 + vec3<f32>(1f, 1f, 0f))));
                let _e741 = ((((_e732.x * 1597334677u) ^ (_e732.y * 3812015801u)) ^ (_e732.z * 2798796415u)) * 1597334677u);
                let _e753 = bitcast<vec3<u32>>(vec3<i32>((_e669 + vec3<f32>(0f, 0f, 1f))));
                let _e762 = ((((_e753.x * 1597334677u) ^ (_e753.y * 3812015801u)) ^ (_e753.z * 2798796415u)) * 1597334677u);
                let _e771 = bitcast<vec3<u32>>(vec3<i32>((_e669 + vec3<f32>(1f, 0f, 1f))));
                let _e780 = ((((_e771.x * 1597334677u) ^ (_e771.y * 3812015801u)) ^ (_e771.z * 2798796415u)) * 1597334677u);
                let _e790 = bitcast<vec3<u32>>(vec3<i32>((_e669 + vec3<f32>(0f, 1f, 1f))));
                let _e799 = ((((_e790.x * 1597334677u) ^ (_e790.y * 3812015801u)) ^ (_e790.z * 2798796415u)) * 1597334677u);
                let _e808 = bitcast<vec3<u32>>(vec3<i32>((_e669 + vec3<f32>(1f, 1f, 1f))));
                let _e817 = ((((_e808.x * 1597334677u) ^ (_e808.y * 3812015801u)) ^ (_e808.z * 2798796415u)) * 1597334677u);
                let _e830 = ((_e668 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e831 = floor(_e830);
                let _e832 = (_e830 - _e831);
                let _e836 = ((_e832 * _e832) * (vec3<f32>(3f, 3f, 3f) - (_e832 * 2f)));
                let _e838 = bitcast<vec3<u32>>(vec3<i32>(_e831));
                let _e847 = ((((_e838.x * 1597334677u) ^ (_e838.y * 3812015801u)) ^ (_e838.z * 2798796415u)) * 1597334677u);
                let _e856 = bitcast<vec3<u32>>(vec3<i32>((_e831 + vec3<f32>(1f, 0f, 0f))));
                let _e865 = ((((_e856.x * 1597334677u) ^ (_e856.y * 3812015801u)) ^ (_e856.z * 2798796415u)) * 1597334677u);
                let _e876 = bitcast<vec3<u32>>(vec3<i32>((_e831 + vec3<f32>(0f, 1f, 0f))));
                let _e885 = ((((_e876.x * 1597334677u) ^ (_e876.y * 3812015801u)) ^ (_e876.z * 2798796415u)) * 1597334677u);
                let _e894 = bitcast<vec3<u32>>(vec3<i32>((_e831 + vec3<f32>(1f, 1f, 0f))));
                let _e903 = ((((_e894.x * 1597334677u) ^ (_e894.y * 3812015801u)) ^ (_e894.z * 2798796415u)) * 1597334677u);
                let _e915 = bitcast<vec3<u32>>(vec3<i32>((_e831 + vec3<f32>(0f, 0f, 1f))));
                let _e924 = ((((_e915.x * 1597334677u) ^ (_e915.y * 3812015801u)) ^ (_e915.z * 2798796415u)) * 1597334677u);
                let _e933 = bitcast<vec3<u32>>(vec3<i32>((_e831 + vec3<f32>(1f, 0f, 1f))));
                let _e942 = ((((_e933.x * 1597334677u) ^ (_e933.y * 3812015801u)) ^ (_e933.z * 2798796415u)) * 1597334677u);
                let _e952 = bitcast<vec3<u32>>(vec3<i32>((_e831 + vec3<f32>(0f, 1f, 1f))));
                let _e961 = ((((_e952.x * 1597334677u) ^ (_e952.y * 3812015801u)) ^ (_e952.z * 2798796415u)) * 1597334677u);
                let _e970 = bitcast<vec3<u32>>(vec3<i32>((_e831 + vec3<f32>(1f, 1f, 1f))));
                let _e979 = ((((_e970.x * 1597334677u) ^ (_e970.y * 3812015801u)) ^ (_e970.z * 2798796415u)) * 1597334677u);
                let _e992 = mix(0.45f, 0.05f, _e650);
                phi_22824_ = smoothstep(-(_e992), _e992, ((_e664 + -24.45f) + ((((mix(mix(mix((f32(((_e685 ^ (_e685 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e703 ^ (_e703 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e674.x), mix((f32(((_e723 ^ (_e723 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e741 ^ (_e741 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e674.x), _e674.y), mix(mix((f32(((_e762 ^ (_e762 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e780 ^ (_e780 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e674.x), mix((f32(((_e799 ^ (_e799 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e817 ^ (_e817 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e674.x), _e674.y), _e674.z) * 0.65f) + (mix(mix(mix((f32(((_e847 ^ (_e847 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e865 ^ (_e865 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e836.x), mix((f32(((_e885 ^ (_e885 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e903 ^ (_e903 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e836.x), _e836.y), mix(mix((f32(((_e924 ^ (_e924 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e942 ^ (_e942 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e836.x), mix((f32(((_e961 ^ (_e961 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e979 ^ (_e979 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e836.x), _e836.y), _e836.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e650))));
                break;
            }
        }
        let _e1001 = phi_22824_;
        let _e1003 = local_47;
        let _e8710 = local_121;
        phi_23710_ = _e8710;
        phi_23645_ = _e1001;
        phi_23136_ = mix(_e613, ((_e572 * _e1003) * mix(vec3<f32>(1f, 1f, 1f), (_e577 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e1001));
    }
    let _e1011 = phi_23710_;
    let _e1013 = phi_23645_;
    let _e1015 = phi_23136_;
    let _e1016 = global_9;
    let _e1017 = normalize(_e1016);
    let _e1020 = global_8.member_6[3u];
    let _e1021 = (_e1020 < -0.5f);
    phi_23537_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_22838_ = _e568;
    phi_22830_ = _e1017;
    if _e1021 {
        let _e1022 = textureSample(global_28, global_5, _e398);
        let _e1023 = global_10;
        let _e1024 = _e1023.xyz;
        let _e1027 = (_e1024 - (_e1017 * dot(_e1017, _e1024)));
        phi_22829_ = _e1017;
        if (dot(_e1027, _e1027) > 0.000000000001f) {
            let _e1030 = normalize(_e1027);
            let _e1033 = global_10[3u];
            phi_22829_ = normalize((((_e1030 * ((_e1022.x * 2f) - 1f)) + ((cross(_e1017, _e1030) * select(1f, -1f, (_e1033 < 0f))) * ((_e1022.y * 2f) - 1f))) + (_e1017 * ((_e1022.z * 2f) - 1f))));
        }
        let _e1053 = phi_22829_;
        phi_22856_ = _e568;
        if _e416 {
            let _e1054 = global_12;
            let _e1055 = global_13;
            let _e1056 = global_14;
            phi_22856_ = normalize((transpose(mat3x3<f32>(_e1054, _e1055, _e1056)) * _e1053));
        }
        let _e1062 = phi_22856_;
        phi_23537_ = _e1022;
        phi_22838_ = _e1062;
        phi_22830_ = _e1053;
    }
    let _e1064 = phi_23537_;
    let _e1066 = phi_22838_;
    let _e1068 = phi_22830_;
    let _e1071 = global_8.member_6[1u];
    let _e1072 = (_e1071 > 0.5f);
    if (_e1072 && _e416) {
        let _e1076 = global_8.member_7[1u];
        let _e1079 = ((_e1076 > 0.5f) && (_e1076 < 1.5f));
        let _e1081 = sign((_e1066 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_22962_ = vec3<f32>(0f, 0f, 0f);
        if (_e566.x > 0f) {
            let _e1084 = vec3(_e1079);
            let _e1085 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1084);
            let _e1086 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1084);
            let _e1088 = vec3<f32>(_e1081.x, 0f, 0f);
            let _e1091 = textureSampleGrad(global_15, global_5, _e564, _e562.xy, _e562.zw);
            let _e1094 = global_8.member_6[2u];
            if (_e1094 > 0.5f) {
                if (_e1094 > 1.5f) {
                    phi_22911_ = _e1091.xw;
                } else {
                    phi_22911_ = _e1091.xy;
                }
                let _e1100 = phi_22911_;
                let _e1102 = ((_e1100 * 2f) - vec2<f32>(1f, 1f));
                phi_22912_ = vec3<f32>(_e1102.x, _e1102.y, sqrt(clamp((1f - dot(_e1102, _e1102)), 0f, 1f)));
            } else {
                phi_22912_ = ((_e1091.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1114 = phi_22912_;
            let _e1117 = global_8.member_4[2u];
            let _e1119 = (_e1114.xy * _e1117);
            let _e1124 = vec3<f32>(_e1119.x, _e1114.y, _e1114.z);
            let _e1134 = (vec3<f32>(dot(_e1066, _e1085), dot(_e1066, _e1086), dot(_e1066, _e1088)) + vec3<f32>(0f, 0f, 1f));
            let _e1135 = (vec3<f32>(_e1124.x, _e1119.y, _e1124.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1141 = (((_e1134 * dot(_e1134, _e1135)) / vec3(_e1134.z)) - _e1135);
            phi_22962_ = ((((_e1085 * _e1141.x) + (_e1086 * _e1141.y)) + (_e1088 * _e1141.z)) * _e566.x);
        }
        let _e1152 = phi_22962_;
        phi_23011_ = _e1152;
        if (_e566.y > 0f) {
            let _e1156 = vec3((_e1076 > 1.5f));
            let _e1157 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1156);
            let _e1158 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1156);
            let _e1160 = vec3<f32>(0f, _e1081.y, 0f);
            let _e1163 = textureSampleGrad(global_15, global_5, _e560, _e558.xy, _e558.zw);
            let _e1166 = global_8.member_6[2u];
            if (_e1166 > 0.5f) {
                if (_e1166 > 1.5f) {
                    phi_22955_ = _e1163.xw;
                } else {
                    phi_22955_ = _e1163.xy;
                }
                let _e1172 = phi_22955_;
                let _e1174 = ((_e1172 * 2f) - vec2<f32>(1f, 1f));
                phi_22956_ = vec3<f32>(_e1174.x, _e1174.y, sqrt(clamp((1f - dot(_e1174, _e1174)), 0f, 1f)));
            } else {
                phi_22956_ = ((_e1163.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1186 = phi_22956_;
            let _e1189 = global_8.member_4[2u];
            let _e1191 = (_e1186.xy * _e1189);
            let _e1196 = vec3<f32>(_e1191.x, _e1186.y, _e1186.z);
            let _e1206 = (vec3<f32>(dot(_e1066, _e1157), dot(_e1066, _e1158), dot(_e1066, _e1160)) + vec3<f32>(0f, 0f, 1f));
            let _e1207 = (vec3<f32>(_e1196.x, _e1191.y, _e1196.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1213 = (((_e1206 * dot(_e1206, _e1207)) / vec3(_e1206.z)) - _e1207);
            phi_23011_ = (_e1152 + ((((_e1157 * _e1213.x) + (_e1158 * _e1213.y)) + (_e1160 * _e1213.z)) * _e566.y));
        }
        let _e1225 = phi_23011_;
        phi_23012_ = _e1225;
        if (_e566.z > 0f) {
            let _e1228 = vec3(_e1079);
            let _e1229 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1228);
            let _e1230 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1228);
            let _e1232 = vec3<f32>(0f, 0f, _e1081.z);
            let _e1235 = textureSampleGrad(global_15, global_5, _e556, _e554.xy, _e554.zw);
            let _e1238 = global_8.member_6[2u];
            if (_e1238 > 0.5f) {
                if (_e1238 > 1.5f) {
                    phi_23004_ = _e1235.xw;
                } else {
                    phi_23004_ = _e1235.xy;
                }
                let _e1244 = phi_23004_;
                let _e1246 = ((_e1244 * 2f) - vec2<f32>(1f, 1f));
                phi_23005_ = vec3<f32>(_e1246.x, _e1246.y, sqrt(clamp((1f - dot(_e1246, _e1246)), 0f, 1f)));
            } else {
                phi_23005_ = ((_e1235.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1258 = phi_23005_;
            let _e1261 = global_8.member_4[2u];
            let _e1263 = (_e1258.xy * _e1261);
            let _e1268 = vec3<f32>(_e1263.x, _e1258.y, _e1258.z);
            let _e1278 = (vec3<f32>(dot(_e1066, _e1229), dot(_e1066, _e1230), dot(_e1066, _e1232)) + vec3<f32>(0f, 0f, 1f));
            let _e1279 = (vec3<f32>(_e1268.x, _e1263.y, _e1268.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1285 = (((_e1278 * dot(_e1278, _e1279)) / vec3(_e1278.z)) - _e1279);
            phi_23012_ = (_e1225 + ((((_e1229 * _e1285.x) + (_e1230 * _e1285.y)) + (_e1232 * _e1285.z)) * _e566.z));
        }
        let _e1297 = phi_23012_;
        let _e1298 = global_12;
        let _e1299 = global_13;
        let _e1300 = global_14;
        let _e1303 = cross(_e1298, _e1299);
        phi_23016_ = normalize(((mat3x3<f32>(cross(_e1299, _e1300), cross(_e1300, _e1298), _e1303) * _e1297) * select(1f, -1f, (dot(_e1303, _e1300) < 0f))));
    } else {
        phi_23017_ = _e1068;
        if _e1072 {
            let _e1311 = global_10;
            let _e1312 = _e1311.xyz;
            let _e1315 = (_e1312 - (_e1068 * dot(_e1068, _e1312)));
            phi_23018_ = _e1068;
            if (dot(_e1315, _e1315) > 0.000000000001f) {
                let _e1318 = normalize(_e1315);
                let _e1321 = global_10[3u];
                let _e1325 = textureSample(global_15, global_5, _e412);
                let _e1328 = global_8.member_6[2u];
                if (_e1328 > 0.5f) {
                    if (_e1328 > 1.5f) {
                        phi_22832_ = _e1325.xw;
                    } else {
                        phi_22832_ = _e1325.xy;
                    }
                    let _e1334 = phi_22832_;
                    let _e1336 = ((_e1334 * 2f) - vec2<f32>(1f, 1f));
                    phi_22833_ = vec3<f32>(_e1336.x, _e1336.y, sqrt(clamp((1f - dot(_e1336, _e1336)), 0f, 1f)));
                } else {
                    phi_22833_ = ((_e1325.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1348 = phi_22833_;
                let _e1351 = global_8.member_4[2u];
                let _e1353 = (_e1348.xy * _e1351);
                phi_23018_ = normalize((((_e1318 * _e1353.x) + ((cross(_e1068, _e1318) * select(1f, -1f, (_e1321 < 0f))) * _e1353.y)) + (_e1068 * _e1348.z)));
            }
            let _e1364 = phi_23018_;
            phi_23017_ = _e1364;
        }
        let _e1366 = phi_23017_;
        phi_23016_ = _e1366;
    }
    let _e1368 = phi_23016_;
    let _e1371 = global_8.member_5[3u];
    let _e1372 = (_e1371 > 0.5f);
    if _e1372 {
        let _e1375 = global_8.member_1[2u];
        phi_23013_ = clamp(_e1375, 0f, 1f);
    } else {
        phi_23013_ = 0f;
    }
    let _e1378 = phi_23013_;
    phi_5586_ = _e1372;
    if _e1372 {
        let _e1379 = global_23;
        phi_5586_ = !(_e1379);
    }
    let _e1382 = phi_5586_;
    phi_23785_ = _e1368;
    if (_e1382 && (_e1378 <= 0f)) {
        phi_23785_ = -(_e1368);
    }
    let _e1387 = phi_23785_;
    let _e1389 = global.member_4;
    let _e1391 = normalize(_e1389.xyz);
    let _e1393 = global.member_6;
    let _e1394 = _e1393.xyz;
    let _e1395 = global_17;
    let _e1396 = (_e1394 - _e1395);
    let _e1397 = normalize(_e1396);
    let _e1399 = normalize((_e1391 + _e1397));
    let _e1400 = global_23;
    let _e1402 = (_e1017 * select(-1f, 1f, _e1400));
    let _e1404 = global_29[0u];
    let _e1405 = (_e1404 > 0.5f);
    let _e1408 = global.member_5[3u];
    phi_23830_ = 1f;
    phi_23767_ = _e1015;
    if ((_e1408 > 0.5f) && _e1405) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1414 = global.member_21[0u];
                let _e1415 = i32(_e1414);
                let _e1417 = global.member_20;
                let _e1422 = global.member_20[3u];
                let _e1423 = (dot(_e1417.xyz, _e1395) + _e1422);
                phi_23019_ = 0i;
                loop {
                    let _e1425 = phi_23019_;
                    local_48 = _e1425;
                    local_49 = _e1425;
                    local_50 = _e1425;
                    local_51 = _e1425;
                    local_52 = _e1425;
                    local_53 = _e1425;
                    local_54 = _e1425;
                    local_59 = _e1425;
                    local_60 = _e1425;
                    local_61 = _e1425;
                    let _e1427 = (_e1425 < (_e1415 - 1i));
                    phi_7832_ = _e1427;
                    if _e1427 {
                        let _e1430 = global.member_16[_e1425];
                        phi_7832_ = (_e1423 > _e1430);
                    }
                    let _e1433 = phi_7832_;
                    if _e1433 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_23019_ = (_e1425 + 1i);
                    }
                }
                let _e1437 = local_48;
                let _e1439 = global.member_16[_e1437];
                if (_e1423 > _e1439) {
                    phi_23097_ = vec3<f32>(1f, 1f, 1f);
                    phi_23096_ = 1f;
                    break;
                }
                let _e1441 = dot(_e1402, _e1391);
                let _e1445 = sqrt(max((1f - (_e1441 * _e1441)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1449 = global.member_25[2u];
                        let _e1450 = (_e1449 <= 0f);
                        local_55 = _e1449;
                        local_62 = _e1450;
                        local_63 = _e1449;
                        if _e1450 {
                            let _e1453 = global.member_22[2u];
                            phi_23021_ = _e1453;
                            break;
                        }
                        let _e1456 = global.member_14[0i];
                        let _e1459 = local_49;
                        let _e1461 = global.member_14[_e1459];
                        let _e1481 = global.member_25[3u];
                        phi_23021_ = max((_e1481 * (length(vec3<f32>(_e1461[0].x, _e1461[1].x, _e1461[2].x)) / length(vec3<f32>(_e1456[0].x, _e1456[1].x, _e1456[2].x)))), min(_e1481, 1f));
                        break;
                    }
                }
                let _e1486 = phi_23021_;
                let _e1489 = local_50;
                let _e1491 = global.member_18[_e1489];
                let _e1496 = (_e1395 + (_e1402 * (_e1491 * (1f + (_e1486 * _e1445)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1500 = local_51;
                        let _e1502 = global.member_14[_e1500];
                        let _e1507 = (_e1502 * vec4<f32>(_e1496.x, _e1496.y, _e1496.z, 1f));
                        let _e1509 = (_e1507.x < 0f);
                        phi_8022_ = _e1509;
                        if !(_e1509) {
                            phi_8022_ = (_e1507.x > 1f);
                        }
                        let _e1513 = phi_8022_;
                        phi_8029_ = _e1513;
                        if !(_e1513) {
                            phi_8029_ = (_e1507.y < 0f);
                        }
                        let _e1518 = phi_8029_;
                        phi_8036_ = _e1518;
                        if !(_e1518) {
                            phi_8036_ = (_e1507.y > 1f);
                        }
                        let _e1523 = phi_8036_;
                        if _e1523 {
                            phi_23039_ = 1f;
                            break;
                        }
                        let _e1525 = local_52;
                        let _e1529 = local_53;
                        let _e1535 = global.member_23;
                        let _e1536 = _e1535.xy;
                        let _e1537 = (vec2<f32>(f32((_e1525 & 1i)), f32((_e1529 >> bitcast<u32>(1i)))) * _e1536);
                        let _e1542 = local_54;
                        let _e1544 = global.member_19[_e1542];
                        let _e1545 = (min(_e1507.z, 1f) - _e1544);
                        let _e1548 = (_e1537 + (_e1507.xy * _e1536));
                        let _e1550 = global.member_22;
                        let _e1551 = _e1550.xy;
                        let _e1552 = (_e1551 * 0.5f);
                        let _e1553 = (_e1537 + _e1552);
                        let _e1555 = ((_e1537 + _e1536) - _e1552);
                        let _e1560 = vec4<f32>(_e1553.x, _e1553.y, _e1555.x, _e1555.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1563 = local_55;
                                let _e1564 = i32(_e1563);
                                if (_e1564 > 0i) {
                                    let _e1567 = global_3;
                                    let _e1573 = (fract((52.982918f * fract(dot(_e1567.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_23038_ = vec2<f32>(cos(_e1573), sin(_e1573));
                                    phi_23036_ = 0f;
                                    phi_23035_ = 0f;
                                    phi_23034_ = 0i;
                                    loop {
                                        let _e1580 = phi_23038_;
                                        let _e1582 = phi_23036_;
                                        let _e1584 = phi_23035_;
                                        let _e1586 = phi_23034_;
                                        local_56 = _e1584;
                                        local_57 = _e1582;
                                        if (_e1586 < _e1564) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1590 = ((f32(_e1586) + 0.5f) * (1f / f32(_e1564)));
                                            let _e1594 = (1f - (0.5f * _e1590));
                                            let _e1599 = clamp((_e1548 + ((_e1580 * sqrt(_e1590)) * (_e1551 * _e1486))), _e1560.xy, _e1560.zw);
                                            let _e1604 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1599.x, _e1599.y, _e1545).xy, _e1545);
                                            phi_23038_ = vec2<f32>(((_e1580.x * -0.7373688f) - (_e1580.y * 0.6754903f)), ((_e1580.x * 0.6754903f) + (_e1580.y * -0.7373688f)));
                                            phi_23036_ = (_e1582 + _e1594);
                                            phi_23035_ = (_e1584 + (_e1594 * _e1604));
                                            phi_23034_ = (_e1586 + 1i);
                                        }
                                    }
                                    let _e1619 = local_56;
                                    let _e1621 = local_57;
                                    phi_23037_ = (_e1619 / _e1621);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1626 = global.member_22[2u];
                                        let _e1627 = i32(_e1626);
                                        if (_e1627 <= 0i) {
                                            let _e1631 = clamp(_e1548, _e1560.xy, _e1560.zw);
                                            let _e1636 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1631.x, _e1631.y, _e1545).xy, _e1545);
                                            phi_23033_ = _e1636;
                                            break;
                                        }
                                        let _e1638 = ((_e1548 / _e1551) + vec2<f32>(0.5f, 0.5f));
                                        let _e1639 = floor(_e1638);
                                        let _e1640 = (_e1638 - _e1639);
                                        let _e1642 = (_e1627 == 1i);
                                        if _e1642 {
                                            let _e1643 = (_e1640 * 2f);
                                            local_43[0i] = (vec2<f32>(3f, 3f) - _e1643);
                                            local_43[1i] = (vec2<f32>(1f, 1f) + _e1643);
                                            let _e1649 = local_43[0i];
                                            local_44[0i] = (((vec2<f32>(2f, 2f) - _e1640) / _e1649) - vec2<f32>(1f, 1f));
                                            let _e1653 = local_43[1i];
                                            local_44[1i] = ((_e1640 / _e1653) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1657 = (_e1640 * 3f);
                                            local_43[0i] = (vec2<f32>(4f, 4f) - _e1657);
                                            local_43[1i] = vec2<f32>(7f, 7f);
                                            local_43[2i] = (vec2<f32>(1f, 1f) + _e1657);
                                            let _e1665 = local_43[0i];
                                            local_44[0i] = (((vec2<f32>(3f, 3f) - (_e1640 * 2f)) / _e1665) - vec2<f32>(2f, 2f));
                                            let _e1670 = local_43[1i];
                                            local_44[1i] = ((vec2<f32>(3f, 3f) + _e1640) / _e1670);
                                            let _e1673 = local_43[2i];
                                            local_44[2i] = ((_e1640 / _e1673) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1678 = select(3i, 2i, _e1642);
                                        phi_23026_ = 0f;
                                        phi_23023_ = 0i;
                                        loop {
                                            let _e1680 = phi_23026_;
                                            let _e1682 = phi_23023_;
                                            local_58 = _e1680;
                                            if (_e1682 < _e1678) {
                                                phi_23032_ = _e1680;
                                                phi_23029_ = 0i;
                                                loop {
                                                    let _e1685 = phi_23032_;
                                                    let _e1687 = phi_23029_;
                                                    local_122 = _e1685;
                                                    if (_e1687 < _e1678) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1691 = local_44[_e1687][0u];
                                                        let _e1694 = local_44[_e1682][1u];
                                                        let _e1700 = clamp((_e1551 * ((_e1639 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1691, _e1694))), _e1560.xy, _e1560.zw);
                                                        let _e1703 = local_43[_e1687][0u];
                                                        let _e1706 = local_43[_e1682][1u];
                                                        let _e1712 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1700.x, _e1700.y, _e1545).xy, _e1545);
                                                        phi_23032_ = (_e1685 + ((_e1703 * _e1706) * _e1712));
                                                        phi_23029_ = (_e1687 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8757 = local_122;
                                                phi_23026_ = _e8757;
                                                phi_23023_ = (_e1682 + 1i);
                                            }
                                        }
                                        let _e1718 = local_58;
                                        phi_23033_ = (_e1718 * select(0.0069444445f, 0.0625f, _e1642));
                                        break;
                                    }
                                }
                                let _e1721 = phi_23033_;
                                phi_23037_ = _e1721;
                                break;
                            }
                        }
                        let _e1723 = phi_23037_;
                        phi_23039_ = _e1723;
                        break;
                    }
                }
                let _e1725 = phi_23039_;
                local_45 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1727 = local_59;
                let _e1729 = local_45[_e1727];
                let _e1732 = local_60;
                let _e1734 = global.member_17[_e1732];
                phi_23094_ = _e1725;
                phi_23091_ = _e1729;
                if (_e1423 > _e1734) {
                    let _e1738 = ((_e1423 - _e1734) / (_e1439 - _e1734));
                    let _e1740 = local_61;
                    let _e1741 = (_e1740 + 1i);
                    if (_e1741 < _e1415) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1745 = local_62;
                                if _e1745 {
                                    let _e1748 = global.member_22[2u];
                                    phi_23050_ = _e1748;
                                    break;
                                }
                                let _e1751 = global.member_14[0i];
                                let _e1754 = global.member_14[_e1741];
                                let _e1774 = global.member_25[3u];
                                phi_23050_ = max((_e1774 * (length(vec3<f32>(_e1754[0].x, _e1754[1].x, _e1754[2].x)) / length(vec3<f32>(_e1751[0].x, _e1751[1].x, _e1751[2].x)))), min(_e1774, 1f));
                                break;
                            }
                        }
                        let _e1779 = phi_23050_;
                        let _e1782 = global.member_18[_e1741];
                        let _e1787 = (_e1395 + (_e1402 * (_e1782 * (1f + (_e1779 * _e1445)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1791 = global.member_14[_e1741];
                                let _e1796 = (_e1791 * vec4<f32>(_e1787.x, _e1787.y, _e1787.z, 1f));
                                let _e1798 = (_e1796.x < 0f);
                                phi_8501_ = _e1798;
                                if !(_e1798) {
                                    phi_8501_ = (_e1796.x > 1f);
                                }
                                let _e1802 = phi_8501_;
                                phi_8508_ = _e1802;
                                if !(_e1802) {
                                    phi_8508_ = (_e1796.y < 0f);
                                }
                                let _e1807 = phi_8508_;
                                phi_8515_ = _e1807;
                                if !(_e1807) {
                                    phi_8515_ = (_e1796.y > 1f);
                                }
                                let _e1812 = phi_8515_;
                                if _e1812 {
                                    phi_23069_ = 1f;
                                    break;
                                }
                                let _e1820 = global.member_23;
                                let _e1821 = _e1820.xy;
                                let _e1822 = (vec2<f32>(f32((_e1741 & 1i)), f32((_e1741 >> bitcast<u32>(1i)))) * _e1821);
                                let _e1827 = global.member_19[_e1741];
                                let _e1828 = (min(_e1796.z, 1f) - _e1827);
                                let _e1831 = (_e1822 + (_e1796.xy * _e1821));
                                let _e1833 = global.member_22;
                                let _e1834 = _e1833.xy;
                                let _e1835 = (_e1834 * 0.5f);
                                let _e1836 = (_e1822 + _e1835);
                                let _e1838 = ((_e1822 + _e1821) - _e1835);
                                let _e1843 = vec4<f32>(_e1836.x, _e1836.y, _e1838.x, _e1838.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1846 = local_63;
                                        let _e1847 = i32(_e1846);
                                        if (_e1847 > 0i) {
                                            let _e1850 = global_3;
                                            let _e1856 = (fract((52.982918f * fract(dot(_e1850.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_23068_ = vec2<f32>(cos(_e1856), sin(_e1856));
                                            phi_23066_ = 0f;
                                            phi_23065_ = 0f;
                                            phi_23064_ = 0i;
                                            loop {
                                                let _e1863 = phi_23068_;
                                                let _e1865 = phi_23066_;
                                                let _e1867 = phi_23065_;
                                                let _e1869 = phi_23064_;
                                                local_64 = _e1867;
                                                local_65 = _e1865;
                                                if (_e1869 < _e1847) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1873 = ((f32(_e1869) + 0.5f) * (1f / f32(_e1847)));
                                                    let _e1877 = (1f - (0.5f * _e1873));
                                                    let _e1882 = clamp((_e1831 + ((_e1863 * sqrt(_e1873)) * (_e1834 * _e1779))), _e1843.xy, _e1843.zw);
                                                    let _e1887 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1882.x, _e1882.y, _e1828).xy, _e1828);
                                                    phi_23068_ = vec2<f32>(((_e1863.x * -0.7373688f) - (_e1863.y * 0.6754903f)), ((_e1863.x * 0.6754903f) + (_e1863.y * -0.7373688f)));
                                                    phi_23066_ = (_e1865 + _e1877);
                                                    phi_23065_ = (_e1867 + (_e1877 * _e1887));
                                                    phi_23064_ = (_e1869 + 1i);
                                                }
                                            }
                                            let _e1902 = local_64;
                                            let _e1904 = local_65;
                                            phi_23067_ = (_e1902 / _e1904);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1909 = global.member_22[2u];
                                                let _e1910 = i32(_e1909);
                                                if (_e1910 <= 0i) {
                                                    let _e1914 = clamp(_e1831, _e1843.xy, _e1843.zw);
                                                    let _e1919 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1914.x, _e1914.y, _e1828).xy, _e1828);
                                                    phi_23063_ = _e1919;
                                                    break;
                                                }
                                                let _e1921 = ((_e1831 / _e1834) + vec2<f32>(0.5f, 0.5f));
                                                let _e1922 = floor(_e1921);
                                                let _e1923 = (_e1921 - _e1922);
                                                let _e1925 = (_e1910 == 1i);
                                                if _e1925 {
                                                    let _e1926 = (_e1923 * 2f);
                                                    local_41[0i] = (vec2<f32>(3f, 3f) - _e1926);
                                                    local_41[1i] = (vec2<f32>(1f, 1f) + _e1926);
                                                    let _e1932 = local_41[0i];
                                                    local_42[0i] = (((vec2<f32>(2f, 2f) - _e1923) / _e1932) - vec2<f32>(1f, 1f));
                                                    let _e1936 = local_41[1i];
                                                    local_42[1i] = ((_e1923 / _e1936) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1940 = (_e1923 * 3f);
                                                    local_41[0i] = (vec2<f32>(4f, 4f) - _e1940);
                                                    local_41[1i] = vec2<f32>(7f, 7f);
                                                    local_41[2i] = (vec2<f32>(1f, 1f) + _e1940);
                                                    let _e1948 = local_41[0i];
                                                    local_42[0i] = (((vec2<f32>(3f, 3f) - (_e1923 * 2f)) / _e1948) - vec2<f32>(2f, 2f));
                                                    let _e1953 = local_41[1i];
                                                    local_42[1i] = ((vec2<f32>(3f, 3f) + _e1923) / _e1953);
                                                    let _e1956 = local_41[2i];
                                                    local_42[2i] = ((_e1923 / _e1956) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1961 = select(3i, 2i, _e1925);
                                                phi_23056_ = 0f;
                                                phi_23053_ = 0i;
                                                loop {
                                                    let _e1963 = phi_23056_;
                                                    let _e1965 = phi_23053_;
                                                    local_66 = _e1963;
                                                    if (_e1965 < _e1961) {
                                                        phi_23062_ = _e1963;
                                                        phi_23059_ = 0i;
                                                        loop {
                                                            let _e1968 = phi_23062_;
                                                            let _e1970 = phi_23059_;
                                                            local_123 = _e1968;
                                                            if (_e1970 < _e1961) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1974 = local_42[_e1970][0u];
                                                                let _e1977 = local_42[_e1965][1u];
                                                                let _e1983 = clamp((_e1834 * ((_e1922 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1974, _e1977))), _e1843.xy, _e1843.zw);
                                                                let _e1986 = local_41[_e1970][0u];
                                                                let _e1989 = local_41[_e1965][1u];
                                                                let _e1995 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1983.x, _e1983.y, _e1828).xy, _e1828);
                                                                phi_23062_ = (_e1968 + ((_e1986 * _e1989) * _e1995));
                                                                phi_23059_ = (_e1970 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8782 = local_123;
                                                        phi_23056_ = _e8782;
                                                        phi_23053_ = (_e1965 + 1i);
                                                    }
                                                }
                                                let _e2001 = local_66;
                                                phi_23063_ = (_e2001 * select(0.0069444445f, 0.0625f, _e1925));
                                                break;
                                            }
                                        }
                                        let _e2004 = phi_23063_;
                                        phi_23067_ = _e2004;
                                        break;
                                    }
                                }
                                let _e2006 = phi_23067_;
                                phi_23069_ = _e2006;
                                break;
                            }
                        }
                        let _e2008 = phi_23069_;
                        local_46 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2011 = local_46[_e1741];
                        phi_23095_ = mix(_e1725, _e2008, _e1738);
                        phi_23092_ = mix(_e1729, _e2011, vec3(_e1738));
                    } else {
                        phi_23095_ = mix(_e1725, 1f, _e1738);
                        phi_23092_ = _e1729;
                    }
                    let _e2016 = phi_23095_;
                    let _e2018 = phi_23092_;
                    phi_23094_ = _e2016;
                    phi_23091_ = _e2018;
                }
                let _e2020 = phi_23094_;
                let _e2022 = phi_23091_;
                let _e2025 = global.member_22[3u];
                phi_23097_ = select(vec3<f32>(1f, 1f, 1f), _e2022, vec3((_e2025 > 0.5f)));
                phi_23096_ = _e2020;
                break;
            }
        }
        let _e2030 = phi_23097_;
        let _e2032 = phi_23096_;
        phi_23830_ = _e2032;
        phi_23767_ = (_e1015 * _e2030);
    }
    let _e2035 = phi_23830_;
    let _e2037 = phi_23767_;
    let _e2039 = global.member_5;
    let _e2043 = global.member_4[3u];
    let _e2044 = (_e2039.xyz * _e2043);
    if (_e1020 > 0.5f) {
        phi_23484_ = 1f;
    } else {
        let _e2048 = global_8.member_4[3u];
        if _e416 {
            phi_23395_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e566.x > 0f) {
                let _e2053 = textureSampleGrad(global_28, global_5, _e564, _e562.xy, _e562.zw);
                phi_23395_ = (_e2053 * _e566.x);
            }
            let _e2056 = phi_23395_;
            phi_23481_ = _e2056;
            if (_e566.y > 0f) {
                let _e2061 = textureSampleGrad(global_28, global_5, _e560, _e558.xy, _e558.zw);
                phi_23481_ = (_e2056 + (_e2061 * _e566.y));
            }
            let _e2065 = phi_23481_;
            phi_23482_ = _e2065;
            if (_e566.z > 0f) {
                let _e2070 = textureSampleGrad(global_28, global_5, _e556, _e554.xy, _e554.zw);
                phi_23482_ = (_e2065 + (_e2070 * _e566.z));
            }
            let _e2074 = phi_23482_;
            phi_23483_ = _e2074;
        } else {
            let _e2075 = textureSample(global_28, global_5, _e412);
            phi_23483_ = _e2075;
        }
        let _e2077 = phi_23483_;
        phi_23484_ = (1f + (_e2048 * (_e2077.x - 1f)));
    }
    let _e2083 = phi_23484_;
    phi_23582_ = _e2083;
    if _e1021 {
        let _e2086 = global_8.member_4[3u];
        if _e416 {
            phi_23509_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e566.x > 0f) {
                let _e2091 = textureSampleGrad(global_30, global_5, _e564, _e562.xy, _e562.zw);
                phi_23509_ = (_e2091 * _e566.x);
            }
            let _e2094 = phi_23509_;
            phi_23521_ = _e2094;
            if (_e566.y > 0f) {
                let _e2099 = textureSampleGrad(global_30, global_5, _e560, _e558.xy, _e558.zw);
                phi_23521_ = (_e2094 + (_e2099 * _e566.y));
            }
            let _e2103 = phi_23521_;
            phi_23522_ = _e2103;
            if (_e566.z > 0f) {
                let _e2108 = textureSampleGrad(global_30, global_5, _e556, _e554.xy, _e554.zw);
                phi_23522_ = (_e2103 + (_e2108 * _e566.z));
            }
            let _e2112 = phi_23522_;
            phi_23523_ = _e2112;
        } else {
            let _e2113 = textureSample(global_30, global_5, _e412);
            phi_23523_ = _e2113;
        }
        let _e2115 = phi_23523_;
        phi_23582_ = ((1f + (_e2086 * (_e2115.x - 1f))) * _e1064.w);
    }
    let _e2123 = phi_23582_;
    let _e2125 = global_10[3u];
    let _e2126 = abs(_e2125);
    phi_23844_ = _e2123;
    if (_e2126 > 0f) {
        phi_23844_ = (_e2123 * min(_e2126, 1f));
    }
    let _e2131 = phi_23844_;
    if !(_e1372) {
        let _e2133 = dot(_e1387, _e1391);
        let _e2140 = global_8.member_1[3u];
        let _e2144 = global_8.member_1[2u];
        let _e2151 = global.member_29[0u];
        if (_e2151 > 0.5f) {
            let _e2154 = global.member_29;
            let _e2161 = ((_e2154.z * _e1387.x) - (_e2154.w * _e1387.z));
            let _e2165 = ((_e2154.w * _e1387.x) + (_e2154.z * _e1387.z));
            let _e2169 = (1.092548f * _e2161);
            local_40 = array<f32, 9>(0.282095f, (0.488603f * _e1387.y), (0.488603f * _e2165), (0.488603f * _e2161), (_e2169 * _e1387.y), ((1.092548f * _e1387.y) * _e2165), (0.315392f * (((3f * _e2165) * _e2165) - 1f)), (_e2169 * _e2165), (0.546274f * ((_e2161 * _e2161) - (_e1387.y * _e1387.y))));
            phi_24544_ = vec3<f32>(0f, 0f, 0f);
            phi_24543_ = 0i;
            loop {
                let _e2184 = phi_24544_;
                let _e2186 = phi_24543_;
                local_67 = _e2184;
                if (_e2186 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2190 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e2186, 0i)), 0i);
                    let _e2193 = local_40[_e2186];
                    phi_24544_ = (_e2184 + (_e2190.xyz * _e2193));
                    phi_24543_ = (_e2186 + 1i);
                }
            }
            let _e2198 = local_67;
            let _e2202 = global.member_29[1u];
            phi_24545_ = (max(_e2198, vec3<f32>(0f, 0f, 0f)) * _e2202);
        } else {
            let _e2205 = global.member_9;
            let _e2208 = global.member_8;
            let _e2217 = global.member_8[3u];
            phi_24545_ = (mix(_e2205.xyz, _e2208.xyz, vec3(((_e1387.y * 0.5f) + 0.5f))) * _e2217);
        }
        let _e2220 = phi_24545_;
        let _e2226 = ((_e2037 * ((_e2220 * _e2131) + ((_e2044 * max(_e2133, 0f)) * _e2035))) + ((_e2044 * ((pow(max(dot(_e1387, _e1399), 0f), _e2140) * _e2144) * step(0f, _e2133))) * _e2035));
        let _e2229 = global.member_13[3u];
        phi_24554_ = _e2226;
        if (_e2229 > 0.5f) {
            let _e2232 = global.member_11;
            let _e2237 = global.member_11[3u];
            let _e2239 = global_3;
            let _e2240 = _e2239.xy;
            let _e2242 = global.member_12;
            let _e2247 = global.member_13;
            let _e2250 = clamp(floor((_e2240 * _e2242.xy)), vec2<f32>(0f, 0f), (_e2247.xy - vec2<f32>(1f, 1f)));
            let _e2255 = global.member_12[2u];
            let _e2259 = global.member_12[3u];
            let _e2264 = global.member_13[2u];
            let _e2269 = global.member_13[1u];
            let _e2275 = global.member_13[0u];
            let _e2279 = u32(((((clamp(floor(((log2(max((dot(_e2232.xyz, _e1395) + _e2237), 0.000001f)) * _e2255) + _e2259)), 0f, (_e2264 - 1f)) * _e2269) + _e2250.y) * _e2275) + _e2250.x));
            let _e2286 = global_20.member[(_e2279 >> bitcast<u32>(2i))][(_e2279 & 3u)];
            let _e2287 = (_e2286 & 65535u);
            phi_24555_ = _e2226;
            phi_24552_ = _e2287;
            loop {
                let _e2291 = phi_24555_;
                let _e2293 = phi_24552_;
                local_127 = _e2291;
                if (_e2293 < (_e2287 + (_e2286 >> bitcast<u32>(16i)))) {
                    let _e2296 = (_e2293 / 3u);
                    let _e2303 = global_21.member[(_e2296 >> bitcast<u32>(2i))][(_e2296 & 3u)];
                    let _e2309 = ((_e2303 >> bitcast<u32>(((_e2293 - (_e2296 * 3u)) * 10u))) & 1023u);
                    let _e2312 = global_16.member[_e2309];
                    let _e2314 = (_e2312.xyz - _e1395);
                    let _e2315 = dot(_e2314, _e2314);
                    let _e2317 = (_e2315 * _e2312.w);
                    let _e2320 = clamp((1f - (_e2317 * _e2317)), 0f, 1f);
                    let _e2323 = (_e2314 * inverseSqrt(max(_e2315, 0.00000001f)));
                    let _e2326 = global_18.member[_e2309];
                    let _e2329 = global_19.member[_e2309];
                    let _e2337 = clamp(((dot(-(_e2323), _e2329.xyz) * _e2326.w) + _e2329.w), 0f, 1f);
                    let _e2344 = (_e2326.xyz * ((((_e2320 * _e2320) * _e2337) * _e2337) / max(_e2315, 0.0001f)));
                    phi_25048_ = _e2344;
                    if _e1405 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2348 = global.member_21[2u];
                                let _e2349 = u32(_e2348);
                                if (_e2309 < _e2349) {
                                    let _e2353 = global.member_26[_e2309];
                                    let _e2356 = global.member_15[_e2309];
                                    let _e2365 = (_e2353.z * max((_e2356 * vec4<f32>(_e1395.x, _e1395.y, _e1395.z, 1f)).w, 0f));
                                    let _e2368 = global.member_25[0u];
                                    let _e2374 = global.member_25[1u];
                                    let _e2377 = ((_e1395 + (_e1402 * (_e2365 * _e2368))) + (_e2323 * (_e2365 * _e2374)));
                                    let _e2382 = (_e2356 * vec4<f32>(_e2377.x, _e2377.y, _e2377.z, 1f));
                                    if (_e2382.w <= 0f) {
                                        phi_24982_ = 1f;
                                        break;
                                    }
                                    let _e2387 = (_e2382.xyz / vec3(_e2382.w));
                                    let _e2389 = (_e2387.x < 0f);
                                    phi_9424_ = _e2389;
                                    if !(_e2389) {
                                        phi_9424_ = (_e2387.x > 1f);
                                    }
                                    let _e2393 = phi_9424_;
                                    phi_9431_ = _e2393;
                                    if !(_e2393) {
                                        phi_9431_ = (_e2387.y < 0f);
                                    }
                                    let _e2398 = phi_9431_;
                                    phi_9438_ = _e2398;
                                    if !(_e2398) {
                                        phi_9438_ = (_e2387.y > 1f);
                                    }
                                    let _e2403 = phi_9438_;
                                    phi_9445_ = _e2403;
                                    if !(_e2403) {
                                        phi_9445_ = (_e2387.z > 1f);
                                    }
                                    let _e2408 = phi_9445_;
                                    if _e2408 {
                                        phi_24982_ = 1f;
                                        break;
                                    }
                                    let _e2411 = _e2353.xy;
                                    let _e2413 = global.member_23;
                                    let _e2414 = _e2413.zw;
                                    let _e2417 = global.member_25[3u];
                                    let _e2419 = (_e2411 + (_e2387.xy * _e2414));
                                    let _e2421 = global.member_22;
                                    let _e2422 = _e2421.xy;
                                    let _e2423 = (_e2422 * 0.5f);
                                    let _e2424 = (_e2411 + _e2423);
                                    let _e2426 = ((_e2411 + _e2414) - _e2423);
                                    let _e2431 = vec4<f32>(_e2424.x, _e2424.y, _e2426.x, _e2426.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2435 = global.member_25[2u];
                                            let _e2436 = i32(_e2435);
                                            if (_e2436 > 0i) {
                                                let _e2443 = (fract((52.982918f * fract(dot(_e2240, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_24981_ = vec2<f32>(cos(_e2443), sin(_e2443));
                                                phi_24979_ = 0f;
                                                phi_24978_ = 0f;
                                                phi_24977_ = 0i;
                                                loop {
                                                    let _e2450 = phi_24981_;
                                                    let _e2452 = phi_24979_;
                                                    let _e2454 = phi_24978_;
                                                    let _e2456 = phi_24977_;
                                                    local_68 = _e2454;
                                                    local_69 = _e2452;
                                                    if (_e2456 < _e2436) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2460 = ((f32(_e2456) + 0.5f) * (1f / f32(_e2436)));
                                                        let _e2464 = (1f - (0.5f * _e2460));
                                                        let _e2469 = clamp((_e2419 + ((_e2450 * sqrt(_e2460)) * (_e2422 * _e2417))), _e2431.xy, _e2431.zw);
                                                        let _e2474 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2469.x, _e2469.y, _e2387.z).xy, _e2387.z);
                                                        phi_24981_ = vec2<f32>(((_e2450.x * -0.7373688f) - (_e2450.y * 0.6754903f)), ((_e2450.x * 0.6754903f) + (_e2450.y * -0.7373688f)));
                                                        phi_24979_ = (_e2452 + _e2464);
                                                        phi_24978_ = (_e2454 + (_e2464 * _e2474));
                                                        phi_24977_ = (_e2456 + 1i);
                                                    }
                                                }
                                                let _e2489 = local_68;
                                                let _e2491 = local_69;
                                                phi_24980_ = (_e2489 / _e2491);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2496 = global.member_22[2u];
                                                    let _e2497 = i32(_e2496);
                                                    if (_e2497 <= 0i) {
                                                        let _e2501 = clamp(_e2419, _e2431.xy, _e2431.zw);
                                                        let _e2506 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2501.x, _e2501.y, _e2387.z).xy, _e2387.z);
                                                        phi_24976_ = _e2506;
                                                        break;
                                                    }
                                                    let _e2508 = ((_e2419 / _e2422) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2509 = floor(_e2508);
                                                    let _e2510 = (_e2508 - _e2509);
                                                    let _e2512 = (_e2497 == 1i);
                                                    if _e2512 {
                                                        let _e2513 = (_e2510 * 2f);
                                                        local_36[0i] = (vec2<f32>(3f, 3f) - _e2513);
                                                        local_36[1i] = (vec2<f32>(1f, 1f) + _e2513);
                                                        let _e2519 = local_36[0i];
                                                        local_37[0i] = (((vec2<f32>(2f, 2f) - _e2510) / _e2519) - vec2<f32>(1f, 1f));
                                                        let _e2523 = local_36[1i];
                                                        local_37[1i] = ((_e2510 / _e2523) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2527 = (_e2510 * 3f);
                                                        local_36[0i] = (vec2<f32>(4f, 4f) - _e2527);
                                                        local_36[1i] = vec2<f32>(7f, 7f);
                                                        local_36[2i] = (vec2<f32>(1f, 1f) + _e2527);
                                                        let _e2535 = local_36[0i];
                                                        local_37[0i] = (((vec2<f32>(3f, 3f) - (_e2510 * 2f)) / _e2535) - vec2<f32>(2f, 2f));
                                                        let _e2540 = local_36[1i];
                                                        local_37[1i] = ((vec2<f32>(3f, 3f) + _e2510) / _e2540);
                                                        let _e2543 = local_36[2i];
                                                        local_37[2i] = ((_e2510 / _e2543) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2548 = select(3i, 2i, _e2512);
                                                    phi_24969_ = 0f;
                                                    phi_24966_ = 0i;
                                                    loop {
                                                        let _e2550 = phi_24969_;
                                                        let _e2552 = phi_24966_;
                                                        local_70 = _e2550;
                                                        if (_e2552 < _e2548) {
                                                            phi_24975_ = _e2550;
                                                            phi_24972_ = 0i;
                                                            loop {
                                                                let _e2555 = phi_24975_;
                                                                let _e2557 = phi_24972_;
                                                                local_125 = _e2555;
                                                                if (_e2557 < _e2548) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2561 = local_37[_e2557][0u];
                                                                    let _e2564 = local_37[_e2552][1u];
                                                                    let _e2570 = clamp((_e2422 * ((_e2509 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2561, _e2564))), _e2431.xy, _e2431.zw);
                                                                    let _e2573 = local_36[_e2557][0u];
                                                                    let _e2576 = local_36[_e2552][1u];
                                                                    let _e2582 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2570.x, _e2570.y, _e2387.z).xy, _e2387.z);
                                                                    phi_24975_ = (_e2555 + ((_e2573 * _e2576) * _e2582));
                                                                    phi_24972_ = (_e2557 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e8829 = local_125;
                                                            phi_24969_ = _e8829;
                                                            phi_24966_ = (_e2552 + 1i);
                                                        }
                                                    }
                                                    let _e2588 = local_70;
                                                    phi_24976_ = (_e2588 * select(0.0069444445f, 0.0625f, _e2512));
                                                    break;
                                                }
                                            }
                                            let _e2591 = phi_24976_;
                                            phi_24980_ = _e2591;
                                            break;
                                        }
                                    }
                                    let _e2593 = phi_24980_;
                                    phi_24982_ = _e2593;
                                    break;
                                }
                                let _e2594 = (_e2309 - _e2349);
                                let _e2597 = global.member_21[3u];
                                if (_e2594 >= u32(_e2597)) {
                                    phi_24982_ = 1f;
                                    break;
                                }
                                let _e2602 = global.member_27[_e2594];
                                let _e2605 = global.member_28[_e2594];
                                let _e2607 = _e2602.xyz;
                                let _e2610 = (_e2602.w * length((_e1395 - _e2607)));
                                let _e2613 = global.member_25[0u];
                                let _e2619 = global.member_25[1u];
                                let _e2623 = (((_e1395 + (_e1402 * (_e2610 * _e2613))) + (_e2323 * (_e2610 * _e2619))) - _e2607);
                                let _e2624 = abs(_e2623);
                                let _e2627 = (_e2624.x >= _e2624.y);
                                phi_9517_ = _e2627;
                                if _e2627 {
                                    phi_9517_ = (_e2624.x >= _e2624.z);
                                }
                                let _e2631 = phi_9517_;
                                if _e2631 {
                                    phi_24948_ = select(1i, 0i, (_e2623.x > 0f));
                                    phi_24946_ = _e2624.x;
                                } else {
                                    let _e2636 = (_e2624.y >= _e2624.z);
                                    if _e2636 {
                                        phi_24949_ = select(3i, 2i, (_e2623.y > 0f));
                                    } else {
                                        phi_24949_ = select(5i, 4i, (_e2623.z > 0f));
                                    }
                                    let _e2644 = phi_24949_;
                                    phi_24948_ = _e2644;
                                    phi_24946_ = select(_e2624.z, _e2624.y, _e2636);
                                }
                                let _e2647 = phi_24948_;
                                let _e2649 = phi_24946_;
                                if (_e2649 <= 0f) {
                                    phi_24982_ = 1f;
                                    break;
                                }
                                local_38 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2652 = local_38[_e2647];
                                local_39 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2655 = local_39[_e2647];
                                let _e2660 = global.member_24[2u];
                                let _e2663 = (vec2<f32>(dot(_e2623, _e2652), dot(_e2623, _e2655)) / vec2((_e2649 * _e2660)));
                                let _e2667 = (_e2605.z + (_e2605.w / _e2649));
                                if (_e2667 > 1f) {
                                    phi_24982_ = 1f;
                                    break;
                                }
                                let _e2682 = global.member_24;
                                let _e2683 = _e2682.xy;
                                let _e2685 = (_e2605.xy + (vec2<f32>(f32((_e2647 - (i32(floor((f32(_e2647) / f32(3i)))) * 3i))), f32((_e2647 / 3i))) * _e2683));
                                let _e2695 = global.member_25[3u];
                                let _e2697 = (_e2685 + (vec2<f32>((0.5f + (0.5f * _e2663.x)), (0.5f - (0.5f * _e2663.y))) * _e2683));
                                let _e2699 = global.member_22;
                                let _e2700 = _e2699.xy;
                                let _e2701 = (_e2700 * 0.5f);
                                let _e2702 = (_e2685 + _e2701);
                                let _e2704 = ((_e2685 + _e2683) - _e2701);
                                let _e2709 = vec4<f32>(_e2702.x, _e2702.y, _e2704.x, _e2704.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2713 = global.member_25[2u];
                                        let _e2714 = i32(_e2713);
                                        if (_e2714 > 0i) {
                                            let _e2721 = (fract((52.982918f * fract(dot(_e2240, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_24965_ = vec2<f32>(cos(_e2721), sin(_e2721));
                                            phi_24963_ = 0f;
                                            phi_24962_ = 0f;
                                            phi_24961_ = 0i;
                                            loop {
                                                let _e2728 = phi_24965_;
                                                let _e2730 = phi_24963_;
                                                let _e2732 = phi_24962_;
                                                let _e2734 = phi_24961_;
                                                local_71 = _e2732;
                                                local_72 = _e2730;
                                                if (_e2734 < _e2714) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2738 = ((f32(_e2734) + 0.5f) * (1f / f32(_e2714)));
                                                    let _e2742 = (1f - (0.5f * _e2738));
                                                    let _e2747 = clamp((_e2697 + ((_e2728 * sqrt(_e2738)) * (_e2700 * _e2695))), _e2709.xy, _e2709.zw);
                                                    let _e2752 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2747.x, _e2747.y, _e2667).xy, _e2667);
                                                    phi_24965_ = vec2<f32>(((_e2728.x * -0.7373688f) - (_e2728.y * 0.6754903f)), ((_e2728.x * 0.6754903f) + (_e2728.y * -0.7373688f)));
                                                    phi_24963_ = (_e2730 + _e2742);
                                                    phi_24962_ = (_e2732 + (_e2742 * _e2752));
                                                    phi_24961_ = (_e2734 + 1i);
                                                }
                                            }
                                            let _e2767 = local_71;
                                            let _e2769 = local_72;
                                            phi_24964_ = (_e2767 / _e2769);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2774 = global.member_22[2u];
                                                let _e2775 = i32(_e2774);
                                                if (_e2775 <= 0i) {
                                                    let _e2779 = clamp(_e2697, _e2709.xy, _e2709.zw);
                                                    let _e2784 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2779.x, _e2779.y, _e2667).xy, _e2667);
                                                    phi_24960_ = _e2784;
                                                    break;
                                                }
                                                let _e2786 = ((_e2697 / _e2700) + vec2<f32>(0.5f, 0.5f));
                                                let _e2787 = floor(_e2786);
                                                let _e2788 = (_e2786 - _e2787);
                                                let _e2790 = (_e2775 == 1i);
                                                if _e2790 {
                                                    let _e2791 = (_e2788 * 2f);
                                                    local_34[0i] = (vec2<f32>(3f, 3f) - _e2791);
                                                    local_34[1i] = (vec2<f32>(1f, 1f) + _e2791);
                                                    let _e2797 = local_34[0i];
                                                    local_35[0i] = (((vec2<f32>(2f, 2f) - _e2788) / _e2797) - vec2<f32>(1f, 1f));
                                                    let _e2801 = local_34[1i];
                                                    local_35[1i] = ((_e2788 / _e2801) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2805 = (_e2788 * 3f);
                                                    local_34[0i] = (vec2<f32>(4f, 4f) - _e2805);
                                                    local_34[1i] = vec2<f32>(7f, 7f);
                                                    local_34[2i] = (vec2<f32>(1f, 1f) + _e2805);
                                                    let _e2813 = local_34[0i];
                                                    local_35[0i] = (((vec2<f32>(3f, 3f) - (_e2788 * 2f)) / _e2813) - vec2<f32>(2f, 2f));
                                                    let _e2818 = local_34[1i];
                                                    local_35[1i] = ((vec2<f32>(3f, 3f) + _e2788) / _e2818);
                                                    let _e2821 = local_34[2i];
                                                    local_35[2i] = ((_e2788 / _e2821) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2826 = select(3i, 2i, _e2790);
                                                phi_24953_ = 0f;
                                                phi_24950_ = 0i;
                                                loop {
                                                    let _e2828 = phi_24953_;
                                                    let _e2830 = phi_24950_;
                                                    local_73 = _e2828;
                                                    if (_e2830 < _e2826) {
                                                        phi_24959_ = _e2828;
                                                        phi_24956_ = 0i;
                                                        loop {
                                                            let _e2833 = phi_24959_;
                                                            let _e2835 = phi_24956_;
                                                            local_126 = _e2833;
                                                            if (_e2835 < _e2826) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2839 = local_35[_e2835][0u];
                                                                let _e2842 = local_35[_e2830][1u];
                                                                let _e2848 = clamp((_e2700 * ((_e2787 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2839, _e2842))), _e2709.xy, _e2709.zw);
                                                                let _e2851 = local_34[_e2835][0u];
                                                                let _e2854 = local_34[_e2830][1u];
                                                                let _e2860 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2848.x, _e2848.y, _e2667).xy, _e2667);
                                                                phi_24959_ = (_e2833 + ((_e2851 * _e2854) * _e2860));
                                                                phi_24956_ = (_e2835 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8848 = local_126;
                                                        phi_24953_ = _e8848;
                                                        phi_24950_ = (_e2830 + 1i);
                                                    }
                                                }
                                                let _e2866 = local_73;
                                                phi_24960_ = (_e2866 * select(0.0069444445f, 0.0625f, _e2790));
                                                break;
                                            }
                                        }
                                        let _e2869 = phi_24960_;
                                        phi_24964_ = _e2869;
                                        break;
                                    }
                                }
                                let _e2871 = phi_24964_;
                                phi_24982_ = _e2871;
                                break;
                            }
                        }
                        let _e2873 = phi_24982_;
                        phi_25048_ = (_e2344 * _e2873);
                    }
                    let _e2876 = phi_25048_;
                    let _e2877 = dot(_e1387, _e2323);
                    local_124 = (_e2291 + (((_e2037 * max(_e2877, 0f)) * _e2876) + (_e2876 * ((pow(max(dot(_e1387, normalize((_e2323 + _e1397))), 0f), _e2140) * _e2144) * step(0f, _e2877)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8815 = local_124;
                    phi_24555_ = _e8815;
                    phi_24552_ = (_e2293 + bitcast<u32>(1i));
                }
            }
            let _e8859 = local_127;
            phi_24554_ = _e8859;
        }
        let _e2895 = phi_24554_;
        phi_24711_ = vec3<f32>(0f, 0f, 0f);
        phi_24553_ = _e2895;
    } else {
        if _e416 {
            phi_23612_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e566.x > 0f) {
                let _e2900 = textureSampleGrad(global_30, global_5, _e564, _e562.xy, _e562.zw);
                phi_23612_ = (_e2900 * _e566.x);
            }
            let _e2903 = phi_23612_;
            phi_23626_ = _e2903;
            if (_e566.y > 0f) {
                let _e2908 = textureSampleGrad(global_30, global_5, _e560, _e558.xy, _e558.zw);
                phi_23626_ = (_e2903 + (_e2908 * _e566.y));
            }
            let _e2912 = phi_23626_;
            phi_23627_ = _e2912;
            if (_e566.z > 0f) {
                let _e2917 = textureSampleGrad(global_30, global_5, _e556, _e554.xy, _e554.zw);
                phi_23627_ = (_e2912 + (_e2917 * _e566.z));
            }
            let _e2921 = phi_23627_;
            phi_23628_ = _e2921;
        } else {
            let _e2922 = textureSample(global_30, global_5, _e412);
            phi_23628_ = _e2922;
        }
        let _e2924 = phi_23628_;
        let _e2927 = global_8.member_4[0u];
        let _e2931 = global_31[1u];
        let _e2933 = clamp(((_e2927 * _e2924.z) * _e2931), 0f, 1f);
        let _e2936 = global_8.member_4[1u];
        let _e2940 = global_31[0u];
        let _e2942 = clamp(((_e2936 * _e2924.y) * _e2940), 0.045f, 1f);
        phi_23846_ = _e2933;
        phi_23845_ = _e2942;
        if (_e1013 > 0f) {
            phi_23846_ = mix(_e2933, _e1011.y, _e1013);
            phi_23845_ = mix(_e2942, max(_e1011.x, 0.045f), _e1013);
        }
        let _e2950 = phi_23846_;
        let _e2952 = phi_23845_;
        let _e2955 = global_22.member_1[2u];
        if (_e2955 > 0.5f) {
            let _e2958 = ((_e398 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e2959 = length(_e2958);
            let _e2962 = global_22.member_4[3u];
            let _e2965 = global_22.member_5[3u];
            let _e2966 = (_e2959 > 1f);
            if _e2966 {
                phi_24445_ = (_e2958 / vec2(_e2959));
            } else {
                phi_24445_ = _e2958;
            }
            let _e2970 = phi_24445_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e2974 = asin(min(length(_e2970), 1f));
                    let _e2976 = asin(clamp(_e2962, 0.05f, 0.95f));
                    let _e2978 = min((_e2974 / _e2976), 1f);
                    let _e2980 = (1f - (_e2978 * _e2978));
                    let _e2986 = atan2(_e2970.y, (_e2970.x + 0.000000001f));
                    let _e2987 = sin(_e2974);
                    let _e2988 = cos(_e2986);
                    let _e2990 = sin(_e2986);
                    let _e2992 = cos(_e2974);
                    let _e2993 = vec3<f32>((_e2987 * _e2988), (_e2987 * _e2990), _e2992);
                    let _e2994 = (1f + ((0.08f * _e2980) * _e2980));
                    let _e2995 = (_e2993 * _e2994);
                    local_74 = _e2995;
                    local_75 = _e2995;
                    local_76 = _e2995;
                    local_77 = _e2995;
                    if (_e2974 >= _e2976) {
                        phi_24446_ = _e2993;
                        break;
                    }
                    phi_24446_ = normalize((_e2993 + ((vec3<f32>((_e2992 * _e2988), (_e2992 * _e2990), -(_e2987)) * (((0.32f * _e2978) * _e2980) / _e2976)) / vec3(_e2994))));
                    break;
                }
            }
            let _e3010 = phi_24446_;
            phi_24447_ = _e3010;
            if _e2966 {
                phi_24447_ = vec3<f32>(_e3010.x, _e3010.y, -(_e3010.z));
            }
            let _e3017 = phi_24447_;
            let _e3018 = global_10;
            let _e3019 = _e3018.xyz;
            if (dot(_e3019, _e3019) < 0.000000000001f) {
                let _e3024 = normalize((cross(_e1402, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_24452_ = _e1402;
                phi_24451_ = _e3024;
                phi_24450_ = cross(_e3024, _e1402);
            } else {
                let _e3026 = normalize(_e3019);
                let _e3029 = (_e1402 - (_e3026 * _e3017.x));
                let _e3030 = length(_e3029);
                let _e3031 = _e3017.yz;
                let _e3035 = (_e3031 / vec2(max(length(_e3031), 0.000001f)));
                if (_e3030 > 0.000001f) {
                    phi_24448_ = (_e3029 / vec3(_e3030));
                } else {
                    phi_24448_ = _e1402;
                }
                let _e3040 = phi_24448_;
                let _e3041 = cross(_e3026, _e3040);
                phi_24452_ = ((_e3040 * _e3035.y) + (_e3041 * _e3035.x));
                phi_24451_ = ((_e3040 * _e3035.x) - (_e3041 * _e3035.y));
                phi_24450_ = _e3026;
            }
            let _e3051 = phi_24452_;
            let _e3053 = phi_24451_;
            let _e3055 = phi_24450_;
            let _e3062 = global_22.member_6[2u];
            let _e3063 = (1.08f - _e3062);
            let _e3064 = (_e2959 < 1f);
            phi_10615_ = _e3064;
            if _e3064 {
                let _e3066 = local_74;
                phi_10615_ = (_e3066.z > _e3063);
            }
            let _e3070 = phi_10615_;
            if _e3070 {
                let _e3072 = refract(-(vec3<f32>(dot(_e1397, _e3055), dot(_e1397, _e3053), dot(_e1397, _e3051))), _e3017, 0.74850297f);
                phi_24456_ = _e2958;
                if (_e3072.z < -0.001f) {
                    let _e3076 = local_75;
                    let _e3082 = local_77;
                    phi_24456_ = (_e3076.xy + (_e3072.xy * ((_e3063 - _e3082.z) / _e3072.z)));
                }
                let _e3089 = phi_24456_;
                let _e3092 = length(_e3089);
                let _e3093 = smoothstep((_e2962 - 0.035f), (_e2962 + 0.015f), _e3092);
                let _e3095 = global_22.member_4;
                let _e3096 = _e3095.xyz;
                let _e3097 = (_e3092 / _e2962);
                let _e3101 = atan2(_e3089.y, (_e3089.x + 0.000000001f));
                let _e3104 = vec2<f32>(cos(_e3101), sin(_e3101));
                let _e3105 = (_e3104 * 26f);
                let _e3109 = vec3<f32>(_e3105.x, _e3105.y, (_e3097 * 2.2f));
                let _e3110 = floor(_e3109);
                let _e3111 = (_e3109 - _e3110);
                let _e3115 = ((_e3111 * _e3111) * (vec3<f32>(3f, 3f, 3f) - (_e3111 * 2f)));
                let _e3117 = bitcast<vec3<u32>>(vec3<i32>(_e3110));
                let _e3126 = ((((_e3117.x * 1597334677u) ^ (_e3117.y * 3812015801u)) ^ (_e3117.z * 2798796415u)) * 1597334677u);
                let _e3135 = bitcast<vec3<u32>>(vec3<i32>((_e3110 + vec3<f32>(1f, 0f, 0f))));
                let _e3144 = ((((_e3135.x * 1597334677u) ^ (_e3135.y * 3812015801u)) ^ (_e3135.z * 2798796415u)) * 1597334677u);
                let _e3155 = bitcast<vec3<u32>>(vec3<i32>((_e3110 + vec3<f32>(0f, 1f, 0f))));
                let _e3164 = ((((_e3155.x * 1597334677u) ^ (_e3155.y * 3812015801u)) ^ (_e3155.z * 2798796415u)) * 1597334677u);
                let _e3173 = bitcast<vec3<u32>>(vec3<i32>((_e3110 + vec3<f32>(1f, 1f, 0f))));
                let _e3182 = ((((_e3173.x * 1597334677u) ^ (_e3173.y * 3812015801u)) ^ (_e3173.z * 2798796415u)) * 1597334677u);
                let _e3194 = bitcast<vec3<u32>>(vec3<i32>((_e3110 + vec3<f32>(0f, 0f, 1f))));
                let _e3203 = ((((_e3194.x * 1597334677u) ^ (_e3194.y * 3812015801u)) ^ (_e3194.z * 2798796415u)) * 1597334677u);
                let _e3212 = bitcast<vec3<u32>>(vec3<i32>((_e3110 + vec3<f32>(1f, 0f, 1f))));
                let _e3221 = ((((_e3212.x * 1597334677u) ^ (_e3212.y * 3812015801u)) ^ (_e3212.z * 2798796415u)) * 1597334677u);
                let _e3231 = bitcast<vec3<u32>>(vec3<i32>((_e3110 + vec3<f32>(0f, 1f, 1f))));
                let _e3240 = ((((_e3231.x * 1597334677u) ^ (_e3231.y * 3812015801u)) ^ (_e3231.z * 2798796415u)) * 1597334677u);
                let _e3249 = bitcast<vec3<u32>>(vec3<i32>((_e3110 + vec3<f32>(1f, 1f, 1f))));
                let _e3258 = ((((_e3249.x * 1597334677u) ^ (_e3249.y * 3812015801u)) ^ (_e3249.z * 2798796415u)) * 1597334677u);
                let _e3270 = (_e3104 * 61f);
                let _e3275 = vec3<f32>(_e3270.x, _e3270.y, ((_e3097 * 4f) + 7f));
                let _e3276 = floor(_e3275);
                let _e3277 = (_e3275 - _e3276);
                let _e3281 = ((_e3277 * _e3277) * (vec3<f32>(3f, 3f, 3f) - (_e3277 * 2f)));
                let _e3283 = bitcast<vec3<u32>>(vec3<i32>(_e3276));
                let _e3292 = ((((_e3283.x * 1597334677u) ^ (_e3283.y * 3812015801u)) ^ (_e3283.z * 2798796415u)) * 1597334677u);
                let _e3301 = bitcast<vec3<u32>>(vec3<i32>((_e3276 + vec3<f32>(1f, 0f, 0f))));
                let _e3310 = ((((_e3301.x * 1597334677u) ^ (_e3301.y * 3812015801u)) ^ (_e3301.z * 2798796415u)) * 1597334677u);
                let _e3321 = bitcast<vec3<u32>>(vec3<i32>((_e3276 + vec3<f32>(0f, 1f, 0f))));
                let _e3330 = ((((_e3321.x * 1597334677u) ^ (_e3321.y * 3812015801u)) ^ (_e3321.z * 2798796415u)) * 1597334677u);
                let _e3339 = bitcast<vec3<u32>>(vec3<i32>((_e3276 + vec3<f32>(1f, 1f, 0f))));
                let _e3348 = ((((_e3339.x * 1597334677u) ^ (_e3339.y * 3812015801u)) ^ (_e3339.z * 2798796415u)) * 1597334677u);
                let _e3360 = bitcast<vec3<u32>>(vec3<i32>((_e3276 + vec3<f32>(0f, 0f, 1f))));
                let _e3369 = ((((_e3360.x * 1597334677u) ^ (_e3360.y * 3812015801u)) ^ (_e3360.z * 2798796415u)) * 1597334677u);
                let _e3378 = bitcast<vec3<u32>>(vec3<i32>((_e3276 + vec3<f32>(1f, 0f, 1f))));
                let _e3387 = ((((_e3378.x * 1597334677u) ^ (_e3378.y * 3812015801u)) ^ (_e3378.z * 2798796415u)) * 1597334677u);
                let _e3397 = bitcast<vec3<u32>>(vec3<i32>((_e3276 + vec3<f32>(0f, 1f, 1f))));
                let _e3406 = ((((_e3397.x * 1597334677u) ^ (_e3397.y * 3812015801u)) ^ (_e3397.z * 2798796415u)) * 1597334677u);
                let _e3415 = bitcast<vec3<u32>>(vec3<i32>((_e3276 + vec3<f32>(1f, 1f, 1f))));
                let _e3424 = ((((_e3415.x * 1597334677u) ^ (_e3415.y * 3812015801u)) ^ (_e3415.z * 2798796415u)) * 1597334677u);
                let _e3437 = (_e3104 * 9f);
                let _e3442 = vec3<f32>(_e3437.x, _e3437.y, ((_e3097 * 7f) + 3f));
                let _e3443 = floor(_e3442);
                let _e3444 = (_e3442 - _e3443);
                let _e3448 = ((_e3444 * _e3444) * (vec3<f32>(3f, 3f, 3f) - (_e3444 * 2f)));
                let _e3450 = bitcast<vec3<u32>>(vec3<i32>(_e3443));
                let _e3459 = ((((_e3450.x * 1597334677u) ^ (_e3450.y * 3812015801u)) ^ (_e3450.z * 2798796415u)) * 1597334677u);
                let _e3468 = bitcast<vec3<u32>>(vec3<i32>((_e3443 + vec3<f32>(1f, 0f, 0f))));
                let _e3477 = ((((_e3468.x * 1597334677u) ^ (_e3468.y * 3812015801u)) ^ (_e3468.z * 2798796415u)) * 1597334677u);
                let _e3488 = bitcast<vec3<u32>>(vec3<i32>((_e3443 + vec3<f32>(0f, 1f, 0f))));
                let _e3497 = ((((_e3488.x * 1597334677u) ^ (_e3488.y * 3812015801u)) ^ (_e3488.z * 2798796415u)) * 1597334677u);
                let _e3506 = bitcast<vec3<u32>>(vec3<i32>((_e3443 + vec3<f32>(1f, 1f, 0f))));
                let _e3515 = ((((_e3506.x * 1597334677u) ^ (_e3506.y * 3812015801u)) ^ (_e3506.z * 2798796415u)) * 1597334677u);
                let _e3527 = bitcast<vec3<u32>>(vec3<i32>((_e3443 + vec3<f32>(0f, 0f, 1f))));
                let _e3536 = ((((_e3527.x * 1597334677u) ^ (_e3527.y * 3812015801u)) ^ (_e3527.z * 2798796415u)) * 1597334677u);
                let _e3545 = bitcast<vec3<u32>>(vec3<i32>((_e3443 + vec3<f32>(1f, 0f, 1f))));
                let _e3554 = ((((_e3545.x * 1597334677u) ^ (_e3545.y * 3812015801u)) ^ (_e3545.z * 2798796415u)) * 1597334677u);
                let _e3564 = bitcast<vec3<u32>>(vec3<i32>((_e3443 + vec3<f32>(0f, 1f, 1f))));
                let _e3573 = ((((_e3564.x * 1597334677u) ^ (_e3564.y * 3812015801u)) ^ (_e3564.z * 2798796415u)) * 1597334677u);
                let _e3582 = bitcast<vec3<u32>>(vec3<i32>((_e3443 + vec3<f32>(1f, 1f, 1f))));
                let _e3591 = ((((_e3582.x * 1597334677u) ^ (_e3582.y * 3812015801u)) ^ (_e3582.z * 2798796415u)) * 1597334677u);
                let _e3621 = global_22.member_6[0u];
                let _e3633 = global_22.member_5;
                let _e3641 = (_e2958 / vec2(max(_e2959, 0.0001f)));
                let _e3642 = (_e3641 * 6f);
                let _e3647 = vec3<f32>(_e3642.x, _e3642.y, ((_e2959 * 2.2f) + 1.7f));
                let _e3648 = floor(_e3647);
                let _e3649 = (_e3647 - _e3648);
                let _e3653 = ((_e3649 * _e3649) * (vec3<f32>(3f, 3f, 3f) - (_e3649 * 2f)));
                let _e3655 = bitcast<vec3<u32>>(vec3<i32>(_e3648));
                let _e3664 = ((((_e3655.x * 1597334677u) ^ (_e3655.y * 3812015801u)) ^ (_e3655.z * 2798796415u)) * 1597334677u);
                let _e3673 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(1f, 0f, 0f))));
                let _e3682 = ((((_e3673.x * 1597334677u) ^ (_e3673.y * 3812015801u)) ^ (_e3673.z * 2798796415u)) * 1597334677u);
                let _e3693 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(0f, 1f, 0f))));
                let _e3702 = ((((_e3693.x * 1597334677u) ^ (_e3693.y * 3812015801u)) ^ (_e3693.z * 2798796415u)) * 1597334677u);
                let _e3711 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(1f, 1f, 0f))));
                let _e3720 = ((((_e3711.x * 1597334677u) ^ (_e3711.y * 3812015801u)) ^ (_e3711.z * 2798796415u)) * 1597334677u);
                let _e3732 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(0f, 0f, 1f))));
                let _e3741 = ((((_e3732.x * 1597334677u) ^ (_e3732.y * 3812015801u)) ^ (_e3732.z * 2798796415u)) * 1597334677u);
                let _e3750 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(1f, 0f, 1f))));
                let _e3759 = ((((_e3750.x * 1597334677u) ^ (_e3750.y * 3812015801u)) ^ (_e3750.z * 2798796415u)) * 1597334677u);
                let _e3769 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(0f, 1f, 1f))));
                let _e3778 = ((((_e3769.x * 1597334677u) ^ (_e3769.y * 3812015801u)) ^ (_e3769.z * 2798796415u)) * 1597334677u);
                let _e3787 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(1f, 1f, 1f))));
                let _e3796 = ((((_e3787.x * 1597334677u) ^ (_e3787.y * 3812015801u)) ^ (_e3787.z * 2798796415u)) * 1597334677u);
                let _e3807 = (_e3641 * 15f);
                let _e3812 = vec3<f32>(_e3807.x, _e3807.y, ((_e2959 * 5f) + 9.3f));
                let _e3813 = floor(_e3812);
                let _e3814 = (_e3812 - _e3813);
                let _e3818 = ((_e3814 * _e3814) * (vec3<f32>(3f, 3f, 3f) - (_e3814 * 2f)));
                let _e3820 = bitcast<vec3<u32>>(vec3<i32>(_e3813));
                let _e3829 = ((((_e3820.x * 1597334677u) ^ (_e3820.y * 3812015801u)) ^ (_e3820.z * 2798796415u)) * 1597334677u);
                let _e3838 = bitcast<vec3<u32>>(vec3<i32>((_e3813 + vec3<f32>(1f, 0f, 0f))));
                let _e3847 = ((((_e3838.x * 1597334677u) ^ (_e3838.y * 3812015801u)) ^ (_e3838.z * 2798796415u)) * 1597334677u);
                let _e3858 = bitcast<vec3<u32>>(vec3<i32>((_e3813 + vec3<f32>(0f, 1f, 0f))));
                let _e3867 = ((((_e3858.x * 1597334677u) ^ (_e3858.y * 3812015801u)) ^ (_e3858.z * 2798796415u)) * 1597334677u);
                let _e3876 = bitcast<vec3<u32>>(vec3<i32>((_e3813 + vec3<f32>(1f, 1f, 0f))));
                let _e3885 = ((((_e3876.x * 1597334677u) ^ (_e3876.y * 3812015801u)) ^ (_e3876.z * 2798796415u)) * 1597334677u);
                let _e3897 = bitcast<vec3<u32>>(vec3<i32>((_e3813 + vec3<f32>(0f, 0f, 1f))));
                let _e3906 = ((((_e3897.x * 1597334677u) ^ (_e3897.y * 3812015801u)) ^ (_e3897.z * 2798796415u)) * 1597334677u);
                let _e3915 = bitcast<vec3<u32>>(vec3<i32>((_e3813 + vec3<f32>(1f, 0f, 1f))));
                let _e3924 = ((((_e3915.x * 1597334677u) ^ (_e3915.y * 3812015801u)) ^ (_e3915.z * 2798796415u)) * 1597334677u);
                let _e3934 = bitcast<vec3<u32>>(vec3<i32>((_e3813 + vec3<f32>(0f, 1f, 1f))));
                let _e3943 = ((((_e3934.x * 1597334677u) ^ (_e3934.y * 3812015801u)) ^ (_e3934.z * 2798796415u)) * 1597334677u);
                let _e3952 = bitcast<vec3<u32>>(vec3<i32>((_e3813 + vec3<f32>(1f, 1f, 1f))));
                let _e3961 = ((((_e3952.x * 1597334677u) ^ (_e3952.y * 3812015801u)) ^ (_e3952.z * 2798796415u)) * 1597334677u);
                let _e3991 = global_22.member_6[1u];
                phi_24463_ = _e3093;
                phi_24461_ = (1f - _e3093);
                phi_24457_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e3096 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e3126 ^ (_e3126 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3144 ^ (_e3144 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3115.x), mix((f32(((_e3164 ^ (_e3164 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3182 ^ (_e3182 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3115.x), _e3115.y), mix(mix((f32(((_e3203 ^ (_e3203 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3221 ^ (_e3221 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3115.x), mix((f32(((_e3240 ^ (_e3240 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3258 ^ (_e3258 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3115.x), _e3115.y), _e3115.z) * 0.65f) + (mix(mix(mix((f32(((_e3292 ^ (_e3292 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3310 ^ (_e3310 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3281.x), mix((f32(((_e3330 ^ (_e3330 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3348 ^ (_e3348 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3281.x), _e3281.y), mix(mix((f32(((_e3369 ^ (_e3369 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3387 ^ (_e3387 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3281.x), mix((f32(((_e3406 ^ (_e3406 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3424 ^ (_e3424 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3281.x), _e3281.y), _e3281.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e3459 ^ (_e3459 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3477 ^ (_e3477 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3448.x), mix((f32(((_e3497 ^ (_e3497 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3515 ^ (_e3515 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3448.x), _e3448.y), mix(mix((f32(((_e3536 ^ (_e3536 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3554 ^ (_e3554 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3448.x), mix((f32(((_e3573 ^ (_e3573 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3591 ^ (_e3591 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3448.x), _e3448.y), _e3448.z)))), ((_e3096 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e3097 - (_e2965 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e3621 * 0.85f) * smoothstep(0.72f, 1f, _e3097)))), vec3(smoothstep((_e2965 - 0.025f), (_e2965 + 0.025f), _e3097))), (mix((_e3633.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e2959)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e3664 ^ (_e3664 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3682 ^ (_e3682 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3653.x), mix((f32(((_e3702 ^ (_e3702 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3720 ^ (_e3720 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3653.x), _e3653.y), mix(mix((f32(((_e3741 ^ (_e3741 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3759 ^ (_e3759 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3653.x), mix((f32(((_e3778 ^ (_e3778 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3796 ^ (_e3796 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3653.x), _e3653.y), _e3653.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e3829 ^ (_e3829 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3847 ^ (_e3847 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3818.x), mix((f32(((_e3867 ^ (_e3867 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3885 ^ (_e3885 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3818.x), _e3818.y), mix(mix((f32(((_e3906 ^ (_e3906 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3924 ^ (_e3924 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3818.x), mix((f32(((_e3943 ^ (_e3943 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3961 ^ (_e3961 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3818.x), _e3818.y), _e3818.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e2959))) * smoothstep((_e2962 + 0.08f), 0.95f, _e2959)) * _e3991) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e3621))), vec3(_e3093));
            } else {
                let _e4004 = global_22.member_5;
                let _e4012 = (_e2958 / vec2(max(_e2959, 0.0001f)));
                let _e4013 = (_e4012 * 6f);
                let _e4018 = vec3<f32>(_e4013.x, _e4013.y, ((_e2959 * 2.2f) + 1.7f));
                let _e4019 = floor(_e4018);
                let _e4020 = (_e4018 - _e4019);
                let _e4024 = ((_e4020 * _e4020) * (vec3<f32>(3f, 3f, 3f) - (_e4020 * 2f)));
                let _e4026 = bitcast<vec3<u32>>(vec3<i32>(_e4019));
                let _e4035 = ((((_e4026.x * 1597334677u) ^ (_e4026.y * 3812015801u)) ^ (_e4026.z * 2798796415u)) * 1597334677u);
                let _e4044 = bitcast<vec3<u32>>(vec3<i32>((_e4019 + vec3<f32>(1f, 0f, 0f))));
                let _e4053 = ((((_e4044.x * 1597334677u) ^ (_e4044.y * 3812015801u)) ^ (_e4044.z * 2798796415u)) * 1597334677u);
                let _e4064 = bitcast<vec3<u32>>(vec3<i32>((_e4019 + vec3<f32>(0f, 1f, 0f))));
                let _e4073 = ((((_e4064.x * 1597334677u) ^ (_e4064.y * 3812015801u)) ^ (_e4064.z * 2798796415u)) * 1597334677u);
                let _e4082 = bitcast<vec3<u32>>(vec3<i32>((_e4019 + vec3<f32>(1f, 1f, 0f))));
                let _e4091 = ((((_e4082.x * 1597334677u) ^ (_e4082.y * 3812015801u)) ^ (_e4082.z * 2798796415u)) * 1597334677u);
                let _e4103 = bitcast<vec3<u32>>(vec3<i32>((_e4019 + vec3<f32>(0f, 0f, 1f))));
                let _e4112 = ((((_e4103.x * 1597334677u) ^ (_e4103.y * 3812015801u)) ^ (_e4103.z * 2798796415u)) * 1597334677u);
                let _e4121 = bitcast<vec3<u32>>(vec3<i32>((_e4019 + vec3<f32>(1f, 0f, 1f))));
                let _e4130 = ((((_e4121.x * 1597334677u) ^ (_e4121.y * 3812015801u)) ^ (_e4121.z * 2798796415u)) * 1597334677u);
                let _e4140 = bitcast<vec3<u32>>(vec3<i32>((_e4019 + vec3<f32>(0f, 1f, 1f))));
                let _e4149 = ((((_e4140.x * 1597334677u) ^ (_e4140.y * 3812015801u)) ^ (_e4140.z * 2798796415u)) * 1597334677u);
                let _e4158 = bitcast<vec3<u32>>(vec3<i32>((_e4019 + vec3<f32>(1f, 1f, 1f))));
                let _e4167 = ((((_e4158.x * 1597334677u) ^ (_e4158.y * 3812015801u)) ^ (_e4158.z * 2798796415u)) * 1597334677u);
                let _e4178 = (_e4012 * 15f);
                let _e4183 = vec3<f32>(_e4178.x, _e4178.y, ((_e2959 * 5f) + 9.3f));
                let _e4184 = floor(_e4183);
                let _e4185 = (_e4183 - _e4184);
                let _e4189 = ((_e4185 * _e4185) * (vec3<f32>(3f, 3f, 3f) - (_e4185 * 2f)));
                let _e4191 = bitcast<vec3<u32>>(vec3<i32>(_e4184));
                let _e4200 = ((((_e4191.x * 1597334677u) ^ (_e4191.y * 3812015801u)) ^ (_e4191.z * 2798796415u)) * 1597334677u);
                let _e4209 = bitcast<vec3<u32>>(vec3<i32>((_e4184 + vec3<f32>(1f, 0f, 0f))));
                let _e4218 = ((((_e4209.x * 1597334677u) ^ (_e4209.y * 3812015801u)) ^ (_e4209.z * 2798796415u)) * 1597334677u);
                let _e4229 = bitcast<vec3<u32>>(vec3<i32>((_e4184 + vec3<f32>(0f, 1f, 0f))));
                let _e4238 = ((((_e4229.x * 1597334677u) ^ (_e4229.y * 3812015801u)) ^ (_e4229.z * 2798796415u)) * 1597334677u);
                let _e4247 = bitcast<vec3<u32>>(vec3<i32>((_e4184 + vec3<f32>(1f, 1f, 0f))));
                let _e4256 = ((((_e4247.x * 1597334677u) ^ (_e4247.y * 3812015801u)) ^ (_e4247.z * 2798796415u)) * 1597334677u);
                let _e4268 = bitcast<vec3<u32>>(vec3<i32>((_e4184 + vec3<f32>(0f, 0f, 1f))));
                let _e4277 = ((((_e4268.x * 1597334677u) ^ (_e4268.y * 3812015801u)) ^ (_e4268.z * 2798796415u)) * 1597334677u);
                let _e4286 = bitcast<vec3<u32>>(vec3<i32>((_e4184 + vec3<f32>(1f, 0f, 1f))));
                let _e4295 = ((((_e4286.x * 1597334677u) ^ (_e4286.y * 3812015801u)) ^ (_e4286.z * 2798796415u)) * 1597334677u);
                let _e4305 = bitcast<vec3<u32>>(vec3<i32>((_e4184 + vec3<f32>(0f, 1f, 1f))));
                let _e4314 = ((((_e4305.x * 1597334677u) ^ (_e4305.y * 3812015801u)) ^ (_e4305.z * 2798796415u)) * 1597334677u);
                let _e4323 = bitcast<vec3<u32>>(vec3<i32>((_e4184 + vec3<f32>(1f, 1f, 1f))));
                let _e4332 = ((((_e4323.x * 1597334677u) ^ (_e4323.y * 3812015801u)) ^ (_e4323.z * 2798796415u)) * 1597334677u);
                let _e4362 = global_22.member_6[1u];
                let _e4370 = global_22.member_6[0u];
                phi_24463_ = 1f;
                phi_24461_ = 0f;
                phi_24457_ = (mix((_e4004.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e2959)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e4035 ^ (_e4035 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4053 ^ (_e4053 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4024.x), mix((f32(((_e4073 ^ (_e4073 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4091 ^ (_e4091 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4024.x), _e4024.y), mix(mix((f32(((_e4112 ^ (_e4112 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4130 ^ (_e4130 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4024.x), mix((f32(((_e4149 ^ (_e4149 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4167 ^ (_e4167 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4024.x), _e4024.y), _e4024.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e4200 ^ (_e4200 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4218 ^ (_e4218 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4189.x), mix((f32(((_e4238 ^ (_e4238 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4256 ^ (_e4256 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4189.x), _e4189.y), mix(mix((f32(((_e4277 ^ (_e4277 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4295 ^ (_e4295 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4189.x), mix((f32(((_e4314 ^ (_e4314 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4332 ^ (_e4332 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4189.x), _e4189.y), _e4189.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e2959))) * smoothstep((_e2962 + 0.08f), 0.95f, _e2959)) * _e4362) * 1.4f), 0f, 0.8f))) * (1f - ((_e4370 * 0.35f) * (1f - smoothstep(_e2962, (_e2962 + 0.07f), _e2959)))));
            }
            let _e4379 = phi_24463_;
            let _e4381 = phi_24461_;
            let _e4383 = phi_24457_;
            let _e4400 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e2958.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e2958.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e2958.y))))), 0.2f, _e2966);
            let _e4401 = mix(1f, _e4400, 0.6f);
            let _e4402 = dot(_e1402, _e1391);
            let _e4419 = mix(_e1402, _e3051, vec3(_e4381));
            let _e4421 = reflect(-(_e1397), _e1402);
            let _e4424 = global.member_29[0u];
            let _e4425 = (_e4424 > 0.5f);
            if _e4425 {
                let _e4427 = global.member_29;
                let _e4434 = ((_e4427.z * _e4419.x) - (_e4427.w * _e4419.z));
                let _e4438 = ((_e4427.w * _e4419.x) + (_e4427.z * _e4419.z));
                let _e4442 = (1.092548f * _e4434);
                local_33 = array<f32, 9>(0.282095f, (0.488603f * _e4419.y), (0.488603f * _e4438), (0.488603f * _e4434), (_e4442 * _e4419.y), ((1.092548f * _e4419.y) * _e4438), (0.315392f * (((3f * _e4438) * _e4438) - 1f)), (_e4442 * _e4438), (0.546274f * ((_e4434 * _e4434) - (_e4419.y * _e4419.y))));
                phi_24466_ = vec3<f32>(0f, 0f, 0f);
                phi_24465_ = 0i;
                loop {
                    let _e4457 = phi_24466_;
                    let _e4459 = phi_24465_;
                    local_78 = _e4457;
                    if (_e4459 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4463 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e4459, 0i)), 0i);
                        let _e4466 = local_33[_e4459];
                        phi_24466_ = (_e4457 + (_e4463.xyz * _e4466));
                        phi_24465_ = (_e4459 + 1i);
                    }
                }
                let _e4471 = local_78;
                let _e4475 = global.member_29[1u];
                let _e4493 = vec2<f32>(((atan2(((_e4427.z * _e4421.x) - (_e4427.w * _e4421.z)), -(((_e4427.w * _e4421.x) + (_e4427.z * _e4421.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4421.y, -1f, 1f)) * 0.31830987f));
                let _e4495 = ((_e4493 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e4496 = floor(_e4495);
                let _e4497 = (_e4495 - _e4496);
                let _e4499 = i32(_e4496.x);
                let _e4501 = i32(_e4496.y);
                phi_24467_ = _e4499;
                if (_e4499 < 0i) {
                    phi_24467_ = (_e4499 + 512i);
                }
                let _e4505 = phi_24467_;
                phi_24468_ = _e4505;
                if (_e4505 >= 512i) {
                    phi_24468_ = (_e4505 - 512i);
                }
                let _e4509 = phi_24468_;
                let _e4510 = (_e4509 + 1i);
                let _e4512 = select(_e4510, 0i, (_e4510 == 512i));
                let _e4514 = min((_e4501 + 1i), 255i);
                let _e4515 = max(_e4501, 0i);
                let _e4517 = textureLoad(global_4, vec2<i32>(_e4509, _e4515), 0i);
                let _e4520 = textureLoad(global_4, vec2<i32>(_e4512, _e4515), 0i);
                let _e4523 = textureLoad(global_4, vec2<i32>(_e4509, _e4514), 0i);
                let _e4526 = textureLoad(global_4, vec2<i32>(_e4512, _e4514), 0i);
                let _e4529 = vec3(_e4497.x);
                let _e4536 = ((_e4493 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e4537 = floor(_e4536);
                let _e4538 = (_e4536 - _e4537);
                let _e4540 = i32(_e4537.x);
                let _e4542 = i32(_e4537.y);
                phi_24474_ = _e4540;
                if (_e4540 < 0i) {
                    phi_24474_ = (_e4540 + 256i);
                }
                let _e4546 = phi_24474_;
                phi_24475_ = _e4546;
                if (_e4546 >= 256i) {
                    phi_24475_ = (_e4546 - 256i);
                }
                let _e4550 = phi_24475_;
                let _e4551 = (_e4550 + 1i);
                let _e4553 = select(_e4551, 0i, (_e4551 == 256i));
                let _e4555 = min((_e4542 + 1i), 127i);
                let _e4556 = max(_e4542, 0i);
                let _e4559 = textureLoad(global_4, (vec2<i32>(0i, 256i) + vec2<i32>(_e4550, _e4556)), 0i);
                let _e4563 = textureLoad(global_4, (vec2<i32>(0i, 256i) + vec2<i32>(_e4553, _e4556)), 0i);
                let _e4567 = textureLoad(global_4, (vec2<i32>(0i, 256i) + vec2<i32>(_e4550, _e4555)), 0i);
                let _e4571 = textureLoad(global_4, (vec2<i32>(0i, 256i) + vec2<i32>(_e4553, _e4555)), 0i);
                let _e4574 = vec3(_e4538.x);
                phi_24488_ = (mix(mix(mix(_e4517.xyz, _e4520.xyz, _e4529), mix(_e4523.xyz, _e4526.xyz, _e4529), vec3(_e4497.y)), mix(mix(_e4559.xyz, _e4563.xyz, _e4574), mix(_e4567.xyz, _e4571.xyz, _e4574), vec3(_e4538.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e4475);
                phi_24481_ = (max(_e4471, vec3<f32>(0f, 0f, 0f)) * _e4475);
            } else {
                let _e4583 = global.member_9;
                let _e4584 = _e4583.xyz;
                let _e4586 = global.member_8;
                let _e4587 = _e4586.xyz;
                let _e4595 = global.member_8[3u];
                let _e4596 = (mix(_e4584, _e4587, vec3(((_e4419.y * 0.5f) + 0.5f))) * _e4595);
                phi_24488_ = mix((mix(_e4584, _e4587, vec3(((_e4421.y * 0.5f) + 0.5f))) * _e4595), _e4596, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_24481_ = _e4596;
            }
            let _e4605 = phi_24488_;
            let _e4607 = phi_24481_;
            let _e4610 = ((((vec3(((max(((dot(_e3051, _e1391) * 0.65f) + (_e4402 * 0.35f)), 0f) * _e4381) + (max(((_e4402 + 0.3f) * 0.7692308f), 0f) * _e4379))) * _e2044) * _e2035) * _e4401) + ((_e4607 * _e2131) * _e4400));
            let _e4612 = max(dot(_e1402, _e1397), 0.0001f);
            let _e4613 = clamp(_e4402, 0f, 1f);
            let _e4621 = clamp(dot(_e1402, _e1399), 0f, 1f);
            let _e4624 = (((_e4621 * _e4621) * -0.999976f) + 1f);
            let _e4630 = sqrt((((_e4612 * _e4612) * 0.999976f) + 0.00002401f));
            let _e4646 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1397, _e1399), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e4624) * _e4624) * max(((_e4613 * _e4630) + (_e4612 * sqrt((((_e4613 * _e4613) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e4613) * _e2044) * _e2035) * _e4401);
            let _e4649 = global.member_13[3u];
            phi_24514_ = _e4610;
            phi_24500_ = _e4646;
            if (_e4649 > 0.5f) {
                let _e4652 = global.member_11;
                let _e4657 = global.member_11[3u];
                let _e4659 = global_3;
                let _e4662 = global.member_12;
                let _e4667 = global.member_13;
                let _e4670 = clamp(floor((_e4659.xy * _e4662.xy)), vec2<f32>(0f, 0f), (_e4667.xy - vec2<f32>(1f, 1f)));
                let _e4675 = global.member_12[2u];
                let _e4679 = global.member_12[3u];
                let _e4684 = global.member_13[2u];
                let _e4689 = global.member_13[1u];
                let _e4695 = global.member_13[0u];
                let _e4699 = u32(((((clamp(floor(((log2(max((dot(_e4652.xyz, _e1395) + _e4657), 0.000001f)) * _e4675) + _e4679)), 0f, (_e4684 - 1f)) * _e4689) + _e4670.y) * _e4695) + _e4670.x));
                let _e4706 = global_20.member[(_e4699 >> bitcast<u32>(2i))][(_e4699 & 3u)];
                let _e4707 = (_e4706 & 65535u);
                phi_24515_ = _e4610;
                phi_24501_ = _e4646;
                phi_24497_ = _e4707;
                loop {
                    let _e4711 = phi_24515_;
                    let _e4713 = phi_24501_;
                    let _e4715 = phi_24497_;
                    local_128 = _e4711;
                    local_129 = _e4713;
                    if (_e4715 < (_e4707 + (_e4706 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4718 = (_e4715 / 3u);
                        let _e4725 = global_21.member[(_e4718 >> bitcast<u32>(2i))][(_e4718 & 3u)];
                        let _e4731 = ((_e4725 >> bitcast<u32>(((_e4715 - (_e4718 * 3u)) * 10u))) & 1023u);
                        let _e4734 = global_16.member[_e4731];
                        let _e4736 = (_e4734.xyz - _e1395);
                        let _e4737 = dot(_e4736, _e4736);
                        let _e4739 = (_e4737 * _e4734.w);
                        let _e4742 = clamp((1f - (_e4739 * _e4739)), 0f, 1f);
                        let _e4745 = (_e4736 * inverseSqrt(max(_e4737, 0.00000001f)));
                        let _e4748 = global_18.member[_e4731];
                        let _e4751 = global_19.member[_e4731];
                        let _e4759 = clamp(((dot(-(_e4745), _e4751.xyz) * _e4748.w) + _e4751.w), 0f, 1f);
                        let _e4767 = ((_e4748.xyz * ((((_e4742 * _e4742) * _e4759) * _e4759) / max(_e4737, 0.0001f))) * _e4401);
                        let _e4768 = dot(_e1402, _e4745);
                        let _e4784 = normalize((_e4745 + _e1397));
                        let _e4785 = clamp(_e4768, 0f, 1f);
                        let _e4793 = clamp(dot(_e1402, _e4784), 0f, 1f);
                        let _e4796 = (((_e4793 * _e4793) * -0.999976f) + 1f);
                        phi_24515_ = (_e4711 + (vec3(((max(((dot(_e3051, _e4745) * 0.65f) + (_e4768 * 0.35f)), 0f) * _e4381) + (max(((_e4768 + 0.3f) * 0.7692308f), 0f) * _e4379))) * _e4767));
                        phi_24501_ = (_e4713 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1397, _e4784), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e4796) * _e4796) * max(((_e4785 * _e4630) + (_e4612 * sqrt((((_e4785 * _e4785) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e4785) * _e4767));
                        phi_24497_ = (_e4715 + bitcast<u32>(1i));
                    }
                }
                let _e8896 = local_128;
                phi_24514_ = _e8896;
                let _e8899 = local_129;
                phi_24500_ = _e8899;
            }
            let _e4817 = phi_24514_;
            let _e4819 = phi_24500_;
            if _e4425 {
                let _e4824 = textureSample(global_6, global_7, (((vec2<f32>(_e4612, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_24498_ = _e4824.xy;
            } else {
                phi_24498_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e4612))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e4834 = phi_24498_;
            let _e4839 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e4834.x) + vec3(_e4834.y));
            let _e4843 = (_e4819 + ((_e4839 * _e4605) * mix(1f, _e4400, 0.7f)));
            phi_24716_ = _e4843;
            phi_24556_ = ((((_e4383 * _e2037) * _e4817) * (vec3<f32>(1f, 1f, 1f) - _e4839)) + _e4843);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4851 = global_22.member_3[1u];
                    let _e4854 = global_22.member_3[0u];
                    if ((_e4854 <= 0f) || (_e4851 <= 0f)) {
                        phi_23847_ = _e1387;
                        break;
                    }
                    let _e4858 = global_11;
                    let _e4859 = dpdx(_e4858);
                    let _e4860 = dpdy(_e4858);
                    let _e4864 = (max(length(_e4859), length(_e4860)) * _e4851);
                    let _e4866 = (1f - smoothstep(0.25f, 0.7f, _e4864));
                    if (_e4866 <= 0f) {
                        phi_23847_ = _e1387;
                        break;
                    }
                    let _e4868 = (_e4858 * _e4851);
                    let _e4869 = floor(_e4868);
                    let _e4870 = (_e4868 - _e4869);
                    let _e4874 = ((_e4870 * _e4870) * (vec3<f32>(3f, 3f, 3f) - (_e4870 * 2f)));
                    let _e4879 = bitcast<vec3<u32>>(vec3<i32>(_e4869));
                    let _e4888 = ((((_e4879.x * 1597334677u) ^ (_e4879.y * 3812015801u)) ^ (_e4879.z * 2798796415u)) * 1597334677u);
                    let _e4893 = f32(((_e4888 ^ (_e4888 >> bitcast<u32>(16i))) & 65535u));
                    let _e4894 = (_e4893 * 0.000015259022f);
                    let _e4897 = bitcast<vec3<u32>>(vec3<i32>((_e4869 + vec3<f32>(1f, 0f, 0f))));
                    let _e4906 = ((((_e4897.x * 1597334677u) ^ (_e4897.y * 3812015801u)) ^ (_e4897.z * 2798796415u)) * 1597334677u);
                    let _e4912 = (f32(((_e4906 ^ (_e4906 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4915 = bitcast<vec3<u32>>(vec3<i32>((_e4869 + vec3<f32>(0f, 1f, 0f))));
                    let _e4924 = ((((_e4915.x * 1597334677u) ^ (_e4915.y * 3812015801u)) ^ (_e4915.z * 2798796415u)) * 1597334677u);
                    let _e4930 = (f32(((_e4924 ^ (_e4924 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4933 = bitcast<vec3<u32>>(vec3<i32>((_e4869 + vec3<f32>(1f, 1f, 0f))));
                    let _e4942 = ((((_e4933.x * 1597334677u) ^ (_e4933.y * 3812015801u)) ^ (_e4933.z * 2798796415u)) * 1597334677u);
                    let _e4948 = (f32(((_e4942 ^ (_e4942 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4951 = bitcast<vec3<u32>>(vec3<i32>((_e4869 + vec3<f32>(0f, 0f, 1f))));
                    let _e4960 = ((((_e4951.x * 1597334677u) ^ (_e4951.y * 3812015801u)) ^ (_e4951.z * 2798796415u)) * 1597334677u);
                    let _e4966 = (f32(((_e4960 ^ (_e4960 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4969 = bitcast<vec3<u32>>(vec3<i32>((_e4869 + vec3<f32>(1f, 0f, 1f))));
                    let _e4978 = ((((_e4969.x * 1597334677u) ^ (_e4969.y * 3812015801u)) ^ (_e4969.z * 2798796415u)) * 1597334677u);
                    let _e4984 = (f32(((_e4978 ^ (_e4978 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4987 = bitcast<vec3<u32>>(vec3<i32>((_e4869 + vec3<f32>(0f, 1f, 1f))));
                    let _e4996 = ((((_e4987.x * 1597334677u) ^ (_e4987.y * 3812015801u)) ^ (_e4987.z * 2798796415u)) * 1597334677u);
                    let _e5002 = (f32(((_e4996 ^ (_e4996 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5005 = bitcast<vec3<u32>>(vec3<i32>((_e4869 + vec3<f32>(1f, 1f, 1f))));
                    let _e5014 = ((((_e5005.x * 1597334677u) ^ (_e5005.y * 3812015801u)) ^ (_e5005.z * 2798796415u)) * 1597334677u);
                    let _e5021 = (_e4912 - _e4894);
                    let _e5022 = (_e4930 - _e4894);
                    let _e5023 = (_e4966 - _e4894);
                    let _e5024 = (_e4894 - _e4912);
                    let _e5026 = ((_e5024 - _e4930) + _e4948);
                    let _e5029 = (((_e4894 - _e4930) - _e4966) + _e5002);
                    let _e5031 = ((_e5024 - _e4966) + _e4984);
                    let _e5039 = ((((((((_e4893 * -0.000015259022f) + _e4912) + _e4930) - _e4948) + _e4966) - _e4984) - _e5002) + (f32(((_e5014 ^ (_e5014 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e5049 = (_e5026 * _e4874.x);
                    let _e5052 = (_e5029 * _e4874.y);
                    let _e5055 = (_e5031 * _e4874.z);
                    let _e5059 = ((_e5039 * _e4874.x) * _e4874.y);
                    let _e5061 = (((((((_e4894 + (_e5021 * _e4874.x)) + (_e5022 * _e4874.y)) + (_e5023 * _e4874.z)) + (_e5049 * _e4874.y)) + (_e5052 * _e4874.z)) + (_e5055 * _e4874.x)) + (_e5059 * _e4874.z));
                    let _e5079 = (((_e4870 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e4870)) * vec3<f32>((((_e5021 + (_e5026 * _e4874.y)) + _e5055) + ((_e5039 * _e4874.y) * _e4874.z)), (((_e5022 + (_e5029 * _e4874.z)) + _e5049) + ((_e5039 * _e4874.z) * _e4874.x)), (((_e5023 + (_e5031 * _e4874.x)) + _e5052) + _e5059)));
                    let _e5084 = (1f - _e5061);
                    let _e5091 = ((_e4868 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e5092 = floor(_e5091);
                    let _e5093 = (_e5091 - _e5092);
                    let _e5097 = ((_e5093 * _e5093) * (vec3<f32>(3f, 3f, 3f) - (_e5093 * 2f)));
                    let _e5102 = bitcast<vec3<u32>>(vec3<i32>(_e5092));
                    let _e5111 = ((((_e5102.x * 1597334677u) ^ (_e5102.y * 3812015801u)) ^ (_e5102.z * 2798796415u)) * 1597334677u);
                    let _e5116 = f32(((_e5111 ^ (_e5111 >> bitcast<u32>(16i))) & 65535u));
                    let _e5117 = (_e5116 * 0.000015259022f);
                    let _e5120 = bitcast<vec3<u32>>(vec3<i32>((_e5092 + vec3<f32>(1f, 0f, 0f))));
                    let _e5129 = ((((_e5120.x * 1597334677u) ^ (_e5120.y * 3812015801u)) ^ (_e5120.z * 2798796415u)) * 1597334677u);
                    let _e5135 = (f32(((_e5129 ^ (_e5129 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5138 = bitcast<vec3<u32>>(vec3<i32>((_e5092 + vec3<f32>(0f, 1f, 0f))));
                    let _e5147 = ((((_e5138.x * 1597334677u) ^ (_e5138.y * 3812015801u)) ^ (_e5138.z * 2798796415u)) * 1597334677u);
                    let _e5153 = (f32(((_e5147 ^ (_e5147 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5156 = bitcast<vec3<u32>>(vec3<i32>((_e5092 + vec3<f32>(1f, 1f, 0f))));
                    let _e5165 = ((((_e5156.x * 1597334677u) ^ (_e5156.y * 3812015801u)) ^ (_e5156.z * 2798796415u)) * 1597334677u);
                    let _e5171 = (f32(((_e5165 ^ (_e5165 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5174 = bitcast<vec3<u32>>(vec3<i32>((_e5092 + vec3<f32>(0f, 0f, 1f))));
                    let _e5183 = ((((_e5174.x * 1597334677u) ^ (_e5174.y * 3812015801u)) ^ (_e5174.z * 2798796415u)) * 1597334677u);
                    let _e5189 = (f32(((_e5183 ^ (_e5183 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5192 = bitcast<vec3<u32>>(vec3<i32>((_e5092 + vec3<f32>(1f, 0f, 1f))));
                    let _e5201 = ((((_e5192.x * 1597334677u) ^ (_e5192.y * 3812015801u)) ^ (_e5192.z * 2798796415u)) * 1597334677u);
                    let _e5207 = (f32(((_e5201 ^ (_e5201 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5210 = bitcast<vec3<u32>>(vec3<i32>((_e5092 + vec3<f32>(0f, 1f, 1f))));
                    let _e5219 = ((((_e5210.x * 1597334677u) ^ (_e5210.y * 3812015801u)) ^ (_e5210.z * 2798796415u)) * 1597334677u);
                    let _e5225 = (f32(((_e5219 ^ (_e5219 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5228 = bitcast<vec3<u32>>(vec3<i32>((_e5092 + vec3<f32>(1f, 1f, 1f))));
                    let _e5237 = ((((_e5228.x * 1597334677u) ^ (_e5228.y * 3812015801u)) ^ (_e5228.z * 2798796415u)) * 1597334677u);
                    let _e5247 = (_e5117 - _e5135);
                    let _e5249 = ((_e5247 - _e5153) + _e5171);
                    let _e5252 = (((_e5117 - _e5153) - _e5189) + _e5225);
                    let _e5254 = ((_e5247 - _e5189) + _e5207);
                    let _e5262 = ((((((((_e5116 * -0.000015259022f) + _e5135) + _e5153) - _e5171) + _e5189) - _e5207) - _e5225) + (f32(((_e5237 ^ (_e5237 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e5288 = (((_e5093 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e5093)) * vec3<f32>(((((_e5135 - _e5117) + (_e5249 * _e5097.y)) + (_e5254 * _e5097.z)) + ((_e5262 * _e5097.y) * _e5097.z)), ((((_e5153 - _e5117) + (_e5252 * _e5097.z)) + (_e5249 * _e5097.x)) + ((_e5262 * _e5097.z) * _e5097.x)), ((((_e5189 - _e5117) + (_e5254 * _e5097.x)) + (_e5252 * _e5097.y)) + ((_e5262 * _e5097.x) * _e5097.y))));
                    let _e5302 = (((vec4<f32>(_e5061, _e5079.x, _e5079.y, _e5079.z).yzw * (((4f * _e5084) * _e5084) * _e5084)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e5288.x, _e5288.y, _e5288.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e4864 * 2.9f))))) * ((0.25f * _e4854) * _e4866));
                    let _e5305 = dpdx(_e1395);
                    let _e5306 = dpdy(_e1395);
                    let _e5307 = cross(_e5306, _e1387);
                    let _e5309 = dot(_e5305, _e5307);
                    let _e5310 = abs(_e5309);
                    if (_e5310 < 0.00000000000000000001f) {
                        phi_23847_ = _e1387;
                        break;
                    }
                    phi_23847_ = normalize(((_e1387 * _e5310) - (((_e5307 * dot(_e5302, _e4859)) + (cross(_e1387, _e5305) * dot(_e5302, _e4860))) * sign(_e5309))));
                    break;
                }
            }
            let _e5321 = phi_23847_;
            let _e5323 = max(dot(_e5321, _e1397), 0.0001f);
            let _e5327 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e2037, vec3(_e2950));
            let _e5330 = global_22.member[3u];
            let _e5332 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e5330), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e5333 = (_e5330 > 0f);
            phi_14502_ = _e5333;
            if _e5333 {
                let _e5336 = global_22.member_1[0u];
                phi_14502_ = (_e5336 > 0f);
            }
            let _e5339 = phi_14502_;
            let _e5342 = global_22.member_1[3u];
            let _e5344 = (_e5339 && (_e5342 <= 0.5f));
            if _e5339 {
                let _e5347 = global_22.member_1[1u];
                phi_23848_ = _e5347;
            } else {
                phi_23848_ = 0f;
            }
            let _e5349 = phi_23848_;
            let _e5350 = (_e5349 > 0f);
            phi_23849_ = 0f;
            if (_e5344 || _e5350) {
                let _e5352 = fwidth(_e1402);
                let _e5354 = fwidth(_e1395);
                phi_23849_ = clamp((length(_e5352) / max(length(_e5354), 0.0000001f)), 0f, 400f);
            }
            let _e5360 = phi_23849_;
            let _e5361 = max(_e5360, 2f);
            if _e5344 {
                let _e5363 = global_22.member;
                let _e5367 = global_22.member_1[0u];
                phi_23850_ = 0i;
                loop {
                    let _e5372 = phi_23850_;
                    if (_e5372 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5376 = (((_e5363.xyz * (_e5367 * 0.5f)) * _e5360) * select(1.72f, 0.52f, (_e5372 == 0i)));
                        let _e5377 = (_e5376 * 1.3556262f);
                        local_3[_e5372] = cos(_e5377);
                        local_2[_e5372] = sin(_e5377);
                        let _e5382 = (_e5376 * 2.85697f);
                        local_1[_e5372] = cos(_e5382);
                        local[_e5372] = sin(_e5382);
                        phi_23850_ = (_e5372 + 1i);
                    }
                }
            }
            if _e5344 {
                phi_23856_ = normalize(mix(_e5321, _e1402, vec3(_e5332.x)));
            } else {
                phi_23856_ = _e5321;
            }
            let _e5393 = phi_23856_;
            if _e5344 {
                phi_23858_ = normalize(mix(_e5321, _e1402, vec3((_e5332.y * 0.6f))));
            } else {
                phi_23858_ = _e5321;
            }
            let _e5400 = phi_23858_;
            if _e5344 {
                phi_23860_ = normalize(mix(_e5321, _e1402, vec3((_e5332.z * 0.4f))));
            } else {
                phi_23860_ = _e5321;
            }
            let _e5407 = phi_23860_;
            let _e5409 = dot(_e5400, _e1391);
            let _e5411 = vec3<f32>(dot(_e5393, _e1391), _e5409, dot(_e5407, _e1391));
            if _e5344 {
                let _e5412 = clamp(_e5411, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e5416 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e5412 * _e5412)), vec3<f32>(0f, 0f, 0f)));
                phi_23862_ = vec3<f32>(0f, 0f, 0f);
                phi_23861_ = 0i;
                loop {
                    let _e5418 = phi_23862_;
                    let _e5420 = phi_23861_;
                    local_79 = _e5418;
                    if (_e5420 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5425 = local_3[_e5420];
                        let _e5428 = local_2[_e5420];
                        let _e5432 = local_3[_e5420];
                        let _e5434 = local_2[_e5420];
                        let _e5442 = local_1[_e5420];
                        let _e5445 = local[_e5420];
                        let _e5449 = local_1[_e5420];
                        let _e5451 = local[_e5420];
                        phi_23862_ = (_e5418 + ((((max(_e5412, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e5412 * _e5425) - (_e5416 * _e5428)), vec3<f32>(0f, 0f, 0f)) + max(((_e5412 * _e5432) + (_e5416 * _e5434)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e5412 * _e5442) - (_e5416 * _e5445)), vec3<f32>(0f, 0f, 0f)) + max(((_e5412 * _e5449) + (_e5416 * _e5451)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e5420 == 0i))));
                        phi_23861_ = (_e5420 + 1i);
                    }
                }
                let _e5465 = local_79;
                phi_23863_ = mix(max(_e5411, vec3<f32>(0f, 0f, 0f)), _e5465, _e5332);
            } else {
                phi_23863_ = vec3(max(_e5409, 0f));
            }
            let _e5470 = phi_23863_;
            let _e5472 = ((_e5470 * _e2044) * _e2035);
            switch bitcast<i32>(0u) {
                default: {
                    let _e5475 = clamp(dot(_e5321, _e1391), 0f, 1f);
                    if (_e5475 <= 0f) {
                        phi_23870_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e5478 = clamp(dot(_e5321, _e1399), 0f, 1f);
                    let _e5488 = global_22.member_2[0u];
                    let _e5490 = clamp((_e2952 * _e5488), 0.045f, 1f);
                    let _e5491 = (_e5490 * _e5490);
                    let _e5492 = (_e5491 * _e5491);
                    let _e5493 = (_e5478 * _e5478);
                    let _e5496 = ((_e5493 * (_e5492 - 1f)) + 1f);
                    let _e5500 = (_e5323 * _e5323);
                    let _e5501 = (1f - _e5492);
                    let _e5506 = (_e5475 * _e5475);
                    let _e5514 = ((_e5492 / ((3.1415927f * _e5496) * _e5496)) * (0.5f / max(((_e5475 * sqrt(((_e5500 * _e5501) + _e5492))) + (_e5323 * sqrt(((_e5506 * _e5501) + _e5492)))), 0.00001f)));
                    let _e5517 = global_22.member_2[3u];
                    phi_23869_ = _e5514;
                    if (_e5517 > 0.5f) {
                        let _e5521 = global_22.member_2[1u];
                        let _e5523 = clamp((_e2952 * _e5521), 0.045f, 1f);
                        let _e5524 = (_e5523 * _e5523);
                        let _e5525 = (_e5524 * _e5524);
                        let _e5528 = ((_e5493 * (_e5525 - 1f)) + 1f);
                        let _e5532 = (1f - _e5525);
                        let _e5547 = global_22.member_2[2u];
                        phi_23869_ = mix(_e5514, ((_e5525 / ((3.1415927f * _e5528) * _e5528)) * (0.5f / max(((_e5475 * sqrt(((_e5500 * _e5532) + _e5525))) + (_e5323 * sqrt(((_e5506 * _e5532) + _e5525)))), 0.00001f))), _e5547);
                    }
                    let _e5550 = phi_23869_;
                    phi_23870_ = ((_e5327 + ((vec3<f32>(1f, 1f, 1f) - _e5327) * pow((1f - clamp(dot(_e1397, _e1399), 0f, 1f)), 5f))) * ((_e5550 * 3.1415927f) * _e5475));
                    break;
                }
            }
            let _e5555 = phi_23870_;
            let _e5557 = ((_e5555 * _e2044) * _e2035);
            phi_14631_ = _e5350;
            if _e5350 {
                phi_14631_ = (dot(_e1402, _e1391) < 0.1f);
            }
            let _e5561 = phi_14631_;
            phi_14637_ = _e5561;
            if _e5561 {
                phi_14637_ = (_e2043 > 0f);
            }
            let _e5564 = phi_14637_;
            phi_24053_ = _e5472;
            if _e5564 {
                if _e1405 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e5568 = global.member_21[0u];
                            let _e5569 = i32(_e5568);
                            if ((_e1408 < 0.5f) || (_e5569 == 0i)) {
                                let _e5576 = global_22.member_1[1u];
                                let _e5579 = ((1200f / _e5361) / (0.6f + (6f * _e5576)));
                                let _e5581 = (-(_e5579) * _e5579);
                                phi_23950_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5581 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5581 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5581 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5581 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5581 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5581 * 0.13495277f))));
                                break;
                            }
                            let _e5606 = global.member_20;
                            let _e5611 = global.member_20[3u];
                            let _e5612 = (dot(_e5606.xyz, _e1395) + _e5611);
                            phi_23875_ = 0i;
                            loop {
                                let _e5614 = phi_23875_;
                                local_80 = _e5614;
                                local_81 = _e5614;
                                local_82 = _e5614;
                                local_83 = _e5614;
                                local_84 = _e5614;
                                local_90 = _e5614;
                                local_91 = _e5614;
                                let _e5616 = (_e5614 < (_e5569 - 1i));
                                phi_16322_ = _e5616;
                                if _e5616 {
                                    let _e5619 = global.member_16[_e5614];
                                    phi_16322_ = (_e5612 > _e5619);
                                }
                                let _e5622 = phi_16322_;
                                if _e5622 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_23875_ = (_e5614 + 1i);
                                }
                            }
                            let _e5626 = local_80;
                            let _e5628 = global.member_16[_e5626];
                            if (_e5612 > _e5628) {
                                let _e5633 = global_22.member_1[1u];
                                let _e5636 = ((1200f / _e5361) / (0.6f + (6f * _e5633)));
                                let _e5638 = (-(_e5636) * _e5636);
                                phi_23950_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5638 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5638 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5638 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5638 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5638 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5638 * 0.13495277f))));
                                break;
                            }
                            let _e5664 = local_81;
                            let _e5666 = global.member_18[_e5664];
                            let _e5670 = (_e1395 - (_e1402 * max((_e5666 * 2f), 0.004f)));
                            let _e5672 = (_e5670 + (_e1391 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e5676 = local_82;
                                    let _e5678 = global.member_14[_e5676];
                                    let _e5683 = (_e5678 * vec4<f32>(_e5672.x, _e5672.y, _e5672.z, 1f));
                                    let _e5685 = (_e5683.x < 0f);
                                    phi_16511_ = _e5685;
                                    local_89 = _e5678;
                                    local_92 = _e5678;
                                    local_93 = _e5678;
                                    local_94 = _e5678;
                                    if !(_e5685) {
                                        phi_16511_ = (_e5683.x > 1f);
                                    }
                                    let _e5689 = phi_16511_;
                                    phi_16518_ = _e5689;
                                    if !(_e5689) {
                                        phi_16518_ = (_e5683.y < 0f);
                                    }
                                    let _e5694 = phi_16518_;
                                    phi_16525_ = _e5694;
                                    if !(_e5694) {
                                        phi_16525_ = (_e5683.y > 1f);
                                    }
                                    let _e5699 = phi_16525_;
                                    if _e5699 {
                                        phi_23894_ = 1f;
                                        break;
                                    }
                                    let _e5701 = local_83;
                                    let _e5705 = local_84;
                                    let _e5711 = global.member_23;
                                    let _e5712 = _e5711.xy;
                                    let _e5713 = (vec2<f32>(f32((_e5701 & 1i)), f32((_e5705 >> bitcast<u32>(1i)))) * _e5712);
                                    let _e5715 = min(_e5683.z, 1f);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e5719 = global.member_25[2u];
                                            local_85 = _e5719;
                                            if (_e5719 <= 0f) {
                                                let _e5723 = global.member_22[2u];
                                                phi_23877_ = _e5723;
                                                break;
                                            }
                                            let _e5726 = global.member_14[0i];
                                            let _e5746 = global.member_25[3u];
                                            phi_23877_ = max((_e5746 * (length(vec3<f32>(_e5678[0].x, _e5678[1].x, _e5678[2].x)) / length(vec3<f32>(_e5726[0].x, _e5726[1].x, _e5726[2].x)))), min(_e5746, 1f));
                                            break;
                                        }
                                    }
                                    let _e5751 = phi_23877_;
                                    let _e5754 = (_e5713 + (_e5683.xy * _e5712));
                                    let _e5756 = global.member_22;
                                    let _e5757 = _e5756.xy;
                                    let _e5758 = (_e5757 * 0.5f);
                                    let _e5759 = (_e5713 + _e5758);
                                    let _e5761 = ((_e5713 + _e5712) - _e5758);
                                    let _e5766 = vec4<f32>(_e5759.x, _e5759.y, _e5761.x, _e5761.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e5769 = local_85;
                                            let _e5770 = i32(_e5769);
                                            if (_e5770 > 0i) {
                                                let _e5773 = global_3;
                                                let _e5779 = (fract((52.982918f * fract(dot(_e5773.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_23893_ = vec2<f32>(cos(_e5779), sin(_e5779));
                                                phi_23891_ = 0f;
                                                phi_23890_ = 0f;
                                                phi_23889_ = 0i;
                                                loop {
                                                    let _e5786 = phi_23893_;
                                                    let _e5788 = phi_23891_;
                                                    let _e5790 = phi_23890_;
                                                    let _e5792 = phi_23889_;
                                                    local_86 = _e5790;
                                                    local_87 = _e5788;
                                                    if (_e5792 < _e5770) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e5796 = ((f32(_e5792) + 0.5f) * (1f / f32(_e5770)));
                                                        let _e5800 = (1f - (0.5f * _e5796));
                                                        let _e5805 = clamp((_e5754 + ((_e5786 * sqrt(_e5796)) * (_e5757 * _e5751))), _e5766.xy, _e5766.zw);
                                                        let _e5810 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5805.x, _e5805.y, _e5715).xy, _e5715);
                                                        phi_23893_ = vec2<f32>(((_e5786.x * -0.7373688f) - (_e5786.y * 0.6754903f)), ((_e5786.x * 0.6754903f) + (_e5786.y * -0.7373688f)));
                                                        phi_23891_ = (_e5788 + _e5800);
                                                        phi_23890_ = (_e5790 + (_e5800 * _e5810));
                                                        phi_23889_ = (_e5792 + 1i);
                                                    }
                                                }
                                                let _e5825 = local_86;
                                                let _e5827 = local_87;
                                                phi_23892_ = (_e5825 / _e5827);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e5832 = global.member_22[2u];
                                                    let _e5833 = i32(_e5832);
                                                    if (_e5833 <= 0i) {
                                                        let _e5837 = clamp(_e5754, _e5766.xy, _e5766.zw);
                                                        let _e5842 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5837.x, _e5837.y, _e5715).xy, _e5715);
                                                        phi_23888_ = _e5842;
                                                        break;
                                                    }
                                                    let _e5844 = ((_e5754 / _e5757) + vec2<f32>(0.5f, 0.5f));
                                                    let _e5845 = floor(_e5844);
                                                    let _e5846 = (_e5844 - _e5845);
                                                    let _e5848 = (_e5833 == 1i);
                                                    if _e5848 {
                                                        let _e5849 = (_e5846 * 2f);
                                                        local_29[0i] = (vec2<f32>(3f, 3f) - _e5849);
                                                        local_29[1i] = (vec2<f32>(1f, 1f) + _e5849);
                                                        let _e5855 = local_29[0i];
                                                        local_30[0i] = (((vec2<f32>(2f, 2f) - _e5846) / _e5855) - vec2<f32>(1f, 1f));
                                                        let _e5859 = local_29[1i];
                                                        local_30[1i] = ((_e5846 / _e5859) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e5863 = (_e5846 * 3f);
                                                        local_29[0i] = (vec2<f32>(4f, 4f) - _e5863);
                                                        local_29[1i] = vec2<f32>(7f, 7f);
                                                        local_29[2i] = (vec2<f32>(1f, 1f) + _e5863);
                                                        let _e5871 = local_29[0i];
                                                        local_30[0i] = (((vec2<f32>(3f, 3f) - (_e5846 * 2f)) / _e5871) - vec2<f32>(2f, 2f));
                                                        let _e5876 = local_29[1i];
                                                        local_30[1i] = ((vec2<f32>(3f, 3f) + _e5846) / _e5876);
                                                        let _e5879 = local_29[2i];
                                                        local_30[2i] = ((_e5846 / _e5879) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e5884 = select(3i, 2i, _e5848);
                                                    phi_23881_ = 0f;
                                                    phi_23878_ = 0i;
                                                    loop {
                                                        let _e5886 = phi_23881_;
                                                        let _e5888 = phi_23878_;
                                                        local_88 = _e5886;
                                                        if (_e5888 < _e5884) {
                                                            phi_23887_ = _e5886;
                                                            phi_23884_ = 0i;
                                                            loop {
                                                                let _e5891 = phi_23887_;
                                                                let _e5893 = phi_23884_;
                                                                local_130 = _e5891;
                                                                if (_e5893 < _e5884) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e5897 = local_30[_e5893][0u];
                                                                    let _e5900 = local_30[_e5888][1u];
                                                                    let _e5906 = clamp((_e5757 * ((_e5845 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5897, _e5900))), _e5766.xy, _e5766.zw);
                                                                    let _e5909 = local_29[_e5893][0u];
                                                                    let _e5912 = local_29[_e5888][1u];
                                                                    let _e5918 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5906.x, _e5906.y, _e5715).xy, _e5715);
                                                                    phi_23887_ = (_e5891 + ((_e5909 * _e5912) * _e5918));
                                                                    phi_23884_ = (_e5893 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e8937 = local_130;
                                                            phi_23881_ = _e8937;
                                                            phi_23878_ = (_e5888 + 1i);
                                                        }
                                                    }
                                                    let _e5924 = local_88;
                                                    phi_23888_ = (_e5924 * select(0.0069444445f, 0.0625f, _e5848));
                                                    break;
                                                }
                                            }
                                            let _e5927 = phi_23888_;
                                            phi_23892_ = _e5927;
                                            break;
                                        }
                                    }
                                    let _e5929 = phi_23892_;
                                    phi_23894_ = _e5929;
                                    break;
                                }
                            }
                            let _e5931 = phi_23894_;
                            if (_e5931 <= 0f) {
                                phi_23950_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_23897_ = vec3<f32>(1f, 1f, 1f);
                            phi_23896_ = vec3<f32>(0f, 0f, 0f);
                            phi_23895_ = 0i;
                            loop {
                                let _e5934 = phi_23897_;
                                let _e5936 = phi_23896_;
                                let _e5938 = phi_23895_;
                                local_134 = _e5936;
                                if (_e5938 < 4i) {
                                    local_31 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e5941 = local_31[_e5938];
                                    let _e5945 = global_22.member_1[1u];
                                    let _e5948 = ((_e5941 * 1000f) / (0.6f + (6f * _e5945)));
                                    let _e5950 = (-(_e5948) * _e5948);
                                    let _e5973 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5950 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5950 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5950 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5950 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5950 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5950 * 0.13495277f))));
                                    local_32 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e5976 = local_32[_e5938];
                                    let _e5978 = (_e5670 + (_e1391 * _e5976));
                                    local_131 = _e5973;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e5985 = local_89;
                                            let _e5986 = (_e5985 * vec4<f32>(_e5978.x, _e5978.y, _e5978.z, 1f));
                                            let _e5988 = (_e5986.x < 0f);
                                            phi_17033_ = _e5988;
                                            if !(_e5988) {
                                                phi_17033_ = (_e5986.x > 1f);
                                            }
                                            let _e5992 = phi_17033_;
                                            phi_17040_ = _e5992;
                                            if !(_e5992) {
                                                phi_17040_ = (_e5986.y < 0f);
                                            }
                                            let _e5997 = phi_17040_;
                                            phi_17047_ = _e5997;
                                            if !(_e5997) {
                                                phi_17047_ = (_e5986.y > 1f);
                                            }
                                            let _e6002 = phi_17047_;
                                            if _e6002 {
                                                phi_23927_ = 1f;
                                                break;
                                            }
                                            let _e6004 = local_90;
                                            let _e6008 = local_91;
                                            let _e6014 = global.member_23;
                                            let _e6015 = _e6014.xy;
                                            let _e6016 = (vec2<f32>(f32((_e6004 & 1i)), f32((_e6008 >> bitcast<u32>(1i)))) * _e6015);
                                            let _e6018 = min(_e5986.z, 1f);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6022 = global.member_25[2u];
                                                    local_95 = _e6022;
                                                    if (_e6022 <= 0f) {
                                                        let _e6026 = global.member_22[2u];
                                                        phi_23910_ = _e6026;
                                                        break;
                                                    }
                                                    let _e6029 = global.member_14[0i];
                                                    let _e6031 = local_92;
                                                    let _e6035 = local_93;
                                                    let _e6039 = local_94;
                                                    let _e6055 = global.member_25[3u];
                                                    phi_23910_ = max((_e6055 * (length(vec3<f32>(_e6031[0].x, _e6035[1].x, _e6039[2].x)) / length(vec3<f32>(_e6029[0].x, _e6029[1].x, _e6029[2].x)))), min(_e6055, 1f));
                                                    break;
                                                }
                                            }
                                            let _e6060 = phi_23910_;
                                            let _e6063 = (_e6016 + (_e5986.xy * _e6015));
                                            let _e6065 = global.member_22;
                                            let _e6066 = _e6065.xy;
                                            let _e6067 = (_e6066 * 0.5f);
                                            let _e6068 = (_e6016 + _e6067);
                                            let _e6070 = ((_e6016 + _e6015) - _e6067);
                                            let _e6075 = vec4<f32>(_e6068.x, _e6068.y, _e6070.x, _e6070.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6078 = local_95;
                                                    let _e6079 = i32(_e6078);
                                                    if (_e6079 > 0i) {
                                                        let _e6082 = global_3;
                                                        let _e6088 = (fract((52.982918f * fract(dot(_e6082.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                        phi_23926_ = vec2<f32>(cos(_e6088), sin(_e6088));
                                                        phi_23924_ = 0f;
                                                        phi_23923_ = 0f;
                                                        phi_23922_ = 0i;
                                                        loop {
                                                            let _e6095 = phi_23926_;
                                                            let _e6097 = phi_23924_;
                                                            let _e6099 = phi_23923_;
                                                            let _e6101 = phi_23922_;
                                                            local_96 = _e6099;
                                                            local_97 = _e6097;
                                                            if (_e6101 < _e6079) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e6105 = ((f32(_e6101) + 0.5f) * (1f / f32(_e6079)));
                                                                let _e6109 = (1f - (0.5f * _e6105));
                                                                let _e6114 = clamp((_e6063 + ((_e6095 * sqrt(_e6105)) * (_e6066 * _e6060))), _e6075.xy, _e6075.zw);
                                                                let _e6119 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6114.x, _e6114.y, _e6018).xy, _e6018);
                                                                phi_23926_ = vec2<f32>(((_e6095.x * -0.7373688f) - (_e6095.y * 0.6754903f)), ((_e6095.x * 0.6754903f) + (_e6095.y * -0.7373688f)));
                                                                phi_23924_ = (_e6097 + _e6109);
                                                                phi_23923_ = (_e6099 + (_e6109 * _e6119));
                                                                phi_23922_ = (_e6101 + 1i);
                                                            }
                                                        }
                                                        let _e6134 = local_96;
                                                        let _e6136 = local_97;
                                                        phi_23925_ = (_e6134 / _e6136);
                                                        break;
                                                    }
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e6141 = global.member_22[2u];
                                                            let _e6142 = i32(_e6141);
                                                            if (_e6142 <= 0i) {
                                                                let _e6146 = clamp(_e6063, _e6075.xy, _e6075.zw);
                                                                let _e6151 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6146.x, _e6146.y, _e6018).xy, _e6018);
                                                                phi_23921_ = _e6151;
                                                                break;
                                                            }
                                                            let _e6153 = ((_e6063 / _e6066) + vec2<f32>(0.5f, 0.5f));
                                                            let _e6154 = floor(_e6153);
                                                            let _e6155 = (_e6153 - _e6154);
                                                            let _e6157 = (_e6142 == 1i);
                                                            if _e6157 {
                                                                let _e6158 = (_e6155 * 2f);
                                                                local_27[0i] = (vec2<f32>(3f, 3f) - _e6158);
                                                                local_27[1i] = (vec2<f32>(1f, 1f) + _e6158);
                                                                let _e6164 = local_27[0i];
                                                                local_28[0i] = (((vec2<f32>(2f, 2f) - _e6155) / _e6164) - vec2<f32>(1f, 1f));
                                                                let _e6168 = local_27[1i];
                                                                local_28[1i] = ((_e6155 / _e6168) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e6172 = (_e6155 * 3f);
                                                                local_27[0i] = (vec2<f32>(4f, 4f) - _e6172);
                                                                local_27[1i] = vec2<f32>(7f, 7f);
                                                                local_27[2i] = (vec2<f32>(1f, 1f) + _e6172);
                                                                let _e6180 = local_27[0i];
                                                                local_28[0i] = (((vec2<f32>(3f, 3f) - (_e6155 * 2f)) / _e6180) - vec2<f32>(2f, 2f));
                                                                let _e6185 = local_27[1i];
                                                                local_28[1i] = ((vec2<f32>(3f, 3f) + _e6155) / _e6185);
                                                                let _e6188 = local_27[2i];
                                                                local_28[2i] = ((_e6155 / _e6188) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e6193 = select(3i, 2i, _e6157);
                                                            phi_23914_ = 0f;
                                                            phi_23911_ = 0i;
                                                            loop {
                                                                let _e6195 = phi_23914_;
                                                                let _e6197 = phi_23911_;
                                                                local_98 = _e6195;
                                                                if (_e6197 < _e6193) {
                                                                    phi_23920_ = _e6195;
                                                                    phi_23917_ = 0i;
                                                                    loop {
                                                                        let _e6200 = phi_23920_;
                                                                        let _e6202 = phi_23917_;
                                                                        local_133 = _e6200;
                                                                        if (_e6202 < _e6193) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e6206 = local_28[_e6202][0u];
                                                                            let _e6209 = local_28[_e6197][1u];
                                                                            let _e6215 = clamp((_e6066 * ((_e6154 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6206, _e6209))), _e6075.xy, _e6075.zw);
                                                                            let _e6218 = local_27[_e6202][0u];
                                                                            let _e6221 = local_27[_e6197][1u];
                                                                            let _e6227 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6215.x, _e6215.y, _e6018).xy, _e6018);
                                                                            phi_23920_ = (_e6200 + ((_e6218 * _e6221) * _e6227));
                                                                            phi_23917_ = (_e6202 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e8971 = local_133;
                                                                    phi_23914_ = _e8971;
                                                                    phi_23911_ = (_e6197 + 1i);
                                                                }
                                                            }
                                                            let _e6233 = local_98;
                                                            phi_23921_ = (_e6233 * select(0.0069444445f, 0.0625f, _e6157));
                                                            break;
                                                        }
                                                    }
                                                    let _e6236 = phi_23921_;
                                                    phi_23925_ = _e6236;
                                                    break;
                                                }
                                            }
                                            let _e6238 = phi_23925_;
                                            phi_23927_ = _e6238;
                                            break;
                                        }
                                    }
                                    let _e6240 = phi_23927_;
                                    local_132 = (_e5936 + ((_e5934 - _e5973) * _e6240));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e8947 = local_131;
                                    phi_23897_ = _e8947;
                                    let _e8950 = local_132;
                                    phi_23896_ = _e8950;
                                    phi_23895_ = (_e5938 + 1i);
                                }
                            }
                            let _e8981 = local_134;
                            phi_23950_ = _e8981;
                            break;
                        }
                    }
                    let _e6245 = phi_23950_;
                    phi_23951_ = _e6245;
                } else {
                    let _e6249 = global_22.member_1[1u];
                    let _e6252 = ((1200f / _e5361) / (0.6f + (6f * _e6249)));
                    let _e6254 = (-(_e6252) * _e6252);
                    phi_23951_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6254 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6254 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6254 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6254 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6254 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6254 * 0.13495277f))));
                }
                let _e6279 = phi_23951_;
                let _e6280 = dot(_e1402, _e1391);
                phi_24053_ = (_e5472 + ((_e6279 * _e2044) * (((smoothstep(0.1f, -0.3f, _e6280) * clamp((0.3f - _e6280), 0f, 1f)) * _e5349) * 2f)));
            }
            let _e6291 = phi_24053_;
            let _e6294 = global.member_13[3u];
            phi_24064_ = _e5557;
            phi_24052_ = _e6291;
            if (_e6294 > 0.5f) {
                let _e6297 = global.member_11;
                let _e6302 = global.member_11[3u];
                let _e6304 = global_3;
                let _e6305 = _e6304.xy;
                let _e6307 = global.member_12;
                let _e6312 = global.member_13;
                let _e6315 = clamp(floor((_e6305 * _e6307.xy)), vec2<f32>(0f, 0f), (_e6312.xy - vec2<f32>(1f, 1f)));
                let _e6320 = global.member_12[2u];
                let _e6324 = global.member_12[3u];
                let _e6329 = global.member_13[2u];
                let _e6334 = global.member_13[1u];
                let _e6340 = global.member_13[0u];
                let _e6344 = u32(((((clamp(floor(((log2(max((dot(_e6297.xyz, _e1395) + _e6302), 0.000001f)) * _e6320) + _e6324)), 0f, (_e6329 - 1f)) * _e6334) + _e6315.y) * _e6340) + _e6315.x));
                let _e6351 = global_20.member[(_e6344 >> bitcast<u32>(2i))][(_e6344 & 3u)];
                let _e6352 = (_e6351 & 65535u);
                phi_24095_ = _e5557;
                phi_24054_ = _e6291;
                phi_23983_ = _e6352;
                loop {
                    let _e6356 = phi_24095_;
                    let _e6358 = phi_24054_;
                    let _e6360 = phi_23983_;
                    local_146 = _e6356;
                    local_147 = _e6358;
                    if (_e6360 < (_e6352 + (_e6351 >> bitcast<u32>(16i)))) {
                        let _e6363 = (_e6360 / 3u);
                        let _e6370 = global_21.member[(_e6363 >> bitcast<u32>(2i))][(_e6363 & 3u)];
                        let _e6376 = ((_e6370 >> bitcast<u32>(((_e6360 - (_e6363 * 3u)) * 10u))) & 1023u);
                        let _e6379 = global_16.member[_e6376];
                        let _e6381 = (_e6379.xyz - _e1395);
                        let _e6382 = dot(_e6381, _e6381);
                        let _e6384 = (_e6382 * _e6379.w);
                        let _e6387 = clamp((1f - (_e6384 * _e6384)), 0f, 1f);
                        let _e6390 = (_e6381 * inverseSqrt(max(_e6382, 0.00000001f)));
                        let _e6393 = global_18.member[_e6376];
                        let _e6396 = global_19.member[_e6376];
                        let _e6404 = clamp(((dot(-(_e6390), _e6396.xyz) * _e6393.w) + _e6396.w), 0f, 1f);
                        let _e6411 = (_e6393.xyz * ((((_e6387 * _e6387) * _e6404) * _e6404) / max(_e6382, 0.0001f)));
                        if _e1405 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e6415 = global.member_21[2u];
                                    let _e6416 = u32(_e6415);
                                    if (_e6376 < _e6416) {
                                        let _e6420 = global.member_26[_e6376];
                                        let _e6423 = global.member_15[_e6376];
                                        let _e6432 = (_e6420.z * max((_e6423 * vec4<f32>(_e1395.x, _e1395.y, _e1395.z, 1f)).w, 0f));
                                        let _e6435 = global.member_25[0u];
                                        let _e6441 = global.member_25[1u];
                                        let _e6444 = ((_e1395 + (_e1402 * (_e6432 * _e6435))) + (_e6390 * (_e6432 * _e6441)));
                                        let _e6449 = (_e6423 * vec4<f32>(_e6444.x, _e6444.y, _e6444.z, 1f));
                                        if (_e6449.w <= 0f) {
                                            phi_24132_ = 1f;
                                            break;
                                        }
                                        let _e6454 = (_e6449.xyz / vec3(_e6449.w));
                                        let _e6456 = (_e6454.x < 0f);
                                        phi_17785_ = _e6456;
                                        if !(_e6456) {
                                            phi_17785_ = (_e6454.x > 1f);
                                        }
                                        let _e6460 = phi_17785_;
                                        phi_17792_ = _e6460;
                                        if !(_e6460) {
                                            phi_17792_ = (_e6454.y < 0f);
                                        }
                                        let _e6465 = phi_17792_;
                                        phi_17799_ = _e6465;
                                        if !(_e6465) {
                                            phi_17799_ = (_e6454.y > 1f);
                                        }
                                        let _e6470 = phi_17799_;
                                        phi_17806_ = _e6470;
                                        if !(_e6470) {
                                            phi_17806_ = (_e6454.z > 1f);
                                        }
                                        let _e6475 = phi_17806_;
                                        if _e6475 {
                                            phi_24132_ = 1f;
                                            break;
                                        }
                                        let _e6478 = _e6420.xy;
                                        let _e6480 = global.member_23;
                                        let _e6481 = _e6480.zw;
                                        let _e6484 = global.member_25[3u];
                                        let _e6486 = (_e6478 + (_e6454.xy * _e6481));
                                        let _e6488 = global.member_22;
                                        let _e6489 = _e6488.xy;
                                        let _e6490 = (_e6489 * 0.5f);
                                        let _e6491 = (_e6478 + _e6490);
                                        let _e6493 = ((_e6478 + _e6481) - _e6490);
                                        let _e6498 = vec4<f32>(_e6491.x, _e6491.y, _e6493.x, _e6493.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e6502 = global.member_25[2u];
                                                let _e6503 = i32(_e6502);
                                                if (_e6503 > 0i) {
                                                    let _e6510 = (fract((52.982918f * fract(dot(_e6305, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                    phi_24131_ = vec2<f32>(cos(_e6510), sin(_e6510));
                                                    phi_24129_ = 0f;
                                                    phi_24128_ = 0f;
                                                    phi_24127_ = 0i;
                                                    loop {
                                                        let _e6517 = phi_24131_;
                                                        let _e6519 = phi_24129_;
                                                        let _e6521 = phi_24128_;
                                                        let _e6523 = phi_24127_;
                                                        local_99 = _e6521;
                                                        local_100 = _e6519;
                                                        if (_e6523 < _e6503) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e6527 = ((f32(_e6523) + 0.5f) * (1f / f32(_e6503)));
                                                            let _e6531 = (1f - (0.5f * _e6527));
                                                            let _e6536 = clamp((_e6486 + ((_e6517 * sqrt(_e6527)) * (_e6489 * _e6484))), _e6498.xy, _e6498.zw);
                                                            let _e6541 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6536.x, _e6536.y, _e6454.z).xy, _e6454.z);
                                                            phi_24131_ = vec2<f32>(((_e6517.x * -0.7373688f) - (_e6517.y * 0.6754903f)), ((_e6517.x * 0.6754903f) + (_e6517.y * -0.7373688f)));
                                                            phi_24129_ = (_e6519 + _e6531);
                                                            phi_24128_ = (_e6521 + (_e6531 * _e6541));
                                                            phi_24127_ = (_e6523 + 1i);
                                                        }
                                                    }
                                                    let _e6556 = local_99;
                                                    let _e6558 = local_100;
                                                    phi_24130_ = (_e6556 / _e6558);
                                                    break;
                                                }
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e6563 = global.member_22[2u];
                                                        let _e6564 = i32(_e6563);
                                                        if (_e6564 <= 0i) {
                                                            let _e6568 = clamp(_e6486, _e6498.xy, _e6498.zw);
                                                            let _e6573 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6568.x, _e6568.y, _e6454.z).xy, _e6454.z);
                                                            phi_24126_ = _e6573;
                                                            break;
                                                        }
                                                        let _e6575 = ((_e6486 / _e6489) + vec2<f32>(0.5f, 0.5f));
                                                        let _e6576 = floor(_e6575);
                                                        let _e6577 = (_e6575 - _e6576);
                                                        let _e6579 = (_e6564 == 1i);
                                                        if _e6579 {
                                                            let _e6580 = (_e6577 * 2f);
                                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e6580);
                                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e6580);
                                                            let _e6586 = local_23[0i];
                                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e6577) / _e6586) - vec2<f32>(1f, 1f));
                                                            let _e6590 = local_23[1i];
                                                            local_24[1i] = ((_e6577 / _e6590) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e6594 = (_e6577 * 3f);
                                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e6594);
                                                            local_23[1i] = vec2<f32>(7f, 7f);
                                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e6594);
                                                            let _e6602 = local_23[0i];
                                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e6577 * 2f)) / _e6602) - vec2<f32>(2f, 2f));
                                                            let _e6607 = local_23[1i];
                                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e6577) / _e6607);
                                                            let _e6610 = local_23[2i];
                                                            local_24[2i] = ((_e6577 / _e6610) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e6615 = select(3i, 2i, _e6579);
                                                        phi_24119_ = 0f;
                                                        phi_24116_ = 0i;
                                                        loop {
                                                            let _e6617 = phi_24119_;
                                                            let _e6619 = phi_24116_;
                                                            local_101 = _e6617;
                                                            if (_e6619 < _e6615) {
                                                                phi_24125_ = _e6617;
                                                                phi_24122_ = 0i;
                                                                loop {
                                                                    let _e6622 = phi_24125_;
                                                                    let _e6624 = phi_24122_;
                                                                    local_137 = _e6622;
                                                                    if (_e6624 < _e6615) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e6628 = local_24[_e6624][0u];
                                                                        let _e6631 = local_24[_e6619][1u];
                                                                        let _e6637 = clamp((_e6489 * ((_e6576 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6628, _e6631))), _e6498.xy, _e6498.zw);
                                                                        let _e6640 = local_23[_e6624][0u];
                                                                        let _e6643 = local_23[_e6619][1u];
                                                                        let _e6649 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6637.x, _e6637.y, _e6454.z).xy, _e6454.z);
                                                                        phi_24125_ = (_e6622 + ((_e6640 * _e6643) * _e6649));
                                                                        phi_24122_ = (_e6624 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e9003 = local_137;
                                                                phi_24119_ = _e9003;
                                                                phi_24116_ = (_e6619 + 1i);
                                                            }
                                                        }
                                                        let _e6655 = local_101;
                                                        phi_24126_ = (_e6655 * select(0.0069444445f, 0.0625f, _e6579));
                                                        break;
                                                    }
                                                }
                                                let _e6658 = phi_24126_;
                                                phi_24130_ = _e6658;
                                                break;
                                            }
                                        }
                                        let _e6660 = phi_24130_;
                                        phi_24132_ = _e6660;
                                        break;
                                    }
                                    let _e6661 = (_e6376 - _e6416);
                                    let _e6664 = global.member_21[3u];
                                    if (_e6661 >= u32(_e6664)) {
                                        phi_24132_ = 1f;
                                        break;
                                    }
                                    let _e6669 = global.member_27[_e6661];
                                    let _e6672 = global.member_28[_e6661];
                                    let _e6674 = _e6669.xyz;
                                    let _e6677 = (_e6669.w * length((_e1395 - _e6674)));
                                    let _e6680 = global.member_25[0u];
                                    let _e6686 = global.member_25[1u];
                                    let _e6690 = (((_e1395 + (_e1402 * (_e6677 * _e6680))) + (_e6390 * (_e6677 * _e6686))) - _e6674);
                                    let _e6691 = abs(_e6690);
                                    let _e6694 = (_e6691.x >= _e6691.y);
                                    phi_17878_ = _e6694;
                                    if _e6694 {
                                        phi_17878_ = (_e6691.x >= _e6691.z);
                                    }
                                    let _e6698 = phi_17878_;
                                    if _e6698 {
                                        phi_24098_ = select(1i, 0i, (_e6690.x > 0f));
                                        phi_24096_ = _e6691.x;
                                    } else {
                                        let _e6703 = (_e6691.y >= _e6691.z);
                                        if _e6703 {
                                            phi_24099_ = select(3i, 2i, (_e6690.y > 0f));
                                        } else {
                                            phi_24099_ = select(5i, 4i, (_e6690.z > 0f));
                                        }
                                        let _e6711 = phi_24099_;
                                        phi_24098_ = _e6711;
                                        phi_24096_ = select(_e6691.z, _e6691.y, _e6703);
                                    }
                                    let _e6714 = phi_24098_;
                                    let _e6716 = phi_24096_;
                                    if (_e6716 <= 0f) {
                                        phi_24132_ = 1f;
                                        break;
                                    }
                                    local_25 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e6719 = local_25[_e6714];
                                    local_26 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e6722 = local_26[_e6714];
                                    let _e6727 = global.member_24[2u];
                                    let _e6730 = (vec2<f32>(dot(_e6690, _e6719), dot(_e6690, _e6722)) / vec2((_e6716 * _e6727)));
                                    let _e6734 = (_e6672.z + (_e6672.w / _e6716));
                                    if (_e6734 > 1f) {
                                        phi_24132_ = 1f;
                                        break;
                                    }
                                    let _e6749 = global.member_24;
                                    let _e6750 = _e6749.xy;
                                    let _e6752 = (_e6672.xy + (vec2<f32>(f32((_e6714 - (i32(floor((f32(_e6714) / f32(3i)))) * 3i))), f32((_e6714 / 3i))) * _e6750));
                                    let _e6762 = global.member_25[3u];
                                    let _e6764 = (_e6752 + (vec2<f32>((0.5f + (0.5f * _e6730.x)), (0.5f - (0.5f * _e6730.y))) * _e6750));
                                    let _e6766 = global.member_22;
                                    let _e6767 = _e6766.xy;
                                    let _e6768 = (_e6767 * 0.5f);
                                    let _e6769 = (_e6752 + _e6768);
                                    let _e6771 = ((_e6752 + _e6750) - _e6768);
                                    let _e6776 = vec4<f32>(_e6769.x, _e6769.y, _e6771.x, _e6771.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6780 = global.member_25[2u];
                                            let _e6781 = i32(_e6780);
                                            if (_e6781 > 0i) {
                                                let _e6788 = (fract((52.982918f * fract(dot(_e6305, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_24115_ = vec2<f32>(cos(_e6788), sin(_e6788));
                                                phi_24113_ = 0f;
                                                phi_24112_ = 0f;
                                                phi_24111_ = 0i;
                                                loop {
                                                    let _e6795 = phi_24115_;
                                                    let _e6797 = phi_24113_;
                                                    let _e6799 = phi_24112_;
                                                    let _e6801 = phi_24111_;
                                                    local_102 = _e6799;
                                                    local_103 = _e6797;
                                                    if (_e6801 < _e6781) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6805 = ((f32(_e6801) + 0.5f) * (1f / f32(_e6781)));
                                                        let _e6809 = (1f - (0.5f * _e6805));
                                                        let _e6814 = clamp((_e6764 + ((_e6795 * sqrt(_e6805)) * (_e6767 * _e6762))), _e6776.xy, _e6776.zw);
                                                        let _e6819 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6814.x, _e6814.y, _e6734).xy, _e6734);
                                                        phi_24115_ = vec2<f32>(((_e6795.x * -0.7373688f) - (_e6795.y * 0.6754903f)), ((_e6795.x * 0.6754903f) + (_e6795.y * -0.7373688f)));
                                                        phi_24113_ = (_e6797 + _e6809);
                                                        phi_24112_ = (_e6799 + (_e6809 * _e6819));
                                                        phi_24111_ = (_e6801 + 1i);
                                                    }
                                                }
                                                let _e6834 = local_102;
                                                let _e6836 = local_103;
                                                phi_24114_ = (_e6834 / _e6836);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6841 = global.member_22[2u];
                                                    let _e6842 = i32(_e6841);
                                                    if (_e6842 <= 0i) {
                                                        let _e6846 = clamp(_e6764, _e6776.xy, _e6776.zw);
                                                        let _e6851 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6846.x, _e6846.y, _e6734).xy, _e6734);
                                                        phi_24110_ = _e6851;
                                                        break;
                                                    }
                                                    let _e6853 = ((_e6764 / _e6767) + vec2<f32>(0.5f, 0.5f));
                                                    let _e6854 = floor(_e6853);
                                                    let _e6855 = (_e6853 - _e6854);
                                                    let _e6857 = (_e6842 == 1i);
                                                    if _e6857 {
                                                        let _e6858 = (_e6855 * 2f);
                                                        local_21[0i] = (vec2<f32>(3f, 3f) - _e6858);
                                                        local_21[1i] = (vec2<f32>(1f, 1f) + _e6858);
                                                        let _e6864 = local_21[0i];
                                                        local_22[0i] = (((vec2<f32>(2f, 2f) - _e6855) / _e6864) - vec2<f32>(1f, 1f));
                                                        let _e6868 = local_21[1i];
                                                        local_22[1i] = ((_e6855 / _e6868) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e6872 = (_e6855 * 3f);
                                                        local_21[0i] = (vec2<f32>(4f, 4f) - _e6872);
                                                        local_21[1i] = vec2<f32>(7f, 7f);
                                                        local_21[2i] = (vec2<f32>(1f, 1f) + _e6872);
                                                        let _e6880 = local_21[0i];
                                                        local_22[0i] = (((vec2<f32>(3f, 3f) - (_e6855 * 2f)) / _e6880) - vec2<f32>(2f, 2f));
                                                        let _e6885 = local_21[1i];
                                                        local_22[1i] = ((vec2<f32>(3f, 3f) + _e6855) / _e6885);
                                                        let _e6888 = local_21[2i];
                                                        local_22[2i] = ((_e6855 / _e6888) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e6893 = select(3i, 2i, _e6857);
                                                    phi_24103_ = 0f;
                                                    phi_24100_ = 0i;
                                                    loop {
                                                        let _e6895 = phi_24103_;
                                                        let _e6897 = phi_24100_;
                                                        local_104 = _e6895;
                                                        if (_e6897 < _e6893) {
                                                            phi_24109_ = _e6895;
                                                            phi_24106_ = 0i;
                                                            loop {
                                                                let _e6900 = phi_24109_;
                                                                let _e6902 = phi_24106_;
                                                                local_138 = _e6900;
                                                                if (_e6902 < _e6893) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e6906 = local_22[_e6902][0u];
                                                                    let _e6909 = local_22[_e6897][1u];
                                                                    let _e6915 = clamp((_e6767 * ((_e6854 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6906, _e6909))), _e6776.xy, _e6776.zw);
                                                                    let _e6918 = local_21[_e6902][0u];
                                                                    let _e6921 = local_21[_e6897][1u];
                                                                    let _e6927 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6915.x, _e6915.y, _e6734).xy, _e6734);
                                                                    phi_24109_ = (_e6900 + ((_e6918 * _e6921) * _e6927));
                                                                    phi_24106_ = (_e6902 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9022 = local_138;
                                                            phi_24103_ = _e9022;
                                                            phi_24100_ = (_e6897 + 1i);
                                                        }
                                                    }
                                                    let _e6933 = local_104;
                                                    phi_24110_ = (_e6933 * select(0.0069444445f, 0.0625f, _e6857));
                                                    break;
                                                }
                                            }
                                            let _e6936 = phi_24110_;
                                            phi_24114_ = _e6936;
                                            break;
                                        }
                                    }
                                    let _e6938 = phi_24114_;
                                    phi_24132_ = _e6938;
                                    break;
                                }
                            }
                            let _e6940 = phi_24132_;
                            phi_24133_ = _e6940;
                        } else {
                            phi_24133_ = 1f;
                        }
                        let _e6942 = phi_24133_;
                        let _e6944 = dot(_e5400, _e6390);
                        let _e6946 = vec3<f32>(dot(_e5393, _e6390), _e6944, dot(_e5407, _e6390));
                        if _e5344 {
                            let _e6947 = clamp(_e6946, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e6951 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e6947 * _e6947)), vec3<f32>(0f, 0f, 0f)));
                            phi_24135_ = vec3<f32>(0f, 0f, 0f);
                            phi_24134_ = 0i;
                            loop {
                                let _e6953 = phi_24135_;
                                let _e6955 = phi_24134_;
                                local_105 = _e6953;
                                if (_e6955 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6960 = local_3[_e6955];
                                    let _e6963 = local_2[_e6955];
                                    let _e6967 = local_3[_e6955];
                                    let _e6969 = local_2[_e6955];
                                    let _e6977 = local_1[_e6955];
                                    let _e6980 = local[_e6955];
                                    let _e6984 = local_1[_e6955];
                                    let _e6986 = local[_e6955];
                                    phi_24135_ = (_e6953 + ((((max(_e6947, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e6947 * _e6960) - (_e6951 * _e6963)), vec3<f32>(0f, 0f, 0f)) + max(((_e6947 * _e6967) + (_e6951 * _e6969)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e6947 * _e6977) - (_e6951 * _e6980)), vec3<f32>(0f, 0f, 0f)) + max(((_e6947 * _e6984) + (_e6951 * _e6986)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e6955 == 0i))));
                                    phi_24134_ = (_e6955 + 1i);
                                }
                            }
                            let _e7000 = local_105;
                            phi_24136_ = mix(max(_e6946, vec3<f32>(0f, 0f, 0f)), _e7000, _e5332);
                        } else {
                            phi_24136_ = vec3(max(_e6944, 0f));
                        }
                        let _e7005 = phi_24136_;
                        let _e7008 = (_e6358 + ((_e7005 * _e6411) * _e6942));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7011 = normalize((_e6390 + _e1397));
                                let _e7013 = clamp(dot(_e5321, _e6390), 0f, 1f);
                                if (_e7013 <= 0f) {
                                    phi_24184_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e7016 = clamp(dot(_e5321, _e7011), 0f, 1f);
                                let _e7026 = global_22.member_2[0u];
                                let _e7028 = clamp((_e2952 * _e7026), 0.045f, 1f);
                                let _e7029 = (_e7028 * _e7028);
                                let _e7030 = (_e7029 * _e7029);
                                let _e7031 = (_e7016 * _e7016);
                                let _e7034 = ((_e7031 * (_e7030 - 1f)) + 1f);
                                let _e7038 = (_e5323 * _e5323);
                                let _e7039 = (1f - _e7030);
                                let _e7044 = (_e7013 * _e7013);
                                let _e7052 = ((_e7030 / ((3.1415927f * _e7034) * _e7034)) * (0.5f / max(((_e7013 * sqrt(((_e7038 * _e7039) + _e7030))) + (_e5323 * sqrt(((_e7044 * _e7039) + _e7030)))), 0.00001f)));
                                let _e7055 = global_22.member_2[3u];
                                phi_24183_ = _e7052;
                                if (_e7055 > 0.5f) {
                                    let _e7059 = global_22.member_2[1u];
                                    let _e7061 = clamp((_e2952 * _e7059), 0.045f, 1f);
                                    let _e7062 = (_e7061 * _e7061);
                                    let _e7063 = (_e7062 * _e7062);
                                    let _e7066 = ((_e7031 * (_e7063 - 1f)) + 1f);
                                    let _e7070 = (1f - _e7063);
                                    let _e7085 = global_22.member_2[2u];
                                    phi_24183_ = mix(_e7052, ((_e7063 / ((3.1415927f * _e7066) * _e7066)) * (0.5f / max(((_e7013 * sqrt(((_e7038 * _e7070) + _e7063))) + (_e5323 * sqrt(((_e7044 * _e7070) + _e7063)))), 0.00001f))), _e7085);
                                }
                                let _e7088 = phi_24183_;
                                phi_24184_ = ((_e5327 + ((vec3<f32>(1f, 1f, 1f) - _e5327) * pow((1f - clamp(dot(_e1397, _e7011), 0f, 1f)), 5f))) * ((_e7088 * 3.1415927f) * _e7013));
                                break;
                            }
                        }
                        let _e7093 = phi_24184_;
                        local_135 = (_e6356 + ((_e7093 * _e6411) * _e6942));
                        phi_14749_ = _e5350;
                        if _e5350 {
                            phi_14749_ = (dot(_e1402, _e6390) < 0.1f);
                        }
                        let _e7100 = phi_14749_;
                        phi_25153_ = _e7008;
                        if _e7100 {
                            if _e1405 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7104 = global.member_21[2u];
                                        let _e7107 = global.member_21[3u];
                                        if (_e6376 >= u32((_e7104 + _e7107))) {
                                            let _e7114 = global_22.member_1[1u];
                                            let _e7117 = ((1200f / _e5361) / (0.6f + (6f * _e7114)));
                                            let _e7119 = (-(_e7117) * _e7117);
                                            phi_24327_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e7119 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e7119 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e7119 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e7119 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e7119 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e7119 * 0.13495277f))));
                                            break;
                                        }
                                        let _e7144 = (_e1395 - (_e1402 * 0.004f));
                                        let _e7146 = (_e7144 + (_e6390 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7148 = u32(_e7104);
                                                let _e7149 = (_e6376 < _e7148);
                                                local_112 = _e7149;
                                                local_116 = _e7148;
                                                if _e7149 {
                                                    let _e7152 = global.member_26[_e6376];
                                                    let _e7155 = global.member_15[_e6376];
                                                    let _e7164 = (_e7152.z * max((_e7155 * vec4<f32>(_e7146.x, _e7146.y, _e7146.z, 1f)).w, 0f));
                                                    let _e7167 = global.member_25[0u];
                                                    let _e7173 = global.member_25[1u];
                                                    let _e7176 = ((_e7146 + (_e1402 * (_e7164 * _e7167))) + (_e6390 * (_e7164 * _e7173)));
                                                    let _e7181 = (_e7155 * vec4<f32>(_e7176.x, _e7176.y, _e7176.z, 1f));
                                                    if (_e7181.w <= 0f) {
                                                        phi_24246_ = 1f;
                                                        break;
                                                    }
                                                    let _e7186 = (_e7181.xyz / vec3(_e7181.w));
                                                    let _e7188 = (_e7186.x < 0f);
                                                    phi_19238_ = _e7188;
                                                    if !(_e7188) {
                                                        phi_19238_ = (_e7186.x > 1f);
                                                    }
                                                    let _e7192 = phi_19238_;
                                                    phi_19245_ = _e7192;
                                                    if !(_e7192) {
                                                        phi_19245_ = (_e7186.y < 0f);
                                                    }
                                                    let _e7197 = phi_19245_;
                                                    phi_19252_ = _e7197;
                                                    if !(_e7197) {
                                                        phi_19252_ = (_e7186.y > 1f);
                                                    }
                                                    let _e7202 = phi_19252_;
                                                    phi_19259_ = _e7202;
                                                    if !(_e7202) {
                                                        phi_19259_ = (_e7186.z > 1f);
                                                    }
                                                    let _e7207 = phi_19259_;
                                                    if _e7207 {
                                                        phi_24246_ = 1f;
                                                        break;
                                                    }
                                                    let _e7210 = _e7152.xy;
                                                    let _e7212 = global.member_23;
                                                    let _e7213 = _e7212.zw;
                                                    let _e7216 = global.member_25[3u];
                                                    let _e7218 = (_e7210 + (_e7186.xy * _e7213));
                                                    let _e7220 = global.member_22;
                                                    let _e7221 = _e7220.xy;
                                                    let _e7222 = (_e7221 * 0.5f);
                                                    let _e7223 = (_e7210 + _e7222);
                                                    let _e7225 = ((_e7210 + _e7213) - _e7222);
                                                    let _e7230 = vec4<f32>(_e7223.x, _e7223.y, _e7225.x, _e7225.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e7234 = global.member_25[2u];
                                                            let _e7235 = i32(_e7234);
                                                            if (_e7235 > 0i) {
                                                                let _e7242 = (fract((52.982918f * fract(dot(_e6305, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                phi_24245_ = vec2<f32>(cos(_e7242), sin(_e7242));
                                                                phi_24243_ = 0f;
                                                                phi_24242_ = 0f;
                                                                phi_24241_ = 0i;
                                                                loop {
                                                                    let _e7249 = phi_24245_;
                                                                    let _e7251 = phi_24243_;
                                                                    let _e7253 = phi_24242_;
                                                                    let _e7255 = phi_24241_;
                                                                    local_106 = _e7253;
                                                                    local_107 = _e7251;
                                                                    if (_e7255 < _e7235) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e7259 = ((f32(_e7255) + 0.5f) * (1f / f32(_e7235)));
                                                                        let _e7263 = (1f - (0.5f * _e7259));
                                                                        let _e7268 = clamp((_e7218 + ((_e7249 * sqrt(_e7259)) * (_e7221 * _e7216))), _e7230.xy, _e7230.zw);
                                                                        let _e7273 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7268.x, _e7268.y, _e7186.z).xy, _e7186.z);
                                                                        phi_24245_ = vec2<f32>(((_e7249.x * -0.7373688f) - (_e7249.y * 0.6754903f)), ((_e7249.x * 0.6754903f) + (_e7249.y * -0.7373688f)));
                                                                        phi_24243_ = (_e7251 + _e7263);
                                                                        phi_24242_ = (_e7253 + (_e7263 * _e7273));
                                                                        phi_24241_ = (_e7255 + 1i);
                                                                    }
                                                                }
                                                                let _e7288 = local_106;
                                                                let _e7290 = local_107;
                                                                phi_24244_ = (_e7288 / _e7290);
                                                                break;
                                                            }
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e7295 = global.member_22[2u];
                                                                    let _e7296 = i32(_e7295);
                                                                    if (_e7296 <= 0i) {
                                                                        let _e7300 = clamp(_e7218, _e7230.xy, _e7230.zw);
                                                                        let _e7305 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7300.x, _e7300.y, _e7186.z).xy, _e7186.z);
                                                                        phi_24240_ = _e7305;
                                                                        break;
                                                                    }
                                                                    let _e7307 = ((_e7218 / _e7221) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e7308 = floor(_e7307);
                                                                    let _e7309 = (_e7307 - _e7308);
                                                                    let _e7311 = (_e7296 == 1i);
                                                                    if _e7311 {
                                                                        let _e7312 = (_e7309 * 2f);
                                                                        local_15[0i] = (vec2<f32>(3f, 3f) - _e7312);
                                                                        local_15[1i] = (vec2<f32>(1f, 1f) + _e7312);
                                                                        let _e7318 = local_15[0i];
                                                                        local_16[0i] = (((vec2<f32>(2f, 2f) - _e7309) / _e7318) - vec2<f32>(1f, 1f));
                                                                        let _e7322 = local_15[1i];
                                                                        local_16[1i] = ((_e7309 / _e7322) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e7326 = (_e7309 * 3f);
                                                                        local_15[0i] = (vec2<f32>(4f, 4f) - _e7326);
                                                                        local_15[1i] = vec2<f32>(7f, 7f);
                                                                        local_15[2i] = (vec2<f32>(1f, 1f) + _e7326);
                                                                        let _e7334 = local_15[0i];
                                                                        local_16[0i] = (((vec2<f32>(3f, 3f) - (_e7309 * 2f)) / _e7334) - vec2<f32>(2f, 2f));
                                                                        let _e7339 = local_15[1i];
                                                                        local_16[1i] = ((vec2<f32>(3f, 3f) + _e7309) / _e7339);
                                                                        let _e7342 = local_15[2i];
                                                                        local_16[2i] = ((_e7309 / _e7342) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e7347 = select(3i, 2i, _e7311);
                                                                    phi_24233_ = 0f;
                                                                    phi_24230_ = 0i;
                                                                    loop {
                                                                        let _e7349 = phi_24233_;
                                                                        let _e7351 = phi_24230_;
                                                                        local_108 = _e7349;
                                                                        if (_e7351 < _e7347) {
                                                                            phi_24239_ = _e7349;
                                                                            phi_24236_ = 0i;
                                                                            loop {
                                                                                let _e7354 = phi_24239_;
                                                                                let _e7356 = phi_24236_;
                                                                                local_139 = _e7354;
                                                                                if (_e7356 < _e7347) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e7360 = local_16[_e7356][0u];
                                                                                    let _e7363 = local_16[_e7351][1u];
                                                                                    let _e7369 = clamp((_e7221 * ((_e7308 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7360, _e7363))), _e7230.xy, _e7230.zw);
                                                                                    let _e7372 = local_15[_e7356][0u];
                                                                                    let _e7375 = local_15[_e7351][1u];
                                                                                    let _e7381 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7369.x, _e7369.y, _e7186.z).xy, _e7186.z);
                                                                                    phi_24239_ = (_e7354 + ((_e7372 * _e7375) * _e7381));
                                                                                    phi_24236_ = (_e7356 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e9050 = local_139;
                                                                            phi_24233_ = _e9050;
                                                                            phi_24230_ = (_e7351 + 1i);
                                                                        }
                                                                    }
                                                                    let _e7387 = local_108;
                                                                    phi_24240_ = (_e7387 * select(0.0069444445f, 0.0625f, _e7311));
                                                                    break;
                                                                }
                                                            }
                                                            let _e7390 = phi_24240_;
                                                            phi_24244_ = _e7390;
                                                            break;
                                                        }
                                                    }
                                                    let _e7392 = phi_24244_;
                                                    phi_24246_ = _e7392;
                                                    break;
                                                }
                                                let _e7393 = (_e6376 - _e7148);
                                                if (_e7393 >= u32(_e7107)) {
                                                    phi_24246_ = 1f;
                                                    break;
                                                }
                                                let _e7398 = global.member_27[_e7393];
                                                let _e7401 = global.member_28[_e7393];
                                                let _e7403 = _e7398.xyz;
                                                let _e7406 = (_e7398.w * length((_e7146 - _e7403)));
                                                let _e7409 = global.member_25[0u];
                                                let _e7415 = global.member_25[1u];
                                                let _e7419 = (((_e7146 + (_e1402 * (_e7406 * _e7409))) + (_e6390 * (_e7406 * _e7415))) - _e7403);
                                                let _e7420 = abs(_e7419);
                                                let _e7423 = (_e7420.x >= _e7420.y);
                                                phi_19331_ = _e7423;
                                                if _e7423 {
                                                    phi_19331_ = (_e7420.x >= _e7420.z);
                                                }
                                                let _e7427 = phi_19331_;
                                                if _e7427 {
                                                    phi_24212_ = select(1i, 0i, (_e7419.x > 0f));
                                                    phi_24210_ = _e7420.x;
                                                } else {
                                                    let _e7432 = (_e7420.y >= _e7420.z);
                                                    if _e7432 {
                                                        phi_24213_ = select(3i, 2i, (_e7419.y > 0f));
                                                    } else {
                                                        phi_24213_ = select(5i, 4i, (_e7419.z > 0f));
                                                    }
                                                    let _e7440 = phi_24213_;
                                                    phi_24212_ = _e7440;
                                                    phi_24210_ = select(_e7420.z, _e7420.y, _e7432);
                                                }
                                                let _e7443 = phi_24212_;
                                                let _e7445 = phi_24210_;
                                                if (_e7445 <= 0f) {
                                                    phi_24246_ = 1f;
                                                    break;
                                                }
                                                local_17 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e7448 = local_17[_e7443];
                                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e7451 = local_18[_e7443];
                                                let _e7456 = global.member_24[2u];
                                                let _e7459 = (vec2<f32>(dot(_e7419, _e7448), dot(_e7419, _e7451)) / vec2((_e7445 * _e7456)));
                                                let _e7463 = (_e7401.z + (_e7401.w / _e7445));
                                                if (_e7463 > 1f) {
                                                    phi_24246_ = 1f;
                                                    break;
                                                }
                                                let _e7478 = global.member_24;
                                                let _e7479 = _e7478.xy;
                                                let _e7481 = (_e7401.xy + (vec2<f32>(f32((_e7443 - (i32(floor((f32(_e7443) / f32(3i)))) * 3i))), f32((_e7443 / 3i))) * _e7479));
                                                let _e7491 = global.member_25[3u];
                                                let _e7493 = (_e7481 + (vec2<f32>((0.5f + (0.5f * _e7459.x)), (0.5f - (0.5f * _e7459.y))) * _e7479));
                                                let _e7495 = global.member_22;
                                                let _e7496 = _e7495.xy;
                                                let _e7497 = (_e7496 * 0.5f);
                                                let _e7498 = (_e7481 + _e7497);
                                                let _e7500 = ((_e7481 + _e7479) - _e7497);
                                                let _e7505 = vec4<f32>(_e7498.x, _e7498.y, _e7500.x, _e7500.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e7509 = global.member_25[2u];
                                                        let _e7510 = i32(_e7509);
                                                        if (_e7510 > 0i) {
                                                            let _e7517 = (fract((52.982918f * fract(dot(_e6305, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                            phi_24229_ = vec2<f32>(cos(_e7517), sin(_e7517));
                                                            phi_24227_ = 0f;
                                                            phi_24226_ = 0f;
                                                            phi_24225_ = 0i;
                                                            loop {
                                                                let _e7524 = phi_24229_;
                                                                let _e7526 = phi_24227_;
                                                                let _e7528 = phi_24226_;
                                                                let _e7530 = phi_24225_;
                                                                local_109 = _e7528;
                                                                local_110 = _e7526;
                                                                if (_e7530 < _e7510) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7534 = ((f32(_e7530) + 0.5f) * (1f / f32(_e7510)));
                                                                    let _e7538 = (1f - (0.5f * _e7534));
                                                                    let _e7543 = clamp((_e7493 + ((_e7524 * sqrt(_e7534)) * (_e7496 * _e7491))), _e7505.xy, _e7505.zw);
                                                                    let _e7548 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7543.x, _e7543.y, _e7463).xy, _e7463);
                                                                    phi_24229_ = vec2<f32>(((_e7524.x * -0.7373688f) - (_e7524.y * 0.6754903f)), ((_e7524.x * 0.6754903f) + (_e7524.y * -0.7373688f)));
                                                                    phi_24227_ = (_e7526 + _e7538);
                                                                    phi_24226_ = (_e7528 + (_e7538 * _e7548));
                                                                    phi_24225_ = (_e7530 + 1i);
                                                                }
                                                            }
                                                            let _e7563 = local_109;
                                                            let _e7565 = local_110;
                                                            phi_24228_ = (_e7563 / _e7565);
                                                            break;
                                                        }
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e7570 = global.member_22[2u];
                                                                let _e7571 = i32(_e7570);
                                                                if (_e7571 <= 0i) {
                                                                    let _e7575 = clamp(_e7493, _e7505.xy, _e7505.zw);
                                                                    let _e7580 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7575.x, _e7575.y, _e7463).xy, _e7463);
                                                                    phi_24224_ = _e7580;
                                                                    break;
                                                                }
                                                                let _e7582 = ((_e7493 / _e7496) + vec2<f32>(0.5f, 0.5f));
                                                                let _e7583 = floor(_e7582);
                                                                let _e7584 = (_e7582 - _e7583);
                                                                let _e7586 = (_e7571 == 1i);
                                                                if _e7586 {
                                                                    let _e7587 = (_e7584 * 2f);
                                                                    local_13[0i] = (vec2<f32>(3f, 3f) - _e7587);
                                                                    local_13[1i] = (vec2<f32>(1f, 1f) + _e7587);
                                                                    let _e7593 = local_13[0i];
                                                                    local_14[0i] = (((vec2<f32>(2f, 2f) - _e7584) / _e7593) - vec2<f32>(1f, 1f));
                                                                    let _e7597 = local_13[1i];
                                                                    local_14[1i] = ((_e7584 / _e7597) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e7601 = (_e7584 * 3f);
                                                                    local_13[0i] = (vec2<f32>(4f, 4f) - _e7601);
                                                                    local_13[1i] = vec2<f32>(7f, 7f);
                                                                    local_13[2i] = (vec2<f32>(1f, 1f) + _e7601);
                                                                    let _e7609 = local_13[0i];
                                                                    local_14[0i] = (((vec2<f32>(3f, 3f) - (_e7584 * 2f)) / _e7609) - vec2<f32>(2f, 2f));
                                                                    let _e7614 = local_13[1i];
                                                                    local_14[1i] = ((vec2<f32>(3f, 3f) + _e7584) / _e7614);
                                                                    let _e7617 = local_13[2i];
                                                                    local_14[2i] = ((_e7584 / _e7617) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e7622 = select(3i, 2i, _e7586);
                                                                phi_24217_ = 0f;
                                                                phi_24214_ = 0i;
                                                                loop {
                                                                    let _e7624 = phi_24217_;
                                                                    let _e7626 = phi_24214_;
                                                                    local_111 = _e7624;
                                                                    if (_e7626 < _e7622) {
                                                                        phi_24223_ = _e7624;
                                                                        phi_24220_ = 0i;
                                                                        loop {
                                                                            let _e7629 = phi_24223_;
                                                                            let _e7631 = phi_24220_;
                                                                            local_140 = _e7629;
                                                                            if (_e7631 < _e7622) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e7635 = local_14[_e7631][0u];
                                                                                let _e7638 = local_14[_e7626][1u];
                                                                                let _e7644 = clamp((_e7496 * ((_e7583 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7635, _e7638))), _e7505.xy, _e7505.zw);
                                                                                let _e7647 = local_13[_e7631][0u];
                                                                                let _e7650 = local_13[_e7626][1u];
                                                                                let _e7656 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7644.x, _e7644.y, _e7463).xy, _e7463);
                                                                                phi_24223_ = (_e7629 + ((_e7647 * _e7650) * _e7656));
                                                                                phi_24220_ = (_e7631 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e9069 = local_140;
                                                                        phi_24217_ = _e9069;
                                                                        phi_24214_ = (_e7626 + 1i);
                                                                    }
                                                                }
                                                                let _e7662 = local_111;
                                                                phi_24224_ = (_e7662 * select(0.0069444445f, 0.0625f, _e7586));
                                                                break;
                                                            }
                                                        }
                                                        let _e7665 = phi_24224_;
                                                        phi_24228_ = _e7665;
                                                        break;
                                                    }
                                                }
                                                let _e7667 = phi_24228_;
                                                phi_24246_ = _e7667;
                                                break;
                                            }
                                        }
                                        let _e7669 = phi_24246_;
                                        if (_e7669 <= 0f) {
                                            phi_24327_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_24249_ = vec3<f32>(1f, 1f, 1f);
                                        phi_24248_ = vec3<f32>(0f, 0f, 0f);
                                        phi_24247_ = 0i;
                                        loop {
                                            let _e7672 = phi_24249_;
                                            let _e7674 = phi_24248_;
                                            let _e7676 = phi_24247_;
                                            local_145 = _e7674;
                                            if (_e7676 < 4i) {
                                                local_19 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e7679 = local_19[_e7676];
                                                let _e7683 = global_22.member_1[1u];
                                                let _e7686 = ((_e7679 * 1000f) / (0.6f + (6f * _e7683)));
                                                let _e7688 = (-(_e7686) * _e7686);
                                                let _e7711 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e7688 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e7688 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e7688 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e7688 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e7688 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e7688 * 0.13495277f))));
                                                local_20 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e7714 = local_20[_e7676];
                                                let _e7716 = (_e7144 + (_e6390 * _e7714));
                                                local_141 = _e7711;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e7719 = local_112;
                                                        if _e7719 {
                                                            let _e7722 = global.member_26[_e6376];
                                                            let _e7725 = global.member_15[_e6376];
                                                            let _e7734 = (_e7722.z * max((_e7725 * vec4<f32>(_e7716.x, _e7716.y, _e7716.z, 1f)).w, 0f));
                                                            let _e7737 = global.member_25[0u];
                                                            let _e7743 = global.member_25[1u];
                                                            let _e7746 = ((_e7716 + (_e1402 * (_e7734 * _e7737))) + (_e6390 * (_e7734 * _e7743)));
                                                            let _e7751 = (_e7725 * vec4<f32>(_e7746.x, _e7746.y, _e7746.z, 1f));
                                                            if (_e7751.w <= 0f) {
                                                                phi_24286_ = 1f;
                                                                break;
                                                            }
                                                            let _e7756 = (_e7751.xyz / vec3(_e7751.w));
                                                            let _e7758 = (_e7756.x < 0f);
                                                            phi_20287_ = _e7758;
                                                            if !(_e7758) {
                                                                phi_20287_ = (_e7756.x > 1f);
                                                            }
                                                            let _e7762 = phi_20287_;
                                                            phi_20294_ = _e7762;
                                                            if !(_e7762) {
                                                                phi_20294_ = (_e7756.y < 0f);
                                                            }
                                                            let _e7767 = phi_20294_;
                                                            phi_20301_ = _e7767;
                                                            if !(_e7767) {
                                                                phi_20301_ = (_e7756.y > 1f);
                                                            }
                                                            let _e7772 = phi_20301_;
                                                            phi_20308_ = _e7772;
                                                            if !(_e7772) {
                                                                phi_20308_ = (_e7756.z > 1f);
                                                            }
                                                            let _e7777 = phi_20308_;
                                                            if _e7777 {
                                                                phi_24286_ = 1f;
                                                                break;
                                                            }
                                                            let _e7780 = _e7722.xy;
                                                            let _e7782 = global.member_23;
                                                            let _e7783 = _e7782.zw;
                                                            let _e7786 = global.member_25[3u];
                                                            let _e7788 = (_e7780 + (_e7756.xy * _e7783));
                                                            let _e7790 = global.member_22;
                                                            let _e7791 = _e7790.xy;
                                                            let _e7792 = (_e7791 * 0.5f);
                                                            let _e7793 = (_e7780 + _e7792);
                                                            let _e7795 = ((_e7780 + _e7783) - _e7792);
                                                            let _e7800 = vec4<f32>(_e7793.x, _e7793.y, _e7795.x, _e7795.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e7804 = global.member_25[2u];
                                                                    let _e7805 = i32(_e7804);
                                                                    if (_e7805 > 0i) {
                                                                        let _e7812 = (fract((52.982918f * fract(dot(_e6305, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                        phi_24285_ = vec2<f32>(cos(_e7812), sin(_e7812));
                                                                        phi_24283_ = 0f;
                                                                        phi_24282_ = 0f;
                                                                        phi_24281_ = 0i;
                                                                        loop {
                                                                            let _e7819 = phi_24285_;
                                                                            let _e7821 = phi_24283_;
                                                                            let _e7823 = phi_24282_;
                                                                            let _e7825 = phi_24281_;
                                                                            local_113 = _e7823;
                                                                            local_114 = _e7821;
                                                                            if (_e7825 < _e7805) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e7829 = ((f32(_e7825) + 0.5f) * (1f / f32(_e7805)));
                                                                                let _e7833 = (1f - (0.5f * _e7829));
                                                                                let _e7838 = clamp((_e7788 + ((_e7819 * sqrt(_e7829)) * (_e7791 * _e7786))), _e7800.xy, _e7800.zw);
                                                                                let _e7843 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7838.x, _e7838.y, _e7756.z).xy, _e7756.z);
                                                                                phi_24285_ = vec2<f32>(((_e7819.x * -0.7373688f) - (_e7819.y * 0.6754903f)), ((_e7819.x * 0.6754903f) + (_e7819.y * -0.7373688f)));
                                                                                phi_24283_ = (_e7821 + _e7833);
                                                                                phi_24282_ = (_e7823 + (_e7833 * _e7843));
                                                                                phi_24281_ = (_e7825 + 1i);
                                                                            }
                                                                        }
                                                                        let _e7858 = local_113;
                                                                        let _e7860 = local_114;
                                                                        phi_24284_ = (_e7858 / _e7860);
                                                                        break;
                                                                    }
                                                                    switch bitcast<i32>(0u) {
                                                                        default: {
                                                                            let _e7865 = global.member_22[2u];
                                                                            let _e7866 = i32(_e7865);
                                                                            if (_e7866 <= 0i) {
                                                                                let _e7870 = clamp(_e7788, _e7800.xy, _e7800.zw);
                                                                                let _e7875 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7870.x, _e7870.y, _e7756.z).xy, _e7756.z);
                                                                                phi_24280_ = _e7875;
                                                                                break;
                                                                            }
                                                                            let _e7877 = ((_e7788 / _e7791) + vec2<f32>(0.5f, 0.5f));
                                                                            let _e7878 = floor(_e7877);
                                                                            let _e7879 = (_e7877 - _e7878);
                                                                            let _e7881 = (_e7866 == 1i);
                                                                            if _e7881 {
                                                                                let _e7882 = (_e7879 * 2f);
                                                                                local_9[0i] = (vec2<f32>(3f, 3f) - _e7882);
                                                                                local_9[1i] = (vec2<f32>(1f, 1f) + _e7882);
                                                                                let _e7888 = local_9[0i];
                                                                                local_10[0i] = (((vec2<f32>(2f, 2f) - _e7879) / _e7888) - vec2<f32>(1f, 1f));
                                                                                let _e7892 = local_9[1i];
                                                                                local_10[1i] = ((_e7879 / _e7892) + vec2<f32>(1f, 1f));
                                                                            } else {
                                                                                let _e7896 = (_e7879 * 3f);
                                                                                local_9[0i] = (vec2<f32>(4f, 4f) - _e7896);
                                                                                local_9[1i] = vec2<f32>(7f, 7f);
                                                                                local_9[2i] = (vec2<f32>(1f, 1f) + _e7896);
                                                                                let _e7904 = local_9[0i];
                                                                                local_10[0i] = (((vec2<f32>(3f, 3f) - (_e7879 * 2f)) / _e7904) - vec2<f32>(2f, 2f));
                                                                                let _e7909 = local_9[1i];
                                                                                local_10[1i] = ((vec2<f32>(3f, 3f) + _e7879) / _e7909);
                                                                                let _e7912 = local_9[2i];
                                                                                local_10[2i] = ((_e7879 / _e7912) + vec2<f32>(2f, 2f));
                                                                            }
                                                                            let _e7917 = select(3i, 2i, _e7881);
                                                                            phi_24273_ = 0f;
                                                                            phi_24270_ = 0i;
                                                                            loop {
                                                                                let _e7919 = phi_24273_;
                                                                                let _e7921 = phi_24270_;
                                                                                local_115 = _e7919;
                                                                                if (_e7921 < _e7917) {
                                                                                    phi_24279_ = _e7919;
                                                                                    phi_24276_ = 0i;
                                                                                    loop {
                                                                                        let _e7924 = phi_24279_;
                                                                                        let _e7926 = phi_24276_;
                                                                                        local_143 = _e7924;
                                                                                        if (_e7926 < _e7917) {
                                                                                            continue;
                                                                                        } else {
                                                                                            break;
                                                                                        }
                                                                                        continuing {
                                                                                            let _e7930 = local_10[_e7926][0u];
                                                                                            let _e7933 = local_10[_e7921][1u];
                                                                                            let _e7939 = clamp((_e7791 * ((_e7878 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7930, _e7933))), _e7800.xy, _e7800.zw);
                                                                                            let _e7942 = local_9[_e7926][0u];
                                                                                            let _e7945 = local_9[_e7921][1u];
                                                                                            let _e7951 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7939.x, _e7939.y, _e7756.z).xy, _e7756.z);
                                                                                            phi_24279_ = (_e7924 + ((_e7942 * _e7945) * _e7951));
                                                                                            phi_24276_ = (_e7926 + 1i);
                                                                                        }
                                                                                    }
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e9097 = local_143;
                                                                                    phi_24273_ = _e9097;
                                                                                    phi_24270_ = (_e7921 + 1i);
                                                                                }
                                                                            }
                                                                            let _e7957 = local_115;
                                                                            phi_24280_ = (_e7957 * select(0.0069444445f, 0.0625f, _e7881));
                                                                            break;
                                                                        }
                                                                    }
                                                                    let _e7960 = phi_24280_;
                                                                    phi_24284_ = _e7960;
                                                                    break;
                                                                }
                                                            }
                                                            let _e7962 = phi_24284_;
                                                            phi_24286_ = _e7962;
                                                            break;
                                                        }
                                                        let _e7964 = local_116;
                                                        let _e7965 = (_e6376 - _e7964);
                                                        if (_e7965 >= u32(_e7107)) {
                                                            phi_24286_ = 1f;
                                                            break;
                                                        }
                                                        let _e7970 = global.member_27[_e7965];
                                                        let _e7973 = global.member_28[_e7965];
                                                        let _e7975 = _e7970.xyz;
                                                        let _e7978 = (_e7970.w * length((_e7716 - _e7975)));
                                                        let _e7981 = global.member_25[0u];
                                                        let _e7987 = global.member_25[1u];
                                                        let _e7991 = (((_e7716 + (_e1402 * (_e7978 * _e7981))) + (_e6390 * (_e7978 * _e7987))) - _e7975);
                                                        let _e7992 = abs(_e7991);
                                                        let _e7995 = (_e7992.x >= _e7992.y);
                                                        phi_20380_ = _e7995;
                                                        if _e7995 {
                                                            phi_20380_ = (_e7992.x >= _e7992.z);
                                                        }
                                                        let _e7999 = phi_20380_;
                                                        if _e7999 {
                                                            phi_24252_ = select(1i, 0i, (_e7991.x > 0f));
                                                            phi_24250_ = _e7992.x;
                                                        } else {
                                                            let _e8004 = (_e7992.y >= _e7992.z);
                                                            if _e8004 {
                                                                phi_24253_ = select(3i, 2i, (_e7991.y > 0f));
                                                            } else {
                                                                phi_24253_ = select(5i, 4i, (_e7991.z > 0f));
                                                            }
                                                            let _e8012 = phi_24253_;
                                                            phi_24252_ = _e8012;
                                                            phi_24250_ = select(_e7992.z, _e7992.y, _e8004);
                                                        }
                                                        let _e8015 = phi_24252_;
                                                        let _e8017 = phi_24250_;
                                                        if (_e8017 <= 0f) {
                                                            phi_24286_ = 1f;
                                                            break;
                                                        }
                                                        local_11 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e8020 = local_11[_e8015];
                                                        local_12 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e8023 = local_12[_e8015];
                                                        let _e8028 = global.member_24[2u];
                                                        let _e8031 = (vec2<f32>(dot(_e7991, _e8020), dot(_e7991, _e8023)) / vec2((_e8017 * _e8028)));
                                                        let _e8035 = (_e7973.z + (_e7973.w / _e8017));
                                                        if (_e8035 > 1f) {
                                                            phi_24286_ = 1f;
                                                            break;
                                                        }
                                                        let _e8050 = global.member_24;
                                                        let _e8051 = _e8050.xy;
                                                        let _e8053 = (_e7973.xy + (vec2<f32>(f32((_e8015 - (i32(floor((f32(_e8015) / f32(3i)))) * 3i))), f32((_e8015 / 3i))) * _e8051));
                                                        let _e8063 = global.member_25[3u];
                                                        let _e8065 = (_e8053 + (vec2<f32>((0.5f + (0.5f * _e8031.x)), (0.5f - (0.5f * _e8031.y))) * _e8051));
                                                        let _e8067 = global.member_22;
                                                        let _e8068 = _e8067.xy;
                                                        let _e8069 = (_e8068 * 0.5f);
                                                        let _e8070 = (_e8053 + _e8069);
                                                        let _e8072 = ((_e8053 + _e8051) - _e8069);
                                                        let _e8077 = vec4<f32>(_e8070.x, _e8070.y, _e8072.x, _e8072.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e8081 = global.member_25[2u];
                                                                let _e8082 = i32(_e8081);
                                                                if (_e8082 > 0i) {
                                                                    let _e8089 = (fract((52.982918f * fract(dot(_e6305, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                    phi_24269_ = vec2<f32>(cos(_e8089), sin(_e8089));
                                                                    phi_24267_ = 0f;
                                                                    phi_24266_ = 0f;
                                                                    phi_24265_ = 0i;
                                                                    loop {
                                                                        let _e8096 = phi_24269_;
                                                                        let _e8098 = phi_24267_;
                                                                        let _e8100 = phi_24266_;
                                                                        let _e8102 = phi_24265_;
                                                                        local_117 = _e8100;
                                                                        local_118 = _e8098;
                                                                        if (_e8102 < _e8082) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e8106 = ((f32(_e8102) + 0.5f) * (1f / f32(_e8082)));
                                                                            let _e8110 = (1f - (0.5f * _e8106));
                                                                            let _e8115 = clamp((_e8065 + ((_e8096 * sqrt(_e8106)) * (_e8068 * _e8063))), _e8077.xy, _e8077.zw);
                                                                            let _e8120 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8115.x, _e8115.y, _e8035).xy, _e8035);
                                                                            phi_24269_ = vec2<f32>(((_e8096.x * -0.7373688f) - (_e8096.y * 0.6754903f)), ((_e8096.x * 0.6754903f) + (_e8096.y * -0.7373688f)));
                                                                            phi_24267_ = (_e8098 + _e8110);
                                                                            phi_24266_ = (_e8100 + (_e8110 * _e8120));
                                                                            phi_24265_ = (_e8102 + 1i);
                                                                        }
                                                                    }
                                                                    let _e8135 = local_117;
                                                                    let _e8137 = local_118;
                                                                    phi_24268_ = (_e8135 / _e8137);
                                                                    break;
                                                                }
                                                                switch bitcast<i32>(0u) {
                                                                    default: {
                                                                        let _e8142 = global.member_22[2u];
                                                                        let _e8143 = i32(_e8142);
                                                                        if (_e8143 <= 0i) {
                                                                            let _e8147 = clamp(_e8065, _e8077.xy, _e8077.zw);
                                                                            let _e8152 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8147.x, _e8147.y, _e8035).xy, _e8035);
                                                                            phi_24264_ = _e8152;
                                                                            break;
                                                                        }
                                                                        let _e8154 = ((_e8065 / _e8068) + vec2<f32>(0.5f, 0.5f));
                                                                        let _e8155 = floor(_e8154);
                                                                        let _e8156 = (_e8154 - _e8155);
                                                                        let _e8158 = (_e8143 == 1i);
                                                                        if _e8158 {
                                                                            let _e8159 = (_e8156 * 2f);
                                                                            local_7[0i] = (vec2<f32>(3f, 3f) - _e8159);
                                                                            local_7[1i] = (vec2<f32>(1f, 1f) + _e8159);
                                                                            let _e8165 = local_7[0i];
                                                                            local_8[0i] = (((vec2<f32>(2f, 2f) - _e8156) / _e8165) - vec2<f32>(1f, 1f));
                                                                            let _e8169 = local_7[1i];
                                                                            local_8[1i] = ((_e8156 / _e8169) + vec2<f32>(1f, 1f));
                                                                        } else {
                                                                            let _e8173 = (_e8156 * 3f);
                                                                            local_7[0i] = (vec2<f32>(4f, 4f) - _e8173);
                                                                            local_7[1i] = vec2<f32>(7f, 7f);
                                                                            local_7[2i] = (vec2<f32>(1f, 1f) + _e8173);
                                                                            let _e8181 = local_7[0i];
                                                                            local_8[0i] = (((vec2<f32>(3f, 3f) - (_e8156 * 2f)) / _e8181) - vec2<f32>(2f, 2f));
                                                                            let _e8186 = local_7[1i];
                                                                            local_8[1i] = ((vec2<f32>(3f, 3f) + _e8156) / _e8186);
                                                                            let _e8189 = local_7[2i];
                                                                            local_8[2i] = ((_e8156 / _e8189) + vec2<f32>(2f, 2f));
                                                                        }
                                                                        let _e8194 = select(3i, 2i, _e8158);
                                                                        phi_24257_ = 0f;
                                                                        phi_24254_ = 0i;
                                                                        loop {
                                                                            let _e8196 = phi_24257_;
                                                                            let _e8198 = phi_24254_;
                                                                            local_119 = _e8196;
                                                                            if (_e8198 < _e8194) {
                                                                                phi_24263_ = _e8196;
                                                                                phi_24260_ = 0i;
                                                                                loop {
                                                                                    let _e8201 = phi_24263_;
                                                                                    let _e8203 = phi_24260_;
                                                                                    local_144 = _e8201;
                                                                                    if (_e8203 < _e8194) {
                                                                                        continue;
                                                                                    } else {
                                                                                        break;
                                                                                    }
                                                                                    continuing {
                                                                                        let _e8207 = local_8[_e8203][0u];
                                                                                        let _e8210 = local_8[_e8198][1u];
                                                                                        let _e8216 = clamp((_e8068 * ((_e8155 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8207, _e8210))), _e8077.xy, _e8077.zw);
                                                                                        let _e8219 = local_7[_e8203][0u];
                                                                                        let _e8222 = local_7[_e8198][1u];
                                                                                        let _e8228 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8216.x, _e8216.y, _e8035).xy, _e8035);
                                                                                        phi_24263_ = (_e8201 + ((_e8219 * _e8222) * _e8228));
                                                                                        phi_24260_ = (_e8203 + 1i);
                                                                                    }
                                                                                }
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e9117 = local_144;
                                                                                phi_24257_ = _e9117;
                                                                                phi_24254_ = (_e8198 + 1i);
                                                                            }
                                                                        }
                                                                        let _e8234 = local_119;
                                                                        phi_24264_ = (_e8234 * select(0.0069444445f, 0.0625f, _e8158));
                                                                        break;
                                                                    }
                                                                }
                                                                let _e8237 = phi_24264_;
                                                                phi_24268_ = _e8237;
                                                                break;
                                                            }
                                                        }
                                                        let _e8239 = phi_24268_;
                                                        phi_24286_ = _e8239;
                                                        break;
                                                    }
                                                }
                                                let _e8241 = phi_24286_;
                                                local_142 = (_e7674 + ((_e7672 - _e7711) * _e8241));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9079 = local_141;
                                                phi_24249_ = _e9079;
                                                let _e9082 = local_142;
                                                phi_24248_ = _e9082;
                                                phi_24247_ = (_e7676 + 1i);
                                            }
                                        }
                                        let _e9127 = local_145;
                                        phi_24327_ = _e9127;
                                        break;
                                    }
                                }
                                let _e8246 = phi_24327_;
                                phi_24328_ = _e8246;
                            } else {
                                let _e8250 = global_22.member_1[1u];
                                let _e8253 = ((1200f / _e5361) / (0.6f + (6f * _e8250)));
                                let _e8255 = (-(_e8253) * _e8253);
                                phi_24328_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8255 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8255 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8255 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8255 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8255 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8255 * 0.13495277f))));
                            }
                            let _e8280 = phi_24328_;
                            let _e8281 = dot(_e1402, _e6390);
                            phi_25153_ = (_e7008 + ((_e8280 * _e6411) * (((smoothstep(0.1f, -0.3f, _e8281) * clamp((0.3f - _e8281), 0f, 1f)) * _e5349) * 2f)));
                        }
                        let _e8292 = phi_25153_;
                        local_136 = _e8292;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8986 = local_135;
                        phi_24095_ = _e8986;
                        let _e8989 = local_136;
                        phi_24054_ = _e8989;
                        phi_23983_ = (_e6360 + bitcast<u32>(1i));
                    }
                }
                let _e9132 = local_146;
                phi_24064_ = _e9132;
                let _e9135 = local_147;
                phi_24052_ = _e9135;
            }
            let _e8296 = phi_24064_;
            let _e8298 = phi_24052_;
            let _e8301 = global_22.member_2[0u];
            let _e8304 = global_22.member_2[1u];
            let _e8307 = global_22.member_2[2u];
            let _e8310 = clamp((_e2952 * mix(_e8301, _e8304, _e8307)), 0.045f, 1f);
            let _e8312 = reflect(-(_e1397), _e5321);
            let _e8315 = global.member_29[0u];
            let _e8316 = (_e8315 > 0.5f);
            if _e8316 {
                let _e8318 = global.member_29;
                let _e8325 = ((_e8318.z * _e5321.x) - (_e8318.w * _e5321.z));
                let _e8329 = ((_e8318.w * _e5321.x) + (_e8318.z * _e5321.z));
                let _e8333 = (1.092548f * _e8325);
                local_6 = array<f32, 9>(0.282095f, (0.488603f * _e5321.y), (0.488603f * _e8329), (0.488603f * _e8325), (_e8333 * _e5321.y), ((1.092548f * _e5321.y) * _e8329), (0.315392f * (((3f * _e8329) * _e8329) - 1f)), (_e8333 * _e8329), (0.546274f * ((_e8325 * _e8325) - (_e5321.y * _e5321.y))));
                phi_24019_ = vec3<f32>(0f, 0f, 0f);
                phi_24018_ = 0i;
                loop {
                    let _e8348 = phi_24019_;
                    let _e8350 = phi_24018_;
                    local_120 = _e8348;
                    if (_e8350 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8354 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e8350, 0i)), 0i);
                        let _e8357 = local_6[_e8350];
                        phi_24019_ = (_e8348 + (_e8354.xyz * _e8357));
                        phi_24018_ = (_e8350 + 1i);
                    }
                }
                let _e8362 = local_120;
                let _e8366 = global.member_29[1u];
                let _e8384 = vec2<f32>(((atan2(((_e8318.z * _e8312.x) - (_e8318.w * _e8312.z)), -(((_e8318.w * _e8312.x) + (_e8318.z * _e8312.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e8312.y, -1f, 1f)) * 0.31830987f));
                let _e8385 = (_e8310 * 5f);
                let _e8387 = min(i32(_e8385), 4i);
                local_4 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e8389 = local_4[_e8387];
                let _e8393 = ((_e8384 * vec2<f32>(_e8389.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e8394 = floor(_e8393);
                let _e8395 = (_e8393 - _e8394);
                let _e8397 = i32(_e8394.x);
                let _e8399 = i32(_e8394.y);
                phi_24020_ = _e8397;
                if (_e8397 < 0i) {
                    phi_24020_ = (_e8397 + _e8389.z);
                }
                let _e8404 = phi_24020_;
                phi_24021_ = _e8404;
                if (_e8404 >= _e8389.z) {
                    phi_24021_ = (_e8404 - _e8389.z);
                }
                let _e8409 = phi_24021_;
                let _e8410 = (_e8409 + 1i);
                let _e8412 = select(_e8410, 0i, (_e8410 == _e8389.z));
                let _e8416 = min((_e8399 + 1i), (_e8389.w - 1i));
                let _e8417 = max(_e8399, 0i);
                let _e8418 = _e8389.xy;
                let _e8421 = textureLoad(global_4, (_e8418 + vec2<i32>(_e8409, _e8417)), 0i);
                let _e8425 = textureLoad(global_4, (_e8418 + vec2<i32>(_e8412, _e8417)), 0i);
                let _e8429 = textureLoad(global_4, (_e8418 + vec2<i32>(_e8409, _e8416)), 0i);
                let _e8433 = textureLoad(global_4, (_e8418 + vec2<i32>(_e8412, _e8416)), 0i);
                let _e8436 = vec3(_e8395.x);
                local_5 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e8444 = local_5[(_e8387 + 1i)];
                let _e8448 = ((_e8384 * vec2<f32>(_e8444.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e8449 = floor(_e8448);
                let _e8450 = (_e8448 - _e8449);
                let _e8452 = i32(_e8449.x);
                let _e8454 = i32(_e8449.y);
                phi_24027_ = _e8452;
                if (_e8452 < 0i) {
                    phi_24027_ = (_e8452 + _e8444.z);
                }
                let _e8459 = phi_24027_;
                phi_24028_ = _e8459;
                if (_e8459 >= _e8444.z) {
                    phi_24028_ = (_e8459 - _e8444.z);
                }
                let _e8464 = phi_24028_;
                let _e8465 = (_e8464 + 1i);
                let _e8467 = select(_e8465, 0i, (_e8465 == _e8444.z));
                let _e8471 = min((_e8454 + 1i), (_e8444.w - 1i));
                let _e8472 = max(_e8454, 0i);
                let _e8473 = _e8444.xy;
                let _e8476 = textureLoad(global_4, (_e8473 + vec2<i32>(_e8464, _e8472)), 0i);
                let _e8480 = textureLoad(global_4, (_e8473 + vec2<i32>(_e8467, _e8472)), 0i);
                let _e8484 = textureLoad(global_4, (_e8473 + vec2<i32>(_e8464, _e8471)), 0i);
                let _e8488 = textureLoad(global_4, (_e8473 + vec2<i32>(_e8467, _e8471)), 0i);
                let _e8491 = vec3(_e8450.x);
                phi_24041_ = (mix(mix(mix(_e8421.xyz, _e8425.xyz, _e8436), mix(_e8429.xyz, _e8433.xyz, _e8436), vec3(_e8395.y)), mix(mix(_e8476.xyz, _e8480.xyz, _e8491), mix(_e8484.xyz, _e8488.xyz, _e8491), vec3(_e8450.y)), vec3((_e8385 - f32(_e8387)))) * _e8366);
                phi_24034_ = (max(_e8362, vec3<f32>(0f, 0f, 0f)) * _e8366);
            } else {
                let _e8503 = global.member_9;
                let _e8504 = _e8503.xyz;
                let _e8506 = global.member_8;
                let _e8507 = _e8506.xyz;
                let _e8515 = global.member_8[3u];
                let _e8516 = (mix(_e8504, _e8507, vec3(((_e5321.y * 0.5f) + 0.5f))) * _e8515);
                phi_24041_ = mix((mix(_e8504, _e8507, vec3(((_e8312.y * 0.5f) + 0.5f))) * _e8515), _e8516, vec3(_e8310));
                phi_24034_ = _e8516;
            }
            let _e8526 = phi_24041_;
            let _e8528 = phi_24034_;
            if _e8316 {
                let _e8533 = textureSample(global_6, global_7, (((vec2<f32>(_e5323, _e8310) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_24042_ = _e8533.xy;
            } else {
                let _e8536 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e8310) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_24042_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e8536.x * _e8536.x), exp2((-9.28f * _e5323))) * _e8536.x) + _e8536.y)) + _e8536.zw);
            }
            let _e8549 = phi_24042_;
            let _e8554 = ((_e5327 * _e8549.x) + vec3(_e8549.y));
            let _e8563 = (_e8296 + ((_e8554 * _e8526) * _e2131));
            phi_24716_ = _e8563;
            phi_24556_ = (((_e2037 * (1f - _e2950)) * ((_e8298 * (vec3<f32>(1f, 1f, 1f) - _e5327)) + (((vec3<f32>(1f, 1f, 1f) - _e8554) * _e8528) * _e2131))) + _e8563);
        }
        let _e8567 = phi_24716_;
        let _e8569 = phi_24556_;
        phi_24711_ = _e8567;
        phi_24553_ = _e8569;
    }
    let _e8571 = phi_24711_;
    let _e8573 = phi_24553_;
    let _e8576 = global_8.member_1[1u];
    let _e8580 = global_8.member_5;
    let _e8582 = textureSample(global_32, global_5, _e412);
    let _e8585 = global_29;
    let _e8590 = global_31[2u];
    let _e8594 = -(length(_e1396));
    let _e8597 = global.member_7[3u];
    let _e8603 = global.member_9[3u];
    phi_24707_ = (1f - exp((_e8594 * _e8597)));
    if (_e8603 != 0f) {
        let _e8607 = (_e8603 * (_e1395 - _e1394).y);
        if (abs(_e8607) < 0.0001f) {
            phi_24704_ = (1f - (0.5f * _e8607));
        } else {
            phi_24704_ = ((1f - exp(min(-(_e8607), 60f))) / _e8607);
        }
        let _e8618 = phi_24704_;
        let _e8622 = global.member_6[1u];
        let _e8625 = global.member_6[3u];
        phi_24707_ = (1f - exp(((_e8594 * (_e8597 * exp(min((-(_e8603) * (_e8622 - _e8625)), 30f)))) * _e8618)));
    }
    let _e8636 = phi_24707_;
    let _e8638 = global.member_7;
    let _e8641 = mix((mix(_e8573, _e2037, vec3(_e8576)) + (((_e8580.xyz * _e8582.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8585.yzw)) * _e8590)), _e8638.xyz, vec3(_e8636));
    let _e8644 = global.member_33[3u];
    phi_24722_ = _e8641;
    if (_e8644 > 0.5f) {
        phi_24722_ = (_e8641 / (vec3<f32>(1f, 1f, 1f) + _e8641));
    }
    let _e8649 = phi_24722_;
    let _e8652 = global_22.member_1[3u];
    let _e8653 = (_e8652 > 0.5f);
    phi_6078_ = _e8653;
    if _e8653 {
        phi_6078_ = (_e8644 < 0.5f);
    }
    let _e8656 = phi_6078_;
    phi_24723_ = (((_e580 * _e583) * _e570.w) * _e591);
    if _e8656 {
        phi_24723_ = (-1f - max(dot((_e8571 * (1f - _e8636)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e8663 = phi_24723_;
    global_33 = vec4<f32>(_e8649.x, _e8649.y, _e8649.z, _e8663);
    let _e8668 = global_35;
    let _e8669 = global_36;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8669.w <= 0f) {
                phi_24945_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_24945_ = (((_e8669.xy / vec2(_e8669.w)) - (_e8668.xy / vec2(_e8668.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8683 = phi_24945_;
    global_34 = _e8683;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @builtin(front_facing) param_8: bool, @location(2) param_9: vec2<f32>, @location(3) param_10: vec4<f32>, @location(9) param_11: vec4<f32>, @location(5) param_12: vec4<f32>, @location(10) param_13: vec4<f32>, @location(6) param_14: vec4<f32>, @location(7) param_15: vec4<f32>) -> FragmentOutput {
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
    global_27 = param_11;
    global_29 = param_12;
    global_31 = param_13;
    global_35 = param_14;
    global_36 = param_15;
    function_();
    let _e34 = global_33;
    let _e35 = global_34;
    return FragmentOutput(_e34, _e35);
}

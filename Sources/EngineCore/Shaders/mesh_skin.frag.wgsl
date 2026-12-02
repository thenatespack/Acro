// Generated from mesh_skin.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: ec207c5ab37e6cd1
// glsl-fnv1a64: 89e3300a019dae6b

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

struct type_36 {
    member: array<u32>,
}

struct type_43 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_49 {
    member: array<vec4<f32>, 1024>,
}

struct type_53 {
    member: array<vec4<u32>, 1024>,
}

struct type_56 {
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
@group(2) @binding(26) 
var<storage> global_4: type_36;
@group(2) @binding(14) 
var global_5: texture_2d<f32>;
@group(2) @binding(17) 
var global_6: sampler;
@group(2) @binding(15) 
var global_7: texture_2d<f32>;
@group(2) @binding(23) 
var global_8: sampler;
@group(2) @binding(2) 
var<uniform> global_9: type_43;
var<private> global_10: vec3<f32>;
var<private> global_11: vec4<f32>;
var<private> global_12: vec3<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec3<f32>;
@group(2) @binding(11) 
var global_16: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_17: type_49;
var<private> global_18: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_19: type_49;
@group(2) @binding(5) 
var<uniform> global_20: type_49;
@group(2) @binding(6) 
var<uniform> global_21: type_53;
@group(2) @binding(7) 
var<uniform> global_22: type_53;
@group(3) @binding(0) 
var<uniform> global_23: type_56;
var<private> global_24: bool;
var<private> global_25: vec2<f32>;
@group(2) @binding(9) 
var global_26: texture_2d<f32>;
var<private> global_27: vec4<f32>;
@group(2) @binding(12) 
var global_28: texture_2d<f32>;
var<private> global_29: vec4<f32>;
@group(2) @binding(10) 
var global_30: texture_2d<f32>;
@group(2) @binding(13) 
var global_31: texture_2d<f32>;
var<private> global_32: vec4<f32>;
var<private> global_33: vec2<f32>;
var<private> global_34: vec4<f32>;
var<private> global_35: vec4<f32>;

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
    var phi_23260_: vec2<f32>;
    var phi_23261_: vec2<f32>;
    var phi_23262_: vec2<f32>;
    var phi_23263_: vec2<f32>;
    var phi_23264_: vec2<f32>;
    var phi_23265_: vec2<f32>;
    var phi_23266_: vec2<f32>;
    var phi_23267_: vec2<f32>;
    var phi_23268_: vec2<f32>;
    var phi_23269_: vec4<f32>;
    var phi_23270_: vec4<f32>;
    var phi_23271_: vec4<f32>;
    var phi_23442_: vec4<f32>;
    var phi_23420_: vec2<f32>;
    var phi_23393_: vec4<f32>;
    var phi_23373_: vec2<f32>;
    var phi_23348_: vec4<f32>;
    var phi_23329_: vec2<f32>;
    var phi_23310_: vec3<f32>;
    var phi_23290_: vec3<f32>;
    var phi_23272_: vec4<f32>;
    var phi_23275_: vec3<f32>;
    var phi_23273_: f32;
    var local_47: vec3<f32>;
    var phi_24264_: vec2<f32>;
    var phi_24191_: f32;
    var phi_23611_: vec3<f32>;
    var phi_23278_: vec3<f32>;
    var phi_23305_: vec3<f32>;
    var phi_24075_: vec4<f32>;
    var phi_23287_: vec3<f32>;
    var phi_23279_: vec3<f32>;
    var phi_23360_: vec2<f32>;
    var phi_23361_: vec3<f32>;
    var phi_23411_: vec3<f32>;
    var phi_23404_: vec2<f32>;
    var phi_23405_: vec3<f32>;
    var phi_23460_: vec3<f32>;
    var phi_23453_: vec2<f32>;
    var phi_23454_: vec3<f32>;
    var phi_23461_: vec3<f32>;
    var phi_23281_: vec2<f32>;
    var phi_23282_: vec3<f32>;
    var phi_23467_: vec3<f32>;
    var phi_23466_: vec3<f32>;
    var phi_23465_: vec3<f32>;
    var phi_23462_: f32;
    var phi_5768_: bool;
    var phi_24347_: vec3<f32>;
    var phi_23468_: i32;
    var phi_8022_: bool;
    var local_48: i32;
    var local_49: i32;
    var phi_23470_: f32;
    var local_50: i32;
    var local_51: i32;
    var phi_8212_: bool;
    var phi_8219_: bool;
    var phi_8226_: bool;
    var local_52: i32;
    var local_53: i32;
    var local_54: i32;
    var local_55: f32;
    var phi_23487_: vec2<f32>;
    var phi_23485_: f32;
    var phi_23484_: f32;
    var phi_23483_: i32;
    var local_56: f32;
    var local_57: f32;
    var phi_23475_: f32;
    var phi_23472_: i32;
    var phi_23481_: f32;
    var phi_23478_: i32;
    var local_58: f32;
    var phi_23482_: f32;
    var phi_23486_: f32;
    var phi_23488_: f32;
    var local_59: i32;
    var local_60: i32;
    var local_61: i32;
    var local_62: bool;
    var phi_23499_: f32;
    var phi_8698_: bool;
    var phi_8705_: bool;
    var phi_8712_: bool;
    var local_63: f32;
    var phi_23517_: vec2<f32>;
    var phi_23515_: f32;
    var phi_23514_: f32;
    var phi_23513_: i32;
    var local_64: f32;
    var local_65: f32;
    var phi_23505_: f32;
    var phi_23502_: i32;
    var phi_23511_: f32;
    var phi_23508_: i32;
    var local_66: f32;
    var phi_23512_: f32;
    var phi_23516_: f32;
    var phi_23518_: f32;
    var phi_23544_: f32;
    var phi_23541_: vec3<f32>;
    var phi_23543_: f32;
    var phi_23540_: vec3<f32>;
    var phi_23546_: vec3<f32>;
    var phi_23545_: f32;
    var local_67: f32;
    var phi_23576_: f32;
    var phi_23575_: f32;
    var phi_23574_: i32;
    var phi_23586_: f32;
    var phi_23582_: f32;
    var phi_23577_: i32;
    var phi_9195_: bool;
    var phi_9203_: bool;
    var local_68: f32;
    var phi_9240_: bool;
    var phi_25677_: f32;
    var phi_25676_: f32;
    var local_69: f32;
    var local_70: f32;
    var local_71: f32;
    var phi_23591_: f32;
    var phi_24401_: f32;
    var phi_24400_: f32;
    var phi_24329_: vec3<f32>;
    var phi_23917_: vec4<f32>;
    var phi_24019_: vec4<f32>;
    var phi_24020_: vec4<f32>;
    var phi_24021_: vec4<f32>;
    var phi_24022_: f32;
    var phi_24047_: vec4<f32>;
    var phi_24059_: vec4<f32>;
    var phi_24060_: vec4<f32>;
    var phi_24061_: vec4<f32>;
    var phi_24128_: f32;
    var phi_24415_: f32;
    var phi_25115_: vec3<f32>;
    var phi_25114_: i32;
    var local_72: vec3<f32>;
    var phi_25116_: vec3<f32>;
    var phi_25126_: vec3<f32>;
    var phi_25123_: u32;
    var phi_9796_: bool;
    var phi_9803_: bool;
    var phi_9810_: bool;
    var phi_9817_: bool;
    var phi_25560_: vec2<f32>;
    var phi_25558_: f32;
    var phi_25557_: f32;
    var phi_25556_: i32;
    var local_73: f32;
    var local_74: f32;
    var phi_25548_: f32;
    var phi_25545_: i32;
    var phi_25554_: f32;
    var phi_25551_: i32;
    var local_75: f32;
    var phi_25555_: f32;
    var phi_25559_: f32;
    var phi_9889_: bool;
    var phi_25528_: i32;
    var phi_25527_: i32;
    var phi_25525_: f32;
    var phi_25544_: vec2<f32>;
    var phi_25542_: f32;
    var phi_25541_: f32;
    var phi_25540_: i32;
    var local_76: f32;
    var local_77: f32;
    var phi_25532_: f32;
    var phi_25529_: i32;
    var phi_25538_: f32;
    var phi_25535_: i32;
    var local_78: f32;
    var phi_25539_: f32;
    var phi_25543_: f32;
    var phi_25561_: f32;
    var phi_25627_: vec3<f32>;
    var phi_25125_: vec3<f32>;
    var phi_24158_: vec4<f32>;
    var phi_24172_: vec4<f32>;
    var phi_24173_: vec4<f32>;
    var phi_24174_: vec4<f32>;
    var phi_24417_: f32;
    var phi_24416_: f32;
    var phi_25016_: vec2<f32>;
    var phi_25017_: vec3<f32>;
    var phi_25018_: vec3<f32>;
    var phi_25019_: vec3<f32>;
    var phi_25023_: vec3<f32>;
    var phi_25022_: vec3<f32>;
    var phi_25021_: vec3<f32>;
    var local_79: vec3<f32>;
    var phi_11001_: bool;
    var local_80: vec3<f32>;
    var local_81: vec3<f32>;
    var local_82: vec3<f32>;
    var phi_25027_: vec2<f32>;
    var phi_25034_: f32;
    var phi_25032_: f32;
    var phi_25028_: vec3<f32>;
    var phi_25037_: vec3<f32>;
    var phi_25036_: i32;
    var local_83: vec3<f32>;
    var phi_25038_: i32;
    var phi_25039_: i32;
    var phi_25045_: i32;
    var phi_25046_: i32;
    var phi_25059_: vec3<f32>;
    var phi_25052_: vec3<f32>;
    var phi_25086_: vec3<f32>;
    var phi_25072_: vec3<f32>;
    var phi_25068_: u32;
    var phi_25085_: vec3<f32>;
    var phi_25071_: vec3<f32>;
    var phi_25069_: vec2<f32>;
    var phi_24418_: vec3<f32>;
    var phi_14888_: bool;
    var phi_24419_: f32;
    var phi_24420_: f32;
    var phi_24421_: i32;
    var phi_24427_: vec3<f32>;
    var phi_24429_: vec3<f32>;
    var phi_24431_: vec3<f32>;
    var phi_24433_: vec3<f32>;
    var phi_24432_: i32;
    var local_84: vec3<f32>;
    var phi_24434_: vec3<f32>;
    var phi_24440_: f32;
    var phi_24441_: vec3<f32>;
    var phi_15017_: bool;
    var phi_15023_: bool;
    var phi_24446_: i32;
    var phi_16708_: bool;
    var local_85: i32;
    var local_86: i32;
    var local_87: i32;
    var phi_16897_: bool;
    var phi_16904_: bool;
    var phi_16911_: bool;
    var local_88: i32;
    var local_89: i32;
    var phi_24448_: f32;
    var local_90: f32;
    var phi_24464_: vec2<f32>;
    var phi_24462_: f32;
    var phi_24461_: f32;
    var phi_24460_: i32;
    var local_91: f32;
    var local_92: f32;
    var phi_24452_: f32;
    var phi_24449_: i32;
    var phi_24458_: f32;
    var phi_24455_: i32;
    var local_93: f32;
    var phi_24459_: f32;
    var phi_24463_: f32;
    var phi_24465_: f32;
    var phi_24468_: vec3<f32>;
    var phi_24467_: vec3<f32>;
    var phi_24466_: i32;
    var local_94: mat4x4<f32>;
    var phi_17426_: bool;
    var phi_17433_: bool;
    var phi_17440_: bool;
    var local_95: i32;
    var local_96: i32;
    var local_97: mat4x4<f32>;
    var local_98: mat4x4<f32>;
    var local_99: mat4x4<f32>;
    var phi_24481_: f32;
    var local_100: f32;
    var phi_24497_: vec2<f32>;
    var phi_24495_: f32;
    var phi_24494_: f32;
    var phi_24493_: i32;
    var local_101: f32;
    var local_102: f32;
    var phi_24485_: f32;
    var phi_24482_: i32;
    var phi_24491_: f32;
    var phi_24488_: i32;
    var local_103: f32;
    var phi_24492_: f32;
    var phi_24496_: f32;
    var phi_24498_: f32;
    var phi_24521_: vec3<f32>;
    var phi_24522_: vec3<f32>;
    var phi_24624_: vec3<f32>;
    var phi_24666_: vec3<f32>;
    var phi_24625_: vec3<f32>;
    var phi_24554_: u32;
    var phi_18185_: bool;
    var phi_18192_: bool;
    var phi_18199_: bool;
    var phi_18206_: bool;
    var phi_24702_: vec2<f32>;
    var phi_24700_: f32;
    var phi_24699_: f32;
    var phi_24698_: i32;
    var local_104: f32;
    var local_105: f32;
    var phi_24690_: f32;
    var phi_24687_: i32;
    var phi_24696_: f32;
    var phi_24693_: i32;
    var local_106: f32;
    var phi_24697_: f32;
    var phi_24701_: f32;
    var phi_18278_: bool;
    var phi_24670_: i32;
    var phi_24669_: i32;
    var phi_24667_: f32;
    var phi_24686_: vec2<f32>;
    var phi_24684_: f32;
    var phi_24683_: f32;
    var phi_24682_: i32;
    var local_107: f32;
    var local_108: f32;
    var phi_24674_: f32;
    var phi_24671_: i32;
    var phi_24680_: f32;
    var phi_24677_: i32;
    var local_109: f32;
    var phi_24681_: f32;
    var phi_24685_: f32;
    var phi_24703_: f32;
    var phi_24704_: f32;
    var phi_24706_: vec3<f32>;
    var phi_24705_: i32;
    var local_110: vec3<f32>;
    var phi_24707_: vec3<f32>;
    var phi_24754_: f32;
    var phi_24755_: vec3<f32>;
    var phi_15135_: bool;
    var phi_19652_: bool;
    var phi_19659_: bool;
    var phi_19666_: bool;
    var phi_19673_: bool;
    var phi_24816_: vec2<f32>;
    var phi_24814_: f32;
    var phi_24813_: f32;
    var phi_24812_: i32;
    var local_111: f32;
    var local_112: f32;
    var phi_24804_: f32;
    var phi_24801_: i32;
    var phi_24810_: f32;
    var phi_24807_: i32;
    var local_113: f32;
    var phi_24811_: f32;
    var phi_24815_: f32;
    var phi_19745_: bool;
    var phi_24784_: i32;
    var phi_24783_: i32;
    var phi_24781_: f32;
    var phi_24800_: vec2<f32>;
    var phi_24798_: f32;
    var phi_24797_: f32;
    var phi_24796_: i32;
    var local_114: f32;
    var local_115: f32;
    var phi_24788_: f32;
    var phi_24785_: i32;
    var phi_24794_: f32;
    var phi_24791_: i32;
    var local_116: f32;
    var phi_24795_: f32;
    var phi_24799_: f32;
    var phi_24817_: f32;
    var phi_24820_: vec3<f32>;
    var phi_24819_: vec3<f32>;
    var phi_24818_: i32;
    var local_117: bool;
    var phi_20715_: bool;
    var phi_20722_: bool;
    var phi_20729_: bool;
    var phi_20736_: bool;
    var phi_24856_: vec2<f32>;
    var phi_24854_: f32;
    var phi_24853_: f32;
    var phi_24852_: i32;
    var local_118: f32;
    var local_119: f32;
    var phi_24844_: f32;
    var phi_24841_: i32;
    var phi_24850_: f32;
    var phi_24847_: i32;
    var local_120: f32;
    var phi_24851_: f32;
    var phi_24855_: f32;
    var local_121: u32;
    var phi_20808_: bool;
    var phi_24824_: i32;
    var phi_24823_: i32;
    var phi_24821_: f32;
    var phi_24840_: vec2<f32>;
    var phi_24838_: f32;
    var phi_24837_: f32;
    var phi_24836_: i32;
    var local_122: f32;
    var local_123: f32;
    var phi_24828_: f32;
    var phi_24825_: i32;
    var phi_24834_: f32;
    var phi_24831_: i32;
    var local_124: f32;
    var phi_24835_: f32;
    var phi_24839_: f32;
    var phi_24857_: f32;
    var phi_24898_: vec3<f32>;
    var phi_24899_: vec3<f32>;
    var phi_25738_: vec3<f32>;
    var phi_24635_: vec3<f32>;
    var phi_24623_: vec3<f32>;
    var phi_24590_: vec3<f32>;
    var phi_24589_: i32;
    var local_125: vec3<f32>;
    var phi_24591_: i32;
    var phi_24592_: i32;
    var phi_24598_: i32;
    var phi_24599_: i32;
    var phi_24612_: vec3<f32>;
    var phi_24605_: vec3<f32>;
    var phi_24613_: vec2<f32>;
    var phi_25287_: vec3<f32>;
    var phi_25127_: vec3<f32>;
    var phi_25282_: vec3<f32>;
    var phi_25124_: vec3<f32>;
    var phi_25275_: f32;
    var phi_25278_: f32;
    var phi_25293_: vec3<f32>;
    var phi_6263_: bool;
    var phi_25294_: f32;
    var phi_25524_: vec2<f32>;
    var local_126: vec2<f32>;
    var local_127: f32;
    var local_128: f32;
    var local_129: f32;
    var local_130: f32;
    var local_131: vec3<f32>;
    var local_132: f32;
    var local_133: f32;
    var local_134: vec3<f32>;
    var local_135: vec3<f32>;
    var local_136: vec3<f32>;
    var local_137: f32;
    var local_138: vec3<f32>;
    var local_139: vec3<f32>;
    var local_140: f32;
    var local_141: vec3<f32>;
    var local_142: vec3<f32>;
    var local_143: vec3<f32>;
    var local_144: f32;
    var local_145: f32;
    var local_146: f32;
    var local_147: f32;
    var local_148: vec3<f32>;
    var local_149: vec3<f32>;
    var local_150: f32;
    var local_151: f32;
    var local_152: vec3<f32>;
    var local_153: vec3<f32>;
    var local_154: vec3<f32>;

    let _e402 = global_9.member_2;
    let _e404 = global_25;
    let _e408 = global_9.member_2[2u];
    let _e411 = global_9.member_3;
    let _e416 = global_9.member_3[2u];
    let _e418 = vec2<f32>((dot(_e402.xy, _e404) + _e408), (dot(_e411.xy, _e404) + _e416));
    let _e421 = global_9.member_7[0u];
    let _e422 = (_e421 > 0f);
    if _e422 {
        let _e425 = global_9.member_7[1u];
        let _e426 = global_13;
        let _e427 = global_14;
        let _e428 = global_15;
        let _e431 = global_10;
        let _e434 = normalize((transpose(mat3x3<f32>(_e426, _e427, _e428)) * normalize(_e431)));
        let _e437 = max((abs(_e434) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e438 = (_e437 * _e437);
        let _e446 = (_e438 / vec3(max(((_e438.x + _e438.y) + _e438.z), 0.00000001f)));
        let _e447 = global_12;
        let _e448 = (_e447 * _e421);
        let _e449 = dpdx(_e447);
        let _e450 = (_e449 * _e421);
        let _e451 = dpdy(_e447);
        let _e452 = (_e451 * _e421);
        let _e454 = global_9.member_7;
        let _e455 = _e454.zw;
        let _e458 = ((_e425 > 0.5f) && (_e425 < 1.5f));
        if _e458 {
            phi_23260_ = _e448.yz;
        } else {
            phi_23260_ = vec2<f32>(_e448.z, -(_e448.y));
        }
        let _e465 = phi_23260_;
        let _e466 = (_e465 + _e455);
        let _e467 = (_e425 > 1.5f);
        if _e467 {
            phi_23261_ = _e448.zx;
        } else {
            phi_23261_ = _e448.xz;
        }
        let _e471 = phi_23261_;
        let _e472 = (_e471 + _e455);
        if _e458 {
            phi_23262_ = _e448.yx;
        } else {
            phi_23262_ = vec2<f32>(_e448.x, -(_e448.y));
        }
        let _e479 = phi_23262_;
        let _e480 = (_e479 + _e455);
        if _e458 {
            phi_23263_ = _e450.yz;
        } else {
            phi_23263_ = vec2<f32>(_e450.z, -(_e450.y));
        }
        let _e487 = phi_23263_;
        if _e458 {
            phi_23264_ = _e452.yz;
        } else {
            phi_23264_ = vec2<f32>(_e452.z, -(_e452.y));
        }
        let _e494 = phi_23264_;
        let _e499 = vec4<f32>(_e487.x, _e487.y, _e494.x, _e494.y);
        if _e467 {
            phi_23265_ = _e450.zx;
        } else {
            phi_23265_ = _e450.xz;
        }
        let _e503 = phi_23265_;
        if _e467 {
            phi_23266_ = _e452.zx;
        } else {
            phi_23266_ = _e452.xz;
        }
        let _e507 = phi_23266_;
        let _e512 = vec4<f32>(_e503.x, _e503.y, _e507.x, _e507.y);
        if _e458 {
            phi_23267_ = _e450.yx;
        } else {
            phi_23267_ = vec2<f32>(_e450.x, -(_e450.y));
        }
        let _e519 = phi_23267_;
        if _e458 {
            phi_23268_ = _e452.yx;
        } else {
            phi_23268_ = vec2<f32>(_e452.x, -(_e452.y));
        }
        let _e526 = phi_23268_;
        let _e531 = vec4<f32>(_e519.x, _e519.y, _e526.x, _e526.y);
        phi_23269_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e446.x > 0f) {
            let _e536 = textureSampleGrad(global_26, global_6, _e466, _e499.xy, _e499.zw);
            phi_23269_ = (_e536 * _e446.x);
        }
        let _e539 = phi_23269_;
        phi_23270_ = _e539;
        if (_e446.y > 0f) {
            let _e544 = textureSampleGrad(global_26, global_6, _e472, _e512.xy, _e512.zw);
            phi_23270_ = (_e539 + (_e544 * _e446.y));
        }
        let _e548 = phi_23270_;
        phi_23271_ = _e548;
        if (_e446.z > 0f) {
            let _e553 = textureSampleGrad(global_26, global_6, _e480, _e531.xy, _e531.zw);
            phi_23271_ = (_e548 + (_e553 * _e446.z));
        }
        let _e557 = phi_23271_;
        phi_23442_ = _e531;
        phi_23420_ = _e480;
        phi_23393_ = _e512;
        phi_23373_ = _e472;
        phi_23348_ = _e499;
        phi_23329_ = _e466;
        phi_23310_ = _e446;
        phi_23290_ = _e434;
        phi_23272_ = _e557;
    } else {
        let _e558 = textureSample(global_26, global_6, _e418);
        phi_23442_ = vec4<f32>();
        phi_23420_ = vec2<f32>();
        phi_23393_ = vec4<f32>();
        phi_23373_ = vec2<f32>();
        phi_23348_ = vec4<f32>();
        phi_23329_ = vec2<f32>();
        phi_23310_ = vec3<f32>();
        phi_23290_ = vec3<f32>();
        phi_23272_ = _e558;
    }
    let _e560 = phi_23442_;
    let _e562 = phi_23420_;
    let _e564 = phi_23393_;
    let _e566 = phi_23373_;
    let _e568 = phi_23348_;
    let _e570 = phi_23329_;
    let _e572 = phi_23310_;
    let _e574 = phi_23290_;
    let _e576 = phi_23272_;
    let _e577 = global_27;
    let _e578 = _e577.xyz;
    let _e580 = global_9.member;
    let _e583 = _e576.xyz;
    let _e584 = ((_e578 * _e580.xyz) * _e583);
    let _e586 = global_27[3u];
    let _e589 = global_9.member[3u];
    let _e595 = global_9.member_1[0u];
    phi_23275_ = _e584;
    if (_e595 > 0.5f) {
        let _e597 = global_18;
        let _e600 = floor((_e597.xz * vec2<f32>(0.5f, 0.5f)));
        let _e604 = abs((_e600.x + _e600.y));
        phi_23275_ = (_e584 * select(0.75f, 1f, ((_e604 - (floor((_e604 / 2f)) * 2f)) < 0.5f)));
    }
    let _e613 = phi_23275_;
    let _e616 = global_9.member_3[3u];
    phi_24264_ = vec2<f32>(0f, 0f);
    phi_24191_ = 0f;
    phi_23611_ = _e613;
    if (_e616 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e621 = global_9.member_2[3u];
                let _e623 = vec4<f32>(_e621, _e616, 0f, 0f).xyy;
                let _e625 = floor((_e623 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e627 = (_e623 - (_e625 * 65536f));
                let _e629 = floor((_e627 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e631 = (_e627 - (_e629 * 256f));
                let _e643 = (_e625.y - 128f);
                let _e650 = (floor((_e643 * 0.03125f)) * 0.33333334f);
                let _e654 = global_10;
                let _e655 = normalize(_e654);
                let _e656 = global_11;
                let _e657 = _e656.xyz;
                let _e658 = dot(_e655, _e657);
                let _e664 = ((_e658 / max(length((_e657 - (_e655 * _e658))), 0.000001f)) * 25.5f);
                local_47 = ((vec3<f32>(_e631.x, _e629.x, _e625.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_126 = (vec2<f32>(_e631.y, _e629.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e664) < -2f) {
                    phi_23273_ = 0f;
                    break;
                }
                let _e667 = global_12;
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
                phi_23273_ = smoothstep(-(_e992), _e992, ((_e664 + -24.45f) + ((((mix(mix(mix((f32(((_e685 ^ (_e685 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e703 ^ (_e703 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e674.x), mix((f32(((_e723 ^ (_e723 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e741 ^ (_e741 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e674.x), _e674.y), mix(mix((f32(((_e762 ^ (_e762 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e780 ^ (_e780 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e674.x), mix((f32(((_e799 ^ (_e799 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e817 ^ (_e817 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e674.x), _e674.y), _e674.z) * 0.65f) + (mix(mix(mix((f32(((_e847 ^ (_e847 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e865 ^ (_e865 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e836.x), mix((f32(((_e885 ^ (_e885 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e903 ^ (_e903 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e836.x), _e836.y), mix(mix((f32(((_e924 ^ (_e924 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e942 ^ (_e942 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e836.x), mix((f32(((_e961 ^ (_e961 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e979 ^ (_e979 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e836.x), _e836.y), _e836.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e650))));
                break;
            }
        }
        let _e1001 = phi_23273_;
        let _e1003 = local_47;
        let _e8882 = local_126;
        phi_24264_ = _e8882;
        phi_24191_ = _e1001;
        phi_23611_ = mix(_e613, ((_e578 * _e1003) * mix(vec3<f32>(1f, 1f, 1f), (_e583 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e1001));
    }
    let _e1011 = phi_24264_;
    let _e1013 = phi_24191_;
    let _e1015 = phi_23611_;
    let _e1016 = global_10;
    let _e1017 = normalize(_e1016);
    let _e1020 = global_9.member_6[3u];
    let _e1021 = (_e1020 < -0.5f);
    phi_24075_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_23287_ = _e574;
    phi_23279_ = _e1017;
    if _e1021 {
        let _e1022 = textureSample(global_28, global_6, _e404);
        let _e1023 = global_11;
        let _e1024 = _e1023.xyz;
        let _e1027 = (_e1024 - (_e1017 * dot(_e1017, _e1024)));
        phi_23278_ = _e1017;
        if (dot(_e1027, _e1027) > 0.000000000001f) {
            let _e1030 = normalize(_e1027);
            let _e1033 = global_11[3u];
            phi_23278_ = normalize((((_e1030 * ((_e1022.x * 2f) - 1f)) + ((cross(_e1017, _e1030) * select(1f, -1f, (_e1033 < 0f))) * ((_e1022.y * 2f) - 1f))) + (_e1017 * ((_e1022.z * 2f) - 1f))));
        }
        let _e1053 = phi_23278_;
        phi_23305_ = _e574;
        if _e422 {
            let _e1054 = global_13;
            let _e1055 = global_14;
            let _e1056 = global_15;
            phi_23305_ = normalize((transpose(mat3x3<f32>(_e1054, _e1055, _e1056)) * _e1053));
        }
        let _e1062 = phi_23305_;
        phi_24075_ = _e1022;
        phi_23287_ = _e1062;
        phi_23279_ = _e1053;
    }
    let _e1064 = phi_24075_;
    let _e1066 = phi_23287_;
    let _e1068 = phi_23279_;
    let _e1071 = global_9.member_6[1u];
    let _e1072 = (_e1071 > 0.5f);
    if (_e1072 && _e422) {
        let _e1076 = global_9.member_7[1u];
        let _e1079 = ((_e1076 > 0.5f) && (_e1076 < 1.5f));
        let _e1081 = sign((_e1066 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_23411_ = vec3<f32>(0f, 0f, 0f);
        if (_e572.x > 0f) {
            let _e1084 = vec3(_e1079);
            let _e1085 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1084);
            let _e1086 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1084);
            let _e1088 = vec3<f32>(_e1081.x, 0f, 0f);
            let _e1091 = textureSampleGrad(global_16, global_6, _e570, _e568.xy, _e568.zw);
            let _e1094 = global_9.member_6[2u];
            if (_e1094 > 0.5f) {
                if (_e1094 > 1.5f) {
                    phi_23360_ = _e1091.xw;
                } else {
                    phi_23360_ = _e1091.xy;
                }
                let _e1100 = phi_23360_;
                let _e1102 = ((_e1100 * 2f) - vec2<f32>(1f, 1f));
                phi_23361_ = vec3<f32>(_e1102.x, _e1102.y, sqrt(clamp((1f - dot(_e1102, _e1102)), 0f, 1f)));
            } else {
                phi_23361_ = ((_e1091.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1114 = phi_23361_;
            let _e1117 = global_9.member_4[2u];
            let _e1119 = (_e1114.xy * _e1117);
            let _e1124 = vec3<f32>(_e1119.x, _e1114.y, _e1114.z);
            let _e1134 = (vec3<f32>(dot(_e1066, _e1085), dot(_e1066, _e1086), dot(_e1066, _e1088)) + vec3<f32>(0f, 0f, 1f));
            let _e1135 = (vec3<f32>(_e1124.x, _e1119.y, _e1124.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1141 = (((_e1134 * dot(_e1134, _e1135)) / vec3(_e1134.z)) - _e1135);
            phi_23411_ = ((((_e1085 * _e1141.x) + (_e1086 * _e1141.y)) + (_e1088 * _e1141.z)) * _e572.x);
        }
        let _e1152 = phi_23411_;
        phi_23460_ = _e1152;
        if (_e572.y > 0f) {
            let _e1156 = vec3((_e1076 > 1.5f));
            let _e1157 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1156);
            let _e1158 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1156);
            let _e1160 = vec3<f32>(0f, _e1081.y, 0f);
            let _e1163 = textureSampleGrad(global_16, global_6, _e566, _e564.xy, _e564.zw);
            let _e1166 = global_9.member_6[2u];
            if (_e1166 > 0.5f) {
                if (_e1166 > 1.5f) {
                    phi_23404_ = _e1163.xw;
                } else {
                    phi_23404_ = _e1163.xy;
                }
                let _e1172 = phi_23404_;
                let _e1174 = ((_e1172 * 2f) - vec2<f32>(1f, 1f));
                phi_23405_ = vec3<f32>(_e1174.x, _e1174.y, sqrt(clamp((1f - dot(_e1174, _e1174)), 0f, 1f)));
            } else {
                phi_23405_ = ((_e1163.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1186 = phi_23405_;
            let _e1189 = global_9.member_4[2u];
            let _e1191 = (_e1186.xy * _e1189);
            let _e1196 = vec3<f32>(_e1191.x, _e1186.y, _e1186.z);
            let _e1206 = (vec3<f32>(dot(_e1066, _e1157), dot(_e1066, _e1158), dot(_e1066, _e1160)) + vec3<f32>(0f, 0f, 1f));
            let _e1207 = (vec3<f32>(_e1196.x, _e1191.y, _e1196.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1213 = (((_e1206 * dot(_e1206, _e1207)) / vec3(_e1206.z)) - _e1207);
            phi_23460_ = (_e1152 + ((((_e1157 * _e1213.x) + (_e1158 * _e1213.y)) + (_e1160 * _e1213.z)) * _e572.y));
        }
        let _e1225 = phi_23460_;
        phi_23461_ = _e1225;
        if (_e572.z > 0f) {
            let _e1228 = vec3(_e1079);
            let _e1229 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1228);
            let _e1230 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1228);
            let _e1232 = vec3<f32>(0f, 0f, _e1081.z);
            let _e1235 = textureSampleGrad(global_16, global_6, _e562, _e560.xy, _e560.zw);
            let _e1238 = global_9.member_6[2u];
            if (_e1238 > 0.5f) {
                if (_e1238 > 1.5f) {
                    phi_23453_ = _e1235.xw;
                } else {
                    phi_23453_ = _e1235.xy;
                }
                let _e1244 = phi_23453_;
                let _e1246 = ((_e1244 * 2f) - vec2<f32>(1f, 1f));
                phi_23454_ = vec3<f32>(_e1246.x, _e1246.y, sqrt(clamp((1f - dot(_e1246, _e1246)), 0f, 1f)));
            } else {
                phi_23454_ = ((_e1235.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1258 = phi_23454_;
            let _e1261 = global_9.member_4[2u];
            let _e1263 = (_e1258.xy * _e1261);
            let _e1268 = vec3<f32>(_e1263.x, _e1258.y, _e1258.z);
            let _e1278 = (vec3<f32>(dot(_e1066, _e1229), dot(_e1066, _e1230), dot(_e1066, _e1232)) + vec3<f32>(0f, 0f, 1f));
            let _e1279 = (vec3<f32>(_e1268.x, _e1263.y, _e1268.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1285 = (((_e1278 * dot(_e1278, _e1279)) / vec3(_e1278.z)) - _e1279);
            phi_23461_ = (_e1225 + ((((_e1229 * _e1285.x) + (_e1230 * _e1285.y)) + (_e1232 * _e1285.z)) * _e572.z));
        }
        let _e1297 = phi_23461_;
        let _e1298 = global_13;
        let _e1299 = global_14;
        let _e1300 = global_15;
        let _e1303 = cross(_e1298, _e1299);
        phi_23465_ = normalize(((mat3x3<f32>(cross(_e1299, _e1300), cross(_e1300, _e1298), _e1303) * _e1297) * select(1f, -1f, (dot(_e1303, _e1300) < 0f))));
    } else {
        phi_23466_ = _e1068;
        if _e1072 {
            let _e1311 = global_11;
            let _e1312 = _e1311.xyz;
            let _e1315 = (_e1312 - (_e1068 * dot(_e1068, _e1312)));
            phi_23467_ = _e1068;
            if (dot(_e1315, _e1315) > 0.000000000001f) {
                let _e1318 = normalize(_e1315);
                let _e1321 = global_11[3u];
                let _e1325 = textureSample(global_16, global_6, _e418);
                let _e1328 = global_9.member_6[2u];
                if (_e1328 > 0.5f) {
                    if (_e1328 > 1.5f) {
                        phi_23281_ = _e1325.xw;
                    } else {
                        phi_23281_ = _e1325.xy;
                    }
                    let _e1334 = phi_23281_;
                    let _e1336 = ((_e1334 * 2f) - vec2<f32>(1f, 1f));
                    phi_23282_ = vec3<f32>(_e1336.x, _e1336.y, sqrt(clamp((1f - dot(_e1336, _e1336)), 0f, 1f)));
                } else {
                    phi_23282_ = ((_e1325.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1348 = phi_23282_;
                let _e1351 = global_9.member_4[2u];
                let _e1353 = (_e1348.xy * _e1351);
                phi_23467_ = normalize((((_e1318 * _e1353.x) + ((cross(_e1068, _e1318) * select(1f, -1f, (_e1321 < 0f))) * _e1353.y)) + (_e1068 * _e1348.z)));
            }
            let _e1364 = phi_23467_;
            phi_23466_ = _e1364;
        }
        let _e1366 = phi_23466_;
        phi_23465_ = _e1366;
    }
    let _e1368 = phi_23465_;
    let _e1371 = global_9.member_5[3u];
    let _e1372 = (_e1371 > 0.5f);
    if _e1372 {
        let _e1375 = global_9.member_1[2u];
        phi_23462_ = clamp(_e1375, 0f, 1f);
    } else {
        phi_23462_ = 0f;
    }
    let _e1378 = phi_23462_;
    phi_5768_ = _e1372;
    if _e1372 {
        let _e1379 = global_24;
        phi_5768_ = !(_e1379);
    }
    let _e1382 = phi_5768_;
    phi_24347_ = _e1368;
    if (_e1382 && (_e1378 <= 0f)) {
        phi_24347_ = -(_e1368);
    }
    let _e1387 = phi_24347_;
    let _e1389 = global.member_4;
    let _e1391 = normalize(_e1389.xyz);
    let _e1393 = global.member_6;
    let _e1394 = _e1393.xyz;
    let _e1395 = global_18;
    let _e1396 = (_e1394 - _e1395);
    let _e1397 = normalize(_e1396);
    let _e1399 = normalize((_e1391 + _e1397));
    let _e1400 = global_24;
    let _e1402 = (_e1017 * select(-1f, 1f, _e1400));
    let _e1404 = global_29[0u];
    let _e1405 = (_e1404 > 0.5f);
    let _e1408 = global.member_5[3u];
    phi_24400_ = 1f;
    phi_24329_ = _e1015;
    if ((_e1408 > 0.5f) && _e1405) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1414 = global.member_21[0u];
                let _e1415 = i32(_e1414);
                let _e1417 = global.member_20;
                let _e1422 = global.member_20[3u];
                let _e1423 = (dot(_e1417.xyz, _e1395) + _e1422);
                phi_23468_ = 0i;
                local_67 = _e1423;
                local_68 = _e1423;
                loop {
                    let _e1425 = phi_23468_;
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
                    phi_8022_ = _e1427;
                    if _e1427 {
                        let _e1430 = global.member_16[_e1425];
                        phi_8022_ = (_e1423 > _e1430);
                    }
                    let _e1433 = phi_8022_;
                    if _e1433 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_23468_ = (_e1425 + 1i);
                    }
                }
                let _e1437 = local_48;
                let _e1439 = global.member_16[_e1437];
                if (_e1423 > _e1439) {
                    phi_23546_ = vec3<f32>(1f, 1f, 1f);
                    phi_23545_ = 1f;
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
                            phi_23470_ = _e1453;
                            break;
                        }
                        let _e1456 = global.member_14[0i];
                        let _e1459 = local_49;
                        let _e1461 = global.member_14[_e1459];
                        let _e1481 = global.member_25[3u];
                        phi_23470_ = max((_e1481 * (length(vec3<f32>(_e1461[0].x, _e1461[1].x, _e1461[2].x)) / length(vec3<f32>(_e1456[0].x, _e1456[1].x, _e1456[2].x)))), min(_e1481, 1f));
                        break;
                    }
                }
                let _e1486 = phi_23470_;
                let _e1489 = local_50;
                let _e1491 = global.member_18[_e1489];
                let _e1496 = (_e1395 + (_e1402 * (_e1491 * (1f + (_e1486 * _e1445)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1500 = local_51;
                        let _e1502 = global.member_14[_e1500];
                        let _e1507 = (_e1502 * vec4<f32>(_e1496.x, _e1496.y, _e1496.z, 1f));
                        let _e1509 = (_e1507.x < 0f);
                        phi_8212_ = _e1509;
                        if !(_e1509) {
                            phi_8212_ = (_e1507.x > 1f);
                        }
                        let _e1513 = phi_8212_;
                        phi_8219_ = _e1513;
                        if !(_e1513) {
                            phi_8219_ = (_e1507.y < 0f);
                        }
                        let _e1518 = phi_8219_;
                        phi_8226_ = _e1518;
                        if !(_e1518) {
                            phi_8226_ = (_e1507.y > 1f);
                        }
                        let _e1523 = phi_8226_;
                        if _e1523 {
                            phi_23488_ = 1f;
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
                                    let _e1571 = global.member_10[3u];
                                    let _e1579 = (fract((52.982918f * fract(dot((_e1567.xy + vec2((5.588238f * _e1571))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_23487_ = vec2<f32>(cos(_e1579), sin(_e1579));
                                    phi_23485_ = 0f;
                                    phi_23484_ = 0f;
                                    phi_23483_ = 0i;
                                    loop {
                                        let _e1586 = phi_23487_;
                                        let _e1588 = phi_23485_;
                                        let _e1590 = phi_23484_;
                                        let _e1592 = phi_23483_;
                                        local_56 = _e1590;
                                        local_57 = _e1588;
                                        if (_e1592 < _e1564) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1596 = ((f32(_e1592) + 0.5f) * (1f / f32(_e1564)));
                                            let _e1600 = (1f - (0.5f * _e1596));
                                            let _e1605 = clamp((_e1548 + ((_e1586 * sqrt(_e1596)) * (_e1551 * _e1486))), _e1560.xy, _e1560.zw);
                                            let _e1610 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1605.x, _e1605.y, _e1545).xy, _e1545);
                                            phi_23487_ = vec2<f32>(((_e1586.x * -0.7373688f) - (_e1586.y * 0.6754903f)), ((_e1586.x * 0.6754903f) + (_e1586.y * -0.7373688f)));
                                            phi_23485_ = (_e1588 + _e1600);
                                            phi_23484_ = (_e1590 + (_e1600 * _e1610));
                                            phi_23483_ = (_e1592 + 1i);
                                        }
                                    }
                                    let _e1625 = local_56;
                                    let _e1627 = local_57;
                                    phi_23486_ = (_e1625 / _e1627);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1632 = global.member_22[2u];
                                        let _e1633 = i32(_e1632);
                                        if (_e1633 <= 0i) {
                                            let _e1637 = clamp(_e1548, _e1560.xy, _e1560.zw);
                                            let _e1642 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1637.x, _e1637.y, _e1545).xy, _e1545);
                                            phi_23482_ = _e1642;
                                            break;
                                        }
                                        let _e1644 = ((_e1548 / _e1551) + vec2<f32>(0.5f, 0.5f));
                                        let _e1645 = floor(_e1644);
                                        let _e1646 = (_e1644 - _e1645);
                                        let _e1648 = (_e1633 == 1i);
                                        if _e1648 {
                                            let _e1649 = (_e1646 * 2f);
                                            local_43[0i] = (vec2<f32>(3f, 3f) - _e1649);
                                            local_43[1i] = (vec2<f32>(1f, 1f) + _e1649);
                                            let _e1655 = local_43[0i];
                                            local_44[0i] = (((vec2<f32>(2f, 2f) - _e1646) / _e1655) - vec2<f32>(1f, 1f));
                                            let _e1659 = local_43[1i];
                                            local_44[1i] = ((_e1646 / _e1659) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1663 = (_e1646 * 3f);
                                            local_43[0i] = (vec2<f32>(4f, 4f) - _e1663);
                                            local_43[1i] = vec2<f32>(7f, 7f);
                                            local_43[2i] = (vec2<f32>(1f, 1f) + _e1663);
                                            let _e1671 = local_43[0i];
                                            local_44[0i] = (((vec2<f32>(3f, 3f) - (_e1646 * 2f)) / _e1671) - vec2<f32>(2f, 2f));
                                            let _e1676 = local_43[1i];
                                            local_44[1i] = ((vec2<f32>(3f, 3f) + _e1646) / _e1676);
                                            let _e1679 = local_43[2i];
                                            local_44[2i] = ((_e1646 / _e1679) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1684 = select(3i, 2i, _e1648);
                                        phi_23475_ = 0f;
                                        phi_23472_ = 0i;
                                        loop {
                                            let _e1686 = phi_23475_;
                                            let _e1688 = phi_23472_;
                                            local_58 = _e1686;
                                            if (_e1688 < _e1684) {
                                                phi_23481_ = _e1686;
                                                phi_23478_ = 0i;
                                                loop {
                                                    let _e1691 = phi_23481_;
                                                    let _e1693 = phi_23478_;
                                                    local_127 = _e1691;
                                                    if (_e1693 < _e1684) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1697 = local_44[_e1693][0u];
                                                        let _e1700 = local_44[_e1688][1u];
                                                        let _e1706 = clamp((_e1551 * ((_e1645 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1697, _e1700))), _e1560.xy, _e1560.zw);
                                                        let _e1709 = local_43[_e1693][0u];
                                                        let _e1712 = local_43[_e1688][1u];
                                                        let _e1718 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1706.x, _e1706.y, _e1545).xy, _e1545);
                                                        phi_23481_ = (_e1691 + ((_e1709 * _e1712) * _e1718));
                                                        phi_23478_ = (_e1693 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8929 = local_127;
                                                phi_23475_ = _e8929;
                                                phi_23472_ = (_e1688 + 1i);
                                            }
                                        }
                                        let _e1724 = local_58;
                                        phi_23482_ = (_e1724 * select(0.0069444445f, 0.0625f, _e1648));
                                        break;
                                    }
                                }
                                let _e1727 = phi_23482_;
                                phi_23486_ = _e1727;
                                break;
                            }
                        }
                        let _e1729 = phi_23486_;
                        phi_23488_ = _e1729;
                        break;
                    }
                }
                let _e1731 = phi_23488_;
                local_45 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1733 = local_59;
                let _e1735 = local_45[_e1733];
                let _e1738 = local_60;
                let _e1740 = global.member_17[_e1738];
                phi_23543_ = _e1731;
                phi_23540_ = _e1735;
                if (_e1423 > _e1740) {
                    let _e1744 = ((_e1423 - _e1740) / (_e1439 - _e1740));
                    let _e1746 = local_61;
                    let _e1747 = (_e1746 + 1i);
                    if (_e1747 < _e1415) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1751 = local_62;
                                if _e1751 {
                                    let _e1754 = global.member_22[2u];
                                    phi_23499_ = _e1754;
                                    break;
                                }
                                let _e1757 = global.member_14[0i];
                                let _e1760 = global.member_14[_e1747];
                                let _e1780 = global.member_25[3u];
                                phi_23499_ = max((_e1780 * (length(vec3<f32>(_e1760[0].x, _e1760[1].x, _e1760[2].x)) / length(vec3<f32>(_e1757[0].x, _e1757[1].x, _e1757[2].x)))), min(_e1780, 1f));
                                break;
                            }
                        }
                        let _e1785 = phi_23499_;
                        let _e1788 = global.member_18[_e1747];
                        let _e1793 = (_e1395 + (_e1402 * (_e1788 * (1f + (_e1785 * _e1445)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1797 = global.member_14[_e1747];
                                let _e1802 = (_e1797 * vec4<f32>(_e1793.x, _e1793.y, _e1793.z, 1f));
                                let _e1804 = (_e1802.x < 0f);
                                phi_8698_ = _e1804;
                                if !(_e1804) {
                                    phi_8698_ = (_e1802.x > 1f);
                                }
                                let _e1808 = phi_8698_;
                                phi_8705_ = _e1808;
                                if !(_e1808) {
                                    phi_8705_ = (_e1802.y < 0f);
                                }
                                let _e1813 = phi_8705_;
                                phi_8712_ = _e1813;
                                if !(_e1813) {
                                    phi_8712_ = (_e1802.y > 1f);
                                }
                                let _e1818 = phi_8712_;
                                if _e1818 {
                                    phi_23518_ = 1f;
                                    break;
                                }
                                let _e1826 = global.member_23;
                                let _e1827 = _e1826.xy;
                                let _e1828 = (vec2<f32>(f32((_e1747 & 1i)), f32((_e1747 >> bitcast<u32>(1i)))) * _e1827);
                                let _e1833 = global.member_19[_e1747];
                                let _e1834 = (min(_e1802.z, 1f) - _e1833);
                                let _e1837 = (_e1828 + (_e1802.xy * _e1827));
                                let _e1839 = global.member_22;
                                let _e1840 = _e1839.xy;
                                let _e1841 = (_e1840 * 0.5f);
                                let _e1842 = (_e1828 + _e1841);
                                let _e1844 = ((_e1828 + _e1827) - _e1841);
                                let _e1849 = vec4<f32>(_e1842.x, _e1842.y, _e1844.x, _e1844.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1852 = local_63;
                                        let _e1853 = i32(_e1852);
                                        if (_e1853 > 0i) {
                                            let _e1856 = global_3;
                                            let _e1860 = global.member_10[3u];
                                            let _e1868 = (fract((52.982918f * fract(dot((_e1856.xy + vec2((5.588238f * _e1860))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_23517_ = vec2<f32>(cos(_e1868), sin(_e1868));
                                            phi_23515_ = 0f;
                                            phi_23514_ = 0f;
                                            phi_23513_ = 0i;
                                            loop {
                                                let _e1875 = phi_23517_;
                                                let _e1877 = phi_23515_;
                                                let _e1879 = phi_23514_;
                                                let _e1881 = phi_23513_;
                                                local_64 = _e1879;
                                                local_65 = _e1877;
                                                if (_e1881 < _e1853) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1885 = ((f32(_e1881) + 0.5f) * (1f / f32(_e1853)));
                                                    let _e1889 = (1f - (0.5f * _e1885));
                                                    let _e1894 = clamp((_e1837 + ((_e1875 * sqrt(_e1885)) * (_e1840 * _e1785))), _e1849.xy, _e1849.zw);
                                                    let _e1899 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1894.x, _e1894.y, _e1834).xy, _e1834);
                                                    phi_23517_ = vec2<f32>(((_e1875.x * -0.7373688f) - (_e1875.y * 0.6754903f)), ((_e1875.x * 0.6754903f) + (_e1875.y * -0.7373688f)));
                                                    phi_23515_ = (_e1877 + _e1889);
                                                    phi_23514_ = (_e1879 + (_e1889 * _e1899));
                                                    phi_23513_ = (_e1881 + 1i);
                                                }
                                            }
                                            let _e1914 = local_64;
                                            let _e1916 = local_65;
                                            phi_23516_ = (_e1914 / _e1916);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1921 = global.member_22[2u];
                                                let _e1922 = i32(_e1921);
                                                if (_e1922 <= 0i) {
                                                    let _e1926 = clamp(_e1837, _e1849.xy, _e1849.zw);
                                                    let _e1931 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1926.x, _e1926.y, _e1834).xy, _e1834);
                                                    phi_23512_ = _e1931;
                                                    break;
                                                }
                                                let _e1933 = ((_e1837 / _e1840) + vec2<f32>(0.5f, 0.5f));
                                                let _e1934 = floor(_e1933);
                                                let _e1935 = (_e1933 - _e1934);
                                                let _e1937 = (_e1922 == 1i);
                                                if _e1937 {
                                                    let _e1938 = (_e1935 * 2f);
                                                    local_41[0i] = (vec2<f32>(3f, 3f) - _e1938);
                                                    local_41[1i] = (vec2<f32>(1f, 1f) + _e1938);
                                                    let _e1944 = local_41[0i];
                                                    local_42[0i] = (((vec2<f32>(2f, 2f) - _e1935) / _e1944) - vec2<f32>(1f, 1f));
                                                    let _e1948 = local_41[1i];
                                                    local_42[1i] = ((_e1935 / _e1948) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1952 = (_e1935 * 3f);
                                                    local_41[0i] = (vec2<f32>(4f, 4f) - _e1952);
                                                    local_41[1i] = vec2<f32>(7f, 7f);
                                                    local_41[2i] = (vec2<f32>(1f, 1f) + _e1952);
                                                    let _e1960 = local_41[0i];
                                                    local_42[0i] = (((vec2<f32>(3f, 3f) - (_e1935 * 2f)) / _e1960) - vec2<f32>(2f, 2f));
                                                    let _e1965 = local_41[1i];
                                                    local_42[1i] = ((vec2<f32>(3f, 3f) + _e1935) / _e1965);
                                                    let _e1968 = local_41[2i];
                                                    local_42[2i] = ((_e1935 / _e1968) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1973 = select(3i, 2i, _e1937);
                                                phi_23505_ = 0f;
                                                phi_23502_ = 0i;
                                                loop {
                                                    let _e1975 = phi_23505_;
                                                    let _e1977 = phi_23502_;
                                                    local_66 = _e1975;
                                                    if (_e1977 < _e1973) {
                                                        phi_23511_ = _e1975;
                                                        phi_23508_ = 0i;
                                                        loop {
                                                            let _e1980 = phi_23511_;
                                                            let _e1982 = phi_23508_;
                                                            local_128 = _e1980;
                                                            if (_e1982 < _e1973) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1986 = local_42[_e1982][0u];
                                                                let _e1989 = local_42[_e1977][1u];
                                                                let _e1995 = clamp((_e1840 * ((_e1934 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1986, _e1989))), _e1849.xy, _e1849.zw);
                                                                let _e1998 = local_41[_e1982][0u];
                                                                let _e2001 = local_41[_e1977][1u];
                                                                let _e2007 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1995.x, _e1995.y, _e1834).xy, _e1834);
                                                                phi_23511_ = (_e1980 + ((_e1998 * _e2001) * _e2007));
                                                                phi_23508_ = (_e1982 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8954 = local_128;
                                                        phi_23505_ = _e8954;
                                                        phi_23502_ = (_e1977 + 1i);
                                                    }
                                                }
                                                let _e2013 = local_66;
                                                phi_23512_ = (_e2013 * select(0.0069444445f, 0.0625f, _e1937));
                                                break;
                                            }
                                        }
                                        let _e2016 = phi_23512_;
                                        phi_23516_ = _e2016;
                                        break;
                                    }
                                }
                                let _e2018 = phi_23516_;
                                phi_23518_ = _e2018;
                                break;
                            }
                        }
                        let _e2020 = phi_23518_;
                        local_46 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2023 = local_46[_e1747];
                        phi_23544_ = mix(_e1731, _e2020, _e1744);
                        phi_23541_ = mix(_e1735, _e2023, vec3(_e1744));
                    } else {
                        phi_23544_ = mix(_e1731, 1f, _e1744);
                        phi_23541_ = _e1735;
                    }
                    let _e2028 = phi_23544_;
                    let _e2030 = phi_23541_;
                    phi_23543_ = _e2028;
                    phi_23540_ = _e2030;
                }
                let _e2032 = phi_23543_;
                let _e2034 = phi_23540_;
                let _e2037 = global.member_22[3u];
                phi_23546_ = select(vec3<f32>(1f, 1f, 1f), _e2034, vec3((_e2037 > 0.5f)));
                phi_23545_ = _e2032;
                break;
            }
        }
        let _e2042 = phi_23546_;
        let _e2044 = phi_23545_;
        phi_24401_ = _e2044;
        if (_e2044 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2048 = smoothstep(0f, 0.1f, dot(_e1402, _e1391));
                    let _e2051 = global.member_21[1u];
                    if ((_e2051 < 0.5f) || (_e2048 <= 0f)) {
                        phi_23591_ = 1f;
                        break;
                    }
                    let _e2057 = global.member_24[3u];
                    let _e2058 = i32(_e2057);
                    let _e2059 = global_3;
                    let _e2061 = vec2<i32>(_e2059.xy);
                    let _e2071 = i32(_e2051);
                    let _e2073 = local_67;
                    phi_23576_ = 0f;
                    phi_23575_ = 0f;
                    phi_23574_ = -1i;
                    loop {
                        let _e2077 = phi_23576_;
                        let _e2079 = phi_23575_;
                        let _e2081 = phi_23574_;
                        local_69 = _e2079;
                        local_70 = _e2079;
                        local_71 = _e2077;
                        if (_e2081 <= 1i) {
                            phi_23586_ = _e2079;
                            phi_23582_ = _e2077;
                            phi_23577_ = -1i;
                            loop {
                                let _e2084 = phi_23586_;
                                let _e2086 = phi_23582_;
                                let _e2088 = phi_23577_;
                                local_129 = _e2086;
                                local_130 = _e2084;
                                if (_e2088 <= 1i) {
                                    let _e2091 = ((_e2061 >> bitcast<vec2<u32>>(vec2(_e2058))) + vec2<i32>(_e2088, _e2081));
                                    let _e2093 = (_e2091.x < 0i);
                                    phi_9195_ = _e2093;
                                    if !(_e2093) {
                                        phi_9195_ = (_e2091.y < 0i);
                                    }
                                    let _e2098 = phi_9195_;
                                    phi_9203_ = _e2098;
                                    if !(_e2098) {
                                        phi_9203_ = (_e2091.x >= _e2071);
                                    }
                                    let _e2102 = phi_9203_;
                                    if _e2102 {
                                        phi_25677_ = _e2084;
                                        phi_25676_ = _e2086;
                                        continue;
                                    }
                                    let _e2107 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2061) / vec2(f32((1i << bitcast<u32>(_e2058))))) - vec2<f32>(_e2091)))), vec2<f32>(0f, 0f));
                                    let _e2110 = (_e2107.x * _e2107.y);
                                    let _e2116 = global_4.member[((_e2091.y * _e2071) + _e2091.x)];
                                    let _e2117 = (_e2110 <= 0f);
                                    phi_9240_ = _e2117;
                                    if !(_e2117) {
                                        let _e2122 = local_68;
                                        phi_9240_ = (abs((bitcast<f32>((_e2116 & 4294967040u)) - _e2122)) > ((0.01f * _e2073) + 0.002f));
                                    }
                                    let _e2127 = phi_9240_;
                                    if _e2127 {
                                        phi_25677_ = _e2084;
                                        phi_25676_ = _e2086;
                                        continue;
                                    }
                                    phi_25677_ = (_e2084 + _e2110);
                                    phi_25676_ = (_e2086 + (_e2110 * f32((_e2116 & 255u))));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2134 = phi_25677_;
                                    let _e2136 = phi_25676_;
                                    phi_23586_ = _e2134;
                                    phi_23582_ = _e2136;
                                    phi_23577_ = (_e2088 + 1i);
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e8971 = local_129;
                            phi_23576_ = _e8971;
                            let _e8974 = local_130;
                            phi_23575_ = _e8974;
                            phi_23574_ = (_e2081 + 1i);
                        }
                    }
                    let _e2140 = local_69;
                    if (_e2140 <= 0f) {
                        phi_23591_ = 1f;
                        break;
                    }
                    let _e2143 = local_70;
                    let _e2146 = local_71;
                    phi_23591_ = mix(1f, (_e2146 / (255f * _e2143)), _e2048);
                    break;
                }
            }
            let _e2150 = phi_23591_;
            phi_24401_ = (_e2044 * _e2150);
        }
        let _e2153 = phi_24401_;
        phi_24400_ = _e2153;
        phi_24329_ = (_e1015 * _e2042);
    }
    let _e2156 = phi_24400_;
    let _e2158 = phi_24329_;
    let _e2160 = global.member_5;
    let _e2164 = global.member_4[3u];
    let _e2165 = (_e2160.xyz * _e2164);
    if (_e1020 > 0.5f) {
        phi_24022_ = 1f;
    } else {
        let _e2169 = global_9.member_4[3u];
        if _e422 {
            phi_23917_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e572.x > 0f) {
                let _e2174 = textureSampleGrad(global_28, global_6, _e570, _e568.xy, _e568.zw);
                phi_23917_ = (_e2174 * _e572.x);
            }
            let _e2177 = phi_23917_;
            phi_24019_ = _e2177;
            if (_e572.y > 0f) {
                let _e2182 = textureSampleGrad(global_28, global_6, _e566, _e564.xy, _e564.zw);
                phi_24019_ = (_e2177 + (_e2182 * _e572.y));
            }
            let _e2186 = phi_24019_;
            phi_24020_ = _e2186;
            if (_e572.z > 0f) {
                let _e2191 = textureSampleGrad(global_28, global_6, _e562, _e560.xy, _e560.zw);
                phi_24020_ = (_e2186 + (_e2191 * _e572.z));
            }
            let _e2195 = phi_24020_;
            phi_24021_ = _e2195;
        } else {
            let _e2196 = textureSample(global_28, global_6, _e418);
            phi_24021_ = _e2196;
        }
        let _e2198 = phi_24021_;
        phi_24022_ = (1f + (_e2169 * (_e2198.x - 1f)));
    }
    let _e2204 = phi_24022_;
    phi_24128_ = _e2204;
    if _e1021 {
        let _e2207 = global_9.member_4[3u];
        if _e422 {
            phi_24047_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e572.x > 0f) {
                let _e2212 = textureSampleGrad(global_30, global_6, _e570, _e568.xy, _e568.zw);
                phi_24047_ = (_e2212 * _e572.x);
            }
            let _e2215 = phi_24047_;
            phi_24059_ = _e2215;
            if (_e572.y > 0f) {
                let _e2220 = textureSampleGrad(global_30, global_6, _e566, _e564.xy, _e564.zw);
                phi_24059_ = (_e2215 + (_e2220 * _e572.y));
            }
            let _e2224 = phi_24059_;
            phi_24060_ = _e2224;
            if (_e572.z > 0f) {
                let _e2229 = textureSampleGrad(global_30, global_6, _e562, _e560.xy, _e560.zw);
                phi_24060_ = (_e2224 + (_e2229 * _e572.z));
            }
            let _e2233 = phi_24060_;
            phi_24061_ = _e2233;
        } else {
            let _e2234 = textureSample(global_30, global_6, _e418);
            phi_24061_ = _e2234;
        }
        let _e2236 = phi_24061_;
        phi_24128_ = ((1f + (_e2207 * (_e2236.x - 1f))) * _e1064.w);
    }
    let _e2244 = phi_24128_;
    let _e2246 = global_11[3u];
    let _e2247 = abs(_e2246);
    phi_24415_ = _e2244;
    if (_e2247 > 0f) {
        phi_24415_ = (_e2244 * min(_e2247, 1f));
    }
    let _e2252 = phi_24415_;
    if !(_e1372) {
        let _e2254 = dot(_e1387, _e1391);
        let _e2261 = global_9.member_1[3u];
        let _e2265 = global_9.member_1[2u];
        let _e2272 = global.member_29[0u];
        if (_e2272 > 0.5f) {
            let _e2275 = global.member_29;
            let _e2282 = ((_e2275.z * _e1387.x) - (_e2275.w * _e1387.z));
            let _e2286 = ((_e2275.w * _e1387.x) + (_e2275.z * _e1387.z));
            let _e2290 = (1.092548f * _e2282);
            local_40 = array<f32, 9>(0.282095f, (0.488603f * _e1387.y), (0.488603f * _e2286), (0.488603f * _e2282), (_e2290 * _e1387.y), ((1.092548f * _e1387.y) * _e2286), (0.315392f * (((3f * _e2286) * _e2286) - 1f)), (_e2290 * _e2286), (0.546274f * ((_e2282 * _e2282) - (_e1387.y * _e1387.y))));
            phi_25115_ = vec3<f32>(0f, 0f, 0f);
            phi_25114_ = 0i;
            loop {
                let _e2305 = phi_25115_;
                let _e2307 = phi_25114_;
                local_72 = _e2305;
                if (_e2307 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2311 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2307, 0i)), 0i);
                    let _e2314 = local_40[_e2307];
                    phi_25115_ = (_e2305 + (_e2311.xyz * _e2314));
                    phi_25114_ = (_e2307 + 1i);
                }
            }
            let _e2319 = local_72;
            let _e2323 = global.member_29[1u];
            phi_25116_ = (max(_e2319, vec3<f32>(0f, 0f, 0f)) * _e2323);
        } else {
            let _e2326 = global.member_9;
            let _e2329 = global.member_8;
            let _e2338 = global.member_8[3u];
            phi_25116_ = (mix(_e2326.xyz, _e2329.xyz, vec3(((_e1387.y * 0.5f) + 0.5f))) * _e2338);
        }
        let _e2341 = phi_25116_;
        let _e2347 = ((_e2158 * ((_e2341 * _e2252) + ((_e2165 * max(_e2254, 0f)) * _e2156))) + ((_e2165 * ((pow(max(dot(_e1387, _e1399), 0f), _e2261) * _e2265) * step(0f, _e2254))) * _e2156));
        let _e2350 = global.member_13[3u];
        phi_25125_ = _e2347;
        if (_e2350 > 0.5f) {
            let _e2353 = global.member_11;
            let _e2358 = global.member_11[3u];
            let _e2360 = global_3;
            let _e2361 = _e2360.xy;
            let _e2363 = global.member_12;
            let _e2368 = global.member_13;
            let _e2371 = clamp(floor((_e2361 * _e2363.xy)), vec2<f32>(0f, 0f), (_e2368.xy - vec2<f32>(1f, 1f)));
            let _e2376 = global.member_12[2u];
            let _e2380 = global.member_12[3u];
            let _e2385 = global.member_13[2u];
            let _e2390 = global.member_13[1u];
            let _e2396 = global.member_13[0u];
            let _e2400 = u32(((((clamp(floor(((log2(max((dot(_e2353.xyz, _e1395) + _e2358), 0.000001f)) * _e2376) + _e2380)), 0f, (_e2385 - 1f)) * _e2390) + _e2371.y) * _e2396) + _e2371.x));
            let _e2407 = global_21.member[(_e2400 >> bitcast<u32>(2i))][(_e2400 & 3u)];
            let _e2408 = (_e2407 & 65535u);
            phi_25126_ = _e2347;
            phi_25123_ = _e2408;
            loop {
                let _e2412 = phi_25126_;
                let _e2414 = phi_25123_;
                local_134 = _e2412;
                if (_e2414 < (_e2408 + (_e2407 >> bitcast<u32>(16i)))) {
                    let _e2417 = (_e2414 / 3u);
                    let _e2424 = global_22.member[(_e2417 >> bitcast<u32>(2i))][(_e2417 & 3u)];
                    let _e2430 = ((_e2424 >> bitcast<u32>(((_e2414 - (_e2417 * 3u)) * 10u))) & 1023u);
                    let _e2433 = global_17.member[_e2430];
                    let _e2435 = (_e2433.xyz - _e1395);
                    let _e2436 = dot(_e2435, _e2435);
                    let _e2438 = (_e2436 * _e2433.w);
                    let _e2441 = clamp((1f - (_e2438 * _e2438)), 0f, 1f);
                    let _e2444 = (_e2435 * inverseSqrt(max(_e2436, 0.00000001f)));
                    let _e2447 = global_19.member[_e2430];
                    let _e2450 = global_20.member[_e2430];
                    let _e2458 = clamp(((dot(-(_e2444), _e2450.xyz) * _e2447.w) + _e2450.w), 0f, 1f);
                    let _e2465 = (_e2447.xyz * ((((_e2441 * _e2441) * _e2458) * _e2458) / max(_e2436, 0.0001f)));
                    phi_25627_ = _e2465;
                    if _e1405 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2469 = global.member_21[2u];
                                let _e2470 = u32(_e2469);
                                if (_e2430 < _e2470) {
                                    let _e2474 = global.member_26[_e2430];
                                    let _e2477 = global.member_15[_e2430];
                                    let _e2486 = (_e2474.z * max((_e2477 * vec4<f32>(_e1395.x, _e1395.y, _e1395.z, 1f)).w, 0f));
                                    let _e2489 = global.member_25[0u];
                                    let _e2495 = global.member_25[1u];
                                    let _e2498 = ((_e1395 + (_e1402 * (_e2486 * _e2489))) + (_e2444 * (_e2486 * _e2495)));
                                    let _e2503 = (_e2477 * vec4<f32>(_e2498.x, _e2498.y, _e2498.z, 1f));
                                    if (_e2503.w <= 0f) {
                                        phi_25561_ = 1f;
                                        break;
                                    }
                                    let _e2508 = (_e2503.xyz / vec3(_e2503.w));
                                    let _e2510 = (_e2508.x < 0f);
                                    phi_9796_ = _e2510;
                                    if !(_e2510) {
                                        phi_9796_ = (_e2508.x > 1f);
                                    }
                                    let _e2514 = phi_9796_;
                                    phi_9803_ = _e2514;
                                    if !(_e2514) {
                                        phi_9803_ = (_e2508.y < 0f);
                                    }
                                    let _e2519 = phi_9803_;
                                    phi_9810_ = _e2519;
                                    if !(_e2519) {
                                        phi_9810_ = (_e2508.y > 1f);
                                    }
                                    let _e2524 = phi_9810_;
                                    phi_9817_ = _e2524;
                                    if !(_e2524) {
                                        phi_9817_ = (_e2508.z > 1f);
                                    }
                                    let _e2529 = phi_9817_;
                                    if _e2529 {
                                        phi_25561_ = 1f;
                                        break;
                                    }
                                    let _e2532 = _e2474.xy;
                                    let _e2534 = global.member_23;
                                    let _e2535 = _e2534.zw;
                                    let _e2538 = global.member_25[3u];
                                    let _e2540 = (_e2532 + (_e2508.xy * _e2535));
                                    let _e2542 = global.member_22;
                                    let _e2543 = _e2542.xy;
                                    let _e2544 = (_e2543 * 0.5f);
                                    let _e2545 = (_e2532 + _e2544);
                                    let _e2547 = ((_e2532 + _e2535) - _e2544);
                                    let _e2552 = vec4<f32>(_e2545.x, _e2545.y, _e2547.x, _e2547.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2556 = global.member_25[2u];
                                            let _e2557 = i32(_e2556);
                                            if (_e2557 > 0i) {
                                                let _e2562 = global.member_10[3u];
                                                let _e2570 = (fract((52.982918f * fract(dot((_e2361 + vec2((5.588238f * _e2562))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_25560_ = vec2<f32>(cos(_e2570), sin(_e2570));
                                                phi_25558_ = 0f;
                                                phi_25557_ = 0f;
                                                phi_25556_ = 0i;
                                                loop {
                                                    let _e2577 = phi_25560_;
                                                    let _e2579 = phi_25558_;
                                                    let _e2581 = phi_25557_;
                                                    let _e2583 = phi_25556_;
                                                    local_73 = _e2581;
                                                    local_74 = _e2579;
                                                    if (_e2583 < _e2557) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2587 = ((f32(_e2583) + 0.5f) * (1f / f32(_e2557)));
                                                        let _e2591 = (1f - (0.5f * _e2587));
                                                        let _e2596 = clamp((_e2540 + ((_e2577 * sqrt(_e2587)) * (_e2543 * _e2538))), _e2552.xy, _e2552.zw);
                                                        let _e2601 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2596.x, _e2596.y, _e2508.z).xy, _e2508.z);
                                                        phi_25560_ = vec2<f32>(((_e2577.x * -0.7373688f) - (_e2577.y * 0.6754903f)), ((_e2577.x * 0.6754903f) + (_e2577.y * -0.7373688f)));
                                                        phi_25558_ = (_e2579 + _e2591);
                                                        phi_25557_ = (_e2581 + (_e2591 * _e2601));
                                                        phi_25556_ = (_e2583 + 1i);
                                                    }
                                                }
                                                let _e2616 = local_73;
                                                let _e2618 = local_74;
                                                phi_25559_ = (_e2616 / _e2618);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2623 = global.member_22[2u];
                                                    let _e2624 = i32(_e2623);
                                                    if (_e2624 <= 0i) {
                                                        let _e2628 = clamp(_e2540, _e2552.xy, _e2552.zw);
                                                        let _e2633 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2628.x, _e2628.y, _e2508.z).xy, _e2508.z);
                                                        phi_25555_ = _e2633;
                                                        break;
                                                    }
                                                    let _e2635 = ((_e2540 / _e2543) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2636 = floor(_e2635);
                                                    let _e2637 = (_e2635 - _e2636);
                                                    let _e2639 = (_e2624 == 1i);
                                                    if _e2639 {
                                                        let _e2640 = (_e2637 * 2f);
                                                        local_36[0i] = (vec2<f32>(3f, 3f) - _e2640);
                                                        local_36[1i] = (vec2<f32>(1f, 1f) + _e2640);
                                                        let _e2646 = local_36[0i];
                                                        local_37[0i] = (((vec2<f32>(2f, 2f) - _e2637) / _e2646) - vec2<f32>(1f, 1f));
                                                        let _e2650 = local_36[1i];
                                                        local_37[1i] = ((_e2637 / _e2650) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2654 = (_e2637 * 3f);
                                                        local_36[0i] = (vec2<f32>(4f, 4f) - _e2654);
                                                        local_36[1i] = vec2<f32>(7f, 7f);
                                                        local_36[2i] = (vec2<f32>(1f, 1f) + _e2654);
                                                        let _e2662 = local_36[0i];
                                                        local_37[0i] = (((vec2<f32>(3f, 3f) - (_e2637 * 2f)) / _e2662) - vec2<f32>(2f, 2f));
                                                        let _e2667 = local_36[1i];
                                                        local_37[1i] = ((vec2<f32>(3f, 3f) + _e2637) / _e2667);
                                                        let _e2670 = local_36[2i];
                                                        local_37[2i] = ((_e2637 / _e2670) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2675 = select(3i, 2i, _e2639);
                                                    phi_25548_ = 0f;
                                                    phi_25545_ = 0i;
                                                    loop {
                                                        let _e2677 = phi_25548_;
                                                        let _e2679 = phi_25545_;
                                                        local_75 = _e2677;
                                                        if (_e2679 < _e2675) {
                                                            phi_25554_ = _e2677;
                                                            phi_25551_ = 0i;
                                                            loop {
                                                                let _e2682 = phi_25554_;
                                                                let _e2684 = phi_25551_;
                                                                local_132 = _e2682;
                                                                if (_e2684 < _e2675) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2688 = local_37[_e2684][0u];
                                                                    let _e2691 = local_37[_e2679][1u];
                                                                    let _e2697 = clamp((_e2543 * ((_e2636 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2688, _e2691))), _e2552.xy, _e2552.zw);
                                                                    let _e2700 = local_36[_e2684][0u];
                                                                    let _e2703 = local_36[_e2679][1u];
                                                                    let _e2709 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2697.x, _e2697.y, _e2508.z).xy, _e2508.z);
                                                                    phi_25554_ = (_e2682 + ((_e2700 * _e2703) * _e2709));
                                                                    phi_25551_ = (_e2684 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9023 = local_132;
                                                            phi_25548_ = _e9023;
                                                            phi_25545_ = (_e2679 + 1i);
                                                        }
                                                    }
                                                    let _e2715 = local_75;
                                                    phi_25555_ = (_e2715 * select(0.0069444445f, 0.0625f, _e2639));
                                                    break;
                                                }
                                            }
                                            let _e2718 = phi_25555_;
                                            phi_25559_ = _e2718;
                                            break;
                                        }
                                    }
                                    let _e2720 = phi_25559_;
                                    phi_25561_ = _e2720;
                                    break;
                                }
                                let _e2721 = (_e2430 - _e2470);
                                let _e2724 = global.member_21[3u];
                                if (_e2721 >= u32(_e2724)) {
                                    phi_25561_ = 1f;
                                    break;
                                }
                                let _e2729 = global.member_27[_e2721];
                                let _e2732 = global.member_28[_e2721];
                                let _e2734 = _e2729.xyz;
                                let _e2737 = (_e2729.w * length((_e1395 - _e2734)));
                                let _e2740 = global.member_25[0u];
                                let _e2746 = global.member_25[1u];
                                let _e2750 = (((_e1395 + (_e1402 * (_e2737 * _e2740))) + (_e2444 * (_e2737 * _e2746))) - _e2734);
                                let _e2751 = abs(_e2750);
                                let _e2754 = (_e2751.x >= _e2751.y);
                                phi_9889_ = _e2754;
                                if _e2754 {
                                    phi_9889_ = (_e2751.x >= _e2751.z);
                                }
                                let _e2758 = phi_9889_;
                                if _e2758 {
                                    phi_25527_ = select(1i, 0i, (_e2750.x > 0f));
                                    phi_25525_ = _e2751.x;
                                } else {
                                    let _e2763 = (_e2751.y >= _e2751.z);
                                    if _e2763 {
                                        phi_25528_ = select(3i, 2i, (_e2750.y > 0f));
                                    } else {
                                        phi_25528_ = select(5i, 4i, (_e2750.z > 0f));
                                    }
                                    let _e2771 = phi_25528_;
                                    phi_25527_ = _e2771;
                                    phi_25525_ = select(_e2751.z, _e2751.y, _e2763);
                                }
                                let _e2774 = phi_25527_;
                                let _e2776 = phi_25525_;
                                if (_e2776 <= 0f) {
                                    phi_25561_ = 1f;
                                    break;
                                }
                                local_38 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2779 = local_38[_e2774];
                                local_39 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2782 = local_39[_e2774];
                                let _e2787 = global.member_24[2u];
                                let _e2790 = (vec2<f32>(dot(_e2750, _e2779), dot(_e2750, _e2782)) / vec2((_e2776 * _e2787)));
                                let _e2794 = (_e2732.z + (_e2732.w / _e2776));
                                if (_e2794 > 1f) {
                                    phi_25561_ = 1f;
                                    break;
                                }
                                let _e2809 = global.member_24;
                                let _e2810 = _e2809.xy;
                                let _e2812 = (_e2732.xy + (vec2<f32>(f32((_e2774 - (i32(floor((f32(_e2774) / f32(3i)))) * 3i))), f32((_e2774 / 3i))) * _e2810));
                                let _e2822 = global.member_25[3u];
                                let _e2824 = (_e2812 + (vec2<f32>((0.5f + (0.5f * _e2790.x)), (0.5f - (0.5f * _e2790.y))) * _e2810));
                                let _e2826 = global.member_22;
                                let _e2827 = _e2826.xy;
                                let _e2828 = (_e2827 * 0.5f);
                                let _e2829 = (_e2812 + _e2828);
                                let _e2831 = ((_e2812 + _e2810) - _e2828);
                                let _e2836 = vec4<f32>(_e2829.x, _e2829.y, _e2831.x, _e2831.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2840 = global.member_25[2u];
                                        let _e2841 = i32(_e2840);
                                        if (_e2841 > 0i) {
                                            let _e2846 = global.member_10[3u];
                                            let _e2854 = (fract((52.982918f * fract(dot((_e2361 + vec2((5.588238f * _e2846))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_25544_ = vec2<f32>(cos(_e2854), sin(_e2854));
                                            phi_25542_ = 0f;
                                            phi_25541_ = 0f;
                                            phi_25540_ = 0i;
                                            loop {
                                                let _e2861 = phi_25544_;
                                                let _e2863 = phi_25542_;
                                                let _e2865 = phi_25541_;
                                                let _e2867 = phi_25540_;
                                                local_76 = _e2865;
                                                local_77 = _e2863;
                                                if (_e2867 < _e2841) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2871 = ((f32(_e2867) + 0.5f) * (1f / f32(_e2841)));
                                                    let _e2875 = (1f - (0.5f * _e2871));
                                                    let _e2880 = clamp((_e2824 + ((_e2861 * sqrt(_e2871)) * (_e2827 * _e2822))), _e2836.xy, _e2836.zw);
                                                    let _e2885 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2880.x, _e2880.y, _e2794).xy, _e2794);
                                                    phi_25544_ = vec2<f32>(((_e2861.x * -0.7373688f) - (_e2861.y * 0.6754903f)), ((_e2861.x * 0.6754903f) + (_e2861.y * -0.7373688f)));
                                                    phi_25542_ = (_e2863 + _e2875);
                                                    phi_25541_ = (_e2865 + (_e2875 * _e2885));
                                                    phi_25540_ = (_e2867 + 1i);
                                                }
                                            }
                                            let _e2900 = local_76;
                                            let _e2902 = local_77;
                                            phi_25543_ = (_e2900 / _e2902);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2907 = global.member_22[2u];
                                                let _e2908 = i32(_e2907);
                                                if (_e2908 <= 0i) {
                                                    let _e2912 = clamp(_e2824, _e2836.xy, _e2836.zw);
                                                    let _e2917 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2912.x, _e2912.y, _e2794).xy, _e2794);
                                                    phi_25539_ = _e2917;
                                                    break;
                                                }
                                                let _e2919 = ((_e2824 / _e2827) + vec2<f32>(0.5f, 0.5f));
                                                let _e2920 = floor(_e2919);
                                                let _e2921 = (_e2919 - _e2920);
                                                let _e2923 = (_e2908 == 1i);
                                                if _e2923 {
                                                    let _e2924 = (_e2921 * 2f);
                                                    local_34[0i] = (vec2<f32>(3f, 3f) - _e2924);
                                                    local_34[1i] = (vec2<f32>(1f, 1f) + _e2924);
                                                    let _e2930 = local_34[0i];
                                                    local_35[0i] = (((vec2<f32>(2f, 2f) - _e2921) / _e2930) - vec2<f32>(1f, 1f));
                                                    let _e2934 = local_34[1i];
                                                    local_35[1i] = ((_e2921 / _e2934) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2938 = (_e2921 * 3f);
                                                    local_34[0i] = (vec2<f32>(4f, 4f) - _e2938);
                                                    local_34[1i] = vec2<f32>(7f, 7f);
                                                    local_34[2i] = (vec2<f32>(1f, 1f) + _e2938);
                                                    let _e2946 = local_34[0i];
                                                    local_35[0i] = (((vec2<f32>(3f, 3f) - (_e2921 * 2f)) / _e2946) - vec2<f32>(2f, 2f));
                                                    let _e2951 = local_34[1i];
                                                    local_35[1i] = ((vec2<f32>(3f, 3f) + _e2921) / _e2951);
                                                    let _e2954 = local_34[2i];
                                                    local_35[2i] = ((_e2921 / _e2954) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2959 = select(3i, 2i, _e2923);
                                                phi_25532_ = 0f;
                                                phi_25529_ = 0i;
                                                loop {
                                                    let _e2961 = phi_25532_;
                                                    let _e2963 = phi_25529_;
                                                    local_78 = _e2961;
                                                    if (_e2963 < _e2959) {
                                                        phi_25538_ = _e2961;
                                                        phi_25535_ = 0i;
                                                        loop {
                                                            let _e2966 = phi_25538_;
                                                            let _e2968 = phi_25535_;
                                                            local_133 = _e2966;
                                                            if (_e2968 < _e2959) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2972 = local_35[_e2968][0u];
                                                                let _e2975 = local_35[_e2963][1u];
                                                                let _e2981 = clamp((_e2827 * ((_e2920 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2972, _e2975))), _e2836.xy, _e2836.zw);
                                                                let _e2984 = local_34[_e2968][0u];
                                                                let _e2987 = local_34[_e2963][1u];
                                                                let _e2993 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2981.x, _e2981.y, _e2794).xy, _e2794);
                                                                phi_25538_ = (_e2966 + ((_e2984 * _e2987) * _e2993));
                                                                phi_25535_ = (_e2968 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9042 = local_133;
                                                        phi_25532_ = _e9042;
                                                        phi_25529_ = (_e2963 + 1i);
                                                    }
                                                }
                                                let _e2999 = local_78;
                                                phi_25539_ = (_e2999 * select(0.0069444445f, 0.0625f, _e2923));
                                                break;
                                            }
                                        }
                                        let _e3002 = phi_25539_;
                                        phi_25543_ = _e3002;
                                        break;
                                    }
                                }
                                let _e3004 = phi_25543_;
                                phi_25561_ = _e3004;
                                break;
                            }
                        }
                        let _e3006 = phi_25561_;
                        phi_25627_ = (_e2465 * _e3006);
                    }
                    let _e3009 = phi_25627_;
                    let _e3010 = dot(_e1387, _e2444);
                    local_131 = (_e2412 + (((_e2158 * max(_e3010, 0f)) * _e3009) + (_e3009 * ((pow(max(dot(_e1387, normalize((_e2444 + _e1397))), 0f), _e2261) * _e2265) * step(0f, _e3010)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9009 = local_131;
                    phi_25126_ = _e9009;
                    phi_25123_ = (_e2414 + bitcast<u32>(1i));
                }
            }
            let _e9053 = local_134;
            phi_25125_ = _e9053;
        }
        let _e3028 = phi_25125_;
        phi_25282_ = vec3<f32>(0f, 0f, 0f);
        phi_25124_ = _e3028;
    } else {
        if _e422 {
            phi_24158_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e572.x > 0f) {
                let _e3033 = textureSampleGrad(global_30, global_6, _e570, _e568.xy, _e568.zw);
                phi_24158_ = (_e3033 * _e572.x);
            }
            let _e3036 = phi_24158_;
            phi_24172_ = _e3036;
            if (_e572.y > 0f) {
                let _e3041 = textureSampleGrad(global_30, global_6, _e566, _e564.xy, _e564.zw);
                phi_24172_ = (_e3036 + (_e3041 * _e572.y));
            }
            let _e3045 = phi_24172_;
            phi_24173_ = _e3045;
            if (_e572.z > 0f) {
                let _e3050 = textureSampleGrad(global_30, global_6, _e562, _e560.xy, _e560.zw);
                phi_24173_ = (_e3045 + (_e3050 * _e572.z));
            }
            let _e3054 = phi_24173_;
            phi_24174_ = _e3054;
        } else {
            let _e3055 = textureSample(global_30, global_6, _e418);
            phi_24174_ = _e3055;
        }
        let _e3057 = phi_24174_;
        let _e3060 = global_9.member_4[0u];
        let _e3063 = clamp((_e3060 * _e3057.z), 0f, 1f);
        let _e3066 = global_9.member_4[1u];
        let _e3069 = clamp((_e3066 * _e3057.y), 0.045f, 1f);
        phi_24417_ = _e3063;
        phi_24416_ = _e3069;
        if (_e1013 > 0f) {
            phi_24417_ = mix(_e3063, _e1011.y, _e1013);
            phi_24416_ = mix(_e3069, max(_e1011.x, 0.045f), _e1013);
        }
        let _e3077 = phi_24417_;
        let _e3079 = phi_24416_;
        let _e3082 = global_23.member_1[2u];
        if (_e3082 > 0.5f) {
            let _e3085 = ((_e404 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e3086 = length(_e3085);
            let _e3089 = global_23.member_4[3u];
            let _e3092 = global_23.member_5[3u];
            let _e3093 = (_e3086 > 1f);
            if _e3093 {
                phi_25016_ = (_e3085 / vec2(_e3086));
            } else {
                phi_25016_ = _e3085;
            }
            let _e3097 = phi_25016_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e3101 = asin(min(length(_e3097), 1f));
                    let _e3103 = asin(clamp(_e3089, 0.05f, 0.95f));
                    let _e3105 = min((_e3101 / _e3103), 1f);
                    let _e3107 = (1f - (_e3105 * _e3105));
                    let _e3113 = atan2(_e3097.y, (_e3097.x + 0.000000001f));
                    let _e3114 = sin(_e3101);
                    let _e3115 = cos(_e3113);
                    let _e3117 = sin(_e3113);
                    let _e3119 = cos(_e3101);
                    let _e3120 = vec3<f32>((_e3114 * _e3115), (_e3114 * _e3117), _e3119);
                    let _e3121 = (1f + ((0.08f * _e3107) * _e3107));
                    let _e3122 = (_e3120 * _e3121);
                    local_79 = _e3122;
                    local_80 = _e3122;
                    local_81 = _e3122;
                    local_82 = _e3122;
                    if (_e3101 >= _e3103) {
                        phi_25017_ = _e3120;
                        break;
                    }
                    phi_25017_ = normalize((_e3120 + ((vec3<f32>((_e3119 * _e3115), (_e3119 * _e3117), -(_e3114)) * (((0.32f * _e3105) * _e3107) / _e3103)) / vec3(_e3121))));
                    break;
                }
            }
            let _e3137 = phi_25017_;
            phi_25018_ = _e3137;
            if _e3093 {
                phi_25018_ = vec3<f32>(_e3137.x, _e3137.y, -(_e3137.z));
            }
            let _e3144 = phi_25018_;
            let _e3145 = global_11;
            let _e3146 = _e3145.xyz;
            if (dot(_e3146, _e3146) < 0.000000000001f) {
                let _e3151 = normalize((cross(_e1402, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_25023_ = _e1402;
                phi_25022_ = _e3151;
                phi_25021_ = cross(_e3151, _e1402);
            } else {
                let _e3153 = normalize(_e3146);
                let _e3156 = (_e1402 - (_e3153 * _e3144.x));
                let _e3157 = length(_e3156);
                let _e3158 = _e3144.yz;
                let _e3162 = (_e3158 / vec2(max(length(_e3158), 0.000001f)));
                if (_e3157 > 0.000001f) {
                    phi_25019_ = (_e3156 / vec3(_e3157));
                } else {
                    phi_25019_ = _e1402;
                }
                let _e3167 = phi_25019_;
                let _e3168 = cross(_e3153, _e3167);
                phi_25023_ = ((_e3167 * _e3162.y) + (_e3168 * _e3162.x));
                phi_25022_ = ((_e3167 * _e3162.x) - (_e3168 * _e3162.y));
                phi_25021_ = _e3153;
            }
            let _e3178 = phi_25023_;
            let _e3180 = phi_25022_;
            let _e3182 = phi_25021_;
            let _e3189 = global_23.member_6[2u];
            let _e3190 = (1.08f - _e3189);
            let _e3191 = (_e3086 < 1f);
            phi_11001_ = _e3191;
            if _e3191 {
                let _e3193 = local_79;
                phi_11001_ = (_e3193.z > _e3190);
            }
            let _e3197 = phi_11001_;
            if _e3197 {
                let _e3199 = refract(-(vec3<f32>(dot(_e1397, _e3182), dot(_e1397, _e3180), dot(_e1397, _e3178))), _e3144, 0.74850297f);
                phi_25027_ = _e3085;
                if (_e3199.z < -0.001f) {
                    let _e3203 = local_80;
                    let _e3209 = local_82;
                    phi_25027_ = (_e3203.xy + (_e3199.xy * ((_e3190 - _e3209.z) / _e3199.z)));
                }
                let _e3216 = phi_25027_;
                let _e3219 = length(_e3216);
                let _e3220 = smoothstep((_e3089 - 0.035f), (_e3089 + 0.015f), _e3219);
                let _e3222 = global_23.member_4;
                let _e3223 = _e3222.xyz;
                let _e3224 = (_e3219 / _e3089);
                let _e3228 = atan2(_e3216.y, (_e3216.x + 0.000000001f));
                let _e3231 = vec2<f32>(cos(_e3228), sin(_e3228));
                let _e3232 = (_e3231 * 26f);
                let _e3236 = vec3<f32>(_e3232.x, _e3232.y, (_e3224 * 2.2f));
                let _e3237 = floor(_e3236);
                let _e3238 = (_e3236 - _e3237);
                let _e3242 = ((_e3238 * _e3238) * (vec3<f32>(3f, 3f, 3f) - (_e3238 * 2f)));
                let _e3244 = bitcast<vec3<u32>>(vec3<i32>(_e3237));
                let _e3253 = ((((_e3244.x * 1597334677u) ^ (_e3244.y * 3812015801u)) ^ (_e3244.z * 2798796415u)) * 1597334677u);
                let _e3262 = bitcast<vec3<u32>>(vec3<i32>((_e3237 + vec3<f32>(1f, 0f, 0f))));
                let _e3271 = ((((_e3262.x * 1597334677u) ^ (_e3262.y * 3812015801u)) ^ (_e3262.z * 2798796415u)) * 1597334677u);
                let _e3282 = bitcast<vec3<u32>>(vec3<i32>((_e3237 + vec3<f32>(0f, 1f, 0f))));
                let _e3291 = ((((_e3282.x * 1597334677u) ^ (_e3282.y * 3812015801u)) ^ (_e3282.z * 2798796415u)) * 1597334677u);
                let _e3300 = bitcast<vec3<u32>>(vec3<i32>((_e3237 + vec3<f32>(1f, 1f, 0f))));
                let _e3309 = ((((_e3300.x * 1597334677u) ^ (_e3300.y * 3812015801u)) ^ (_e3300.z * 2798796415u)) * 1597334677u);
                let _e3321 = bitcast<vec3<u32>>(vec3<i32>((_e3237 + vec3<f32>(0f, 0f, 1f))));
                let _e3330 = ((((_e3321.x * 1597334677u) ^ (_e3321.y * 3812015801u)) ^ (_e3321.z * 2798796415u)) * 1597334677u);
                let _e3339 = bitcast<vec3<u32>>(vec3<i32>((_e3237 + vec3<f32>(1f, 0f, 1f))));
                let _e3348 = ((((_e3339.x * 1597334677u) ^ (_e3339.y * 3812015801u)) ^ (_e3339.z * 2798796415u)) * 1597334677u);
                let _e3358 = bitcast<vec3<u32>>(vec3<i32>((_e3237 + vec3<f32>(0f, 1f, 1f))));
                let _e3367 = ((((_e3358.x * 1597334677u) ^ (_e3358.y * 3812015801u)) ^ (_e3358.z * 2798796415u)) * 1597334677u);
                let _e3376 = bitcast<vec3<u32>>(vec3<i32>((_e3237 + vec3<f32>(1f, 1f, 1f))));
                let _e3385 = ((((_e3376.x * 1597334677u) ^ (_e3376.y * 3812015801u)) ^ (_e3376.z * 2798796415u)) * 1597334677u);
                let _e3397 = (_e3231 * 61f);
                let _e3402 = vec3<f32>(_e3397.x, _e3397.y, ((_e3224 * 4f) + 7f));
                let _e3403 = floor(_e3402);
                let _e3404 = (_e3402 - _e3403);
                let _e3408 = ((_e3404 * _e3404) * (vec3<f32>(3f, 3f, 3f) - (_e3404 * 2f)));
                let _e3410 = bitcast<vec3<u32>>(vec3<i32>(_e3403));
                let _e3419 = ((((_e3410.x * 1597334677u) ^ (_e3410.y * 3812015801u)) ^ (_e3410.z * 2798796415u)) * 1597334677u);
                let _e3428 = bitcast<vec3<u32>>(vec3<i32>((_e3403 + vec3<f32>(1f, 0f, 0f))));
                let _e3437 = ((((_e3428.x * 1597334677u) ^ (_e3428.y * 3812015801u)) ^ (_e3428.z * 2798796415u)) * 1597334677u);
                let _e3448 = bitcast<vec3<u32>>(vec3<i32>((_e3403 + vec3<f32>(0f, 1f, 0f))));
                let _e3457 = ((((_e3448.x * 1597334677u) ^ (_e3448.y * 3812015801u)) ^ (_e3448.z * 2798796415u)) * 1597334677u);
                let _e3466 = bitcast<vec3<u32>>(vec3<i32>((_e3403 + vec3<f32>(1f, 1f, 0f))));
                let _e3475 = ((((_e3466.x * 1597334677u) ^ (_e3466.y * 3812015801u)) ^ (_e3466.z * 2798796415u)) * 1597334677u);
                let _e3487 = bitcast<vec3<u32>>(vec3<i32>((_e3403 + vec3<f32>(0f, 0f, 1f))));
                let _e3496 = ((((_e3487.x * 1597334677u) ^ (_e3487.y * 3812015801u)) ^ (_e3487.z * 2798796415u)) * 1597334677u);
                let _e3505 = bitcast<vec3<u32>>(vec3<i32>((_e3403 + vec3<f32>(1f, 0f, 1f))));
                let _e3514 = ((((_e3505.x * 1597334677u) ^ (_e3505.y * 3812015801u)) ^ (_e3505.z * 2798796415u)) * 1597334677u);
                let _e3524 = bitcast<vec3<u32>>(vec3<i32>((_e3403 + vec3<f32>(0f, 1f, 1f))));
                let _e3533 = ((((_e3524.x * 1597334677u) ^ (_e3524.y * 3812015801u)) ^ (_e3524.z * 2798796415u)) * 1597334677u);
                let _e3542 = bitcast<vec3<u32>>(vec3<i32>((_e3403 + vec3<f32>(1f, 1f, 1f))));
                let _e3551 = ((((_e3542.x * 1597334677u) ^ (_e3542.y * 3812015801u)) ^ (_e3542.z * 2798796415u)) * 1597334677u);
                let _e3564 = (_e3231 * 9f);
                let _e3569 = vec3<f32>(_e3564.x, _e3564.y, ((_e3224 * 7f) + 3f));
                let _e3570 = floor(_e3569);
                let _e3571 = (_e3569 - _e3570);
                let _e3575 = ((_e3571 * _e3571) * (vec3<f32>(3f, 3f, 3f) - (_e3571 * 2f)));
                let _e3577 = bitcast<vec3<u32>>(vec3<i32>(_e3570));
                let _e3586 = ((((_e3577.x * 1597334677u) ^ (_e3577.y * 3812015801u)) ^ (_e3577.z * 2798796415u)) * 1597334677u);
                let _e3595 = bitcast<vec3<u32>>(vec3<i32>((_e3570 + vec3<f32>(1f, 0f, 0f))));
                let _e3604 = ((((_e3595.x * 1597334677u) ^ (_e3595.y * 3812015801u)) ^ (_e3595.z * 2798796415u)) * 1597334677u);
                let _e3615 = bitcast<vec3<u32>>(vec3<i32>((_e3570 + vec3<f32>(0f, 1f, 0f))));
                let _e3624 = ((((_e3615.x * 1597334677u) ^ (_e3615.y * 3812015801u)) ^ (_e3615.z * 2798796415u)) * 1597334677u);
                let _e3633 = bitcast<vec3<u32>>(vec3<i32>((_e3570 + vec3<f32>(1f, 1f, 0f))));
                let _e3642 = ((((_e3633.x * 1597334677u) ^ (_e3633.y * 3812015801u)) ^ (_e3633.z * 2798796415u)) * 1597334677u);
                let _e3654 = bitcast<vec3<u32>>(vec3<i32>((_e3570 + vec3<f32>(0f, 0f, 1f))));
                let _e3663 = ((((_e3654.x * 1597334677u) ^ (_e3654.y * 3812015801u)) ^ (_e3654.z * 2798796415u)) * 1597334677u);
                let _e3672 = bitcast<vec3<u32>>(vec3<i32>((_e3570 + vec3<f32>(1f, 0f, 1f))));
                let _e3681 = ((((_e3672.x * 1597334677u) ^ (_e3672.y * 3812015801u)) ^ (_e3672.z * 2798796415u)) * 1597334677u);
                let _e3691 = bitcast<vec3<u32>>(vec3<i32>((_e3570 + vec3<f32>(0f, 1f, 1f))));
                let _e3700 = ((((_e3691.x * 1597334677u) ^ (_e3691.y * 3812015801u)) ^ (_e3691.z * 2798796415u)) * 1597334677u);
                let _e3709 = bitcast<vec3<u32>>(vec3<i32>((_e3570 + vec3<f32>(1f, 1f, 1f))));
                let _e3718 = ((((_e3709.x * 1597334677u) ^ (_e3709.y * 3812015801u)) ^ (_e3709.z * 2798796415u)) * 1597334677u);
                let _e3748 = global_23.member_6[0u];
                let _e3760 = global_23.member_5;
                let _e3768 = (_e3085 / vec2(max(_e3086, 0.0001f)));
                let _e3769 = (_e3768 * 6f);
                let _e3774 = vec3<f32>(_e3769.x, _e3769.y, ((_e3086 * 2.2f) + 1.7f));
                let _e3775 = floor(_e3774);
                let _e3776 = (_e3774 - _e3775);
                let _e3780 = ((_e3776 * _e3776) * (vec3<f32>(3f, 3f, 3f) - (_e3776 * 2f)));
                let _e3782 = bitcast<vec3<u32>>(vec3<i32>(_e3775));
                let _e3791 = ((((_e3782.x * 1597334677u) ^ (_e3782.y * 3812015801u)) ^ (_e3782.z * 2798796415u)) * 1597334677u);
                let _e3800 = bitcast<vec3<u32>>(vec3<i32>((_e3775 + vec3<f32>(1f, 0f, 0f))));
                let _e3809 = ((((_e3800.x * 1597334677u) ^ (_e3800.y * 3812015801u)) ^ (_e3800.z * 2798796415u)) * 1597334677u);
                let _e3820 = bitcast<vec3<u32>>(vec3<i32>((_e3775 + vec3<f32>(0f, 1f, 0f))));
                let _e3829 = ((((_e3820.x * 1597334677u) ^ (_e3820.y * 3812015801u)) ^ (_e3820.z * 2798796415u)) * 1597334677u);
                let _e3838 = bitcast<vec3<u32>>(vec3<i32>((_e3775 + vec3<f32>(1f, 1f, 0f))));
                let _e3847 = ((((_e3838.x * 1597334677u) ^ (_e3838.y * 3812015801u)) ^ (_e3838.z * 2798796415u)) * 1597334677u);
                let _e3859 = bitcast<vec3<u32>>(vec3<i32>((_e3775 + vec3<f32>(0f, 0f, 1f))));
                let _e3868 = ((((_e3859.x * 1597334677u) ^ (_e3859.y * 3812015801u)) ^ (_e3859.z * 2798796415u)) * 1597334677u);
                let _e3877 = bitcast<vec3<u32>>(vec3<i32>((_e3775 + vec3<f32>(1f, 0f, 1f))));
                let _e3886 = ((((_e3877.x * 1597334677u) ^ (_e3877.y * 3812015801u)) ^ (_e3877.z * 2798796415u)) * 1597334677u);
                let _e3896 = bitcast<vec3<u32>>(vec3<i32>((_e3775 + vec3<f32>(0f, 1f, 1f))));
                let _e3905 = ((((_e3896.x * 1597334677u) ^ (_e3896.y * 3812015801u)) ^ (_e3896.z * 2798796415u)) * 1597334677u);
                let _e3914 = bitcast<vec3<u32>>(vec3<i32>((_e3775 + vec3<f32>(1f, 1f, 1f))));
                let _e3923 = ((((_e3914.x * 1597334677u) ^ (_e3914.y * 3812015801u)) ^ (_e3914.z * 2798796415u)) * 1597334677u);
                let _e3934 = (_e3768 * 15f);
                let _e3939 = vec3<f32>(_e3934.x, _e3934.y, ((_e3086 * 5f) + 9.3f));
                let _e3940 = floor(_e3939);
                let _e3941 = (_e3939 - _e3940);
                let _e3945 = ((_e3941 * _e3941) * (vec3<f32>(3f, 3f, 3f) - (_e3941 * 2f)));
                let _e3947 = bitcast<vec3<u32>>(vec3<i32>(_e3940));
                let _e3956 = ((((_e3947.x * 1597334677u) ^ (_e3947.y * 3812015801u)) ^ (_e3947.z * 2798796415u)) * 1597334677u);
                let _e3965 = bitcast<vec3<u32>>(vec3<i32>((_e3940 + vec3<f32>(1f, 0f, 0f))));
                let _e3974 = ((((_e3965.x * 1597334677u) ^ (_e3965.y * 3812015801u)) ^ (_e3965.z * 2798796415u)) * 1597334677u);
                let _e3985 = bitcast<vec3<u32>>(vec3<i32>((_e3940 + vec3<f32>(0f, 1f, 0f))));
                let _e3994 = ((((_e3985.x * 1597334677u) ^ (_e3985.y * 3812015801u)) ^ (_e3985.z * 2798796415u)) * 1597334677u);
                let _e4003 = bitcast<vec3<u32>>(vec3<i32>((_e3940 + vec3<f32>(1f, 1f, 0f))));
                let _e4012 = ((((_e4003.x * 1597334677u) ^ (_e4003.y * 3812015801u)) ^ (_e4003.z * 2798796415u)) * 1597334677u);
                let _e4024 = bitcast<vec3<u32>>(vec3<i32>((_e3940 + vec3<f32>(0f, 0f, 1f))));
                let _e4033 = ((((_e4024.x * 1597334677u) ^ (_e4024.y * 3812015801u)) ^ (_e4024.z * 2798796415u)) * 1597334677u);
                let _e4042 = bitcast<vec3<u32>>(vec3<i32>((_e3940 + vec3<f32>(1f, 0f, 1f))));
                let _e4051 = ((((_e4042.x * 1597334677u) ^ (_e4042.y * 3812015801u)) ^ (_e4042.z * 2798796415u)) * 1597334677u);
                let _e4061 = bitcast<vec3<u32>>(vec3<i32>((_e3940 + vec3<f32>(0f, 1f, 1f))));
                let _e4070 = ((((_e4061.x * 1597334677u) ^ (_e4061.y * 3812015801u)) ^ (_e4061.z * 2798796415u)) * 1597334677u);
                let _e4079 = bitcast<vec3<u32>>(vec3<i32>((_e3940 + vec3<f32>(1f, 1f, 1f))));
                let _e4088 = ((((_e4079.x * 1597334677u) ^ (_e4079.y * 3812015801u)) ^ (_e4079.z * 2798796415u)) * 1597334677u);
                let _e4118 = global_23.member_6[1u];
                phi_25034_ = _e3220;
                phi_25032_ = (1f - _e3220);
                phi_25028_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e3223 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e3253 ^ (_e3253 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3271 ^ (_e3271 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3242.x), mix((f32(((_e3291 ^ (_e3291 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3309 ^ (_e3309 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3242.x), _e3242.y), mix(mix((f32(((_e3330 ^ (_e3330 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3348 ^ (_e3348 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3242.x), mix((f32(((_e3367 ^ (_e3367 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3385 ^ (_e3385 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3242.x), _e3242.y), _e3242.z) * 0.65f) + (mix(mix(mix((f32(((_e3419 ^ (_e3419 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3437 ^ (_e3437 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3408.x), mix((f32(((_e3457 ^ (_e3457 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3475 ^ (_e3475 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3408.x), _e3408.y), mix(mix((f32(((_e3496 ^ (_e3496 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3514 ^ (_e3514 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3408.x), mix((f32(((_e3533 ^ (_e3533 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3551 ^ (_e3551 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3408.x), _e3408.y), _e3408.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e3586 ^ (_e3586 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3604 ^ (_e3604 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3575.x), mix((f32(((_e3624 ^ (_e3624 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3642 ^ (_e3642 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3575.x), _e3575.y), mix(mix((f32(((_e3663 ^ (_e3663 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3681 ^ (_e3681 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3575.x), mix((f32(((_e3700 ^ (_e3700 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3718 ^ (_e3718 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3575.x), _e3575.y), _e3575.z)))), ((_e3223 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e3224 - (_e3092 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e3748 * 0.85f) * smoothstep(0.72f, 1f, _e3224)))), vec3(smoothstep((_e3092 - 0.025f), (_e3092 + 0.025f), _e3224))), (mix((_e3760.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e3086)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e3791 ^ (_e3791 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3809 ^ (_e3809 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3780.x), mix((f32(((_e3829 ^ (_e3829 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3847 ^ (_e3847 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3780.x), _e3780.y), mix(mix((f32(((_e3868 ^ (_e3868 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3886 ^ (_e3886 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3780.x), mix((f32(((_e3905 ^ (_e3905 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3923 ^ (_e3923 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3780.x), _e3780.y), _e3780.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e3956 ^ (_e3956 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3974 ^ (_e3974 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3945.x), mix((f32(((_e3994 ^ (_e3994 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4012 ^ (_e4012 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3945.x), _e3945.y), mix(mix((f32(((_e4033 ^ (_e4033 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4051 ^ (_e4051 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3945.x), mix((f32(((_e4070 ^ (_e4070 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4088 ^ (_e4088 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3945.x), _e3945.y), _e3945.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e3086))) * smoothstep((_e3089 + 0.08f), 0.95f, _e3086)) * _e4118) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e3748))), vec3(_e3220));
            } else {
                let _e4131 = global_23.member_5;
                let _e4139 = (_e3085 / vec2(max(_e3086, 0.0001f)));
                let _e4140 = (_e4139 * 6f);
                let _e4145 = vec3<f32>(_e4140.x, _e4140.y, ((_e3086 * 2.2f) + 1.7f));
                let _e4146 = floor(_e4145);
                let _e4147 = (_e4145 - _e4146);
                let _e4151 = ((_e4147 * _e4147) * (vec3<f32>(3f, 3f, 3f) - (_e4147 * 2f)));
                let _e4153 = bitcast<vec3<u32>>(vec3<i32>(_e4146));
                let _e4162 = ((((_e4153.x * 1597334677u) ^ (_e4153.y * 3812015801u)) ^ (_e4153.z * 2798796415u)) * 1597334677u);
                let _e4171 = bitcast<vec3<u32>>(vec3<i32>((_e4146 + vec3<f32>(1f, 0f, 0f))));
                let _e4180 = ((((_e4171.x * 1597334677u) ^ (_e4171.y * 3812015801u)) ^ (_e4171.z * 2798796415u)) * 1597334677u);
                let _e4191 = bitcast<vec3<u32>>(vec3<i32>((_e4146 + vec3<f32>(0f, 1f, 0f))));
                let _e4200 = ((((_e4191.x * 1597334677u) ^ (_e4191.y * 3812015801u)) ^ (_e4191.z * 2798796415u)) * 1597334677u);
                let _e4209 = bitcast<vec3<u32>>(vec3<i32>((_e4146 + vec3<f32>(1f, 1f, 0f))));
                let _e4218 = ((((_e4209.x * 1597334677u) ^ (_e4209.y * 3812015801u)) ^ (_e4209.z * 2798796415u)) * 1597334677u);
                let _e4230 = bitcast<vec3<u32>>(vec3<i32>((_e4146 + vec3<f32>(0f, 0f, 1f))));
                let _e4239 = ((((_e4230.x * 1597334677u) ^ (_e4230.y * 3812015801u)) ^ (_e4230.z * 2798796415u)) * 1597334677u);
                let _e4248 = bitcast<vec3<u32>>(vec3<i32>((_e4146 + vec3<f32>(1f, 0f, 1f))));
                let _e4257 = ((((_e4248.x * 1597334677u) ^ (_e4248.y * 3812015801u)) ^ (_e4248.z * 2798796415u)) * 1597334677u);
                let _e4267 = bitcast<vec3<u32>>(vec3<i32>((_e4146 + vec3<f32>(0f, 1f, 1f))));
                let _e4276 = ((((_e4267.x * 1597334677u) ^ (_e4267.y * 3812015801u)) ^ (_e4267.z * 2798796415u)) * 1597334677u);
                let _e4285 = bitcast<vec3<u32>>(vec3<i32>((_e4146 + vec3<f32>(1f, 1f, 1f))));
                let _e4294 = ((((_e4285.x * 1597334677u) ^ (_e4285.y * 3812015801u)) ^ (_e4285.z * 2798796415u)) * 1597334677u);
                let _e4305 = (_e4139 * 15f);
                let _e4310 = vec3<f32>(_e4305.x, _e4305.y, ((_e3086 * 5f) + 9.3f));
                let _e4311 = floor(_e4310);
                let _e4312 = (_e4310 - _e4311);
                let _e4316 = ((_e4312 * _e4312) * (vec3<f32>(3f, 3f, 3f) - (_e4312 * 2f)));
                let _e4318 = bitcast<vec3<u32>>(vec3<i32>(_e4311));
                let _e4327 = ((((_e4318.x * 1597334677u) ^ (_e4318.y * 3812015801u)) ^ (_e4318.z * 2798796415u)) * 1597334677u);
                let _e4336 = bitcast<vec3<u32>>(vec3<i32>((_e4311 + vec3<f32>(1f, 0f, 0f))));
                let _e4345 = ((((_e4336.x * 1597334677u) ^ (_e4336.y * 3812015801u)) ^ (_e4336.z * 2798796415u)) * 1597334677u);
                let _e4356 = bitcast<vec3<u32>>(vec3<i32>((_e4311 + vec3<f32>(0f, 1f, 0f))));
                let _e4365 = ((((_e4356.x * 1597334677u) ^ (_e4356.y * 3812015801u)) ^ (_e4356.z * 2798796415u)) * 1597334677u);
                let _e4374 = bitcast<vec3<u32>>(vec3<i32>((_e4311 + vec3<f32>(1f, 1f, 0f))));
                let _e4383 = ((((_e4374.x * 1597334677u) ^ (_e4374.y * 3812015801u)) ^ (_e4374.z * 2798796415u)) * 1597334677u);
                let _e4395 = bitcast<vec3<u32>>(vec3<i32>((_e4311 + vec3<f32>(0f, 0f, 1f))));
                let _e4404 = ((((_e4395.x * 1597334677u) ^ (_e4395.y * 3812015801u)) ^ (_e4395.z * 2798796415u)) * 1597334677u);
                let _e4413 = bitcast<vec3<u32>>(vec3<i32>((_e4311 + vec3<f32>(1f, 0f, 1f))));
                let _e4422 = ((((_e4413.x * 1597334677u) ^ (_e4413.y * 3812015801u)) ^ (_e4413.z * 2798796415u)) * 1597334677u);
                let _e4432 = bitcast<vec3<u32>>(vec3<i32>((_e4311 + vec3<f32>(0f, 1f, 1f))));
                let _e4441 = ((((_e4432.x * 1597334677u) ^ (_e4432.y * 3812015801u)) ^ (_e4432.z * 2798796415u)) * 1597334677u);
                let _e4450 = bitcast<vec3<u32>>(vec3<i32>((_e4311 + vec3<f32>(1f, 1f, 1f))));
                let _e4459 = ((((_e4450.x * 1597334677u) ^ (_e4450.y * 3812015801u)) ^ (_e4450.z * 2798796415u)) * 1597334677u);
                let _e4489 = global_23.member_6[1u];
                let _e4497 = global_23.member_6[0u];
                phi_25034_ = 1f;
                phi_25032_ = 0f;
                phi_25028_ = (mix((_e4131.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e3086)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e4162 ^ (_e4162 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4180 ^ (_e4180 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4151.x), mix((f32(((_e4200 ^ (_e4200 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4218 ^ (_e4218 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4151.x), _e4151.y), mix(mix((f32(((_e4239 ^ (_e4239 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4257 ^ (_e4257 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4151.x), mix((f32(((_e4276 ^ (_e4276 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4294 ^ (_e4294 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4151.x), _e4151.y), _e4151.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e4327 ^ (_e4327 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4345 ^ (_e4345 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4316.x), mix((f32(((_e4365 ^ (_e4365 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4383 ^ (_e4383 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4316.x), _e4316.y), mix(mix((f32(((_e4404 ^ (_e4404 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4422 ^ (_e4422 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4316.x), mix((f32(((_e4441 ^ (_e4441 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4459 ^ (_e4459 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4316.x), _e4316.y), _e4316.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e3086))) * smoothstep((_e3089 + 0.08f), 0.95f, _e3086)) * _e4489) * 1.4f), 0f, 0.8f))) * (1f - ((_e4497 * 0.35f) * (1f - smoothstep(_e3089, (_e3089 + 0.07f), _e3086)))));
            }
            let _e4506 = phi_25034_;
            let _e4508 = phi_25032_;
            let _e4510 = phi_25028_;
            let _e4527 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e3085.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e3085.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e3085.y))))), 0.2f, _e3093);
            let _e4528 = mix(1f, _e4527, 0.6f);
            let _e4529 = dot(_e1402, _e1391);
            let _e4546 = mix(_e1402, _e3178, vec3(_e4508));
            let _e4548 = reflect(-(_e1397), _e1402);
            let _e4551 = global.member_29[0u];
            let _e4552 = (_e4551 > 0.5f);
            if _e4552 {
                let _e4554 = global.member_29;
                let _e4561 = ((_e4554.z * _e4546.x) - (_e4554.w * _e4546.z));
                let _e4565 = ((_e4554.w * _e4546.x) + (_e4554.z * _e4546.z));
                let _e4569 = (1.092548f * _e4561);
                local_33 = array<f32, 9>(0.282095f, (0.488603f * _e4546.y), (0.488603f * _e4565), (0.488603f * _e4561), (_e4569 * _e4546.y), ((1.092548f * _e4546.y) * _e4565), (0.315392f * (((3f * _e4565) * _e4565) - 1f)), (_e4569 * _e4565), (0.546274f * ((_e4561 * _e4561) - (_e4546.y * _e4546.y))));
                phi_25037_ = vec3<f32>(0f, 0f, 0f);
                phi_25036_ = 0i;
                loop {
                    let _e4584 = phi_25037_;
                    let _e4586 = phi_25036_;
                    local_83 = _e4584;
                    if (_e4586 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4590 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e4586, 0i)), 0i);
                        let _e4593 = local_33[_e4586];
                        phi_25037_ = (_e4584 + (_e4590.xyz * _e4593));
                        phi_25036_ = (_e4586 + 1i);
                    }
                }
                let _e4598 = local_83;
                let _e4602 = global.member_29[1u];
                let _e4620 = vec2<f32>(((atan2(((_e4554.z * _e4548.x) - (_e4554.w * _e4548.z)), -(((_e4554.w * _e4548.x) + (_e4554.z * _e4548.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4548.y, -1f, 1f)) * 0.31830987f));
                let _e4622 = ((_e4620 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e4623 = floor(_e4622);
                let _e4624 = (_e4622 - _e4623);
                let _e4626 = i32(_e4623.x);
                let _e4628 = i32(_e4623.y);
                phi_25038_ = _e4626;
                if (_e4626 < 0i) {
                    phi_25038_ = (_e4626 + 512i);
                }
                let _e4632 = phi_25038_;
                phi_25039_ = _e4632;
                if (_e4632 >= 512i) {
                    phi_25039_ = (_e4632 - 512i);
                }
                let _e4636 = phi_25039_;
                let _e4637 = (_e4636 + 1i);
                let _e4639 = select(_e4637, 0i, (_e4637 == 512i));
                let _e4641 = min((_e4628 + 1i), 255i);
                let _e4642 = max(_e4628, 0i);
                let _e4644 = textureLoad(global_5, vec2<i32>(_e4636, _e4642), 0i);
                let _e4647 = textureLoad(global_5, vec2<i32>(_e4639, _e4642), 0i);
                let _e4650 = textureLoad(global_5, vec2<i32>(_e4636, _e4641), 0i);
                let _e4653 = textureLoad(global_5, vec2<i32>(_e4639, _e4641), 0i);
                let _e4656 = vec3(_e4624.x);
                let _e4663 = ((_e4620 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e4664 = floor(_e4663);
                let _e4665 = (_e4663 - _e4664);
                let _e4667 = i32(_e4664.x);
                let _e4669 = i32(_e4664.y);
                phi_25045_ = _e4667;
                if (_e4667 < 0i) {
                    phi_25045_ = (_e4667 + 256i);
                }
                let _e4673 = phi_25045_;
                phi_25046_ = _e4673;
                if (_e4673 >= 256i) {
                    phi_25046_ = (_e4673 - 256i);
                }
                let _e4677 = phi_25046_;
                let _e4678 = (_e4677 + 1i);
                let _e4680 = select(_e4678, 0i, (_e4678 == 256i));
                let _e4682 = min((_e4669 + 1i), 127i);
                let _e4683 = max(_e4669, 0i);
                let _e4686 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e4677, _e4683)), 0i);
                let _e4690 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e4680, _e4683)), 0i);
                let _e4694 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e4677, _e4682)), 0i);
                let _e4698 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e4680, _e4682)), 0i);
                let _e4701 = vec3(_e4665.x);
                phi_25059_ = (mix(mix(mix(_e4644.xyz, _e4647.xyz, _e4656), mix(_e4650.xyz, _e4653.xyz, _e4656), vec3(_e4624.y)), mix(mix(_e4686.xyz, _e4690.xyz, _e4701), mix(_e4694.xyz, _e4698.xyz, _e4701), vec3(_e4665.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e4602);
                phi_25052_ = (max(_e4598, vec3<f32>(0f, 0f, 0f)) * _e4602);
            } else {
                let _e4710 = global.member_9;
                let _e4711 = _e4710.xyz;
                let _e4713 = global.member_8;
                let _e4714 = _e4713.xyz;
                let _e4722 = global.member_8[3u];
                let _e4723 = (mix(_e4711, _e4714, vec3(((_e4546.y * 0.5f) + 0.5f))) * _e4722);
                phi_25059_ = mix((mix(_e4711, _e4714, vec3(((_e4548.y * 0.5f) + 0.5f))) * _e4722), _e4723, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_25052_ = _e4723;
            }
            let _e4732 = phi_25059_;
            let _e4734 = phi_25052_;
            let _e4737 = ((((vec3(((max(((dot(_e3178, _e1391) * 0.65f) + (_e4529 * 0.35f)), 0f) * _e4508) + (max(((_e4529 + 0.3f) * 0.7692308f), 0f) * _e4506))) * _e2165) * _e2156) * _e4528) + ((_e4734 * _e2252) * _e4527));
            let _e4739 = max(dot(_e1402, _e1397), 0.0001f);
            let _e4740 = clamp(_e4529, 0f, 1f);
            let _e4748 = clamp(dot(_e1402, _e1399), 0f, 1f);
            let _e4751 = (((_e4748 * _e4748) * -0.999976f) + 1f);
            let _e4757 = sqrt((((_e4739 * _e4739) * 0.999976f) + 0.00002401f));
            let _e4773 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1397, _e1399), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e4751) * _e4751) * max(((_e4740 * _e4757) + (_e4739 * sqrt((((_e4740 * _e4740) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e4740) * _e2165) * _e2156) * _e4528);
            let _e4776 = global.member_13[3u];
            phi_25085_ = _e4737;
            phi_25071_ = _e4773;
            if (_e4776 > 0.5f) {
                let _e4779 = global.member_11;
                let _e4784 = global.member_11[3u];
                let _e4786 = global_3;
                let _e4789 = global.member_12;
                let _e4794 = global.member_13;
                let _e4797 = clamp(floor((_e4786.xy * _e4789.xy)), vec2<f32>(0f, 0f), (_e4794.xy - vec2<f32>(1f, 1f)));
                let _e4802 = global.member_12[2u];
                let _e4806 = global.member_12[3u];
                let _e4811 = global.member_13[2u];
                let _e4816 = global.member_13[1u];
                let _e4822 = global.member_13[0u];
                let _e4826 = u32(((((clamp(floor(((log2(max((dot(_e4779.xyz, _e1395) + _e4784), 0.000001f)) * _e4802) + _e4806)), 0f, (_e4811 - 1f)) * _e4816) + _e4797.y) * _e4822) + _e4797.x));
                let _e4833 = global_21.member[(_e4826 >> bitcast<u32>(2i))][(_e4826 & 3u)];
                let _e4834 = (_e4833 & 65535u);
                phi_25086_ = _e4737;
                phi_25072_ = _e4773;
                phi_25068_ = _e4834;
                loop {
                    let _e4838 = phi_25086_;
                    let _e4840 = phi_25072_;
                    let _e4842 = phi_25068_;
                    local_135 = _e4838;
                    local_136 = _e4840;
                    if (_e4842 < (_e4834 + (_e4833 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4845 = (_e4842 / 3u);
                        let _e4852 = global_22.member[(_e4845 >> bitcast<u32>(2i))][(_e4845 & 3u)];
                        let _e4858 = ((_e4852 >> bitcast<u32>(((_e4842 - (_e4845 * 3u)) * 10u))) & 1023u);
                        let _e4861 = global_17.member[_e4858];
                        let _e4863 = (_e4861.xyz - _e1395);
                        let _e4864 = dot(_e4863, _e4863);
                        let _e4866 = (_e4864 * _e4861.w);
                        let _e4869 = clamp((1f - (_e4866 * _e4866)), 0f, 1f);
                        let _e4872 = (_e4863 * inverseSqrt(max(_e4864, 0.00000001f)));
                        let _e4875 = global_19.member[_e4858];
                        let _e4878 = global_20.member[_e4858];
                        let _e4886 = clamp(((dot(-(_e4872), _e4878.xyz) * _e4875.w) + _e4878.w), 0f, 1f);
                        let _e4894 = ((_e4875.xyz * ((((_e4869 * _e4869) * _e4886) * _e4886) / max(_e4864, 0.0001f))) * _e4528);
                        let _e4895 = dot(_e1402, _e4872);
                        let _e4911 = normalize((_e4872 + _e1397));
                        let _e4912 = clamp(_e4895, 0f, 1f);
                        let _e4920 = clamp(dot(_e1402, _e4911), 0f, 1f);
                        let _e4923 = (((_e4920 * _e4920) * -0.999976f) + 1f);
                        phi_25086_ = (_e4838 + (vec3(((max(((dot(_e3178, _e4872) * 0.65f) + (_e4895 * 0.35f)), 0f) * _e4508) + (max(((_e4895 + 0.3f) * 0.7692308f), 0f) * _e4506))) * _e4894));
                        phi_25072_ = (_e4840 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1397, _e4911), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e4923) * _e4923) * max(((_e4912 * _e4757) + (_e4739 * sqrt((((_e4912 * _e4912) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e4912) * _e4894));
                        phi_25068_ = (_e4842 + bitcast<u32>(1i));
                    }
                }
                let _e9090 = local_135;
                phi_25085_ = _e9090;
                let _e9093 = local_136;
                phi_25071_ = _e9093;
            }
            let _e4944 = phi_25085_;
            let _e4946 = phi_25071_;
            if _e4552 {
                let _e4951 = textureSample(global_7, global_8, (((vec2<f32>(_e4739, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_25069_ = _e4951.xy;
            } else {
                phi_25069_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e4739))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e4961 = phi_25069_;
            let _e4966 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e4961.x) + vec3(_e4961.y));
            let _e4970 = (_e4946 + ((_e4966 * _e4732) * mix(1f, _e4527, 0.7f)));
            phi_25287_ = _e4970;
            phi_25127_ = ((((_e4510 * _e2158) * _e4944) * (vec3<f32>(1f, 1f, 1f) - _e4966)) + _e4970);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4978 = global_23.member_3[1u];
                    let _e4981 = global_23.member_3[0u];
                    if ((_e4981 <= 0f) || (_e4978 <= 0f)) {
                        phi_24418_ = _e1387;
                        break;
                    }
                    let _e4985 = global_12;
                    let _e4986 = dpdx(_e4985);
                    let _e4987 = dpdy(_e4985);
                    let _e4991 = (max(length(_e4986), length(_e4987)) * _e4978);
                    let _e4993 = (1f - smoothstep(0.25f, 0.7f, _e4991));
                    if (_e4993 <= 0f) {
                        phi_24418_ = _e1387;
                        break;
                    }
                    let _e4995 = (_e4985 * _e4978);
                    let _e4996 = floor(_e4995);
                    let _e4997 = (_e4995 - _e4996);
                    let _e5001 = ((_e4997 * _e4997) * (vec3<f32>(3f, 3f, 3f) - (_e4997 * 2f)));
                    let _e5006 = bitcast<vec3<u32>>(vec3<i32>(_e4996));
                    let _e5015 = ((((_e5006.x * 1597334677u) ^ (_e5006.y * 3812015801u)) ^ (_e5006.z * 2798796415u)) * 1597334677u);
                    let _e5020 = f32(((_e5015 ^ (_e5015 >> bitcast<u32>(16i))) & 65535u));
                    let _e5021 = (_e5020 * 0.000015259022f);
                    let _e5024 = bitcast<vec3<u32>>(vec3<i32>((_e4996 + vec3<f32>(1f, 0f, 0f))));
                    let _e5033 = ((((_e5024.x * 1597334677u) ^ (_e5024.y * 3812015801u)) ^ (_e5024.z * 2798796415u)) * 1597334677u);
                    let _e5039 = (f32(((_e5033 ^ (_e5033 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5042 = bitcast<vec3<u32>>(vec3<i32>((_e4996 + vec3<f32>(0f, 1f, 0f))));
                    let _e5051 = ((((_e5042.x * 1597334677u) ^ (_e5042.y * 3812015801u)) ^ (_e5042.z * 2798796415u)) * 1597334677u);
                    let _e5057 = (f32(((_e5051 ^ (_e5051 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5060 = bitcast<vec3<u32>>(vec3<i32>((_e4996 + vec3<f32>(1f, 1f, 0f))));
                    let _e5069 = ((((_e5060.x * 1597334677u) ^ (_e5060.y * 3812015801u)) ^ (_e5060.z * 2798796415u)) * 1597334677u);
                    let _e5075 = (f32(((_e5069 ^ (_e5069 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5078 = bitcast<vec3<u32>>(vec3<i32>((_e4996 + vec3<f32>(0f, 0f, 1f))));
                    let _e5087 = ((((_e5078.x * 1597334677u) ^ (_e5078.y * 3812015801u)) ^ (_e5078.z * 2798796415u)) * 1597334677u);
                    let _e5093 = (f32(((_e5087 ^ (_e5087 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5096 = bitcast<vec3<u32>>(vec3<i32>((_e4996 + vec3<f32>(1f, 0f, 1f))));
                    let _e5105 = ((((_e5096.x * 1597334677u) ^ (_e5096.y * 3812015801u)) ^ (_e5096.z * 2798796415u)) * 1597334677u);
                    let _e5111 = (f32(((_e5105 ^ (_e5105 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5114 = bitcast<vec3<u32>>(vec3<i32>((_e4996 + vec3<f32>(0f, 1f, 1f))));
                    let _e5123 = ((((_e5114.x * 1597334677u) ^ (_e5114.y * 3812015801u)) ^ (_e5114.z * 2798796415u)) * 1597334677u);
                    let _e5129 = (f32(((_e5123 ^ (_e5123 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5132 = bitcast<vec3<u32>>(vec3<i32>((_e4996 + vec3<f32>(1f, 1f, 1f))));
                    let _e5141 = ((((_e5132.x * 1597334677u) ^ (_e5132.y * 3812015801u)) ^ (_e5132.z * 2798796415u)) * 1597334677u);
                    let _e5148 = (_e5039 - _e5021);
                    let _e5149 = (_e5057 - _e5021);
                    let _e5150 = (_e5093 - _e5021);
                    let _e5151 = (_e5021 - _e5039);
                    let _e5153 = ((_e5151 - _e5057) + _e5075);
                    let _e5156 = (((_e5021 - _e5057) - _e5093) + _e5129);
                    let _e5158 = ((_e5151 - _e5093) + _e5111);
                    let _e5166 = ((((((((_e5020 * -0.000015259022f) + _e5039) + _e5057) - _e5075) + _e5093) - _e5111) - _e5129) + (f32(((_e5141 ^ (_e5141 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e5176 = (_e5153 * _e5001.x);
                    let _e5179 = (_e5156 * _e5001.y);
                    let _e5182 = (_e5158 * _e5001.z);
                    let _e5186 = ((_e5166 * _e5001.x) * _e5001.y);
                    let _e5188 = (((((((_e5021 + (_e5148 * _e5001.x)) + (_e5149 * _e5001.y)) + (_e5150 * _e5001.z)) + (_e5176 * _e5001.y)) + (_e5179 * _e5001.z)) + (_e5182 * _e5001.x)) + (_e5186 * _e5001.z));
                    let _e5206 = (((_e4997 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e4997)) * vec3<f32>((((_e5148 + (_e5153 * _e5001.y)) + _e5182) + ((_e5166 * _e5001.y) * _e5001.z)), (((_e5149 + (_e5156 * _e5001.z)) + _e5176) + ((_e5166 * _e5001.z) * _e5001.x)), (((_e5150 + (_e5158 * _e5001.x)) + _e5179) + _e5186)));
                    let _e5211 = (1f - _e5188);
                    let _e5218 = ((_e4995 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e5219 = floor(_e5218);
                    let _e5220 = (_e5218 - _e5219);
                    let _e5224 = ((_e5220 * _e5220) * (vec3<f32>(3f, 3f, 3f) - (_e5220 * 2f)));
                    let _e5229 = bitcast<vec3<u32>>(vec3<i32>(_e5219));
                    let _e5238 = ((((_e5229.x * 1597334677u) ^ (_e5229.y * 3812015801u)) ^ (_e5229.z * 2798796415u)) * 1597334677u);
                    let _e5243 = f32(((_e5238 ^ (_e5238 >> bitcast<u32>(16i))) & 65535u));
                    let _e5244 = (_e5243 * 0.000015259022f);
                    let _e5247 = bitcast<vec3<u32>>(vec3<i32>((_e5219 + vec3<f32>(1f, 0f, 0f))));
                    let _e5256 = ((((_e5247.x * 1597334677u) ^ (_e5247.y * 3812015801u)) ^ (_e5247.z * 2798796415u)) * 1597334677u);
                    let _e5262 = (f32(((_e5256 ^ (_e5256 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5265 = bitcast<vec3<u32>>(vec3<i32>((_e5219 + vec3<f32>(0f, 1f, 0f))));
                    let _e5274 = ((((_e5265.x * 1597334677u) ^ (_e5265.y * 3812015801u)) ^ (_e5265.z * 2798796415u)) * 1597334677u);
                    let _e5280 = (f32(((_e5274 ^ (_e5274 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5283 = bitcast<vec3<u32>>(vec3<i32>((_e5219 + vec3<f32>(1f, 1f, 0f))));
                    let _e5292 = ((((_e5283.x * 1597334677u) ^ (_e5283.y * 3812015801u)) ^ (_e5283.z * 2798796415u)) * 1597334677u);
                    let _e5298 = (f32(((_e5292 ^ (_e5292 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5301 = bitcast<vec3<u32>>(vec3<i32>((_e5219 + vec3<f32>(0f, 0f, 1f))));
                    let _e5310 = ((((_e5301.x * 1597334677u) ^ (_e5301.y * 3812015801u)) ^ (_e5301.z * 2798796415u)) * 1597334677u);
                    let _e5316 = (f32(((_e5310 ^ (_e5310 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5319 = bitcast<vec3<u32>>(vec3<i32>((_e5219 + vec3<f32>(1f, 0f, 1f))));
                    let _e5328 = ((((_e5319.x * 1597334677u) ^ (_e5319.y * 3812015801u)) ^ (_e5319.z * 2798796415u)) * 1597334677u);
                    let _e5334 = (f32(((_e5328 ^ (_e5328 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5337 = bitcast<vec3<u32>>(vec3<i32>((_e5219 + vec3<f32>(0f, 1f, 1f))));
                    let _e5346 = ((((_e5337.x * 1597334677u) ^ (_e5337.y * 3812015801u)) ^ (_e5337.z * 2798796415u)) * 1597334677u);
                    let _e5352 = (f32(((_e5346 ^ (_e5346 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5355 = bitcast<vec3<u32>>(vec3<i32>((_e5219 + vec3<f32>(1f, 1f, 1f))));
                    let _e5364 = ((((_e5355.x * 1597334677u) ^ (_e5355.y * 3812015801u)) ^ (_e5355.z * 2798796415u)) * 1597334677u);
                    let _e5374 = (_e5244 - _e5262);
                    let _e5376 = ((_e5374 - _e5280) + _e5298);
                    let _e5379 = (((_e5244 - _e5280) - _e5316) + _e5352);
                    let _e5381 = ((_e5374 - _e5316) + _e5334);
                    let _e5389 = ((((((((_e5243 * -0.000015259022f) + _e5262) + _e5280) - _e5298) + _e5316) - _e5334) - _e5352) + (f32(((_e5364 ^ (_e5364 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e5415 = (((_e5220 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e5220)) * vec3<f32>(((((_e5262 - _e5244) + (_e5376 * _e5224.y)) + (_e5381 * _e5224.z)) + ((_e5389 * _e5224.y) * _e5224.z)), ((((_e5280 - _e5244) + (_e5379 * _e5224.z)) + (_e5376 * _e5224.x)) + ((_e5389 * _e5224.z) * _e5224.x)), ((((_e5316 - _e5244) + (_e5381 * _e5224.x)) + (_e5379 * _e5224.y)) + ((_e5389 * _e5224.x) * _e5224.y))));
                    let _e5429 = (((vec4<f32>(_e5188, _e5206.x, _e5206.y, _e5206.z).yzw * (((4f * _e5211) * _e5211) * _e5211)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e5415.x, _e5415.y, _e5415.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e4991 * 2.9f))))) * ((0.25f * _e4981) * _e4993));
                    let _e5432 = dpdx(_e1395);
                    let _e5433 = dpdy(_e1395);
                    let _e5434 = cross(_e5433, _e1387);
                    let _e5436 = dot(_e5432, _e5434);
                    let _e5437 = abs(_e5436);
                    if (_e5437 < 0.00000000000000000001f) {
                        phi_24418_ = _e1387;
                        break;
                    }
                    phi_24418_ = normalize(((_e1387 * _e5437) - (((_e5434 * dot(_e5429, _e4986)) + (cross(_e1387, _e5432) * dot(_e5429, _e4987))) * sign(_e5436))));
                    break;
                }
            }
            let _e5448 = phi_24418_;
            let _e5450 = max(dot(_e5448, _e1397), 0.0001f);
            let _e5454 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e2158, vec3(_e3077));
            let _e5457 = global_23.member[3u];
            let _e5459 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e5457), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e5460 = (_e5457 > 0f);
            phi_14888_ = _e5460;
            if _e5460 {
                let _e5463 = global_23.member_1[0u];
                phi_14888_ = (_e5463 > 0f);
            }
            let _e5466 = phi_14888_;
            let _e5469 = global_23.member_1[3u];
            let _e5471 = (_e5466 && (_e5469 <= 0.5f));
            if _e5466 {
                let _e5474 = global_23.member_1[1u];
                phi_24419_ = _e5474;
            } else {
                phi_24419_ = 0f;
            }
            let _e5476 = phi_24419_;
            let _e5477 = (_e5476 > 0f);
            phi_24420_ = 0f;
            if (_e5471 || _e5477) {
                let _e5479 = fwidth(_e1402);
                let _e5481 = fwidth(_e1395);
                phi_24420_ = clamp((length(_e5479) / max(length(_e5481), 0.0000001f)), 0f, 400f);
            }
            let _e5487 = phi_24420_;
            let _e5488 = max(_e5487, 2f);
            if _e5471 {
                let _e5490 = global_23.member;
                let _e5494 = global_23.member_1[0u];
                phi_24421_ = 0i;
                loop {
                    let _e5499 = phi_24421_;
                    if (_e5499 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5503 = (((_e5490.xyz * (_e5494 * 0.5f)) * _e5487) * select(1.72f, 0.52f, (_e5499 == 0i)));
                        let _e5504 = (_e5503 * 1.3556262f);
                        local_3[_e5499] = cos(_e5504);
                        local_2[_e5499] = sin(_e5504);
                        let _e5509 = (_e5503 * 2.85697f);
                        local_1[_e5499] = cos(_e5509);
                        local[_e5499] = sin(_e5509);
                        phi_24421_ = (_e5499 + 1i);
                    }
                }
            }
            if _e5471 {
                phi_24427_ = normalize(mix(_e5448, _e1402, vec3(_e5459.x)));
            } else {
                phi_24427_ = _e5448;
            }
            let _e5520 = phi_24427_;
            if _e5471 {
                phi_24429_ = normalize(mix(_e5448, _e1402, vec3((_e5459.y * 0.6f))));
            } else {
                phi_24429_ = _e5448;
            }
            let _e5527 = phi_24429_;
            if _e5471 {
                phi_24431_ = normalize(mix(_e5448, _e1402, vec3((_e5459.z * 0.4f))));
            } else {
                phi_24431_ = _e5448;
            }
            let _e5534 = phi_24431_;
            let _e5536 = dot(_e5527, _e1391);
            let _e5538 = vec3<f32>(dot(_e5520, _e1391), _e5536, dot(_e5534, _e1391));
            if _e5471 {
                let _e5539 = clamp(_e5538, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e5543 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e5539 * _e5539)), vec3<f32>(0f, 0f, 0f)));
                phi_24433_ = vec3<f32>(0f, 0f, 0f);
                phi_24432_ = 0i;
                loop {
                    let _e5545 = phi_24433_;
                    let _e5547 = phi_24432_;
                    local_84 = _e5545;
                    if (_e5547 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5552 = local_3[_e5547];
                        let _e5555 = local_2[_e5547];
                        let _e5559 = local_3[_e5547];
                        let _e5561 = local_2[_e5547];
                        let _e5569 = local_1[_e5547];
                        let _e5572 = local[_e5547];
                        let _e5576 = local_1[_e5547];
                        let _e5578 = local[_e5547];
                        phi_24433_ = (_e5545 + ((((max(_e5539, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e5539 * _e5552) - (_e5543 * _e5555)), vec3<f32>(0f, 0f, 0f)) + max(((_e5539 * _e5559) + (_e5543 * _e5561)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e5539 * _e5569) - (_e5543 * _e5572)), vec3<f32>(0f, 0f, 0f)) + max(((_e5539 * _e5576) + (_e5543 * _e5578)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e5547 == 0i))));
                        phi_24432_ = (_e5547 + 1i);
                    }
                }
                let _e5592 = local_84;
                phi_24434_ = mix(max(_e5538, vec3<f32>(0f, 0f, 0f)), _e5592, _e5459);
            } else {
                phi_24434_ = vec3(max(_e5536, 0f));
            }
            let _e5597 = phi_24434_;
            let _e5599 = ((_e5597 * _e2165) * _e2156);
            switch bitcast<i32>(0u) {
                default: {
                    let _e5602 = clamp(dot(_e5448, _e1391), 0f, 1f);
                    if (_e5602 <= 0f) {
                        phi_24441_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e5605 = clamp(dot(_e5448, _e1399), 0f, 1f);
                    let _e5615 = global_23.member_2[0u];
                    let _e5617 = clamp((_e3079 * _e5615), 0.045f, 1f);
                    let _e5618 = (_e5617 * _e5617);
                    let _e5619 = (_e5618 * _e5618);
                    let _e5620 = (_e5605 * _e5605);
                    let _e5623 = ((_e5620 * (_e5619 - 1f)) + 1f);
                    let _e5627 = (_e5450 * _e5450);
                    let _e5628 = (1f - _e5619);
                    let _e5633 = (_e5602 * _e5602);
                    let _e5641 = ((_e5619 / ((3.1415927f * _e5623) * _e5623)) * (0.5f / max(((_e5602 * sqrt(((_e5627 * _e5628) + _e5619))) + (_e5450 * sqrt(((_e5633 * _e5628) + _e5619)))), 0.00001f)));
                    let _e5644 = global_23.member_2[3u];
                    phi_24440_ = _e5641;
                    if (_e5644 > 0.5f) {
                        let _e5648 = global_23.member_2[1u];
                        let _e5650 = clamp((_e3079 * _e5648), 0.045f, 1f);
                        let _e5651 = (_e5650 * _e5650);
                        let _e5652 = (_e5651 * _e5651);
                        let _e5655 = ((_e5620 * (_e5652 - 1f)) + 1f);
                        let _e5659 = (1f - _e5652);
                        let _e5674 = global_23.member_2[2u];
                        phi_24440_ = mix(_e5641, ((_e5652 / ((3.1415927f * _e5655) * _e5655)) * (0.5f / max(((_e5602 * sqrt(((_e5627 * _e5659) + _e5652))) + (_e5450 * sqrt(((_e5633 * _e5659) + _e5652)))), 0.00001f))), _e5674);
                    }
                    let _e5677 = phi_24440_;
                    phi_24441_ = ((_e5454 + ((vec3<f32>(1f, 1f, 1f) - _e5454) * pow((1f - clamp(dot(_e1397, _e1399), 0f, 1f)), 5f))) * ((_e5677 * 3.1415927f) * _e5602));
                    break;
                }
            }
            let _e5682 = phi_24441_;
            let _e5684 = ((_e5682 * _e2165) * _e2156);
            phi_15017_ = _e5477;
            if _e5477 {
                phi_15017_ = (dot(_e1402, _e1391) < 0.1f);
            }
            let _e5688 = phi_15017_;
            phi_15023_ = _e5688;
            if _e5688 {
                phi_15023_ = (_e2164 > 0f);
            }
            let _e5691 = phi_15023_;
            phi_24624_ = _e5599;
            if _e5691 {
                if _e1405 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e5695 = global.member_21[0u];
                            let _e5696 = i32(_e5695);
                            if ((_e1408 < 0.5f) || (_e5696 == 0i)) {
                                let _e5703 = global_23.member_1[1u];
                                let _e5706 = ((1200f / _e5488) / (0.6f + (6f * _e5703)));
                                let _e5708 = (-(_e5706) * _e5706);
                                phi_24521_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5708 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5708 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5708 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5708 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5708 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5708 * 0.13495277f))));
                                break;
                            }
                            let _e5733 = global.member_20;
                            let _e5738 = global.member_20[3u];
                            let _e5739 = (dot(_e5733.xyz, _e1395) + _e5738);
                            phi_24446_ = 0i;
                            loop {
                                let _e5741 = phi_24446_;
                                local_85 = _e5741;
                                local_86 = _e5741;
                                local_87 = _e5741;
                                local_88 = _e5741;
                                local_89 = _e5741;
                                local_95 = _e5741;
                                local_96 = _e5741;
                                let _e5743 = (_e5741 < (_e5696 - 1i));
                                phi_16708_ = _e5743;
                                if _e5743 {
                                    let _e5746 = global.member_16[_e5741];
                                    phi_16708_ = (_e5739 > _e5746);
                                }
                                let _e5749 = phi_16708_;
                                if _e5749 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_24446_ = (_e5741 + 1i);
                                }
                            }
                            let _e5753 = local_85;
                            let _e5755 = global.member_16[_e5753];
                            if (_e5739 > _e5755) {
                                let _e5760 = global_23.member_1[1u];
                                let _e5763 = ((1200f / _e5488) / (0.6f + (6f * _e5760)));
                                let _e5765 = (-(_e5763) * _e5763);
                                phi_24521_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5765 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5765 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5765 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5765 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5765 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5765 * 0.13495277f))));
                                break;
                            }
                            let _e5791 = local_86;
                            let _e5793 = global.member_18[_e5791];
                            let _e5797 = (_e1395 - (_e1402 * max((_e5793 * 2f), 0.004f)));
                            let _e5799 = (_e5797 + (_e1391 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e5803 = local_87;
                                    let _e5805 = global.member_14[_e5803];
                                    let _e5810 = (_e5805 * vec4<f32>(_e5799.x, _e5799.y, _e5799.z, 1f));
                                    let _e5812 = (_e5810.x < 0f);
                                    phi_16897_ = _e5812;
                                    local_94 = _e5805;
                                    local_97 = _e5805;
                                    local_98 = _e5805;
                                    local_99 = _e5805;
                                    if !(_e5812) {
                                        phi_16897_ = (_e5810.x > 1f);
                                    }
                                    let _e5816 = phi_16897_;
                                    phi_16904_ = _e5816;
                                    if !(_e5816) {
                                        phi_16904_ = (_e5810.y < 0f);
                                    }
                                    let _e5821 = phi_16904_;
                                    phi_16911_ = _e5821;
                                    if !(_e5821) {
                                        phi_16911_ = (_e5810.y > 1f);
                                    }
                                    let _e5826 = phi_16911_;
                                    if _e5826 {
                                        phi_24465_ = 1f;
                                        break;
                                    }
                                    let _e5828 = local_88;
                                    let _e5832 = local_89;
                                    let _e5838 = global.member_23;
                                    let _e5839 = _e5838.xy;
                                    let _e5840 = (vec2<f32>(f32((_e5828 & 1i)), f32((_e5832 >> bitcast<u32>(1i)))) * _e5839);
                                    let _e5842 = min(_e5810.z, 1f);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e5846 = global.member_25[2u];
                                            local_90 = _e5846;
                                            if (_e5846 <= 0f) {
                                                let _e5850 = global.member_22[2u];
                                                phi_24448_ = _e5850;
                                                break;
                                            }
                                            let _e5853 = global.member_14[0i];
                                            let _e5873 = global.member_25[3u];
                                            phi_24448_ = max((_e5873 * (length(vec3<f32>(_e5805[0].x, _e5805[1].x, _e5805[2].x)) / length(vec3<f32>(_e5853[0].x, _e5853[1].x, _e5853[2].x)))), min(_e5873, 1f));
                                            break;
                                        }
                                    }
                                    let _e5878 = phi_24448_;
                                    let _e5881 = (_e5840 + (_e5810.xy * _e5839));
                                    let _e5883 = global.member_22;
                                    let _e5884 = _e5883.xy;
                                    let _e5885 = (_e5884 * 0.5f);
                                    let _e5886 = (_e5840 + _e5885);
                                    let _e5888 = ((_e5840 + _e5839) - _e5885);
                                    let _e5893 = vec4<f32>(_e5886.x, _e5886.y, _e5888.x, _e5888.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e5896 = local_90;
                                            let _e5897 = i32(_e5896);
                                            if (_e5897 > 0i) {
                                                let _e5900 = global_3;
                                                let _e5904 = global.member_10[3u];
                                                let _e5912 = (fract((52.982918f * fract(dot((_e5900.xy + vec2((5.588238f * _e5904))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_24464_ = vec2<f32>(cos(_e5912), sin(_e5912));
                                                phi_24462_ = 0f;
                                                phi_24461_ = 0f;
                                                phi_24460_ = 0i;
                                                loop {
                                                    let _e5919 = phi_24464_;
                                                    let _e5921 = phi_24462_;
                                                    let _e5923 = phi_24461_;
                                                    let _e5925 = phi_24460_;
                                                    local_91 = _e5923;
                                                    local_92 = _e5921;
                                                    if (_e5925 < _e5897) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e5929 = ((f32(_e5925) + 0.5f) * (1f / f32(_e5897)));
                                                        let _e5933 = (1f - (0.5f * _e5929));
                                                        let _e5938 = clamp((_e5881 + ((_e5919 * sqrt(_e5929)) * (_e5884 * _e5878))), _e5893.xy, _e5893.zw);
                                                        let _e5943 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5938.x, _e5938.y, _e5842).xy, _e5842);
                                                        phi_24464_ = vec2<f32>(((_e5919.x * -0.7373688f) - (_e5919.y * 0.6754903f)), ((_e5919.x * 0.6754903f) + (_e5919.y * -0.7373688f)));
                                                        phi_24462_ = (_e5921 + _e5933);
                                                        phi_24461_ = (_e5923 + (_e5933 * _e5943));
                                                        phi_24460_ = (_e5925 + 1i);
                                                    }
                                                }
                                                let _e5958 = local_91;
                                                let _e5960 = local_92;
                                                phi_24463_ = (_e5958 / _e5960);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e5965 = global.member_22[2u];
                                                    let _e5966 = i32(_e5965);
                                                    if (_e5966 <= 0i) {
                                                        let _e5970 = clamp(_e5881, _e5893.xy, _e5893.zw);
                                                        let _e5975 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5970.x, _e5970.y, _e5842).xy, _e5842);
                                                        phi_24459_ = _e5975;
                                                        break;
                                                    }
                                                    let _e5977 = ((_e5881 / _e5884) + vec2<f32>(0.5f, 0.5f));
                                                    let _e5978 = floor(_e5977);
                                                    let _e5979 = (_e5977 - _e5978);
                                                    let _e5981 = (_e5966 == 1i);
                                                    if _e5981 {
                                                        let _e5982 = (_e5979 * 2f);
                                                        local_29[0i] = (vec2<f32>(3f, 3f) - _e5982);
                                                        local_29[1i] = (vec2<f32>(1f, 1f) + _e5982);
                                                        let _e5988 = local_29[0i];
                                                        local_30[0i] = (((vec2<f32>(2f, 2f) - _e5979) / _e5988) - vec2<f32>(1f, 1f));
                                                        let _e5992 = local_29[1i];
                                                        local_30[1i] = ((_e5979 / _e5992) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e5996 = (_e5979 * 3f);
                                                        local_29[0i] = (vec2<f32>(4f, 4f) - _e5996);
                                                        local_29[1i] = vec2<f32>(7f, 7f);
                                                        local_29[2i] = (vec2<f32>(1f, 1f) + _e5996);
                                                        let _e6004 = local_29[0i];
                                                        local_30[0i] = (((vec2<f32>(3f, 3f) - (_e5979 * 2f)) / _e6004) - vec2<f32>(2f, 2f));
                                                        let _e6009 = local_29[1i];
                                                        local_30[1i] = ((vec2<f32>(3f, 3f) + _e5979) / _e6009);
                                                        let _e6012 = local_29[2i];
                                                        local_30[2i] = ((_e5979 / _e6012) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e6017 = select(3i, 2i, _e5981);
                                                    phi_24452_ = 0f;
                                                    phi_24449_ = 0i;
                                                    loop {
                                                        let _e6019 = phi_24452_;
                                                        let _e6021 = phi_24449_;
                                                        local_93 = _e6019;
                                                        if (_e6021 < _e6017) {
                                                            phi_24458_ = _e6019;
                                                            phi_24455_ = 0i;
                                                            loop {
                                                                let _e6024 = phi_24458_;
                                                                let _e6026 = phi_24455_;
                                                                local_137 = _e6024;
                                                                if (_e6026 < _e6017) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e6030 = local_30[_e6026][0u];
                                                                    let _e6033 = local_30[_e6021][1u];
                                                                    let _e6039 = clamp((_e5884 * ((_e5978 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6030, _e6033))), _e5893.xy, _e5893.zw);
                                                                    let _e6042 = local_29[_e6026][0u];
                                                                    let _e6045 = local_29[_e6021][1u];
                                                                    let _e6051 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6039.x, _e6039.y, _e5842).xy, _e5842);
                                                                    phi_24458_ = (_e6024 + ((_e6042 * _e6045) * _e6051));
                                                                    phi_24455_ = (_e6026 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9131 = local_137;
                                                            phi_24452_ = _e9131;
                                                            phi_24449_ = (_e6021 + 1i);
                                                        }
                                                    }
                                                    let _e6057 = local_93;
                                                    phi_24459_ = (_e6057 * select(0.0069444445f, 0.0625f, _e5981));
                                                    break;
                                                }
                                            }
                                            let _e6060 = phi_24459_;
                                            phi_24463_ = _e6060;
                                            break;
                                        }
                                    }
                                    let _e6062 = phi_24463_;
                                    phi_24465_ = _e6062;
                                    break;
                                }
                            }
                            let _e6064 = phi_24465_;
                            if (_e6064 <= 0f) {
                                phi_24521_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_24468_ = vec3<f32>(1f, 1f, 1f);
                            phi_24467_ = vec3<f32>(0f, 0f, 0f);
                            phi_24466_ = 0i;
                            loop {
                                let _e6067 = phi_24468_;
                                let _e6069 = phi_24467_;
                                let _e6071 = phi_24466_;
                                local_141 = _e6069;
                                if (_e6071 < 4i) {
                                    local_31 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e6074 = local_31[_e6071];
                                    let _e6078 = global_23.member_1[1u];
                                    let _e6081 = ((_e6074 * 1000f) / (0.6f + (6f * _e6078)));
                                    let _e6083 = (-(_e6081) * _e6081);
                                    let _e6106 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6083 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6083 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6083 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6083 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6083 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6083 * 0.13495277f))));
                                    local_32 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e6109 = local_32[_e6071];
                                    let _e6111 = (_e5797 + (_e1391 * _e6109));
                                    local_138 = _e6106;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6118 = local_94;
                                            let _e6119 = (_e6118 * vec4<f32>(_e6111.x, _e6111.y, _e6111.z, 1f));
                                            let _e6121 = (_e6119.x < 0f);
                                            phi_17426_ = _e6121;
                                            if !(_e6121) {
                                                phi_17426_ = (_e6119.x > 1f);
                                            }
                                            let _e6125 = phi_17426_;
                                            phi_17433_ = _e6125;
                                            if !(_e6125) {
                                                phi_17433_ = (_e6119.y < 0f);
                                            }
                                            let _e6130 = phi_17433_;
                                            phi_17440_ = _e6130;
                                            if !(_e6130) {
                                                phi_17440_ = (_e6119.y > 1f);
                                            }
                                            let _e6135 = phi_17440_;
                                            if _e6135 {
                                                phi_24498_ = 1f;
                                                break;
                                            }
                                            let _e6137 = local_95;
                                            let _e6141 = local_96;
                                            let _e6147 = global.member_23;
                                            let _e6148 = _e6147.xy;
                                            let _e6149 = (vec2<f32>(f32((_e6137 & 1i)), f32((_e6141 >> bitcast<u32>(1i)))) * _e6148);
                                            let _e6151 = min(_e6119.z, 1f);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6155 = global.member_25[2u];
                                                    local_100 = _e6155;
                                                    if (_e6155 <= 0f) {
                                                        let _e6159 = global.member_22[2u];
                                                        phi_24481_ = _e6159;
                                                        break;
                                                    }
                                                    let _e6162 = global.member_14[0i];
                                                    let _e6164 = local_97;
                                                    let _e6168 = local_98;
                                                    let _e6172 = local_99;
                                                    let _e6188 = global.member_25[3u];
                                                    phi_24481_ = max((_e6188 * (length(vec3<f32>(_e6164[0].x, _e6168[1].x, _e6172[2].x)) / length(vec3<f32>(_e6162[0].x, _e6162[1].x, _e6162[2].x)))), min(_e6188, 1f));
                                                    break;
                                                }
                                            }
                                            let _e6193 = phi_24481_;
                                            let _e6196 = (_e6149 + (_e6119.xy * _e6148));
                                            let _e6198 = global.member_22;
                                            let _e6199 = _e6198.xy;
                                            let _e6200 = (_e6199 * 0.5f);
                                            let _e6201 = (_e6149 + _e6200);
                                            let _e6203 = ((_e6149 + _e6148) - _e6200);
                                            let _e6208 = vec4<f32>(_e6201.x, _e6201.y, _e6203.x, _e6203.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6211 = local_100;
                                                    let _e6212 = i32(_e6211);
                                                    if (_e6212 > 0i) {
                                                        let _e6215 = global_3;
                                                        let _e6219 = global.member_10[3u];
                                                        let _e6227 = (fract((52.982918f * fract(dot((_e6215.xy + vec2((5.588238f * _e6219))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                        phi_24497_ = vec2<f32>(cos(_e6227), sin(_e6227));
                                                        phi_24495_ = 0f;
                                                        phi_24494_ = 0f;
                                                        phi_24493_ = 0i;
                                                        loop {
                                                            let _e6234 = phi_24497_;
                                                            let _e6236 = phi_24495_;
                                                            let _e6238 = phi_24494_;
                                                            let _e6240 = phi_24493_;
                                                            local_101 = _e6238;
                                                            local_102 = _e6236;
                                                            if (_e6240 < _e6212) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e6244 = ((f32(_e6240) + 0.5f) * (1f / f32(_e6212)));
                                                                let _e6248 = (1f - (0.5f * _e6244));
                                                                let _e6253 = clamp((_e6196 + ((_e6234 * sqrt(_e6244)) * (_e6199 * _e6193))), _e6208.xy, _e6208.zw);
                                                                let _e6258 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6253.x, _e6253.y, _e6151).xy, _e6151);
                                                                phi_24497_ = vec2<f32>(((_e6234.x * -0.7373688f) - (_e6234.y * 0.6754903f)), ((_e6234.x * 0.6754903f) + (_e6234.y * -0.7373688f)));
                                                                phi_24495_ = (_e6236 + _e6248);
                                                                phi_24494_ = (_e6238 + (_e6248 * _e6258));
                                                                phi_24493_ = (_e6240 + 1i);
                                                            }
                                                        }
                                                        let _e6273 = local_101;
                                                        let _e6275 = local_102;
                                                        phi_24496_ = (_e6273 / _e6275);
                                                        break;
                                                    }
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e6280 = global.member_22[2u];
                                                            let _e6281 = i32(_e6280);
                                                            if (_e6281 <= 0i) {
                                                                let _e6285 = clamp(_e6196, _e6208.xy, _e6208.zw);
                                                                let _e6290 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6285.x, _e6285.y, _e6151).xy, _e6151);
                                                                phi_24492_ = _e6290;
                                                                break;
                                                            }
                                                            let _e6292 = ((_e6196 / _e6199) + vec2<f32>(0.5f, 0.5f));
                                                            let _e6293 = floor(_e6292);
                                                            let _e6294 = (_e6292 - _e6293);
                                                            let _e6296 = (_e6281 == 1i);
                                                            if _e6296 {
                                                                let _e6297 = (_e6294 * 2f);
                                                                local_27[0i] = (vec2<f32>(3f, 3f) - _e6297);
                                                                local_27[1i] = (vec2<f32>(1f, 1f) + _e6297);
                                                                let _e6303 = local_27[0i];
                                                                local_28[0i] = (((vec2<f32>(2f, 2f) - _e6294) / _e6303) - vec2<f32>(1f, 1f));
                                                                let _e6307 = local_27[1i];
                                                                local_28[1i] = ((_e6294 / _e6307) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e6311 = (_e6294 * 3f);
                                                                local_27[0i] = (vec2<f32>(4f, 4f) - _e6311);
                                                                local_27[1i] = vec2<f32>(7f, 7f);
                                                                local_27[2i] = (vec2<f32>(1f, 1f) + _e6311);
                                                                let _e6319 = local_27[0i];
                                                                local_28[0i] = (((vec2<f32>(3f, 3f) - (_e6294 * 2f)) / _e6319) - vec2<f32>(2f, 2f));
                                                                let _e6324 = local_27[1i];
                                                                local_28[1i] = ((vec2<f32>(3f, 3f) + _e6294) / _e6324);
                                                                let _e6327 = local_27[2i];
                                                                local_28[2i] = ((_e6294 / _e6327) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e6332 = select(3i, 2i, _e6296);
                                                            phi_24485_ = 0f;
                                                            phi_24482_ = 0i;
                                                            loop {
                                                                let _e6334 = phi_24485_;
                                                                let _e6336 = phi_24482_;
                                                                local_103 = _e6334;
                                                                if (_e6336 < _e6332) {
                                                                    phi_24491_ = _e6334;
                                                                    phi_24488_ = 0i;
                                                                    loop {
                                                                        let _e6339 = phi_24491_;
                                                                        let _e6341 = phi_24488_;
                                                                        local_140 = _e6339;
                                                                        if (_e6341 < _e6332) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e6345 = local_28[_e6341][0u];
                                                                            let _e6348 = local_28[_e6336][1u];
                                                                            let _e6354 = clamp((_e6199 * ((_e6293 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6345, _e6348))), _e6208.xy, _e6208.zw);
                                                                            let _e6357 = local_27[_e6341][0u];
                                                                            let _e6360 = local_27[_e6336][1u];
                                                                            let _e6366 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6354.x, _e6354.y, _e6151).xy, _e6151);
                                                                            phi_24491_ = (_e6339 + ((_e6357 * _e6360) * _e6366));
                                                                            phi_24488_ = (_e6341 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e9165 = local_140;
                                                                    phi_24485_ = _e9165;
                                                                    phi_24482_ = (_e6336 + 1i);
                                                                }
                                                            }
                                                            let _e6372 = local_103;
                                                            phi_24492_ = (_e6372 * select(0.0069444445f, 0.0625f, _e6296));
                                                            break;
                                                        }
                                                    }
                                                    let _e6375 = phi_24492_;
                                                    phi_24496_ = _e6375;
                                                    break;
                                                }
                                            }
                                            let _e6377 = phi_24496_;
                                            phi_24498_ = _e6377;
                                            break;
                                        }
                                    }
                                    let _e6379 = phi_24498_;
                                    local_139 = (_e6069 + ((_e6067 - _e6106) * _e6379));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e9141 = local_138;
                                    phi_24468_ = _e9141;
                                    let _e9144 = local_139;
                                    phi_24467_ = _e9144;
                                    phi_24466_ = (_e6071 + 1i);
                                }
                            }
                            let _e9175 = local_141;
                            phi_24521_ = _e9175;
                            break;
                        }
                    }
                    let _e6384 = phi_24521_;
                    phi_24522_ = _e6384;
                } else {
                    let _e6388 = global_23.member_1[1u];
                    let _e6391 = ((1200f / _e5488) / (0.6f + (6f * _e6388)));
                    let _e6393 = (-(_e6391) * _e6391);
                    phi_24522_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6393 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6393 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6393 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6393 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6393 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6393 * 0.13495277f))));
                }
                let _e6418 = phi_24522_;
                let _e6419 = dot(_e1402, _e1391);
                phi_24624_ = (_e5599 + ((_e6418 * _e2165) * (((smoothstep(0.1f, -0.3f, _e6419) * clamp((0.3f - _e6419), 0f, 1f)) * _e5476) * 2f)));
            }
            let _e6430 = phi_24624_;
            let _e6433 = global.member_13[3u];
            phi_24635_ = _e5684;
            phi_24623_ = _e6430;
            if (_e6433 > 0.5f) {
                let _e6436 = global.member_11;
                let _e6441 = global.member_11[3u];
                let _e6443 = global_3;
                let _e6444 = _e6443.xy;
                let _e6446 = global.member_12;
                let _e6451 = global.member_13;
                let _e6454 = clamp(floor((_e6444 * _e6446.xy)), vec2<f32>(0f, 0f), (_e6451.xy - vec2<f32>(1f, 1f)));
                let _e6459 = global.member_12[2u];
                let _e6463 = global.member_12[3u];
                let _e6468 = global.member_13[2u];
                let _e6473 = global.member_13[1u];
                let _e6479 = global.member_13[0u];
                let _e6483 = u32(((((clamp(floor(((log2(max((dot(_e6436.xyz, _e1395) + _e6441), 0.000001f)) * _e6459) + _e6463)), 0f, (_e6468 - 1f)) * _e6473) + _e6454.y) * _e6479) + _e6454.x));
                let _e6490 = global_21.member[(_e6483 >> bitcast<u32>(2i))][(_e6483 & 3u)];
                let _e6491 = (_e6490 & 65535u);
                phi_24666_ = _e5684;
                phi_24625_ = _e6430;
                phi_24554_ = _e6491;
                loop {
                    let _e6495 = phi_24666_;
                    let _e6497 = phi_24625_;
                    let _e6499 = phi_24554_;
                    local_153 = _e6495;
                    local_154 = _e6497;
                    if (_e6499 < (_e6491 + (_e6490 >> bitcast<u32>(16i)))) {
                        let _e6502 = (_e6499 / 3u);
                        let _e6509 = global_22.member[(_e6502 >> bitcast<u32>(2i))][(_e6502 & 3u)];
                        let _e6515 = ((_e6509 >> bitcast<u32>(((_e6499 - (_e6502 * 3u)) * 10u))) & 1023u);
                        let _e6518 = global_17.member[_e6515];
                        let _e6520 = (_e6518.xyz - _e1395);
                        let _e6521 = dot(_e6520, _e6520);
                        let _e6523 = (_e6521 * _e6518.w);
                        let _e6526 = clamp((1f - (_e6523 * _e6523)), 0f, 1f);
                        let _e6529 = (_e6520 * inverseSqrt(max(_e6521, 0.00000001f)));
                        let _e6532 = global_19.member[_e6515];
                        let _e6535 = global_20.member[_e6515];
                        let _e6543 = clamp(((dot(-(_e6529), _e6535.xyz) * _e6532.w) + _e6535.w), 0f, 1f);
                        let _e6550 = (_e6532.xyz * ((((_e6526 * _e6526) * _e6543) * _e6543) / max(_e6521, 0.0001f)));
                        if _e1405 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e6554 = global.member_21[2u];
                                    let _e6555 = u32(_e6554);
                                    if (_e6515 < _e6555) {
                                        let _e6559 = global.member_26[_e6515];
                                        let _e6562 = global.member_15[_e6515];
                                        let _e6571 = (_e6559.z * max((_e6562 * vec4<f32>(_e1395.x, _e1395.y, _e1395.z, 1f)).w, 0f));
                                        let _e6574 = global.member_25[0u];
                                        let _e6580 = global.member_25[1u];
                                        let _e6583 = ((_e1395 + (_e1402 * (_e6571 * _e6574))) + (_e6529 * (_e6571 * _e6580)));
                                        let _e6588 = (_e6562 * vec4<f32>(_e6583.x, _e6583.y, _e6583.z, 1f));
                                        if (_e6588.w <= 0f) {
                                            phi_24703_ = 1f;
                                            break;
                                        }
                                        let _e6593 = (_e6588.xyz / vec3(_e6588.w));
                                        let _e6595 = (_e6593.x < 0f);
                                        phi_18185_ = _e6595;
                                        if !(_e6595) {
                                            phi_18185_ = (_e6593.x > 1f);
                                        }
                                        let _e6599 = phi_18185_;
                                        phi_18192_ = _e6599;
                                        if !(_e6599) {
                                            phi_18192_ = (_e6593.y < 0f);
                                        }
                                        let _e6604 = phi_18192_;
                                        phi_18199_ = _e6604;
                                        if !(_e6604) {
                                            phi_18199_ = (_e6593.y > 1f);
                                        }
                                        let _e6609 = phi_18199_;
                                        phi_18206_ = _e6609;
                                        if !(_e6609) {
                                            phi_18206_ = (_e6593.z > 1f);
                                        }
                                        let _e6614 = phi_18206_;
                                        if _e6614 {
                                            phi_24703_ = 1f;
                                            break;
                                        }
                                        let _e6617 = _e6559.xy;
                                        let _e6619 = global.member_23;
                                        let _e6620 = _e6619.zw;
                                        let _e6623 = global.member_25[3u];
                                        let _e6625 = (_e6617 + (_e6593.xy * _e6620));
                                        let _e6627 = global.member_22;
                                        let _e6628 = _e6627.xy;
                                        let _e6629 = (_e6628 * 0.5f);
                                        let _e6630 = (_e6617 + _e6629);
                                        let _e6632 = ((_e6617 + _e6620) - _e6629);
                                        let _e6637 = vec4<f32>(_e6630.x, _e6630.y, _e6632.x, _e6632.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e6641 = global.member_25[2u];
                                                let _e6642 = i32(_e6641);
                                                if (_e6642 > 0i) {
                                                    let _e6647 = global.member_10[3u];
                                                    let _e6655 = (fract((52.982918f * fract(dot((_e6444 + vec2((5.588238f * _e6647))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                    phi_24702_ = vec2<f32>(cos(_e6655), sin(_e6655));
                                                    phi_24700_ = 0f;
                                                    phi_24699_ = 0f;
                                                    phi_24698_ = 0i;
                                                    loop {
                                                        let _e6662 = phi_24702_;
                                                        let _e6664 = phi_24700_;
                                                        let _e6666 = phi_24699_;
                                                        let _e6668 = phi_24698_;
                                                        local_104 = _e6666;
                                                        local_105 = _e6664;
                                                        if (_e6668 < _e6642) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e6672 = ((f32(_e6668) + 0.5f) * (1f / f32(_e6642)));
                                                            let _e6676 = (1f - (0.5f * _e6672));
                                                            let _e6681 = clamp((_e6625 + ((_e6662 * sqrt(_e6672)) * (_e6628 * _e6623))), _e6637.xy, _e6637.zw);
                                                            let _e6686 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6681.x, _e6681.y, _e6593.z).xy, _e6593.z);
                                                            phi_24702_ = vec2<f32>(((_e6662.x * -0.7373688f) - (_e6662.y * 0.6754903f)), ((_e6662.x * 0.6754903f) + (_e6662.y * -0.7373688f)));
                                                            phi_24700_ = (_e6664 + _e6676);
                                                            phi_24699_ = (_e6666 + (_e6676 * _e6686));
                                                            phi_24698_ = (_e6668 + 1i);
                                                        }
                                                    }
                                                    let _e6701 = local_104;
                                                    let _e6703 = local_105;
                                                    phi_24701_ = (_e6701 / _e6703);
                                                    break;
                                                }
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e6708 = global.member_22[2u];
                                                        let _e6709 = i32(_e6708);
                                                        if (_e6709 <= 0i) {
                                                            let _e6713 = clamp(_e6625, _e6637.xy, _e6637.zw);
                                                            let _e6718 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6713.x, _e6713.y, _e6593.z).xy, _e6593.z);
                                                            phi_24697_ = _e6718;
                                                            break;
                                                        }
                                                        let _e6720 = ((_e6625 / _e6628) + vec2<f32>(0.5f, 0.5f));
                                                        let _e6721 = floor(_e6720);
                                                        let _e6722 = (_e6720 - _e6721);
                                                        let _e6724 = (_e6709 == 1i);
                                                        if _e6724 {
                                                            let _e6725 = (_e6722 * 2f);
                                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e6725);
                                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e6725);
                                                            let _e6731 = local_23[0i];
                                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e6722) / _e6731) - vec2<f32>(1f, 1f));
                                                            let _e6735 = local_23[1i];
                                                            local_24[1i] = ((_e6722 / _e6735) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e6739 = (_e6722 * 3f);
                                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e6739);
                                                            local_23[1i] = vec2<f32>(7f, 7f);
                                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e6739);
                                                            let _e6747 = local_23[0i];
                                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e6722 * 2f)) / _e6747) - vec2<f32>(2f, 2f));
                                                            let _e6752 = local_23[1i];
                                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e6722) / _e6752);
                                                            let _e6755 = local_23[2i];
                                                            local_24[2i] = ((_e6722 / _e6755) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e6760 = select(3i, 2i, _e6724);
                                                        phi_24690_ = 0f;
                                                        phi_24687_ = 0i;
                                                        loop {
                                                            let _e6762 = phi_24690_;
                                                            let _e6764 = phi_24687_;
                                                            local_106 = _e6762;
                                                            if (_e6764 < _e6760) {
                                                                phi_24696_ = _e6762;
                                                                phi_24693_ = 0i;
                                                                loop {
                                                                    let _e6767 = phi_24696_;
                                                                    let _e6769 = phi_24693_;
                                                                    local_144 = _e6767;
                                                                    if (_e6769 < _e6760) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e6773 = local_24[_e6769][0u];
                                                                        let _e6776 = local_24[_e6764][1u];
                                                                        let _e6782 = clamp((_e6628 * ((_e6721 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6773, _e6776))), _e6637.xy, _e6637.zw);
                                                                        let _e6785 = local_23[_e6769][0u];
                                                                        let _e6788 = local_23[_e6764][1u];
                                                                        let _e6794 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6782.x, _e6782.y, _e6593.z).xy, _e6593.z);
                                                                        phi_24696_ = (_e6767 + ((_e6785 * _e6788) * _e6794));
                                                                        phi_24693_ = (_e6769 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e9197 = local_144;
                                                                phi_24690_ = _e9197;
                                                                phi_24687_ = (_e6764 + 1i);
                                                            }
                                                        }
                                                        let _e6800 = local_106;
                                                        phi_24697_ = (_e6800 * select(0.0069444445f, 0.0625f, _e6724));
                                                        break;
                                                    }
                                                }
                                                let _e6803 = phi_24697_;
                                                phi_24701_ = _e6803;
                                                break;
                                            }
                                        }
                                        let _e6805 = phi_24701_;
                                        phi_24703_ = _e6805;
                                        break;
                                    }
                                    let _e6806 = (_e6515 - _e6555);
                                    let _e6809 = global.member_21[3u];
                                    if (_e6806 >= u32(_e6809)) {
                                        phi_24703_ = 1f;
                                        break;
                                    }
                                    let _e6814 = global.member_27[_e6806];
                                    let _e6817 = global.member_28[_e6806];
                                    let _e6819 = _e6814.xyz;
                                    let _e6822 = (_e6814.w * length((_e1395 - _e6819)));
                                    let _e6825 = global.member_25[0u];
                                    let _e6831 = global.member_25[1u];
                                    let _e6835 = (((_e1395 + (_e1402 * (_e6822 * _e6825))) + (_e6529 * (_e6822 * _e6831))) - _e6819);
                                    let _e6836 = abs(_e6835);
                                    let _e6839 = (_e6836.x >= _e6836.y);
                                    phi_18278_ = _e6839;
                                    if _e6839 {
                                        phi_18278_ = (_e6836.x >= _e6836.z);
                                    }
                                    let _e6843 = phi_18278_;
                                    if _e6843 {
                                        phi_24669_ = select(1i, 0i, (_e6835.x > 0f));
                                        phi_24667_ = _e6836.x;
                                    } else {
                                        let _e6848 = (_e6836.y >= _e6836.z);
                                        if _e6848 {
                                            phi_24670_ = select(3i, 2i, (_e6835.y > 0f));
                                        } else {
                                            phi_24670_ = select(5i, 4i, (_e6835.z > 0f));
                                        }
                                        let _e6856 = phi_24670_;
                                        phi_24669_ = _e6856;
                                        phi_24667_ = select(_e6836.z, _e6836.y, _e6848);
                                    }
                                    let _e6859 = phi_24669_;
                                    let _e6861 = phi_24667_;
                                    if (_e6861 <= 0f) {
                                        phi_24703_ = 1f;
                                        break;
                                    }
                                    local_25 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e6864 = local_25[_e6859];
                                    local_26 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e6867 = local_26[_e6859];
                                    let _e6872 = global.member_24[2u];
                                    let _e6875 = (vec2<f32>(dot(_e6835, _e6864), dot(_e6835, _e6867)) / vec2((_e6861 * _e6872)));
                                    let _e6879 = (_e6817.z + (_e6817.w / _e6861));
                                    if (_e6879 > 1f) {
                                        phi_24703_ = 1f;
                                        break;
                                    }
                                    let _e6894 = global.member_24;
                                    let _e6895 = _e6894.xy;
                                    let _e6897 = (_e6817.xy + (vec2<f32>(f32((_e6859 - (i32(floor((f32(_e6859) / f32(3i)))) * 3i))), f32((_e6859 / 3i))) * _e6895));
                                    let _e6907 = global.member_25[3u];
                                    let _e6909 = (_e6897 + (vec2<f32>((0.5f + (0.5f * _e6875.x)), (0.5f - (0.5f * _e6875.y))) * _e6895));
                                    let _e6911 = global.member_22;
                                    let _e6912 = _e6911.xy;
                                    let _e6913 = (_e6912 * 0.5f);
                                    let _e6914 = (_e6897 + _e6913);
                                    let _e6916 = ((_e6897 + _e6895) - _e6913);
                                    let _e6921 = vec4<f32>(_e6914.x, _e6914.y, _e6916.x, _e6916.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6925 = global.member_25[2u];
                                            let _e6926 = i32(_e6925);
                                            if (_e6926 > 0i) {
                                                let _e6931 = global.member_10[3u];
                                                let _e6939 = (fract((52.982918f * fract(dot((_e6444 + vec2((5.588238f * _e6931))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_24686_ = vec2<f32>(cos(_e6939), sin(_e6939));
                                                phi_24684_ = 0f;
                                                phi_24683_ = 0f;
                                                phi_24682_ = 0i;
                                                loop {
                                                    let _e6946 = phi_24686_;
                                                    let _e6948 = phi_24684_;
                                                    let _e6950 = phi_24683_;
                                                    let _e6952 = phi_24682_;
                                                    local_107 = _e6950;
                                                    local_108 = _e6948;
                                                    if (_e6952 < _e6926) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6956 = ((f32(_e6952) + 0.5f) * (1f / f32(_e6926)));
                                                        let _e6960 = (1f - (0.5f * _e6956));
                                                        let _e6965 = clamp((_e6909 + ((_e6946 * sqrt(_e6956)) * (_e6912 * _e6907))), _e6921.xy, _e6921.zw);
                                                        let _e6970 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6965.x, _e6965.y, _e6879).xy, _e6879);
                                                        phi_24686_ = vec2<f32>(((_e6946.x * -0.7373688f) - (_e6946.y * 0.6754903f)), ((_e6946.x * 0.6754903f) + (_e6946.y * -0.7373688f)));
                                                        phi_24684_ = (_e6948 + _e6960);
                                                        phi_24683_ = (_e6950 + (_e6960 * _e6970));
                                                        phi_24682_ = (_e6952 + 1i);
                                                    }
                                                }
                                                let _e6985 = local_107;
                                                let _e6987 = local_108;
                                                phi_24685_ = (_e6985 / _e6987);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6992 = global.member_22[2u];
                                                    let _e6993 = i32(_e6992);
                                                    if (_e6993 <= 0i) {
                                                        let _e6997 = clamp(_e6909, _e6921.xy, _e6921.zw);
                                                        let _e7002 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6997.x, _e6997.y, _e6879).xy, _e6879);
                                                        phi_24681_ = _e7002;
                                                        break;
                                                    }
                                                    let _e7004 = ((_e6909 / _e6912) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7005 = floor(_e7004);
                                                    let _e7006 = (_e7004 - _e7005);
                                                    let _e7008 = (_e6993 == 1i);
                                                    if _e7008 {
                                                        let _e7009 = (_e7006 * 2f);
                                                        local_21[0i] = (vec2<f32>(3f, 3f) - _e7009);
                                                        local_21[1i] = (vec2<f32>(1f, 1f) + _e7009);
                                                        let _e7015 = local_21[0i];
                                                        local_22[0i] = (((vec2<f32>(2f, 2f) - _e7006) / _e7015) - vec2<f32>(1f, 1f));
                                                        let _e7019 = local_21[1i];
                                                        local_22[1i] = ((_e7006 / _e7019) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7023 = (_e7006 * 3f);
                                                        local_21[0i] = (vec2<f32>(4f, 4f) - _e7023);
                                                        local_21[1i] = vec2<f32>(7f, 7f);
                                                        local_21[2i] = (vec2<f32>(1f, 1f) + _e7023);
                                                        let _e7031 = local_21[0i];
                                                        local_22[0i] = (((vec2<f32>(3f, 3f) - (_e7006 * 2f)) / _e7031) - vec2<f32>(2f, 2f));
                                                        let _e7036 = local_21[1i];
                                                        local_22[1i] = ((vec2<f32>(3f, 3f) + _e7006) / _e7036);
                                                        let _e7039 = local_21[2i];
                                                        local_22[2i] = ((_e7006 / _e7039) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7044 = select(3i, 2i, _e7008);
                                                    phi_24674_ = 0f;
                                                    phi_24671_ = 0i;
                                                    loop {
                                                        let _e7046 = phi_24674_;
                                                        let _e7048 = phi_24671_;
                                                        local_109 = _e7046;
                                                        if (_e7048 < _e7044) {
                                                            phi_24680_ = _e7046;
                                                            phi_24677_ = 0i;
                                                            loop {
                                                                let _e7051 = phi_24680_;
                                                                let _e7053 = phi_24677_;
                                                                local_145 = _e7051;
                                                                if (_e7053 < _e7044) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7057 = local_22[_e7053][0u];
                                                                    let _e7060 = local_22[_e7048][1u];
                                                                    let _e7066 = clamp((_e6912 * ((_e7005 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7057, _e7060))), _e6921.xy, _e6921.zw);
                                                                    let _e7069 = local_21[_e7053][0u];
                                                                    let _e7072 = local_21[_e7048][1u];
                                                                    let _e7078 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7066.x, _e7066.y, _e6879).xy, _e6879);
                                                                    phi_24680_ = (_e7051 + ((_e7069 * _e7072) * _e7078));
                                                                    phi_24677_ = (_e7053 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9216 = local_145;
                                                            phi_24674_ = _e9216;
                                                            phi_24671_ = (_e7048 + 1i);
                                                        }
                                                    }
                                                    let _e7084 = local_109;
                                                    phi_24681_ = (_e7084 * select(0.0069444445f, 0.0625f, _e7008));
                                                    break;
                                                }
                                            }
                                            let _e7087 = phi_24681_;
                                            phi_24685_ = _e7087;
                                            break;
                                        }
                                    }
                                    let _e7089 = phi_24685_;
                                    phi_24703_ = _e7089;
                                    break;
                                }
                            }
                            let _e7091 = phi_24703_;
                            phi_24704_ = _e7091;
                        } else {
                            phi_24704_ = 1f;
                        }
                        let _e7093 = phi_24704_;
                        let _e7095 = dot(_e5527, _e6529);
                        let _e7097 = vec3<f32>(dot(_e5520, _e6529), _e7095, dot(_e5534, _e6529));
                        if _e5471 {
                            let _e7098 = clamp(_e7097, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e7102 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e7098 * _e7098)), vec3<f32>(0f, 0f, 0f)));
                            phi_24706_ = vec3<f32>(0f, 0f, 0f);
                            phi_24705_ = 0i;
                            loop {
                                let _e7104 = phi_24706_;
                                let _e7106 = phi_24705_;
                                local_110 = _e7104;
                                if (_e7106 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7111 = local_3[_e7106];
                                    let _e7114 = local_2[_e7106];
                                    let _e7118 = local_3[_e7106];
                                    let _e7120 = local_2[_e7106];
                                    let _e7128 = local_1[_e7106];
                                    let _e7131 = local[_e7106];
                                    let _e7135 = local_1[_e7106];
                                    let _e7137 = local[_e7106];
                                    phi_24706_ = (_e7104 + ((((max(_e7098, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e7098 * _e7111) - (_e7102 * _e7114)), vec3<f32>(0f, 0f, 0f)) + max(((_e7098 * _e7118) + (_e7102 * _e7120)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e7098 * _e7128) - (_e7102 * _e7131)), vec3<f32>(0f, 0f, 0f)) + max(((_e7098 * _e7135) + (_e7102 * _e7137)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e7106 == 0i))));
                                    phi_24705_ = (_e7106 + 1i);
                                }
                            }
                            let _e7151 = local_110;
                            phi_24707_ = mix(max(_e7097, vec3<f32>(0f, 0f, 0f)), _e7151, _e5459);
                        } else {
                            phi_24707_ = vec3(max(_e7095, 0f));
                        }
                        let _e7156 = phi_24707_;
                        let _e7159 = (_e6497 + ((_e7156 * _e6550) * _e7093));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7162 = normalize((_e6529 + _e1397));
                                let _e7164 = clamp(dot(_e5448, _e6529), 0f, 1f);
                                if (_e7164 <= 0f) {
                                    phi_24755_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e7167 = clamp(dot(_e5448, _e7162), 0f, 1f);
                                let _e7177 = global_23.member_2[0u];
                                let _e7179 = clamp((_e3079 * _e7177), 0.045f, 1f);
                                let _e7180 = (_e7179 * _e7179);
                                let _e7181 = (_e7180 * _e7180);
                                let _e7182 = (_e7167 * _e7167);
                                let _e7185 = ((_e7182 * (_e7181 - 1f)) + 1f);
                                let _e7189 = (_e5450 * _e5450);
                                let _e7190 = (1f - _e7181);
                                let _e7195 = (_e7164 * _e7164);
                                let _e7203 = ((_e7181 / ((3.1415927f * _e7185) * _e7185)) * (0.5f / max(((_e7164 * sqrt(((_e7189 * _e7190) + _e7181))) + (_e5450 * sqrt(((_e7195 * _e7190) + _e7181)))), 0.00001f)));
                                let _e7206 = global_23.member_2[3u];
                                phi_24754_ = _e7203;
                                if (_e7206 > 0.5f) {
                                    let _e7210 = global_23.member_2[1u];
                                    let _e7212 = clamp((_e3079 * _e7210), 0.045f, 1f);
                                    let _e7213 = (_e7212 * _e7212);
                                    let _e7214 = (_e7213 * _e7213);
                                    let _e7217 = ((_e7182 * (_e7214 - 1f)) + 1f);
                                    let _e7221 = (1f - _e7214);
                                    let _e7236 = global_23.member_2[2u];
                                    phi_24754_ = mix(_e7203, ((_e7214 / ((3.1415927f * _e7217) * _e7217)) * (0.5f / max(((_e7164 * sqrt(((_e7189 * _e7221) + _e7214))) + (_e5450 * sqrt(((_e7195 * _e7221) + _e7214)))), 0.00001f))), _e7236);
                                }
                                let _e7239 = phi_24754_;
                                phi_24755_ = ((_e5454 + ((vec3<f32>(1f, 1f, 1f) - _e5454) * pow((1f - clamp(dot(_e1397, _e7162), 0f, 1f)), 5f))) * ((_e7239 * 3.1415927f) * _e7164));
                                break;
                            }
                        }
                        let _e7244 = phi_24755_;
                        local_142 = (_e6495 + ((_e7244 * _e6550) * _e7093));
                        phi_15135_ = _e5477;
                        if _e5477 {
                            phi_15135_ = (dot(_e1402, _e6529) < 0.1f);
                        }
                        let _e7251 = phi_15135_;
                        phi_25738_ = _e7159;
                        if _e7251 {
                            if _e1405 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7255 = global.member_21[2u];
                                        let _e7258 = global.member_21[3u];
                                        if (_e6515 >= u32((_e7255 + _e7258))) {
                                            let _e7265 = global_23.member_1[1u];
                                            let _e7268 = ((1200f / _e5488) / (0.6f + (6f * _e7265)));
                                            let _e7270 = (-(_e7268) * _e7268);
                                            phi_24898_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e7270 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e7270 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e7270 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e7270 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e7270 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e7270 * 0.13495277f))));
                                            break;
                                        }
                                        let _e7295 = (_e1395 - (_e1402 * 0.004f));
                                        let _e7297 = (_e7295 + (_e6529 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7299 = u32(_e7255);
                                                let _e7300 = (_e6515 < _e7299);
                                                local_117 = _e7300;
                                                local_121 = _e7299;
                                                if _e7300 {
                                                    let _e7303 = global.member_26[_e6515];
                                                    let _e7306 = global.member_15[_e6515];
                                                    let _e7315 = (_e7303.z * max((_e7306 * vec4<f32>(_e7297.x, _e7297.y, _e7297.z, 1f)).w, 0f));
                                                    let _e7318 = global.member_25[0u];
                                                    let _e7324 = global.member_25[1u];
                                                    let _e7327 = ((_e7297 + (_e1402 * (_e7315 * _e7318))) + (_e6529 * (_e7315 * _e7324)));
                                                    let _e7332 = (_e7306 * vec4<f32>(_e7327.x, _e7327.y, _e7327.z, 1f));
                                                    if (_e7332.w <= 0f) {
                                                        phi_24817_ = 1f;
                                                        break;
                                                    }
                                                    let _e7337 = (_e7332.xyz / vec3(_e7332.w));
                                                    let _e7339 = (_e7337.x < 0f);
                                                    phi_19652_ = _e7339;
                                                    if !(_e7339) {
                                                        phi_19652_ = (_e7337.x > 1f);
                                                    }
                                                    let _e7343 = phi_19652_;
                                                    phi_19659_ = _e7343;
                                                    if !(_e7343) {
                                                        phi_19659_ = (_e7337.y < 0f);
                                                    }
                                                    let _e7348 = phi_19659_;
                                                    phi_19666_ = _e7348;
                                                    if !(_e7348) {
                                                        phi_19666_ = (_e7337.y > 1f);
                                                    }
                                                    let _e7353 = phi_19666_;
                                                    phi_19673_ = _e7353;
                                                    if !(_e7353) {
                                                        phi_19673_ = (_e7337.z > 1f);
                                                    }
                                                    let _e7358 = phi_19673_;
                                                    if _e7358 {
                                                        phi_24817_ = 1f;
                                                        break;
                                                    }
                                                    let _e7361 = _e7303.xy;
                                                    let _e7363 = global.member_23;
                                                    let _e7364 = _e7363.zw;
                                                    let _e7367 = global.member_25[3u];
                                                    let _e7369 = (_e7361 + (_e7337.xy * _e7364));
                                                    let _e7371 = global.member_22;
                                                    let _e7372 = _e7371.xy;
                                                    let _e7373 = (_e7372 * 0.5f);
                                                    let _e7374 = (_e7361 + _e7373);
                                                    let _e7376 = ((_e7361 + _e7364) - _e7373);
                                                    let _e7381 = vec4<f32>(_e7374.x, _e7374.y, _e7376.x, _e7376.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e7385 = global.member_25[2u];
                                                            let _e7386 = i32(_e7385);
                                                            if (_e7386 > 0i) {
                                                                let _e7391 = global.member_10[3u];
                                                                let _e7399 = (fract((52.982918f * fract(dot((_e6444 + vec2((5.588238f * _e7391))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                phi_24816_ = vec2<f32>(cos(_e7399), sin(_e7399));
                                                                phi_24814_ = 0f;
                                                                phi_24813_ = 0f;
                                                                phi_24812_ = 0i;
                                                                loop {
                                                                    let _e7406 = phi_24816_;
                                                                    let _e7408 = phi_24814_;
                                                                    let _e7410 = phi_24813_;
                                                                    let _e7412 = phi_24812_;
                                                                    local_111 = _e7410;
                                                                    local_112 = _e7408;
                                                                    if (_e7412 < _e7386) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e7416 = ((f32(_e7412) + 0.5f) * (1f / f32(_e7386)));
                                                                        let _e7420 = (1f - (0.5f * _e7416));
                                                                        let _e7425 = clamp((_e7369 + ((_e7406 * sqrt(_e7416)) * (_e7372 * _e7367))), _e7381.xy, _e7381.zw);
                                                                        let _e7430 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7425.x, _e7425.y, _e7337.z).xy, _e7337.z);
                                                                        phi_24816_ = vec2<f32>(((_e7406.x * -0.7373688f) - (_e7406.y * 0.6754903f)), ((_e7406.x * 0.6754903f) + (_e7406.y * -0.7373688f)));
                                                                        phi_24814_ = (_e7408 + _e7420);
                                                                        phi_24813_ = (_e7410 + (_e7420 * _e7430));
                                                                        phi_24812_ = (_e7412 + 1i);
                                                                    }
                                                                }
                                                                let _e7445 = local_111;
                                                                let _e7447 = local_112;
                                                                phi_24815_ = (_e7445 / _e7447);
                                                                break;
                                                            }
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e7452 = global.member_22[2u];
                                                                    let _e7453 = i32(_e7452);
                                                                    if (_e7453 <= 0i) {
                                                                        let _e7457 = clamp(_e7369, _e7381.xy, _e7381.zw);
                                                                        let _e7462 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7457.x, _e7457.y, _e7337.z).xy, _e7337.z);
                                                                        phi_24811_ = _e7462;
                                                                        break;
                                                                    }
                                                                    let _e7464 = ((_e7369 / _e7372) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e7465 = floor(_e7464);
                                                                    let _e7466 = (_e7464 - _e7465);
                                                                    let _e7468 = (_e7453 == 1i);
                                                                    if _e7468 {
                                                                        let _e7469 = (_e7466 * 2f);
                                                                        local_15[0i] = (vec2<f32>(3f, 3f) - _e7469);
                                                                        local_15[1i] = (vec2<f32>(1f, 1f) + _e7469);
                                                                        let _e7475 = local_15[0i];
                                                                        local_16[0i] = (((vec2<f32>(2f, 2f) - _e7466) / _e7475) - vec2<f32>(1f, 1f));
                                                                        let _e7479 = local_15[1i];
                                                                        local_16[1i] = ((_e7466 / _e7479) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e7483 = (_e7466 * 3f);
                                                                        local_15[0i] = (vec2<f32>(4f, 4f) - _e7483);
                                                                        local_15[1i] = vec2<f32>(7f, 7f);
                                                                        local_15[2i] = (vec2<f32>(1f, 1f) + _e7483);
                                                                        let _e7491 = local_15[0i];
                                                                        local_16[0i] = (((vec2<f32>(3f, 3f) - (_e7466 * 2f)) / _e7491) - vec2<f32>(2f, 2f));
                                                                        let _e7496 = local_15[1i];
                                                                        local_16[1i] = ((vec2<f32>(3f, 3f) + _e7466) / _e7496);
                                                                        let _e7499 = local_15[2i];
                                                                        local_16[2i] = ((_e7466 / _e7499) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e7504 = select(3i, 2i, _e7468);
                                                                    phi_24804_ = 0f;
                                                                    phi_24801_ = 0i;
                                                                    loop {
                                                                        let _e7506 = phi_24804_;
                                                                        let _e7508 = phi_24801_;
                                                                        local_113 = _e7506;
                                                                        if (_e7508 < _e7504) {
                                                                            phi_24810_ = _e7506;
                                                                            phi_24807_ = 0i;
                                                                            loop {
                                                                                let _e7511 = phi_24810_;
                                                                                let _e7513 = phi_24807_;
                                                                                local_146 = _e7511;
                                                                                if (_e7513 < _e7504) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e7517 = local_16[_e7513][0u];
                                                                                    let _e7520 = local_16[_e7508][1u];
                                                                                    let _e7526 = clamp((_e7372 * ((_e7465 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7517, _e7520))), _e7381.xy, _e7381.zw);
                                                                                    let _e7529 = local_15[_e7513][0u];
                                                                                    let _e7532 = local_15[_e7508][1u];
                                                                                    let _e7538 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7526.x, _e7526.y, _e7337.z).xy, _e7337.z);
                                                                                    phi_24810_ = (_e7511 + ((_e7529 * _e7532) * _e7538));
                                                                                    phi_24807_ = (_e7513 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e9244 = local_146;
                                                                            phi_24804_ = _e9244;
                                                                            phi_24801_ = (_e7508 + 1i);
                                                                        }
                                                                    }
                                                                    let _e7544 = local_113;
                                                                    phi_24811_ = (_e7544 * select(0.0069444445f, 0.0625f, _e7468));
                                                                    break;
                                                                }
                                                            }
                                                            let _e7547 = phi_24811_;
                                                            phi_24815_ = _e7547;
                                                            break;
                                                        }
                                                    }
                                                    let _e7549 = phi_24815_;
                                                    phi_24817_ = _e7549;
                                                    break;
                                                }
                                                let _e7550 = (_e6515 - _e7299);
                                                if (_e7550 >= u32(_e7258)) {
                                                    phi_24817_ = 1f;
                                                    break;
                                                }
                                                let _e7555 = global.member_27[_e7550];
                                                let _e7558 = global.member_28[_e7550];
                                                let _e7560 = _e7555.xyz;
                                                let _e7563 = (_e7555.w * length((_e7297 - _e7560)));
                                                let _e7566 = global.member_25[0u];
                                                let _e7572 = global.member_25[1u];
                                                let _e7576 = (((_e7297 + (_e1402 * (_e7563 * _e7566))) + (_e6529 * (_e7563 * _e7572))) - _e7560);
                                                let _e7577 = abs(_e7576);
                                                let _e7580 = (_e7577.x >= _e7577.y);
                                                phi_19745_ = _e7580;
                                                if _e7580 {
                                                    phi_19745_ = (_e7577.x >= _e7577.z);
                                                }
                                                let _e7584 = phi_19745_;
                                                if _e7584 {
                                                    phi_24783_ = select(1i, 0i, (_e7576.x > 0f));
                                                    phi_24781_ = _e7577.x;
                                                } else {
                                                    let _e7589 = (_e7577.y >= _e7577.z);
                                                    if _e7589 {
                                                        phi_24784_ = select(3i, 2i, (_e7576.y > 0f));
                                                    } else {
                                                        phi_24784_ = select(5i, 4i, (_e7576.z > 0f));
                                                    }
                                                    let _e7597 = phi_24784_;
                                                    phi_24783_ = _e7597;
                                                    phi_24781_ = select(_e7577.z, _e7577.y, _e7589);
                                                }
                                                let _e7600 = phi_24783_;
                                                let _e7602 = phi_24781_;
                                                if (_e7602 <= 0f) {
                                                    phi_24817_ = 1f;
                                                    break;
                                                }
                                                local_17 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e7605 = local_17[_e7600];
                                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e7608 = local_18[_e7600];
                                                let _e7613 = global.member_24[2u];
                                                let _e7616 = (vec2<f32>(dot(_e7576, _e7605), dot(_e7576, _e7608)) / vec2((_e7602 * _e7613)));
                                                let _e7620 = (_e7558.z + (_e7558.w / _e7602));
                                                if (_e7620 > 1f) {
                                                    phi_24817_ = 1f;
                                                    break;
                                                }
                                                let _e7635 = global.member_24;
                                                let _e7636 = _e7635.xy;
                                                let _e7638 = (_e7558.xy + (vec2<f32>(f32((_e7600 - (i32(floor((f32(_e7600) / f32(3i)))) * 3i))), f32((_e7600 / 3i))) * _e7636));
                                                let _e7648 = global.member_25[3u];
                                                let _e7650 = (_e7638 + (vec2<f32>((0.5f + (0.5f * _e7616.x)), (0.5f - (0.5f * _e7616.y))) * _e7636));
                                                let _e7652 = global.member_22;
                                                let _e7653 = _e7652.xy;
                                                let _e7654 = (_e7653 * 0.5f);
                                                let _e7655 = (_e7638 + _e7654);
                                                let _e7657 = ((_e7638 + _e7636) - _e7654);
                                                let _e7662 = vec4<f32>(_e7655.x, _e7655.y, _e7657.x, _e7657.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e7666 = global.member_25[2u];
                                                        let _e7667 = i32(_e7666);
                                                        if (_e7667 > 0i) {
                                                            let _e7672 = global.member_10[3u];
                                                            let _e7680 = (fract((52.982918f * fract(dot((_e6444 + vec2((5.588238f * _e7672))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                            phi_24800_ = vec2<f32>(cos(_e7680), sin(_e7680));
                                                            phi_24798_ = 0f;
                                                            phi_24797_ = 0f;
                                                            phi_24796_ = 0i;
                                                            loop {
                                                                let _e7687 = phi_24800_;
                                                                let _e7689 = phi_24798_;
                                                                let _e7691 = phi_24797_;
                                                                let _e7693 = phi_24796_;
                                                                local_114 = _e7691;
                                                                local_115 = _e7689;
                                                                if (_e7693 < _e7667) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7697 = ((f32(_e7693) + 0.5f) * (1f / f32(_e7667)));
                                                                    let _e7701 = (1f - (0.5f * _e7697));
                                                                    let _e7706 = clamp((_e7650 + ((_e7687 * sqrt(_e7697)) * (_e7653 * _e7648))), _e7662.xy, _e7662.zw);
                                                                    let _e7711 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7706.x, _e7706.y, _e7620).xy, _e7620);
                                                                    phi_24800_ = vec2<f32>(((_e7687.x * -0.7373688f) - (_e7687.y * 0.6754903f)), ((_e7687.x * 0.6754903f) + (_e7687.y * -0.7373688f)));
                                                                    phi_24798_ = (_e7689 + _e7701);
                                                                    phi_24797_ = (_e7691 + (_e7701 * _e7711));
                                                                    phi_24796_ = (_e7693 + 1i);
                                                                }
                                                            }
                                                            let _e7726 = local_114;
                                                            let _e7728 = local_115;
                                                            phi_24799_ = (_e7726 / _e7728);
                                                            break;
                                                        }
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e7733 = global.member_22[2u];
                                                                let _e7734 = i32(_e7733);
                                                                if (_e7734 <= 0i) {
                                                                    let _e7738 = clamp(_e7650, _e7662.xy, _e7662.zw);
                                                                    let _e7743 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7738.x, _e7738.y, _e7620).xy, _e7620);
                                                                    phi_24795_ = _e7743;
                                                                    break;
                                                                }
                                                                let _e7745 = ((_e7650 / _e7653) + vec2<f32>(0.5f, 0.5f));
                                                                let _e7746 = floor(_e7745);
                                                                let _e7747 = (_e7745 - _e7746);
                                                                let _e7749 = (_e7734 == 1i);
                                                                if _e7749 {
                                                                    let _e7750 = (_e7747 * 2f);
                                                                    local_13[0i] = (vec2<f32>(3f, 3f) - _e7750);
                                                                    local_13[1i] = (vec2<f32>(1f, 1f) + _e7750);
                                                                    let _e7756 = local_13[0i];
                                                                    local_14[0i] = (((vec2<f32>(2f, 2f) - _e7747) / _e7756) - vec2<f32>(1f, 1f));
                                                                    let _e7760 = local_13[1i];
                                                                    local_14[1i] = ((_e7747 / _e7760) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e7764 = (_e7747 * 3f);
                                                                    local_13[0i] = (vec2<f32>(4f, 4f) - _e7764);
                                                                    local_13[1i] = vec2<f32>(7f, 7f);
                                                                    local_13[2i] = (vec2<f32>(1f, 1f) + _e7764);
                                                                    let _e7772 = local_13[0i];
                                                                    local_14[0i] = (((vec2<f32>(3f, 3f) - (_e7747 * 2f)) / _e7772) - vec2<f32>(2f, 2f));
                                                                    let _e7777 = local_13[1i];
                                                                    local_14[1i] = ((vec2<f32>(3f, 3f) + _e7747) / _e7777);
                                                                    let _e7780 = local_13[2i];
                                                                    local_14[2i] = ((_e7747 / _e7780) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e7785 = select(3i, 2i, _e7749);
                                                                phi_24788_ = 0f;
                                                                phi_24785_ = 0i;
                                                                loop {
                                                                    let _e7787 = phi_24788_;
                                                                    let _e7789 = phi_24785_;
                                                                    local_116 = _e7787;
                                                                    if (_e7789 < _e7785) {
                                                                        phi_24794_ = _e7787;
                                                                        phi_24791_ = 0i;
                                                                        loop {
                                                                            let _e7792 = phi_24794_;
                                                                            let _e7794 = phi_24791_;
                                                                            local_147 = _e7792;
                                                                            if (_e7794 < _e7785) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e7798 = local_14[_e7794][0u];
                                                                                let _e7801 = local_14[_e7789][1u];
                                                                                let _e7807 = clamp((_e7653 * ((_e7746 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7798, _e7801))), _e7662.xy, _e7662.zw);
                                                                                let _e7810 = local_13[_e7794][0u];
                                                                                let _e7813 = local_13[_e7789][1u];
                                                                                let _e7819 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7807.x, _e7807.y, _e7620).xy, _e7620);
                                                                                phi_24794_ = (_e7792 + ((_e7810 * _e7813) * _e7819));
                                                                                phi_24791_ = (_e7794 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e9263 = local_147;
                                                                        phi_24788_ = _e9263;
                                                                        phi_24785_ = (_e7789 + 1i);
                                                                    }
                                                                }
                                                                let _e7825 = local_116;
                                                                phi_24795_ = (_e7825 * select(0.0069444445f, 0.0625f, _e7749));
                                                                break;
                                                            }
                                                        }
                                                        let _e7828 = phi_24795_;
                                                        phi_24799_ = _e7828;
                                                        break;
                                                    }
                                                }
                                                let _e7830 = phi_24799_;
                                                phi_24817_ = _e7830;
                                                break;
                                            }
                                        }
                                        let _e7832 = phi_24817_;
                                        if (_e7832 <= 0f) {
                                            phi_24898_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_24820_ = vec3<f32>(1f, 1f, 1f);
                                        phi_24819_ = vec3<f32>(0f, 0f, 0f);
                                        phi_24818_ = 0i;
                                        loop {
                                            let _e7835 = phi_24820_;
                                            let _e7837 = phi_24819_;
                                            let _e7839 = phi_24818_;
                                            local_152 = _e7837;
                                            if (_e7839 < 4i) {
                                                local_19 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e7842 = local_19[_e7839];
                                                let _e7846 = global_23.member_1[1u];
                                                let _e7849 = ((_e7842 * 1000f) / (0.6f + (6f * _e7846)));
                                                let _e7851 = (-(_e7849) * _e7849);
                                                let _e7874 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e7851 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e7851 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e7851 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e7851 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e7851 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e7851 * 0.13495277f))));
                                                local_20 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e7877 = local_20[_e7839];
                                                let _e7879 = (_e7295 + (_e6529 * _e7877));
                                                local_148 = _e7874;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e7882 = local_117;
                                                        if _e7882 {
                                                            let _e7885 = global.member_26[_e6515];
                                                            let _e7888 = global.member_15[_e6515];
                                                            let _e7897 = (_e7885.z * max((_e7888 * vec4<f32>(_e7879.x, _e7879.y, _e7879.z, 1f)).w, 0f));
                                                            let _e7900 = global.member_25[0u];
                                                            let _e7906 = global.member_25[1u];
                                                            let _e7909 = ((_e7879 + (_e1402 * (_e7897 * _e7900))) + (_e6529 * (_e7897 * _e7906)));
                                                            let _e7914 = (_e7888 * vec4<f32>(_e7909.x, _e7909.y, _e7909.z, 1f));
                                                            if (_e7914.w <= 0f) {
                                                                phi_24857_ = 1f;
                                                                break;
                                                            }
                                                            let _e7919 = (_e7914.xyz / vec3(_e7914.w));
                                                            let _e7921 = (_e7919.x < 0f);
                                                            phi_20715_ = _e7921;
                                                            if !(_e7921) {
                                                                phi_20715_ = (_e7919.x > 1f);
                                                            }
                                                            let _e7925 = phi_20715_;
                                                            phi_20722_ = _e7925;
                                                            if !(_e7925) {
                                                                phi_20722_ = (_e7919.y < 0f);
                                                            }
                                                            let _e7930 = phi_20722_;
                                                            phi_20729_ = _e7930;
                                                            if !(_e7930) {
                                                                phi_20729_ = (_e7919.y > 1f);
                                                            }
                                                            let _e7935 = phi_20729_;
                                                            phi_20736_ = _e7935;
                                                            if !(_e7935) {
                                                                phi_20736_ = (_e7919.z > 1f);
                                                            }
                                                            let _e7940 = phi_20736_;
                                                            if _e7940 {
                                                                phi_24857_ = 1f;
                                                                break;
                                                            }
                                                            let _e7943 = _e7885.xy;
                                                            let _e7945 = global.member_23;
                                                            let _e7946 = _e7945.zw;
                                                            let _e7949 = global.member_25[3u];
                                                            let _e7951 = (_e7943 + (_e7919.xy * _e7946));
                                                            let _e7953 = global.member_22;
                                                            let _e7954 = _e7953.xy;
                                                            let _e7955 = (_e7954 * 0.5f);
                                                            let _e7956 = (_e7943 + _e7955);
                                                            let _e7958 = ((_e7943 + _e7946) - _e7955);
                                                            let _e7963 = vec4<f32>(_e7956.x, _e7956.y, _e7958.x, _e7958.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e7967 = global.member_25[2u];
                                                                    let _e7968 = i32(_e7967);
                                                                    if (_e7968 > 0i) {
                                                                        let _e7973 = global.member_10[3u];
                                                                        let _e7981 = (fract((52.982918f * fract(dot((_e6444 + vec2((5.588238f * _e7973))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                        phi_24856_ = vec2<f32>(cos(_e7981), sin(_e7981));
                                                                        phi_24854_ = 0f;
                                                                        phi_24853_ = 0f;
                                                                        phi_24852_ = 0i;
                                                                        loop {
                                                                            let _e7988 = phi_24856_;
                                                                            let _e7990 = phi_24854_;
                                                                            let _e7992 = phi_24853_;
                                                                            let _e7994 = phi_24852_;
                                                                            local_118 = _e7992;
                                                                            local_119 = _e7990;
                                                                            if (_e7994 < _e7968) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e7998 = ((f32(_e7994) + 0.5f) * (1f / f32(_e7968)));
                                                                                let _e8002 = (1f - (0.5f * _e7998));
                                                                                let _e8007 = clamp((_e7951 + ((_e7988 * sqrt(_e7998)) * (_e7954 * _e7949))), _e7963.xy, _e7963.zw);
                                                                                let _e8012 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8007.x, _e8007.y, _e7919.z).xy, _e7919.z);
                                                                                phi_24856_ = vec2<f32>(((_e7988.x * -0.7373688f) - (_e7988.y * 0.6754903f)), ((_e7988.x * 0.6754903f) + (_e7988.y * -0.7373688f)));
                                                                                phi_24854_ = (_e7990 + _e8002);
                                                                                phi_24853_ = (_e7992 + (_e8002 * _e8012));
                                                                                phi_24852_ = (_e7994 + 1i);
                                                                            }
                                                                        }
                                                                        let _e8027 = local_118;
                                                                        let _e8029 = local_119;
                                                                        phi_24855_ = (_e8027 / _e8029);
                                                                        break;
                                                                    }
                                                                    switch bitcast<i32>(0u) {
                                                                        default: {
                                                                            let _e8034 = global.member_22[2u];
                                                                            let _e8035 = i32(_e8034);
                                                                            if (_e8035 <= 0i) {
                                                                                let _e8039 = clamp(_e7951, _e7963.xy, _e7963.zw);
                                                                                let _e8044 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8039.x, _e8039.y, _e7919.z).xy, _e7919.z);
                                                                                phi_24851_ = _e8044;
                                                                                break;
                                                                            }
                                                                            let _e8046 = ((_e7951 / _e7954) + vec2<f32>(0.5f, 0.5f));
                                                                            let _e8047 = floor(_e8046);
                                                                            let _e8048 = (_e8046 - _e8047);
                                                                            let _e8050 = (_e8035 == 1i);
                                                                            if _e8050 {
                                                                                let _e8051 = (_e8048 * 2f);
                                                                                local_9[0i] = (vec2<f32>(3f, 3f) - _e8051);
                                                                                local_9[1i] = (vec2<f32>(1f, 1f) + _e8051);
                                                                                let _e8057 = local_9[0i];
                                                                                local_10[0i] = (((vec2<f32>(2f, 2f) - _e8048) / _e8057) - vec2<f32>(1f, 1f));
                                                                                let _e8061 = local_9[1i];
                                                                                local_10[1i] = ((_e8048 / _e8061) + vec2<f32>(1f, 1f));
                                                                            } else {
                                                                                let _e8065 = (_e8048 * 3f);
                                                                                local_9[0i] = (vec2<f32>(4f, 4f) - _e8065);
                                                                                local_9[1i] = vec2<f32>(7f, 7f);
                                                                                local_9[2i] = (vec2<f32>(1f, 1f) + _e8065);
                                                                                let _e8073 = local_9[0i];
                                                                                local_10[0i] = (((vec2<f32>(3f, 3f) - (_e8048 * 2f)) / _e8073) - vec2<f32>(2f, 2f));
                                                                                let _e8078 = local_9[1i];
                                                                                local_10[1i] = ((vec2<f32>(3f, 3f) + _e8048) / _e8078);
                                                                                let _e8081 = local_9[2i];
                                                                                local_10[2i] = ((_e8048 / _e8081) + vec2<f32>(2f, 2f));
                                                                            }
                                                                            let _e8086 = select(3i, 2i, _e8050);
                                                                            phi_24844_ = 0f;
                                                                            phi_24841_ = 0i;
                                                                            loop {
                                                                                let _e8088 = phi_24844_;
                                                                                let _e8090 = phi_24841_;
                                                                                local_120 = _e8088;
                                                                                if (_e8090 < _e8086) {
                                                                                    phi_24850_ = _e8088;
                                                                                    phi_24847_ = 0i;
                                                                                    loop {
                                                                                        let _e8093 = phi_24850_;
                                                                                        let _e8095 = phi_24847_;
                                                                                        local_150 = _e8093;
                                                                                        if (_e8095 < _e8086) {
                                                                                            continue;
                                                                                        } else {
                                                                                            break;
                                                                                        }
                                                                                        continuing {
                                                                                            let _e8099 = local_10[_e8095][0u];
                                                                                            let _e8102 = local_10[_e8090][1u];
                                                                                            let _e8108 = clamp((_e7954 * ((_e8047 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8099, _e8102))), _e7963.xy, _e7963.zw);
                                                                                            let _e8111 = local_9[_e8095][0u];
                                                                                            let _e8114 = local_9[_e8090][1u];
                                                                                            let _e8120 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8108.x, _e8108.y, _e7919.z).xy, _e7919.z);
                                                                                            phi_24850_ = (_e8093 + ((_e8111 * _e8114) * _e8120));
                                                                                            phi_24847_ = (_e8095 + 1i);
                                                                                        }
                                                                                    }
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e9291 = local_150;
                                                                                    phi_24844_ = _e9291;
                                                                                    phi_24841_ = (_e8090 + 1i);
                                                                                }
                                                                            }
                                                                            let _e8126 = local_120;
                                                                            phi_24851_ = (_e8126 * select(0.0069444445f, 0.0625f, _e8050));
                                                                            break;
                                                                        }
                                                                    }
                                                                    let _e8129 = phi_24851_;
                                                                    phi_24855_ = _e8129;
                                                                    break;
                                                                }
                                                            }
                                                            let _e8131 = phi_24855_;
                                                            phi_24857_ = _e8131;
                                                            break;
                                                        }
                                                        let _e8133 = local_121;
                                                        let _e8134 = (_e6515 - _e8133);
                                                        if (_e8134 >= u32(_e7258)) {
                                                            phi_24857_ = 1f;
                                                            break;
                                                        }
                                                        let _e8139 = global.member_27[_e8134];
                                                        let _e8142 = global.member_28[_e8134];
                                                        let _e8144 = _e8139.xyz;
                                                        let _e8147 = (_e8139.w * length((_e7879 - _e8144)));
                                                        let _e8150 = global.member_25[0u];
                                                        let _e8156 = global.member_25[1u];
                                                        let _e8160 = (((_e7879 + (_e1402 * (_e8147 * _e8150))) + (_e6529 * (_e8147 * _e8156))) - _e8144);
                                                        let _e8161 = abs(_e8160);
                                                        let _e8164 = (_e8161.x >= _e8161.y);
                                                        phi_20808_ = _e8164;
                                                        if _e8164 {
                                                            phi_20808_ = (_e8161.x >= _e8161.z);
                                                        }
                                                        let _e8168 = phi_20808_;
                                                        if _e8168 {
                                                            phi_24823_ = select(1i, 0i, (_e8160.x > 0f));
                                                            phi_24821_ = _e8161.x;
                                                        } else {
                                                            let _e8173 = (_e8161.y >= _e8161.z);
                                                            if _e8173 {
                                                                phi_24824_ = select(3i, 2i, (_e8160.y > 0f));
                                                            } else {
                                                                phi_24824_ = select(5i, 4i, (_e8160.z > 0f));
                                                            }
                                                            let _e8181 = phi_24824_;
                                                            phi_24823_ = _e8181;
                                                            phi_24821_ = select(_e8161.z, _e8161.y, _e8173);
                                                        }
                                                        let _e8184 = phi_24823_;
                                                        let _e8186 = phi_24821_;
                                                        if (_e8186 <= 0f) {
                                                            phi_24857_ = 1f;
                                                            break;
                                                        }
                                                        local_11 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e8189 = local_11[_e8184];
                                                        local_12 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e8192 = local_12[_e8184];
                                                        let _e8197 = global.member_24[2u];
                                                        let _e8200 = (vec2<f32>(dot(_e8160, _e8189), dot(_e8160, _e8192)) / vec2((_e8186 * _e8197)));
                                                        let _e8204 = (_e8142.z + (_e8142.w / _e8186));
                                                        if (_e8204 > 1f) {
                                                            phi_24857_ = 1f;
                                                            break;
                                                        }
                                                        let _e8219 = global.member_24;
                                                        let _e8220 = _e8219.xy;
                                                        let _e8222 = (_e8142.xy + (vec2<f32>(f32((_e8184 - (i32(floor((f32(_e8184) / f32(3i)))) * 3i))), f32((_e8184 / 3i))) * _e8220));
                                                        let _e8232 = global.member_25[3u];
                                                        let _e8234 = (_e8222 + (vec2<f32>((0.5f + (0.5f * _e8200.x)), (0.5f - (0.5f * _e8200.y))) * _e8220));
                                                        let _e8236 = global.member_22;
                                                        let _e8237 = _e8236.xy;
                                                        let _e8238 = (_e8237 * 0.5f);
                                                        let _e8239 = (_e8222 + _e8238);
                                                        let _e8241 = ((_e8222 + _e8220) - _e8238);
                                                        let _e8246 = vec4<f32>(_e8239.x, _e8239.y, _e8241.x, _e8241.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e8250 = global.member_25[2u];
                                                                let _e8251 = i32(_e8250);
                                                                if (_e8251 > 0i) {
                                                                    let _e8256 = global.member_10[3u];
                                                                    let _e8264 = (fract((52.982918f * fract(dot((_e6444 + vec2((5.588238f * _e8256))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                    phi_24840_ = vec2<f32>(cos(_e8264), sin(_e8264));
                                                                    phi_24838_ = 0f;
                                                                    phi_24837_ = 0f;
                                                                    phi_24836_ = 0i;
                                                                    loop {
                                                                        let _e8271 = phi_24840_;
                                                                        let _e8273 = phi_24838_;
                                                                        let _e8275 = phi_24837_;
                                                                        let _e8277 = phi_24836_;
                                                                        local_122 = _e8275;
                                                                        local_123 = _e8273;
                                                                        if (_e8277 < _e8251) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e8281 = ((f32(_e8277) + 0.5f) * (1f / f32(_e8251)));
                                                                            let _e8285 = (1f - (0.5f * _e8281));
                                                                            let _e8290 = clamp((_e8234 + ((_e8271 * sqrt(_e8281)) * (_e8237 * _e8232))), _e8246.xy, _e8246.zw);
                                                                            let _e8295 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8290.x, _e8290.y, _e8204).xy, _e8204);
                                                                            phi_24840_ = vec2<f32>(((_e8271.x * -0.7373688f) - (_e8271.y * 0.6754903f)), ((_e8271.x * 0.6754903f) + (_e8271.y * -0.7373688f)));
                                                                            phi_24838_ = (_e8273 + _e8285);
                                                                            phi_24837_ = (_e8275 + (_e8285 * _e8295));
                                                                            phi_24836_ = (_e8277 + 1i);
                                                                        }
                                                                    }
                                                                    let _e8310 = local_122;
                                                                    let _e8312 = local_123;
                                                                    phi_24839_ = (_e8310 / _e8312);
                                                                    break;
                                                                }
                                                                switch bitcast<i32>(0u) {
                                                                    default: {
                                                                        let _e8317 = global.member_22[2u];
                                                                        let _e8318 = i32(_e8317);
                                                                        if (_e8318 <= 0i) {
                                                                            let _e8322 = clamp(_e8234, _e8246.xy, _e8246.zw);
                                                                            let _e8327 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8322.x, _e8322.y, _e8204).xy, _e8204);
                                                                            phi_24835_ = _e8327;
                                                                            break;
                                                                        }
                                                                        let _e8329 = ((_e8234 / _e8237) + vec2<f32>(0.5f, 0.5f));
                                                                        let _e8330 = floor(_e8329);
                                                                        let _e8331 = (_e8329 - _e8330);
                                                                        let _e8333 = (_e8318 == 1i);
                                                                        if _e8333 {
                                                                            let _e8334 = (_e8331 * 2f);
                                                                            local_7[0i] = (vec2<f32>(3f, 3f) - _e8334);
                                                                            local_7[1i] = (vec2<f32>(1f, 1f) + _e8334);
                                                                            let _e8340 = local_7[0i];
                                                                            local_8[0i] = (((vec2<f32>(2f, 2f) - _e8331) / _e8340) - vec2<f32>(1f, 1f));
                                                                            let _e8344 = local_7[1i];
                                                                            local_8[1i] = ((_e8331 / _e8344) + vec2<f32>(1f, 1f));
                                                                        } else {
                                                                            let _e8348 = (_e8331 * 3f);
                                                                            local_7[0i] = (vec2<f32>(4f, 4f) - _e8348);
                                                                            local_7[1i] = vec2<f32>(7f, 7f);
                                                                            local_7[2i] = (vec2<f32>(1f, 1f) + _e8348);
                                                                            let _e8356 = local_7[0i];
                                                                            local_8[0i] = (((vec2<f32>(3f, 3f) - (_e8331 * 2f)) / _e8356) - vec2<f32>(2f, 2f));
                                                                            let _e8361 = local_7[1i];
                                                                            local_8[1i] = ((vec2<f32>(3f, 3f) + _e8331) / _e8361);
                                                                            let _e8364 = local_7[2i];
                                                                            local_8[2i] = ((_e8331 / _e8364) + vec2<f32>(2f, 2f));
                                                                        }
                                                                        let _e8369 = select(3i, 2i, _e8333);
                                                                        phi_24828_ = 0f;
                                                                        phi_24825_ = 0i;
                                                                        loop {
                                                                            let _e8371 = phi_24828_;
                                                                            let _e8373 = phi_24825_;
                                                                            local_124 = _e8371;
                                                                            if (_e8373 < _e8369) {
                                                                                phi_24834_ = _e8371;
                                                                                phi_24831_ = 0i;
                                                                                loop {
                                                                                    let _e8376 = phi_24834_;
                                                                                    let _e8378 = phi_24831_;
                                                                                    local_151 = _e8376;
                                                                                    if (_e8378 < _e8369) {
                                                                                        continue;
                                                                                    } else {
                                                                                        break;
                                                                                    }
                                                                                    continuing {
                                                                                        let _e8382 = local_8[_e8378][0u];
                                                                                        let _e8385 = local_8[_e8373][1u];
                                                                                        let _e8391 = clamp((_e8237 * ((_e8330 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8382, _e8385))), _e8246.xy, _e8246.zw);
                                                                                        let _e8394 = local_7[_e8378][0u];
                                                                                        let _e8397 = local_7[_e8373][1u];
                                                                                        let _e8403 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8391.x, _e8391.y, _e8204).xy, _e8204);
                                                                                        phi_24834_ = (_e8376 + ((_e8394 * _e8397) * _e8403));
                                                                                        phi_24831_ = (_e8378 + 1i);
                                                                                    }
                                                                                }
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e9311 = local_151;
                                                                                phi_24828_ = _e9311;
                                                                                phi_24825_ = (_e8373 + 1i);
                                                                            }
                                                                        }
                                                                        let _e8409 = local_124;
                                                                        phi_24835_ = (_e8409 * select(0.0069444445f, 0.0625f, _e8333));
                                                                        break;
                                                                    }
                                                                }
                                                                let _e8412 = phi_24835_;
                                                                phi_24839_ = _e8412;
                                                                break;
                                                            }
                                                        }
                                                        let _e8414 = phi_24839_;
                                                        phi_24857_ = _e8414;
                                                        break;
                                                    }
                                                }
                                                let _e8416 = phi_24857_;
                                                local_149 = (_e7837 + ((_e7835 - _e7874) * _e8416));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9273 = local_148;
                                                phi_24820_ = _e9273;
                                                let _e9276 = local_149;
                                                phi_24819_ = _e9276;
                                                phi_24818_ = (_e7839 + 1i);
                                            }
                                        }
                                        let _e9321 = local_152;
                                        phi_24898_ = _e9321;
                                        break;
                                    }
                                }
                                let _e8421 = phi_24898_;
                                phi_24899_ = _e8421;
                            } else {
                                let _e8425 = global_23.member_1[1u];
                                let _e8428 = ((1200f / _e5488) / (0.6f + (6f * _e8425)));
                                let _e8430 = (-(_e8428) * _e8428);
                                phi_24899_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8430 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8430 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8430 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8430 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8430 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8430 * 0.13495277f))));
                            }
                            let _e8455 = phi_24899_;
                            let _e8456 = dot(_e1402, _e6529);
                            phi_25738_ = (_e7159 + ((_e8455 * _e6550) * (((smoothstep(0.1f, -0.3f, _e8456) * clamp((0.3f - _e8456), 0f, 1f)) * _e5476) * 2f)));
                        }
                        let _e8467 = phi_25738_;
                        local_143 = _e8467;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e9180 = local_142;
                        phi_24666_ = _e9180;
                        let _e9183 = local_143;
                        phi_24625_ = _e9183;
                        phi_24554_ = (_e6499 + bitcast<u32>(1i));
                    }
                }
                let _e9326 = local_153;
                phi_24635_ = _e9326;
                let _e9329 = local_154;
                phi_24623_ = _e9329;
            }
            let _e8471 = phi_24635_;
            let _e8473 = phi_24623_;
            let _e8476 = global_23.member_2[0u];
            let _e8479 = global_23.member_2[1u];
            let _e8482 = global_23.member_2[2u];
            let _e8485 = clamp((_e3079 * mix(_e8476, _e8479, _e8482)), 0.045f, 1f);
            let _e8487 = reflect(-(_e1397), _e5448);
            let _e8490 = global.member_29[0u];
            let _e8491 = (_e8490 > 0.5f);
            if _e8491 {
                let _e8493 = global.member_29;
                let _e8500 = ((_e8493.z * _e5448.x) - (_e8493.w * _e5448.z));
                let _e8504 = ((_e8493.w * _e5448.x) + (_e8493.z * _e5448.z));
                let _e8508 = (1.092548f * _e8500);
                local_6 = array<f32, 9>(0.282095f, (0.488603f * _e5448.y), (0.488603f * _e8504), (0.488603f * _e8500), (_e8508 * _e5448.y), ((1.092548f * _e5448.y) * _e8504), (0.315392f * (((3f * _e8504) * _e8504) - 1f)), (_e8508 * _e8504), (0.546274f * ((_e8500 * _e8500) - (_e5448.y * _e5448.y))));
                phi_24590_ = vec3<f32>(0f, 0f, 0f);
                phi_24589_ = 0i;
                loop {
                    let _e8523 = phi_24590_;
                    let _e8525 = phi_24589_;
                    local_125 = _e8523;
                    if (_e8525 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8529 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e8525, 0i)), 0i);
                        let _e8532 = local_6[_e8525];
                        phi_24590_ = (_e8523 + (_e8529.xyz * _e8532));
                        phi_24589_ = (_e8525 + 1i);
                    }
                }
                let _e8537 = local_125;
                let _e8541 = global.member_29[1u];
                let _e8559 = vec2<f32>(((atan2(((_e8493.z * _e8487.x) - (_e8493.w * _e8487.z)), -(((_e8493.w * _e8487.x) + (_e8493.z * _e8487.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e8487.y, -1f, 1f)) * 0.31830987f));
                let _e8560 = (_e8485 * 5f);
                let _e8562 = min(i32(_e8560), 4i);
                local_4 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e8564 = local_4[_e8562];
                let _e8568 = ((_e8559 * vec2<f32>(_e8564.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e8569 = floor(_e8568);
                let _e8570 = (_e8568 - _e8569);
                let _e8572 = i32(_e8569.x);
                let _e8574 = i32(_e8569.y);
                phi_24591_ = _e8572;
                if (_e8572 < 0i) {
                    phi_24591_ = (_e8572 + _e8564.z);
                }
                let _e8579 = phi_24591_;
                phi_24592_ = _e8579;
                if (_e8579 >= _e8564.z) {
                    phi_24592_ = (_e8579 - _e8564.z);
                }
                let _e8584 = phi_24592_;
                let _e8585 = (_e8584 + 1i);
                let _e8587 = select(_e8585, 0i, (_e8585 == _e8564.z));
                let _e8591 = min((_e8574 + 1i), (_e8564.w - 1i));
                let _e8592 = max(_e8574, 0i);
                let _e8593 = _e8564.xy;
                let _e8596 = textureLoad(global_5, (_e8593 + vec2<i32>(_e8584, _e8592)), 0i);
                let _e8600 = textureLoad(global_5, (_e8593 + vec2<i32>(_e8587, _e8592)), 0i);
                let _e8604 = textureLoad(global_5, (_e8593 + vec2<i32>(_e8584, _e8591)), 0i);
                let _e8608 = textureLoad(global_5, (_e8593 + vec2<i32>(_e8587, _e8591)), 0i);
                let _e8611 = vec3(_e8570.x);
                local_5 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e8619 = local_5[(_e8562 + 1i)];
                let _e8623 = ((_e8559 * vec2<f32>(_e8619.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e8624 = floor(_e8623);
                let _e8625 = (_e8623 - _e8624);
                let _e8627 = i32(_e8624.x);
                let _e8629 = i32(_e8624.y);
                phi_24598_ = _e8627;
                if (_e8627 < 0i) {
                    phi_24598_ = (_e8627 + _e8619.z);
                }
                let _e8634 = phi_24598_;
                phi_24599_ = _e8634;
                if (_e8634 >= _e8619.z) {
                    phi_24599_ = (_e8634 - _e8619.z);
                }
                let _e8639 = phi_24599_;
                let _e8640 = (_e8639 + 1i);
                let _e8642 = select(_e8640, 0i, (_e8640 == _e8619.z));
                let _e8646 = min((_e8629 + 1i), (_e8619.w - 1i));
                let _e8647 = max(_e8629, 0i);
                let _e8648 = _e8619.xy;
                let _e8651 = textureLoad(global_5, (_e8648 + vec2<i32>(_e8639, _e8647)), 0i);
                let _e8655 = textureLoad(global_5, (_e8648 + vec2<i32>(_e8642, _e8647)), 0i);
                let _e8659 = textureLoad(global_5, (_e8648 + vec2<i32>(_e8639, _e8646)), 0i);
                let _e8663 = textureLoad(global_5, (_e8648 + vec2<i32>(_e8642, _e8646)), 0i);
                let _e8666 = vec3(_e8625.x);
                phi_24612_ = (mix(mix(mix(_e8596.xyz, _e8600.xyz, _e8611), mix(_e8604.xyz, _e8608.xyz, _e8611), vec3(_e8570.y)), mix(mix(_e8651.xyz, _e8655.xyz, _e8666), mix(_e8659.xyz, _e8663.xyz, _e8666), vec3(_e8625.y)), vec3((_e8560 - f32(_e8562)))) * _e8541);
                phi_24605_ = (max(_e8537, vec3<f32>(0f, 0f, 0f)) * _e8541);
            } else {
                let _e8678 = global.member_9;
                let _e8679 = _e8678.xyz;
                let _e8681 = global.member_8;
                let _e8682 = _e8681.xyz;
                let _e8690 = global.member_8[3u];
                let _e8691 = (mix(_e8679, _e8682, vec3(((_e5448.y * 0.5f) + 0.5f))) * _e8690);
                phi_24612_ = mix((mix(_e8679, _e8682, vec3(((_e8487.y * 0.5f) + 0.5f))) * _e8690), _e8691, vec3(_e8485));
                phi_24605_ = _e8691;
            }
            let _e8701 = phi_24612_;
            let _e8703 = phi_24605_;
            if _e8491 {
                let _e8708 = textureSample(global_7, global_8, (((vec2<f32>(_e5450, _e8485) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_24613_ = _e8708.xy;
            } else {
                let _e8711 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e8485) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_24613_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e8711.x * _e8711.x), exp2((-9.28f * _e5450))) * _e8711.x) + _e8711.y)) + _e8711.zw);
            }
            let _e8724 = phi_24613_;
            let _e8729 = ((_e5454 * _e8724.x) + vec3(_e8724.y));
            let _e8738 = (_e8471 + ((_e8729 * _e8701) * _e2252));
            phi_25287_ = _e8738;
            phi_25127_ = (((_e2158 * (1f - _e3077)) * ((_e8473 * (vec3<f32>(1f, 1f, 1f) - _e5454)) + (((vec3<f32>(1f, 1f, 1f) - _e8729) * _e8703) * _e2252))) + _e8738);
        }
        let _e8742 = phi_25287_;
        let _e8744 = phi_25127_;
        phi_25282_ = _e8742;
        phi_25124_ = _e8744;
    }
    let _e8746 = phi_25282_;
    let _e8748 = phi_25124_;
    let _e8751 = global_9.member_1[1u];
    let _e8755 = global_9.member_5;
    let _e8757 = textureSample(global_31, global_6, _e418);
    let _e8760 = global_29;
    let _e8766 = -(length(_e1396));
    let _e8769 = global.member_7[3u];
    let _e8775 = global.member_9[3u];
    phi_25278_ = (1f - exp((_e8766 * _e8769)));
    if (_e8775 != 0f) {
        let _e8779 = (_e8775 * (_e1395 - _e1394).y);
        if (abs(_e8779) < 0.0001f) {
            phi_25275_ = (1f - (0.5f * _e8779));
        } else {
            phi_25275_ = ((1f - exp(min(-(_e8779), 60f))) / _e8779);
        }
        let _e8790 = phi_25275_;
        let _e8794 = global.member_6[1u];
        let _e8797 = global.member_6[3u];
        phi_25278_ = (1f - exp(((_e8766 * (_e8769 * exp(min((-(_e8775) * (_e8794 - _e8797)), 30f)))) * _e8790)));
    }
    let _e8808 = phi_25278_;
    let _e8810 = global.member_7;
    let _e8813 = mix((mix(_e8748, _e2158, vec3(_e8751)) + ((_e8755.xyz * _e8757.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8760.yzw))), _e8810.xyz, vec3(_e8808));
    let _e8816 = global.member_33[3u];
    phi_25293_ = _e8813;
    if (_e8816 > 0.5f) {
        phi_25293_ = (_e8813 / (vec3<f32>(1f, 1f, 1f) + _e8813));
    }
    let _e8821 = phi_25293_;
    let _e8824 = global_23.member_1[3u];
    let _e8825 = (_e8824 > 0.5f);
    phi_6263_ = _e8825;
    if _e8825 {
        phi_6263_ = (_e8816 < 0.5f);
    }
    let _e8828 = phi_6263_;
    phi_25294_ = ((_e586 * _e589) * _e576.w);
    if _e8828 {
        phi_25294_ = (-1f - max(dot((_e8746 * (1f - _e8808)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e8835 = phi_25294_;
    global_32 = vec4<f32>(_e8821.x, _e8821.y, _e8821.z, _e8835);
    let _e8840 = global_34;
    let _e8841 = global_35;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8841.w <= 0f) {
                phi_25524_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_25524_ = (((_e8841.xy / vec2(_e8841.w)) - (_e8840.xy / vec2(_e8840.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8855 = phi_25524_;
    global_33 = _e8855;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @builtin(front_facing) param_8: bool, @location(2) param_9: vec2<f32>, @location(3) param_10: vec4<f32>, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_10 = param_1;
    global_11 = param_2;
    global_12 = param_3;
    global_13 = param_4;
    global_14 = param_5;
    global_15 = param_6;
    global_18 = param_7;
    global_24 = param_8;
    global_25 = param_9;
    global_27 = param_10;
    global_29 = param_11;
    global_34 = param_12;
    global_35 = param_13;
    function_();
    let _e30 = global_32;
    let _e31 = global_33;
    return FragmentOutput(_e30, _e31);
}

// Generated from mesh_skin_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 0c3f8e42287e2d00
// glsl-fnv1a64: 8bb6ea71ab4562e0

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
var<private> global_28: vec4<f32>;
@group(2) @binding(12) 
var global_29: texture_2d<f32>;
var<private> global_30: vec4<f32>;
@group(2) @binding(10) 
var global_31: texture_2d<f32>;
var<private> global_32: vec4<f32>;
@group(2) @binding(13) 
var global_33: texture_2d<f32>;
var<private> global_34: vec4<f32>;
var<private> global_35: vec2<f32>;
var<private> global_36: vec4<f32>;
var<private> global_37: vec4<f32>;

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
    var phi_23279_: vec2<f32>;
    var phi_23280_: vec2<f32>;
    var phi_23281_: vec2<f32>;
    var phi_23282_: vec2<f32>;
    var phi_23283_: vec2<f32>;
    var phi_23284_: vec2<f32>;
    var phi_23285_: vec2<f32>;
    var phi_23286_: vec2<f32>;
    var phi_23287_: vec2<f32>;
    var phi_23288_: vec4<f32>;
    var phi_23289_: vec4<f32>;
    var phi_23290_: vec4<f32>;
    var phi_23461_: vec4<f32>;
    var phi_23439_: vec2<f32>;
    var phi_23412_: vec4<f32>;
    var phi_23392_: vec2<f32>;
    var phi_23367_: vec4<f32>;
    var phi_23348_: vec2<f32>;
    var phi_23329_: vec3<f32>;
    var phi_23309_: vec3<f32>;
    var phi_23291_: vec4<f32>;
    var phi_23294_: vec3<f32>;
    var phi_23292_: f32;
    var local_47: vec3<f32>;
    var phi_24283_: vec2<f32>;
    var phi_24210_: f32;
    var phi_23630_: vec3<f32>;
    var phi_23297_: vec3<f32>;
    var phi_23324_: vec3<f32>;
    var phi_24094_: vec4<f32>;
    var phi_23306_: vec3<f32>;
    var phi_23298_: vec3<f32>;
    var phi_23379_: vec2<f32>;
    var phi_23380_: vec3<f32>;
    var phi_23430_: vec3<f32>;
    var phi_23423_: vec2<f32>;
    var phi_23424_: vec3<f32>;
    var phi_23479_: vec3<f32>;
    var phi_23472_: vec2<f32>;
    var phi_23473_: vec3<f32>;
    var phi_23480_: vec3<f32>;
    var phi_23300_: vec2<f32>;
    var phi_23301_: vec3<f32>;
    var phi_23486_: vec3<f32>;
    var phi_23485_: vec3<f32>;
    var phi_23484_: vec3<f32>;
    var phi_23481_: f32;
    var phi_5777_: bool;
    var phi_24366_: vec3<f32>;
    var phi_23487_: i32;
    var phi_8041_: bool;
    var local_48: i32;
    var local_49: i32;
    var phi_23489_: f32;
    var local_50: i32;
    var local_51: i32;
    var phi_8231_: bool;
    var phi_8238_: bool;
    var phi_8245_: bool;
    var local_52: i32;
    var local_53: i32;
    var local_54: i32;
    var local_55: f32;
    var phi_23506_: vec2<f32>;
    var phi_23504_: f32;
    var phi_23503_: f32;
    var phi_23502_: i32;
    var local_56: f32;
    var local_57: f32;
    var phi_23494_: f32;
    var phi_23491_: i32;
    var phi_23500_: f32;
    var phi_23497_: i32;
    var local_58: f32;
    var phi_23501_: f32;
    var phi_23505_: f32;
    var phi_23507_: f32;
    var local_59: i32;
    var local_60: i32;
    var local_61: i32;
    var local_62: bool;
    var phi_23518_: f32;
    var phi_8717_: bool;
    var phi_8724_: bool;
    var phi_8731_: bool;
    var local_63: f32;
    var phi_23536_: vec2<f32>;
    var phi_23534_: f32;
    var phi_23533_: f32;
    var phi_23532_: i32;
    var local_64: f32;
    var local_65: f32;
    var phi_23524_: f32;
    var phi_23521_: i32;
    var phi_23530_: f32;
    var phi_23527_: i32;
    var local_66: f32;
    var phi_23531_: f32;
    var phi_23535_: f32;
    var phi_23537_: f32;
    var phi_23563_: f32;
    var phi_23560_: vec3<f32>;
    var phi_23562_: f32;
    var phi_23559_: vec3<f32>;
    var phi_23565_: vec3<f32>;
    var phi_23564_: f32;
    var local_67: f32;
    var phi_23595_: f32;
    var phi_23594_: f32;
    var phi_23593_: i32;
    var phi_23605_: f32;
    var phi_23601_: f32;
    var phi_23596_: i32;
    var phi_9214_: bool;
    var phi_9222_: bool;
    var local_68: f32;
    var phi_9259_: bool;
    var phi_25696_: f32;
    var phi_25695_: f32;
    var local_69: f32;
    var local_70: f32;
    var local_71: f32;
    var phi_23610_: f32;
    var phi_24420_: f32;
    var phi_24419_: f32;
    var phi_24348_: vec3<f32>;
    var phi_23936_: vec4<f32>;
    var phi_24038_: vec4<f32>;
    var phi_24039_: vec4<f32>;
    var phi_24040_: vec4<f32>;
    var phi_24041_: f32;
    var phi_24066_: vec4<f32>;
    var phi_24078_: vec4<f32>;
    var phi_24079_: vec4<f32>;
    var phi_24080_: vec4<f32>;
    var phi_24147_: f32;
    var phi_24434_: f32;
    var phi_25134_: vec3<f32>;
    var phi_25133_: i32;
    var local_72: vec3<f32>;
    var phi_25135_: vec3<f32>;
    var phi_25145_: vec3<f32>;
    var phi_25142_: u32;
    var phi_9815_: bool;
    var phi_9822_: bool;
    var phi_9829_: bool;
    var phi_9836_: bool;
    var phi_25579_: vec2<f32>;
    var phi_25577_: f32;
    var phi_25576_: f32;
    var phi_25575_: i32;
    var local_73: f32;
    var local_74: f32;
    var phi_25567_: f32;
    var phi_25564_: i32;
    var phi_25573_: f32;
    var phi_25570_: i32;
    var local_75: f32;
    var phi_25574_: f32;
    var phi_25578_: f32;
    var phi_9908_: bool;
    var phi_25547_: i32;
    var phi_25546_: i32;
    var phi_25544_: f32;
    var phi_25563_: vec2<f32>;
    var phi_25561_: f32;
    var phi_25560_: f32;
    var phi_25559_: i32;
    var local_76: f32;
    var local_77: f32;
    var phi_25551_: f32;
    var phi_25548_: i32;
    var phi_25557_: f32;
    var phi_25554_: i32;
    var local_78: f32;
    var phi_25558_: f32;
    var phi_25562_: f32;
    var phi_25580_: f32;
    var phi_25646_: vec3<f32>;
    var phi_25144_: vec3<f32>;
    var phi_24177_: vec4<f32>;
    var phi_24191_: vec4<f32>;
    var phi_24192_: vec4<f32>;
    var phi_24193_: vec4<f32>;
    var phi_24436_: f32;
    var phi_24435_: f32;
    var phi_25035_: vec2<f32>;
    var phi_25036_: vec3<f32>;
    var phi_25037_: vec3<f32>;
    var phi_25038_: vec3<f32>;
    var phi_25042_: vec3<f32>;
    var phi_25041_: vec3<f32>;
    var phi_25040_: vec3<f32>;
    var local_79: vec3<f32>;
    var phi_11020_: bool;
    var local_80: vec3<f32>;
    var local_81: vec3<f32>;
    var local_82: vec3<f32>;
    var phi_25046_: vec2<f32>;
    var phi_25053_: f32;
    var phi_25051_: f32;
    var phi_25047_: vec3<f32>;
    var phi_25056_: vec3<f32>;
    var phi_25055_: i32;
    var local_83: vec3<f32>;
    var phi_25057_: i32;
    var phi_25058_: i32;
    var phi_25064_: i32;
    var phi_25065_: i32;
    var phi_25078_: vec3<f32>;
    var phi_25071_: vec3<f32>;
    var phi_25105_: vec3<f32>;
    var phi_25091_: vec3<f32>;
    var phi_25087_: u32;
    var phi_25104_: vec3<f32>;
    var phi_25090_: vec3<f32>;
    var phi_25088_: vec2<f32>;
    var phi_24437_: vec3<f32>;
    var phi_14907_: bool;
    var phi_24438_: f32;
    var phi_24439_: f32;
    var phi_24440_: i32;
    var phi_24446_: vec3<f32>;
    var phi_24448_: vec3<f32>;
    var phi_24450_: vec3<f32>;
    var phi_24452_: vec3<f32>;
    var phi_24451_: i32;
    var local_84: vec3<f32>;
    var phi_24453_: vec3<f32>;
    var phi_24459_: f32;
    var phi_24460_: vec3<f32>;
    var phi_15036_: bool;
    var phi_15042_: bool;
    var phi_24465_: i32;
    var phi_16727_: bool;
    var local_85: i32;
    var local_86: i32;
    var local_87: i32;
    var phi_16916_: bool;
    var phi_16923_: bool;
    var phi_16930_: bool;
    var local_88: i32;
    var local_89: i32;
    var phi_24467_: f32;
    var local_90: f32;
    var phi_24483_: vec2<f32>;
    var phi_24481_: f32;
    var phi_24480_: f32;
    var phi_24479_: i32;
    var local_91: f32;
    var local_92: f32;
    var phi_24471_: f32;
    var phi_24468_: i32;
    var phi_24477_: f32;
    var phi_24474_: i32;
    var local_93: f32;
    var phi_24478_: f32;
    var phi_24482_: f32;
    var phi_24484_: f32;
    var phi_24487_: vec3<f32>;
    var phi_24486_: vec3<f32>;
    var phi_24485_: i32;
    var local_94: mat4x4<f32>;
    var phi_17445_: bool;
    var phi_17452_: bool;
    var phi_17459_: bool;
    var local_95: i32;
    var local_96: i32;
    var local_97: mat4x4<f32>;
    var local_98: mat4x4<f32>;
    var local_99: mat4x4<f32>;
    var phi_24500_: f32;
    var local_100: f32;
    var phi_24516_: vec2<f32>;
    var phi_24514_: f32;
    var phi_24513_: f32;
    var phi_24512_: i32;
    var local_101: f32;
    var local_102: f32;
    var phi_24504_: f32;
    var phi_24501_: i32;
    var phi_24510_: f32;
    var phi_24507_: i32;
    var local_103: f32;
    var phi_24511_: f32;
    var phi_24515_: f32;
    var phi_24517_: f32;
    var phi_24540_: vec3<f32>;
    var phi_24541_: vec3<f32>;
    var phi_24643_: vec3<f32>;
    var phi_24685_: vec3<f32>;
    var phi_24644_: vec3<f32>;
    var phi_24573_: u32;
    var phi_18204_: bool;
    var phi_18211_: bool;
    var phi_18218_: bool;
    var phi_18225_: bool;
    var phi_24721_: vec2<f32>;
    var phi_24719_: f32;
    var phi_24718_: f32;
    var phi_24717_: i32;
    var local_104: f32;
    var local_105: f32;
    var phi_24709_: f32;
    var phi_24706_: i32;
    var phi_24715_: f32;
    var phi_24712_: i32;
    var local_106: f32;
    var phi_24716_: f32;
    var phi_24720_: f32;
    var phi_18297_: bool;
    var phi_24689_: i32;
    var phi_24688_: i32;
    var phi_24686_: f32;
    var phi_24705_: vec2<f32>;
    var phi_24703_: f32;
    var phi_24702_: f32;
    var phi_24701_: i32;
    var local_107: f32;
    var local_108: f32;
    var phi_24693_: f32;
    var phi_24690_: i32;
    var phi_24699_: f32;
    var phi_24696_: i32;
    var local_109: f32;
    var phi_24700_: f32;
    var phi_24704_: f32;
    var phi_24722_: f32;
    var phi_24723_: f32;
    var phi_24725_: vec3<f32>;
    var phi_24724_: i32;
    var local_110: vec3<f32>;
    var phi_24726_: vec3<f32>;
    var phi_24773_: f32;
    var phi_24774_: vec3<f32>;
    var phi_15154_: bool;
    var phi_19671_: bool;
    var phi_19678_: bool;
    var phi_19685_: bool;
    var phi_19692_: bool;
    var phi_24835_: vec2<f32>;
    var phi_24833_: f32;
    var phi_24832_: f32;
    var phi_24831_: i32;
    var local_111: f32;
    var local_112: f32;
    var phi_24823_: f32;
    var phi_24820_: i32;
    var phi_24829_: f32;
    var phi_24826_: i32;
    var local_113: f32;
    var phi_24830_: f32;
    var phi_24834_: f32;
    var phi_19764_: bool;
    var phi_24803_: i32;
    var phi_24802_: i32;
    var phi_24800_: f32;
    var phi_24819_: vec2<f32>;
    var phi_24817_: f32;
    var phi_24816_: f32;
    var phi_24815_: i32;
    var local_114: f32;
    var local_115: f32;
    var phi_24807_: f32;
    var phi_24804_: i32;
    var phi_24813_: f32;
    var phi_24810_: i32;
    var local_116: f32;
    var phi_24814_: f32;
    var phi_24818_: f32;
    var phi_24836_: f32;
    var phi_24839_: vec3<f32>;
    var phi_24838_: vec3<f32>;
    var phi_24837_: i32;
    var local_117: bool;
    var phi_20734_: bool;
    var phi_20741_: bool;
    var phi_20748_: bool;
    var phi_20755_: bool;
    var phi_24875_: vec2<f32>;
    var phi_24873_: f32;
    var phi_24872_: f32;
    var phi_24871_: i32;
    var local_118: f32;
    var local_119: f32;
    var phi_24863_: f32;
    var phi_24860_: i32;
    var phi_24869_: f32;
    var phi_24866_: i32;
    var local_120: f32;
    var phi_24870_: f32;
    var phi_24874_: f32;
    var local_121: u32;
    var phi_20827_: bool;
    var phi_24843_: i32;
    var phi_24842_: i32;
    var phi_24840_: f32;
    var phi_24859_: vec2<f32>;
    var phi_24857_: f32;
    var phi_24856_: f32;
    var phi_24855_: i32;
    var local_122: f32;
    var local_123: f32;
    var phi_24847_: f32;
    var phi_24844_: i32;
    var phi_24853_: f32;
    var phi_24850_: i32;
    var local_124: f32;
    var phi_24854_: f32;
    var phi_24858_: f32;
    var phi_24876_: f32;
    var phi_24917_: vec3<f32>;
    var phi_24918_: vec3<f32>;
    var phi_25757_: vec3<f32>;
    var phi_24654_: vec3<f32>;
    var phi_24642_: vec3<f32>;
    var phi_24609_: vec3<f32>;
    var phi_24608_: i32;
    var local_125: vec3<f32>;
    var phi_24610_: i32;
    var phi_24611_: i32;
    var phi_24617_: i32;
    var phi_24618_: i32;
    var phi_24631_: vec3<f32>;
    var phi_24624_: vec3<f32>;
    var phi_24632_: vec2<f32>;
    var phi_25306_: vec3<f32>;
    var phi_25146_: vec3<f32>;
    var phi_25301_: vec3<f32>;
    var phi_25143_: vec3<f32>;
    var phi_25294_: f32;
    var phi_25297_: f32;
    var phi_25312_: vec3<f32>;
    var phi_6282_: bool;
    var phi_25313_: f32;
    var phi_25543_: vec2<f32>;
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

    let _e404 = global_9.member_2;
    let _e406 = global_25;
    let _e410 = global_9.member_2[2u];
    let _e413 = global_9.member_3;
    let _e418 = global_9.member_3[2u];
    let _e420 = vec2<f32>((dot(_e404.xy, _e406) + _e410), (dot(_e413.xy, _e406) + _e418));
    let _e423 = global_9.member_7[0u];
    let _e424 = (_e423 > 0f);
    if _e424 {
        let _e427 = global_9.member_7[1u];
        let _e428 = global_13;
        let _e429 = global_14;
        let _e430 = global_15;
        let _e433 = global_10;
        let _e436 = normalize((transpose(mat3x3<f32>(_e428, _e429, _e430)) * normalize(_e433)));
        let _e439 = max((abs(_e436) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e440 = (_e439 * _e439);
        let _e448 = (_e440 / vec3(max(((_e440.x + _e440.y) + _e440.z), 0.00000001f)));
        let _e449 = global_12;
        let _e450 = (_e449 * _e423);
        let _e451 = dpdx(_e449);
        let _e452 = (_e451 * _e423);
        let _e453 = dpdy(_e449);
        let _e454 = (_e453 * _e423);
        let _e456 = global_9.member_7;
        let _e457 = _e456.zw;
        let _e460 = ((_e427 > 0.5f) && (_e427 < 1.5f));
        if _e460 {
            phi_23279_ = _e450.yz;
        } else {
            phi_23279_ = vec2<f32>(_e450.z, -(_e450.y));
        }
        let _e467 = phi_23279_;
        let _e468 = (_e467 + _e457);
        let _e469 = (_e427 > 1.5f);
        if _e469 {
            phi_23280_ = _e450.zx;
        } else {
            phi_23280_ = _e450.xz;
        }
        let _e473 = phi_23280_;
        let _e474 = (_e473 + _e457);
        if _e460 {
            phi_23281_ = _e450.yx;
        } else {
            phi_23281_ = vec2<f32>(_e450.x, -(_e450.y));
        }
        let _e481 = phi_23281_;
        let _e482 = (_e481 + _e457);
        if _e460 {
            phi_23282_ = _e452.yz;
        } else {
            phi_23282_ = vec2<f32>(_e452.z, -(_e452.y));
        }
        let _e489 = phi_23282_;
        if _e460 {
            phi_23283_ = _e454.yz;
        } else {
            phi_23283_ = vec2<f32>(_e454.z, -(_e454.y));
        }
        let _e496 = phi_23283_;
        let _e501 = vec4<f32>(_e489.x, _e489.y, _e496.x, _e496.y);
        if _e469 {
            phi_23284_ = _e452.zx;
        } else {
            phi_23284_ = _e452.xz;
        }
        let _e505 = phi_23284_;
        if _e469 {
            phi_23285_ = _e454.zx;
        } else {
            phi_23285_ = _e454.xz;
        }
        let _e509 = phi_23285_;
        let _e514 = vec4<f32>(_e505.x, _e505.y, _e509.x, _e509.y);
        if _e460 {
            phi_23286_ = _e452.yx;
        } else {
            phi_23286_ = vec2<f32>(_e452.x, -(_e452.y));
        }
        let _e521 = phi_23286_;
        if _e460 {
            phi_23287_ = _e454.yx;
        } else {
            phi_23287_ = vec2<f32>(_e454.x, -(_e454.y));
        }
        let _e528 = phi_23287_;
        let _e533 = vec4<f32>(_e521.x, _e521.y, _e528.x, _e528.y);
        phi_23288_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e448.x > 0f) {
            let _e538 = textureSampleGrad(global_26, global_6, _e468, _e501.xy, _e501.zw);
            phi_23288_ = (_e538 * _e448.x);
        }
        let _e541 = phi_23288_;
        phi_23289_ = _e541;
        if (_e448.y > 0f) {
            let _e546 = textureSampleGrad(global_26, global_6, _e474, _e514.xy, _e514.zw);
            phi_23289_ = (_e541 + (_e546 * _e448.y));
        }
        let _e550 = phi_23289_;
        phi_23290_ = _e550;
        if (_e448.z > 0f) {
            let _e555 = textureSampleGrad(global_26, global_6, _e482, _e533.xy, _e533.zw);
            phi_23290_ = (_e550 + (_e555 * _e448.z));
        }
        let _e559 = phi_23290_;
        phi_23461_ = _e533;
        phi_23439_ = _e482;
        phi_23412_ = _e514;
        phi_23392_ = _e474;
        phi_23367_ = _e501;
        phi_23348_ = _e468;
        phi_23329_ = _e448;
        phi_23309_ = _e436;
        phi_23291_ = _e559;
    } else {
        let _e560 = textureSample(global_26, global_6, _e420);
        phi_23461_ = vec4<f32>();
        phi_23439_ = vec2<f32>();
        phi_23412_ = vec4<f32>();
        phi_23392_ = vec2<f32>();
        phi_23367_ = vec4<f32>();
        phi_23348_ = vec2<f32>();
        phi_23329_ = vec3<f32>();
        phi_23309_ = vec3<f32>();
        phi_23291_ = _e560;
    }
    let _e562 = phi_23461_;
    let _e564 = phi_23439_;
    let _e566 = phi_23412_;
    let _e568 = phi_23392_;
    let _e570 = phi_23367_;
    let _e572 = phi_23348_;
    let _e574 = phi_23329_;
    let _e576 = phi_23309_;
    let _e578 = phi_23291_;
    let _e579 = global_27;
    let _e580 = _e579.xyz;
    let _e582 = global_9.member;
    let _e585 = _e578.xyz;
    let _e588 = global_27[3u];
    let _e591 = global_9.member[3u];
    let _e595 = global_28;
    let _e597 = (((_e580 * _e582.xyz) * _e585) * _e595.xyz);
    let _e599 = global_28[3u];
    let _e603 = global_9.member_1[0u];
    phi_23294_ = _e597;
    if (_e603 > 0.5f) {
        let _e605 = global_18;
        let _e608 = floor((_e605.xz * vec2<f32>(0.5f, 0.5f)));
        let _e612 = abs((_e608.x + _e608.y));
        phi_23294_ = (_e597 * select(0.75f, 1f, ((_e612 - (floor((_e612 / 2f)) * 2f)) < 0.5f)));
    }
    let _e621 = phi_23294_;
    let _e624 = global_9.member_3[3u];
    phi_24283_ = vec2<f32>(0f, 0f);
    phi_24210_ = 0f;
    phi_23630_ = _e621;
    if (_e624 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e629 = global_9.member_2[3u];
                let _e631 = vec4<f32>(_e629, _e624, 0f, 0f).xyy;
                let _e633 = floor((_e631 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e635 = (_e631 - (_e633 * 65536f));
                let _e637 = floor((_e635 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e639 = (_e635 - (_e637 * 256f));
                let _e651 = (_e633.y - 128f);
                let _e658 = (floor((_e651 * 0.03125f)) * 0.33333334f);
                let _e662 = global_10;
                let _e663 = normalize(_e662);
                let _e664 = global_11;
                let _e665 = _e664.xyz;
                let _e666 = dot(_e663, _e665);
                let _e672 = ((_e666 / max(length((_e665 - (_e663 * _e666))), 0.000001f)) * 25.5f);
                local_47 = ((vec3<f32>(_e639.x, _e637.x, _e633.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_126 = (vec2<f32>(_e639.y, _e637.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e672) < -2f) {
                    phi_23292_ = 0f;
                    break;
                }
                let _e675 = global_12;
                let _e676 = (_e675 * (4f * exp2(((_e651 - (floor((_e651 / 32f)) * 32f)) * 0.33333334f))));
                let _e677 = floor(_e676);
                let _e678 = (_e676 - _e677);
                let _e682 = ((_e678 * _e678) * (vec3<f32>(3f, 3f, 3f) - (_e678 * 2f)));
                let _e684 = bitcast<vec3<u32>>(vec3<i32>(_e677));
                let _e693 = ((((_e684.x * 1597334677u) ^ (_e684.y * 3812015801u)) ^ (_e684.z * 2798796415u)) * 1597334677u);
                let _e702 = bitcast<vec3<u32>>(vec3<i32>((_e677 + vec3<f32>(1f, 0f, 0f))));
                let _e711 = ((((_e702.x * 1597334677u) ^ (_e702.y * 3812015801u)) ^ (_e702.z * 2798796415u)) * 1597334677u);
                let _e722 = bitcast<vec3<u32>>(vec3<i32>((_e677 + vec3<f32>(0f, 1f, 0f))));
                let _e731 = ((((_e722.x * 1597334677u) ^ (_e722.y * 3812015801u)) ^ (_e722.z * 2798796415u)) * 1597334677u);
                let _e740 = bitcast<vec3<u32>>(vec3<i32>((_e677 + vec3<f32>(1f, 1f, 0f))));
                let _e749 = ((((_e740.x * 1597334677u) ^ (_e740.y * 3812015801u)) ^ (_e740.z * 2798796415u)) * 1597334677u);
                let _e761 = bitcast<vec3<u32>>(vec3<i32>((_e677 + vec3<f32>(0f, 0f, 1f))));
                let _e770 = ((((_e761.x * 1597334677u) ^ (_e761.y * 3812015801u)) ^ (_e761.z * 2798796415u)) * 1597334677u);
                let _e779 = bitcast<vec3<u32>>(vec3<i32>((_e677 + vec3<f32>(1f, 0f, 1f))));
                let _e788 = ((((_e779.x * 1597334677u) ^ (_e779.y * 3812015801u)) ^ (_e779.z * 2798796415u)) * 1597334677u);
                let _e798 = bitcast<vec3<u32>>(vec3<i32>((_e677 + vec3<f32>(0f, 1f, 1f))));
                let _e807 = ((((_e798.x * 1597334677u) ^ (_e798.y * 3812015801u)) ^ (_e798.z * 2798796415u)) * 1597334677u);
                let _e816 = bitcast<vec3<u32>>(vec3<i32>((_e677 + vec3<f32>(1f, 1f, 1f))));
                let _e825 = ((((_e816.x * 1597334677u) ^ (_e816.y * 3812015801u)) ^ (_e816.z * 2798796415u)) * 1597334677u);
                let _e838 = ((_e676 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e839 = floor(_e838);
                let _e840 = (_e838 - _e839);
                let _e844 = ((_e840 * _e840) * (vec3<f32>(3f, 3f, 3f) - (_e840 * 2f)));
                let _e846 = bitcast<vec3<u32>>(vec3<i32>(_e839));
                let _e855 = ((((_e846.x * 1597334677u) ^ (_e846.y * 3812015801u)) ^ (_e846.z * 2798796415u)) * 1597334677u);
                let _e864 = bitcast<vec3<u32>>(vec3<i32>((_e839 + vec3<f32>(1f, 0f, 0f))));
                let _e873 = ((((_e864.x * 1597334677u) ^ (_e864.y * 3812015801u)) ^ (_e864.z * 2798796415u)) * 1597334677u);
                let _e884 = bitcast<vec3<u32>>(vec3<i32>((_e839 + vec3<f32>(0f, 1f, 0f))));
                let _e893 = ((((_e884.x * 1597334677u) ^ (_e884.y * 3812015801u)) ^ (_e884.z * 2798796415u)) * 1597334677u);
                let _e902 = bitcast<vec3<u32>>(vec3<i32>((_e839 + vec3<f32>(1f, 1f, 0f))));
                let _e911 = ((((_e902.x * 1597334677u) ^ (_e902.y * 3812015801u)) ^ (_e902.z * 2798796415u)) * 1597334677u);
                let _e923 = bitcast<vec3<u32>>(vec3<i32>((_e839 + vec3<f32>(0f, 0f, 1f))));
                let _e932 = ((((_e923.x * 1597334677u) ^ (_e923.y * 3812015801u)) ^ (_e923.z * 2798796415u)) * 1597334677u);
                let _e941 = bitcast<vec3<u32>>(vec3<i32>((_e839 + vec3<f32>(1f, 0f, 1f))));
                let _e950 = ((((_e941.x * 1597334677u) ^ (_e941.y * 3812015801u)) ^ (_e941.z * 2798796415u)) * 1597334677u);
                let _e960 = bitcast<vec3<u32>>(vec3<i32>((_e839 + vec3<f32>(0f, 1f, 1f))));
                let _e969 = ((((_e960.x * 1597334677u) ^ (_e960.y * 3812015801u)) ^ (_e960.z * 2798796415u)) * 1597334677u);
                let _e978 = bitcast<vec3<u32>>(vec3<i32>((_e839 + vec3<f32>(1f, 1f, 1f))));
                let _e987 = ((((_e978.x * 1597334677u) ^ (_e978.y * 3812015801u)) ^ (_e978.z * 2798796415u)) * 1597334677u);
                let _e1000 = mix(0.45f, 0.05f, _e658);
                phi_23292_ = smoothstep(-(_e1000), _e1000, ((_e672 + -24.45f) + ((((mix(mix(mix((f32(((_e693 ^ (_e693 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e711 ^ (_e711 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e682.x), mix((f32(((_e731 ^ (_e731 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e749 ^ (_e749 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e682.x), _e682.y), mix(mix((f32(((_e770 ^ (_e770 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e788 ^ (_e788 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e682.x), mix((f32(((_e807 ^ (_e807 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e825 ^ (_e825 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e682.x), _e682.y), _e682.z) * 0.65f) + (mix(mix(mix((f32(((_e855 ^ (_e855 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e873 ^ (_e873 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e844.x), mix((f32(((_e893 ^ (_e893 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e911 ^ (_e911 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e844.x), _e844.y), mix(mix((f32(((_e932 ^ (_e932 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e950 ^ (_e950 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e844.x), mix((f32(((_e969 ^ (_e969 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e987 ^ (_e987 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e844.x), _e844.y), _e844.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e658))));
                break;
            }
        }
        let _e1009 = phi_23292_;
        let _e1011 = local_47;
        let _e8899 = local_126;
        phi_24283_ = _e8899;
        phi_24210_ = _e1009;
        phi_23630_ = mix(_e621, ((_e580 * _e1011) * mix(vec3<f32>(1f, 1f, 1f), (_e585 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e1009));
    }
    let _e1019 = phi_24283_;
    let _e1021 = phi_24210_;
    let _e1023 = phi_23630_;
    let _e1024 = global_10;
    let _e1025 = normalize(_e1024);
    let _e1028 = global_9.member_6[3u];
    let _e1029 = (_e1028 < -0.5f);
    phi_24094_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_23306_ = _e576;
    phi_23298_ = _e1025;
    if _e1029 {
        let _e1030 = textureSample(global_29, global_6, _e406);
        let _e1031 = global_11;
        let _e1032 = _e1031.xyz;
        let _e1035 = (_e1032 - (_e1025 * dot(_e1025, _e1032)));
        phi_23297_ = _e1025;
        if (dot(_e1035, _e1035) > 0.000000000001f) {
            let _e1038 = normalize(_e1035);
            let _e1041 = global_11[3u];
            phi_23297_ = normalize((((_e1038 * ((_e1030.x * 2f) - 1f)) + ((cross(_e1025, _e1038) * select(1f, -1f, (_e1041 < 0f))) * ((_e1030.y * 2f) - 1f))) + (_e1025 * ((_e1030.z * 2f) - 1f))));
        }
        let _e1061 = phi_23297_;
        phi_23324_ = _e576;
        if _e424 {
            let _e1062 = global_13;
            let _e1063 = global_14;
            let _e1064 = global_15;
            phi_23324_ = normalize((transpose(mat3x3<f32>(_e1062, _e1063, _e1064)) * _e1061));
        }
        let _e1070 = phi_23324_;
        phi_24094_ = _e1030;
        phi_23306_ = _e1070;
        phi_23298_ = _e1061;
    }
    let _e1072 = phi_24094_;
    let _e1074 = phi_23306_;
    let _e1076 = phi_23298_;
    let _e1079 = global_9.member_6[1u];
    let _e1080 = (_e1079 > 0.5f);
    if (_e1080 && _e424) {
        let _e1084 = global_9.member_7[1u];
        let _e1087 = ((_e1084 > 0.5f) && (_e1084 < 1.5f));
        let _e1089 = sign((_e1074 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_23430_ = vec3<f32>(0f, 0f, 0f);
        if (_e574.x > 0f) {
            let _e1092 = vec3(_e1087);
            let _e1093 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1092);
            let _e1094 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1092);
            let _e1096 = vec3<f32>(_e1089.x, 0f, 0f);
            let _e1099 = textureSampleGrad(global_16, global_6, _e572, _e570.xy, _e570.zw);
            let _e1102 = global_9.member_6[2u];
            if (_e1102 > 0.5f) {
                if (_e1102 > 1.5f) {
                    phi_23379_ = _e1099.xw;
                } else {
                    phi_23379_ = _e1099.xy;
                }
                let _e1108 = phi_23379_;
                let _e1110 = ((_e1108 * 2f) - vec2<f32>(1f, 1f));
                phi_23380_ = vec3<f32>(_e1110.x, _e1110.y, sqrt(clamp((1f - dot(_e1110, _e1110)), 0f, 1f)));
            } else {
                phi_23380_ = ((_e1099.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1122 = phi_23380_;
            let _e1125 = global_9.member_4[2u];
            let _e1127 = (_e1122.xy * _e1125);
            let _e1132 = vec3<f32>(_e1127.x, _e1122.y, _e1122.z);
            let _e1142 = (vec3<f32>(dot(_e1074, _e1093), dot(_e1074, _e1094), dot(_e1074, _e1096)) + vec3<f32>(0f, 0f, 1f));
            let _e1143 = (vec3<f32>(_e1132.x, _e1127.y, _e1132.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1149 = (((_e1142 * dot(_e1142, _e1143)) / vec3(_e1142.z)) - _e1143);
            phi_23430_ = ((((_e1093 * _e1149.x) + (_e1094 * _e1149.y)) + (_e1096 * _e1149.z)) * _e574.x);
        }
        let _e1160 = phi_23430_;
        phi_23479_ = _e1160;
        if (_e574.y > 0f) {
            let _e1164 = vec3((_e1084 > 1.5f));
            let _e1165 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1164);
            let _e1166 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1164);
            let _e1168 = vec3<f32>(0f, _e1089.y, 0f);
            let _e1171 = textureSampleGrad(global_16, global_6, _e568, _e566.xy, _e566.zw);
            let _e1174 = global_9.member_6[2u];
            if (_e1174 > 0.5f) {
                if (_e1174 > 1.5f) {
                    phi_23423_ = _e1171.xw;
                } else {
                    phi_23423_ = _e1171.xy;
                }
                let _e1180 = phi_23423_;
                let _e1182 = ((_e1180 * 2f) - vec2<f32>(1f, 1f));
                phi_23424_ = vec3<f32>(_e1182.x, _e1182.y, sqrt(clamp((1f - dot(_e1182, _e1182)), 0f, 1f)));
            } else {
                phi_23424_ = ((_e1171.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1194 = phi_23424_;
            let _e1197 = global_9.member_4[2u];
            let _e1199 = (_e1194.xy * _e1197);
            let _e1204 = vec3<f32>(_e1199.x, _e1194.y, _e1194.z);
            let _e1214 = (vec3<f32>(dot(_e1074, _e1165), dot(_e1074, _e1166), dot(_e1074, _e1168)) + vec3<f32>(0f, 0f, 1f));
            let _e1215 = (vec3<f32>(_e1204.x, _e1199.y, _e1204.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1221 = (((_e1214 * dot(_e1214, _e1215)) / vec3(_e1214.z)) - _e1215);
            phi_23479_ = (_e1160 + ((((_e1165 * _e1221.x) + (_e1166 * _e1221.y)) + (_e1168 * _e1221.z)) * _e574.y));
        }
        let _e1233 = phi_23479_;
        phi_23480_ = _e1233;
        if (_e574.z > 0f) {
            let _e1236 = vec3(_e1087);
            let _e1237 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1236);
            let _e1238 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1236);
            let _e1240 = vec3<f32>(0f, 0f, _e1089.z);
            let _e1243 = textureSampleGrad(global_16, global_6, _e564, _e562.xy, _e562.zw);
            let _e1246 = global_9.member_6[2u];
            if (_e1246 > 0.5f) {
                if (_e1246 > 1.5f) {
                    phi_23472_ = _e1243.xw;
                } else {
                    phi_23472_ = _e1243.xy;
                }
                let _e1252 = phi_23472_;
                let _e1254 = ((_e1252 * 2f) - vec2<f32>(1f, 1f));
                phi_23473_ = vec3<f32>(_e1254.x, _e1254.y, sqrt(clamp((1f - dot(_e1254, _e1254)), 0f, 1f)));
            } else {
                phi_23473_ = ((_e1243.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1266 = phi_23473_;
            let _e1269 = global_9.member_4[2u];
            let _e1271 = (_e1266.xy * _e1269);
            let _e1276 = vec3<f32>(_e1271.x, _e1266.y, _e1266.z);
            let _e1286 = (vec3<f32>(dot(_e1074, _e1237), dot(_e1074, _e1238), dot(_e1074, _e1240)) + vec3<f32>(0f, 0f, 1f));
            let _e1287 = (vec3<f32>(_e1276.x, _e1271.y, _e1276.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1293 = (((_e1286 * dot(_e1286, _e1287)) / vec3(_e1286.z)) - _e1287);
            phi_23480_ = (_e1233 + ((((_e1237 * _e1293.x) + (_e1238 * _e1293.y)) + (_e1240 * _e1293.z)) * _e574.z));
        }
        let _e1305 = phi_23480_;
        let _e1306 = global_13;
        let _e1307 = global_14;
        let _e1308 = global_15;
        let _e1311 = cross(_e1306, _e1307);
        phi_23484_ = normalize(((mat3x3<f32>(cross(_e1307, _e1308), cross(_e1308, _e1306), _e1311) * _e1305) * select(1f, -1f, (dot(_e1311, _e1308) < 0f))));
    } else {
        phi_23485_ = _e1076;
        if _e1080 {
            let _e1319 = global_11;
            let _e1320 = _e1319.xyz;
            let _e1323 = (_e1320 - (_e1076 * dot(_e1076, _e1320)));
            phi_23486_ = _e1076;
            if (dot(_e1323, _e1323) > 0.000000000001f) {
                let _e1326 = normalize(_e1323);
                let _e1329 = global_11[3u];
                let _e1333 = textureSample(global_16, global_6, _e420);
                let _e1336 = global_9.member_6[2u];
                if (_e1336 > 0.5f) {
                    if (_e1336 > 1.5f) {
                        phi_23300_ = _e1333.xw;
                    } else {
                        phi_23300_ = _e1333.xy;
                    }
                    let _e1342 = phi_23300_;
                    let _e1344 = ((_e1342 * 2f) - vec2<f32>(1f, 1f));
                    phi_23301_ = vec3<f32>(_e1344.x, _e1344.y, sqrt(clamp((1f - dot(_e1344, _e1344)), 0f, 1f)));
                } else {
                    phi_23301_ = ((_e1333.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1356 = phi_23301_;
                let _e1359 = global_9.member_4[2u];
                let _e1361 = (_e1356.xy * _e1359);
                phi_23486_ = normalize((((_e1326 * _e1361.x) + ((cross(_e1076, _e1326) * select(1f, -1f, (_e1329 < 0f))) * _e1361.y)) + (_e1076 * _e1356.z)));
            }
            let _e1372 = phi_23486_;
            phi_23485_ = _e1372;
        }
        let _e1374 = phi_23485_;
        phi_23484_ = _e1374;
    }
    let _e1376 = phi_23484_;
    let _e1379 = global_9.member_5[3u];
    let _e1380 = (_e1379 > 0.5f);
    if _e1380 {
        let _e1383 = global_9.member_1[2u];
        phi_23481_ = clamp(_e1383, 0f, 1f);
    } else {
        phi_23481_ = 0f;
    }
    let _e1386 = phi_23481_;
    phi_5777_ = _e1380;
    if _e1380 {
        let _e1387 = global_24;
        phi_5777_ = !(_e1387);
    }
    let _e1390 = phi_5777_;
    phi_24366_ = _e1376;
    if (_e1390 && (_e1386 <= 0f)) {
        phi_24366_ = -(_e1376);
    }
    let _e1395 = phi_24366_;
    let _e1397 = global.member_4;
    let _e1399 = normalize(_e1397.xyz);
    let _e1401 = global.member_6;
    let _e1402 = _e1401.xyz;
    let _e1403 = global_18;
    let _e1404 = (_e1402 - _e1403);
    let _e1405 = normalize(_e1404);
    let _e1407 = normalize((_e1399 + _e1405));
    let _e1408 = global_24;
    let _e1410 = (_e1025 * select(-1f, 1f, _e1408));
    let _e1412 = global_30[0u];
    let _e1413 = (_e1412 > 0.5f);
    let _e1416 = global.member_5[3u];
    phi_24419_ = 1f;
    phi_24348_ = _e1023;
    if ((_e1416 > 0.5f) && _e1413) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1422 = global.member_21[0u];
                let _e1423 = i32(_e1422);
                let _e1425 = global.member_20;
                let _e1430 = global.member_20[3u];
                let _e1431 = (dot(_e1425.xyz, _e1403) + _e1430);
                phi_23487_ = 0i;
                local_67 = _e1431;
                local_68 = _e1431;
                loop {
                    let _e1433 = phi_23487_;
                    local_48 = _e1433;
                    local_49 = _e1433;
                    local_50 = _e1433;
                    local_51 = _e1433;
                    local_52 = _e1433;
                    local_53 = _e1433;
                    local_54 = _e1433;
                    local_59 = _e1433;
                    local_60 = _e1433;
                    local_61 = _e1433;
                    let _e1435 = (_e1433 < (_e1423 - 1i));
                    phi_8041_ = _e1435;
                    if _e1435 {
                        let _e1438 = global.member_16[_e1433];
                        phi_8041_ = (_e1431 > _e1438);
                    }
                    let _e1441 = phi_8041_;
                    if _e1441 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_23487_ = (_e1433 + 1i);
                    }
                }
                let _e1445 = local_48;
                let _e1447 = global.member_16[_e1445];
                if (_e1431 > _e1447) {
                    phi_23565_ = vec3<f32>(1f, 1f, 1f);
                    phi_23564_ = 1f;
                    break;
                }
                let _e1449 = dot(_e1410, _e1399);
                let _e1453 = sqrt(max((1f - (_e1449 * _e1449)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1457 = global.member_25[2u];
                        let _e1458 = (_e1457 <= 0f);
                        local_55 = _e1457;
                        local_62 = _e1458;
                        local_63 = _e1457;
                        if _e1458 {
                            let _e1461 = global.member_22[2u];
                            phi_23489_ = _e1461;
                            break;
                        }
                        let _e1464 = global.member_14[0i];
                        let _e1467 = local_49;
                        let _e1469 = global.member_14[_e1467];
                        let _e1489 = global.member_25[3u];
                        phi_23489_ = max((_e1489 * (length(vec3<f32>(_e1469[0].x, _e1469[1].x, _e1469[2].x)) / length(vec3<f32>(_e1464[0].x, _e1464[1].x, _e1464[2].x)))), min(_e1489, 1f));
                        break;
                    }
                }
                let _e1494 = phi_23489_;
                let _e1497 = local_50;
                let _e1499 = global.member_18[_e1497];
                let _e1504 = (_e1403 + (_e1410 * (_e1499 * (1f + (_e1494 * _e1453)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1508 = local_51;
                        let _e1510 = global.member_14[_e1508];
                        let _e1515 = (_e1510 * vec4<f32>(_e1504.x, _e1504.y, _e1504.z, 1f));
                        let _e1517 = (_e1515.x < 0f);
                        phi_8231_ = _e1517;
                        if !(_e1517) {
                            phi_8231_ = (_e1515.x > 1f);
                        }
                        let _e1521 = phi_8231_;
                        phi_8238_ = _e1521;
                        if !(_e1521) {
                            phi_8238_ = (_e1515.y < 0f);
                        }
                        let _e1526 = phi_8238_;
                        phi_8245_ = _e1526;
                        if !(_e1526) {
                            phi_8245_ = (_e1515.y > 1f);
                        }
                        let _e1531 = phi_8245_;
                        if _e1531 {
                            phi_23507_ = 1f;
                            break;
                        }
                        let _e1533 = local_52;
                        let _e1537 = local_53;
                        let _e1543 = global.member_23;
                        let _e1544 = _e1543.xy;
                        let _e1545 = (vec2<f32>(f32((_e1533 & 1i)), f32((_e1537 >> bitcast<u32>(1i)))) * _e1544);
                        let _e1550 = local_54;
                        let _e1552 = global.member_19[_e1550];
                        let _e1553 = (min(_e1515.z, 1f) - _e1552);
                        let _e1556 = (_e1545 + (_e1515.xy * _e1544));
                        let _e1558 = global.member_22;
                        let _e1559 = _e1558.xy;
                        let _e1560 = (_e1559 * 0.5f);
                        let _e1561 = (_e1545 + _e1560);
                        let _e1563 = ((_e1545 + _e1544) - _e1560);
                        let _e1568 = vec4<f32>(_e1561.x, _e1561.y, _e1563.x, _e1563.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1571 = local_55;
                                let _e1572 = i32(_e1571);
                                if (_e1572 > 0i) {
                                    let _e1575 = global_3;
                                    let _e1579 = global.member_10[3u];
                                    let _e1587 = (fract((52.982918f * fract(dot((_e1575.xy + vec2((5.588238f * _e1579))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_23506_ = vec2<f32>(cos(_e1587), sin(_e1587));
                                    phi_23504_ = 0f;
                                    phi_23503_ = 0f;
                                    phi_23502_ = 0i;
                                    loop {
                                        let _e1594 = phi_23506_;
                                        let _e1596 = phi_23504_;
                                        let _e1598 = phi_23503_;
                                        let _e1600 = phi_23502_;
                                        local_56 = _e1598;
                                        local_57 = _e1596;
                                        if (_e1600 < _e1572) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1604 = ((f32(_e1600) + 0.5f) * (1f / f32(_e1572)));
                                            let _e1608 = (1f - (0.5f * _e1604));
                                            let _e1613 = clamp((_e1556 + ((_e1594 * sqrt(_e1604)) * (_e1559 * _e1494))), _e1568.xy, _e1568.zw);
                                            let _e1618 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1613.x, _e1613.y, _e1553).xy, _e1553);
                                            phi_23506_ = vec2<f32>(((_e1594.x * -0.7373688f) - (_e1594.y * 0.6754903f)), ((_e1594.x * 0.6754903f) + (_e1594.y * -0.7373688f)));
                                            phi_23504_ = (_e1596 + _e1608);
                                            phi_23503_ = (_e1598 + (_e1608 * _e1618));
                                            phi_23502_ = (_e1600 + 1i);
                                        }
                                    }
                                    let _e1633 = local_56;
                                    let _e1635 = local_57;
                                    phi_23505_ = (_e1633 / _e1635);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1640 = global.member_22[2u];
                                        let _e1641 = i32(_e1640);
                                        if (_e1641 <= 0i) {
                                            let _e1645 = clamp(_e1556, _e1568.xy, _e1568.zw);
                                            let _e1650 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1645.x, _e1645.y, _e1553).xy, _e1553);
                                            phi_23501_ = _e1650;
                                            break;
                                        }
                                        let _e1652 = ((_e1556 / _e1559) + vec2<f32>(0.5f, 0.5f));
                                        let _e1653 = floor(_e1652);
                                        let _e1654 = (_e1652 - _e1653);
                                        let _e1656 = (_e1641 == 1i);
                                        if _e1656 {
                                            let _e1657 = (_e1654 * 2f);
                                            local_43[0i] = (vec2<f32>(3f, 3f) - _e1657);
                                            local_43[1i] = (vec2<f32>(1f, 1f) + _e1657);
                                            let _e1663 = local_43[0i];
                                            local_44[0i] = (((vec2<f32>(2f, 2f) - _e1654) / _e1663) - vec2<f32>(1f, 1f));
                                            let _e1667 = local_43[1i];
                                            local_44[1i] = ((_e1654 / _e1667) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1671 = (_e1654 * 3f);
                                            local_43[0i] = (vec2<f32>(4f, 4f) - _e1671);
                                            local_43[1i] = vec2<f32>(7f, 7f);
                                            local_43[2i] = (vec2<f32>(1f, 1f) + _e1671);
                                            let _e1679 = local_43[0i];
                                            local_44[0i] = (((vec2<f32>(3f, 3f) - (_e1654 * 2f)) / _e1679) - vec2<f32>(2f, 2f));
                                            let _e1684 = local_43[1i];
                                            local_44[1i] = ((vec2<f32>(3f, 3f) + _e1654) / _e1684);
                                            let _e1687 = local_43[2i];
                                            local_44[2i] = ((_e1654 / _e1687) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1692 = select(3i, 2i, _e1656);
                                        phi_23494_ = 0f;
                                        phi_23491_ = 0i;
                                        loop {
                                            let _e1694 = phi_23494_;
                                            let _e1696 = phi_23491_;
                                            local_58 = _e1694;
                                            if (_e1696 < _e1692) {
                                                phi_23500_ = _e1694;
                                                phi_23497_ = 0i;
                                                loop {
                                                    let _e1699 = phi_23500_;
                                                    let _e1701 = phi_23497_;
                                                    local_127 = _e1699;
                                                    if (_e1701 < _e1692) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1705 = local_44[_e1701][0u];
                                                        let _e1708 = local_44[_e1696][1u];
                                                        let _e1714 = clamp((_e1559 * ((_e1653 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1705, _e1708))), _e1568.xy, _e1568.zw);
                                                        let _e1717 = local_43[_e1701][0u];
                                                        let _e1720 = local_43[_e1696][1u];
                                                        let _e1726 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1714.x, _e1714.y, _e1553).xy, _e1553);
                                                        phi_23500_ = (_e1699 + ((_e1717 * _e1720) * _e1726));
                                                        phi_23497_ = (_e1701 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8946 = local_127;
                                                phi_23494_ = _e8946;
                                                phi_23491_ = (_e1696 + 1i);
                                            }
                                        }
                                        let _e1732 = local_58;
                                        phi_23501_ = (_e1732 * select(0.0069444445f, 0.0625f, _e1656));
                                        break;
                                    }
                                }
                                let _e1735 = phi_23501_;
                                phi_23505_ = _e1735;
                                break;
                            }
                        }
                        let _e1737 = phi_23505_;
                        phi_23507_ = _e1737;
                        break;
                    }
                }
                let _e1739 = phi_23507_;
                local_45 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1741 = local_59;
                let _e1743 = local_45[_e1741];
                let _e1746 = local_60;
                let _e1748 = global.member_17[_e1746];
                phi_23562_ = _e1739;
                phi_23559_ = _e1743;
                if (_e1431 > _e1748) {
                    let _e1752 = ((_e1431 - _e1748) / (_e1447 - _e1748));
                    let _e1754 = local_61;
                    let _e1755 = (_e1754 + 1i);
                    if (_e1755 < _e1423) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1759 = local_62;
                                if _e1759 {
                                    let _e1762 = global.member_22[2u];
                                    phi_23518_ = _e1762;
                                    break;
                                }
                                let _e1765 = global.member_14[0i];
                                let _e1768 = global.member_14[_e1755];
                                let _e1788 = global.member_25[3u];
                                phi_23518_ = max((_e1788 * (length(vec3<f32>(_e1768[0].x, _e1768[1].x, _e1768[2].x)) / length(vec3<f32>(_e1765[0].x, _e1765[1].x, _e1765[2].x)))), min(_e1788, 1f));
                                break;
                            }
                        }
                        let _e1793 = phi_23518_;
                        let _e1796 = global.member_18[_e1755];
                        let _e1801 = (_e1403 + (_e1410 * (_e1796 * (1f + (_e1793 * _e1453)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1805 = global.member_14[_e1755];
                                let _e1810 = (_e1805 * vec4<f32>(_e1801.x, _e1801.y, _e1801.z, 1f));
                                let _e1812 = (_e1810.x < 0f);
                                phi_8717_ = _e1812;
                                if !(_e1812) {
                                    phi_8717_ = (_e1810.x > 1f);
                                }
                                let _e1816 = phi_8717_;
                                phi_8724_ = _e1816;
                                if !(_e1816) {
                                    phi_8724_ = (_e1810.y < 0f);
                                }
                                let _e1821 = phi_8724_;
                                phi_8731_ = _e1821;
                                if !(_e1821) {
                                    phi_8731_ = (_e1810.y > 1f);
                                }
                                let _e1826 = phi_8731_;
                                if _e1826 {
                                    phi_23537_ = 1f;
                                    break;
                                }
                                let _e1834 = global.member_23;
                                let _e1835 = _e1834.xy;
                                let _e1836 = (vec2<f32>(f32((_e1755 & 1i)), f32((_e1755 >> bitcast<u32>(1i)))) * _e1835);
                                let _e1841 = global.member_19[_e1755];
                                let _e1842 = (min(_e1810.z, 1f) - _e1841);
                                let _e1845 = (_e1836 + (_e1810.xy * _e1835));
                                let _e1847 = global.member_22;
                                let _e1848 = _e1847.xy;
                                let _e1849 = (_e1848 * 0.5f);
                                let _e1850 = (_e1836 + _e1849);
                                let _e1852 = ((_e1836 + _e1835) - _e1849);
                                let _e1857 = vec4<f32>(_e1850.x, _e1850.y, _e1852.x, _e1852.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1860 = local_63;
                                        let _e1861 = i32(_e1860);
                                        if (_e1861 > 0i) {
                                            let _e1864 = global_3;
                                            let _e1868 = global.member_10[3u];
                                            let _e1876 = (fract((52.982918f * fract(dot((_e1864.xy + vec2((5.588238f * _e1868))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_23536_ = vec2<f32>(cos(_e1876), sin(_e1876));
                                            phi_23534_ = 0f;
                                            phi_23533_ = 0f;
                                            phi_23532_ = 0i;
                                            loop {
                                                let _e1883 = phi_23536_;
                                                let _e1885 = phi_23534_;
                                                let _e1887 = phi_23533_;
                                                let _e1889 = phi_23532_;
                                                local_64 = _e1887;
                                                local_65 = _e1885;
                                                if (_e1889 < _e1861) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1893 = ((f32(_e1889) + 0.5f) * (1f / f32(_e1861)));
                                                    let _e1897 = (1f - (0.5f * _e1893));
                                                    let _e1902 = clamp((_e1845 + ((_e1883 * sqrt(_e1893)) * (_e1848 * _e1793))), _e1857.xy, _e1857.zw);
                                                    let _e1907 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1902.x, _e1902.y, _e1842).xy, _e1842);
                                                    phi_23536_ = vec2<f32>(((_e1883.x * -0.7373688f) - (_e1883.y * 0.6754903f)), ((_e1883.x * 0.6754903f) + (_e1883.y * -0.7373688f)));
                                                    phi_23534_ = (_e1885 + _e1897);
                                                    phi_23533_ = (_e1887 + (_e1897 * _e1907));
                                                    phi_23532_ = (_e1889 + 1i);
                                                }
                                            }
                                            let _e1922 = local_64;
                                            let _e1924 = local_65;
                                            phi_23535_ = (_e1922 / _e1924);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1929 = global.member_22[2u];
                                                let _e1930 = i32(_e1929);
                                                if (_e1930 <= 0i) {
                                                    let _e1934 = clamp(_e1845, _e1857.xy, _e1857.zw);
                                                    let _e1939 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1934.x, _e1934.y, _e1842).xy, _e1842);
                                                    phi_23531_ = _e1939;
                                                    break;
                                                }
                                                let _e1941 = ((_e1845 / _e1848) + vec2<f32>(0.5f, 0.5f));
                                                let _e1942 = floor(_e1941);
                                                let _e1943 = (_e1941 - _e1942);
                                                let _e1945 = (_e1930 == 1i);
                                                if _e1945 {
                                                    let _e1946 = (_e1943 * 2f);
                                                    local_41[0i] = (vec2<f32>(3f, 3f) - _e1946);
                                                    local_41[1i] = (vec2<f32>(1f, 1f) + _e1946);
                                                    let _e1952 = local_41[0i];
                                                    local_42[0i] = (((vec2<f32>(2f, 2f) - _e1943) / _e1952) - vec2<f32>(1f, 1f));
                                                    let _e1956 = local_41[1i];
                                                    local_42[1i] = ((_e1943 / _e1956) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1960 = (_e1943 * 3f);
                                                    local_41[0i] = (vec2<f32>(4f, 4f) - _e1960);
                                                    local_41[1i] = vec2<f32>(7f, 7f);
                                                    local_41[2i] = (vec2<f32>(1f, 1f) + _e1960);
                                                    let _e1968 = local_41[0i];
                                                    local_42[0i] = (((vec2<f32>(3f, 3f) - (_e1943 * 2f)) / _e1968) - vec2<f32>(2f, 2f));
                                                    let _e1973 = local_41[1i];
                                                    local_42[1i] = ((vec2<f32>(3f, 3f) + _e1943) / _e1973);
                                                    let _e1976 = local_41[2i];
                                                    local_42[2i] = ((_e1943 / _e1976) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1981 = select(3i, 2i, _e1945);
                                                phi_23524_ = 0f;
                                                phi_23521_ = 0i;
                                                loop {
                                                    let _e1983 = phi_23524_;
                                                    let _e1985 = phi_23521_;
                                                    local_66 = _e1983;
                                                    if (_e1985 < _e1981) {
                                                        phi_23530_ = _e1983;
                                                        phi_23527_ = 0i;
                                                        loop {
                                                            let _e1988 = phi_23530_;
                                                            let _e1990 = phi_23527_;
                                                            local_128 = _e1988;
                                                            if (_e1990 < _e1981) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1994 = local_42[_e1990][0u];
                                                                let _e1997 = local_42[_e1985][1u];
                                                                let _e2003 = clamp((_e1848 * ((_e1942 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1994, _e1997))), _e1857.xy, _e1857.zw);
                                                                let _e2006 = local_41[_e1990][0u];
                                                                let _e2009 = local_41[_e1985][1u];
                                                                let _e2015 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2003.x, _e2003.y, _e1842).xy, _e1842);
                                                                phi_23530_ = (_e1988 + ((_e2006 * _e2009) * _e2015));
                                                                phi_23527_ = (_e1990 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8971 = local_128;
                                                        phi_23524_ = _e8971;
                                                        phi_23521_ = (_e1985 + 1i);
                                                    }
                                                }
                                                let _e2021 = local_66;
                                                phi_23531_ = (_e2021 * select(0.0069444445f, 0.0625f, _e1945));
                                                break;
                                            }
                                        }
                                        let _e2024 = phi_23531_;
                                        phi_23535_ = _e2024;
                                        break;
                                    }
                                }
                                let _e2026 = phi_23535_;
                                phi_23537_ = _e2026;
                                break;
                            }
                        }
                        let _e2028 = phi_23537_;
                        local_46 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2031 = local_46[_e1755];
                        phi_23563_ = mix(_e1739, _e2028, _e1752);
                        phi_23560_ = mix(_e1743, _e2031, vec3(_e1752));
                    } else {
                        phi_23563_ = mix(_e1739, 1f, _e1752);
                        phi_23560_ = _e1743;
                    }
                    let _e2036 = phi_23563_;
                    let _e2038 = phi_23560_;
                    phi_23562_ = _e2036;
                    phi_23559_ = _e2038;
                }
                let _e2040 = phi_23562_;
                let _e2042 = phi_23559_;
                let _e2045 = global.member_22[3u];
                phi_23565_ = select(vec3<f32>(1f, 1f, 1f), _e2042, vec3((_e2045 > 0.5f)));
                phi_23564_ = _e2040;
                break;
            }
        }
        let _e2050 = phi_23565_;
        let _e2052 = phi_23564_;
        phi_24420_ = _e2052;
        if (_e2052 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2056 = smoothstep(0f, 0.1f, dot(_e1410, _e1399));
                    let _e2059 = global.member_21[1u];
                    if ((_e2059 < 0.5f) || (_e2056 <= 0f)) {
                        phi_23610_ = 1f;
                        break;
                    }
                    let _e2065 = global.member_24[3u];
                    let _e2066 = i32(_e2065);
                    let _e2067 = global_3;
                    let _e2069 = vec2<i32>(_e2067.xy);
                    let _e2079 = i32(_e2059);
                    let _e2081 = local_67;
                    phi_23595_ = 0f;
                    phi_23594_ = 0f;
                    phi_23593_ = -1i;
                    loop {
                        let _e2085 = phi_23595_;
                        let _e2087 = phi_23594_;
                        let _e2089 = phi_23593_;
                        local_69 = _e2087;
                        local_70 = _e2087;
                        local_71 = _e2085;
                        if (_e2089 <= 1i) {
                            phi_23605_ = _e2087;
                            phi_23601_ = _e2085;
                            phi_23596_ = -1i;
                            loop {
                                let _e2092 = phi_23605_;
                                let _e2094 = phi_23601_;
                                let _e2096 = phi_23596_;
                                local_129 = _e2094;
                                local_130 = _e2092;
                                if (_e2096 <= 1i) {
                                    let _e2099 = ((_e2069 >> bitcast<vec2<u32>>(vec2(_e2066))) + vec2<i32>(_e2096, _e2089));
                                    let _e2101 = (_e2099.x < 0i);
                                    phi_9214_ = _e2101;
                                    if !(_e2101) {
                                        phi_9214_ = (_e2099.y < 0i);
                                    }
                                    let _e2106 = phi_9214_;
                                    phi_9222_ = _e2106;
                                    if !(_e2106) {
                                        phi_9222_ = (_e2099.x >= _e2079);
                                    }
                                    let _e2110 = phi_9222_;
                                    if _e2110 {
                                        phi_25696_ = _e2092;
                                        phi_25695_ = _e2094;
                                        continue;
                                    }
                                    let _e2115 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2069) / vec2(f32((1i << bitcast<u32>(_e2066))))) - vec2<f32>(_e2099)))), vec2<f32>(0f, 0f));
                                    let _e2118 = (_e2115.x * _e2115.y);
                                    let _e2124 = global_4.member[((_e2099.y * _e2079) + _e2099.x)];
                                    let _e2125 = (_e2118 <= 0f);
                                    phi_9259_ = _e2125;
                                    if !(_e2125) {
                                        let _e2130 = local_68;
                                        phi_9259_ = (abs((bitcast<f32>((_e2124 & 4294967040u)) - _e2130)) > ((0.01f * _e2081) + 0.002f));
                                    }
                                    let _e2135 = phi_9259_;
                                    if _e2135 {
                                        phi_25696_ = _e2092;
                                        phi_25695_ = _e2094;
                                        continue;
                                    }
                                    phi_25696_ = (_e2092 + _e2118);
                                    phi_25695_ = (_e2094 + (_e2118 * f32((_e2124 & 255u))));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2142 = phi_25696_;
                                    let _e2144 = phi_25695_;
                                    phi_23605_ = _e2142;
                                    phi_23601_ = _e2144;
                                    phi_23596_ = (_e2096 + 1i);
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e8988 = local_129;
                            phi_23595_ = _e8988;
                            let _e8991 = local_130;
                            phi_23594_ = _e8991;
                            phi_23593_ = (_e2089 + 1i);
                        }
                    }
                    let _e2148 = local_69;
                    if (_e2148 <= 0f) {
                        phi_23610_ = 1f;
                        break;
                    }
                    let _e2151 = local_70;
                    let _e2154 = local_71;
                    phi_23610_ = mix(1f, (_e2154 / (255f * _e2151)), _e2056);
                    break;
                }
            }
            let _e2158 = phi_23610_;
            phi_24420_ = (_e2052 * _e2158);
        }
        let _e2161 = phi_24420_;
        phi_24419_ = _e2161;
        phi_24348_ = (_e1023 * _e2050);
    }
    let _e2164 = phi_24419_;
    let _e2166 = phi_24348_;
    let _e2168 = global.member_5;
    let _e2172 = global.member_4[3u];
    let _e2173 = (_e2168.xyz * _e2172);
    if (_e1028 > 0.5f) {
        phi_24041_ = 1f;
    } else {
        let _e2177 = global_9.member_4[3u];
        if _e424 {
            phi_23936_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e574.x > 0f) {
                let _e2182 = textureSampleGrad(global_29, global_6, _e572, _e570.xy, _e570.zw);
                phi_23936_ = (_e2182 * _e574.x);
            }
            let _e2185 = phi_23936_;
            phi_24038_ = _e2185;
            if (_e574.y > 0f) {
                let _e2190 = textureSampleGrad(global_29, global_6, _e568, _e566.xy, _e566.zw);
                phi_24038_ = (_e2185 + (_e2190 * _e574.y));
            }
            let _e2194 = phi_24038_;
            phi_24039_ = _e2194;
            if (_e574.z > 0f) {
                let _e2199 = textureSampleGrad(global_29, global_6, _e564, _e562.xy, _e562.zw);
                phi_24039_ = (_e2194 + (_e2199 * _e574.z));
            }
            let _e2203 = phi_24039_;
            phi_24040_ = _e2203;
        } else {
            let _e2204 = textureSample(global_29, global_6, _e420);
            phi_24040_ = _e2204;
        }
        let _e2206 = phi_24040_;
        phi_24041_ = (1f + (_e2177 * (_e2206.x - 1f)));
    }
    let _e2212 = phi_24041_;
    phi_24147_ = _e2212;
    if _e1029 {
        let _e2215 = global_9.member_4[3u];
        if _e424 {
            phi_24066_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e574.x > 0f) {
                let _e2220 = textureSampleGrad(global_31, global_6, _e572, _e570.xy, _e570.zw);
                phi_24066_ = (_e2220 * _e574.x);
            }
            let _e2223 = phi_24066_;
            phi_24078_ = _e2223;
            if (_e574.y > 0f) {
                let _e2228 = textureSampleGrad(global_31, global_6, _e568, _e566.xy, _e566.zw);
                phi_24078_ = (_e2223 + (_e2228 * _e574.y));
            }
            let _e2232 = phi_24078_;
            phi_24079_ = _e2232;
            if (_e574.z > 0f) {
                let _e2237 = textureSampleGrad(global_31, global_6, _e564, _e562.xy, _e562.zw);
                phi_24079_ = (_e2232 + (_e2237 * _e574.z));
            }
            let _e2241 = phi_24079_;
            phi_24080_ = _e2241;
        } else {
            let _e2242 = textureSample(global_31, global_6, _e420);
            phi_24080_ = _e2242;
        }
        let _e2244 = phi_24080_;
        phi_24147_ = ((1f + (_e2215 * (_e2244.x - 1f))) * _e1072.w);
    }
    let _e2252 = phi_24147_;
    let _e2254 = global_11[3u];
    let _e2255 = abs(_e2254);
    phi_24434_ = _e2252;
    if (_e2255 > 0f) {
        phi_24434_ = (_e2252 * min(_e2255, 1f));
    }
    let _e2260 = phi_24434_;
    if !(_e1380) {
        let _e2262 = dot(_e1395, _e1399);
        let _e2269 = global_9.member_1[3u];
        let _e2273 = global_9.member_1[2u];
        let _e2280 = global.member_29[0u];
        if (_e2280 > 0.5f) {
            let _e2283 = global.member_29;
            let _e2290 = ((_e2283.z * _e1395.x) - (_e2283.w * _e1395.z));
            let _e2294 = ((_e2283.w * _e1395.x) + (_e2283.z * _e1395.z));
            let _e2298 = (1.092548f * _e2290);
            local_40 = array<f32, 9>(0.282095f, (0.488603f * _e1395.y), (0.488603f * _e2294), (0.488603f * _e2290), (_e2298 * _e1395.y), ((1.092548f * _e1395.y) * _e2294), (0.315392f * (((3f * _e2294) * _e2294) - 1f)), (_e2298 * _e2294), (0.546274f * ((_e2290 * _e2290) - (_e1395.y * _e1395.y))));
            phi_25134_ = vec3<f32>(0f, 0f, 0f);
            phi_25133_ = 0i;
            loop {
                let _e2313 = phi_25134_;
                let _e2315 = phi_25133_;
                local_72 = _e2313;
                if (_e2315 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2319 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2315, 0i)), 0i);
                    let _e2322 = local_40[_e2315];
                    phi_25134_ = (_e2313 + (_e2319.xyz * _e2322));
                    phi_25133_ = (_e2315 + 1i);
                }
            }
            let _e2327 = local_72;
            let _e2331 = global.member_29[1u];
            phi_25135_ = (max(_e2327, vec3<f32>(0f, 0f, 0f)) * _e2331);
        } else {
            let _e2334 = global.member_9;
            let _e2337 = global.member_8;
            let _e2346 = global.member_8[3u];
            phi_25135_ = (mix(_e2334.xyz, _e2337.xyz, vec3(((_e1395.y * 0.5f) + 0.5f))) * _e2346);
        }
        let _e2349 = phi_25135_;
        let _e2355 = ((_e2166 * ((_e2349 * _e2260) + ((_e2173 * max(_e2262, 0f)) * _e2164))) + ((_e2173 * ((pow(max(dot(_e1395, _e1407), 0f), _e2269) * _e2273) * step(0f, _e2262))) * _e2164));
        let _e2358 = global.member_13[3u];
        phi_25144_ = _e2355;
        if (_e2358 > 0.5f) {
            let _e2361 = global.member_11;
            let _e2366 = global.member_11[3u];
            let _e2368 = global_3;
            let _e2369 = _e2368.xy;
            let _e2371 = global.member_12;
            let _e2376 = global.member_13;
            let _e2379 = clamp(floor((_e2369 * _e2371.xy)), vec2<f32>(0f, 0f), (_e2376.xy - vec2<f32>(1f, 1f)));
            let _e2384 = global.member_12[2u];
            let _e2388 = global.member_12[3u];
            let _e2393 = global.member_13[2u];
            let _e2398 = global.member_13[1u];
            let _e2404 = global.member_13[0u];
            let _e2408 = u32(((((clamp(floor(((log2(max((dot(_e2361.xyz, _e1403) + _e2366), 0.000001f)) * _e2384) + _e2388)), 0f, (_e2393 - 1f)) * _e2398) + _e2379.y) * _e2404) + _e2379.x));
            let _e2415 = global_21.member[(_e2408 >> bitcast<u32>(2i))][(_e2408 & 3u)];
            let _e2416 = (_e2415 & 65535u);
            phi_25145_ = _e2355;
            phi_25142_ = _e2416;
            loop {
                let _e2420 = phi_25145_;
                let _e2422 = phi_25142_;
                local_134 = _e2420;
                if (_e2422 < (_e2416 + (_e2415 >> bitcast<u32>(16i)))) {
                    let _e2425 = (_e2422 / 3u);
                    let _e2432 = global_22.member[(_e2425 >> bitcast<u32>(2i))][(_e2425 & 3u)];
                    let _e2438 = ((_e2432 >> bitcast<u32>(((_e2422 - (_e2425 * 3u)) * 10u))) & 1023u);
                    let _e2441 = global_17.member[_e2438];
                    let _e2443 = (_e2441.xyz - _e1403);
                    let _e2444 = dot(_e2443, _e2443);
                    let _e2446 = (_e2444 * _e2441.w);
                    let _e2449 = clamp((1f - (_e2446 * _e2446)), 0f, 1f);
                    let _e2452 = (_e2443 * inverseSqrt(max(_e2444, 0.00000001f)));
                    let _e2455 = global_19.member[_e2438];
                    let _e2458 = global_20.member[_e2438];
                    let _e2466 = clamp(((dot(-(_e2452), _e2458.xyz) * _e2455.w) + _e2458.w), 0f, 1f);
                    let _e2473 = (_e2455.xyz * ((((_e2449 * _e2449) * _e2466) * _e2466) / max(_e2444, 0.0001f)));
                    phi_25646_ = _e2473;
                    if _e1413 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2477 = global.member_21[2u];
                                let _e2478 = u32(_e2477);
                                if (_e2438 < _e2478) {
                                    let _e2482 = global.member_26[_e2438];
                                    let _e2485 = global.member_15[_e2438];
                                    let _e2494 = (_e2482.z * max((_e2485 * vec4<f32>(_e1403.x, _e1403.y, _e1403.z, 1f)).w, 0f));
                                    let _e2497 = global.member_25[0u];
                                    let _e2503 = global.member_25[1u];
                                    let _e2506 = ((_e1403 + (_e1410 * (_e2494 * _e2497))) + (_e2452 * (_e2494 * _e2503)));
                                    let _e2511 = (_e2485 * vec4<f32>(_e2506.x, _e2506.y, _e2506.z, 1f));
                                    if (_e2511.w <= 0f) {
                                        phi_25580_ = 1f;
                                        break;
                                    }
                                    let _e2516 = (_e2511.xyz / vec3(_e2511.w));
                                    let _e2518 = (_e2516.x < 0f);
                                    phi_9815_ = _e2518;
                                    if !(_e2518) {
                                        phi_9815_ = (_e2516.x > 1f);
                                    }
                                    let _e2522 = phi_9815_;
                                    phi_9822_ = _e2522;
                                    if !(_e2522) {
                                        phi_9822_ = (_e2516.y < 0f);
                                    }
                                    let _e2527 = phi_9822_;
                                    phi_9829_ = _e2527;
                                    if !(_e2527) {
                                        phi_9829_ = (_e2516.y > 1f);
                                    }
                                    let _e2532 = phi_9829_;
                                    phi_9836_ = _e2532;
                                    if !(_e2532) {
                                        phi_9836_ = (_e2516.z > 1f);
                                    }
                                    let _e2537 = phi_9836_;
                                    if _e2537 {
                                        phi_25580_ = 1f;
                                        break;
                                    }
                                    let _e2540 = _e2482.xy;
                                    let _e2542 = global.member_23;
                                    let _e2543 = _e2542.zw;
                                    let _e2546 = global.member_25[3u];
                                    let _e2548 = (_e2540 + (_e2516.xy * _e2543));
                                    let _e2550 = global.member_22;
                                    let _e2551 = _e2550.xy;
                                    let _e2552 = (_e2551 * 0.5f);
                                    let _e2553 = (_e2540 + _e2552);
                                    let _e2555 = ((_e2540 + _e2543) - _e2552);
                                    let _e2560 = vec4<f32>(_e2553.x, _e2553.y, _e2555.x, _e2555.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2564 = global.member_25[2u];
                                            let _e2565 = i32(_e2564);
                                            if (_e2565 > 0i) {
                                                let _e2570 = global.member_10[3u];
                                                let _e2578 = (fract((52.982918f * fract(dot((_e2369 + vec2((5.588238f * _e2570))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_25579_ = vec2<f32>(cos(_e2578), sin(_e2578));
                                                phi_25577_ = 0f;
                                                phi_25576_ = 0f;
                                                phi_25575_ = 0i;
                                                loop {
                                                    let _e2585 = phi_25579_;
                                                    let _e2587 = phi_25577_;
                                                    let _e2589 = phi_25576_;
                                                    let _e2591 = phi_25575_;
                                                    local_73 = _e2589;
                                                    local_74 = _e2587;
                                                    if (_e2591 < _e2565) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2595 = ((f32(_e2591) + 0.5f) * (1f / f32(_e2565)));
                                                        let _e2599 = (1f - (0.5f * _e2595));
                                                        let _e2604 = clamp((_e2548 + ((_e2585 * sqrt(_e2595)) * (_e2551 * _e2546))), _e2560.xy, _e2560.zw);
                                                        let _e2609 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2604.x, _e2604.y, _e2516.z).xy, _e2516.z);
                                                        phi_25579_ = vec2<f32>(((_e2585.x * -0.7373688f) - (_e2585.y * 0.6754903f)), ((_e2585.x * 0.6754903f) + (_e2585.y * -0.7373688f)));
                                                        phi_25577_ = (_e2587 + _e2599);
                                                        phi_25576_ = (_e2589 + (_e2599 * _e2609));
                                                        phi_25575_ = (_e2591 + 1i);
                                                    }
                                                }
                                                let _e2624 = local_73;
                                                let _e2626 = local_74;
                                                phi_25578_ = (_e2624 / _e2626);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2631 = global.member_22[2u];
                                                    let _e2632 = i32(_e2631);
                                                    if (_e2632 <= 0i) {
                                                        let _e2636 = clamp(_e2548, _e2560.xy, _e2560.zw);
                                                        let _e2641 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2636.x, _e2636.y, _e2516.z).xy, _e2516.z);
                                                        phi_25574_ = _e2641;
                                                        break;
                                                    }
                                                    let _e2643 = ((_e2548 / _e2551) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2644 = floor(_e2643);
                                                    let _e2645 = (_e2643 - _e2644);
                                                    let _e2647 = (_e2632 == 1i);
                                                    if _e2647 {
                                                        let _e2648 = (_e2645 * 2f);
                                                        local_36[0i] = (vec2<f32>(3f, 3f) - _e2648);
                                                        local_36[1i] = (vec2<f32>(1f, 1f) + _e2648);
                                                        let _e2654 = local_36[0i];
                                                        local_37[0i] = (((vec2<f32>(2f, 2f) - _e2645) / _e2654) - vec2<f32>(1f, 1f));
                                                        let _e2658 = local_36[1i];
                                                        local_37[1i] = ((_e2645 / _e2658) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2662 = (_e2645 * 3f);
                                                        local_36[0i] = (vec2<f32>(4f, 4f) - _e2662);
                                                        local_36[1i] = vec2<f32>(7f, 7f);
                                                        local_36[2i] = (vec2<f32>(1f, 1f) + _e2662);
                                                        let _e2670 = local_36[0i];
                                                        local_37[0i] = (((vec2<f32>(3f, 3f) - (_e2645 * 2f)) / _e2670) - vec2<f32>(2f, 2f));
                                                        let _e2675 = local_36[1i];
                                                        local_37[1i] = ((vec2<f32>(3f, 3f) + _e2645) / _e2675);
                                                        let _e2678 = local_36[2i];
                                                        local_37[2i] = ((_e2645 / _e2678) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2683 = select(3i, 2i, _e2647);
                                                    phi_25567_ = 0f;
                                                    phi_25564_ = 0i;
                                                    loop {
                                                        let _e2685 = phi_25567_;
                                                        let _e2687 = phi_25564_;
                                                        local_75 = _e2685;
                                                        if (_e2687 < _e2683) {
                                                            phi_25573_ = _e2685;
                                                            phi_25570_ = 0i;
                                                            loop {
                                                                let _e2690 = phi_25573_;
                                                                let _e2692 = phi_25570_;
                                                                local_132 = _e2690;
                                                                if (_e2692 < _e2683) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2696 = local_37[_e2692][0u];
                                                                    let _e2699 = local_37[_e2687][1u];
                                                                    let _e2705 = clamp((_e2551 * ((_e2644 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2696, _e2699))), _e2560.xy, _e2560.zw);
                                                                    let _e2708 = local_36[_e2692][0u];
                                                                    let _e2711 = local_36[_e2687][1u];
                                                                    let _e2717 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2705.x, _e2705.y, _e2516.z).xy, _e2516.z);
                                                                    phi_25573_ = (_e2690 + ((_e2708 * _e2711) * _e2717));
                                                                    phi_25570_ = (_e2692 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9040 = local_132;
                                                            phi_25567_ = _e9040;
                                                            phi_25564_ = (_e2687 + 1i);
                                                        }
                                                    }
                                                    let _e2723 = local_75;
                                                    phi_25574_ = (_e2723 * select(0.0069444445f, 0.0625f, _e2647));
                                                    break;
                                                }
                                            }
                                            let _e2726 = phi_25574_;
                                            phi_25578_ = _e2726;
                                            break;
                                        }
                                    }
                                    let _e2728 = phi_25578_;
                                    phi_25580_ = _e2728;
                                    break;
                                }
                                let _e2729 = (_e2438 - _e2478);
                                let _e2732 = global.member_21[3u];
                                if (_e2729 >= u32(_e2732)) {
                                    phi_25580_ = 1f;
                                    break;
                                }
                                let _e2737 = global.member_27[_e2729];
                                let _e2740 = global.member_28[_e2729];
                                let _e2742 = _e2737.xyz;
                                let _e2745 = (_e2737.w * length((_e1403 - _e2742)));
                                let _e2748 = global.member_25[0u];
                                let _e2754 = global.member_25[1u];
                                let _e2758 = (((_e1403 + (_e1410 * (_e2745 * _e2748))) + (_e2452 * (_e2745 * _e2754))) - _e2742);
                                let _e2759 = abs(_e2758);
                                let _e2762 = (_e2759.x >= _e2759.y);
                                phi_9908_ = _e2762;
                                if _e2762 {
                                    phi_9908_ = (_e2759.x >= _e2759.z);
                                }
                                let _e2766 = phi_9908_;
                                if _e2766 {
                                    phi_25546_ = select(1i, 0i, (_e2758.x > 0f));
                                    phi_25544_ = _e2759.x;
                                } else {
                                    let _e2771 = (_e2759.y >= _e2759.z);
                                    if _e2771 {
                                        phi_25547_ = select(3i, 2i, (_e2758.y > 0f));
                                    } else {
                                        phi_25547_ = select(5i, 4i, (_e2758.z > 0f));
                                    }
                                    let _e2779 = phi_25547_;
                                    phi_25546_ = _e2779;
                                    phi_25544_ = select(_e2759.z, _e2759.y, _e2771);
                                }
                                let _e2782 = phi_25546_;
                                let _e2784 = phi_25544_;
                                if (_e2784 <= 0f) {
                                    phi_25580_ = 1f;
                                    break;
                                }
                                local_38 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2787 = local_38[_e2782];
                                local_39 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2790 = local_39[_e2782];
                                let _e2795 = global.member_24[2u];
                                let _e2798 = (vec2<f32>(dot(_e2758, _e2787), dot(_e2758, _e2790)) / vec2((_e2784 * _e2795)));
                                let _e2802 = (_e2740.z + (_e2740.w / _e2784));
                                if (_e2802 > 1f) {
                                    phi_25580_ = 1f;
                                    break;
                                }
                                let _e2817 = global.member_24;
                                let _e2818 = _e2817.xy;
                                let _e2820 = (_e2740.xy + (vec2<f32>(f32((_e2782 - (i32(floor((f32(_e2782) / f32(3i)))) * 3i))), f32((_e2782 / 3i))) * _e2818));
                                let _e2830 = global.member_25[3u];
                                let _e2832 = (_e2820 + (vec2<f32>((0.5f + (0.5f * _e2798.x)), (0.5f - (0.5f * _e2798.y))) * _e2818));
                                let _e2834 = global.member_22;
                                let _e2835 = _e2834.xy;
                                let _e2836 = (_e2835 * 0.5f);
                                let _e2837 = (_e2820 + _e2836);
                                let _e2839 = ((_e2820 + _e2818) - _e2836);
                                let _e2844 = vec4<f32>(_e2837.x, _e2837.y, _e2839.x, _e2839.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2848 = global.member_25[2u];
                                        let _e2849 = i32(_e2848);
                                        if (_e2849 > 0i) {
                                            let _e2854 = global.member_10[3u];
                                            let _e2862 = (fract((52.982918f * fract(dot((_e2369 + vec2((5.588238f * _e2854))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_25563_ = vec2<f32>(cos(_e2862), sin(_e2862));
                                            phi_25561_ = 0f;
                                            phi_25560_ = 0f;
                                            phi_25559_ = 0i;
                                            loop {
                                                let _e2869 = phi_25563_;
                                                let _e2871 = phi_25561_;
                                                let _e2873 = phi_25560_;
                                                let _e2875 = phi_25559_;
                                                local_76 = _e2873;
                                                local_77 = _e2871;
                                                if (_e2875 < _e2849) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2879 = ((f32(_e2875) + 0.5f) * (1f / f32(_e2849)));
                                                    let _e2883 = (1f - (0.5f * _e2879));
                                                    let _e2888 = clamp((_e2832 + ((_e2869 * sqrt(_e2879)) * (_e2835 * _e2830))), _e2844.xy, _e2844.zw);
                                                    let _e2893 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2888.x, _e2888.y, _e2802).xy, _e2802);
                                                    phi_25563_ = vec2<f32>(((_e2869.x * -0.7373688f) - (_e2869.y * 0.6754903f)), ((_e2869.x * 0.6754903f) + (_e2869.y * -0.7373688f)));
                                                    phi_25561_ = (_e2871 + _e2883);
                                                    phi_25560_ = (_e2873 + (_e2883 * _e2893));
                                                    phi_25559_ = (_e2875 + 1i);
                                                }
                                            }
                                            let _e2908 = local_76;
                                            let _e2910 = local_77;
                                            phi_25562_ = (_e2908 / _e2910);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2915 = global.member_22[2u];
                                                let _e2916 = i32(_e2915);
                                                if (_e2916 <= 0i) {
                                                    let _e2920 = clamp(_e2832, _e2844.xy, _e2844.zw);
                                                    let _e2925 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2920.x, _e2920.y, _e2802).xy, _e2802);
                                                    phi_25558_ = _e2925;
                                                    break;
                                                }
                                                let _e2927 = ((_e2832 / _e2835) + vec2<f32>(0.5f, 0.5f));
                                                let _e2928 = floor(_e2927);
                                                let _e2929 = (_e2927 - _e2928);
                                                let _e2931 = (_e2916 == 1i);
                                                if _e2931 {
                                                    let _e2932 = (_e2929 * 2f);
                                                    local_34[0i] = (vec2<f32>(3f, 3f) - _e2932);
                                                    local_34[1i] = (vec2<f32>(1f, 1f) + _e2932);
                                                    let _e2938 = local_34[0i];
                                                    local_35[0i] = (((vec2<f32>(2f, 2f) - _e2929) / _e2938) - vec2<f32>(1f, 1f));
                                                    let _e2942 = local_34[1i];
                                                    local_35[1i] = ((_e2929 / _e2942) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2946 = (_e2929 * 3f);
                                                    local_34[0i] = (vec2<f32>(4f, 4f) - _e2946);
                                                    local_34[1i] = vec2<f32>(7f, 7f);
                                                    local_34[2i] = (vec2<f32>(1f, 1f) + _e2946);
                                                    let _e2954 = local_34[0i];
                                                    local_35[0i] = (((vec2<f32>(3f, 3f) - (_e2929 * 2f)) / _e2954) - vec2<f32>(2f, 2f));
                                                    let _e2959 = local_34[1i];
                                                    local_35[1i] = ((vec2<f32>(3f, 3f) + _e2929) / _e2959);
                                                    let _e2962 = local_34[2i];
                                                    local_35[2i] = ((_e2929 / _e2962) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2967 = select(3i, 2i, _e2931);
                                                phi_25551_ = 0f;
                                                phi_25548_ = 0i;
                                                loop {
                                                    let _e2969 = phi_25551_;
                                                    let _e2971 = phi_25548_;
                                                    local_78 = _e2969;
                                                    if (_e2971 < _e2967) {
                                                        phi_25557_ = _e2969;
                                                        phi_25554_ = 0i;
                                                        loop {
                                                            let _e2974 = phi_25557_;
                                                            let _e2976 = phi_25554_;
                                                            local_133 = _e2974;
                                                            if (_e2976 < _e2967) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2980 = local_35[_e2976][0u];
                                                                let _e2983 = local_35[_e2971][1u];
                                                                let _e2989 = clamp((_e2835 * ((_e2928 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2980, _e2983))), _e2844.xy, _e2844.zw);
                                                                let _e2992 = local_34[_e2976][0u];
                                                                let _e2995 = local_34[_e2971][1u];
                                                                let _e3001 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2989.x, _e2989.y, _e2802).xy, _e2802);
                                                                phi_25557_ = (_e2974 + ((_e2992 * _e2995) * _e3001));
                                                                phi_25554_ = (_e2976 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9059 = local_133;
                                                        phi_25551_ = _e9059;
                                                        phi_25548_ = (_e2971 + 1i);
                                                    }
                                                }
                                                let _e3007 = local_78;
                                                phi_25558_ = (_e3007 * select(0.0069444445f, 0.0625f, _e2931));
                                                break;
                                            }
                                        }
                                        let _e3010 = phi_25558_;
                                        phi_25562_ = _e3010;
                                        break;
                                    }
                                }
                                let _e3012 = phi_25562_;
                                phi_25580_ = _e3012;
                                break;
                            }
                        }
                        let _e3014 = phi_25580_;
                        phi_25646_ = (_e2473 * _e3014);
                    }
                    let _e3017 = phi_25646_;
                    let _e3018 = dot(_e1395, _e2452);
                    local_131 = (_e2420 + (((_e2166 * max(_e3018, 0f)) * _e3017) + (_e3017 * ((pow(max(dot(_e1395, normalize((_e2452 + _e1405))), 0f), _e2269) * _e2273) * step(0f, _e3018)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9026 = local_131;
                    phi_25145_ = _e9026;
                    phi_25142_ = (_e2422 + bitcast<u32>(1i));
                }
            }
            let _e9070 = local_134;
            phi_25144_ = _e9070;
        }
        let _e3036 = phi_25144_;
        phi_25301_ = vec3<f32>(0f, 0f, 0f);
        phi_25143_ = _e3036;
    } else {
        if _e424 {
            phi_24177_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e574.x > 0f) {
                let _e3041 = textureSampleGrad(global_31, global_6, _e572, _e570.xy, _e570.zw);
                phi_24177_ = (_e3041 * _e574.x);
            }
            let _e3044 = phi_24177_;
            phi_24191_ = _e3044;
            if (_e574.y > 0f) {
                let _e3049 = textureSampleGrad(global_31, global_6, _e568, _e566.xy, _e566.zw);
                phi_24191_ = (_e3044 + (_e3049 * _e574.y));
            }
            let _e3053 = phi_24191_;
            phi_24192_ = _e3053;
            if (_e574.z > 0f) {
                let _e3058 = textureSampleGrad(global_31, global_6, _e564, _e562.xy, _e562.zw);
                phi_24192_ = (_e3053 + (_e3058 * _e574.z));
            }
            let _e3062 = phi_24192_;
            phi_24193_ = _e3062;
        } else {
            let _e3063 = textureSample(global_31, global_6, _e420);
            phi_24193_ = _e3063;
        }
        let _e3065 = phi_24193_;
        let _e3068 = global_9.member_4[0u];
        let _e3072 = global_32[1u];
        let _e3074 = clamp(((_e3068 * _e3065.z) * _e3072), 0f, 1f);
        let _e3077 = global_9.member_4[1u];
        let _e3081 = global_32[0u];
        let _e3083 = clamp(((_e3077 * _e3065.y) * _e3081), 0.045f, 1f);
        phi_24436_ = _e3074;
        phi_24435_ = _e3083;
        if (_e1021 > 0f) {
            phi_24436_ = mix(_e3074, _e1019.y, _e1021);
            phi_24435_ = mix(_e3083, max(_e1019.x, 0.045f), _e1021);
        }
        let _e3091 = phi_24436_;
        let _e3093 = phi_24435_;
        let _e3096 = global_23.member_1[2u];
        if (_e3096 > 0.5f) {
            let _e3099 = ((_e406 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e3100 = length(_e3099);
            let _e3103 = global_23.member_4[3u];
            let _e3106 = global_23.member_5[3u];
            let _e3107 = (_e3100 > 1f);
            if _e3107 {
                phi_25035_ = (_e3099 / vec2(_e3100));
            } else {
                phi_25035_ = _e3099;
            }
            let _e3111 = phi_25035_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e3115 = asin(min(length(_e3111), 1f));
                    let _e3117 = asin(clamp(_e3103, 0.05f, 0.95f));
                    let _e3119 = min((_e3115 / _e3117), 1f);
                    let _e3121 = (1f - (_e3119 * _e3119));
                    let _e3127 = atan2(_e3111.y, (_e3111.x + 0.000000001f));
                    let _e3128 = sin(_e3115);
                    let _e3129 = cos(_e3127);
                    let _e3131 = sin(_e3127);
                    let _e3133 = cos(_e3115);
                    let _e3134 = vec3<f32>((_e3128 * _e3129), (_e3128 * _e3131), _e3133);
                    let _e3135 = (1f + ((0.08f * _e3121) * _e3121));
                    let _e3136 = (_e3134 * _e3135);
                    local_79 = _e3136;
                    local_80 = _e3136;
                    local_81 = _e3136;
                    local_82 = _e3136;
                    if (_e3115 >= _e3117) {
                        phi_25036_ = _e3134;
                        break;
                    }
                    phi_25036_ = normalize((_e3134 + ((vec3<f32>((_e3133 * _e3129), (_e3133 * _e3131), -(_e3128)) * (((0.32f * _e3119) * _e3121) / _e3117)) / vec3(_e3135))));
                    break;
                }
            }
            let _e3151 = phi_25036_;
            phi_25037_ = _e3151;
            if _e3107 {
                phi_25037_ = vec3<f32>(_e3151.x, _e3151.y, -(_e3151.z));
            }
            let _e3158 = phi_25037_;
            let _e3159 = global_11;
            let _e3160 = _e3159.xyz;
            if (dot(_e3160, _e3160) < 0.000000000001f) {
                let _e3165 = normalize((cross(_e1410, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_25042_ = _e1410;
                phi_25041_ = _e3165;
                phi_25040_ = cross(_e3165, _e1410);
            } else {
                let _e3167 = normalize(_e3160);
                let _e3170 = (_e1410 - (_e3167 * _e3158.x));
                let _e3171 = length(_e3170);
                let _e3172 = _e3158.yz;
                let _e3176 = (_e3172 / vec2(max(length(_e3172), 0.000001f)));
                if (_e3171 > 0.000001f) {
                    phi_25038_ = (_e3170 / vec3(_e3171));
                } else {
                    phi_25038_ = _e1410;
                }
                let _e3181 = phi_25038_;
                let _e3182 = cross(_e3167, _e3181);
                phi_25042_ = ((_e3181 * _e3176.y) + (_e3182 * _e3176.x));
                phi_25041_ = ((_e3181 * _e3176.x) - (_e3182 * _e3176.y));
                phi_25040_ = _e3167;
            }
            let _e3192 = phi_25042_;
            let _e3194 = phi_25041_;
            let _e3196 = phi_25040_;
            let _e3203 = global_23.member_6[2u];
            let _e3204 = (1.08f - _e3203);
            let _e3205 = (_e3100 < 1f);
            phi_11020_ = _e3205;
            if _e3205 {
                let _e3207 = local_79;
                phi_11020_ = (_e3207.z > _e3204);
            }
            let _e3211 = phi_11020_;
            if _e3211 {
                let _e3213 = refract(-(vec3<f32>(dot(_e1405, _e3196), dot(_e1405, _e3194), dot(_e1405, _e3192))), _e3158, 0.74850297f);
                phi_25046_ = _e3099;
                if (_e3213.z < -0.001f) {
                    let _e3217 = local_80;
                    let _e3223 = local_82;
                    phi_25046_ = (_e3217.xy + (_e3213.xy * ((_e3204 - _e3223.z) / _e3213.z)));
                }
                let _e3230 = phi_25046_;
                let _e3233 = length(_e3230);
                let _e3234 = smoothstep((_e3103 - 0.035f), (_e3103 + 0.015f), _e3233);
                let _e3236 = global_23.member_4;
                let _e3237 = _e3236.xyz;
                let _e3238 = (_e3233 / _e3103);
                let _e3242 = atan2(_e3230.y, (_e3230.x + 0.000000001f));
                let _e3245 = vec2<f32>(cos(_e3242), sin(_e3242));
                let _e3246 = (_e3245 * 26f);
                let _e3250 = vec3<f32>(_e3246.x, _e3246.y, (_e3238 * 2.2f));
                let _e3251 = floor(_e3250);
                let _e3252 = (_e3250 - _e3251);
                let _e3256 = ((_e3252 * _e3252) * (vec3<f32>(3f, 3f, 3f) - (_e3252 * 2f)));
                let _e3258 = bitcast<vec3<u32>>(vec3<i32>(_e3251));
                let _e3267 = ((((_e3258.x * 1597334677u) ^ (_e3258.y * 3812015801u)) ^ (_e3258.z * 2798796415u)) * 1597334677u);
                let _e3276 = bitcast<vec3<u32>>(vec3<i32>((_e3251 + vec3<f32>(1f, 0f, 0f))));
                let _e3285 = ((((_e3276.x * 1597334677u) ^ (_e3276.y * 3812015801u)) ^ (_e3276.z * 2798796415u)) * 1597334677u);
                let _e3296 = bitcast<vec3<u32>>(vec3<i32>((_e3251 + vec3<f32>(0f, 1f, 0f))));
                let _e3305 = ((((_e3296.x * 1597334677u) ^ (_e3296.y * 3812015801u)) ^ (_e3296.z * 2798796415u)) * 1597334677u);
                let _e3314 = bitcast<vec3<u32>>(vec3<i32>((_e3251 + vec3<f32>(1f, 1f, 0f))));
                let _e3323 = ((((_e3314.x * 1597334677u) ^ (_e3314.y * 3812015801u)) ^ (_e3314.z * 2798796415u)) * 1597334677u);
                let _e3335 = bitcast<vec3<u32>>(vec3<i32>((_e3251 + vec3<f32>(0f, 0f, 1f))));
                let _e3344 = ((((_e3335.x * 1597334677u) ^ (_e3335.y * 3812015801u)) ^ (_e3335.z * 2798796415u)) * 1597334677u);
                let _e3353 = bitcast<vec3<u32>>(vec3<i32>((_e3251 + vec3<f32>(1f, 0f, 1f))));
                let _e3362 = ((((_e3353.x * 1597334677u) ^ (_e3353.y * 3812015801u)) ^ (_e3353.z * 2798796415u)) * 1597334677u);
                let _e3372 = bitcast<vec3<u32>>(vec3<i32>((_e3251 + vec3<f32>(0f, 1f, 1f))));
                let _e3381 = ((((_e3372.x * 1597334677u) ^ (_e3372.y * 3812015801u)) ^ (_e3372.z * 2798796415u)) * 1597334677u);
                let _e3390 = bitcast<vec3<u32>>(vec3<i32>((_e3251 + vec3<f32>(1f, 1f, 1f))));
                let _e3399 = ((((_e3390.x * 1597334677u) ^ (_e3390.y * 3812015801u)) ^ (_e3390.z * 2798796415u)) * 1597334677u);
                let _e3411 = (_e3245 * 61f);
                let _e3416 = vec3<f32>(_e3411.x, _e3411.y, ((_e3238 * 4f) + 7f));
                let _e3417 = floor(_e3416);
                let _e3418 = (_e3416 - _e3417);
                let _e3422 = ((_e3418 * _e3418) * (vec3<f32>(3f, 3f, 3f) - (_e3418 * 2f)));
                let _e3424 = bitcast<vec3<u32>>(vec3<i32>(_e3417));
                let _e3433 = ((((_e3424.x * 1597334677u) ^ (_e3424.y * 3812015801u)) ^ (_e3424.z * 2798796415u)) * 1597334677u);
                let _e3442 = bitcast<vec3<u32>>(vec3<i32>((_e3417 + vec3<f32>(1f, 0f, 0f))));
                let _e3451 = ((((_e3442.x * 1597334677u) ^ (_e3442.y * 3812015801u)) ^ (_e3442.z * 2798796415u)) * 1597334677u);
                let _e3462 = bitcast<vec3<u32>>(vec3<i32>((_e3417 + vec3<f32>(0f, 1f, 0f))));
                let _e3471 = ((((_e3462.x * 1597334677u) ^ (_e3462.y * 3812015801u)) ^ (_e3462.z * 2798796415u)) * 1597334677u);
                let _e3480 = bitcast<vec3<u32>>(vec3<i32>((_e3417 + vec3<f32>(1f, 1f, 0f))));
                let _e3489 = ((((_e3480.x * 1597334677u) ^ (_e3480.y * 3812015801u)) ^ (_e3480.z * 2798796415u)) * 1597334677u);
                let _e3501 = bitcast<vec3<u32>>(vec3<i32>((_e3417 + vec3<f32>(0f, 0f, 1f))));
                let _e3510 = ((((_e3501.x * 1597334677u) ^ (_e3501.y * 3812015801u)) ^ (_e3501.z * 2798796415u)) * 1597334677u);
                let _e3519 = bitcast<vec3<u32>>(vec3<i32>((_e3417 + vec3<f32>(1f, 0f, 1f))));
                let _e3528 = ((((_e3519.x * 1597334677u) ^ (_e3519.y * 3812015801u)) ^ (_e3519.z * 2798796415u)) * 1597334677u);
                let _e3538 = bitcast<vec3<u32>>(vec3<i32>((_e3417 + vec3<f32>(0f, 1f, 1f))));
                let _e3547 = ((((_e3538.x * 1597334677u) ^ (_e3538.y * 3812015801u)) ^ (_e3538.z * 2798796415u)) * 1597334677u);
                let _e3556 = bitcast<vec3<u32>>(vec3<i32>((_e3417 + vec3<f32>(1f, 1f, 1f))));
                let _e3565 = ((((_e3556.x * 1597334677u) ^ (_e3556.y * 3812015801u)) ^ (_e3556.z * 2798796415u)) * 1597334677u);
                let _e3578 = (_e3245 * 9f);
                let _e3583 = vec3<f32>(_e3578.x, _e3578.y, ((_e3238 * 7f) + 3f));
                let _e3584 = floor(_e3583);
                let _e3585 = (_e3583 - _e3584);
                let _e3589 = ((_e3585 * _e3585) * (vec3<f32>(3f, 3f, 3f) - (_e3585 * 2f)));
                let _e3591 = bitcast<vec3<u32>>(vec3<i32>(_e3584));
                let _e3600 = ((((_e3591.x * 1597334677u) ^ (_e3591.y * 3812015801u)) ^ (_e3591.z * 2798796415u)) * 1597334677u);
                let _e3609 = bitcast<vec3<u32>>(vec3<i32>((_e3584 + vec3<f32>(1f, 0f, 0f))));
                let _e3618 = ((((_e3609.x * 1597334677u) ^ (_e3609.y * 3812015801u)) ^ (_e3609.z * 2798796415u)) * 1597334677u);
                let _e3629 = bitcast<vec3<u32>>(vec3<i32>((_e3584 + vec3<f32>(0f, 1f, 0f))));
                let _e3638 = ((((_e3629.x * 1597334677u) ^ (_e3629.y * 3812015801u)) ^ (_e3629.z * 2798796415u)) * 1597334677u);
                let _e3647 = bitcast<vec3<u32>>(vec3<i32>((_e3584 + vec3<f32>(1f, 1f, 0f))));
                let _e3656 = ((((_e3647.x * 1597334677u) ^ (_e3647.y * 3812015801u)) ^ (_e3647.z * 2798796415u)) * 1597334677u);
                let _e3668 = bitcast<vec3<u32>>(vec3<i32>((_e3584 + vec3<f32>(0f, 0f, 1f))));
                let _e3677 = ((((_e3668.x * 1597334677u) ^ (_e3668.y * 3812015801u)) ^ (_e3668.z * 2798796415u)) * 1597334677u);
                let _e3686 = bitcast<vec3<u32>>(vec3<i32>((_e3584 + vec3<f32>(1f, 0f, 1f))));
                let _e3695 = ((((_e3686.x * 1597334677u) ^ (_e3686.y * 3812015801u)) ^ (_e3686.z * 2798796415u)) * 1597334677u);
                let _e3705 = bitcast<vec3<u32>>(vec3<i32>((_e3584 + vec3<f32>(0f, 1f, 1f))));
                let _e3714 = ((((_e3705.x * 1597334677u) ^ (_e3705.y * 3812015801u)) ^ (_e3705.z * 2798796415u)) * 1597334677u);
                let _e3723 = bitcast<vec3<u32>>(vec3<i32>((_e3584 + vec3<f32>(1f, 1f, 1f))));
                let _e3732 = ((((_e3723.x * 1597334677u) ^ (_e3723.y * 3812015801u)) ^ (_e3723.z * 2798796415u)) * 1597334677u);
                let _e3762 = global_23.member_6[0u];
                let _e3774 = global_23.member_5;
                let _e3782 = (_e3099 / vec2(max(_e3100, 0.0001f)));
                let _e3783 = (_e3782 * 6f);
                let _e3788 = vec3<f32>(_e3783.x, _e3783.y, ((_e3100 * 2.2f) + 1.7f));
                let _e3789 = floor(_e3788);
                let _e3790 = (_e3788 - _e3789);
                let _e3794 = ((_e3790 * _e3790) * (vec3<f32>(3f, 3f, 3f) - (_e3790 * 2f)));
                let _e3796 = bitcast<vec3<u32>>(vec3<i32>(_e3789));
                let _e3805 = ((((_e3796.x * 1597334677u) ^ (_e3796.y * 3812015801u)) ^ (_e3796.z * 2798796415u)) * 1597334677u);
                let _e3814 = bitcast<vec3<u32>>(vec3<i32>((_e3789 + vec3<f32>(1f, 0f, 0f))));
                let _e3823 = ((((_e3814.x * 1597334677u) ^ (_e3814.y * 3812015801u)) ^ (_e3814.z * 2798796415u)) * 1597334677u);
                let _e3834 = bitcast<vec3<u32>>(vec3<i32>((_e3789 + vec3<f32>(0f, 1f, 0f))));
                let _e3843 = ((((_e3834.x * 1597334677u) ^ (_e3834.y * 3812015801u)) ^ (_e3834.z * 2798796415u)) * 1597334677u);
                let _e3852 = bitcast<vec3<u32>>(vec3<i32>((_e3789 + vec3<f32>(1f, 1f, 0f))));
                let _e3861 = ((((_e3852.x * 1597334677u) ^ (_e3852.y * 3812015801u)) ^ (_e3852.z * 2798796415u)) * 1597334677u);
                let _e3873 = bitcast<vec3<u32>>(vec3<i32>((_e3789 + vec3<f32>(0f, 0f, 1f))));
                let _e3882 = ((((_e3873.x * 1597334677u) ^ (_e3873.y * 3812015801u)) ^ (_e3873.z * 2798796415u)) * 1597334677u);
                let _e3891 = bitcast<vec3<u32>>(vec3<i32>((_e3789 + vec3<f32>(1f, 0f, 1f))));
                let _e3900 = ((((_e3891.x * 1597334677u) ^ (_e3891.y * 3812015801u)) ^ (_e3891.z * 2798796415u)) * 1597334677u);
                let _e3910 = bitcast<vec3<u32>>(vec3<i32>((_e3789 + vec3<f32>(0f, 1f, 1f))));
                let _e3919 = ((((_e3910.x * 1597334677u) ^ (_e3910.y * 3812015801u)) ^ (_e3910.z * 2798796415u)) * 1597334677u);
                let _e3928 = bitcast<vec3<u32>>(vec3<i32>((_e3789 + vec3<f32>(1f, 1f, 1f))));
                let _e3937 = ((((_e3928.x * 1597334677u) ^ (_e3928.y * 3812015801u)) ^ (_e3928.z * 2798796415u)) * 1597334677u);
                let _e3948 = (_e3782 * 15f);
                let _e3953 = vec3<f32>(_e3948.x, _e3948.y, ((_e3100 * 5f) + 9.3f));
                let _e3954 = floor(_e3953);
                let _e3955 = (_e3953 - _e3954);
                let _e3959 = ((_e3955 * _e3955) * (vec3<f32>(3f, 3f, 3f) - (_e3955 * 2f)));
                let _e3961 = bitcast<vec3<u32>>(vec3<i32>(_e3954));
                let _e3970 = ((((_e3961.x * 1597334677u) ^ (_e3961.y * 3812015801u)) ^ (_e3961.z * 2798796415u)) * 1597334677u);
                let _e3979 = bitcast<vec3<u32>>(vec3<i32>((_e3954 + vec3<f32>(1f, 0f, 0f))));
                let _e3988 = ((((_e3979.x * 1597334677u) ^ (_e3979.y * 3812015801u)) ^ (_e3979.z * 2798796415u)) * 1597334677u);
                let _e3999 = bitcast<vec3<u32>>(vec3<i32>((_e3954 + vec3<f32>(0f, 1f, 0f))));
                let _e4008 = ((((_e3999.x * 1597334677u) ^ (_e3999.y * 3812015801u)) ^ (_e3999.z * 2798796415u)) * 1597334677u);
                let _e4017 = bitcast<vec3<u32>>(vec3<i32>((_e3954 + vec3<f32>(1f, 1f, 0f))));
                let _e4026 = ((((_e4017.x * 1597334677u) ^ (_e4017.y * 3812015801u)) ^ (_e4017.z * 2798796415u)) * 1597334677u);
                let _e4038 = bitcast<vec3<u32>>(vec3<i32>((_e3954 + vec3<f32>(0f, 0f, 1f))));
                let _e4047 = ((((_e4038.x * 1597334677u) ^ (_e4038.y * 3812015801u)) ^ (_e4038.z * 2798796415u)) * 1597334677u);
                let _e4056 = bitcast<vec3<u32>>(vec3<i32>((_e3954 + vec3<f32>(1f, 0f, 1f))));
                let _e4065 = ((((_e4056.x * 1597334677u) ^ (_e4056.y * 3812015801u)) ^ (_e4056.z * 2798796415u)) * 1597334677u);
                let _e4075 = bitcast<vec3<u32>>(vec3<i32>((_e3954 + vec3<f32>(0f, 1f, 1f))));
                let _e4084 = ((((_e4075.x * 1597334677u) ^ (_e4075.y * 3812015801u)) ^ (_e4075.z * 2798796415u)) * 1597334677u);
                let _e4093 = bitcast<vec3<u32>>(vec3<i32>((_e3954 + vec3<f32>(1f, 1f, 1f))));
                let _e4102 = ((((_e4093.x * 1597334677u) ^ (_e4093.y * 3812015801u)) ^ (_e4093.z * 2798796415u)) * 1597334677u);
                let _e4132 = global_23.member_6[1u];
                phi_25053_ = _e3234;
                phi_25051_ = (1f - _e3234);
                phi_25047_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e3237 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e3267 ^ (_e3267 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3285 ^ (_e3285 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3256.x), mix((f32(((_e3305 ^ (_e3305 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3323 ^ (_e3323 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3256.x), _e3256.y), mix(mix((f32(((_e3344 ^ (_e3344 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3362 ^ (_e3362 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3256.x), mix((f32(((_e3381 ^ (_e3381 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3399 ^ (_e3399 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3256.x), _e3256.y), _e3256.z) * 0.65f) + (mix(mix(mix((f32(((_e3433 ^ (_e3433 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3451 ^ (_e3451 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3422.x), mix((f32(((_e3471 ^ (_e3471 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3489 ^ (_e3489 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3422.x), _e3422.y), mix(mix((f32(((_e3510 ^ (_e3510 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3528 ^ (_e3528 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3422.x), mix((f32(((_e3547 ^ (_e3547 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3565 ^ (_e3565 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3422.x), _e3422.y), _e3422.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e3600 ^ (_e3600 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3618 ^ (_e3618 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3589.x), mix((f32(((_e3638 ^ (_e3638 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3656 ^ (_e3656 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3589.x), _e3589.y), mix(mix((f32(((_e3677 ^ (_e3677 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3695 ^ (_e3695 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3589.x), mix((f32(((_e3714 ^ (_e3714 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3732 ^ (_e3732 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3589.x), _e3589.y), _e3589.z)))), ((_e3237 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e3238 - (_e3106 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e3762 * 0.85f) * smoothstep(0.72f, 1f, _e3238)))), vec3(smoothstep((_e3106 - 0.025f), (_e3106 + 0.025f), _e3238))), (mix((_e3774.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e3100)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e3805 ^ (_e3805 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3823 ^ (_e3823 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3794.x), mix((f32(((_e3843 ^ (_e3843 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3861 ^ (_e3861 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3794.x), _e3794.y), mix(mix((f32(((_e3882 ^ (_e3882 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3900 ^ (_e3900 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3794.x), mix((f32(((_e3919 ^ (_e3919 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3937 ^ (_e3937 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3794.x), _e3794.y), _e3794.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e3970 ^ (_e3970 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3988 ^ (_e3988 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3959.x), mix((f32(((_e4008 ^ (_e4008 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4026 ^ (_e4026 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3959.x), _e3959.y), mix(mix((f32(((_e4047 ^ (_e4047 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4065 ^ (_e4065 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3959.x), mix((f32(((_e4084 ^ (_e4084 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4102 ^ (_e4102 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3959.x), _e3959.y), _e3959.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e3100))) * smoothstep((_e3103 + 0.08f), 0.95f, _e3100)) * _e4132) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e3762))), vec3(_e3234));
            } else {
                let _e4145 = global_23.member_5;
                let _e4153 = (_e3099 / vec2(max(_e3100, 0.0001f)));
                let _e4154 = (_e4153 * 6f);
                let _e4159 = vec3<f32>(_e4154.x, _e4154.y, ((_e3100 * 2.2f) + 1.7f));
                let _e4160 = floor(_e4159);
                let _e4161 = (_e4159 - _e4160);
                let _e4165 = ((_e4161 * _e4161) * (vec3<f32>(3f, 3f, 3f) - (_e4161 * 2f)));
                let _e4167 = bitcast<vec3<u32>>(vec3<i32>(_e4160));
                let _e4176 = ((((_e4167.x * 1597334677u) ^ (_e4167.y * 3812015801u)) ^ (_e4167.z * 2798796415u)) * 1597334677u);
                let _e4185 = bitcast<vec3<u32>>(vec3<i32>((_e4160 + vec3<f32>(1f, 0f, 0f))));
                let _e4194 = ((((_e4185.x * 1597334677u) ^ (_e4185.y * 3812015801u)) ^ (_e4185.z * 2798796415u)) * 1597334677u);
                let _e4205 = bitcast<vec3<u32>>(vec3<i32>((_e4160 + vec3<f32>(0f, 1f, 0f))));
                let _e4214 = ((((_e4205.x * 1597334677u) ^ (_e4205.y * 3812015801u)) ^ (_e4205.z * 2798796415u)) * 1597334677u);
                let _e4223 = bitcast<vec3<u32>>(vec3<i32>((_e4160 + vec3<f32>(1f, 1f, 0f))));
                let _e4232 = ((((_e4223.x * 1597334677u) ^ (_e4223.y * 3812015801u)) ^ (_e4223.z * 2798796415u)) * 1597334677u);
                let _e4244 = bitcast<vec3<u32>>(vec3<i32>((_e4160 + vec3<f32>(0f, 0f, 1f))));
                let _e4253 = ((((_e4244.x * 1597334677u) ^ (_e4244.y * 3812015801u)) ^ (_e4244.z * 2798796415u)) * 1597334677u);
                let _e4262 = bitcast<vec3<u32>>(vec3<i32>((_e4160 + vec3<f32>(1f, 0f, 1f))));
                let _e4271 = ((((_e4262.x * 1597334677u) ^ (_e4262.y * 3812015801u)) ^ (_e4262.z * 2798796415u)) * 1597334677u);
                let _e4281 = bitcast<vec3<u32>>(vec3<i32>((_e4160 + vec3<f32>(0f, 1f, 1f))));
                let _e4290 = ((((_e4281.x * 1597334677u) ^ (_e4281.y * 3812015801u)) ^ (_e4281.z * 2798796415u)) * 1597334677u);
                let _e4299 = bitcast<vec3<u32>>(vec3<i32>((_e4160 + vec3<f32>(1f, 1f, 1f))));
                let _e4308 = ((((_e4299.x * 1597334677u) ^ (_e4299.y * 3812015801u)) ^ (_e4299.z * 2798796415u)) * 1597334677u);
                let _e4319 = (_e4153 * 15f);
                let _e4324 = vec3<f32>(_e4319.x, _e4319.y, ((_e3100 * 5f) + 9.3f));
                let _e4325 = floor(_e4324);
                let _e4326 = (_e4324 - _e4325);
                let _e4330 = ((_e4326 * _e4326) * (vec3<f32>(3f, 3f, 3f) - (_e4326 * 2f)));
                let _e4332 = bitcast<vec3<u32>>(vec3<i32>(_e4325));
                let _e4341 = ((((_e4332.x * 1597334677u) ^ (_e4332.y * 3812015801u)) ^ (_e4332.z * 2798796415u)) * 1597334677u);
                let _e4350 = bitcast<vec3<u32>>(vec3<i32>((_e4325 + vec3<f32>(1f, 0f, 0f))));
                let _e4359 = ((((_e4350.x * 1597334677u) ^ (_e4350.y * 3812015801u)) ^ (_e4350.z * 2798796415u)) * 1597334677u);
                let _e4370 = bitcast<vec3<u32>>(vec3<i32>((_e4325 + vec3<f32>(0f, 1f, 0f))));
                let _e4379 = ((((_e4370.x * 1597334677u) ^ (_e4370.y * 3812015801u)) ^ (_e4370.z * 2798796415u)) * 1597334677u);
                let _e4388 = bitcast<vec3<u32>>(vec3<i32>((_e4325 + vec3<f32>(1f, 1f, 0f))));
                let _e4397 = ((((_e4388.x * 1597334677u) ^ (_e4388.y * 3812015801u)) ^ (_e4388.z * 2798796415u)) * 1597334677u);
                let _e4409 = bitcast<vec3<u32>>(vec3<i32>((_e4325 + vec3<f32>(0f, 0f, 1f))));
                let _e4418 = ((((_e4409.x * 1597334677u) ^ (_e4409.y * 3812015801u)) ^ (_e4409.z * 2798796415u)) * 1597334677u);
                let _e4427 = bitcast<vec3<u32>>(vec3<i32>((_e4325 + vec3<f32>(1f, 0f, 1f))));
                let _e4436 = ((((_e4427.x * 1597334677u) ^ (_e4427.y * 3812015801u)) ^ (_e4427.z * 2798796415u)) * 1597334677u);
                let _e4446 = bitcast<vec3<u32>>(vec3<i32>((_e4325 + vec3<f32>(0f, 1f, 1f))));
                let _e4455 = ((((_e4446.x * 1597334677u) ^ (_e4446.y * 3812015801u)) ^ (_e4446.z * 2798796415u)) * 1597334677u);
                let _e4464 = bitcast<vec3<u32>>(vec3<i32>((_e4325 + vec3<f32>(1f, 1f, 1f))));
                let _e4473 = ((((_e4464.x * 1597334677u) ^ (_e4464.y * 3812015801u)) ^ (_e4464.z * 2798796415u)) * 1597334677u);
                let _e4503 = global_23.member_6[1u];
                let _e4511 = global_23.member_6[0u];
                phi_25053_ = 1f;
                phi_25051_ = 0f;
                phi_25047_ = (mix((_e4145.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e3100)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e4176 ^ (_e4176 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4194 ^ (_e4194 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4165.x), mix((f32(((_e4214 ^ (_e4214 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4232 ^ (_e4232 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4165.x), _e4165.y), mix(mix((f32(((_e4253 ^ (_e4253 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4271 ^ (_e4271 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4165.x), mix((f32(((_e4290 ^ (_e4290 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4308 ^ (_e4308 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4165.x), _e4165.y), _e4165.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e4341 ^ (_e4341 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4359 ^ (_e4359 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4330.x), mix((f32(((_e4379 ^ (_e4379 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4397 ^ (_e4397 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4330.x), _e4330.y), mix(mix((f32(((_e4418 ^ (_e4418 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4436 ^ (_e4436 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4330.x), mix((f32(((_e4455 ^ (_e4455 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4473 ^ (_e4473 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4330.x), _e4330.y), _e4330.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e3100))) * smoothstep((_e3103 + 0.08f), 0.95f, _e3100)) * _e4503) * 1.4f), 0f, 0.8f))) * (1f - ((_e4511 * 0.35f) * (1f - smoothstep(_e3103, (_e3103 + 0.07f), _e3100)))));
            }
            let _e4520 = phi_25053_;
            let _e4522 = phi_25051_;
            let _e4524 = phi_25047_;
            let _e4541 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e3099.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e3099.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e3099.y))))), 0.2f, _e3107);
            let _e4542 = mix(1f, _e4541, 0.6f);
            let _e4543 = dot(_e1410, _e1399);
            let _e4560 = mix(_e1410, _e3192, vec3(_e4522));
            let _e4562 = reflect(-(_e1405), _e1410);
            let _e4565 = global.member_29[0u];
            let _e4566 = (_e4565 > 0.5f);
            if _e4566 {
                let _e4568 = global.member_29;
                let _e4575 = ((_e4568.z * _e4560.x) - (_e4568.w * _e4560.z));
                let _e4579 = ((_e4568.w * _e4560.x) + (_e4568.z * _e4560.z));
                let _e4583 = (1.092548f * _e4575);
                local_33 = array<f32, 9>(0.282095f, (0.488603f * _e4560.y), (0.488603f * _e4579), (0.488603f * _e4575), (_e4583 * _e4560.y), ((1.092548f * _e4560.y) * _e4579), (0.315392f * (((3f * _e4579) * _e4579) - 1f)), (_e4583 * _e4579), (0.546274f * ((_e4575 * _e4575) - (_e4560.y * _e4560.y))));
                phi_25056_ = vec3<f32>(0f, 0f, 0f);
                phi_25055_ = 0i;
                loop {
                    let _e4598 = phi_25056_;
                    let _e4600 = phi_25055_;
                    local_83 = _e4598;
                    if (_e4600 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4604 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e4600, 0i)), 0i);
                        let _e4607 = local_33[_e4600];
                        phi_25056_ = (_e4598 + (_e4604.xyz * _e4607));
                        phi_25055_ = (_e4600 + 1i);
                    }
                }
                let _e4612 = local_83;
                let _e4616 = global.member_29[1u];
                let _e4634 = vec2<f32>(((atan2(((_e4568.z * _e4562.x) - (_e4568.w * _e4562.z)), -(((_e4568.w * _e4562.x) + (_e4568.z * _e4562.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4562.y, -1f, 1f)) * 0.31830987f));
                let _e4636 = ((_e4634 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e4637 = floor(_e4636);
                let _e4638 = (_e4636 - _e4637);
                let _e4640 = i32(_e4637.x);
                let _e4642 = i32(_e4637.y);
                phi_25057_ = _e4640;
                if (_e4640 < 0i) {
                    phi_25057_ = (_e4640 + 512i);
                }
                let _e4646 = phi_25057_;
                phi_25058_ = _e4646;
                if (_e4646 >= 512i) {
                    phi_25058_ = (_e4646 - 512i);
                }
                let _e4650 = phi_25058_;
                let _e4651 = (_e4650 + 1i);
                let _e4653 = select(_e4651, 0i, (_e4651 == 512i));
                let _e4655 = min((_e4642 + 1i), 255i);
                let _e4656 = max(_e4642, 0i);
                let _e4658 = textureLoad(global_5, vec2<i32>(_e4650, _e4656), 0i);
                let _e4661 = textureLoad(global_5, vec2<i32>(_e4653, _e4656), 0i);
                let _e4664 = textureLoad(global_5, vec2<i32>(_e4650, _e4655), 0i);
                let _e4667 = textureLoad(global_5, vec2<i32>(_e4653, _e4655), 0i);
                let _e4670 = vec3(_e4638.x);
                let _e4677 = ((_e4634 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e4678 = floor(_e4677);
                let _e4679 = (_e4677 - _e4678);
                let _e4681 = i32(_e4678.x);
                let _e4683 = i32(_e4678.y);
                phi_25064_ = _e4681;
                if (_e4681 < 0i) {
                    phi_25064_ = (_e4681 + 256i);
                }
                let _e4687 = phi_25064_;
                phi_25065_ = _e4687;
                if (_e4687 >= 256i) {
                    phi_25065_ = (_e4687 - 256i);
                }
                let _e4691 = phi_25065_;
                let _e4692 = (_e4691 + 1i);
                let _e4694 = select(_e4692, 0i, (_e4692 == 256i));
                let _e4696 = min((_e4683 + 1i), 127i);
                let _e4697 = max(_e4683, 0i);
                let _e4700 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e4691, _e4697)), 0i);
                let _e4704 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e4694, _e4697)), 0i);
                let _e4708 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e4691, _e4696)), 0i);
                let _e4712 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e4694, _e4696)), 0i);
                let _e4715 = vec3(_e4679.x);
                phi_25078_ = (mix(mix(mix(_e4658.xyz, _e4661.xyz, _e4670), mix(_e4664.xyz, _e4667.xyz, _e4670), vec3(_e4638.y)), mix(mix(_e4700.xyz, _e4704.xyz, _e4715), mix(_e4708.xyz, _e4712.xyz, _e4715), vec3(_e4679.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e4616);
                phi_25071_ = (max(_e4612, vec3<f32>(0f, 0f, 0f)) * _e4616);
            } else {
                let _e4724 = global.member_9;
                let _e4725 = _e4724.xyz;
                let _e4727 = global.member_8;
                let _e4728 = _e4727.xyz;
                let _e4736 = global.member_8[3u];
                let _e4737 = (mix(_e4725, _e4728, vec3(((_e4560.y * 0.5f) + 0.5f))) * _e4736);
                phi_25078_ = mix((mix(_e4725, _e4728, vec3(((_e4562.y * 0.5f) + 0.5f))) * _e4736), _e4737, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_25071_ = _e4737;
            }
            let _e4746 = phi_25078_;
            let _e4748 = phi_25071_;
            let _e4751 = ((((vec3(((max(((dot(_e3192, _e1399) * 0.65f) + (_e4543 * 0.35f)), 0f) * _e4522) + (max(((_e4543 + 0.3f) * 0.7692308f), 0f) * _e4520))) * _e2173) * _e2164) * _e4542) + ((_e4748 * _e2260) * _e4541));
            let _e4753 = max(dot(_e1410, _e1405), 0.0001f);
            let _e4754 = clamp(_e4543, 0f, 1f);
            let _e4762 = clamp(dot(_e1410, _e1407), 0f, 1f);
            let _e4765 = (((_e4762 * _e4762) * -0.999976f) + 1f);
            let _e4771 = sqrt((((_e4753 * _e4753) * 0.999976f) + 0.00002401f));
            let _e4787 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1405, _e1407), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e4765) * _e4765) * max(((_e4754 * _e4771) + (_e4753 * sqrt((((_e4754 * _e4754) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e4754) * _e2173) * _e2164) * _e4542);
            let _e4790 = global.member_13[3u];
            phi_25104_ = _e4751;
            phi_25090_ = _e4787;
            if (_e4790 > 0.5f) {
                let _e4793 = global.member_11;
                let _e4798 = global.member_11[3u];
                let _e4800 = global_3;
                let _e4803 = global.member_12;
                let _e4808 = global.member_13;
                let _e4811 = clamp(floor((_e4800.xy * _e4803.xy)), vec2<f32>(0f, 0f), (_e4808.xy - vec2<f32>(1f, 1f)));
                let _e4816 = global.member_12[2u];
                let _e4820 = global.member_12[3u];
                let _e4825 = global.member_13[2u];
                let _e4830 = global.member_13[1u];
                let _e4836 = global.member_13[0u];
                let _e4840 = u32(((((clamp(floor(((log2(max((dot(_e4793.xyz, _e1403) + _e4798), 0.000001f)) * _e4816) + _e4820)), 0f, (_e4825 - 1f)) * _e4830) + _e4811.y) * _e4836) + _e4811.x));
                let _e4847 = global_21.member[(_e4840 >> bitcast<u32>(2i))][(_e4840 & 3u)];
                let _e4848 = (_e4847 & 65535u);
                phi_25105_ = _e4751;
                phi_25091_ = _e4787;
                phi_25087_ = _e4848;
                loop {
                    let _e4852 = phi_25105_;
                    let _e4854 = phi_25091_;
                    let _e4856 = phi_25087_;
                    local_135 = _e4852;
                    local_136 = _e4854;
                    if (_e4856 < (_e4848 + (_e4847 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4859 = (_e4856 / 3u);
                        let _e4866 = global_22.member[(_e4859 >> bitcast<u32>(2i))][(_e4859 & 3u)];
                        let _e4872 = ((_e4866 >> bitcast<u32>(((_e4856 - (_e4859 * 3u)) * 10u))) & 1023u);
                        let _e4875 = global_17.member[_e4872];
                        let _e4877 = (_e4875.xyz - _e1403);
                        let _e4878 = dot(_e4877, _e4877);
                        let _e4880 = (_e4878 * _e4875.w);
                        let _e4883 = clamp((1f - (_e4880 * _e4880)), 0f, 1f);
                        let _e4886 = (_e4877 * inverseSqrt(max(_e4878, 0.00000001f)));
                        let _e4889 = global_19.member[_e4872];
                        let _e4892 = global_20.member[_e4872];
                        let _e4900 = clamp(((dot(-(_e4886), _e4892.xyz) * _e4889.w) + _e4892.w), 0f, 1f);
                        let _e4908 = ((_e4889.xyz * ((((_e4883 * _e4883) * _e4900) * _e4900) / max(_e4878, 0.0001f))) * _e4542);
                        let _e4909 = dot(_e1410, _e4886);
                        let _e4925 = normalize((_e4886 + _e1405));
                        let _e4926 = clamp(_e4909, 0f, 1f);
                        let _e4934 = clamp(dot(_e1410, _e4925), 0f, 1f);
                        let _e4937 = (((_e4934 * _e4934) * -0.999976f) + 1f);
                        phi_25105_ = (_e4852 + (vec3(((max(((dot(_e3192, _e4886) * 0.65f) + (_e4909 * 0.35f)), 0f) * _e4522) + (max(((_e4909 + 0.3f) * 0.7692308f), 0f) * _e4520))) * _e4908));
                        phi_25091_ = (_e4854 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1405, _e4925), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e4937) * _e4937) * max(((_e4926 * _e4771) + (_e4753 * sqrt((((_e4926 * _e4926) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e4926) * _e4908));
                        phi_25087_ = (_e4856 + bitcast<u32>(1i));
                    }
                }
                let _e9107 = local_135;
                phi_25104_ = _e9107;
                let _e9110 = local_136;
                phi_25090_ = _e9110;
            }
            let _e4958 = phi_25104_;
            let _e4960 = phi_25090_;
            if _e4566 {
                let _e4965 = textureSample(global_7, global_8, (((vec2<f32>(_e4753, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_25088_ = _e4965.xy;
            } else {
                phi_25088_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e4753))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e4975 = phi_25088_;
            let _e4980 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e4975.x) + vec3(_e4975.y));
            let _e4984 = (_e4960 + ((_e4980 * _e4746) * mix(1f, _e4541, 0.7f)));
            phi_25306_ = _e4984;
            phi_25146_ = ((((_e4524 * _e2166) * _e4958) * (vec3<f32>(1f, 1f, 1f) - _e4980)) + _e4984);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4992 = global_23.member_3[1u];
                    let _e4995 = global_23.member_3[0u];
                    if ((_e4995 <= 0f) || (_e4992 <= 0f)) {
                        phi_24437_ = _e1395;
                        break;
                    }
                    let _e4999 = global_12;
                    let _e5000 = dpdx(_e4999);
                    let _e5001 = dpdy(_e4999);
                    let _e5005 = (max(length(_e5000), length(_e5001)) * _e4992);
                    let _e5007 = (1f - smoothstep(0.25f, 0.7f, _e5005));
                    if (_e5007 <= 0f) {
                        phi_24437_ = _e1395;
                        break;
                    }
                    let _e5009 = (_e4999 * _e4992);
                    let _e5010 = floor(_e5009);
                    let _e5011 = (_e5009 - _e5010);
                    let _e5015 = ((_e5011 * _e5011) * (vec3<f32>(3f, 3f, 3f) - (_e5011 * 2f)));
                    let _e5020 = bitcast<vec3<u32>>(vec3<i32>(_e5010));
                    let _e5029 = ((((_e5020.x * 1597334677u) ^ (_e5020.y * 3812015801u)) ^ (_e5020.z * 2798796415u)) * 1597334677u);
                    let _e5034 = f32(((_e5029 ^ (_e5029 >> bitcast<u32>(16i))) & 65535u));
                    let _e5035 = (_e5034 * 0.000015259022f);
                    let _e5038 = bitcast<vec3<u32>>(vec3<i32>((_e5010 + vec3<f32>(1f, 0f, 0f))));
                    let _e5047 = ((((_e5038.x * 1597334677u) ^ (_e5038.y * 3812015801u)) ^ (_e5038.z * 2798796415u)) * 1597334677u);
                    let _e5053 = (f32(((_e5047 ^ (_e5047 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5056 = bitcast<vec3<u32>>(vec3<i32>((_e5010 + vec3<f32>(0f, 1f, 0f))));
                    let _e5065 = ((((_e5056.x * 1597334677u) ^ (_e5056.y * 3812015801u)) ^ (_e5056.z * 2798796415u)) * 1597334677u);
                    let _e5071 = (f32(((_e5065 ^ (_e5065 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5074 = bitcast<vec3<u32>>(vec3<i32>((_e5010 + vec3<f32>(1f, 1f, 0f))));
                    let _e5083 = ((((_e5074.x * 1597334677u) ^ (_e5074.y * 3812015801u)) ^ (_e5074.z * 2798796415u)) * 1597334677u);
                    let _e5089 = (f32(((_e5083 ^ (_e5083 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5092 = bitcast<vec3<u32>>(vec3<i32>((_e5010 + vec3<f32>(0f, 0f, 1f))));
                    let _e5101 = ((((_e5092.x * 1597334677u) ^ (_e5092.y * 3812015801u)) ^ (_e5092.z * 2798796415u)) * 1597334677u);
                    let _e5107 = (f32(((_e5101 ^ (_e5101 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5110 = bitcast<vec3<u32>>(vec3<i32>((_e5010 + vec3<f32>(1f, 0f, 1f))));
                    let _e5119 = ((((_e5110.x * 1597334677u) ^ (_e5110.y * 3812015801u)) ^ (_e5110.z * 2798796415u)) * 1597334677u);
                    let _e5125 = (f32(((_e5119 ^ (_e5119 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5128 = bitcast<vec3<u32>>(vec3<i32>((_e5010 + vec3<f32>(0f, 1f, 1f))));
                    let _e5137 = ((((_e5128.x * 1597334677u) ^ (_e5128.y * 3812015801u)) ^ (_e5128.z * 2798796415u)) * 1597334677u);
                    let _e5143 = (f32(((_e5137 ^ (_e5137 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5146 = bitcast<vec3<u32>>(vec3<i32>((_e5010 + vec3<f32>(1f, 1f, 1f))));
                    let _e5155 = ((((_e5146.x * 1597334677u) ^ (_e5146.y * 3812015801u)) ^ (_e5146.z * 2798796415u)) * 1597334677u);
                    let _e5162 = (_e5053 - _e5035);
                    let _e5163 = (_e5071 - _e5035);
                    let _e5164 = (_e5107 - _e5035);
                    let _e5165 = (_e5035 - _e5053);
                    let _e5167 = ((_e5165 - _e5071) + _e5089);
                    let _e5170 = (((_e5035 - _e5071) - _e5107) + _e5143);
                    let _e5172 = ((_e5165 - _e5107) + _e5125);
                    let _e5180 = ((((((((_e5034 * -0.000015259022f) + _e5053) + _e5071) - _e5089) + _e5107) - _e5125) - _e5143) + (f32(((_e5155 ^ (_e5155 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e5190 = (_e5167 * _e5015.x);
                    let _e5193 = (_e5170 * _e5015.y);
                    let _e5196 = (_e5172 * _e5015.z);
                    let _e5200 = ((_e5180 * _e5015.x) * _e5015.y);
                    let _e5202 = (((((((_e5035 + (_e5162 * _e5015.x)) + (_e5163 * _e5015.y)) + (_e5164 * _e5015.z)) + (_e5190 * _e5015.y)) + (_e5193 * _e5015.z)) + (_e5196 * _e5015.x)) + (_e5200 * _e5015.z));
                    let _e5220 = (((_e5011 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e5011)) * vec3<f32>((((_e5162 + (_e5167 * _e5015.y)) + _e5196) + ((_e5180 * _e5015.y) * _e5015.z)), (((_e5163 + (_e5170 * _e5015.z)) + _e5190) + ((_e5180 * _e5015.z) * _e5015.x)), (((_e5164 + (_e5172 * _e5015.x)) + _e5193) + _e5200)));
                    let _e5225 = (1f - _e5202);
                    let _e5232 = ((_e5009 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e5233 = floor(_e5232);
                    let _e5234 = (_e5232 - _e5233);
                    let _e5238 = ((_e5234 * _e5234) * (vec3<f32>(3f, 3f, 3f) - (_e5234 * 2f)));
                    let _e5243 = bitcast<vec3<u32>>(vec3<i32>(_e5233));
                    let _e5252 = ((((_e5243.x * 1597334677u) ^ (_e5243.y * 3812015801u)) ^ (_e5243.z * 2798796415u)) * 1597334677u);
                    let _e5257 = f32(((_e5252 ^ (_e5252 >> bitcast<u32>(16i))) & 65535u));
                    let _e5258 = (_e5257 * 0.000015259022f);
                    let _e5261 = bitcast<vec3<u32>>(vec3<i32>((_e5233 + vec3<f32>(1f, 0f, 0f))));
                    let _e5270 = ((((_e5261.x * 1597334677u) ^ (_e5261.y * 3812015801u)) ^ (_e5261.z * 2798796415u)) * 1597334677u);
                    let _e5276 = (f32(((_e5270 ^ (_e5270 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5279 = bitcast<vec3<u32>>(vec3<i32>((_e5233 + vec3<f32>(0f, 1f, 0f))));
                    let _e5288 = ((((_e5279.x * 1597334677u) ^ (_e5279.y * 3812015801u)) ^ (_e5279.z * 2798796415u)) * 1597334677u);
                    let _e5294 = (f32(((_e5288 ^ (_e5288 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5297 = bitcast<vec3<u32>>(vec3<i32>((_e5233 + vec3<f32>(1f, 1f, 0f))));
                    let _e5306 = ((((_e5297.x * 1597334677u) ^ (_e5297.y * 3812015801u)) ^ (_e5297.z * 2798796415u)) * 1597334677u);
                    let _e5312 = (f32(((_e5306 ^ (_e5306 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5315 = bitcast<vec3<u32>>(vec3<i32>((_e5233 + vec3<f32>(0f, 0f, 1f))));
                    let _e5324 = ((((_e5315.x * 1597334677u) ^ (_e5315.y * 3812015801u)) ^ (_e5315.z * 2798796415u)) * 1597334677u);
                    let _e5330 = (f32(((_e5324 ^ (_e5324 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5333 = bitcast<vec3<u32>>(vec3<i32>((_e5233 + vec3<f32>(1f, 0f, 1f))));
                    let _e5342 = ((((_e5333.x * 1597334677u) ^ (_e5333.y * 3812015801u)) ^ (_e5333.z * 2798796415u)) * 1597334677u);
                    let _e5348 = (f32(((_e5342 ^ (_e5342 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5351 = bitcast<vec3<u32>>(vec3<i32>((_e5233 + vec3<f32>(0f, 1f, 1f))));
                    let _e5360 = ((((_e5351.x * 1597334677u) ^ (_e5351.y * 3812015801u)) ^ (_e5351.z * 2798796415u)) * 1597334677u);
                    let _e5366 = (f32(((_e5360 ^ (_e5360 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5369 = bitcast<vec3<u32>>(vec3<i32>((_e5233 + vec3<f32>(1f, 1f, 1f))));
                    let _e5378 = ((((_e5369.x * 1597334677u) ^ (_e5369.y * 3812015801u)) ^ (_e5369.z * 2798796415u)) * 1597334677u);
                    let _e5388 = (_e5258 - _e5276);
                    let _e5390 = ((_e5388 - _e5294) + _e5312);
                    let _e5393 = (((_e5258 - _e5294) - _e5330) + _e5366);
                    let _e5395 = ((_e5388 - _e5330) + _e5348);
                    let _e5403 = ((((((((_e5257 * -0.000015259022f) + _e5276) + _e5294) - _e5312) + _e5330) - _e5348) - _e5366) + (f32(((_e5378 ^ (_e5378 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e5429 = (((_e5234 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e5234)) * vec3<f32>(((((_e5276 - _e5258) + (_e5390 * _e5238.y)) + (_e5395 * _e5238.z)) + ((_e5403 * _e5238.y) * _e5238.z)), ((((_e5294 - _e5258) + (_e5393 * _e5238.z)) + (_e5390 * _e5238.x)) + ((_e5403 * _e5238.z) * _e5238.x)), ((((_e5330 - _e5258) + (_e5395 * _e5238.x)) + (_e5393 * _e5238.y)) + ((_e5403 * _e5238.x) * _e5238.y))));
                    let _e5443 = (((vec4<f32>(_e5202, _e5220.x, _e5220.y, _e5220.z).yzw * (((4f * _e5225) * _e5225) * _e5225)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e5429.x, _e5429.y, _e5429.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e5005 * 2.9f))))) * ((0.25f * _e4995) * _e5007));
                    let _e5446 = dpdx(_e1403);
                    let _e5447 = dpdy(_e1403);
                    let _e5448 = cross(_e5447, _e1395);
                    let _e5450 = dot(_e5446, _e5448);
                    let _e5451 = abs(_e5450);
                    if (_e5451 < 0.00000000000000000001f) {
                        phi_24437_ = _e1395;
                        break;
                    }
                    phi_24437_ = normalize(((_e1395 * _e5451) - (((_e5448 * dot(_e5443, _e5000)) + (cross(_e1395, _e5446) * dot(_e5443, _e5001))) * sign(_e5450))));
                    break;
                }
            }
            let _e5462 = phi_24437_;
            let _e5464 = max(dot(_e5462, _e1405), 0.0001f);
            let _e5468 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e2166, vec3(_e3091));
            let _e5471 = global_23.member[3u];
            let _e5473 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e5471), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e5474 = (_e5471 > 0f);
            phi_14907_ = _e5474;
            if _e5474 {
                let _e5477 = global_23.member_1[0u];
                phi_14907_ = (_e5477 > 0f);
            }
            let _e5480 = phi_14907_;
            let _e5483 = global_23.member_1[3u];
            let _e5485 = (_e5480 && (_e5483 <= 0.5f));
            if _e5480 {
                let _e5488 = global_23.member_1[1u];
                phi_24438_ = _e5488;
            } else {
                phi_24438_ = 0f;
            }
            let _e5490 = phi_24438_;
            let _e5491 = (_e5490 > 0f);
            phi_24439_ = 0f;
            if (_e5485 || _e5491) {
                let _e5493 = fwidth(_e1410);
                let _e5495 = fwidth(_e1403);
                phi_24439_ = clamp((length(_e5493) / max(length(_e5495), 0.0000001f)), 0f, 400f);
            }
            let _e5501 = phi_24439_;
            let _e5502 = max(_e5501, 2f);
            if _e5485 {
                let _e5504 = global_23.member;
                let _e5508 = global_23.member_1[0u];
                phi_24440_ = 0i;
                loop {
                    let _e5513 = phi_24440_;
                    if (_e5513 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5517 = (((_e5504.xyz * (_e5508 * 0.5f)) * _e5501) * select(1.72f, 0.52f, (_e5513 == 0i)));
                        let _e5518 = (_e5517 * 1.3556262f);
                        local_3[_e5513] = cos(_e5518);
                        local_2[_e5513] = sin(_e5518);
                        let _e5523 = (_e5517 * 2.85697f);
                        local_1[_e5513] = cos(_e5523);
                        local[_e5513] = sin(_e5523);
                        phi_24440_ = (_e5513 + 1i);
                    }
                }
            }
            if _e5485 {
                phi_24446_ = normalize(mix(_e5462, _e1410, vec3(_e5473.x)));
            } else {
                phi_24446_ = _e5462;
            }
            let _e5534 = phi_24446_;
            if _e5485 {
                phi_24448_ = normalize(mix(_e5462, _e1410, vec3((_e5473.y * 0.6f))));
            } else {
                phi_24448_ = _e5462;
            }
            let _e5541 = phi_24448_;
            if _e5485 {
                phi_24450_ = normalize(mix(_e5462, _e1410, vec3((_e5473.z * 0.4f))));
            } else {
                phi_24450_ = _e5462;
            }
            let _e5548 = phi_24450_;
            let _e5550 = dot(_e5541, _e1399);
            let _e5552 = vec3<f32>(dot(_e5534, _e1399), _e5550, dot(_e5548, _e1399));
            if _e5485 {
                let _e5553 = clamp(_e5552, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e5557 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e5553 * _e5553)), vec3<f32>(0f, 0f, 0f)));
                phi_24452_ = vec3<f32>(0f, 0f, 0f);
                phi_24451_ = 0i;
                loop {
                    let _e5559 = phi_24452_;
                    let _e5561 = phi_24451_;
                    local_84 = _e5559;
                    if (_e5561 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5566 = local_3[_e5561];
                        let _e5569 = local_2[_e5561];
                        let _e5573 = local_3[_e5561];
                        let _e5575 = local_2[_e5561];
                        let _e5583 = local_1[_e5561];
                        let _e5586 = local[_e5561];
                        let _e5590 = local_1[_e5561];
                        let _e5592 = local[_e5561];
                        phi_24452_ = (_e5559 + ((((max(_e5553, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e5553 * _e5566) - (_e5557 * _e5569)), vec3<f32>(0f, 0f, 0f)) + max(((_e5553 * _e5573) + (_e5557 * _e5575)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e5553 * _e5583) - (_e5557 * _e5586)), vec3<f32>(0f, 0f, 0f)) + max(((_e5553 * _e5590) + (_e5557 * _e5592)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e5561 == 0i))));
                        phi_24451_ = (_e5561 + 1i);
                    }
                }
                let _e5606 = local_84;
                phi_24453_ = mix(max(_e5552, vec3<f32>(0f, 0f, 0f)), _e5606, _e5473);
            } else {
                phi_24453_ = vec3(max(_e5550, 0f));
            }
            let _e5611 = phi_24453_;
            let _e5613 = ((_e5611 * _e2173) * _e2164);
            switch bitcast<i32>(0u) {
                default: {
                    let _e5616 = clamp(dot(_e5462, _e1399), 0f, 1f);
                    if (_e5616 <= 0f) {
                        phi_24460_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e5619 = clamp(dot(_e5462, _e1407), 0f, 1f);
                    let _e5629 = global_23.member_2[0u];
                    let _e5631 = clamp((_e3093 * _e5629), 0.045f, 1f);
                    let _e5632 = (_e5631 * _e5631);
                    let _e5633 = (_e5632 * _e5632);
                    let _e5634 = (_e5619 * _e5619);
                    let _e5637 = ((_e5634 * (_e5633 - 1f)) + 1f);
                    let _e5641 = (_e5464 * _e5464);
                    let _e5642 = (1f - _e5633);
                    let _e5647 = (_e5616 * _e5616);
                    let _e5655 = ((_e5633 / ((3.1415927f * _e5637) * _e5637)) * (0.5f / max(((_e5616 * sqrt(((_e5641 * _e5642) + _e5633))) + (_e5464 * sqrt(((_e5647 * _e5642) + _e5633)))), 0.00001f)));
                    let _e5658 = global_23.member_2[3u];
                    phi_24459_ = _e5655;
                    if (_e5658 > 0.5f) {
                        let _e5662 = global_23.member_2[1u];
                        let _e5664 = clamp((_e3093 * _e5662), 0.045f, 1f);
                        let _e5665 = (_e5664 * _e5664);
                        let _e5666 = (_e5665 * _e5665);
                        let _e5669 = ((_e5634 * (_e5666 - 1f)) + 1f);
                        let _e5673 = (1f - _e5666);
                        let _e5688 = global_23.member_2[2u];
                        phi_24459_ = mix(_e5655, ((_e5666 / ((3.1415927f * _e5669) * _e5669)) * (0.5f / max(((_e5616 * sqrt(((_e5641 * _e5673) + _e5666))) + (_e5464 * sqrt(((_e5647 * _e5673) + _e5666)))), 0.00001f))), _e5688);
                    }
                    let _e5691 = phi_24459_;
                    phi_24460_ = ((_e5468 + ((vec3<f32>(1f, 1f, 1f) - _e5468) * pow((1f - clamp(dot(_e1405, _e1407), 0f, 1f)), 5f))) * ((_e5691 * 3.1415927f) * _e5616));
                    break;
                }
            }
            let _e5696 = phi_24460_;
            let _e5698 = ((_e5696 * _e2173) * _e2164);
            phi_15036_ = _e5491;
            if _e5491 {
                phi_15036_ = (dot(_e1410, _e1399) < 0.1f);
            }
            let _e5702 = phi_15036_;
            phi_15042_ = _e5702;
            if _e5702 {
                phi_15042_ = (_e2172 > 0f);
            }
            let _e5705 = phi_15042_;
            phi_24643_ = _e5613;
            if _e5705 {
                if _e1413 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e5709 = global.member_21[0u];
                            let _e5710 = i32(_e5709);
                            if ((_e1416 < 0.5f) || (_e5710 == 0i)) {
                                let _e5717 = global_23.member_1[1u];
                                let _e5720 = ((1200f / _e5502) / (0.6f + (6f * _e5717)));
                                let _e5722 = (-(_e5720) * _e5720);
                                phi_24540_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5722 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5722 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5722 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5722 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5722 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5722 * 0.13495277f))));
                                break;
                            }
                            let _e5747 = global.member_20;
                            let _e5752 = global.member_20[3u];
                            let _e5753 = (dot(_e5747.xyz, _e1403) + _e5752);
                            phi_24465_ = 0i;
                            loop {
                                let _e5755 = phi_24465_;
                                local_85 = _e5755;
                                local_86 = _e5755;
                                local_87 = _e5755;
                                local_88 = _e5755;
                                local_89 = _e5755;
                                local_95 = _e5755;
                                local_96 = _e5755;
                                let _e5757 = (_e5755 < (_e5710 - 1i));
                                phi_16727_ = _e5757;
                                if _e5757 {
                                    let _e5760 = global.member_16[_e5755];
                                    phi_16727_ = (_e5753 > _e5760);
                                }
                                let _e5763 = phi_16727_;
                                if _e5763 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_24465_ = (_e5755 + 1i);
                                }
                            }
                            let _e5767 = local_85;
                            let _e5769 = global.member_16[_e5767];
                            if (_e5753 > _e5769) {
                                let _e5774 = global_23.member_1[1u];
                                let _e5777 = ((1200f / _e5502) / (0.6f + (6f * _e5774)));
                                let _e5779 = (-(_e5777) * _e5777);
                                phi_24540_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5779 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5779 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5779 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5779 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5779 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5779 * 0.13495277f))));
                                break;
                            }
                            let _e5805 = local_86;
                            let _e5807 = global.member_18[_e5805];
                            let _e5811 = (_e1403 - (_e1410 * max((_e5807 * 2f), 0.004f)));
                            let _e5813 = (_e5811 + (_e1399 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e5817 = local_87;
                                    let _e5819 = global.member_14[_e5817];
                                    let _e5824 = (_e5819 * vec4<f32>(_e5813.x, _e5813.y, _e5813.z, 1f));
                                    let _e5826 = (_e5824.x < 0f);
                                    phi_16916_ = _e5826;
                                    local_94 = _e5819;
                                    local_97 = _e5819;
                                    local_98 = _e5819;
                                    local_99 = _e5819;
                                    if !(_e5826) {
                                        phi_16916_ = (_e5824.x > 1f);
                                    }
                                    let _e5830 = phi_16916_;
                                    phi_16923_ = _e5830;
                                    if !(_e5830) {
                                        phi_16923_ = (_e5824.y < 0f);
                                    }
                                    let _e5835 = phi_16923_;
                                    phi_16930_ = _e5835;
                                    if !(_e5835) {
                                        phi_16930_ = (_e5824.y > 1f);
                                    }
                                    let _e5840 = phi_16930_;
                                    if _e5840 {
                                        phi_24484_ = 1f;
                                        break;
                                    }
                                    let _e5842 = local_88;
                                    let _e5846 = local_89;
                                    let _e5852 = global.member_23;
                                    let _e5853 = _e5852.xy;
                                    let _e5854 = (vec2<f32>(f32((_e5842 & 1i)), f32((_e5846 >> bitcast<u32>(1i)))) * _e5853);
                                    let _e5856 = min(_e5824.z, 1f);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e5860 = global.member_25[2u];
                                            local_90 = _e5860;
                                            if (_e5860 <= 0f) {
                                                let _e5864 = global.member_22[2u];
                                                phi_24467_ = _e5864;
                                                break;
                                            }
                                            let _e5867 = global.member_14[0i];
                                            let _e5887 = global.member_25[3u];
                                            phi_24467_ = max((_e5887 * (length(vec3<f32>(_e5819[0].x, _e5819[1].x, _e5819[2].x)) / length(vec3<f32>(_e5867[0].x, _e5867[1].x, _e5867[2].x)))), min(_e5887, 1f));
                                            break;
                                        }
                                    }
                                    let _e5892 = phi_24467_;
                                    let _e5895 = (_e5854 + (_e5824.xy * _e5853));
                                    let _e5897 = global.member_22;
                                    let _e5898 = _e5897.xy;
                                    let _e5899 = (_e5898 * 0.5f);
                                    let _e5900 = (_e5854 + _e5899);
                                    let _e5902 = ((_e5854 + _e5853) - _e5899);
                                    let _e5907 = vec4<f32>(_e5900.x, _e5900.y, _e5902.x, _e5902.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e5910 = local_90;
                                            let _e5911 = i32(_e5910);
                                            if (_e5911 > 0i) {
                                                let _e5914 = global_3;
                                                let _e5918 = global.member_10[3u];
                                                let _e5926 = (fract((52.982918f * fract(dot((_e5914.xy + vec2((5.588238f * _e5918))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_24483_ = vec2<f32>(cos(_e5926), sin(_e5926));
                                                phi_24481_ = 0f;
                                                phi_24480_ = 0f;
                                                phi_24479_ = 0i;
                                                loop {
                                                    let _e5933 = phi_24483_;
                                                    let _e5935 = phi_24481_;
                                                    let _e5937 = phi_24480_;
                                                    let _e5939 = phi_24479_;
                                                    local_91 = _e5937;
                                                    local_92 = _e5935;
                                                    if (_e5939 < _e5911) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e5943 = ((f32(_e5939) + 0.5f) * (1f / f32(_e5911)));
                                                        let _e5947 = (1f - (0.5f * _e5943));
                                                        let _e5952 = clamp((_e5895 + ((_e5933 * sqrt(_e5943)) * (_e5898 * _e5892))), _e5907.xy, _e5907.zw);
                                                        let _e5957 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5952.x, _e5952.y, _e5856).xy, _e5856);
                                                        phi_24483_ = vec2<f32>(((_e5933.x * -0.7373688f) - (_e5933.y * 0.6754903f)), ((_e5933.x * 0.6754903f) + (_e5933.y * -0.7373688f)));
                                                        phi_24481_ = (_e5935 + _e5947);
                                                        phi_24480_ = (_e5937 + (_e5947 * _e5957));
                                                        phi_24479_ = (_e5939 + 1i);
                                                    }
                                                }
                                                let _e5972 = local_91;
                                                let _e5974 = local_92;
                                                phi_24482_ = (_e5972 / _e5974);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e5979 = global.member_22[2u];
                                                    let _e5980 = i32(_e5979);
                                                    if (_e5980 <= 0i) {
                                                        let _e5984 = clamp(_e5895, _e5907.xy, _e5907.zw);
                                                        let _e5989 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5984.x, _e5984.y, _e5856).xy, _e5856);
                                                        phi_24478_ = _e5989;
                                                        break;
                                                    }
                                                    let _e5991 = ((_e5895 / _e5898) + vec2<f32>(0.5f, 0.5f));
                                                    let _e5992 = floor(_e5991);
                                                    let _e5993 = (_e5991 - _e5992);
                                                    let _e5995 = (_e5980 == 1i);
                                                    if _e5995 {
                                                        let _e5996 = (_e5993 * 2f);
                                                        local_29[0i] = (vec2<f32>(3f, 3f) - _e5996);
                                                        local_29[1i] = (vec2<f32>(1f, 1f) + _e5996);
                                                        let _e6002 = local_29[0i];
                                                        local_30[0i] = (((vec2<f32>(2f, 2f) - _e5993) / _e6002) - vec2<f32>(1f, 1f));
                                                        let _e6006 = local_29[1i];
                                                        local_30[1i] = ((_e5993 / _e6006) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e6010 = (_e5993 * 3f);
                                                        local_29[0i] = (vec2<f32>(4f, 4f) - _e6010);
                                                        local_29[1i] = vec2<f32>(7f, 7f);
                                                        local_29[2i] = (vec2<f32>(1f, 1f) + _e6010);
                                                        let _e6018 = local_29[0i];
                                                        local_30[0i] = (((vec2<f32>(3f, 3f) - (_e5993 * 2f)) / _e6018) - vec2<f32>(2f, 2f));
                                                        let _e6023 = local_29[1i];
                                                        local_30[1i] = ((vec2<f32>(3f, 3f) + _e5993) / _e6023);
                                                        let _e6026 = local_29[2i];
                                                        local_30[2i] = ((_e5993 / _e6026) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e6031 = select(3i, 2i, _e5995);
                                                    phi_24471_ = 0f;
                                                    phi_24468_ = 0i;
                                                    loop {
                                                        let _e6033 = phi_24471_;
                                                        let _e6035 = phi_24468_;
                                                        local_93 = _e6033;
                                                        if (_e6035 < _e6031) {
                                                            phi_24477_ = _e6033;
                                                            phi_24474_ = 0i;
                                                            loop {
                                                                let _e6038 = phi_24477_;
                                                                let _e6040 = phi_24474_;
                                                                local_137 = _e6038;
                                                                if (_e6040 < _e6031) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e6044 = local_30[_e6040][0u];
                                                                    let _e6047 = local_30[_e6035][1u];
                                                                    let _e6053 = clamp((_e5898 * ((_e5992 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6044, _e6047))), _e5907.xy, _e5907.zw);
                                                                    let _e6056 = local_29[_e6040][0u];
                                                                    let _e6059 = local_29[_e6035][1u];
                                                                    let _e6065 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6053.x, _e6053.y, _e5856).xy, _e5856);
                                                                    phi_24477_ = (_e6038 + ((_e6056 * _e6059) * _e6065));
                                                                    phi_24474_ = (_e6040 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9148 = local_137;
                                                            phi_24471_ = _e9148;
                                                            phi_24468_ = (_e6035 + 1i);
                                                        }
                                                    }
                                                    let _e6071 = local_93;
                                                    phi_24478_ = (_e6071 * select(0.0069444445f, 0.0625f, _e5995));
                                                    break;
                                                }
                                            }
                                            let _e6074 = phi_24478_;
                                            phi_24482_ = _e6074;
                                            break;
                                        }
                                    }
                                    let _e6076 = phi_24482_;
                                    phi_24484_ = _e6076;
                                    break;
                                }
                            }
                            let _e6078 = phi_24484_;
                            if (_e6078 <= 0f) {
                                phi_24540_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_24487_ = vec3<f32>(1f, 1f, 1f);
                            phi_24486_ = vec3<f32>(0f, 0f, 0f);
                            phi_24485_ = 0i;
                            loop {
                                let _e6081 = phi_24487_;
                                let _e6083 = phi_24486_;
                                let _e6085 = phi_24485_;
                                local_141 = _e6083;
                                if (_e6085 < 4i) {
                                    local_31 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e6088 = local_31[_e6085];
                                    let _e6092 = global_23.member_1[1u];
                                    let _e6095 = ((_e6088 * 1000f) / (0.6f + (6f * _e6092)));
                                    let _e6097 = (-(_e6095) * _e6095);
                                    let _e6120 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6097 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6097 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6097 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6097 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6097 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6097 * 0.13495277f))));
                                    local_32 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e6123 = local_32[_e6085];
                                    let _e6125 = (_e5811 + (_e1399 * _e6123));
                                    local_138 = _e6120;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6132 = local_94;
                                            let _e6133 = (_e6132 * vec4<f32>(_e6125.x, _e6125.y, _e6125.z, 1f));
                                            let _e6135 = (_e6133.x < 0f);
                                            phi_17445_ = _e6135;
                                            if !(_e6135) {
                                                phi_17445_ = (_e6133.x > 1f);
                                            }
                                            let _e6139 = phi_17445_;
                                            phi_17452_ = _e6139;
                                            if !(_e6139) {
                                                phi_17452_ = (_e6133.y < 0f);
                                            }
                                            let _e6144 = phi_17452_;
                                            phi_17459_ = _e6144;
                                            if !(_e6144) {
                                                phi_17459_ = (_e6133.y > 1f);
                                            }
                                            let _e6149 = phi_17459_;
                                            if _e6149 {
                                                phi_24517_ = 1f;
                                                break;
                                            }
                                            let _e6151 = local_95;
                                            let _e6155 = local_96;
                                            let _e6161 = global.member_23;
                                            let _e6162 = _e6161.xy;
                                            let _e6163 = (vec2<f32>(f32((_e6151 & 1i)), f32((_e6155 >> bitcast<u32>(1i)))) * _e6162);
                                            let _e6165 = min(_e6133.z, 1f);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6169 = global.member_25[2u];
                                                    local_100 = _e6169;
                                                    if (_e6169 <= 0f) {
                                                        let _e6173 = global.member_22[2u];
                                                        phi_24500_ = _e6173;
                                                        break;
                                                    }
                                                    let _e6176 = global.member_14[0i];
                                                    let _e6178 = local_97;
                                                    let _e6182 = local_98;
                                                    let _e6186 = local_99;
                                                    let _e6202 = global.member_25[3u];
                                                    phi_24500_ = max((_e6202 * (length(vec3<f32>(_e6178[0].x, _e6182[1].x, _e6186[2].x)) / length(vec3<f32>(_e6176[0].x, _e6176[1].x, _e6176[2].x)))), min(_e6202, 1f));
                                                    break;
                                                }
                                            }
                                            let _e6207 = phi_24500_;
                                            let _e6210 = (_e6163 + (_e6133.xy * _e6162));
                                            let _e6212 = global.member_22;
                                            let _e6213 = _e6212.xy;
                                            let _e6214 = (_e6213 * 0.5f);
                                            let _e6215 = (_e6163 + _e6214);
                                            let _e6217 = ((_e6163 + _e6162) - _e6214);
                                            let _e6222 = vec4<f32>(_e6215.x, _e6215.y, _e6217.x, _e6217.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6225 = local_100;
                                                    let _e6226 = i32(_e6225);
                                                    if (_e6226 > 0i) {
                                                        let _e6229 = global_3;
                                                        let _e6233 = global.member_10[3u];
                                                        let _e6241 = (fract((52.982918f * fract(dot((_e6229.xy + vec2((5.588238f * _e6233))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                        phi_24516_ = vec2<f32>(cos(_e6241), sin(_e6241));
                                                        phi_24514_ = 0f;
                                                        phi_24513_ = 0f;
                                                        phi_24512_ = 0i;
                                                        loop {
                                                            let _e6248 = phi_24516_;
                                                            let _e6250 = phi_24514_;
                                                            let _e6252 = phi_24513_;
                                                            let _e6254 = phi_24512_;
                                                            local_101 = _e6252;
                                                            local_102 = _e6250;
                                                            if (_e6254 < _e6226) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e6258 = ((f32(_e6254) + 0.5f) * (1f / f32(_e6226)));
                                                                let _e6262 = (1f - (0.5f * _e6258));
                                                                let _e6267 = clamp((_e6210 + ((_e6248 * sqrt(_e6258)) * (_e6213 * _e6207))), _e6222.xy, _e6222.zw);
                                                                let _e6272 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6267.x, _e6267.y, _e6165).xy, _e6165);
                                                                phi_24516_ = vec2<f32>(((_e6248.x * -0.7373688f) - (_e6248.y * 0.6754903f)), ((_e6248.x * 0.6754903f) + (_e6248.y * -0.7373688f)));
                                                                phi_24514_ = (_e6250 + _e6262);
                                                                phi_24513_ = (_e6252 + (_e6262 * _e6272));
                                                                phi_24512_ = (_e6254 + 1i);
                                                            }
                                                        }
                                                        let _e6287 = local_101;
                                                        let _e6289 = local_102;
                                                        phi_24515_ = (_e6287 / _e6289);
                                                        break;
                                                    }
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e6294 = global.member_22[2u];
                                                            let _e6295 = i32(_e6294);
                                                            if (_e6295 <= 0i) {
                                                                let _e6299 = clamp(_e6210, _e6222.xy, _e6222.zw);
                                                                let _e6304 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6299.x, _e6299.y, _e6165).xy, _e6165);
                                                                phi_24511_ = _e6304;
                                                                break;
                                                            }
                                                            let _e6306 = ((_e6210 / _e6213) + vec2<f32>(0.5f, 0.5f));
                                                            let _e6307 = floor(_e6306);
                                                            let _e6308 = (_e6306 - _e6307);
                                                            let _e6310 = (_e6295 == 1i);
                                                            if _e6310 {
                                                                let _e6311 = (_e6308 * 2f);
                                                                local_27[0i] = (vec2<f32>(3f, 3f) - _e6311);
                                                                local_27[1i] = (vec2<f32>(1f, 1f) + _e6311);
                                                                let _e6317 = local_27[0i];
                                                                local_28[0i] = (((vec2<f32>(2f, 2f) - _e6308) / _e6317) - vec2<f32>(1f, 1f));
                                                                let _e6321 = local_27[1i];
                                                                local_28[1i] = ((_e6308 / _e6321) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e6325 = (_e6308 * 3f);
                                                                local_27[0i] = (vec2<f32>(4f, 4f) - _e6325);
                                                                local_27[1i] = vec2<f32>(7f, 7f);
                                                                local_27[2i] = (vec2<f32>(1f, 1f) + _e6325);
                                                                let _e6333 = local_27[0i];
                                                                local_28[0i] = (((vec2<f32>(3f, 3f) - (_e6308 * 2f)) / _e6333) - vec2<f32>(2f, 2f));
                                                                let _e6338 = local_27[1i];
                                                                local_28[1i] = ((vec2<f32>(3f, 3f) + _e6308) / _e6338);
                                                                let _e6341 = local_27[2i];
                                                                local_28[2i] = ((_e6308 / _e6341) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e6346 = select(3i, 2i, _e6310);
                                                            phi_24504_ = 0f;
                                                            phi_24501_ = 0i;
                                                            loop {
                                                                let _e6348 = phi_24504_;
                                                                let _e6350 = phi_24501_;
                                                                local_103 = _e6348;
                                                                if (_e6350 < _e6346) {
                                                                    phi_24510_ = _e6348;
                                                                    phi_24507_ = 0i;
                                                                    loop {
                                                                        let _e6353 = phi_24510_;
                                                                        let _e6355 = phi_24507_;
                                                                        local_140 = _e6353;
                                                                        if (_e6355 < _e6346) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e6359 = local_28[_e6355][0u];
                                                                            let _e6362 = local_28[_e6350][1u];
                                                                            let _e6368 = clamp((_e6213 * ((_e6307 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6359, _e6362))), _e6222.xy, _e6222.zw);
                                                                            let _e6371 = local_27[_e6355][0u];
                                                                            let _e6374 = local_27[_e6350][1u];
                                                                            let _e6380 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6368.x, _e6368.y, _e6165).xy, _e6165);
                                                                            phi_24510_ = (_e6353 + ((_e6371 * _e6374) * _e6380));
                                                                            phi_24507_ = (_e6355 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e9182 = local_140;
                                                                    phi_24504_ = _e9182;
                                                                    phi_24501_ = (_e6350 + 1i);
                                                                }
                                                            }
                                                            let _e6386 = local_103;
                                                            phi_24511_ = (_e6386 * select(0.0069444445f, 0.0625f, _e6310));
                                                            break;
                                                        }
                                                    }
                                                    let _e6389 = phi_24511_;
                                                    phi_24515_ = _e6389;
                                                    break;
                                                }
                                            }
                                            let _e6391 = phi_24515_;
                                            phi_24517_ = _e6391;
                                            break;
                                        }
                                    }
                                    let _e6393 = phi_24517_;
                                    local_139 = (_e6083 + ((_e6081 - _e6120) * _e6393));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e9158 = local_138;
                                    phi_24487_ = _e9158;
                                    let _e9161 = local_139;
                                    phi_24486_ = _e9161;
                                    phi_24485_ = (_e6085 + 1i);
                                }
                            }
                            let _e9192 = local_141;
                            phi_24540_ = _e9192;
                            break;
                        }
                    }
                    let _e6398 = phi_24540_;
                    phi_24541_ = _e6398;
                } else {
                    let _e6402 = global_23.member_1[1u];
                    let _e6405 = ((1200f / _e5502) / (0.6f + (6f * _e6402)));
                    let _e6407 = (-(_e6405) * _e6405);
                    phi_24541_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6407 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6407 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6407 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6407 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6407 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6407 * 0.13495277f))));
                }
                let _e6432 = phi_24541_;
                let _e6433 = dot(_e1410, _e1399);
                phi_24643_ = (_e5613 + ((_e6432 * _e2173) * (((smoothstep(0.1f, -0.3f, _e6433) * clamp((0.3f - _e6433), 0f, 1f)) * _e5490) * 2f)));
            }
            let _e6444 = phi_24643_;
            let _e6447 = global.member_13[3u];
            phi_24654_ = _e5698;
            phi_24642_ = _e6444;
            if (_e6447 > 0.5f) {
                let _e6450 = global.member_11;
                let _e6455 = global.member_11[3u];
                let _e6457 = global_3;
                let _e6458 = _e6457.xy;
                let _e6460 = global.member_12;
                let _e6465 = global.member_13;
                let _e6468 = clamp(floor((_e6458 * _e6460.xy)), vec2<f32>(0f, 0f), (_e6465.xy - vec2<f32>(1f, 1f)));
                let _e6473 = global.member_12[2u];
                let _e6477 = global.member_12[3u];
                let _e6482 = global.member_13[2u];
                let _e6487 = global.member_13[1u];
                let _e6493 = global.member_13[0u];
                let _e6497 = u32(((((clamp(floor(((log2(max((dot(_e6450.xyz, _e1403) + _e6455), 0.000001f)) * _e6473) + _e6477)), 0f, (_e6482 - 1f)) * _e6487) + _e6468.y) * _e6493) + _e6468.x));
                let _e6504 = global_21.member[(_e6497 >> bitcast<u32>(2i))][(_e6497 & 3u)];
                let _e6505 = (_e6504 & 65535u);
                phi_24685_ = _e5698;
                phi_24644_ = _e6444;
                phi_24573_ = _e6505;
                loop {
                    let _e6509 = phi_24685_;
                    let _e6511 = phi_24644_;
                    let _e6513 = phi_24573_;
                    local_153 = _e6509;
                    local_154 = _e6511;
                    if (_e6513 < (_e6505 + (_e6504 >> bitcast<u32>(16i)))) {
                        let _e6516 = (_e6513 / 3u);
                        let _e6523 = global_22.member[(_e6516 >> bitcast<u32>(2i))][(_e6516 & 3u)];
                        let _e6529 = ((_e6523 >> bitcast<u32>(((_e6513 - (_e6516 * 3u)) * 10u))) & 1023u);
                        let _e6532 = global_17.member[_e6529];
                        let _e6534 = (_e6532.xyz - _e1403);
                        let _e6535 = dot(_e6534, _e6534);
                        let _e6537 = (_e6535 * _e6532.w);
                        let _e6540 = clamp((1f - (_e6537 * _e6537)), 0f, 1f);
                        let _e6543 = (_e6534 * inverseSqrt(max(_e6535, 0.00000001f)));
                        let _e6546 = global_19.member[_e6529];
                        let _e6549 = global_20.member[_e6529];
                        let _e6557 = clamp(((dot(-(_e6543), _e6549.xyz) * _e6546.w) + _e6549.w), 0f, 1f);
                        let _e6564 = (_e6546.xyz * ((((_e6540 * _e6540) * _e6557) * _e6557) / max(_e6535, 0.0001f)));
                        if _e1413 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e6568 = global.member_21[2u];
                                    let _e6569 = u32(_e6568);
                                    if (_e6529 < _e6569) {
                                        let _e6573 = global.member_26[_e6529];
                                        let _e6576 = global.member_15[_e6529];
                                        let _e6585 = (_e6573.z * max((_e6576 * vec4<f32>(_e1403.x, _e1403.y, _e1403.z, 1f)).w, 0f));
                                        let _e6588 = global.member_25[0u];
                                        let _e6594 = global.member_25[1u];
                                        let _e6597 = ((_e1403 + (_e1410 * (_e6585 * _e6588))) + (_e6543 * (_e6585 * _e6594)));
                                        let _e6602 = (_e6576 * vec4<f32>(_e6597.x, _e6597.y, _e6597.z, 1f));
                                        if (_e6602.w <= 0f) {
                                            phi_24722_ = 1f;
                                            break;
                                        }
                                        let _e6607 = (_e6602.xyz / vec3(_e6602.w));
                                        let _e6609 = (_e6607.x < 0f);
                                        phi_18204_ = _e6609;
                                        if !(_e6609) {
                                            phi_18204_ = (_e6607.x > 1f);
                                        }
                                        let _e6613 = phi_18204_;
                                        phi_18211_ = _e6613;
                                        if !(_e6613) {
                                            phi_18211_ = (_e6607.y < 0f);
                                        }
                                        let _e6618 = phi_18211_;
                                        phi_18218_ = _e6618;
                                        if !(_e6618) {
                                            phi_18218_ = (_e6607.y > 1f);
                                        }
                                        let _e6623 = phi_18218_;
                                        phi_18225_ = _e6623;
                                        if !(_e6623) {
                                            phi_18225_ = (_e6607.z > 1f);
                                        }
                                        let _e6628 = phi_18225_;
                                        if _e6628 {
                                            phi_24722_ = 1f;
                                            break;
                                        }
                                        let _e6631 = _e6573.xy;
                                        let _e6633 = global.member_23;
                                        let _e6634 = _e6633.zw;
                                        let _e6637 = global.member_25[3u];
                                        let _e6639 = (_e6631 + (_e6607.xy * _e6634));
                                        let _e6641 = global.member_22;
                                        let _e6642 = _e6641.xy;
                                        let _e6643 = (_e6642 * 0.5f);
                                        let _e6644 = (_e6631 + _e6643);
                                        let _e6646 = ((_e6631 + _e6634) - _e6643);
                                        let _e6651 = vec4<f32>(_e6644.x, _e6644.y, _e6646.x, _e6646.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e6655 = global.member_25[2u];
                                                let _e6656 = i32(_e6655);
                                                if (_e6656 > 0i) {
                                                    let _e6661 = global.member_10[3u];
                                                    let _e6669 = (fract((52.982918f * fract(dot((_e6458 + vec2((5.588238f * _e6661))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                    phi_24721_ = vec2<f32>(cos(_e6669), sin(_e6669));
                                                    phi_24719_ = 0f;
                                                    phi_24718_ = 0f;
                                                    phi_24717_ = 0i;
                                                    loop {
                                                        let _e6676 = phi_24721_;
                                                        let _e6678 = phi_24719_;
                                                        let _e6680 = phi_24718_;
                                                        let _e6682 = phi_24717_;
                                                        local_104 = _e6680;
                                                        local_105 = _e6678;
                                                        if (_e6682 < _e6656) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e6686 = ((f32(_e6682) + 0.5f) * (1f / f32(_e6656)));
                                                            let _e6690 = (1f - (0.5f * _e6686));
                                                            let _e6695 = clamp((_e6639 + ((_e6676 * sqrt(_e6686)) * (_e6642 * _e6637))), _e6651.xy, _e6651.zw);
                                                            let _e6700 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6695.x, _e6695.y, _e6607.z).xy, _e6607.z);
                                                            phi_24721_ = vec2<f32>(((_e6676.x * -0.7373688f) - (_e6676.y * 0.6754903f)), ((_e6676.x * 0.6754903f) + (_e6676.y * -0.7373688f)));
                                                            phi_24719_ = (_e6678 + _e6690);
                                                            phi_24718_ = (_e6680 + (_e6690 * _e6700));
                                                            phi_24717_ = (_e6682 + 1i);
                                                        }
                                                    }
                                                    let _e6715 = local_104;
                                                    let _e6717 = local_105;
                                                    phi_24720_ = (_e6715 / _e6717);
                                                    break;
                                                }
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e6722 = global.member_22[2u];
                                                        let _e6723 = i32(_e6722);
                                                        if (_e6723 <= 0i) {
                                                            let _e6727 = clamp(_e6639, _e6651.xy, _e6651.zw);
                                                            let _e6732 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6727.x, _e6727.y, _e6607.z).xy, _e6607.z);
                                                            phi_24716_ = _e6732;
                                                            break;
                                                        }
                                                        let _e6734 = ((_e6639 / _e6642) + vec2<f32>(0.5f, 0.5f));
                                                        let _e6735 = floor(_e6734);
                                                        let _e6736 = (_e6734 - _e6735);
                                                        let _e6738 = (_e6723 == 1i);
                                                        if _e6738 {
                                                            let _e6739 = (_e6736 * 2f);
                                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e6739);
                                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e6739);
                                                            let _e6745 = local_23[0i];
                                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e6736) / _e6745) - vec2<f32>(1f, 1f));
                                                            let _e6749 = local_23[1i];
                                                            local_24[1i] = ((_e6736 / _e6749) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e6753 = (_e6736 * 3f);
                                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e6753);
                                                            local_23[1i] = vec2<f32>(7f, 7f);
                                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e6753);
                                                            let _e6761 = local_23[0i];
                                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e6736 * 2f)) / _e6761) - vec2<f32>(2f, 2f));
                                                            let _e6766 = local_23[1i];
                                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e6736) / _e6766);
                                                            let _e6769 = local_23[2i];
                                                            local_24[2i] = ((_e6736 / _e6769) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e6774 = select(3i, 2i, _e6738);
                                                        phi_24709_ = 0f;
                                                        phi_24706_ = 0i;
                                                        loop {
                                                            let _e6776 = phi_24709_;
                                                            let _e6778 = phi_24706_;
                                                            local_106 = _e6776;
                                                            if (_e6778 < _e6774) {
                                                                phi_24715_ = _e6776;
                                                                phi_24712_ = 0i;
                                                                loop {
                                                                    let _e6781 = phi_24715_;
                                                                    let _e6783 = phi_24712_;
                                                                    local_144 = _e6781;
                                                                    if (_e6783 < _e6774) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e6787 = local_24[_e6783][0u];
                                                                        let _e6790 = local_24[_e6778][1u];
                                                                        let _e6796 = clamp((_e6642 * ((_e6735 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6787, _e6790))), _e6651.xy, _e6651.zw);
                                                                        let _e6799 = local_23[_e6783][0u];
                                                                        let _e6802 = local_23[_e6778][1u];
                                                                        let _e6808 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6796.x, _e6796.y, _e6607.z).xy, _e6607.z);
                                                                        phi_24715_ = (_e6781 + ((_e6799 * _e6802) * _e6808));
                                                                        phi_24712_ = (_e6783 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e9214 = local_144;
                                                                phi_24709_ = _e9214;
                                                                phi_24706_ = (_e6778 + 1i);
                                                            }
                                                        }
                                                        let _e6814 = local_106;
                                                        phi_24716_ = (_e6814 * select(0.0069444445f, 0.0625f, _e6738));
                                                        break;
                                                    }
                                                }
                                                let _e6817 = phi_24716_;
                                                phi_24720_ = _e6817;
                                                break;
                                            }
                                        }
                                        let _e6819 = phi_24720_;
                                        phi_24722_ = _e6819;
                                        break;
                                    }
                                    let _e6820 = (_e6529 - _e6569);
                                    let _e6823 = global.member_21[3u];
                                    if (_e6820 >= u32(_e6823)) {
                                        phi_24722_ = 1f;
                                        break;
                                    }
                                    let _e6828 = global.member_27[_e6820];
                                    let _e6831 = global.member_28[_e6820];
                                    let _e6833 = _e6828.xyz;
                                    let _e6836 = (_e6828.w * length((_e1403 - _e6833)));
                                    let _e6839 = global.member_25[0u];
                                    let _e6845 = global.member_25[1u];
                                    let _e6849 = (((_e1403 + (_e1410 * (_e6836 * _e6839))) + (_e6543 * (_e6836 * _e6845))) - _e6833);
                                    let _e6850 = abs(_e6849);
                                    let _e6853 = (_e6850.x >= _e6850.y);
                                    phi_18297_ = _e6853;
                                    if _e6853 {
                                        phi_18297_ = (_e6850.x >= _e6850.z);
                                    }
                                    let _e6857 = phi_18297_;
                                    if _e6857 {
                                        phi_24688_ = select(1i, 0i, (_e6849.x > 0f));
                                        phi_24686_ = _e6850.x;
                                    } else {
                                        let _e6862 = (_e6850.y >= _e6850.z);
                                        if _e6862 {
                                            phi_24689_ = select(3i, 2i, (_e6849.y > 0f));
                                        } else {
                                            phi_24689_ = select(5i, 4i, (_e6849.z > 0f));
                                        }
                                        let _e6870 = phi_24689_;
                                        phi_24688_ = _e6870;
                                        phi_24686_ = select(_e6850.z, _e6850.y, _e6862);
                                    }
                                    let _e6873 = phi_24688_;
                                    let _e6875 = phi_24686_;
                                    if (_e6875 <= 0f) {
                                        phi_24722_ = 1f;
                                        break;
                                    }
                                    local_25 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e6878 = local_25[_e6873];
                                    local_26 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e6881 = local_26[_e6873];
                                    let _e6886 = global.member_24[2u];
                                    let _e6889 = (vec2<f32>(dot(_e6849, _e6878), dot(_e6849, _e6881)) / vec2((_e6875 * _e6886)));
                                    let _e6893 = (_e6831.z + (_e6831.w / _e6875));
                                    if (_e6893 > 1f) {
                                        phi_24722_ = 1f;
                                        break;
                                    }
                                    let _e6908 = global.member_24;
                                    let _e6909 = _e6908.xy;
                                    let _e6911 = (_e6831.xy + (vec2<f32>(f32((_e6873 - (i32(floor((f32(_e6873) / f32(3i)))) * 3i))), f32((_e6873 / 3i))) * _e6909));
                                    let _e6921 = global.member_25[3u];
                                    let _e6923 = (_e6911 + (vec2<f32>((0.5f + (0.5f * _e6889.x)), (0.5f - (0.5f * _e6889.y))) * _e6909));
                                    let _e6925 = global.member_22;
                                    let _e6926 = _e6925.xy;
                                    let _e6927 = (_e6926 * 0.5f);
                                    let _e6928 = (_e6911 + _e6927);
                                    let _e6930 = ((_e6911 + _e6909) - _e6927);
                                    let _e6935 = vec4<f32>(_e6928.x, _e6928.y, _e6930.x, _e6930.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6939 = global.member_25[2u];
                                            let _e6940 = i32(_e6939);
                                            if (_e6940 > 0i) {
                                                let _e6945 = global.member_10[3u];
                                                let _e6953 = (fract((52.982918f * fract(dot((_e6458 + vec2((5.588238f * _e6945))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_24705_ = vec2<f32>(cos(_e6953), sin(_e6953));
                                                phi_24703_ = 0f;
                                                phi_24702_ = 0f;
                                                phi_24701_ = 0i;
                                                loop {
                                                    let _e6960 = phi_24705_;
                                                    let _e6962 = phi_24703_;
                                                    let _e6964 = phi_24702_;
                                                    let _e6966 = phi_24701_;
                                                    local_107 = _e6964;
                                                    local_108 = _e6962;
                                                    if (_e6966 < _e6940) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6970 = ((f32(_e6966) + 0.5f) * (1f / f32(_e6940)));
                                                        let _e6974 = (1f - (0.5f * _e6970));
                                                        let _e6979 = clamp((_e6923 + ((_e6960 * sqrt(_e6970)) * (_e6926 * _e6921))), _e6935.xy, _e6935.zw);
                                                        let _e6984 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6979.x, _e6979.y, _e6893).xy, _e6893);
                                                        phi_24705_ = vec2<f32>(((_e6960.x * -0.7373688f) - (_e6960.y * 0.6754903f)), ((_e6960.x * 0.6754903f) + (_e6960.y * -0.7373688f)));
                                                        phi_24703_ = (_e6962 + _e6974);
                                                        phi_24702_ = (_e6964 + (_e6974 * _e6984));
                                                        phi_24701_ = (_e6966 + 1i);
                                                    }
                                                }
                                                let _e6999 = local_107;
                                                let _e7001 = local_108;
                                                phi_24704_ = (_e6999 / _e7001);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7006 = global.member_22[2u];
                                                    let _e7007 = i32(_e7006);
                                                    if (_e7007 <= 0i) {
                                                        let _e7011 = clamp(_e6923, _e6935.xy, _e6935.zw);
                                                        let _e7016 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7011.x, _e7011.y, _e6893).xy, _e6893);
                                                        phi_24700_ = _e7016;
                                                        break;
                                                    }
                                                    let _e7018 = ((_e6923 / _e6926) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7019 = floor(_e7018);
                                                    let _e7020 = (_e7018 - _e7019);
                                                    let _e7022 = (_e7007 == 1i);
                                                    if _e7022 {
                                                        let _e7023 = (_e7020 * 2f);
                                                        local_21[0i] = (vec2<f32>(3f, 3f) - _e7023);
                                                        local_21[1i] = (vec2<f32>(1f, 1f) + _e7023);
                                                        let _e7029 = local_21[0i];
                                                        local_22[0i] = (((vec2<f32>(2f, 2f) - _e7020) / _e7029) - vec2<f32>(1f, 1f));
                                                        let _e7033 = local_21[1i];
                                                        local_22[1i] = ((_e7020 / _e7033) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7037 = (_e7020 * 3f);
                                                        local_21[0i] = (vec2<f32>(4f, 4f) - _e7037);
                                                        local_21[1i] = vec2<f32>(7f, 7f);
                                                        local_21[2i] = (vec2<f32>(1f, 1f) + _e7037);
                                                        let _e7045 = local_21[0i];
                                                        local_22[0i] = (((vec2<f32>(3f, 3f) - (_e7020 * 2f)) / _e7045) - vec2<f32>(2f, 2f));
                                                        let _e7050 = local_21[1i];
                                                        local_22[1i] = ((vec2<f32>(3f, 3f) + _e7020) / _e7050);
                                                        let _e7053 = local_21[2i];
                                                        local_22[2i] = ((_e7020 / _e7053) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7058 = select(3i, 2i, _e7022);
                                                    phi_24693_ = 0f;
                                                    phi_24690_ = 0i;
                                                    loop {
                                                        let _e7060 = phi_24693_;
                                                        let _e7062 = phi_24690_;
                                                        local_109 = _e7060;
                                                        if (_e7062 < _e7058) {
                                                            phi_24699_ = _e7060;
                                                            phi_24696_ = 0i;
                                                            loop {
                                                                let _e7065 = phi_24699_;
                                                                let _e7067 = phi_24696_;
                                                                local_145 = _e7065;
                                                                if (_e7067 < _e7058) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7071 = local_22[_e7067][0u];
                                                                    let _e7074 = local_22[_e7062][1u];
                                                                    let _e7080 = clamp((_e6926 * ((_e7019 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7071, _e7074))), _e6935.xy, _e6935.zw);
                                                                    let _e7083 = local_21[_e7067][0u];
                                                                    let _e7086 = local_21[_e7062][1u];
                                                                    let _e7092 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7080.x, _e7080.y, _e6893).xy, _e6893);
                                                                    phi_24699_ = (_e7065 + ((_e7083 * _e7086) * _e7092));
                                                                    phi_24696_ = (_e7067 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9233 = local_145;
                                                            phi_24693_ = _e9233;
                                                            phi_24690_ = (_e7062 + 1i);
                                                        }
                                                    }
                                                    let _e7098 = local_109;
                                                    phi_24700_ = (_e7098 * select(0.0069444445f, 0.0625f, _e7022));
                                                    break;
                                                }
                                            }
                                            let _e7101 = phi_24700_;
                                            phi_24704_ = _e7101;
                                            break;
                                        }
                                    }
                                    let _e7103 = phi_24704_;
                                    phi_24722_ = _e7103;
                                    break;
                                }
                            }
                            let _e7105 = phi_24722_;
                            phi_24723_ = _e7105;
                        } else {
                            phi_24723_ = 1f;
                        }
                        let _e7107 = phi_24723_;
                        let _e7109 = dot(_e5541, _e6543);
                        let _e7111 = vec3<f32>(dot(_e5534, _e6543), _e7109, dot(_e5548, _e6543));
                        if _e5485 {
                            let _e7112 = clamp(_e7111, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e7116 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e7112 * _e7112)), vec3<f32>(0f, 0f, 0f)));
                            phi_24725_ = vec3<f32>(0f, 0f, 0f);
                            phi_24724_ = 0i;
                            loop {
                                let _e7118 = phi_24725_;
                                let _e7120 = phi_24724_;
                                local_110 = _e7118;
                                if (_e7120 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7125 = local_3[_e7120];
                                    let _e7128 = local_2[_e7120];
                                    let _e7132 = local_3[_e7120];
                                    let _e7134 = local_2[_e7120];
                                    let _e7142 = local_1[_e7120];
                                    let _e7145 = local[_e7120];
                                    let _e7149 = local_1[_e7120];
                                    let _e7151 = local[_e7120];
                                    phi_24725_ = (_e7118 + ((((max(_e7112, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e7112 * _e7125) - (_e7116 * _e7128)), vec3<f32>(0f, 0f, 0f)) + max(((_e7112 * _e7132) + (_e7116 * _e7134)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e7112 * _e7142) - (_e7116 * _e7145)), vec3<f32>(0f, 0f, 0f)) + max(((_e7112 * _e7149) + (_e7116 * _e7151)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e7120 == 0i))));
                                    phi_24724_ = (_e7120 + 1i);
                                }
                            }
                            let _e7165 = local_110;
                            phi_24726_ = mix(max(_e7111, vec3<f32>(0f, 0f, 0f)), _e7165, _e5473);
                        } else {
                            phi_24726_ = vec3(max(_e7109, 0f));
                        }
                        let _e7170 = phi_24726_;
                        let _e7173 = (_e6511 + ((_e7170 * _e6564) * _e7107));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7176 = normalize((_e6543 + _e1405));
                                let _e7178 = clamp(dot(_e5462, _e6543), 0f, 1f);
                                if (_e7178 <= 0f) {
                                    phi_24774_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e7181 = clamp(dot(_e5462, _e7176), 0f, 1f);
                                let _e7191 = global_23.member_2[0u];
                                let _e7193 = clamp((_e3093 * _e7191), 0.045f, 1f);
                                let _e7194 = (_e7193 * _e7193);
                                let _e7195 = (_e7194 * _e7194);
                                let _e7196 = (_e7181 * _e7181);
                                let _e7199 = ((_e7196 * (_e7195 - 1f)) + 1f);
                                let _e7203 = (_e5464 * _e5464);
                                let _e7204 = (1f - _e7195);
                                let _e7209 = (_e7178 * _e7178);
                                let _e7217 = ((_e7195 / ((3.1415927f * _e7199) * _e7199)) * (0.5f / max(((_e7178 * sqrt(((_e7203 * _e7204) + _e7195))) + (_e5464 * sqrt(((_e7209 * _e7204) + _e7195)))), 0.00001f)));
                                let _e7220 = global_23.member_2[3u];
                                phi_24773_ = _e7217;
                                if (_e7220 > 0.5f) {
                                    let _e7224 = global_23.member_2[1u];
                                    let _e7226 = clamp((_e3093 * _e7224), 0.045f, 1f);
                                    let _e7227 = (_e7226 * _e7226);
                                    let _e7228 = (_e7227 * _e7227);
                                    let _e7231 = ((_e7196 * (_e7228 - 1f)) + 1f);
                                    let _e7235 = (1f - _e7228);
                                    let _e7250 = global_23.member_2[2u];
                                    phi_24773_ = mix(_e7217, ((_e7228 / ((3.1415927f * _e7231) * _e7231)) * (0.5f / max(((_e7178 * sqrt(((_e7203 * _e7235) + _e7228))) + (_e5464 * sqrt(((_e7209 * _e7235) + _e7228)))), 0.00001f))), _e7250);
                                }
                                let _e7253 = phi_24773_;
                                phi_24774_ = ((_e5468 + ((vec3<f32>(1f, 1f, 1f) - _e5468) * pow((1f - clamp(dot(_e1405, _e7176), 0f, 1f)), 5f))) * ((_e7253 * 3.1415927f) * _e7178));
                                break;
                            }
                        }
                        let _e7258 = phi_24774_;
                        local_142 = (_e6509 + ((_e7258 * _e6564) * _e7107));
                        phi_15154_ = _e5491;
                        if _e5491 {
                            phi_15154_ = (dot(_e1410, _e6543) < 0.1f);
                        }
                        let _e7265 = phi_15154_;
                        phi_25757_ = _e7173;
                        if _e7265 {
                            if _e1413 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7269 = global.member_21[2u];
                                        let _e7272 = global.member_21[3u];
                                        if (_e6529 >= u32((_e7269 + _e7272))) {
                                            let _e7279 = global_23.member_1[1u];
                                            let _e7282 = ((1200f / _e5502) / (0.6f + (6f * _e7279)));
                                            let _e7284 = (-(_e7282) * _e7282);
                                            phi_24917_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e7284 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e7284 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e7284 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e7284 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e7284 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e7284 * 0.13495277f))));
                                            break;
                                        }
                                        let _e7309 = (_e1403 - (_e1410 * 0.004f));
                                        let _e7311 = (_e7309 + (_e6543 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7313 = u32(_e7269);
                                                let _e7314 = (_e6529 < _e7313);
                                                local_117 = _e7314;
                                                local_121 = _e7313;
                                                if _e7314 {
                                                    let _e7317 = global.member_26[_e6529];
                                                    let _e7320 = global.member_15[_e6529];
                                                    let _e7329 = (_e7317.z * max((_e7320 * vec4<f32>(_e7311.x, _e7311.y, _e7311.z, 1f)).w, 0f));
                                                    let _e7332 = global.member_25[0u];
                                                    let _e7338 = global.member_25[1u];
                                                    let _e7341 = ((_e7311 + (_e1410 * (_e7329 * _e7332))) + (_e6543 * (_e7329 * _e7338)));
                                                    let _e7346 = (_e7320 * vec4<f32>(_e7341.x, _e7341.y, _e7341.z, 1f));
                                                    if (_e7346.w <= 0f) {
                                                        phi_24836_ = 1f;
                                                        break;
                                                    }
                                                    let _e7351 = (_e7346.xyz / vec3(_e7346.w));
                                                    let _e7353 = (_e7351.x < 0f);
                                                    phi_19671_ = _e7353;
                                                    if !(_e7353) {
                                                        phi_19671_ = (_e7351.x > 1f);
                                                    }
                                                    let _e7357 = phi_19671_;
                                                    phi_19678_ = _e7357;
                                                    if !(_e7357) {
                                                        phi_19678_ = (_e7351.y < 0f);
                                                    }
                                                    let _e7362 = phi_19678_;
                                                    phi_19685_ = _e7362;
                                                    if !(_e7362) {
                                                        phi_19685_ = (_e7351.y > 1f);
                                                    }
                                                    let _e7367 = phi_19685_;
                                                    phi_19692_ = _e7367;
                                                    if !(_e7367) {
                                                        phi_19692_ = (_e7351.z > 1f);
                                                    }
                                                    let _e7372 = phi_19692_;
                                                    if _e7372 {
                                                        phi_24836_ = 1f;
                                                        break;
                                                    }
                                                    let _e7375 = _e7317.xy;
                                                    let _e7377 = global.member_23;
                                                    let _e7378 = _e7377.zw;
                                                    let _e7381 = global.member_25[3u];
                                                    let _e7383 = (_e7375 + (_e7351.xy * _e7378));
                                                    let _e7385 = global.member_22;
                                                    let _e7386 = _e7385.xy;
                                                    let _e7387 = (_e7386 * 0.5f);
                                                    let _e7388 = (_e7375 + _e7387);
                                                    let _e7390 = ((_e7375 + _e7378) - _e7387);
                                                    let _e7395 = vec4<f32>(_e7388.x, _e7388.y, _e7390.x, _e7390.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e7399 = global.member_25[2u];
                                                            let _e7400 = i32(_e7399);
                                                            if (_e7400 > 0i) {
                                                                let _e7405 = global.member_10[3u];
                                                                let _e7413 = (fract((52.982918f * fract(dot((_e6458 + vec2((5.588238f * _e7405))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                phi_24835_ = vec2<f32>(cos(_e7413), sin(_e7413));
                                                                phi_24833_ = 0f;
                                                                phi_24832_ = 0f;
                                                                phi_24831_ = 0i;
                                                                loop {
                                                                    let _e7420 = phi_24835_;
                                                                    let _e7422 = phi_24833_;
                                                                    let _e7424 = phi_24832_;
                                                                    let _e7426 = phi_24831_;
                                                                    local_111 = _e7424;
                                                                    local_112 = _e7422;
                                                                    if (_e7426 < _e7400) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e7430 = ((f32(_e7426) + 0.5f) * (1f / f32(_e7400)));
                                                                        let _e7434 = (1f - (0.5f * _e7430));
                                                                        let _e7439 = clamp((_e7383 + ((_e7420 * sqrt(_e7430)) * (_e7386 * _e7381))), _e7395.xy, _e7395.zw);
                                                                        let _e7444 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7439.x, _e7439.y, _e7351.z).xy, _e7351.z);
                                                                        phi_24835_ = vec2<f32>(((_e7420.x * -0.7373688f) - (_e7420.y * 0.6754903f)), ((_e7420.x * 0.6754903f) + (_e7420.y * -0.7373688f)));
                                                                        phi_24833_ = (_e7422 + _e7434);
                                                                        phi_24832_ = (_e7424 + (_e7434 * _e7444));
                                                                        phi_24831_ = (_e7426 + 1i);
                                                                    }
                                                                }
                                                                let _e7459 = local_111;
                                                                let _e7461 = local_112;
                                                                phi_24834_ = (_e7459 / _e7461);
                                                                break;
                                                            }
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e7466 = global.member_22[2u];
                                                                    let _e7467 = i32(_e7466);
                                                                    if (_e7467 <= 0i) {
                                                                        let _e7471 = clamp(_e7383, _e7395.xy, _e7395.zw);
                                                                        let _e7476 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7471.x, _e7471.y, _e7351.z).xy, _e7351.z);
                                                                        phi_24830_ = _e7476;
                                                                        break;
                                                                    }
                                                                    let _e7478 = ((_e7383 / _e7386) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e7479 = floor(_e7478);
                                                                    let _e7480 = (_e7478 - _e7479);
                                                                    let _e7482 = (_e7467 == 1i);
                                                                    if _e7482 {
                                                                        let _e7483 = (_e7480 * 2f);
                                                                        local_15[0i] = (vec2<f32>(3f, 3f) - _e7483);
                                                                        local_15[1i] = (vec2<f32>(1f, 1f) + _e7483);
                                                                        let _e7489 = local_15[0i];
                                                                        local_16[0i] = (((vec2<f32>(2f, 2f) - _e7480) / _e7489) - vec2<f32>(1f, 1f));
                                                                        let _e7493 = local_15[1i];
                                                                        local_16[1i] = ((_e7480 / _e7493) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e7497 = (_e7480 * 3f);
                                                                        local_15[0i] = (vec2<f32>(4f, 4f) - _e7497);
                                                                        local_15[1i] = vec2<f32>(7f, 7f);
                                                                        local_15[2i] = (vec2<f32>(1f, 1f) + _e7497);
                                                                        let _e7505 = local_15[0i];
                                                                        local_16[0i] = (((vec2<f32>(3f, 3f) - (_e7480 * 2f)) / _e7505) - vec2<f32>(2f, 2f));
                                                                        let _e7510 = local_15[1i];
                                                                        local_16[1i] = ((vec2<f32>(3f, 3f) + _e7480) / _e7510);
                                                                        let _e7513 = local_15[2i];
                                                                        local_16[2i] = ((_e7480 / _e7513) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e7518 = select(3i, 2i, _e7482);
                                                                    phi_24823_ = 0f;
                                                                    phi_24820_ = 0i;
                                                                    loop {
                                                                        let _e7520 = phi_24823_;
                                                                        let _e7522 = phi_24820_;
                                                                        local_113 = _e7520;
                                                                        if (_e7522 < _e7518) {
                                                                            phi_24829_ = _e7520;
                                                                            phi_24826_ = 0i;
                                                                            loop {
                                                                                let _e7525 = phi_24829_;
                                                                                let _e7527 = phi_24826_;
                                                                                local_146 = _e7525;
                                                                                if (_e7527 < _e7518) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e7531 = local_16[_e7527][0u];
                                                                                    let _e7534 = local_16[_e7522][1u];
                                                                                    let _e7540 = clamp((_e7386 * ((_e7479 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7531, _e7534))), _e7395.xy, _e7395.zw);
                                                                                    let _e7543 = local_15[_e7527][0u];
                                                                                    let _e7546 = local_15[_e7522][1u];
                                                                                    let _e7552 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7540.x, _e7540.y, _e7351.z).xy, _e7351.z);
                                                                                    phi_24829_ = (_e7525 + ((_e7543 * _e7546) * _e7552));
                                                                                    phi_24826_ = (_e7527 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e9261 = local_146;
                                                                            phi_24823_ = _e9261;
                                                                            phi_24820_ = (_e7522 + 1i);
                                                                        }
                                                                    }
                                                                    let _e7558 = local_113;
                                                                    phi_24830_ = (_e7558 * select(0.0069444445f, 0.0625f, _e7482));
                                                                    break;
                                                                }
                                                            }
                                                            let _e7561 = phi_24830_;
                                                            phi_24834_ = _e7561;
                                                            break;
                                                        }
                                                    }
                                                    let _e7563 = phi_24834_;
                                                    phi_24836_ = _e7563;
                                                    break;
                                                }
                                                let _e7564 = (_e6529 - _e7313);
                                                if (_e7564 >= u32(_e7272)) {
                                                    phi_24836_ = 1f;
                                                    break;
                                                }
                                                let _e7569 = global.member_27[_e7564];
                                                let _e7572 = global.member_28[_e7564];
                                                let _e7574 = _e7569.xyz;
                                                let _e7577 = (_e7569.w * length((_e7311 - _e7574)));
                                                let _e7580 = global.member_25[0u];
                                                let _e7586 = global.member_25[1u];
                                                let _e7590 = (((_e7311 + (_e1410 * (_e7577 * _e7580))) + (_e6543 * (_e7577 * _e7586))) - _e7574);
                                                let _e7591 = abs(_e7590);
                                                let _e7594 = (_e7591.x >= _e7591.y);
                                                phi_19764_ = _e7594;
                                                if _e7594 {
                                                    phi_19764_ = (_e7591.x >= _e7591.z);
                                                }
                                                let _e7598 = phi_19764_;
                                                if _e7598 {
                                                    phi_24802_ = select(1i, 0i, (_e7590.x > 0f));
                                                    phi_24800_ = _e7591.x;
                                                } else {
                                                    let _e7603 = (_e7591.y >= _e7591.z);
                                                    if _e7603 {
                                                        phi_24803_ = select(3i, 2i, (_e7590.y > 0f));
                                                    } else {
                                                        phi_24803_ = select(5i, 4i, (_e7590.z > 0f));
                                                    }
                                                    let _e7611 = phi_24803_;
                                                    phi_24802_ = _e7611;
                                                    phi_24800_ = select(_e7591.z, _e7591.y, _e7603);
                                                }
                                                let _e7614 = phi_24802_;
                                                let _e7616 = phi_24800_;
                                                if (_e7616 <= 0f) {
                                                    phi_24836_ = 1f;
                                                    break;
                                                }
                                                local_17 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e7619 = local_17[_e7614];
                                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e7622 = local_18[_e7614];
                                                let _e7627 = global.member_24[2u];
                                                let _e7630 = (vec2<f32>(dot(_e7590, _e7619), dot(_e7590, _e7622)) / vec2((_e7616 * _e7627)));
                                                let _e7634 = (_e7572.z + (_e7572.w / _e7616));
                                                if (_e7634 > 1f) {
                                                    phi_24836_ = 1f;
                                                    break;
                                                }
                                                let _e7649 = global.member_24;
                                                let _e7650 = _e7649.xy;
                                                let _e7652 = (_e7572.xy + (vec2<f32>(f32((_e7614 - (i32(floor((f32(_e7614) / f32(3i)))) * 3i))), f32((_e7614 / 3i))) * _e7650));
                                                let _e7662 = global.member_25[3u];
                                                let _e7664 = (_e7652 + (vec2<f32>((0.5f + (0.5f * _e7630.x)), (0.5f - (0.5f * _e7630.y))) * _e7650));
                                                let _e7666 = global.member_22;
                                                let _e7667 = _e7666.xy;
                                                let _e7668 = (_e7667 * 0.5f);
                                                let _e7669 = (_e7652 + _e7668);
                                                let _e7671 = ((_e7652 + _e7650) - _e7668);
                                                let _e7676 = vec4<f32>(_e7669.x, _e7669.y, _e7671.x, _e7671.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e7680 = global.member_25[2u];
                                                        let _e7681 = i32(_e7680);
                                                        if (_e7681 > 0i) {
                                                            let _e7686 = global.member_10[3u];
                                                            let _e7694 = (fract((52.982918f * fract(dot((_e6458 + vec2((5.588238f * _e7686))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                            phi_24819_ = vec2<f32>(cos(_e7694), sin(_e7694));
                                                            phi_24817_ = 0f;
                                                            phi_24816_ = 0f;
                                                            phi_24815_ = 0i;
                                                            loop {
                                                                let _e7701 = phi_24819_;
                                                                let _e7703 = phi_24817_;
                                                                let _e7705 = phi_24816_;
                                                                let _e7707 = phi_24815_;
                                                                local_114 = _e7705;
                                                                local_115 = _e7703;
                                                                if (_e7707 < _e7681) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7711 = ((f32(_e7707) + 0.5f) * (1f / f32(_e7681)));
                                                                    let _e7715 = (1f - (0.5f * _e7711));
                                                                    let _e7720 = clamp((_e7664 + ((_e7701 * sqrt(_e7711)) * (_e7667 * _e7662))), _e7676.xy, _e7676.zw);
                                                                    let _e7725 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7720.x, _e7720.y, _e7634).xy, _e7634);
                                                                    phi_24819_ = vec2<f32>(((_e7701.x * -0.7373688f) - (_e7701.y * 0.6754903f)), ((_e7701.x * 0.6754903f) + (_e7701.y * -0.7373688f)));
                                                                    phi_24817_ = (_e7703 + _e7715);
                                                                    phi_24816_ = (_e7705 + (_e7715 * _e7725));
                                                                    phi_24815_ = (_e7707 + 1i);
                                                                }
                                                            }
                                                            let _e7740 = local_114;
                                                            let _e7742 = local_115;
                                                            phi_24818_ = (_e7740 / _e7742);
                                                            break;
                                                        }
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e7747 = global.member_22[2u];
                                                                let _e7748 = i32(_e7747);
                                                                if (_e7748 <= 0i) {
                                                                    let _e7752 = clamp(_e7664, _e7676.xy, _e7676.zw);
                                                                    let _e7757 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7752.x, _e7752.y, _e7634).xy, _e7634);
                                                                    phi_24814_ = _e7757;
                                                                    break;
                                                                }
                                                                let _e7759 = ((_e7664 / _e7667) + vec2<f32>(0.5f, 0.5f));
                                                                let _e7760 = floor(_e7759);
                                                                let _e7761 = (_e7759 - _e7760);
                                                                let _e7763 = (_e7748 == 1i);
                                                                if _e7763 {
                                                                    let _e7764 = (_e7761 * 2f);
                                                                    local_13[0i] = (vec2<f32>(3f, 3f) - _e7764);
                                                                    local_13[1i] = (vec2<f32>(1f, 1f) + _e7764);
                                                                    let _e7770 = local_13[0i];
                                                                    local_14[0i] = (((vec2<f32>(2f, 2f) - _e7761) / _e7770) - vec2<f32>(1f, 1f));
                                                                    let _e7774 = local_13[1i];
                                                                    local_14[1i] = ((_e7761 / _e7774) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e7778 = (_e7761 * 3f);
                                                                    local_13[0i] = (vec2<f32>(4f, 4f) - _e7778);
                                                                    local_13[1i] = vec2<f32>(7f, 7f);
                                                                    local_13[2i] = (vec2<f32>(1f, 1f) + _e7778);
                                                                    let _e7786 = local_13[0i];
                                                                    local_14[0i] = (((vec2<f32>(3f, 3f) - (_e7761 * 2f)) / _e7786) - vec2<f32>(2f, 2f));
                                                                    let _e7791 = local_13[1i];
                                                                    local_14[1i] = ((vec2<f32>(3f, 3f) + _e7761) / _e7791);
                                                                    let _e7794 = local_13[2i];
                                                                    local_14[2i] = ((_e7761 / _e7794) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e7799 = select(3i, 2i, _e7763);
                                                                phi_24807_ = 0f;
                                                                phi_24804_ = 0i;
                                                                loop {
                                                                    let _e7801 = phi_24807_;
                                                                    let _e7803 = phi_24804_;
                                                                    local_116 = _e7801;
                                                                    if (_e7803 < _e7799) {
                                                                        phi_24813_ = _e7801;
                                                                        phi_24810_ = 0i;
                                                                        loop {
                                                                            let _e7806 = phi_24813_;
                                                                            let _e7808 = phi_24810_;
                                                                            local_147 = _e7806;
                                                                            if (_e7808 < _e7799) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e7812 = local_14[_e7808][0u];
                                                                                let _e7815 = local_14[_e7803][1u];
                                                                                let _e7821 = clamp((_e7667 * ((_e7760 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7812, _e7815))), _e7676.xy, _e7676.zw);
                                                                                let _e7824 = local_13[_e7808][0u];
                                                                                let _e7827 = local_13[_e7803][1u];
                                                                                let _e7833 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7821.x, _e7821.y, _e7634).xy, _e7634);
                                                                                phi_24813_ = (_e7806 + ((_e7824 * _e7827) * _e7833));
                                                                                phi_24810_ = (_e7808 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e9280 = local_147;
                                                                        phi_24807_ = _e9280;
                                                                        phi_24804_ = (_e7803 + 1i);
                                                                    }
                                                                }
                                                                let _e7839 = local_116;
                                                                phi_24814_ = (_e7839 * select(0.0069444445f, 0.0625f, _e7763));
                                                                break;
                                                            }
                                                        }
                                                        let _e7842 = phi_24814_;
                                                        phi_24818_ = _e7842;
                                                        break;
                                                    }
                                                }
                                                let _e7844 = phi_24818_;
                                                phi_24836_ = _e7844;
                                                break;
                                            }
                                        }
                                        let _e7846 = phi_24836_;
                                        if (_e7846 <= 0f) {
                                            phi_24917_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_24839_ = vec3<f32>(1f, 1f, 1f);
                                        phi_24838_ = vec3<f32>(0f, 0f, 0f);
                                        phi_24837_ = 0i;
                                        loop {
                                            let _e7849 = phi_24839_;
                                            let _e7851 = phi_24838_;
                                            let _e7853 = phi_24837_;
                                            local_152 = _e7851;
                                            if (_e7853 < 4i) {
                                                local_19 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e7856 = local_19[_e7853];
                                                let _e7860 = global_23.member_1[1u];
                                                let _e7863 = ((_e7856 * 1000f) / (0.6f + (6f * _e7860)));
                                                let _e7865 = (-(_e7863) * _e7863);
                                                let _e7888 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e7865 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e7865 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e7865 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e7865 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e7865 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e7865 * 0.13495277f))));
                                                local_20 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e7891 = local_20[_e7853];
                                                let _e7893 = (_e7309 + (_e6543 * _e7891));
                                                local_148 = _e7888;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e7896 = local_117;
                                                        if _e7896 {
                                                            let _e7899 = global.member_26[_e6529];
                                                            let _e7902 = global.member_15[_e6529];
                                                            let _e7911 = (_e7899.z * max((_e7902 * vec4<f32>(_e7893.x, _e7893.y, _e7893.z, 1f)).w, 0f));
                                                            let _e7914 = global.member_25[0u];
                                                            let _e7920 = global.member_25[1u];
                                                            let _e7923 = ((_e7893 + (_e1410 * (_e7911 * _e7914))) + (_e6543 * (_e7911 * _e7920)));
                                                            let _e7928 = (_e7902 * vec4<f32>(_e7923.x, _e7923.y, _e7923.z, 1f));
                                                            if (_e7928.w <= 0f) {
                                                                phi_24876_ = 1f;
                                                                break;
                                                            }
                                                            let _e7933 = (_e7928.xyz / vec3(_e7928.w));
                                                            let _e7935 = (_e7933.x < 0f);
                                                            phi_20734_ = _e7935;
                                                            if !(_e7935) {
                                                                phi_20734_ = (_e7933.x > 1f);
                                                            }
                                                            let _e7939 = phi_20734_;
                                                            phi_20741_ = _e7939;
                                                            if !(_e7939) {
                                                                phi_20741_ = (_e7933.y < 0f);
                                                            }
                                                            let _e7944 = phi_20741_;
                                                            phi_20748_ = _e7944;
                                                            if !(_e7944) {
                                                                phi_20748_ = (_e7933.y > 1f);
                                                            }
                                                            let _e7949 = phi_20748_;
                                                            phi_20755_ = _e7949;
                                                            if !(_e7949) {
                                                                phi_20755_ = (_e7933.z > 1f);
                                                            }
                                                            let _e7954 = phi_20755_;
                                                            if _e7954 {
                                                                phi_24876_ = 1f;
                                                                break;
                                                            }
                                                            let _e7957 = _e7899.xy;
                                                            let _e7959 = global.member_23;
                                                            let _e7960 = _e7959.zw;
                                                            let _e7963 = global.member_25[3u];
                                                            let _e7965 = (_e7957 + (_e7933.xy * _e7960));
                                                            let _e7967 = global.member_22;
                                                            let _e7968 = _e7967.xy;
                                                            let _e7969 = (_e7968 * 0.5f);
                                                            let _e7970 = (_e7957 + _e7969);
                                                            let _e7972 = ((_e7957 + _e7960) - _e7969);
                                                            let _e7977 = vec4<f32>(_e7970.x, _e7970.y, _e7972.x, _e7972.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e7981 = global.member_25[2u];
                                                                    let _e7982 = i32(_e7981);
                                                                    if (_e7982 > 0i) {
                                                                        let _e7987 = global.member_10[3u];
                                                                        let _e7995 = (fract((52.982918f * fract(dot((_e6458 + vec2((5.588238f * _e7987))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                        phi_24875_ = vec2<f32>(cos(_e7995), sin(_e7995));
                                                                        phi_24873_ = 0f;
                                                                        phi_24872_ = 0f;
                                                                        phi_24871_ = 0i;
                                                                        loop {
                                                                            let _e8002 = phi_24875_;
                                                                            let _e8004 = phi_24873_;
                                                                            let _e8006 = phi_24872_;
                                                                            let _e8008 = phi_24871_;
                                                                            local_118 = _e8006;
                                                                            local_119 = _e8004;
                                                                            if (_e8008 < _e7982) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e8012 = ((f32(_e8008) + 0.5f) * (1f / f32(_e7982)));
                                                                                let _e8016 = (1f - (0.5f * _e8012));
                                                                                let _e8021 = clamp((_e7965 + ((_e8002 * sqrt(_e8012)) * (_e7968 * _e7963))), _e7977.xy, _e7977.zw);
                                                                                let _e8026 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8021.x, _e8021.y, _e7933.z).xy, _e7933.z);
                                                                                phi_24875_ = vec2<f32>(((_e8002.x * -0.7373688f) - (_e8002.y * 0.6754903f)), ((_e8002.x * 0.6754903f) + (_e8002.y * -0.7373688f)));
                                                                                phi_24873_ = (_e8004 + _e8016);
                                                                                phi_24872_ = (_e8006 + (_e8016 * _e8026));
                                                                                phi_24871_ = (_e8008 + 1i);
                                                                            }
                                                                        }
                                                                        let _e8041 = local_118;
                                                                        let _e8043 = local_119;
                                                                        phi_24874_ = (_e8041 / _e8043);
                                                                        break;
                                                                    }
                                                                    switch bitcast<i32>(0u) {
                                                                        default: {
                                                                            let _e8048 = global.member_22[2u];
                                                                            let _e8049 = i32(_e8048);
                                                                            if (_e8049 <= 0i) {
                                                                                let _e8053 = clamp(_e7965, _e7977.xy, _e7977.zw);
                                                                                let _e8058 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8053.x, _e8053.y, _e7933.z).xy, _e7933.z);
                                                                                phi_24870_ = _e8058;
                                                                                break;
                                                                            }
                                                                            let _e8060 = ((_e7965 / _e7968) + vec2<f32>(0.5f, 0.5f));
                                                                            let _e8061 = floor(_e8060);
                                                                            let _e8062 = (_e8060 - _e8061);
                                                                            let _e8064 = (_e8049 == 1i);
                                                                            if _e8064 {
                                                                                let _e8065 = (_e8062 * 2f);
                                                                                local_9[0i] = (vec2<f32>(3f, 3f) - _e8065);
                                                                                local_9[1i] = (vec2<f32>(1f, 1f) + _e8065);
                                                                                let _e8071 = local_9[0i];
                                                                                local_10[0i] = (((vec2<f32>(2f, 2f) - _e8062) / _e8071) - vec2<f32>(1f, 1f));
                                                                                let _e8075 = local_9[1i];
                                                                                local_10[1i] = ((_e8062 / _e8075) + vec2<f32>(1f, 1f));
                                                                            } else {
                                                                                let _e8079 = (_e8062 * 3f);
                                                                                local_9[0i] = (vec2<f32>(4f, 4f) - _e8079);
                                                                                local_9[1i] = vec2<f32>(7f, 7f);
                                                                                local_9[2i] = (vec2<f32>(1f, 1f) + _e8079);
                                                                                let _e8087 = local_9[0i];
                                                                                local_10[0i] = (((vec2<f32>(3f, 3f) - (_e8062 * 2f)) / _e8087) - vec2<f32>(2f, 2f));
                                                                                let _e8092 = local_9[1i];
                                                                                local_10[1i] = ((vec2<f32>(3f, 3f) + _e8062) / _e8092);
                                                                                let _e8095 = local_9[2i];
                                                                                local_10[2i] = ((_e8062 / _e8095) + vec2<f32>(2f, 2f));
                                                                            }
                                                                            let _e8100 = select(3i, 2i, _e8064);
                                                                            phi_24863_ = 0f;
                                                                            phi_24860_ = 0i;
                                                                            loop {
                                                                                let _e8102 = phi_24863_;
                                                                                let _e8104 = phi_24860_;
                                                                                local_120 = _e8102;
                                                                                if (_e8104 < _e8100) {
                                                                                    phi_24869_ = _e8102;
                                                                                    phi_24866_ = 0i;
                                                                                    loop {
                                                                                        let _e8107 = phi_24869_;
                                                                                        let _e8109 = phi_24866_;
                                                                                        local_150 = _e8107;
                                                                                        if (_e8109 < _e8100) {
                                                                                            continue;
                                                                                        } else {
                                                                                            break;
                                                                                        }
                                                                                        continuing {
                                                                                            let _e8113 = local_10[_e8109][0u];
                                                                                            let _e8116 = local_10[_e8104][1u];
                                                                                            let _e8122 = clamp((_e7968 * ((_e8061 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8113, _e8116))), _e7977.xy, _e7977.zw);
                                                                                            let _e8125 = local_9[_e8109][0u];
                                                                                            let _e8128 = local_9[_e8104][1u];
                                                                                            let _e8134 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8122.x, _e8122.y, _e7933.z).xy, _e7933.z);
                                                                                            phi_24869_ = (_e8107 + ((_e8125 * _e8128) * _e8134));
                                                                                            phi_24866_ = (_e8109 + 1i);
                                                                                        }
                                                                                    }
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e9308 = local_150;
                                                                                    phi_24863_ = _e9308;
                                                                                    phi_24860_ = (_e8104 + 1i);
                                                                                }
                                                                            }
                                                                            let _e8140 = local_120;
                                                                            phi_24870_ = (_e8140 * select(0.0069444445f, 0.0625f, _e8064));
                                                                            break;
                                                                        }
                                                                    }
                                                                    let _e8143 = phi_24870_;
                                                                    phi_24874_ = _e8143;
                                                                    break;
                                                                }
                                                            }
                                                            let _e8145 = phi_24874_;
                                                            phi_24876_ = _e8145;
                                                            break;
                                                        }
                                                        let _e8147 = local_121;
                                                        let _e8148 = (_e6529 - _e8147);
                                                        if (_e8148 >= u32(_e7272)) {
                                                            phi_24876_ = 1f;
                                                            break;
                                                        }
                                                        let _e8153 = global.member_27[_e8148];
                                                        let _e8156 = global.member_28[_e8148];
                                                        let _e8158 = _e8153.xyz;
                                                        let _e8161 = (_e8153.w * length((_e7893 - _e8158)));
                                                        let _e8164 = global.member_25[0u];
                                                        let _e8170 = global.member_25[1u];
                                                        let _e8174 = (((_e7893 + (_e1410 * (_e8161 * _e8164))) + (_e6543 * (_e8161 * _e8170))) - _e8158);
                                                        let _e8175 = abs(_e8174);
                                                        let _e8178 = (_e8175.x >= _e8175.y);
                                                        phi_20827_ = _e8178;
                                                        if _e8178 {
                                                            phi_20827_ = (_e8175.x >= _e8175.z);
                                                        }
                                                        let _e8182 = phi_20827_;
                                                        if _e8182 {
                                                            phi_24842_ = select(1i, 0i, (_e8174.x > 0f));
                                                            phi_24840_ = _e8175.x;
                                                        } else {
                                                            let _e8187 = (_e8175.y >= _e8175.z);
                                                            if _e8187 {
                                                                phi_24843_ = select(3i, 2i, (_e8174.y > 0f));
                                                            } else {
                                                                phi_24843_ = select(5i, 4i, (_e8174.z > 0f));
                                                            }
                                                            let _e8195 = phi_24843_;
                                                            phi_24842_ = _e8195;
                                                            phi_24840_ = select(_e8175.z, _e8175.y, _e8187);
                                                        }
                                                        let _e8198 = phi_24842_;
                                                        let _e8200 = phi_24840_;
                                                        if (_e8200 <= 0f) {
                                                            phi_24876_ = 1f;
                                                            break;
                                                        }
                                                        local_11 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e8203 = local_11[_e8198];
                                                        local_12 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e8206 = local_12[_e8198];
                                                        let _e8211 = global.member_24[2u];
                                                        let _e8214 = (vec2<f32>(dot(_e8174, _e8203), dot(_e8174, _e8206)) / vec2((_e8200 * _e8211)));
                                                        let _e8218 = (_e8156.z + (_e8156.w / _e8200));
                                                        if (_e8218 > 1f) {
                                                            phi_24876_ = 1f;
                                                            break;
                                                        }
                                                        let _e8233 = global.member_24;
                                                        let _e8234 = _e8233.xy;
                                                        let _e8236 = (_e8156.xy + (vec2<f32>(f32((_e8198 - (i32(floor((f32(_e8198) / f32(3i)))) * 3i))), f32((_e8198 / 3i))) * _e8234));
                                                        let _e8246 = global.member_25[3u];
                                                        let _e8248 = (_e8236 + (vec2<f32>((0.5f + (0.5f * _e8214.x)), (0.5f - (0.5f * _e8214.y))) * _e8234));
                                                        let _e8250 = global.member_22;
                                                        let _e8251 = _e8250.xy;
                                                        let _e8252 = (_e8251 * 0.5f);
                                                        let _e8253 = (_e8236 + _e8252);
                                                        let _e8255 = ((_e8236 + _e8234) - _e8252);
                                                        let _e8260 = vec4<f32>(_e8253.x, _e8253.y, _e8255.x, _e8255.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e8264 = global.member_25[2u];
                                                                let _e8265 = i32(_e8264);
                                                                if (_e8265 > 0i) {
                                                                    let _e8270 = global.member_10[3u];
                                                                    let _e8278 = (fract((52.982918f * fract(dot((_e6458 + vec2((5.588238f * _e8270))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                    phi_24859_ = vec2<f32>(cos(_e8278), sin(_e8278));
                                                                    phi_24857_ = 0f;
                                                                    phi_24856_ = 0f;
                                                                    phi_24855_ = 0i;
                                                                    loop {
                                                                        let _e8285 = phi_24859_;
                                                                        let _e8287 = phi_24857_;
                                                                        let _e8289 = phi_24856_;
                                                                        let _e8291 = phi_24855_;
                                                                        local_122 = _e8289;
                                                                        local_123 = _e8287;
                                                                        if (_e8291 < _e8265) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e8295 = ((f32(_e8291) + 0.5f) * (1f / f32(_e8265)));
                                                                            let _e8299 = (1f - (0.5f * _e8295));
                                                                            let _e8304 = clamp((_e8248 + ((_e8285 * sqrt(_e8295)) * (_e8251 * _e8246))), _e8260.xy, _e8260.zw);
                                                                            let _e8309 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8304.x, _e8304.y, _e8218).xy, _e8218);
                                                                            phi_24859_ = vec2<f32>(((_e8285.x * -0.7373688f) - (_e8285.y * 0.6754903f)), ((_e8285.x * 0.6754903f) + (_e8285.y * -0.7373688f)));
                                                                            phi_24857_ = (_e8287 + _e8299);
                                                                            phi_24856_ = (_e8289 + (_e8299 * _e8309));
                                                                            phi_24855_ = (_e8291 + 1i);
                                                                        }
                                                                    }
                                                                    let _e8324 = local_122;
                                                                    let _e8326 = local_123;
                                                                    phi_24858_ = (_e8324 / _e8326);
                                                                    break;
                                                                }
                                                                switch bitcast<i32>(0u) {
                                                                    default: {
                                                                        let _e8331 = global.member_22[2u];
                                                                        let _e8332 = i32(_e8331);
                                                                        if (_e8332 <= 0i) {
                                                                            let _e8336 = clamp(_e8248, _e8260.xy, _e8260.zw);
                                                                            let _e8341 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8336.x, _e8336.y, _e8218).xy, _e8218);
                                                                            phi_24854_ = _e8341;
                                                                            break;
                                                                        }
                                                                        let _e8343 = ((_e8248 / _e8251) + vec2<f32>(0.5f, 0.5f));
                                                                        let _e8344 = floor(_e8343);
                                                                        let _e8345 = (_e8343 - _e8344);
                                                                        let _e8347 = (_e8332 == 1i);
                                                                        if _e8347 {
                                                                            let _e8348 = (_e8345 * 2f);
                                                                            local_7[0i] = (vec2<f32>(3f, 3f) - _e8348);
                                                                            local_7[1i] = (vec2<f32>(1f, 1f) + _e8348);
                                                                            let _e8354 = local_7[0i];
                                                                            local_8[0i] = (((vec2<f32>(2f, 2f) - _e8345) / _e8354) - vec2<f32>(1f, 1f));
                                                                            let _e8358 = local_7[1i];
                                                                            local_8[1i] = ((_e8345 / _e8358) + vec2<f32>(1f, 1f));
                                                                        } else {
                                                                            let _e8362 = (_e8345 * 3f);
                                                                            local_7[0i] = (vec2<f32>(4f, 4f) - _e8362);
                                                                            local_7[1i] = vec2<f32>(7f, 7f);
                                                                            local_7[2i] = (vec2<f32>(1f, 1f) + _e8362);
                                                                            let _e8370 = local_7[0i];
                                                                            local_8[0i] = (((vec2<f32>(3f, 3f) - (_e8345 * 2f)) / _e8370) - vec2<f32>(2f, 2f));
                                                                            let _e8375 = local_7[1i];
                                                                            local_8[1i] = ((vec2<f32>(3f, 3f) + _e8345) / _e8375);
                                                                            let _e8378 = local_7[2i];
                                                                            local_8[2i] = ((_e8345 / _e8378) + vec2<f32>(2f, 2f));
                                                                        }
                                                                        let _e8383 = select(3i, 2i, _e8347);
                                                                        phi_24847_ = 0f;
                                                                        phi_24844_ = 0i;
                                                                        loop {
                                                                            let _e8385 = phi_24847_;
                                                                            let _e8387 = phi_24844_;
                                                                            local_124 = _e8385;
                                                                            if (_e8387 < _e8383) {
                                                                                phi_24853_ = _e8385;
                                                                                phi_24850_ = 0i;
                                                                                loop {
                                                                                    let _e8390 = phi_24853_;
                                                                                    let _e8392 = phi_24850_;
                                                                                    local_151 = _e8390;
                                                                                    if (_e8392 < _e8383) {
                                                                                        continue;
                                                                                    } else {
                                                                                        break;
                                                                                    }
                                                                                    continuing {
                                                                                        let _e8396 = local_8[_e8392][0u];
                                                                                        let _e8399 = local_8[_e8387][1u];
                                                                                        let _e8405 = clamp((_e8251 * ((_e8344 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8396, _e8399))), _e8260.xy, _e8260.zw);
                                                                                        let _e8408 = local_7[_e8392][0u];
                                                                                        let _e8411 = local_7[_e8387][1u];
                                                                                        let _e8417 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8405.x, _e8405.y, _e8218).xy, _e8218);
                                                                                        phi_24853_ = (_e8390 + ((_e8408 * _e8411) * _e8417));
                                                                                        phi_24850_ = (_e8392 + 1i);
                                                                                    }
                                                                                }
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e9328 = local_151;
                                                                                phi_24847_ = _e9328;
                                                                                phi_24844_ = (_e8387 + 1i);
                                                                            }
                                                                        }
                                                                        let _e8423 = local_124;
                                                                        phi_24854_ = (_e8423 * select(0.0069444445f, 0.0625f, _e8347));
                                                                        break;
                                                                    }
                                                                }
                                                                let _e8426 = phi_24854_;
                                                                phi_24858_ = _e8426;
                                                                break;
                                                            }
                                                        }
                                                        let _e8428 = phi_24858_;
                                                        phi_24876_ = _e8428;
                                                        break;
                                                    }
                                                }
                                                let _e8430 = phi_24876_;
                                                local_149 = (_e7851 + ((_e7849 - _e7888) * _e8430));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9290 = local_148;
                                                phi_24839_ = _e9290;
                                                let _e9293 = local_149;
                                                phi_24838_ = _e9293;
                                                phi_24837_ = (_e7853 + 1i);
                                            }
                                        }
                                        let _e9338 = local_152;
                                        phi_24917_ = _e9338;
                                        break;
                                    }
                                }
                                let _e8435 = phi_24917_;
                                phi_24918_ = _e8435;
                            } else {
                                let _e8439 = global_23.member_1[1u];
                                let _e8442 = ((1200f / _e5502) / (0.6f + (6f * _e8439)));
                                let _e8444 = (-(_e8442) * _e8442);
                                phi_24918_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8444 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8444 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8444 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8444 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8444 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8444 * 0.13495277f))));
                            }
                            let _e8469 = phi_24918_;
                            let _e8470 = dot(_e1410, _e6543);
                            phi_25757_ = (_e7173 + ((_e8469 * _e6564) * (((smoothstep(0.1f, -0.3f, _e8470) * clamp((0.3f - _e8470), 0f, 1f)) * _e5490) * 2f)));
                        }
                        let _e8481 = phi_25757_;
                        local_143 = _e8481;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e9197 = local_142;
                        phi_24685_ = _e9197;
                        let _e9200 = local_143;
                        phi_24644_ = _e9200;
                        phi_24573_ = (_e6513 + bitcast<u32>(1i));
                    }
                }
                let _e9343 = local_153;
                phi_24654_ = _e9343;
                let _e9346 = local_154;
                phi_24642_ = _e9346;
            }
            let _e8485 = phi_24654_;
            let _e8487 = phi_24642_;
            let _e8490 = global_23.member_2[0u];
            let _e8493 = global_23.member_2[1u];
            let _e8496 = global_23.member_2[2u];
            let _e8499 = clamp((_e3093 * mix(_e8490, _e8493, _e8496)), 0.045f, 1f);
            let _e8501 = reflect(-(_e1405), _e5462);
            let _e8504 = global.member_29[0u];
            let _e8505 = (_e8504 > 0.5f);
            if _e8505 {
                let _e8507 = global.member_29;
                let _e8514 = ((_e8507.z * _e5462.x) - (_e8507.w * _e5462.z));
                let _e8518 = ((_e8507.w * _e5462.x) + (_e8507.z * _e5462.z));
                let _e8522 = (1.092548f * _e8514);
                local_6 = array<f32, 9>(0.282095f, (0.488603f * _e5462.y), (0.488603f * _e8518), (0.488603f * _e8514), (_e8522 * _e5462.y), ((1.092548f * _e5462.y) * _e8518), (0.315392f * (((3f * _e8518) * _e8518) - 1f)), (_e8522 * _e8518), (0.546274f * ((_e8514 * _e8514) - (_e5462.y * _e5462.y))));
                phi_24609_ = vec3<f32>(0f, 0f, 0f);
                phi_24608_ = 0i;
                loop {
                    let _e8537 = phi_24609_;
                    let _e8539 = phi_24608_;
                    local_125 = _e8537;
                    if (_e8539 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8543 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e8539, 0i)), 0i);
                        let _e8546 = local_6[_e8539];
                        phi_24609_ = (_e8537 + (_e8543.xyz * _e8546));
                        phi_24608_ = (_e8539 + 1i);
                    }
                }
                let _e8551 = local_125;
                let _e8555 = global.member_29[1u];
                let _e8573 = vec2<f32>(((atan2(((_e8507.z * _e8501.x) - (_e8507.w * _e8501.z)), -(((_e8507.w * _e8501.x) + (_e8507.z * _e8501.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e8501.y, -1f, 1f)) * 0.31830987f));
                let _e8574 = (_e8499 * 5f);
                let _e8576 = min(i32(_e8574), 4i);
                local_4 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e8578 = local_4[_e8576];
                let _e8582 = ((_e8573 * vec2<f32>(_e8578.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e8583 = floor(_e8582);
                let _e8584 = (_e8582 - _e8583);
                let _e8586 = i32(_e8583.x);
                let _e8588 = i32(_e8583.y);
                phi_24610_ = _e8586;
                if (_e8586 < 0i) {
                    phi_24610_ = (_e8586 + _e8578.z);
                }
                let _e8593 = phi_24610_;
                phi_24611_ = _e8593;
                if (_e8593 >= _e8578.z) {
                    phi_24611_ = (_e8593 - _e8578.z);
                }
                let _e8598 = phi_24611_;
                let _e8599 = (_e8598 + 1i);
                let _e8601 = select(_e8599, 0i, (_e8599 == _e8578.z));
                let _e8605 = min((_e8588 + 1i), (_e8578.w - 1i));
                let _e8606 = max(_e8588, 0i);
                let _e8607 = _e8578.xy;
                let _e8610 = textureLoad(global_5, (_e8607 + vec2<i32>(_e8598, _e8606)), 0i);
                let _e8614 = textureLoad(global_5, (_e8607 + vec2<i32>(_e8601, _e8606)), 0i);
                let _e8618 = textureLoad(global_5, (_e8607 + vec2<i32>(_e8598, _e8605)), 0i);
                let _e8622 = textureLoad(global_5, (_e8607 + vec2<i32>(_e8601, _e8605)), 0i);
                let _e8625 = vec3(_e8584.x);
                local_5 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e8633 = local_5[(_e8576 + 1i)];
                let _e8637 = ((_e8573 * vec2<f32>(_e8633.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e8638 = floor(_e8637);
                let _e8639 = (_e8637 - _e8638);
                let _e8641 = i32(_e8638.x);
                let _e8643 = i32(_e8638.y);
                phi_24617_ = _e8641;
                if (_e8641 < 0i) {
                    phi_24617_ = (_e8641 + _e8633.z);
                }
                let _e8648 = phi_24617_;
                phi_24618_ = _e8648;
                if (_e8648 >= _e8633.z) {
                    phi_24618_ = (_e8648 - _e8633.z);
                }
                let _e8653 = phi_24618_;
                let _e8654 = (_e8653 + 1i);
                let _e8656 = select(_e8654, 0i, (_e8654 == _e8633.z));
                let _e8660 = min((_e8643 + 1i), (_e8633.w - 1i));
                let _e8661 = max(_e8643, 0i);
                let _e8662 = _e8633.xy;
                let _e8665 = textureLoad(global_5, (_e8662 + vec2<i32>(_e8653, _e8661)), 0i);
                let _e8669 = textureLoad(global_5, (_e8662 + vec2<i32>(_e8656, _e8661)), 0i);
                let _e8673 = textureLoad(global_5, (_e8662 + vec2<i32>(_e8653, _e8660)), 0i);
                let _e8677 = textureLoad(global_5, (_e8662 + vec2<i32>(_e8656, _e8660)), 0i);
                let _e8680 = vec3(_e8639.x);
                phi_24631_ = (mix(mix(mix(_e8610.xyz, _e8614.xyz, _e8625), mix(_e8618.xyz, _e8622.xyz, _e8625), vec3(_e8584.y)), mix(mix(_e8665.xyz, _e8669.xyz, _e8680), mix(_e8673.xyz, _e8677.xyz, _e8680), vec3(_e8639.y)), vec3((_e8574 - f32(_e8576)))) * _e8555);
                phi_24624_ = (max(_e8551, vec3<f32>(0f, 0f, 0f)) * _e8555);
            } else {
                let _e8692 = global.member_9;
                let _e8693 = _e8692.xyz;
                let _e8695 = global.member_8;
                let _e8696 = _e8695.xyz;
                let _e8704 = global.member_8[3u];
                let _e8705 = (mix(_e8693, _e8696, vec3(((_e5462.y * 0.5f) + 0.5f))) * _e8704);
                phi_24631_ = mix((mix(_e8693, _e8696, vec3(((_e8501.y * 0.5f) + 0.5f))) * _e8704), _e8705, vec3(_e8499));
                phi_24624_ = _e8705;
            }
            let _e8715 = phi_24631_;
            let _e8717 = phi_24624_;
            if _e8505 {
                let _e8722 = textureSample(global_7, global_8, (((vec2<f32>(_e5464, _e8499) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_24632_ = _e8722.xy;
            } else {
                let _e8725 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e8499) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_24632_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e8725.x * _e8725.x), exp2((-9.28f * _e5464))) * _e8725.x) + _e8725.y)) + _e8725.zw);
            }
            let _e8738 = phi_24632_;
            let _e8743 = ((_e5468 * _e8738.x) + vec3(_e8738.y));
            let _e8752 = (_e8485 + ((_e8743 * _e8715) * _e2260));
            phi_25306_ = _e8752;
            phi_25146_ = (((_e2166 * (1f - _e3091)) * ((_e8487 * (vec3<f32>(1f, 1f, 1f) - _e5468)) + (((vec3<f32>(1f, 1f, 1f) - _e8743) * _e8717) * _e2260))) + _e8752);
        }
        let _e8756 = phi_25306_;
        let _e8758 = phi_25146_;
        phi_25301_ = _e8756;
        phi_25143_ = _e8758;
    }
    let _e8760 = phi_25301_;
    let _e8762 = phi_25143_;
    let _e8765 = global_9.member_1[1u];
    let _e8769 = global_9.member_5;
    let _e8771 = textureSample(global_33, global_6, _e420);
    let _e8774 = global_30;
    let _e8779 = global_32[2u];
    let _e8783 = -(length(_e1404));
    let _e8786 = global.member_7[3u];
    let _e8792 = global.member_9[3u];
    phi_25297_ = (1f - exp((_e8783 * _e8786)));
    if (_e8792 != 0f) {
        let _e8796 = (_e8792 * (_e1403 - _e1402).y);
        if (abs(_e8796) < 0.0001f) {
            phi_25294_ = (1f - (0.5f * _e8796));
        } else {
            phi_25294_ = ((1f - exp(min(-(_e8796), 60f))) / _e8796);
        }
        let _e8807 = phi_25294_;
        let _e8811 = global.member_6[1u];
        let _e8814 = global.member_6[3u];
        phi_25297_ = (1f - exp(((_e8783 * (_e8786 * exp(min((-(_e8792) * (_e8811 - _e8814)), 30f)))) * _e8807)));
    }
    let _e8825 = phi_25297_;
    let _e8827 = global.member_7;
    let _e8830 = mix((mix(_e8762, _e2166, vec3(_e8765)) + (((_e8769.xyz * _e8771.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8774.yzw)) * _e8779)), _e8827.xyz, vec3(_e8825));
    let _e8833 = global.member_33[3u];
    phi_25312_ = _e8830;
    if (_e8833 > 0.5f) {
        phi_25312_ = (_e8830 / (vec3<f32>(1f, 1f, 1f) + _e8830));
    }
    let _e8838 = phi_25312_;
    let _e8841 = global_23.member_1[3u];
    let _e8842 = (_e8841 > 0.5f);
    phi_6282_ = _e8842;
    if _e8842 {
        phi_6282_ = (_e8833 < 0.5f);
    }
    let _e8845 = phi_6282_;
    phi_25313_ = (((_e588 * _e591) * _e578.w) * _e599);
    if _e8845 {
        phi_25313_ = (-1f - max(dot((_e8760 * (1f - _e8825)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e8852 = phi_25313_;
    global_34 = vec4<f32>(_e8838.x, _e8838.y, _e8838.z, _e8852);
    let _e8857 = global_36;
    let _e8858 = global_37;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8858.w <= 0f) {
                phi_25543_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_25543_ = (((_e8858.xy / vec2(_e8858.w)) - (_e8857.xy / vec2(_e8857.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8872 = phi_25543_;
    global_35 = _e8872;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @builtin(front_facing) param_8: bool, @location(2) param_9: vec2<f32>, @location(3) param_10: vec4<f32>, @location(9) param_11: vec4<f32>, @location(5) param_12: vec4<f32>, @location(10) param_13: vec4<f32>, @location(6) param_14: vec4<f32>, @location(7) param_15: vec4<f32>) -> FragmentOutput {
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
    global_28 = param_11;
    global_30 = param_12;
    global_32 = param_13;
    global_36 = param_14;
    global_37 = param_15;
    function_();
    let _e34 = global_34;
    let _e35 = global_35;
    return FragmentOutput(_e34, _e35);
}

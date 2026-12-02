// Generated from mesh_skin_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 7564079876aa7d80
// glsl-fnv1a64: b8ec068bdaddc208

diagnostic(off, derivative_uniformity);

struct type_24 {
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

struct type_40 {
    member: array<vec4<u32>>,
}

struct type_49 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_55 {
    member: array<vec4<f32>, 1024>,
}

struct type_58 {
    member: array<vec4<u32>, 1024>,
}

struct type_61 {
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
var<uniform> global: type_24;
@group(1) @binding(1) 
var global_1: sampler_comparison;
@group(1) @binding(0) 
var global_2: texture_depth_2d;
var<private> global_3: vec4<f32>;
@group(2) @binding(25) 
var<storage> global_4: type_40;
@group(2) @binding(14) 
var global_5: texture_2d<f32>;
@group(2) @binding(17) 
var global_6: sampler;
@group(2) @binding(15) 
var global_7: texture_2d<f32>;
@group(2) @binding(23) 
var global_8: sampler;
@group(2) @binding(2) 
var<uniform> global_9: type_49;
var<private> global_10: vec3<f32>;
var<private> global_11: vec4<f32>;
var<private> global_12: vec3<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec3<f32>;
@group(2) @binding(11) 
var global_16: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_17: type_55;
var<private> global_18: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_19: type_55;
@group(2) @binding(5) 
var<uniform> global_20: type_55;
@group(2) @binding(6) 
var<uniform> global_21: type_58;
@group(2) @binding(7) 
var<uniform> global_22: type_58;
@group(3) @binding(0) 
var<uniform> global_23: type_61;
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
    var local_4: array<f32, 9>;
    var local_5: array<vec3<i32>, 6>;
    var local_6: array<vec3<i32>, 6>;
    var local_7: array<vec4<i32>, 6>;
    var local_8: array<vec4<i32>, 6>;
    var local_9: array<f32, 9>;
    var local_10: array<vec2<f32>, 3>;
    var local_11: array<vec2<f32>, 3>;
    var local_12: array<vec2<f32>, 3>;
    var local_13: array<vec2<f32>, 3>;
    var local_14: array<vec3<f32>, 6>;
    var local_15: array<vec3<f32>, 6>;
    var local_16: array<vec2<f32>, 3>;
    var local_17: array<vec2<f32>, 3>;
    var local_18: array<vec2<f32>, 3>;
    var local_19: array<vec2<f32>, 3>;
    var local_20: array<vec3<f32>, 6>;
    var local_21: array<vec3<f32>, 6>;
    var local_22: array<f32, 4>;
    var local_23: array<f32, 4>;
    var local_24: array<vec2<f32>, 3>;
    var local_25: array<vec2<f32>, 3>;
    var local_26: array<vec2<f32>, 3>;
    var local_27: array<vec2<f32>, 3>;
    var local_28: array<vec3<f32>, 6>;
    var local_29: array<vec3<f32>, 6>;
    var local_30: array<vec2<f32>, 3>;
    var local_31: array<vec2<f32>, 3>;
    var local_32: array<vec2<f32>, 3>;
    var local_33: array<vec2<f32>, 3>;
    var local_34: array<f32, 4>;
    var local_35: array<f32, 4>;
    var local_36: array<f32, 9>;
    var local_37: array<vec2<f32>, 3>;
    var local_38: array<vec2<f32>, 3>;
    var local_39: array<vec2<f32>, 3>;
    var local_40: array<vec2<f32>, 3>;
    var local_41: array<vec3<f32>, 6>;
    var local_42: array<vec3<f32>, 6>;
    var local_43: array<f32, 9>;
    var local_44: array<f32, 9>;
    var local_45: array<vec2<f32>, 3>;
    var local_46: array<vec2<f32>, 3>;
    var local_47: array<vec2<f32>, 3>;
    var local_48: array<vec2<f32>, 3>;
    var local_49: array<vec3<f32>, 4>;
    var local_50: array<vec3<f32>, 4>;
    var phi_39581_: vec2<f32>;
    var phi_39582_: vec2<f32>;
    var phi_39583_: vec2<f32>;
    var phi_39584_: vec2<f32>;
    var phi_39585_: vec2<f32>;
    var phi_39586_: vec2<f32>;
    var phi_39587_: vec2<f32>;
    var phi_39588_: vec2<f32>;
    var phi_39589_: vec2<f32>;
    var phi_39590_: vec4<f32>;
    var phi_39591_: vec4<f32>;
    var phi_39592_: vec4<f32>;
    var phi_39763_: vec4<f32>;
    var phi_39741_: vec2<f32>;
    var phi_39714_: vec4<f32>;
    var phi_39694_: vec2<f32>;
    var phi_39669_: vec4<f32>;
    var phi_39650_: vec2<f32>;
    var phi_39631_: vec3<f32>;
    var phi_39611_: vec3<f32>;
    var phi_39593_: vec4<f32>;
    var phi_39596_: vec3<f32>;
    var phi_39594_: f32;
    var local_51: vec3<f32>;
    var phi_40480_: vec2<f32>;
    var phi_40415_: f32;
    var phi_39906_: vec3<f32>;
    var phi_39599_: vec3<f32>;
    var phi_39626_: vec3<f32>;
    var phi_40307_: vec4<f32>;
    var phi_39608_: vec3<f32>;
    var phi_39600_: vec3<f32>;
    var phi_39681_: vec2<f32>;
    var phi_39682_: vec3<f32>;
    var phi_39732_: vec3<f32>;
    var phi_39725_: vec2<f32>;
    var phi_39726_: vec3<f32>;
    var phi_39781_: vec3<f32>;
    var phi_39774_: vec2<f32>;
    var phi_39775_: vec3<f32>;
    var phi_39782_: vec3<f32>;
    var phi_39602_: vec2<f32>;
    var phi_39603_: vec3<f32>;
    var phi_39788_: vec3<f32>;
    var phi_39787_: vec3<f32>;
    var phi_39786_: vec3<f32>;
    var phi_39783_: f32;
    var phi_6904_: bool;
    var phi_40555_: vec3<f32>;
    var phi_39789_: i32;
    var phi_9212_: bool;
    var local_52: i32;
    var local_53: i32;
    var phi_39791_: f32;
    var local_54: i32;
    var local_55: i32;
    var phi_9402_: bool;
    var phi_9409_: bool;
    var phi_9416_: bool;
    var local_56: i32;
    var local_57: i32;
    var local_58: i32;
    var local_59: f32;
    var phi_39808_: vec2<f32>;
    var phi_39806_: f32;
    var phi_39805_: f32;
    var phi_39804_: i32;
    var local_60: f32;
    var local_61: f32;
    var phi_39796_: f32;
    var phi_39793_: i32;
    var phi_39802_: f32;
    var phi_39799_: i32;
    var local_62: f32;
    var phi_39803_: f32;
    var phi_39807_: f32;
    var phi_39809_: f32;
    var local_63: i32;
    var local_64: i32;
    var local_65: i32;
    var local_66: bool;
    var phi_39820_: f32;
    var phi_9881_: bool;
    var phi_9888_: bool;
    var phi_9895_: bool;
    var local_67: f32;
    var phi_39838_: vec2<f32>;
    var phi_39836_: f32;
    var phi_39835_: f32;
    var phi_39834_: i32;
    var local_68: f32;
    var local_69: f32;
    var phi_39826_: f32;
    var phi_39823_: i32;
    var phi_39832_: f32;
    var phi_39829_: i32;
    var local_70: f32;
    var phi_39833_: f32;
    var phi_39837_: f32;
    var phi_39839_: f32;
    var phi_39865_: f32;
    var phi_39862_: vec3<f32>;
    var phi_39864_: f32;
    var phi_39861_: vec3<f32>;
    var phi_39867_: vec3<f32>;
    var phi_39866_: f32;
    var phi_40600_: f32;
    var phi_40537_: vec3<f32>;
    var phi_40165_: vec4<f32>;
    var phi_40251_: vec4<f32>;
    var phi_40252_: vec4<f32>;
    var phi_40253_: vec4<f32>;
    var phi_40254_: f32;
    var phi_40279_: vec4<f32>;
    var phi_40291_: vec4<f32>;
    var phi_40292_: vec4<f32>;
    var phi_40293_: vec4<f32>;
    var phi_40352_: f32;
    var phi_40614_: f32;
    var phi_41715_: vec3<f32>;
    var phi_41714_: i32;
    var local_71: vec3<f32>;
    var phi_41716_: vec3<f32>;
    var phi_41726_: vec3<f32>;
    var phi_41725_: i32;
    var local_72: vec3<f32>;
    var phi_41727_: vec3<f32>;
    var phi_41733_: vec3<f32>;
    var phi_41732_: i32;
    var phi_42829_: f32;
    var phi_42984_: vec3<f32>;
    var phi_42983_: vec3<f32>;
    var local_73: vec3<f32>;
    var phi_41743_: vec3<f32>;
    var phi_41744_: vec3<f32>;
    var phi_41740_: u32;
    var phi_13714_: bool;
    var phi_13721_: bool;
    var phi_13728_: bool;
    var phi_13735_: bool;
    var phi_42722_: vec2<f32>;
    var phi_42720_: f32;
    var phi_42719_: f32;
    var phi_42718_: i32;
    var local_74: f32;
    var local_75: f32;
    var phi_42710_: f32;
    var phi_42707_: i32;
    var phi_42716_: f32;
    var phi_42713_: i32;
    var local_76: f32;
    var phi_42717_: f32;
    var phi_42721_: f32;
    var phi_13807_: bool;
    var phi_42690_: i32;
    var phi_42689_: i32;
    var phi_42687_: f32;
    var phi_42706_: vec2<f32>;
    var phi_42704_: f32;
    var phi_42703_: f32;
    var phi_42702_: i32;
    var local_77: f32;
    var local_78: f32;
    var phi_42694_: f32;
    var phi_42691_: i32;
    var phi_42700_: f32;
    var phi_42697_: i32;
    var local_79: f32;
    var phi_42701_: f32;
    var phi_42705_: f32;
    var phi_42723_: f32;
    var phi_42786_: vec3<f32>;
    var phi_41742_: vec3<f32>;
    var phi_40382_: vec4<f32>;
    var phi_40396_: vec4<f32>;
    var phi_40397_: vec4<f32>;
    var phi_40398_: vec4<f32>;
    var phi_40616_: f32;
    var phi_40615_: f32;
    var phi_41381_: vec2<f32>;
    var phi_41382_: vec3<f32>;
    var phi_41383_: vec3<f32>;
    var phi_41384_: vec3<f32>;
    var phi_41388_: vec3<f32>;
    var phi_41387_: vec3<f32>;
    var phi_41386_: vec3<f32>;
    var local_80: vec3<f32>;
    var phi_14905_: bool;
    var local_81: vec3<f32>;
    var local_82: vec3<f32>;
    var local_83: vec3<f32>;
    var phi_41392_: vec2<f32>;
    var phi_41399_: f32;
    var phi_41397_: f32;
    var phi_41393_: vec3<f32>;
    var phi_41402_: vec3<f32>;
    var phi_41401_: i32;
    var local_84: vec3<f32>;
    var phi_41403_: i32;
    var phi_41404_: i32;
    var phi_41410_: i32;
    var phi_41411_: i32;
    var phi_41427_: vec3<f32>;
    var phi_41417_: vec3<f32>;
    var phi_41425_: vec3<f32>;
    var phi_41424_: i32;
    var phi_41709_: f32;
    var phi_42962_: vec3<f32>;
    var phi_42961_: vec3<f32>;
    var phi_41518_: vec3<f32>;
    var phi_41496_: vec3<f32>;
    var phi_41430_: f32;
    var phi_41429_: i32;
    var phi_41431_: f32;
    var phi_41432_: vec3<f32>;
    var phi_41433_: vec3<f32>;
    var phi_41434_: i32;
    var phi_41435_: i32;
    var phi_41441_: vec2<u32>;
    var phi_41443_: vec2<u32>;
    var phi_41446_: vec2<u32>;
    var phi_41447_: vec2<u32>;
    var phi_41448_: i32;
    var phi_41449_: i32;
    var phi_41455_: vec2<u32>;
    var phi_41457_: vec2<u32>;
    var phi_41460_: vec2<u32>;
    var phi_41461_: vec2<u32>;
    var phi_42967_: vec3<f32>;
    var phi_42966_: f32;
    var local_85: f32;
    var local_86: vec3<f32>;
    var phi_41539_: vec3<f32>;
    var phi_41612_: vec3<f32>;
    var phi_41575_: vec3<f32>;
    var phi_41571_: u32;
    var phi_41611_: vec3<f32>;
    var phi_41574_: vec3<f32>;
    var phi_41572_: vec2<f32>;
    var phi_40617_: vec3<f32>;
    var phi_22552_: bool;
    var phi_40618_: f32;
    var phi_40619_: f32;
    var phi_40620_: i32;
    var phi_40626_: vec3<f32>;
    var phi_40628_: vec3<f32>;
    var phi_40630_: vec3<f32>;
    var phi_40632_: vec3<f32>;
    var phi_40631_: i32;
    var local_87: vec3<f32>;
    var phi_40633_: vec3<f32>;
    var phi_40639_: f32;
    var phi_40640_: vec3<f32>;
    var phi_22681_: bool;
    var phi_22687_: bool;
    var phi_40645_: i32;
    var phi_24372_: bool;
    var local_88: i32;
    var local_89: i32;
    var local_90: i32;
    var phi_24561_: bool;
    var phi_24568_: bool;
    var phi_24575_: bool;
    var local_91: i32;
    var local_92: i32;
    var phi_40647_: f32;
    var local_93: f32;
    var phi_40663_: vec2<f32>;
    var phi_40661_: f32;
    var phi_40660_: f32;
    var phi_40659_: i32;
    var local_94: f32;
    var local_95: f32;
    var phi_40651_: f32;
    var phi_40648_: i32;
    var phi_40657_: f32;
    var phi_40654_: i32;
    var local_96: f32;
    var phi_40658_: f32;
    var phi_40662_: f32;
    var phi_40664_: f32;
    var phi_40667_: vec3<f32>;
    var phi_40666_: vec3<f32>;
    var phi_40665_: i32;
    var local_97: mat4x4<f32>;
    var phi_25083_: bool;
    var phi_25090_: bool;
    var phi_25097_: bool;
    var local_98: i32;
    var local_99: i32;
    var local_100: mat4x4<f32>;
    var local_101: mat4x4<f32>;
    var local_102: mat4x4<f32>;
    var phi_40680_: f32;
    var local_103: f32;
    var phi_40696_: vec2<f32>;
    var phi_40694_: f32;
    var phi_40693_: f32;
    var phi_40692_: i32;
    var local_104: f32;
    var local_105: f32;
    var phi_40684_: f32;
    var phi_40681_: i32;
    var phi_40690_: f32;
    var phi_40687_: i32;
    var local_106: f32;
    var phi_40691_: f32;
    var phi_40695_: f32;
    var phi_40697_: f32;
    var phi_40720_: vec3<f32>;
    var phi_40721_: vec3<f32>;
    var phi_40940_: vec3<f32>;
    var phi_41005_: vec3<f32>;
    var phi_40941_: vec3<f32>;
    var phi_40753_: u32;
    var phi_25835_: bool;
    var phi_25842_: bool;
    var phi_25849_: bool;
    var phi_25856_: bool;
    var phi_41067_: vec2<f32>;
    var phi_41065_: f32;
    var phi_41064_: f32;
    var phi_41063_: i32;
    var local_107: f32;
    var local_108: f32;
    var phi_41055_: f32;
    var phi_41052_: i32;
    var phi_41061_: f32;
    var phi_41058_: i32;
    var local_109: f32;
    var phi_41062_: f32;
    var phi_41066_: f32;
    var phi_25928_: bool;
    var phi_41035_: i32;
    var phi_41034_: i32;
    var phi_41032_: f32;
    var phi_41051_: vec2<f32>;
    var phi_41049_: f32;
    var phi_41048_: f32;
    var phi_41047_: i32;
    var local_110: f32;
    var local_111: f32;
    var phi_41039_: f32;
    var phi_41036_: i32;
    var phi_41045_: f32;
    var phi_41042_: i32;
    var local_112: f32;
    var phi_41046_: f32;
    var phi_41050_: f32;
    var phi_41068_: f32;
    var phi_41069_: f32;
    var phi_41071_: vec3<f32>;
    var phi_41070_: i32;
    var local_113: vec3<f32>;
    var phi_41072_: vec3<f32>;
    var phi_41119_: f32;
    var phi_41120_: vec3<f32>;
    var phi_22799_: bool;
    var phi_27288_: bool;
    var phi_27295_: bool;
    var phi_27302_: bool;
    var phi_27309_: bool;
    var phi_41181_: vec2<f32>;
    var phi_41179_: f32;
    var phi_41178_: f32;
    var phi_41177_: i32;
    var local_114: f32;
    var local_115: f32;
    var phi_41169_: f32;
    var phi_41166_: i32;
    var phi_41175_: f32;
    var phi_41172_: i32;
    var local_116: f32;
    var phi_41176_: f32;
    var phi_41180_: f32;
    var phi_27381_: bool;
    var phi_41149_: i32;
    var phi_41148_: i32;
    var phi_41146_: f32;
    var phi_41165_: vec2<f32>;
    var phi_41163_: f32;
    var phi_41162_: f32;
    var phi_41161_: i32;
    var local_117: f32;
    var local_118: f32;
    var phi_41153_: f32;
    var phi_41150_: i32;
    var phi_41159_: f32;
    var phi_41156_: i32;
    var local_119: f32;
    var phi_41160_: f32;
    var phi_41164_: f32;
    var phi_41182_: f32;
    var phi_41185_: vec3<f32>;
    var phi_41184_: vec3<f32>;
    var phi_41183_: i32;
    var local_120: bool;
    var phi_28337_: bool;
    var phi_28344_: bool;
    var phi_28351_: bool;
    var phi_28358_: bool;
    var phi_41221_: vec2<f32>;
    var phi_41219_: f32;
    var phi_41218_: f32;
    var phi_41217_: i32;
    var local_121: f32;
    var local_122: f32;
    var phi_41209_: f32;
    var phi_41206_: i32;
    var phi_41215_: f32;
    var phi_41212_: i32;
    var local_123: f32;
    var phi_41216_: f32;
    var phi_41220_: f32;
    var local_124: u32;
    var phi_28430_: bool;
    var phi_41189_: i32;
    var phi_41188_: i32;
    var phi_41186_: f32;
    var phi_41205_: vec2<f32>;
    var phi_41203_: f32;
    var phi_41202_: f32;
    var phi_41201_: i32;
    var local_125: f32;
    var local_126: f32;
    var phi_41193_: f32;
    var phi_41190_: i32;
    var phi_41199_: f32;
    var phi_41196_: i32;
    var local_127: f32;
    var phi_41200_: f32;
    var phi_41204_: f32;
    var phi_41222_: f32;
    var phi_41263_: vec3<f32>;
    var phi_41264_: vec3<f32>;
    var phi_42903_: vec3<f32>;
    var phi_40974_: vec3<f32>;
    var phi_40939_: vec3<f32>;
    var phi_40789_: vec3<f32>;
    var phi_40788_: i32;
    var local_128: vec3<f32>;
    var phi_40790_: i32;
    var phi_40791_: i32;
    var phi_40797_: i32;
    var phi_40798_: i32;
    var phi_40814_: vec3<f32>;
    var phi_40804_: vec3<f32>;
    var phi_40812_: vec3<f32>;
    var phi_40811_: i32;
    var phi_41027_: f32;
    var phi_42897_: vec3<f32>;
    var phi_42896_: vec3<f32>;
    var phi_40905_: vec3<f32>;
    var phi_40883_: vec3<f32>;
    var phi_40817_: f32;
    var phi_40816_: i32;
    var phi_40818_: f32;
    var phi_40819_: vec3<f32>;
    var phi_40820_: vec3<f32>;
    var phi_40821_: i32;
    var phi_40822_: i32;
    var phi_40828_: vec2<u32>;
    var phi_40830_: vec2<u32>;
    var phi_40833_: vec2<u32>;
    var phi_40834_: vec2<u32>;
    var phi_40835_: i32;
    var phi_40836_: i32;
    var phi_40842_: vec2<u32>;
    var phi_40844_: vec2<u32>;
    var phi_40847_: vec2<u32>;
    var phi_40848_: vec2<u32>;
    var phi_42902_: vec3<f32>;
    var phi_42901_: f32;
    var local_129: f32;
    var local_130: vec3<f32>;
    var phi_40926_: vec3<f32>;
    var phi_40927_: vec2<f32>;
    var phi_42382_: vec3<f32>;
    var phi_41745_: vec3<f32>;
    var phi_42373_: vec3<f32>;
    var phi_41741_: vec3<f32>;
    var phi_41947_: f32;
    var phi_41950_: f32;
    var phi_42155_: vec3<f32>;
    var phi_42154_: i32;
    var local_131: vec3<f32>;
    var phi_42156_: vec3<f32>;
    var phi_42160_: vec3<f32>;
    var phi_42159_: i32;
    var phi_42682_: f32;
    var phi_42998_: vec3<f32>;
    var phi_42997_: vec3<f32>;
    var phi_42161_: vec3<f32>;
    var phi_42368_: vec3<f32>;
    var phi_42397_: vec3<f32>;
    var phi_7470_: bool;
    var phi_42398_: f32;
    var phi_42681_: vec2<f32>;
    var local_132: vec2<f32>;
    var local_133: f32;
    var local_134: f32;
    var local_135: vec3<f32>;
    var local_136: f32;
    var local_137: f32;
    var local_138: vec3<f32>;
    var local_139: vec3<f32>;
    var local_140: vec3<f32>;
    var local_141: vec3<f32>;
    var local_142: f32;
    var local_143: vec3<f32>;
    var local_144: vec3<f32>;
    var local_145: f32;
    var local_146: vec3<f32>;
    var local_147: vec3<f32>;
    var local_148: vec3<f32>;
    var local_149: f32;
    var local_150: f32;
    var local_151: f32;
    var local_152: f32;
    var local_153: vec3<f32>;
    var local_154: vec3<f32>;
    var local_155: f32;
    var local_156: f32;
    var local_157: vec3<f32>;
    var local_158: vec3<f32>;
    var local_159: vec3<f32>;
    var local_160: vec3<f32>;
    var local_161: vec3<f32>;

    let _e430 = global_9.member_2;
    let _e432 = global_25;
    let _e436 = global_9.member_2[2u];
    let _e439 = global_9.member_3;
    let _e444 = global_9.member_3[2u];
    let _e446 = vec2<f32>((dot(_e430.xy, _e432) + _e436), (dot(_e439.xy, _e432) + _e444));
    let _e449 = global_9.member_7[0u];
    let _e450 = (_e449 > 0f);
    if _e450 {
        let _e453 = global_9.member_7[1u];
        let _e454 = global_13;
        let _e455 = global_14;
        let _e456 = global_15;
        let _e459 = global_10;
        let _e462 = normalize((transpose(mat3x3<f32>(_e454, _e455, _e456)) * normalize(_e459)));
        let _e465 = max((abs(_e462) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e466 = (_e465 * _e465);
        let _e474 = (_e466 / vec3(max(((_e466.x + _e466.y) + _e466.z), 0.00000001f)));
        let _e475 = global_12;
        let _e476 = (_e475 * _e449);
        let _e477 = dpdx(_e475);
        let _e478 = (_e477 * _e449);
        let _e479 = dpdy(_e475);
        let _e480 = (_e479 * _e449);
        let _e482 = global_9.member_7;
        let _e483 = _e482.zw;
        let _e486 = ((_e453 > 0.5f) && (_e453 < 1.5f));
        if _e486 {
            phi_39581_ = _e476.yz;
        } else {
            phi_39581_ = vec2<f32>(_e476.z, -(_e476.y));
        }
        let _e493 = phi_39581_;
        let _e494 = (_e493 + _e483);
        let _e495 = (_e453 > 1.5f);
        if _e495 {
            phi_39582_ = _e476.zx;
        } else {
            phi_39582_ = _e476.xz;
        }
        let _e499 = phi_39582_;
        let _e500 = (_e499 + _e483);
        if _e486 {
            phi_39583_ = _e476.yx;
        } else {
            phi_39583_ = vec2<f32>(_e476.x, -(_e476.y));
        }
        let _e507 = phi_39583_;
        let _e508 = (_e507 + _e483);
        if _e486 {
            phi_39584_ = _e478.yz;
        } else {
            phi_39584_ = vec2<f32>(_e478.z, -(_e478.y));
        }
        let _e515 = phi_39584_;
        if _e486 {
            phi_39585_ = _e480.yz;
        } else {
            phi_39585_ = vec2<f32>(_e480.z, -(_e480.y));
        }
        let _e522 = phi_39585_;
        let _e527 = vec4<f32>(_e515.x, _e515.y, _e522.x, _e522.y);
        if _e495 {
            phi_39586_ = _e478.zx;
        } else {
            phi_39586_ = _e478.xz;
        }
        let _e531 = phi_39586_;
        if _e495 {
            phi_39587_ = _e480.zx;
        } else {
            phi_39587_ = _e480.xz;
        }
        let _e535 = phi_39587_;
        let _e540 = vec4<f32>(_e531.x, _e531.y, _e535.x, _e535.y);
        if _e486 {
            phi_39588_ = _e478.yx;
        } else {
            phi_39588_ = vec2<f32>(_e478.x, -(_e478.y));
        }
        let _e547 = phi_39588_;
        if _e486 {
            phi_39589_ = _e480.yx;
        } else {
            phi_39589_ = vec2<f32>(_e480.x, -(_e480.y));
        }
        let _e554 = phi_39589_;
        let _e559 = vec4<f32>(_e547.x, _e547.y, _e554.x, _e554.y);
        phi_39590_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e474.x > 0f) {
            let _e564 = textureSampleGrad(global_26, global_6, _e494, _e527.xy, _e527.zw);
            phi_39590_ = (_e564 * _e474.x);
        }
        let _e567 = phi_39590_;
        phi_39591_ = _e567;
        if (_e474.y > 0f) {
            let _e572 = textureSampleGrad(global_26, global_6, _e500, _e540.xy, _e540.zw);
            phi_39591_ = (_e567 + (_e572 * _e474.y));
        }
        let _e576 = phi_39591_;
        phi_39592_ = _e576;
        if (_e474.z > 0f) {
            let _e581 = textureSampleGrad(global_26, global_6, _e508, _e559.xy, _e559.zw);
            phi_39592_ = (_e576 + (_e581 * _e474.z));
        }
        let _e585 = phi_39592_;
        phi_39763_ = _e559;
        phi_39741_ = _e508;
        phi_39714_ = _e540;
        phi_39694_ = _e500;
        phi_39669_ = _e527;
        phi_39650_ = _e494;
        phi_39631_ = _e474;
        phi_39611_ = _e462;
        phi_39593_ = _e585;
    } else {
        let _e586 = textureSample(global_26, global_6, _e446);
        phi_39763_ = vec4<f32>();
        phi_39741_ = vec2<f32>();
        phi_39714_ = vec4<f32>();
        phi_39694_ = vec2<f32>();
        phi_39669_ = vec4<f32>();
        phi_39650_ = vec2<f32>();
        phi_39631_ = vec3<f32>();
        phi_39611_ = vec3<f32>();
        phi_39593_ = _e586;
    }
    let _e588 = phi_39763_;
    let _e590 = phi_39741_;
    let _e592 = phi_39714_;
    let _e594 = phi_39694_;
    let _e596 = phi_39669_;
    let _e598 = phi_39650_;
    let _e600 = phi_39631_;
    let _e602 = phi_39611_;
    let _e604 = phi_39593_;
    let _e605 = global_27;
    let _e606 = _e605.xyz;
    let _e608 = global_9.member;
    let _e611 = _e604.xyz;
    let _e614 = global_27[3u];
    let _e617 = global_9.member[3u];
    let _e621 = global_28;
    let _e623 = (((_e606 * _e608.xyz) * _e611) * _e621.xyz);
    let _e625 = global_28[3u];
    let _e629 = global_9.member_1[0u];
    phi_39596_ = _e623;
    if (_e629 > 0.5f) {
        let _e631 = global_18;
        let _e634 = floor((_e631.xz * vec2<f32>(0.5f, 0.5f)));
        let _e638 = abs((_e634.x + _e634.y));
        phi_39596_ = (_e623 * select(0.75f, 1f, ((_e638 - (floor((_e638 / 2f)) * 2f)) < 0.5f)));
    }
    let _e647 = phi_39596_;
    let _e650 = global_9.member_3[3u];
    phi_40480_ = vec2<f32>(0f, 0f);
    phi_40415_ = 0f;
    phi_39906_ = _e647;
    if (_e650 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e655 = global_9.member_2[3u];
                let _e657 = vec4<f32>(_e655, _e650, 0f, 0f).xyy;
                let _e659 = floor((_e657 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e661 = (_e657 - (_e659 * 65536f));
                let _e663 = floor((_e661 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e665 = (_e661 - (_e663 * 256f));
                let _e677 = (_e659.y - 128f);
                let _e684 = (floor((_e677 * 0.03125f)) * 0.33333334f);
                let _e688 = global_10;
                let _e689 = normalize(_e688);
                let _e690 = global_11;
                let _e691 = _e690.xyz;
                let _e692 = dot(_e689, _e691);
                let _e698 = ((_e692 / max(length((_e691 - (_e689 * _e692))), 0.000001f)) * 25.5f);
                local_51 = ((vec3<f32>(_e665.x, _e663.x, _e659.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_132 = (vec2<f32>(_e665.y, _e663.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e698) < -2f) {
                    phi_39594_ = 0f;
                    break;
                }
                let _e701 = global_12;
                let _e702 = (_e701 * (4f * exp2(((_e677 - (floor((_e677 / 32f)) * 32f)) * 0.33333334f))));
                let _e703 = floor(_e702);
                let _e704 = (_e702 - _e703);
                let _e708 = ((_e704 * _e704) * (vec3<f32>(3f, 3f, 3f) - (_e704 * 2f)));
                let _e710 = bitcast<vec3<u32>>(vec3<i32>(_e703));
                let _e719 = ((((_e710.x * 1597334677u) ^ (_e710.y * 3812015801u)) ^ (_e710.z * 2798796415u)) * 1597334677u);
                let _e728 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(1f, 0f, 0f))));
                let _e737 = ((((_e728.x * 1597334677u) ^ (_e728.y * 3812015801u)) ^ (_e728.z * 2798796415u)) * 1597334677u);
                let _e748 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(0f, 1f, 0f))));
                let _e757 = ((((_e748.x * 1597334677u) ^ (_e748.y * 3812015801u)) ^ (_e748.z * 2798796415u)) * 1597334677u);
                let _e766 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(1f, 1f, 0f))));
                let _e775 = ((((_e766.x * 1597334677u) ^ (_e766.y * 3812015801u)) ^ (_e766.z * 2798796415u)) * 1597334677u);
                let _e787 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(0f, 0f, 1f))));
                let _e796 = ((((_e787.x * 1597334677u) ^ (_e787.y * 3812015801u)) ^ (_e787.z * 2798796415u)) * 1597334677u);
                let _e805 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(1f, 0f, 1f))));
                let _e814 = ((((_e805.x * 1597334677u) ^ (_e805.y * 3812015801u)) ^ (_e805.z * 2798796415u)) * 1597334677u);
                let _e824 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(0f, 1f, 1f))));
                let _e833 = ((((_e824.x * 1597334677u) ^ (_e824.y * 3812015801u)) ^ (_e824.z * 2798796415u)) * 1597334677u);
                let _e842 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(1f, 1f, 1f))));
                let _e851 = ((((_e842.x * 1597334677u) ^ (_e842.y * 3812015801u)) ^ (_e842.z * 2798796415u)) * 1597334677u);
                let _e864 = ((_e702 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e865 = floor(_e864);
                let _e866 = (_e864 - _e865);
                let _e870 = ((_e866 * _e866) * (vec3<f32>(3f, 3f, 3f) - (_e866 * 2f)));
                let _e872 = bitcast<vec3<u32>>(vec3<i32>(_e865));
                let _e881 = ((((_e872.x * 1597334677u) ^ (_e872.y * 3812015801u)) ^ (_e872.z * 2798796415u)) * 1597334677u);
                let _e890 = bitcast<vec3<u32>>(vec3<i32>((_e865 + vec3<f32>(1f, 0f, 0f))));
                let _e899 = ((((_e890.x * 1597334677u) ^ (_e890.y * 3812015801u)) ^ (_e890.z * 2798796415u)) * 1597334677u);
                let _e910 = bitcast<vec3<u32>>(vec3<i32>((_e865 + vec3<f32>(0f, 1f, 0f))));
                let _e919 = ((((_e910.x * 1597334677u) ^ (_e910.y * 3812015801u)) ^ (_e910.z * 2798796415u)) * 1597334677u);
                let _e928 = bitcast<vec3<u32>>(vec3<i32>((_e865 + vec3<f32>(1f, 1f, 0f))));
                let _e937 = ((((_e928.x * 1597334677u) ^ (_e928.y * 3812015801u)) ^ (_e928.z * 2798796415u)) * 1597334677u);
                let _e949 = bitcast<vec3<u32>>(vec3<i32>((_e865 + vec3<f32>(0f, 0f, 1f))));
                let _e958 = ((((_e949.x * 1597334677u) ^ (_e949.y * 3812015801u)) ^ (_e949.z * 2798796415u)) * 1597334677u);
                let _e967 = bitcast<vec3<u32>>(vec3<i32>((_e865 + vec3<f32>(1f, 0f, 1f))));
                let _e976 = ((((_e967.x * 1597334677u) ^ (_e967.y * 3812015801u)) ^ (_e967.z * 2798796415u)) * 1597334677u);
                let _e986 = bitcast<vec3<u32>>(vec3<i32>((_e865 + vec3<f32>(0f, 1f, 1f))));
                let _e995 = ((((_e986.x * 1597334677u) ^ (_e986.y * 3812015801u)) ^ (_e986.z * 2798796415u)) * 1597334677u);
                let _e1004 = bitcast<vec3<u32>>(vec3<i32>((_e865 + vec3<f32>(1f, 1f, 1f))));
                let _e1013 = ((((_e1004.x * 1597334677u) ^ (_e1004.y * 3812015801u)) ^ (_e1004.z * 2798796415u)) * 1597334677u);
                let _e1026 = mix(0.45f, 0.05f, _e684);
                phi_39594_ = smoothstep(-(_e1026), _e1026, ((_e698 + -24.45f) + ((((mix(mix(mix((f32(((_e719 ^ (_e719 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e737 ^ (_e737 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e708.x), mix((f32(((_e757 ^ (_e757 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e775 ^ (_e775 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e708.x), _e708.y), mix(mix((f32(((_e796 ^ (_e796 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e814 ^ (_e814 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e708.x), mix((f32(((_e833 ^ (_e833 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e851 ^ (_e851 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e708.x), _e708.y), _e708.z) * 0.65f) + (mix(mix(mix((f32(((_e881 ^ (_e881 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e899 ^ (_e899 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e870.x), mix((f32(((_e919 ^ (_e919 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e937 ^ (_e937 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e870.x), _e870.y), mix(mix((f32(((_e958 ^ (_e958 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e976 ^ (_e976 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e870.x), mix((f32(((_e995 ^ (_e995 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1013 ^ (_e1013 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e870.x), _e870.y), _e870.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e684))));
                break;
            }
        }
        let _e1035 = phi_39594_;
        let _e1037 = local_51;
        let _e14809 = local_132;
        phi_40480_ = _e14809;
        phi_40415_ = _e1035;
        phi_39906_ = mix(_e647, ((_e606 * _e1037) * mix(vec3<f32>(1f, 1f, 1f), (_e611 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e1035));
    }
    let _e1045 = phi_40480_;
    let _e1047 = phi_40415_;
    let _e1049 = phi_39906_;
    let _e1050 = global_10;
    let _e1051 = normalize(_e1050);
    let _e1054 = global_9.member_6[3u];
    let _e1055 = (_e1054 < -0.5f);
    phi_40307_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_39608_ = _e602;
    phi_39600_ = _e1051;
    if _e1055 {
        let _e1056 = textureSample(global_29, global_6, _e432);
        let _e1057 = global_11;
        let _e1058 = _e1057.xyz;
        let _e1061 = (_e1058 - (_e1051 * dot(_e1051, _e1058)));
        phi_39599_ = _e1051;
        if (dot(_e1061, _e1061) > 0.000000000001f) {
            let _e1064 = normalize(_e1061);
            let _e1067 = global_11[3u];
            phi_39599_ = normalize((((_e1064 * ((_e1056.x * 2f) - 1f)) + ((cross(_e1051, _e1064) * select(1f, -1f, (_e1067 < 0f))) * ((_e1056.y * 2f) - 1f))) + (_e1051 * ((_e1056.z * 2f) - 1f))));
        }
        let _e1087 = phi_39599_;
        phi_39626_ = _e602;
        if _e450 {
            let _e1088 = global_13;
            let _e1089 = global_14;
            let _e1090 = global_15;
            phi_39626_ = normalize((transpose(mat3x3<f32>(_e1088, _e1089, _e1090)) * _e1087));
        }
        let _e1096 = phi_39626_;
        phi_40307_ = _e1056;
        phi_39608_ = _e1096;
        phi_39600_ = _e1087;
    }
    let _e1098 = phi_40307_;
    let _e1100 = phi_39608_;
    let _e1102 = phi_39600_;
    let _e1105 = global_9.member_6[1u];
    let _e1106 = (_e1105 > 0.5f);
    if (_e1106 && _e450) {
        let _e1110 = global_9.member_7[1u];
        let _e1113 = ((_e1110 > 0.5f) && (_e1110 < 1.5f));
        let _e1115 = sign((_e1100 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_39732_ = vec3<f32>(0f, 0f, 0f);
        if (_e600.x > 0f) {
            let _e1118 = vec3(_e1113);
            let _e1119 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1118);
            let _e1120 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1118);
            let _e1122 = vec3<f32>(_e1115.x, 0f, 0f);
            let _e1125 = textureSampleGrad(global_16, global_6, _e598, _e596.xy, _e596.zw);
            let _e1128 = global_9.member_6[2u];
            if (_e1128 > 0.5f) {
                if (_e1128 > 1.5f) {
                    phi_39681_ = _e1125.xw;
                } else {
                    phi_39681_ = _e1125.xy;
                }
                let _e1134 = phi_39681_;
                let _e1136 = ((_e1134 * 2f) - vec2<f32>(1f, 1f));
                phi_39682_ = vec3<f32>(_e1136.x, _e1136.y, sqrt(clamp((1f - dot(_e1136, _e1136)), 0f, 1f)));
            } else {
                phi_39682_ = ((_e1125.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1148 = phi_39682_;
            let _e1151 = global_9.member_4[2u];
            let _e1153 = (_e1148.xy * _e1151);
            let _e1158 = vec3<f32>(_e1153.x, _e1148.y, _e1148.z);
            let _e1168 = (vec3<f32>(dot(_e1100, _e1119), dot(_e1100, _e1120), dot(_e1100, _e1122)) + vec3<f32>(0f, 0f, 1f));
            let _e1169 = (vec3<f32>(_e1158.x, _e1153.y, _e1158.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1175 = (((_e1168 * dot(_e1168, _e1169)) / vec3(_e1168.z)) - _e1169);
            phi_39732_ = ((((_e1119 * _e1175.x) + (_e1120 * _e1175.y)) + (_e1122 * _e1175.z)) * _e600.x);
        }
        let _e1186 = phi_39732_;
        phi_39781_ = _e1186;
        if (_e600.y > 0f) {
            let _e1190 = vec3((_e1110 > 1.5f));
            let _e1191 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1190);
            let _e1192 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1190);
            let _e1194 = vec3<f32>(0f, _e1115.y, 0f);
            let _e1197 = textureSampleGrad(global_16, global_6, _e594, _e592.xy, _e592.zw);
            let _e1200 = global_9.member_6[2u];
            if (_e1200 > 0.5f) {
                if (_e1200 > 1.5f) {
                    phi_39725_ = _e1197.xw;
                } else {
                    phi_39725_ = _e1197.xy;
                }
                let _e1206 = phi_39725_;
                let _e1208 = ((_e1206 * 2f) - vec2<f32>(1f, 1f));
                phi_39726_ = vec3<f32>(_e1208.x, _e1208.y, sqrt(clamp((1f - dot(_e1208, _e1208)), 0f, 1f)));
            } else {
                phi_39726_ = ((_e1197.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1220 = phi_39726_;
            let _e1223 = global_9.member_4[2u];
            let _e1225 = (_e1220.xy * _e1223);
            let _e1230 = vec3<f32>(_e1225.x, _e1220.y, _e1220.z);
            let _e1240 = (vec3<f32>(dot(_e1100, _e1191), dot(_e1100, _e1192), dot(_e1100, _e1194)) + vec3<f32>(0f, 0f, 1f));
            let _e1241 = (vec3<f32>(_e1230.x, _e1225.y, _e1230.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1247 = (((_e1240 * dot(_e1240, _e1241)) / vec3(_e1240.z)) - _e1241);
            phi_39781_ = (_e1186 + ((((_e1191 * _e1247.x) + (_e1192 * _e1247.y)) + (_e1194 * _e1247.z)) * _e600.y));
        }
        let _e1259 = phi_39781_;
        phi_39782_ = _e1259;
        if (_e600.z > 0f) {
            let _e1262 = vec3(_e1113);
            let _e1263 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1262);
            let _e1264 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1262);
            let _e1266 = vec3<f32>(0f, 0f, _e1115.z);
            let _e1269 = textureSampleGrad(global_16, global_6, _e590, _e588.xy, _e588.zw);
            let _e1272 = global_9.member_6[2u];
            if (_e1272 > 0.5f) {
                if (_e1272 > 1.5f) {
                    phi_39774_ = _e1269.xw;
                } else {
                    phi_39774_ = _e1269.xy;
                }
                let _e1278 = phi_39774_;
                let _e1280 = ((_e1278 * 2f) - vec2<f32>(1f, 1f));
                phi_39775_ = vec3<f32>(_e1280.x, _e1280.y, sqrt(clamp((1f - dot(_e1280, _e1280)), 0f, 1f)));
            } else {
                phi_39775_ = ((_e1269.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1292 = phi_39775_;
            let _e1295 = global_9.member_4[2u];
            let _e1297 = (_e1292.xy * _e1295);
            let _e1302 = vec3<f32>(_e1297.x, _e1292.y, _e1292.z);
            let _e1312 = (vec3<f32>(dot(_e1100, _e1263), dot(_e1100, _e1264), dot(_e1100, _e1266)) + vec3<f32>(0f, 0f, 1f));
            let _e1313 = (vec3<f32>(_e1302.x, _e1297.y, _e1302.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1319 = (((_e1312 * dot(_e1312, _e1313)) / vec3(_e1312.z)) - _e1313);
            phi_39782_ = (_e1259 + ((((_e1263 * _e1319.x) + (_e1264 * _e1319.y)) + (_e1266 * _e1319.z)) * _e600.z));
        }
        let _e1331 = phi_39782_;
        let _e1332 = global_13;
        let _e1333 = global_14;
        let _e1334 = global_15;
        let _e1337 = cross(_e1332, _e1333);
        phi_39786_ = normalize(((mat3x3<f32>(cross(_e1333, _e1334), cross(_e1334, _e1332), _e1337) * _e1331) * select(1f, -1f, (dot(_e1337, _e1334) < 0f))));
    } else {
        phi_39787_ = _e1102;
        if _e1106 {
            let _e1345 = global_11;
            let _e1346 = _e1345.xyz;
            let _e1349 = (_e1346 - (_e1102 * dot(_e1102, _e1346)));
            phi_39788_ = _e1102;
            if (dot(_e1349, _e1349) > 0.000000000001f) {
                let _e1352 = normalize(_e1349);
                let _e1355 = global_11[3u];
                let _e1359 = textureSample(global_16, global_6, _e446);
                let _e1362 = global_9.member_6[2u];
                if (_e1362 > 0.5f) {
                    if (_e1362 > 1.5f) {
                        phi_39602_ = _e1359.xw;
                    } else {
                        phi_39602_ = _e1359.xy;
                    }
                    let _e1368 = phi_39602_;
                    let _e1370 = ((_e1368 * 2f) - vec2<f32>(1f, 1f));
                    phi_39603_ = vec3<f32>(_e1370.x, _e1370.y, sqrt(clamp((1f - dot(_e1370, _e1370)), 0f, 1f)));
                } else {
                    phi_39603_ = ((_e1359.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1382 = phi_39603_;
                let _e1385 = global_9.member_4[2u];
                let _e1387 = (_e1382.xy * _e1385);
                phi_39788_ = normalize((((_e1352 * _e1387.x) + ((cross(_e1102, _e1352) * select(1f, -1f, (_e1355 < 0f))) * _e1387.y)) + (_e1102 * _e1382.z)));
            }
            let _e1398 = phi_39788_;
            phi_39787_ = _e1398;
        }
        let _e1400 = phi_39787_;
        phi_39786_ = _e1400;
    }
    let _e1402 = phi_39786_;
    let _e1405 = global_9.member_5[3u];
    let _e1406 = (_e1405 > 0.5f);
    if _e1406 {
        let _e1409 = global_9.member_1[2u];
        phi_39783_ = clamp(_e1409, 0f, 1f);
    } else {
        phi_39783_ = 0f;
    }
    let _e1412 = phi_39783_;
    phi_6904_ = _e1406;
    if _e1406 {
        let _e1413 = global_24;
        phi_6904_ = !(_e1413);
    }
    let _e1416 = phi_6904_;
    phi_40555_ = _e1402;
    if (_e1416 && (_e1412 <= 0f)) {
        phi_40555_ = -(_e1402);
    }
    let _e1421 = phi_40555_;
    let _e1423 = global.member_4;
    let _e1425 = normalize(_e1423.xyz);
    let _e1427 = global.member_6;
    let _e1428 = _e1427.xyz;
    let _e1429 = global_18;
    let _e1430 = (_e1428 - _e1429);
    let _e1431 = normalize(_e1430);
    let _e1433 = normalize((_e1425 + _e1431));
    let _e1434 = global_24;
    let _e1436 = (_e1051 * select(-1f, 1f, _e1434));
    let _e1438 = global_30[0u];
    let _e1439 = (_e1438 > 0.5f);
    let _e1442 = global.member_5[3u];
    phi_40600_ = 1f;
    phi_40537_ = _e1049;
    if ((_e1442 > 0.5f) && _e1439) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1448 = global.member_21[0u];
                let _e1449 = i32(_e1448);
                let _e1451 = global.member_20;
                let _e1456 = global.member_20[3u];
                let _e1457 = (dot(_e1451.xyz, _e1429) + _e1456);
                phi_39789_ = 0i;
                loop {
                    let _e1459 = phi_39789_;
                    local_52 = _e1459;
                    local_53 = _e1459;
                    local_54 = _e1459;
                    local_55 = _e1459;
                    local_56 = _e1459;
                    local_57 = _e1459;
                    local_58 = _e1459;
                    local_63 = _e1459;
                    local_64 = _e1459;
                    local_65 = _e1459;
                    let _e1461 = (_e1459 < (_e1449 - 1i));
                    phi_9212_ = _e1461;
                    if _e1461 {
                        let _e1464 = global.member_16[_e1459];
                        phi_9212_ = (_e1457 > _e1464);
                    }
                    let _e1467 = phi_9212_;
                    if _e1467 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_39789_ = (_e1459 + 1i);
                    }
                }
                let _e1471 = local_52;
                let _e1473 = global.member_16[_e1471];
                if (_e1457 > _e1473) {
                    phi_39867_ = vec3<f32>(1f, 1f, 1f);
                    phi_39866_ = 1f;
                    break;
                }
                let _e1475 = dot(_e1436, _e1425);
                let _e1479 = sqrt(max((1f - (_e1475 * _e1475)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1483 = global.member_25[2u];
                        let _e1484 = (_e1483 <= 0f);
                        local_59 = _e1483;
                        local_66 = _e1484;
                        local_67 = _e1483;
                        if _e1484 {
                            let _e1487 = global.member_22[2u];
                            phi_39791_ = _e1487;
                            break;
                        }
                        let _e1490 = global.member_14[0i];
                        let _e1493 = local_53;
                        let _e1495 = global.member_14[_e1493];
                        let _e1515 = global.member_25[3u];
                        phi_39791_ = max((_e1515 * (length(vec3<f32>(_e1495[0].x, _e1495[1].x, _e1495[2].x)) / length(vec3<f32>(_e1490[0].x, _e1490[1].x, _e1490[2].x)))), min(_e1515, 1f));
                        break;
                    }
                }
                let _e1520 = phi_39791_;
                let _e1523 = local_54;
                let _e1525 = global.member_18[_e1523];
                let _e1530 = (_e1429 + (_e1436 * (_e1525 * (1f + (_e1520 * _e1479)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1534 = local_55;
                        let _e1536 = global.member_14[_e1534];
                        let _e1541 = (_e1536 * vec4<f32>(_e1530.x, _e1530.y, _e1530.z, 1f));
                        let _e1543 = (_e1541.x < 0f);
                        phi_9402_ = _e1543;
                        if !(_e1543) {
                            phi_9402_ = (_e1541.x > 1f);
                        }
                        let _e1547 = phi_9402_;
                        phi_9409_ = _e1547;
                        if !(_e1547) {
                            phi_9409_ = (_e1541.y < 0f);
                        }
                        let _e1552 = phi_9409_;
                        phi_9416_ = _e1552;
                        if !(_e1552) {
                            phi_9416_ = (_e1541.y > 1f);
                        }
                        let _e1557 = phi_9416_;
                        if _e1557 {
                            phi_39809_ = 1f;
                            break;
                        }
                        let _e1559 = local_56;
                        let _e1563 = local_57;
                        let _e1569 = global.member_23;
                        let _e1570 = _e1569.xy;
                        let _e1571 = (vec2<f32>(f32((_e1559 & 1i)), f32((_e1563 >> bitcast<u32>(1i)))) * _e1570);
                        let _e1576 = local_58;
                        let _e1578 = global.member_19[_e1576];
                        let _e1579 = (min(_e1541.z, 1f) - _e1578);
                        let _e1582 = (_e1571 + (_e1541.xy * _e1570));
                        let _e1584 = global.member_22;
                        let _e1585 = _e1584.xy;
                        let _e1586 = (_e1585 * 0.5f);
                        let _e1587 = (_e1571 + _e1586);
                        let _e1589 = ((_e1571 + _e1570) - _e1586);
                        let _e1594 = vec4<f32>(_e1587.x, _e1587.y, _e1589.x, _e1589.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1597 = local_59;
                                let _e1598 = i32(_e1597);
                                if (_e1598 > 0i) {
                                    let _e1601 = global_3;
                                    let _e1607 = (fract((52.982918f * fract(dot(_e1601.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_39808_ = vec2<f32>(cos(_e1607), sin(_e1607));
                                    phi_39806_ = 0f;
                                    phi_39805_ = 0f;
                                    phi_39804_ = 0i;
                                    loop {
                                        let _e1614 = phi_39808_;
                                        let _e1616 = phi_39806_;
                                        let _e1618 = phi_39805_;
                                        let _e1620 = phi_39804_;
                                        local_60 = _e1618;
                                        local_61 = _e1616;
                                        if (_e1620 < _e1598) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1624 = ((f32(_e1620) + 0.5f) * (1f / f32(_e1598)));
                                            let _e1628 = (1f - (0.5f * _e1624));
                                            let _e1633 = clamp((_e1582 + ((_e1614 * sqrt(_e1624)) * (_e1585 * _e1520))), _e1594.xy, _e1594.zw);
                                            let _e1638 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1633.x, _e1633.y, _e1579).xy, _e1579);
                                            phi_39808_ = vec2<f32>(((_e1614.x * -0.7373688f) - (_e1614.y * 0.6754903f)), ((_e1614.x * 0.6754903f) + (_e1614.y * -0.7373688f)));
                                            phi_39806_ = (_e1616 + _e1628);
                                            phi_39805_ = (_e1618 + (_e1628 * _e1638));
                                            phi_39804_ = (_e1620 + 1i);
                                        }
                                    }
                                    let _e1653 = local_60;
                                    let _e1655 = local_61;
                                    phi_39807_ = (_e1653 / _e1655);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1660 = global.member_22[2u];
                                        let _e1661 = i32(_e1660);
                                        if (_e1661 <= 0i) {
                                            let _e1665 = clamp(_e1582, _e1594.xy, _e1594.zw);
                                            let _e1670 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1665.x, _e1665.y, _e1579).xy, _e1579);
                                            phi_39803_ = _e1670;
                                            break;
                                        }
                                        let _e1672 = ((_e1582 / _e1585) + vec2<f32>(0.5f, 0.5f));
                                        let _e1673 = floor(_e1672);
                                        let _e1674 = (_e1672 - _e1673);
                                        let _e1676 = (_e1661 == 1i);
                                        if _e1676 {
                                            let _e1677 = (_e1674 * 2f);
                                            local_47[0i] = (vec2<f32>(3f, 3f) - _e1677);
                                            local_47[1i] = (vec2<f32>(1f, 1f) + _e1677);
                                            let _e1683 = local_47[0i];
                                            local_48[0i] = (((vec2<f32>(2f, 2f) - _e1674) / _e1683) - vec2<f32>(1f, 1f));
                                            let _e1687 = local_47[1i];
                                            local_48[1i] = ((_e1674 / _e1687) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1691 = (_e1674 * 3f);
                                            local_47[0i] = (vec2<f32>(4f, 4f) - _e1691);
                                            local_47[1i] = vec2<f32>(7f, 7f);
                                            local_47[2i] = (vec2<f32>(1f, 1f) + _e1691);
                                            let _e1699 = local_47[0i];
                                            local_48[0i] = (((vec2<f32>(3f, 3f) - (_e1674 * 2f)) / _e1699) - vec2<f32>(2f, 2f));
                                            let _e1704 = local_47[1i];
                                            local_48[1i] = ((vec2<f32>(3f, 3f) + _e1674) / _e1704);
                                            let _e1707 = local_47[2i];
                                            local_48[2i] = ((_e1674 / _e1707) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1712 = select(3i, 2i, _e1676);
                                        phi_39796_ = 0f;
                                        phi_39793_ = 0i;
                                        loop {
                                            let _e1714 = phi_39796_;
                                            let _e1716 = phi_39793_;
                                            local_62 = _e1714;
                                            if (_e1716 < _e1712) {
                                                phi_39802_ = _e1714;
                                                phi_39799_ = 0i;
                                                loop {
                                                    let _e1719 = phi_39802_;
                                                    let _e1721 = phi_39799_;
                                                    local_133 = _e1719;
                                                    if (_e1721 < _e1712) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1725 = local_48[_e1721][0u];
                                                        let _e1728 = local_48[_e1716][1u];
                                                        let _e1734 = clamp((_e1585 * ((_e1673 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1725, _e1728))), _e1594.xy, _e1594.zw);
                                                        let _e1737 = local_47[_e1721][0u];
                                                        let _e1740 = local_47[_e1716][1u];
                                                        let _e1746 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1734.x, _e1734.y, _e1579).xy, _e1579);
                                                        phi_39802_ = (_e1719 + ((_e1737 * _e1740) * _e1746));
                                                        phi_39799_ = (_e1721 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e14856 = local_133;
                                                phi_39796_ = _e14856;
                                                phi_39793_ = (_e1716 + 1i);
                                            }
                                        }
                                        let _e1752 = local_62;
                                        phi_39803_ = (_e1752 * select(0.0069444445f, 0.0625f, _e1676));
                                        break;
                                    }
                                }
                                let _e1755 = phi_39803_;
                                phi_39807_ = _e1755;
                                break;
                            }
                        }
                        let _e1757 = phi_39807_;
                        phi_39809_ = _e1757;
                        break;
                    }
                }
                let _e1759 = phi_39809_;
                local_49 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1761 = local_63;
                let _e1763 = local_49[_e1761];
                let _e1766 = local_64;
                let _e1768 = global.member_17[_e1766];
                phi_39864_ = _e1759;
                phi_39861_ = _e1763;
                if (_e1457 > _e1768) {
                    let _e1772 = ((_e1457 - _e1768) / (_e1473 - _e1768));
                    let _e1774 = local_65;
                    let _e1775 = (_e1774 + 1i);
                    if (_e1775 < _e1449) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1779 = local_66;
                                if _e1779 {
                                    let _e1782 = global.member_22[2u];
                                    phi_39820_ = _e1782;
                                    break;
                                }
                                let _e1785 = global.member_14[0i];
                                let _e1788 = global.member_14[_e1775];
                                let _e1808 = global.member_25[3u];
                                phi_39820_ = max((_e1808 * (length(vec3<f32>(_e1788[0].x, _e1788[1].x, _e1788[2].x)) / length(vec3<f32>(_e1785[0].x, _e1785[1].x, _e1785[2].x)))), min(_e1808, 1f));
                                break;
                            }
                        }
                        let _e1813 = phi_39820_;
                        let _e1816 = global.member_18[_e1775];
                        let _e1821 = (_e1429 + (_e1436 * (_e1816 * (1f + (_e1813 * _e1479)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1825 = global.member_14[_e1775];
                                let _e1830 = (_e1825 * vec4<f32>(_e1821.x, _e1821.y, _e1821.z, 1f));
                                let _e1832 = (_e1830.x < 0f);
                                phi_9881_ = _e1832;
                                if !(_e1832) {
                                    phi_9881_ = (_e1830.x > 1f);
                                }
                                let _e1836 = phi_9881_;
                                phi_9888_ = _e1836;
                                if !(_e1836) {
                                    phi_9888_ = (_e1830.y < 0f);
                                }
                                let _e1841 = phi_9888_;
                                phi_9895_ = _e1841;
                                if !(_e1841) {
                                    phi_9895_ = (_e1830.y > 1f);
                                }
                                let _e1846 = phi_9895_;
                                if _e1846 {
                                    phi_39839_ = 1f;
                                    break;
                                }
                                let _e1854 = global.member_23;
                                let _e1855 = _e1854.xy;
                                let _e1856 = (vec2<f32>(f32((_e1775 & 1i)), f32((_e1775 >> bitcast<u32>(1i)))) * _e1855);
                                let _e1861 = global.member_19[_e1775];
                                let _e1862 = (min(_e1830.z, 1f) - _e1861);
                                let _e1865 = (_e1856 + (_e1830.xy * _e1855));
                                let _e1867 = global.member_22;
                                let _e1868 = _e1867.xy;
                                let _e1869 = (_e1868 * 0.5f);
                                let _e1870 = (_e1856 + _e1869);
                                let _e1872 = ((_e1856 + _e1855) - _e1869);
                                let _e1877 = vec4<f32>(_e1870.x, _e1870.y, _e1872.x, _e1872.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1880 = local_67;
                                        let _e1881 = i32(_e1880);
                                        if (_e1881 > 0i) {
                                            let _e1884 = global_3;
                                            let _e1890 = (fract((52.982918f * fract(dot(_e1884.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_39838_ = vec2<f32>(cos(_e1890), sin(_e1890));
                                            phi_39836_ = 0f;
                                            phi_39835_ = 0f;
                                            phi_39834_ = 0i;
                                            loop {
                                                let _e1897 = phi_39838_;
                                                let _e1899 = phi_39836_;
                                                let _e1901 = phi_39835_;
                                                let _e1903 = phi_39834_;
                                                local_68 = _e1901;
                                                local_69 = _e1899;
                                                if (_e1903 < _e1881) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1907 = ((f32(_e1903) + 0.5f) * (1f / f32(_e1881)));
                                                    let _e1911 = (1f - (0.5f * _e1907));
                                                    let _e1916 = clamp((_e1865 + ((_e1897 * sqrt(_e1907)) * (_e1868 * _e1813))), _e1877.xy, _e1877.zw);
                                                    let _e1921 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1916.x, _e1916.y, _e1862).xy, _e1862);
                                                    phi_39838_ = vec2<f32>(((_e1897.x * -0.7373688f) - (_e1897.y * 0.6754903f)), ((_e1897.x * 0.6754903f) + (_e1897.y * -0.7373688f)));
                                                    phi_39836_ = (_e1899 + _e1911);
                                                    phi_39835_ = (_e1901 + (_e1911 * _e1921));
                                                    phi_39834_ = (_e1903 + 1i);
                                                }
                                            }
                                            let _e1936 = local_68;
                                            let _e1938 = local_69;
                                            phi_39837_ = (_e1936 / _e1938);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1943 = global.member_22[2u];
                                                let _e1944 = i32(_e1943);
                                                if (_e1944 <= 0i) {
                                                    let _e1948 = clamp(_e1865, _e1877.xy, _e1877.zw);
                                                    let _e1953 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1948.x, _e1948.y, _e1862).xy, _e1862);
                                                    phi_39833_ = _e1953;
                                                    break;
                                                }
                                                let _e1955 = ((_e1865 / _e1868) + vec2<f32>(0.5f, 0.5f));
                                                let _e1956 = floor(_e1955);
                                                let _e1957 = (_e1955 - _e1956);
                                                let _e1959 = (_e1944 == 1i);
                                                if _e1959 {
                                                    let _e1960 = (_e1957 * 2f);
                                                    local_45[0i] = (vec2<f32>(3f, 3f) - _e1960);
                                                    local_45[1i] = (vec2<f32>(1f, 1f) + _e1960);
                                                    let _e1966 = local_45[0i];
                                                    local_46[0i] = (((vec2<f32>(2f, 2f) - _e1957) / _e1966) - vec2<f32>(1f, 1f));
                                                    let _e1970 = local_45[1i];
                                                    local_46[1i] = ((_e1957 / _e1970) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1974 = (_e1957 * 3f);
                                                    local_45[0i] = (vec2<f32>(4f, 4f) - _e1974);
                                                    local_45[1i] = vec2<f32>(7f, 7f);
                                                    local_45[2i] = (vec2<f32>(1f, 1f) + _e1974);
                                                    let _e1982 = local_45[0i];
                                                    local_46[0i] = (((vec2<f32>(3f, 3f) - (_e1957 * 2f)) / _e1982) - vec2<f32>(2f, 2f));
                                                    let _e1987 = local_45[1i];
                                                    local_46[1i] = ((vec2<f32>(3f, 3f) + _e1957) / _e1987);
                                                    let _e1990 = local_45[2i];
                                                    local_46[2i] = ((_e1957 / _e1990) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1995 = select(3i, 2i, _e1959);
                                                phi_39826_ = 0f;
                                                phi_39823_ = 0i;
                                                loop {
                                                    let _e1997 = phi_39826_;
                                                    let _e1999 = phi_39823_;
                                                    local_70 = _e1997;
                                                    if (_e1999 < _e1995) {
                                                        phi_39832_ = _e1997;
                                                        phi_39829_ = 0i;
                                                        loop {
                                                            let _e2002 = phi_39832_;
                                                            let _e2004 = phi_39829_;
                                                            local_134 = _e2002;
                                                            if (_e2004 < _e1995) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2008 = local_46[_e2004][0u];
                                                                let _e2011 = local_46[_e1999][1u];
                                                                let _e2017 = clamp((_e1868 * ((_e1956 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2008, _e2011))), _e1877.xy, _e1877.zw);
                                                                let _e2020 = local_45[_e2004][0u];
                                                                let _e2023 = local_45[_e1999][1u];
                                                                let _e2029 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2017.x, _e2017.y, _e1862).xy, _e1862);
                                                                phi_39832_ = (_e2002 + ((_e2020 * _e2023) * _e2029));
                                                                phi_39829_ = (_e2004 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e14881 = local_134;
                                                        phi_39826_ = _e14881;
                                                        phi_39823_ = (_e1999 + 1i);
                                                    }
                                                }
                                                let _e2035 = local_70;
                                                phi_39833_ = (_e2035 * select(0.0069444445f, 0.0625f, _e1959));
                                                break;
                                            }
                                        }
                                        let _e2038 = phi_39833_;
                                        phi_39837_ = _e2038;
                                        break;
                                    }
                                }
                                let _e2040 = phi_39837_;
                                phi_39839_ = _e2040;
                                break;
                            }
                        }
                        let _e2042 = phi_39839_;
                        local_50 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2045 = local_50[_e1775];
                        phi_39865_ = mix(_e1759, _e2042, _e1772);
                        phi_39862_ = mix(_e1763, _e2045, vec3(_e1772));
                    } else {
                        phi_39865_ = mix(_e1759, 1f, _e1772);
                        phi_39862_ = _e1763;
                    }
                    let _e2050 = phi_39865_;
                    let _e2052 = phi_39862_;
                    phi_39864_ = _e2050;
                    phi_39861_ = _e2052;
                }
                let _e2054 = phi_39864_;
                let _e2056 = phi_39861_;
                let _e2059 = global.member_22[3u];
                phi_39867_ = select(vec3<f32>(1f, 1f, 1f), _e2056, vec3((_e2059 > 0.5f)));
                phi_39866_ = _e2054;
                break;
            }
        }
        let _e2064 = phi_39867_;
        let _e2066 = phi_39866_;
        phi_40600_ = _e2066;
        phi_40537_ = (_e1049 * _e2064);
    }
    let _e2069 = phi_40600_;
    let _e2071 = phi_40537_;
    let _e2073 = global.member_5;
    let _e2077 = global.member_4[3u];
    let _e2078 = (_e2073.xyz * _e2077);
    if (_e1054 > 0.5f) {
        phi_40254_ = 1f;
    } else {
        let _e2082 = global_9.member_4[3u];
        if _e450 {
            phi_40165_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e600.x > 0f) {
                let _e2087 = textureSampleGrad(global_29, global_6, _e598, _e596.xy, _e596.zw);
                phi_40165_ = (_e2087 * _e600.x);
            }
            let _e2090 = phi_40165_;
            phi_40251_ = _e2090;
            if (_e600.y > 0f) {
                let _e2095 = textureSampleGrad(global_29, global_6, _e594, _e592.xy, _e592.zw);
                phi_40251_ = (_e2090 + (_e2095 * _e600.y));
            }
            let _e2099 = phi_40251_;
            phi_40252_ = _e2099;
            if (_e600.z > 0f) {
                let _e2104 = textureSampleGrad(global_29, global_6, _e590, _e588.xy, _e588.zw);
                phi_40252_ = (_e2099 + (_e2104 * _e600.z));
            }
            let _e2108 = phi_40252_;
            phi_40253_ = _e2108;
        } else {
            let _e2109 = textureSample(global_29, global_6, _e446);
            phi_40253_ = _e2109;
        }
        let _e2111 = phi_40253_;
        phi_40254_ = (1f + (_e2082 * (_e2111.x - 1f)));
    }
    let _e2117 = phi_40254_;
    phi_40352_ = _e2117;
    if _e1055 {
        let _e2120 = global_9.member_4[3u];
        if _e450 {
            phi_40279_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e600.x > 0f) {
                let _e2125 = textureSampleGrad(global_31, global_6, _e598, _e596.xy, _e596.zw);
                phi_40279_ = (_e2125 * _e600.x);
            }
            let _e2128 = phi_40279_;
            phi_40291_ = _e2128;
            if (_e600.y > 0f) {
                let _e2133 = textureSampleGrad(global_31, global_6, _e594, _e592.xy, _e592.zw);
                phi_40291_ = (_e2128 + (_e2133 * _e600.y));
            }
            let _e2137 = phi_40291_;
            phi_40292_ = _e2137;
            if (_e600.z > 0f) {
                let _e2142 = textureSampleGrad(global_31, global_6, _e590, _e588.xy, _e588.zw);
                phi_40292_ = (_e2137 + (_e2142 * _e600.z));
            }
            let _e2146 = phi_40292_;
            phi_40293_ = _e2146;
        } else {
            let _e2147 = textureSample(global_31, global_6, _e446);
            phi_40293_ = _e2147;
        }
        let _e2149 = phi_40293_;
        phi_40352_ = ((1f + (_e2120 * (_e2149.x - 1f))) * _e1098.w);
    }
    let _e2157 = phi_40352_;
    let _e2159 = global_11[3u];
    let _e2160 = abs(_e2159);
    phi_40614_ = _e2157;
    if (_e2160 > 0f) {
        phi_40614_ = (_e2157 * min(_e2160, 1f));
    }
    let _e2165 = phi_40614_;
    if !(_e1406) {
        let _e2167 = dot(_e1421, _e1425);
        let _e2174 = global_9.member_1[3u];
        let _e2178 = global_9.member_1[2u];
        let _e2185 = global.member_29[0u];
        let _e2186 = (_e2185 > 0.5f);
        if _e2186 {
            let _e2188 = global.member_29;
            let _e2195 = ((_e2188.z * _e1421.x) - (_e2188.w * _e1421.z));
            let _e2199 = ((_e2188.w * _e1421.x) + (_e2188.z * _e1421.z));
            let _e2203 = (1.092548f * _e2195);
            local_44 = array<f32, 9>(0.282095f, (0.488603f * _e1421.y), (0.488603f * _e2199), (0.488603f * _e2195), (_e2203 * _e1421.y), ((1.092548f * _e1421.y) * _e2199), (0.315392f * (((3f * _e2199) * _e2199) - 1f)), (_e2203 * _e2199), (0.546274f * ((_e2195 * _e2195) - (_e1421.y * _e1421.y))));
            phi_41715_ = vec3<f32>(0f, 0f, 0f);
            phi_41714_ = 0i;
            loop {
                let _e2218 = phi_41715_;
                let _e2220 = phi_41714_;
                local_71 = _e2218;
                if (_e2220 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2224 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2220, 0i)), 0i);
                    let _e2227 = local_44[_e2220];
                    phi_41715_ = (_e2218 + (_e2224.xyz * _e2227));
                    phi_41714_ = (_e2220 + 1i);
                }
            }
            let _e2232 = local_71;
            let _e2236 = global.member_29[1u];
            phi_41716_ = (max(_e2232, vec3<f32>(0f, 0f, 0f)) * _e2236);
        } else {
            let _e2239 = global.member_9;
            let _e2242 = global.member_8;
            let _e2251 = global.member_8[3u];
            phi_41716_ = (mix(_e2239.xyz, _e2242.xyz, vec3(((_e1421.y * 0.5f) + 0.5f))) * _e2251);
        }
        let _e2254 = phi_41716_;
        let _e2260 = ((_e2071 * ((_e2254 * _e2165) + ((_e2078 * max(_e2167, 0f)) * _e2069))) + ((_e2078 * ((pow(max(dot(_e1421, _e1433), 0f), _e2174) * _e2178) * step(0f, _e2167))) * _e2069));
        let _e2263 = global.member_34[1u];
        phi_41743_ = _e2260;
        if (_e2263 > 0.5f) {
            if _e2186 {
                let _e2266 = global.member_29;
                let _e2273 = ((_e2266.z * _e1421.x) - (_e2266.w * _e1421.z));
                let _e2277 = ((_e2266.w * _e1421.x) + (_e2266.z * _e1421.z));
                let _e2281 = (1.092548f * _e2273);
                local_43 = array<f32, 9>(0.282095f, (0.488603f * _e1421.y), (0.488603f * _e2277), (0.488603f * _e2273), (_e2281 * _e1421.y), ((1.092548f * _e1421.y) * _e2277), (0.315392f * (((3f * _e2277) * _e2277) - 1f)), (_e2281 * _e2277), (0.546274f * ((_e2273 * _e2273) - (_e1421.y * _e1421.y))));
                phi_41726_ = vec3<f32>(0f, 0f, 0f);
                phi_41725_ = 0i;
                loop {
                    let _e2296 = phi_41726_;
                    let _e2298 = phi_41725_;
                    local_72 = _e2296;
                    if (_e2298 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2302 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2298, 0i)), 0i);
                        let _e2305 = local_43[_e2298];
                        phi_41726_ = (_e2296 + (_e2302.xyz * _e2305));
                        phi_41725_ = (_e2298 + 1i);
                    }
                }
                let _e2310 = local_72;
                let _e2314 = global.member_29[1u];
                phi_41727_ = (max(_e2310, vec3<f32>(0f, 0f, 0f)) * _e2314);
            } else {
                let _e2317 = global.member_9;
                let _e2320 = global.member_8;
                let _e2329 = global.member_8[3u];
                phi_41727_ = (mix(_e2317.xyz, _e2320.xyz, vec3(((_e1421.y * 0.5f) + 0.5f))) * _e2329);
            }
            let _e2332 = phi_41727_;
            let _e2336 = global.member_34[0u];
            phi_41733_ = _e2332;
            phi_41732_ = 0i;
            loop {
                let _e2339 = phi_41733_;
                let _e2341 = phi_41732_;
                local_73 = _e2339;
                if (_e2341 < i32(_e2263)) {
                    let _e2344 = (8i * (i32(_e2336) + _e2341));
                    let _e2348 = global_4.member[(_e2344 + 3i)];
                    let _e2349 = bitcast<vec4<f32>>(_e2348);
                    let _e2352 = global_4.member[_e2344];
                    let _e2353 = bitcast<vec4<f32>>(_e2352);
                    let _e2357 = global_4.member[(_e2344 + 1i)];
                    let _e2358 = bitcast<vec4<f32>>(_e2357);
                    let _e2362 = global_4.member[(_e2344 + 2i)];
                    let _e2363 = bitcast<vec4<f32>>(_e2362);
                    let _e2364 = _e2353.xyz;
                    let _e2368 = _e2358.xyz;
                    let _e2372 = _e2363.xyz;
                    let _e2376 = vec3<f32>((dot(_e2364, _e1429) + _e2353.w), (dot(_e2368, _e1429) + _e2358.w), (dot(_e2372, _e1429) + _e2363.w));
                    let _e2377 = _e2349.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2381 = (_e2377 - abs(_e2376));
                            let _e2386 = min(_e2381.x, min(_e2381.y, _e2381.z));
                            if (_e2386 <= 0f) {
                                phi_42829_ = 0f;
                                break;
                            }
                            if (_e2349.w <= 0f) {
                                phi_42829_ = 1f;
                                break;
                            }
                            let _e2390 = min((_e2386 / _e2349.w), 1f);
                            phi_42829_ = ((_e2390 * _e2390) * (3f - (2f * _e2390)));
                            break;
                        }
                    }
                    let _e2396 = phi_42829_;
                    if (_e2396 <= 0f) {
                        phi_42983_ = _e2339;
                        continue;
                    }
                    let _e2401 = global_4.member[(_e2344 + 4i)];
                    let _e2403 = bitcast<vec4<f32>>(_e2401).xyz;
                    let _e2407 = global_4.member[(_e2344 + 5i)];
                    let _e2408 = bitcast<vec4<f32>>(_e2407);
                    let _e2413 = global_4.member[(_e2344 + 6i)][0u];
                    let _e2414 = bitcast<i32>(_e2413);
                    let _e2415 = dot(_e2364, _e1421);
                    let _e2416 = dot(_e2368, _e1421);
                    let _e2417 = dot(_e2372, _e1421);
                    let _e2418 = vec3<f32>(_e2415, _e2416, _e2417);
                    let _e2424 = ((_e1429 + (_e1421 * _e2408.x)) + (_e1431 * _e2408.y));
                    let _e2439 = clamp(((((vec3<f32>((dot(_e2364, _e2424) + _e2353.w), (dot(_e2368, _e2424) + _e2358.w), (dot(_e2372, _e2424) + _e2363.w)) + _e2377) / max((_e2377 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2403) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2403 - vec3<f32>(1f, 1f, 1f)));
                    let _e2440 = vec3<i32>(_e2403);
                    let _e2444 = min(vec3<i32>(_e2439), max((_e2440 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2446 = (_e2439 - vec3<f32>(_e2444));
                    let _e2447 = (0.488603f * _e2416);
                    let _e2448 = (0.488603f * _e2417);
                    let _e2449 = (0.488603f * _e2415);
                    let _e2450 = (1.092548f * _e2415);
                    let _e2451 = (_e2450 * _e2416);
                    let _e2453 = ((1.092548f * _e2416) * _e2417);
                    let _e2457 = (0.315392f * (((3f * _e2417) * _e2417) - 1f));
                    let _e2458 = (_e2450 * _e2417);
                    let _e2462 = (0.546274f * ((_e2415 * _e2415) - (_e2416 * _e2416)));
                    let _e2463 = (_e2440 - vec3<i32>(1i, 1i, 1i));
                    let _e2464 = min(_e2444, _e2463);
                    let _e2475 = (_e2414 + ((_e2464.x + (_e2440.x * (_e2464.y + (_e2440.y * _e2464.z)))) * 4i));
                    let _e2476 = (vec3<f32>(1f, 1f, 1f) - _e2446);
                    let _e2483 = ((((((vec3<f32>(_e2464) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2403) * _e2377) * 2f) - _e2377) - _e2376);
                    let _e2489 = (dot((_e2483 * inverseSqrt(max(dot(_e2483, _e2483), 0.0000000001f))), _e2418) + 1f);
                    let _e2492 = (_e2476.x * _e2476.y);
                    let _e2499 = (_e2475 + 3i);
                    let _e2503 = global_4.member[_e2499][1u];
                    let _e2508 = (((_e2492 * _e2476.z) * ((0.25f * (_e2489 * _e2489)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2503).y > 0.5f)));
                    let _e2511 = global_4.member[_e2475];
                    let _e2515 = global_4.member[(_e2475 + 1i)];
                    let _e2519 = global_4.member[(_e2475 + 2i)];
                    let _e2522 = global_4.member[_e2499];
                    let _e2524 = unpack2x16float(_e2511.x);
                    let _e2526 = unpack2x16float(_e2511.y);
                    let _e2528 = unpack2x16float(_e2511.z);
                    let _e2530 = unpack2x16float(_e2511.w);
                    let _e2532 = unpack2x16float(_e2515.x);
                    let _e2534 = unpack2x16float(_e2515.y);
                    let _e2536 = unpack2x16float(_e2515.z);
                    let _e2538 = unpack2x16float(_e2515.w);
                    let _e2540 = unpack2x16float(_e2519.x);
                    let _e2542 = unpack2x16float(_e2519.y);
                    let _e2544 = unpack2x16float(_e2519.z);
                    let _e2546 = unpack2x16float(_e2519.w);
                    let _e2548 = unpack2x16float(_e2522.x);
                    let _e2604 = ((((((((((vec3<f32>(_e2524.x, _e2524.y, _e2526.x) * 0.282095f) + (vec3<f32>(_e2526.y, _e2528.x, _e2528.y) * _e2447)) + (vec3<f32>(_e2530.x, _e2530.y, _e2532.x) * _e2448)) + (vec3<f32>(_e2532.y, _e2534.x, _e2534.y) * _e2449)) + (vec3<f32>(_e2536.x, _e2536.y, _e2538.x) * _e2451)) + (vec3<f32>(_e2538.y, _e2540.x, _e2540.y) * _e2453)) + (vec3<f32>(_e2542.x, _e2542.y, _e2544.x) * _e2457)) + (vec3<f32>(_e2544.y, _e2546.x, _e2546.y) * _e2458)) + (vec3<f32>(_e2548.x, _e2548.y, unpack2x16float(_e2522.y).x) * _e2462)) * _e2508);
                    let _e2610 = min((_e2444 + vec3<i32>(1i, 0i, 0i)), _e2463);
                    let _e2619 = (_e2414 + ((_e2610.x + (_e2440.x * (_e2610.y + (_e2440.y * _e2610.z)))) * 4i));
                    let _e2626 = ((((((vec3<f32>(_e2610) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2403) * _e2377) * 2f) - _e2377) - _e2376);
                    let _e2632 = (dot((_e2626 * inverseSqrt(max(dot(_e2626, _e2626), 0.0000000001f))), _e2418) + 1f);
                    let _e2634 = (_e2446.x * _e2476.y);
                    let _e2640 = (_e2619 + 3i);
                    let _e2644 = global_4.member[_e2640][1u];
                    let _e2649 = (((_e2634 * _e2476.z) * ((0.25f * (_e2632 * _e2632)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2644).y > 0.5f)));
                    let _e2652 = global_4.member[_e2619];
                    let _e2656 = global_4.member[(_e2619 + 1i)];
                    let _e2660 = global_4.member[(_e2619 + 2i)];
                    let _e2663 = global_4.member[_e2640];
                    let _e2665 = unpack2x16float(_e2652.x);
                    let _e2667 = unpack2x16float(_e2652.y);
                    let _e2669 = unpack2x16float(_e2652.z);
                    let _e2671 = unpack2x16float(_e2652.w);
                    let _e2673 = unpack2x16float(_e2656.x);
                    let _e2675 = unpack2x16float(_e2656.y);
                    let _e2677 = unpack2x16float(_e2656.z);
                    let _e2679 = unpack2x16float(_e2656.w);
                    let _e2681 = unpack2x16float(_e2660.x);
                    let _e2683 = unpack2x16float(_e2660.y);
                    let _e2685 = unpack2x16float(_e2660.z);
                    let _e2687 = unpack2x16float(_e2660.w);
                    let _e2689 = unpack2x16float(_e2663.x);
                    let _e2745 = ((((((((((vec3<f32>(_e2665.x, _e2665.y, _e2667.x) * 0.282095f) + (vec3<f32>(_e2667.y, _e2669.x, _e2669.y) * _e2447)) + (vec3<f32>(_e2671.x, _e2671.y, _e2673.x) * _e2448)) + (vec3<f32>(_e2673.y, _e2675.x, _e2675.y) * _e2449)) + (vec3<f32>(_e2677.x, _e2677.y, _e2679.x) * _e2451)) + (vec3<f32>(_e2679.y, _e2681.x, _e2681.y) * _e2453)) + (vec3<f32>(_e2683.x, _e2683.y, _e2685.x) * _e2457)) + (vec3<f32>(_e2685.y, _e2687.x, _e2687.y) * _e2458)) + (vec3<f32>(_e2689.x, _e2689.y, unpack2x16float(_e2663.y).x) * _e2462)) * _e2649);
                    let _e2752 = min((_e2444 + vec3<i32>(0i, 1i, 0i)), _e2463);
                    let _e2761 = (_e2414 + ((_e2752.x + (_e2440.x * (_e2752.y + (_e2440.y * _e2752.z)))) * 4i));
                    let _e2768 = ((((((vec3<f32>(_e2752) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2403) * _e2377) * 2f) - _e2377) - _e2376);
                    let _e2774 = (dot((_e2768 * inverseSqrt(max(dot(_e2768, _e2768), 0.0000000001f))), _e2418) + 1f);
                    let _e2776 = (_e2476.x * _e2446.y);
                    let _e2782 = (_e2761 + 3i);
                    let _e2786 = global_4.member[_e2782][1u];
                    let _e2791 = (((_e2776 * _e2476.z) * ((0.25f * (_e2774 * _e2774)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2786).y > 0.5f)));
                    let _e2794 = global_4.member[_e2761];
                    let _e2798 = global_4.member[(_e2761 + 1i)];
                    let _e2802 = global_4.member[(_e2761 + 2i)];
                    let _e2805 = global_4.member[_e2782];
                    let _e2807 = unpack2x16float(_e2794.x);
                    let _e2809 = unpack2x16float(_e2794.y);
                    let _e2811 = unpack2x16float(_e2794.z);
                    let _e2813 = unpack2x16float(_e2794.w);
                    let _e2815 = unpack2x16float(_e2798.x);
                    let _e2817 = unpack2x16float(_e2798.y);
                    let _e2819 = unpack2x16float(_e2798.z);
                    let _e2821 = unpack2x16float(_e2798.w);
                    let _e2823 = unpack2x16float(_e2802.x);
                    let _e2825 = unpack2x16float(_e2802.y);
                    let _e2827 = unpack2x16float(_e2802.z);
                    let _e2829 = unpack2x16float(_e2802.w);
                    let _e2831 = unpack2x16float(_e2805.x);
                    let _e2887 = ((((((((((vec3<f32>(_e2807.x, _e2807.y, _e2809.x) * 0.282095f) + (vec3<f32>(_e2809.y, _e2811.x, _e2811.y) * _e2447)) + (vec3<f32>(_e2813.x, _e2813.y, _e2815.x) * _e2448)) + (vec3<f32>(_e2815.y, _e2817.x, _e2817.y) * _e2449)) + (vec3<f32>(_e2819.x, _e2819.y, _e2821.x) * _e2451)) + (vec3<f32>(_e2821.y, _e2823.x, _e2823.y) * _e2453)) + (vec3<f32>(_e2825.x, _e2825.y, _e2827.x) * _e2457)) + (vec3<f32>(_e2827.y, _e2829.x, _e2829.y) * _e2458)) + (vec3<f32>(_e2831.x, _e2831.y, unpack2x16float(_e2805.y).x) * _e2462)) * _e2791);
                    let _e2894 = min((_e2444 + vec3<i32>(1i, 1i, 0i)), _e2463);
                    let _e2903 = (_e2414 + ((_e2894.x + (_e2440.x * (_e2894.y + (_e2440.y * _e2894.z)))) * 4i));
                    let _e2910 = ((((((vec3<f32>(_e2894) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2403) * _e2377) * 2f) - _e2377) - _e2376);
                    let _e2916 = (dot((_e2910 * inverseSqrt(max(dot(_e2910, _e2910), 0.0000000001f))), _e2418) + 1f);
                    let _e2917 = (_e2446.x * _e2446.y);
                    let _e2923 = (_e2903 + 3i);
                    let _e2927 = global_4.member[_e2923][1u];
                    let _e2932 = (((_e2917 * _e2476.z) * ((0.25f * (_e2916 * _e2916)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2927).y > 0.5f)));
                    let _e2935 = global_4.member[_e2903];
                    let _e2939 = global_4.member[(_e2903 + 1i)];
                    let _e2943 = global_4.member[(_e2903 + 2i)];
                    let _e2946 = global_4.member[_e2923];
                    let _e2948 = unpack2x16float(_e2935.x);
                    let _e2950 = unpack2x16float(_e2935.y);
                    let _e2952 = unpack2x16float(_e2935.z);
                    let _e2954 = unpack2x16float(_e2935.w);
                    let _e2956 = unpack2x16float(_e2939.x);
                    let _e2958 = unpack2x16float(_e2939.y);
                    let _e2960 = unpack2x16float(_e2939.z);
                    let _e2962 = unpack2x16float(_e2939.w);
                    let _e2964 = unpack2x16float(_e2943.x);
                    let _e2966 = unpack2x16float(_e2943.y);
                    let _e2968 = unpack2x16float(_e2943.z);
                    let _e2970 = unpack2x16float(_e2943.w);
                    let _e2972 = unpack2x16float(_e2946.x);
                    let _e3028 = ((((((((((vec3<f32>(_e2948.x, _e2948.y, _e2950.x) * 0.282095f) + (vec3<f32>(_e2950.y, _e2952.x, _e2952.y) * _e2447)) + (vec3<f32>(_e2954.x, _e2954.y, _e2956.x) * _e2448)) + (vec3<f32>(_e2956.y, _e2958.x, _e2958.y) * _e2449)) + (vec3<f32>(_e2960.x, _e2960.y, _e2962.x) * _e2451)) + (vec3<f32>(_e2962.y, _e2964.x, _e2964.y) * _e2453)) + (vec3<f32>(_e2966.x, _e2966.y, _e2968.x) * _e2457)) + (vec3<f32>(_e2968.y, _e2970.x, _e2970.y) * _e2458)) + (vec3<f32>(_e2972.x, _e2972.y, unpack2x16float(_e2946.y).x) * _e2462)) * _e2932);
                    let _e3035 = min((_e2444 + vec3<i32>(0i, 0i, 1i)), _e2463);
                    let _e3044 = (_e2414 + ((_e3035.x + (_e2440.x * (_e3035.y + (_e2440.y * _e3035.z)))) * 4i));
                    let _e3051 = ((((((vec3<f32>(_e3035) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2403) * _e2377) * 2f) - _e2377) - _e2376);
                    let _e3057 = (dot((_e3051 * inverseSqrt(max(dot(_e3051, _e3051), 0.0000000001f))), _e2418) + 1f);
                    let _e3064 = (_e3044 + 3i);
                    let _e3068 = global_4.member[_e3064][1u];
                    let _e3073 = (((_e2492 * _e2446.z) * ((0.25f * (_e3057 * _e3057)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3068).y > 0.5f)));
                    let _e3076 = global_4.member[_e3044];
                    let _e3080 = global_4.member[(_e3044 + 1i)];
                    let _e3084 = global_4.member[(_e3044 + 2i)];
                    let _e3087 = global_4.member[_e3064];
                    let _e3089 = unpack2x16float(_e3076.x);
                    let _e3091 = unpack2x16float(_e3076.y);
                    let _e3093 = unpack2x16float(_e3076.z);
                    let _e3095 = unpack2x16float(_e3076.w);
                    let _e3097 = unpack2x16float(_e3080.x);
                    let _e3099 = unpack2x16float(_e3080.y);
                    let _e3101 = unpack2x16float(_e3080.z);
                    let _e3103 = unpack2x16float(_e3080.w);
                    let _e3105 = unpack2x16float(_e3084.x);
                    let _e3107 = unpack2x16float(_e3084.y);
                    let _e3109 = unpack2x16float(_e3084.z);
                    let _e3111 = unpack2x16float(_e3084.w);
                    let _e3113 = unpack2x16float(_e3087.x);
                    let _e3169 = ((((((((((vec3<f32>(_e3089.x, _e3089.y, _e3091.x) * 0.282095f) + (vec3<f32>(_e3091.y, _e3093.x, _e3093.y) * _e2447)) + (vec3<f32>(_e3095.x, _e3095.y, _e3097.x) * _e2448)) + (vec3<f32>(_e3097.y, _e3099.x, _e3099.y) * _e2449)) + (vec3<f32>(_e3101.x, _e3101.y, _e3103.x) * _e2451)) + (vec3<f32>(_e3103.y, _e3105.x, _e3105.y) * _e2453)) + (vec3<f32>(_e3107.x, _e3107.y, _e3109.x) * _e2457)) + (vec3<f32>(_e3109.y, _e3111.x, _e3111.y) * _e2458)) + (vec3<f32>(_e3113.x, _e3113.y, unpack2x16float(_e3087.y).x) * _e2462)) * _e3073);
                    let _e3176 = min((_e2444 + vec3<i32>(1i, 0i, 1i)), _e2463);
                    let _e3185 = (_e2414 + ((_e3176.x + (_e2440.x * (_e3176.y + (_e2440.y * _e3176.z)))) * 4i));
                    let _e3192 = ((((((vec3<f32>(_e3176) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2403) * _e2377) * 2f) - _e2377) - _e2376);
                    let _e3198 = (dot((_e3192 * inverseSqrt(max(dot(_e3192, _e3192), 0.0000000001f))), _e2418) + 1f);
                    let _e3204 = (_e3185 + 3i);
                    let _e3208 = global_4.member[_e3204][1u];
                    let _e3213 = (((_e2634 * _e2446.z) * ((0.25f * (_e3198 * _e3198)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3208).y > 0.5f)));
                    let _e3216 = global_4.member[_e3185];
                    let _e3220 = global_4.member[(_e3185 + 1i)];
                    let _e3224 = global_4.member[(_e3185 + 2i)];
                    let _e3227 = global_4.member[_e3204];
                    let _e3229 = unpack2x16float(_e3216.x);
                    let _e3231 = unpack2x16float(_e3216.y);
                    let _e3233 = unpack2x16float(_e3216.z);
                    let _e3235 = unpack2x16float(_e3216.w);
                    let _e3237 = unpack2x16float(_e3220.x);
                    let _e3239 = unpack2x16float(_e3220.y);
                    let _e3241 = unpack2x16float(_e3220.z);
                    let _e3243 = unpack2x16float(_e3220.w);
                    let _e3245 = unpack2x16float(_e3224.x);
                    let _e3247 = unpack2x16float(_e3224.y);
                    let _e3249 = unpack2x16float(_e3224.z);
                    let _e3251 = unpack2x16float(_e3224.w);
                    let _e3253 = unpack2x16float(_e3227.x);
                    let _e3309 = ((((((((((vec3<f32>(_e3229.x, _e3229.y, _e3231.x) * 0.282095f) + (vec3<f32>(_e3231.y, _e3233.x, _e3233.y) * _e2447)) + (vec3<f32>(_e3235.x, _e3235.y, _e3237.x) * _e2448)) + (vec3<f32>(_e3237.y, _e3239.x, _e3239.y) * _e2449)) + (vec3<f32>(_e3241.x, _e3241.y, _e3243.x) * _e2451)) + (vec3<f32>(_e3243.y, _e3245.x, _e3245.y) * _e2453)) + (vec3<f32>(_e3247.x, _e3247.y, _e3249.x) * _e2457)) + (vec3<f32>(_e3249.y, _e3251.x, _e3251.y) * _e2458)) + (vec3<f32>(_e3253.x, _e3253.y, unpack2x16float(_e3227.y).x) * _e2462)) * _e3213);
                    let _e3316 = min((_e2444 + vec3<i32>(0i, 1i, 1i)), _e2463);
                    let _e3325 = (_e2414 + ((_e3316.x + (_e2440.x * (_e3316.y + (_e2440.y * _e3316.z)))) * 4i));
                    let _e3332 = ((((((vec3<f32>(_e3316) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2403) * _e2377) * 2f) - _e2377) - _e2376);
                    let _e3338 = (dot((_e3332 * inverseSqrt(max(dot(_e3332, _e3332), 0.0000000001f))), _e2418) + 1f);
                    let _e3344 = (_e3325 + 3i);
                    let _e3348 = global_4.member[_e3344][1u];
                    let _e3353 = (((_e2776 * _e2446.z) * ((0.25f * (_e3338 * _e3338)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3348).y > 0.5f)));
                    let _e3356 = global_4.member[_e3325];
                    let _e3360 = global_4.member[(_e3325 + 1i)];
                    let _e3364 = global_4.member[(_e3325 + 2i)];
                    let _e3367 = global_4.member[_e3344];
                    let _e3369 = unpack2x16float(_e3356.x);
                    let _e3371 = unpack2x16float(_e3356.y);
                    let _e3373 = unpack2x16float(_e3356.z);
                    let _e3375 = unpack2x16float(_e3356.w);
                    let _e3377 = unpack2x16float(_e3360.x);
                    let _e3379 = unpack2x16float(_e3360.y);
                    let _e3381 = unpack2x16float(_e3360.z);
                    let _e3383 = unpack2x16float(_e3360.w);
                    let _e3385 = unpack2x16float(_e3364.x);
                    let _e3387 = unpack2x16float(_e3364.y);
                    let _e3389 = unpack2x16float(_e3364.z);
                    let _e3391 = unpack2x16float(_e3364.w);
                    let _e3393 = unpack2x16float(_e3367.x);
                    let _e3449 = ((((((((((vec3<f32>(_e3369.x, _e3369.y, _e3371.x) * 0.282095f) + (vec3<f32>(_e3371.y, _e3373.x, _e3373.y) * _e2447)) + (vec3<f32>(_e3375.x, _e3375.y, _e3377.x) * _e2448)) + (vec3<f32>(_e3377.y, _e3379.x, _e3379.y) * _e2449)) + (vec3<f32>(_e3381.x, _e3381.y, _e3383.x) * _e2451)) + (vec3<f32>(_e3383.y, _e3385.x, _e3385.y) * _e2453)) + (vec3<f32>(_e3387.x, _e3387.y, _e3389.x) * _e2457)) + (vec3<f32>(_e3389.y, _e3391.x, _e3391.y) * _e2458)) + (vec3<f32>(_e3393.x, _e3393.y, unpack2x16float(_e3367.y).x) * _e2462)) * _e3353);
                    let _e3456 = min((_e2444 + vec3<i32>(1i, 1i, 1i)), _e2463);
                    let _e3465 = (_e2414 + ((_e3456.x + (_e2440.x * (_e3456.y + (_e2440.y * _e3456.z)))) * 4i));
                    let _e3472 = ((((((vec3<f32>(_e3456) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2403) * _e2377) * 2f) - _e2377) - _e2376);
                    let _e3478 = (dot((_e3472 * inverseSqrt(max(dot(_e3472, _e3472), 0.0000000001f))), _e2418) + 1f);
                    let _e3484 = (_e3465 + 3i);
                    let _e3488 = global_4.member[_e3484][1u];
                    let _e3493 = (((_e2917 * _e2446.z) * ((0.25f * (_e3478 * _e3478)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3488).y > 0.5f)));
                    let _e3496 = global_4.member[_e3465];
                    let _e3500 = global_4.member[(_e3465 + 1i)];
                    let _e3504 = global_4.member[(_e3465 + 2i)];
                    let _e3507 = global_4.member[_e3484];
                    let _e3509 = unpack2x16float(_e3496.x);
                    let _e3511 = unpack2x16float(_e3496.y);
                    let _e3513 = unpack2x16float(_e3496.z);
                    let _e3515 = unpack2x16float(_e3496.w);
                    let _e3517 = unpack2x16float(_e3500.x);
                    let _e3519 = unpack2x16float(_e3500.y);
                    let _e3521 = unpack2x16float(_e3500.z);
                    let _e3523 = unpack2x16float(_e3500.w);
                    let _e3525 = unpack2x16float(_e3504.x);
                    let _e3527 = unpack2x16float(_e3504.y);
                    let _e3529 = unpack2x16float(_e3504.z);
                    let _e3531 = unpack2x16float(_e3504.w);
                    let _e3533 = unpack2x16float(_e3507.x);
                    let _e3589 = ((((((((((vec3<f32>(_e3509.x, _e3509.y, _e3511.x) * 0.282095f) + (vec3<f32>(_e3511.y, _e3513.x, _e3513.y) * _e2447)) + (vec3<f32>(_e3515.x, _e3515.y, _e3517.x) * _e2448)) + (vec3<f32>(_e3517.y, _e3519.x, _e3519.y) * _e2449)) + (vec3<f32>(_e3521.x, _e3521.y, _e3523.x) * _e2451)) + (vec3<f32>(_e3523.y, _e3525.x, _e3525.y) * _e2453)) + (vec3<f32>(_e3527.x, _e3527.y, _e3529.x) * _e2457)) + (vec3<f32>(_e3529.y, _e3531.x, _e3531.y) * _e2458)) + (vec3<f32>(_e3533.x, _e3533.y, unpack2x16float(_e3507.y).x) * _e2462)) * _e3493);
                    let _e3594 = (((((((vec4<f32>(_e2604.x, _e2604.y, _e2604.z, _e2508) + vec4<f32>(_e2745.x, _e2745.y, _e2745.z, _e2649)) + vec4<f32>(_e2887.x, _e2887.y, _e2887.z, _e2791)) + vec4<f32>(_e3028.x, _e3028.y, _e3028.z, _e2932)) + vec4<f32>(_e3169.x, _e3169.y, _e3169.z, _e3073)) + vec4<f32>(_e3309.x, _e3309.y, _e3309.z, _e3213)) + vec4<f32>(_e3449.x, _e3449.y, _e3449.z, _e3353)) + vec4<f32>(_e3589.x, _e3589.y, _e3589.z, _e3493));
                    phi_42984_ = _e2339;
                    if (_e3594.w > 0.00001f) {
                        phi_42984_ = mix(_e2339, ((max(_e3594.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3594.w)) * _e2408.z), vec3(_e2396));
                    }
                    let _e3606 = phi_42984_;
                    phi_42983_ = _e3606;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3608 = phi_42983_;
                    phi_41733_ = _e3608;
                    phi_41732_ = (_e2341 + 1i);
                }
            }
            let _e3611 = local_73;
            phi_41743_ = (_e2260 + ((_e2071 * (_e3611 - _e2332)) * _e2165));
        }
        let _e3617 = phi_41743_;
        let _e3620 = global.member_13[3u];
        phi_41742_ = _e3617;
        if (_e3620 > 0.5f) {
            let _e3623 = global.member_11;
            let _e3628 = global.member_11[3u];
            let _e3630 = global_3;
            let _e3631 = _e3630.xy;
            let _e3633 = global.member_12;
            let _e3638 = global.member_13;
            let _e3641 = clamp(floor((_e3631 * _e3633.xy)), vec2<f32>(0f, 0f), (_e3638.xy - vec2<f32>(1f, 1f)));
            let _e3646 = global.member_12[2u];
            let _e3650 = global.member_12[3u];
            let _e3655 = global.member_13[2u];
            let _e3660 = global.member_13[1u];
            let _e3666 = global.member_13[0u];
            let _e3670 = u32(((((clamp(floor(((log2(max((dot(_e3623.xyz, _e1429) + _e3628), 0.000001f)) * _e3646) + _e3650)), 0f, (_e3655 - 1f)) * _e3660) + _e3641.y) * _e3666) + _e3641.x));
            let _e3677 = global_21.member[(_e3670 >> bitcast<u32>(2i))][(_e3670 & 3u)];
            let _e3678 = (_e3677 & 65535u);
            phi_41744_ = _e3617;
            phi_41740_ = _e3678;
            loop {
                let _e3682 = phi_41744_;
                let _e3684 = phi_41740_;
                local_138 = _e3682;
                if (_e3684 < (_e3678 + (_e3677 >> bitcast<u32>(16i)))) {
                    let _e3687 = (_e3684 / 3u);
                    let _e3694 = global_22.member[(_e3687 >> bitcast<u32>(2i))][(_e3687 & 3u)];
                    let _e3700 = ((_e3694 >> bitcast<u32>(((_e3684 - (_e3687 * 3u)) * 10u))) & 1023u);
                    let _e3703 = global_17.member[_e3700];
                    let _e3705 = (_e3703.xyz - _e1429);
                    let _e3706 = dot(_e3705, _e3705);
                    let _e3708 = (_e3706 * _e3703.w);
                    let _e3711 = clamp((1f - (_e3708 * _e3708)), 0f, 1f);
                    let _e3714 = (_e3705 * inverseSqrt(max(_e3706, 0.00000001f)));
                    let _e3717 = global_19.member[_e3700];
                    let _e3720 = global_20.member[_e3700];
                    let _e3728 = clamp(((dot(-(_e3714), _e3720.xyz) * _e3717.w) + _e3720.w), 0f, 1f);
                    let _e3735 = (_e3717.xyz * ((((_e3711 * _e3711) * _e3728) * _e3728) / max(_e3706, 0.0001f)));
                    phi_42786_ = _e3735;
                    if _e1439 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3739 = global.member_21[2u];
                                let _e3740 = u32(_e3739);
                                if (_e3700 < _e3740) {
                                    let _e3744 = global.member_26[_e3700];
                                    let _e3747 = global.member_15[_e3700];
                                    let _e3756 = (_e3744.z * max((_e3747 * vec4<f32>(_e1429.x, _e1429.y, _e1429.z, 1f)).w, 0f));
                                    let _e3759 = global.member_25[0u];
                                    let _e3765 = global.member_25[1u];
                                    let _e3768 = ((_e1429 + (_e1436 * (_e3756 * _e3759))) + (_e3714 * (_e3756 * _e3765)));
                                    let _e3773 = (_e3747 * vec4<f32>(_e3768.x, _e3768.y, _e3768.z, 1f));
                                    if (_e3773.w <= 0f) {
                                        phi_42723_ = 1f;
                                        break;
                                    }
                                    let _e3778 = (_e3773.xyz / vec3(_e3773.w));
                                    let _e3780 = (_e3778.x < 0f);
                                    phi_13714_ = _e3780;
                                    if !(_e3780) {
                                        phi_13714_ = (_e3778.x > 1f);
                                    }
                                    let _e3784 = phi_13714_;
                                    phi_13721_ = _e3784;
                                    if !(_e3784) {
                                        phi_13721_ = (_e3778.y < 0f);
                                    }
                                    let _e3789 = phi_13721_;
                                    phi_13728_ = _e3789;
                                    if !(_e3789) {
                                        phi_13728_ = (_e3778.y > 1f);
                                    }
                                    let _e3794 = phi_13728_;
                                    phi_13735_ = _e3794;
                                    if !(_e3794) {
                                        phi_13735_ = (_e3778.z > 1f);
                                    }
                                    let _e3799 = phi_13735_;
                                    if _e3799 {
                                        phi_42723_ = 1f;
                                        break;
                                    }
                                    let _e3802 = _e3744.xy;
                                    let _e3804 = global.member_23;
                                    let _e3805 = _e3804.zw;
                                    let _e3808 = global.member_25[3u];
                                    let _e3810 = (_e3802 + (_e3778.xy * _e3805));
                                    let _e3812 = global.member_22;
                                    let _e3813 = _e3812.xy;
                                    let _e3814 = (_e3813 * 0.5f);
                                    let _e3815 = (_e3802 + _e3814);
                                    let _e3817 = ((_e3802 + _e3805) - _e3814);
                                    let _e3822 = vec4<f32>(_e3815.x, _e3815.y, _e3817.x, _e3817.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3826 = global.member_25[2u];
                                            let _e3827 = i32(_e3826);
                                            if (_e3827 > 0i) {
                                                let _e3834 = (fract((52.982918f * fract(dot(_e3631, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_42722_ = vec2<f32>(cos(_e3834), sin(_e3834));
                                                phi_42720_ = 0f;
                                                phi_42719_ = 0f;
                                                phi_42718_ = 0i;
                                                loop {
                                                    let _e3841 = phi_42722_;
                                                    let _e3843 = phi_42720_;
                                                    let _e3845 = phi_42719_;
                                                    let _e3847 = phi_42718_;
                                                    local_74 = _e3845;
                                                    local_75 = _e3843;
                                                    if (_e3847 < _e3827) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3851 = ((f32(_e3847) + 0.5f) * (1f / f32(_e3827)));
                                                        let _e3855 = (1f - (0.5f * _e3851));
                                                        let _e3860 = clamp((_e3810 + ((_e3841 * sqrt(_e3851)) * (_e3813 * _e3808))), _e3822.xy, _e3822.zw);
                                                        let _e3865 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3860.x, _e3860.y, _e3778.z).xy, _e3778.z);
                                                        phi_42722_ = vec2<f32>(((_e3841.x * -0.7373688f) - (_e3841.y * 0.6754903f)), ((_e3841.x * 0.6754903f) + (_e3841.y * -0.7373688f)));
                                                        phi_42720_ = (_e3843 + _e3855);
                                                        phi_42719_ = (_e3845 + (_e3855 * _e3865));
                                                        phi_42718_ = (_e3847 + 1i);
                                                    }
                                                }
                                                let _e3880 = local_74;
                                                let _e3882 = local_75;
                                                phi_42721_ = (_e3880 / _e3882);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3887 = global.member_22[2u];
                                                    let _e3888 = i32(_e3887);
                                                    if (_e3888 <= 0i) {
                                                        let _e3892 = clamp(_e3810, _e3822.xy, _e3822.zw);
                                                        let _e3897 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3892.x, _e3892.y, _e3778.z).xy, _e3778.z);
                                                        phi_42717_ = _e3897;
                                                        break;
                                                    }
                                                    let _e3899 = ((_e3810 / _e3813) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3900 = floor(_e3899);
                                                    let _e3901 = (_e3899 - _e3900);
                                                    let _e3903 = (_e3888 == 1i);
                                                    if _e3903 {
                                                        let _e3904 = (_e3901 * 2f);
                                                        local_39[0i] = (vec2<f32>(3f, 3f) - _e3904);
                                                        local_39[1i] = (vec2<f32>(1f, 1f) + _e3904);
                                                        let _e3910 = local_39[0i];
                                                        local_40[0i] = (((vec2<f32>(2f, 2f) - _e3901) / _e3910) - vec2<f32>(1f, 1f));
                                                        let _e3914 = local_39[1i];
                                                        local_40[1i] = ((_e3901 / _e3914) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3918 = (_e3901 * 3f);
                                                        local_39[0i] = (vec2<f32>(4f, 4f) - _e3918);
                                                        local_39[1i] = vec2<f32>(7f, 7f);
                                                        local_39[2i] = (vec2<f32>(1f, 1f) + _e3918);
                                                        let _e3926 = local_39[0i];
                                                        local_40[0i] = (((vec2<f32>(3f, 3f) - (_e3901 * 2f)) / _e3926) - vec2<f32>(2f, 2f));
                                                        let _e3931 = local_39[1i];
                                                        local_40[1i] = ((vec2<f32>(3f, 3f) + _e3901) / _e3931);
                                                        let _e3934 = local_39[2i];
                                                        local_40[2i] = ((_e3901 / _e3934) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3939 = select(3i, 2i, _e3903);
                                                    phi_42710_ = 0f;
                                                    phi_42707_ = 0i;
                                                    loop {
                                                        let _e3941 = phi_42710_;
                                                        let _e3943 = phi_42707_;
                                                        local_76 = _e3941;
                                                        if (_e3943 < _e3939) {
                                                            phi_42716_ = _e3941;
                                                            phi_42713_ = 0i;
                                                            loop {
                                                                let _e3946 = phi_42716_;
                                                                let _e3948 = phi_42713_;
                                                                local_136 = _e3946;
                                                                if (_e3948 < _e3939) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3952 = local_40[_e3948][0u];
                                                                    let _e3955 = local_40[_e3943][1u];
                                                                    let _e3961 = clamp((_e3813 * ((_e3900 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3952, _e3955))), _e3822.xy, _e3822.zw);
                                                                    let _e3964 = local_39[_e3948][0u];
                                                                    let _e3967 = local_39[_e3943][1u];
                                                                    let _e3973 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3961.x, _e3961.y, _e3778.z).xy, _e3778.z);
                                                                    phi_42716_ = (_e3946 + ((_e3964 * _e3967) * _e3973));
                                                                    phi_42713_ = (_e3948 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e14939 = local_136;
                                                            phi_42710_ = _e14939;
                                                            phi_42707_ = (_e3943 + 1i);
                                                        }
                                                    }
                                                    let _e3979 = local_76;
                                                    phi_42717_ = (_e3979 * select(0.0069444445f, 0.0625f, _e3903));
                                                    break;
                                                }
                                            }
                                            let _e3982 = phi_42717_;
                                            phi_42721_ = _e3982;
                                            break;
                                        }
                                    }
                                    let _e3984 = phi_42721_;
                                    phi_42723_ = _e3984;
                                    break;
                                }
                                let _e3985 = (_e3700 - _e3740);
                                let _e3988 = global.member_21[3u];
                                if (_e3985 >= u32(_e3988)) {
                                    phi_42723_ = 1f;
                                    break;
                                }
                                let _e3993 = global.member_27[_e3985];
                                let _e3996 = global.member_28[_e3985];
                                let _e3998 = _e3993.xyz;
                                let _e4001 = (_e3993.w * length((_e1429 - _e3998)));
                                let _e4004 = global.member_25[0u];
                                let _e4010 = global.member_25[1u];
                                let _e4014 = (((_e1429 + (_e1436 * (_e4001 * _e4004))) + (_e3714 * (_e4001 * _e4010))) - _e3998);
                                let _e4015 = abs(_e4014);
                                let _e4018 = (_e4015.x >= _e4015.y);
                                phi_13807_ = _e4018;
                                if _e4018 {
                                    phi_13807_ = (_e4015.x >= _e4015.z);
                                }
                                let _e4022 = phi_13807_;
                                if _e4022 {
                                    phi_42689_ = select(1i, 0i, (_e4014.x > 0f));
                                    phi_42687_ = _e4015.x;
                                } else {
                                    let _e4027 = (_e4015.y >= _e4015.z);
                                    if _e4027 {
                                        phi_42690_ = select(3i, 2i, (_e4014.y > 0f));
                                    } else {
                                        phi_42690_ = select(5i, 4i, (_e4014.z > 0f));
                                    }
                                    let _e4035 = phi_42690_;
                                    phi_42689_ = _e4035;
                                    phi_42687_ = select(_e4015.z, _e4015.y, _e4027);
                                }
                                let _e4038 = phi_42689_;
                                let _e4040 = phi_42687_;
                                if (_e4040 <= 0f) {
                                    phi_42723_ = 1f;
                                    break;
                                }
                                local_41 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4043 = local_41[_e4038];
                                local_42 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4046 = local_42[_e4038];
                                let _e4051 = global.member_24[2u];
                                let _e4054 = (vec2<f32>(dot(_e4014, _e4043), dot(_e4014, _e4046)) / vec2((_e4040 * _e4051)));
                                let _e4058 = (_e3996.z + (_e3996.w / _e4040));
                                if (_e4058 > 1f) {
                                    phi_42723_ = 1f;
                                    break;
                                }
                                let _e4073 = global.member_24;
                                let _e4074 = _e4073.xy;
                                let _e4076 = (_e3996.xy + (vec2<f32>(f32((_e4038 - (i32(floor((f32(_e4038) / f32(3i)))) * 3i))), f32((_e4038 / 3i))) * _e4074));
                                let _e4086 = global.member_25[3u];
                                let _e4088 = (_e4076 + (vec2<f32>((0.5f + (0.5f * _e4054.x)), (0.5f - (0.5f * _e4054.y))) * _e4074));
                                let _e4090 = global.member_22;
                                let _e4091 = _e4090.xy;
                                let _e4092 = (_e4091 * 0.5f);
                                let _e4093 = (_e4076 + _e4092);
                                let _e4095 = ((_e4076 + _e4074) - _e4092);
                                let _e4100 = vec4<f32>(_e4093.x, _e4093.y, _e4095.x, _e4095.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4104 = global.member_25[2u];
                                        let _e4105 = i32(_e4104);
                                        if (_e4105 > 0i) {
                                            let _e4112 = (fract((52.982918f * fract(dot(_e3631, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_42706_ = vec2<f32>(cos(_e4112), sin(_e4112));
                                            phi_42704_ = 0f;
                                            phi_42703_ = 0f;
                                            phi_42702_ = 0i;
                                            loop {
                                                let _e4119 = phi_42706_;
                                                let _e4121 = phi_42704_;
                                                let _e4123 = phi_42703_;
                                                let _e4125 = phi_42702_;
                                                local_77 = _e4123;
                                                local_78 = _e4121;
                                                if (_e4125 < _e4105) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4129 = ((f32(_e4125) + 0.5f) * (1f / f32(_e4105)));
                                                    let _e4133 = (1f - (0.5f * _e4129));
                                                    let _e4138 = clamp((_e4088 + ((_e4119 * sqrt(_e4129)) * (_e4091 * _e4086))), _e4100.xy, _e4100.zw);
                                                    let _e4143 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4138.x, _e4138.y, _e4058).xy, _e4058);
                                                    phi_42706_ = vec2<f32>(((_e4119.x * -0.7373688f) - (_e4119.y * 0.6754903f)), ((_e4119.x * 0.6754903f) + (_e4119.y * -0.7373688f)));
                                                    phi_42704_ = (_e4121 + _e4133);
                                                    phi_42703_ = (_e4123 + (_e4133 * _e4143));
                                                    phi_42702_ = (_e4125 + 1i);
                                                }
                                            }
                                            let _e4158 = local_77;
                                            let _e4160 = local_78;
                                            phi_42705_ = (_e4158 / _e4160);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4165 = global.member_22[2u];
                                                let _e4166 = i32(_e4165);
                                                if (_e4166 <= 0i) {
                                                    let _e4170 = clamp(_e4088, _e4100.xy, _e4100.zw);
                                                    let _e4175 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4170.x, _e4170.y, _e4058).xy, _e4058);
                                                    phi_42701_ = _e4175;
                                                    break;
                                                }
                                                let _e4177 = ((_e4088 / _e4091) + vec2<f32>(0.5f, 0.5f));
                                                let _e4178 = floor(_e4177);
                                                let _e4179 = (_e4177 - _e4178);
                                                let _e4181 = (_e4166 == 1i);
                                                if _e4181 {
                                                    let _e4182 = (_e4179 * 2f);
                                                    local_37[0i] = (vec2<f32>(3f, 3f) - _e4182);
                                                    local_37[1i] = (vec2<f32>(1f, 1f) + _e4182);
                                                    let _e4188 = local_37[0i];
                                                    local_38[0i] = (((vec2<f32>(2f, 2f) - _e4179) / _e4188) - vec2<f32>(1f, 1f));
                                                    let _e4192 = local_37[1i];
                                                    local_38[1i] = ((_e4179 / _e4192) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4196 = (_e4179 * 3f);
                                                    local_37[0i] = (vec2<f32>(4f, 4f) - _e4196);
                                                    local_37[1i] = vec2<f32>(7f, 7f);
                                                    local_37[2i] = (vec2<f32>(1f, 1f) + _e4196);
                                                    let _e4204 = local_37[0i];
                                                    local_38[0i] = (((vec2<f32>(3f, 3f) - (_e4179 * 2f)) / _e4204) - vec2<f32>(2f, 2f));
                                                    let _e4209 = local_37[1i];
                                                    local_38[1i] = ((vec2<f32>(3f, 3f) + _e4179) / _e4209);
                                                    let _e4212 = local_37[2i];
                                                    local_38[2i] = ((_e4179 / _e4212) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4217 = select(3i, 2i, _e4181);
                                                phi_42694_ = 0f;
                                                phi_42691_ = 0i;
                                                loop {
                                                    let _e4219 = phi_42694_;
                                                    let _e4221 = phi_42691_;
                                                    local_79 = _e4219;
                                                    if (_e4221 < _e4217) {
                                                        phi_42700_ = _e4219;
                                                        phi_42697_ = 0i;
                                                        loop {
                                                            let _e4224 = phi_42700_;
                                                            let _e4226 = phi_42697_;
                                                            local_137 = _e4224;
                                                            if (_e4226 < _e4217) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4230 = local_38[_e4226][0u];
                                                                let _e4233 = local_38[_e4221][1u];
                                                                let _e4239 = clamp((_e4091 * ((_e4178 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4230, _e4233))), _e4100.xy, _e4100.zw);
                                                                let _e4242 = local_37[_e4226][0u];
                                                                let _e4245 = local_37[_e4221][1u];
                                                                let _e4251 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4239.x, _e4239.y, _e4058).xy, _e4058);
                                                                phi_42700_ = (_e4224 + ((_e4242 * _e4245) * _e4251));
                                                                phi_42697_ = (_e4226 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e14958 = local_137;
                                                        phi_42694_ = _e14958;
                                                        phi_42691_ = (_e4221 + 1i);
                                                    }
                                                }
                                                let _e4257 = local_79;
                                                phi_42701_ = (_e4257 * select(0.0069444445f, 0.0625f, _e4181));
                                                break;
                                            }
                                        }
                                        let _e4260 = phi_42701_;
                                        phi_42705_ = _e4260;
                                        break;
                                    }
                                }
                                let _e4262 = phi_42705_;
                                phi_42723_ = _e4262;
                                break;
                            }
                        }
                        let _e4264 = phi_42723_;
                        phi_42786_ = (_e3735 * _e4264);
                    }
                    let _e4267 = phi_42786_;
                    let _e4268 = dot(_e1421, _e3714);
                    local_135 = (_e3682 + (((_e2071 * max(_e4268, 0f)) * _e4267) + (_e4267 * ((pow(max(dot(_e1421, normalize((_e3714 + _e1431))), 0f), _e2174) * _e2178) * step(0f, _e4268)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e14925 = local_135;
                    phi_41744_ = _e14925;
                    phi_41740_ = (_e3684 + bitcast<u32>(1i));
                }
            }
            let _e14969 = local_138;
            phi_41742_ = _e14969;
        }
        let _e4286 = phi_41742_;
        phi_42373_ = vec3<f32>(0f, 0f, 0f);
        phi_41741_ = _e4286;
    } else {
        if _e450 {
            phi_40382_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e600.x > 0f) {
                let _e4291 = textureSampleGrad(global_31, global_6, _e598, _e596.xy, _e596.zw);
                phi_40382_ = (_e4291 * _e600.x);
            }
            let _e4294 = phi_40382_;
            phi_40396_ = _e4294;
            if (_e600.y > 0f) {
                let _e4299 = textureSampleGrad(global_31, global_6, _e594, _e592.xy, _e592.zw);
                phi_40396_ = (_e4294 + (_e4299 * _e600.y));
            }
            let _e4303 = phi_40396_;
            phi_40397_ = _e4303;
            if (_e600.z > 0f) {
                let _e4308 = textureSampleGrad(global_31, global_6, _e590, _e588.xy, _e588.zw);
                phi_40397_ = (_e4303 + (_e4308 * _e600.z));
            }
            let _e4312 = phi_40397_;
            phi_40398_ = _e4312;
        } else {
            let _e4313 = textureSample(global_31, global_6, _e446);
            phi_40398_ = _e4313;
        }
        let _e4315 = phi_40398_;
        let _e4318 = global_9.member_4[0u];
        let _e4322 = global_32[1u];
        let _e4324 = clamp(((_e4318 * _e4315.z) * _e4322), 0f, 1f);
        let _e4327 = global_9.member_4[1u];
        let _e4331 = global_32[0u];
        let _e4333 = clamp(((_e4327 * _e4315.y) * _e4331), 0.045f, 1f);
        phi_40616_ = _e4324;
        phi_40615_ = _e4333;
        if (_e1047 > 0f) {
            phi_40616_ = mix(_e4324, _e1045.y, _e1047);
            phi_40615_ = mix(_e4333, max(_e1045.x, 0.045f), _e1047);
        }
        let _e4341 = phi_40616_;
        let _e4343 = phi_40615_;
        let _e4346 = global_23.member_1[2u];
        if (_e4346 > 0.5f) {
            let _e4349 = ((_e432 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e4350 = length(_e4349);
            let _e4353 = global_23.member_4[3u];
            let _e4356 = global_23.member_5[3u];
            let _e4357 = (_e4350 > 1f);
            if _e4357 {
                phi_41381_ = (_e4349 / vec2(_e4350));
            } else {
                phi_41381_ = _e4349;
            }
            let _e4361 = phi_41381_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e4365 = asin(min(length(_e4361), 1f));
                    let _e4367 = asin(clamp(_e4353, 0.05f, 0.95f));
                    let _e4369 = min((_e4365 / _e4367), 1f);
                    let _e4371 = (1f - (_e4369 * _e4369));
                    let _e4377 = atan2(_e4361.y, (_e4361.x + 0.000000001f));
                    let _e4378 = sin(_e4365);
                    let _e4379 = cos(_e4377);
                    let _e4381 = sin(_e4377);
                    let _e4383 = cos(_e4365);
                    let _e4384 = vec3<f32>((_e4378 * _e4379), (_e4378 * _e4381), _e4383);
                    let _e4385 = (1f + ((0.08f * _e4371) * _e4371));
                    let _e4386 = (_e4384 * _e4385);
                    local_80 = _e4386;
                    local_81 = _e4386;
                    local_82 = _e4386;
                    local_83 = _e4386;
                    if (_e4365 >= _e4367) {
                        phi_41382_ = _e4384;
                        break;
                    }
                    phi_41382_ = normalize((_e4384 + ((vec3<f32>((_e4383 * _e4379), (_e4383 * _e4381), -(_e4378)) * (((0.32f * _e4369) * _e4371) / _e4367)) / vec3(_e4385))));
                    break;
                }
            }
            let _e4401 = phi_41382_;
            phi_41383_ = _e4401;
            if _e4357 {
                phi_41383_ = vec3<f32>(_e4401.x, _e4401.y, -(_e4401.z));
            }
            let _e4408 = phi_41383_;
            let _e4409 = global_11;
            let _e4410 = _e4409.xyz;
            if (dot(_e4410, _e4410) < 0.000000000001f) {
                let _e4415 = normalize((cross(_e1436, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_41388_ = _e1436;
                phi_41387_ = _e4415;
                phi_41386_ = cross(_e4415, _e1436);
            } else {
                let _e4417 = normalize(_e4410);
                let _e4420 = (_e1436 - (_e4417 * _e4408.x));
                let _e4421 = length(_e4420);
                let _e4422 = _e4408.yz;
                let _e4426 = (_e4422 / vec2(max(length(_e4422), 0.000001f)));
                if (_e4421 > 0.000001f) {
                    phi_41384_ = (_e4420 / vec3(_e4421));
                } else {
                    phi_41384_ = _e1436;
                }
                let _e4431 = phi_41384_;
                let _e4432 = cross(_e4417, _e4431);
                phi_41388_ = ((_e4431 * _e4426.y) + (_e4432 * _e4426.x));
                phi_41387_ = ((_e4431 * _e4426.x) - (_e4432 * _e4426.y));
                phi_41386_ = _e4417;
            }
            let _e4442 = phi_41388_;
            let _e4444 = phi_41387_;
            let _e4446 = phi_41386_;
            let _e4453 = global_23.member_6[2u];
            let _e4454 = (1.08f - _e4453);
            let _e4455 = (_e4350 < 1f);
            phi_14905_ = _e4455;
            if _e4455 {
                let _e4457 = local_80;
                phi_14905_ = (_e4457.z > _e4454);
            }
            let _e4461 = phi_14905_;
            if _e4461 {
                let _e4463 = refract(-(vec3<f32>(dot(_e1431, _e4446), dot(_e1431, _e4444), dot(_e1431, _e4442))), _e4408, 0.74850297f);
                phi_41392_ = _e4349;
                if (_e4463.z < -0.001f) {
                    let _e4467 = local_81;
                    let _e4473 = local_83;
                    phi_41392_ = (_e4467.xy + (_e4463.xy * ((_e4454 - _e4473.z) / _e4463.z)));
                }
                let _e4480 = phi_41392_;
                let _e4483 = length(_e4480);
                let _e4484 = smoothstep((_e4353 - 0.035f), (_e4353 + 0.015f), _e4483);
                let _e4486 = global_23.member_4;
                let _e4487 = _e4486.xyz;
                let _e4488 = (_e4483 / _e4353);
                let _e4492 = atan2(_e4480.y, (_e4480.x + 0.000000001f));
                let _e4495 = vec2<f32>(cos(_e4492), sin(_e4492));
                let _e4496 = (_e4495 * 26f);
                let _e4500 = vec3<f32>(_e4496.x, _e4496.y, (_e4488 * 2.2f));
                let _e4501 = floor(_e4500);
                let _e4502 = (_e4500 - _e4501);
                let _e4506 = ((_e4502 * _e4502) * (vec3<f32>(3f, 3f, 3f) - (_e4502 * 2f)));
                let _e4508 = bitcast<vec3<u32>>(vec3<i32>(_e4501));
                let _e4517 = ((((_e4508.x * 1597334677u) ^ (_e4508.y * 3812015801u)) ^ (_e4508.z * 2798796415u)) * 1597334677u);
                let _e4526 = bitcast<vec3<u32>>(vec3<i32>((_e4501 + vec3<f32>(1f, 0f, 0f))));
                let _e4535 = ((((_e4526.x * 1597334677u) ^ (_e4526.y * 3812015801u)) ^ (_e4526.z * 2798796415u)) * 1597334677u);
                let _e4546 = bitcast<vec3<u32>>(vec3<i32>((_e4501 + vec3<f32>(0f, 1f, 0f))));
                let _e4555 = ((((_e4546.x * 1597334677u) ^ (_e4546.y * 3812015801u)) ^ (_e4546.z * 2798796415u)) * 1597334677u);
                let _e4564 = bitcast<vec3<u32>>(vec3<i32>((_e4501 + vec3<f32>(1f, 1f, 0f))));
                let _e4573 = ((((_e4564.x * 1597334677u) ^ (_e4564.y * 3812015801u)) ^ (_e4564.z * 2798796415u)) * 1597334677u);
                let _e4585 = bitcast<vec3<u32>>(vec3<i32>((_e4501 + vec3<f32>(0f, 0f, 1f))));
                let _e4594 = ((((_e4585.x * 1597334677u) ^ (_e4585.y * 3812015801u)) ^ (_e4585.z * 2798796415u)) * 1597334677u);
                let _e4603 = bitcast<vec3<u32>>(vec3<i32>((_e4501 + vec3<f32>(1f, 0f, 1f))));
                let _e4612 = ((((_e4603.x * 1597334677u) ^ (_e4603.y * 3812015801u)) ^ (_e4603.z * 2798796415u)) * 1597334677u);
                let _e4622 = bitcast<vec3<u32>>(vec3<i32>((_e4501 + vec3<f32>(0f, 1f, 1f))));
                let _e4631 = ((((_e4622.x * 1597334677u) ^ (_e4622.y * 3812015801u)) ^ (_e4622.z * 2798796415u)) * 1597334677u);
                let _e4640 = bitcast<vec3<u32>>(vec3<i32>((_e4501 + vec3<f32>(1f, 1f, 1f))));
                let _e4649 = ((((_e4640.x * 1597334677u) ^ (_e4640.y * 3812015801u)) ^ (_e4640.z * 2798796415u)) * 1597334677u);
                let _e4661 = (_e4495 * 61f);
                let _e4666 = vec3<f32>(_e4661.x, _e4661.y, ((_e4488 * 4f) + 7f));
                let _e4667 = floor(_e4666);
                let _e4668 = (_e4666 - _e4667);
                let _e4672 = ((_e4668 * _e4668) * (vec3<f32>(3f, 3f, 3f) - (_e4668 * 2f)));
                let _e4674 = bitcast<vec3<u32>>(vec3<i32>(_e4667));
                let _e4683 = ((((_e4674.x * 1597334677u) ^ (_e4674.y * 3812015801u)) ^ (_e4674.z * 2798796415u)) * 1597334677u);
                let _e4692 = bitcast<vec3<u32>>(vec3<i32>((_e4667 + vec3<f32>(1f, 0f, 0f))));
                let _e4701 = ((((_e4692.x * 1597334677u) ^ (_e4692.y * 3812015801u)) ^ (_e4692.z * 2798796415u)) * 1597334677u);
                let _e4712 = bitcast<vec3<u32>>(vec3<i32>((_e4667 + vec3<f32>(0f, 1f, 0f))));
                let _e4721 = ((((_e4712.x * 1597334677u) ^ (_e4712.y * 3812015801u)) ^ (_e4712.z * 2798796415u)) * 1597334677u);
                let _e4730 = bitcast<vec3<u32>>(vec3<i32>((_e4667 + vec3<f32>(1f, 1f, 0f))));
                let _e4739 = ((((_e4730.x * 1597334677u) ^ (_e4730.y * 3812015801u)) ^ (_e4730.z * 2798796415u)) * 1597334677u);
                let _e4751 = bitcast<vec3<u32>>(vec3<i32>((_e4667 + vec3<f32>(0f, 0f, 1f))));
                let _e4760 = ((((_e4751.x * 1597334677u) ^ (_e4751.y * 3812015801u)) ^ (_e4751.z * 2798796415u)) * 1597334677u);
                let _e4769 = bitcast<vec3<u32>>(vec3<i32>((_e4667 + vec3<f32>(1f, 0f, 1f))));
                let _e4778 = ((((_e4769.x * 1597334677u) ^ (_e4769.y * 3812015801u)) ^ (_e4769.z * 2798796415u)) * 1597334677u);
                let _e4788 = bitcast<vec3<u32>>(vec3<i32>((_e4667 + vec3<f32>(0f, 1f, 1f))));
                let _e4797 = ((((_e4788.x * 1597334677u) ^ (_e4788.y * 3812015801u)) ^ (_e4788.z * 2798796415u)) * 1597334677u);
                let _e4806 = bitcast<vec3<u32>>(vec3<i32>((_e4667 + vec3<f32>(1f, 1f, 1f))));
                let _e4815 = ((((_e4806.x * 1597334677u) ^ (_e4806.y * 3812015801u)) ^ (_e4806.z * 2798796415u)) * 1597334677u);
                let _e4828 = (_e4495 * 9f);
                let _e4833 = vec3<f32>(_e4828.x, _e4828.y, ((_e4488 * 7f) + 3f));
                let _e4834 = floor(_e4833);
                let _e4835 = (_e4833 - _e4834);
                let _e4839 = ((_e4835 * _e4835) * (vec3<f32>(3f, 3f, 3f) - (_e4835 * 2f)));
                let _e4841 = bitcast<vec3<u32>>(vec3<i32>(_e4834));
                let _e4850 = ((((_e4841.x * 1597334677u) ^ (_e4841.y * 3812015801u)) ^ (_e4841.z * 2798796415u)) * 1597334677u);
                let _e4859 = bitcast<vec3<u32>>(vec3<i32>((_e4834 + vec3<f32>(1f, 0f, 0f))));
                let _e4868 = ((((_e4859.x * 1597334677u) ^ (_e4859.y * 3812015801u)) ^ (_e4859.z * 2798796415u)) * 1597334677u);
                let _e4879 = bitcast<vec3<u32>>(vec3<i32>((_e4834 + vec3<f32>(0f, 1f, 0f))));
                let _e4888 = ((((_e4879.x * 1597334677u) ^ (_e4879.y * 3812015801u)) ^ (_e4879.z * 2798796415u)) * 1597334677u);
                let _e4897 = bitcast<vec3<u32>>(vec3<i32>((_e4834 + vec3<f32>(1f, 1f, 0f))));
                let _e4906 = ((((_e4897.x * 1597334677u) ^ (_e4897.y * 3812015801u)) ^ (_e4897.z * 2798796415u)) * 1597334677u);
                let _e4918 = bitcast<vec3<u32>>(vec3<i32>((_e4834 + vec3<f32>(0f, 0f, 1f))));
                let _e4927 = ((((_e4918.x * 1597334677u) ^ (_e4918.y * 3812015801u)) ^ (_e4918.z * 2798796415u)) * 1597334677u);
                let _e4936 = bitcast<vec3<u32>>(vec3<i32>((_e4834 + vec3<f32>(1f, 0f, 1f))));
                let _e4945 = ((((_e4936.x * 1597334677u) ^ (_e4936.y * 3812015801u)) ^ (_e4936.z * 2798796415u)) * 1597334677u);
                let _e4955 = bitcast<vec3<u32>>(vec3<i32>((_e4834 + vec3<f32>(0f, 1f, 1f))));
                let _e4964 = ((((_e4955.x * 1597334677u) ^ (_e4955.y * 3812015801u)) ^ (_e4955.z * 2798796415u)) * 1597334677u);
                let _e4973 = bitcast<vec3<u32>>(vec3<i32>((_e4834 + vec3<f32>(1f, 1f, 1f))));
                let _e4982 = ((((_e4973.x * 1597334677u) ^ (_e4973.y * 3812015801u)) ^ (_e4973.z * 2798796415u)) * 1597334677u);
                let _e5012 = global_23.member_6[0u];
                let _e5024 = global_23.member_5;
                let _e5032 = (_e4349 / vec2(max(_e4350, 0.0001f)));
                let _e5033 = (_e5032 * 6f);
                let _e5038 = vec3<f32>(_e5033.x, _e5033.y, ((_e4350 * 2.2f) + 1.7f));
                let _e5039 = floor(_e5038);
                let _e5040 = (_e5038 - _e5039);
                let _e5044 = ((_e5040 * _e5040) * (vec3<f32>(3f, 3f, 3f) - (_e5040 * 2f)));
                let _e5046 = bitcast<vec3<u32>>(vec3<i32>(_e5039));
                let _e5055 = ((((_e5046.x * 1597334677u) ^ (_e5046.y * 3812015801u)) ^ (_e5046.z * 2798796415u)) * 1597334677u);
                let _e5064 = bitcast<vec3<u32>>(vec3<i32>((_e5039 + vec3<f32>(1f, 0f, 0f))));
                let _e5073 = ((((_e5064.x * 1597334677u) ^ (_e5064.y * 3812015801u)) ^ (_e5064.z * 2798796415u)) * 1597334677u);
                let _e5084 = bitcast<vec3<u32>>(vec3<i32>((_e5039 + vec3<f32>(0f, 1f, 0f))));
                let _e5093 = ((((_e5084.x * 1597334677u) ^ (_e5084.y * 3812015801u)) ^ (_e5084.z * 2798796415u)) * 1597334677u);
                let _e5102 = bitcast<vec3<u32>>(vec3<i32>((_e5039 + vec3<f32>(1f, 1f, 0f))));
                let _e5111 = ((((_e5102.x * 1597334677u) ^ (_e5102.y * 3812015801u)) ^ (_e5102.z * 2798796415u)) * 1597334677u);
                let _e5123 = bitcast<vec3<u32>>(vec3<i32>((_e5039 + vec3<f32>(0f, 0f, 1f))));
                let _e5132 = ((((_e5123.x * 1597334677u) ^ (_e5123.y * 3812015801u)) ^ (_e5123.z * 2798796415u)) * 1597334677u);
                let _e5141 = bitcast<vec3<u32>>(vec3<i32>((_e5039 + vec3<f32>(1f, 0f, 1f))));
                let _e5150 = ((((_e5141.x * 1597334677u) ^ (_e5141.y * 3812015801u)) ^ (_e5141.z * 2798796415u)) * 1597334677u);
                let _e5160 = bitcast<vec3<u32>>(vec3<i32>((_e5039 + vec3<f32>(0f, 1f, 1f))));
                let _e5169 = ((((_e5160.x * 1597334677u) ^ (_e5160.y * 3812015801u)) ^ (_e5160.z * 2798796415u)) * 1597334677u);
                let _e5178 = bitcast<vec3<u32>>(vec3<i32>((_e5039 + vec3<f32>(1f, 1f, 1f))));
                let _e5187 = ((((_e5178.x * 1597334677u) ^ (_e5178.y * 3812015801u)) ^ (_e5178.z * 2798796415u)) * 1597334677u);
                let _e5198 = (_e5032 * 15f);
                let _e5203 = vec3<f32>(_e5198.x, _e5198.y, ((_e4350 * 5f) + 9.3f));
                let _e5204 = floor(_e5203);
                let _e5205 = (_e5203 - _e5204);
                let _e5209 = ((_e5205 * _e5205) * (vec3<f32>(3f, 3f, 3f) - (_e5205 * 2f)));
                let _e5211 = bitcast<vec3<u32>>(vec3<i32>(_e5204));
                let _e5220 = ((((_e5211.x * 1597334677u) ^ (_e5211.y * 3812015801u)) ^ (_e5211.z * 2798796415u)) * 1597334677u);
                let _e5229 = bitcast<vec3<u32>>(vec3<i32>((_e5204 + vec3<f32>(1f, 0f, 0f))));
                let _e5238 = ((((_e5229.x * 1597334677u) ^ (_e5229.y * 3812015801u)) ^ (_e5229.z * 2798796415u)) * 1597334677u);
                let _e5249 = bitcast<vec3<u32>>(vec3<i32>((_e5204 + vec3<f32>(0f, 1f, 0f))));
                let _e5258 = ((((_e5249.x * 1597334677u) ^ (_e5249.y * 3812015801u)) ^ (_e5249.z * 2798796415u)) * 1597334677u);
                let _e5267 = bitcast<vec3<u32>>(vec3<i32>((_e5204 + vec3<f32>(1f, 1f, 0f))));
                let _e5276 = ((((_e5267.x * 1597334677u) ^ (_e5267.y * 3812015801u)) ^ (_e5267.z * 2798796415u)) * 1597334677u);
                let _e5288 = bitcast<vec3<u32>>(vec3<i32>((_e5204 + vec3<f32>(0f, 0f, 1f))));
                let _e5297 = ((((_e5288.x * 1597334677u) ^ (_e5288.y * 3812015801u)) ^ (_e5288.z * 2798796415u)) * 1597334677u);
                let _e5306 = bitcast<vec3<u32>>(vec3<i32>((_e5204 + vec3<f32>(1f, 0f, 1f))));
                let _e5315 = ((((_e5306.x * 1597334677u) ^ (_e5306.y * 3812015801u)) ^ (_e5306.z * 2798796415u)) * 1597334677u);
                let _e5325 = bitcast<vec3<u32>>(vec3<i32>((_e5204 + vec3<f32>(0f, 1f, 1f))));
                let _e5334 = ((((_e5325.x * 1597334677u) ^ (_e5325.y * 3812015801u)) ^ (_e5325.z * 2798796415u)) * 1597334677u);
                let _e5343 = bitcast<vec3<u32>>(vec3<i32>((_e5204 + vec3<f32>(1f, 1f, 1f))));
                let _e5352 = ((((_e5343.x * 1597334677u) ^ (_e5343.y * 3812015801u)) ^ (_e5343.z * 2798796415u)) * 1597334677u);
                let _e5382 = global_23.member_6[1u];
                phi_41399_ = _e4484;
                phi_41397_ = (1f - _e4484);
                phi_41393_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e4487 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e4517 ^ (_e4517 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4535 ^ (_e4535 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4506.x), mix((f32(((_e4555 ^ (_e4555 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4573 ^ (_e4573 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4506.x), _e4506.y), mix(mix((f32(((_e4594 ^ (_e4594 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4612 ^ (_e4612 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4506.x), mix((f32(((_e4631 ^ (_e4631 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4649 ^ (_e4649 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4506.x), _e4506.y), _e4506.z) * 0.65f) + (mix(mix(mix((f32(((_e4683 ^ (_e4683 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4701 ^ (_e4701 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4672.x), mix((f32(((_e4721 ^ (_e4721 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4739 ^ (_e4739 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4672.x), _e4672.y), mix(mix((f32(((_e4760 ^ (_e4760 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4778 ^ (_e4778 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4672.x), mix((f32(((_e4797 ^ (_e4797 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4815 ^ (_e4815 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4672.x), _e4672.y), _e4672.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e4850 ^ (_e4850 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4868 ^ (_e4868 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4839.x), mix((f32(((_e4888 ^ (_e4888 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4906 ^ (_e4906 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4839.x), _e4839.y), mix(mix((f32(((_e4927 ^ (_e4927 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4945 ^ (_e4945 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4839.x), mix((f32(((_e4964 ^ (_e4964 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4982 ^ (_e4982 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4839.x), _e4839.y), _e4839.z)))), ((_e4487 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e4488 - (_e4356 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e5012 * 0.85f) * smoothstep(0.72f, 1f, _e4488)))), vec3(smoothstep((_e4356 - 0.025f), (_e4356 + 0.025f), _e4488))), (mix((_e5024.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e4350)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e5055 ^ (_e5055 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5073 ^ (_e5073 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5044.x), mix((f32(((_e5093 ^ (_e5093 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5111 ^ (_e5111 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5044.x), _e5044.y), mix(mix((f32(((_e5132 ^ (_e5132 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5150 ^ (_e5150 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5044.x), mix((f32(((_e5169 ^ (_e5169 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5187 ^ (_e5187 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5044.x), _e5044.y), _e5044.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e5220 ^ (_e5220 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5238 ^ (_e5238 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5209.x), mix((f32(((_e5258 ^ (_e5258 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5276 ^ (_e5276 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5209.x), _e5209.y), mix(mix((f32(((_e5297 ^ (_e5297 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5315 ^ (_e5315 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5209.x), mix((f32(((_e5334 ^ (_e5334 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5352 ^ (_e5352 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5209.x), _e5209.y), _e5209.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e4350))) * smoothstep((_e4353 + 0.08f), 0.95f, _e4350)) * _e5382) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e5012))), vec3(_e4484));
            } else {
                let _e5395 = global_23.member_5;
                let _e5403 = (_e4349 / vec2(max(_e4350, 0.0001f)));
                let _e5404 = (_e5403 * 6f);
                let _e5409 = vec3<f32>(_e5404.x, _e5404.y, ((_e4350 * 2.2f) + 1.7f));
                let _e5410 = floor(_e5409);
                let _e5411 = (_e5409 - _e5410);
                let _e5415 = ((_e5411 * _e5411) * (vec3<f32>(3f, 3f, 3f) - (_e5411 * 2f)));
                let _e5417 = bitcast<vec3<u32>>(vec3<i32>(_e5410));
                let _e5426 = ((((_e5417.x * 1597334677u) ^ (_e5417.y * 3812015801u)) ^ (_e5417.z * 2798796415u)) * 1597334677u);
                let _e5435 = bitcast<vec3<u32>>(vec3<i32>((_e5410 + vec3<f32>(1f, 0f, 0f))));
                let _e5444 = ((((_e5435.x * 1597334677u) ^ (_e5435.y * 3812015801u)) ^ (_e5435.z * 2798796415u)) * 1597334677u);
                let _e5455 = bitcast<vec3<u32>>(vec3<i32>((_e5410 + vec3<f32>(0f, 1f, 0f))));
                let _e5464 = ((((_e5455.x * 1597334677u) ^ (_e5455.y * 3812015801u)) ^ (_e5455.z * 2798796415u)) * 1597334677u);
                let _e5473 = bitcast<vec3<u32>>(vec3<i32>((_e5410 + vec3<f32>(1f, 1f, 0f))));
                let _e5482 = ((((_e5473.x * 1597334677u) ^ (_e5473.y * 3812015801u)) ^ (_e5473.z * 2798796415u)) * 1597334677u);
                let _e5494 = bitcast<vec3<u32>>(vec3<i32>((_e5410 + vec3<f32>(0f, 0f, 1f))));
                let _e5503 = ((((_e5494.x * 1597334677u) ^ (_e5494.y * 3812015801u)) ^ (_e5494.z * 2798796415u)) * 1597334677u);
                let _e5512 = bitcast<vec3<u32>>(vec3<i32>((_e5410 + vec3<f32>(1f, 0f, 1f))));
                let _e5521 = ((((_e5512.x * 1597334677u) ^ (_e5512.y * 3812015801u)) ^ (_e5512.z * 2798796415u)) * 1597334677u);
                let _e5531 = bitcast<vec3<u32>>(vec3<i32>((_e5410 + vec3<f32>(0f, 1f, 1f))));
                let _e5540 = ((((_e5531.x * 1597334677u) ^ (_e5531.y * 3812015801u)) ^ (_e5531.z * 2798796415u)) * 1597334677u);
                let _e5549 = bitcast<vec3<u32>>(vec3<i32>((_e5410 + vec3<f32>(1f, 1f, 1f))));
                let _e5558 = ((((_e5549.x * 1597334677u) ^ (_e5549.y * 3812015801u)) ^ (_e5549.z * 2798796415u)) * 1597334677u);
                let _e5569 = (_e5403 * 15f);
                let _e5574 = vec3<f32>(_e5569.x, _e5569.y, ((_e4350 * 5f) + 9.3f));
                let _e5575 = floor(_e5574);
                let _e5576 = (_e5574 - _e5575);
                let _e5580 = ((_e5576 * _e5576) * (vec3<f32>(3f, 3f, 3f) - (_e5576 * 2f)));
                let _e5582 = bitcast<vec3<u32>>(vec3<i32>(_e5575));
                let _e5591 = ((((_e5582.x * 1597334677u) ^ (_e5582.y * 3812015801u)) ^ (_e5582.z * 2798796415u)) * 1597334677u);
                let _e5600 = bitcast<vec3<u32>>(vec3<i32>((_e5575 + vec3<f32>(1f, 0f, 0f))));
                let _e5609 = ((((_e5600.x * 1597334677u) ^ (_e5600.y * 3812015801u)) ^ (_e5600.z * 2798796415u)) * 1597334677u);
                let _e5620 = bitcast<vec3<u32>>(vec3<i32>((_e5575 + vec3<f32>(0f, 1f, 0f))));
                let _e5629 = ((((_e5620.x * 1597334677u) ^ (_e5620.y * 3812015801u)) ^ (_e5620.z * 2798796415u)) * 1597334677u);
                let _e5638 = bitcast<vec3<u32>>(vec3<i32>((_e5575 + vec3<f32>(1f, 1f, 0f))));
                let _e5647 = ((((_e5638.x * 1597334677u) ^ (_e5638.y * 3812015801u)) ^ (_e5638.z * 2798796415u)) * 1597334677u);
                let _e5659 = bitcast<vec3<u32>>(vec3<i32>((_e5575 + vec3<f32>(0f, 0f, 1f))));
                let _e5668 = ((((_e5659.x * 1597334677u) ^ (_e5659.y * 3812015801u)) ^ (_e5659.z * 2798796415u)) * 1597334677u);
                let _e5677 = bitcast<vec3<u32>>(vec3<i32>((_e5575 + vec3<f32>(1f, 0f, 1f))));
                let _e5686 = ((((_e5677.x * 1597334677u) ^ (_e5677.y * 3812015801u)) ^ (_e5677.z * 2798796415u)) * 1597334677u);
                let _e5696 = bitcast<vec3<u32>>(vec3<i32>((_e5575 + vec3<f32>(0f, 1f, 1f))));
                let _e5705 = ((((_e5696.x * 1597334677u) ^ (_e5696.y * 3812015801u)) ^ (_e5696.z * 2798796415u)) * 1597334677u);
                let _e5714 = bitcast<vec3<u32>>(vec3<i32>((_e5575 + vec3<f32>(1f, 1f, 1f))));
                let _e5723 = ((((_e5714.x * 1597334677u) ^ (_e5714.y * 3812015801u)) ^ (_e5714.z * 2798796415u)) * 1597334677u);
                let _e5753 = global_23.member_6[1u];
                let _e5761 = global_23.member_6[0u];
                phi_41399_ = 1f;
                phi_41397_ = 0f;
                phi_41393_ = (mix((_e5395.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e4350)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e5426 ^ (_e5426 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5444 ^ (_e5444 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5415.x), mix((f32(((_e5464 ^ (_e5464 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5482 ^ (_e5482 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5415.x), _e5415.y), mix(mix((f32(((_e5503 ^ (_e5503 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5521 ^ (_e5521 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5415.x), mix((f32(((_e5540 ^ (_e5540 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5558 ^ (_e5558 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5415.x), _e5415.y), _e5415.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e5591 ^ (_e5591 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5609 ^ (_e5609 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5580.x), mix((f32(((_e5629 ^ (_e5629 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5647 ^ (_e5647 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5580.x), _e5580.y), mix(mix((f32(((_e5668 ^ (_e5668 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5686 ^ (_e5686 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5580.x), mix((f32(((_e5705 ^ (_e5705 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5723 ^ (_e5723 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5580.x), _e5580.y), _e5580.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e4350))) * smoothstep((_e4353 + 0.08f), 0.95f, _e4350)) * _e5753) * 1.4f), 0f, 0.8f))) * (1f - ((_e5761 * 0.35f) * (1f - smoothstep(_e4353, (_e4353 + 0.07f), _e4350)))));
            }
            let _e5770 = phi_41399_;
            let _e5772 = phi_41397_;
            let _e5774 = phi_41393_;
            let _e5791 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e4349.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e4349.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e4349.y))))), 0.2f, _e4357);
            let _e5792 = mix(1f, _e5791, 0.6f);
            let _e5793 = dot(_e1436, _e1425);
            let _e5810 = mix(_e1436, _e4442, vec3(_e5772));
            let _e5812 = reflect(-(_e1431), _e1436);
            let _e5815 = global.member_29[0u];
            let _e5816 = (_e5815 > 0.5f);
            if _e5816 {
                let _e5818 = global.member_29;
                let _e5825 = ((_e5818.z * _e5810.x) - (_e5818.w * _e5810.z));
                let _e5829 = ((_e5818.w * _e5810.x) + (_e5818.z * _e5810.z));
                let _e5833 = (1.092548f * _e5825);
                local_36 = array<f32, 9>(0.282095f, (0.488603f * _e5810.y), (0.488603f * _e5829), (0.488603f * _e5825), (_e5833 * _e5810.y), ((1.092548f * _e5810.y) * _e5829), (0.315392f * (((3f * _e5829) * _e5829) - 1f)), (_e5833 * _e5829), (0.546274f * ((_e5825 * _e5825) - (_e5810.y * _e5810.y))));
                phi_41402_ = vec3<f32>(0f, 0f, 0f);
                phi_41401_ = 0i;
                loop {
                    let _e5848 = phi_41402_;
                    let _e5850 = phi_41401_;
                    local_84 = _e5848;
                    if (_e5850 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5854 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e5850, 0i)), 0i);
                        let _e5857 = local_36[_e5850];
                        phi_41402_ = (_e5848 + (_e5854.xyz * _e5857));
                        phi_41401_ = (_e5850 + 1i);
                    }
                }
                let _e5862 = local_84;
                let _e5866 = global.member_29[1u];
                let _e5884 = vec2<f32>(((atan2(((_e5818.z * _e5812.x) - (_e5818.w * _e5812.z)), -(((_e5818.w * _e5812.x) + (_e5818.z * _e5812.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5812.y, -1f, 1f)) * 0.31830987f));
                let _e5886 = ((_e5884 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e5887 = floor(_e5886);
                let _e5888 = (_e5886 - _e5887);
                let _e5890 = i32(_e5887.x);
                let _e5892 = i32(_e5887.y);
                phi_41403_ = _e5890;
                if (_e5890 < 0i) {
                    phi_41403_ = (_e5890 + 512i);
                }
                let _e5896 = phi_41403_;
                phi_41404_ = _e5896;
                if (_e5896 >= 512i) {
                    phi_41404_ = (_e5896 - 512i);
                }
                let _e5900 = phi_41404_;
                let _e5901 = (_e5900 + 1i);
                let _e5903 = select(_e5901, 0i, (_e5901 == 512i));
                let _e5905 = min((_e5892 + 1i), 255i);
                let _e5906 = max(_e5892, 0i);
                let _e5908 = textureLoad(global_5, vec2<i32>(_e5900, _e5906), 0i);
                let _e5911 = textureLoad(global_5, vec2<i32>(_e5903, _e5906), 0i);
                let _e5914 = textureLoad(global_5, vec2<i32>(_e5900, _e5905), 0i);
                let _e5917 = textureLoad(global_5, vec2<i32>(_e5903, _e5905), 0i);
                let _e5920 = vec3(_e5888.x);
                let _e5927 = ((_e5884 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e5928 = floor(_e5927);
                let _e5929 = (_e5927 - _e5928);
                let _e5931 = i32(_e5928.x);
                let _e5933 = i32(_e5928.y);
                phi_41410_ = _e5931;
                if (_e5931 < 0i) {
                    phi_41410_ = (_e5931 + 256i);
                }
                let _e5937 = phi_41410_;
                phi_41411_ = _e5937;
                if (_e5937 >= 256i) {
                    phi_41411_ = (_e5937 - 256i);
                }
                let _e5941 = phi_41411_;
                let _e5942 = (_e5941 + 1i);
                let _e5944 = select(_e5942, 0i, (_e5942 == 256i));
                let _e5946 = min((_e5933 + 1i), 127i);
                let _e5947 = max(_e5933, 0i);
                let _e5950 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e5941, _e5947)), 0i);
                let _e5954 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e5944, _e5947)), 0i);
                let _e5958 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e5941, _e5946)), 0i);
                let _e5962 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e5944, _e5946)), 0i);
                let _e5965 = vec3(_e5929.x);
                phi_41427_ = (mix(mix(mix(_e5908.xyz, _e5911.xyz, _e5920), mix(_e5914.xyz, _e5917.xyz, _e5920), vec3(_e5888.y)), mix(mix(_e5950.xyz, _e5954.xyz, _e5965), mix(_e5958.xyz, _e5962.xyz, _e5965), vec3(_e5929.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e5866);
                phi_41417_ = (max(_e5862, vec3<f32>(0f, 0f, 0f)) * _e5866);
            } else {
                let _e5974 = global.member_9;
                let _e5975 = _e5974.xyz;
                let _e5977 = global.member_8;
                let _e5978 = _e5977.xyz;
                let _e5986 = global.member_8[3u];
                let _e5987 = (mix(_e5975, _e5978, vec3(((_e5810.y * 0.5f) + 0.5f))) * _e5986);
                phi_41427_ = mix((mix(_e5975, _e5978, vec3(((_e5812.y * 0.5f) + 0.5f))) * _e5986), _e5987, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_41417_ = _e5987;
            }
            let _e5996 = phi_41427_;
            let _e5998 = phi_41417_;
            let _e6001 = global.member_34[1u];
            phi_41518_ = _e5998;
            if (_e6001 > 0.5f) {
                let _e6006 = global.member_34[0u];
                phi_41425_ = _e5998;
                phi_41424_ = 0i;
                loop {
                    let _e6009 = phi_41425_;
                    let _e6011 = phi_41424_;
                    local_139 = _e6009;
                    if (_e6011 < i32(_e6001)) {
                        let _e6014 = (8i * (i32(_e6006) + _e6011));
                        let _e6018 = global_4.member[(_e6014 + 3i)];
                        let _e6019 = bitcast<vec4<f32>>(_e6018);
                        let _e6022 = global_4.member[_e6014];
                        let _e6023 = bitcast<vec4<f32>>(_e6022);
                        let _e6027 = global_4.member[(_e6014 + 1i)];
                        let _e6028 = bitcast<vec4<f32>>(_e6027);
                        let _e6032 = global_4.member[(_e6014 + 2i)];
                        let _e6033 = bitcast<vec4<f32>>(_e6032);
                        let _e6034 = _e6023.xyz;
                        let _e6038 = _e6028.xyz;
                        let _e6042 = _e6033.xyz;
                        let _e6046 = vec3<f32>((dot(_e6034, _e1429) + _e6023.w), (dot(_e6038, _e1429) + _e6028.w), (dot(_e6042, _e1429) + _e6033.w));
                        let _e6047 = _e6019.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6051 = (_e6047 - abs(_e6046));
                                let _e6056 = min(_e6051.x, min(_e6051.y, _e6051.z));
                                if (_e6056 <= 0f) {
                                    phi_41709_ = 0f;
                                    break;
                                }
                                if (_e6019.w <= 0f) {
                                    phi_41709_ = 1f;
                                    break;
                                }
                                let _e6060 = min((_e6056 / _e6019.w), 1f);
                                phi_41709_ = ((_e6060 * _e6060) * (3f - (2f * _e6060)));
                                break;
                            }
                        }
                        let _e6066 = phi_41709_;
                        if (_e6066 <= 0f) {
                            phi_42961_ = _e6009;
                            continue;
                        }
                        let _e6071 = global_4.member[(_e6014 + 4i)];
                        let _e6073 = bitcast<vec4<f32>>(_e6071).xyz;
                        let _e6077 = global_4.member[(_e6014 + 5i)];
                        let _e6078 = bitcast<vec4<f32>>(_e6077);
                        let _e6083 = global_4.member[(_e6014 + 6i)][0u];
                        let _e6084 = bitcast<i32>(_e6083);
                        let _e6085 = dot(_e6034, _e5810);
                        let _e6086 = dot(_e6038, _e5810);
                        let _e6087 = dot(_e6042, _e5810);
                        let _e6088 = vec3<f32>(_e6085, _e6086, _e6087);
                        let _e6094 = ((_e1429 + (_e5810 * _e6078.x)) + (_e1431 * _e6078.y));
                        let _e6109 = clamp(((((vec3<f32>((dot(_e6034, _e6094) + _e6023.w), (dot(_e6038, _e6094) + _e6028.w), (dot(_e6042, _e6094) + _e6033.w)) + _e6047) / max((_e6047 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e6073) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e6073 - vec3<f32>(1f, 1f, 1f)));
                        let _e6110 = vec3<i32>(_e6073);
                        let _e6114 = min(vec3<i32>(_e6109), max((_e6110 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e6116 = (_e6109 - vec3<f32>(_e6114));
                        let _e6117 = (0.488603f * _e6086);
                        let _e6118 = (0.488603f * _e6087);
                        let _e6119 = (0.488603f * _e6085);
                        let _e6120 = (1.092548f * _e6085);
                        let _e6121 = (_e6120 * _e6086);
                        let _e6123 = ((1.092548f * _e6086) * _e6087);
                        let _e6127 = (0.315392f * (((3f * _e6087) * _e6087) - 1f));
                        let _e6128 = (_e6120 * _e6087);
                        let _e6132 = (0.546274f * ((_e6085 * _e6085) - (_e6086 * _e6086)));
                        let _e6133 = (_e6110 - vec3<i32>(1i, 1i, 1i));
                        let _e6134 = min(_e6114, _e6133);
                        let _e6145 = (_e6084 + ((_e6134.x + (_e6110.x * (_e6134.y + (_e6110.y * _e6134.z)))) * 4i));
                        let _e6146 = (vec3<f32>(1f, 1f, 1f) - _e6116);
                        let _e6153 = ((((((vec3<f32>(_e6134) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6073) * _e6047) * 2f) - _e6047) - _e6046);
                        let _e6159 = (dot((_e6153 * inverseSqrt(max(dot(_e6153, _e6153), 0.0000000001f))), _e6088) + 1f);
                        let _e6162 = (_e6146.x * _e6146.y);
                        let _e6169 = (_e6145 + 3i);
                        let _e6173 = global_4.member[_e6169][1u];
                        let _e6178 = (((_e6162 * _e6146.z) * ((0.25f * (_e6159 * _e6159)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6173).y > 0.5f)));
                        let _e6181 = global_4.member[_e6145];
                        let _e6185 = global_4.member[(_e6145 + 1i)];
                        let _e6189 = global_4.member[(_e6145 + 2i)];
                        let _e6192 = global_4.member[_e6169];
                        let _e6194 = unpack2x16float(_e6181.x);
                        let _e6196 = unpack2x16float(_e6181.y);
                        let _e6198 = unpack2x16float(_e6181.z);
                        let _e6200 = unpack2x16float(_e6181.w);
                        let _e6202 = unpack2x16float(_e6185.x);
                        let _e6204 = unpack2x16float(_e6185.y);
                        let _e6206 = unpack2x16float(_e6185.z);
                        let _e6208 = unpack2x16float(_e6185.w);
                        let _e6210 = unpack2x16float(_e6189.x);
                        let _e6212 = unpack2x16float(_e6189.y);
                        let _e6214 = unpack2x16float(_e6189.z);
                        let _e6216 = unpack2x16float(_e6189.w);
                        let _e6218 = unpack2x16float(_e6192.x);
                        let _e6274 = ((((((((((vec3<f32>(_e6194.x, _e6194.y, _e6196.x) * 0.282095f) + (vec3<f32>(_e6196.y, _e6198.x, _e6198.y) * _e6117)) + (vec3<f32>(_e6200.x, _e6200.y, _e6202.x) * _e6118)) + (vec3<f32>(_e6202.y, _e6204.x, _e6204.y) * _e6119)) + (vec3<f32>(_e6206.x, _e6206.y, _e6208.x) * _e6121)) + (vec3<f32>(_e6208.y, _e6210.x, _e6210.y) * _e6123)) + (vec3<f32>(_e6212.x, _e6212.y, _e6214.x) * _e6127)) + (vec3<f32>(_e6214.y, _e6216.x, _e6216.y) * _e6128)) + (vec3<f32>(_e6218.x, _e6218.y, unpack2x16float(_e6192.y).x) * _e6132)) * _e6178);
                        let _e6280 = min((_e6114 + vec3<i32>(1i, 0i, 0i)), _e6133);
                        let _e6289 = (_e6084 + ((_e6280.x + (_e6110.x * (_e6280.y + (_e6110.y * _e6280.z)))) * 4i));
                        let _e6296 = ((((((vec3<f32>(_e6280) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6073) * _e6047) * 2f) - _e6047) - _e6046);
                        let _e6302 = (dot((_e6296 * inverseSqrt(max(dot(_e6296, _e6296), 0.0000000001f))), _e6088) + 1f);
                        let _e6304 = (_e6116.x * _e6146.y);
                        let _e6310 = (_e6289 + 3i);
                        let _e6314 = global_4.member[_e6310][1u];
                        let _e6319 = (((_e6304 * _e6146.z) * ((0.25f * (_e6302 * _e6302)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6314).y > 0.5f)));
                        let _e6322 = global_4.member[_e6289];
                        let _e6326 = global_4.member[(_e6289 + 1i)];
                        let _e6330 = global_4.member[(_e6289 + 2i)];
                        let _e6333 = global_4.member[_e6310];
                        let _e6335 = unpack2x16float(_e6322.x);
                        let _e6337 = unpack2x16float(_e6322.y);
                        let _e6339 = unpack2x16float(_e6322.z);
                        let _e6341 = unpack2x16float(_e6322.w);
                        let _e6343 = unpack2x16float(_e6326.x);
                        let _e6345 = unpack2x16float(_e6326.y);
                        let _e6347 = unpack2x16float(_e6326.z);
                        let _e6349 = unpack2x16float(_e6326.w);
                        let _e6351 = unpack2x16float(_e6330.x);
                        let _e6353 = unpack2x16float(_e6330.y);
                        let _e6355 = unpack2x16float(_e6330.z);
                        let _e6357 = unpack2x16float(_e6330.w);
                        let _e6359 = unpack2x16float(_e6333.x);
                        let _e6415 = ((((((((((vec3<f32>(_e6335.x, _e6335.y, _e6337.x) * 0.282095f) + (vec3<f32>(_e6337.y, _e6339.x, _e6339.y) * _e6117)) + (vec3<f32>(_e6341.x, _e6341.y, _e6343.x) * _e6118)) + (vec3<f32>(_e6343.y, _e6345.x, _e6345.y) * _e6119)) + (vec3<f32>(_e6347.x, _e6347.y, _e6349.x) * _e6121)) + (vec3<f32>(_e6349.y, _e6351.x, _e6351.y) * _e6123)) + (vec3<f32>(_e6353.x, _e6353.y, _e6355.x) * _e6127)) + (vec3<f32>(_e6355.y, _e6357.x, _e6357.y) * _e6128)) + (vec3<f32>(_e6359.x, _e6359.y, unpack2x16float(_e6333.y).x) * _e6132)) * _e6319);
                        let _e6422 = min((_e6114 + vec3<i32>(0i, 1i, 0i)), _e6133);
                        let _e6431 = (_e6084 + ((_e6422.x + (_e6110.x * (_e6422.y + (_e6110.y * _e6422.z)))) * 4i));
                        let _e6438 = ((((((vec3<f32>(_e6422) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6073) * _e6047) * 2f) - _e6047) - _e6046);
                        let _e6444 = (dot((_e6438 * inverseSqrt(max(dot(_e6438, _e6438), 0.0000000001f))), _e6088) + 1f);
                        let _e6446 = (_e6146.x * _e6116.y);
                        let _e6452 = (_e6431 + 3i);
                        let _e6456 = global_4.member[_e6452][1u];
                        let _e6461 = (((_e6446 * _e6146.z) * ((0.25f * (_e6444 * _e6444)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6456).y > 0.5f)));
                        let _e6464 = global_4.member[_e6431];
                        let _e6468 = global_4.member[(_e6431 + 1i)];
                        let _e6472 = global_4.member[(_e6431 + 2i)];
                        let _e6475 = global_4.member[_e6452];
                        let _e6477 = unpack2x16float(_e6464.x);
                        let _e6479 = unpack2x16float(_e6464.y);
                        let _e6481 = unpack2x16float(_e6464.z);
                        let _e6483 = unpack2x16float(_e6464.w);
                        let _e6485 = unpack2x16float(_e6468.x);
                        let _e6487 = unpack2x16float(_e6468.y);
                        let _e6489 = unpack2x16float(_e6468.z);
                        let _e6491 = unpack2x16float(_e6468.w);
                        let _e6493 = unpack2x16float(_e6472.x);
                        let _e6495 = unpack2x16float(_e6472.y);
                        let _e6497 = unpack2x16float(_e6472.z);
                        let _e6499 = unpack2x16float(_e6472.w);
                        let _e6501 = unpack2x16float(_e6475.x);
                        let _e6557 = ((((((((((vec3<f32>(_e6477.x, _e6477.y, _e6479.x) * 0.282095f) + (vec3<f32>(_e6479.y, _e6481.x, _e6481.y) * _e6117)) + (vec3<f32>(_e6483.x, _e6483.y, _e6485.x) * _e6118)) + (vec3<f32>(_e6485.y, _e6487.x, _e6487.y) * _e6119)) + (vec3<f32>(_e6489.x, _e6489.y, _e6491.x) * _e6121)) + (vec3<f32>(_e6491.y, _e6493.x, _e6493.y) * _e6123)) + (vec3<f32>(_e6495.x, _e6495.y, _e6497.x) * _e6127)) + (vec3<f32>(_e6497.y, _e6499.x, _e6499.y) * _e6128)) + (vec3<f32>(_e6501.x, _e6501.y, unpack2x16float(_e6475.y).x) * _e6132)) * _e6461);
                        let _e6564 = min((_e6114 + vec3<i32>(1i, 1i, 0i)), _e6133);
                        let _e6573 = (_e6084 + ((_e6564.x + (_e6110.x * (_e6564.y + (_e6110.y * _e6564.z)))) * 4i));
                        let _e6580 = ((((((vec3<f32>(_e6564) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6073) * _e6047) * 2f) - _e6047) - _e6046);
                        let _e6586 = (dot((_e6580 * inverseSqrt(max(dot(_e6580, _e6580), 0.0000000001f))), _e6088) + 1f);
                        let _e6587 = (_e6116.x * _e6116.y);
                        let _e6593 = (_e6573 + 3i);
                        let _e6597 = global_4.member[_e6593][1u];
                        let _e6602 = (((_e6587 * _e6146.z) * ((0.25f * (_e6586 * _e6586)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6597).y > 0.5f)));
                        let _e6605 = global_4.member[_e6573];
                        let _e6609 = global_4.member[(_e6573 + 1i)];
                        let _e6613 = global_4.member[(_e6573 + 2i)];
                        let _e6616 = global_4.member[_e6593];
                        let _e6618 = unpack2x16float(_e6605.x);
                        let _e6620 = unpack2x16float(_e6605.y);
                        let _e6622 = unpack2x16float(_e6605.z);
                        let _e6624 = unpack2x16float(_e6605.w);
                        let _e6626 = unpack2x16float(_e6609.x);
                        let _e6628 = unpack2x16float(_e6609.y);
                        let _e6630 = unpack2x16float(_e6609.z);
                        let _e6632 = unpack2x16float(_e6609.w);
                        let _e6634 = unpack2x16float(_e6613.x);
                        let _e6636 = unpack2x16float(_e6613.y);
                        let _e6638 = unpack2x16float(_e6613.z);
                        let _e6640 = unpack2x16float(_e6613.w);
                        let _e6642 = unpack2x16float(_e6616.x);
                        let _e6698 = ((((((((((vec3<f32>(_e6618.x, _e6618.y, _e6620.x) * 0.282095f) + (vec3<f32>(_e6620.y, _e6622.x, _e6622.y) * _e6117)) + (vec3<f32>(_e6624.x, _e6624.y, _e6626.x) * _e6118)) + (vec3<f32>(_e6626.y, _e6628.x, _e6628.y) * _e6119)) + (vec3<f32>(_e6630.x, _e6630.y, _e6632.x) * _e6121)) + (vec3<f32>(_e6632.y, _e6634.x, _e6634.y) * _e6123)) + (vec3<f32>(_e6636.x, _e6636.y, _e6638.x) * _e6127)) + (vec3<f32>(_e6638.y, _e6640.x, _e6640.y) * _e6128)) + (vec3<f32>(_e6642.x, _e6642.y, unpack2x16float(_e6616.y).x) * _e6132)) * _e6602);
                        let _e6705 = min((_e6114 + vec3<i32>(0i, 0i, 1i)), _e6133);
                        let _e6714 = (_e6084 + ((_e6705.x + (_e6110.x * (_e6705.y + (_e6110.y * _e6705.z)))) * 4i));
                        let _e6721 = ((((((vec3<f32>(_e6705) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6073) * _e6047) * 2f) - _e6047) - _e6046);
                        let _e6727 = (dot((_e6721 * inverseSqrt(max(dot(_e6721, _e6721), 0.0000000001f))), _e6088) + 1f);
                        let _e6734 = (_e6714 + 3i);
                        let _e6738 = global_4.member[_e6734][1u];
                        let _e6743 = (((_e6162 * _e6116.z) * ((0.25f * (_e6727 * _e6727)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6738).y > 0.5f)));
                        let _e6746 = global_4.member[_e6714];
                        let _e6750 = global_4.member[(_e6714 + 1i)];
                        let _e6754 = global_4.member[(_e6714 + 2i)];
                        let _e6757 = global_4.member[_e6734];
                        let _e6759 = unpack2x16float(_e6746.x);
                        let _e6761 = unpack2x16float(_e6746.y);
                        let _e6763 = unpack2x16float(_e6746.z);
                        let _e6765 = unpack2x16float(_e6746.w);
                        let _e6767 = unpack2x16float(_e6750.x);
                        let _e6769 = unpack2x16float(_e6750.y);
                        let _e6771 = unpack2x16float(_e6750.z);
                        let _e6773 = unpack2x16float(_e6750.w);
                        let _e6775 = unpack2x16float(_e6754.x);
                        let _e6777 = unpack2x16float(_e6754.y);
                        let _e6779 = unpack2x16float(_e6754.z);
                        let _e6781 = unpack2x16float(_e6754.w);
                        let _e6783 = unpack2x16float(_e6757.x);
                        let _e6839 = ((((((((((vec3<f32>(_e6759.x, _e6759.y, _e6761.x) * 0.282095f) + (vec3<f32>(_e6761.y, _e6763.x, _e6763.y) * _e6117)) + (vec3<f32>(_e6765.x, _e6765.y, _e6767.x) * _e6118)) + (vec3<f32>(_e6767.y, _e6769.x, _e6769.y) * _e6119)) + (vec3<f32>(_e6771.x, _e6771.y, _e6773.x) * _e6121)) + (vec3<f32>(_e6773.y, _e6775.x, _e6775.y) * _e6123)) + (vec3<f32>(_e6777.x, _e6777.y, _e6779.x) * _e6127)) + (vec3<f32>(_e6779.y, _e6781.x, _e6781.y) * _e6128)) + (vec3<f32>(_e6783.x, _e6783.y, unpack2x16float(_e6757.y).x) * _e6132)) * _e6743);
                        let _e6846 = min((_e6114 + vec3<i32>(1i, 0i, 1i)), _e6133);
                        let _e6855 = (_e6084 + ((_e6846.x + (_e6110.x * (_e6846.y + (_e6110.y * _e6846.z)))) * 4i));
                        let _e6862 = ((((((vec3<f32>(_e6846) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6073) * _e6047) * 2f) - _e6047) - _e6046);
                        let _e6868 = (dot((_e6862 * inverseSqrt(max(dot(_e6862, _e6862), 0.0000000001f))), _e6088) + 1f);
                        let _e6874 = (_e6855 + 3i);
                        let _e6878 = global_4.member[_e6874][1u];
                        let _e6883 = (((_e6304 * _e6116.z) * ((0.25f * (_e6868 * _e6868)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6878).y > 0.5f)));
                        let _e6886 = global_4.member[_e6855];
                        let _e6890 = global_4.member[(_e6855 + 1i)];
                        let _e6894 = global_4.member[(_e6855 + 2i)];
                        let _e6897 = global_4.member[_e6874];
                        let _e6899 = unpack2x16float(_e6886.x);
                        let _e6901 = unpack2x16float(_e6886.y);
                        let _e6903 = unpack2x16float(_e6886.z);
                        let _e6905 = unpack2x16float(_e6886.w);
                        let _e6907 = unpack2x16float(_e6890.x);
                        let _e6909 = unpack2x16float(_e6890.y);
                        let _e6911 = unpack2x16float(_e6890.z);
                        let _e6913 = unpack2x16float(_e6890.w);
                        let _e6915 = unpack2x16float(_e6894.x);
                        let _e6917 = unpack2x16float(_e6894.y);
                        let _e6919 = unpack2x16float(_e6894.z);
                        let _e6921 = unpack2x16float(_e6894.w);
                        let _e6923 = unpack2x16float(_e6897.x);
                        let _e6979 = ((((((((((vec3<f32>(_e6899.x, _e6899.y, _e6901.x) * 0.282095f) + (vec3<f32>(_e6901.y, _e6903.x, _e6903.y) * _e6117)) + (vec3<f32>(_e6905.x, _e6905.y, _e6907.x) * _e6118)) + (vec3<f32>(_e6907.y, _e6909.x, _e6909.y) * _e6119)) + (vec3<f32>(_e6911.x, _e6911.y, _e6913.x) * _e6121)) + (vec3<f32>(_e6913.y, _e6915.x, _e6915.y) * _e6123)) + (vec3<f32>(_e6917.x, _e6917.y, _e6919.x) * _e6127)) + (vec3<f32>(_e6919.y, _e6921.x, _e6921.y) * _e6128)) + (vec3<f32>(_e6923.x, _e6923.y, unpack2x16float(_e6897.y).x) * _e6132)) * _e6883);
                        let _e6986 = min((_e6114 + vec3<i32>(0i, 1i, 1i)), _e6133);
                        let _e6995 = (_e6084 + ((_e6986.x + (_e6110.x * (_e6986.y + (_e6110.y * _e6986.z)))) * 4i));
                        let _e7002 = ((((((vec3<f32>(_e6986) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6073) * _e6047) * 2f) - _e6047) - _e6046);
                        let _e7008 = (dot((_e7002 * inverseSqrt(max(dot(_e7002, _e7002), 0.0000000001f))), _e6088) + 1f);
                        let _e7014 = (_e6995 + 3i);
                        let _e7018 = global_4.member[_e7014][1u];
                        let _e7023 = (((_e6446 * _e6116.z) * ((0.25f * (_e7008 * _e7008)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7018).y > 0.5f)));
                        let _e7026 = global_4.member[_e6995];
                        let _e7030 = global_4.member[(_e6995 + 1i)];
                        let _e7034 = global_4.member[(_e6995 + 2i)];
                        let _e7037 = global_4.member[_e7014];
                        let _e7039 = unpack2x16float(_e7026.x);
                        let _e7041 = unpack2x16float(_e7026.y);
                        let _e7043 = unpack2x16float(_e7026.z);
                        let _e7045 = unpack2x16float(_e7026.w);
                        let _e7047 = unpack2x16float(_e7030.x);
                        let _e7049 = unpack2x16float(_e7030.y);
                        let _e7051 = unpack2x16float(_e7030.z);
                        let _e7053 = unpack2x16float(_e7030.w);
                        let _e7055 = unpack2x16float(_e7034.x);
                        let _e7057 = unpack2x16float(_e7034.y);
                        let _e7059 = unpack2x16float(_e7034.z);
                        let _e7061 = unpack2x16float(_e7034.w);
                        let _e7063 = unpack2x16float(_e7037.x);
                        let _e7119 = ((((((((((vec3<f32>(_e7039.x, _e7039.y, _e7041.x) * 0.282095f) + (vec3<f32>(_e7041.y, _e7043.x, _e7043.y) * _e6117)) + (vec3<f32>(_e7045.x, _e7045.y, _e7047.x) * _e6118)) + (vec3<f32>(_e7047.y, _e7049.x, _e7049.y) * _e6119)) + (vec3<f32>(_e7051.x, _e7051.y, _e7053.x) * _e6121)) + (vec3<f32>(_e7053.y, _e7055.x, _e7055.y) * _e6123)) + (vec3<f32>(_e7057.x, _e7057.y, _e7059.x) * _e6127)) + (vec3<f32>(_e7059.y, _e7061.x, _e7061.y) * _e6128)) + (vec3<f32>(_e7063.x, _e7063.y, unpack2x16float(_e7037.y).x) * _e6132)) * _e7023);
                        let _e7126 = min((_e6114 + vec3<i32>(1i, 1i, 1i)), _e6133);
                        let _e7135 = (_e6084 + ((_e7126.x + (_e6110.x * (_e7126.y + (_e6110.y * _e7126.z)))) * 4i));
                        let _e7142 = ((((((vec3<f32>(_e7126) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6073) * _e6047) * 2f) - _e6047) - _e6046);
                        let _e7148 = (dot((_e7142 * inverseSqrt(max(dot(_e7142, _e7142), 0.0000000001f))), _e6088) + 1f);
                        let _e7154 = (_e7135 + 3i);
                        let _e7158 = global_4.member[_e7154][1u];
                        let _e7163 = (((_e6587 * _e6116.z) * ((0.25f * (_e7148 * _e7148)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7158).y > 0.5f)));
                        let _e7166 = global_4.member[_e7135];
                        let _e7170 = global_4.member[(_e7135 + 1i)];
                        let _e7174 = global_4.member[(_e7135 + 2i)];
                        let _e7177 = global_4.member[_e7154];
                        let _e7179 = unpack2x16float(_e7166.x);
                        let _e7181 = unpack2x16float(_e7166.y);
                        let _e7183 = unpack2x16float(_e7166.z);
                        let _e7185 = unpack2x16float(_e7166.w);
                        let _e7187 = unpack2x16float(_e7170.x);
                        let _e7189 = unpack2x16float(_e7170.y);
                        let _e7191 = unpack2x16float(_e7170.z);
                        let _e7193 = unpack2x16float(_e7170.w);
                        let _e7195 = unpack2x16float(_e7174.x);
                        let _e7197 = unpack2x16float(_e7174.y);
                        let _e7199 = unpack2x16float(_e7174.z);
                        let _e7201 = unpack2x16float(_e7174.w);
                        let _e7203 = unpack2x16float(_e7177.x);
                        let _e7259 = ((((((((((vec3<f32>(_e7179.x, _e7179.y, _e7181.x) * 0.282095f) + (vec3<f32>(_e7181.y, _e7183.x, _e7183.y) * _e6117)) + (vec3<f32>(_e7185.x, _e7185.y, _e7187.x) * _e6118)) + (vec3<f32>(_e7187.y, _e7189.x, _e7189.y) * _e6119)) + (vec3<f32>(_e7191.x, _e7191.y, _e7193.x) * _e6121)) + (vec3<f32>(_e7193.y, _e7195.x, _e7195.y) * _e6123)) + (vec3<f32>(_e7197.x, _e7197.y, _e7199.x) * _e6127)) + (vec3<f32>(_e7199.y, _e7201.x, _e7201.y) * _e6128)) + (vec3<f32>(_e7203.x, _e7203.y, unpack2x16float(_e7177.y).x) * _e6132)) * _e7163);
                        let _e7264 = (((((((vec4<f32>(_e6274.x, _e6274.y, _e6274.z, _e6178) + vec4<f32>(_e6415.x, _e6415.y, _e6415.z, _e6319)) + vec4<f32>(_e6557.x, _e6557.y, _e6557.z, _e6461)) + vec4<f32>(_e6698.x, _e6698.y, _e6698.z, _e6602)) + vec4<f32>(_e6839.x, _e6839.y, _e6839.z, _e6743)) + vec4<f32>(_e6979.x, _e6979.y, _e6979.z, _e6883)) + vec4<f32>(_e7119.x, _e7119.y, _e7119.z, _e7023)) + vec4<f32>(_e7259.x, _e7259.y, _e7259.z, _e7163));
                        phi_42962_ = _e6009;
                        if (_e7264.w > 0.00001f) {
                            phi_42962_ = mix(_e6009, ((max(_e7264.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e7264.w)) * _e6078.z), vec3(_e6066));
                        }
                        let _e7276 = phi_42962_;
                        phi_42961_ = _e7276;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7278 = phi_42961_;
                        phi_41425_ = _e7278;
                        phi_41424_ = (_e6011 + 1i);
                    }
                }
                let _e15008 = local_139;
                phi_41518_ = _e15008;
            }
            let _e7281 = phi_41518_;
            let _e7284 = global.member_34[0u];
            phi_41539_ = _e5996;
            if (_e7284 > 0.5f) {
                phi_41496_ = vec3<f32>(0f, 0f, 0f);
                phi_41430_ = 0f;
                phi_41429_ = 0i;
                loop {
                    let _e7288 = phi_41496_;
                    let _e7290 = phi_41430_;
                    let _e7292 = phi_41429_;
                    local_85 = _e7290;
                    local_86 = _e7288;
                    if (_e7292 < i32(_e7284)) {
                        if (_e7290 > 0.999f) {
                            break;
                        }
                        let _e7295 = (_e7292 * 8i);
                        let _e7298 = global_4.member[_e7295];
                        let _e7299 = bitcast<vec4<f32>>(_e7298);
                        let _e7303 = global_4.member[(_e7295 + 1i)];
                        let _e7304 = bitcast<vec4<f32>>(_e7303);
                        let _e7308 = global_4.member[(_e7295 + 2i)];
                        let _e7309 = bitcast<vec4<f32>>(_e7308);
                        let _e7310 = _e7299.xyz;
                        let _e7314 = _e7304.xyz;
                        let _e7318 = _e7309.xyz;
                        let _e7322 = vec3<f32>((dot(_e7310, _e1429) + _e7299.w), (dot(_e7314, _e1429) + _e7304.w), (dot(_e7318, _e1429) + _e7309.w));
                        let _e7326 = global_4.member[(_e7295 + 3i)];
                        let _e7327 = bitcast<vec4<f32>>(_e7326);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7332 = (_e7327.xyz - abs(_e7322));
                                let _e7337 = min(_e7332.x, min(_e7332.y, _e7332.z));
                                if (_e7337 <= 0f) {
                                    phi_41431_ = 0f;
                                    break;
                                }
                                if (_e7327.w <= 0f) {
                                    phi_41431_ = 1f;
                                    break;
                                }
                                let _e7341 = min((_e7337 / _e7327.w), 1f);
                                phi_41431_ = ((_e7341 * _e7341) * (3f - (2f * _e7341)));
                                break;
                            }
                        }
                        let _e7347 = phi_41431_;
                        if (_e7347 <= 0f) {
                            phi_42967_ = _e7288;
                            phi_42966_ = _e7290;
                            continue;
                        }
                        let _e7352 = global_4.member[(_e7295 + 4i)];
                        let _e7353 = bitcast<vec4<f32>>(_e7352);
                        let _e7357 = global_4.member[(_e7295 + 5i)];
                        let _e7358 = bitcast<vec4<f32>>(_e7357);
                        let _e7362 = vec3<f32>(dot(_e7310, _e5812), dot(_e7314, _e5812), dot(_e7318, _e5812));
                        if (_e7353.w > 0.5f) {
                            let _e7365 = _e7353.xyz;
                            let _e7367 = -(_e7365);
                            let _e7368 = clamp(_e7322, _e7367, _e7365);
                            let _e7372 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7362));
                            let _e7376 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7367, _e7365, step(vec3<f32>(0f, 0f, 0f), _e7362)) - _e7368) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7362, _e7372)), _e7372);
                            let _e7385 = ((_e7368 + (_e7362 * max(min(_e7376.x, min(_e7376.y, _e7376.z)), 0f))) - _e7358.xyz);
                            if (dot(_e7385, _e7385) > 0.000000000001f) {
                                phi_41432_ = normalize(_e7385);
                            } else {
                                phi_41432_ = _e7362;
                            }
                            let _e7390 = phi_41432_;
                            phi_41433_ = _e7390;
                        } else {
                            phi_41433_ = _e7362;
                        }
                        let _e7392 = phi_41433_;
                        let _e7397 = global_4.member[(_e7295 + 6i)][0u];
                        let _e7398 = bitcast<i32>(_e7397);
                        let _e7409 = vec2<f32>(((atan2(_e7392.x, -(_e7392.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7392.y, -1f, 1f)) * 0.31830987f));
                        let _e7411 = ((_e7409 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7412 = floor(_e7411);
                        let _e7413 = (_e7411 - _e7412);
                        let _e7415 = i32(_e7412.x);
                        let _e7417 = i32(_e7412.y);
                        phi_41434_ = _e7415;
                        if (_e7415 < 0i) {
                            phi_41434_ = (_e7415 + 256i);
                        }
                        let _e7421 = phi_41434_;
                        phi_41435_ = _e7421;
                        if (_e7421 >= 256i) {
                            phi_41435_ = (_e7421 - 256i);
                        }
                        let _e7425 = phi_41435_;
                        let _e7426 = (_e7425 + 1i);
                        let _e7428 = select(_e7426, 0i, (_e7426 == 256i));
                        let _e7433 = (_e7398 + (max(_e7417, 0i) * 256i));
                        let _e7434 = (_e7433 + _e7425);
                        let _e7439 = global_4.member[(_e7434 >> bitcast<u32>(1i))];
                        if ((_e7434 & 1i) == 0i) {
                            phi_41441_ = _e7439.xy;
                        } else {
                            phi_41441_ = _e7439.zw;
                        }
                        let _e7445 = phi_41441_;
                        let _e7447 = unpack2x16float(_e7445.x);
                        let _e7454 = (_e7433 + _e7428);
                        let _e7459 = global_4.member[(_e7454 >> bitcast<u32>(1i))];
                        if ((_e7454 & 1i) == 0i) {
                            phi_41443_ = _e7459.xy;
                        } else {
                            phi_41443_ = _e7459.zw;
                        }
                        let _e7465 = phi_41443_;
                        let _e7467 = unpack2x16float(_e7465.x);
                        let _e7475 = (_e7398 + (min((_e7417 + 1i), 127i) * 256i));
                        let _e7476 = (_e7475 + _e7425);
                        let _e7481 = global_4.member[(_e7476 >> bitcast<u32>(1i))];
                        if ((_e7476 & 1i) == 0i) {
                            phi_41446_ = _e7481.xy;
                        } else {
                            phi_41446_ = _e7481.zw;
                        }
                        let _e7487 = phi_41446_;
                        let _e7489 = unpack2x16float(_e7487.x);
                        let _e7496 = (_e7475 + _e7428);
                        let _e7501 = global_4.member[(_e7496 >> bitcast<u32>(1i))];
                        if ((_e7496 & 1i) == 0i) {
                            phi_41447_ = _e7501.xy;
                        } else {
                            phi_41447_ = _e7501.zw;
                        }
                        let _e7507 = phi_41447_;
                        let _e7509 = unpack2x16float(_e7507.x);
                        let _e7517 = vec3(_e7413.x);
                        let _e7523 = (_e7398 + 32768i);
                        let _e7525 = ((_e7409 * vec2<f32>(128f, 64f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7526 = floor(_e7525);
                        let _e7527 = (_e7525 - _e7526);
                        let _e7529 = i32(_e7526.x);
                        let _e7531 = i32(_e7526.y);
                        phi_41448_ = _e7529;
                        if (_e7529 < 0i) {
                            phi_41448_ = (_e7529 + 128i);
                        }
                        let _e7535 = phi_41448_;
                        phi_41449_ = _e7535;
                        if (_e7535 >= 128i) {
                            phi_41449_ = (_e7535 - 128i);
                        }
                        let _e7539 = phi_41449_;
                        let _e7540 = (_e7539 + 1i);
                        let _e7542 = select(_e7540, 0i, (_e7540 == 128i));
                        let _e7547 = (_e7523 + (max(_e7531, 0i) * 128i));
                        let _e7548 = (_e7547 + _e7539);
                        let _e7553 = global_4.member[(_e7548 >> bitcast<u32>(1i))];
                        if ((_e7548 & 1i) == 0i) {
                            phi_41455_ = _e7553.xy;
                        } else {
                            phi_41455_ = _e7553.zw;
                        }
                        let _e7559 = phi_41455_;
                        let _e7561 = unpack2x16float(_e7559.x);
                        let _e7568 = (_e7547 + _e7542);
                        let _e7573 = global_4.member[(_e7568 >> bitcast<u32>(1i))];
                        if ((_e7568 & 1i) == 0i) {
                            phi_41457_ = _e7573.xy;
                        } else {
                            phi_41457_ = _e7573.zw;
                        }
                        let _e7579 = phi_41457_;
                        let _e7581 = unpack2x16float(_e7579.x);
                        let _e7589 = (_e7523 + (min((_e7531 + 1i), 63i) * 128i));
                        let _e7590 = (_e7589 + _e7539);
                        let _e7595 = global_4.member[(_e7590 >> bitcast<u32>(1i))];
                        if ((_e7590 & 1i) == 0i) {
                            phi_41460_ = _e7595.xy;
                        } else {
                            phi_41460_ = _e7595.zw;
                        }
                        let _e7601 = phi_41460_;
                        let _e7603 = unpack2x16float(_e7601.x);
                        let _e7610 = (_e7589 + _e7542);
                        let _e7615 = global_4.member[(_e7610 >> bitcast<u32>(1i))];
                        if ((_e7610 & 1i) == 0i) {
                            phi_41461_ = _e7615.xy;
                        } else {
                            phi_41461_ = _e7615.zw;
                        }
                        let _e7621 = phi_41461_;
                        let _e7623 = unpack2x16float(_e7621.x);
                        let _e7631 = vec3(_e7527.x);
                        let _e7641 = (_e7347 * (1f - _e7290));
                        phi_42967_ = (_e7288 + ((mix(mix(mix(vec3<f32>(_e7447.x, _e7447.y, unpack2x16float(_e7445.y).x), vec3<f32>(_e7467.x, _e7467.y, unpack2x16float(_e7465.y).x), _e7517), mix(vec3<f32>(_e7489.x, _e7489.y, unpack2x16float(_e7487.y).x), vec3<f32>(_e7509.x, _e7509.y, unpack2x16float(_e7507.y).x), _e7517), vec3(_e7413.y)), mix(mix(vec3<f32>(_e7561.x, _e7561.y, unpack2x16float(_e7559.y).x), vec3<f32>(_e7581.x, _e7581.y, unpack2x16float(_e7579.y).x), _e7631), mix(vec3<f32>(_e7603.x, _e7603.y, unpack2x16float(_e7601.y).x), vec3<f32>(_e7623.x, _e7623.y, unpack2x16float(_e7621.y).x), _e7631), vec3(_e7527.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e7358.w) * _e7641));
                        phi_42966_ = (_e7290 + _e7641);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7646 = phi_42967_;
                        let _e7648 = phi_42966_;
                        phi_41496_ = _e7646;
                        phi_41430_ = _e7648;
                        phi_41429_ = (_e7292 + 1i);
                    }
                }
                let _e7651 = local_85;
                let _e7655 = local_86;
                phi_41539_ = (_e7655 + (_e5996 * (1f - _e7651)));
            }
            let _e7658 = phi_41539_;
            let _e7661 = ((((vec3(((max(((dot(_e4442, _e1425) * 0.65f) + (_e5793 * 0.35f)), 0f) * _e5772) + (max(((_e5793 + 0.3f) * 0.7692308f), 0f) * _e5770))) * _e2078) * _e2069) * _e5792) + ((_e7281 * _e2165) * _e5791));
            let _e7663 = max(dot(_e1436, _e1431), 0.0001f);
            let _e7664 = clamp(_e5793, 0f, 1f);
            let _e7672 = clamp(dot(_e1436, _e1433), 0f, 1f);
            let _e7675 = (((_e7672 * _e7672) * -0.999976f) + 1f);
            let _e7681 = sqrt((((_e7663 * _e7663) * 0.999976f) + 0.00002401f));
            let _e7697 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1431, _e1433), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e7675) * _e7675) * max(((_e7664 * _e7681) + (_e7663 * sqrt((((_e7664 * _e7664) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e7664) * _e2078) * _e2069) * _e5792);
            let _e7700 = global.member_13[3u];
            phi_41611_ = _e7661;
            phi_41574_ = _e7697;
            if (_e7700 > 0.5f) {
                let _e7703 = global.member_11;
                let _e7708 = global.member_11[3u];
                let _e7710 = global_3;
                let _e7713 = global.member_12;
                let _e7718 = global.member_13;
                let _e7721 = clamp(floor((_e7710.xy * _e7713.xy)), vec2<f32>(0f, 0f), (_e7718.xy - vec2<f32>(1f, 1f)));
                let _e7726 = global.member_12[2u];
                let _e7730 = global.member_12[3u];
                let _e7735 = global.member_13[2u];
                let _e7740 = global.member_13[1u];
                let _e7746 = global.member_13[0u];
                let _e7750 = u32(((((clamp(floor(((log2(max((dot(_e7703.xyz, _e1429) + _e7708), 0.000001f)) * _e7726) + _e7730)), 0f, (_e7735 - 1f)) * _e7740) + _e7721.y) * _e7746) + _e7721.x));
                let _e7757 = global_21.member[(_e7750 >> bitcast<u32>(2i))][(_e7750 & 3u)];
                let _e7758 = (_e7757 & 65535u);
                phi_41612_ = _e7661;
                phi_41575_ = _e7697;
                phi_41571_ = _e7758;
                loop {
                    let _e7762 = phi_41612_;
                    let _e7764 = phi_41575_;
                    let _e7766 = phi_41571_;
                    local_140 = _e7762;
                    local_141 = _e7764;
                    if (_e7766 < (_e7758 + (_e7757 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7769 = (_e7766 / 3u);
                        let _e7776 = global_22.member[(_e7769 >> bitcast<u32>(2i))][(_e7769 & 3u)];
                        let _e7782 = ((_e7776 >> bitcast<u32>(((_e7766 - (_e7769 * 3u)) * 10u))) & 1023u);
                        let _e7785 = global_17.member[_e7782];
                        let _e7787 = (_e7785.xyz - _e1429);
                        let _e7788 = dot(_e7787, _e7787);
                        let _e7790 = (_e7788 * _e7785.w);
                        let _e7793 = clamp((1f - (_e7790 * _e7790)), 0f, 1f);
                        let _e7796 = (_e7787 * inverseSqrt(max(_e7788, 0.00000001f)));
                        let _e7799 = global_19.member[_e7782];
                        let _e7802 = global_20.member[_e7782];
                        let _e7810 = clamp(((dot(-(_e7796), _e7802.xyz) * _e7799.w) + _e7802.w), 0f, 1f);
                        let _e7818 = ((_e7799.xyz * ((((_e7793 * _e7793) * _e7810) * _e7810) / max(_e7788, 0.0001f))) * _e5792);
                        let _e7819 = dot(_e1436, _e7796);
                        let _e7835 = normalize((_e7796 + _e1431));
                        let _e7836 = clamp(_e7819, 0f, 1f);
                        let _e7844 = clamp(dot(_e1436, _e7835), 0f, 1f);
                        let _e7847 = (((_e7844 * _e7844) * -0.999976f) + 1f);
                        phi_41612_ = (_e7762 + (vec3(((max(((dot(_e4442, _e7796) * 0.65f) + (_e7819 * 0.35f)), 0f) * _e5772) + (max(((_e7819 + 0.3f) * 0.7692308f), 0f) * _e5770))) * _e7818));
                        phi_41575_ = (_e7764 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1431, _e7835), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e7847) * _e7847) * max(((_e7836 * _e7681) + (_e7663 * sqrt((((_e7836 * _e7836) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e7836) * _e7818));
                        phi_41571_ = (_e7766 + bitcast<u32>(1i));
                    }
                }
                let _e15037 = local_140;
                phi_41611_ = _e15037;
                let _e15040 = local_141;
                phi_41574_ = _e15040;
            }
            let _e7868 = phi_41611_;
            let _e7870 = phi_41574_;
            if _e5816 {
                let _e7875 = textureSample(global_7, global_8, (((vec2<f32>(_e7663, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_41572_ = _e7875.xy;
            } else {
                phi_41572_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e7663))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e7885 = phi_41572_;
            let _e7890 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e7885.x) + vec3(_e7885.y));
            let _e7894 = (_e7870 + ((_e7890 * _e7658) * mix(1f, _e5791, 0.7f)));
            phi_42382_ = _e7894;
            phi_41745_ = ((((_e5774 * _e2071) * _e7868) * (vec3<f32>(1f, 1f, 1f) - _e7890)) + _e7894);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e7902 = global_23.member_3[1u];
                    let _e7905 = global_23.member_3[0u];
                    if ((_e7905 <= 0f) || (_e7902 <= 0f)) {
                        phi_40617_ = _e1421;
                        break;
                    }
                    let _e7909 = global_12;
                    let _e7910 = dpdx(_e7909);
                    let _e7911 = dpdy(_e7909);
                    let _e7915 = (max(length(_e7910), length(_e7911)) * _e7902);
                    let _e7917 = (1f - smoothstep(0.25f, 0.7f, _e7915));
                    if (_e7917 <= 0f) {
                        phi_40617_ = _e1421;
                        break;
                    }
                    let _e7919 = (_e7909 * _e7902);
                    let _e7920 = floor(_e7919);
                    let _e7921 = (_e7919 - _e7920);
                    let _e7925 = ((_e7921 * _e7921) * (vec3<f32>(3f, 3f, 3f) - (_e7921 * 2f)));
                    let _e7930 = bitcast<vec3<u32>>(vec3<i32>(_e7920));
                    let _e7939 = ((((_e7930.x * 1597334677u) ^ (_e7930.y * 3812015801u)) ^ (_e7930.z * 2798796415u)) * 1597334677u);
                    let _e7944 = f32(((_e7939 ^ (_e7939 >> bitcast<u32>(16i))) & 65535u));
                    let _e7945 = (_e7944 * 0.000015259022f);
                    let _e7948 = bitcast<vec3<u32>>(vec3<i32>((_e7920 + vec3<f32>(1f, 0f, 0f))));
                    let _e7957 = ((((_e7948.x * 1597334677u) ^ (_e7948.y * 3812015801u)) ^ (_e7948.z * 2798796415u)) * 1597334677u);
                    let _e7963 = (f32(((_e7957 ^ (_e7957 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7966 = bitcast<vec3<u32>>(vec3<i32>((_e7920 + vec3<f32>(0f, 1f, 0f))));
                    let _e7975 = ((((_e7966.x * 1597334677u) ^ (_e7966.y * 3812015801u)) ^ (_e7966.z * 2798796415u)) * 1597334677u);
                    let _e7981 = (f32(((_e7975 ^ (_e7975 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7984 = bitcast<vec3<u32>>(vec3<i32>((_e7920 + vec3<f32>(1f, 1f, 0f))));
                    let _e7993 = ((((_e7984.x * 1597334677u) ^ (_e7984.y * 3812015801u)) ^ (_e7984.z * 2798796415u)) * 1597334677u);
                    let _e7999 = (f32(((_e7993 ^ (_e7993 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8002 = bitcast<vec3<u32>>(vec3<i32>((_e7920 + vec3<f32>(0f, 0f, 1f))));
                    let _e8011 = ((((_e8002.x * 1597334677u) ^ (_e8002.y * 3812015801u)) ^ (_e8002.z * 2798796415u)) * 1597334677u);
                    let _e8017 = (f32(((_e8011 ^ (_e8011 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8020 = bitcast<vec3<u32>>(vec3<i32>((_e7920 + vec3<f32>(1f, 0f, 1f))));
                    let _e8029 = ((((_e8020.x * 1597334677u) ^ (_e8020.y * 3812015801u)) ^ (_e8020.z * 2798796415u)) * 1597334677u);
                    let _e8035 = (f32(((_e8029 ^ (_e8029 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8038 = bitcast<vec3<u32>>(vec3<i32>((_e7920 + vec3<f32>(0f, 1f, 1f))));
                    let _e8047 = ((((_e8038.x * 1597334677u) ^ (_e8038.y * 3812015801u)) ^ (_e8038.z * 2798796415u)) * 1597334677u);
                    let _e8053 = (f32(((_e8047 ^ (_e8047 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8056 = bitcast<vec3<u32>>(vec3<i32>((_e7920 + vec3<f32>(1f, 1f, 1f))));
                    let _e8065 = ((((_e8056.x * 1597334677u) ^ (_e8056.y * 3812015801u)) ^ (_e8056.z * 2798796415u)) * 1597334677u);
                    let _e8072 = (_e7963 - _e7945);
                    let _e8073 = (_e7981 - _e7945);
                    let _e8074 = (_e8017 - _e7945);
                    let _e8075 = (_e7945 - _e7963);
                    let _e8077 = ((_e8075 - _e7981) + _e7999);
                    let _e8080 = (((_e7945 - _e7981) - _e8017) + _e8053);
                    let _e8082 = ((_e8075 - _e8017) + _e8035);
                    let _e8090 = ((((((((_e7944 * -0.000015259022f) + _e7963) + _e7981) - _e7999) + _e8017) - _e8035) - _e8053) + (f32(((_e8065 ^ (_e8065 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e8100 = (_e8077 * _e7925.x);
                    let _e8103 = (_e8080 * _e7925.y);
                    let _e8106 = (_e8082 * _e7925.z);
                    let _e8110 = ((_e8090 * _e7925.x) * _e7925.y);
                    let _e8112 = (((((((_e7945 + (_e8072 * _e7925.x)) + (_e8073 * _e7925.y)) + (_e8074 * _e7925.z)) + (_e8100 * _e7925.y)) + (_e8103 * _e7925.z)) + (_e8106 * _e7925.x)) + (_e8110 * _e7925.z));
                    let _e8130 = (((_e7921 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e7921)) * vec3<f32>((((_e8072 + (_e8077 * _e7925.y)) + _e8106) + ((_e8090 * _e7925.y) * _e7925.z)), (((_e8073 + (_e8080 * _e7925.z)) + _e8100) + ((_e8090 * _e7925.z) * _e7925.x)), (((_e8074 + (_e8082 * _e7925.x)) + _e8103) + _e8110)));
                    let _e8135 = (1f - _e8112);
                    let _e8142 = ((_e7919 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e8143 = floor(_e8142);
                    let _e8144 = (_e8142 - _e8143);
                    let _e8148 = ((_e8144 * _e8144) * (vec3<f32>(3f, 3f, 3f) - (_e8144 * 2f)));
                    let _e8153 = bitcast<vec3<u32>>(vec3<i32>(_e8143));
                    let _e8162 = ((((_e8153.x * 1597334677u) ^ (_e8153.y * 3812015801u)) ^ (_e8153.z * 2798796415u)) * 1597334677u);
                    let _e8167 = f32(((_e8162 ^ (_e8162 >> bitcast<u32>(16i))) & 65535u));
                    let _e8168 = (_e8167 * 0.000015259022f);
                    let _e8171 = bitcast<vec3<u32>>(vec3<i32>((_e8143 + vec3<f32>(1f, 0f, 0f))));
                    let _e8180 = ((((_e8171.x * 1597334677u) ^ (_e8171.y * 3812015801u)) ^ (_e8171.z * 2798796415u)) * 1597334677u);
                    let _e8186 = (f32(((_e8180 ^ (_e8180 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8189 = bitcast<vec3<u32>>(vec3<i32>((_e8143 + vec3<f32>(0f, 1f, 0f))));
                    let _e8198 = ((((_e8189.x * 1597334677u) ^ (_e8189.y * 3812015801u)) ^ (_e8189.z * 2798796415u)) * 1597334677u);
                    let _e8204 = (f32(((_e8198 ^ (_e8198 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8207 = bitcast<vec3<u32>>(vec3<i32>((_e8143 + vec3<f32>(1f, 1f, 0f))));
                    let _e8216 = ((((_e8207.x * 1597334677u) ^ (_e8207.y * 3812015801u)) ^ (_e8207.z * 2798796415u)) * 1597334677u);
                    let _e8222 = (f32(((_e8216 ^ (_e8216 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8225 = bitcast<vec3<u32>>(vec3<i32>((_e8143 + vec3<f32>(0f, 0f, 1f))));
                    let _e8234 = ((((_e8225.x * 1597334677u) ^ (_e8225.y * 3812015801u)) ^ (_e8225.z * 2798796415u)) * 1597334677u);
                    let _e8240 = (f32(((_e8234 ^ (_e8234 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8243 = bitcast<vec3<u32>>(vec3<i32>((_e8143 + vec3<f32>(1f, 0f, 1f))));
                    let _e8252 = ((((_e8243.x * 1597334677u) ^ (_e8243.y * 3812015801u)) ^ (_e8243.z * 2798796415u)) * 1597334677u);
                    let _e8258 = (f32(((_e8252 ^ (_e8252 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8261 = bitcast<vec3<u32>>(vec3<i32>((_e8143 + vec3<f32>(0f, 1f, 1f))));
                    let _e8270 = ((((_e8261.x * 1597334677u) ^ (_e8261.y * 3812015801u)) ^ (_e8261.z * 2798796415u)) * 1597334677u);
                    let _e8276 = (f32(((_e8270 ^ (_e8270 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8279 = bitcast<vec3<u32>>(vec3<i32>((_e8143 + vec3<f32>(1f, 1f, 1f))));
                    let _e8288 = ((((_e8279.x * 1597334677u) ^ (_e8279.y * 3812015801u)) ^ (_e8279.z * 2798796415u)) * 1597334677u);
                    let _e8298 = (_e8168 - _e8186);
                    let _e8300 = ((_e8298 - _e8204) + _e8222);
                    let _e8303 = (((_e8168 - _e8204) - _e8240) + _e8276);
                    let _e8305 = ((_e8298 - _e8240) + _e8258);
                    let _e8313 = ((((((((_e8167 * -0.000015259022f) + _e8186) + _e8204) - _e8222) + _e8240) - _e8258) - _e8276) + (f32(((_e8288 ^ (_e8288 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e8339 = (((_e8144 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e8144)) * vec3<f32>(((((_e8186 - _e8168) + (_e8300 * _e8148.y)) + (_e8305 * _e8148.z)) + ((_e8313 * _e8148.y) * _e8148.z)), ((((_e8204 - _e8168) + (_e8303 * _e8148.z)) + (_e8300 * _e8148.x)) + ((_e8313 * _e8148.z) * _e8148.x)), ((((_e8240 - _e8168) + (_e8305 * _e8148.x)) + (_e8303 * _e8148.y)) + ((_e8313 * _e8148.x) * _e8148.y))));
                    let _e8353 = (((vec4<f32>(_e8112, _e8130.x, _e8130.y, _e8130.z).yzw * (((4f * _e8135) * _e8135) * _e8135)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e8339.x, _e8339.y, _e8339.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e7915 * 2.9f))))) * ((0.25f * _e7905) * _e7917));
                    let _e8356 = dpdx(_e1429);
                    let _e8357 = dpdy(_e1429);
                    let _e8358 = cross(_e8357, _e1421);
                    let _e8360 = dot(_e8356, _e8358);
                    let _e8361 = abs(_e8360);
                    if (_e8361 < 0.00000000000000000001f) {
                        phi_40617_ = _e1421;
                        break;
                    }
                    phi_40617_ = normalize(((_e1421 * _e8361) - (((_e8358 * dot(_e8353, _e7910)) + (cross(_e1421, _e8356) * dot(_e8353, _e7911))) * sign(_e8360))));
                    break;
                }
            }
            let _e8372 = phi_40617_;
            let _e8374 = max(dot(_e8372, _e1431), 0.0001f);
            let _e8378 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e2071, vec3(_e4341));
            let _e8381 = global_23.member[3u];
            let _e8383 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e8381), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e8384 = (_e8381 > 0f);
            phi_22552_ = _e8384;
            if _e8384 {
                let _e8387 = global_23.member_1[0u];
                phi_22552_ = (_e8387 > 0f);
            }
            let _e8390 = phi_22552_;
            let _e8393 = global_23.member_1[3u];
            let _e8395 = (_e8390 && (_e8393 <= 0.5f));
            if _e8390 {
                let _e8398 = global_23.member_1[1u];
                phi_40618_ = _e8398;
            } else {
                phi_40618_ = 0f;
            }
            let _e8400 = phi_40618_;
            let _e8401 = (_e8400 > 0f);
            phi_40619_ = 0f;
            if (_e8395 || _e8401) {
                let _e8403 = fwidth(_e1436);
                let _e8405 = fwidth(_e1429);
                phi_40619_ = clamp((length(_e8403) / max(length(_e8405), 0.0000001f)), 0f, 400f);
            }
            let _e8411 = phi_40619_;
            let _e8412 = max(_e8411, 2f);
            if _e8395 {
                let _e8414 = global_23.member;
                let _e8418 = global_23.member_1[0u];
                phi_40620_ = 0i;
                loop {
                    let _e8423 = phi_40620_;
                    if (_e8423 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8427 = (((_e8414.xyz * (_e8418 * 0.5f)) * _e8411) * select(1.72f, 0.52f, (_e8423 == 0i)));
                        let _e8428 = (_e8427 * 1.3556262f);
                        local_3[_e8423] = cos(_e8428);
                        local_2[_e8423] = sin(_e8428);
                        let _e8433 = (_e8427 * 2.85697f);
                        local_1[_e8423] = cos(_e8433);
                        local[_e8423] = sin(_e8433);
                        phi_40620_ = (_e8423 + 1i);
                    }
                }
            }
            if _e8395 {
                phi_40626_ = normalize(mix(_e8372, _e1436, vec3(_e8383.x)));
            } else {
                phi_40626_ = _e8372;
            }
            let _e8444 = phi_40626_;
            if _e8395 {
                phi_40628_ = normalize(mix(_e8372, _e1436, vec3((_e8383.y * 0.6f))));
            } else {
                phi_40628_ = _e8372;
            }
            let _e8451 = phi_40628_;
            if _e8395 {
                phi_40630_ = normalize(mix(_e8372, _e1436, vec3((_e8383.z * 0.4f))));
            } else {
                phi_40630_ = _e8372;
            }
            let _e8458 = phi_40630_;
            let _e8460 = dot(_e8451, _e1425);
            let _e8462 = vec3<f32>(dot(_e8444, _e1425), _e8460, dot(_e8458, _e1425));
            if _e8395 {
                let _e8463 = clamp(_e8462, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e8467 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e8463 * _e8463)), vec3<f32>(0f, 0f, 0f)));
                phi_40632_ = vec3<f32>(0f, 0f, 0f);
                phi_40631_ = 0i;
                loop {
                    let _e8469 = phi_40632_;
                    let _e8471 = phi_40631_;
                    local_87 = _e8469;
                    if (_e8471 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8476 = local_3[_e8471];
                        let _e8479 = local_2[_e8471];
                        let _e8483 = local_3[_e8471];
                        let _e8485 = local_2[_e8471];
                        let _e8493 = local_1[_e8471];
                        let _e8496 = local[_e8471];
                        let _e8500 = local_1[_e8471];
                        let _e8502 = local[_e8471];
                        phi_40632_ = (_e8469 + ((((max(_e8463, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e8463 * _e8476) - (_e8467 * _e8479)), vec3<f32>(0f, 0f, 0f)) + max(((_e8463 * _e8483) + (_e8467 * _e8485)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e8463 * _e8493) - (_e8467 * _e8496)), vec3<f32>(0f, 0f, 0f)) + max(((_e8463 * _e8500) + (_e8467 * _e8502)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e8471 == 0i))));
                        phi_40631_ = (_e8471 + 1i);
                    }
                }
                let _e8516 = local_87;
                phi_40633_ = mix(max(_e8462, vec3<f32>(0f, 0f, 0f)), _e8516, _e8383);
            } else {
                phi_40633_ = vec3(max(_e8460, 0f));
            }
            let _e8521 = phi_40633_;
            let _e8523 = ((_e8521 * _e2078) * _e2069);
            switch bitcast<i32>(0u) {
                default: {
                    let _e8526 = clamp(dot(_e8372, _e1425), 0f, 1f);
                    if (_e8526 <= 0f) {
                        phi_40640_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e8529 = clamp(dot(_e8372, _e1433), 0f, 1f);
                    let _e8539 = global_23.member_2[0u];
                    let _e8541 = clamp((_e4343 * _e8539), 0.045f, 1f);
                    let _e8542 = (_e8541 * _e8541);
                    let _e8543 = (_e8542 * _e8542);
                    let _e8544 = (_e8529 * _e8529);
                    let _e8547 = ((_e8544 * (_e8543 - 1f)) + 1f);
                    let _e8551 = (_e8374 * _e8374);
                    let _e8552 = (1f - _e8543);
                    let _e8557 = (_e8526 * _e8526);
                    let _e8565 = ((_e8543 / ((3.1415927f * _e8547) * _e8547)) * (0.5f / max(((_e8526 * sqrt(((_e8551 * _e8552) + _e8543))) + (_e8374 * sqrt(((_e8557 * _e8552) + _e8543)))), 0.00001f)));
                    let _e8568 = global_23.member_2[3u];
                    phi_40639_ = _e8565;
                    if (_e8568 > 0.5f) {
                        let _e8572 = global_23.member_2[1u];
                        let _e8574 = clamp((_e4343 * _e8572), 0.045f, 1f);
                        let _e8575 = (_e8574 * _e8574);
                        let _e8576 = (_e8575 * _e8575);
                        let _e8579 = ((_e8544 * (_e8576 - 1f)) + 1f);
                        let _e8583 = (1f - _e8576);
                        let _e8598 = global_23.member_2[2u];
                        phi_40639_ = mix(_e8565, ((_e8576 / ((3.1415927f * _e8579) * _e8579)) * (0.5f / max(((_e8526 * sqrt(((_e8551 * _e8583) + _e8576))) + (_e8374 * sqrt(((_e8557 * _e8583) + _e8576)))), 0.00001f))), _e8598);
                    }
                    let _e8601 = phi_40639_;
                    phi_40640_ = ((_e8378 + ((vec3<f32>(1f, 1f, 1f) - _e8378) * pow((1f - clamp(dot(_e1431, _e1433), 0f, 1f)), 5f))) * ((_e8601 * 3.1415927f) * _e8526));
                    break;
                }
            }
            let _e8606 = phi_40640_;
            let _e8608 = ((_e8606 * _e2078) * _e2069);
            phi_22681_ = _e8401;
            if _e8401 {
                phi_22681_ = (dot(_e1436, _e1425) < 0.1f);
            }
            let _e8612 = phi_22681_;
            phi_22687_ = _e8612;
            if _e8612 {
                phi_22687_ = (_e2077 > 0f);
            }
            let _e8615 = phi_22687_;
            phi_40940_ = _e8523;
            if _e8615 {
                if _e1439 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e8619 = global.member_21[0u];
                            let _e8620 = i32(_e8619);
                            if ((_e1442 < 0.5f) || (_e8620 == 0i)) {
                                let _e8627 = global_23.member_1[1u];
                                let _e8630 = ((1200f / _e8412) / (0.6f + (6f * _e8627)));
                                let _e8632 = (-(_e8630) * _e8630);
                                phi_40720_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8632 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8632 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8632 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8632 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8632 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8632 * 0.13495277f))));
                                break;
                            }
                            let _e8657 = global.member_20;
                            let _e8662 = global.member_20[3u];
                            let _e8663 = (dot(_e8657.xyz, _e1429) + _e8662);
                            phi_40645_ = 0i;
                            loop {
                                let _e8665 = phi_40645_;
                                local_88 = _e8665;
                                local_89 = _e8665;
                                local_90 = _e8665;
                                local_91 = _e8665;
                                local_92 = _e8665;
                                local_98 = _e8665;
                                local_99 = _e8665;
                                let _e8667 = (_e8665 < (_e8620 - 1i));
                                phi_24372_ = _e8667;
                                if _e8667 {
                                    let _e8670 = global.member_16[_e8665];
                                    phi_24372_ = (_e8663 > _e8670);
                                }
                                let _e8673 = phi_24372_;
                                if _e8673 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_40645_ = (_e8665 + 1i);
                                }
                            }
                            let _e8677 = local_88;
                            let _e8679 = global.member_16[_e8677];
                            if (_e8663 > _e8679) {
                                let _e8684 = global_23.member_1[1u];
                                let _e8687 = ((1200f / _e8412) / (0.6f + (6f * _e8684)));
                                let _e8689 = (-(_e8687) * _e8687);
                                phi_40720_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8689 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8689 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8689 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8689 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8689 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8689 * 0.13495277f))));
                                break;
                            }
                            let _e8715 = local_89;
                            let _e8717 = global.member_18[_e8715];
                            let _e8721 = (_e1429 - (_e1436 * max((_e8717 * 2f), 0.004f)));
                            let _e8723 = (_e8721 + (_e1425 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e8727 = local_90;
                                    let _e8729 = global.member_14[_e8727];
                                    let _e8734 = (_e8729 * vec4<f32>(_e8723.x, _e8723.y, _e8723.z, 1f));
                                    let _e8736 = (_e8734.x < 0f);
                                    phi_24561_ = _e8736;
                                    local_97 = _e8729;
                                    local_100 = _e8729;
                                    local_101 = _e8729;
                                    local_102 = _e8729;
                                    if !(_e8736) {
                                        phi_24561_ = (_e8734.x > 1f);
                                    }
                                    let _e8740 = phi_24561_;
                                    phi_24568_ = _e8740;
                                    if !(_e8740) {
                                        phi_24568_ = (_e8734.y < 0f);
                                    }
                                    let _e8745 = phi_24568_;
                                    phi_24575_ = _e8745;
                                    if !(_e8745) {
                                        phi_24575_ = (_e8734.y > 1f);
                                    }
                                    let _e8750 = phi_24575_;
                                    if _e8750 {
                                        phi_40664_ = 1f;
                                        break;
                                    }
                                    let _e8752 = local_91;
                                    let _e8756 = local_92;
                                    let _e8762 = global.member_23;
                                    let _e8763 = _e8762.xy;
                                    let _e8764 = (vec2<f32>(f32((_e8752 & 1i)), f32((_e8756 >> bitcast<u32>(1i)))) * _e8763);
                                    let _e8766 = min(_e8734.z, 1f);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8770 = global.member_25[2u];
                                            local_93 = _e8770;
                                            if (_e8770 <= 0f) {
                                                let _e8774 = global.member_22[2u];
                                                phi_40647_ = _e8774;
                                                break;
                                            }
                                            let _e8777 = global.member_14[0i];
                                            let _e8797 = global.member_25[3u];
                                            phi_40647_ = max((_e8797 * (length(vec3<f32>(_e8729[0].x, _e8729[1].x, _e8729[2].x)) / length(vec3<f32>(_e8777[0].x, _e8777[1].x, _e8777[2].x)))), min(_e8797, 1f));
                                            break;
                                        }
                                    }
                                    let _e8802 = phi_40647_;
                                    let _e8805 = (_e8764 + (_e8734.xy * _e8763));
                                    let _e8807 = global.member_22;
                                    let _e8808 = _e8807.xy;
                                    let _e8809 = (_e8808 * 0.5f);
                                    let _e8810 = (_e8764 + _e8809);
                                    let _e8812 = ((_e8764 + _e8763) - _e8809);
                                    let _e8817 = vec4<f32>(_e8810.x, _e8810.y, _e8812.x, _e8812.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8820 = local_93;
                                            let _e8821 = i32(_e8820);
                                            if (_e8821 > 0i) {
                                                let _e8824 = global_3;
                                                let _e8830 = (fract((52.982918f * fract(dot(_e8824.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_40663_ = vec2<f32>(cos(_e8830), sin(_e8830));
                                                phi_40661_ = 0f;
                                                phi_40660_ = 0f;
                                                phi_40659_ = 0i;
                                                loop {
                                                    let _e8837 = phi_40663_;
                                                    let _e8839 = phi_40661_;
                                                    let _e8841 = phi_40660_;
                                                    let _e8843 = phi_40659_;
                                                    local_94 = _e8841;
                                                    local_95 = _e8839;
                                                    if (_e8843 < _e8821) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8847 = ((f32(_e8843) + 0.5f) * (1f / f32(_e8821)));
                                                        let _e8851 = (1f - (0.5f * _e8847));
                                                        let _e8856 = clamp((_e8805 + ((_e8837 * sqrt(_e8847)) * (_e8808 * _e8802))), _e8817.xy, _e8817.zw);
                                                        let _e8861 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8856.x, _e8856.y, _e8766).xy, _e8766);
                                                        phi_40663_ = vec2<f32>(((_e8837.x * -0.7373688f) - (_e8837.y * 0.6754903f)), ((_e8837.x * 0.6754903f) + (_e8837.y * -0.7373688f)));
                                                        phi_40661_ = (_e8839 + _e8851);
                                                        phi_40660_ = (_e8841 + (_e8851 * _e8861));
                                                        phi_40659_ = (_e8843 + 1i);
                                                    }
                                                }
                                                let _e8876 = local_94;
                                                let _e8878 = local_95;
                                                phi_40662_ = (_e8876 / _e8878);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e8883 = global.member_22[2u];
                                                    let _e8884 = i32(_e8883);
                                                    if (_e8884 <= 0i) {
                                                        let _e8888 = clamp(_e8805, _e8817.xy, _e8817.zw);
                                                        let _e8893 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8888.x, _e8888.y, _e8766).xy, _e8766);
                                                        phi_40658_ = _e8893;
                                                        break;
                                                    }
                                                    let _e8895 = ((_e8805 / _e8808) + vec2<f32>(0.5f, 0.5f));
                                                    let _e8896 = floor(_e8895);
                                                    let _e8897 = (_e8895 - _e8896);
                                                    let _e8899 = (_e8884 == 1i);
                                                    if _e8899 {
                                                        let _e8900 = (_e8897 * 2f);
                                                        local_32[0i] = (vec2<f32>(3f, 3f) - _e8900);
                                                        local_32[1i] = (vec2<f32>(1f, 1f) + _e8900);
                                                        let _e8906 = local_32[0i];
                                                        local_33[0i] = (((vec2<f32>(2f, 2f) - _e8897) / _e8906) - vec2<f32>(1f, 1f));
                                                        let _e8910 = local_32[1i];
                                                        local_33[1i] = ((_e8897 / _e8910) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e8914 = (_e8897 * 3f);
                                                        local_32[0i] = (vec2<f32>(4f, 4f) - _e8914);
                                                        local_32[1i] = vec2<f32>(7f, 7f);
                                                        local_32[2i] = (vec2<f32>(1f, 1f) + _e8914);
                                                        let _e8922 = local_32[0i];
                                                        local_33[0i] = (((vec2<f32>(3f, 3f) - (_e8897 * 2f)) / _e8922) - vec2<f32>(2f, 2f));
                                                        let _e8927 = local_32[1i];
                                                        local_33[1i] = ((vec2<f32>(3f, 3f) + _e8897) / _e8927);
                                                        let _e8930 = local_32[2i];
                                                        local_33[2i] = ((_e8897 / _e8930) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e8935 = select(3i, 2i, _e8899);
                                                    phi_40651_ = 0f;
                                                    phi_40648_ = 0i;
                                                    loop {
                                                        let _e8937 = phi_40651_;
                                                        let _e8939 = phi_40648_;
                                                        local_96 = _e8937;
                                                        if (_e8939 < _e8935) {
                                                            phi_40657_ = _e8937;
                                                            phi_40654_ = 0i;
                                                            loop {
                                                                let _e8942 = phi_40657_;
                                                                let _e8944 = phi_40654_;
                                                                local_142 = _e8942;
                                                                if (_e8944 < _e8935) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e8948 = local_33[_e8944][0u];
                                                                    let _e8951 = local_33[_e8939][1u];
                                                                    let _e8957 = clamp((_e8808 * ((_e8896 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8948, _e8951))), _e8817.xy, _e8817.zw);
                                                                    let _e8960 = local_32[_e8944][0u];
                                                                    let _e8963 = local_32[_e8939][1u];
                                                                    let _e8969 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8957.x, _e8957.y, _e8766).xy, _e8766);
                                                                    phi_40657_ = (_e8942 + ((_e8960 * _e8963) * _e8969));
                                                                    phi_40654_ = (_e8944 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15078 = local_142;
                                                            phi_40651_ = _e15078;
                                                            phi_40648_ = (_e8939 + 1i);
                                                        }
                                                    }
                                                    let _e8975 = local_96;
                                                    phi_40658_ = (_e8975 * select(0.0069444445f, 0.0625f, _e8899));
                                                    break;
                                                }
                                            }
                                            let _e8978 = phi_40658_;
                                            phi_40662_ = _e8978;
                                            break;
                                        }
                                    }
                                    let _e8980 = phi_40662_;
                                    phi_40664_ = _e8980;
                                    break;
                                }
                            }
                            let _e8982 = phi_40664_;
                            if (_e8982 <= 0f) {
                                phi_40720_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_40667_ = vec3<f32>(1f, 1f, 1f);
                            phi_40666_ = vec3<f32>(0f, 0f, 0f);
                            phi_40665_ = 0i;
                            loop {
                                let _e8985 = phi_40667_;
                                let _e8987 = phi_40666_;
                                let _e8989 = phi_40665_;
                                local_146 = _e8987;
                                if (_e8989 < 4i) {
                                    local_34 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e8992 = local_34[_e8989];
                                    let _e8996 = global_23.member_1[1u];
                                    let _e8999 = ((_e8992 * 1000f) / (0.6f + (6f * _e8996)));
                                    let _e9001 = (-(_e8999) * _e8999);
                                    let _e9024 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9001 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9001 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9001 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9001 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9001 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9001 * 0.13495277f))));
                                    local_35 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e9027 = local_35[_e8989];
                                    let _e9029 = (_e8721 + (_e1425 * _e9027));
                                    local_143 = _e9024;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e9036 = local_97;
                                            let _e9037 = (_e9036 * vec4<f32>(_e9029.x, _e9029.y, _e9029.z, 1f));
                                            let _e9039 = (_e9037.x < 0f);
                                            phi_25083_ = _e9039;
                                            if !(_e9039) {
                                                phi_25083_ = (_e9037.x > 1f);
                                            }
                                            let _e9043 = phi_25083_;
                                            phi_25090_ = _e9043;
                                            if !(_e9043) {
                                                phi_25090_ = (_e9037.y < 0f);
                                            }
                                            let _e9048 = phi_25090_;
                                            phi_25097_ = _e9048;
                                            if !(_e9048) {
                                                phi_25097_ = (_e9037.y > 1f);
                                            }
                                            let _e9053 = phi_25097_;
                                            if _e9053 {
                                                phi_40697_ = 1f;
                                                break;
                                            }
                                            let _e9055 = local_98;
                                            let _e9059 = local_99;
                                            let _e9065 = global.member_23;
                                            let _e9066 = _e9065.xy;
                                            let _e9067 = (vec2<f32>(f32((_e9055 & 1i)), f32((_e9059 >> bitcast<u32>(1i)))) * _e9066);
                                            let _e9069 = min(_e9037.z, 1f);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9073 = global.member_25[2u];
                                                    local_103 = _e9073;
                                                    if (_e9073 <= 0f) {
                                                        let _e9077 = global.member_22[2u];
                                                        phi_40680_ = _e9077;
                                                        break;
                                                    }
                                                    let _e9080 = global.member_14[0i];
                                                    let _e9082 = local_100;
                                                    let _e9086 = local_101;
                                                    let _e9090 = local_102;
                                                    let _e9106 = global.member_25[3u];
                                                    phi_40680_ = max((_e9106 * (length(vec3<f32>(_e9082[0].x, _e9086[1].x, _e9090[2].x)) / length(vec3<f32>(_e9080[0].x, _e9080[1].x, _e9080[2].x)))), min(_e9106, 1f));
                                                    break;
                                                }
                                            }
                                            let _e9111 = phi_40680_;
                                            let _e9114 = (_e9067 + (_e9037.xy * _e9066));
                                            let _e9116 = global.member_22;
                                            let _e9117 = _e9116.xy;
                                            let _e9118 = (_e9117 * 0.5f);
                                            let _e9119 = (_e9067 + _e9118);
                                            let _e9121 = ((_e9067 + _e9066) - _e9118);
                                            let _e9126 = vec4<f32>(_e9119.x, _e9119.y, _e9121.x, _e9121.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9129 = local_103;
                                                    let _e9130 = i32(_e9129);
                                                    if (_e9130 > 0i) {
                                                        let _e9133 = global_3;
                                                        let _e9139 = (fract((52.982918f * fract(dot(_e9133.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                        phi_40696_ = vec2<f32>(cos(_e9139), sin(_e9139));
                                                        phi_40694_ = 0f;
                                                        phi_40693_ = 0f;
                                                        phi_40692_ = 0i;
                                                        loop {
                                                            let _e9146 = phi_40696_;
                                                            let _e9148 = phi_40694_;
                                                            let _e9150 = phi_40693_;
                                                            let _e9152 = phi_40692_;
                                                            local_104 = _e9150;
                                                            local_105 = _e9148;
                                                            if (_e9152 < _e9130) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e9156 = ((f32(_e9152) + 0.5f) * (1f / f32(_e9130)));
                                                                let _e9160 = (1f - (0.5f * _e9156));
                                                                let _e9165 = clamp((_e9114 + ((_e9146 * sqrt(_e9156)) * (_e9117 * _e9111))), _e9126.xy, _e9126.zw);
                                                                let _e9170 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9165.x, _e9165.y, _e9069).xy, _e9069);
                                                                phi_40696_ = vec2<f32>(((_e9146.x * -0.7373688f) - (_e9146.y * 0.6754903f)), ((_e9146.x * 0.6754903f) + (_e9146.y * -0.7373688f)));
                                                                phi_40694_ = (_e9148 + _e9160);
                                                                phi_40693_ = (_e9150 + (_e9160 * _e9170));
                                                                phi_40692_ = (_e9152 + 1i);
                                                            }
                                                        }
                                                        let _e9185 = local_104;
                                                        let _e9187 = local_105;
                                                        phi_40695_ = (_e9185 / _e9187);
                                                        break;
                                                    }
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e9192 = global.member_22[2u];
                                                            let _e9193 = i32(_e9192);
                                                            if (_e9193 <= 0i) {
                                                                let _e9197 = clamp(_e9114, _e9126.xy, _e9126.zw);
                                                                let _e9202 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9197.x, _e9197.y, _e9069).xy, _e9069);
                                                                phi_40691_ = _e9202;
                                                                break;
                                                            }
                                                            let _e9204 = ((_e9114 / _e9117) + vec2<f32>(0.5f, 0.5f));
                                                            let _e9205 = floor(_e9204);
                                                            let _e9206 = (_e9204 - _e9205);
                                                            let _e9208 = (_e9193 == 1i);
                                                            if _e9208 {
                                                                let _e9209 = (_e9206 * 2f);
                                                                local_30[0i] = (vec2<f32>(3f, 3f) - _e9209);
                                                                local_30[1i] = (vec2<f32>(1f, 1f) + _e9209);
                                                                let _e9215 = local_30[0i];
                                                                local_31[0i] = (((vec2<f32>(2f, 2f) - _e9206) / _e9215) - vec2<f32>(1f, 1f));
                                                                let _e9219 = local_30[1i];
                                                                local_31[1i] = ((_e9206 / _e9219) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e9223 = (_e9206 * 3f);
                                                                local_30[0i] = (vec2<f32>(4f, 4f) - _e9223);
                                                                local_30[1i] = vec2<f32>(7f, 7f);
                                                                local_30[2i] = (vec2<f32>(1f, 1f) + _e9223);
                                                                let _e9231 = local_30[0i];
                                                                local_31[0i] = (((vec2<f32>(3f, 3f) - (_e9206 * 2f)) / _e9231) - vec2<f32>(2f, 2f));
                                                                let _e9236 = local_30[1i];
                                                                local_31[1i] = ((vec2<f32>(3f, 3f) + _e9206) / _e9236);
                                                                let _e9239 = local_30[2i];
                                                                local_31[2i] = ((_e9206 / _e9239) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e9244 = select(3i, 2i, _e9208);
                                                            phi_40684_ = 0f;
                                                            phi_40681_ = 0i;
                                                            loop {
                                                                let _e9246 = phi_40684_;
                                                                let _e9248 = phi_40681_;
                                                                local_106 = _e9246;
                                                                if (_e9248 < _e9244) {
                                                                    phi_40690_ = _e9246;
                                                                    phi_40687_ = 0i;
                                                                    loop {
                                                                        let _e9251 = phi_40690_;
                                                                        let _e9253 = phi_40687_;
                                                                        local_145 = _e9251;
                                                                        if (_e9253 < _e9244) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e9257 = local_31[_e9253][0u];
                                                                            let _e9260 = local_31[_e9248][1u];
                                                                            let _e9266 = clamp((_e9117 * ((_e9205 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9257, _e9260))), _e9126.xy, _e9126.zw);
                                                                            let _e9269 = local_30[_e9253][0u];
                                                                            let _e9272 = local_30[_e9248][1u];
                                                                            let _e9278 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9266.x, _e9266.y, _e9069).xy, _e9069);
                                                                            phi_40690_ = (_e9251 + ((_e9269 * _e9272) * _e9278));
                                                                            phi_40687_ = (_e9253 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e15112 = local_145;
                                                                    phi_40684_ = _e15112;
                                                                    phi_40681_ = (_e9248 + 1i);
                                                                }
                                                            }
                                                            let _e9284 = local_106;
                                                            phi_40691_ = (_e9284 * select(0.0069444445f, 0.0625f, _e9208));
                                                            break;
                                                        }
                                                    }
                                                    let _e9287 = phi_40691_;
                                                    phi_40695_ = _e9287;
                                                    break;
                                                }
                                            }
                                            let _e9289 = phi_40695_;
                                            phi_40697_ = _e9289;
                                            break;
                                        }
                                    }
                                    let _e9291 = phi_40697_;
                                    local_144 = (_e8987 + ((_e8985 - _e9024) * _e9291));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e15088 = local_143;
                                    phi_40667_ = _e15088;
                                    let _e15091 = local_144;
                                    phi_40666_ = _e15091;
                                    phi_40665_ = (_e8989 + 1i);
                                }
                            }
                            let _e15122 = local_146;
                            phi_40720_ = _e15122;
                            break;
                        }
                    }
                    let _e9296 = phi_40720_;
                    phi_40721_ = _e9296;
                } else {
                    let _e9300 = global_23.member_1[1u];
                    let _e9303 = ((1200f / _e8412) / (0.6f + (6f * _e9300)));
                    let _e9305 = (-(_e9303) * _e9303);
                    phi_40721_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9305 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9305 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9305 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9305 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9305 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9305 * 0.13495277f))));
                }
                let _e9330 = phi_40721_;
                let _e9331 = dot(_e1436, _e1425);
                phi_40940_ = (_e8523 + ((_e9330 * _e2078) * (((smoothstep(0.1f, -0.3f, _e9331) * clamp((0.3f - _e9331), 0f, 1f)) * _e8400) * 2f)));
            }
            let _e9342 = phi_40940_;
            let _e9345 = global.member_13[3u];
            phi_40974_ = _e8608;
            phi_40939_ = _e9342;
            if (_e9345 > 0.5f) {
                let _e9348 = global.member_11;
                let _e9353 = global.member_11[3u];
                let _e9355 = global_3;
                let _e9356 = _e9355.xy;
                let _e9358 = global.member_12;
                let _e9363 = global.member_13;
                let _e9366 = clamp(floor((_e9356 * _e9358.xy)), vec2<f32>(0f, 0f), (_e9363.xy - vec2<f32>(1f, 1f)));
                let _e9371 = global.member_12[2u];
                let _e9375 = global.member_12[3u];
                let _e9380 = global.member_13[2u];
                let _e9385 = global.member_13[1u];
                let _e9391 = global.member_13[0u];
                let _e9395 = u32(((((clamp(floor(((log2(max((dot(_e9348.xyz, _e1429) + _e9353), 0.000001f)) * _e9371) + _e9375)), 0f, (_e9380 - 1f)) * _e9385) + _e9366.y) * _e9391) + _e9366.x));
                let _e9402 = global_21.member[(_e9395 >> bitcast<u32>(2i))][(_e9395 & 3u)];
                let _e9403 = (_e9402 & 65535u);
                phi_41005_ = _e8608;
                phi_40941_ = _e9342;
                phi_40753_ = _e9403;
                loop {
                    let _e9407 = phi_41005_;
                    let _e9409 = phi_40941_;
                    let _e9411 = phi_40753_;
                    local_158 = _e9407;
                    local_159 = _e9409;
                    if (_e9411 < (_e9403 + (_e9402 >> bitcast<u32>(16i)))) {
                        let _e9414 = (_e9411 / 3u);
                        let _e9421 = global_22.member[(_e9414 >> bitcast<u32>(2i))][(_e9414 & 3u)];
                        let _e9427 = ((_e9421 >> bitcast<u32>(((_e9411 - (_e9414 * 3u)) * 10u))) & 1023u);
                        let _e9430 = global_17.member[_e9427];
                        let _e9432 = (_e9430.xyz - _e1429);
                        let _e9433 = dot(_e9432, _e9432);
                        let _e9435 = (_e9433 * _e9430.w);
                        let _e9438 = clamp((1f - (_e9435 * _e9435)), 0f, 1f);
                        let _e9441 = (_e9432 * inverseSqrt(max(_e9433, 0.00000001f)));
                        let _e9444 = global_19.member[_e9427];
                        let _e9447 = global_20.member[_e9427];
                        let _e9455 = clamp(((dot(-(_e9441), _e9447.xyz) * _e9444.w) + _e9447.w), 0f, 1f);
                        let _e9462 = (_e9444.xyz * ((((_e9438 * _e9438) * _e9455) * _e9455) / max(_e9433, 0.0001f)));
                        if _e1439 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e9466 = global.member_21[2u];
                                    let _e9467 = u32(_e9466);
                                    if (_e9427 < _e9467) {
                                        let _e9471 = global.member_26[_e9427];
                                        let _e9474 = global.member_15[_e9427];
                                        let _e9483 = (_e9471.z * max((_e9474 * vec4<f32>(_e1429.x, _e1429.y, _e1429.z, 1f)).w, 0f));
                                        let _e9486 = global.member_25[0u];
                                        let _e9492 = global.member_25[1u];
                                        let _e9495 = ((_e1429 + (_e1436 * (_e9483 * _e9486))) + (_e9441 * (_e9483 * _e9492)));
                                        let _e9500 = (_e9474 * vec4<f32>(_e9495.x, _e9495.y, _e9495.z, 1f));
                                        if (_e9500.w <= 0f) {
                                            phi_41068_ = 1f;
                                            break;
                                        }
                                        let _e9505 = (_e9500.xyz / vec3(_e9500.w));
                                        let _e9507 = (_e9505.x < 0f);
                                        phi_25835_ = _e9507;
                                        if !(_e9507) {
                                            phi_25835_ = (_e9505.x > 1f);
                                        }
                                        let _e9511 = phi_25835_;
                                        phi_25842_ = _e9511;
                                        if !(_e9511) {
                                            phi_25842_ = (_e9505.y < 0f);
                                        }
                                        let _e9516 = phi_25842_;
                                        phi_25849_ = _e9516;
                                        if !(_e9516) {
                                            phi_25849_ = (_e9505.y > 1f);
                                        }
                                        let _e9521 = phi_25849_;
                                        phi_25856_ = _e9521;
                                        if !(_e9521) {
                                            phi_25856_ = (_e9505.z > 1f);
                                        }
                                        let _e9526 = phi_25856_;
                                        if _e9526 {
                                            phi_41068_ = 1f;
                                            break;
                                        }
                                        let _e9529 = _e9471.xy;
                                        let _e9531 = global.member_23;
                                        let _e9532 = _e9531.zw;
                                        let _e9535 = global.member_25[3u];
                                        let _e9537 = (_e9529 + (_e9505.xy * _e9532));
                                        let _e9539 = global.member_22;
                                        let _e9540 = _e9539.xy;
                                        let _e9541 = (_e9540 * 0.5f);
                                        let _e9542 = (_e9529 + _e9541);
                                        let _e9544 = ((_e9529 + _e9532) - _e9541);
                                        let _e9549 = vec4<f32>(_e9542.x, _e9542.y, _e9544.x, _e9544.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e9553 = global.member_25[2u];
                                                let _e9554 = i32(_e9553);
                                                if (_e9554 > 0i) {
                                                    let _e9561 = (fract((52.982918f * fract(dot(_e9356, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                    phi_41067_ = vec2<f32>(cos(_e9561), sin(_e9561));
                                                    phi_41065_ = 0f;
                                                    phi_41064_ = 0f;
                                                    phi_41063_ = 0i;
                                                    loop {
                                                        let _e9568 = phi_41067_;
                                                        let _e9570 = phi_41065_;
                                                        let _e9572 = phi_41064_;
                                                        let _e9574 = phi_41063_;
                                                        local_107 = _e9572;
                                                        local_108 = _e9570;
                                                        if (_e9574 < _e9554) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9578 = ((f32(_e9574) + 0.5f) * (1f / f32(_e9554)));
                                                            let _e9582 = (1f - (0.5f * _e9578));
                                                            let _e9587 = clamp((_e9537 + ((_e9568 * sqrt(_e9578)) * (_e9540 * _e9535))), _e9549.xy, _e9549.zw);
                                                            let _e9592 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9587.x, _e9587.y, _e9505.z).xy, _e9505.z);
                                                            phi_41067_ = vec2<f32>(((_e9568.x * -0.7373688f) - (_e9568.y * 0.6754903f)), ((_e9568.x * 0.6754903f) + (_e9568.y * -0.7373688f)));
                                                            phi_41065_ = (_e9570 + _e9582);
                                                            phi_41064_ = (_e9572 + (_e9582 * _e9592));
                                                            phi_41063_ = (_e9574 + 1i);
                                                        }
                                                    }
                                                    let _e9607 = local_107;
                                                    let _e9609 = local_108;
                                                    phi_41066_ = (_e9607 / _e9609);
                                                    break;
                                                }
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e9614 = global.member_22[2u];
                                                        let _e9615 = i32(_e9614);
                                                        if (_e9615 <= 0i) {
                                                            let _e9619 = clamp(_e9537, _e9549.xy, _e9549.zw);
                                                            let _e9624 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9619.x, _e9619.y, _e9505.z).xy, _e9505.z);
                                                            phi_41062_ = _e9624;
                                                            break;
                                                        }
                                                        let _e9626 = ((_e9537 / _e9540) + vec2<f32>(0.5f, 0.5f));
                                                        let _e9627 = floor(_e9626);
                                                        let _e9628 = (_e9626 - _e9627);
                                                        let _e9630 = (_e9615 == 1i);
                                                        if _e9630 {
                                                            let _e9631 = (_e9628 * 2f);
                                                            local_26[0i] = (vec2<f32>(3f, 3f) - _e9631);
                                                            local_26[1i] = (vec2<f32>(1f, 1f) + _e9631);
                                                            let _e9637 = local_26[0i];
                                                            local_27[0i] = (((vec2<f32>(2f, 2f) - _e9628) / _e9637) - vec2<f32>(1f, 1f));
                                                            let _e9641 = local_26[1i];
                                                            local_27[1i] = ((_e9628 / _e9641) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e9645 = (_e9628 * 3f);
                                                            local_26[0i] = (vec2<f32>(4f, 4f) - _e9645);
                                                            local_26[1i] = vec2<f32>(7f, 7f);
                                                            local_26[2i] = (vec2<f32>(1f, 1f) + _e9645);
                                                            let _e9653 = local_26[0i];
                                                            local_27[0i] = (((vec2<f32>(3f, 3f) - (_e9628 * 2f)) / _e9653) - vec2<f32>(2f, 2f));
                                                            let _e9658 = local_26[1i];
                                                            local_27[1i] = ((vec2<f32>(3f, 3f) + _e9628) / _e9658);
                                                            let _e9661 = local_26[2i];
                                                            local_27[2i] = ((_e9628 / _e9661) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e9666 = select(3i, 2i, _e9630);
                                                        phi_41055_ = 0f;
                                                        phi_41052_ = 0i;
                                                        loop {
                                                            let _e9668 = phi_41055_;
                                                            let _e9670 = phi_41052_;
                                                            local_109 = _e9668;
                                                            if (_e9670 < _e9666) {
                                                                phi_41061_ = _e9668;
                                                                phi_41058_ = 0i;
                                                                loop {
                                                                    let _e9673 = phi_41061_;
                                                                    let _e9675 = phi_41058_;
                                                                    local_149 = _e9673;
                                                                    if (_e9675 < _e9666) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e9679 = local_27[_e9675][0u];
                                                                        let _e9682 = local_27[_e9670][1u];
                                                                        let _e9688 = clamp((_e9540 * ((_e9627 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9679, _e9682))), _e9549.xy, _e9549.zw);
                                                                        let _e9691 = local_26[_e9675][0u];
                                                                        let _e9694 = local_26[_e9670][1u];
                                                                        let _e9700 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9688.x, _e9688.y, _e9505.z).xy, _e9505.z);
                                                                        phi_41061_ = (_e9673 + ((_e9691 * _e9694) * _e9700));
                                                                        phi_41058_ = (_e9675 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e15144 = local_149;
                                                                phi_41055_ = _e15144;
                                                                phi_41052_ = (_e9670 + 1i);
                                                            }
                                                        }
                                                        let _e9706 = local_109;
                                                        phi_41062_ = (_e9706 * select(0.0069444445f, 0.0625f, _e9630));
                                                        break;
                                                    }
                                                }
                                                let _e9709 = phi_41062_;
                                                phi_41066_ = _e9709;
                                                break;
                                            }
                                        }
                                        let _e9711 = phi_41066_;
                                        phi_41068_ = _e9711;
                                        break;
                                    }
                                    let _e9712 = (_e9427 - _e9467);
                                    let _e9715 = global.member_21[3u];
                                    if (_e9712 >= u32(_e9715)) {
                                        phi_41068_ = 1f;
                                        break;
                                    }
                                    let _e9720 = global.member_27[_e9712];
                                    let _e9723 = global.member_28[_e9712];
                                    let _e9725 = _e9720.xyz;
                                    let _e9728 = (_e9720.w * length((_e1429 - _e9725)));
                                    let _e9731 = global.member_25[0u];
                                    let _e9737 = global.member_25[1u];
                                    let _e9741 = (((_e1429 + (_e1436 * (_e9728 * _e9731))) + (_e9441 * (_e9728 * _e9737))) - _e9725);
                                    let _e9742 = abs(_e9741);
                                    let _e9745 = (_e9742.x >= _e9742.y);
                                    phi_25928_ = _e9745;
                                    if _e9745 {
                                        phi_25928_ = (_e9742.x >= _e9742.z);
                                    }
                                    let _e9749 = phi_25928_;
                                    if _e9749 {
                                        phi_41034_ = select(1i, 0i, (_e9741.x > 0f));
                                        phi_41032_ = _e9742.x;
                                    } else {
                                        let _e9754 = (_e9742.y >= _e9742.z);
                                        if _e9754 {
                                            phi_41035_ = select(3i, 2i, (_e9741.y > 0f));
                                        } else {
                                            phi_41035_ = select(5i, 4i, (_e9741.z > 0f));
                                        }
                                        let _e9762 = phi_41035_;
                                        phi_41034_ = _e9762;
                                        phi_41032_ = select(_e9742.z, _e9742.y, _e9754);
                                    }
                                    let _e9765 = phi_41034_;
                                    let _e9767 = phi_41032_;
                                    if (_e9767 <= 0f) {
                                        phi_41068_ = 1f;
                                        break;
                                    }
                                    local_28 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e9770 = local_28[_e9765];
                                    local_29 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e9773 = local_29[_e9765];
                                    let _e9778 = global.member_24[2u];
                                    let _e9781 = (vec2<f32>(dot(_e9741, _e9770), dot(_e9741, _e9773)) / vec2((_e9767 * _e9778)));
                                    let _e9785 = (_e9723.z + (_e9723.w / _e9767));
                                    if (_e9785 > 1f) {
                                        phi_41068_ = 1f;
                                        break;
                                    }
                                    let _e9800 = global.member_24;
                                    let _e9801 = _e9800.xy;
                                    let _e9803 = (_e9723.xy + (vec2<f32>(f32((_e9765 - (i32(floor((f32(_e9765) / f32(3i)))) * 3i))), f32((_e9765 / 3i))) * _e9801));
                                    let _e9813 = global.member_25[3u];
                                    let _e9815 = (_e9803 + (vec2<f32>((0.5f + (0.5f * _e9781.x)), (0.5f - (0.5f * _e9781.y))) * _e9801));
                                    let _e9817 = global.member_22;
                                    let _e9818 = _e9817.xy;
                                    let _e9819 = (_e9818 * 0.5f);
                                    let _e9820 = (_e9803 + _e9819);
                                    let _e9822 = ((_e9803 + _e9801) - _e9819);
                                    let _e9827 = vec4<f32>(_e9820.x, _e9820.y, _e9822.x, _e9822.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e9831 = global.member_25[2u];
                                            let _e9832 = i32(_e9831);
                                            if (_e9832 > 0i) {
                                                let _e9839 = (fract((52.982918f * fract(dot(_e9356, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_41051_ = vec2<f32>(cos(_e9839), sin(_e9839));
                                                phi_41049_ = 0f;
                                                phi_41048_ = 0f;
                                                phi_41047_ = 0i;
                                                loop {
                                                    let _e9846 = phi_41051_;
                                                    let _e9848 = phi_41049_;
                                                    let _e9850 = phi_41048_;
                                                    let _e9852 = phi_41047_;
                                                    local_110 = _e9850;
                                                    local_111 = _e9848;
                                                    if (_e9852 < _e9832) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9856 = ((f32(_e9852) + 0.5f) * (1f / f32(_e9832)));
                                                        let _e9860 = (1f - (0.5f * _e9856));
                                                        let _e9865 = clamp((_e9815 + ((_e9846 * sqrt(_e9856)) * (_e9818 * _e9813))), _e9827.xy, _e9827.zw);
                                                        let _e9870 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9865.x, _e9865.y, _e9785).xy, _e9785);
                                                        phi_41051_ = vec2<f32>(((_e9846.x * -0.7373688f) - (_e9846.y * 0.6754903f)), ((_e9846.x * 0.6754903f) + (_e9846.y * -0.7373688f)));
                                                        phi_41049_ = (_e9848 + _e9860);
                                                        phi_41048_ = (_e9850 + (_e9860 * _e9870));
                                                        phi_41047_ = (_e9852 + 1i);
                                                    }
                                                }
                                                let _e9885 = local_110;
                                                let _e9887 = local_111;
                                                phi_41050_ = (_e9885 / _e9887);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9892 = global.member_22[2u];
                                                    let _e9893 = i32(_e9892);
                                                    if (_e9893 <= 0i) {
                                                        let _e9897 = clamp(_e9815, _e9827.xy, _e9827.zw);
                                                        let _e9902 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9897.x, _e9897.y, _e9785).xy, _e9785);
                                                        phi_41046_ = _e9902;
                                                        break;
                                                    }
                                                    let _e9904 = ((_e9815 / _e9818) + vec2<f32>(0.5f, 0.5f));
                                                    let _e9905 = floor(_e9904);
                                                    let _e9906 = (_e9904 - _e9905);
                                                    let _e9908 = (_e9893 == 1i);
                                                    if _e9908 {
                                                        let _e9909 = (_e9906 * 2f);
                                                        local_24[0i] = (vec2<f32>(3f, 3f) - _e9909);
                                                        local_24[1i] = (vec2<f32>(1f, 1f) + _e9909);
                                                        let _e9915 = local_24[0i];
                                                        local_25[0i] = (((vec2<f32>(2f, 2f) - _e9906) / _e9915) - vec2<f32>(1f, 1f));
                                                        let _e9919 = local_24[1i];
                                                        local_25[1i] = ((_e9906 / _e9919) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e9923 = (_e9906 * 3f);
                                                        local_24[0i] = (vec2<f32>(4f, 4f) - _e9923);
                                                        local_24[1i] = vec2<f32>(7f, 7f);
                                                        local_24[2i] = (vec2<f32>(1f, 1f) + _e9923);
                                                        let _e9931 = local_24[0i];
                                                        local_25[0i] = (((vec2<f32>(3f, 3f) - (_e9906 * 2f)) / _e9931) - vec2<f32>(2f, 2f));
                                                        let _e9936 = local_24[1i];
                                                        local_25[1i] = ((vec2<f32>(3f, 3f) + _e9906) / _e9936);
                                                        let _e9939 = local_24[2i];
                                                        local_25[2i] = ((_e9906 / _e9939) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e9944 = select(3i, 2i, _e9908);
                                                    phi_41039_ = 0f;
                                                    phi_41036_ = 0i;
                                                    loop {
                                                        let _e9946 = phi_41039_;
                                                        let _e9948 = phi_41036_;
                                                        local_112 = _e9946;
                                                        if (_e9948 < _e9944) {
                                                            phi_41045_ = _e9946;
                                                            phi_41042_ = 0i;
                                                            loop {
                                                                let _e9951 = phi_41045_;
                                                                let _e9953 = phi_41042_;
                                                                local_150 = _e9951;
                                                                if (_e9953 < _e9944) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e9957 = local_25[_e9953][0u];
                                                                    let _e9960 = local_25[_e9948][1u];
                                                                    let _e9966 = clamp((_e9818 * ((_e9905 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9957, _e9960))), _e9827.xy, _e9827.zw);
                                                                    let _e9969 = local_24[_e9953][0u];
                                                                    let _e9972 = local_24[_e9948][1u];
                                                                    let _e9978 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9966.x, _e9966.y, _e9785).xy, _e9785);
                                                                    phi_41045_ = (_e9951 + ((_e9969 * _e9972) * _e9978));
                                                                    phi_41042_ = (_e9953 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15163 = local_150;
                                                            phi_41039_ = _e15163;
                                                            phi_41036_ = (_e9948 + 1i);
                                                        }
                                                    }
                                                    let _e9984 = local_112;
                                                    phi_41046_ = (_e9984 * select(0.0069444445f, 0.0625f, _e9908));
                                                    break;
                                                }
                                            }
                                            let _e9987 = phi_41046_;
                                            phi_41050_ = _e9987;
                                            break;
                                        }
                                    }
                                    let _e9989 = phi_41050_;
                                    phi_41068_ = _e9989;
                                    break;
                                }
                            }
                            let _e9991 = phi_41068_;
                            phi_41069_ = _e9991;
                        } else {
                            phi_41069_ = 1f;
                        }
                        let _e9993 = phi_41069_;
                        let _e9995 = dot(_e8451, _e9441);
                        let _e9997 = vec3<f32>(dot(_e8444, _e9441), _e9995, dot(_e8458, _e9441));
                        if _e8395 {
                            let _e9998 = clamp(_e9997, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e10002 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e9998 * _e9998)), vec3<f32>(0f, 0f, 0f)));
                            phi_41071_ = vec3<f32>(0f, 0f, 0f);
                            phi_41070_ = 0i;
                            loop {
                                let _e10004 = phi_41071_;
                                let _e10006 = phi_41070_;
                                local_113 = _e10004;
                                if (_e10006 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e10011 = local_3[_e10006];
                                    let _e10014 = local_2[_e10006];
                                    let _e10018 = local_3[_e10006];
                                    let _e10020 = local_2[_e10006];
                                    let _e10028 = local_1[_e10006];
                                    let _e10031 = local[_e10006];
                                    let _e10035 = local_1[_e10006];
                                    let _e10037 = local[_e10006];
                                    phi_41071_ = (_e10004 + ((((max(_e9998, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e9998 * _e10011) - (_e10002 * _e10014)), vec3<f32>(0f, 0f, 0f)) + max(((_e9998 * _e10018) + (_e10002 * _e10020)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e9998 * _e10028) - (_e10002 * _e10031)), vec3<f32>(0f, 0f, 0f)) + max(((_e9998 * _e10035) + (_e10002 * _e10037)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e10006 == 0i))));
                                    phi_41070_ = (_e10006 + 1i);
                                }
                            }
                            let _e10051 = local_113;
                            phi_41072_ = mix(max(_e9997, vec3<f32>(0f, 0f, 0f)), _e10051, _e8383);
                        } else {
                            phi_41072_ = vec3(max(_e9995, 0f));
                        }
                        let _e10056 = phi_41072_;
                        let _e10059 = (_e9409 + ((_e10056 * _e9462) * _e9993));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e10062 = normalize((_e9441 + _e1431));
                                let _e10064 = clamp(dot(_e8372, _e9441), 0f, 1f);
                                if (_e10064 <= 0f) {
                                    phi_41120_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e10067 = clamp(dot(_e8372, _e10062), 0f, 1f);
                                let _e10077 = global_23.member_2[0u];
                                let _e10079 = clamp((_e4343 * _e10077), 0.045f, 1f);
                                let _e10080 = (_e10079 * _e10079);
                                let _e10081 = (_e10080 * _e10080);
                                let _e10082 = (_e10067 * _e10067);
                                let _e10085 = ((_e10082 * (_e10081 - 1f)) + 1f);
                                let _e10089 = (_e8374 * _e8374);
                                let _e10090 = (1f - _e10081);
                                let _e10095 = (_e10064 * _e10064);
                                let _e10103 = ((_e10081 / ((3.1415927f * _e10085) * _e10085)) * (0.5f / max(((_e10064 * sqrt(((_e10089 * _e10090) + _e10081))) + (_e8374 * sqrt(((_e10095 * _e10090) + _e10081)))), 0.00001f)));
                                let _e10106 = global_23.member_2[3u];
                                phi_41119_ = _e10103;
                                if (_e10106 > 0.5f) {
                                    let _e10110 = global_23.member_2[1u];
                                    let _e10112 = clamp((_e4343 * _e10110), 0.045f, 1f);
                                    let _e10113 = (_e10112 * _e10112);
                                    let _e10114 = (_e10113 * _e10113);
                                    let _e10117 = ((_e10082 * (_e10114 - 1f)) + 1f);
                                    let _e10121 = (1f - _e10114);
                                    let _e10136 = global_23.member_2[2u];
                                    phi_41119_ = mix(_e10103, ((_e10114 / ((3.1415927f * _e10117) * _e10117)) * (0.5f / max(((_e10064 * sqrt(((_e10089 * _e10121) + _e10114))) + (_e8374 * sqrt(((_e10095 * _e10121) + _e10114)))), 0.00001f))), _e10136);
                                }
                                let _e10139 = phi_41119_;
                                phi_41120_ = ((_e8378 + ((vec3<f32>(1f, 1f, 1f) - _e8378) * pow((1f - clamp(dot(_e1431, _e10062), 0f, 1f)), 5f))) * ((_e10139 * 3.1415927f) * _e10064));
                                break;
                            }
                        }
                        let _e10144 = phi_41120_;
                        local_147 = (_e9407 + ((_e10144 * _e9462) * _e9993));
                        phi_22799_ = _e8401;
                        if _e8401 {
                            phi_22799_ = (dot(_e1436, _e9441) < 0.1f);
                        }
                        let _e10151 = phi_22799_;
                        phi_42903_ = _e10059;
                        if _e10151 {
                            if _e1439 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e10155 = global.member_21[2u];
                                        let _e10158 = global.member_21[3u];
                                        if (_e9427 >= u32((_e10155 + _e10158))) {
                                            let _e10165 = global_23.member_1[1u];
                                            let _e10168 = ((1200f / _e8412) / (0.6f + (6f * _e10165)));
                                            let _e10170 = (-(_e10168) * _e10168);
                                            phi_41263_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e10170 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e10170 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e10170 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e10170 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e10170 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e10170 * 0.13495277f))));
                                            break;
                                        }
                                        let _e10195 = (_e1429 - (_e1436 * 0.004f));
                                        let _e10197 = (_e10195 + (_e9441 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e10199 = u32(_e10155);
                                                let _e10200 = (_e9427 < _e10199);
                                                local_120 = _e10200;
                                                local_124 = _e10199;
                                                if _e10200 {
                                                    let _e10203 = global.member_26[_e9427];
                                                    let _e10206 = global.member_15[_e9427];
                                                    let _e10215 = (_e10203.z * max((_e10206 * vec4<f32>(_e10197.x, _e10197.y, _e10197.z, 1f)).w, 0f));
                                                    let _e10218 = global.member_25[0u];
                                                    let _e10224 = global.member_25[1u];
                                                    let _e10227 = ((_e10197 + (_e1436 * (_e10215 * _e10218))) + (_e9441 * (_e10215 * _e10224)));
                                                    let _e10232 = (_e10206 * vec4<f32>(_e10227.x, _e10227.y, _e10227.z, 1f));
                                                    if (_e10232.w <= 0f) {
                                                        phi_41182_ = 1f;
                                                        break;
                                                    }
                                                    let _e10237 = (_e10232.xyz / vec3(_e10232.w));
                                                    let _e10239 = (_e10237.x < 0f);
                                                    phi_27288_ = _e10239;
                                                    if !(_e10239) {
                                                        phi_27288_ = (_e10237.x > 1f);
                                                    }
                                                    let _e10243 = phi_27288_;
                                                    phi_27295_ = _e10243;
                                                    if !(_e10243) {
                                                        phi_27295_ = (_e10237.y < 0f);
                                                    }
                                                    let _e10248 = phi_27295_;
                                                    phi_27302_ = _e10248;
                                                    if !(_e10248) {
                                                        phi_27302_ = (_e10237.y > 1f);
                                                    }
                                                    let _e10253 = phi_27302_;
                                                    phi_27309_ = _e10253;
                                                    if !(_e10253) {
                                                        phi_27309_ = (_e10237.z > 1f);
                                                    }
                                                    let _e10258 = phi_27309_;
                                                    if _e10258 {
                                                        phi_41182_ = 1f;
                                                        break;
                                                    }
                                                    let _e10261 = _e10203.xy;
                                                    let _e10263 = global.member_23;
                                                    let _e10264 = _e10263.zw;
                                                    let _e10267 = global.member_25[3u];
                                                    let _e10269 = (_e10261 + (_e10237.xy * _e10264));
                                                    let _e10271 = global.member_22;
                                                    let _e10272 = _e10271.xy;
                                                    let _e10273 = (_e10272 * 0.5f);
                                                    let _e10274 = (_e10261 + _e10273);
                                                    let _e10276 = ((_e10261 + _e10264) - _e10273);
                                                    let _e10281 = vec4<f32>(_e10274.x, _e10274.y, _e10276.x, _e10276.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e10285 = global.member_25[2u];
                                                            let _e10286 = i32(_e10285);
                                                            if (_e10286 > 0i) {
                                                                let _e10293 = (fract((52.982918f * fract(dot(_e9356, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                phi_41181_ = vec2<f32>(cos(_e10293), sin(_e10293));
                                                                phi_41179_ = 0f;
                                                                phi_41178_ = 0f;
                                                                phi_41177_ = 0i;
                                                                loop {
                                                                    let _e10300 = phi_41181_;
                                                                    let _e10302 = phi_41179_;
                                                                    let _e10304 = phi_41178_;
                                                                    let _e10306 = phi_41177_;
                                                                    local_114 = _e10304;
                                                                    local_115 = _e10302;
                                                                    if (_e10306 < _e10286) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e10310 = ((f32(_e10306) + 0.5f) * (1f / f32(_e10286)));
                                                                        let _e10314 = (1f - (0.5f * _e10310));
                                                                        let _e10319 = clamp((_e10269 + ((_e10300 * sqrt(_e10310)) * (_e10272 * _e10267))), _e10281.xy, _e10281.zw);
                                                                        let _e10324 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10319.x, _e10319.y, _e10237.z).xy, _e10237.z);
                                                                        phi_41181_ = vec2<f32>(((_e10300.x * -0.7373688f) - (_e10300.y * 0.6754903f)), ((_e10300.x * 0.6754903f) + (_e10300.y * -0.7373688f)));
                                                                        phi_41179_ = (_e10302 + _e10314);
                                                                        phi_41178_ = (_e10304 + (_e10314 * _e10324));
                                                                        phi_41177_ = (_e10306 + 1i);
                                                                    }
                                                                }
                                                                let _e10339 = local_114;
                                                                let _e10341 = local_115;
                                                                phi_41180_ = (_e10339 / _e10341);
                                                                break;
                                                            }
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e10346 = global.member_22[2u];
                                                                    let _e10347 = i32(_e10346);
                                                                    if (_e10347 <= 0i) {
                                                                        let _e10351 = clamp(_e10269, _e10281.xy, _e10281.zw);
                                                                        let _e10356 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10351.x, _e10351.y, _e10237.z).xy, _e10237.z);
                                                                        phi_41176_ = _e10356;
                                                                        break;
                                                                    }
                                                                    let _e10358 = ((_e10269 / _e10272) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e10359 = floor(_e10358);
                                                                    let _e10360 = (_e10358 - _e10359);
                                                                    let _e10362 = (_e10347 == 1i);
                                                                    if _e10362 {
                                                                        let _e10363 = (_e10360 * 2f);
                                                                        local_18[0i] = (vec2<f32>(3f, 3f) - _e10363);
                                                                        local_18[1i] = (vec2<f32>(1f, 1f) + _e10363);
                                                                        let _e10369 = local_18[0i];
                                                                        local_19[0i] = (((vec2<f32>(2f, 2f) - _e10360) / _e10369) - vec2<f32>(1f, 1f));
                                                                        let _e10373 = local_18[1i];
                                                                        local_19[1i] = ((_e10360 / _e10373) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e10377 = (_e10360 * 3f);
                                                                        local_18[0i] = (vec2<f32>(4f, 4f) - _e10377);
                                                                        local_18[1i] = vec2<f32>(7f, 7f);
                                                                        local_18[2i] = (vec2<f32>(1f, 1f) + _e10377);
                                                                        let _e10385 = local_18[0i];
                                                                        local_19[0i] = (((vec2<f32>(3f, 3f) - (_e10360 * 2f)) / _e10385) - vec2<f32>(2f, 2f));
                                                                        let _e10390 = local_18[1i];
                                                                        local_19[1i] = ((vec2<f32>(3f, 3f) + _e10360) / _e10390);
                                                                        let _e10393 = local_18[2i];
                                                                        local_19[2i] = ((_e10360 / _e10393) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e10398 = select(3i, 2i, _e10362);
                                                                    phi_41169_ = 0f;
                                                                    phi_41166_ = 0i;
                                                                    loop {
                                                                        let _e10400 = phi_41169_;
                                                                        let _e10402 = phi_41166_;
                                                                        local_116 = _e10400;
                                                                        if (_e10402 < _e10398) {
                                                                            phi_41175_ = _e10400;
                                                                            phi_41172_ = 0i;
                                                                            loop {
                                                                                let _e10405 = phi_41175_;
                                                                                let _e10407 = phi_41172_;
                                                                                local_151 = _e10405;
                                                                                if (_e10407 < _e10398) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e10411 = local_19[_e10407][0u];
                                                                                    let _e10414 = local_19[_e10402][1u];
                                                                                    let _e10420 = clamp((_e10272 * ((_e10359 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10411, _e10414))), _e10281.xy, _e10281.zw);
                                                                                    let _e10423 = local_18[_e10407][0u];
                                                                                    let _e10426 = local_18[_e10402][1u];
                                                                                    let _e10432 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10420.x, _e10420.y, _e10237.z).xy, _e10237.z);
                                                                                    phi_41175_ = (_e10405 + ((_e10423 * _e10426) * _e10432));
                                                                                    phi_41172_ = (_e10407 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e15191 = local_151;
                                                                            phi_41169_ = _e15191;
                                                                            phi_41166_ = (_e10402 + 1i);
                                                                        }
                                                                    }
                                                                    let _e10438 = local_116;
                                                                    phi_41176_ = (_e10438 * select(0.0069444445f, 0.0625f, _e10362));
                                                                    break;
                                                                }
                                                            }
                                                            let _e10441 = phi_41176_;
                                                            phi_41180_ = _e10441;
                                                            break;
                                                        }
                                                    }
                                                    let _e10443 = phi_41180_;
                                                    phi_41182_ = _e10443;
                                                    break;
                                                }
                                                let _e10444 = (_e9427 - _e10199);
                                                if (_e10444 >= u32(_e10158)) {
                                                    phi_41182_ = 1f;
                                                    break;
                                                }
                                                let _e10449 = global.member_27[_e10444];
                                                let _e10452 = global.member_28[_e10444];
                                                let _e10454 = _e10449.xyz;
                                                let _e10457 = (_e10449.w * length((_e10197 - _e10454)));
                                                let _e10460 = global.member_25[0u];
                                                let _e10466 = global.member_25[1u];
                                                let _e10470 = (((_e10197 + (_e1436 * (_e10457 * _e10460))) + (_e9441 * (_e10457 * _e10466))) - _e10454);
                                                let _e10471 = abs(_e10470);
                                                let _e10474 = (_e10471.x >= _e10471.y);
                                                phi_27381_ = _e10474;
                                                if _e10474 {
                                                    phi_27381_ = (_e10471.x >= _e10471.z);
                                                }
                                                let _e10478 = phi_27381_;
                                                if _e10478 {
                                                    phi_41148_ = select(1i, 0i, (_e10470.x > 0f));
                                                    phi_41146_ = _e10471.x;
                                                } else {
                                                    let _e10483 = (_e10471.y >= _e10471.z);
                                                    if _e10483 {
                                                        phi_41149_ = select(3i, 2i, (_e10470.y > 0f));
                                                    } else {
                                                        phi_41149_ = select(5i, 4i, (_e10470.z > 0f));
                                                    }
                                                    let _e10491 = phi_41149_;
                                                    phi_41148_ = _e10491;
                                                    phi_41146_ = select(_e10471.z, _e10471.y, _e10483);
                                                }
                                                let _e10494 = phi_41148_;
                                                let _e10496 = phi_41146_;
                                                if (_e10496 <= 0f) {
                                                    phi_41182_ = 1f;
                                                    break;
                                                }
                                                local_20 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e10499 = local_20[_e10494];
                                                local_21 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e10502 = local_21[_e10494];
                                                let _e10507 = global.member_24[2u];
                                                let _e10510 = (vec2<f32>(dot(_e10470, _e10499), dot(_e10470, _e10502)) / vec2((_e10496 * _e10507)));
                                                let _e10514 = (_e10452.z + (_e10452.w / _e10496));
                                                if (_e10514 > 1f) {
                                                    phi_41182_ = 1f;
                                                    break;
                                                }
                                                let _e10529 = global.member_24;
                                                let _e10530 = _e10529.xy;
                                                let _e10532 = (_e10452.xy + (vec2<f32>(f32((_e10494 - (i32(floor((f32(_e10494) / f32(3i)))) * 3i))), f32((_e10494 / 3i))) * _e10530));
                                                let _e10542 = global.member_25[3u];
                                                let _e10544 = (_e10532 + (vec2<f32>((0.5f + (0.5f * _e10510.x)), (0.5f - (0.5f * _e10510.y))) * _e10530));
                                                let _e10546 = global.member_22;
                                                let _e10547 = _e10546.xy;
                                                let _e10548 = (_e10547 * 0.5f);
                                                let _e10549 = (_e10532 + _e10548);
                                                let _e10551 = ((_e10532 + _e10530) - _e10548);
                                                let _e10556 = vec4<f32>(_e10549.x, _e10549.y, _e10551.x, _e10551.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e10560 = global.member_25[2u];
                                                        let _e10561 = i32(_e10560);
                                                        if (_e10561 > 0i) {
                                                            let _e10568 = (fract((52.982918f * fract(dot(_e9356, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                            phi_41165_ = vec2<f32>(cos(_e10568), sin(_e10568));
                                                            phi_41163_ = 0f;
                                                            phi_41162_ = 0f;
                                                            phi_41161_ = 0i;
                                                            loop {
                                                                let _e10575 = phi_41165_;
                                                                let _e10577 = phi_41163_;
                                                                let _e10579 = phi_41162_;
                                                                let _e10581 = phi_41161_;
                                                                local_117 = _e10579;
                                                                local_118 = _e10577;
                                                                if (_e10581 < _e10561) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e10585 = ((f32(_e10581) + 0.5f) * (1f / f32(_e10561)));
                                                                    let _e10589 = (1f - (0.5f * _e10585));
                                                                    let _e10594 = clamp((_e10544 + ((_e10575 * sqrt(_e10585)) * (_e10547 * _e10542))), _e10556.xy, _e10556.zw);
                                                                    let _e10599 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10594.x, _e10594.y, _e10514).xy, _e10514);
                                                                    phi_41165_ = vec2<f32>(((_e10575.x * -0.7373688f) - (_e10575.y * 0.6754903f)), ((_e10575.x * 0.6754903f) + (_e10575.y * -0.7373688f)));
                                                                    phi_41163_ = (_e10577 + _e10589);
                                                                    phi_41162_ = (_e10579 + (_e10589 * _e10599));
                                                                    phi_41161_ = (_e10581 + 1i);
                                                                }
                                                            }
                                                            let _e10614 = local_117;
                                                            let _e10616 = local_118;
                                                            phi_41164_ = (_e10614 / _e10616);
                                                            break;
                                                        }
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e10621 = global.member_22[2u];
                                                                let _e10622 = i32(_e10621);
                                                                if (_e10622 <= 0i) {
                                                                    let _e10626 = clamp(_e10544, _e10556.xy, _e10556.zw);
                                                                    let _e10631 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10626.x, _e10626.y, _e10514).xy, _e10514);
                                                                    phi_41160_ = _e10631;
                                                                    break;
                                                                }
                                                                let _e10633 = ((_e10544 / _e10547) + vec2<f32>(0.5f, 0.5f));
                                                                let _e10634 = floor(_e10633);
                                                                let _e10635 = (_e10633 - _e10634);
                                                                let _e10637 = (_e10622 == 1i);
                                                                if _e10637 {
                                                                    let _e10638 = (_e10635 * 2f);
                                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e10638);
                                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e10638);
                                                                    let _e10644 = local_16[0i];
                                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e10635) / _e10644) - vec2<f32>(1f, 1f));
                                                                    let _e10648 = local_16[1i];
                                                                    local_17[1i] = ((_e10635 / _e10648) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e10652 = (_e10635 * 3f);
                                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e10652);
                                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e10652);
                                                                    let _e10660 = local_16[0i];
                                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e10635 * 2f)) / _e10660) - vec2<f32>(2f, 2f));
                                                                    let _e10665 = local_16[1i];
                                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e10635) / _e10665);
                                                                    let _e10668 = local_16[2i];
                                                                    local_17[2i] = ((_e10635 / _e10668) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e10673 = select(3i, 2i, _e10637);
                                                                phi_41153_ = 0f;
                                                                phi_41150_ = 0i;
                                                                loop {
                                                                    let _e10675 = phi_41153_;
                                                                    let _e10677 = phi_41150_;
                                                                    local_119 = _e10675;
                                                                    if (_e10677 < _e10673) {
                                                                        phi_41159_ = _e10675;
                                                                        phi_41156_ = 0i;
                                                                        loop {
                                                                            let _e10680 = phi_41159_;
                                                                            let _e10682 = phi_41156_;
                                                                            local_152 = _e10680;
                                                                            if (_e10682 < _e10673) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e10686 = local_17[_e10682][0u];
                                                                                let _e10689 = local_17[_e10677][1u];
                                                                                let _e10695 = clamp((_e10547 * ((_e10634 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10686, _e10689))), _e10556.xy, _e10556.zw);
                                                                                let _e10698 = local_16[_e10682][0u];
                                                                                let _e10701 = local_16[_e10677][1u];
                                                                                let _e10707 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10695.x, _e10695.y, _e10514).xy, _e10514);
                                                                                phi_41159_ = (_e10680 + ((_e10698 * _e10701) * _e10707));
                                                                                phi_41156_ = (_e10682 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e15210 = local_152;
                                                                        phi_41153_ = _e15210;
                                                                        phi_41150_ = (_e10677 + 1i);
                                                                    }
                                                                }
                                                                let _e10713 = local_119;
                                                                phi_41160_ = (_e10713 * select(0.0069444445f, 0.0625f, _e10637));
                                                                break;
                                                            }
                                                        }
                                                        let _e10716 = phi_41160_;
                                                        phi_41164_ = _e10716;
                                                        break;
                                                    }
                                                }
                                                let _e10718 = phi_41164_;
                                                phi_41182_ = _e10718;
                                                break;
                                            }
                                        }
                                        let _e10720 = phi_41182_;
                                        if (_e10720 <= 0f) {
                                            phi_41263_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_41185_ = vec3<f32>(1f, 1f, 1f);
                                        phi_41184_ = vec3<f32>(0f, 0f, 0f);
                                        phi_41183_ = 0i;
                                        loop {
                                            let _e10723 = phi_41185_;
                                            let _e10725 = phi_41184_;
                                            let _e10727 = phi_41183_;
                                            local_157 = _e10725;
                                            if (_e10727 < 4i) {
                                                local_22 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e10730 = local_22[_e10727];
                                                let _e10734 = global_23.member_1[1u];
                                                let _e10737 = ((_e10730 * 1000f) / (0.6f + (6f * _e10734)));
                                                let _e10739 = (-(_e10737) * _e10737);
                                                let _e10762 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e10739 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e10739 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e10739 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e10739 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e10739 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e10739 * 0.13495277f))));
                                                local_23 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e10765 = local_23[_e10727];
                                                let _e10767 = (_e10195 + (_e9441 * _e10765));
                                                local_153 = _e10762;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e10770 = local_120;
                                                        if _e10770 {
                                                            let _e10773 = global.member_26[_e9427];
                                                            let _e10776 = global.member_15[_e9427];
                                                            let _e10785 = (_e10773.z * max((_e10776 * vec4<f32>(_e10767.x, _e10767.y, _e10767.z, 1f)).w, 0f));
                                                            let _e10788 = global.member_25[0u];
                                                            let _e10794 = global.member_25[1u];
                                                            let _e10797 = ((_e10767 + (_e1436 * (_e10785 * _e10788))) + (_e9441 * (_e10785 * _e10794)));
                                                            let _e10802 = (_e10776 * vec4<f32>(_e10797.x, _e10797.y, _e10797.z, 1f));
                                                            if (_e10802.w <= 0f) {
                                                                phi_41222_ = 1f;
                                                                break;
                                                            }
                                                            let _e10807 = (_e10802.xyz / vec3(_e10802.w));
                                                            let _e10809 = (_e10807.x < 0f);
                                                            phi_28337_ = _e10809;
                                                            if !(_e10809) {
                                                                phi_28337_ = (_e10807.x > 1f);
                                                            }
                                                            let _e10813 = phi_28337_;
                                                            phi_28344_ = _e10813;
                                                            if !(_e10813) {
                                                                phi_28344_ = (_e10807.y < 0f);
                                                            }
                                                            let _e10818 = phi_28344_;
                                                            phi_28351_ = _e10818;
                                                            if !(_e10818) {
                                                                phi_28351_ = (_e10807.y > 1f);
                                                            }
                                                            let _e10823 = phi_28351_;
                                                            phi_28358_ = _e10823;
                                                            if !(_e10823) {
                                                                phi_28358_ = (_e10807.z > 1f);
                                                            }
                                                            let _e10828 = phi_28358_;
                                                            if _e10828 {
                                                                phi_41222_ = 1f;
                                                                break;
                                                            }
                                                            let _e10831 = _e10773.xy;
                                                            let _e10833 = global.member_23;
                                                            let _e10834 = _e10833.zw;
                                                            let _e10837 = global.member_25[3u];
                                                            let _e10839 = (_e10831 + (_e10807.xy * _e10834));
                                                            let _e10841 = global.member_22;
                                                            let _e10842 = _e10841.xy;
                                                            let _e10843 = (_e10842 * 0.5f);
                                                            let _e10844 = (_e10831 + _e10843);
                                                            let _e10846 = ((_e10831 + _e10834) - _e10843);
                                                            let _e10851 = vec4<f32>(_e10844.x, _e10844.y, _e10846.x, _e10846.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e10855 = global.member_25[2u];
                                                                    let _e10856 = i32(_e10855);
                                                                    if (_e10856 > 0i) {
                                                                        let _e10863 = (fract((52.982918f * fract(dot(_e9356, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                        phi_41221_ = vec2<f32>(cos(_e10863), sin(_e10863));
                                                                        phi_41219_ = 0f;
                                                                        phi_41218_ = 0f;
                                                                        phi_41217_ = 0i;
                                                                        loop {
                                                                            let _e10870 = phi_41221_;
                                                                            let _e10872 = phi_41219_;
                                                                            let _e10874 = phi_41218_;
                                                                            let _e10876 = phi_41217_;
                                                                            local_121 = _e10874;
                                                                            local_122 = _e10872;
                                                                            if (_e10876 < _e10856) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e10880 = ((f32(_e10876) + 0.5f) * (1f / f32(_e10856)));
                                                                                let _e10884 = (1f - (0.5f * _e10880));
                                                                                let _e10889 = clamp((_e10839 + ((_e10870 * sqrt(_e10880)) * (_e10842 * _e10837))), _e10851.xy, _e10851.zw);
                                                                                let _e10894 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10889.x, _e10889.y, _e10807.z).xy, _e10807.z);
                                                                                phi_41221_ = vec2<f32>(((_e10870.x * -0.7373688f) - (_e10870.y * 0.6754903f)), ((_e10870.x * 0.6754903f) + (_e10870.y * -0.7373688f)));
                                                                                phi_41219_ = (_e10872 + _e10884);
                                                                                phi_41218_ = (_e10874 + (_e10884 * _e10894));
                                                                                phi_41217_ = (_e10876 + 1i);
                                                                            }
                                                                        }
                                                                        let _e10909 = local_121;
                                                                        let _e10911 = local_122;
                                                                        phi_41220_ = (_e10909 / _e10911);
                                                                        break;
                                                                    }
                                                                    switch bitcast<i32>(0u) {
                                                                        default: {
                                                                            let _e10916 = global.member_22[2u];
                                                                            let _e10917 = i32(_e10916);
                                                                            if (_e10917 <= 0i) {
                                                                                let _e10921 = clamp(_e10839, _e10851.xy, _e10851.zw);
                                                                                let _e10926 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10921.x, _e10921.y, _e10807.z).xy, _e10807.z);
                                                                                phi_41216_ = _e10926;
                                                                                break;
                                                                            }
                                                                            let _e10928 = ((_e10839 / _e10842) + vec2<f32>(0.5f, 0.5f));
                                                                            let _e10929 = floor(_e10928);
                                                                            let _e10930 = (_e10928 - _e10929);
                                                                            let _e10932 = (_e10917 == 1i);
                                                                            if _e10932 {
                                                                                let _e10933 = (_e10930 * 2f);
                                                                                local_12[0i] = (vec2<f32>(3f, 3f) - _e10933);
                                                                                local_12[1i] = (vec2<f32>(1f, 1f) + _e10933);
                                                                                let _e10939 = local_12[0i];
                                                                                local_13[0i] = (((vec2<f32>(2f, 2f) - _e10930) / _e10939) - vec2<f32>(1f, 1f));
                                                                                let _e10943 = local_12[1i];
                                                                                local_13[1i] = ((_e10930 / _e10943) + vec2<f32>(1f, 1f));
                                                                            } else {
                                                                                let _e10947 = (_e10930 * 3f);
                                                                                local_12[0i] = (vec2<f32>(4f, 4f) - _e10947);
                                                                                local_12[1i] = vec2<f32>(7f, 7f);
                                                                                local_12[2i] = (vec2<f32>(1f, 1f) + _e10947);
                                                                                let _e10955 = local_12[0i];
                                                                                local_13[0i] = (((vec2<f32>(3f, 3f) - (_e10930 * 2f)) / _e10955) - vec2<f32>(2f, 2f));
                                                                                let _e10960 = local_12[1i];
                                                                                local_13[1i] = ((vec2<f32>(3f, 3f) + _e10930) / _e10960);
                                                                                let _e10963 = local_12[2i];
                                                                                local_13[2i] = ((_e10930 / _e10963) + vec2<f32>(2f, 2f));
                                                                            }
                                                                            let _e10968 = select(3i, 2i, _e10932);
                                                                            phi_41209_ = 0f;
                                                                            phi_41206_ = 0i;
                                                                            loop {
                                                                                let _e10970 = phi_41209_;
                                                                                let _e10972 = phi_41206_;
                                                                                local_123 = _e10970;
                                                                                if (_e10972 < _e10968) {
                                                                                    phi_41215_ = _e10970;
                                                                                    phi_41212_ = 0i;
                                                                                    loop {
                                                                                        let _e10975 = phi_41215_;
                                                                                        let _e10977 = phi_41212_;
                                                                                        local_155 = _e10975;
                                                                                        if (_e10977 < _e10968) {
                                                                                            continue;
                                                                                        } else {
                                                                                            break;
                                                                                        }
                                                                                        continuing {
                                                                                            let _e10981 = local_13[_e10977][0u];
                                                                                            let _e10984 = local_13[_e10972][1u];
                                                                                            let _e10990 = clamp((_e10842 * ((_e10929 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10981, _e10984))), _e10851.xy, _e10851.zw);
                                                                                            let _e10993 = local_12[_e10977][0u];
                                                                                            let _e10996 = local_12[_e10972][1u];
                                                                                            let _e11002 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10990.x, _e10990.y, _e10807.z).xy, _e10807.z);
                                                                                            phi_41215_ = (_e10975 + ((_e10993 * _e10996) * _e11002));
                                                                                            phi_41212_ = (_e10977 + 1i);
                                                                                        }
                                                                                    }
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e15238 = local_155;
                                                                                    phi_41209_ = _e15238;
                                                                                    phi_41206_ = (_e10972 + 1i);
                                                                                }
                                                                            }
                                                                            let _e11008 = local_123;
                                                                            phi_41216_ = (_e11008 * select(0.0069444445f, 0.0625f, _e10932));
                                                                            break;
                                                                        }
                                                                    }
                                                                    let _e11011 = phi_41216_;
                                                                    phi_41220_ = _e11011;
                                                                    break;
                                                                }
                                                            }
                                                            let _e11013 = phi_41220_;
                                                            phi_41222_ = _e11013;
                                                            break;
                                                        }
                                                        let _e11015 = local_124;
                                                        let _e11016 = (_e9427 - _e11015);
                                                        if (_e11016 >= u32(_e10158)) {
                                                            phi_41222_ = 1f;
                                                            break;
                                                        }
                                                        let _e11021 = global.member_27[_e11016];
                                                        let _e11024 = global.member_28[_e11016];
                                                        let _e11026 = _e11021.xyz;
                                                        let _e11029 = (_e11021.w * length((_e10767 - _e11026)));
                                                        let _e11032 = global.member_25[0u];
                                                        let _e11038 = global.member_25[1u];
                                                        let _e11042 = (((_e10767 + (_e1436 * (_e11029 * _e11032))) + (_e9441 * (_e11029 * _e11038))) - _e11026);
                                                        let _e11043 = abs(_e11042);
                                                        let _e11046 = (_e11043.x >= _e11043.y);
                                                        phi_28430_ = _e11046;
                                                        if _e11046 {
                                                            phi_28430_ = (_e11043.x >= _e11043.z);
                                                        }
                                                        let _e11050 = phi_28430_;
                                                        if _e11050 {
                                                            phi_41188_ = select(1i, 0i, (_e11042.x > 0f));
                                                            phi_41186_ = _e11043.x;
                                                        } else {
                                                            let _e11055 = (_e11043.y >= _e11043.z);
                                                            if _e11055 {
                                                                phi_41189_ = select(3i, 2i, (_e11042.y > 0f));
                                                            } else {
                                                                phi_41189_ = select(5i, 4i, (_e11042.z > 0f));
                                                            }
                                                            let _e11063 = phi_41189_;
                                                            phi_41188_ = _e11063;
                                                            phi_41186_ = select(_e11043.z, _e11043.y, _e11055);
                                                        }
                                                        let _e11066 = phi_41188_;
                                                        let _e11068 = phi_41186_;
                                                        if (_e11068 <= 0f) {
                                                            phi_41222_ = 1f;
                                                            break;
                                                        }
                                                        local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e11071 = local_14[_e11066];
                                                        local_15 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e11074 = local_15[_e11066];
                                                        let _e11079 = global.member_24[2u];
                                                        let _e11082 = (vec2<f32>(dot(_e11042, _e11071), dot(_e11042, _e11074)) / vec2((_e11068 * _e11079)));
                                                        let _e11086 = (_e11024.z + (_e11024.w / _e11068));
                                                        if (_e11086 > 1f) {
                                                            phi_41222_ = 1f;
                                                            break;
                                                        }
                                                        let _e11101 = global.member_24;
                                                        let _e11102 = _e11101.xy;
                                                        let _e11104 = (_e11024.xy + (vec2<f32>(f32((_e11066 - (i32(floor((f32(_e11066) / f32(3i)))) * 3i))), f32((_e11066 / 3i))) * _e11102));
                                                        let _e11114 = global.member_25[3u];
                                                        let _e11116 = (_e11104 + (vec2<f32>((0.5f + (0.5f * _e11082.x)), (0.5f - (0.5f * _e11082.y))) * _e11102));
                                                        let _e11118 = global.member_22;
                                                        let _e11119 = _e11118.xy;
                                                        let _e11120 = (_e11119 * 0.5f);
                                                        let _e11121 = (_e11104 + _e11120);
                                                        let _e11123 = ((_e11104 + _e11102) - _e11120);
                                                        let _e11128 = vec4<f32>(_e11121.x, _e11121.y, _e11123.x, _e11123.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e11132 = global.member_25[2u];
                                                                let _e11133 = i32(_e11132);
                                                                if (_e11133 > 0i) {
                                                                    let _e11140 = (fract((52.982918f * fract(dot(_e9356, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                    phi_41205_ = vec2<f32>(cos(_e11140), sin(_e11140));
                                                                    phi_41203_ = 0f;
                                                                    phi_41202_ = 0f;
                                                                    phi_41201_ = 0i;
                                                                    loop {
                                                                        let _e11147 = phi_41205_;
                                                                        let _e11149 = phi_41203_;
                                                                        let _e11151 = phi_41202_;
                                                                        let _e11153 = phi_41201_;
                                                                        local_125 = _e11151;
                                                                        local_126 = _e11149;
                                                                        if (_e11153 < _e11133) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e11157 = ((f32(_e11153) + 0.5f) * (1f / f32(_e11133)));
                                                                            let _e11161 = (1f - (0.5f * _e11157));
                                                                            let _e11166 = clamp((_e11116 + ((_e11147 * sqrt(_e11157)) * (_e11119 * _e11114))), _e11128.xy, _e11128.zw);
                                                                            let _e11171 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11166.x, _e11166.y, _e11086).xy, _e11086);
                                                                            phi_41205_ = vec2<f32>(((_e11147.x * -0.7373688f) - (_e11147.y * 0.6754903f)), ((_e11147.x * 0.6754903f) + (_e11147.y * -0.7373688f)));
                                                                            phi_41203_ = (_e11149 + _e11161);
                                                                            phi_41202_ = (_e11151 + (_e11161 * _e11171));
                                                                            phi_41201_ = (_e11153 + 1i);
                                                                        }
                                                                    }
                                                                    let _e11186 = local_125;
                                                                    let _e11188 = local_126;
                                                                    phi_41204_ = (_e11186 / _e11188);
                                                                    break;
                                                                }
                                                                switch bitcast<i32>(0u) {
                                                                    default: {
                                                                        let _e11193 = global.member_22[2u];
                                                                        let _e11194 = i32(_e11193);
                                                                        if (_e11194 <= 0i) {
                                                                            let _e11198 = clamp(_e11116, _e11128.xy, _e11128.zw);
                                                                            let _e11203 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11198.x, _e11198.y, _e11086).xy, _e11086);
                                                                            phi_41200_ = _e11203;
                                                                            break;
                                                                        }
                                                                        let _e11205 = ((_e11116 / _e11119) + vec2<f32>(0.5f, 0.5f));
                                                                        let _e11206 = floor(_e11205);
                                                                        let _e11207 = (_e11205 - _e11206);
                                                                        let _e11209 = (_e11194 == 1i);
                                                                        if _e11209 {
                                                                            let _e11210 = (_e11207 * 2f);
                                                                            local_10[0i] = (vec2<f32>(3f, 3f) - _e11210);
                                                                            local_10[1i] = (vec2<f32>(1f, 1f) + _e11210);
                                                                            let _e11216 = local_10[0i];
                                                                            local_11[0i] = (((vec2<f32>(2f, 2f) - _e11207) / _e11216) - vec2<f32>(1f, 1f));
                                                                            let _e11220 = local_10[1i];
                                                                            local_11[1i] = ((_e11207 / _e11220) + vec2<f32>(1f, 1f));
                                                                        } else {
                                                                            let _e11224 = (_e11207 * 3f);
                                                                            local_10[0i] = (vec2<f32>(4f, 4f) - _e11224);
                                                                            local_10[1i] = vec2<f32>(7f, 7f);
                                                                            local_10[2i] = (vec2<f32>(1f, 1f) + _e11224);
                                                                            let _e11232 = local_10[0i];
                                                                            local_11[0i] = (((vec2<f32>(3f, 3f) - (_e11207 * 2f)) / _e11232) - vec2<f32>(2f, 2f));
                                                                            let _e11237 = local_10[1i];
                                                                            local_11[1i] = ((vec2<f32>(3f, 3f) + _e11207) / _e11237);
                                                                            let _e11240 = local_10[2i];
                                                                            local_11[2i] = ((_e11207 / _e11240) + vec2<f32>(2f, 2f));
                                                                        }
                                                                        let _e11245 = select(3i, 2i, _e11209);
                                                                        phi_41193_ = 0f;
                                                                        phi_41190_ = 0i;
                                                                        loop {
                                                                            let _e11247 = phi_41193_;
                                                                            let _e11249 = phi_41190_;
                                                                            local_127 = _e11247;
                                                                            if (_e11249 < _e11245) {
                                                                                phi_41199_ = _e11247;
                                                                                phi_41196_ = 0i;
                                                                                loop {
                                                                                    let _e11252 = phi_41199_;
                                                                                    let _e11254 = phi_41196_;
                                                                                    local_156 = _e11252;
                                                                                    if (_e11254 < _e11245) {
                                                                                        continue;
                                                                                    } else {
                                                                                        break;
                                                                                    }
                                                                                    continuing {
                                                                                        let _e11258 = local_11[_e11254][0u];
                                                                                        let _e11261 = local_11[_e11249][1u];
                                                                                        let _e11267 = clamp((_e11119 * ((_e11206 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e11258, _e11261))), _e11128.xy, _e11128.zw);
                                                                                        let _e11270 = local_10[_e11254][0u];
                                                                                        let _e11273 = local_10[_e11249][1u];
                                                                                        let _e11279 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11267.x, _e11267.y, _e11086).xy, _e11086);
                                                                                        phi_41199_ = (_e11252 + ((_e11270 * _e11273) * _e11279));
                                                                                        phi_41196_ = (_e11254 + 1i);
                                                                                    }
                                                                                }
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e15258 = local_156;
                                                                                phi_41193_ = _e15258;
                                                                                phi_41190_ = (_e11249 + 1i);
                                                                            }
                                                                        }
                                                                        let _e11285 = local_127;
                                                                        phi_41200_ = (_e11285 * select(0.0069444445f, 0.0625f, _e11209));
                                                                        break;
                                                                    }
                                                                }
                                                                let _e11288 = phi_41200_;
                                                                phi_41204_ = _e11288;
                                                                break;
                                                            }
                                                        }
                                                        let _e11290 = phi_41204_;
                                                        phi_41222_ = _e11290;
                                                        break;
                                                    }
                                                }
                                                let _e11292 = phi_41222_;
                                                local_154 = (_e10725 + ((_e10723 - _e10762) * _e11292));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e15220 = local_153;
                                                phi_41185_ = _e15220;
                                                let _e15223 = local_154;
                                                phi_41184_ = _e15223;
                                                phi_41183_ = (_e10727 + 1i);
                                            }
                                        }
                                        let _e15268 = local_157;
                                        phi_41263_ = _e15268;
                                        break;
                                    }
                                }
                                let _e11297 = phi_41263_;
                                phi_41264_ = _e11297;
                            } else {
                                let _e11301 = global_23.member_1[1u];
                                let _e11304 = ((1200f / _e8412) / (0.6f + (6f * _e11301)));
                                let _e11306 = (-(_e11304) * _e11304);
                                phi_41264_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e11306 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e11306 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e11306 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e11306 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e11306 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e11306 * 0.13495277f))));
                            }
                            let _e11331 = phi_41264_;
                            let _e11332 = dot(_e1436, _e9441);
                            phi_42903_ = (_e10059 + ((_e11331 * _e9462) * (((smoothstep(0.1f, -0.3f, _e11332) * clamp((0.3f - _e11332), 0f, 1f)) * _e8400) * 2f)));
                        }
                        let _e11343 = phi_42903_;
                        local_148 = _e11343;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e15127 = local_147;
                        phi_41005_ = _e15127;
                        let _e15130 = local_148;
                        phi_40941_ = _e15130;
                        phi_40753_ = (_e9411 + bitcast<u32>(1i));
                    }
                }
                let _e15273 = local_158;
                phi_40974_ = _e15273;
                let _e15276 = local_159;
                phi_40939_ = _e15276;
            }
            let _e11347 = phi_40974_;
            let _e11349 = phi_40939_;
            let _e11352 = global_23.member_2[0u];
            let _e11355 = global_23.member_2[1u];
            let _e11358 = global_23.member_2[2u];
            let _e11361 = clamp((_e4343 * mix(_e11352, _e11355, _e11358)), 0.045f, 1f);
            let _e11363 = reflect(-(_e1431), _e8372);
            let _e11366 = global.member_29[0u];
            let _e11367 = (_e11366 > 0.5f);
            if _e11367 {
                let _e11369 = global.member_29;
                let _e11376 = ((_e11369.z * _e8372.x) - (_e11369.w * _e8372.z));
                let _e11380 = ((_e11369.w * _e8372.x) + (_e11369.z * _e8372.z));
                let _e11384 = (1.092548f * _e11376);
                local_9 = array<f32, 9>(0.282095f, (0.488603f * _e8372.y), (0.488603f * _e11380), (0.488603f * _e11376), (_e11384 * _e8372.y), ((1.092548f * _e8372.y) * _e11380), (0.315392f * (((3f * _e11380) * _e11380) - 1f)), (_e11384 * _e11380), (0.546274f * ((_e11376 * _e11376) - (_e8372.y * _e8372.y))));
                phi_40789_ = vec3<f32>(0f, 0f, 0f);
                phi_40788_ = 0i;
                loop {
                    let _e11399 = phi_40789_;
                    let _e11401 = phi_40788_;
                    local_128 = _e11399;
                    if (_e11401 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e11405 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e11401, 0i)), 0i);
                        let _e11408 = local_9[_e11401];
                        phi_40789_ = (_e11399 + (_e11405.xyz * _e11408));
                        phi_40788_ = (_e11401 + 1i);
                    }
                }
                let _e11413 = local_128;
                let _e11417 = global.member_29[1u];
                let _e11435 = vec2<f32>(((atan2(((_e11369.z * _e11363.x) - (_e11369.w * _e11363.z)), -(((_e11369.w * _e11363.x) + (_e11369.z * _e11363.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e11363.y, -1f, 1f)) * 0.31830987f));
                let _e11436 = (_e11361 * 5f);
                let _e11438 = min(i32(_e11436), 4i);
                local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e11440 = local_7[_e11438];
                let _e11444 = ((_e11435 * vec2<f32>(_e11440.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e11445 = floor(_e11444);
                let _e11446 = (_e11444 - _e11445);
                let _e11448 = i32(_e11445.x);
                let _e11450 = i32(_e11445.y);
                phi_40790_ = _e11448;
                if (_e11448 < 0i) {
                    phi_40790_ = (_e11448 + _e11440.z);
                }
                let _e11455 = phi_40790_;
                phi_40791_ = _e11455;
                if (_e11455 >= _e11440.z) {
                    phi_40791_ = (_e11455 - _e11440.z);
                }
                let _e11460 = phi_40791_;
                let _e11461 = (_e11460 + 1i);
                let _e11463 = select(_e11461, 0i, (_e11461 == _e11440.z));
                let _e11467 = min((_e11450 + 1i), (_e11440.w - 1i));
                let _e11468 = max(_e11450, 0i);
                let _e11469 = _e11440.xy;
                let _e11472 = textureLoad(global_5, (_e11469 + vec2<i32>(_e11460, _e11468)), 0i);
                let _e11476 = textureLoad(global_5, (_e11469 + vec2<i32>(_e11463, _e11468)), 0i);
                let _e11480 = textureLoad(global_5, (_e11469 + vec2<i32>(_e11460, _e11467)), 0i);
                let _e11484 = textureLoad(global_5, (_e11469 + vec2<i32>(_e11463, _e11467)), 0i);
                let _e11487 = vec3(_e11446.x);
                local_8 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e11495 = local_8[(_e11438 + 1i)];
                let _e11499 = ((_e11435 * vec2<f32>(_e11495.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e11500 = floor(_e11499);
                let _e11501 = (_e11499 - _e11500);
                let _e11503 = i32(_e11500.x);
                let _e11505 = i32(_e11500.y);
                phi_40797_ = _e11503;
                if (_e11503 < 0i) {
                    phi_40797_ = (_e11503 + _e11495.z);
                }
                let _e11510 = phi_40797_;
                phi_40798_ = _e11510;
                if (_e11510 >= _e11495.z) {
                    phi_40798_ = (_e11510 - _e11495.z);
                }
                let _e11515 = phi_40798_;
                let _e11516 = (_e11515 + 1i);
                let _e11518 = select(_e11516, 0i, (_e11516 == _e11495.z));
                let _e11522 = min((_e11505 + 1i), (_e11495.w - 1i));
                let _e11523 = max(_e11505, 0i);
                let _e11524 = _e11495.xy;
                let _e11527 = textureLoad(global_5, (_e11524 + vec2<i32>(_e11515, _e11523)), 0i);
                let _e11531 = textureLoad(global_5, (_e11524 + vec2<i32>(_e11518, _e11523)), 0i);
                let _e11535 = textureLoad(global_5, (_e11524 + vec2<i32>(_e11515, _e11522)), 0i);
                let _e11539 = textureLoad(global_5, (_e11524 + vec2<i32>(_e11518, _e11522)), 0i);
                let _e11542 = vec3(_e11501.x);
                phi_40814_ = (mix(mix(mix(_e11472.xyz, _e11476.xyz, _e11487), mix(_e11480.xyz, _e11484.xyz, _e11487), vec3(_e11446.y)), mix(mix(_e11527.xyz, _e11531.xyz, _e11542), mix(_e11535.xyz, _e11539.xyz, _e11542), vec3(_e11501.y)), vec3((_e11436 - f32(_e11438)))) * _e11417);
                phi_40804_ = (max(_e11413, vec3<f32>(0f, 0f, 0f)) * _e11417);
            } else {
                let _e11554 = global.member_9;
                let _e11555 = _e11554.xyz;
                let _e11557 = global.member_8;
                let _e11558 = _e11557.xyz;
                let _e11566 = global.member_8[3u];
                let _e11567 = (mix(_e11555, _e11558, vec3(((_e8372.y * 0.5f) + 0.5f))) * _e11566);
                phi_40814_ = mix((mix(_e11555, _e11558, vec3(((_e11363.y * 0.5f) + 0.5f))) * _e11566), _e11567, vec3(_e11361));
                phi_40804_ = _e11567;
            }
            let _e11577 = phi_40814_;
            let _e11579 = phi_40804_;
            let _e11582 = global.member_34[1u];
            phi_40905_ = _e11579;
            if (_e11582 > 0.5f) {
                let _e11587 = global.member_34[0u];
                phi_40812_ = _e11579;
                phi_40811_ = 0i;
                loop {
                    let _e11590 = phi_40812_;
                    let _e11592 = phi_40811_;
                    local_160 = _e11590;
                    if (_e11592 < i32(_e11582)) {
                        let _e11595 = (8i * (i32(_e11587) + _e11592));
                        let _e11599 = global_4.member[(_e11595 + 3i)];
                        let _e11600 = bitcast<vec4<f32>>(_e11599);
                        let _e11603 = global_4.member[_e11595];
                        let _e11604 = bitcast<vec4<f32>>(_e11603);
                        let _e11608 = global_4.member[(_e11595 + 1i)];
                        let _e11609 = bitcast<vec4<f32>>(_e11608);
                        let _e11613 = global_4.member[(_e11595 + 2i)];
                        let _e11614 = bitcast<vec4<f32>>(_e11613);
                        let _e11615 = _e11604.xyz;
                        let _e11619 = _e11609.xyz;
                        let _e11623 = _e11614.xyz;
                        let _e11627 = vec3<f32>((dot(_e11615, _e1429) + _e11604.w), (dot(_e11619, _e1429) + _e11609.w), (dot(_e11623, _e1429) + _e11614.w));
                        let _e11628 = _e11600.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e11632 = (_e11628 - abs(_e11627));
                                let _e11637 = min(_e11632.x, min(_e11632.y, _e11632.z));
                                if (_e11637 <= 0f) {
                                    phi_41027_ = 0f;
                                    break;
                                }
                                if (_e11600.w <= 0f) {
                                    phi_41027_ = 1f;
                                    break;
                                }
                                let _e11641 = min((_e11637 / _e11600.w), 1f);
                                phi_41027_ = ((_e11641 * _e11641) * (3f - (2f * _e11641)));
                                break;
                            }
                        }
                        let _e11647 = phi_41027_;
                        if (_e11647 <= 0f) {
                            phi_42896_ = _e11590;
                            continue;
                        }
                        let _e11652 = global_4.member[(_e11595 + 4i)];
                        let _e11654 = bitcast<vec4<f32>>(_e11652).xyz;
                        let _e11658 = global_4.member[(_e11595 + 5i)];
                        let _e11659 = bitcast<vec4<f32>>(_e11658);
                        let _e11664 = global_4.member[(_e11595 + 6i)][0u];
                        let _e11665 = bitcast<i32>(_e11664);
                        let _e11666 = dot(_e11615, _e8372);
                        let _e11667 = dot(_e11619, _e8372);
                        let _e11668 = dot(_e11623, _e8372);
                        let _e11669 = vec3<f32>(_e11666, _e11667, _e11668);
                        let _e11675 = ((_e1429 + (_e8372 * _e11659.x)) + (_e1431 * _e11659.y));
                        let _e11690 = clamp(((((vec3<f32>((dot(_e11615, _e11675) + _e11604.w), (dot(_e11619, _e11675) + _e11609.w), (dot(_e11623, _e11675) + _e11614.w)) + _e11628) / max((_e11628 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e11654) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e11654 - vec3<f32>(1f, 1f, 1f)));
                        let _e11691 = vec3<i32>(_e11654);
                        let _e11695 = min(vec3<i32>(_e11690), max((_e11691 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e11697 = (_e11690 - vec3<f32>(_e11695));
                        let _e11698 = (0.488603f * _e11667);
                        let _e11699 = (0.488603f * _e11668);
                        let _e11700 = (0.488603f * _e11666);
                        let _e11701 = (1.092548f * _e11666);
                        let _e11702 = (_e11701 * _e11667);
                        let _e11704 = ((1.092548f * _e11667) * _e11668);
                        let _e11708 = (0.315392f * (((3f * _e11668) * _e11668) - 1f));
                        let _e11709 = (_e11701 * _e11668);
                        let _e11713 = (0.546274f * ((_e11666 * _e11666) - (_e11667 * _e11667)));
                        let _e11714 = (_e11691 - vec3<i32>(1i, 1i, 1i));
                        let _e11715 = min(_e11695, _e11714);
                        let _e11726 = (_e11665 + ((_e11715.x + (_e11691.x * (_e11715.y + (_e11691.y * _e11715.z)))) * 4i));
                        let _e11727 = (vec3<f32>(1f, 1f, 1f) - _e11697);
                        let _e11734 = ((((((vec3<f32>(_e11715) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11654) * _e11628) * 2f) - _e11628) - _e11627);
                        let _e11740 = (dot((_e11734 * inverseSqrt(max(dot(_e11734, _e11734), 0.0000000001f))), _e11669) + 1f);
                        let _e11743 = (_e11727.x * _e11727.y);
                        let _e11750 = (_e11726 + 3i);
                        let _e11754 = global_4.member[_e11750][1u];
                        let _e11759 = (((_e11743 * _e11727.z) * ((0.25f * (_e11740 * _e11740)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11754).y > 0.5f)));
                        let _e11762 = global_4.member[_e11726];
                        let _e11766 = global_4.member[(_e11726 + 1i)];
                        let _e11770 = global_4.member[(_e11726 + 2i)];
                        let _e11773 = global_4.member[_e11750];
                        let _e11775 = unpack2x16float(_e11762.x);
                        let _e11777 = unpack2x16float(_e11762.y);
                        let _e11779 = unpack2x16float(_e11762.z);
                        let _e11781 = unpack2x16float(_e11762.w);
                        let _e11783 = unpack2x16float(_e11766.x);
                        let _e11785 = unpack2x16float(_e11766.y);
                        let _e11787 = unpack2x16float(_e11766.z);
                        let _e11789 = unpack2x16float(_e11766.w);
                        let _e11791 = unpack2x16float(_e11770.x);
                        let _e11793 = unpack2x16float(_e11770.y);
                        let _e11795 = unpack2x16float(_e11770.z);
                        let _e11797 = unpack2x16float(_e11770.w);
                        let _e11799 = unpack2x16float(_e11773.x);
                        let _e11855 = ((((((((((vec3<f32>(_e11775.x, _e11775.y, _e11777.x) * 0.282095f) + (vec3<f32>(_e11777.y, _e11779.x, _e11779.y) * _e11698)) + (vec3<f32>(_e11781.x, _e11781.y, _e11783.x) * _e11699)) + (vec3<f32>(_e11783.y, _e11785.x, _e11785.y) * _e11700)) + (vec3<f32>(_e11787.x, _e11787.y, _e11789.x) * _e11702)) + (vec3<f32>(_e11789.y, _e11791.x, _e11791.y) * _e11704)) + (vec3<f32>(_e11793.x, _e11793.y, _e11795.x) * _e11708)) + (vec3<f32>(_e11795.y, _e11797.x, _e11797.y) * _e11709)) + (vec3<f32>(_e11799.x, _e11799.y, unpack2x16float(_e11773.y).x) * _e11713)) * _e11759);
                        let _e11861 = min((_e11695 + vec3<i32>(1i, 0i, 0i)), _e11714);
                        let _e11870 = (_e11665 + ((_e11861.x + (_e11691.x * (_e11861.y + (_e11691.y * _e11861.z)))) * 4i));
                        let _e11877 = ((((((vec3<f32>(_e11861) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11654) * _e11628) * 2f) - _e11628) - _e11627);
                        let _e11883 = (dot((_e11877 * inverseSqrt(max(dot(_e11877, _e11877), 0.0000000001f))), _e11669) + 1f);
                        let _e11885 = (_e11697.x * _e11727.y);
                        let _e11891 = (_e11870 + 3i);
                        let _e11895 = global_4.member[_e11891][1u];
                        let _e11900 = (((_e11885 * _e11727.z) * ((0.25f * (_e11883 * _e11883)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11895).y > 0.5f)));
                        let _e11903 = global_4.member[_e11870];
                        let _e11907 = global_4.member[(_e11870 + 1i)];
                        let _e11911 = global_4.member[(_e11870 + 2i)];
                        let _e11914 = global_4.member[_e11891];
                        let _e11916 = unpack2x16float(_e11903.x);
                        let _e11918 = unpack2x16float(_e11903.y);
                        let _e11920 = unpack2x16float(_e11903.z);
                        let _e11922 = unpack2x16float(_e11903.w);
                        let _e11924 = unpack2x16float(_e11907.x);
                        let _e11926 = unpack2x16float(_e11907.y);
                        let _e11928 = unpack2x16float(_e11907.z);
                        let _e11930 = unpack2x16float(_e11907.w);
                        let _e11932 = unpack2x16float(_e11911.x);
                        let _e11934 = unpack2x16float(_e11911.y);
                        let _e11936 = unpack2x16float(_e11911.z);
                        let _e11938 = unpack2x16float(_e11911.w);
                        let _e11940 = unpack2x16float(_e11914.x);
                        let _e11996 = ((((((((((vec3<f32>(_e11916.x, _e11916.y, _e11918.x) * 0.282095f) + (vec3<f32>(_e11918.y, _e11920.x, _e11920.y) * _e11698)) + (vec3<f32>(_e11922.x, _e11922.y, _e11924.x) * _e11699)) + (vec3<f32>(_e11924.y, _e11926.x, _e11926.y) * _e11700)) + (vec3<f32>(_e11928.x, _e11928.y, _e11930.x) * _e11702)) + (vec3<f32>(_e11930.y, _e11932.x, _e11932.y) * _e11704)) + (vec3<f32>(_e11934.x, _e11934.y, _e11936.x) * _e11708)) + (vec3<f32>(_e11936.y, _e11938.x, _e11938.y) * _e11709)) + (vec3<f32>(_e11940.x, _e11940.y, unpack2x16float(_e11914.y).x) * _e11713)) * _e11900);
                        let _e12003 = min((_e11695 + vec3<i32>(0i, 1i, 0i)), _e11714);
                        let _e12012 = (_e11665 + ((_e12003.x + (_e11691.x * (_e12003.y + (_e11691.y * _e12003.z)))) * 4i));
                        let _e12019 = ((((((vec3<f32>(_e12003) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11654) * _e11628) * 2f) - _e11628) - _e11627);
                        let _e12025 = (dot((_e12019 * inverseSqrt(max(dot(_e12019, _e12019), 0.0000000001f))), _e11669) + 1f);
                        let _e12027 = (_e11727.x * _e11697.y);
                        let _e12033 = (_e12012 + 3i);
                        let _e12037 = global_4.member[_e12033][1u];
                        let _e12042 = (((_e12027 * _e11727.z) * ((0.25f * (_e12025 * _e12025)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12037).y > 0.5f)));
                        let _e12045 = global_4.member[_e12012];
                        let _e12049 = global_4.member[(_e12012 + 1i)];
                        let _e12053 = global_4.member[(_e12012 + 2i)];
                        let _e12056 = global_4.member[_e12033];
                        let _e12058 = unpack2x16float(_e12045.x);
                        let _e12060 = unpack2x16float(_e12045.y);
                        let _e12062 = unpack2x16float(_e12045.z);
                        let _e12064 = unpack2x16float(_e12045.w);
                        let _e12066 = unpack2x16float(_e12049.x);
                        let _e12068 = unpack2x16float(_e12049.y);
                        let _e12070 = unpack2x16float(_e12049.z);
                        let _e12072 = unpack2x16float(_e12049.w);
                        let _e12074 = unpack2x16float(_e12053.x);
                        let _e12076 = unpack2x16float(_e12053.y);
                        let _e12078 = unpack2x16float(_e12053.z);
                        let _e12080 = unpack2x16float(_e12053.w);
                        let _e12082 = unpack2x16float(_e12056.x);
                        let _e12138 = ((((((((((vec3<f32>(_e12058.x, _e12058.y, _e12060.x) * 0.282095f) + (vec3<f32>(_e12060.y, _e12062.x, _e12062.y) * _e11698)) + (vec3<f32>(_e12064.x, _e12064.y, _e12066.x) * _e11699)) + (vec3<f32>(_e12066.y, _e12068.x, _e12068.y) * _e11700)) + (vec3<f32>(_e12070.x, _e12070.y, _e12072.x) * _e11702)) + (vec3<f32>(_e12072.y, _e12074.x, _e12074.y) * _e11704)) + (vec3<f32>(_e12076.x, _e12076.y, _e12078.x) * _e11708)) + (vec3<f32>(_e12078.y, _e12080.x, _e12080.y) * _e11709)) + (vec3<f32>(_e12082.x, _e12082.y, unpack2x16float(_e12056.y).x) * _e11713)) * _e12042);
                        let _e12145 = min((_e11695 + vec3<i32>(1i, 1i, 0i)), _e11714);
                        let _e12154 = (_e11665 + ((_e12145.x + (_e11691.x * (_e12145.y + (_e11691.y * _e12145.z)))) * 4i));
                        let _e12161 = ((((((vec3<f32>(_e12145) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11654) * _e11628) * 2f) - _e11628) - _e11627);
                        let _e12167 = (dot((_e12161 * inverseSqrt(max(dot(_e12161, _e12161), 0.0000000001f))), _e11669) + 1f);
                        let _e12168 = (_e11697.x * _e11697.y);
                        let _e12174 = (_e12154 + 3i);
                        let _e12178 = global_4.member[_e12174][1u];
                        let _e12183 = (((_e12168 * _e11727.z) * ((0.25f * (_e12167 * _e12167)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12178).y > 0.5f)));
                        let _e12186 = global_4.member[_e12154];
                        let _e12190 = global_4.member[(_e12154 + 1i)];
                        let _e12194 = global_4.member[(_e12154 + 2i)];
                        let _e12197 = global_4.member[_e12174];
                        let _e12199 = unpack2x16float(_e12186.x);
                        let _e12201 = unpack2x16float(_e12186.y);
                        let _e12203 = unpack2x16float(_e12186.z);
                        let _e12205 = unpack2x16float(_e12186.w);
                        let _e12207 = unpack2x16float(_e12190.x);
                        let _e12209 = unpack2x16float(_e12190.y);
                        let _e12211 = unpack2x16float(_e12190.z);
                        let _e12213 = unpack2x16float(_e12190.w);
                        let _e12215 = unpack2x16float(_e12194.x);
                        let _e12217 = unpack2x16float(_e12194.y);
                        let _e12219 = unpack2x16float(_e12194.z);
                        let _e12221 = unpack2x16float(_e12194.w);
                        let _e12223 = unpack2x16float(_e12197.x);
                        let _e12279 = ((((((((((vec3<f32>(_e12199.x, _e12199.y, _e12201.x) * 0.282095f) + (vec3<f32>(_e12201.y, _e12203.x, _e12203.y) * _e11698)) + (vec3<f32>(_e12205.x, _e12205.y, _e12207.x) * _e11699)) + (vec3<f32>(_e12207.y, _e12209.x, _e12209.y) * _e11700)) + (vec3<f32>(_e12211.x, _e12211.y, _e12213.x) * _e11702)) + (vec3<f32>(_e12213.y, _e12215.x, _e12215.y) * _e11704)) + (vec3<f32>(_e12217.x, _e12217.y, _e12219.x) * _e11708)) + (vec3<f32>(_e12219.y, _e12221.x, _e12221.y) * _e11709)) + (vec3<f32>(_e12223.x, _e12223.y, unpack2x16float(_e12197.y).x) * _e11713)) * _e12183);
                        let _e12286 = min((_e11695 + vec3<i32>(0i, 0i, 1i)), _e11714);
                        let _e12295 = (_e11665 + ((_e12286.x + (_e11691.x * (_e12286.y + (_e11691.y * _e12286.z)))) * 4i));
                        let _e12302 = ((((((vec3<f32>(_e12286) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11654) * _e11628) * 2f) - _e11628) - _e11627);
                        let _e12308 = (dot((_e12302 * inverseSqrt(max(dot(_e12302, _e12302), 0.0000000001f))), _e11669) + 1f);
                        let _e12315 = (_e12295 + 3i);
                        let _e12319 = global_4.member[_e12315][1u];
                        let _e12324 = (((_e11743 * _e11697.z) * ((0.25f * (_e12308 * _e12308)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12319).y > 0.5f)));
                        let _e12327 = global_4.member[_e12295];
                        let _e12331 = global_4.member[(_e12295 + 1i)];
                        let _e12335 = global_4.member[(_e12295 + 2i)];
                        let _e12338 = global_4.member[_e12315];
                        let _e12340 = unpack2x16float(_e12327.x);
                        let _e12342 = unpack2x16float(_e12327.y);
                        let _e12344 = unpack2x16float(_e12327.z);
                        let _e12346 = unpack2x16float(_e12327.w);
                        let _e12348 = unpack2x16float(_e12331.x);
                        let _e12350 = unpack2x16float(_e12331.y);
                        let _e12352 = unpack2x16float(_e12331.z);
                        let _e12354 = unpack2x16float(_e12331.w);
                        let _e12356 = unpack2x16float(_e12335.x);
                        let _e12358 = unpack2x16float(_e12335.y);
                        let _e12360 = unpack2x16float(_e12335.z);
                        let _e12362 = unpack2x16float(_e12335.w);
                        let _e12364 = unpack2x16float(_e12338.x);
                        let _e12420 = ((((((((((vec3<f32>(_e12340.x, _e12340.y, _e12342.x) * 0.282095f) + (vec3<f32>(_e12342.y, _e12344.x, _e12344.y) * _e11698)) + (vec3<f32>(_e12346.x, _e12346.y, _e12348.x) * _e11699)) + (vec3<f32>(_e12348.y, _e12350.x, _e12350.y) * _e11700)) + (vec3<f32>(_e12352.x, _e12352.y, _e12354.x) * _e11702)) + (vec3<f32>(_e12354.y, _e12356.x, _e12356.y) * _e11704)) + (vec3<f32>(_e12358.x, _e12358.y, _e12360.x) * _e11708)) + (vec3<f32>(_e12360.y, _e12362.x, _e12362.y) * _e11709)) + (vec3<f32>(_e12364.x, _e12364.y, unpack2x16float(_e12338.y).x) * _e11713)) * _e12324);
                        let _e12427 = min((_e11695 + vec3<i32>(1i, 0i, 1i)), _e11714);
                        let _e12436 = (_e11665 + ((_e12427.x + (_e11691.x * (_e12427.y + (_e11691.y * _e12427.z)))) * 4i));
                        let _e12443 = ((((((vec3<f32>(_e12427) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11654) * _e11628) * 2f) - _e11628) - _e11627);
                        let _e12449 = (dot((_e12443 * inverseSqrt(max(dot(_e12443, _e12443), 0.0000000001f))), _e11669) + 1f);
                        let _e12455 = (_e12436 + 3i);
                        let _e12459 = global_4.member[_e12455][1u];
                        let _e12464 = (((_e11885 * _e11697.z) * ((0.25f * (_e12449 * _e12449)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12459).y > 0.5f)));
                        let _e12467 = global_4.member[_e12436];
                        let _e12471 = global_4.member[(_e12436 + 1i)];
                        let _e12475 = global_4.member[(_e12436 + 2i)];
                        let _e12478 = global_4.member[_e12455];
                        let _e12480 = unpack2x16float(_e12467.x);
                        let _e12482 = unpack2x16float(_e12467.y);
                        let _e12484 = unpack2x16float(_e12467.z);
                        let _e12486 = unpack2x16float(_e12467.w);
                        let _e12488 = unpack2x16float(_e12471.x);
                        let _e12490 = unpack2x16float(_e12471.y);
                        let _e12492 = unpack2x16float(_e12471.z);
                        let _e12494 = unpack2x16float(_e12471.w);
                        let _e12496 = unpack2x16float(_e12475.x);
                        let _e12498 = unpack2x16float(_e12475.y);
                        let _e12500 = unpack2x16float(_e12475.z);
                        let _e12502 = unpack2x16float(_e12475.w);
                        let _e12504 = unpack2x16float(_e12478.x);
                        let _e12560 = ((((((((((vec3<f32>(_e12480.x, _e12480.y, _e12482.x) * 0.282095f) + (vec3<f32>(_e12482.y, _e12484.x, _e12484.y) * _e11698)) + (vec3<f32>(_e12486.x, _e12486.y, _e12488.x) * _e11699)) + (vec3<f32>(_e12488.y, _e12490.x, _e12490.y) * _e11700)) + (vec3<f32>(_e12492.x, _e12492.y, _e12494.x) * _e11702)) + (vec3<f32>(_e12494.y, _e12496.x, _e12496.y) * _e11704)) + (vec3<f32>(_e12498.x, _e12498.y, _e12500.x) * _e11708)) + (vec3<f32>(_e12500.y, _e12502.x, _e12502.y) * _e11709)) + (vec3<f32>(_e12504.x, _e12504.y, unpack2x16float(_e12478.y).x) * _e11713)) * _e12464);
                        let _e12567 = min((_e11695 + vec3<i32>(0i, 1i, 1i)), _e11714);
                        let _e12576 = (_e11665 + ((_e12567.x + (_e11691.x * (_e12567.y + (_e11691.y * _e12567.z)))) * 4i));
                        let _e12583 = ((((((vec3<f32>(_e12567) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11654) * _e11628) * 2f) - _e11628) - _e11627);
                        let _e12589 = (dot((_e12583 * inverseSqrt(max(dot(_e12583, _e12583), 0.0000000001f))), _e11669) + 1f);
                        let _e12595 = (_e12576 + 3i);
                        let _e12599 = global_4.member[_e12595][1u];
                        let _e12604 = (((_e12027 * _e11697.z) * ((0.25f * (_e12589 * _e12589)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12599).y > 0.5f)));
                        let _e12607 = global_4.member[_e12576];
                        let _e12611 = global_4.member[(_e12576 + 1i)];
                        let _e12615 = global_4.member[(_e12576 + 2i)];
                        let _e12618 = global_4.member[_e12595];
                        let _e12620 = unpack2x16float(_e12607.x);
                        let _e12622 = unpack2x16float(_e12607.y);
                        let _e12624 = unpack2x16float(_e12607.z);
                        let _e12626 = unpack2x16float(_e12607.w);
                        let _e12628 = unpack2x16float(_e12611.x);
                        let _e12630 = unpack2x16float(_e12611.y);
                        let _e12632 = unpack2x16float(_e12611.z);
                        let _e12634 = unpack2x16float(_e12611.w);
                        let _e12636 = unpack2x16float(_e12615.x);
                        let _e12638 = unpack2x16float(_e12615.y);
                        let _e12640 = unpack2x16float(_e12615.z);
                        let _e12642 = unpack2x16float(_e12615.w);
                        let _e12644 = unpack2x16float(_e12618.x);
                        let _e12700 = ((((((((((vec3<f32>(_e12620.x, _e12620.y, _e12622.x) * 0.282095f) + (vec3<f32>(_e12622.y, _e12624.x, _e12624.y) * _e11698)) + (vec3<f32>(_e12626.x, _e12626.y, _e12628.x) * _e11699)) + (vec3<f32>(_e12628.y, _e12630.x, _e12630.y) * _e11700)) + (vec3<f32>(_e12632.x, _e12632.y, _e12634.x) * _e11702)) + (vec3<f32>(_e12634.y, _e12636.x, _e12636.y) * _e11704)) + (vec3<f32>(_e12638.x, _e12638.y, _e12640.x) * _e11708)) + (vec3<f32>(_e12640.y, _e12642.x, _e12642.y) * _e11709)) + (vec3<f32>(_e12644.x, _e12644.y, unpack2x16float(_e12618.y).x) * _e11713)) * _e12604);
                        let _e12707 = min((_e11695 + vec3<i32>(1i, 1i, 1i)), _e11714);
                        let _e12716 = (_e11665 + ((_e12707.x + (_e11691.x * (_e12707.y + (_e11691.y * _e12707.z)))) * 4i));
                        let _e12723 = ((((((vec3<f32>(_e12707) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11654) * _e11628) * 2f) - _e11628) - _e11627);
                        let _e12729 = (dot((_e12723 * inverseSqrt(max(dot(_e12723, _e12723), 0.0000000001f))), _e11669) + 1f);
                        let _e12735 = (_e12716 + 3i);
                        let _e12739 = global_4.member[_e12735][1u];
                        let _e12744 = (((_e12168 * _e11697.z) * ((0.25f * (_e12729 * _e12729)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12739).y > 0.5f)));
                        let _e12747 = global_4.member[_e12716];
                        let _e12751 = global_4.member[(_e12716 + 1i)];
                        let _e12755 = global_4.member[(_e12716 + 2i)];
                        let _e12758 = global_4.member[_e12735];
                        let _e12760 = unpack2x16float(_e12747.x);
                        let _e12762 = unpack2x16float(_e12747.y);
                        let _e12764 = unpack2x16float(_e12747.z);
                        let _e12766 = unpack2x16float(_e12747.w);
                        let _e12768 = unpack2x16float(_e12751.x);
                        let _e12770 = unpack2x16float(_e12751.y);
                        let _e12772 = unpack2x16float(_e12751.z);
                        let _e12774 = unpack2x16float(_e12751.w);
                        let _e12776 = unpack2x16float(_e12755.x);
                        let _e12778 = unpack2x16float(_e12755.y);
                        let _e12780 = unpack2x16float(_e12755.z);
                        let _e12782 = unpack2x16float(_e12755.w);
                        let _e12784 = unpack2x16float(_e12758.x);
                        let _e12840 = ((((((((((vec3<f32>(_e12760.x, _e12760.y, _e12762.x) * 0.282095f) + (vec3<f32>(_e12762.y, _e12764.x, _e12764.y) * _e11698)) + (vec3<f32>(_e12766.x, _e12766.y, _e12768.x) * _e11699)) + (vec3<f32>(_e12768.y, _e12770.x, _e12770.y) * _e11700)) + (vec3<f32>(_e12772.x, _e12772.y, _e12774.x) * _e11702)) + (vec3<f32>(_e12774.y, _e12776.x, _e12776.y) * _e11704)) + (vec3<f32>(_e12778.x, _e12778.y, _e12780.x) * _e11708)) + (vec3<f32>(_e12780.y, _e12782.x, _e12782.y) * _e11709)) + (vec3<f32>(_e12784.x, _e12784.y, unpack2x16float(_e12758.y).x) * _e11713)) * _e12744);
                        let _e12845 = (((((((vec4<f32>(_e11855.x, _e11855.y, _e11855.z, _e11759) + vec4<f32>(_e11996.x, _e11996.y, _e11996.z, _e11900)) + vec4<f32>(_e12138.x, _e12138.y, _e12138.z, _e12042)) + vec4<f32>(_e12279.x, _e12279.y, _e12279.z, _e12183)) + vec4<f32>(_e12420.x, _e12420.y, _e12420.z, _e12324)) + vec4<f32>(_e12560.x, _e12560.y, _e12560.z, _e12464)) + vec4<f32>(_e12700.x, _e12700.y, _e12700.z, _e12604)) + vec4<f32>(_e12840.x, _e12840.y, _e12840.z, _e12744));
                        phi_42897_ = _e11590;
                        if (_e12845.w > 0.00001f) {
                            phi_42897_ = mix(_e11590, ((max(_e12845.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e12845.w)) * _e11659.z), vec3(_e11647));
                        }
                        let _e12857 = phi_42897_;
                        phi_42896_ = _e12857;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e12859 = phi_42896_;
                        phi_40812_ = _e12859;
                        phi_40811_ = (_e11592 + 1i);
                    }
                }
                let _e15293 = local_160;
                phi_40905_ = _e15293;
            }
            let _e12862 = phi_40905_;
            let _e12865 = global.member_34[0u];
            phi_40926_ = _e11577;
            if (_e12865 > 0.5f) {
                phi_40883_ = vec3<f32>(0f, 0f, 0f);
                phi_40817_ = 0f;
                phi_40816_ = 0i;
                loop {
                    let _e12869 = phi_40883_;
                    let _e12871 = phi_40817_;
                    let _e12873 = phi_40816_;
                    local_129 = _e12871;
                    local_130 = _e12869;
                    if (_e12873 < i32(_e12865)) {
                        if (_e12871 > 0.999f) {
                            break;
                        }
                        let _e12876 = (_e12873 * 8i);
                        let _e12879 = global_4.member[_e12876];
                        let _e12880 = bitcast<vec4<f32>>(_e12879);
                        let _e12884 = global_4.member[(_e12876 + 1i)];
                        let _e12885 = bitcast<vec4<f32>>(_e12884);
                        let _e12889 = global_4.member[(_e12876 + 2i)];
                        let _e12890 = bitcast<vec4<f32>>(_e12889);
                        let _e12891 = _e12880.xyz;
                        let _e12895 = _e12885.xyz;
                        let _e12899 = _e12890.xyz;
                        let _e12903 = vec3<f32>((dot(_e12891, _e1429) + _e12880.w), (dot(_e12895, _e1429) + _e12885.w), (dot(_e12899, _e1429) + _e12890.w));
                        let _e12907 = global_4.member[(_e12876 + 3i)];
                        let _e12908 = bitcast<vec4<f32>>(_e12907);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e12913 = (_e12908.xyz - abs(_e12903));
                                let _e12918 = min(_e12913.x, min(_e12913.y, _e12913.z));
                                if (_e12918 <= 0f) {
                                    phi_40818_ = 0f;
                                    break;
                                }
                                if (_e12908.w <= 0f) {
                                    phi_40818_ = 1f;
                                    break;
                                }
                                let _e12922 = min((_e12918 / _e12908.w), 1f);
                                phi_40818_ = ((_e12922 * _e12922) * (3f - (2f * _e12922)));
                                break;
                            }
                        }
                        let _e12928 = phi_40818_;
                        if (_e12928 <= 0f) {
                            phi_42902_ = _e12869;
                            phi_42901_ = _e12871;
                            continue;
                        }
                        let _e12933 = global_4.member[(_e12876 + 4i)];
                        let _e12934 = bitcast<vec4<f32>>(_e12933);
                        let _e12938 = global_4.member[(_e12876 + 5i)];
                        let _e12939 = bitcast<vec4<f32>>(_e12938);
                        let _e12943 = vec3<f32>(dot(_e12891, _e11363), dot(_e12895, _e11363), dot(_e12899, _e11363));
                        if (_e12934.w > 0.5f) {
                            let _e12946 = _e12934.xyz;
                            let _e12948 = -(_e12946);
                            let _e12949 = clamp(_e12903, _e12948, _e12946);
                            let _e12953 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e12943));
                            let _e12957 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e12948, _e12946, step(vec3<f32>(0f, 0f, 0f), _e12943)) - _e12949) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e12943, _e12953)), _e12953);
                            let _e12966 = ((_e12949 + (_e12943 * max(min(_e12957.x, min(_e12957.y, _e12957.z)), 0f))) - _e12939.xyz);
                            if (dot(_e12966, _e12966) > 0.000000000001f) {
                                phi_40819_ = normalize(_e12966);
                            } else {
                                phi_40819_ = _e12943;
                            }
                            let _e12971 = phi_40819_;
                            phi_40820_ = _e12971;
                        } else {
                            phi_40820_ = _e12943;
                        }
                        let _e12973 = phi_40820_;
                        let _e12978 = global_4.member[(_e12876 + 6i)][0u];
                        let _e12979 = bitcast<i32>(_e12978);
                        let _e12990 = vec2<f32>(((atan2(_e12973.x, -(_e12973.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e12973.y, -1f, 1f)) * 0.31830987f));
                        let _e12991 = (_e11361 * 5f);
                        let _e12993 = min(i32(_e12991), 4i);
                        local_6 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e12995 = local_6[_e12993];
                        let _e12997 = (_e12979 + _e12995.x);
                        let _e13001 = ((_e12990 * vec2<f32>(_e12995.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e13002 = floor(_e13001);
                        let _e13003 = (_e13001 - _e13002);
                        let _e13005 = i32(_e13002.x);
                        let _e13007 = i32(_e13002.y);
                        phi_40821_ = _e13005;
                        if (_e13005 < 0i) {
                            phi_40821_ = (_e13005 + _e12995.y);
                        }
                        let _e13012 = phi_40821_;
                        phi_40822_ = _e13012;
                        if (_e13012 >= _e12995.y) {
                            phi_40822_ = (_e13012 - _e12995.y);
                        }
                        let _e13017 = phi_40822_;
                        let _e13018 = (_e13017 + 1i);
                        let _e13020 = select(_e13018, 0i, (_e13018 == _e12995.y));
                        let _e13027 = (_e12997 + (max(_e13007, 0i) * _e12995.y));
                        let _e13028 = (_e13027 + _e13017);
                        let _e13033 = global_4.member[(_e13028 >> bitcast<u32>(1i))];
                        if ((_e13028 & 1i) == 0i) {
                            phi_40828_ = _e13033.xy;
                        } else {
                            phi_40828_ = _e13033.zw;
                        }
                        let _e13039 = phi_40828_;
                        let _e13041 = unpack2x16float(_e13039.x);
                        let _e13048 = (_e13027 + _e13020);
                        let _e13053 = global_4.member[(_e13048 >> bitcast<u32>(1i))];
                        if ((_e13048 & 1i) == 0i) {
                            phi_40830_ = _e13053.xy;
                        } else {
                            phi_40830_ = _e13053.zw;
                        }
                        let _e13059 = phi_40830_;
                        let _e13061 = unpack2x16float(_e13059.x);
                        let _e13069 = (_e12997 + (min((_e13007 + 1i), (_e12995.z - 1i)) * _e12995.y));
                        let _e13070 = (_e13069 + _e13017);
                        let _e13075 = global_4.member[(_e13070 >> bitcast<u32>(1i))];
                        if ((_e13070 & 1i) == 0i) {
                            phi_40833_ = _e13075.xy;
                        } else {
                            phi_40833_ = _e13075.zw;
                        }
                        let _e13081 = phi_40833_;
                        let _e13083 = unpack2x16float(_e13081.x);
                        let _e13090 = (_e13069 + _e13020);
                        let _e13095 = global_4.member[(_e13090 >> bitcast<u32>(1i))];
                        if ((_e13090 & 1i) == 0i) {
                            phi_40834_ = _e13095.xy;
                        } else {
                            phi_40834_ = _e13095.zw;
                        }
                        let _e13101 = phi_40834_;
                        let _e13103 = unpack2x16float(_e13101.x);
                        let _e13111 = vec3(_e13003.x);
                        local_5 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e13119 = local_5[(_e12993 + 1i)];
                        let _e13121 = (_e12979 + _e13119.x);
                        let _e13125 = ((_e12990 * vec2<f32>(_e13119.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e13126 = floor(_e13125);
                        let _e13127 = (_e13125 - _e13126);
                        let _e13129 = i32(_e13126.x);
                        let _e13131 = i32(_e13126.y);
                        phi_40835_ = _e13129;
                        if (_e13129 < 0i) {
                            phi_40835_ = (_e13129 + _e13119.y);
                        }
                        let _e13136 = phi_40835_;
                        phi_40836_ = _e13136;
                        if (_e13136 >= _e13119.y) {
                            phi_40836_ = (_e13136 - _e13119.y);
                        }
                        let _e13141 = phi_40836_;
                        let _e13142 = (_e13141 + 1i);
                        let _e13144 = select(_e13142, 0i, (_e13142 == _e13119.y));
                        let _e13151 = (_e13121 + (max(_e13131, 0i) * _e13119.y));
                        let _e13152 = (_e13151 + _e13141);
                        let _e13157 = global_4.member[(_e13152 >> bitcast<u32>(1i))];
                        if ((_e13152 & 1i) == 0i) {
                            phi_40842_ = _e13157.xy;
                        } else {
                            phi_40842_ = _e13157.zw;
                        }
                        let _e13163 = phi_40842_;
                        let _e13165 = unpack2x16float(_e13163.x);
                        let _e13172 = (_e13151 + _e13144);
                        let _e13177 = global_4.member[(_e13172 >> bitcast<u32>(1i))];
                        if ((_e13172 & 1i) == 0i) {
                            phi_40844_ = _e13177.xy;
                        } else {
                            phi_40844_ = _e13177.zw;
                        }
                        let _e13183 = phi_40844_;
                        let _e13185 = unpack2x16float(_e13183.x);
                        let _e13193 = (_e13121 + (min((_e13131 + 1i), (_e13119.z - 1i)) * _e13119.y));
                        let _e13194 = (_e13193 + _e13141);
                        let _e13199 = global_4.member[(_e13194 >> bitcast<u32>(1i))];
                        if ((_e13194 & 1i) == 0i) {
                            phi_40847_ = _e13199.xy;
                        } else {
                            phi_40847_ = _e13199.zw;
                        }
                        let _e13205 = phi_40847_;
                        let _e13207 = unpack2x16float(_e13205.x);
                        let _e13214 = (_e13193 + _e13144);
                        let _e13219 = global_4.member[(_e13214 >> bitcast<u32>(1i))];
                        if ((_e13214 & 1i) == 0i) {
                            phi_40848_ = _e13219.xy;
                        } else {
                            phi_40848_ = _e13219.zw;
                        }
                        let _e13225 = phi_40848_;
                        let _e13227 = unpack2x16float(_e13225.x);
                        let _e13235 = vec3(_e13127.x);
                        let _e13248 = (_e12928 * (1f - _e12871));
                        phi_42902_ = (_e12869 + ((mix(mix(mix(vec3<f32>(_e13041.x, _e13041.y, unpack2x16float(_e13039.y).x), vec3<f32>(_e13061.x, _e13061.y, unpack2x16float(_e13059.y).x), _e13111), mix(vec3<f32>(_e13083.x, _e13083.y, unpack2x16float(_e13081.y).x), vec3<f32>(_e13103.x, _e13103.y, unpack2x16float(_e13101.y).x), _e13111), vec3(_e13003.y)), mix(mix(vec3<f32>(_e13165.x, _e13165.y, unpack2x16float(_e13163.y).x), vec3<f32>(_e13185.x, _e13185.y, unpack2x16float(_e13183.y).x), _e13235), mix(vec3<f32>(_e13207.x, _e13207.y, unpack2x16float(_e13205.y).x), vec3<f32>(_e13227.x, _e13227.y, unpack2x16float(_e13225.y).x), _e13235), vec3(_e13127.y)), vec3((_e12991 - f32(_e12993)))) * _e12939.w) * _e13248));
                        phi_42901_ = (_e12871 + _e13248);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e13253 = phi_42902_;
                        let _e13255 = phi_42901_;
                        phi_40883_ = _e13253;
                        phi_40817_ = _e13255;
                        phi_40816_ = (_e12873 + 1i);
                    }
                }
                let _e13258 = local_129;
                let _e13262 = local_130;
                phi_40926_ = (_e13262 + (_e11577 * (1f - _e13258)));
            }
            let _e13265 = phi_40926_;
            if _e11367 {
                let _e13270 = textureSample(global_7, global_8, (((vec2<f32>(_e8374, _e11361) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_40927_ = _e13270.xy;
            } else {
                let _e13273 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e11361) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_40927_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e13273.x * _e13273.x), exp2((-9.28f * _e8374))) * _e13273.x) + _e13273.y)) + _e13273.zw);
            }
            let _e13286 = phi_40927_;
            let _e13291 = ((_e8378 * _e13286.x) + vec3(_e13286.y));
            let _e13300 = (_e11347 + ((_e13291 * _e13265) * _e2165));
            phi_42382_ = _e13300;
            phi_41745_ = (((_e2071 * (1f - _e4341)) * ((_e11349 * (vec3<f32>(1f, 1f, 1f) - _e8378)) + (((vec3<f32>(1f, 1f, 1f) - _e13291) * _e12862) * _e2165))) + _e13300);
        }
        let _e13304 = phi_42382_;
        let _e13306 = phi_41745_;
        phi_42373_ = _e13304;
        phi_41741_ = _e13306;
    }
    let _e13308 = phi_42373_;
    let _e13310 = phi_41741_;
    let _e13313 = global_9.member_1[1u];
    let _e13317 = global_9.member_5;
    let _e13319 = textureSample(global_33, global_6, _e446);
    let _e13322 = global_30;
    let _e13327 = global_32[2u];
    let _e13331 = -(length(_e1430));
    let _e13334 = global.member_7[3u];
    let _e13340 = global.member_9[3u];
    phi_41950_ = (1f - exp((_e13331 * _e13334)));
    if (_e13340 != 0f) {
        let _e13344 = (_e13340 * (_e1429 - _e1428).y);
        if (abs(_e13344) < 0.0001f) {
            phi_41947_ = (1f - (0.5f * _e13344));
        } else {
            phi_41947_ = ((1f - exp(min(-(_e13344), 60f))) / _e13344);
        }
        let _e13355 = phi_41947_;
        let _e13359 = global.member_6[1u];
        let _e13362 = global.member_6[3u];
        phi_41950_ = (1f - exp(((_e13331 * (_e13334 * exp(min((-(_e13340) * (_e13359 - _e13362)), 30f)))) * _e13355)));
    }
    let _e13373 = phi_41950_;
    let _e13375 = global.member_7;
    let _e13381 = global.member_34[2u];
    phi_42368_ = mix((mix(_e13310, _e2071, vec3(_e13313)) + (((_e13317.xyz * _e13319.xyz) * (vec3<f32>(1f, 1f, 1f) + _e13322.yzw)) * _e13327)), _e13375.xyz, vec3(_e13373));
    if (_e13381 > 0.5f) {
        let _e13385 = global.member_29[0u];
        if (_e13385 > 0.5f) {
            let _e13388 = global.member_29;
            let _e13395 = ((_e13388.z * _e1421.x) - (_e13388.w * _e1421.z));
            let _e13399 = ((_e13388.w * _e1421.x) + (_e13388.z * _e1421.z));
            let _e13403 = (1.092548f * _e13395);
            local_4 = array<f32, 9>(0.282095f, (0.488603f * _e1421.y), (0.488603f * _e13399), (0.488603f * _e13395), (_e13403 * _e1421.y), ((1.092548f * _e1421.y) * _e13399), (0.315392f * (((3f * _e13399) * _e13399) - 1f)), (_e13403 * _e13399), (0.546274f * ((_e13395 * _e13395) - (_e1421.y * _e1421.y))));
            phi_42155_ = vec3<f32>(0f, 0f, 0f);
            phi_42154_ = 0i;
            loop {
                let _e13418 = phi_42155_;
                let _e13420 = phi_42154_;
                local_131 = _e13418;
                if (_e13420 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e13424 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e13420, 0i)), 0i);
                    let _e13427 = local_4[_e13420];
                    phi_42155_ = (_e13418 + (_e13424.xyz * _e13427));
                    phi_42154_ = (_e13420 + 1i);
                }
            }
            let _e13432 = local_131;
            let _e13436 = global.member_29[1u];
            phi_42156_ = (max(_e13432, vec3<f32>(0f, 0f, 0f)) * _e13436);
        } else {
            let _e13439 = global.member_9;
            let _e13442 = global.member_8;
            let _e13451 = global.member_8[3u];
            phi_42156_ = (mix(_e13439.xyz, _e13442.xyz, vec3(((_e1421.y * 0.5f) + 0.5f))) * _e13451);
        }
        let _e13454 = phi_42156_;
        let _e13457 = global.member_34[1u];
        phi_42161_ = _e13454;
        if (_e13457 > 0.5f) {
            let _e13462 = global.member_34[0u];
            phi_42160_ = _e13454;
            phi_42159_ = 0i;
            loop {
                let _e13465 = phi_42160_;
                let _e13467 = phi_42159_;
                local_161 = _e13465;
                if (_e13467 < i32(_e13457)) {
                    let _e13470 = (8i * (i32(_e13462) + _e13467));
                    let _e13474 = global_4.member[(_e13470 + 3i)];
                    let _e13475 = bitcast<vec4<f32>>(_e13474);
                    let _e13478 = global_4.member[_e13470];
                    let _e13479 = bitcast<vec4<f32>>(_e13478);
                    let _e13483 = global_4.member[(_e13470 + 1i)];
                    let _e13484 = bitcast<vec4<f32>>(_e13483);
                    let _e13488 = global_4.member[(_e13470 + 2i)];
                    let _e13489 = bitcast<vec4<f32>>(_e13488);
                    let _e13490 = _e13479.xyz;
                    let _e13494 = _e13484.xyz;
                    let _e13498 = _e13489.xyz;
                    let _e13502 = vec3<f32>((dot(_e13490, _e1429) + _e13479.w), (dot(_e13494, _e1429) + _e13484.w), (dot(_e13498, _e1429) + _e13489.w));
                    let _e13503 = _e13475.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e13507 = (_e13503 - abs(_e13502));
                            let _e13512 = min(_e13507.x, min(_e13507.y, _e13507.z));
                            if (_e13512 <= 0f) {
                                phi_42682_ = 0f;
                                break;
                            }
                            if (_e13475.w <= 0f) {
                                phi_42682_ = 1f;
                                break;
                            }
                            let _e13516 = min((_e13512 / _e13475.w), 1f);
                            phi_42682_ = ((_e13516 * _e13516) * (3f - (2f * _e13516)));
                            break;
                        }
                    }
                    let _e13522 = phi_42682_;
                    if (_e13522 <= 0f) {
                        phi_42997_ = _e13465;
                        continue;
                    }
                    let _e13527 = global_4.member[(_e13470 + 4i)];
                    let _e13529 = bitcast<vec4<f32>>(_e13527).xyz;
                    let _e13533 = global_4.member[(_e13470 + 5i)];
                    let _e13534 = bitcast<vec4<f32>>(_e13533);
                    let _e13539 = global_4.member[(_e13470 + 6i)][0u];
                    let _e13540 = bitcast<i32>(_e13539);
                    let _e13541 = dot(_e13490, _e1421);
                    let _e13542 = dot(_e13494, _e1421);
                    let _e13543 = dot(_e13498, _e1421);
                    let _e13544 = vec3<f32>(_e13541, _e13542, _e13543);
                    let _e13550 = ((_e1429 + (_e1421 * _e13534.x)) + (_e1431 * _e13534.y));
                    let _e13565 = clamp(((((vec3<f32>((dot(_e13490, _e13550) + _e13479.w), (dot(_e13494, _e13550) + _e13484.w), (dot(_e13498, _e13550) + _e13489.w)) + _e13503) / max((_e13503 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e13529) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e13529 - vec3<f32>(1f, 1f, 1f)));
                    let _e13566 = vec3<i32>(_e13529);
                    let _e13570 = min(vec3<i32>(_e13565), max((_e13566 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e13572 = (_e13565 - vec3<f32>(_e13570));
                    let _e13573 = (0.488603f * _e13542);
                    let _e13574 = (0.488603f * _e13543);
                    let _e13575 = (0.488603f * _e13541);
                    let _e13576 = (1.092548f * _e13541);
                    let _e13577 = (_e13576 * _e13542);
                    let _e13579 = ((1.092548f * _e13542) * _e13543);
                    let _e13583 = (0.315392f * (((3f * _e13543) * _e13543) - 1f));
                    let _e13584 = (_e13576 * _e13543);
                    let _e13588 = (0.546274f * ((_e13541 * _e13541) - (_e13542 * _e13542)));
                    let _e13589 = (_e13566 - vec3<i32>(1i, 1i, 1i));
                    let _e13590 = min(_e13570, _e13589);
                    let _e13601 = (_e13540 + ((_e13590.x + (_e13566.x * (_e13590.y + (_e13566.y * _e13590.z)))) * 4i));
                    let _e13602 = (vec3<f32>(1f, 1f, 1f) - _e13572);
                    let _e13609 = ((((((vec3<f32>(_e13590) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13529) * _e13503) * 2f) - _e13503) - _e13502);
                    let _e13615 = (dot((_e13609 * inverseSqrt(max(dot(_e13609, _e13609), 0.0000000001f))), _e13544) + 1f);
                    let _e13618 = (_e13602.x * _e13602.y);
                    let _e13625 = (_e13601 + 3i);
                    let _e13629 = global_4.member[_e13625][1u];
                    let _e13634 = (((_e13618 * _e13602.z) * ((0.25f * (_e13615 * _e13615)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13629).y > 0.5f)));
                    let _e13637 = global_4.member[_e13601];
                    let _e13641 = global_4.member[(_e13601 + 1i)];
                    let _e13645 = global_4.member[(_e13601 + 2i)];
                    let _e13648 = global_4.member[_e13625];
                    let _e13650 = unpack2x16float(_e13637.x);
                    let _e13652 = unpack2x16float(_e13637.y);
                    let _e13654 = unpack2x16float(_e13637.z);
                    let _e13656 = unpack2x16float(_e13637.w);
                    let _e13658 = unpack2x16float(_e13641.x);
                    let _e13660 = unpack2x16float(_e13641.y);
                    let _e13662 = unpack2x16float(_e13641.z);
                    let _e13664 = unpack2x16float(_e13641.w);
                    let _e13666 = unpack2x16float(_e13645.x);
                    let _e13668 = unpack2x16float(_e13645.y);
                    let _e13670 = unpack2x16float(_e13645.z);
                    let _e13672 = unpack2x16float(_e13645.w);
                    let _e13674 = unpack2x16float(_e13648.x);
                    let _e13730 = ((((((((((vec3<f32>(_e13650.x, _e13650.y, _e13652.x) * 0.282095f) + (vec3<f32>(_e13652.y, _e13654.x, _e13654.y) * _e13573)) + (vec3<f32>(_e13656.x, _e13656.y, _e13658.x) * _e13574)) + (vec3<f32>(_e13658.y, _e13660.x, _e13660.y) * _e13575)) + (vec3<f32>(_e13662.x, _e13662.y, _e13664.x) * _e13577)) + (vec3<f32>(_e13664.y, _e13666.x, _e13666.y) * _e13579)) + (vec3<f32>(_e13668.x, _e13668.y, _e13670.x) * _e13583)) + (vec3<f32>(_e13670.y, _e13672.x, _e13672.y) * _e13584)) + (vec3<f32>(_e13674.x, _e13674.y, unpack2x16float(_e13648.y).x) * _e13588)) * _e13634);
                    let _e13736 = min((_e13570 + vec3<i32>(1i, 0i, 0i)), _e13589);
                    let _e13745 = (_e13540 + ((_e13736.x + (_e13566.x * (_e13736.y + (_e13566.y * _e13736.z)))) * 4i));
                    let _e13752 = ((((((vec3<f32>(_e13736) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13529) * _e13503) * 2f) - _e13503) - _e13502);
                    let _e13758 = (dot((_e13752 * inverseSqrt(max(dot(_e13752, _e13752), 0.0000000001f))), _e13544) + 1f);
                    let _e13760 = (_e13572.x * _e13602.y);
                    let _e13766 = (_e13745 + 3i);
                    let _e13770 = global_4.member[_e13766][1u];
                    let _e13775 = (((_e13760 * _e13602.z) * ((0.25f * (_e13758 * _e13758)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13770).y > 0.5f)));
                    let _e13778 = global_4.member[_e13745];
                    let _e13782 = global_4.member[(_e13745 + 1i)];
                    let _e13786 = global_4.member[(_e13745 + 2i)];
                    let _e13789 = global_4.member[_e13766];
                    let _e13791 = unpack2x16float(_e13778.x);
                    let _e13793 = unpack2x16float(_e13778.y);
                    let _e13795 = unpack2x16float(_e13778.z);
                    let _e13797 = unpack2x16float(_e13778.w);
                    let _e13799 = unpack2x16float(_e13782.x);
                    let _e13801 = unpack2x16float(_e13782.y);
                    let _e13803 = unpack2x16float(_e13782.z);
                    let _e13805 = unpack2x16float(_e13782.w);
                    let _e13807 = unpack2x16float(_e13786.x);
                    let _e13809 = unpack2x16float(_e13786.y);
                    let _e13811 = unpack2x16float(_e13786.z);
                    let _e13813 = unpack2x16float(_e13786.w);
                    let _e13815 = unpack2x16float(_e13789.x);
                    let _e13871 = ((((((((((vec3<f32>(_e13791.x, _e13791.y, _e13793.x) * 0.282095f) + (vec3<f32>(_e13793.y, _e13795.x, _e13795.y) * _e13573)) + (vec3<f32>(_e13797.x, _e13797.y, _e13799.x) * _e13574)) + (vec3<f32>(_e13799.y, _e13801.x, _e13801.y) * _e13575)) + (vec3<f32>(_e13803.x, _e13803.y, _e13805.x) * _e13577)) + (vec3<f32>(_e13805.y, _e13807.x, _e13807.y) * _e13579)) + (vec3<f32>(_e13809.x, _e13809.y, _e13811.x) * _e13583)) + (vec3<f32>(_e13811.y, _e13813.x, _e13813.y) * _e13584)) + (vec3<f32>(_e13815.x, _e13815.y, unpack2x16float(_e13789.y).x) * _e13588)) * _e13775);
                    let _e13878 = min((_e13570 + vec3<i32>(0i, 1i, 0i)), _e13589);
                    let _e13887 = (_e13540 + ((_e13878.x + (_e13566.x * (_e13878.y + (_e13566.y * _e13878.z)))) * 4i));
                    let _e13894 = ((((((vec3<f32>(_e13878) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13529) * _e13503) * 2f) - _e13503) - _e13502);
                    let _e13900 = (dot((_e13894 * inverseSqrt(max(dot(_e13894, _e13894), 0.0000000001f))), _e13544) + 1f);
                    let _e13902 = (_e13602.x * _e13572.y);
                    let _e13908 = (_e13887 + 3i);
                    let _e13912 = global_4.member[_e13908][1u];
                    let _e13917 = (((_e13902 * _e13602.z) * ((0.25f * (_e13900 * _e13900)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13912).y > 0.5f)));
                    let _e13920 = global_4.member[_e13887];
                    let _e13924 = global_4.member[(_e13887 + 1i)];
                    let _e13928 = global_4.member[(_e13887 + 2i)];
                    let _e13931 = global_4.member[_e13908];
                    let _e13933 = unpack2x16float(_e13920.x);
                    let _e13935 = unpack2x16float(_e13920.y);
                    let _e13937 = unpack2x16float(_e13920.z);
                    let _e13939 = unpack2x16float(_e13920.w);
                    let _e13941 = unpack2x16float(_e13924.x);
                    let _e13943 = unpack2x16float(_e13924.y);
                    let _e13945 = unpack2x16float(_e13924.z);
                    let _e13947 = unpack2x16float(_e13924.w);
                    let _e13949 = unpack2x16float(_e13928.x);
                    let _e13951 = unpack2x16float(_e13928.y);
                    let _e13953 = unpack2x16float(_e13928.z);
                    let _e13955 = unpack2x16float(_e13928.w);
                    let _e13957 = unpack2x16float(_e13931.x);
                    let _e14013 = ((((((((((vec3<f32>(_e13933.x, _e13933.y, _e13935.x) * 0.282095f) + (vec3<f32>(_e13935.y, _e13937.x, _e13937.y) * _e13573)) + (vec3<f32>(_e13939.x, _e13939.y, _e13941.x) * _e13574)) + (vec3<f32>(_e13941.y, _e13943.x, _e13943.y) * _e13575)) + (vec3<f32>(_e13945.x, _e13945.y, _e13947.x) * _e13577)) + (vec3<f32>(_e13947.y, _e13949.x, _e13949.y) * _e13579)) + (vec3<f32>(_e13951.x, _e13951.y, _e13953.x) * _e13583)) + (vec3<f32>(_e13953.y, _e13955.x, _e13955.y) * _e13584)) + (vec3<f32>(_e13957.x, _e13957.y, unpack2x16float(_e13931.y).x) * _e13588)) * _e13917);
                    let _e14020 = min((_e13570 + vec3<i32>(1i, 1i, 0i)), _e13589);
                    let _e14029 = (_e13540 + ((_e14020.x + (_e13566.x * (_e14020.y + (_e13566.y * _e14020.z)))) * 4i));
                    let _e14036 = ((((((vec3<f32>(_e14020) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13529) * _e13503) * 2f) - _e13503) - _e13502);
                    let _e14042 = (dot((_e14036 * inverseSqrt(max(dot(_e14036, _e14036), 0.0000000001f))), _e13544) + 1f);
                    let _e14043 = (_e13572.x * _e13572.y);
                    let _e14049 = (_e14029 + 3i);
                    let _e14053 = global_4.member[_e14049][1u];
                    let _e14058 = (((_e14043 * _e13602.z) * ((0.25f * (_e14042 * _e14042)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14053).y > 0.5f)));
                    let _e14061 = global_4.member[_e14029];
                    let _e14065 = global_4.member[(_e14029 + 1i)];
                    let _e14069 = global_4.member[(_e14029 + 2i)];
                    let _e14072 = global_4.member[_e14049];
                    let _e14074 = unpack2x16float(_e14061.x);
                    let _e14076 = unpack2x16float(_e14061.y);
                    let _e14078 = unpack2x16float(_e14061.z);
                    let _e14080 = unpack2x16float(_e14061.w);
                    let _e14082 = unpack2x16float(_e14065.x);
                    let _e14084 = unpack2x16float(_e14065.y);
                    let _e14086 = unpack2x16float(_e14065.z);
                    let _e14088 = unpack2x16float(_e14065.w);
                    let _e14090 = unpack2x16float(_e14069.x);
                    let _e14092 = unpack2x16float(_e14069.y);
                    let _e14094 = unpack2x16float(_e14069.z);
                    let _e14096 = unpack2x16float(_e14069.w);
                    let _e14098 = unpack2x16float(_e14072.x);
                    let _e14154 = ((((((((((vec3<f32>(_e14074.x, _e14074.y, _e14076.x) * 0.282095f) + (vec3<f32>(_e14076.y, _e14078.x, _e14078.y) * _e13573)) + (vec3<f32>(_e14080.x, _e14080.y, _e14082.x) * _e13574)) + (vec3<f32>(_e14082.y, _e14084.x, _e14084.y) * _e13575)) + (vec3<f32>(_e14086.x, _e14086.y, _e14088.x) * _e13577)) + (vec3<f32>(_e14088.y, _e14090.x, _e14090.y) * _e13579)) + (vec3<f32>(_e14092.x, _e14092.y, _e14094.x) * _e13583)) + (vec3<f32>(_e14094.y, _e14096.x, _e14096.y) * _e13584)) + (vec3<f32>(_e14098.x, _e14098.y, unpack2x16float(_e14072.y).x) * _e13588)) * _e14058);
                    let _e14161 = min((_e13570 + vec3<i32>(0i, 0i, 1i)), _e13589);
                    let _e14170 = (_e13540 + ((_e14161.x + (_e13566.x * (_e14161.y + (_e13566.y * _e14161.z)))) * 4i));
                    let _e14177 = ((((((vec3<f32>(_e14161) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13529) * _e13503) * 2f) - _e13503) - _e13502);
                    let _e14183 = (dot((_e14177 * inverseSqrt(max(dot(_e14177, _e14177), 0.0000000001f))), _e13544) + 1f);
                    let _e14190 = (_e14170 + 3i);
                    let _e14194 = global_4.member[_e14190][1u];
                    let _e14199 = (((_e13618 * _e13572.z) * ((0.25f * (_e14183 * _e14183)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14194).y > 0.5f)));
                    let _e14202 = global_4.member[_e14170];
                    let _e14206 = global_4.member[(_e14170 + 1i)];
                    let _e14210 = global_4.member[(_e14170 + 2i)];
                    let _e14213 = global_4.member[_e14190];
                    let _e14215 = unpack2x16float(_e14202.x);
                    let _e14217 = unpack2x16float(_e14202.y);
                    let _e14219 = unpack2x16float(_e14202.z);
                    let _e14221 = unpack2x16float(_e14202.w);
                    let _e14223 = unpack2x16float(_e14206.x);
                    let _e14225 = unpack2x16float(_e14206.y);
                    let _e14227 = unpack2x16float(_e14206.z);
                    let _e14229 = unpack2x16float(_e14206.w);
                    let _e14231 = unpack2x16float(_e14210.x);
                    let _e14233 = unpack2x16float(_e14210.y);
                    let _e14235 = unpack2x16float(_e14210.z);
                    let _e14237 = unpack2x16float(_e14210.w);
                    let _e14239 = unpack2x16float(_e14213.x);
                    let _e14295 = ((((((((((vec3<f32>(_e14215.x, _e14215.y, _e14217.x) * 0.282095f) + (vec3<f32>(_e14217.y, _e14219.x, _e14219.y) * _e13573)) + (vec3<f32>(_e14221.x, _e14221.y, _e14223.x) * _e13574)) + (vec3<f32>(_e14223.y, _e14225.x, _e14225.y) * _e13575)) + (vec3<f32>(_e14227.x, _e14227.y, _e14229.x) * _e13577)) + (vec3<f32>(_e14229.y, _e14231.x, _e14231.y) * _e13579)) + (vec3<f32>(_e14233.x, _e14233.y, _e14235.x) * _e13583)) + (vec3<f32>(_e14235.y, _e14237.x, _e14237.y) * _e13584)) + (vec3<f32>(_e14239.x, _e14239.y, unpack2x16float(_e14213.y).x) * _e13588)) * _e14199);
                    let _e14302 = min((_e13570 + vec3<i32>(1i, 0i, 1i)), _e13589);
                    let _e14311 = (_e13540 + ((_e14302.x + (_e13566.x * (_e14302.y + (_e13566.y * _e14302.z)))) * 4i));
                    let _e14318 = ((((((vec3<f32>(_e14302) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13529) * _e13503) * 2f) - _e13503) - _e13502);
                    let _e14324 = (dot((_e14318 * inverseSqrt(max(dot(_e14318, _e14318), 0.0000000001f))), _e13544) + 1f);
                    let _e14330 = (_e14311 + 3i);
                    let _e14334 = global_4.member[_e14330][1u];
                    let _e14339 = (((_e13760 * _e13572.z) * ((0.25f * (_e14324 * _e14324)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14334).y > 0.5f)));
                    let _e14342 = global_4.member[_e14311];
                    let _e14346 = global_4.member[(_e14311 + 1i)];
                    let _e14350 = global_4.member[(_e14311 + 2i)];
                    let _e14353 = global_4.member[_e14330];
                    let _e14355 = unpack2x16float(_e14342.x);
                    let _e14357 = unpack2x16float(_e14342.y);
                    let _e14359 = unpack2x16float(_e14342.z);
                    let _e14361 = unpack2x16float(_e14342.w);
                    let _e14363 = unpack2x16float(_e14346.x);
                    let _e14365 = unpack2x16float(_e14346.y);
                    let _e14367 = unpack2x16float(_e14346.z);
                    let _e14369 = unpack2x16float(_e14346.w);
                    let _e14371 = unpack2x16float(_e14350.x);
                    let _e14373 = unpack2x16float(_e14350.y);
                    let _e14375 = unpack2x16float(_e14350.z);
                    let _e14377 = unpack2x16float(_e14350.w);
                    let _e14379 = unpack2x16float(_e14353.x);
                    let _e14435 = ((((((((((vec3<f32>(_e14355.x, _e14355.y, _e14357.x) * 0.282095f) + (vec3<f32>(_e14357.y, _e14359.x, _e14359.y) * _e13573)) + (vec3<f32>(_e14361.x, _e14361.y, _e14363.x) * _e13574)) + (vec3<f32>(_e14363.y, _e14365.x, _e14365.y) * _e13575)) + (vec3<f32>(_e14367.x, _e14367.y, _e14369.x) * _e13577)) + (vec3<f32>(_e14369.y, _e14371.x, _e14371.y) * _e13579)) + (vec3<f32>(_e14373.x, _e14373.y, _e14375.x) * _e13583)) + (vec3<f32>(_e14375.y, _e14377.x, _e14377.y) * _e13584)) + (vec3<f32>(_e14379.x, _e14379.y, unpack2x16float(_e14353.y).x) * _e13588)) * _e14339);
                    let _e14442 = min((_e13570 + vec3<i32>(0i, 1i, 1i)), _e13589);
                    let _e14451 = (_e13540 + ((_e14442.x + (_e13566.x * (_e14442.y + (_e13566.y * _e14442.z)))) * 4i));
                    let _e14458 = ((((((vec3<f32>(_e14442) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13529) * _e13503) * 2f) - _e13503) - _e13502);
                    let _e14464 = (dot((_e14458 * inverseSqrt(max(dot(_e14458, _e14458), 0.0000000001f))), _e13544) + 1f);
                    let _e14470 = (_e14451 + 3i);
                    let _e14474 = global_4.member[_e14470][1u];
                    let _e14479 = (((_e13902 * _e13572.z) * ((0.25f * (_e14464 * _e14464)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14474).y > 0.5f)));
                    let _e14482 = global_4.member[_e14451];
                    let _e14486 = global_4.member[(_e14451 + 1i)];
                    let _e14490 = global_4.member[(_e14451 + 2i)];
                    let _e14493 = global_4.member[_e14470];
                    let _e14495 = unpack2x16float(_e14482.x);
                    let _e14497 = unpack2x16float(_e14482.y);
                    let _e14499 = unpack2x16float(_e14482.z);
                    let _e14501 = unpack2x16float(_e14482.w);
                    let _e14503 = unpack2x16float(_e14486.x);
                    let _e14505 = unpack2x16float(_e14486.y);
                    let _e14507 = unpack2x16float(_e14486.z);
                    let _e14509 = unpack2x16float(_e14486.w);
                    let _e14511 = unpack2x16float(_e14490.x);
                    let _e14513 = unpack2x16float(_e14490.y);
                    let _e14515 = unpack2x16float(_e14490.z);
                    let _e14517 = unpack2x16float(_e14490.w);
                    let _e14519 = unpack2x16float(_e14493.x);
                    let _e14575 = ((((((((((vec3<f32>(_e14495.x, _e14495.y, _e14497.x) * 0.282095f) + (vec3<f32>(_e14497.y, _e14499.x, _e14499.y) * _e13573)) + (vec3<f32>(_e14501.x, _e14501.y, _e14503.x) * _e13574)) + (vec3<f32>(_e14503.y, _e14505.x, _e14505.y) * _e13575)) + (vec3<f32>(_e14507.x, _e14507.y, _e14509.x) * _e13577)) + (vec3<f32>(_e14509.y, _e14511.x, _e14511.y) * _e13579)) + (vec3<f32>(_e14513.x, _e14513.y, _e14515.x) * _e13583)) + (vec3<f32>(_e14515.y, _e14517.x, _e14517.y) * _e13584)) + (vec3<f32>(_e14519.x, _e14519.y, unpack2x16float(_e14493.y).x) * _e13588)) * _e14479);
                    let _e14582 = min((_e13570 + vec3<i32>(1i, 1i, 1i)), _e13589);
                    let _e14591 = (_e13540 + ((_e14582.x + (_e13566.x * (_e14582.y + (_e13566.y * _e14582.z)))) * 4i));
                    let _e14598 = ((((((vec3<f32>(_e14582) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13529) * _e13503) * 2f) - _e13503) - _e13502);
                    let _e14604 = (dot((_e14598 * inverseSqrt(max(dot(_e14598, _e14598), 0.0000000001f))), _e13544) + 1f);
                    let _e14610 = (_e14591 + 3i);
                    let _e14614 = global_4.member[_e14610][1u];
                    let _e14619 = (((_e14043 * _e13572.z) * ((0.25f * (_e14604 * _e14604)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14614).y > 0.5f)));
                    let _e14622 = global_4.member[_e14591];
                    let _e14626 = global_4.member[(_e14591 + 1i)];
                    let _e14630 = global_4.member[(_e14591 + 2i)];
                    let _e14633 = global_4.member[_e14610];
                    let _e14635 = unpack2x16float(_e14622.x);
                    let _e14637 = unpack2x16float(_e14622.y);
                    let _e14639 = unpack2x16float(_e14622.z);
                    let _e14641 = unpack2x16float(_e14622.w);
                    let _e14643 = unpack2x16float(_e14626.x);
                    let _e14645 = unpack2x16float(_e14626.y);
                    let _e14647 = unpack2x16float(_e14626.z);
                    let _e14649 = unpack2x16float(_e14626.w);
                    let _e14651 = unpack2x16float(_e14630.x);
                    let _e14653 = unpack2x16float(_e14630.y);
                    let _e14655 = unpack2x16float(_e14630.z);
                    let _e14657 = unpack2x16float(_e14630.w);
                    let _e14659 = unpack2x16float(_e14633.x);
                    let _e14715 = ((((((((((vec3<f32>(_e14635.x, _e14635.y, _e14637.x) * 0.282095f) + (vec3<f32>(_e14637.y, _e14639.x, _e14639.y) * _e13573)) + (vec3<f32>(_e14641.x, _e14641.y, _e14643.x) * _e13574)) + (vec3<f32>(_e14643.y, _e14645.x, _e14645.y) * _e13575)) + (vec3<f32>(_e14647.x, _e14647.y, _e14649.x) * _e13577)) + (vec3<f32>(_e14649.y, _e14651.x, _e14651.y) * _e13579)) + (vec3<f32>(_e14653.x, _e14653.y, _e14655.x) * _e13583)) + (vec3<f32>(_e14655.y, _e14657.x, _e14657.y) * _e13584)) + (vec3<f32>(_e14659.x, _e14659.y, unpack2x16float(_e14633.y).x) * _e13588)) * _e14619);
                    let _e14720 = (((((((vec4<f32>(_e13730.x, _e13730.y, _e13730.z, _e13634) + vec4<f32>(_e13871.x, _e13871.y, _e13871.z, _e13775)) + vec4<f32>(_e14013.x, _e14013.y, _e14013.z, _e13917)) + vec4<f32>(_e14154.x, _e14154.y, _e14154.z, _e14058)) + vec4<f32>(_e14295.x, _e14295.y, _e14295.z, _e14199)) + vec4<f32>(_e14435.x, _e14435.y, _e14435.z, _e14339)) + vec4<f32>(_e14575.x, _e14575.y, _e14575.z, _e14479)) + vec4<f32>(_e14715.x, _e14715.y, _e14715.z, _e14619));
                    phi_42998_ = _e13465;
                    if (_e14720.w > 0.00001f) {
                        phi_42998_ = mix(_e13465, ((max(_e14720.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e14720.w)) * _e13534.z), vec3(_e13522));
                    }
                    let _e14732 = phi_42998_;
                    phi_42997_ = _e14732;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e14734 = phi_42997_;
                    phi_42160_ = _e14734;
                    phi_42159_ = (_e13467 + 1i);
                }
            }
            let _e15335 = local_161;
            phi_42161_ = _e15335;
        }
        let _e14737 = phi_42161_;
        phi_42368_ = (_e14737 * _e2165);
    }
    let _e14740 = phi_42368_;
    let _e14743 = global.member_33[3u];
    phi_42397_ = _e14740;
    if (_e14743 > 0.5f) {
        phi_42397_ = (_e14740 / (vec3<f32>(1f, 1f, 1f) + _e14740));
    }
    let _e14748 = phi_42397_;
    let _e14751 = global_23.member_1[3u];
    let _e14752 = (_e14751 > 0.5f);
    phi_7470_ = _e14752;
    if _e14752 {
        phi_7470_ = (_e14743 < 0.5f);
    }
    let _e14755 = phi_7470_;
    phi_42398_ = (((_e614 * _e617) * _e604.w) * _e625);
    if _e14755 {
        phi_42398_ = (-1f - max(dot((_e13308 * (1f - _e13373)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e14762 = phi_42398_;
    global_34 = vec4<f32>(_e14748.x, _e14748.y, _e14748.z, _e14762);
    let _e14767 = global_36;
    let _e14768 = global_37;
    switch bitcast<i32>(0u) {
        default: {
            if (_e14768.w <= 0f) {
                phi_42681_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_42681_ = (((_e14768.xy / vec2(_e14768.w)) - (_e14767.xy / vec2(_e14767.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e14782 = phi_42681_;
    global_35 = _e14782;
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

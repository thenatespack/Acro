// Generated from mesh_skin_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: c5e6ce3ca77031f1
// glsl-fnv1a64: 2de752fba45c2c26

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
    var phi_39562_: vec2<f32>;
    var phi_39563_: vec2<f32>;
    var phi_39564_: vec2<f32>;
    var phi_39565_: vec2<f32>;
    var phi_39566_: vec2<f32>;
    var phi_39567_: vec2<f32>;
    var phi_39568_: vec2<f32>;
    var phi_39569_: vec2<f32>;
    var phi_39570_: vec2<f32>;
    var phi_39571_: vec4<f32>;
    var phi_39572_: vec4<f32>;
    var phi_39573_: vec4<f32>;
    var phi_39744_: vec4<f32>;
    var phi_39722_: vec2<f32>;
    var phi_39695_: vec4<f32>;
    var phi_39675_: vec2<f32>;
    var phi_39650_: vec4<f32>;
    var phi_39631_: vec2<f32>;
    var phi_39612_: vec3<f32>;
    var phi_39592_: vec3<f32>;
    var phi_39574_: vec4<f32>;
    var phi_39577_: vec3<f32>;
    var phi_39575_: f32;
    var local_51: vec3<f32>;
    var phi_40461_: vec2<f32>;
    var phi_40396_: f32;
    var phi_39887_: vec3<f32>;
    var phi_39580_: vec3<f32>;
    var phi_39607_: vec3<f32>;
    var phi_40288_: vec4<f32>;
    var phi_39589_: vec3<f32>;
    var phi_39581_: vec3<f32>;
    var phi_39662_: vec2<f32>;
    var phi_39663_: vec3<f32>;
    var phi_39713_: vec3<f32>;
    var phi_39706_: vec2<f32>;
    var phi_39707_: vec3<f32>;
    var phi_39762_: vec3<f32>;
    var phi_39755_: vec2<f32>;
    var phi_39756_: vec3<f32>;
    var phi_39763_: vec3<f32>;
    var phi_39583_: vec2<f32>;
    var phi_39584_: vec3<f32>;
    var phi_39769_: vec3<f32>;
    var phi_39768_: vec3<f32>;
    var phi_39767_: vec3<f32>;
    var phi_39764_: f32;
    var phi_6895_: bool;
    var phi_40536_: vec3<f32>;
    var phi_39770_: i32;
    var phi_9193_: bool;
    var local_52: i32;
    var local_53: i32;
    var phi_39772_: f32;
    var local_54: i32;
    var local_55: i32;
    var phi_9383_: bool;
    var phi_9390_: bool;
    var phi_9397_: bool;
    var local_56: i32;
    var local_57: i32;
    var local_58: i32;
    var local_59: f32;
    var phi_39789_: vec2<f32>;
    var phi_39787_: f32;
    var phi_39786_: f32;
    var phi_39785_: i32;
    var local_60: f32;
    var local_61: f32;
    var phi_39777_: f32;
    var phi_39774_: i32;
    var phi_39783_: f32;
    var phi_39780_: i32;
    var local_62: f32;
    var phi_39784_: f32;
    var phi_39788_: f32;
    var phi_39790_: f32;
    var local_63: i32;
    var local_64: i32;
    var local_65: i32;
    var local_66: bool;
    var phi_39801_: f32;
    var phi_9862_: bool;
    var phi_9869_: bool;
    var phi_9876_: bool;
    var local_67: f32;
    var phi_39819_: vec2<f32>;
    var phi_39817_: f32;
    var phi_39816_: f32;
    var phi_39815_: i32;
    var local_68: f32;
    var local_69: f32;
    var phi_39807_: f32;
    var phi_39804_: i32;
    var phi_39813_: f32;
    var phi_39810_: i32;
    var local_70: f32;
    var phi_39814_: f32;
    var phi_39818_: f32;
    var phi_39820_: f32;
    var phi_39846_: f32;
    var phi_39843_: vec3<f32>;
    var phi_39845_: f32;
    var phi_39842_: vec3<f32>;
    var phi_39848_: vec3<f32>;
    var phi_39847_: f32;
    var phi_40581_: f32;
    var phi_40518_: vec3<f32>;
    var phi_40146_: vec4<f32>;
    var phi_40232_: vec4<f32>;
    var phi_40233_: vec4<f32>;
    var phi_40234_: vec4<f32>;
    var phi_40235_: f32;
    var phi_40260_: vec4<f32>;
    var phi_40272_: vec4<f32>;
    var phi_40273_: vec4<f32>;
    var phi_40274_: vec4<f32>;
    var phi_40333_: f32;
    var phi_40595_: f32;
    var phi_41696_: vec3<f32>;
    var phi_41695_: i32;
    var local_71: vec3<f32>;
    var phi_41697_: vec3<f32>;
    var phi_41707_: vec3<f32>;
    var phi_41706_: i32;
    var local_72: vec3<f32>;
    var phi_41708_: vec3<f32>;
    var phi_41714_: vec3<f32>;
    var phi_41713_: i32;
    var phi_42810_: f32;
    var phi_42965_: vec3<f32>;
    var phi_42964_: vec3<f32>;
    var local_73: vec3<f32>;
    var phi_41724_: vec3<f32>;
    var phi_41725_: vec3<f32>;
    var phi_41721_: u32;
    var phi_13695_: bool;
    var phi_13702_: bool;
    var phi_13709_: bool;
    var phi_13716_: bool;
    var phi_42703_: vec2<f32>;
    var phi_42701_: f32;
    var phi_42700_: f32;
    var phi_42699_: i32;
    var local_74: f32;
    var local_75: f32;
    var phi_42691_: f32;
    var phi_42688_: i32;
    var phi_42697_: f32;
    var phi_42694_: i32;
    var local_76: f32;
    var phi_42698_: f32;
    var phi_42702_: f32;
    var phi_13788_: bool;
    var phi_42671_: i32;
    var phi_42670_: i32;
    var phi_42668_: f32;
    var phi_42687_: vec2<f32>;
    var phi_42685_: f32;
    var phi_42684_: f32;
    var phi_42683_: i32;
    var local_77: f32;
    var local_78: f32;
    var phi_42675_: f32;
    var phi_42672_: i32;
    var phi_42681_: f32;
    var phi_42678_: i32;
    var local_79: f32;
    var phi_42682_: f32;
    var phi_42686_: f32;
    var phi_42704_: f32;
    var phi_42767_: vec3<f32>;
    var phi_41723_: vec3<f32>;
    var phi_40363_: vec4<f32>;
    var phi_40377_: vec4<f32>;
    var phi_40378_: vec4<f32>;
    var phi_40379_: vec4<f32>;
    var phi_40597_: f32;
    var phi_40596_: f32;
    var phi_41362_: vec2<f32>;
    var phi_41363_: vec3<f32>;
    var phi_41364_: vec3<f32>;
    var phi_41365_: vec3<f32>;
    var phi_41369_: vec3<f32>;
    var phi_41368_: vec3<f32>;
    var phi_41367_: vec3<f32>;
    var local_80: vec3<f32>;
    var phi_14886_: bool;
    var local_81: vec3<f32>;
    var local_82: vec3<f32>;
    var local_83: vec3<f32>;
    var phi_41373_: vec2<f32>;
    var phi_41380_: f32;
    var phi_41378_: f32;
    var phi_41374_: vec3<f32>;
    var phi_41383_: vec3<f32>;
    var phi_41382_: i32;
    var local_84: vec3<f32>;
    var phi_41384_: i32;
    var phi_41385_: i32;
    var phi_41391_: i32;
    var phi_41392_: i32;
    var phi_41408_: vec3<f32>;
    var phi_41398_: vec3<f32>;
    var phi_41406_: vec3<f32>;
    var phi_41405_: i32;
    var phi_41690_: f32;
    var phi_42943_: vec3<f32>;
    var phi_42942_: vec3<f32>;
    var phi_41499_: vec3<f32>;
    var phi_41477_: vec3<f32>;
    var phi_41411_: f32;
    var phi_41410_: i32;
    var phi_41412_: f32;
    var phi_41413_: vec3<f32>;
    var phi_41414_: vec3<f32>;
    var phi_41415_: i32;
    var phi_41416_: i32;
    var phi_41422_: vec2<u32>;
    var phi_41424_: vec2<u32>;
    var phi_41427_: vec2<u32>;
    var phi_41428_: vec2<u32>;
    var phi_41429_: i32;
    var phi_41430_: i32;
    var phi_41436_: vec2<u32>;
    var phi_41438_: vec2<u32>;
    var phi_41441_: vec2<u32>;
    var phi_41442_: vec2<u32>;
    var phi_42948_: vec3<f32>;
    var phi_42947_: f32;
    var local_85: f32;
    var local_86: vec3<f32>;
    var phi_41520_: vec3<f32>;
    var phi_41593_: vec3<f32>;
    var phi_41556_: vec3<f32>;
    var phi_41552_: u32;
    var phi_41592_: vec3<f32>;
    var phi_41555_: vec3<f32>;
    var phi_41553_: vec2<f32>;
    var phi_40598_: vec3<f32>;
    var phi_22533_: bool;
    var phi_40599_: f32;
    var phi_40600_: f32;
    var phi_40601_: i32;
    var phi_40607_: vec3<f32>;
    var phi_40609_: vec3<f32>;
    var phi_40611_: vec3<f32>;
    var phi_40613_: vec3<f32>;
    var phi_40612_: i32;
    var local_87: vec3<f32>;
    var phi_40614_: vec3<f32>;
    var phi_40620_: f32;
    var phi_40621_: vec3<f32>;
    var phi_22662_: bool;
    var phi_22668_: bool;
    var phi_40626_: i32;
    var phi_24353_: bool;
    var local_88: i32;
    var local_89: i32;
    var local_90: i32;
    var phi_24542_: bool;
    var phi_24549_: bool;
    var phi_24556_: bool;
    var local_91: i32;
    var local_92: i32;
    var phi_40628_: f32;
    var local_93: f32;
    var phi_40644_: vec2<f32>;
    var phi_40642_: f32;
    var phi_40641_: f32;
    var phi_40640_: i32;
    var local_94: f32;
    var local_95: f32;
    var phi_40632_: f32;
    var phi_40629_: i32;
    var phi_40638_: f32;
    var phi_40635_: i32;
    var local_96: f32;
    var phi_40639_: f32;
    var phi_40643_: f32;
    var phi_40645_: f32;
    var phi_40648_: vec3<f32>;
    var phi_40647_: vec3<f32>;
    var phi_40646_: i32;
    var local_97: mat4x4<f32>;
    var phi_25064_: bool;
    var phi_25071_: bool;
    var phi_25078_: bool;
    var local_98: i32;
    var local_99: i32;
    var local_100: mat4x4<f32>;
    var local_101: mat4x4<f32>;
    var local_102: mat4x4<f32>;
    var phi_40661_: f32;
    var local_103: f32;
    var phi_40677_: vec2<f32>;
    var phi_40675_: f32;
    var phi_40674_: f32;
    var phi_40673_: i32;
    var local_104: f32;
    var local_105: f32;
    var phi_40665_: f32;
    var phi_40662_: i32;
    var phi_40671_: f32;
    var phi_40668_: i32;
    var local_106: f32;
    var phi_40672_: f32;
    var phi_40676_: f32;
    var phi_40678_: f32;
    var phi_40701_: vec3<f32>;
    var phi_40702_: vec3<f32>;
    var phi_40921_: vec3<f32>;
    var phi_40986_: vec3<f32>;
    var phi_40922_: vec3<f32>;
    var phi_40734_: u32;
    var phi_25816_: bool;
    var phi_25823_: bool;
    var phi_25830_: bool;
    var phi_25837_: bool;
    var phi_41048_: vec2<f32>;
    var phi_41046_: f32;
    var phi_41045_: f32;
    var phi_41044_: i32;
    var local_107: f32;
    var local_108: f32;
    var phi_41036_: f32;
    var phi_41033_: i32;
    var phi_41042_: f32;
    var phi_41039_: i32;
    var local_109: f32;
    var phi_41043_: f32;
    var phi_41047_: f32;
    var phi_25909_: bool;
    var phi_41016_: i32;
    var phi_41015_: i32;
    var phi_41013_: f32;
    var phi_41032_: vec2<f32>;
    var phi_41030_: f32;
    var phi_41029_: f32;
    var phi_41028_: i32;
    var local_110: f32;
    var local_111: f32;
    var phi_41020_: f32;
    var phi_41017_: i32;
    var phi_41026_: f32;
    var phi_41023_: i32;
    var local_112: f32;
    var phi_41027_: f32;
    var phi_41031_: f32;
    var phi_41049_: f32;
    var phi_41050_: f32;
    var phi_41052_: vec3<f32>;
    var phi_41051_: i32;
    var local_113: vec3<f32>;
    var phi_41053_: vec3<f32>;
    var phi_41100_: f32;
    var phi_41101_: vec3<f32>;
    var phi_22780_: bool;
    var phi_27269_: bool;
    var phi_27276_: bool;
    var phi_27283_: bool;
    var phi_27290_: bool;
    var phi_41162_: vec2<f32>;
    var phi_41160_: f32;
    var phi_41159_: f32;
    var phi_41158_: i32;
    var local_114: f32;
    var local_115: f32;
    var phi_41150_: f32;
    var phi_41147_: i32;
    var phi_41156_: f32;
    var phi_41153_: i32;
    var local_116: f32;
    var phi_41157_: f32;
    var phi_41161_: f32;
    var phi_27362_: bool;
    var phi_41130_: i32;
    var phi_41129_: i32;
    var phi_41127_: f32;
    var phi_41146_: vec2<f32>;
    var phi_41144_: f32;
    var phi_41143_: f32;
    var phi_41142_: i32;
    var local_117: f32;
    var local_118: f32;
    var phi_41134_: f32;
    var phi_41131_: i32;
    var phi_41140_: f32;
    var phi_41137_: i32;
    var local_119: f32;
    var phi_41141_: f32;
    var phi_41145_: f32;
    var phi_41163_: f32;
    var phi_41166_: vec3<f32>;
    var phi_41165_: vec3<f32>;
    var phi_41164_: i32;
    var local_120: bool;
    var phi_28318_: bool;
    var phi_28325_: bool;
    var phi_28332_: bool;
    var phi_28339_: bool;
    var phi_41202_: vec2<f32>;
    var phi_41200_: f32;
    var phi_41199_: f32;
    var phi_41198_: i32;
    var local_121: f32;
    var local_122: f32;
    var phi_41190_: f32;
    var phi_41187_: i32;
    var phi_41196_: f32;
    var phi_41193_: i32;
    var local_123: f32;
    var phi_41197_: f32;
    var phi_41201_: f32;
    var local_124: u32;
    var phi_28411_: bool;
    var phi_41170_: i32;
    var phi_41169_: i32;
    var phi_41167_: f32;
    var phi_41186_: vec2<f32>;
    var phi_41184_: f32;
    var phi_41183_: f32;
    var phi_41182_: i32;
    var local_125: f32;
    var local_126: f32;
    var phi_41174_: f32;
    var phi_41171_: i32;
    var phi_41180_: f32;
    var phi_41177_: i32;
    var local_127: f32;
    var phi_41181_: f32;
    var phi_41185_: f32;
    var phi_41203_: f32;
    var phi_41244_: vec3<f32>;
    var phi_41245_: vec3<f32>;
    var phi_42884_: vec3<f32>;
    var phi_40955_: vec3<f32>;
    var phi_40920_: vec3<f32>;
    var phi_40770_: vec3<f32>;
    var phi_40769_: i32;
    var local_128: vec3<f32>;
    var phi_40771_: i32;
    var phi_40772_: i32;
    var phi_40778_: i32;
    var phi_40779_: i32;
    var phi_40795_: vec3<f32>;
    var phi_40785_: vec3<f32>;
    var phi_40793_: vec3<f32>;
    var phi_40792_: i32;
    var phi_41008_: f32;
    var phi_42878_: vec3<f32>;
    var phi_42877_: vec3<f32>;
    var phi_40886_: vec3<f32>;
    var phi_40864_: vec3<f32>;
    var phi_40798_: f32;
    var phi_40797_: i32;
    var phi_40799_: f32;
    var phi_40800_: vec3<f32>;
    var phi_40801_: vec3<f32>;
    var phi_40802_: i32;
    var phi_40803_: i32;
    var phi_40809_: vec2<u32>;
    var phi_40811_: vec2<u32>;
    var phi_40814_: vec2<u32>;
    var phi_40815_: vec2<u32>;
    var phi_40816_: i32;
    var phi_40817_: i32;
    var phi_40823_: vec2<u32>;
    var phi_40825_: vec2<u32>;
    var phi_40828_: vec2<u32>;
    var phi_40829_: vec2<u32>;
    var phi_42883_: vec3<f32>;
    var phi_42882_: f32;
    var local_129: f32;
    var local_130: vec3<f32>;
    var phi_40907_: vec3<f32>;
    var phi_40908_: vec2<f32>;
    var phi_42363_: vec3<f32>;
    var phi_41726_: vec3<f32>;
    var phi_42354_: vec3<f32>;
    var phi_41722_: vec3<f32>;
    var phi_41928_: f32;
    var phi_41931_: f32;
    var phi_42136_: vec3<f32>;
    var phi_42135_: i32;
    var local_131: vec3<f32>;
    var phi_42137_: vec3<f32>;
    var phi_42141_: vec3<f32>;
    var phi_42140_: i32;
    var phi_42663_: f32;
    var phi_42979_: vec3<f32>;
    var phi_42978_: vec3<f32>;
    var phi_42142_: vec3<f32>;
    var phi_42349_: vec3<f32>;
    var phi_42378_: vec3<f32>;
    var phi_7451_: bool;
    var phi_42379_: f32;
    var phi_42662_: vec2<f32>;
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

    let _e428 = global_9.member_2;
    let _e430 = global_25;
    let _e434 = global_9.member_2[2u];
    let _e437 = global_9.member_3;
    let _e442 = global_9.member_3[2u];
    let _e444 = vec2<f32>((dot(_e428.xy, _e430) + _e434), (dot(_e437.xy, _e430) + _e442));
    let _e447 = global_9.member_7[0u];
    let _e448 = (_e447 > 0f);
    if _e448 {
        let _e451 = global_9.member_7[1u];
        let _e452 = global_13;
        let _e453 = global_14;
        let _e454 = global_15;
        let _e457 = global_10;
        let _e460 = normalize((transpose(mat3x3<f32>(_e452, _e453, _e454)) * normalize(_e457)));
        let _e463 = max((abs(_e460) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e464 = (_e463 * _e463);
        let _e472 = (_e464 / vec3(max(((_e464.x + _e464.y) + _e464.z), 0.00000001f)));
        let _e473 = global_12;
        let _e474 = (_e473 * _e447);
        let _e475 = dpdx(_e473);
        let _e476 = (_e475 * _e447);
        let _e477 = dpdy(_e473);
        let _e478 = (_e477 * _e447);
        let _e480 = global_9.member_7;
        let _e481 = _e480.zw;
        let _e484 = ((_e451 > 0.5f) && (_e451 < 1.5f));
        if _e484 {
            phi_39562_ = _e474.yz;
        } else {
            phi_39562_ = vec2<f32>(_e474.z, -(_e474.y));
        }
        let _e491 = phi_39562_;
        let _e492 = (_e491 + _e481);
        let _e493 = (_e451 > 1.5f);
        if _e493 {
            phi_39563_ = _e474.zx;
        } else {
            phi_39563_ = _e474.xz;
        }
        let _e497 = phi_39563_;
        let _e498 = (_e497 + _e481);
        if _e484 {
            phi_39564_ = _e474.yx;
        } else {
            phi_39564_ = vec2<f32>(_e474.x, -(_e474.y));
        }
        let _e505 = phi_39564_;
        let _e506 = (_e505 + _e481);
        if _e484 {
            phi_39565_ = _e476.yz;
        } else {
            phi_39565_ = vec2<f32>(_e476.z, -(_e476.y));
        }
        let _e513 = phi_39565_;
        if _e484 {
            phi_39566_ = _e478.yz;
        } else {
            phi_39566_ = vec2<f32>(_e478.z, -(_e478.y));
        }
        let _e520 = phi_39566_;
        let _e525 = vec4<f32>(_e513.x, _e513.y, _e520.x, _e520.y);
        if _e493 {
            phi_39567_ = _e476.zx;
        } else {
            phi_39567_ = _e476.xz;
        }
        let _e529 = phi_39567_;
        if _e493 {
            phi_39568_ = _e478.zx;
        } else {
            phi_39568_ = _e478.xz;
        }
        let _e533 = phi_39568_;
        let _e538 = vec4<f32>(_e529.x, _e529.y, _e533.x, _e533.y);
        if _e484 {
            phi_39569_ = _e476.yx;
        } else {
            phi_39569_ = vec2<f32>(_e476.x, -(_e476.y));
        }
        let _e545 = phi_39569_;
        if _e484 {
            phi_39570_ = _e478.yx;
        } else {
            phi_39570_ = vec2<f32>(_e478.x, -(_e478.y));
        }
        let _e552 = phi_39570_;
        let _e557 = vec4<f32>(_e545.x, _e545.y, _e552.x, _e552.y);
        phi_39571_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e472.x > 0f) {
            let _e562 = textureSampleGrad(global_26, global_6, _e492, _e525.xy, _e525.zw);
            phi_39571_ = (_e562 * _e472.x);
        }
        let _e565 = phi_39571_;
        phi_39572_ = _e565;
        if (_e472.y > 0f) {
            let _e570 = textureSampleGrad(global_26, global_6, _e498, _e538.xy, _e538.zw);
            phi_39572_ = (_e565 + (_e570 * _e472.y));
        }
        let _e574 = phi_39572_;
        phi_39573_ = _e574;
        if (_e472.z > 0f) {
            let _e579 = textureSampleGrad(global_26, global_6, _e506, _e557.xy, _e557.zw);
            phi_39573_ = (_e574 + (_e579 * _e472.z));
        }
        let _e583 = phi_39573_;
        phi_39744_ = _e557;
        phi_39722_ = _e506;
        phi_39695_ = _e538;
        phi_39675_ = _e498;
        phi_39650_ = _e525;
        phi_39631_ = _e492;
        phi_39612_ = _e472;
        phi_39592_ = _e460;
        phi_39574_ = _e583;
    } else {
        let _e584 = textureSample(global_26, global_6, _e444);
        phi_39744_ = vec4<f32>();
        phi_39722_ = vec2<f32>();
        phi_39695_ = vec4<f32>();
        phi_39675_ = vec2<f32>();
        phi_39650_ = vec4<f32>();
        phi_39631_ = vec2<f32>();
        phi_39612_ = vec3<f32>();
        phi_39592_ = vec3<f32>();
        phi_39574_ = _e584;
    }
    let _e586 = phi_39744_;
    let _e588 = phi_39722_;
    let _e590 = phi_39695_;
    let _e592 = phi_39675_;
    let _e594 = phi_39650_;
    let _e596 = phi_39631_;
    let _e598 = phi_39612_;
    let _e600 = phi_39592_;
    let _e602 = phi_39574_;
    let _e603 = global_27;
    let _e604 = _e603.xyz;
    let _e606 = global_9.member;
    let _e609 = _e602.xyz;
    let _e610 = ((_e604 * _e606.xyz) * _e609);
    let _e612 = global_27[3u];
    let _e615 = global_9.member[3u];
    let _e621 = global_9.member_1[0u];
    phi_39577_ = _e610;
    if (_e621 > 0.5f) {
        let _e623 = global_18;
        let _e626 = floor((_e623.xz * vec2<f32>(0.5f, 0.5f)));
        let _e630 = abs((_e626.x + _e626.y));
        phi_39577_ = (_e610 * select(0.75f, 1f, ((_e630 - (floor((_e630 / 2f)) * 2f)) < 0.5f)));
    }
    let _e639 = phi_39577_;
    let _e642 = global_9.member_3[3u];
    phi_40461_ = vec2<f32>(0f, 0f);
    phi_40396_ = 0f;
    phi_39887_ = _e639;
    if (_e642 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e647 = global_9.member_2[3u];
                let _e649 = vec4<f32>(_e647, _e642, 0f, 0f).xyy;
                let _e651 = floor((_e649 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e653 = (_e649 - (_e651 * 65536f));
                let _e655 = floor((_e653 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e657 = (_e653 - (_e655 * 256f));
                let _e669 = (_e651.y - 128f);
                let _e676 = (floor((_e669 * 0.03125f)) * 0.33333334f);
                let _e680 = global_10;
                let _e681 = normalize(_e680);
                let _e682 = global_11;
                let _e683 = _e682.xyz;
                let _e684 = dot(_e681, _e683);
                let _e690 = ((_e684 / max(length((_e683 - (_e681 * _e684))), 0.000001f)) * 25.5f);
                local_51 = ((vec3<f32>(_e657.x, _e655.x, _e651.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_132 = (vec2<f32>(_e657.y, _e655.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e690) < -2f) {
                    phi_39575_ = 0f;
                    break;
                }
                let _e693 = global_12;
                let _e694 = (_e693 * (4f * exp2(((_e669 - (floor((_e669 / 32f)) * 32f)) * 0.33333334f))));
                let _e695 = floor(_e694);
                let _e696 = (_e694 - _e695);
                let _e700 = ((_e696 * _e696) * (vec3<f32>(3f, 3f, 3f) - (_e696 * 2f)));
                let _e702 = bitcast<vec3<u32>>(vec3<i32>(_e695));
                let _e711 = ((((_e702.x * 1597334677u) ^ (_e702.y * 3812015801u)) ^ (_e702.z * 2798796415u)) * 1597334677u);
                let _e720 = bitcast<vec3<u32>>(vec3<i32>((_e695 + vec3<f32>(1f, 0f, 0f))));
                let _e729 = ((((_e720.x * 1597334677u) ^ (_e720.y * 3812015801u)) ^ (_e720.z * 2798796415u)) * 1597334677u);
                let _e740 = bitcast<vec3<u32>>(vec3<i32>((_e695 + vec3<f32>(0f, 1f, 0f))));
                let _e749 = ((((_e740.x * 1597334677u) ^ (_e740.y * 3812015801u)) ^ (_e740.z * 2798796415u)) * 1597334677u);
                let _e758 = bitcast<vec3<u32>>(vec3<i32>((_e695 + vec3<f32>(1f, 1f, 0f))));
                let _e767 = ((((_e758.x * 1597334677u) ^ (_e758.y * 3812015801u)) ^ (_e758.z * 2798796415u)) * 1597334677u);
                let _e779 = bitcast<vec3<u32>>(vec3<i32>((_e695 + vec3<f32>(0f, 0f, 1f))));
                let _e788 = ((((_e779.x * 1597334677u) ^ (_e779.y * 3812015801u)) ^ (_e779.z * 2798796415u)) * 1597334677u);
                let _e797 = bitcast<vec3<u32>>(vec3<i32>((_e695 + vec3<f32>(1f, 0f, 1f))));
                let _e806 = ((((_e797.x * 1597334677u) ^ (_e797.y * 3812015801u)) ^ (_e797.z * 2798796415u)) * 1597334677u);
                let _e816 = bitcast<vec3<u32>>(vec3<i32>((_e695 + vec3<f32>(0f, 1f, 1f))));
                let _e825 = ((((_e816.x * 1597334677u) ^ (_e816.y * 3812015801u)) ^ (_e816.z * 2798796415u)) * 1597334677u);
                let _e834 = bitcast<vec3<u32>>(vec3<i32>((_e695 + vec3<f32>(1f, 1f, 1f))));
                let _e843 = ((((_e834.x * 1597334677u) ^ (_e834.y * 3812015801u)) ^ (_e834.z * 2798796415u)) * 1597334677u);
                let _e856 = ((_e694 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e857 = floor(_e856);
                let _e858 = (_e856 - _e857);
                let _e862 = ((_e858 * _e858) * (vec3<f32>(3f, 3f, 3f) - (_e858 * 2f)));
                let _e864 = bitcast<vec3<u32>>(vec3<i32>(_e857));
                let _e873 = ((((_e864.x * 1597334677u) ^ (_e864.y * 3812015801u)) ^ (_e864.z * 2798796415u)) * 1597334677u);
                let _e882 = bitcast<vec3<u32>>(vec3<i32>((_e857 + vec3<f32>(1f, 0f, 0f))));
                let _e891 = ((((_e882.x * 1597334677u) ^ (_e882.y * 3812015801u)) ^ (_e882.z * 2798796415u)) * 1597334677u);
                let _e902 = bitcast<vec3<u32>>(vec3<i32>((_e857 + vec3<f32>(0f, 1f, 0f))));
                let _e911 = ((((_e902.x * 1597334677u) ^ (_e902.y * 3812015801u)) ^ (_e902.z * 2798796415u)) * 1597334677u);
                let _e920 = bitcast<vec3<u32>>(vec3<i32>((_e857 + vec3<f32>(1f, 1f, 0f))));
                let _e929 = ((((_e920.x * 1597334677u) ^ (_e920.y * 3812015801u)) ^ (_e920.z * 2798796415u)) * 1597334677u);
                let _e941 = bitcast<vec3<u32>>(vec3<i32>((_e857 + vec3<f32>(0f, 0f, 1f))));
                let _e950 = ((((_e941.x * 1597334677u) ^ (_e941.y * 3812015801u)) ^ (_e941.z * 2798796415u)) * 1597334677u);
                let _e959 = bitcast<vec3<u32>>(vec3<i32>((_e857 + vec3<f32>(1f, 0f, 1f))));
                let _e968 = ((((_e959.x * 1597334677u) ^ (_e959.y * 3812015801u)) ^ (_e959.z * 2798796415u)) * 1597334677u);
                let _e978 = bitcast<vec3<u32>>(vec3<i32>((_e857 + vec3<f32>(0f, 1f, 1f))));
                let _e987 = ((((_e978.x * 1597334677u) ^ (_e978.y * 3812015801u)) ^ (_e978.z * 2798796415u)) * 1597334677u);
                let _e996 = bitcast<vec3<u32>>(vec3<i32>((_e857 + vec3<f32>(1f, 1f, 1f))));
                let _e1005 = ((((_e996.x * 1597334677u) ^ (_e996.y * 3812015801u)) ^ (_e996.z * 2798796415u)) * 1597334677u);
                let _e1018 = mix(0.45f, 0.05f, _e676);
                phi_39575_ = smoothstep(-(_e1018), _e1018, ((_e690 + -24.45f) + ((((mix(mix(mix((f32(((_e711 ^ (_e711 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e729 ^ (_e729 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e700.x), mix((f32(((_e749 ^ (_e749 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e767 ^ (_e767 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e700.x), _e700.y), mix(mix((f32(((_e788 ^ (_e788 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e806 ^ (_e806 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e700.x), mix((f32(((_e825 ^ (_e825 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e843 ^ (_e843 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e700.x), _e700.y), _e700.z) * 0.65f) + (mix(mix(mix((f32(((_e873 ^ (_e873 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e891 ^ (_e891 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e862.x), mix((f32(((_e911 ^ (_e911 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e929 ^ (_e929 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e862.x), _e862.y), mix(mix((f32(((_e950 ^ (_e950 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e968 ^ (_e968 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e862.x), mix((f32(((_e987 ^ (_e987 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1005 ^ (_e1005 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e862.x), _e862.y), _e862.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e676))));
                break;
            }
        }
        let _e1027 = phi_39575_;
        let _e1029 = local_51;
        let _e14792 = local_132;
        phi_40461_ = _e14792;
        phi_40396_ = _e1027;
        phi_39887_ = mix(_e639, ((_e604 * _e1029) * mix(vec3<f32>(1f, 1f, 1f), (_e609 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e1027));
    }
    let _e1037 = phi_40461_;
    let _e1039 = phi_40396_;
    let _e1041 = phi_39887_;
    let _e1042 = global_10;
    let _e1043 = normalize(_e1042);
    let _e1046 = global_9.member_6[3u];
    let _e1047 = (_e1046 < -0.5f);
    phi_40288_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_39589_ = _e600;
    phi_39581_ = _e1043;
    if _e1047 {
        let _e1048 = textureSample(global_28, global_6, _e430);
        let _e1049 = global_11;
        let _e1050 = _e1049.xyz;
        let _e1053 = (_e1050 - (_e1043 * dot(_e1043, _e1050)));
        phi_39580_ = _e1043;
        if (dot(_e1053, _e1053) > 0.000000000001f) {
            let _e1056 = normalize(_e1053);
            let _e1059 = global_11[3u];
            phi_39580_ = normalize((((_e1056 * ((_e1048.x * 2f) - 1f)) + ((cross(_e1043, _e1056) * select(1f, -1f, (_e1059 < 0f))) * ((_e1048.y * 2f) - 1f))) + (_e1043 * ((_e1048.z * 2f) - 1f))));
        }
        let _e1079 = phi_39580_;
        phi_39607_ = _e600;
        if _e448 {
            let _e1080 = global_13;
            let _e1081 = global_14;
            let _e1082 = global_15;
            phi_39607_ = normalize((transpose(mat3x3<f32>(_e1080, _e1081, _e1082)) * _e1079));
        }
        let _e1088 = phi_39607_;
        phi_40288_ = _e1048;
        phi_39589_ = _e1088;
        phi_39581_ = _e1079;
    }
    let _e1090 = phi_40288_;
    let _e1092 = phi_39589_;
    let _e1094 = phi_39581_;
    let _e1097 = global_9.member_6[1u];
    let _e1098 = (_e1097 > 0.5f);
    if (_e1098 && _e448) {
        let _e1102 = global_9.member_7[1u];
        let _e1105 = ((_e1102 > 0.5f) && (_e1102 < 1.5f));
        let _e1107 = sign((_e1092 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_39713_ = vec3<f32>(0f, 0f, 0f);
        if (_e598.x > 0f) {
            let _e1110 = vec3(_e1105);
            let _e1111 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1110);
            let _e1112 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1110);
            let _e1114 = vec3<f32>(_e1107.x, 0f, 0f);
            let _e1117 = textureSampleGrad(global_16, global_6, _e596, _e594.xy, _e594.zw);
            let _e1120 = global_9.member_6[2u];
            if (_e1120 > 0.5f) {
                if (_e1120 > 1.5f) {
                    phi_39662_ = _e1117.xw;
                } else {
                    phi_39662_ = _e1117.xy;
                }
                let _e1126 = phi_39662_;
                let _e1128 = ((_e1126 * 2f) - vec2<f32>(1f, 1f));
                phi_39663_ = vec3<f32>(_e1128.x, _e1128.y, sqrt(clamp((1f - dot(_e1128, _e1128)), 0f, 1f)));
            } else {
                phi_39663_ = ((_e1117.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1140 = phi_39663_;
            let _e1143 = global_9.member_4[2u];
            let _e1145 = (_e1140.xy * _e1143);
            let _e1150 = vec3<f32>(_e1145.x, _e1140.y, _e1140.z);
            let _e1160 = (vec3<f32>(dot(_e1092, _e1111), dot(_e1092, _e1112), dot(_e1092, _e1114)) + vec3<f32>(0f, 0f, 1f));
            let _e1161 = (vec3<f32>(_e1150.x, _e1145.y, _e1150.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1167 = (((_e1160 * dot(_e1160, _e1161)) / vec3(_e1160.z)) - _e1161);
            phi_39713_ = ((((_e1111 * _e1167.x) + (_e1112 * _e1167.y)) + (_e1114 * _e1167.z)) * _e598.x);
        }
        let _e1178 = phi_39713_;
        phi_39762_ = _e1178;
        if (_e598.y > 0f) {
            let _e1182 = vec3((_e1102 > 1.5f));
            let _e1183 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1182);
            let _e1184 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1182);
            let _e1186 = vec3<f32>(0f, _e1107.y, 0f);
            let _e1189 = textureSampleGrad(global_16, global_6, _e592, _e590.xy, _e590.zw);
            let _e1192 = global_9.member_6[2u];
            if (_e1192 > 0.5f) {
                if (_e1192 > 1.5f) {
                    phi_39706_ = _e1189.xw;
                } else {
                    phi_39706_ = _e1189.xy;
                }
                let _e1198 = phi_39706_;
                let _e1200 = ((_e1198 * 2f) - vec2<f32>(1f, 1f));
                phi_39707_ = vec3<f32>(_e1200.x, _e1200.y, sqrt(clamp((1f - dot(_e1200, _e1200)), 0f, 1f)));
            } else {
                phi_39707_ = ((_e1189.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1212 = phi_39707_;
            let _e1215 = global_9.member_4[2u];
            let _e1217 = (_e1212.xy * _e1215);
            let _e1222 = vec3<f32>(_e1217.x, _e1212.y, _e1212.z);
            let _e1232 = (vec3<f32>(dot(_e1092, _e1183), dot(_e1092, _e1184), dot(_e1092, _e1186)) + vec3<f32>(0f, 0f, 1f));
            let _e1233 = (vec3<f32>(_e1222.x, _e1217.y, _e1222.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1239 = (((_e1232 * dot(_e1232, _e1233)) / vec3(_e1232.z)) - _e1233);
            phi_39762_ = (_e1178 + ((((_e1183 * _e1239.x) + (_e1184 * _e1239.y)) + (_e1186 * _e1239.z)) * _e598.y));
        }
        let _e1251 = phi_39762_;
        phi_39763_ = _e1251;
        if (_e598.z > 0f) {
            let _e1254 = vec3(_e1105);
            let _e1255 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1254);
            let _e1256 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1254);
            let _e1258 = vec3<f32>(0f, 0f, _e1107.z);
            let _e1261 = textureSampleGrad(global_16, global_6, _e588, _e586.xy, _e586.zw);
            let _e1264 = global_9.member_6[2u];
            if (_e1264 > 0.5f) {
                if (_e1264 > 1.5f) {
                    phi_39755_ = _e1261.xw;
                } else {
                    phi_39755_ = _e1261.xy;
                }
                let _e1270 = phi_39755_;
                let _e1272 = ((_e1270 * 2f) - vec2<f32>(1f, 1f));
                phi_39756_ = vec3<f32>(_e1272.x, _e1272.y, sqrt(clamp((1f - dot(_e1272, _e1272)), 0f, 1f)));
            } else {
                phi_39756_ = ((_e1261.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1284 = phi_39756_;
            let _e1287 = global_9.member_4[2u];
            let _e1289 = (_e1284.xy * _e1287);
            let _e1294 = vec3<f32>(_e1289.x, _e1284.y, _e1284.z);
            let _e1304 = (vec3<f32>(dot(_e1092, _e1255), dot(_e1092, _e1256), dot(_e1092, _e1258)) + vec3<f32>(0f, 0f, 1f));
            let _e1305 = (vec3<f32>(_e1294.x, _e1289.y, _e1294.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1311 = (((_e1304 * dot(_e1304, _e1305)) / vec3(_e1304.z)) - _e1305);
            phi_39763_ = (_e1251 + ((((_e1255 * _e1311.x) + (_e1256 * _e1311.y)) + (_e1258 * _e1311.z)) * _e598.z));
        }
        let _e1323 = phi_39763_;
        let _e1324 = global_13;
        let _e1325 = global_14;
        let _e1326 = global_15;
        let _e1329 = cross(_e1324, _e1325);
        phi_39767_ = normalize(((mat3x3<f32>(cross(_e1325, _e1326), cross(_e1326, _e1324), _e1329) * _e1323) * select(1f, -1f, (dot(_e1329, _e1326) < 0f))));
    } else {
        phi_39768_ = _e1094;
        if _e1098 {
            let _e1337 = global_11;
            let _e1338 = _e1337.xyz;
            let _e1341 = (_e1338 - (_e1094 * dot(_e1094, _e1338)));
            phi_39769_ = _e1094;
            if (dot(_e1341, _e1341) > 0.000000000001f) {
                let _e1344 = normalize(_e1341);
                let _e1347 = global_11[3u];
                let _e1351 = textureSample(global_16, global_6, _e444);
                let _e1354 = global_9.member_6[2u];
                if (_e1354 > 0.5f) {
                    if (_e1354 > 1.5f) {
                        phi_39583_ = _e1351.xw;
                    } else {
                        phi_39583_ = _e1351.xy;
                    }
                    let _e1360 = phi_39583_;
                    let _e1362 = ((_e1360 * 2f) - vec2<f32>(1f, 1f));
                    phi_39584_ = vec3<f32>(_e1362.x, _e1362.y, sqrt(clamp((1f - dot(_e1362, _e1362)), 0f, 1f)));
                } else {
                    phi_39584_ = ((_e1351.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1374 = phi_39584_;
                let _e1377 = global_9.member_4[2u];
                let _e1379 = (_e1374.xy * _e1377);
                phi_39769_ = normalize((((_e1344 * _e1379.x) + ((cross(_e1094, _e1344) * select(1f, -1f, (_e1347 < 0f))) * _e1379.y)) + (_e1094 * _e1374.z)));
            }
            let _e1390 = phi_39769_;
            phi_39768_ = _e1390;
        }
        let _e1392 = phi_39768_;
        phi_39767_ = _e1392;
    }
    let _e1394 = phi_39767_;
    let _e1397 = global_9.member_5[3u];
    let _e1398 = (_e1397 > 0.5f);
    if _e1398 {
        let _e1401 = global_9.member_1[2u];
        phi_39764_ = clamp(_e1401, 0f, 1f);
    } else {
        phi_39764_ = 0f;
    }
    let _e1404 = phi_39764_;
    phi_6895_ = _e1398;
    if _e1398 {
        let _e1405 = global_24;
        phi_6895_ = !(_e1405);
    }
    let _e1408 = phi_6895_;
    phi_40536_ = _e1394;
    if (_e1408 && (_e1404 <= 0f)) {
        phi_40536_ = -(_e1394);
    }
    let _e1413 = phi_40536_;
    let _e1415 = global.member_4;
    let _e1417 = normalize(_e1415.xyz);
    let _e1419 = global.member_6;
    let _e1420 = _e1419.xyz;
    let _e1421 = global_18;
    let _e1422 = (_e1420 - _e1421);
    let _e1423 = normalize(_e1422);
    let _e1425 = normalize((_e1417 + _e1423));
    let _e1426 = global_24;
    let _e1428 = (_e1043 * select(-1f, 1f, _e1426));
    let _e1430 = global_29[0u];
    let _e1431 = (_e1430 > 0.5f);
    let _e1434 = global.member_5[3u];
    phi_40581_ = 1f;
    phi_40518_ = _e1041;
    if ((_e1434 > 0.5f) && _e1431) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1440 = global.member_21[0u];
                let _e1441 = i32(_e1440);
                let _e1443 = global.member_20;
                let _e1448 = global.member_20[3u];
                let _e1449 = (dot(_e1443.xyz, _e1421) + _e1448);
                phi_39770_ = 0i;
                loop {
                    let _e1451 = phi_39770_;
                    local_52 = _e1451;
                    local_53 = _e1451;
                    local_54 = _e1451;
                    local_55 = _e1451;
                    local_56 = _e1451;
                    local_57 = _e1451;
                    local_58 = _e1451;
                    local_63 = _e1451;
                    local_64 = _e1451;
                    local_65 = _e1451;
                    let _e1453 = (_e1451 < (_e1441 - 1i));
                    phi_9193_ = _e1453;
                    if _e1453 {
                        let _e1456 = global.member_16[_e1451];
                        phi_9193_ = (_e1449 > _e1456);
                    }
                    let _e1459 = phi_9193_;
                    if _e1459 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_39770_ = (_e1451 + 1i);
                    }
                }
                let _e1463 = local_52;
                let _e1465 = global.member_16[_e1463];
                if (_e1449 > _e1465) {
                    phi_39848_ = vec3<f32>(1f, 1f, 1f);
                    phi_39847_ = 1f;
                    break;
                }
                let _e1467 = dot(_e1428, _e1417);
                let _e1471 = sqrt(max((1f - (_e1467 * _e1467)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1475 = global.member_25[2u];
                        let _e1476 = (_e1475 <= 0f);
                        local_59 = _e1475;
                        local_66 = _e1476;
                        local_67 = _e1475;
                        if _e1476 {
                            let _e1479 = global.member_22[2u];
                            phi_39772_ = _e1479;
                            break;
                        }
                        let _e1482 = global.member_14[0i];
                        let _e1485 = local_53;
                        let _e1487 = global.member_14[_e1485];
                        let _e1507 = global.member_25[3u];
                        phi_39772_ = max((_e1507 * (length(vec3<f32>(_e1487[0].x, _e1487[1].x, _e1487[2].x)) / length(vec3<f32>(_e1482[0].x, _e1482[1].x, _e1482[2].x)))), min(_e1507, 1f));
                        break;
                    }
                }
                let _e1512 = phi_39772_;
                let _e1515 = local_54;
                let _e1517 = global.member_18[_e1515];
                let _e1522 = (_e1421 + (_e1428 * (_e1517 * (1f + (_e1512 * _e1471)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1526 = local_55;
                        let _e1528 = global.member_14[_e1526];
                        let _e1533 = (_e1528 * vec4<f32>(_e1522.x, _e1522.y, _e1522.z, 1f));
                        let _e1535 = (_e1533.x < 0f);
                        phi_9383_ = _e1535;
                        if !(_e1535) {
                            phi_9383_ = (_e1533.x > 1f);
                        }
                        let _e1539 = phi_9383_;
                        phi_9390_ = _e1539;
                        if !(_e1539) {
                            phi_9390_ = (_e1533.y < 0f);
                        }
                        let _e1544 = phi_9390_;
                        phi_9397_ = _e1544;
                        if !(_e1544) {
                            phi_9397_ = (_e1533.y > 1f);
                        }
                        let _e1549 = phi_9397_;
                        if _e1549 {
                            phi_39790_ = 1f;
                            break;
                        }
                        let _e1551 = local_56;
                        let _e1555 = local_57;
                        let _e1561 = global.member_23;
                        let _e1562 = _e1561.xy;
                        let _e1563 = (vec2<f32>(f32((_e1551 & 1i)), f32((_e1555 >> bitcast<u32>(1i)))) * _e1562);
                        let _e1568 = local_58;
                        let _e1570 = global.member_19[_e1568];
                        let _e1571 = (min(_e1533.z, 1f) - _e1570);
                        let _e1574 = (_e1563 + (_e1533.xy * _e1562));
                        let _e1576 = global.member_22;
                        let _e1577 = _e1576.xy;
                        let _e1578 = (_e1577 * 0.5f);
                        let _e1579 = (_e1563 + _e1578);
                        let _e1581 = ((_e1563 + _e1562) - _e1578);
                        let _e1586 = vec4<f32>(_e1579.x, _e1579.y, _e1581.x, _e1581.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1589 = local_59;
                                let _e1590 = i32(_e1589);
                                if (_e1590 > 0i) {
                                    let _e1593 = global_3;
                                    let _e1599 = (fract((52.982918f * fract(dot(_e1593.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_39789_ = vec2<f32>(cos(_e1599), sin(_e1599));
                                    phi_39787_ = 0f;
                                    phi_39786_ = 0f;
                                    phi_39785_ = 0i;
                                    loop {
                                        let _e1606 = phi_39789_;
                                        let _e1608 = phi_39787_;
                                        let _e1610 = phi_39786_;
                                        let _e1612 = phi_39785_;
                                        local_60 = _e1610;
                                        local_61 = _e1608;
                                        if (_e1612 < _e1590) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1616 = ((f32(_e1612) + 0.5f) * (1f / f32(_e1590)));
                                            let _e1620 = (1f - (0.5f * _e1616));
                                            let _e1625 = clamp((_e1574 + ((_e1606 * sqrt(_e1616)) * (_e1577 * _e1512))), _e1586.xy, _e1586.zw);
                                            let _e1630 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1625.x, _e1625.y, _e1571).xy, _e1571);
                                            phi_39789_ = vec2<f32>(((_e1606.x * -0.7373688f) - (_e1606.y * 0.6754903f)), ((_e1606.x * 0.6754903f) + (_e1606.y * -0.7373688f)));
                                            phi_39787_ = (_e1608 + _e1620);
                                            phi_39786_ = (_e1610 + (_e1620 * _e1630));
                                            phi_39785_ = (_e1612 + 1i);
                                        }
                                    }
                                    let _e1645 = local_60;
                                    let _e1647 = local_61;
                                    phi_39788_ = (_e1645 / _e1647);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1652 = global.member_22[2u];
                                        let _e1653 = i32(_e1652);
                                        if (_e1653 <= 0i) {
                                            let _e1657 = clamp(_e1574, _e1586.xy, _e1586.zw);
                                            let _e1662 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1657.x, _e1657.y, _e1571).xy, _e1571);
                                            phi_39784_ = _e1662;
                                            break;
                                        }
                                        let _e1664 = ((_e1574 / _e1577) + vec2<f32>(0.5f, 0.5f));
                                        let _e1665 = floor(_e1664);
                                        let _e1666 = (_e1664 - _e1665);
                                        let _e1668 = (_e1653 == 1i);
                                        if _e1668 {
                                            let _e1669 = (_e1666 * 2f);
                                            local_47[0i] = (vec2<f32>(3f, 3f) - _e1669);
                                            local_47[1i] = (vec2<f32>(1f, 1f) + _e1669);
                                            let _e1675 = local_47[0i];
                                            local_48[0i] = (((vec2<f32>(2f, 2f) - _e1666) / _e1675) - vec2<f32>(1f, 1f));
                                            let _e1679 = local_47[1i];
                                            local_48[1i] = ((_e1666 / _e1679) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1683 = (_e1666 * 3f);
                                            local_47[0i] = (vec2<f32>(4f, 4f) - _e1683);
                                            local_47[1i] = vec2<f32>(7f, 7f);
                                            local_47[2i] = (vec2<f32>(1f, 1f) + _e1683);
                                            let _e1691 = local_47[0i];
                                            local_48[0i] = (((vec2<f32>(3f, 3f) - (_e1666 * 2f)) / _e1691) - vec2<f32>(2f, 2f));
                                            let _e1696 = local_47[1i];
                                            local_48[1i] = ((vec2<f32>(3f, 3f) + _e1666) / _e1696);
                                            let _e1699 = local_47[2i];
                                            local_48[2i] = ((_e1666 / _e1699) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1704 = select(3i, 2i, _e1668);
                                        phi_39777_ = 0f;
                                        phi_39774_ = 0i;
                                        loop {
                                            let _e1706 = phi_39777_;
                                            let _e1708 = phi_39774_;
                                            local_62 = _e1706;
                                            if (_e1708 < _e1704) {
                                                phi_39783_ = _e1706;
                                                phi_39780_ = 0i;
                                                loop {
                                                    let _e1711 = phi_39783_;
                                                    let _e1713 = phi_39780_;
                                                    local_133 = _e1711;
                                                    if (_e1713 < _e1704) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1717 = local_48[_e1713][0u];
                                                        let _e1720 = local_48[_e1708][1u];
                                                        let _e1726 = clamp((_e1577 * ((_e1665 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1717, _e1720))), _e1586.xy, _e1586.zw);
                                                        let _e1729 = local_47[_e1713][0u];
                                                        let _e1732 = local_47[_e1708][1u];
                                                        let _e1738 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1726.x, _e1726.y, _e1571).xy, _e1571);
                                                        phi_39783_ = (_e1711 + ((_e1729 * _e1732) * _e1738));
                                                        phi_39780_ = (_e1713 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e14839 = local_133;
                                                phi_39777_ = _e14839;
                                                phi_39774_ = (_e1708 + 1i);
                                            }
                                        }
                                        let _e1744 = local_62;
                                        phi_39784_ = (_e1744 * select(0.0069444445f, 0.0625f, _e1668));
                                        break;
                                    }
                                }
                                let _e1747 = phi_39784_;
                                phi_39788_ = _e1747;
                                break;
                            }
                        }
                        let _e1749 = phi_39788_;
                        phi_39790_ = _e1749;
                        break;
                    }
                }
                let _e1751 = phi_39790_;
                local_49 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1753 = local_63;
                let _e1755 = local_49[_e1753];
                let _e1758 = local_64;
                let _e1760 = global.member_17[_e1758];
                phi_39845_ = _e1751;
                phi_39842_ = _e1755;
                if (_e1449 > _e1760) {
                    let _e1764 = ((_e1449 - _e1760) / (_e1465 - _e1760));
                    let _e1766 = local_65;
                    let _e1767 = (_e1766 + 1i);
                    if (_e1767 < _e1441) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1771 = local_66;
                                if _e1771 {
                                    let _e1774 = global.member_22[2u];
                                    phi_39801_ = _e1774;
                                    break;
                                }
                                let _e1777 = global.member_14[0i];
                                let _e1780 = global.member_14[_e1767];
                                let _e1800 = global.member_25[3u];
                                phi_39801_ = max((_e1800 * (length(vec3<f32>(_e1780[0].x, _e1780[1].x, _e1780[2].x)) / length(vec3<f32>(_e1777[0].x, _e1777[1].x, _e1777[2].x)))), min(_e1800, 1f));
                                break;
                            }
                        }
                        let _e1805 = phi_39801_;
                        let _e1808 = global.member_18[_e1767];
                        let _e1813 = (_e1421 + (_e1428 * (_e1808 * (1f + (_e1805 * _e1471)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1817 = global.member_14[_e1767];
                                let _e1822 = (_e1817 * vec4<f32>(_e1813.x, _e1813.y, _e1813.z, 1f));
                                let _e1824 = (_e1822.x < 0f);
                                phi_9862_ = _e1824;
                                if !(_e1824) {
                                    phi_9862_ = (_e1822.x > 1f);
                                }
                                let _e1828 = phi_9862_;
                                phi_9869_ = _e1828;
                                if !(_e1828) {
                                    phi_9869_ = (_e1822.y < 0f);
                                }
                                let _e1833 = phi_9869_;
                                phi_9876_ = _e1833;
                                if !(_e1833) {
                                    phi_9876_ = (_e1822.y > 1f);
                                }
                                let _e1838 = phi_9876_;
                                if _e1838 {
                                    phi_39820_ = 1f;
                                    break;
                                }
                                let _e1846 = global.member_23;
                                let _e1847 = _e1846.xy;
                                let _e1848 = (vec2<f32>(f32((_e1767 & 1i)), f32((_e1767 >> bitcast<u32>(1i)))) * _e1847);
                                let _e1853 = global.member_19[_e1767];
                                let _e1854 = (min(_e1822.z, 1f) - _e1853);
                                let _e1857 = (_e1848 + (_e1822.xy * _e1847));
                                let _e1859 = global.member_22;
                                let _e1860 = _e1859.xy;
                                let _e1861 = (_e1860 * 0.5f);
                                let _e1862 = (_e1848 + _e1861);
                                let _e1864 = ((_e1848 + _e1847) - _e1861);
                                let _e1869 = vec4<f32>(_e1862.x, _e1862.y, _e1864.x, _e1864.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1872 = local_67;
                                        let _e1873 = i32(_e1872);
                                        if (_e1873 > 0i) {
                                            let _e1876 = global_3;
                                            let _e1882 = (fract((52.982918f * fract(dot(_e1876.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_39819_ = vec2<f32>(cos(_e1882), sin(_e1882));
                                            phi_39817_ = 0f;
                                            phi_39816_ = 0f;
                                            phi_39815_ = 0i;
                                            loop {
                                                let _e1889 = phi_39819_;
                                                let _e1891 = phi_39817_;
                                                let _e1893 = phi_39816_;
                                                let _e1895 = phi_39815_;
                                                local_68 = _e1893;
                                                local_69 = _e1891;
                                                if (_e1895 < _e1873) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1899 = ((f32(_e1895) + 0.5f) * (1f / f32(_e1873)));
                                                    let _e1903 = (1f - (0.5f * _e1899));
                                                    let _e1908 = clamp((_e1857 + ((_e1889 * sqrt(_e1899)) * (_e1860 * _e1805))), _e1869.xy, _e1869.zw);
                                                    let _e1913 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1908.x, _e1908.y, _e1854).xy, _e1854);
                                                    phi_39819_ = vec2<f32>(((_e1889.x * -0.7373688f) - (_e1889.y * 0.6754903f)), ((_e1889.x * 0.6754903f) + (_e1889.y * -0.7373688f)));
                                                    phi_39817_ = (_e1891 + _e1903);
                                                    phi_39816_ = (_e1893 + (_e1903 * _e1913));
                                                    phi_39815_ = (_e1895 + 1i);
                                                }
                                            }
                                            let _e1928 = local_68;
                                            let _e1930 = local_69;
                                            phi_39818_ = (_e1928 / _e1930);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1935 = global.member_22[2u];
                                                let _e1936 = i32(_e1935);
                                                if (_e1936 <= 0i) {
                                                    let _e1940 = clamp(_e1857, _e1869.xy, _e1869.zw);
                                                    let _e1945 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1940.x, _e1940.y, _e1854).xy, _e1854);
                                                    phi_39814_ = _e1945;
                                                    break;
                                                }
                                                let _e1947 = ((_e1857 / _e1860) + vec2<f32>(0.5f, 0.5f));
                                                let _e1948 = floor(_e1947);
                                                let _e1949 = (_e1947 - _e1948);
                                                let _e1951 = (_e1936 == 1i);
                                                if _e1951 {
                                                    let _e1952 = (_e1949 * 2f);
                                                    local_45[0i] = (vec2<f32>(3f, 3f) - _e1952);
                                                    local_45[1i] = (vec2<f32>(1f, 1f) + _e1952);
                                                    let _e1958 = local_45[0i];
                                                    local_46[0i] = (((vec2<f32>(2f, 2f) - _e1949) / _e1958) - vec2<f32>(1f, 1f));
                                                    let _e1962 = local_45[1i];
                                                    local_46[1i] = ((_e1949 / _e1962) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1966 = (_e1949 * 3f);
                                                    local_45[0i] = (vec2<f32>(4f, 4f) - _e1966);
                                                    local_45[1i] = vec2<f32>(7f, 7f);
                                                    local_45[2i] = (vec2<f32>(1f, 1f) + _e1966);
                                                    let _e1974 = local_45[0i];
                                                    local_46[0i] = (((vec2<f32>(3f, 3f) - (_e1949 * 2f)) / _e1974) - vec2<f32>(2f, 2f));
                                                    let _e1979 = local_45[1i];
                                                    local_46[1i] = ((vec2<f32>(3f, 3f) + _e1949) / _e1979);
                                                    let _e1982 = local_45[2i];
                                                    local_46[2i] = ((_e1949 / _e1982) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1987 = select(3i, 2i, _e1951);
                                                phi_39807_ = 0f;
                                                phi_39804_ = 0i;
                                                loop {
                                                    let _e1989 = phi_39807_;
                                                    let _e1991 = phi_39804_;
                                                    local_70 = _e1989;
                                                    if (_e1991 < _e1987) {
                                                        phi_39813_ = _e1989;
                                                        phi_39810_ = 0i;
                                                        loop {
                                                            let _e1994 = phi_39813_;
                                                            let _e1996 = phi_39810_;
                                                            local_134 = _e1994;
                                                            if (_e1996 < _e1987) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2000 = local_46[_e1996][0u];
                                                                let _e2003 = local_46[_e1991][1u];
                                                                let _e2009 = clamp((_e1860 * ((_e1948 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2000, _e2003))), _e1869.xy, _e1869.zw);
                                                                let _e2012 = local_45[_e1996][0u];
                                                                let _e2015 = local_45[_e1991][1u];
                                                                let _e2021 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2009.x, _e2009.y, _e1854).xy, _e1854);
                                                                phi_39813_ = (_e1994 + ((_e2012 * _e2015) * _e2021));
                                                                phi_39810_ = (_e1996 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e14864 = local_134;
                                                        phi_39807_ = _e14864;
                                                        phi_39804_ = (_e1991 + 1i);
                                                    }
                                                }
                                                let _e2027 = local_70;
                                                phi_39814_ = (_e2027 * select(0.0069444445f, 0.0625f, _e1951));
                                                break;
                                            }
                                        }
                                        let _e2030 = phi_39814_;
                                        phi_39818_ = _e2030;
                                        break;
                                    }
                                }
                                let _e2032 = phi_39818_;
                                phi_39820_ = _e2032;
                                break;
                            }
                        }
                        let _e2034 = phi_39820_;
                        local_50 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2037 = local_50[_e1767];
                        phi_39846_ = mix(_e1751, _e2034, _e1764);
                        phi_39843_ = mix(_e1755, _e2037, vec3(_e1764));
                    } else {
                        phi_39846_ = mix(_e1751, 1f, _e1764);
                        phi_39843_ = _e1755;
                    }
                    let _e2042 = phi_39846_;
                    let _e2044 = phi_39843_;
                    phi_39845_ = _e2042;
                    phi_39842_ = _e2044;
                }
                let _e2046 = phi_39845_;
                let _e2048 = phi_39842_;
                let _e2051 = global.member_22[3u];
                phi_39848_ = select(vec3<f32>(1f, 1f, 1f), _e2048, vec3((_e2051 > 0.5f)));
                phi_39847_ = _e2046;
                break;
            }
        }
        let _e2056 = phi_39848_;
        let _e2058 = phi_39847_;
        phi_40581_ = _e2058;
        phi_40518_ = (_e1041 * _e2056);
    }
    let _e2061 = phi_40581_;
    let _e2063 = phi_40518_;
    let _e2065 = global.member_5;
    let _e2069 = global.member_4[3u];
    let _e2070 = (_e2065.xyz * _e2069);
    if (_e1046 > 0.5f) {
        phi_40235_ = 1f;
    } else {
        let _e2074 = global_9.member_4[3u];
        if _e448 {
            phi_40146_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e598.x > 0f) {
                let _e2079 = textureSampleGrad(global_28, global_6, _e596, _e594.xy, _e594.zw);
                phi_40146_ = (_e2079 * _e598.x);
            }
            let _e2082 = phi_40146_;
            phi_40232_ = _e2082;
            if (_e598.y > 0f) {
                let _e2087 = textureSampleGrad(global_28, global_6, _e592, _e590.xy, _e590.zw);
                phi_40232_ = (_e2082 + (_e2087 * _e598.y));
            }
            let _e2091 = phi_40232_;
            phi_40233_ = _e2091;
            if (_e598.z > 0f) {
                let _e2096 = textureSampleGrad(global_28, global_6, _e588, _e586.xy, _e586.zw);
                phi_40233_ = (_e2091 + (_e2096 * _e598.z));
            }
            let _e2100 = phi_40233_;
            phi_40234_ = _e2100;
        } else {
            let _e2101 = textureSample(global_28, global_6, _e444);
            phi_40234_ = _e2101;
        }
        let _e2103 = phi_40234_;
        phi_40235_ = (1f + (_e2074 * (_e2103.x - 1f)));
    }
    let _e2109 = phi_40235_;
    phi_40333_ = _e2109;
    if _e1047 {
        let _e2112 = global_9.member_4[3u];
        if _e448 {
            phi_40260_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e598.x > 0f) {
                let _e2117 = textureSampleGrad(global_30, global_6, _e596, _e594.xy, _e594.zw);
                phi_40260_ = (_e2117 * _e598.x);
            }
            let _e2120 = phi_40260_;
            phi_40272_ = _e2120;
            if (_e598.y > 0f) {
                let _e2125 = textureSampleGrad(global_30, global_6, _e592, _e590.xy, _e590.zw);
                phi_40272_ = (_e2120 + (_e2125 * _e598.y));
            }
            let _e2129 = phi_40272_;
            phi_40273_ = _e2129;
            if (_e598.z > 0f) {
                let _e2134 = textureSampleGrad(global_30, global_6, _e588, _e586.xy, _e586.zw);
                phi_40273_ = (_e2129 + (_e2134 * _e598.z));
            }
            let _e2138 = phi_40273_;
            phi_40274_ = _e2138;
        } else {
            let _e2139 = textureSample(global_30, global_6, _e444);
            phi_40274_ = _e2139;
        }
        let _e2141 = phi_40274_;
        phi_40333_ = ((1f + (_e2112 * (_e2141.x - 1f))) * _e1090.w);
    }
    let _e2149 = phi_40333_;
    let _e2151 = global_11[3u];
    let _e2152 = abs(_e2151);
    phi_40595_ = _e2149;
    if (_e2152 > 0f) {
        phi_40595_ = (_e2149 * min(_e2152, 1f));
    }
    let _e2157 = phi_40595_;
    if !(_e1398) {
        let _e2159 = dot(_e1413, _e1417);
        let _e2166 = global_9.member_1[3u];
        let _e2170 = global_9.member_1[2u];
        let _e2177 = global.member_29[0u];
        let _e2178 = (_e2177 > 0.5f);
        if _e2178 {
            let _e2180 = global.member_29;
            let _e2187 = ((_e2180.z * _e1413.x) - (_e2180.w * _e1413.z));
            let _e2191 = ((_e2180.w * _e1413.x) + (_e2180.z * _e1413.z));
            let _e2195 = (1.092548f * _e2187);
            local_44 = array<f32, 9>(0.282095f, (0.488603f * _e1413.y), (0.488603f * _e2191), (0.488603f * _e2187), (_e2195 * _e1413.y), ((1.092548f * _e1413.y) * _e2191), (0.315392f * (((3f * _e2191) * _e2191) - 1f)), (_e2195 * _e2191), (0.546274f * ((_e2187 * _e2187) - (_e1413.y * _e1413.y))));
            phi_41696_ = vec3<f32>(0f, 0f, 0f);
            phi_41695_ = 0i;
            loop {
                let _e2210 = phi_41696_;
                let _e2212 = phi_41695_;
                local_71 = _e2210;
                if (_e2212 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2216 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2212, 0i)), 0i);
                    let _e2219 = local_44[_e2212];
                    phi_41696_ = (_e2210 + (_e2216.xyz * _e2219));
                    phi_41695_ = (_e2212 + 1i);
                }
            }
            let _e2224 = local_71;
            let _e2228 = global.member_29[1u];
            phi_41697_ = (max(_e2224, vec3<f32>(0f, 0f, 0f)) * _e2228);
        } else {
            let _e2231 = global.member_9;
            let _e2234 = global.member_8;
            let _e2243 = global.member_8[3u];
            phi_41697_ = (mix(_e2231.xyz, _e2234.xyz, vec3(((_e1413.y * 0.5f) + 0.5f))) * _e2243);
        }
        let _e2246 = phi_41697_;
        let _e2252 = ((_e2063 * ((_e2246 * _e2157) + ((_e2070 * max(_e2159, 0f)) * _e2061))) + ((_e2070 * ((pow(max(dot(_e1413, _e1425), 0f), _e2166) * _e2170) * step(0f, _e2159))) * _e2061));
        let _e2255 = global.member_34[1u];
        phi_41724_ = _e2252;
        if (_e2255 > 0.5f) {
            if _e2178 {
                let _e2258 = global.member_29;
                let _e2265 = ((_e2258.z * _e1413.x) - (_e2258.w * _e1413.z));
                let _e2269 = ((_e2258.w * _e1413.x) + (_e2258.z * _e1413.z));
                let _e2273 = (1.092548f * _e2265);
                local_43 = array<f32, 9>(0.282095f, (0.488603f * _e1413.y), (0.488603f * _e2269), (0.488603f * _e2265), (_e2273 * _e1413.y), ((1.092548f * _e1413.y) * _e2269), (0.315392f * (((3f * _e2269) * _e2269) - 1f)), (_e2273 * _e2269), (0.546274f * ((_e2265 * _e2265) - (_e1413.y * _e1413.y))));
                phi_41707_ = vec3<f32>(0f, 0f, 0f);
                phi_41706_ = 0i;
                loop {
                    let _e2288 = phi_41707_;
                    let _e2290 = phi_41706_;
                    local_72 = _e2288;
                    if (_e2290 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2294 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2290, 0i)), 0i);
                        let _e2297 = local_43[_e2290];
                        phi_41707_ = (_e2288 + (_e2294.xyz * _e2297));
                        phi_41706_ = (_e2290 + 1i);
                    }
                }
                let _e2302 = local_72;
                let _e2306 = global.member_29[1u];
                phi_41708_ = (max(_e2302, vec3<f32>(0f, 0f, 0f)) * _e2306);
            } else {
                let _e2309 = global.member_9;
                let _e2312 = global.member_8;
                let _e2321 = global.member_8[3u];
                phi_41708_ = (mix(_e2309.xyz, _e2312.xyz, vec3(((_e1413.y * 0.5f) + 0.5f))) * _e2321);
            }
            let _e2324 = phi_41708_;
            let _e2328 = global.member_34[0u];
            phi_41714_ = _e2324;
            phi_41713_ = 0i;
            loop {
                let _e2331 = phi_41714_;
                let _e2333 = phi_41713_;
                local_73 = _e2331;
                if (_e2333 < i32(_e2255)) {
                    let _e2336 = (8i * (i32(_e2328) + _e2333));
                    let _e2340 = global_4.member[(_e2336 + 3i)];
                    let _e2341 = bitcast<vec4<f32>>(_e2340);
                    let _e2344 = global_4.member[_e2336];
                    let _e2345 = bitcast<vec4<f32>>(_e2344);
                    let _e2349 = global_4.member[(_e2336 + 1i)];
                    let _e2350 = bitcast<vec4<f32>>(_e2349);
                    let _e2354 = global_4.member[(_e2336 + 2i)];
                    let _e2355 = bitcast<vec4<f32>>(_e2354);
                    let _e2356 = _e2345.xyz;
                    let _e2360 = _e2350.xyz;
                    let _e2364 = _e2355.xyz;
                    let _e2368 = vec3<f32>((dot(_e2356, _e1421) + _e2345.w), (dot(_e2360, _e1421) + _e2350.w), (dot(_e2364, _e1421) + _e2355.w));
                    let _e2369 = _e2341.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2373 = (_e2369 - abs(_e2368));
                            let _e2378 = min(_e2373.x, min(_e2373.y, _e2373.z));
                            if (_e2378 <= 0f) {
                                phi_42810_ = 0f;
                                break;
                            }
                            if (_e2341.w <= 0f) {
                                phi_42810_ = 1f;
                                break;
                            }
                            let _e2382 = min((_e2378 / _e2341.w), 1f);
                            phi_42810_ = ((_e2382 * _e2382) * (3f - (2f * _e2382)));
                            break;
                        }
                    }
                    let _e2388 = phi_42810_;
                    if (_e2388 <= 0f) {
                        phi_42964_ = _e2331;
                        continue;
                    }
                    let _e2393 = global_4.member[(_e2336 + 4i)];
                    let _e2395 = bitcast<vec4<f32>>(_e2393).xyz;
                    let _e2399 = global_4.member[(_e2336 + 5i)];
                    let _e2400 = bitcast<vec4<f32>>(_e2399);
                    let _e2405 = global_4.member[(_e2336 + 6i)][0u];
                    let _e2406 = bitcast<i32>(_e2405);
                    let _e2407 = dot(_e2356, _e1413);
                    let _e2408 = dot(_e2360, _e1413);
                    let _e2409 = dot(_e2364, _e1413);
                    let _e2410 = vec3<f32>(_e2407, _e2408, _e2409);
                    let _e2416 = ((_e1421 + (_e1413 * _e2400.x)) + (_e1423 * _e2400.y));
                    let _e2431 = clamp(((((vec3<f32>((dot(_e2356, _e2416) + _e2345.w), (dot(_e2360, _e2416) + _e2350.w), (dot(_e2364, _e2416) + _e2355.w)) + _e2369) / max((_e2369 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2395) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2395 - vec3<f32>(1f, 1f, 1f)));
                    let _e2432 = vec3<i32>(_e2395);
                    let _e2436 = min(vec3<i32>(_e2431), max((_e2432 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2438 = (_e2431 - vec3<f32>(_e2436));
                    let _e2439 = (0.488603f * _e2408);
                    let _e2440 = (0.488603f * _e2409);
                    let _e2441 = (0.488603f * _e2407);
                    let _e2442 = (1.092548f * _e2407);
                    let _e2443 = (_e2442 * _e2408);
                    let _e2445 = ((1.092548f * _e2408) * _e2409);
                    let _e2449 = (0.315392f * (((3f * _e2409) * _e2409) - 1f));
                    let _e2450 = (_e2442 * _e2409);
                    let _e2454 = (0.546274f * ((_e2407 * _e2407) - (_e2408 * _e2408)));
                    let _e2455 = (_e2432 - vec3<i32>(1i, 1i, 1i));
                    let _e2456 = min(_e2436, _e2455);
                    let _e2467 = (_e2406 + ((_e2456.x + (_e2432.x * (_e2456.y + (_e2432.y * _e2456.z)))) * 4i));
                    let _e2468 = (vec3<f32>(1f, 1f, 1f) - _e2438);
                    let _e2475 = ((((((vec3<f32>(_e2456) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2395) * _e2369) * 2f) - _e2369) - _e2368);
                    let _e2481 = (dot((_e2475 * inverseSqrt(max(dot(_e2475, _e2475), 0.0000000001f))), _e2410) + 1f);
                    let _e2484 = (_e2468.x * _e2468.y);
                    let _e2491 = (_e2467 + 3i);
                    let _e2495 = global_4.member[_e2491][1u];
                    let _e2500 = (((_e2484 * _e2468.z) * ((0.25f * (_e2481 * _e2481)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2495).y > 0.5f)));
                    let _e2503 = global_4.member[_e2467];
                    let _e2507 = global_4.member[(_e2467 + 1i)];
                    let _e2511 = global_4.member[(_e2467 + 2i)];
                    let _e2514 = global_4.member[_e2491];
                    let _e2516 = unpack2x16float(_e2503.x);
                    let _e2518 = unpack2x16float(_e2503.y);
                    let _e2520 = unpack2x16float(_e2503.z);
                    let _e2522 = unpack2x16float(_e2503.w);
                    let _e2524 = unpack2x16float(_e2507.x);
                    let _e2526 = unpack2x16float(_e2507.y);
                    let _e2528 = unpack2x16float(_e2507.z);
                    let _e2530 = unpack2x16float(_e2507.w);
                    let _e2532 = unpack2x16float(_e2511.x);
                    let _e2534 = unpack2x16float(_e2511.y);
                    let _e2536 = unpack2x16float(_e2511.z);
                    let _e2538 = unpack2x16float(_e2511.w);
                    let _e2540 = unpack2x16float(_e2514.x);
                    let _e2596 = ((((((((((vec3<f32>(_e2516.x, _e2516.y, _e2518.x) * 0.282095f) + (vec3<f32>(_e2518.y, _e2520.x, _e2520.y) * _e2439)) + (vec3<f32>(_e2522.x, _e2522.y, _e2524.x) * _e2440)) + (vec3<f32>(_e2524.y, _e2526.x, _e2526.y) * _e2441)) + (vec3<f32>(_e2528.x, _e2528.y, _e2530.x) * _e2443)) + (vec3<f32>(_e2530.y, _e2532.x, _e2532.y) * _e2445)) + (vec3<f32>(_e2534.x, _e2534.y, _e2536.x) * _e2449)) + (vec3<f32>(_e2536.y, _e2538.x, _e2538.y) * _e2450)) + (vec3<f32>(_e2540.x, _e2540.y, unpack2x16float(_e2514.y).x) * _e2454)) * _e2500);
                    let _e2602 = min((_e2436 + vec3<i32>(1i, 0i, 0i)), _e2455);
                    let _e2611 = (_e2406 + ((_e2602.x + (_e2432.x * (_e2602.y + (_e2432.y * _e2602.z)))) * 4i));
                    let _e2618 = ((((((vec3<f32>(_e2602) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2395) * _e2369) * 2f) - _e2369) - _e2368);
                    let _e2624 = (dot((_e2618 * inverseSqrt(max(dot(_e2618, _e2618), 0.0000000001f))), _e2410) + 1f);
                    let _e2626 = (_e2438.x * _e2468.y);
                    let _e2632 = (_e2611 + 3i);
                    let _e2636 = global_4.member[_e2632][1u];
                    let _e2641 = (((_e2626 * _e2468.z) * ((0.25f * (_e2624 * _e2624)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2636).y > 0.5f)));
                    let _e2644 = global_4.member[_e2611];
                    let _e2648 = global_4.member[(_e2611 + 1i)];
                    let _e2652 = global_4.member[(_e2611 + 2i)];
                    let _e2655 = global_4.member[_e2632];
                    let _e2657 = unpack2x16float(_e2644.x);
                    let _e2659 = unpack2x16float(_e2644.y);
                    let _e2661 = unpack2x16float(_e2644.z);
                    let _e2663 = unpack2x16float(_e2644.w);
                    let _e2665 = unpack2x16float(_e2648.x);
                    let _e2667 = unpack2x16float(_e2648.y);
                    let _e2669 = unpack2x16float(_e2648.z);
                    let _e2671 = unpack2x16float(_e2648.w);
                    let _e2673 = unpack2x16float(_e2652.x);
                    let _e2675 = unpack2x16float(_e2652.y);
                    let _e2677 = unpack2x16float(_e2652.z);
                    let _e2679 = unpack2x16float(_e2652.w);
                    let _e2681 = unpack2x16float(_e2655.x);
                    let _e2737 = ((((((((((vec3<f32>(_e2657.x, _e2657.y, _e2659.x) * 0.282095f) + (vec3<f32>(_e2659.y, _e2661.x, _e2661.y) * _e2439)) + (vec3<f32>(_e2663.x, _e2663.y, _e2665.x) * _e2440)) + (vec3<f32>(_e2665.y, _e2667.x, _e2667.y) * _e2441)) + (vec3<f32>(_e2669.x, _e2669.y, _e2671.x) * _e2443)) + (vec3<f32>(_e2671.y, _e2673.x, _e2673.y) * _e2445)) + (vec3<f32>(_e2675.x, _e2675.y, _e2677.x) * _e2449)) + (vec3<f32>(_e2677.y, _e2679.x, _e2679.y) * _e2450)) + (vec3<f32>(_e2681.x, _e2681.y, unpack2x16float(_e2655.y).x) * _e2454)) * _e2641);
                    let _e2744 = min((_e2436 + vec3<i32>(0i, 1i, 0i)), _e2455);
                    let _e2753 = (_e2406 + ((_e2744.x + (_e2432.x * (_e2744.y + (_e2432.y * _e2744.z)))) * 4i));
                    let _e2760 = ((((((vec3<f32>(_e2744) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2395) * _e2369) * 2f) - _e2369) - _e2368);
                    let _e2766 = (dot((_e2760 * inverseSqrt(max(dot(_e2760, _e2760), 0.0000000001f))), _e2410) + 1f);
                    let _e2768 = (_e2468.x * _e2438.y);
                    let _e2774 = (_e2753 + 3i);
                    let _e2778 = global_4.member[_e2774][1u];
                    let _e2783 = (((_e2768 * _e2468.z) * ((0.25f * (_e2766 * _e2766)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2778).y > 0.5f)));
                    let _e2786 = global_4.member[_e2753];
                    let _e2790 = global_4.member[(_e2753 + 1i)];
                    let _e2794 = global_4.member[(_e2753 + 2i)];
                    let _e2797 = global_4.member[_e2774];
                    let _e2799 = unpack2x16float(_e2786.x);
                    let _e2801 = unpack2x16float(_e2786.y);
                    let _e2803 = unpack2x16float(_e2786.z);
                    let _e2805 = unpack2x16float(_e2786.w);
                    let _e2807 = unpack2x16float(_e2790.x);
                    let _e2809 = unpack2x16float(_e2790.y);
                    let _e2811 = unpack2x16float(_e2790.z);
                    let _e2813 = unpack2x16float(_e2790.w);
                    let _e2815 = unpack2x16float(_e2794.x);
                    let _e2817 = unpack2x16float(_e2794.y);
                    let _e2819 = unpack2x16float(_e2794.z);
                    let _e2821 = unpack2x16float(_e2794.w);
                    let _e2823 = unpack2x16float(_e2797.x);
                    let _e2879 = ((((((((((vec3<f32>(_e2799.x, _e2799.y, _e2801.x) * 0.282095f) + (vec3<f32>(_e2801.y, _e2803.x, _e2803.y) * _e2439)) + (vec3<f32>(_e2805.x, _e2805.y, _e2807.x) * _e2440)) + (vec3<f32>(_e2807.y, _e2809.x, _e2809.y) * _e2441)) + (vec3<f32>(_e2811.x, _e2811.y, _e2813.x) * _e2443)) + (vec3<f32>(_e2813.y, _e2815.x, _e2815.y) * _e2445)) + (vec3<f32>(_e2817.x, _e2817.y, _e2819.x) * _e2449)) + (vec3<f32>(_e2819.y, _e2821.x, _e2821.y) * _e2450)) + (vec3<f32>(_e2823.x, _e2823.y, unpack2x16float(_e2797.y).x) * _e2454)) * _e2783);
                    let _e2886 = min((_e2436 + vec3<i32>(1i, 1i, 0i)), _e2455);
                    let _e2895 = (_e2406 + ((_e2886.x + (_e2432.x * (_e2886.y + (_e2432.y * _e2886.z)))) * 4i));
                    let _e2902 = ((((((vec3<f32>(_e2886) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2395) * _e2369) * 2f) - _e2369) - _e2368);
                    let _e2908 = (dot((_e2902 * inverseSqrt(max(dot(_e2902, _e2902), 0.0000000001f))), _e2410) + 1f);
                    let _e2909 = (_e2438.x * _e2438.y);
                    let _e2915 = (_e2895 + 3i);
                    let _e2919 = global_4.member[_e2915][1u];
                    let _e2924 = (((_e2909 * _e2468.z) * ((0.25f * (_e2908 * _e2908)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2919).y > 0.5f)));
                    let _e2927 = global_4.member[_e2895];
                    let _e2931 = global_4.member[(_e2895 + 1i)];
                    let _e2935 = global_4.member[(_e2895 + 2i)];
                    let _e2938 = global_4.member[_e2915];
                    let _e2940 = unpack2x16float(_e2927.x);
                    let _e2942 = unpack2x16float(_e2927.y);
                    let _e2944 = unpack2x16float(_e2927.z);
                    let _e2946 = unpack2x16float(_e2927.w);
                    let _e2948 = unpack2x16float(_e2931.x);
                    let _e2950 = unpack2x16float(_e2931.y);
                    let _e2952 = unpack2x16float(_e2931.z);
                    let _e2954 = unpack2x16float(_e2931.w);
                    let _e2956 = unpack2x16float(_e2935.x);
                    let _e2958 = unpack2x16float(_e2935.y);
                    let _e2960 = unpack2x16float(_e2935.z);
                    let _e2962 = unpack2x16float(_e2935.w);
                    let _e2964 = unpack2x16float(_e2938.x);
                    let _e3020 = ((((((((((vec3<f32>(_e2940.x, _e2940.y, _e2942.x) * 0.282095f) + (vec3<f32>(_e2942.y, _e2944.x, _e2944.y) * _e2439)) + (vec3<f32>(_e2946.x, _e2946.y, _e2948.x) * _e2440)) + (vec3<f32>(_e2948.y, _e2950.x, _e2950.y) * _e2441)) + (vec3<f32>(_e2952.x, _e2952.y, _e2954.x) * _e2443)) + (vec3<f32>(_e2954.y, _e2956.x, _e2956.y) * _e2445)) + (vec3<f32>(_e2958.x, _e2958.y, _e2960.x) * _e2449)) + (vec3<f32>(_e2960.y, _e2962.x, _e2962.y) * _e2450)) + (vec3<f32>(_e2964.x, _e2964.y, unpack2x16float(_e2938.y).x) * _e2454)) * _e2924);
                    let _e3027 = min((_e2436 + vec3<i32>(0i, 0i, 1i)), _e2455);
                    let _e3036 = (_e2406 + ((_e3027.x + (_e2432.x * (_e3027.y + (_e2432.y * _e3027.z)))) * 4i));
                    let _e3043 = ((((((vec3<f32>(_e3027) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2395) * _e2369) * 2f) - _e2369) - _e2368);
                    let _e3049 = (dot((_e3043 * inverseSqrt(max(dot(_e3043, _e3043), 0.0000000001f))), _e2410) + 1f);
                    let _e3056 = (_e3036 + 3i);
                    let _e3060 = global_4.member[_e3056][1u];
                    let _e3065 = (((_e2484 * _e2438.z) * ((0.25f * (_e3049 * _e3049)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3060).y > 0.5f)));
                    let _e3068 = global_4.member[_e3036];
                    let _e3072 = global_4.member[(_e3036 + 1i)];
                    let _e3076 = global_4.member[(_e3036 + 2i)];
                    let _e3079 = global_4.member[_e3056];
                    let _e3081 = unpack2x16float(_e3068.x);
                    let _e3083 = unpack2x16float(_e3068.y);
                    let _e3085 = unpack2x16float(_e3068.z);
                    let _e3087 = unpack2x16float(_e3068.w);
                    let _e3089 = unpack2x16float(_e3072.x);
                    let _e3091 = unpack2x16float(_e3072.y);
                    let _e3093 = unpack2x16float(_e3072.z);
                    let _e3095 = unpack2x16float(_e3072.w);
                    let _e3097 = unpack2x16float(_e3076.x);
                    let _e3099 = unpack2x16float(_e3076.y);
                    let _e3101 = unpack2x16float(_e3076.z);
                    let _e3103 = unpack2x16float(_e3076.w);
                    let _e3105 = unpack2x16float(_e3079.x);
                    let _e3161 = ((((((((((vec3<f32>(_e3081.x, _e3081.y, _e3083.x) * 0.282095f) + (vec3<f32>(_e3083.y, _e3085.x, _e3085.y) * _e2439)) + (vec3<f32>(_e3087.x, _e3087.y, _e3089.x) * _e2440)) + (vec3<f32>(_e3089.y, _e3091.x, _e3091.y) * _e2441)) + (vec3<f32>(_e3093.x, _e3093.y, _e3095.x) * _e2443)) + (vec3<f32>(_e3095.y, _e3097.x, _e3097.y) * _e2445)) + (vec3<f32>(_e3099.x, _e3099.y, _e3101.x) * _e2449)) + (vec3<f32>(_e3101.y, _e3103.x, _e3103.y) * _e2450)) + (vec3<f32>(_e3105.x, _e3105.y, unpack2x16float(_e3079.y).x) * _e2454)) * _e3065);
                    let _e3168 = min((_e2436 + vec3<i32>(1i, 0i, 1i)), _e2455);
                    let _e3177 = (_e2406 + ((_e3168.x + (_e2432.x * (_e3168.y + (_e2432.y * _e3168.z)))) * 4i));
                    let _e3184 = ((((((vec3<f32>(_e3168) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2395) * _e2369) * 2f) - _e2369) - _e2368);
                    let _e3190 = (dot((_e3184 * inverseSqrt(max(dot(_e3184, _e3184), 0.0000000001f))), _e2410) + 1f);
                    let _e3196 = (_e3177 + 3i);
                    let _e3200 = global_4.member[_e3196][1u];
                    let _e3205 = (((_e2626 * _e2438.z) * ((0.25f * (_e3190 * _e3190)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3200).y > 0.5f)));
                    let _e3208 = global_4.member[_e3177];
                    let _e3212 = global_4.member[(_e3177 + 1i)];
                    let _e3216 = global_4.member[(_e3177 + 2i)];
                    let _e3219 = global_4.member[_e3196];
                    let _e3221 = unpack2x16float(_e3208.x);
                    let _e3223 = unpack2x16float(_e3208.y);
                    let _e3225 = unpack2x16float(_e3208.z);
                    let _e3227 = unpack2x16float(_e3208.w);
                    let _e3229 = unpack2x16float(_e3212.x);
                    let _e3231 = unpack2x16float(_e3212.y);
                    let _e3233 = unpack2x16float(_e3212.z);
                    let _e3235 = unpack2x16float(_e3212.w);
                    let _e3237 = unpack2x16float(_e3216.x);
                    let _e3239 = unpack2x16float(_e3216.y);
                    let _e3241 = unpack2x16float(_e3216.z);
                    let _e3243 = unpack2x16float(_e3216.w);
                    let _e3245 = unpack2x16float(_e3219.x);
                    let _e3301 = ((((((((((vec3<f32>(_e3221.x, _e3221.y, _e3223.x) * 0.282095f) + (vec3<f32>(_e3223.y, _e3225.x, _e3225.y) * _e2439)) + (vec3<f32>(_e3227.x, _e3227.y, _e3229.x) * _e2440)) + (vec3<f32>(_e3229.y, _e3231.x, _e3231.y) * _e2441)) + (vec3<f32>(_e3233.x, _e3233.y, _e3235.x) * _e2443)) + (vec3<f32>(_e3235.y, _e3237.x, _e3237.y) * _e2445)) + (vec3<f32>(_e3239.x, _e3239.y, _e3241.x) * _e2449)) + (vec3<f32>(_e3241.y, _e3243.x, _e3243.y) * _e2450)) + (vec3<f32>(_e3245.x, _e3245.y, unpack2x16float(_e3219.y).x) * _e2454)) * _e3205);
                    let _e3308 = min((_e2436 + vec3<i32>(0i, 1i, 1i)), _e2455);
                    let _e3317 = (_e2406 + ((_e3308.x + (_e2432.x * (_e3308.y + (_e2432.y * _e3308.z)))) * 4i));
                    let _e3324 = ((((((vec3<f32>(_e3308) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2395) * _e2369) * 2f) - _e2369) - _e2368);
                    let _e3330 = (dot((_e3324 * inverseSqrt(max(dot(_e3324, _e3324), 0.0000000001f))), _e2410) + 1f);
                    let _e3336 = (_e3317 + 3i);
                    let _e3340 = global_4.member[_e3336][1u];
                    let _e3345 = (((_e2768 * _e2438.z) * ((0.25f * (_e3330 * _e3330)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3340).y > 0.5f)));
                    let _e3348 = global_4.member[_e3317];
                    let _e3352 = global_4.member[(_e3317 + 1i)];
                    let _e3356 = global_4.member[(_e3317 + 2i)];
                    let _e3359 = global_4.member[_e3336];
                    let _e3361 = unpack2x16float(_e3348.x);
                    let _e3363 = unpack2x16float(_e3348.y);
                    let _e3365 = unpack2x16float(_e3348.z);
                    let _e3367 = unpack2x16float(_e3348.w);
                    let _e3369 = unpack2x16float(_e3352.x);
                    let _e3371 = unpack2x16float(_e3352.y);
                    let _e3373 = unpack2x16float(_e3352.z);
                    let _e3375 = unpack2x16float(_e3352.w);
                    let _e3377 = unpack2x16float(_e3356.x);
                    let _e3379 = unpack2x16float(_e3356.y);
                    let _e3381 = unpack2x16float(_e3356.z);
                    let _e3383 = unpack2x16float(_e3356.w);
                    let _e3385 = unpack2x16float(_e3359.x);
                    let _e3441 = ((((((((((vec3<f32>(_e3361.x, _e3361.y, _e3363.x) * 0.282095f) + (vec3<f32>(_e3363.y, _e3365.x, _e3365.y) * _e2439)) + (vec3<f32>(_e3367.x, _e3367.y, _e3369.x) * _e2440)) + (vec3<f32>(_e3369.y, _e3371.x, _e3371.y) * _e2441)) + (vec3<f32>(_e3373.x, _e3373.y, _e3375.x) * _e2443)) + (vec3<f32>(_e3375.y, _e3377.x, _e3377.y) * _e2445)) + (vec3<f32>(_e3379.x, _e3379.y, _e3381.x) * _e2449)) + (vec3<f32>(_e3381.y, _e3383.x, _e3383.y) * _e2450)) + (vec3<f32>(_e3385.x, _e3385.y, unpack2x16float(_e3359.y).x) * _e2454)) * _e3345);
                    let _e3448 = min((_e2436 + vec3<i32>(1i, 1i, 1i)), _e2455);
                    let _e3457 = (_e2406 + ((_e3448.x + (_e2432.x * (_e3448.y + (_e2432.y * _e3448.z)))) * 4i));
                    let _e3464 = ((((((vec3<f32>(_e3448) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2395) * _e2369) * 2f) - _e2369) - _e2368);
                    let _e3470 = (dot((_e3464 * inverseSqrt(max(dot(_e3464, _e3464), 0.0000000001f))), _e2410) + 1f);
                    let _e3476 = (_e3457 + 3i);
                    let _e3480 = global_4.member[_e3476][1u];
                    let _e3485 = (((_e2909 * _e2438.z) * ((0.25f * (_e3470 * _e3470)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3480).y > 0.5f)));
                    let _e3488 = global_4.member[_e3457];
                    let _e3492 = global_4.member[(_e3457 + 1i)];
                    let _e3496 = global_4.member[(_e3457 + 2i)];
                    let _e3499 = global_4.member[_e3476];
                    let _e3501 = unpack2x16float(_e3488.x);
                    let _e3503 = unpack2x16float(_e3488.y);
                    let _e3505 = unpack2x16float(_e3488.z);
                    let _e3507 = unpack2x16float(_e3488.w);
                    let _e3509 = unpack2x16float(_e3492.x);
                    let _e3511 = unpack2x16float(_e3492.y);
                    let _e3513 = unpack2x16float(_e3492.z);
                    let _e3515 = unpack2x16float(_e3492.w);
                    let _e3517 = unpack2x16float(_e3496.x);
                    let _e3519 = unpack2x16float(_e3496.y);
                    let _e3521 = unpack2x16float(_e3496.z);
                    let _e3523 = unpack2x16float(_e3496.w);
                    let _e3525 = unpack2x16float(_e3499.x);
                    let _e3581 = ((((((((((vec3<f32>(_e3501.x, _e3501.y, _e3503.x) * 0.282095f) + (vec3<f32>(_e3503.y, _e3505.x, _e3505.y) * _e2439)) + (vec3<f32>(_e3507.x, _e3507.y, _e3509.x) * _e2440)) + (vec3<f32>(_e3509.y, _e3511.x, _e3511.y) * _e2441)) + (vec3<f32>(_e3513.x, _e3513.y, _e3515.x) * _e2443)) + (vec3<f32>(_e3515.y, _e3517.x, _e3517.y) * _e2445)) + (vec3<f32>(_e3519.x, _e3519.y, _e3521.x) * _e2449)) + (vec3<f32>(_e3521.y, _e3523.x, _e3523.y) * _e2450)) + (vec3<f32>(_e3525.x, _e3525.y, unpack2x16float(_e3499.y).x) * _e2454)) * _e3485);
                    let _e3586 = (((((((vec4<f32>(_e2596.x, _e2596.y, _e2596.z, _e2500) + vec4<f32>(_e2737.x, _e2737.y, _e2737.z, _e2641)) + vec4<f32>(_e2879.x, _e2879.y, _e2879.z, _e2783)) + vec4<f32>(_e3020.x, _e3020.y, _e3020.z, _e2924)) + vec4<f32>(_e3161.x, _e3161.y, _e3161.z, _e3065)) + vec4<f32>(_e3301.x, _e3301.y, _e3301.z, _e3205)) + vec4<f32>(_e3441.x, _e3441.y, _e3441.z, _e3345)) + vec4<f32>(_e3581.x, _e3581.y, _e3581.z, _e3485));
                    phi_42965_ = _e2331;
                    if (_e3586.w > 0.00001f) {
                        phi_42965_ = mix(_e2331, ((max(_e3586.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3586.w)) * _e2400.z), vec3(_e2388));
                    }
                    let _e3598 = phi_42965_;
                    phi_42964_ = _e3598;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3600 = phi_42964_;
                    phi_41714_ = _e3600;
                    phi_41713_ = (_e2333 + 1i);
                }
            }
            let _e3603 = local_73;
            phi_41724_ = (_e2252 + ((_e2063 * (_e3603 - _e2324)) * _e2157));
        }
        let _e3609 = phi_41724_;
        let _e3612 = global.member_13[3u];
        phi_41723_ = _e3609;
        if (_e3612 > 0.5f) {
            let _e3615 = global.member_11;
            let _e3620 = global.member_11[3u];
            let _e3622 = global_3;
            let _e3623 = _e3622.xy;
            let _e3625 = global.member_12;
            let _e3630 = global.member_13;
            let _e3633 = clamp(floor((_e3623 * _e3625.xy)), vec2<f32>(0f, 0f), (_e3630.xy - vec2<f32>(1f, 1f)));
            let _e3638 = global.member_12[2u];
            let _e3642 = global.member_12[3u];
            let _e3647 = global.member_13[2u];
            let _e3652 = global.member_13[1u];
            let _e3658 = global.member_13[0u];
            let _e3662 = u32(((((clamp(floor(((log2(max((dot(_e3615.xyz, _e1421) + _e3620), 0.000001f)) * _e3638) + _e3642)), 0f, (_e3647 - 1f)) * _e3652) + _e3633.y) * _e3658) + _e3633.x));
            let _e3669 = global_21.member[(_e3662 >> bitcast<u32>(2i))][(_e3662 & 3u)];
            let _e3670 = (_e3669 & 65535u);
            phi_41725_ = _e3609;
            phi_41721_ = _e3670;
            loop {
                let _e3674 = phi_41725_;
                let _e3676 = phi_41721_;
                local_138 = _e3674;
                if (_e3676 < (_e3670 + (_e3669 >> bitcast<u32>(16i)))) {
                    let _e3679 = (_e3676 / 3u);
                    let _e3686 = global_22.member[(_e3679 >> bitcast<u32>(2i))][(_e3679 & 3u)];
                    let _e3692 = ((_e3686 >> bitcast<u32>(((_e3676 - (_e3679 * 3u)) * 10u))) & 1023u);
                    let _e3695 = global_17.member[_e3692];
                    let _e3697 = (_e3695.xyz - _e1421);
                    let _e3698 = dot(_e3697, _e3697);
                    let _e3700 = (_e3698 * _e3695.w);
                    let _e3703 = clamp((1f - (_e3700 * _e3700)), 0f, 1f);
                    let _e3706 = (_e3697 * inverseSqrt(max(_e3698, 0.00000001f)));
                    let _e3709 = global_19.member[_e3692];
                    let _e3712 = global_20.member[_e3692];
                    let _e3720 = clamp(((dot(-(_e3706), _e3712.xyz) * _e3709.w) + _e3712.w), 0f, 1f);
                    let _e3727 = (_e3709.xyz * ((((_e3703 * _e3703) * _e3720) * _e3720) / max(_e3698, 0.0001f)));
                    phi_42767_ = _e3727;
                    if _e1431 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3731 = global.member_21[2u];
                                let _e3732 = u32(_e3731);
                                if (_e3692 < _e3732) {
                                    let _e3736 = global.member_26[_e3692];
                                    let _e3739 = global.member_15[_e3692];
                                    let _e3748 = (_e3736.z * max((_e3739 * vec4<f32>(_e1421.x, _e1421.y, _e1421.z, 1f)).w, 0f));
                                    let _e3751 = global.member_25[0u];
                                    let _e3757 = global.member_25[1u];
                                    let _e3760 = ((_e1421 + (_e1428 * (_e3748 * _e3751))) + (_e3706 * (_e3748 * _e3757)));
                                    let _e3765 = (_e3739 * vec4<f32>(_e3760.x, _e3760.y, _e3760.z, 1f));
                                    if (_e3765.w <= 0f) {
                                        phi_42704_ = 1f;
                                        break;
                                    }
                                    let _e3770 = (_e3765.xyz / vec3(_e3765.w));
                                    let _e3772 = (_e3770.x < 0f);
                                    phi_13695_ = _e3772;
                                    if !(_e3772) {
                                        phi_13695_ = (_e3770.x > 1f);
                                    }
                                    let _e3776 = phi_13695_;
                                    phi_13702_ = _e3776;
                                    if !(_e3776) {
                                        phi_13702_ = (_e3770.y < 0f);
                                    }
                                    let _e3781 = phi_13702_;
                                    phi_13709_ = _e3781;
                                    if !(_e3781) {
                                        phi_13709_ = (_e3770.y > 1f);
                                    }
                                    let _e3786 = phi_13709_;
                                    phi_13716_ = _e3786;
                                    if !(_e3786) {
                                        phi_13716_ = (_e3770.z > 1f);
                                    }
                                    let _e3791 = phi_13716_;
                                    if _e3791 {
                                        phi_42704_ = 1f;
                                        break;
                                    }
                                    let _e3794 = _e3736.xy;
                                    let _e3796 = global.member_23;
                                    let _e3797 = _e3796.zw;
                                    let _e3800 = global.member_25[3u];
                                    let _e3802 = (_e3794 + (_e3770.xy * _e3797));
                                    let _e3804 = global.member_22;
                                    let _e3805 = _e3804.xy;
                                    let _e3806 = (_e3805 * 0.5f);
                                    let _e3807 = (_e3794 + _e3806);
                                    let _e3809 = ((_e3794 + _e3797) - _e3806);
                                    let _e3814 = vec4<f32>(_e3807.x, _e3807.y, _e3809.x, _e3809.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3818 = global.member_25[2u];
                                            let _e3819 = i32(_e3818);
                                            if (_e3819 > 0i) {
                                                let _e3826 = (fract((52.982918f * fract(dot(_e3623, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_42703_ = vec2<f32>(cos(_e3826), sin(_e3826));
                                                phi_42701_ = 0f;
                                                phi_42700_ = 0f;
                                                phi_42699_ = 0i;
                                                loop {
                                                    let _e3833 = phi_42703_;
                                                    let _e3835 = phi_42701_;
                                                    let _e3837 = phi_42700_;
                                                    let _e3839 = phi_42699_;
                                                    local_74 = _e3837;
                                                    local_75 = _e3835;
                                                    if (_e3839 < _e3819) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3843 = ((f32(_e3839) + 0.5f) * (1f / f32(_e3819)));
                                                        let _e3847 = (1f - (0.5f * _e3843));
                                                        let _e3852 = clamp((_e3802 + ((_e3833 * sqrt(_e3843)) * (_e3805 * _e3800))), _e3814.xy, _e3814.zw);
                                                        let _e3857 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3852.x, _e3852.y, _e3770.z).xy, _e3770.z);
                                                        phi_42703_ = vec2<f32>(((_e3833.x * -0.7373688f) - (_e3833.y * 0.6754903f)), ((_e3833.x * 0.6754903f) + (_e3833.y * -0.7373688f)));
                                                        phi_42701_ = (_e3835 + _e3847);
                                                        phi_42700_ = (_e3837 + (_e3847 * _e3857));
                                                        phi_42699_ = (_e3839 + 1i);
                                                    }
                                                }
                                                let _e3872 = local_74;
                                                let _e3874 = local_75;
                                                phi_42702_ = (_e3872 / _e3874);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3879 = global.member_22[2u];
                                                    let _e3880 = i32(_e3879);
                                                    if (_e3880 <= 0i) {
                                                        let _e3884 = clamp(_e3802, _e3814.xy, _e3814.zw);
                                                        let _e3889 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3884.x, _e3884.y, _e3770.z).xy, _e3770.z);
                                                        phi_42698_ = _e3889;
                                                        break;
                                                    }
                                                    let _e3891 = ((_e3802 / _e3805) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3892 = floor(_e3891);
                                                    let _e3893 = (_e3891 - _e3892);
                                                    let _e3895 = (_e3880 == 1i);
                                                    if _e3895 {
                                                        let _e3896 = (_e3893 * 2f);
                                                        local_39[0i] = (vec2<f32>(3f, 3f) - _e3896);
                                                        local_39[1i] = (vec2<f32>(1f, 1f) + _e3896);
                                                        let _e3902 = local_39[0i];
                                                        local_40[0i] = (((vec2<f32>(2f, 2f) - _e3893) / _e3902) - vec2<f32>(1f, 1f));
                                                        let _e3906 = local_39[1i];
                                                        local_40[1i] = ((_e3893 / _e3906) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3910 = (_e3893 * 3f);
                                                        local_39[0i] = (vec2<f32>(4f, 4f) - _e3910);
                                                        local_39[1i] = vec2<f32>(7f, 7f);
                                                        local_39[2i] = (vec2<f32>(1f, 1f) + _e3910);
                                                        let _e3918 = local_39[0i];
                                                        local_40[0i] = (((vec2<f32>(3f, 3f) - (_e3893 * 2f)) / _e3918) - vec2<f32>(2f, 2f));
                                                        let _e3923 = local_39[1i];
                                                        local_40[1i] = ((vec2<f32>(3f, 3f) + _e3893) / _e3923);
                                                        let _e3926 = local_39[2i];
                                                        local_40[2i] = ((_e3893 / _e3926) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3931 = select(3i, 2i, _e3895);
                                                    phi_42691_ = 0f;
                                                    phi_42688_ = 0i;
                                                    loop {
                                                        let _e3933 = phi_42691_;
                                                        let _e3935 = phi_42688_;
                                                        local_76 = _e3933;
                                                        if (_e3935 < _e3931) {
                                                            phi_42697_ = _e3933;
                                                            phi_42694_ = 0i;
                                                            loop {
                                                                let _e3938 = phi_42697_;
                                                                let _e3940 = phi_42694_;
                                                                local_136 = _e3938;
                                                                if (_e3940 < _e3931) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3944 = local_40[_e3940][0u];
                                                                    let _e3947 = local_40[_e3935][1u];
                                                                    let _e3953 = clamp((_e3805 * ((_e3892 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3944, _e3947))), _e3814.xy, _e3814.zw);
                                                                    let _e3956 = local_39[_e3940][0u];
                                                                    let _e3959 = local_39[_e3935][1u];
                                                                    let _e3965 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3953.x, _e3953.y, _e3770.z).xy, _e3770.z);
                                                                    phi_42697_ = (_e3938 + ((_e3956 * _e3959) * _e3965));
                                                                    phi_42694_ = (_e3940 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e14922 = local_136;
                                                            phi_42691_ = _e14922;
                                                            phi_42688_ = (_e3935 + 1i);
                                                        }
                                                    }
                                                    let _e3971 = local_76;
                                                    phi_42698_ = (_e3971 * select(0.0069444445f, 0.0625f, _e3895));
                                                    break;
                                                }
                                            }
                                            let _e3974 = phi_42698_;
                                            phi_42702_ = _e3974;
                                            break;
                                        }
                                    }
                                    let _e3976 = phi_42702_;
                                    phi_42704_ = _e3976;
                                    break;
                                }
                                let _e3977 = (_e3692 - _e3732);
                                let _e3980 = global.member_21[3u];
                                if (_e3977 >= u32(_e3980)) {
                                    phi_42704_ = 1f;
                                    break;
                                }
                                let _e3985 = global.member_27[_e3977];
                                let _e3988 = global.member_28[_e3977];
                                let _e3990 = _e3985.xyz;
                                let _e3993 = (_e3985.w * length((_e1421 - _e3990)));
                                let _e3996 = global.member_25[0u];
                                let _e4002 = global.member_25[1u];
                                let _e4006 = (((_e1421 + (_e1428 * (_e3993 * _e3996))) + (_e3706 * (_e3993 * _e4002))) - _e3990);
                                let _e4007 = abs(_e4006);
                                let _e4010 = (_e4007.x >= _e4007.y);
                                phi_13788_ = _e4010;
                                if _e4010 {
                                    phi_13788_ = (_e4007.x >= _e4007.z);
                                }
                                let _e4014 = phi_13788_;
                                if _e4014 {
                                    phi_42670_ = select(1i, 0i, (_e4006.x > 0f));
                                    phi_42668_ = _e4007.x;
                                } else {
                                    let _e4019 = (_e4007.y >= _e4007.z);
                                    if _e4019 {
                                        phi_42671_ = select(3i, 2i, (_e4006.y > 0f));
                                    } else {
                                        phi_42671_ = select(5i, 4i, (_e4006.z > 0f));
                                    }
                                    let _e4027 = phi_42671_;
                                    phi_42670_ = _e4027;
                                    phi_42668_ = select(_e4007.z, _e4007.y, _e4019);
                                }
                                let _e4030 = phi_42670_;
                                let _e4032 = phi_42668_;
                                if (_e4032 <= 0f) {
                                    phi_42704_ = 1f;
                                    break;
                                }
                                local_41 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4035 = local_41[_e4030];
                                local_42 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4038 = local_42[_e4030];
                                let _e4043 = global.member_24[2u];
                                let _e4046 = (vec2<f32>(dot(_e4006, _e4035), dot(_e4006, _e4038)) / vec2((_e4032 * _e4043)));
                                let _e4050 = (_e3988.z + (_e3988.w / _e4032));
                                if (_e4050 > 1f) {
                                    phi_42704_ = 1f;
                                    break;
                                }
                                let _e4065 = global.member_24;
                                let _e4066 = _e4065.xy;
                                let _e4068 = (_e3988.xy + (vec2<f32>(f32((_e4030 - (i32(floor((f32(_e4030) / f32(3i)))) * 3i))), f32((_e4030 / 3i))) * _e4066));
                                let _e4078 = global.member_25[3u];
                                let _e4080 = (_e4068 + (vec2<f32>((0.5f + (0.5f * _e4046.x)), (0.5f - (0.5f * _e4046.y))) * _e4066));
                                let _e4082 = global.member_22;
                                let _e4083 = _e4082.xy;
                                let _e4084 = (_e4083 * 0.5f);
                                let _e4085 = (_e4068 + _e4084);
                                let _e4087 = ((_e4068 + _e4066) - _e4084);
                                let _e4092 = vec4<f32>(_e4085.x, _e4085.y, _e4087.x, _e4087.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4096 = global.member_25[2u];
                                        let _e4097 = i32(_e4096);
                                        if (_e4097 > 0i) {
                                            let _e4104 = (fract((52.982918f * fract(dot(_e3623, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_42687_ = vec2<f32>(cos(_e4104), sin(_e4104));
                                            phi_42685_ = 0f;
                                            phi_42684_ = 0f;
                                            phi_42683_ = 0i;
                                            loop {
                                                let _e4111 = phi_42687_;
                                                let _e4113 = phi_42685_;
                                                let _e4115 = phi_42684_;
                                                let _e4117 = phi_42683_;
                                                local_77 = _e4115;
                                                local_78 = _e4113;
                                                if (_e4117 < _e4097) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4121 = ((f32(_e4117) + 0.5f) * (1f / f32(_e4097)));
                                                    let _e4125 = (1f - (0.5f * _e4121));
                                                    let _e4130 = clamp((_e4080 + ((_e4111 * sqrt(_e4121)) * (_e4083 * _e4078))), _e4092.xy, _e4092.zw);
                                                    let _e4135 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4130.x, _e4130.y, _e4050).xy, _e4050);
                                                    phi_42687_ = vec2<f32>(((_e4111.x * -0.7373688f) - (_e4111.y * 0.6754903f)), ((_e4111.x * 0.6754903f) + (_e4111.y * -0.7373688f)));
                                                    phi_42685_ = (_e4113 + _e4125);
                                                    phi_42684_ = (_e4115 + (_e4125 * _e4135));
                                                    phi_42683_ = (_e4117 + 1i);
                                                }
                                            }
                                            let _e4150 = local_77;
                                            let _e4152 = local_78;
                                            phi_42686_ = (_e4150 / _e4152);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4157 = global.member_22[2u];
                                                let _e4158 = i32(_e4157);
                                                if (_e4158 <= 0i) {
                                                    let _e4162 = clamp(_e4080, _e4092.xy, _e4092.zw);
                                                    let _e4167 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4162.x, _e4162.y, _e4050).xy, _e4050);
                                                    phi_42682_ = _e4167;
                                                    break;
                                                }
                                                let _e4169 = ((_e4080 / _e4083) + vec2<f32>(0.5f, 0.5f));
                                                let _e4170 = floor(_e4169);
                                                let _e4171 = (_e4169 - _e4170);
                                                let _e4173 = (_e4158 == 1i);
                                                if _e4173 {
                                                    let _e4174 = (_e4171 * 2f);
                                                    local_37[0i] = (vec2<f32>(3f, 3f) - _e4174);
                                                    local_37[1i] = (vec2<f32>(1f, 1f) + _e4174);
                                                    let _e4180 = local_37[0i];
                                                    local_38[0i] = (((vec2<f32>(2f, 2f) - _e4171) / _e4180) - vec2<f32>(1f, 1f));
                                                    let _e4184 = local_37[1i];
                                                    local_38[1i] = ((_e4171 / _e4184) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4188 = (_e4171 * 3f);
                                                    local_37[0i] = (vec2<f32>(4f, 4f) - _e4188);
                                                    local_37[1i] = vec2<f32>(7f, 7f);
                                                    local_37[2i] = (vec2<f32>(1f, 1f) + _e4188);
                                                    let _e4196 = local_37[0i];
                                                    local_38[0i] = (((vec2<f32>(3f, 3f) - (_e4171 * 2f)) / _e4196) - vec2<f32>(2f, 2f));
                                                    let _e4201 = local_37[1i];
                                                    local_38[1i] = ((vec2<f32>(3f, 3f) + _e4171) / _e4201);
                                                    let _e4204 = local_37[2i];
                                                    local_38[2i] = ((_e4171 / _e4204) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4209 = select(3i, 2i, _e4173);
                                                phi_42675_ = 0f;
                                                phi_42672_ = 0i;
                                                loop {
                                                    let _e4211 = phi_42675_;
                                                    let _e4213 = phi_42672_;
                                                    local_79 = _e4211;
                                                    if (_e4213 < _e4209) {
                                                        phi_42681_ = _e4211;
                                                        phi_42678_ = 0i;
                                                        loop {
                                                            let _e4216 = phi_42681_;
                                                            let _e4218 = phi_42678_;
                                                            local_137 = _e4216;
                                                            if (_e4218 < _e4209) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4222 = local_38[_e4218][0u];
                                                                let _e4225 = local_38[_e4213][1u];
                                                                let _e4231 = clamp((_e4083 * ((_e4170 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4222, _e4225))), _e4092.xy, _e4092.zw);
                                                                let _e4234 = local_37[_e4218][0u];
                                                                let _e4237 = local_37[_e4213][1u];
                                                                let _e4243 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4231.x, _e4231.y, _e4050).xy, _e4050);
                                                                phi_42681_ = (_e4216 + ((_e4234 * _e4237) * _e4243));
                                                                phi_42678_ = (_e4218 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e14941 = local_137;
                                                        phi_42675_ = _e14941;
                                                        phi_42672_ = (_e4213 + 1i);
                                                    }
                                                }
                                                let _e4249 = local_79;
                                                phi_42682_ = (_e4249 * select(0.0069444445f, 0.0625f, _e4173));
                                                break;
                                            }
                                        }
                                        let _e4252 = phi_42682_;
                                        phi_42686_ = _e4252;
                                        break;
                                    }
                                }
                                let _e4254 = phi_42686_;
                                phi_42704_ = _e4254;
                                break;
                            }
                        }
                        let _e4256 = phi_42704_;
                        phi_42767_ = (_e3727 * _e4256);
                    }
                    let _e4259 = phi_42767_;
                    let _e4260 = dot(_e1413, _e3706);
                    local_135 = (_e3674 + (((_e2063 * max(_e4260, 0f)) * _e4259) + (_e4259 * ((pow(max(dot(_e1413, normalize((_e3706 + _e1423))), 0f), _e2166) * _e2170) * step(0f, _e4260)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e14908 = local_135;
                    phi_41725_ = _e14908;
                    phi_41721_ = (_e3676 + bitcast<u32>(1i));
                }
            }
            let _e14952 = local_138;
            phi_41723_ = _e14952;
        }
        let _e4278 = phi_41723_;
        phi_42354_ = vec3<f32>(0f, 0f, 0f);
        phi_41722_ = _e4278;
    } else {
        if _e448 {
            phi_40363_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e598.x > 0f) {
                let _e4283 = textureSampleGrad(global_30, global_6, _e596, _e594.xy, _e594.zw);
                phi_40363_ = (_e4283 * _e598.x);
            }
            let _e4286 = phi_40363_;
            phi_40377_ = _e4286;
            if (_e598.y > 0f) {
                let _e4291 = textureSampleGrad(global_30, global_6, _e592, _e590.xy, _e590.zw);
                phi_40377_ = (_e4286 + (_e4291 * _e598.y));
            }
            let _e4295 = phi_40377_;
            phi_40378_ = _e4295;
            if (_e598.z > 0f) {
                let _e4300 = textureSampleGrad(global_30, global_6, _e588, _e586.xy, _e586.zw);
                phi_40378_ = (_e4295 + (_e4300 * _e598.z));
            }
            let _e4304 = phi_40378_;
            phi_40379_ = _e4304;
        } else {
            let _e4305 = textureSample(global_30, global_6, _e444);
            phi_40379_ = _e4305;
        }
        let _e4307 = phi_40379_;
        let _e4310 = global_9.member_4[0u];
        let _e4313 = clamp((_e4310 * _e4307.z), 0f, 1f);
        let _e4316 = global_9.member_4[1u];
        let _e4319 = clamp((_e4316 * _e4307.y), 0.045f, 1f);
        phi_40597_ = _e4313;
        phi_40596_ = _e4319;
        if (_e1039 > 0f) {
            phi_40597_ = mix(_e4313, _e1037.y, _e1039);
            phi_40596_ = mix(_e4319, max(_e1037.x, 0.045f), _e1039);
        }
        let _e4327 = phi_40597_;
        let _e4329 = phi_40596_;
        let _e4332 = global_23.member_1[2u];
        if (_e4332 > 0.5f) {
            let _e4335 = ((_e430 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e4336 = length(_e4335);
            let _e4339 = global_23.member_4[3u];
            let _e4342 = global_23.member_5[3u];
            let _e4343 = (_e4336 > 1f);
            if _e4343 {
                phi_41362_ = (_e4335 / vec2(_e4336));
            } else {
                phi_41362_ = _e4335;
            }
            let _e4347 = phi_41362_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e4351 = asin(min(length(_e4347), 1f));
                    let _e4353 = asin(clamp(_e4339, 0.05f, 0.95f));
                    let _e4355 = min((_e4351 / _e4353), 1f);
                    let _e4357 = (1f - (_e4355 * _e4355));
                    let _e4363 = atan2(_e4347.y, (_e4347.x + 0.000000001f));
                    let _e4364 = sin(_e4351);
                    let _e4365 = cos(_e4363);
                    let _e4367 = sin(_e4363);
                    let _e4369 = cos(_e4351);
                    let _e4370 = vec3<f32>((_e4364 * _e4365), (_e4364 * _e4367), _e4369);
                    let _e4371 = (1f + ((0.08f * _e4357) * _e4357));
                    let _e4372 = (_e4370 * _e4371);
                    local_80 = _e4372;
                    local_81 = _e4372;
                    local_82 = _e4372;
                    local_83 = _e4372;
                    if (_e4351 >= _e4353) {
                        phi_41363_ = _e4370;
                        break;
                    }
                    phi_41363_ = normalize((_e4370 + ((vec3<f32>((_e4369 * _e4365), (_e4369 * _e4367), -(_e4364)) * (((0.32f * _e4355) * _e4357) / _e4353)) / vec3(_e4371))));
                    break;
                }
            }
            let _e4387 = phi_41363_;
            phi_41364_ = _e4387;
            if _e4343 {
                phi_41364_ = vec3<f32>(_e4387.x, _e4387.y, -(_e4387.z));
            }
            let _e4394 = phi_41364_;
            let _e4395 = global_11;
            let _e4396 = _e4395.xyz;
            if (dot(_e4396, _e4396) < 0.000000000001f) {
                let _e4401 = normalize((cross(_e1428, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_41369_ = _e1428;
                phi_41368_ = _e4401;
                phi_41367_ = cross(_e4401, _e1428);
            } else {
                let _e4403 = normalize(_e4396);
                let _e4406 = (_e1428 - (_e4403 * _e4394.x));
                let _e4407 = length(_e4406);
                let _e4408 = _e4394.yz;
                let _e4412 = (_e4408 / vec2(max(length(_e4408), 0.000001f)));
                if (_e4407 > 0.000001f) {
                    phi_41365_ = (_e4406 / vec3(_e4407));
                } else {
                    phi_41365_ = _e1428;
                }
                let _e4417 = phi_41365_;
                let _e4418 = cross(_e4403, _e4417);
                phi_41369_ = ((_e4417 * _e4412.y) + (_e4418 * _e4412.x));
                phi_41368_ = ((_e4417 * _e4412.x) - (_e4418 * _e4412.y));
                phi_41367_ = _e4403;
            }
            let _e4428 = phi_41369_;
            let _e4430 = phi_41368_;
            let _e4432 = phi_41367_;
            let _e4439 = global_23.member_6[2u];
            let _e4440 = (1.08f - _e4439);
            let _e4441 = (_e4336 < 1f);
            phi_14886_ = _e4441;
            if _e4441 {
                let _e4443 = local_80;
                phi_14886_ = (_e4443.z > _e4440);
            }
            let _e4447 = phi_14886_;
            if _e4447 {
                let _e4449 = refract(-(vec3<f32>(dot(_e1423, _e4432), dot(_e1423, _e4430), dot(_e1423, _e4428))), _e4394, 0.74850297f);
                phi_41373_ = _e4335;
                if (_e4449.z < -0.001f) {
                    let _e4453 = local_81;
                    let _e4459 = local_83;
                    phi_41373_ = (_e4453.xy + (_e4449.xy * ((_e4440 - _e4459.z) / _e4449.z)));
                }
                let _e4466 = phi_41373_;
                let _e4469 = length(_e4466);
                let _e4470 = smoothstep((_e4339 - 0.035f), (_e4339 + 0.015f), _e4469);
                let _e4472 = global_23.member_4;
                let _e4473 = _e4472.xyz;
                let _e4474 = (_e4469 / _e4339);
                let _e4478 = atan2(_e4466.y, (_e4466.x + 0.000000001f));
                let _e4481 = vec2<f32>(cos(_e4478), sin(_e4478));
                let _e4482 = (_e4481 * 26f);
                let _e4486 = vec3<f32>(_e4482.x, _e4482.y, (_e4474 * 2.2f));
                let _e4487 = floor(_e4486);
                let _e4488 = (_e4486 - _e4487);
                let _e4492 = ((_e4488 * _e4488) * (vec3<f32>(3f, 3f, 3f) - (_e4488 * 2f)));
                let _e4494 = bitcast<vec3<u32>>(vec3<i32>(_e4487));
                let _e4503 = ((((_e4494.x * 1597334677u) ^ (_e4494.y * 3812015801u)) ^ (_e4494.z * 2798796415u)) * 1597334677u);
                let _e4512 = bitcast<vec3<u32>>(vec3<i32>((_e4487 + vec3<f32>(1f, 0f, 0f))));
                let _e4521 = ((((_e4512.x * 1597334677u) ^ (_e4512.y * 3812015801u)) ^ (_e4512.z * 2798796415u)) * 1597334677u);
                let _e4532 = bitcast<vec3<u32>>(vec3<i32>((_e4487 + vec3<f32>(0f, 1f, 0f))));
                let _e4541 = ((((_e4532.x * 1597334677u) ^ (_e4532.y * 3812015801u)) ^ (_e4532.z * 2798796415u)) * 1597334677u);
                let _e4550 = bitcast<vec3<u32>>(vec3<i32>((_e4487 + vec3<f32>(1f, 1f, 0f))));
                let _e4559 = ((((_e4550.x * 1597334677u) ^ (_e4550.y * 3812015801u)) ^ (_e4550.z * 2798796415u)) * 1597334677u);
                let _e4571 = bitcast<vec3<u32>>(vec3<i32>((_e4487 + vec3<f32>(0f, 0f, 1f))));
                let _e4580 = ((((_e4571.x * 1597334677u) ^ (_e4571.y * 3812015801u)) ^ (_e4571.z * 2798796415u)) * 1597334677u);
                let _e4589 = bitcast<vec3<u32>>(vec3<i32>((_e4487 + vec3<f32>(1f, 0f, 1f))));
                let _e4598 = ((((_e4589.x * 1597334677u) ^ (_e4589.y * 3812015801u)) ^ (_e4589.z * 2798796415u)) * 1597334677u);
                let _e4608 = bitcast<vec3<u32>>(vec3<i32>((_e4487 + vec3<f32>(0f, 1f, 1f))));
                let _e4617 = ((((_e4608.x * 1597334677u) ^ (_e4608.y * 3812015801u)) ^ (_e4608.z * 2798796415u)) * 1597334677u);
                let _e4626 = bitcast<vec3<u32>>(vec3<i32>((_e4487 + vec3<f32>(1f, 1f, 1f))));
                let _e4635 = ((((_e4626.x * 1597334677u) ^ (_e4626.y * 3812015801u)) ^ (_e4626.z * 2798796415u)) * 1597334677u);
                let _e4647 = (_e4481 * 61f);
                let _e4652 = vec3<f32>(_e4647.x, _e4647.y, ((_e4474 * 4f) + 7f));
                let _e4653 = floor(_e4652);
                let _e4654 = (_e4652 - _e4653);
                let _e4658 = ((_e4654 * _e4654) * (vec3<f32>(3f, 3f, 3f) - (_e4654 * 2f)));
                let _e4660 = bitcast<vec3<u32>>(vec3<i32>(_e4653));
                let _e4669 = ((((_e4660.x * 1597334677u) ^ (_e4660.y * 3812015801u)) ^ (_e4660.z * 2798796415u)) * 1597334677u);
                let _e4678 = bitcast<vec3<u32>>(vec3<i32>((_e4653 + vec3<f32>(1f, 0f, 0f))));
                let _e4687 = ((((_e4678.x * 1597334677u) ^ (_e4678.y * 3812015801u)) ^ (_e4678.z * 2798796415u)) * 1597334677u);
                let _e4698 = bitcast<vec3<u32>>(vec3<i32>((_e4653 + vec3<f32>(0f, 1f, 0f))));
                let _e4707 = ((((_e4698.x * 1597334677u) ^ (_e4698.y * 3812015801u)) ^ (_e4698.z * 2798796415u)) * 1597334677u);
                let _e4716 = bitcast<vec3<u32>>(vec3<i32>((_e4653 + vec3<f32>(1f, 1f, 0f))));
                let _e4725 = ((((_e4716.x * 1597334677u) ^ (_e4716.y * 3812015801u)) ^ (_e4716.z * 2798796415u)) * 1597334677u);
                let _e4737 = bitcast<vec3<u32>>(vec3<i32>((_e4653 + vec3<f32>(0f, 0f, 1f))));
                let _e4746 = ((((_e4737.x * 1597334677u) ^ (_e4737.y * 3812015801u)) ^ (_e4737.z * 2798796415u)) * 1597334677u);
                let _e4755 = bitcast<vec3<u32>>(vec3<i32>((_e4653 + vec3<f32>(1f, 0f, 1f))));
                let _e4764 = ((((_e4755.x * 1597334677u) ^ (_e4755.y * 3812015801u)) ^ (_e4755.z * 2798796415u)) * 1597334677u);
                let _e4774 = bitcast<vec3<u32>>(vec3<i32>((_e4653 + vec3<f32>(0f, 1f, 1f))));
                let _e4783 = ((((_e4774.x * 1597334677u) ^ (_e4774.y * 3812015801u)) ^ (_e4774.z * 2798796415u)) * 1597334677u);
                let _e4792 = bitcast<vec3<u32>>(vec3<i32>((_e4653 + vec3<f32>(1f, 1f, 1f))));
                let _e4801 = ((((_e4792.x * 1597334677u) ^ (_e4792.y * 3812015801u)) ^ (_e4792.z * 2798796415u)) * 1597334677u);
                let _e4814 = (_e4481 * 9f);
                let _e4819 = vec3<f32>(_e4814.x, _e4814.y, ((_e4474 * 7f) + 3f));
                let _e4820 = floor(_e4819);
                let _e4821 = (_e4819 - _e4820);
                let _e4825 = ((_e4821 * _e4821) * (vec3<f32>(3f, 3f, 3f) - (_e4821 * 2f)));
                let _e4827 = bitcast<vec3<u32>>(vec3<i32>(_e4820));
                let _e4836 = ((((_e4827.x * 1597334677u) ^ (_e4827.y * 3812015801u)) ^ (_e4827.z * 2798796415u)) * 1597334677u);
                let _e4845 = bitcast<vec3<u32>>(vec3<i32>((_e4820 + vec3<f32>(1f, 0f, 0f))));
                let _e4854 = ((((_e4845.x * 1597334677u) ^ (_e4845.y * 3812015801u)) ^ (_e4845.z * 2798796415u)) * 1597334677u);
                let _e4865 = bitcast<vec3<u32>>(vec3<i32>((_e4820 + vec3<f32>(0f, 1f, 0f))));
                let _e4874 = ((((_e4865.x * 1597334677u) ^ (_e4865.y * 3812015801u)) ^ (_e4865.z * 2798796415u)) * 1597334677u);
                let _e4883 = bitcast<vec3<u32>>(vec3<i32>((_e4820 + vec3<f32>(1f, 1f, 0f))));
                let _e4892 = ((((_e4883.x * 1597334677u) ^ (_e4883.y * 3812015801u)) ^ (_e4883.z * 2798796415u)) * 1597334677u);
                let _e4904 = bitcast<vec3<u32>>(vec3<i32>((_e4820 + vec3<f32>(0f, 0f, 1f))));
                let _e4913 = ((((_e4904.x * 1597334677u) ^ (_e4904.y * 3812015801u)) ^ (_e4904.z * 2798796415u)) * 1597334677u);
                let _e4922 = bitcast<vec3<u32>>(vec3<i32>((_e4820 + vec3<f32>(1f, 0f, 1f))));
                let _e4931 = ((((_e4922.x * 1597334677u) ^ (_e4922.y * 3812015801u)) ^ (_e4922.z * 2798796415u)) * 1597334677u);
                let _e4941 = bitcast<vec3<u32>>(vec3<i32>((_e4820 + vec3<f32>(0f, 1f, 1f))));
                let _e4950 = ((((_e4941.x * 1597334677u) ^ (_e4941.y * 3812015801u)) ^ (_e4941.z * 2798796415u)) * 1597334677u);
                let _e4959 = bitcast<vec3<u32>>(vec3<i32>((_e4820 + vec3<f32>(1f, 1f, 1f))));
                let _e4968 = ((((_e4959.x * 1597334677u) ^ (_e4959.y * 3812015801u)) ^ (_e4959.z * 2798796415u)) * 1597334677u);
                let _e4998 = global_23.member_6[0u];
                let _e5010 = global_23.member_5;
                let _e5018 = (_e4335 / vec2(max(_e4336, 0.0001f)));
                let _e5019 = (_e5018 * 6f);
                let _e5024 = vec3<f32>(_e5019.x, _e5019.y, ((_e4336 * 2.2f) + 1.7f));
                let _e5025 = floor(_e5024);
                let _e5026 = (_e5024 - _e5025);
                let _e5030 = ((_e5026 * _e5026) * (vec3<f32>(3f, 3f, 3f) - (_e5026 * 2f)));
                let _e5032 = bitcast<vec3<u32>>(vec3<i32>(_e5025));
                let _e5041 = ((((_e5032.x * 1597334677u) ^ (_e5032.y * 3812015801u)) ^ (_e5032.z * 2798796415u)) * 1597334677u);
                let _e5050 = bitcast<vec3<u32>>(vec3<i32>((_e5025 + vec3<f32>(1f, 0f, 0f))));
                let _e5059 = ((((_e5050.x * 1597334677u) ^ (_e5050.y * 3812015801u)) ^ (_e5050.z * 2798796415u)) * 1597334677u);
                let _e5070 = bitcast<vec3<u32>>(vec3<i32>((_e5025 + vec3<f32>(0f, 1f, 0f))));
                let _e5079 = ((((_e5070.x * 1597334677u) ^ (_e5070.y * 3812015801u)) ^ (_e5070.z * 2798796415u)) * 1597334677u);
                let _e5088 = bitcast<vec3<u32>>(vec3<i32>((_e5025 + vec3<f32>(1f, 1f, 0f))));
                let _e5097 = ((((_e5088.x * 1597334677u) ^ (_e5088.y * 3812015801u)) ^ (_e5088.z * 2798796415u)) * 1597334677u);
                let _e5109 = bitcast<vec3<u32>>(vec3<i32>((_e5025 + vec3<f32>(0f, 0f, 1f))));
                let _e5118 = ((((_e5109.x * 1597334677u) ^ (_e5109.y * 3812015801u)) ^ (_e5109.z * 2798796415u)) * 1597334677u);
                let _e5127 = bitcast<vec3<u32>>(vec3<i32>((_e5025 + vec3<f32>(1f, 0f, 1f))));
                let _e5136 = ((((_e5127.x * 1597334677u) ^ (_e5127.y * 3812015801u)) ^ (_e5127.z * 2798796415u)) * 1597334677u);
                let _e5146 = bitcast<vec3<u32>>(vec3<i32>((_e5025 + vec3<f32>(0f, 1f, 1f))));
                let _e5155 = ((((_e5146.x * 1597334677u) ^ (_e5146.y * 3812015801u)) ^ (_e5146.z * 2798796415u)) * 1597334677u);
                let _e5164 = bitcast<vec3<u32>>(vec3<i32>((_e5025 + vec3<f32>(1f, 1f, 1f))));
                let _e5173 = ((((_e5164.x * 1597334677u) ^ (_e5164.y * 3812015801u)) ^ (_e5164.z * 2798796415u)) * 1597334677u);
                let _e5184 = (_e5018 * 15f);
                let _e5189 = vec3<f32>(_e5184.x, _e5184.y, ((_e4336 * 5f) + 9.3f));
                let _e5190 = floor(_e5189);
                let _e5191 = (_e5189 - _e5190);
                let _e5195 = ((_e5191 * _e5191) * (vec3<f32>(3f, 3f, 3f) - (_e5191 * 2f)));
                let _e5197 = bitcast<vec3<u32>>(vec3<i32>(_e5190));
                let _e5206 = ((((_e5197.x * 1597334677u) ^ (_e5197.y * 3812015801u)) ^ (_e5197.z * 2798796415u)) * 1597334677u);
                let _e5215 = bitcast<vec3<u32>>(vec3<i32>((_e5190 + vec3<f32>(1f, 0f, 0f))));
                let _e5224 = ((((_e5215.x * 1597334677u) ^ (_e5215.y * 3812015801u)) ^ (_e5215.z * 2798796415u)) * 1597334677u);
                let _e5235 = bitcast<vec3<u32>>(vec3<i32>((_e5190 + vec3<f32>(0f, 1f, 0f))));
                let _e5244 = ((((_e5235.x * 1597334677u) ^ (_e5235.y * 3812015801u)) ^ (_e5235.z * 2798796415u)) * 1597334677u);
                let _e5253 = bitcast<vec3<u32>>(vec3<i32>((_e5190 + vec3<f32>(1f, 1f, 0f))));
                let _e5262 = ((((_e5253.x * 1597334677u) ^ (_e5253.y * 3812015801u)) ^ (_e5253.z * 2798796415u)) * 1597334677u);
                let _e5274 = bitcast<vec3<u32>>(vec3<i32>((_e5190 + vec3<f32>(0f, 0f, 1f))));
                let _e5283 = ((((_e5274.x * 1597334677u) ^ (_e5274.y * 3812015801u)) ^ (_e5274.z * 2798796415u)) * 1597334677u);
                let _e5292 = bitcast<vec3<u32>>(vec3<i32>((_e5190 + vec3<f32>(1f, 0f, 1f))));
                let _e5301 = ((((_e5292.x * 1597334677u) ^ (_e5292.y * 3812015801u)) ^ (_e5292.z * 2798796415u)) * 1597334677u);
                let _e5311 = bitcast<vec3<u32>>(vec3<i32>((_e5190 + vec3<f32>(0f, 1f, 1f))));
                let _e5320 = ((((_e5311.x * 1597334677u) ^ (_e5311.y * 3812015801u)) ^ (_e5311.z * 2798796415u)) * 1597334677u);
                let _e5329 = bitcast<vec3<u32>>(vec3<i32>((_e5190 + vec3<f32>(1f, 1f, 1f))));
                let _e5338 = ((((_e5329.x * 1597334677u) ^ (_e5329.y * 3812015801u)) ^ (_e5329.z * 2798796415u)) * 1597334677u);
                let _e5368 = global_23.member_6[1u];
                phi_41380_ = _e4470;
                phi_41378_ = (1f - _e4470);
                phi_41374_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e4473 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e4503 ^ (_e4503 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4521 ^ (_e4521 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4492.x), mix((f32(((_e4541 ^ (_e4541 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4559 ^ (_e4559 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4492.x), _e4492.y), mix(mix((f32(((_e4580 ^ (_e4580 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4598 ^ (_e4598 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4492.x), mix((f32(((_e4617 ^ (_e4617 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4635 ^ (_e4635 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4492.x), _e4492.y), _e4492.z) * 0.65f) + (mix(mix(mix((f32(((_e4669 ^ (_e4669 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4687 ^ (_e4687 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4658.x), mix((f32(((_e4707 ^ (_e4707 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4725 ^ (_e4725 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4658.x), _e4658.y), mix(mix((f32(((_e4746 ^ (_e4746 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4764 ^ (_e4764 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4658.x), mix((f32(((_e4783 ^ (_e4783 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4801 ^ (_e4801 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4658.x), _e4658.y), _e4658.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e4836 ^ (_e4836 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4854 ^ (_e4854 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4825.x), mix((f32(((_e4874 ^ (_e4874 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4892 ^ (_e4892 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4825.x), _e4825.y), mix(mix((f32(((_e4913 ^ (_e4913 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4931 ^ (_e4931 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4825.x), mix((f32(((_e4950 ^ (_e4950 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4968 ^ (_e4968 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4825.x), _e4825.y), _e4825.z)))), ((_e4473 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e4474 - (_e4342 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e4998 * 0.85f) * smoothstep(0.72f, 1f, _e4474)))), vec3(smoothstep((_e4342 - 0.025f), (_e4342 + 0.025f), _e4474))), (mix((_e5010.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e4336)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e5041 ^ (_e5041 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5059 ^ (_e5059 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5030.x), mix((f32(((_e5079 ^ (_e5079 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5097 ^ (_e5097 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5030.x), _e5030.y), mix(mix((f32(((_e5118 ^ (_e5118 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5136 ^ (_e5136 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5030.x), mix((f32(((_e5155 ^ (_e5155 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5173 ^ (_e5173 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5030.x), _e5030.y), _e5030.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e5206 ^ (_e5206 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5224 ^ (_e5224 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5195.x), mix((f32(((_e5244 ^ (_e5244 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5262 ^ (_e5262 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5195.x), _e5195.y), mix(mix((f32(((_e5283 ^ (_e5283 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5301 ^ (_e5301 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5195.x), mix((f32(((_e5320 ^ (_e5320 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5338 ^ (_e5338 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5195.x), _e5195.y), _e5195.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e4336))) * smoothstep((_e4339 + 0.08f), 0.95f, _e4336)) * _e5368) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e4998))), vec3(_e4470));
            } else {
                let _e5381 = global_23.member_5;
                let _e5389 = (_e4335 / vec2(max(_e4336, 0.0001f)));
                let _e5390 = (_e5389 * 6f);
                let _e5395 = vec3<f32>(_e5390.x, _e5390.y, ((_e4336 * 2.2f) + 1.7f));
                let _e5396 = floor(_e5395);
                let _e5397 = (_e5395 - _e5396);
                let _e5401 = ((_e5397 * _e5397) * (vec3<f32>(3f, 3f, 3f) - (_e5397 * 2f)));
                let _e5403 = bitcast<vec3<u32>>(vec3<i32>(_e5396));
                let _e5412 = ((((_e5403.x * 1597334677u) ^ (_e5403.y * 3812015801u)) ^ (_e5403.z * 2798796415u)) * 1597334677u);
                let _e5421 = bitcast<vec3<u32>>(vec3<i32>((_e5396 + vec3<f32>(1f, 0f, 0f))));
                let _e5430 = ((((_e5421.x * 1597334677u) ^ (_e5421.y * 3812015801u)) ^ (_e5421.z * 2798796415u)) * 1597334677u);
                let _e5441 = bitcast<vec3<u32>>(vec3<i32>((_e5396 + vec3<f32>(0f, 1f, 0f))));
                let _e5450 = ((((_e5441.x * 1597334677u) ^ (_e5441.y * 3812015801u)) ^ (_e5441.z * 2798796415u)) * 1597334677u);
                let _e5459 = bitcast<vec3<u32>>(vec3<i32>((_e5396 + vec3<f32>(1f, 1f, 0f))));
                let _e5468 = ((((_e5459.x * 1597334677u) ^ (_e5459.y * 3812015801u)) ^ (_e5459.z * 2798796415u)) * 1597334677u);
                let _e5480 = bitcast<vec3<u32>>(vec3<i32>((_e5396 + vec3<f32>(0f, 0f, 1f))));
                let _e5489 = ((((_e5480.x * 1597334677u) ^ (_e5480.y * 3812015801u)) ^ (_e5480.z * 2798796415u)) * 1597334677u);
                let _e5498 = bitcast<vec3<u32>>(vec3<i32>((_e5396 + vec3<f32>(1f, 0f, 1f))));
                let _e5507 = ((((_e5498.x * 1597334677u) ^ (_e5498.y * 3812015801u)) ^ (_e5498.z * 2798796415u)) * 1597334677u);
                let _e5517 = bitcast<vec3<u32>>(vec3<i32>((_e5396 + vec3<f32>(0f, 1f, 1f))));
                let _e5526 = ((((_e5517.x * 1597334677u) ^ (_e5517.y * 3812015801u)) ^ (_e5517.z * 2798796415u)) * 1597334677u);
                let _e5535 = bitcast<vec3<u32>>(vec3<i32>((_e5396 + vec3<f32>(1f, 1f, 1f))));
                let _e5544 = ((((_e5535.x * 1597334677u) ^ (_e5535.y * 3812015801u)) ^ (_e5535.z * 2798796415u)) * 1597334677u);
                let _e5555 = (_e5389 * 15f);
                let _e5560 = vec3<f32>(_e5555.x, _e5555.y, ((_e4336 * 5f) + 9.3f));
                let _e5561 = floor(_e5560);
                let _e5562 = (_e5560 - _e5561);
                let _e5566 = ((_e5562 * _e5562) * (vec3<f32>(3f, 3f, 3f) - (_e5562 * 2f)));
                let _e5568 = bitcast<vec3<u32>>(vec3<i32>(_e5561));
                let _e5577 = ((((_e5568.x * 1597334677u) ^ (_e5568.y * 3812015801u)) ^ (_e5568.z * 2798796415u)) * 1597334677u);
                let _e5586 = bitcast<vec3<u32>>(vec3<i32>((_e5561 + vec3<f32>(1f, 0f, 0f))));
                let _e5595 = ((((_e5586.x * 1597334677u) ^ (_e5586.y * 3812015801u)) ^ (_e5586.z * 2798796415u)) * 1597334677u);
                let _e5606 = bitcast<vec3<u32>>(vec3<i32>((_e5561 + vec3<f32>(0f, 1f, 0f))));
                let _e5615 = ((((_e5606.x * 1597334677u) ^ (_e5606.y * 3812015801u)) ^ (_e5606.z * 2798796415u)) * 1597334677u);
                let _e5624 = bitcast<vec3<u32>>(vec3<i32>((_e5561 + vec3<f32>(1f, 1f, 0f))));
                let _e5633 = ((((_e5624.x * 1597334677u) ^ (_e5624.y * 3812015801u)) ^ (_e5624.z * 2798796415u)) * 1597334677u);
                let _e5645 = bitcast<vec3<u32>>(vec3<i32>((_e5561 + vec3<f32>(0f, 0f, 1f))));
                let _e5654 = ((((_e5645.x * 1597334677u) ^ (_e5645.y * 3812015801u)) ^ (_e5645.z * 2798796415u)) * 1597334677u);
                let _e5663 = bitcast<vec3<u32>>(vec3<i32>((_e5561 + vec3<f32>(1f, 0f, 1f))));
                let _e5672 = ((((_e5663.x * 1597334677u) ^ (_e5663.y * 3812015801u)) ^ (_e5663.z * 2798796415u)) * 1597334677u);
                let _e5682 = bitcast<vec3<u32>>(vec3<i32>((_e5561 + vec3<f32>(0f, 1f, 1f))));
                let _e5691 = ((((_e5682.x * 1597334677u) ^ (_e5682.y * 3812015801u)) ^ (_e5682.z * 2798796415u)) * 1597334677u);
                let _e5700 = bitcast<vec3<u32>>(vec3<i32>((_e5561 + vec3<f32>(1f, 1f, 1f))));
                let _e5709 = ((((_e5700.x * 1597334677u) ^ (_e5700.y * 3812015801u)) ^ (_e5700.z * 2798796415u)) * 1597334677u);
                let _e5739 = global_23.member_6[1u];
                let _e5747 = global_23.member_6[0u];
                phi_41380_ = 1f;
                phi_41378_ = 0f;
                phi_41374_ = (mix((_e5381.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e4336)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e5412 ^ (_e5412 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5430 ^ (_e5430 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5401.x), mix((f32(((_e5450 ^ (_e5450 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5468 ^ (_e5468 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5401.x), _e5401.y), mix(mix((f32(((_e5489 ^ (_e5489 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5507 ^ (_e5507 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5401.x), mix((f32(((_e5526 ^ (_e5526 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5544 ^ (_e5544 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5401.x), _e5401.y), _e5401.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e5577 ^ (_e5577 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5595 ^ (_e5595 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5566.x), mix((f32(((_e5615 ^ (_e5615 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5633 ^ (_e5633 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5566.x), _e5566.y), mix(mix((f32(((_e5654 ^ (_e5654 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5672 ^ (_e5672 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5566.x), mix((f32(((_e5691 ^ (_e5691 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5709 ^ (_e5709 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5566.x), _e5566.y), _e5566.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e4336))) * smoothstep((_e4339 + 0.08f), 0.95f, _e4336)) * _e5739) * 1.4f), 0f, 0.8f))) * (1f - ((_e5747 * 0.35f) * (1f - smoothstep(_e4339, (_e4339 + 0.07f), _e4336)))));
            }
            let _e5756 = phi_41380_;
            let _e5758 = phi_41378_;
            let _e5760 = phi_41374_;
            let _e5777 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e4335.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e4335.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e4335.y))))), 0.2f, _e4343);
            let _e5778 = mix(1f, _e5777, 0.6f);
            let _e5779 = dot(_e1428, _e1417);
            let _e5796 = mix(_e1428, _e4428, vec3(_e5758));
            let _e5798 = reflect(-(_e1423), _e1428);
            let _e5801 = global.member_29[0u];
            let _e5802 = (_e5801 > 0.5f);
            if _e5802 {
                let _e5804 = global.member_29;
                let _e5811 = ((_e5804.z * _e5796.x) - (_e5804.w * _e5796.z));
                let _e5815 = ((_e5804.w * _e5796.x) + (_e5804.z * _e5796.z));
                let _e5819 = (1.092548f * _e5811);
                local_36 = array<f32, 9>(0.282095f, (0.488603f * _e5796.y), (0.488603f * _e5815), (0.488603f * _e5811), (_e5819 * _e5796.y), ((1.092548f * _e5796.y) * _e5815), (0.315392f * (((3f * _e5815) * _e5815) - 1f)), (_e5819 * _e5815), (0.546274f * ((_e5811 * _e5811) - (_e5796.y * _e5796.y))));
                phi_41383_ = vec3<f32>(0f, 0f, 0f);
                phi_41382_ = 0i;
                loop {
                    let _e5834 = phi_41383_;
                    let _e5836 = phi_41382_;
                    local_84 = _e5834;
                    if (_e5836 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5840 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e5836, 0i)), 0i);
                        let _e5843 = local_36[_e5836];
                        phi_41383_ = (_e5834 + (_e5840.xyz * _e5843));
                        phi_41382_ = (_e5836 + 1i);
                    }
                }
                let _e5848 = local_84;
                let _e5852 = global.member_29[1u];
                let _e5870 = vec2<f32>(((atan2(((_e5804.z * _e5798.x) - (_e5804.w * _e5798.z)), -(((_e5804.w * _e5798.x) + (_e5804.z * _e5798.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5798.y, -1f, 1f)) * 0.31830987f));
                let _e5872 = ((_e5870 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e5873 = floor(_e5872);
                let _e5874 = (_e5872 - _e5873);
                let _e5876 = i32(_e5873.x);
                let _e5878 = i32(_e5873.y);
                phi_41384_ = _e5876;
                if (_e5876 < 0i) {
                    phi_41384_ = (_e5876 + 512i);
                }
                let _e5882 = phi_41384_;
                phi_41385_ = _e5882;
                if (_e5882 >= 512i) {
                    phi_41385_ = (_e5882 - 512i);
                }
                let _e5886 = phi_41385_;
                let _e5887 = (_e5886 + 1i);
                let _e5889 = select(_e5887, 0i, (_e5887 == 512i));
                let _e5891 = min((_e5878 + 1i), 255i);
                let _e5892 = max(_e5878, 0i);
                let _e5894 = textureLoad(global_5, vec2<i32>(_e5886, _e5892), 0i);
                let _e5897 = textureLoad(global_5, vec2<i32>(_e5889, _e5892), 0i);
                let _e5900 = textureLoad(global_5, vec2<i32>(_e5886, _e5891), 0i);
                let _e5903 = textureLoad(global_5, vec2<i32>(_e5889, _e5891), 0i);
                let _e5906 = vec3(_e5874.x);
                let _e5913 = ((_e5870 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e5914 = floor(_e5913);
                let _e5915 = (_e5913 - _e5914);
                let _e5917 = i32(_e5914.x);
                let _e5919 = i32(_e5914.y);
                phi_41391_ = _e5917;
                if (_e5917 < 0i) {
                    phi_41391_ = (_e5917 + 256i);
                }
                let _e5923 = phi_41391_;
                phi_41392_ = _e5923;
                if (_e5923 >= 256i) {
                    phi_41392_ = (_e5923 - 256i);
                }
                let _e5927 = phi_41392_;
                let _e5928 = (_e5927 + 1i);
                let _e5930 = select(_e5928, 0i, (_e5928 == 256i));
                let _e5932 = min((_e5919 + 1i), 127i);
                let _e5933 = max(_e5919, 0i);
                let _e5936 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e5927, _e5933)), 0i);
                let _e5940 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e5930, _e5933)), 0i);
                let _e5944 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e5927, _e5932)), 0i);
                let _e5948 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e5930, _e5932)), 0i);
                let _e5951 = vec3(_e5915.x);
                phi_41408_ = (mix(mix(mix(_e5894.xyz, _e5897.xyz, _e5906), mix(_e5900.xyz, _e5903.xyz, _e5906), vec3(_e5874.y)), mix(mix(_e5936.xyz, _e5940.xyz, _e5951), mix(_e5944.xyz, _e5948.xyz, _e5951), vec3(_e5915.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e5852);
                phi_41398_ = (max(_e5848, vec3<f32>(0f, 0f, 0f)) * _e5852);
            } else {
                let _e5960 = global.member_9;
                let _e5961 = _e5960.xyz;
                let _e5963 = global.member_8;
                let _e5964 = _e5963.xyz;
                let _e5972 = global.member_8[3u];
                let _e5973 = (mix(_e5961, _e5964, vec3(((_e5796.y * 0.5f) + 0.5f))) * _e5972);
                phi_41408_ = mix((mix(_e5961, _e5964, vec3(((_e5798.y * 0.5f) + 0.5f))) * _e5972), _e5973, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_41398_ = _e5973;
            }
            let _e5982 = phi_41408_;
            let _e5984 = phi_41398_;
            let _e5987 = global.member_34[1u];
            phi_41499_ = _e5984;
            if (_e5987 > 0.5f) {
                let _e5992 = global.member_34[0u];
                phi_41406_ = _e5984;
                phi_41405_ = 0i;
                loop {
                    let _e5995 = phi_41406_;
                    let _e5997 = phi_41405_;
                    local_139 = _e5995;
                    if (_e5997 < i32(_e5987)) {
                        let _e6000 = (8i * (i32(_e5992) + _e5997));
                        let _e6004 = global_4.member[(_e6000 + 3i)];
                        let _e6005 = bitcast<vec4<f32>>(_e6004);
                        let _e6008 = global_4.member[_e6000];
                        let _e6009 = bitcast<vec4<f32>>(_e6008);
                        let _e6013 = global_4.member[(_e6000 + 1i)];
                        let _e6014 = bitcast<vec4<f32>>(_e6013);
                        let _e6018 = global_4.member[(_e6000 + 2i)];
                        let _e6019 = bitcast<vec4<f32>>(_e6018);
                        let _e6020 = _e6009.xyz;
                        let _e6024 = _e6014.xyz;
                        let _e6028 = _e6019.xyz;
                        let _e6032 = vec3<f32>((dot(_e6020, _e1421) + _e6009.w), (dot(_e6024, _e1421) + _e6014.w), (dot(_e6028, _e1421) + _e6019.w));
                        let _e6033 = _e6005.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6037 = (_e6033 - abs(_e6032));
                                let _e6042 = min(_e6037.x, min(_e6037.y, _e6037.z));
                                if (_e6042 <= 0f) {
                                    phi_41690_ = 0f;
                                    break;
                                }
                                if (_e6005.w <= 0f) {
                                    phi_41690_ = 1f;
                                    break;
                                }
                                let _e6046 = min((_e6042 / _e6005.w), 1f);
                                phi_41690_ = ((_e6046 * _e6046) * (3f - (2f * _e6046)));
                                break;
                            }
                        }
                        let _e6052 = phi_41690_;
                        if (_e6052 <= 0f) {
                            phi_42942_ = _e5995;
                            continue;
                        }
                        let _e6057 = global_4.member[(_e6000 + 4i)];
                        let _e6059 = bitcast<vec4<f32>>(_e6057).xyz;
                        let _e6063 = global_4.member[(_e6000 + 5i)];
                        let _e6064 = bitcast<vec4<f32>>(_e6063);
                        let _e6069 = global_4.member[(_e6000 + 6i)][0u];
                        let _e6070 = bitcast<i32>(_e6069);
                        let _e6071 = dot(_e6020, _e5796);
                        let _e6072 = dot(_e6024, _e5796);
                        let _e6073 = dot(_e6028, _e5796);
                        let _e6074 = vec3<f32>(_e6071, _e6072, _e6073);
                        let _e6080 = ((_e1421 + (_e5796 * _e6064.x)) + (_e1423 * _e6064.y));
                        let _e6095 = clamp(((((vec3<f32>((dot(_e6020, _e6080) + _e6009.w), (dot(_e6024, _e6080) + _e6014.w), (dot(_e6028, _e6080) + _e6019.w)) + _e6033) / max((_e6033 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e6059) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e6059 - vec3<f32>(1f, 1f, 1f)));
                        let _e6096 = vec3<i32>(_e6059);
                        let _e6100 = min(vec3<i32>(_e6095), max((_e6096 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e6102 = (_e6095 - vec3<f32>(_e6100));
                        let _e6103 = (0.488603f * _e6072);
                        let _e6104 = (0.488603f * _e6073);
                        let _e6105 = (0.488603f * _e6071);
                        let _e6106 = (1.092548f * _e6071);
                        let _e6107 = (_e6106 * _e6072);
                        let _e6109 = ((1.092548f * _e6072) * _e6073);
                        let _e6113 = (0.315392f * (((3f * _e6073) * _e6073) - 1f));
                        let _e6114 = (_e6106 * _e6073);
                        let _e6118 = (0.546274f * ((_e6071 * _e6071) - (_e6072 * _e6072)));
                        let _e6119 = (_e6096 - vec3<i32>(1i, 1i, 1i));
                        let _e6120 = min(_e6100, _e6119);
                        let _e6131 = (_e6070 + ((_e6120.x + (_e6096.x * (_e6120.y + (_e6096.y * _e6120.z)))) * 4i));
                        let _e6132 = (vec3<f32>(1f, 1f, 1f) - _e6102);
                        let _e6139 = ((((((vec3<f32>(_e6120) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6059) * _e6033) * 2f) - _e6033) - _e6032);
                        let _e6145 = (dot((_e6139 * inverseSqrt(max(dot(_e6139, _e6139), 0.0000000001f))), _e6074) + 1f);
                        let _e6148 = (_e6132.x * _e6132.y);
                        let _e6155 = (_e6131 + 3i);
                        let _e6159 = global_4.member[_e6155][1u];
                        let _e6164 = (((_e6148 * _e6132.z) * ((0.25f * (_e6145 * _e6145)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6159).y > 0.5f)));
                        let _e6167 = global_4.member[_e6131];
                        let _e6171 = global_4.member[(_e6131 + 1i)];
                        let _e6175 = global_4.member[(_e6131 + 2i)];
                        let _e6178 = global_4.member[_e6155];
                        let _e6180 = unpack2x16float(_e6167.x);
                        let _e6182 = unpack2x16float(_e6167.y);
                        let _e6184 = unpack2x16float(_e6167.z);
                        let _e6186 = unpack2x16float(_e6167.w);
                        let _e6188 = unpack2x16float(_e6171.x);
                        let _e6190 = unpack2x16float(_e6171.y);
                        let _e6192 = unpack2x16float(_e6171.z);
                        let _e6194 = unpack2x16float(_e6171.w);
                        let _e6196 = unpack2x16float(_e6175.x);
                        let _e6198 = unpack2x16float(_e6175.y);
                        let _e6200 = unpack2x16float(_e6175.z);
                        let _e6202 = unpack2x16float(_e6175.w);
                        let _e6204 = unpack2x16float(_e6178.x);
                        let _e6260 = ((((((((((vec3<f32>(_e6180.x, _e6180.y, _e6182.x) * 0.282095f) + (vec3<f32>(_e6182.y, _e6184.x, _e6184.y) * _e6103)) + (vec3<f32>(_e6186.x, _e6186.y, _e6188.x) * _e6104)) + (vec3<f32>(_e6188.y, _e6190.x, _e6190.y) * _e6105)) + (vec3<f32>(_e6192.x, _e6192.y, _e6194.x) * _e6107)) + (vec3<f32>(_e6194.y, _e6196.x, _e6196.y) * _e6109)) + (vec3<f32>(_e6198.x, _e6198.y, _e6200.x) * _e6113)) + (vec3<f32>(_e6200.y, _e6202.x, _e6202.y) * _e6114)) + (vec3<f32>(_e6204.x, _e6204.y, unpack2x16float(_e6178.y).x) * _e6118)) * _e6164);
                        let _e6266 = min((_e6100 + vec3<i32>(1i, 0i, 0i)), _e6119);
                        let _e6275 = (_e6070 + ((_e6266.x + (_e6096.x * (_e6266.y + (_e6096.y * _e6266.z)))) * 4i));
                        let _e6282 = ((((((vec3<f32>(_e6266) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6059) * _e6033) * 2f) - _e6033) - _e6032);
                        let _e6288 = (dot((_e6282 * inverseSqrt(max(dot(_e6282, _e6282), 0.0000000001f))), _e6074) + 1f);
                        let _e6290 = (_e6102.x * _e6132.y);
                        let _e6296 = (_e6275 + 3i);
                        let _e6300 = global_4.member[_e6296][1u];
                        let _e6305 = (((_e6290 * _e6132.z) * ((0.25f * (_e6288 * _e6288)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6300).y > 0.5f)));
                        let _e6308 = global_4.member[_e6275];
                        let _e6312 = global_4.member[(_e6275 + 1i)];
                        let _e6316 = global_4.member[(_e6275 + 2i)];
                        let _e6319 = global_4.member[_e6296];
                        let _e6321 = unpack2x16float(_e6308.x);
                        let _e6323 = unpack2x16float(_e6308.y);
                        let _e6325 = unpack2x16float(_e6308.z);
                        let _e6327 = unpack2x16float(_e6308.w);
                        let _e6329 = unpack2x16float(_e6312.x);
                        let _e6331 = unpack2x16float(_e6312.y);
                        let _e6333 = unpack2x16float(_e6312.z);
                        let _e6335 = unpack2x16float(_e6312.w);
                        let _e6337 = unpack2x16float(_e6316.x);
                        let _e6339 = unpack2x16float(_e6316.y);
                        let _e6341 = unpack2x16float(_e6316.z);
                        let _e6343 = unpack2x16float(_e6316.w);
                        let _e6345 = unpack2x16float(_e6319.x);
                        let _e6401 = ((((((((((vec3<f32>(_e6321.x, _e6321.y, _e6323.x) * 0.282095f) + (vec3<f32>(_e6323.y, _e6325.x, _e6325.y) * _e6103)) + (vec3<f32>(_e6327.x, _e6327.y, _e6329.x) * _e6104)) + (vec3<f32>(_e6329.y, _e6331.x, _e6331.y) * _e6105)) + (vec3<f32>(_e6333.x, _e6333.y, _e6335.x) * _e6107)) + (vec3<f32>(_e6335.y, _e6337.x, _e6337.y) * _e6109)) + (vec3<f32>(_e6339.x, _e6339.y, _e6341.x) * _e6113)) + (vec3<f32>(_e6341.y, _e6343.x, _e6343.y) * _e6114)) + (vec3<f32>(_e6345.x, _e6345.y, unpack2x16float(_e6319.y).x) * _e6118)) * _e6305);
                        let _e6408 = min((_e6100 + vec3<i32>(0i, 1i, 0i)), _e6119);
                        let _e6417 = (_e6070 + ((_e6408.x + (_e6096.x * (_e6408.y + (_e6096.y * _e6408.z)))) * 4i));
                        let _e6424 = ((((((vec3<f32>(_e6408) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6059) * _e6033) * 2f) - _e6033) - _e6032);
                        let _e6430 = (dot((_e6424 * inverseSqrt(max(dot(_e6424, _e6424), 0.0000000001f))), _e6074) + 1f);
                        let _e6432 = (_e6132.x * _e6102.y);
                        let _e6438 = (_e6417 + 3i);
                        let _e6442 = global_4.member[_e6438][1u];
                        let _e6447 = (((_e6432 * _e6132.z) * ((0.25f * (_e6430 * _e6430)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6442).y > 0.5f)));
                        let _e6450 = global_4.member[_e6417];
                        let _e6454 = global_4.member[(_e6417 + 1i)];
                        let _e6458 = global_4.member[(_e6417 + 2i)];
                        let _e6461 = global_4.member[_e6438];
                        let _e6463 = unpack2x16float(_e6450.x);
                        let _e6465 = unpack2x16float(_e6450.y);
                        let _e6467 = unpack2x16float(_e6450.z);
                        let _e6469 = unpack2x16float(_e6450.w);
                        let _e6471 = unpack2x16float(_e6454.x);
                        let _e6473 = unpack2x16float(_e6454.y);
                        let _e6475 = unpack2x16float(_e6454.z);
                        let _e6477 = unpack2x16float(_e6454.w);
                        let _e6479 = unpack2x16float(_e6458.x);
                        let _e6481 = unpack2x16float(_e6458.y);
                        let _e6483 = unpack2x16float(_e6458.z);
                        let _e6485 = unpack2x16float(_e6458.w);
                        let _e6487 = unpack2x16float(_e6461.x);
                        let _e6543 = ((((((((((vec3<f32>(_e6463.x, _e6463.y, _e6465.x) * 0.282095f) + (vec3<f32>(_e6465.y, _e6467.x, _e6467.y) * _e6103)) + (vec3<f32>(_e6469.x, _e6469.y, _e6471.x) * _e6104)) + (vec3<f32>(_e6471.y, _e6473.x, _e6473.y) * _e6105)) + (vec3<f32>(_e6475.x, _e6475.y, _e6477.x) * _e6107)) + (vec3<f32>(_e6477.y, _e6479.x, _e6479.y) * _e6109)) + (vec3<f32>(_e6481.x, _e6481.y, _e6483.x) * _e6113)) + (vec3<f32>(_e6483.y, _e6485.x, _e6485.y) * _e6114)) + (vec3<f32>(_e6487.x, _e6487.y, unpack2x16float(_e6461.y).x) * _e6118)) * _e6447);
                        let _e6550 = min((_e6100 + vec3<i32>(1i, 1i, 0i)), _e6119);
                        let _e6559 = (_e6070 + ((_e6550.x + (_e6096.x * (_e6550.y + (_e6096.y * _e6550.z)))) * 4i));
                        let _e6566 = ((((((vec3<f32>(_e6550) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6059) * _e6033) * 2f) - _e6033) - _e6032);
                        let _e6572 = (dot((_e6566 * inverseSqrt(max(dot(_e6566, _e6566), 0.0000000001f))), _e6074) + 1f);
                        let _e6573 = (_e6102.x * _e6102.y);
                        let _e6579 = (_e6559 + 3i);
                        let _e6583 = global_4.member[_e6579][1u];
                        let _e6588 = (((_e6573 * _e6132.z) * ((0.25f * (_e6572 * _e6572)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6583).y > 0.5f)));
                        let _e6591 = global_4.member[_e6559];
                        let _e6595 = global_4.member[(_e6559 + 1i)];
                        let _e6599 = global_4.member[(_e6559 + 2i)];
                        let _e6602 = global_4.member[_e6579];
                        let _e6604 = unpack2x16float(_e6591.x);
                        let _e6606 = unpack2x16float(_e6591.y);
                        let _e6608 = unpack2x16float(_e6591.z);
                        let _e6610 = unpack2x16float(_e6591.w);
                        let _e6612 = unpack2x16float(_e6595.x);
                        let _e6614 = unpack2x16float(_e6595.y);
                        let _e6616 = unpack2x16float(_e6595.z);
                        let _e6618 = unpack2x16float(_e6595.w);
                        let _e6620 = unpack2x16float(_e6599.x);
                        let _e6622 = unpack2x16float(_e6599.y);
                        let _e6624 = unpack2x16float(_e6599.z);
                        let _e6626 = unpack2x16float(_e6599.w);
                        let _e6628 = unpack2x16float(_e6602.x);
                        let _e6684 = ((((((((((vec3<f32>(_e6604.x, _e6604.y, _e6606.x) * 0.282095f) + (vec3<f32>(_e6606.y, _e6608.x, _e6608.y) * _e6103)) + (vec3<f32>(_e6610.x, _e6610.y, _e6612.x) * _e6104)) + (vec3<f32>(_e6612.y, _e6614.x, _e6614.y) * _e6105)) + (vec3<f32>(_e6616.x, _e6616.y, _e6618.x) * _e6107)) + (vec3<f32>(_e6618.y, _e6620.x, _e6620.y) * _e6109)) + (vec3<f32>(_e6622.x, _e6622.y, _e6624.x) * _e6113)) + (vec3<f32>(_e6624.y, _e6626.x, _e6626.y) * _e6114)) + (vec3<f32>(_e6628.x, _e6628.y, unpack2x16float(_e6602.y).x) * _e6118)) * _e6588);
                        let _e6691 = min((_e6100 + vec3<i32>(0i, 0i, 1i)), _e6119);
                        let _e6700 = (_e6070 + ((_e6691.x + (_e6096.x * (_e6691.y + (_e6096.y * _e6691.z)))) * 4i));
                        let _e6707 = ((((((vec3<f32>(_e6691) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6059) * _e6033) * 2f) - _e6033) - _e6032);
                        let _e6713 = (dot((_e6707 * inverseSqrt(max(dot(_e6707, _e6707), 0.0000000001f))), _e6074) + 1f);
                        let _e6720 = (_e6700 + 3i);
                        let _e6724 = global_4.member[_e6720][1u];
                        let _e6729 = (((_e6148 * _e6102.z) * ((0.25f * (_e6713 * _e6713)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6724).y > 0.5f)));
                        let _e6732 = global_4.member[_e6700];
                        let _e6736 = global_4.member[(_e6700 + 1i)];
                        let _e6740 = global_4.member[(_e6700 + 2i)];
                        let _e6743 = global_4.member[_e6720];
                        let _e6745 = unpack2x16float(_e6732.x);
                        let _e6747 = unpack2x16float(_e6732.y);
                        let _e6749 = unpack2x16float(_e6732.z);
                        let _e6751 = unpack2x16float(_e6732.w);
                        let _e6753 = unpack2x16float(_e6736.x);
                        let _e6755 = unpack2x16float(_e6736.y);
                        let _e6757 = unpack2x16float(_e6736.z);
                        let _e6759 = unpack2x16float(_e6736.w);
                        let _e6761 = unpack2x16float(_e6740.x);
                        let _e6763 = unpack2x16float(_e6740.y);
                        let _e6765 = unpack2x16float(_e6740.z);
                        let _e6767 = unpack2x16float(_e6740.w);
                        let _e6769 = unpack2x16float(_e6743.x);
                        let _e6825 = ((((((((((vec3<f32>(_e6745.x, _e6745.y, _e6747.x) * 0.282095f) + (vec3<f32>(_e6747.y, _e6749.x, _e6749.y) * _e6103)) + (vec3<f32>(_e6751.x, _e6751.y, _e6753.x) * _e6104)) + (vec3<f32>(_e6753.y, _e6755.x, _e6755.y) * _e6105)) + (vec3<f32>(_e6757.x, _e6757.y, _e6759.x) * _e6107)) + (vec3<f32>(_e6759.y, _e6761.x, _e6761.y) * _e6109)) + (vec3<f32>(_e6763.x, _e6763.y, _e6765.x) * _e6113)) + (vec3<f32>(_e6765.y, _e6767.x, _e6767.y) * _e6114)) + (vec3<f32>(_e6769.x, _e6769.y, unpack2x16float(_e6743.y).x) * _e6118)) * _e6729);
                        let _e6832 = min((_e6100 + vec3<i32>(1i, 0i, 1i)), _e6119);
                        let _e6841 = (_e6070 + ((_e6832.x + (_e6096.x * (_e6832.y + (_e6096.y * _e6832.z)))) * 4i));
                        let _e6848 = ((((((vec3<f32>(_e6832) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6059) * _e6033) * 2f) - _e6033) - _e6032);
                        let _e6854 = (dot((_e6848 * inverseSqrt(max(dot(_e6848, _e6848), 0.0000000001f))), _e6074) + 1f);
                        let _e6860 = (_e6841 + 3i);
                        let _e6864 = global_4.member[_e6860][1u];
                        let _e6869 = (((_e6290 * _e6102.z) * ((0.25f * (_e6854 * _e6854)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6864).y > 0.5f)));
                        let _e6872 = global_4.member[_e6841];
                        let _e6876 = global_4.member[(_e6841 + 1i)];
                        let _e6880 = global_4.member[(_e6841 + 2i)];
                        let _e6883 = global_4.member[_e6860];
                        let _e6885 = unpack2x16float(_e6872.x);
                        let _e6887 = unpack2x16float(_e6872.y);
                        let _e6889 = unpack2x16float(_e6872.z);
                        let _e6891 = unpack2x16float(_e6872.w);
                        let _e6893 = unpack2x16float(_e6876.x);
                        let _e6895 = unpack2x16float(_e6876.y);
                        let _e6897 = unpack2x16float(_e6876.z);
                        let _e6899 = unpack2x16float(_e6876.w);
                        let _e6901 = unpack2x16float(_e6880.x);
                        let _e6903 = unpack2x16float(_e6880.y);
                        let _e6905 = unpack2x16float(_e6880.z);
                        let _e6907 = unpack2x16float(_e6880.w);
                        let _e6909 = unpack2x16float(_e6883.x);
                        let _e6965 = ((((((((((vec3<f32>(_e6885.x, _e6885.y, _e6887.x) * 0.282095f) + (vec3<f32>(_e6887.y, _e6889.x, _e6889.y) * _e6103)) + (vec3<f32>(_e6891.x, _e6891.y, _e6893.x) * _e6104)) + (vec3<f32>(_e6893.y, _e6895.x, _e6895.y) * _e6105)) + (vec3<f32>(_e6897.x, _e6897.y, _e6899.x) * _e6107)) + (vec3<f32>(_e6899.y, _e6901.x, _e6901.y) * _e6109)) + (vec3<f32>(_e6903.x, _e6903.y, _e6905.x) * _e6113)) + (vec3<f32>(_e6905.y, _e6907.x, _e6907.y) * _e6114)) + (vec3<f32>(_e6909.x, _e6909.y, unpack2x16float(_e6883.y).x) * _e6118)) * _e6869);
                        let _e6972 = min((_e6100 + vec3<i32>(0i, 1i, 1i)), _e6119);
                        let _e6981 = (_e6070 + ((_e6972.x + (_e6096.x * (_e6972.y + (_e6096.y * _e6972.z)))) * 4i));
                        let _e6988 = ((((((vec3<f32>(_e6972) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6059) * _e6033) * 2f) - _e6033) - _e6032);
                        let _e6994 = (dot((_e6988 * inverseSqrt(max(dot(_e6988, _e6988), 0.0000000001f))), _e6074) + 1f);
                        let _e7000 = (_e6981 + 3i);
                        let _e7004 = global_4.member[_e7000][1u];
                        let _e7009 = (((_e6432 * _e6102.z) * ((0.25f * (_e6994 * _e6994)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7004).y > 0.5f)));
                        let _e7012 = global_4.member[_e6981];
                        let _e7016 = global_4.member[(_e6981 + 1i)];
                        let _e7020 = global_4.member[(_e6981 + 2i)];
                        let _e7023 = global_4.member[_e7000];
                        let _e7025 = unpack2x16float(_e7012.x);
                        let _e7027 = unpack2x16float(_e7012.y);
                        let _e7029 = unpack2x16float(_e7012.z);
                        let _e7031 = unpack2x16float(_e7012.w);
                        let _e7033 = unpack2x16float(_e7016.x);
                        let _e7035 = unpack2x16float(_e7016.y);
                        let _e7037 = unpack2x16float(_e7016.z);
                        let _e7039 = unpack2x16float(_e7016.w);
                        let _e7041 = unpack2x16float(_e7020.x);
                        let _e7043 = unpack2x16float(_e7020.y);
                        let _e7045 = unpack2x16float(_e7020.z);
                        let _e7047 = unpack2x16float(_e7020.w);
                        let _e7049 = unpack2x16float(_e7023.x);
                        let _e7105 = ((((((((((vec3<f32>(_e7025.x, _e7025.y, _e7027.x) * 0.282095f) + (vec3<f32>(_e7027.y, _e7029.x, _e7029.y) * _e6103)) + (vec3<f32>(_e7031.x, _e7031.y, _e7033.x) * _e6104)) + (vec3<f32>(_e7033.y, _e7035.x, _e7035.y) * _e6105)) + (vec3<f32>(_e7037.x, _e7037.y, _e7039.x) * _e6107)) + (vec3<f32>(_e7039.y, _e7041.x, _e7041.y) * _e6109)) + (vec3<f32>(_e7043.x, _e7043.y, _e7045.x) * _e6113)) + (vec3<f32>(_e7045.y, _e7047.x, _e7047.y) * _e6114)) + (vec3<f32>(_e7049.x, _e7049.y, unpack2x16float(_e7023.y).x) * _e6118)) * _e7009);
                        let _e7112 = min((_e6100 + vec3<i32>(1i, 1i, 1i)), _e6119);
                        let _e7121 = (_e6070 + ((_e7112.x + (_e6096.x * (_e7112.y + (_e6096.y * _e7112.z)))) * 4i));
                        let _e7128 = ((((((vec3<f32>(_e7112) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6059) * _e6033) * 2f) - _e6033) - _e6032);
                        let _e7134 = (dot((_e7128 * inverseSqrt(max(dot(_e7128, _e7128), 0.0000000001f))), _e6074) + 1f);
                        let _e7140 = (_e7121 + 3i);
                        let _e7144 = global_4.member[_e7140][1u];
                        let _e7149 = (((_e6573 * _e6102.z) * ((0.25f * (_e7134 * _e7134)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7144).y > 0.5f)));
                        let _e7152 = global_4.member[_e7121];
                        let _e7156 = global_4.member[(_e7121 + 1i)];
                        let _e7160 = global_4.member[(_e7121 + 2i)];
                        let _e7163 = global_4.member[_e7140];
                        let _e7165 = unpack2x16float(_e7152.x);
                        let _e7167 = unpack2x16float(_e7152.y);
                        let _e7169 = unpack2x16float(_e7152.z);
                        let _e7171 = unpack2x16float(_e7152.w);
                        let _e7173 = unpack2x16float(_e7156.x);
                        let _e7175 = unpack2x16float(_e7156.y);
                        let _e7177 = unpack2x16float(_e7156.z);
                        let _e7179 = unpack2x16float(_e7156.w);
                        let _e7181 = unpack2x16float(_e7160.x);
                        let _e7183 = unpack2x16float(_e7160.y);
                        let _e7185 = unpack2x16float(_e7160.z);
                        let _e7187 = unpack2x16float(_e7160.w);
                        let _e7189 = unpack2x16float(_e7163.x);
                        let _e7245 = ((((((((((vec3<f32>(_e7165.x, _e7165.y, _e7167.x) * 0.282095f) + (vec3<f32>(_e7167.y, _e7169.x, _e7169.y) * _e6103)) + (vec3<f32>(_e7171.x, _e7171.y, _e7173.x) * _e6104)) + (vec3<f32>(_e7173.y, _e7175.x, _e7175.y) * _e6105)) + (vec3<f32>(_e7177.x, _e7177.y, _e7179.x) * _e6107)) + (vec3<f32>(_e7179.y, _e7181.x, _e7181.y) * _e6109)) + (vec3<f32>(_e7183.x, _e7183.y, _e7185.x) * _e6113)) + (vec3<f32>(_e7185.y, _e7187.x, _e7187.y) * _e6114)) + (vec3<f32>(_e7189.x, _e7189.y, unpack2x16float(_e7163.y).x) * _e6118)) * _e7149);
                        let _e7250 = (((((((vec4<f32>(_e6260.x, _e6260.y, _e6260.z, _e6164) + vec4<f32>(_e6401.x, _e6401.y, _e6401.z, _e6305)) + vec4<f32>(_e6543.x, _e6543.y, _e6543.z, _e6447)) + vec4<f32>(_e6684.x, _e6684.y, _e6684.z, _e6588)) + vec4<f32>(_e6825.x, _e6825.y, _e6825.z, _e6729)) + vec4<f32>(_e6965.x, _e6965.y, _e6965.z, _e6869)) + vec4<f32>(_e7105.x, _e7105.y, _e7105.z, _e7009)) + vec4<f32>(_e7245.x, _e7245.y, _e7245.z, _e7149));
                        phi_42943_ = _e5995;
                        if (_e7250.w > 0.00001f) {
                            phi_42943_ = mix(_e5995, ((max(_e7250.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e7250.w)) * _e6064.z), vec3(_e6052));
                        }
                        let _e7262 = phi_42943_;
                        phi_42942_ = _e7262;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7264 = phi_42942_;
                        phi_41406_ = _e7264;
                        phi_41405_ = (_e5997 + 1i);
                    }
                }
                let _e14991 = local_139;
                phi_41499_ = _e14991;
            }
            let _e7267 = phi_41499_;
            let _e7270 = global.member_34[0u];
            phi_41520_ = _e5982;
            if (_e7270 > 0.5f) {
                phi_41477_ = vec3<f32>(0f, 0f, 0f);
                phi_41411_ = 0f;
                phi_41410_ = 0i;
                loop {
                    let _e7274 = phi_41477_;
                    let _e7276 = phi_41411_;
                    let _e7278 = phi_41410_;
                    local_85 = _e7276;
                    local_86 = _e7274;
                    if (_e7278 < i32(_e7270)) {
                        if (_e7276 > 0.999f) {
                            break;
                        }
                        let _e7281 = (_e7278 * 8i);
                        let _e7284 = global_4.member[_e7281];
                        let _e7285 = bitcast<vec4<f32>>(_e7284);
                        let _e7289 = global_4.member[(_e7281 + 1i)];
                        let _e7290 = bitcast<vec4<f32>>(_e7289);
                        let _e7294 = global_4.member[(_e7281 + 2i)];
                        let _e7295 = bitcast<vec4<f32>>(_e7294);
                        let _e7296 = _e7285.xyz;
                        let _e7300 = _e7290.xyz;
                        let _e7304 = _e7295.xyz;
                        let _e7308 = vec3<f32>((dot(_e7296, _e1421) + _e7285.w), (dot(_e7300, _e1421) + _e7290.w), (dot(_e7304, _e1421) + _e7295.w));
                        let _e7312 = global_4.member[(_e7281 + 3i)];
                        let _e7313 = bitcast<vec4<f32>>(_e7312);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7318 = (_e7313.xyz - abs(_e7308));
                                let _e7323 = min(_e7318.x, min(_e7318.y, _e7318.z));
                                if (_e7323 <= 0f) {
                                    phi_41412_ = 0f;
                                    break;
                                }
                                if (_e7313.w <= 0f) {
                                    phi_41412_ = 1f;
                                    break;
                                }
                                let _e7327 = min((_e7323 / _e7313.w), 1f);
                                phi_41412_ = ((_e7327 * _e7327) * (3f - (2f * _e7327)));
                                break;
                            }
                        }
                        let _e7333 = phi_41412_;
                        if (_e7333 <= 0f) {
                            phi_42948_ = _e7274;
                            phi_42947_ = _e7276;
                            continue;
                        }
                        let _e7338 = global_4.member[(_e7281 + 4i)];
                        let _e7339 = bitcast<vec4<f32>>(_e7338);
                        let _e7343 = global_4.member[(_e7281 + 5i)];
                        let _e7344 = bitcast<vec4<f32>>(_e7343);
                        let _e7348 = vec3<f32>(dot(_e7296, _e5798), dot(_e7300, _e5798), dot(_e7304, _e5798));
                        if (_e7339.w > 0.5f) {
                            let _e7351 = _e7339.xyz;
                            let _e7353 = -(_e7351);
                            let _e7354 = clamp(_e7308, _e7353, _e7351);
                            let _e7358 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7348));
                            let _e7362 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7353, _e7351, step(vec3<f32>(0f, 0f, 0f), _e7348)) - _e7354) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7348, _e7358)), _e7358);
                            let _e7371 = ((_e7354 + (_e7348 * max(min(_e7362.x, min(_e7362.y, _e7362.z)), 0f))) - _e7344.xyz);
                            if (dot(_e7371, _e7371) > 0.000000000001f) {
                                phi_41413_ = normalize(_e7371);
                            } else {
                                phi_41413_ = _e7348;
                            }
                            let _e7376 = phi_41413_;
                            phi_41414_ = _e7376;
                        } else {
                            phi_41414_ = _e7348;
                        }
                        let _e7378 = phi_41414_;
                        let _e7383 = global_4.member[(_e7281 + 6i)][0u];
                        let _e7384 = bitcast<i32>(_e7383);
                        let _e7395 = vec2<f32>(((atan2(_e7378.x, -(_e7378.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7378.y, -1f, 1f)) * 0.31830987f));
                        let _e7397 = ((_e7395 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7398 = floor(_e7397);
                        let _e7399 = (_e7397 - _e7398);
                        let _e7401 = i32(_e7398.x);
                        let _e7403 = i32(_e7398.y);
                        phi_41415_ = _e7401;
                        if (_e7401 < 0i) {
                            phi_41415_ = (_e7401 + 256i);
                        }
                        let _e7407 = phi_41415_;
                        phi_41416_ = _e7407;
                        if (_e7407 >= 256i) {
                            phi_41416_ = (_e7407 - 256i);
                        }
                        let _e7411 = phi_41416_;
                        let _e7412 = (_e7411 + 1i);
                        let _e7414 = select(_e7412, 0i, (_e7412 == 256i));
                        let _e7419 = (_e7384 + (max(_e7403, 0i) * 256i));
                        let _e7420 = (_e7419 + _e7411);
                        let _e7425 = global_4.member[(_e7420 >> bitcast<u32>(1i))];
                        if ((_e7420 & 1i) == 0i) {
                            phi_41422_ = _e7425.xy;
                        } else {
                            phi_41422_ = _e7425.zw;
                        }
                        let _e7431 = phi_41422_;
                        let _e7433 = unpack2x16float(_e7431.x);
                        let _e7440 = (_e7419 + _e7414);
                        let _e7445 = global_4.member[(_e7440 >> bitcast<u32>(1i))];
                        if ((_e7440 & 1i) == 0i) {
                            phi_41424_ = _e7445.xy;
                        } else {
                            phi_41424_ = _e7445.zw;
                        }
                        let _e7451 = phi_41424_;
                        let _e7453 = unpack2x16float(_e7451.x);
                        let _e7461 = (_e7384 + (min((_e7403 + 1i), 127i) * 256i));
                        let _e7462 = (_e7461 + _e7411);
                        let _e7467 = global_4.member[(_e7462 >> bitcast<u32>(1i))];
                        if ((_e7462 & 1i) == 0i) {
                            phi_41427_ = _e7467.xy;
                        } else {
                            phi_41427_ = _e7467.zw;
                        }
                        let _e7473 = phi_41427_;
                        let _e7475 = unpack2x16float(_e7473.x);
                        let _e7482 = (_e7461 + _e7414);
                        let _e7487 = global_4.member[(_e7482 >> bitcast<u32>(1i))];
                        if ((_e7482 & 1i) == 0i) {
                            phi_41428_ = _e7487.xy;
                        } else {
                            phi_41428_ = _e7487.zw;
                        }
                        let _e7493 = phi_41428_;
                        let _e7495 = unpack2x16float(_e7493.x);
                        let _e7503 = vec3(_e7399.x);
                        let _e7509 = (_e7384 + 32768i);
                        let _e7511 = ((_e7395 * vec2<f32>(128f, 64f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7512 = floor(_e7511);
                        let _e7513 = (_e7511 - _e7512);
                        let _e7515 = i32(_e7512.x);
                        let _e7517 = i32(_e7512.y);
                        phi_41429_ = _e7515;
                        if (_e7515 < 0i) {
                            phi_41429_ = (_e7515 + 128i);
                        }
                        let _e7521 = phi_41429_;
                        phi_41430_ = _e7521;
                        if (_e7521 >= 128i) {
                            phi_41430_ = (_e7521 - 128i);
                        }
                        let _e7525 = phi_41430_;
                        let _e7526 = (_e7525 + 1i);
                        let _e7528 = select(_e7526, 0i, (_e7526 == 128i));
                        let _e7533 = (_e7509 + (max(_e7517, 0i) * 128i));
                        let _e7534 = (_e7533 + _e7525);
                        let _e7539 = global_4.member[(_e7534 >> bitcast<u32>(1i))];
                        if ((_e7534 & 1i) == 0i) {
                            phi_41436_ = _e7539.xy;
                        } else {
                            phi_41436_ = _e7539.zw;
                        }
                        let _e7545 = phi_41436_;
                        let _e7547 = unpack2x16float(_e7545.x);
                        let _e7554 = (_e7533 + _e7528);
                        let _e7559 = global_4.member[(_e7554 >> bitcast<u32>(1i))];
                        if ((_e7554 & 1i) == 0i) {
                            phi_41438_ = _e7559.xy;
                        } else {
                            phi_41438_ = _e7559.zw;
                        }
                        let _e7565 = phi_41438_;
                        let _e7567 = unpack2x16float(_e7565.x);
                        let _e7575 = (_e7509 + (min((_e7517 + 1i), 63i) * 128i));
                        let _e7576 = (_e7575 + _e7525);
                        let _e7581 = global_4.member[(_e7576 >> bitcast<u32>(1i))];
                        if ((_e7576 & 1i) == 0i) {
                            phi_41441_ = _e7581.xy;
                        } else {
                            phi_41441_ = _e7581.zw;
                        }
                        let _e7587 = phi_41441_;
                        let _e7589 = unpack2x16float(_e7587.x);
                        let _e7596 = (_e7575 + _e7528);
                        let _e7601 = global_4.member[(_e7596 >> bitcast<u32>(1i))];
                        if ((_e7596 & 1i) == 0i) {
                            phi_41442_ = _e7601.xy;
                        } else {
                            phi_41442_ = _e7601.zw;
                        }
                        let _e7607 = phi_41442_;
                        let _e7609 = unpack2x16float(_e7607.x);
                        let _e7617 = vec3(_e7513.x);
                        let _e7627 = (_e7333 * (1f - _e7276));
                        phi_42948_ = (_e7274 + ((mix(mix(mix(vec3<f32>(_e7433.x, _e7433.y, unpack2x16float(_e7431.y).x), vec3<f32>(_e7453.x, _e7453.y, unpack2x16float(_e7451.y).x), _e7503), mix(vec3<f32>(_e7475.x, _e7475.y, unpack2x16float(_e7473.y).x), vec3<f32>(_e7495.x, _e7495.y, unpack2x16float(_e7493.y).x), _e7503), vec3(_e7399.y)), mix(mix(vec3<f32>(_e7547.x, _e7547.y, unpack2x16float(_e7545.y).x), vec3<f32>(_e7567.x, _e7567.y, unpack2x16float(_e7565.y).x), _e7617), mix(vec3<f32>(_e7589.x, _e7589.y, unpack2x16float(_e7587.y).x), vec3<f32>(_e7609.x, _e7609.y, unpack2x16float(_e7607.y).x), _e7617), vec3(_e7513.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e7344.w) * _e7627));
                        phi_42947_ = (_e7276 + _e7627);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7632 = phi_42948_;
                        let _e7634 = phi_42947_;
                        phi_41477_ = _e7632;
                        phi_41411_ = _e7634;
                        phi_41410_ = (_e7278 + 1i);
                    }
                }
                let _e7637 = local_85;
                let _e7641 = local_86;
                phi_41520_ = (_e7641 + (_e5982 * (1f - _e7637)));
            }
            let _e7644 = phi_41520_;
            let _e7647 = ((((vec3(((max(((dot(_e4428, _e1417) * 0.65f) + (_e5779 * 0.35f)), 0f) * _e5758) + (max(((_e5779 + 0.3f) * 0.7692308f), 0f) * _e5756))) * _e2070) * _e2061) * _e5778) + ((_e7267 * _e2157) * _e5777));
            let _e7649 = max(dot(_e1428, _e1423), 0.0001f);
            let _e7650 = clamp(_e5779, 0f, 1f);
            let _e7658 = clamp(dot(_e1428, _e1425), 0f, 1f);
            let _e7661 = (((_e7658 * _e7658) * -0.999976f) + 1f);
            let _e7667 = sqrt((((_e7649 * _e7649) * 0.999976f) + 0.00002401f));
            let _e7683 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1423, _e1425), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e7661) * _e7661) * max(((_e7650 * _e7667) + (_e7649 * sqrt((((_e7650 * _e7650) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e7650) * _e2070) * _e2061) * _e5778);
            let _e7686 = global.member_13[3u];
            phi_41592_ = _e7647;
            phi_41555_ = _e7683;
            if (_e7686 > 0.5f) {
                let _e7689 = global.member_11;
                let _e7694 = global.member_11[3u];
                let _e7696 = global_3;
                let _e7699 = global.member_12;
                let _e7704 = global.member_13;
                let _e7707 = clamp(floor((_e7696.xy * _e7699.xy)), vec2<f32>(0f, 0f), (_e7704.xy - vec2<f32>(1f, 1f)));
                let _e7712 = global.member_12[2u];
                let _e7716 = global.member_12[3u];
                let _e7721 = global.member_13[2u];
                let _e7726 = global.member_13[1u];
                let _e7732 = global.member_13[0u];
                let _e7736 = u32(((((clamp(floor(((log2(max((dot(_e7689.xyz, _e1421) + _e7694), 0.000001f)) * _e7712) + _e7716)), 0f, (_e7721 - 1f)) * _e7726) + _e7707.y) * _e7732) + _e7707.x));
                let _e7743 = global_21.member[(_e7736 >> bitcast<u32>(2i))][(_e7736 & 3u)];
                let _e7744 = (_e7743 & 65535u);
                phi_41593_ = _e7647;
                phi_41556_ = _e7683;
                phi_41552_ = _e7744;
                loop {
                    let _e7748 = phi_41593_;
                    let _e7750 = phi_41556_;
                    let _e7752 = phi_41552_;
                    local_140 = _e7748;
                    local_141 = _e7750;
                    if (_e7752 < (_e7744 + (_e7743 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7755 = (_e7752 / 3u);
                        let _e7762 = global_22.member[(_e7755 >> bitcast<u32>(2i))][(_e7755 & 3u)];
                        let _e7768 = ((_e7762 >> bitcast<u32>(((_e7752 - (_e7755 * 3u)) * 10u))) & 1023u);
                        let _e7771 = global_17.member[_e7768];
                        let _e7773 = (_e7771.xyz - _e1421);
                        let _e7774 = dot(_e7773, _e7773);
                        let _e7776 = (_e7774 * _e7771.w);
                        let _e7779 = clamp((1f - (_e7776 * _e7776)), 0f, 1f);
                        let _e7782 = (_e7773 * inverseSqrt(max(_e7774, 0.00000001f)));
                        let _e7785 = global_19.member[_e7768];
                        let _e7788 = global_20.member[_e7768];
                        let _e7796 = clamp(((dot(-(_e7782), _e7788.xyz) * _e7785.w) + _e7788.w), 0f, 1f);
                        let _e7804 = ((_e7785.xyz * ((((_e7779 * _e7779) * _e7796) * _e7796) / max(_e7774, 0.0001f))) * _e5778);
                        let _e7805 = dot(_e1428, _e7782);
                        let _e7821 = normalize((_e7782 + _e1423));
                        let _e7822 = clamp(_e7805, 0f, 1f);
                        let _e7830 = clamp(dot(_e1428, _e7821), 0f, 1f);
                        let _e7833 = (((_e7830 * _e7830) * -0.999976f) + 1f);
                        phi_41593_ = (_e7748 + (vec3(((max(((dot(_e4428, _e7782) * 0.65f) + (_e7805 * 0.35f)), 0f) * _e5758) + (max(((_e7805 + 0.3f) * 0.7692308f), 0f) * _e5756))) * _e7804));
                        phi_41556_ = (_e7750 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1423, _e7821), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e7833) * _e7833) * max(((_e7822 * _e7667) + (_e7649 * sqrt((((_e7822 * _e7822) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e7822) * _e7804));
                        phi_41552_ = (_e7752 + bitcast<u32>(1i));
                    }
                }
                let _e15020 = local_140;
                phi_41592_ = _e15020;
                let _e15023 = local_141;
                phi_41555_ = _e15023;
            }
            let _e7854 = phi_41592_;
            let _e7856 = phi_41555_;
            if _e5802 {
                let _e7861 = textureSample(global_7, global_8, (((vec2<f32>(_e7649, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_41553_ = _e7861.xy;
            } else {
                phi_41553_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e7649))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e7871 = phi_41553_;
            let _e7876 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e7871.x) + vec3(_e7871.y));
            let _e7880 = (_e7856 + ((_e7876 * _e7644) * mix(1f, _e5777, 0.7f)));
            phi_42363_ = _e7880;
            phi_41726_ = ((((_e5760 * _e2063) * _e7854) * (vec3<f32>(1f, 1f, 1f) - _e7876)) + _e7880);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e7888 = global_23.member_3[1u];
                    let _e7891 = global_23.member_3[0u];
                    if ((_e7891 <= 0f) || (_e7888 <= 0f)) {
                        phi_40598_ = _e1413;
                        break;
                    }
                    let _e7895 = global_12;
                    let _e7896 = dpdx(_e7895);
                    let _e7897 = dpdy(_e7895);
                    let _e7901 = (max(length(_e7896), length(_e7897)) * _e7888);
                    let _e7903 = (1f - smoothstep(0.25f, 0.7f, _e7901));
                    if (_e7903 <= 0f) {
                        phi_40598_ = _e1413;
                        break;
                    }
                    let _e7905 = (_e7895 * _e7888);
                    let _e7906 = floor(_e7905);
                    let _e7907 = (_e7905 - _e7906);
                    let _e7911 = ((_e7907 * _e7907) * (vec3<f32>(3f, 3f, 3f) - (_e7907 * 2f)));
                    let _e7916 = bitcast<vec3<u32>>(vec3<i32>(_e7906));
                    let _e7925 = ((((_e7916.x * 1597334677u) ^ (_e7916.y * 3812015801u)) ^ (_e7916.z * 2798796415u)) * 1597334677u);
                    let _e7930 = f32(((_e7925 ^ (_e7925 >> bitcast<u32>(16i))) & 65535u));
                    let _e7931 = (_e7930 * 0.000015259022f);
                    let _e7934 = bitcast<vec3<u32>>(vec3<i32>((_e7906 + vec3<f32>(1f, 0f, 0f))));
                    let _e7943 = ((((_e7934.x * 1597334677u) ^ (_e7934.y * 3812015801u)) ^ (_e7934.z * 2798796415u)) * 1597334677u);
                    let _e7949 = (f32(((_e7943 ^ (_e7943 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7952 = bitcast<vec3<u32>>(vec3<i32>((_e7906 + vec3<f32>(0f, 1f, 0f))));
                    let _e7961 = ((((_e7952.x * 1597334677u) ^ (_e7952.y * 3812015801u)) ^ (_e7952.z * 2798796415u)) * 1597334677u);
                    let _e7967 = (f32(((_e7961 ^ (_e7961 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7970 = bitcast<vec3<u32>>(vec3<i32>((_e7906 + vec3<f32>(1f, 1f, 0f))));
                    let _e7979 = ((((_e7970.x * 1597334677u) ^ (_e7970.y * 3812015801u)) ^ (_e7970.z * 2798796415u)) * 1597334677u);
                    let _e7985 = (f32(((_e7979 ^ (_e7979 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7988 = bitcast<vec3<u32>>(vec3<i32>((_e7906 + vec3<f32>(0f, 0f, 1f))));
                    let _e7997 = ((((_e7988.x * 1597334677u) ^ (_e7988.y * 3812015801u)) ^ (_e7988.z * 2798796415u)) * 1597334677u);
                    let _e8003 = (f32(((_e7997 ^ (_e7997 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8006 = bitcast<vec3<u32>>(vec3<i32>((_e7906 + vec3<f32>(1f, 0f, 1f))));
                    let _e8015 = ((((_e8006.x * 1597334677u) ^ (_e8006.y * 3812015801u)) ^ (_e8006.z * 2798796415u)) * 1597334677u);
                    let _e8021 = (f32(((_e8015 ^ (_e8015 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8024 = bitcast<vec3<u32>>(vec3<i32>((_e7906 + vec3<f32>(0f, 1f, 1f))));
                    let _e8033 = ((((_e8024.x * 1597334677u) ^ (_e8024.y * 3812015801u)) ^ (_e8024.z * 2798796415u)) * 1597334677u);
                    let _e8039 = (f32(((_e8033 ^ (_e8033 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8042 = bitcast<vec3<u32>>(vec3<i32>((_e7906 + vec3<f32>(1f, 1f, 1f))));
                    let _e8051 = ((((_e8042.x * 1597334677u) ^ (_e8042.y * 3812015801u)) ^ (_e8042.z * 2798796415u)) * 1597334677u);
                    let _e8058 = (_e7949 - _e7931);
                    let _e8059 = (_e7967 - _e7931);
                    let _e8060 = (_e8003 - _e7931);
                    let _e8061 = (_e7931 - _e7949);
                    let _e8063 = ((_e8061 - _e7967) + _e7985);
                    let _e8066 = (((_e7931 - _e7967) - _e8003) + _e8039);
                    let _e8068 = ((_e8061 - _e8003) + _e8021);
                    let _e8076 = ((((((((_e7930 * -0.000015259022f) + _e7949) + _e7967) - _e7985) + _e8003) - _e8021) - _e8039) + (f32(((_e8051 ^ (_e8051 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e8086 = (_e8063 * _e7911.x);
                    let _e8089 = (_e8066 * _e7911.y);
                    let _e8092 = (_e8068 * _e7911.z);
                    let _e8096 = ((_e8076 * _e7911.x) * _e7911.y);
                    let _e8098 = (((((((_e7931 + (_e8058 * _e7911.x)) + (_e8059 * _e7911.y)) + (_e8060 * _e7911.z)) + (_e8086 * _e7911.y)) + (_e8089 * _e7911.z)) + (_e8092 * _e7911.x)) + (_e8096 * _e7911.z));
                    let _e8116 = (((_e7907 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e7907)) * vec3<f32>((((_e8058 + (_e8063 * _e7911.y)) + _e8092) + ((_e8076 * _e7911.y) * _e7911.z)), (((_e8059 + (_e8066 * _e7911.z)) + _e8086) + ((_e8076 * _e7911.z) * _e7911.x)), (((_e8060 + (_e8068 * _e7911.x)) + _e8089) + _e8096)));
                    let _e8121 = (1f - _e8098);
                    let _e8128 = ((_e7905 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e8129 = floor(_e8128);
                    let _e8130 = (_e8128 - _e8129);
                    let _e8134 = ((_e8130 * _e8130) * (vec3<f32>(3f, 3f, 3f) - (_e8130 * 2f)));
                    let _e8139 = bitcast<vec3<u32>>(vec3<i32>(_e8129));
                    let _e8148 = ((((_e8139.x * 1597334677u) ^ (_e8139.y * 3812015801u)) ^ (_e8139.z * 2798796415u)) * 1597334677u);
                    let _e8153 = f32(((_e8148 ^ (_e8148 >> bitcast<u32>(16i))) & 65535u));
                    let _e8154 = (_e8153 * 0.000015259022f);
                    let _e8157 = bitcast<vec3<u32>>(vec3<i32>((_e8129 + vec3<f32>(1f, 0f, 0f))));
                    let _e8166 = ((((_e8157.x * 1597334677u) ^ (_e8157.y * 3812015801u)) ^ (_e8157.z * 2798796415u)) * 1597334677u);
                    let _e8172 = (f32(((_e8166 ^ (_e8166 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8175 = bitcast<vec3<u32>>(vec3<i32>((_e8129 + vec3<f32>(0f, 1f, 0f))));
                    let _e8184 = ((((_e8175.x * 1597334677u) ^ (_e8175.y * 3812015801u)) ^ (_e8175.z * 2798796415u)) * 1597334677u);
                    let _e8190 = (f32(((_e8184 ^ (_e8184 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8193 = bitcast<vec3<u32>>(vec3<i32>((_e8129 + vec3<f32>(1f, 1f, 0f))));
                    let _e8202 = ((((_e8193.x * 1597334677u) ^ (_e8193.y * 3812015801u)) ^ (_e8193.z * 2798796415u)) * 1597334677u);
                    let _e8208 = (f32(((_e8202 ^ (_e8202 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8211 = bitcast<vec3<u32>>(vec3<i32>((_e8129 + vec3<f32>(0f, 0f, 1f))));
                    let _e8220 = ((((_e8211.x * 1597334677u) ^ (_e8211.y * 3812015801u)) ^ (_e8211.z * 2798796415u)) * 1597334677u);
                    let _e8226 = (f32(((_e8220 ^ (_e8220 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8229 = bitcast<vec3<u32>>(vec3<i32>((_e8129 + vec3<f32>(1f, 0f, 1f))));
                    let _e8238 = ((((_e8229.x * 1597334677u) ^ (_e8229.y * 3812015801u)) ^ (_e8229.z * 2798796415u)) * 1597334677u);
                    let _e8244 = (f32(((_e8238 ^ (_e8238 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8247 = bitcast<vec3<u32>>(vec3<i32>((_e8129 + vec3<f32>(0f, 1f, 1f))));
                    let _e8256 = ((((_e8247.x * 1597334677u) ^ (_e8247.y * 3812015801u)) ^ (_e8247.z * 2798796415u)) * 1597334677u);
                    let _e8262 = (f32(((_e8256 ^ (_e8256 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8265 = bitcast<vec3<u32>>(vec3<i32>((_e8129 + vec3<f32>(1f, 1f, 1f))));
                    let _e8274 = ((((_e8265.x * 1597334677u) ^ (_e8265.y * 3812015801u)) ^ (_e8265.z * 2798796415u)) * 1597334677u);
                    let _e8284 = (_e8154 - _e8172);
                    let _e8286 = ((_e8284 - _e8190) + _e8208);
                    let _e8289 = (((_e8154 - _e8190) - _e8226) + _e8262);
                    let _e8291 = ((_e8284 - _e8226) + _e8244);
                    let _e8299 = ((((((((_e8153 * -0.000015259022f) + _e8172) + _e8190) - _e8208) + _e8226) - _e8244) - _e8262) + (f32(((_e8274 ^ (_e8274 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e8325 = (((_e8130 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e8130)) * vec3<f32>(((((_e8172 - _e8154) + (_e8286 * _e8134.y)) + (_e8291 * _e8134.z)) + ((_e8299 * _e8134.y) * _e8134.z)), ((((_e8190 - _e8154) + (_e8289 * _e8134.z)) + (_e8286 * _e8134.x)) + ((_e8299 * _e8134.z) * _e8134.x)), ((((_e8226 - _e8154) + (_e8291 * _e8134.x)) + (_e8289 * _e8134.y)) + ((_e8299 * _e8134.x) * _e8134.y))));
                    let _e8339 = (((vec4<f32>(_e8098, _e8116.x, _e8116.y, _e8116.z).yzw * (((4f * _e8121) * _e8121) * _e8121)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e8325.x, _e8325.y, _e8325.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e7901 * 2.9f))))) * ((0.25f * _e7891) * _e7903));
                    let _e8342 = dpdx(_e1421);
                    let _e8343 = dpdy(_e1421);
                    let _e8344 = cross(_e8343, _e1413);
                    let _e8346 = dot(_e8342, _e8344);
                    let _e8347 = abs(_e8346);
                    if (_e8347 < 0.00000000000000000001f) {
                        phi_40598_ = _e1413;
                        break;
                    }
                    phi_40598_ = normalize(((_e1413 * _e8347) - (((_e8344 * dot(_e8339, _e7896)) + (cross(_e1413, _e8342) * dot(_e8339, _e7897))) * sign(_e8346))));
                    break;
                }
            }
            let _e8358 = phi_40598_;
            let _e8360 = max(dot(_e8358, _e1423), 0.0001f);
            let _e8364 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e2063, vec3(_e4327));
            let _e8367 = global_23.member[3u];
            let _e8369 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e8367), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e8370 = (_e8367 > 0f);
            phi_22533_ = _e8370;
            if _e8370 {
                let _e8373 = global_23.member_1[0u];
                phi_22533_ = (_e8373 > 0f);
            }
            let _e8376 = phi_22533_;
            let _e8379 = global_23.member_1[3u];
            let _e8381 = (_e8376 && (_e8379 <= 0.5f));
            if _e8376 {
                let _e8384 = global_23.member_1[1u];
                phi_40599_ = _e8384;
            } else {
                phi_40599_ = 0f;
            }
            let _e8386 = phi_40599_;
            let _e8387 = (_e8386 > 0f);
            phi_40600_ = 0f;
            if (_e8381 || _e8387) {
                let _e8389 = fwidth(_e1428);
                let _e8391 = fwidth(_e1421);
                phi_40600_ = clamp((length(_e8389) / max(length(_e8391), 0.0000001f)), 0f, 400f);
            }
            let _e8397 = phi_40600_;
            let _e8398 = max(_e8397, 2f);
            if _e8381 {
                let _e8400 = global_23.member;
                let _e8404 = global_23.member_1[0u];
                phi_40601_ = 0i;
                loop {
                    let _e8409 = phi_40601_;
                    if (_e8409 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8413 = (((_e8400.xyz * (_e8404 * 0.5f)) * _e8397) * select(1.72f, 0.52f, (_e8409 == 0i)));
                        let _e8414 = (_e8413 * 1.3556262f);
                        local_3[_e8409] = cos(_e8414);
                        local_2[_e8409] = sin(_e8414);
                        let _e8419 = (_e8413 * 2.85697f);
                        local_1[_e8409] = cos(_e8419);
                        local[_e8409] = sin(_e8419);
                        phi_40601_ = (_e8409 + 1i);
                    }
                }
            }
            if _e8381 {
                phi_40607_ = normalize(mix(_e8358, _e1428, vec3(_e8369.x)));
            } else {
                phi_40607_ = _e8358;
            }
            let _e8430 = phi_40607_;
            if _e8381 {
                phi_40609_ = normalize(mix(_e8358, _e1428, vec3((_e8369.y * 0.6f))));
            } else {
                phi_40609_ = _e8358;
            }
            let _e8437 = phi_40609_;
            if _e8381 {
                phi_40611_ = normalize(mix(_e8358, _e1428, vec3((_e8369.z * 0.4f))));
            } else {
                phi_40611_ = _e8358;
            }
            let _e8444 = phi_40611_;
            let _e8446 = dot(_e8437, _e1417);
            let _e8448 = vec3<f32>(dot(_e8430, _e1417), _e8446, dot(_e8444, _e1417));
            if _e8381 {
                let _e8449 = clamp(_e8448, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e8453 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e8449 * _e8449)), vec3<f32>(0f, 0f, 0f)));
                phi_40613_ = vec3<f32>(0f, 0f, 0f);
                phi_40612_ = 0i;
                loop {
                    let _e8455 = phi_40613_;
                    let _e8457 = phi_40612_;
                    local_87 = _e8455;
                    if (_e8457 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8462 = local_3[_e8457];
                        let _e8465 = local_2[_e8457];
                        let _e8469 = local_3[_e8457];
                        let _e8471 = local_2[_e8457];
                        let _e8479 = local_1[_e8457];
                        let _e8482 = local[_e8457];
                        let _e8486 = local_1[_e8457];
                        let _e8488 = local[_e8457];
                        phi_40613_ = (_e8455 + ((((max(_e8449, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e8449 * _e8462) - (_e8453 * _e8465)), vec3<f32>(0f, 0f, 0f)) + max(((_e8449 * _e8469) + (_e8453 * _e8471)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e8449 * _e8479) - (_e8453 * _e8482)), vec3<f32>(0f, 0f, 0f)) + max(((_e8449 * _e8486) + (_e8453 * _e8488)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e8457 == 0i))));
                        phi_40612_ = (_e8457 + 1i);
                    }
                }
                let _e8502 = local_87;
                phi_40614_ = mix(max(_e8448, vec3<f32>(0f, 0f, 0f)), _e8502, _e8369);
            } else {
                phi_40614_ = vec3(max(_e8446, 0f));
            }
            let _e8507 = phi_40614_;
            let _e8509 = ((_e8507 * _e2070) * _e2061);
            switch bitcast<i32>(0u) {
                default: {
                    let _e8512 = clamp(dot(_e8358, _e1417), 0f, 1f);
                    if (_e8512 <= 0f) {
                        phi_40621_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e8515 = clamp(dot(_e8358, _e1425), 0f, 1f);
                    let _e8525 = global_23.member_2[0u];
                    let _e8527 = clamp((_e4329 * _e8525), 0.045f, 1f);
                    let _e8528 = (_e8527 * _e8527);
                    let _e8529 = (_e8528 * _e8528);
                    let _e8530 = (_e8515 * _e8515);
                    let _e8533 = ((_e8530 * (_e8529 - 1f)) + 1f);
                    let _e8537 = (_e8360 * _e8360);
                    let _e8538 = (1f - _e8529);
                    let _e8543 = (_e8512 * _e8512);
                    let _e8551 = ((_e8529 / ((3.1415927f * _e8533) * _e8533)) * (0.5f / max(((_e8512 * sqrt(((_e8537 * _e8538) + _e8529))) + (_e8360 * sqrt(((_e8543 * _e8538) + _e8529)))), 0.00001f)));
                    let _e8554 = global_23.member_2[3u];
                    phi_40620_ = _e8551;
                    if (_e8554 > 0.5f) {
                        let _e8558 = global_23.member_2[1u];
                        let _e8560 = clamp((_e4329 * _e8558), 0.045f, 1f);
                        let _e8561 = (_e8560 * _e8560);
                        let _e8562 = (_e8561 * _e8561);
                        let _e8565 = ((_e8530 * (_e8562 - 1f)) + 1f);
                        let _e8569 = (1f - _e8562);
                        let _e8584 = global_23.member_2[2u];
                        phi_40620_ = mix(_e8551, ((_e8562 / ((3.1415927f * _e8565) * _e8565)) * (0.5f / max(((_e8512 * sqrt(((_e8537 * _e8569) + _e8562))) + (_e8360 * sqrt(((_e8543 * _e8569) + _e8562)))), 0.00001f))), _e8584);
                    }
                    let _e8587 = phi_40620_;
                    phi_40621_ = ((_e8364 + ((vec3<f32>(1f, 1f, 1f) - _e8364) * pow((1f - clamp(dot(_e1423, _e1425), 0f, 1f)), 5f))) * ((_e8587 * 3.1415927f) * _e8512));
                    break;
                }
            }
            let _e8592 = phi_40621_;
            let _e8594 = ((_e8592 * _e2070) * _e2061);
            phi_22662_ = _e8387;
            if _e8387 {
                phi_22662_ = (dot(_e1428, _e1417) < 0.1f);
            }
            let _e8598 = phi_22662_;
            phi_22668_ = _e8598;
            if _e8598 {
                phi_22668_ = (_e2069 > 0f);
            }
            let _e8601 = phi_22668_;
            phi_40921_ = _e8509;
            if _e8601 {
                if _e1431 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e8605 = global.member_21[0u];
                            let _e8606 = i32(_e8605);
                            if ((_e1434 < 0.5f) || (_e8606 == 0i)) {
                                let _e8613 = global_23.member_1[1u];
                                let _e8616 = ((1200f / _e8398) / (0.6f + (6f * _e8613)));
                                let _e8618 = (-(_e8616) * _e8616);
                                phi_40701_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8618 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8618 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8618 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8618 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8618 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8618 * 0.13495277f))));
                                break;
                            }
                            let _e8643 = global.member_20;
                            let _e8648 = global.member_20[3u];
                            let _e8649 = (dot(_e8643.xyz, _e1421) + _e8648);
                            phi_40626_ = 0i;
                            loop {
                                let _e8651 = phi_40626_;
                                local_88 = _e8651;
                                local_89 = _e8651;
                                local_90 = _e8651;
                                local_91 = _e8651;
                                local_92 = _e8651;
                                local_98 = _e8651;
                                local_99 = _e8651;
                                let _e8653 = (_e8651 < (_e8606 - 1i));
                                phi_24353_ = _e8653;
                                if _e8653 {
                                    let _e8656 = global.member_16[_e8651];
                                    phi_24353_ = (_e8649 > _e8656);
                                }
                                let _e8659 = phi_24353_;
                                if _e8659 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_40626_ = (_e8651 + 1i);
                                }
                            }
                            let _e8663 = local_88;
                            let _e8665 = global.member_16[_e8663];
                            if (_e8649 > _e8665) {
                                let _e8670 = global_23.member_1[1u];
                                let _e8673 = ((1200f / _e8398) / (0.6f + (6f * _e8670)));
                                let _e8675 = (-(_e8673) * _e8673);
                                phi_40701_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8675 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8675 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8675 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8675 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8675 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8675 * 0.13495277f))));
                                break;
                            }
                            let _e8701 = local_89;
                            let _e8703 = global.member_18[_e8701];
                            let _e8707 = (_e1421 - (_e1428 * max((_e8703 * 2f), 0.004f)));
                            let _e8709 = (_e8707 + (_e1417 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e8713 = local_90;
                                    let _e8715 = global.member_14[_e8713];
                                    let _e8720 = (_e8715 * vec4<f32>(_e8709.x, _e8709.y, _e8709.z, 1f));
                                    let _e8722 = (_e8720.x < 0f);
                                    phi_24542_ = _e8722;
                                    local_97 = _e8715;
                                    local_100 = _e8715;
                                    local_101 = _e8715;
                                    local_102 = _e8715;
                                    if !(_e8722) {
                                        phi_24542_ = (_e8720.x > 1f);
                                    }
                                    let _e8726 = phi_24542_;
                                    phi_24549_ = _e8726;
                                    if !(_e8726) {
                                        phi_24549_ = (_e8720.y < 0f);
                                    }
                                    let _e8731 = phi_24549_;
                                    phi_24556_ = _e8731;
                                    if !(_e8731) {
                                        phi_24556_ = (_e8720.y > 1f);
                                    }
                                    let _e8736 = phi_24556_;
                                    if _e8736 {
                                        phi_40645_ = 1f;
                                        break;
                                    }
                                    let _e8738 = local_91;
                                    let _e8742 = local_92;
                                    let _e8748 = global.member_23;
                                    let _e8749 = _e8748.xy;
                                    let _e8750 = (vec2<f32>(f32((_e8738 & 1i)), f32((_e8742 >> bitcast<u32>(1i)))) * _e8749);
                                    let _e8752 = min(_e8720.z, 1f);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8756 = global.member_25[2u];
                                            local_93 = _e8756;
                                            if (_e8756 <= 0f) {
                                                let _e8760 = global.member_22[2u];
                                                phi_40628_ = _e8760;
                                                break;
                                            }
                                            let _e8763 = global.member_14[0i];
                                            let _e8783 = global.member_25[3u];
                                            phi_40628_ = max((_e8783 * (length(vec3<f32>(_e8715[0].x, _e8715[1].x, _e8715[2].x)) / length(vec3<f32>(_e8763[0].x, _e8763[1].x, _e8763[2].x)))), min(_e8783, 1f));
                                            break;
                                        }
                                    }
                                    let _e8788 = phi_40628_;
                                    let _e8791 = (_e8750 + (_e8720.xy * _e8749));
                                    let _e8793 = global.member_22;
                                    let _e8794 = _e8793.xy;
                                    let _e8795 = (_e8794 * 0.5f);
                                    let _e8796 = (_e8750 + _e8795);
                                    let _e8798 = ((_e8750 + _e8749) - _e8795);
                                    let _e8803 = vec4<f32>(_e8796.x, _e8796.y, _e8798.x, _e8798.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8806 = local_93;
                                            let _e8807 = i32(_e8806);
                                            if (_e8807 > 0i) {
                                                let _e8810 = global_3;
                                                let _e8816 = (fract((52.982918f * fract(dot(_e8810.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_40644_ = vec2<f32>(cos(_e8816), sin(_e8816));
                                                phi_40642_ = 0f;
                                                phi_40641_ = 0f;
                                                phi_40640_ = 0i;
                                                loop {
                                                    let _e8823 = phi_40644_;
                                                    let _e8825 = phi_40642_;
                                                    let _e8827 = phi_40641_;
                                                    let _e8829 = phi_40640_;
                                                    local_94 = _e8827;
                                                    local_95 = _e8825;
                                                    if (_e8829 < _e8807) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8833 = ((f32(_e8829) + 0.5f) * (1f / f32(_e8807)));
                                                        let _e8837 = (1f - (0.5f * _e8833));
                                                        let _e8842 = clamp((_e8791 + ((_e8823 * sqrt(_e8833)) * (_e8794 * _e8788))), _e8803.xy, _e8803.zw);
                                                        let _e8847 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8842.x, _e8842.y, _e8752).xy, _e8752);
                                                        phi_40644_ = vec2<f32>(((_e8823.x * -0.7373688f) - (_e8823.y * 0.6754903f)), ((_e8823.x * 0.6754903f) + (_e8823.y * -0.7373688f)));
                                                        phi_40642_ = (_e8825 + _e8837);
                                                        phi_40641_ = (_e8827 + (_e8837 * _e8847));
                                                        phi_40640_ = (_e8829 + 1i);
                                                    }
                                                }
                                                let _e8862 = local_94;
                                                let _e8864 = local_95;
                                                phi_40643_ = (_e8862 / _e8864);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e8869 = global.member_22[2u];
                                                    let _e8870 = i32(_e8869);
                                                    if (_e8870 <= 0i) {
                                                        let _e8874 = clamp(_e8791, _e8803.xy, _e8803.zw);
                                                        let _e8879 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8874.x, _e8874.y, _e8752).xy, _e8752);
                                                        phi_40639_ = _e8879;
                                                        break;
                                                    }
                                                    let _e8881 = ((_e8791 / _e8794) + vec2<f32>(0.5f, 0.5f));
                                                    let _e8882 = floor(_e8881);
                                                    let _e8883 = (_e8881 - _e8882);
                                                    let _e8885 = (_e8870 == 1i);
                                                    if _e8885 {
                                                        let _e8886 = (_e8883 * 2f);
                                                        local_32[0i] = (vec2<f32>(3f, 3f) - _e8886);
                                                        local_32[1i] = (vec2<f32>(1f, 1f) + _e8886);
                                                        let _e8892 = local_32[0i];
                                                        local_33[0i] = (((vec2<f32>(2f, 2f) - _e8883) / _e8892) - vec2<f32>(1f, 1f));
                                                        let _e8896 = local_32[1i];
                                                        local_33[1i] = ((_e8883 / _e8896) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e8900 = (_e8883 * 3f);
                                                        local_32[0i] = (vec2<f32>(4f, 4f) - _e8900);
                                                        local_32[1i] = vec2<f32>(7f, 7f);
                                                        local_32[2i] = (vec2<f32>(1f, 1f) + _e8900);
                                                        let _e8908 = local_32[0i];
                                                        local_33[0i] = (((vec2<f32>(3f, 3f) - (_e8883 * 2f)) / _e8908) - vec2<f32>(2f, 2f));
                                                        let _e8913 = local_32[1i];
                                                        local_33[1i] = ((vec2<f32>(3f, 3f) + _e8883) / _e8913);
                                                        let _e8916 = local_32[2i];
                                                        local_33[2i] = ((_e8883 / _e8916) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e8921 = select(3i, 2i, _e8885);
                                                    phi_40632_ = 0f;
                                                    phi_40629_ = 0i;
                                                    loop {
                                                        let _e8923 = phi_40632_;
                                                        let _e8925 = phi_40629_;
                                                        local_96 = _e8923;
                                                        if (_e8925 < _e8921) {
                                                            phi_40638_ = _e8923;
                                                            phi_40635_ = 0i;
                                                            loop {
                                                                let _e8928 = phi_40638_;
                                                                let _e8930 = phi_40635_;
                                                                local_142 = _e8928;
                                                                if (_e8930 < _e8921) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e8934 = local_33[_e8930][0u];
                                                                    let _e8937 = local_33[_e8925][1u];
                                                                    let _e8943 = clamp((_e8794 * ((_e8882 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8934, _e8937))), _e8803.xy, _e8803.zw);
                                                                    let _e8946 = local_32[_e8930][0u];
                                                                    let _e8949 = local_32[_e8925][1u];
                                                                    let _e8955 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8943.x, _e8943.y, _e8752).xy, _e8752);
                                                                    phi_40638_ = (_e8928 + ((_e8946 * _e8949) * _e8955));
                                                                    phi_40635_ = (_e8930 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15061 = local_142;
                                                            phi_40632_ = _e15061;
                                                            phi_40629_ = (_e8925 + 1i);
                                                        }
                                                    }
                                                    let _e8961 = local_96;
                                                    phi_40639_ = (_e8961 * select(0.0069444445f, 0.0625f, _e8885));
                                                    break;
                                                }
                                            }
                                            let _e8964 = phi_40639_;
                                            phi_40643_ = _e8964;
                                            break;
                                        }
                                    }
                                    let _e8966 = phi_40643_;
                                    phi_40645_ = _e8966;
                                    break;
                                }
                            }
                            let _e8968 = phi_40645_;
                            if (_e8968 <= 0f) {
                                phi_40701_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_40648_ = vec3<f32>(1f, 1f, 1f);
                            phi_40647_ = vec3<f32>(0f, 0f, 0f);
                            phi_40646_ = 0i;
                            loop {
                                let _e8971 = phi_40648_;
                                let _e8973 = phi_40647_;
                                let _e8975 = phi_40646_;
                                local_146 = _e8973;
                                if (_e8975 < 4i) {
                                    local_34 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e8978 = local_34[_e8975];
                                    let _e8982 = global_23.member_1[1u];
                                    let _e8985 = ((_e8978 * 1000f) / (0.6f + (6f * _e8982)));
                                    let _e8987 = (-(_e8985) * _e8985);
                                    let _e9010 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8987 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8987 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8987 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8987 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8987 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8987 * 0.13495277f))));
                                    local_35 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e9013 = local_35[_e8975];
                                    let _e9015 = (_e8707 + (_e1417 * _e9013));
                                    local_143 = _e9010;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e9022 = local_97;
                                            let _e9023 = (_e9022 * vec4<f32>(_e9015.x, _e9015.y, _e9015.z, 1f));
                                            let _e9025 = (_e9023.x < 0f);
                                            phi_25064_ = _e9025;
                                            if !(_e9025) {
                                                phi_25064_ = (_e9023.x > 1f);
                                            }
                                            let _e9029 = phi_25064_;
                                            phi_25071_ = _e9029;
                                            if !(_e9029) {
                                                phi_25071_ = (_e9023.y < 0f);
                                            }
                                            let _e9034 = phi_25071_;
                                            phi_25078_ = _e9034;
                                            if !(_e9034) {
                                                phi_25078_ = (_e9023.y > 1f);
                                            }
                                            let _e9039 = phi_25078_;
                                            if _e9039 {
                                                phi_40678_ = 1f;
                                                break;
                                            }
                                            let _e9041 = local_98;
                                            let _e9045 = local_99;
                                            let _e9051 = global.member_23;
                                            let _e9052 = _e9051.xy;
                                            let _e9053 = (vec2<f32>(f32((_e9041 & 1i)), f32((_e9045 >> bitcast<u32>(1i)))) * _e9052);
                                            let _e9055 = min(_e9023.z, 1f);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9059 = global.member_25[2u];
                                                    local_103 = _e9059;
                                                    if (_e9059 <= 0f) {
                                                        let _e9063 = global.member_22[2u];
                                                        phi_40661_ = _e9063;
                                                        break;
                                                    }
                                                    let _e9066 = global.member_14[0i];
                                                    let _e9068 = local_100;
                                                    let _e9072 = local_101;
                                                    let _e9076 = local_102;
                                                    let _e9092 = global.member_25[3u];
                                                    phi_40661_ = max((_e9092 * (length(vec3<f32>(_e9068[0].x, _e9072[1].x, _e9076[2].x)) / length(vec3<f32>(_e9066[0].x, _e9066[1].x, _e9066[2].x)))), min(_e9092, 1f));
                                                    break;
                                                }
                                            }
                                            let _e9097 = phi_40661_;
                                            let _e9100 = (_e9053 + (_e9023.xy * _e9052));
                                            let _e9102 = global.member_22;
                                            let _e9103 = _e9102.xy;
                                            let _e9104 = (_e9103 * 0.5f);
                                            let _e9105 = (_e9053 + _e9104);
                                            let _e9107 = ((_e9053 + _e9052) - _e9104);
                                            let _e9112 = vec4<f32>(_e9105.x, _e9105.y, _e9107.x, _e9107.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9115 = local_103;
                                                    let _e9116 = i32(_e9115);
                                                    if (_e9116 > 0i) {
                                                        let _e9119 = global_3;
                                                        let _e9125 = (fract((52.982918f * fract(dot(_e9119.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                        phi_40677_ = vec2<f32>(cos(_e9125), sin(_e9125));
                                                        phi_40675_ = 0f;
                                                        phi_40674_ = 0f;
                                                        phi_40673_ = 0i;
                                                        loop {
                                                            let _e9132 = phi_40677_;
                                                            let _e9134 = phi_40675_;
                                                            let _e9136 = phi_40674_;
                                                            let _e9138 = phi_40673_;
                                                            local_104 = _e9136;
                                                            local_105 = _e9134;
                                                            if (_e9138 < _e9116) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e9142 = ((f32(_e9138) + 0.5f) * (1f / f32(_e9116)));
                                                                let _e9146 = (1f - (0.5f * _e9142));
                                                                let _e9151 = clamp((_e9100 + ((_e9132 * sqrt(_e9142)) * (_e9103 * _e9097))), _e9112.xy, _e9112.zw);
                                                                let _e9156 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9151.x, _e9151.y, _e9055).xy, _e9055);
                                                                phi_40677_ = vec2<f32>(((_e9132.x * -0.7373688f) - (_e9132.y * 0.6754903f)), ((_e9132.x * 0.6754903f) + (_e9132.y * -0.7373688f)));
                                                                phi_40675_ = (_e9134 + _e9146);
                                                                phi_40674_ = (_e9136 + (_e9146 * _e9156));
                                                                phi_40673_ = (_e9138 + 1i);
                                                            }
                                                        }
                                                        let _e9171 = local_104;
                                                        let _e9173 = local_105;
                                                        phi_40676_ = (_e9171 / _e9173);
                                                        break;
                                                    }
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e9178 = global.member_22[2u];
                                                            let _e9179 = i32(_e9178);
                                                            if (_e9179 <= 0i) {
                                                                let _e9183 = clamp(_e9100, _e9112.xy, _e9112.zw);
                                                                let _e9188 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9183.x, _e9183.y, _e9055).xy, _e9055);
                                                                phi_40672_ = _e9188;
                                                                break;
                                                            }
                                                            let _e9190 = ((_e9100 / _e9103) + vec2<f32>(0.5f, 0.5f));
                                                            let _e9191 = floor(_e9190);
                                                            let _e9192 = (_e9190 - _e9191);
                                                            let _e9194 = (_e9179 == 1i);
                                                            if _e9194 {
                                                                let _e9195 = (_e9192 * 2f);
                                                                local_30[0i] = (vec2<f32>(3f, 3f) - _e9195);
                                                                local_30[1i] = (vec2<f32>(1f, 1f) + _e9195);
                                                                let _e9201 = local_30[0i];
                                                                local_31[0i] = (((vec2<f32>(2f, 2f) - _e9192) / _e9201) - vec2<f32>(1f, 1f));
                                                                let _e9205 = local_30[1i];
                                                                local_31[1i] = ((_e9192 / _e9205) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e9209 = (_e9192 * 3f);
                                                                local_30[0i] = (vec2<f32>(4f, 4f) - _e9209);
                                                                local_30[1i] = vec2<f32>(7f, 7f);
                                                                local_30[2i] = (vec2<f32>(1f, 1f) + _e9209);
                                                                let _e9217 = local_30[0i];
                                                                local_31[0i] = (((vec2<f32>(3f, 3f) - (_e9192 * 2f)) / _e9217) - vec2<f32>(2f, 2f));
                                                                let _e9222 = local_30[1i];
                                                                local_31[1i] = ((vec2<f32>(3f, 3f) + _e9192) / _e9222);
                                                                let _e9225 = local_30[2i];
                                                                local_31[2i] = ((_e9192 / _e9225) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e9230 = select(3i, 2i, _e9194);
                                                            phi_40665_ = 0f;
                                                            phi_40662_ = 0i;
                                                            loop {
                                                                let _e9232 = phi_40665_;
                                                                let _e9234 = phi_40662_;
                                                                local_106 = _e9232;
                                                                if (_e9234 < _e9230) {
                                                                    phi_40671_ = _e9232;
                                                                    phi_40668_ = 0i;
                                                                    loop {
                                                                        let _e9237 = phi_40671_;
                                                                        let _e9239 = phi_40668_;
                                                                        local_145 = _e9237;
                                                                        if (_e9239 < _e9230) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e9243 = local_31[_e9239][0u];
                                                                            let _e9246 = local_31[_e9234][1u];
                                                                            let _e9252 = clamp((_e9103 * ((_e9191 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9243, _e9246))), _e9112.xy, _e9112.zw);
                                                                            let _e9255 = local_30[_e9239][0u];
                                                                            let _e9258 = local_30[_e9234][1u];
                                                                            let _e9264 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9252.x, _e9252.y, _e9055).xy, _e9055);
                                                                            phi_40671_ = (_e9237 + ((_e9255 * _e9258) * _e9264));
                                                                            phi_40668_ = (_e9239 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e15095 = local_145;
                                                                    phi_40665_ = _e15095;
                                                                    phi_40662_ = (_e9234 + 1i);
                                                                }
                                                            }
                                                            let _e9270 = local_106;
                                                            phi_40672_ = (_e9270 * select(0.0069444445f, 0.0625f, _e9194));
                                                            break;
                                                        }
                                                    }
                                                    let _e9273 = phi_40672_;
                                                    phi_40676_ = _e9273;
                                                    break;
                                                }
                                            }
                                            let _e9275 = phi_40676_;
                                            phi_40678_ = _e9275;
                                            break;
                                        }
                                    }
                                    let _e9277 = phi_40678_;
                                    local_144 = (_e8973 + ((_e8971 - _e9010) * _e9277));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e15071 = local_143;
                                    phi_40648_ = _e15071;
                                    let _e15074 = local_144;
                                    phi_40647_ = _e15074;
                                    phi_40646_ = (_e8975 + 1i);
                                }
                            }
                            let _e15105 = local_146;
                            phi_40701_ = _e15105;
                            break;
                        }
                    }
                    let _e9282 = phi_40701_;
                    phi_40702_ = _e9282;
                } else {
                    let _e9286 = global_23.member_1[1u];
                    let _e9289 = ((1200f / _e8398) / (0.6f + (6f * _e9286)));
                    let _e9291 = (-(_e9289) * _e9289);
                    phi_40702_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9291 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9291 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9291 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9291 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9291 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9291 * 0.13495277f))));
                }
                let _e9316 = phi_40702_;
                let _e9317 = dot(_e1428, _e1417);
                phi_40921_ = (_e8509 + ((_e9316 * _e2070) * (((smoothstep(0.1f, -0.3f, _e9317) * clamp((0.3f - _e9317), 0f, 1f)) * _e8386) * 2f)));
            }
            let _e9328 = phi_40921_;
            let _e9331 = global.member_13[3u];
            phi_40955_ = _e8594;
            phi_40920_ = _e9328;
            if (_e9331 > 0.5f) {
                let _e9334 = global.member_11;
                let _e9339 = global.member_11[3u];
                let _e9341 = global_3;
                let _e9342 = _e9341.xy;
                let _e9344 = global.member_12;
                let _e9349 = global.member_13;
                let _e9352 = clamp(floor((_e9342 * _e9344.xy)), vec2<f32>(0f, 0f), (_e9349.xy - vec2<f32>(1f, 1f)));
                let _e9357 = global.member_12[2u];
                let _e9361 = global.member_12[3u];
                let _e9366 = global.member_13[2u];
                let _e9371 = global.member_13[1u];
                let _e9377 = global.member_13[0u];
                let _e9381 = u32(((((clamp(floor(((log2(max((dot(_e9334.xyz, _e1421) + _e9339), 0.000001f)) * _e9357) + _e9361)), 0f, (_e9366 - 1f)) * _e9371) + _e9352.y) * _e9377) + _e9352.x));
                let _e9388 = global_21.member[(_e9381 >> bitcast<u32>(2i))][(_e9381 & 3u)];
                let _e9389 = (_e9388 & 65535u);
                phi_40986_ = _e8594;
                phi_40922_ = _e9328;
                phi_40734_ = _e9389;
                loop {
                    let _e9393 = phi_40986_;
                    let _e9395 = phi_40922_;
                    let _e9397 = phi_40734_;
                    local_158 = _e9393;
                    local_159 = _e9395;
                    if (_e9397 < (_e9389 + (_e9388 >> bitcast<u32>(16i)))) {
                        let _e9400 = (_e9397 / 3u);
                        let _e9407 = global_22.member[(_e9400 >> bitcast<u32>(2i))][(_e9400 & 3u)];
                        let _e9413 = ((_e9407 >> bitcast<u32>(((_e9397 - (_e9400 * 3u)) * 10u))) & 1023u);
                        let _e9416 = global_17.member[_e9413];
                        let _e9418 = (_e9416.xyz - _e1421);
                        let _e9419 = dot(_e9418, _e9418);
                        let _e9421 = (_e9419 * _e9416.w);
                        let _e9424 = clamp((1f - (_e9421 * _e9421)), 0f, 1f);
                        let _e9427 = (_e9418 * inverseSqrt(max(_e9419, 0.00000001f)));
                        let _e9430 = global_19.member[_e9413];
                        let _e9433 = global_20.member[_e9413];
                        let _e9441 = clamp(((dot(-(_e9427), _e9433.xyz) * _e9430.w) + _e9433.w), 0f, 1f);
                        let _e9448 = (_e9430.xyz * ((((_e9424 * _e9424) * _e9441) * _e9441) / max(_e9419, 0.0001f)));
                        if _e1431 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e9452 = global.member_21[2u];
                                    let _e9453 = u32(_e9452);
                                    if (_e9413 < _e9453) {
                                        let _e9457 = global.member_26[_e9413];
                                        let _e9460 = global.member_15[_e9413];
                                        let _e9469 = (_e9457.z * max((_e9460 * vec4<f32>(_e1421.x, _e1421.y, _e1421.z, 1f)).w, 0f));
                                        let _e9472 = global.member_25[0u];
                                        let _e9478 = global.member_25[1u];
                                        let _e9481 = ((_e1421 + (_e1428 * (_e9469 * _e9472))) + (_e9427 * (_e9469 * _e9478)));
                                        let _e9486 = (_e9460 * vec4<f32>(_e9481.x, _e9481.y, _e9481.z, 1f));
                                        if (_e9486.w <= 0f) {
                                            phi_41049_ = 1f;
                                            break;
                                        }
                                        let _e9491 = (_e9486.xyz / vec3(_e9486.w));
                                        let _e9493 = (_e9491.x < 0f);
                                        phi_25816_ = _e9493;
                                        if !(_e9493) {
                                            phi_25816_ = (_e9491.x > 1f);
                                        }
                                        let _e9497 = phi_25816_;
                                        phi_25823_ = _e9497;
                                        if !(_e9497) {
                                            phi_25823_ = (_e9491.y < 0f);
                                        }
                                        let _e9502 = phi_25823_;
                                        phi_25830_ = _e9502;
                                        if !(_e9502) {
                                            phi_25830_ = (_e9491.y > 1f);
                                        }
                                        let _e9507 = phi_25830_;
                                        phi_25837_ = _e9507;
                                        if !(_e9507) {
                                            phi_25837_ = (_e9491.z > 1f);
                                        }
                                        let _e9512 = phi_25837_;
                                        if _e9512 {
                                            phi_41049_ = 1f;
                                            break;
                                        }
                                        let _e9515 = _e9457.xy;
                                        let _e9517 = global.member_23;
                                        let _e9518 = _e9517.zw;
                                        let _e9521 = global.member_25[3u];
                                        let _e9523 = (_e9515 + (_e9491.xy * _e9518));
                                        let _e9525 = global.member_22;
                                        let _e9526 = _e9525.xy;
                                        let _e9527 = (_e9526 * 0.5f);
                                        let _e9528 = (_e9515 + _e9527);
                                        let _e9530 = ((_e9515 + _e9518) - _e9527);
                                        let _e9535 = vec4<f32>(_e9528.x, _e9528.y, _e9530.x, _e9530.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e9539 = global.member_25[2u];
                                                let _e9540 = i32(_e9539);
                                                if (_e9540 > 0i) {
                                                    let _e9547 = (fract((52.982918f * fract(dot(_e9342, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                    phi_41048_ = vec2<f32>(cos(_e9547), sin(_e9547));
                                                    phi_41046_ = 0f;
                                                    phi_41045_ = 0f;
                                                    phi_41044_ = 0i;
                                                    loop {
                                                        let _e9554 = phi_41048_;
                                                        let _e9556 = phi_41046_;
                                                        let _e9558 = phi_41045_;
                                                        let _e9560 = phi_41044_;
                                                        local_107 = _e9558;
                                                        local_108 = _e9556;
                                                        if (_e9560 < _e9540) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9564 = ((f32(_e9560) + 0.5f) * (1f / f32(_e9540)));
                                                            let _e9568 = (1f - (0.5f * _e9564));
                                                            let _e9573 = clamp((_e9523 + ((_e9554 * sqrt(_e9564)) * (_e9526 * _e9521))), _e9535.xy, _e9535.zw);
                                                            let _e9578 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9573.x, _e9573.y, _e9491.z).xy, _e9491.z);
                                                            phi_41048_ = vec2<f32>(((_e9554.x * -0.7373688f) - (_e9554.y * 0.6754903f)), ((_e9554.x * 0.6754903f) + (_e9554.y * -0.7373688f)));
                                                            phi_41046_ = (_e9556 + _e9568);
                                                            phi_41045_ = (_e9558 + (_e9568 * _e9578));
                                                            phi_41044_ = (_e9560 + 1i);
                                                        }
                                                    }
                                                    let _e9593 = local_107;
                                                    let _e9595 = local_108;
                                                    phi_41047_ = (_e9593 / _e9595);
                                                    break;
                                                }
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e9600 = global.member_22[2u];
                                                        let _e9601 = i32(_e9600);
                                                        if (_e9601 <= 0i) {
                                                            let _e9605 = clamp(_e9523, _e9535.xy, _e9535.zw);
                                                            let _e9610 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9605.x, _e9605.y, _e9491.z).xy, _e9491.z);
                                                            phi_41043_ = _e9610;
                                                            break;
                                                        }
                                                        let _e9612 = ((_e9523 / _e9526) + vec2<f32>(0.5f, 0.5f));
                                                        let _e9613 = floor(_e9612);
                                                        let _e9614 = (_e9612 - _e9613);
                                                        let _e9616 = (_e9601 == 1i);
                                                        if _e9616 {
                                                            let _e9617 = (_e9614 * 2f);
                                                            local_26[0i] = (vec2<f32>(3f, 3f) - _e9617);
                                                            local_26[1i] = (vec2<f32>(1f, 1f) + _e9617);
                                                            let _e9623 = local_26[0i];
                                                            local_27[0i] = (((vec2<f32>(2f, 2f) - _e9614) / _e9623) - vec2<f32>(1f, 1f));
                                                            let _e9627 = local_26[1i];
                                                            local_27[1i] = ((_e9614 / _e9627) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e9631 = (_e9614 * 3f);
                                                            local_26[0i] = (vec2<f32>(4f, 4f) - _e9631);
                                                            local_26[1i] = vec2<f32>(7f, 7f);
                                                            local_26[2i] = (vec2<f32>(1f, 1f) + _e9631);
                                                            let _e9639 = local_26[0i];
                                                            local_27[0i] = (((vec2<f32>(3f, 3f) - (_e9614 * 2f)) / _e9639) - vec2<f32>(2f, 2f));
                                                            let _e9644 = local_26[1i];
                                                            local_27[1i] = ((vec2<f32>(3f, 3f) + _e9614) / _e9644);
                                                            let _e9647 = local_26[2i];
                                                            local_27[2i] = ((_e9614 / _e9647) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e9652 = select(3i, 2i, _e9616);
                                                        phi_41036_ = 0f;
                                                        phi_41033_ = 0i;
                                                        loop {
                                                            let _e9654 = phi_41036_;
                                                            let _e9656 = phi_41033_;
                                                            local_109 = _e9654;
                                                            if (_e9656 < _e9652) {
                                                                phi_41042_ = _e9654;
                                                                phi_41039_ = 0i;
                                                                loop {
                                                                    let _e9659 = phi_41042_;
                                                                    let _e9661 = phi_41039_;
                                                                    local_149 = _e9659;
                                                                    if (_e9661 < _e9652) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e9665 = local_27[_e9661][0u];
                                                                        let _e9668 = local_27[_e9656][1u];
                                                                        let _e9674 = clamp((_e9526 * ((_e9613 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9665, _e9668))), _e9535.xy, _e9535.zw);
                                                                        let _e9677 = local_26[_e9661][0u];
                                                                        let _e9680 = local_26[_e9656][1u];
                                                                        let _e9686 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9674.x, _e9674.y, _e9491.z).xy, _e9491.z);
                                                                        phi_41042_ = (_e9659 + ((_e9677 * _e9680) * _e9686));
                                                                        phi_41039_ = (_e9661 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e15127 = local_149;
                                                                phi_41036_ = _e15127;
                                                                phi_41033_ = (_e9656 + 1i);
                                                            }
                                                        }
                                                        let _e9692 = local_109;
                                                        phi_41043_ = (_e9692 * select(0.0069444445f, 0.0625f, _e9616));
                                                        break;
                                                    }
                                                }
                                                let _e9695 = phi_41043_;
                                                phi_41047_ = _e9695;
                                                break;
                                            }
                                        }
                                        let _e9697 = phi_41047_;
                                        phi_41049_ = _e9697;
                                        break;
                                    }
                                    let _e9698 = (_e9413 - _e9453);
                                    let _e9701 = global.member_21[3u];
                                    if (_e9698 >= u32(_e9701)) {
                                        phi_41049_ = 1f;
                                        break;
                                    }
                                    let _e9706 = global.member_27[_e9698];
                                    let _e9709 = global.member_28[_e9698];
                                    let _e9711 = _e9706.xyz;
                                    let _e9714 = (_e9706.w * length((_e1421 - _e9711)));
                                    let _e9717 = global.member_25[0u];
                                    let _e9723 = global.member_25[1u];
                                    let _e9727 = (((_e1421 + (_e1428 * (_e9714 * _e9717))) + (_e9427 * (_e9714 * _e9723))) - _e9711);
                                    let _e9728 = abs(_e9727);
                                    let _e9731 = (_e9728.x >= _e9728.y);
                                    phi_25909_ = _e9731;
                                    if _e9731 {
                                        phi_25909_ = (_e9728.x >= _e9728.z);
                                    }
                                    let _e9735 = phi_25909_;
                                    if _e9735 {
                                        phi_41015_ = select(1i, 0i, (_e9727.x > 0f));
                                        phi_41013_ = _e9728.x;
                                    } else {
                                        let _e9740 = (_e9728.y >= _e9728.z);
                                        if _e9740 {
                                            phi_41016_ = select(3i, 2i, (_e9727.y > 0f));
                                        } else {
                                            phi_41016_ = select(5i, 4i, (_e9727.z > 0f));
                                        }
                                        let _e9748 = phi_41016_;
                                        phi_41015_ = _e9748;
                                        phi_41013_ = select(_e9728.z, _e9728.y, _e9740);
                                    }
                                    let _e9751 = phi_41015_;
                                    let _e9753 = phi_41013_;
                                    if (_e9753 <= 0f) {
                                        phi_41049_ = 1f;
                                        break;
                                    }
                                    local_28 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e9756 = local_28[_e9751];
                                    local_29 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e9759 = local_29[_e9751];
                                    let _e9764 = global.member_24[2u];
                                    let _e9767 = (vec2<f32>(dot(_e9727, _e9756), dot(_e9727, _e9759)) / vec2((_e9753 * _e9764)));
                                    let _e9771 = (_e9709.z + (_e9709.w / _e9753));
                                    if (_e9771 > 1f) {
                                        phi_41049_ = 1f;
                                        break;
                                    }
                                    let _e9786 = global.member_24;
                                    let _e9787 = _e9786.xy;
                                    let _e9789 = (_e9709.xy + (vec2<f32>(f32((_e9751 - (i32(floor((f32(_e9751) / f32(3i)))) * 3i))), f32((_e9751 / 3i))) * _e9787));
                                    let _e9799 = global.member_25[3u];
                                    let _e9801 = (_e9789 + (vec2<f32>((0.5f + (0.5f * _e9767.x)), (0.5f - (0.5f * _e9767.y))) * _e9787));
                                    let _e9803 = global.member_22;
                                    let _e9804 = _e9803.xy;
                                    let _e9805 = (_e9804 * 0.5f);
                                    let _e9806 = (_e9789 + _e9805);
                                    let _e9808 = ((_e9789 + _e9787) - _e9805);
                                    let _e9813 = vec4<f32>(_e9806.x, _e9806.y, _e9808.x, _e9808.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e9817 = global.member_25[2u];
                                            let _e9818 = i32(_e9817);
                                            if (_e9818 > 0i) {
                                                let _e9825 = (fract((52.982918f * fract(dot(_e9342, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_41032_ = vec2<f32>(cos(_e9825), sin(_e9825));
                                                phi_41030_ = 0f;
                                                phi_41029_ = 0f;
                                                phi_41028_ = 0i;
                                                loop {
                                                    let _e9832 = phi_41032_;
                                                    let _e9834 = phi_41030_;
                                                    let _e9836 = phi_41029_;
                                                    let _e9838 = phi_41028_;
                                                    local_110 = _e9836;
                                                    local_111 = _e9834;
                                                    if (_e9838 < _e9818) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9842 = ((f32(_e9838) + 0.5f) * (1f / f32(_e9818)));
                                                        let _e9846 = (1f - (0.5f * _e9842));
                                                        let _e9851 = clamp((_e9801 + ((_e9832 * sqrt(_e9842)) * (_e9804 * _e9799))), _e9813.xy, _e9813.zw);
                                                        let _e9856 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9851.x, _e9851.y, _e9771).xy, _e9771);
                                                        phi_41032_ = vec2<f32>(((_e9832.x * -0.7373688f) - (_e9832.y * 0.6754903f)), ((_e9832.x * 0.6754903f) + (_e9832.y * -0.7373688f)));
                                                        phi_41030_ = (_e9834 + _e9846);
                                                        phi_41029_ = (_e9836 + (_e9846 * _e9856));
                                                        phi_41028_ = (_e9838 + 1i);
                                                    }
                                                }
                                                let _e9871 = local_110;
                                                let _e9873 = local_111;
                                                phi_41031_ = (_e9871 / _e9873);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9878 = global.member_22[2u];
                                                    let _e9879 = i32(_e9878);
                                                    if (_e9879 <= 0i) {
                                                        let _e9883 = clamp(_e9801, _e9813.xy, _e9813.zw);
                                                        let _e9888 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9883.x, _e9883.y, _e9771).xy, _e9771);
                                                        phi_41027_ = _e9888;
                                                        break;
                                                    }
                                                    let _e9890 = ((_e9801 / _e9804) + vec2<f32>(0.5f, 0.5f));
                                                    let _e9891 = floor(_e9890);
                                                    let _e9892 = (_e9890 - _e9891);
                                                    let _e9894 = (_e9879 == 1i);
                                                    if _e9894 {
                                                        let _e9895 = (_e9892 * 2f);
                                                        local_24[0i] = (vec2<f32>(3f, 3f) - _e9895);
                                                        local_24[1i] = (vec2<f32>(1f, 1f) + _e9895);
                                                        let _e9901 = local_24[0i];
                                                        local_25[0i] = (((vec2<f32>(2f, 2f) - _e9892) / _e9901) - vec2<f32>(1f, 1f));
                                                        let _e9905 = local_24[1i];
                                                        local_25[1i] = ((_e9892 / _e9905) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e9909 = (_e9892 * 3f);
                                                        local_24[0i] = (vec2<f32>(4f, 4f) - _e9909);
                                                        local_24[1i] = vec2<f32>(7f, 7f);
                                                        local_24[2i] = (vec2<f32>(1f, 1f) + _e9909);
                                                        let _e9917 = local_24[0i];
                                                        local_25[0i] = (((vec2<f32>(3f, 3f) - (_e9892 * 2f)) / _e9917) - vec2<f32>(2f, 2f));
                                                        let _e9922 = local_24[1i];
                                                        local_25[1i] = ((vec2<f32>(3f, 3f) + _e9892) / _e9922);
                                                        let _e9925 = local_24[2i];
                                                        local_25[2i] = ((_e9892 / _e9925) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e9930 = select(3i, 2i, _e9894);
                                                    phi_41020_ = 0f;
                                                    phi_41017_ = 0i;
                                                    loop {
                                                        let _e9932 = phi_41020_;
                                                        let _e9934 = phi_41017_;
                                                        local_112 = _e9932;
                                                        if (_e9934 < _e9930) {
                                                            phi_41026_ = _e9932;
                                                            phi_41023_ = 0i;
                                                            loop {
                                                                let _e9937 = phi_41026_;
                                                                let _e9939 = phi_41023_;
                                                                local_150 = _e9937;
                                                                if (_e9939 < _e9930) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e9943 = local_25[_e9939][0u];
                                                                    let _e9946 = local_25[_e9934][1u];
                                                                    let _e9952 = clamp((_e9804 * ((_e9891 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9943, _e9946))), _e9813.xy, _e9813.zw);
                                                                    let _e9955 = local_24[_e9939][0u];
                                                                    let _e9958 = local_24[_e9934][1u];
                                                                    let _e9964 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9952.x, _e9952.y, _e9771).xy, _e9771);
                                                                    phi_41026_ = (_e9937 + ((_e9955 * _e9958) * _e9964));
                                                                    phi_41023_ = (_e9939 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15146 = local_150;
                                                            phi_41020_ = _e15146;
                                                            phi_41017_ = (_e9934 + 1i);
                                                        }
                                                    }
                                                    let _e9970 = local_112;
                                                    phi_41027_ = (_e9970 * select(0.0069444445f, 0.0625f, _e9894));
                                                    break;
                                                }
                                            }
                                            let _e9973 = phi_41027_;
                                            phi_41031_ = _e9973;
                                            break;
                                        }
                                    }
                                    let _e9975 = phi_41031_;
                                    phi_41049_ = _e9975;
                                    break;
                                }
                            }
                            let _e9977 = phi_41049_;
                            phi_41050_ = _e9977;
                        } else {
                            phi_41050_ = 1f;
                        }
                        let _e9979 = phi_41050_;
                        let _e9981 = dot(_e8437, _e9427);
                        let _e9983 = vec3<f32>(dot(_e8430, _e9427), _e9981, dot(_e8444, _e9427));
                        if _e8381 {
                            let _e9984 = clamp(_e9983, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e9988 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e9984 * _e9984)), vec3<f32>(0f, 0f, 0f)));
                            phi_41052_ = vec3<f32>(0f, 0f, 0f);
                            phi_41051_ = 0i;
                            loop {
                                let _e9990 = phi_41052_;
                                let _e9992 = phi_41051_;
                                local_113 = _e9990;
                                if (_e9992 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e9997 = local_3[_e9992];
                                    let _e10000 = local_2[_e9992];
                                    let _e10004 = local_3[_e9992];
                                    let _e10006 = local_2[_e9992];
                                    let _e10014 = local_1[_e9992];
                                    let _e10017 = local[_e9992];
                                    let _e10021 = local_1[_e9992];
                                    let _e10023 = local[_e9992];
                                    phi_41052_ = (_e9990 + ((((max(_e9984, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e9984 * _e9997) - (_e9988 * _e10000)), vec3<f32>(0f, 0f, 0f)) + max(((_e9984 * _e10004) + (_e9988 * _e10006)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e9984 * _e10014) - (_e9988 * _e10017)), vec3<f32>(0f, 0f, 0f)) + max(((_e9984 * _e10021) + (_e9988 * _e10023)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e9992 == 0i))));
                                    phi_41051_ = (_e9992 + 1i);
                                }
                            }
                            let _e10037 = local_113;
                            phi_41053_ = mix(max(_e9983, vec3<f32>(0f, 0f, 0f)), _e10037, _e8369);
                        } else {
                            phi_41053_ = vec3(max(_e9981, 0f));
                        }
                        let _e10042 = phi_41053_;
                        let _e10045 = (_e9395 + ((_e10042 * _e9448) * _e9979));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e10048 = normalize((_e9427 + _e1423));
                                let _e10050 = clamp(dot(_e8358, _e9427), 0f, 1f);
                                if (_e10050 <= 0f) {
                                    phi_41101_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e10053 = clamp(dot(_e8358, _e10048), 0f, 1f);
                                let _e10063 = global_23.member_2[0u];
                                let _e10065 = clamp((_e4329 * _e10063), 0.045f, 1f);
                                let _e10066 = (_e10065 * _e10065);
                                let _e10067 = (_e10066 * _e10066);
                                let _e10068 = (_e10053 * _e10053);
                                let _e10071 = ((_e10068 * (_e10067 - 1f)) + 1f);
                                let _e10075 = (_e8360 * _e8360);
                                let _e10076 = (1f - _e10067);
                                let _e10081 = (_e10050 * _e10050);
                                let _e10089 = ((_e10067 / ((3.1415927f * _e10071) * _e10071)) * (0.5f / max(((_e10050 * sqrt(((_e10075 * _e10076) + _e10067))) + (_e8360 * sqrt(((_e10081 * _e10076) + _e10067)))), 0.00001f)));
                                let _e10092 = global_23.member_2[3u];
                                phi_41100_ = _e10089;
                                if (_e10092 > 0.5f) {
                                    let _e10096 = global_23.member_2[1u];
                                    let _e10098 = clamp((_e4329 * _e10096), 0.045f, 1f);
                                    let _e10099 = (_e10098 * _e10098);
                                    let _e10100 = (_e10099 * _e10099);
                                    let _e10103 = ((_e10068 * (_e10100 - 1f)) + 1f);
                                    let _e10107 = (1f - _e10100);
                                    let _e10122 = global_23.member_2[2u];
                                    phi_41100_ = mix(_e10089, ((_e10100 / ((3.1415927f * _e10103) * _e10103)) * (0.5f / max(((_e10050 * sqrt(((_e10075 * _e10107) + _e10100))) + (_e8360 * sqrt(((_e10081 * _e10107) + _e10100)))), 0.00001f))), _e10122);
                                }
                                let _e10125 = phi_41100_;
                                phi_41101_ = ((_e8364 + ((vec3<f32>(1f, 1f, 1f) - _e8364) * pow((1f - clamp(dot(_e1423, _e10048), 0f, 1f)), 5f))) * ((_e10125 * 3.1415927f) * _e10050));
                                break;
                            }
                        }
                        let _e10130 = phi_41101_;
                        local_147 = (_e9393 + ((_e10130 * _e9448) * _e9979));
                        phi_22780_ = _e8387;
                        if _e8387 {
                            phi_22780_ = (dot(_e1428, _e9427) < 0.1f);
                        }
                        let _e10137 = phi_22780_;
                        phi_42884_ = _e10045;
                        if _e10137 {
                            if _e1431 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e10141 = global.member_21[2u];
                                        let _e10144 = global.member_21[3u];
                                        if (_e9413 >= u32((_e10141 + _e10144))) {
                                            let _e10151 = global_23.member_1[1u];
                                            let _e10154 = ((1200f / _e8398) / (0.6f + (6f * _e10151)));
                                            let _e10156 = (-(_e10154) * _e10154);
                                            phi_41244_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e10156 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e10156 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e10156 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e10156 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e10156 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e10156 * 0.13495277f))));
                                            break;
                                        }
                                        let _e10181 = (_e1421 - (_e1428 * 0.004f));
                                        let _e10183 = (_e10181 + (_e9427 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e10185 = u32(_e10141);
                                                let _e10186 = (_e9413 < _e10185);
                                                local_120 = _e10186;
                                                local_124 = _e10185;
                                                if _e10186 {
                                                    let _e10189 = global.member_26[_e9413];
                                                    let _e10192 = global.member_15[_e9413];
                                                    let _e10201 = (_e10189.z * max((_e10192 * vec4<f32>(_e10183.x, _e10183.y, _e10183.z, 1f)).w, 0f));
                                                    let _e10204 = global.member_25[0u];
                                                    let _e10210 = global.member_25[1u];
                                                    let _e10213 = ((_e10183 + (_e1428 * (_e10201 * _e10204))) + (_e9427 * (_e10201 * _e10210)));
                                                    let _e10218 = (_e10192 * vec4<f32>(_e10213.x, _e10213.y, _e10213.z, 1f));
                                                    if (_e10218.w <= 0f) {
                                                        phi_41163_ = 1f;
                                                        break;
                                                    }
                                                    let _e10223 = (_e10218.xyz / vec3(_e10218.w));
                                                    let _e10225 = (_e10223.x < 0f);
                                                    phi_27269_ = _e10225;
                                                    if !(_e10225) {
                                                        phi_27269_ = (_e10223.x > 1f);
                                                    }
                                                    let _e10229 = phi_27269_;
                                                    phi_27276_ = _e10229;
                                                    if !(_e10229) {
                                                        phi_27276_ = (_e10223.y < 0f);
                                                    }
                                                    let _e10234 = phi_27276_;
                                                    phi_27283_ = _e10234;
                                                    if !(_e10234) {
                                                        phi_27283_ = (_e10223.y > 1f);
                                                    }
                                                    let _e10239 = phi_27283_;
                                                    phi_27290_ = _e10239;
                                                    if !(_e10239) {
                                                        phi_27290_ = (_e10223.z > 1f);
                                                    }
                                                    let _e10244 = phi_27290_;
                                                    if _e10244 {
                                                        phi_41163_ = 1f;
                                                        break;
                                                    }
                                                    let _e10247 = _e10189.xy;
                                                    let _e10249 = global.member_23;
                                                    let _e10250 = _e10249.zw;
                                                    let _e10253 = global.member_25[3u];
                                                    let _e10255 = (_e10247 + (_e10223.xy * _e10250));
                                                    let _e10257 = global.member_22;
                                                    let _e10258 = _e10257.xy;
                                                    let _e10259 = (_e10258 * 0.5f);
                                                    let _e10260 = (_e10247 + _e10259);
                                                    let _e10262 = ((_e10247 + _e10250) - _e10259);
                                                    let _e10267 = vec4<f32>(_e10260.x, _e10260.y, _e10262.x, _e10262.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e10271 = global.member_25[2u];
                                                            let _e10272 = i32(_e10271);
                                                            if (_e10272 > 0i) {
                                                                let _e10279 = (fract((52.982918f * fract(dot(_e9342, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                phi_41162_ = vec2<f32>(cos(_e10279), sin(_e10279));
                                                                phi_41160_ = 0f;
                                                                phi_41159_ = 0f;
                                                                phi_41158_ = 0i;
                                                                loop {
                                                                    let _e10286 = phi_41162_;
                                                                    let _e10288 = phi_41160_;
                                                                    let _e10290 = phi_41159_;
                                                                    let _e10292 = phi_41158_;
                                                                    local_114 = _e10290;
                                                                    local_115 = _e10288;
                                                                    if (_e10292 < _e10272) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e10296 = ((f32(_e10292) + 0.5f) * (1f / f32(_e10272)));
                                                                        let _e10300 = (1f - (0.5f * _e10296));
                                                                        let _e10305 = clamp((_e10255 + ((_e10286 * sqrt(_e10296)) * (_e10258 * _e10253))), _e10267.xy, _e10267.zw);
                                                                        let _e10310 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10305.x, _e10305.y, _e10223.z).xy, _e10223.z);
                                                                        phi_41162_ = vec2<f32>(((_e10286.x * -0.7373688f) - (_e10286.y * 0.6754903f)), ((_e10286.x * 0.6754903f) + (_e10286.y * -0.7373688f)));
                                                                        phi_41160_ = (_e10288 + _e10300);
                                                                        phi_41159_ = (_e10290 + (_e10300 * _e10310));
                                                                        phi_41158_ = (_e10292 + 1i);
                                                                    }
                                                                }
                                                                let _e10325 = local_114;
                                                                let _e10327 = local_115;
                                                                phi_41161_ = (_e10325 / _e10327);
                                                                break;
                                                            }
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e10332 = global.member_22[2u];
                                                                    let _e10333 = i32(_e10332);
                                                                    if (_e10333 <= 0i) {
                                                                        let _e10337 = clamp(_e10255, _e10267.xy, _e10267.zw);
                                                                        let _e10342 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10337.x, _e10337.y, _e10223.z).xy, _e10223.z);
                                                                        phi_41157_ = _e10342;
                                                                        break;
                                                                    }
                                                                    let _e10344 = ((_e10255 / _e10258) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e10345 = floor(_e10344);
                                                                    let _e10346 = (_e10344 - _e10345);
                                                                    let _e10348 = (_e10333 == 1i);
                                                                    if _e10348 {
                                                                        let _e10349 = (_e10346 * 2f);
                                                                        local_18[0i] = (vec2<f32>(3f, 3f) - _e10349);
                                                                        local_18[1i] = (vec2<f32>(1f, 1f) + _e10349);
                                                                        let _e10355 = local_18[0i];
                                                                        local_19[0i] = (((vec2<f32>(2f, 2f) - _e10346) / _e10355) - vec2<f32>(1f, 1f));
                                                                        let _e10359 = local_18[1i];
                                                                        local_19[1i] = ((_e10346 / _e10359) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e10363 = (_e10346 * 3f);
                                                                        local_18[0i] = (vec2<f32>(4f, 4f) - _e10363);
                                                                        local_18[1i] = vec2<f32>(7f, 7f);
                                                                        local_18[2i] = (vec2<f32>(1f, 1f) + _e10363);
                                                                        let _e10371 = local_18[0i];
                                                                        local_19[0i] = (((vec2<f32>(3f, 3f) - (_e10346 * 2f)) / _e10371) - vec2<f32>(2f, 2f));
                                                                        let _e10376 = local_18[1i];
                                                                        local_19[1i] = ((vec2<f32>(3f, 3f) + _e10346) / _e10376);
                                                                        let _e10379 = local_18[2i];
                                                                        local_19[2i] = ((_e10346 / _e10379) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e10384 = select(3i, 2i, _e10348);
                                                                    phi_41150_ = 0f;
                                                                    phi_41147_ = 0i;
                                                                    loop {
                                                                        let _e10386 = phi_41150_;
                                                                        let _e10388 = phi_41147_;
                                                                        local_116 = _e10386;
                                                                        if (_e10388 < _e10384) {
                                                                            phi_41156_ = _e10386;
                                                                            phi_41153_ = 0i;
                                                                            loop {
                                                                                let _e10391 = phi_41156_;
                                                                                let _e10393 = phi_41153_;
                                                                                local_151 = _e10391;
                                                                                if (_e10393 < _e10384) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e10397 = local_19[_e10393][0u];
                                                                                    let _e10400 = local_19[_e10388][1u];
                                                                                    let _e10406 = clamp((_e10258 * ((_e10345 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10397, _e10400))), _e10267.xy, _e10267.zw);
                                                                                    let _e10409 = local_18[_e10393][0u];
                                                                                    let _e10412 = local_18[_e10388][1u];
                                                                                    let _e10418 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10406.x, _e10406.y, _e10223.z).xy, _e10223.z);
                                                                                    phi_41156_ = (_e10391 + ((_e10409 * _e10412) * _e10418));
                                                                                    phi_41153_ = (_e10393 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e15174 = local_151;
                                                                            phi_41150_ = _e15174;
                                                                            phi_41147_ = (_e10388 + 1i);
                                                                        }
                                                                    }
                                                                    let _e10424 = local_116;
                                                                    phi_41157_ = (_e10424 * select(0.0069444445f, 0.0625f, _e10348));
                                                                    break;
                                                                }
                                                            }
                                                            let _e10427 = phi_41157_;
                                                            phi_41161_ = _e10427;
                                                            break;
                                                        }
                                                    }
                                                    let _e10429 = phi_41161_;
                                                    phi_41163_ = _e10429;
                                                    break;
                                                }
                                                let _e10430 = (_e9413 - _e10185);
                                                if (_e10430 >= u32(_e10144)) {
                                                    phi_41163_ = 1f;
                                                    break;
                                                }
                                                let _e10435 = global.member_27[_e10430];
                                                let _e10438 = global.member_28[_e10430];
                                                let _e10440 = _e10435.xyz;
                                                let _e10443 = (_e10435.w * length((_e10183 - _e10440)));
                                                let _e10446 = global.member_25[0u];
                                                let _e10452 = global.member_25[1u];
                                                let _e10456 = (((_e10183 + (_e1428 * (_e10443 * _e10446))) + (_e9427 * (_e10443 * _e10452))) - _e10440);
                                                let _e10457 = abs(_e10456);
                                                let _e10460 = (_e10457.x >= _e10457.y);
                                                phi_27362_ = _e10460;
                                                if _e10460 {
                                                    phi_27362_ = (_e10457.x >= _e10457.z);
                                                }
                                                let _e10464 = phi_27362_;
                                                if _e10464 {
                                                    phi_41129_ = select(1i, 0i, (_e10456.x > 0f));
                                                    phi_41127_ = _e10457.x;
                                                } else {
                                                    let _e10469 = (_e10457.y >= _e10457.z);
                                                    if _e10469 {
                                                        phi_41130_ = select(3i, 2i, (_e10456.y > 0f));
                                                    } else {
                                                        phi_41130_ = select(5i, 4i, (_e10456.z > 0f));
                                                    }
                                                    let _e10477 = phi_41130_;
                                                    phi_41129_ = _e10477;
                                                    phi_41127_ = select(_e10457.z, _e10457.y, _e10469);
                                                }
                                                let _e10480 = phi_41129_;
                                                let _e10482 = phi_41127_;
                                                if (_e10482 <= 0f) {
                                                    phi_41163_ = 1f;
                                                    break;
                                                }
                                                local_20 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e10485 = local_20[_e10480];
                                                local_21 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e10488 = local_21[_e10480];
                                                let _e10493 = global.member_24[2u];
                                                let _e10496 = (vec2<f32>(dot(_e10456, _e10485), dot(_e10456, _e10488)) / vec2((_e10482 * _e10493)));
                                                let _e10500 = (_e10438.z + (_e10438.w / _e10482));
                                                if (_e10500 > 1f) {
                                                    phi_41163_ = 1f;
                                                    break;
                                                }
                                                let _e10515 = global.member_24;
                                                let _e10516 = _e10515.xy;
                                                let _e10518 = (_e10438.xy + (vec2<f32>(f32((_e10480 - (i32(floor((f32(_e10480) / f32(3i)))) * 3i))), f32((_e10480 / 3i))) * _e10516));
                                                let _e10528 = global.member_25[3u];
                                                let _e10530 = (_e10518 + (vec2<f32>((0.5f + (0.5f * _e10496.x)), (0.5f - (0.5f * _e10496.y))) * _e10516));
                                                let _e10532 = global.member_22;
                                                let _e10533 = _e10532.xy;
                                                let _e10534 = (_e10533 * 0.5f);
                                                let _e10535 = (_e10518 + _e10534);
                                                let _e10537 = ((_e10518 + _e10516) - _e10534);
                                                let _e10542 = vec4<f32>(_e10535.x, _e10535.y, _e10537.x, _e10537.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e10546 = global.member_25[2u];
                                                        let _e10547 = i32(_e10546);
                                                        if (_e10547 > 0i) {
                                                            let _e10554 = (fract((52.982918f * fract(dot(_e9342, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                            phi_41146_ = vec2<f32>(cos(_e10554), sin(_e10554));
                                                            phi_41144_ = 0f;
                                                            phi_41143_ = 0f;
                                                            phi_41142_ = 0i;
                                                            loop {
                                                                let _e10561 = phi_41146_;
                                                                let _e10563 = phi_41144_;
                                                                let _e10565 = phi_41143_;
                                                                let _e10567 = phi_41142_;
                                                                local_117 = _e10565;
                                                                local_118 = _e10563;
                                                                if (_e10567 < _e10547) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e10571 = ((f32(_e10567) + 0.5f) * (1f / f32(_e10547)));
                                                                    let _e10575 = (1f - (0.5f * _e10571));
                                                                    let _e10580 = clamp((_e10530 + ((_e10561 * sqrt(_e10571)) * (_e10533 * _e10528))), _e10542.xy, _e10542.zw);
                                                                    let _e10585 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10580.x, _e10580.y, _e10500).xy, _e10500);
                                                                    phi_41146_ = vec2<f32>(((_e10561.x * -0.7373688f) - (_e10561.y * 0.6754903f)), ((_e10561.x * 0.6754903f) + (_e10561.y * -0.7373688f)));
                                                                    phi_41144_ = (_e10563 + _e10575);
                                                                    phi_41143_ = (_e10565 + (_e10575 * _e10585));
                                                                    phi_41142_ = (_e10567 + 1i);
                                                                }
                                                            }
                                                            let _e10600 = local_117;
                                                            let _e10602 = local_118;
                                                            phi_41145_ = (_e10600 / _e10602);
                                                            break;
                                                        }
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e10607 = global.member_22[2u];
                                                                let _e10608 = i32(_e10607);
                                                                if (_e10608 <= 0i) {
                                                                    let _e10612 = clamp(_e10530, _e10542.xy, _e10542.zw);
                                                                    let _e10617 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10612.x, _e10612.y, _e10500).xy, _e10500);
                                                                    phi_41141_ = _e10617;
                                                                    break;
                                                                }
                                                                let _e10619 = ((_e10530 / _e10533) + vec2<f32>(0.5f, 0.5f));
                                                                let _e10620 = floor(_e10619);
                                                                let _e10621 = (_e10619 - _e10620);
                                                                let _e10623 = (_e10608 == 1i);
                                                                if _e10623 {
                                                                    let _e10624 = (_e10621 * 2f);
                                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e10624);
                                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e10624);
                                                                    let _e10630 = local_16[0i];
                                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e10621) / _e10630) - vec2<f32>(1f, 1f));
                                                                    let _e10634 = local_16[1i];
                                                                    local_17[1i] = ((_e10621 / _e10634) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e10638 = (_e10621 * 3f);
                                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e10638);
                                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e10638);
                                                                    let _e10646 = local_16[0i];
                                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e10621 * 2f)) / _e10646) - vec2<f32>(2f, 2f));
                                                                    let _e10651 = local_16[1i];
                                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e10621) / _e10651);
                                                                    let _e10654 = local_16[2i];
                                                                    local_17[2i] = ((_e10621 / _e10654) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e10659 = select(3i, 2i, _e10623);
                                                                phi_41134_ = 0f;
                                                                phi_41131_ = 0i;
                                                                loop {
                                                                    let _e10661 = phi_41134_;
                                                                    let _e10663 = phi_41131_;
                                                                    local_119 = _e10661;
                                                                    if (_e10663 < _e10659) {
                                                                        phi_41140_ = _e10661;
                                                                        phi_41137_ = 0i;
                                                                        loop {
                                                                            let _e10666 = phi_41140_;
                                                                            let _e10668 = phi_41137_;
                                                                            local_152 = _e10666;
                                                                            if (_e10668 < _e10659) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e10672 = local_17[_e10668][0u];
                                                                                let _e10675 = local_17[_e10663][1u];
                                                                                let _e10681 = clamp((_e10533 * ((_e10620 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10672, _e10675))), _e10542.xy, _e10542.zw);
                                                                                let _e10684 = local_16[_e10668][0u];
                                                                                let _e10687 = local_16[_e10663][1u];
                                                                                let _e10693 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10681.x, _e10681.y, _e10500).xy, _e10500);
                                                                                phi_41140_ = (_e10666 + ((_e10684 * _e10687) * _e10693));
                                                                                phi_41137_ = (_e10668 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e15193 = local_152;
                                                                        phi_41134_ = _e15193;
                                                                        phi_41131_ = (_e10663 + 1i);
                                                                    }
                                                                }
                                                                let _e10699 = local_119;
                                                                phi_41141_ = (_e10699 * select(0.0069444445f, 0.0625f, _e10623));
                                                                break;
                                                            }
                                                        }
                                                        let _e10702 = phi_41141_;
                                                        phi_41145_ = _e10702;
                                                        break;
                                                    }
                                                }
                                                let _e10704 = phi_41145_;
                                                phi_41163_ = _e10704;
                                                break;
                                            }
                                        }
                                        let _e10706 = phi_41163_;
                                        if (_e10706 <= 0f) {
                                            phi_41244_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_41166_ = vec3<f32>(1f, 1f, 1f);
                                        phi_41165_ = vec3<f32>(0f, 0f, 0f);
                                        phi_41164_ = 0i;
                                        loop {
                                            let _e10709 = phi_41166_;
                                            let _e10711 = phi_41165_;
                                            let _e10713 = phi_41164_;
                                            local_157 = _e10711;
                                            if (_e10713 < 4i) {
                                                local_22 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e10716 = local_22[_e10713];
                                                let _e10720 = global_23.member_1[1u];
                                                let _e10723 = ((_e10716 * 1000f) / (0.6f + (6f * _e10720)));
                                                let _e10725 = (-(_e10723) * _e10723);
                                                let _e10748 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e10725 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e10725 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e10725 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e10725 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e10725 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e10725 * 0.13495277f))));
                                                local_23 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e10751 = local_23[_e10713];
                                                let _e10753 = (_e10181 + (_e9427 * _e10751));
                                                local_153 = _e10748;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e10756 = local_120;
                                                        if _e10756 {
                                                            let _e10759 = global.member_26[_e9413];
                                                            let _e10762 = global.member_15[_e9413];
                                                            let _e10771 = (_e10759.z * max((_e10762 * vec4<f32>(_e10753.x, _e10753.y, _e10753.z, 1f)).w, 0f));
                                                            let _e10774 = global.member_25[0u];
                                                            let _e10780 = global.member_25[1u];
                                                            let _e10783 = ((_e10753 + (_e1428 * (_e10771 * _e10774))) + (_e9427 * (_e10771 * _e10780)));
                                                            let _e10788 = (_e10762 * vec4<f32>(_e10783.x, _e10783.y, _e10783.z, 1f));
                                                            if (_e10788.w <= 0f) {
                                                                phi_41203_ = 1f;
                                                                break;
                                                            }
                                                            let _e10793 = (_e10788.xyz / vec3(_e10788.w));
                                                            let _e10795 = (_e10793.x < 0f);
                                                            phi_28318_ = _e10795;
                                                            if !(_e10795) {
                                                                phi_28318_ = (_e10793.x > 1f);
                                                            }
                                                            let _e10799 = phi_28318_;
                                                            phi_28325_ = _e10799;
                                                            if !(_e10799) {
                                                                phi_28325_ = (_e10793.y < 0f);
                                                            }
                                                            let _e10804 = phi_28325_;
                                                            phi_28332_ = _e10804;
                                                            if !(_e10804) {
                                                                phi_28332_ = (_e10793.y > 1f);
                                                            }
                                                            let _e10809 = phi_28332_;
                                                            phi_28339_ = _e10809;
                                                            if !(_e10809) {
                                                                phi_28339_ = (_e10793.z > 1f);
                                                            }
                                                            let _e10814 = phi_28339_;
                                                            if _e10814 {
                                                                phi_41203_ = 1f;
                                                                break;
                                                            }
                                                            let _e10817 = _e10759.xy;
                                                            let _e10819 = global.member_23;
                                                            let _e10820 = _e10819.zw;
                                                            let _e10823 = global.member_25[3u];
                                                            let _e10825 = (_e10817 + (_e10793.xy * _e10820));
                                                            let _e10827 = global.member_22;
                                                            let _e10828 = _e10827.xy;
                                                            let _e10829 = (_e10828 * 0.5f);
                                                            let _e10830 = (_e10817 + _e10829);
                                                            let _e10832 = ((_e10817 + _e10820) - _e10829);
                                                            let _e10837 = vec4<f32>(_e10830.x, _e10830.y, _e10832.x, _e10832.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e10841 = global.member_25[2u];
                                                                    let _e10842 = i32(_e10841);
                                                                    if (_e10842 > 0i) {
                                                                        let _e10849 = (fract((52.982918f * fract(dot(_e9342, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                        phi_41202_ = vec2<f32>(cos(_e10849), sin(_e10849));
                                                                        phi_41200_ = 0f;
                                                                        phi_41199_ = 0f;
                                                                        phi_41198_ = 0i;
                                                                        loop {
                                                                            let _e10856 = phi_41202_;
                                                                            let _e10858 = phi_41200_;
                                                                            let _e10860 = phi_41199_;
                                                                            let _e10862 = phi_41198_;
                                                                            local_121 = _e10860;
                                                                            local_122 = _e10858;
                                                                            if (_e10862 < _e10842) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e10866 = ((f32(_e10862) + 0.5f) * (1f / f32(_e10842)));
                                                                                let _e10870 = (1f - (0.5f * _e10866));
                                                                                let _e10875 = clamp((_e10825 + ((_e10856 * sqrt(_e10866)) * (_e10828 * _e10823))), _e10837.xy, _e10837.zw);
                                                                                let _e10880 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10875.x, _e10875.y, _e10793.z).xy, _e10793.z);
                                                                                phi_41202_ = vec2<f32>(((_e10856.x * -0.7373688f) - (_e10856.y * 0.6754903f)), ((_e10856.x * 0.6754903f) + (_e10856.y * -0.7373688f)));
                                                                                phi_41200_ = (_e10858 + _e10870);
                                                                                phi_41199_ = (_e10860 + (_e10870 * _e10880));
                                                                                phi_41198_ = (_e10862 + 1i);
                                                                            }
                                                                        }
                                                                        let _e10895 = local_121;
                                                                        let _e10897 = local_122;
                                                                        phi_41201_ = (_e10895 / _e10897);
                                                                        break;
                                                                    }
                                                                    switch bitcast<i32>(0u) {
                                                                        default: {
                                                                            let _e10902 = global.member_22[2u];
                                                                            let _e10903 = i32(_e10902);
                                                                            if (_e10903 <= 0i) {
                                                                                let _e10907 = clamp(_e10825, _e10837.xy, _e10837.zw);
                                                                                let _e10912 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10907.x, _e10907.y, _e10793.z).xy, _e10793.z);
                                                                                phi_41197_ = _e10912;
                                                                                break;
                                                                            }
                                                                            let _e10914 = ((_e10825 / _e10828) + vec2<f32>(0.5f, 0.5f));
                                                                            let _e10915 = floor(_e10914);
                                                                            let _e10916 = (_e10914 - _e10915);
                                                                            let _e10918 = (_e10903 == 1i);
                                                                            if _e10918 {
                                                                                let _e10919 = (_e10916 * 2f);
                                                                                local_12[0i] = (vec2<f32>(3f, 3f) - _e10919);
                                                                                local_12[1i] = (vec2<f32>(1f, 1f) + _e10919);
                                                                                let _e10925 = local_12[0i];
                                                                                local_13[0i] = (((vec2<f32>(2f, 2f) - _e10916) / _e10925) - vec2<f32>(1f, 1f));
                                                                                let _e10929 = local_12[1i];
                                                                                local_13[1i] = ((_e10916 / _e10929) + vec2<f32>(1f, 1f));
                                                                            } else {
                                                                                let _e10933 = (_e10916 * 3f);
                                                                                local_12[0i] = (vec2<f32>(4f, 4f) - _e10933);
                                                                                local_12[1i] = vec2<f32>(7f, 7f);
                                                                                local_12[2i] = (vec2<f32>(1f, 1f) + _e10933);
                                                                                let _e10941 = local_12[0i];
                                                                                local_13[0i] = (((vec2<f32>(3f, 3f) - (_e10916 * 2f)) / _e10941) - vec2<f32>(2f, 2f));
                                                                                let _e10946 = local_12[1i];
                                                                                local_13[1i] = ((vec2<f32>(3f, 3f) + _e10916) / _e10946);
                                                                                let _e10949 = local_12[2i];
                                                                                local_13[2i] = ((_e10916 / _e10949) + vec2<f32>(2f, 2f));
                                                                            }
                                                                            let _e10954 = select(3i, 2i, _e10918);
                                                                            phi_41190_ = 0f;
                                                                            phi_41187_ = 0i;
                                                                            loop {
                                                                                let _e10956 = phi_41190_;
                                                                                let _e10958 = phi_41187_;
                                                                                local_123 = _e10956;
                                                                                if (_e10958 < _e10954) {
                                                                                    phi_41196_ = _e10956;
                                                                                    phi_41193_ = 0i;
                                                                                    loop {
                                                                                        let _e10961 = phi_41196_;
                                                                                        let _e10963 = phi_41193_;
                                                                                        local_155 = _e10961;
                                                                                        if (_e10963 < _e10954) {
                                                                                            continue;
                                                                                        } else {
                                                                                            break;
                                                                                        }
                                                                                        continuing {
                                                                                            let _e10967 = local_13[_e10963][0u];
                                                                                            let _e10970 = local_13[_e10958][1u];
                                                                                            let _e10976 = clamp((_e10828 * ((_e10915 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10967, _e10970))), _e10837.xy, _e10837.zw);
                                                                                            let _e10979 = local_12[_e10963][0u];
                                                                                            let _e10982 = local_12[_e10958][1u];
                                                                                            let _e10988 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10976.x, _e10976.y, _e10793.z).xy, _e10793.z);
                                                                                            phi_41196_ = (_e10961 + ((_e10979 * _e10982) * _e10988));
                                                                                            phi_41193_ = (_e10963 + 1i);
                                                                                        }
                                                                                    }
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e15221 = local_155;
                                                                                    phi_41190_ = _e15221;
                                                                                    phi_41187_ = (_e10958 + 1i);
                                                                                }
                                                                            }
                                                                            let _e10994 = local_123;
                                                                            phi_41197_ = (_e10994 * select(0.0069444445f, 0.0625f, _e10918));
                                                                            break;
                                                                        }
                                                                    }
                                                                    let _e10997 = phi_41197_;
                                                                    phi_41201_ = _e10997;
                                                                    break;
                                                                }
                                                            }
                                                            let _e10999 = phi_41201_;
                                                            phi_41203_ = _e10999;
                                                            break;
                                                        }
                                                        let _e11001 = local_124;
                                                        let _e11002 = (_e9413 - _e11001);
                                                        if (_e11002 >= u32(_e10144)) {
                                                            phi_41203_ = 1f;
                                                            break;
                                                        }
                                                        let _e11007 = global.member_27[_e11002];
                                                        let _e11010 = global.member_28[_e11002];
                                                        let _e11012 = _e11007.xyz;
                                                        let _e11015 = (_e11007.w * length((_e10753 - _e11012)));
                                                        let _e11018 = global.member_25[0u];
                                                        let _e11024 = global.member_25[1u];
                                                        let _e11028 = (((_e10753 + (_e1428 * (_e11015 * _e11018))) + (_e9427 * (_e11015 * _e11024))) - _e11012);
                                                        let _e11029 = abs(_e11028);
                                                        let _e11032 = (_e11029.x >= _e11029.y);
                                                        phi_28411_ = _e11032;
                                                        if _e11032 {
                                                            phi_28411_ = (_e11029.x >= _e11029.z);
                                                        }
                                                        let _e11036 = phi_28411_;
                                                        if _e11036 {
                                                            phi_41169_ = select(1i, 0i, (_e11028.x > 0f));
                                                            phi_41167_ = _e11029.x;
                                                        } else {
                                                            let _e11041 = (_e11029.y >= _e11029.z);
                                                            if _e11041 {
                                                                phi_41170_ = select(3i, 2i, (_e11028.y > 0f));
                                                            } else {
                                                                phi_41170_ = select(5i, 4i, (_e11028.z > 0f));
                                                            }
                                                            let _e11049 = phi_41170_;
                                                            phi_41169_ = _e11049;
                                                            phi_41167_ = select(_e11029.z, _e11029.y, _e11041);
                                                        }
                                                        let _e11052 = phi_41169_;
                                                        let _e11054 = phi_41167_;
                                                        if (_e11054 <= 0f) {
                                                            phi_41203_ = 1f;
                                                            break;
                                                        }
                                                        local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e11057 = local_14[_e11052];
                                                        local_15 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e11060 = local_15[_e11052];
                                                        let _e11065 = global.member_24[2u];
                                                        let _e11068 = (vec2<f32>(dot(_e11028, _e11057), dot(_e11028, _e11060)) / vec2((_e11054 * _e11065)));
                                                        let _e11072 = (_e11010.z + (_e11010.w / _e11054));
                                                        if (_e11072 > 1f) {
                                                            phi_41203_ = 1f;
                                                            break;
                                                        }
                                                        let _e11087 = global.member_24;
                                                        let _e11088 = _e11087.xy;
                                                        let _e11090 = (_e11010.xy + (vec2<f32>(f32((_e11052 - (i32(floor((f32(_e11052) / f32(3i)))) * 3i))), f32((_e11052 / 3i))) * _e11088));
                                                        let _e11100 = global.member_25[3u];
                                                        let _e11102 = (_e11090 + (vec2<f32>((0.5f + (0.5f * _e11068.x)), (0.5f - (0.5f * _e11068.y))) * _e11088));
                                                        let _e11104 = global.member_22;
                                                        let _e11105 = _e11104.xy;
                                                        let _e11106 = (_e11105 * 0.5f);
                                                        let _e11107 = (_e11090 + _e11106);
                                                        let _e11109 = ((_e11090 + _e11088) - _e11106);
                                                        let _e11114 = vec4<f32>(_e11107.x, _e11107.y, _e11109.x, _e11109.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e11118 = global.member_25[2u];
                                                                let _e11119 = i32(_e11118);
                                                                if (_e11119 > 0i) {
                                                                    let _e11126 = (fract((52.982918f * fract(dot(_e9342, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                    phi_41186_ = vec2<f32>(cos(_e11126), sin(_e11126));
                                                                    phi_41184_ = 0f;
                                                                    phi_41183_ = 0f;
                                                                    phi_41182_ = 0i;
                                                                    loop {
                                                                        let _e11133 = phi_41186_;
                                                                        let _e11135 = phi_41184_;
                                                                        let _e11137 = phi_41183_;
                                                                        let _e11139 = phi_41182_;
                                                                        local_125 = _e11137;
                                                                        local_126 = _e11135;
                                                                        if (_e11139 < _e11119) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e11143 = ((f32(_e11139) + 0.5f) * (1f / f32(_e11119)));
                                                                            let _e11147 = (1f - (0.5f * _e11143));
                                                                            let _e11152 = clamp((_e11102 + ((_e11133 * sqrt(_e11143)) * (_e11105 * _e11100))), _e11114.xy, _e11114.zw);
                                                                            let _e11157 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11152.x, _e11152.y, _e11072).xy, _e11072);
                                                                            phi_41186_ = vec2<f32>(((_e11133.x * -0.7373688f) - (_e11133.y * 0.6754903f)), ((_e11133.x * 0.6754903f) + (_e11133.y * -0.7373688f)));
                                                                            phi_41184_ = (_e11135 + _e11147);
                                                                            phi_41183_ = (_e11137 + (_e11147 * _e11157));
                                                                            phi_41182_ = (_e11139 + 1i);
                                                                        }
                                                                    }
                                                                    let _e11172 = local_125;
                                                                    let _e11174 = local_126;
                                                                    phi_41185_ = (_e11172 / _e11174);
                                                                    break;
                                                                }
                                                                switch bitcast<i32>(0u) {
                                                                    default: {
                                                                        let _e11179 = global.member_22[2u];
                                                                        let _e11180 = i32(_e11179);
                                                                        if (_e11180 <= 0i) {
                                                                            let _e11184 = clamp(_e11102, _e11114.xy, _e11114.zw);
                                                                            let _e11189 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11184.x, _e11184.y, _e11072).xy, _e11072);
                                                                            phi_41181_ = _e11189;
                                                                            break;
                                                                        }
                                                                        let _e11191 = ((_e11102 / _e11105) + vec2<f32>(0.5f, 0.5f));
                                                                        let _e11192 = floor(_e11191);
                                                                        let _e11193 = (_e11191 - _e11192);
                                                                        let _e11195 = (_e11180 == 1i);
                                                                        if _e11195 {
                                                                            let _e11196 = (_e11193 * 2f);
                                                                            local_10[0i] = (vec2<f32>(3f, 3f) - _e11196);
                                                                            local_10[1i] = (vec2<f32>(1f, 1f) + _e11196);
                                                                            let _e11202 = local_10[0i];
                                                                            local_11[0i] = (((vec2<f32>(2f, 2f) - _e11193) / _e11202) - vec2<f32>(1f, 1f));
                                                                            let _e11206 = local_10[1i];
                                                                            local_11[1i] = ((_e11193 / _e11206) + vec2<f32>(1f, 1f));
                                                                        } else {
                                                                            let _e11210 = (_e11193 * 3f);
                                                                            local_10[0i] = (vec2<f32>(4f, 4f) - _e11210);
                                                                            local_10[1i] = vec2<f32>(7f, 7f);
                                                                            local_10[2i] = (vec2<f32>(1f, 1f) + _e11210);
                                                                            let _e11218 = local_10[0i];
                                                                            local_11[0i] = (((vec2<f32>(3f, 3f) - (_e11193 * 2f)) / _e11218) - vec2<f32>(2f, 2f));
                                                                            let _e11223 = local_10[1i];
                                                                            local_11[1i] = ((vec2<f32>(3f, 3f) + _e11193) / _e11223);
                                                                            let _e11226 = local_10[2i];
                                                                            local_11[2i] = ((_e11193 / _e11226) + vec2<f32>(2f, 2f));
                                                                        }
                                                                        let _e11231 = select(3i, 2i, _e11195);
                                                                        phi_41174_ = 0f;
                                                                        phi_41171_ = 0i;
                                                                        loop {
                                                                            let _e11233 = phi_41174_;
                                                                            let _e11235 = phi_41171_;
                                                                            local_127 = _e11233;
                                                                            if (_e11235 < _e11231) {
                                                                                phi_41180_ = _e11233;
                                                                                phi_41177_ = 0i;
                                                                                loop {
                                                                                    let _e11238 = phi_41180_;
                                                                                    let _e11240 = phi_41177_;
                                                                                    local_156 = _e11238;
                                                                                    if (_e11240 < _e11231) {
                                                                                        continue;
                                                                                    } else {
                                                                                        break;
                                                                                    }
                                                                                    continuing {
                                                                                        let _e11244 = local_11[_e11240][0u];
                                                                                        let _e11247 = local_11[_e11235][1u];
                                                                                        let _e11253 = clamp((_e11105 * ((_e11192 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e11244, _e11247))), _e11114.xy, _e11114.zw);
                                                                                        let _e11256 = local_10[_e11240][0u];
                                                                                        let _e11259 = local_10[_e11235][1u];
                                                                                        let _e11265 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11253.x, _e11253.y, _e11072).xy, _e11072);
                                                                                        phi_41180_ = (_e11238 + ((_e11256 * _e11259) * _e11265));
                                                                                        phi_41177_ = (_e11240 + 1i);
                                                                                    }
                                                                                }
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e15241 = local_156;
                                                                                phi_41174_ = _e15241;
                                                                                phi_41171_ = (_e11235 + 1i);
                                                                            }
                                                                        }
                                                                        let _e11271 = local_127;
                                                                        phi_41181_ = (_e11271 * select(0.0069444445f, 0.0625f, _e11195));
                                                                        break;
                                                                    }
                                                                }
                                                                let _e11274 = phi_41181_;
                                                                phi_41185_ = _e11274;
                                                                break;
                                                            }
                                                        }
                                                        let _e11276 = phi_41185_;
                                                        phi_41203_ = _e11276;
                                                        break;
                                                    }
                                                }
                                                let _e11278 = phi_41203_;
                                                local_154 = (_e10711 + ((_e10709 - _e10748) * _e11278));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e15203 = local_153;
                                                phi_41166_ = _e15203;
                                                let _e15206 = local_154;
                                                phi_41165_ = _e15206;
                                                phi_41164_ = (_e10713 + 1i);
                                            }
                                        }
                                        let _e15251 = local_157;
                                        phi_41244_ = _e15251;
                                        break;
                                    }
                                }
                                let _e11283 = phi_41244_;
                                phi_41245_ = _e11283;
                            } else {
                                let _e11287 = global_23.member_1[1u];
                                let _e11290 = ((1200f / _e8398) / (0.6f + (6f * _e11287)));
                                let _e11292 = (-(_e11290) * _e11290);
                                phi_41245_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e11292 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e11292 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e11292 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e11292 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e11292 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e11292 * 0.13495277f))));
                            }
                            let _e11317 = phi_41245_;
                            let _e11318 = dot(_e1428, _e9427);
                            phi_42884_ = (_e10045 + ((_e11317 * _e9448) * (((smoothstep(0.1f, -0.3f, _e11318) * clamp((0.3f - _e11318), 0f, 1f)) * _e8386) * 2f)));
                        }
                        let _e11329 = phi_42884_;
                        local_148 = _e11329;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e15110 = local_147;
                        phi_40986_ = _e15110;
                        let _e15113 = local_148;
                        phi_40922_ = _e15113;
                        phi_40734_ = (_e9397 + bitcast<u32>(1i));
                    }
                }
                let _e15256 = local_158;
                phi_40955_ = _e15256;
                let _e15259 = local_159;
                phi_40920_ = _e15259;
            }
            let _e11333 = phi_40955_;
            let _e11335 = phi_40920_;
            let _e11338 = global_23.member_2[0u];
            let _e11341 = global_23.member_2[1u];
            let _e11344 = global_23.member_2[2u];
            let _e11347 = clamp((_e4329 * mix(_e11338, _e11341, _e11344)), 0.045f, 1f);
            let _e11349 = reflect(-(_e1423), _e8358);
            let _e11352 = global.member_29[0u];
            let _e11353 = (_e11352 > 0.5f);
            if _e11353 {
                let _e11355 = global.member_29;
                let _e11362 = ((_e11355.z * _e8358.x) - (_e11355.w * _e8358.z));
                let _e11366 = ((_e11355.w * _e8358.x) + (_e11355.z * _e8358.z));
                let _e11370 = (1.092548f * _e11362);
                local_9 = array<f32, 9>(0.282095f, (0.488603f * _e8358.y), (0.488603f * _e11366), (0.488603f * _e11362), (_e11370 * _e8358.y), ((1.092548f * _e8358.y) * _e11366), (0.315392f * (((3f * _e11366) * _e11366) - 1f)), (_e11370 * _e11366), (0.546274f * ((_e11362 * _e11362) - (_e8358.y * _e8358.y))));
                phi_40770_ = vec3<f32>(0f, 0f, 0f);
                phi_40769_ = 0i;
                loop {
                    let _e11385 = phi_40770_;
                    let _e11387 = phi_40769_;
                    local_128 = _e11385;
                    if (_e11387 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e11391 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e11387, 0i)), 0i);
                        let _e11394 = local_9[_e11387];
                        phi_40770_ = (_e11385 + (_e11391.xyz * _e11394));
                        phi_40769_ = (_e11387 + 1i);
                    }
                }
                let _e11399 = local_128;
                let _e11403 = global.member_29[1u];
                let _e11421 = vec2<f32>(((atan2(((_e11355.z * _e11349.x) - (_e11355.w * _e11349.z)), -(((_e11355.w * _e11349.x) + (_e11355.z * _e11349.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e11349.y, -1f, 1f)) * 0.31830987f));
                let _e11422 = (_e11347 * 5f);
                let _e11424 = min(i32(_e11422), 4i);
                local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e11426 = local_7[_e11424];
                let _e11430 = ((_e11421 * vec2<f32>(_e11426.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e11431 = floor(_e11430);
                let _e11432 = (_e11430 - _e11431);
                let _e11434 = i32(_e11431.x);
                let _e11436 = i32(_e11431.y);
                phi_40771_ = _e11434;
                if (_e11434 < 0i) {
                    phi_40771_ = (_e11434 + _e11426.z);
                }
                let _e11441 = phi_40771_;
                phi_40772_ = _e11441;
                if (_e11441 >= _e11426.z) {
                    phi_40772_ = (_e11441 - _e11426.z);
                }
                let _e11446 = phi_40772_;
                let _e11447 = (_e11446 + 1i);
                let _e11449 = select(_e11447, 0i, (_e11447 == _e11426.z));
                let _e11453 = min((_e11436 + 1i), (_e11426.w - 1i));
                let _e11454 = max(_e11436, 0i);
                let _e11455 = _e11426.xy;
                let _e11458 = textureLoad(global_5, (_e11455 + vec2<i32>(_e11446, _e11454)), 0i);
                let _e11462 = textureLoad(global_5, (_e11455 + vec2<i32>(_e11449, _e11454)), 0i);
                let _e11466 = textureLoad(global_5, (_e11455 + vec2<i32>(_e11446, _e11453)), 0i);
                let _e11470 = textureLoad(global_5, (_e11455 + vec2<i32>(_e11449, _e11453)), 0i);
                let _e11473 = vec3(_e11432.x);
                local_8 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e11481 = local_8[(_e11424 + 1i)];
                let _e11485 = ((_e11421 * vec2<f32>(_e11481.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e11486 = floor(_e11485);
                let _e11487 = (_e11485 - _e11486);
                let _e11489 = i32(_e11486.x);
                let _e11491 = i32(_e11486.y);
                phi_40778_ = _e11489;
                if (_e11489 < 0i) {
                    phi_40778_ = (_e11489 + _e11481.z);
                }
                let _e11496 = phi_40778_;
                phi_40779_ = _e11496;
                if (_e11496 >= _e11481.z) {
                    phi_40779_ = (_e11496 - _e11481.z);
                }
                let _e11501 = phi_40779_;
                let _e11502 = (_e11501 + 1i);
                let _e11504 = select(_e11502, 0i, (_e11502 == _e11481.z));
                let _e11508 = min((_e11491 + 1i), (_e11481.w - 1i));
                let _e11509 = max(_e11491, 0i);
                let _e11510 = _e11481.xy;
                let _e11513 = textureLoad(global_5, (_e11510 + vec2<i32>(_e11501, _e11509)), 0i);
                let _e11517 = textureLoad(global_5, (_e11510 + vec2<i32>(_e11504, _e11509)), 0i);
                let _e11521 = textureLoad(global_5, (_e11510 + vec2<i32>(_e11501, _e11508)), 0i);
                let _e11525 = textureLoad(global_5, (_e11510 + vec2<i32>(_e11504, _e11508)), 0i);
                let _e11528 = vec3(_e11487.x);
                phi_40795_ = (mix(mix(mix(_e11458.xyz, _e11462.xyz, _e11473), mix(_e11466.xyz, _e11470.xyz, _e11473), vec3(_e11432.y)), mix(mix(_e11513.xyz, _e11517.xyz, _e11528), mix(_e11521.xyz, _e11525.xyz, _e11528), vec3(_e11487.y)), vec3((_e11422 - f32(_e11424)))) * _e11403);
                phi_40785_ = (max(_e11399, vec3<f32>(0f, 0f, 0f)) * _e11403);
            } else {
                let _e11540 = global.member_9;
                let _e11541 = _e11540.xyz;
                let _e11543 = global.member_8;
                let _e11544 = _e11543.xyz;
                let _e11552 = global.member_8[3u];
                let _e11553 = (mix(_e11541, _e11544, vec3(((_e8358.y * 0.5f) + 0.5f))) * _e11552);
                phi_40795_ = mix((mix(_e11541, _e11544, vec3(((_e11349.y * 0.5f) + 0.5f))) * _e11552), _e11553, vec3(_e11347));
                phi_40785_ = _e11553;
            }
            let _e11563 = phi_40795_;
            let _e11565 = phi_40785_;
            let _e11568 = global.member_34[1u];
            phi_40886_ = _e11565;
            if (_e11568 > 0.5f) {
                let _e11573 = global.member_34[0u];
                phi_40793_ = _e11565;
                phi_40792_ = 0i;
                loop {
                    let _e11576 = phi_40793_;
                    let _e11578 = phi_40792_;
                    local_160 = _e11576;
                    if (_e11578 < i32(_e11568)) {
                        let _e11581 = (8i * (i32(_e11573) + _e11578));
                        let _e11585 = global_4.member[(_e11581 + 3i)];
                        let _e11586 = bitcast<vec4<f32>>(_e11585);
                        let _e11589 = global_4.member[_e11581];
                        let _e11590 = bitcast<vec4<f32>>(_e11589);
                        let _e11594 = global_4.member[(_e11581 + 1i)];
                        let _e11595 = bitcast<vec4<f32>>(_e11594);
                        let _e11599 = global_4.member[(_e11581 + 2i)];
                        let _e11600 = bitcast<vec4<f32>>(_e11599);
                        let _e11601 = _e11590.xyz;
                        let _e11605 = _e11595.xyz;
                        let _e11609 = _e11600.xyz;
                        let _e11613 = vec3<f32>((dot(_e11601, _e1421) + _e11590.w), (dot(_e11605, _e1421) + _e11595.w), (dot(_e11609, _e1421) + _e11600.w));
                        let _e11614 = _e11586.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e11618 = (_e11614 - abs(_e11613));
                                let _e11623 = min(_e11618.x, min(_e11618.y, _e11618.z));
                                if (_e11623 <= 0f) {
                                    phi_41008_ = 0f;
                                    break;
                                }
                                if (_e11586.w <= 0f) {
                                    phi_41008_ = 1f;
                                    break;
                                }
                                let _e11627 = min((_e11623 / _e11586.w), 1f);
                                phi_41008_ = ((_e11627 * _e11627) * (3f - (2f * _e11627)));
                                break;
                            }
                        }
                        let _e11633 = phi_41008_;
                        if (_e11633 <= 0f) {
                            phi_42877_ = _e11576;
                            continue;
                        }
                        let _e11638 = global_4.member[(_e11581 + 4i)];
                        let _e11640 = bitcast<vec4<f32>>(_e11638).xyz;
                        let _e11644 = global_4.member[(_e11581 + 5i)];
                        let _e11645 = bitcast<vec4<f32>>(_e11644);
                        let _e11650 = global_4.member[(_e11581 + 6i)][0u];
                        let _e11651 = bitcast<i32>(_e11650);
                        let _e11652 = dot(_e11601, _e8358);
                        let _e11653 = dot(_e11605, _e8358);
                        let _e11654 = dot(_e11609, _e8358);
                        let _e11655 = vec3<f32>(_e11652, _e11653, _e11654);
                        let _e11661 = ((_e1421 + (_e8358 * _e11645.x)) + (_e1423 * _e11645.y));
                        let _e11676 = clamp(((((vec3<f32>((dot(_e11601, _e11661) + _e11590.w), (dot(_e11605, _e11661) + _e11595.w), (dot(_e11609, _e11661) + _e11600.w)) + _e11614) / max((_e11614 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e11640) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e11640 - vec3<f32>(1f, 1f, 1f)));
                        let _e11677 = vec3<i32>(_e11640);
                        let _e11681 = min(vec3<i32>(_e11676), max((_e11677 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e11683 = (_e11676 - vec3<f32>(_e11681));
                        let _e11684 = (0.488603f * _e11653);
                        let _e11685 = (0.488603f * _e11654);
                        let _e11686 = (0.488603f * _e11652);
                        let _e11687 = (1.092548f * _e11652);
                        let _e11688 = (_e11687 * _e11653);
                        let _e11690 = ((1.092548f * _e11653) * _e11654);
                        let _e11694 = (0.315392f * (((3f * _e11654) * _e11654) - 1f));
                        let _e11695 = (_e11687 * _e11654);
                        let _e11699 = (0.546274f * ((_e11652 * _e11652) - (_e11653 * _e11653)));
                        let _e11700 = (_e11677 - vec3<i32>(1i, 1i, 1i));
                        let _e11701 = min(_e11681, _e11700);
                        let _e11712 = (_e11651 + ((_e11701.x + (_e11677.x * (_e11701.y + (_e11677.y * _e11701.z)))) * 4i));
                        let _e11713 = (vec3<f32>(1f, 1f, 1f) - _e11683);
                        let _e11720 = ((((((vec3<f32>(_e11701) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11640) * _e11614) * 2f) - _e11614) - _e11613);
                        let _e11726 = (dot((_e11720 * inverseSqrt(max(dot(_e11720, _e11720), 0.0000000001f))), _e11655) + 1f);
                        let _e11729 = (_e11713.x * _e11713.y);
                        let _e11736 = (_e11712 + 3i);
                        let _e11740 = global_4.member[_e11736][1u];
                        let _e11745 = (((_e11729 * _e11713.z) * ((0.25f * (_e11726 * _e11726)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11740).y > 0.5f)));
                        let _e11748 = global_4.member[_e11712];
                        let _e11752 = global_4.member[(_e11712 + 1i)];
                        let _e11756 = global_4.member[(_e11712 + 2i)];
                        let _e11759 = global_4.member[_e11736];
                        let _e11761 = unpack2x16float(_e11748.x);
                        let _e11763 = unpack2x16float(_e11748.y);
                        let _e11765 = unpack2x16float(_e11748.z);
                        let _e11767 = unpack2x16float(_e11748.w);
                        let _e11769 = unpack2x16float(_e11752.x);
                        let _e11771 = unpack2x16float(_e11752.y);
                        let _e11773 = unpack2x16float(_e11752.z);
                        let _e11775 = unpack2x16float(_e11752.w);
                        let _e11777 = unpack2x16float(_e11756.x);
                        let _e11779 = unpack2x16float(_e11756.y);
                        let _e11781 = unpack2x16float(_e11756.z);
                        let _e11783 = unpack2x16float(_e11756.w);
                        let _e11785 = unpack2x16float(_e11759.x);
                        let _e11841 = ((((((((((vec3<f32>(_e11761.x, _e11761.y, _e11763.x) * 0.282095f) + (vec3<f32>(_e11763.y, _e11765.x, _e11765.y) * _e11684)) + (vec3<f32>(_e11767.x, _e11767.y, _e11769.x) * _e11685)) + (vec3<f32>(_e11769.y, _e11771.x, _e11771.y) * _e11686)) + (vec3<f32>(_e11773.x, _e11773.y, _e11775.x) * _e11688)) + (vec3<f32>(_e11775.y, _e11777.x, _e11777.y) * _e11690)) + (vec3<f32>(_e11779.x, _e11779.y, _e11781.x) * _e11694)) + (vec3<f32>(_e11781.y, _e11783.x, _e11783.y) * _e11695)) + (vec3<f32>(_e11785.x, _e11785.y, unpack2x16float(_e11759.y).x) * _e11699)) * _e11745);
                        let _e11847 = min((_e11681 + vec3<i32>(1i, 0i, 0i)), _e11700);
                        let _e11856 = (_e11651 + ((_e11847.x + (_e11677.x * (_e11847.y + (_e11677.y * _e11847.z)))) * 4i));
                        let _e11863 = ((((((vec3<f32>(_e11847) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11640) * _e11614) * 2f) - _e11614) - _e11613);
                        let _e11869 = (dot((_e11863 * inverseSqrt(max(dot(_e11863, _e11863), 0.0000000001f))), _e11655) + 1f);
                        let _e11871 = (_e11683.x * _e11713.y);
                        let _e11877 = (_e11856 + 3i);
                        let _e11881 = global_4.member[_e11877][1u];
                        let _e11886 = (((_e11871 * _e11713.z) * ((0.25f * (_e11869 * _e11869)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11881).y > 0.5f)));
                        let _e11889 = global_4.member[_e11856];
                        let _e11893 = global_4.member[(_e11856 + 1i)];
                        let _e11897 = global_4.member[(_e11856 + 2i)];
                        let _e11900 = global_4.member[_e11877];
                        let _e11902 = unpack2x16float(_e11889.x);
                        let _e11904 = unpack2x16float(_e11889.y);
                        let _e11906 = unpack2x16float(_e11889.z);
                        let _e11908 = unpack2x16float(_e11889.w);
                        let _e11910 = unpack2x16float(_e11893.x);
                        let _e11912 = unpack2x16float(_e11893.y);
                        let _e11914 = unpack2x16float(_e11893.z);
                        let _e11916 = unpack2x16float(_e11893.w);
                        let _e11918 = unpack2x16float(_e11897.x);
                        let _e11920 = unpack2x16float(_e11897.y);
                        let _e11922 = unpack2x16float(_e11897.z);
                        let _e11924 = unpack2x16float(_e11897.w);
                        let _e11926 = unpack2x16float(_e11900.x);
                        let _e11982 = ((((((((((vec3<f32>(_e11902.x, _e11902.y, _e11904.x) * 0.282095f) + (vec3<f32>(_e11904.y, _e11906.x, _e11906.y) * _e11684)) + (vec3<f32>(_e11908.x, _e11908.y, _e11910.x) * _e11685)) + (vec3<f32>(_e11910.y, _e11912.x, _e11912.y) * _e11686)) + (vec3<f32>(_e11914.x, _e11914.y, _e11916.x) * _e11688)) + (vec3<f32>(_e11916.y, _e11918.x, _e11918.y) * _e11690)) + (vec3<f32>(_e11920.x, _e11920.y, _e11922.x) * _e11694)) + (vec3<f32>(_e11922.y, _e11924.x, _e11924.y) * _e11695)) + (vec3<f32>(_e11926.x, _e11926.y, unpack2x16float(_e11900.y).x) * _e11699)) * _e11886);
                        let _e11989 = min((_e11681 + vec3<i32>(0i, 1i, 0i)), _e11700);
                        let _e11998 = (_e11651 + ((_e11989.x + (_e11677.x * (_e11989.y + (_e11677.y * _e11989.z)))) * 4i));
                        let _e12005 = ((((((vec3<f32>(_e11989) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11640) * _e11614) * 2f) - _e11614) - _e11613);
                        let _e12011 = (dot((_e12005 * inverseSqrt(max(dot(_e12005, _e12005), 0.0000000001f))), _e11655) + 1f);
                        let _e12013 = (_e11713.x * _e11683.y);
                        let _e12019 = (_e11998 + 3i);
                        let _e12023 = global_4.member[_e12019][1u];
                        let _e12028 = (((_e12013 * _e11713.z) * ((0.25f * (_e12011 * _e12011)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12023).y > 0.5f)));
                        let _e12031 = global_4.member[_e11998];
                        let _e12035 = global_4.member[(_e11998 + 1i)];
                        let _e12039 = global_4.member[(_e11998 + 2i)];
                        let _e12042 = global_4.member[_e12019];
                        let _e12044 = unpack2x16float(_e12031.x);
                        let _e12046 = unpack2x16float(_e12031.y);
                        let _e12048 = unpack2x16float(_e12031.z);
                        let _e12050 = unpack2x16float(_e12031.w);
                        let _e12052 = unpack2x16float(_e12035.x);
                        let _e12054 = unpack2x16float(_e12035.y);
                        let _e12056 = unpack2x16float(_e12035.z);
                        let _e12058 = unpack2x16float(_e12035.w);
                        let _e12060 = unpack2x16float(_e12039.x);
                        let _e12062 = unpack2x16float(_e12039.y);
                        let _e12064 = unpack2x16float(_e12039.z);
                        let _e12066 = unpack2x16float(_e12039.w);
                        let _e12068 = unpack2x16float(_e12042.x);
                        let _e12124 = ((((((((((vec3<f32>(_e12044.x, _e12044.y, _e12046.x) * 0.282095f) + (vec3<f32>(_e12046.y, _e12048.x, _e12048.y) * _e11684)) + (vec3<f32>(_e12050.x, _e12050.y, _e12052.x) * _e11685)) + (vec3<f32>(_e12052.y, _e12054.x, _e12054.y) * _e11686)) + (vec3<f32>(_e12056.x, _e12056.y, _e12058.x) * _e11688)) + (vec3<f32>(_e12058.y, _e12060.x, _e12060.y) * _e11690)) + (vec3<f32>(_e12062.x, _e12062.y, _e12064.x) * _e11694)) + (vec3<f32>(_e12064.y, _e12066.x, _e12066.y) * _e11695)) + (vec3<f32>(_e12068.x, _e12068.y, unpack2x16float(_e12042.y).x) * _e11699)) * _e12028);
                        let _e12131 = min((_e11681 + vec3<i32>(1i, 1i, 0i)), _e11700);
                        let _e12140 = (_e11651 + ((_e12131.x + (_e11677.x * (_e12131.y + (_e11677.y * _e12131.z)))) * 4i));
                        let _e12147 = ((((((vec3<f32>(_e12131) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11640) * _e11614) * 2f) - _e11614) - _e11613);
                        let _e12153 = (dot((_e12147 * inverseSqrt(max(dot(_e12147, _e12147), 0.0000000001f))), _e11655) + 1f);
                        let _e12154 = (_e11683.x * _e11683.y);
                        let _e12160 = (_e12140 + 3i);
                        let _e12164 = global_4.member[_e12160][1u];
                        let _e12169 = (((_e12154 * _e11713.z) * ((0.25f * (_e12153 * _e12153)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12164).y > 0.5f)));
                        let _e12172 = global_4.member[_e12140];
                        let _e12176 = global_4.member[(_e12140 + 1i)];
                        let _e12180 = global_4.member[(_e12140 + 2i)];
                        let _e12183 = global_4.member[_e12160];
                        let _e12185 = unpack2x16float(_e12172.x);
                        let _e12187 = unpack2x16float(_e12172.y);
                        let _e12189 = unpack2x16float(_e12172.z);
                        let _e12191 = unpack2x16float(_e12172.w);
                        let _e12193 = unpack2x16float(_e12176.x);
                        let _e12195 = unpack2x16float(_e12176.y);
                        let _e12197 = unpack2x16float(_e12176.z);
                        let _e12199 = unpack2x16float(_e12176.w);
                        let _e12201 = unpack2x16float(_e12180.x);
                        let _e12203 = unpack2x16float(_e12180.y);
                        let _e12205 = unpack2x16float(_e12180.z);
                        let _e12207 = unpack2x16float(_e12180.w);
                        let _e12209 = unpack2x16float(_e12183.x);
                        let _e12265 = ((((((((((vec3<f32>(_e12185.x, _e12185.y, _e12187.x) * 0.282095f) + (vec3<f32>(_e12187.y, _e12189.x, _e12189.y) * _e11684)) + (vec3<f32>(_e12191.x, _e12191.y, _e12193.x) * _e11685)) + (vec3<f32>(_e12193.y, _e12195.x, _e12195.y) * _e11686)) + (vec3<f32>(_e12197.x, _e12197.y, _e12199.x) * _e11688)) + (vec3<f32>(_e12199.y, _e12201.x, _e12201.y) * _e11690)) + (vec3<f32>(_e12203.x, _e12203.y, _e12205.x) * _e11694)) + (vec3<f32>(_e12205.y, _e12207.x, _e12207.y) * _e11695)) + (vec3<f32>(_e12209.x, _e12209.y, unpack2x16float(_e12183.y).x) * _e11699)) * _e12169);
                        let _e12272 = min((_e11681 + vec3<i32>(0i, 0i, 1i)), _e11700);
                        let _e12281 = (_e11651 + ((_e12272.x + (_e11677.x * (_e12272.y + (_e11677.y * _e12272.z)))) * 4i));
                        let _e12288 = ((((((vec3<f32>(_e12272) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11640) * _e11614) * 2f) - _e11614) - _e11613);
                        let _e12294 = (dot((_e12288 * inverseSqrt(max(dot(_e12288, _e12288), 0.0000000001f))), _e11655) + 1f);
                        let _e12301 = (_e12281 + 3i);
                        let _e12305 = global_4.member[_e12301][1u];
                        let _e12310 = (((_e11729 * _e11683.z) * ((0.25f * (_e12294 * _e12294)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12305).y > 0.5f)));
                        let _e12313 = global_4.member[_e12281];
                        let _e12317 = global_4.member[(_e12281 + 1i)];
                        let _e12321 = global_4.member[(_e12281 + 2i)];
                        let _e12324 = global_4.member[_e12301];
                        let _e12326 = unpack2x16float(_e12313.x);
                        let _e12328 = unpack2x16float(_e12313.y);
                        let _e12330 = unpack2x16float(_e12313.z);
                        let _e12332 = unpack2x16float(_e12313.w);
                        let _e12334 = unpack2x16float(_e12317.x);
                        let _e12336 = unpack2x16float(_e12317.y);
                        let _e12338 = unpack2x16float(_e12317.z);
                        let _e12340 = unpack2x16float(_e12317.w);
                        let _e12342 = unpack2x16float(_e12321.x);
                        let _e12344 = unpack2x16float(_e12321.y);
                        let _e12346 = unpack2x16float(_e12321.z);
                        let _e12348 = unpack2x16float(_e12321.w);
                        let _e12350 = unpack2x16float(_e12324.x);
                        let _e12406 = ((((((((((vec3<f32>(_e12326.x, _e12326.y, _e12328.x) * 0.282095f) + (vec3<f32>(_e12328.y, _e12330.x, _e12330.y) * _e11684)) + (vec3<f32>(_e12332.x, _e12332.y, _e12334.x) * _e11685)) + (vec3<f32>(_e12334.y, _e12336.x, _e12336.y) * _e11686)) + (vec3<f32>(_e12338.x, _e12338.y, _e12340.x) * _e11688)) + (vec3<f32>(_e12340.y, _e12342.x, _e12342.y) * _e11690)) + (vec3<f32>(_e12344.x, _e12344.y, _e12346.x) * _e11694)) + (vec3<f32>(_e12346.y, _e12348.x, _e12348.y) * _e11695)) + (vec3<f32>(_e12350.x, _e12350.y, unpack2x16float(_e12324.y).x) * _e11699)) * _e12310);
                        let _e12413 = min((_e11681 + vec3<i32>(1i, 0i, 1i)), _e11700);
                        let _e12422 = (_e11651 + ((_e12413.x + (_e11677.x * (_e12413.y + (_e11677.y * _e12413.z)))) * 4i));
                        let _e12429 = ((((((vec3<f32>(_e12413) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11640) * _e11614) * 2f) - _e11614) - _e11613);
                        let _e12435 = (dot((_e12429 * inverseSqrt(max(dot(_e12429, _e12429), 0.0000000001f))), _e11655) + 1f);
                        let _e12441 = (_e12422 + 3i);
                        let _e12445 = global_4.member[_e12441][1u];
                        let _e12450 = (((_e11871 * _e11683.z) * ((0.25f * (_e12435 * _e12435)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12445).y > 0.5f)));
                        let _e12453 = global_4.member[_e12422];
                        let _e12457 = global_4.member[(_e12422 + 1i)];
                        let _e12461 = global_4.member[(_e12422 + 2i)];
                        let _e12464 = global_4.member[_e12441];
                        let _e12466 = unpack2x16float(_e12453.x);
                        let _e12468 = unpack2x16float(_e12453.y);
                        let _e12470 = unpack2x16float(_e12453.z);
                        let _e12472 = unpack2x16float(_e12453.w);
                        let _e12474 = unpack2x16float(_e12457.x);
                        let _e12476 = unpack2x16float(_e12457.y);
                        let _e12478 = unpack2x16float(_e12457.z);
                        let _e12480 = unpack2x16float(_e12457.w);
                        let _e12482 = unpack2x16float(_e12461.x);
                        let _e12484 = unpack2x16float(_e12461.y);
                        let _e12486 = unpack2x16float(_e12461.z);
                        let _e12488 = unpack2x16float(_e12461.w);
                        let _e12490 = unpack2x16float(_e12464.x);
                        let _e12546 = ((((((((((vec3<f32>(_e12466.x, _e12466.y, _e12468.x) * 0.282095f) + (vec3<f32>(_e12468.y, _e12470.x, _e12470.y) * _e11684)) + (vec3<f32>(_e12472.x, _e12472.y, _e12474.x) * _e11685)) + (vec3<f32>(_e12474.y, _e12476.x, _e12476.y) * _e11686)) + (vec3<f32>(_e12478.x, _e12478.y, _e12480.x) * _e11688)) + (vec3<f32>(_e12480.y, _e12482.x, _e12482.y) * _e11690)) + (vec3<f32>(_e12484.x, _e12484.y, _e12486.x) * _e11694)) + (vec3<f32>(_e12486.y, _e12488.x, _e12488.y) * _e11695)) + (vec3<f32>(_e12490.x, _e12490.y, unpack2x16float(_e12464.y).x) * _e11699)) * _e12450);
                        let _e12553 = min((_e11681 + vec3<i32>(0i, 1i, 1i)), _e11700);
                        let _e12562 = (_e11651 + ((_e12553.x + (_e11677.x * (_e12553.y + (_e11677.y * _e12553.z)))) * 4i));
                        let _e12569 = ((((((vec3<f32>(_e12553) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11640) * _e11614) * 2f) - _e11614) - _e11613);
                        let _e12575 = (dot((_e12569 * inverseSqrt(max(dot(_e12569, _e12569), 0.0000000001f))), _e11655) + 1f);
                        let _e12581 = (_e12562 + 3i);
                        let _e12585 = global_4.member[_e12581][1u];
                        let _e12590 = (((_e12013 * _e11683.z) * ((0.25f * (_e12575 * _e12575)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12585).y > 0.5f)));
                        let _e12593 = global_4.member[_e12562];
                        let _e12597 = global_4.member[(_e12562 + 1i)];
                        let _e12601 = global_4.member[(_e12562 + 2i)];
                        let _e12604 = global_4.member[_e12581];
                        let _e12606 = unpack2x16float(_e12593.x);
                        let _e12608 = unpack2x16float(_e12593.y);
                        let _e12610 = unpack2x16float(_e12593.z);
                        let _e12612 = unpack2x16float(_e12593.w);
                        let _e12614 = unpack2x16float(_e12597.x);
                        let _e12616 = unpack2x16float(_e12597.y);
                        let _e12618 = unpack2x16float(_e12597.z);
                        let _e12620 = unpack2x16float(_e12597.w);
                        let _e12622 = unpack2x16float(_e12601.x);
                        let _e12624 = unpack2x16float(_e12601.y);
                        let _e12626 = unpack2x16float(_e12601.z);
                        let _e12628 = unpack2x16float(_e12601.w);
                        let _e12630 = unpack2x16float(_e12604.x);
                        let _e12686 = ((((((((((vec3<f32>(_e12606.x, _e12606.y, _e12608.x) * 0.282095f) + (vec3<f32>(_e12608.y, _e12610.x, _e12610.y) * _e11684)) + (vec3<f32>(_e12612.x, _e12612.y, _e12614.x) * _e11685)) + (vec3<f32>(_e12614.y, _e12616.x, _e12616.y) * _e11686)) + (vec3<f32>(_e12618.x, _e12618.y, _e12620.x) * _e11688)) + (vec3<f32>(_e12620.y, _e12622.x, _e12622.y) * _e11690)) + (vec3<f32>(_e12624.x, _e12624.y, _e12626.x) * _e11694)) + (vec3<f32>(_e12626.y, _e12628.x, _e12628.y) * _e11695)) + (vec3<f32>(_e12630.x, _e12630.y, unpack2x16float(_e12604.y).x) * _e11699)) * _e12590);
                        let _e12693 = min((_e11681 + vec3<i32>(1i, 1i, 1i)), _e11700);
                        let _e12702 = (_e11651 + ((_e12693.x + (_e11677.x * (_e12693.y + (_e11677.y * _e12693.z)))) * 4i));
                        let _e12709 = ((((((vec3<f32>(_e12693) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11640) * _e11614) * 2f) - _e11614) - _e11613);
                        let _e12715 = (dot((_e12709 * inverseSqrt(max(dot(_e12709, _e12709), 0.0000000001f))), _e11655) + 1f);
                        let _e12721 = (_e12702 + 3i);
                        let _e12725 = global_4.member[_e12721][1u];
                        let _e12730 = (((_e12154 * _e11683.z) * ((0.25f * (_e12715 * _e12715)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12725).y > 0.5f)));
                        let _e12733 = global_4.member[_e12702];
                        let _e12737 = global_4.member[(_e12702 + 1i)];
                        let _e12741 = global_4.member[(_e12702 + 2i)];
                        let _e12744 = global_4.member[_e12721];
                        let _e12746 = unpack2x16float(_e12733.x);
                        let _e12748 = unpack2x16float(_e12733.y);
                        let _e12750 = unpack2x16float(_e12733.z);
                        let _e12752 = unpack2x16float(_e12733.w);
                        let _e12754 = unpack2x16float(_e12737.x);
                        let _e12756 = unpack2x16float(_e12737.y);
                        let _e12758 = unpack2x16float(_e12737.z);
                        let _e12760 = unpack2x16float(_e12737.w);
                        let _e12762 = unpack2x16float(_e12741.x);
                        let _e12764 = unpack2x16float(_e12741.y);
                        let _e12766 = unpack2x16float(_e12741.z);
                        let _e12768 = unpack2x16float(_e12741.w);
                        let _e12770 = unpack2x16float(_e12744.x);
                        let _e12826 = ((((((((((vec3<f32>(_e12746.x, _e12746.y, _e12748.x) * 0.282095f) + (vec3<f32>(_e12748.y, _e12750.x, _e12750.y) * _e11684)) + (vec3<f32>(_e12752.x, _e12752.y, _e12754.x) * _e11685)) + (vec3<f32>(_e12754.y, _e12756.x, _e12756.y) * _e11686)) + (vec3<f32>(_e12758.x, _e12758.y, _e12760.x) * _e11688)) + (vec3<f32>(_e12760.y, _e12762.x, _e12762.y) * _e11690)) + (vec3<f32>(_e12764.x, _e12764.y, _e12766.x) * _e11694)) + (vec3<f32>(_e12766.y, _e12768.x, _e12768.y) * _e11695)) + (vec3<f32>(_e12770.x, _e12770.y, unpack2x16float(_e12744.y).x) * _e11699)) * _e12730);
                        let _e12831 = (((((((vec4<f32>(_e11841.x, _e11841.y, _e11841.z, _e11745) + vec4<f32>(_e11982.x, _e11982.y, _e11982.z, _e11886)) + vec4<f32>(_e12124.x, _e12124.y, _e12124.z, _e12028)) + vec4<f32>(_e12265.x, _e12265.y, _e12265.z, _e12169)) + vec4<f32>(_e12406.x, _e12406.y, _e12406.z, _e12310)) + vec4<f32>(_e12546.x, _e12546.y, _e12546.z, _e12450)) + vec4<f32>(_e12686.x, _e12686.y, _e12686.z, _e12590)) + vec4<f32>(_e12826.x, _e12826.y, _e12826.z, _e12730));
                        phi_42878_ = _e11576;
                        if (_e12831.w > 0.00001f) {
                            phi_42878_ = mix(_e11576, ((max(_e12831.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e12831.w)) * _e11645.z), vec3(_e11633));
                        }
                        let _e12843 = phi_42878_;
                        phi_42877_ = _e12843;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e12845 = phi_42877_;
                        phi_40793_ = _e12845;
                        phi_40792_ = (_e11578 + 1i);
                    }
                }
                let _e15276 = local_160;
                phi_40886_ = _e15276;
            }
            let _e12848 = phi_40886_;
            let _e12851 = global.member_34[0u];
            phi_40907_ = _e11563;
            if (_e12851 > 0.5f) {
                phi_40864_ = vec3<f32>(0f, 0f, 0f);
                phi_40798_ = 0f;
                phi_40797_ = 0i;
                loop {
                    let _e12855 = phi_40864_;
                    let _e12857 = phi_40798_;
                    let _e12859 = phi_40797_;
                    local_129 = _e12857;
                    local_130 = _e12855;
                    if (_e12859 < i32(_e12851)) {
                        if (_e12857 > 0.999f) {
                            break;
                        }
                        let _e12862 = (_e12859 * 8i);
                        let _e12865 = global_4.member[_e12862];
                        let _e12866 = bitcast<vec4<f32>>(_e12865);
                        let _e12870 = global_4.member[(_e12862 + 1i)];
                        let _e12871 = bitcast<vec4<f32>>(_e12870);
                        let _e12875 = global_4.member[(_e12862 + 2i)];
                        let _e12876 = bitcast<vec4<f32>>(_e12875);
                        let _e12877 = _e12866.xyz;
                        let _e12881 = _e12871.xyz;
                        let _e12885 = _e12876.xyz;
                        let _e12889 = vec3<f32>((dot(_e12877, _e1421) + _e12866.w), (dot(_e12881, _e1421) + _e12871.w), (dot(_e12885, _e1421) + _e12876.w));
                        let _e12893 = global_4.member[(_e12862 + 3i)];
                        let _e12894 = bitcast<vec4<f32>>(_e12893);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e12899 = (_e12894.xyz - abs(_e12889));
                                let _e12904 = min(_e12899.x, min(_e12899.y, _e12899.z));
                                if (_e12904 <= 0f) {
                                    phi_40799_ = 0f;
                                    break;
                                }
                                if (_e12894.w <= 0f) {
                                    phi_40799_ = 1f;
                                    break;
                                }
                                let _e12908 = min((_e12904 / _e12894.w), 1f);
                                phi_40799_ = ((_e12908 * _e12908) * (3f - (2f * _e12908)));
                                break;
                            }
                        }
                        let _e12914 = phi_40799_;
                        if (_e12914 <= 0f) {
                            phi_42883_ = _e12855;
                            phi_42882_ = _e12857;
                            continue;
                        }
                        let _e12919 = global_4.member[(_e12862 + 4i)];
                        let _e12920 = bitcast<vec4<f32>>(_e12919);
                        let _e12924 = global_4.member[(_e12862 + 5i)];
                        let _e12925 = bitcast<vec4<f32>>(_e12924);
                        let _e12929 = vec3<f32>(dot(_e12877, _e11349), dot(_e12881, _e11349), dot(_e12885, _e11349));
                        if (_e12920.w > 0.5f) {
                            let _e12932 = _e12920.xyz;
                            let _e12934 = -(_e12932);
                            let _e12935 = clamp(_e12889, _e12934, _e12932);
                            let _e12939 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e12929));
                            let _e12943 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e12934, _e12932, step(vec3<f32>(0f, 0f, 0f), _e12929)) - _e12935) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e12929, _e12939)), _e12939);
                            let _e12952 = ((_e12935 + (_e12929 * max(min(_e12943.x, min(_e12943.y, _e12943.z)), 0f))) - _e12925.xyz);
                            if (dot(_e12952, _e12952) > 0.000000000001f) {
                                phi_40800_ = normalize(_e12952);
                            } else {
                                phi_40800_ = _e12929;
                            }
                            let _e12957 = phi_40800_;
                            phi_40801_ = _e12957;
                        } else {
                            phi_40801_ = _e12929;
                        }
                        let _e12959 = phi_40801_;
                        let _e12964 = global_4.member[(_e12862 + 6i)][0u];
                        let _e12965 = bitcast<i32>(_e12964);
                        let _e12976 = vec2<f32>(((atan2(_e12959.x, -(_e12959.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e12959.y, -1f, 1f)) * 0.31830987f));
                        let _e12977 = (_e11347 * 5f);
                        let _e12979 = min(i32(_e12977), 4i);
                        local_6 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e12981 = local_6[_e12979];
                        let _e12983 = (_e12965 + _e12981.x);
                        let _e12987 = ((_e12976 * vec2<f32>(_e12981.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e12988 = floor(_e12987);
                        let _e12989 = (_e12987 - _e12988);
                        let _e12991 = i32(_e12988.x);
                        let _e12993 = i32(_e12988.y);
                        phi_40802_ = _e12991;
                        if (_e12991 < 0i) {
                            phi_40802_ = (_e12991 + _e12981.y);
                        }
                        let _e12998 = phi_40802_;
                        phi_40803_ = _e12998;
                        if (_e12998 >= _e12981.y) {
                            phi_40803_ = (_e12998 - _e12981.y);
                        }
                        let _e13003 = phi_40803_;
                        let _e13004 = (_e13003 + 1i);
                        let _e13006 = select(_e13004, 0i, (_e13004 == _e12981.y));
                        let _e13013 = (_e12983 + (max(_e12993, 0i) * _e12981.y));
                        let _e13014 = (_e13013 + _e13003);
                        let _e13019 = global_4.member[(_e13014 >> bitcast<u32>(1i))];
                        if ((_e13014 & 1i) == 0i) {
                            phi_40809_ = _e13019.xy;
                        } else {
                            phi_40809_ = _e13019.zw;
                        }
                        let _e13025 = phi_40809_;
                        let _e13027 = unpack2x16float(_e13025.x);
                        let _e13034 = (_e13013 + _e13006);
                        let _e13039 = global_4.member[(_e13034 >> bitcast<u32>(1i))];
                        if ((_e13034 & 1i) == 0i) {
                            phi_40811_ = _e13039.xy;
                        } else {
                            phi_40811_ = _e13039.zw;
                        }
                        let _e13045 = phi_40811_;
                        let _e13047 = unpack2x16float(_e13045.x);
                        let _e13055 = (_e12983 + (min((_e12993 + 1i), (_e12981.z - 1i)) * _e12981.y));
                        let _e13056 = (_e13055 + _e13003);
                        let _e13061 = global_4.member[(_e13056 >> bitcast<u32>(1i))];
                        if ((_e13056 & 1i) == 0i) {
                            phi_40814_ = _e13061.xy;
                        } else {
                            phi_40814_ = _e13061.zw;
                        }
                        let _e13067 = phi_40814_;
                        let _e13069 = unpack2x16float(_e13067.x);
                        let _e13076 = (_e13055 + _e13006);
                        let _e13081 = global_4.member[(_e13076 >> bitcast<u32>(1i))];
                        if ((_e13076 & 1i) == 0i) {
                            phi_40815_ = _e13081.xy;
                        } else {
                            phi_40815_ = _e13081.zw;
                        }
                        let _e13087 = phi_40815_;
                        let _e13089 = unpack2x16float(_e13087.x);
                        let _e13097 = vec3(_e12989.x);
                        local_5 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e13105 = local_5[(_e12979 + 1i)];
                        let _e13107 = (_e12965 + _e13105.x);
                        let _e13111 = ((_e12976 * vec2<f32>(_e13105.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e13112 = floor(_e13111);
                        let _e13113 = (_e13111 - _e13112);
                        let _e13115 = i32(_e13112.x);
                        let _e13117 = i32(_e13112.y);
                        phi_40816_ = _e13115;
                        if (_e13115 < 0i) {
                            phi_40816_ = (_e13115 + _e13105.y);
                        }
                        let _e13122 = phi_40816_;
                        phi_40817_ = _e13122;
                        if (_e13122 >= _e13105.y) {
                            phi_40817_ = (_e13122 - _e13105.y);
                        }
                        let _e13127 = phi_40817_;
                        let _e13128 = (_e13127 + 1i);
                        let _e13130 = select(_e13128, 0i, (_e13128 == _e13105.y));
                        let _e13137 = (_e13107 + (max(_e13117, 0i) * _e13105.y));
                        let _e13138 = (_e13137 + _e13127);
                        let _e13143 = global_4.member[(_e13138 >> bitcast<u32>(1i))];
                        if ((_e13138 & 1i) == 0i) {
                            phi_40823_ = _e13143.xy;
                        } else {
                            phi_40823_ = _e13143.zw;
                        }
                        let _e13149 = phi_40823_;
                        let _e13151 = unpack2x16float(_e13149.x);
                        let _e13158 = (_e13137 + _e13130);
                        let _e13163 = global_4.member[(_e13158 >> bitcast<u32>(1i))];
                        if ((_e13158 & 1i) == 0i) {
                            phi_40825_ = _e13163.xy;
                        } else {
                            phi_40825_ = _e13163.zw;
                        }
                        let _e13169 = phi_40825_;
                        let _e13171 = unpack2x16float(_e13169.x);
                        let _e13179 = (_e13107 + (min((_e13117 + 1i), (_e13105.z - 1i)) * _e13105.y));
                        let _e13180 = (_e13179 + _e13127);
                        let _e13185 = global_4.member[(_e13180 >> bitcast<u32>(1i))];
                        if ((_e13180 & 1i) == 0i) {
                            phi_40828_ = _e13185.xy;
                        } else {
                            phi_40828_ = _e13185.zw;
                        }
                        let _e13191 = phi_40828_;
                        let _e13193 = unpack2x16float(_e13191.x);
                        let _e13200 = (_e13179 + _e13130);
                        let _e13205 = global_4.member[(_e13200 >> bitcast<u32>(1i))];
                        if ((_e13200 & 1i) == 0i) {
                            phi_40829_ = _e13205.xy;
                        } else {
                            phi_40829_ = _e13205.zw;
                        }
                        let _e13211 = phi_40829_;
                        let _e13213 = unpack2x16float(_e13211.x);
                        let _e13221 = vec3(_e13113.x);
                        let _e13234 = (_e12914 * (1f - _e12857));
                        phi_42883_ = (_e12855 + ((mix(mix(mix(vec3<f32>(_e13027.x, _e13027.y, unpack2x16float(_e13025.y).x), vec3<f32>(_e13047.x, _e13047.y, unpack2x16float(_e13045.y).x), _e13097), mix(vec3<f32>(_e13069.x, _e13069.y, unpack2x16float(_e13067.y).x), vec3<f32>(_e13089.x, _e13089.y, unpack2x16float(_e13087.y).x), _e13097), vec3(_e12989.y)), mix(mix(vec3<f32>(_e13151.x, _e13151.y, unpack2x16float(_e13149.y).x), vec3<f32>(_e13171.x, _e13171.y, unpack2x16float(_e13169.y).x), _e13221), mix(vec3<f32>(_e13193.x, _e13193.y, unpack2x16float(_e13191.y).x), vec3<f32>(_e13213.x, _e13213.y, unpack2x16float(_e13211.y).x), _e13221), vec3(_e13113.y)), vec3((_e12977 - f32(_e12979)))) * _e12925.w) * _e13234));
                        phi_42882_ = (_e12857 + _e13234);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e13239 = phi_42883_;
                        let _e13241 = phi_42882_;
                        phi_40864_ = _e13239;
                        phi_40798_ = _e13241;
                        phi_40797_ = (_e12859 + 1i);
                    }
                }
                let _e13244 = local_129;
                let _e13248 = local_130;
                phi_40907_ = (_e13248 + (_e11563 * (1f - _e13244)));
            }
            let _e13251 = phi_40907_;
            if _e11353 {
                let _e13256 = textureSample(global_7, global_8, (((vec2<f32>(_e8360, _e11347) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_40908_ = _e13256.xy;
            } else {
                let _e13259 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e11347) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_40908_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e13259.x * _e13259.x), exp2((-9.28f * _e8360))) * _e13259.x) + _e13259.y)) + _e13259.zw);
            }
            let _e13272 = phi_40908_;
            let _e13277 = ((_e8364 * _e13272.x) + vec3(_e13272.y));
            let _e13286 = (_e11333 + ((_e13277 * _e13251) * _e2157));
            phi_42363_ = _e13286;
            phi_41726_ = (((_e2063 * (1f - _e4327)) * ((_e11335 * (vec3<f32>(1f, 1f, 1f) - _e8364)) + (((vec3<f32>(1f, 1f, 1f) - _e13277) * _e12848) * _e2157))) + _e13286);
        }
        let _e13290 = phi_42363_;
        let _e13292 = phi_41726_;
        phi_42354_ = _e13290;
        phi_41722_ = _e13292;
    }
    let _e13294 = phi_42354_;
    let _e13296 = phi_41722_;
    let _e13299 = global_9.member_1[1u];
    let _e13303 = global_9.member_5;
    let _e13305 = textureSample(global_31, global_6, _e444);
    let _e13308 = global_29;
    let _e13314 = -(length(_e1422));
    let _e13317 = global.member_7[3u];
    let _e13323 = global.member_9[3u];
    phi_41931_ = (1f - exp((_e13314 * _e13317)));
    if (_e13323 != 0f) {
        let _e13327 = (_e13323 * (_e1421 - _e1420).y);
        if (abs(_e13327) < 0.0001f) {
            phi_41928_ = (1f - (0.5f * _e13327));
        } else {
            phi_41928_ = ((1f - exp(min(-(_e13327), 60f))) / _e13327);
        }
        let _e13338 = phi_41928_;
        let _e13342 = global.member_6[1u];
        let _e13345 = global.member_6[3u];
        phi_41931_ = (1f - exp(((_e13314 * (_e13317 * exp(min((-(_e13323) * (_e13342 - _e13345)), 30f)))) * _e13338)));
    }
    let _e13356 = phi_41931_;
    let _e13358 = global.member_7;
    let _e13364 = global.member_34[2u];
    phi_42349_ = mix((mix(_e13296, _e2063, vec3(_e13299)) + ((_e13303.xyz * _e13305.xyz) * (vec3<f32>(1f, 1f, 1f) + _e13308.yzw))), _e13358.xyz, vec3(_e13356));
    if (_e13364 > 0.5f) {
        let _e13368 = global.member_29[0u];
        if (_e13368 > 0.5f) {
            let _e13371 = global.member_29;
            let _e13378 = ((_e13371.z * _e1413.x) - (_e13371.w * _e1413.z));
            let _e13382 = ((_e13371.w * _e1413.x) + (_e13371.z * _e1413.z));
            let _e13386 = (1.092548f * _e13378);
            local_4 = array<f32, 9>(0.282095f, (0.488603f * _e1413.y), (0.488603f * _e13382), (0.488603f * _e13378), (_e13386 * _e1413.y), ((1.092548f * _e1413.y) * _e13382), (0.315392f * (((3f * _e13382) * _e13382) - 1f)), (_e13386 * _e13382), (0.546274f * ((_e13378 * _e13378) - (_e1413.y * _e1413.y))));
            phi_42136_ = vec3<f32>(0f, 0f, 0f);
            phi_42135_ = 0i;
            loop {
                let _e13401 = phi_42136_;
                let _e13403 = phi_42135_;
                local_131 = _e13401;
                if (_e13403 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e13407 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e13403, 0i)), 0i);
                    let _e13410 = local_4[_e13403];
                    phi_42136_ = (_e13401 + (_e13407.xyz * _e13410));
                    phi_42135_ = (_e13403 + 1i);
                }
            }
            let _e13415 = local_131;
            let _e13419 = global.member_29[1u];
            phi_42137_ = (max(_e13415, vec3<f32>(0f, 0f, 0f)) * _e13419);
        } else {
            let _e13422 = global.member_9;
            let _e13425 = global.member_8;
            let _e13434 = global.member_8[3u];
            phi_42137_ = (mix(_e13422.xyz, _e13425.xyz, vec3(((_e1413.y * 0.5f) + 0.5f))) * _e13434);
        }
        let _e13437 = phi_42137_;
        let _e13440 = global.member_34[1u];
        phi_42142_ = _e13437;
        if (_e13440 > 0.5f) {
            let _e13445 = global.member_34[0u];
            phi_42141_ = _e13437;
            phi_42140_ = 0i;
            loop {
                let _e13448 = phi_42141_;
                let _e13450 = phi_42140_;
                local_161 = _e13448;
                if (_e13450 < i32(_e13440)) {
                    let _e13453 = (8i * (i32(_e13445) + _e13450));
                    let _e13457 = global_4.member[(_e13453 + 3i)];
                    let _e13458 = bitcast<vec4<f32>>(_e13457);
                    let _e13461 = global_4.member[_e13453];
                    let _e13462 = bitcast<vec4<f32>>(_e13461);
                    let _e13466 = global_4.member[(_e13453 + 1i)];
                    let _e13467 = bitcast<vec4<f32>>(_e13466);
                    let _e13471 = global_4.member[(_e13453 + 2i)];
                    let _e13472 = bitcast<vec4<f32>>(_e13471);
                    let _e13473 = _e13462.xyz;
                    let _e13477 = _e13467.xyz;
                    let _e13481 = _e13472.xyz;
                    let _e13485 = vec3<f32>((dot(_e13473, _e1421) + _e13462.w), (dot(_e13477, _e1421) + _e13467.w), (dot(_e13481, _e1421) + _e13472.w));
                    let _e13486 = _e13458.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e13490 = (_e13486 - abs(_e13485));
                            let _e13495 = min(_e13490.x, min(_e13490.y, _e13490.z));
                            if (_e13495 <= 0f) {
                                phi_42663_ = 0f;
                                break;
                            }
                            if (_e13458.w <= 0f) {
                                phi_42663_ = 1f;
                                break;
                            }
                            let _e13499 = min((_e13495 / _e13458.w), 1f);
                            phi_42663_ = ((_e13499 * _e13499) * (3f - (2f * _e13499)));
                            break;
                        }
                    }
                    let _e13505 = phi_42663_;
                    if (_e13505 <= 0f) {
                        phi_42978_ = _e13448;
                        continue;
                    }
                    let _e13510 = global_4.member[(_e13453 + 4i)];
                    let _e13512 = bitcast<vec4<f32>>(_e13510).xyz;
                    let _e13516 = global_4.member[(_e13453 + 5i)];
                    let _e13517 = bitcast<vec4<f32>>(_e13516);
                    let _e13522 = global_4.member[(_e13453 + 6i)][0u];
                    let _e13523 = bitcast<i32>(_e13522);
                    let _e13524 = dot(_e13473, _e1413);
                    let _e13525 = dot(_e13477, _e1413);
                    let _e13526 = dot(_e13481, _e1413);
                    let _e13527 = vec3<f32>(_e13524, _e13525, _e13526);
                    let _e13533 = ((_e1421 + (_e1413 * _e13517.x)) + (_e1423 * _e13517.y));
                    let _e13548 = clamp(((((vec3<f32>((dot(_e13473, _e13533) + _e13462.w), (dot(_e13477, _e13533) + _e13467.w), (dot(_e13481, _e13533) + _e13472.w)) + _e13486) / max((_e13486 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e13512) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e13512 - vec3<f32>(1f, 1f, 1f)));
                    let _e13549 = vec3<i32>(_e13512);
                    let _e13553 = min(vec3<i32>(_e13548), max((_e13549 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e13555 = (_e13548 - vec3<f32>(_e13553));
                    let _e13556 = (0.488603f * _e13525);
                    let _e13557 = (0.488603f * _e13526);
                    let _e13558 = (0.488603f * _e13524);
                    let _e13559 = (1.092548f * _e13524);
                    let _e13560 = (_e13559 * _e13525);
                    let _e13562 = ((1.092548f * _e13525) * _e13526);
                    let _e13566 = (0.315392f * (((3f * _e13526) * _e13526) - 1f));
                    let _e13567 = (_e13559 * _e13526);
                    let _e13571 = (0.546274f * ((_e13524 * _e13524) - (_e13525 * _e13525)));
                    let _e13572 = (_e13549 - vec3<i32>(1i, 1i, 1i));
                    let _e13573 = min(_e13553, _e13572);
                    let _e13584 = (_e13523 + ((_e13573.x + (_e13549.x * (_e13573.y + (_e13549.y * _e13573.z)))) * 4i));
                    let _e13585 = (vec3<f32>(1f, 1f, 1f) - _e13555);
                    let _e13592 = ((((((vec3<f32>(_e13573) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13512) * _e13486) * 2f) - _e13486) - _e13485);
                    let _e13598 = (dot((_e13592 * inverseSqrt(max(dot(_e13592, _e13592), 0.0000000001f))), _e13527) + 1f);
                    let _e13601 = (_e13585.x * _e13585.y);
                    let _e13608 = (_e13584 + 3i);
                    let _e13612 = global_4.member[_e13608][1u];
                    let _e13617 = (((_e13601 * _e13585.z) * ((0.25f * (_e13598 * _e13598)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13612).y > 0.5f)));
                    let _e13620 = global_4.member[_e13584];
                    let _e13624 = global_4.member[(_e13584 + 1i)];
                    let _e13628 = global_4.member[(_e13584 + 2i)];
                    let _e13631 = global_4.member[_e13608];
                    let _e13633 = unpack2x16float(_e13620.x);
                    let _e13635 = unpack2x16float(_e13620.y);
                    let _e13637 = unpack2x16float(_e13620.z);
                    let _e13639 = unpack2x16float(_e13620.w);
                    let _e13641 = unpack2x16float(_e13624.x);
                    let _e13643 = unpack2x16float(_e13624.y);
                    let _e13645 = unpack2x16float(_e13624.z);
                    let _e13647 = unpack2x16float(_e13624.w);
                    let _e13649 = unpack2x16float(_e13628.x);
                    let _e13651 = unpack2x16float(_e13628.y);
                    let _e13653 = unpack2x16float(_e13628.z);
                    let _e13655 = unpack2x16float(_e13628.w);
                    let _e13657 = unpack2x16float(_e13631.x);
                    let _e13713 = ((((((((((vec3<f32>(_e13633.x, _e13633.y, _e13635.x) * 0.282095f) + (vec3<f32>(_e13635.y, _e13637.x, _e13637.y) * _e13556)) + (vec3<f32>(_e13639.x, _e13639.y, _e13641.x) * _e13557)) + (vec3<f32>(_e13641.y, _e13643.x, _e13643.y) * _e13558)) + (vec3<f32>(_e13645.x, _e13645.y, _e13647.x) * _e13560)) + (vec3<f32>(_e13647.y, _e13649.x, _e13649.y) * _e13562)) + (vec3<f32>(_e13651.x, _e13651.y, _e13653.x) * _e13566)) + (vec3<f32>(_e13653.y, _e13655.x, _e13655.y) * _e13567)) + (vec3<f32>(_e13657.x, _e13657.y, unpack2x16float(_e13631.y).x) * _e13571)) * _e13617);
                    let _e13719 = min((_e13553 + vec3<i32>(1i, 0i, 0i)), _e13572);
                    let _e13728 = (_e13523 + ((_e13719.x + (_e13549.x * (_e13719.y + (_e13549.y * _e13719.z)))) * 4i));
                    let _e13735 = ((((((vec3<f32>(_e13719) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13512) * _e13486) * 2f) - _e13486) - _e13485);
                    let _e13741 = (dot((_e13735 * inverseSqrt(max(dot(_e13735, _e13735), 0.0000000001f))), _e13527) + 1f);
                    let _e13743 = (_e13555.x * _e13585.y);
                    let _e13749 = (_e13728 + 3i);
                    let _e13753 = global_4.member[_e13749][1u];
                    let _e13758 = (((_e13743 * _e13585.z) * ((0.25f * (_e13741 * _e13741)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13753).y > 0.5f)));
                    let _e13761 = global_4.member[_e13728];
                    let _e13765 = global_4.member[(_e13728 + 1i)];
                    let _e13769 = global_4.member[(_e13728 + 2i)];
                    let _e13772 = global_4.member[_e13749];
                    let _e13774 = unpack2x16float(_e13761.x);
                    let _e13776 = unpack2x16float(_e13761.y);
                    let _e13778 = unpack2x16float(_e13761.z);
                    let _e13780 = unpack2x16float(_e13761.w);
                    let _e13782 = unpack2x16float(_e13765.x);
                    let _e13784 = unpack2x16float(_e13765.y);
                    let _e13786 = unpack2x16float(_e13765.z);
                    let _e13788 = unpack2x16float(_e13765.w);
                    let _e13790 = unpack2x16float(_e13769.x);
                    let _e13792 = unpack2x16float(_e13769.y);
                    let _e13794 = unpack2x16float(_e13769.z);
                    let _e13796 = unpack2x16float(_e13769.w);
                    let _e13798 = unpack2x16float(_e13772.x);
                    let _e13854 = ((((((((((vec3<f32>(_e13774.x, _e13774.y, _e13776.x) * 0.282095f) + (vec3<f32>(_e13776.y, _e13778.x, _e13778.y) * _e13556)) + (vec3<f32>(_e13780.x, _e13780.y, _e13782.x) * _e13557)) + (vec3<f32>(_e13782.y, _e13784.x, _e13784.y) * _e13558)) + (vec3<f32>(_e13786.x, _e13786.y, _e13788.x) * _e13560)) + (vec3<f32>(_e13788.y, _e13790.x, _e13790.y) * _e13562)) + (vec3<f32>(_e13792.x, _e13792.y, _e13794.x) * _e13566)) + (vec3<f32>(_e13794.y, _e13796.x, _e13796.y) * _e13567)) + (vec3<f32>(_e13798.x, _e13798.y, unpack2x16float(_e13772.y).x) * _e13571)) * _e13758);
                    let _e13861 = min((_e13553 + vec3<i32>(0i, 1i, 0i)), _e13572);
                    let _e13870 = (_e13523 + ((_e13861.x + (_e13549.x * (_e13861.y + (_e13549.y * _e13861.z)))) * 4i));
                    let _e13877 = ((((((vec3<f32>(_e13861) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13512) * _e13486) * 2f) - _e13486) - _e13485);
                    let _e13883 = (dot((_e13877 * inverseSqrt(max(dot(_e13877, _e13877), 0.0000000001f))), _e13527) + 1f);
                    let _e13885 = (_e13585.x * _e13555.y);
                    let _e13891 = (_e13870 + 3i);
                    let _e13895 = global_4.member[_e13891][1u];
                    let _e13900 = (((_e13885 * _e13585.z) * ((0.25f * (_e13883 * _e13883)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13895).y > 0.5f)));
                    let _e13903 = global_4.member[_e13870];
                    let _e13907 = global_4.member[(_e13870 + 1i)];
                    let _e13911 = global_4.member[(_e13870 + 2i)];
                    let _e13914 = global_4.member[_e13891];
                    let _e13916 = unpack2x16float(_e13903.x);
                    let _e13918 = unpack2x16float(_e13903.y);
                    let _e13920 = unpack2x16float(_e13903.z);
                    let _e13922 = unpack2x16float(_e13903.w);
                    let _e13924 = unpack2x16float(_e13907.x);
                    let _e13926 = unpack2x16float(_e13907.y);
                    let _e13928 = unpack2x16float(_e13907.z);
                    let _e13930 = unpack2x16float(_e13907.w);
                    let _e13932 = unpack2x16float(_e13911.x);
                    let _e13934 = unpack2x16float(_e13911.y);
                    let _e13936 = unpack2x16float(_e13911.z);
                    let _e13938 = unpack2x16float(_e13911.w);
                    let _e13940 = unpack2x16float(_e13914.x);
                    let _e13996 = ((((((((((vec3<f32>(_e13916.x, _e13916.y, _e13918.x) * 0.282095f) + (vec3<f32>(_e13918.y, _e13920.x, _e13920.y) * _e13556)) + (vec3<f32>(_e13922.x, _e13922.y, _e13924.x) * _e13557)) + (vec3<f32>(_e13924.y, _e13926.x, _e13926.y) * _e13558)) + (vec3<f32>(_e13928.x, _e13928.y, _e13930.x) * _e13560)) + (vec3<f32>(_e13930.y, _e13932.x, _e13932.y) * _e13562)) + (vec3<f32>(_e13934.x, _e13934.y, _e13936.x) * _e13566)) + (vec3<f32>(_e13936.y, _e13938.x, _e13938.y) * _e13567)) + (vec3<f32>(_e13940.x, _e13940.y, unpack2x16float(_e13914.y).x) * _e13571)) * _e13900);
                    let _e14003 = min((_e13553 + vec3<i32>(1i, 1i, 0i)), _e13572);
                    let _e14012 = (_e13523 + ((_e14003.x + (_e13549.x * (_e14003.y + (_e13549.y * _e14003.z)))) * 4i));
                    let _e14019 = ((((((vec3<f32>(_e14003) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13512) * _e13486) * 2f) - _e13486) - _e13485);
                    let _e14025 = (dot((_e14019 * inverseSqrt(max(dot(_e14019, _e14019), 0.0000000001f))), _e13527) + 1f);
                    let _e14026 = (_e13555.x * _e13555.y);
                    let _e14032 = (_e14012 + 3i);
                    let _e14036 = global_4.member[_e14032][1u];
                    let _e14041 = (((_e14026 * _e13585.z) * ((0.25f * (_e14025 * _e14025)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14036).y > 0.5f)));
                    let _e14044 = global_4.member[_e14012];
                    let _e14048 = global_4.member[(_e14012 + 1i)];
                    let _e14052 = global_4.member[(_e14012 + 2i)];
                    let _e14055 = global_4.member[_e14032];
                    let _e14057 = unpack2x16float(_e14044.x);
                    let _e14059 = unpack2x16float(_e14044.y);
                    let _e14061 = unpack2x16float(_e14044.z);
                    let _e14063 = unpack2x16float(_e14044.w);
                    let _e14065 = unpack2x16float(_e14048.x);
                    let _e14067 = unpack2x16float(_e14048.y);
                    let _e14069 = unpack2x16float(_e14048.z);
                    let _e14071 = unpack2x16float(_e14048.w);
                    let _e14073 = unpack2x16float(_e14052.x);
                    let _e14075 = unpack2x16float(_e14052.y);
                    let _e14077 = unpack2x16float(_e14052.z);
                    let _e14079 = unpack2x16float(_e14052.w);
                    let _e14081 = unpack2x16float(_e14055.x);
                    let _e14137 = ((((((((((vec3<f32>(_e14057.x, _e14057.y, _e14059.x) * 0.282095f) + (vec3<f32>(_e14059.y, _e14061.x, _e14061.y) * _e13556)) + (vec3<f32>(_e14063.x, _e14063.y, _e14065.x) * _e13557)) + (vec3<f32>(_e14065.y, _e14067.x, _e14067.y) * _e13558)) + (vec3<f32>(_e14069.x, _e14069.y, _e14071.x) * _e13560)) + (vec3<f32>(_e14071.y, _e14073.x, _e14073.y) * _e13562)) + (vec3<f32>(_e14075.x, _e14075.y, _e14077.x) * _e13566)) + (vec3<f32>(_e14077.y, _e14079.x, _e14079.y) * _e13567)) + (vec3<f32>(_e14081.x, _e14081.y, unpack2x16float(_e14055.y).x) * _e13571)) * _e14041);
                    let _e14144 = min((_e13553 + vec3<i32>(0i, 0i, 1i)), _e13572);
                    let _e14153 = (_e13523 + ((_e14144.x + (_e13549.x * (_e14144.y + (_e13549.y * _e14144.z)))) * 4i));
                    let _e14160 = ((((((vec3<f32>(_e14144) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13512) * _e13486) * 2f) - _e13486) - _e13485);
                    let _e14166 = (dot((_e14160 * inverseSqrt(max(dot(_e14160, _e14160), 0.0000000001f))), _e13527) + 1f);
                    let _e14173 = (_e14153 + 3i);
                    let _e14177 = global_4.member[_e14173][1u];
                    let _e14182 = (((_e13601 * _e13555.z) * ((0.25f * (_e14166 * _e14166)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14177).y > 0.5f)));
                    let _e14185 = global_4.member[_e14153];
                    let _e14189 = global_4.member[(_e14153 + 1i)];
                    let _e14193 = global_4.member[(_e14153 + 2i)];
                    let _e14196 = global_4.member[_e14173];
                    let _e14198 = unpack2x16float(_e14185.x);
                    let _e14200 = unpack2x16float(_e14185.y);
                    let _e14202 = unpack2x16float(_e14185.z);
                    let _e14204 = unpack2x16float(_e14185.w);
                    let _e14206 = unpack2x16float(_e14189.x);
                    let _e14208 = unpack2x16float(_e14189.y);
                    let _e14210 = unpack2x16float(_e14189.z);
                    let _e14212 = unpack2x16float(_e14189.w);
                    let _e14214 = unpack2x16float(_e14193.x);
                    let _e14216 = unpack2x16float(_e14193.y);
                    let _e14218 = unpack2x16float(_e14193.z);
                    let _e14220 = unpack2x16float(_e14193.w);
                    let _e14222 = unpack2x16float(_e14196.x);
                    let _e14278 = ((((((((((vec3<f32>(_e14198.x, _e14198.y, _e14200.x) * 0.282095f) + (vec3<f32>(_e14200.y, _e14202.x, _e14202.y) * _e13556)) + (vec3<f32>(_e14204.x, _e14204.y, _e14206.x) * _e13557)) + (vec3<f32>(_e14206.y, _e14208.x, _e14208.y) * _e13558)) + (vec3<f32>(_e14210.x, _e14210.y, _e14212.x) * _e13560)) + (vec3<f32>(_e14212.y, _e14214.x, _e14214.y) * _e13562)) + (vec3<f32>(_e14216.x, _e14216.y, _e14218.x) * _e13566)) + (vec3<f32>(_e14218.y, _e14220.x, _e14220.y) * _e13567)) + (vec3<f32>(_e14222.x, _e14222.y, unpack2x16float(_e14196.y).x) * _e13571)) * _e14182);
                    let _e14285 = min((_e13553 + vec3<i32>(1i, 0i, 1i)), _e13572);
                    let _e14294 = (_e13523 + ((_e14285.x + (_e13549.x * (_e14285.y + (_e13549.y * _e14285.z)))) * 4i));
                    let _e14301 = ((((((vec3<f32>(_e14285) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13512) * _e13486) * 2f) - _e13486) - _e13485);
                    let _e14307 = (dot((_e14301 * inverseSqrt(max(dot(_e14301, _e14301), 0.0000000001f))), _e13527) + 1f);
                    let _e14313 = (_e14294 + 3i);
                    let _e14317 = global_4.member[_e14313][1u];
                    let _e14322 = (((_e13743 * _e13555.z) * ((0.25f * (_e14307 * _e14307)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14317).y > 0.5f)));
                    let _e14325 = global_4.member[_e14294];
                    let _e14329 = global_4.member[(_e14294 + 1i)];
                    let _e14333 = global_4.member[(_e14294 + 2i)];
                    let _e14336 = global_4.member[_e14313];
                    let _e14338 = unpack2x16float(_e14325.x);
                    let _e14340 = unpack2x16float(_e14325.y);
                    let _e14342 = unpack2x16float(_e14325.z);
                    let _e14344 = unpack2x16float(_e14325.w);
                    let _e14346 = unpack2x16float(_e14329.x);
                    let _e14348 = unpack2x16float(_e14329.y);
                    let _e14350 = unpack2x16float(_e14329.z);
                    let _e14352 = unpack2x16float(_e14329.w);
                    let _e14354 = unpack2x16float(_e14333.x);
                    let _e14356 = unpack2x16float(_e14333.y);
                    let _e14358 = unpack2x16float(_e14333.z);
                    let _e14360 = unpack2x16float(_e14333.w);
                    let _e14362 = unpack2x16float(_e14336.x);
                    let _e14418 = ((((((((((vec3<f32>(_e14338.x, _e14338.y, _e14340.x) * 0.282095f) + (vec3<f32>(_e14340.y, _e14342.x, _e14342.y) * _e13556)) + (vec3<f32>(_e14344.x, _e14344.y, _e14346.x) * _e13557)) + (vec3<f32>(_e14346.y, _e14348.x, _e14348.y) * _e13558)) + (vec3<f32>(_e14350.x, _e14350.y, _e14352.x) * _e13560)) + (vec3<f32>(_e14352.y, _e14354.x, _e14354.y) * _e13562)) + (vec3<f32>(_e14356.x, _e14356.y, _e14358.x) * _e13566)) + (vec3<f32>(_e14358.y, _e14360.x, _e14360.y) * _e13567)) + (vec3<f32>(_e14362.x, _e14362.y, unpack2x16float(_e14336.y).x) * _e13571)) * _e14322);
                    let _e14425 = min((_e13553 + vec3<i32>(0i, 1i, 1i)), _e13572);
                    let _e14434 = (_e13523 + ((_e14425.x + (_e13549.x * (_e14425.y + (_e13549.y * _e14425.z)))) * 4i));
                    let _e14441 = ((((((vec3<f32>(_e14425) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13512) * _e13486) * 2f) - _e13486) - _e13485);
                    let _e14447 = (dot((_e14441 * inverseSqrt(max(dot(_e14441, _e14441), 0.0000000001f))), _e13527) + 1f);
                    let _e14453 = (_e14434 + 3i);
                    let _e14457 = global_4.member[_e14453][1u];
                    let _e14462 = (((_e13885 * _e13555.z) * ((0.25f * (_e14447 * _e14447)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14457).y > 0.5f)));
                    let _e14465 = global_4.member[_e14434];
                    let _e14469 = global_4.member[(_e14434 + 1i)];
                    let _e14473 = global_4.member[(_e14434 + 2i)];
                    let _e14476 = global_4.member[_e14453];
                    let _e14478 = unpack2x16float(_e14465.x);
                    let _e14480 = unpack2x16float(_e14465.y);
                    let _e14482 = unpack2x16float(_e14465.z);
                    let _e14484 = unpack2x16float(_e14465.w);
                    let _e14486 = unpack2x16float(_e14469.x);
                    let _e14488 = unpack2x16float(_e14469.y);
                    let _e14490 = unpack2x16float(_e14469.z);
                    let _e14492 = unpack2x16float(_e14469.w);
                    let _e14494 = unpack2x16float(_e14473.x);
                    let _e14496 = unpack2x16float(_e14473.y);
                    let _e14498 = unpack2x16float(_e14473.z);
                    let _e14500 = unpack2x16float(_e14473.w);
                    let _e14502 = unpack2x16float(_e14476.x);
                    let _e14558 = ((((((((((vec3<f32>(_e14478.x, _e14478.y, _e14480.x) * 0.282095f) + (vec3<f32>(_e14480.y, _e14482.x, _e14482.y) * _e13556)) + (vec3<f32>(_e14484.x, _e14484.y, _e14486.x) * _e13557)) + (vec3<f32>(_e14486.y, _e14488.x, _e14488.y) * _e13558)) + (vec3<f32>(_e14490.x, _e14490.y, _e14492.x) * _e13560)) + (vec3<f32>(_e14492.y, _e14494.x, _e14494.y) * _e13562)) + (vec3<f32>(_e14496.x, _e14496.y, _e14498.x) * _e13566)) + (vec3<f32>(_e14498.y, _e14500.x, _e14500.y) * _e13567)) + (vec3<f32>(_e14502.x, _e14502.y, unpack2x16float(_e14476.y).x) * _e13571)) * _e14462);
                    let _e14565 = min((_e13553 + vec3<i32>(1i, 1i, 1i)), _e13572);
                    let _e14574 = (_e13523 + ((_e14565.x + (_e13549.x * (_e14565.y + (_e13549.y * _e14565.z)))) * 4i));
                    let _e14581 = ((((((vec3<f32>(_e14565) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13512) * _e13486) * 2f) - _e13486) - _e13485);
                    let _e14587 = (dot((_e14581 * inverseSqrt(max(dot(_e14581, _e14581), 0.0000000001f))), _e13527) + 1f);
                    let _e14593 = (_e14574 + 3i);
                    let _e14597 = global_4.member[_e14593][1u];
                    let _e14602 = (((_e14026 * _e13555.z) * ((0.25f * (_e14587 * _e14587)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14597).y > 0.5f)));
                    let _e14605 = global_4.member[_e14574];
                    let _e14609 = global_4.member[(_e14574 + 1i)];
                    let _e14613 = global_4.member[(_e14574 + 2i)];
                    let _e14616 = global_4.member[_e14593];
                    let _e14618 = unpack2x16float(_e14605.x);
                    let _e14620 = unpack2x16float(_e14605.y);
                    let _e14622 = unpack2x16float(_e14605.z);
                    let _e14624 = unpack2x16float(_e14605.w);
                    let _e14626 = unpack2x16float(_e14609.x);
                    let _e14628 = unpack2x16float(_e14609.y);
                    let _e14630 = unpack2x16float(_e14609.z);
                    let _e14632 = unpack2x16float(_e14609.w);
                    let _e14634 = unpack2x16float(_e14613.x);
                    let _e14636 = unpack2x16float(_e14613.y);
                    let _e14638 = unpack2x16float(_e14613.z);
                    let _e14640 = unpack2x16float(_e14613.w);
                    let _e14642 = unpack2x16float(_e14616.x);
                    let _e14698 = ((((((((((vec3<f32>(_e14618.x, _e14618.y, _e14620.x) * 0.282095f) + (vec3<f32>(_e14620.y, _e14622.x, _e14622.y) * _e13556)) + (vec3<f32>(_e14624.x, _e14624.y, _e14626.x) * _e13557)) + (vec3<f32>(_e14626.y, _e14628.x, _e14628.y) * _e13558)) + (vec3<f32>(_e14630.x, _e14630.y, _e14632.x) * _e13560)) + (vec3<f32>(_e14632.y, _e14634.x, _e14634.y) * _e13562)) + (vec3<f32>(_e14636.x, _e14636.y, _e14638.x) * _e13566)) + (vec3<f32>(_e14638.y, _e14640.x, _e14640.y) * _e13567)) + (vec3<f32>(_e14642.x, _e14642.y, unpack2x16float(_e14616.y).x) * _e13571)) * _e14602);
                    let _e14703 = (((((((vec4<f32>(_e13713.x, _e13713.y, _e13713.z, _e13617) + vec4<f32>(_e13854.x, _e13854.y, _e13854.z, _e13758)) + vec4<f32>(_e13996.x, _e13996.y, _e13996.z, _e13900)) + vec4<f32>(_e14137.x, _e14137.y, _e14137.z, _e14041)) + vec4<f32>(_e14278.x, _e14278.y, _e14278.z, _e14182)) + vec4<f32>(_e14418.x, _e14418.y, _e14418.z, _e14322)) + vec4<f32>(_e14558.x, _e14558.y, _e14558.z, _e14462)) + vec4<f32>(_e14698.x, _e14698.y, _e14698.z, _e14602));
                    phi_42979_ = _e13448;
                    if (_e14703.w > 0.00001f) {
                        phi_42979_ = mix(_e13448, ((max(_e14703.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e14703.w)) * _e13517.z), vec3(_e13505));
                    }
                    let _e14715 = phi_42979_;
                    phi_42978_ = _e14715;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e14717 = phi_42978_;
                    phi_42141_ = _e14717;
                    phi_42140_ = (_e13450 + 1i);
                }
            }
            let _e15318 = local_161;
            phi_42142_ = _e15318;
        }
        let _e14720 = phi_42142_;
        phi_42349_ = (_e14720 * _e2157);
    }
    let _e14723 = phi_42349_;
    let _e14726 = global.member_33[3u];
    phi_42378_ = _e14723;
    if (_e14726 > 0.5f) {
        phi_42378_ = (_e14723 / (vec3<f32>(1f, 1f, 1f) + _e14723));
    }
    let _e14731 = phi_42378_;
    let _e14734 = global_23.member_1[3u];
    let _e14735 = (_e14734 > 0.5f);
    phi_7451_ = _e14735;
    if _e14735 {
        phi_7451_ = (_e14726 < 0.5f);
    }
    let _e14738 = phi_7451_;
    phi_42379_ = ((_e612 * _e615) * _e602.w);
    if _e14738 {
        phi_42379_ = (-1f - max(dot((_e13294 * (1f - _e13356)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e14745 = phi_42379_;
    global_32 = vec4<f32>(_e14731.x, _e14731.y, _e14731.z, _e14745);
    let _e14750 = global_34;
    let _e14751 = global_35;
    switch bitcast<i32>(0u) {
        default: {
            if (_e14751.w <= 0f) {
                phi_42662_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_42662_ = (((_e14751.xy / vec2(_e14751.w)) - (_e14750.xy / vec2(_e14750.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e14765 = phi_42662_;
    global_33 = _e14765;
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

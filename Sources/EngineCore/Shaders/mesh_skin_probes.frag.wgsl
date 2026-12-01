// Generated from mesh_skin_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 4b7ed6d0240b2e41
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

struct type_39 {
    member: array<vec4<u32>>,
}

struct type_48 {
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
@group(2) @binding(25) 
var<storage> global_3: type_39;
@group(2) @binding(14) 
var global_4: texture_2d<f32>;
@group(2) @binding(17) 
var global_5: sampler;
@group(2) @binding(15) 
var global_6: texture_2d<f32>;
@group(2) @binding(23) 
var global_7: sampler;
@group(2) @binding(2) 
var<uniform> global_8: type_48;
var<private> global_9: vec3<f32>;
var<private> global_10: vec4<f32>;
var<private> global_11: vec3<f32>;
var<private> global_12: vec3<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
@group(2) @binding(11) 
var global_15: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_16: type_55;
var<private> global_17: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_18: type_55;
@group(2) @binding(5) 
var<uniform> global_19: type_55;
var<private> global_20: vec4<f32>;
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
    var phi_36958_: vec2<f32>;
    var phi_36959_: vec2<f32>;
    var phi_36960_: vec2<f32>;
    var phi_36961_: vec2<f32>;
    var phi_36962_: vec2<f32>;
    var phi_36963_: vec2<f32>;
    var phi_36964_: vec2<f32>;
    var phi_36965_: vec2<f32>;
    var phi_36966_: vec2<f32>;
    var phi_36967_: vec4<f32>;
    var phi_36968_: vec4<f32>;
    var phi_36969_: vec4<f32>;
    var phi_37115_: vec4<f32>;
    var phi_37096_: vec2<f32>;
    var phi_37072_: vec4<f32>;
    var phi_37055_: vec2<f32>;
    var phi_37033_: vec4<f32>;
    var phi_37017_: vec2<f32>;
    var phi_37001_: vec3<f32>;
    var phi_36984_: vec3<f32>;
    var phi_36970_: vec4<f32>;
    var phi_36973_: vec3<f32>;
    var phi_36971_: f32;
    var local_51: vec3<f32>;
    var phi_37637_: vec2<f32>;
    var phi_37586_: f32;
    var phi_37227_: vec3<f32>;
    var phi_37043_: vec2<f32>;
    var phi_37044_: vec3<f32>;
    var phi_37088_: vec3<f32>;
    var phi_37081_: vec2<f32>;
    var phi_37082_: vec3<f32>;
    var phi_37131_: vec3<f32>;
    var phi_37124_: vec2<f32>;
    var phi_37125_: vec3<f32>;
    var phi_37132_: vec3<f32>;
    var phi_36976_: vec2<f32>;
    var phi_36977_: vec3<f32>;
    var phi_37138_: vec3<f32>;
    var phi_37137_: vec3<f32>;
    var phi_37136_: vec3<f32>;
    var phi_37133_: f32;
    var phi_6458_: bool;
    var phi_37694_: vec3<f32>;
    var phi_37139_: i32;
    var phi_8710_: bool;
    var local_52: i32;
    var local_53: i32;
    var local_54: i32;
    var phi_8823_: bool;
    var phi_8830_: bool;
    var phi_8837_: bool;
    var local_55: i32;
    var local_56: i32;
    var local_57: i32;
    var phi_37144_: f32;
    var phi_37141_: i32;
    var phi_37150_: f32;
    var phi_37147_: i32;
    var local_58: f32;
    var phi_37151_: f32;
    var phi_37152_: f32;
    var local_59: i32;
    var local_60: i32;
    var local_61: i32;
    var phi_9110_: bool;
    var phi_9117_: bool;
    var phi_9124_: bool;
    var phi_37164_: f32;
    var phi_37161_: i32;
    var phi_37170_: f32;
    var phi_37167_: i32;
    var local_62: f32;
    var phi_37171_: f32;
    var phi_37172_: f32;
    var phi_37193_: f32;
    var phi_37190_: vec3<f32>;
    var phi_37192_: f32;
    var phi_37189_: vec3<f32>;
    var phi_37195_: vec3<f32>;
    var phi_37194_: f32;
    var phi_37728_: f32;
    var phi_37681_: vec3<f32>;
    var phi_37448_: vec4<f32>;
    var phi_37522_: vec4<f32>;
    var phi_37523_: vec4<f32>;
    var phi_37524_: vec4<f32>;
    var phi_37525_: f32;
    var phi_37738_: f32;
    var phi_38730_: vec3<f32>;
    var phi_38729_: i32;
    var local_63: vec3<f32>;
    var phi_38731_: vec3<f32>;
    var phi_38741_: vec3<f32>;
    var phi_38740_: i32;
    var local_64: vec3<f32>;
    var phi_38742_: vec3<f32>;
    var phi_38748_: vec3<f32>;
    var phi_38747_: i32;
    var phi_39728_: f32;
    var phi_39864_: vec3<f32>;
    var phi_39863_: vec3<f32>;
    var local_65: vec3<f32>;
    var phi_38758_: vec3<f32>;
    var phi_38759_: vec3<f32>;
    var phi_38755_: u32;
    var phi_12736_: bool;
    var phi_12743_: bool;
    var phi_12750_: bool;
    var phi_12757_: bool;
    var phi_39634_: f32;
    var phi_39631_: i32;
    var phi_39640_: f32;
    var phi_39637_: i32;
    var local_66: f32;
    var phi_39641_: f32;
    var phi_12827_: bool;
    var phi_39619_: i32;
    var phi_39618_: i32;
    var phi_39616_: f32;
    var phi_39623_: f32;
    var phi_39620_: i32;
    var phi_39629_: f32;
    var phi_39626_: i32;
    var local_67: f32;
    var phi_39630_: f32;
    var phi_39642_: f32;
    var phi_39693_: vec3<f32>;
    var phi_38757_: vec3<f32>;
    var phi_37555_: vec4<f32>;
    var phi_37569_: vec4<f32>;
    var phi_37570_: vec4<f32>;
    var phi_37571_: vec4<f32>;
    var phi_37740_: f32;
    var phi_37739_: f32;
    var phi_38396_: vec2<f32>;
    var phi_38397_: vec3<f32>;
    var phi_38398_: vec3<f32>;
    var phi_38399_: vec3<f32>;
    var phi_38403_: vec3<f32>;
    var phi_38402_: vec3<f32>;
    var phi_38401_: vec3<f32>;
    var local_68: vec3<f32>;
    var phi_13637_: bool;
    var local_69: vec3<f32>;
    var local_70: vec3<f32>;
    var local_71: vec3<f32>;
    var phi_38407_: vec2<f32>;
    var phi_38414_: f32;
    var phi_38412_: f32;
    var phi_38408_: vec3<f32>;
    var phi_38417_: vec3<f32>;
    var phi_38416_: i32;
    var local_72: vec3<f32>;
    var phi_38418_: i32;
    var phi_38419_: i32;
    var phi_38425_: i32;
    var phi_38426_: i32;
    var phi_38442_: vec3<f32>;
    var phi_38432_: vec3<f32>;
    var phi_38440_: vec3<f32>;
    var phi_38439_: i32;
    var phi_38724_: f32;
    var phi_39842_: vec3<f32>;
    var phi_39841_: vec3<f32>;
    var phi_38533_: vec3<f32>;
    var phi_38511_: vec3<f32>;
    var phi_38445_: f32;
    var phi_38444_: i32;
    var phi_38446_: f32;
    var phi_38447_: vec3<f32>;
    var phi_38448_: vec3<f32>;
    var phi_38449_: i32;
    var phi_38450_: i32;
    var phi_38456_: vec2<u32>;
    var phi_38458_: vec2<u32>;
    var phi_38461_: vec2<u32>;
    var phi_38462_: vec2<u32>;
    var phi_38463_: i32;
    var phi_38464_: i32;
    var phi_38470_: vec2<u32>;
    var phi_38472_: vec2<u32>;
    var phi_38475_: vec2<u32>;
    var phi_38476_: vec2<u32>;
    var phi_39847_: vec3<f32>;
    var phi_39846_: f32;
    var local_73: f32;
    var local_74: vec3<f32>;
    var phi_38554_: vec3<f32>;
    var phi_38627_: vec3<f32>;
    var phi_38590_: vec3<f32>;
    var phi_38586_: u32;
    var phi_38626_: vec3<f32>;
    var phi_38589_: vec3<f32>;
    var phi_38587_: vec2<f32>;
    var phi_37741_: vec3<f32>;
    var phi_21282_: bool;
    var phi_37742_: f32;
    var phi_37743_: f32;
    var phi_37744_: i32;
    var phi_37750_: vec3<f32>;
    var phi_37752_: vec3<f32>;
    var phi_37754_: vec3<f32>;
    var phi_37756_: vec3<f32>;
    var phi_37755_: i32;
    var local_75: vec3<f32>;
    var phi_37757_: vec3<f32>;
    var phi_37763_: f32;
    var phi_37764_: vec3<f32>;
    var phi_21411_: bool;
    var phi_21417_: bool;
    var phi_37769_: i32;
    var phi_23104_: bool;
    var local_76: i32;
    var local_77: i32;
    var local_78: i32;
    var phi_23291_: bool;
    var phi_23298_: bool;
    var phi_23305_: bool;
    var local_79: i32;
    var local_80: i32;
    var local_81: i32;
    var phi_37774_: f32;
    var phi_37771_: i32;
    var phi_37780_: f32;
    var phi_37777_: i32;
    var local_82: f32;
    var phi_37781_: f32;
    var phi_37782_: f32;
    var phi_37785_: vec3<f32>;
    var phi_37784_: vec3<f32>;
    var phi_37783_: i32;
    var local_83: mat4x4<f32>;
    var phi_23623_: bool;
    var phi_23630_: bool;
    var phi_23637_: bool;
    var local_84: i32;
    var local_85: i32;
    var local_86: i32;
    var phi_37798_: f32;
    var phi_37795_: i32;
    var phi_37804_: f32;
    var phi_37801_: i32;
    var local_87: f32;
    var phi_37805_: f32;
    var phi_37806_: f32;
    var phi_37823_: vec3<f32>;
    var phi_37824_: vec3<f32>;
    var phi_38031_: vec3<f32>;
    var phi_38090_: vec3<f32>;
    var phi_38032_: vec3<f32>;
    var phi_37850_: u32;
    var phi_24177_: bool;
    var phi_24184_: bool;
    var phi_24191_: bool;
    var phi_24198_: bool;
    var phi_38135_: f32;
    var phi_38132_: i32;
    var phi_38141_: f32;
    var phi_38138_: i32;
    var local_88: f32;
    var phi_38142_: f32;
    var phi_24268_: bool;
    var phi_38120_: i32;
    var phi_38119_: i32;
    var phi_38117_: f32;
    var phi_38124_: f32;
    var phi_38121_: i32;
    var phi_38130_: f32;
    var phi_38127_: i32;
    var local_89: f32;
    var phi_38131_: f32;
    var phi_38143_: f32;
    var phi_38144_: f32;
    var phi_38146_: vec3<f32>;
    var phi_38145_: i32;
    var local_90: vec3<f32>;
    var phi_38147_: vec3<f32>;
    var phi_38186_: f32;
    var phi_38187_: vec3<f32>;
    var phi_21530_: bool;
    var phi_25338_: bool;
    var phi_25345_: bool;
    var phi_25352_: bool;
    var phi_25359_: bool;
    var phi_38227_: f32;
    var phi_38224_: i32;
    var phi_38233_: f32;
    var phi_38230_: i32;
    var local_91: f32;
    var phi_38234_: f32;
    var phi_25429_: bool;
    var phi_38212_: i32;
    var phi_38211_: i32;
    var phi_38209_: f32;
    var phi_38216_: f32;
    var phi_38213_: i32;
    var phi_38222_: f32;
    var phi_38219_: i32;
    var local_92: f32;
    var phi_38223_: f32;
    var phi_38235_: f32;
    var phi_38238_: vec3<f32>;
    var phi_38237_: vec3<f32>;
    var phi_38236_: i32;
    var local_93: bool;
    var phi_26095_: bool;
    var phi_26102_: bool;
    var phi_26109_: bool;
    var phi_26116_: bool;
    var phi_38257_: f32;
    var phi_38254_: i32;
    var phi_38263_: f32;
    var phi_38260_: i32;
    var local_94: f32;
    var phi_38264_: f32;
    var local_95: u32;
    var phi_26186_: bool;
    var phi_38242_: i32;
    var phi_38241_: i32;
    var phi_38239_: f32;
    var phi_38246_: f32;
    var phi_38243_: i32;
    var phi_38252_: f32;
    var phi_38249_: i32;
    var local_96: f32;
    var phi_38253_: f32;
    var phi_38265_: f32;
    var phi_38298_: vec3<f32>;
    var phi_38299_: vec3<f32>;
    var phi_39791_: vec3<f32>;
    var phi_38065_: vec3<f32>;
    var phi_38030_: vec3<f32>;
    var phi_37880_: vec3<f32>;
    var phi_37879_: i32;
    var local_97: vec3<f32>;
    var phi_37881_: i32;
    var phi_37882_: i32;
    var phi_37888_: i32;
    var phi_37889_: i32;
    var phi_37905_: vec3<f32>;
    var phi_37895_: vec3<f32>;
    var phi_37903_: vec3<f32>;
    var phi_37902_: i32;
    var phi_38112_: f32;
    var phi_39785_: vec3<f32>;
    var phi_39784_: vec3<f32>;
    var phi_37996_: vec3<f32>;
    var phi_37974_: vec3<f32>;
    var phi_37908_: f32;
    var phi_37907_: i32;
    var phi_37909_: f32;
    var phi_37910_: vec3<f32>;
    var phi_37911_: vec3<f32>;
    var phi_37912_: i32;
    var phi_37913_: i32;
    var phi_37919_: vec2<u32>;
    var phi_37921_: vec2<u32>;
    var phi_37924_: vec2<u32>;
    var phi_37925_: vec2<u32>;
    var phi_37926_: i32;
    var phi_37927_: i32;
    var phi_37933_: vec2<u32>;
    var phi_37935_: vec2<u32>;
    var phi_37938_: vec2<u32>;
    var phi_37939_: vec2<u32>;
    var phi_39790_: vec3<f32>;
    var phi_39789_: f32;
    var local_98: f32;
    var local_99: vec3<f32>;
    var phi_38017_: vec3<f32>;
    var phi_38018_: vec2<f32>;
    var phi_39343_: vec3<f32>;
    var phi_38760_: vec3<f32>;
    var phi_39334_: vec3<f32>;
    var phi_38756_: vec3<f32>;
    var phi_38944_: f32;
    var phi_38947_: f32;
    var phi_39134_: vec3<f32>;
    var phi_39133_: i32;
    var local_100: vec3<f32>;
    var phi_39135_: vec3<f32>;
    var phi_39139_: vec3<f32>;
    var phi_39138_: i32;
    var phi_39611_: f32;
    var phi_39878_: vec3<f32>;
    var phi_39877_: vec3<f32>;
    var phi_39140_: vec3<f32>;
    var phi_39329_: vec3<f32>;
    var phi_39358_: vec3<f32>;
    var phi_6991_: bool;
    var phi_39359_: f32;
    var phi_39610_: vec2<f32>;
    var local_101: vec2<f32>;
    var local_102: f32;
    var local_103: f32;
    var local_104: vec3<f32>;
    var local_105: f32;
    var local_106: f32;
    var local_107: vec3<f32>;
    var local_108: vec3<f32>;
    var local_109: vec3<f32>;
    var local_110: vec3<f32>;
    var local_111: f32;
    var local_112: vec3<f32>;
    var local_113: vec3<f32>;
    var local_114: f32;
    var local_115: vec3<f32>;
    var local_116: vec3<f32>;
    var local_117: vec3<f32>;
    var local_118: f32;
    var local_119: f32;
    var local_120: f32;
    var local_121: f32;
    var local_122: vec3<f32>;
    var local_123: vec3<f32>;
    var local_124: f32;
    var local_125: f32;
    var local_126: vec3<f32>;
    var local_127: vec3<f32>;
    var local_128: vec3<f32>;
    var local_129: vec3<f32>;
    var local_130: vec3<f32>;

    let _e419 = global_8.member_2;
    let _e421 = global_25;
    let _e425 = global_8.member_2[2u];
    let _e428 = global_8.member_3;
    let _e433 = global_8.member_3[2u];
    let _e435 = vec2<f32>((dot(_e419.xy, _e421) + _e425), (dot(_e428.xy, _e421) + _e433));
    let _e438 = global_8.member_7[0u];
    let _e439 = (_e438 > 0f);
    if _e439 {
        let _e442 = global_8.member_7[1u];
        let _e443 = global_12;
        let _e444 = global_13;
        let _e445 = global_14;
        let _e448 = global_9;
        let _e451 = normalize((transpose(mat3x3<f32>(_e443, _e444, _e445)) * normalize(_e448)));
        let _e454 = max((abs(_e451) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e455 = (_e454 * _e454);
        let _e463 = (_e455 / vec3(max(((_e455.x + _e455.y) + _e455.z), 0.00000001f)));
        let _e464 = global_11;
        let _e465 = (_e464 * _e438);
        let _e466 = dpdx(_e464);
        let _e467 = (_e466 * _e438);
        let _e468 = dpdy(_e464);
        let _e469 = (_e468 * _e438);
        let _e471 = global_8.member_7;
        let _e472 = _e471.zw;
        let _e475 = ((_e442 > 0.5f) && (_e442 < 1.5f));
        if _e475 {
            phi_36958_ = _e465.yz;
        } else {
            phi_36958_ = vec2<f32>(_e465.z, -(_e465.y));
        }
        let _e482 = phi_36958_;
        let _e483 = (_e482 + _e472);
        let _e484 = (_e442 > 1.5f);
        if _e484 {
            phi_36959_ = _e465.zx;
        } else {
            phi_36959_ = _e465.xz;
        }
        let _e488 = phi_36959_;
        let _e489 = (_e488 + _e472);
        if _e475 {
            phi_36960_ = _e465.yx;
        } else {
            phi_36960_ = vec2<f32>(_e465.x, -(_e465.y));
        }
        let _e496 = phi_36960_;
        let _e497 = (_e496 + _e472);
        if _e475 {
            phi_36961_ = _e467.yz;
        } else {
            phi_36961_ = vec2<f32>(_e467.z, -(_e467.y));
        }
        let _e504 = phi_36961_;
        if _e475 {
            phi_36962_ = _e469.yz;
        } else {
            phi_36962_ = vec2<f32>(_e469.z, -(_e469.y));
        }
        let _e511 = phi_36962_;
        let _e516 = vec4<f32>(_e504.x, _e504.y, _e511.x, _e511.y);
        if _e484 {
            phi_36963_ = _e467.zx;
        } else {
            phi_36963_ = _e467.xz;
        }
        let _e520 = phi_36963_;
        if _e484 {
            phi_36964_ = _e469.zx;
        } else {
            phi_36964_ = _e469.xz;
        }
        let _e524 = phi_36964_;
        let _e529 = vec4<f32>(_e520.x, _e520.y, _e524.x, _e524.y);
        if _e475 {
            phi_36965_ = _e467.yx;
        } else {
            phi_36965_ = vec2<f32>(_e467.x, -(_e467.y));
        }
        let _e536 = phi_36965_;
        if _e475 {
            phi_36966_ = _e469.yx;
        } else {
            phi_36966_ = vec2<f32>(_e469.x, -(_e469.y));
        }
        let _e543 = phi_36966_;
        let _e548 = vec4<f32>(_e536.x, _e536.y, _e543.x, _e543.y);
        phi_36967_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e463.x > 0f) {
            let _e553 = textureSampleGrad(global_26, global_5, _e483, _e516.xy, _e516.zw);
            phi_36967_ = (_e553 * _e463.x);
        }
        let _e556 = phi_36967_;
        phi_36968_ = _e556;
        if (_e463.y > 0f) {
            let _e561 = textureSampleGrad(global_26, global_5, _e489, _e529.xy, _e529.zw);
            phi_36968_ = (_e556 + (_e561 * _e463.y));
        }
        let _e565 = phi_36968_;
        phi_36969_ = _e565;
        if (_e463.z > 0f) {
            let _e570 = textureSampleGrad(global_26, global_5, _e497, _e548.xy, _e548.zw);
            phi_36969_ = (_e565 + (_e570 * _e463.z));
        }
        let _e574 = phi_36969_;
        phi_37115_ = _e548;
        phi_37096_ = _e497;
        phi_37072_ = _e529;
        phi_37055_ = _e489;
        phi_37033_ = _e516;
        phi_37017_ = _e483;
        phi_37001_ = _e463;
        phi_36984_ = _e451;
        phi_36970_ = _e574;
    } else {
        let _e575 = textureSample(global_26, global_5, _e435);
        phi_37115_ = vec4<f32>();
        phi_37096_ = vec2<f32>();
        phi_37072_ = vec4<f32>();
        phi_37055_ = vec2<f32>();
        phi_37033_ = vec4<f32>();
        phi_37017_ = vec2<f32>();
        phi_37001_ = vec3<f32>();
        phi_36984_ = vec3<f32>();
        phi_36970_ = _e575;
    }
    let _e577 = phi_37115_;
    let _e579 = phi_37096_;
    let _e581 = phi_37072_;
    let _e583 = phi_37055_;
    let _e585 = phi_37033_;
    let _e587 = phi_37017_;
    let _e589 = phi_37001_;
    let _e591 = phi_36984_;
    let _e593 = phi_36970_;
    let _e594 = global_27;
    let _e595 = _e594.xyz;
    let _e597 = global_8.member;
    let _e600 = _e593.xyz;
    let _e601 = ((_e595 * _e597.xyz) * _e600);
    let _e603 = global_27[3u];
    let _e606 = global_8.member[3u];
    let _e612 = global_8.member_1[0u];
    phi_36973_ = _e601;
    if (_e612 > 0.5f) {
        let _e614 = global_17;
        let _e617 = floor((_e614.xz * vec2<f32>(0.5f, 0.5f)));
        let _e621 = abs((_e617.x + _e617.y));
        phi_36973_ = (_e601 * select(0.75f, 1f, ((_e621 - (floor((_e621 / 2f)) * 2f)) < 0.5f)));
    }
    let _e630 = phi_36973_;
    let _e633 = global_8.member_3[3u];
    phi_37637_ = vec2<f32>(0f, 0f);
    phi_37586_ = 0f;
    phi_37227_ = _e630;
    if (_e633 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e638 = global_8.member_2[3u];
                let _e640 = vec4<f32>(_e638, _e633, 0f, 0f).xyy;
                let _e642 = floor((_e640 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e644 = (_e640 - (_e642 * 65536f));
                let _e646 = floor((_e644 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e648 = (_e644 - (_e646 * 256f));
                let _e660 = (_e642.y - 128f);
                let _e667 = (floor((_e660 * 0.03125f)) * 0.33333334f);
                let _e671 = global_9;
                let _e672 = normalize(_e671);
                let _e673 = global_10;
                let _e674 = _e673.xyz;
                let _e675 = dot(_e672, _e674);
                let _e681 = ((_e675 / max(length((_e674 - (_e672 * _e675))), 0.000001f)) * 25.5f);
                local_51 = ((vec3<f32>(_e648.x, _e646.x, _e642.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_101 = (vec2<f32>(_e648.y, _e646.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e681) < -2f) {
                    phi_36971_ = 0f;
                    break;
                }
                let _e684 = global_11;
                let _e685 = (_e684 * (4f * exp2(((_e660 - (floor((_e660 / 32f)) * 32f)) * 0.33333334f))));
                let _e686 = floor(_e685);
                let _e687 = (_e685 - _e686);
                let _e691 = ((_e687 * _e687) * (vec3<f32>(3f, 3f, 3f) - (_e687 * 2f)));
                let _e693 = bitcast<vec3<u32>>(vec3<i32>(_e686));
                let _e702 = ((((_e693.x * 1597334677u) ^ (_e693.y * 3812015801u)) ^ (_e693.z * 2798796415u)) * 1597334677u);
                let _e711 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(1f, 0f, 0f))));
                let _e720 = ((((_e711.x * 1597334677u) ^ (_e711.y * 3812015801u)) ^ (_e711.z * 2798796415u)) * 1597334677u);
                let _e731 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(0f, 1f, 0f))));
                let _e740 = ((((_e731.x * 1597334677u) ^ (_e731.y * 3812015801u)) ^ (_e731.z * 2798796415u)) * 1597334677u);
                let _e749 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(1f, 1f, 0f))));
                let _e758 = ((((_e749.x * 1597334677u) ^ (_e749.y * 3812015801u)) ^ (_e749.z * 2798796415u)) * 1597334677u);
                let _e770 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(0f, 0f, 1f))));
                let _e779 = ((((_e770.x * 1597334677u) ^ (_e770.y * 3812015801u)) ^ (_e770.z * 2798796415u)) * 1597334677u);
                let _e788 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(1f, 0f, 1f))));
                let _e797 = ((((_e788.x * 1597334677u) ^ (_e788.y * 3812015801u)) ^ (_e788.z * 2798796415u)) * 1597334677u);
                let _e807 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(0f, 1f, 1f))));
                let _e816 = ((((_e807.x * 1597334677u) ^ (_e807.y * 3812015801u)) ^ (_e807.z * 2798796415u)) * 1597334677u);
                let _e825 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(1f, 1f, 1f))));
                let _e834 = ((((_e825.x * 1597334677u) ^ (_e825.y * 3812015801u)) ^ (_e825.z * 2798796415u)) * 1597334677u);
                let _e847 = ((_e685 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e848 = floor(_e847);
                let _e849 = (_e847 - _e848);
                let _e853 = ((_e849 * _e849) * (vec3<f32>(3f, 3f, 3f) - (_e849 * 2f)));
                let _e855 = bitcast<vec3<u32>>(vec3<i32>(_e848));
                let _e864 = ((((_e855.x * 1597334677u) ^ (_e855.y * 3812015801u)) ^ (_e855.z * 2798796415u)) * 1597334677u);
                let _e873 = bitcast<vec3<u32>>(vec3<i32>((_e848 + vec3<f32>(1f, 0f, 0f))));
                let _e882 = ((((_e873.x * 1597334677u) ^ (_e873.y * 3812015801u)) ^ (_e873.z * 2798796415u)) * 1597334677u);
                let _e893 = bitcast<vec3<u32>>(vec3<i32>((_e848 + vec3<f32>(0f, 1f, 0f))));
                let _e902 = ((((_e893.x * 1597334677u) ^ (_e893.y * 3812015801u)) ^ (_e893.z * 2798796415u)) * 1597334677u);
                let _e911 = bitcast<vec3<u32>>(vec3<i32>((_e848 + vec3<f32>(1f, 1f, 0f))));
                let _e920 = ((((_e911.x * 1597334677u) ^ (_e911.y * 3812015801u)) ^ (_e911.z * 2798796415u)) * 1597334677u);
                let _e932 = bitcast<vec3<u32>>(vec3<i32>((_e848 + vec3<f32>(0f, 0f, 1f))));
                let _e941 = ((((_e932.x * 1597334677u) ^ (_e932.y * 3812015801u)) ^ (_e932.z * 2798796415u)) * 1597334677u);
                let _e950 = bitcast<vec3<u32>>(vec3<i32>((_e848 + vec3<f32>(1f, 0f, 1f))));
                let _e959 = ((((_e950.x * 1597334677u) ^ (_e950.y * 3812015801u)) ^ (_e950.z * 2798796415u)) * 1597334677u);
                let _e969 = bitcast<vec3<u32>>(vec3<i32>((_e848 + vec3<f32>(0f, 1f, 1f))));
                let _e978 = ((((_e969.x * 1597334677u) ^ (_e969.y * 3812015801u)) ^ (_e969.z * 2798796415u)) * 1597334677u);
                let _e987 = bitcast<vec3<u32>>(vec3<i32>((_e848 + vec3<f32>(1f, 1f, 1f))));
                let _e996 = ((((_e987.x * 1597334677u) ^ (_e987.y * 3812015801u)) ^ (_e987.z * 2798796415u)) * 1597334677u);
                let _e1009 = mix(0.45f, 0.05f, _e667);
                phi_36971_ = smoothstep(-(_e1009), _e1009, ((_e681 + -24.45f) + ((((mix(mix(mix((f32(((_e702 ^ (_e702 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e720 ^ (_e720 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e691.x), mix((f32(((_e740 ^ (_e740 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e758 ^ (_e758 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e691.x), _e691.y), mix(mix((f32(((_e779 ^ (_e779 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e797 ^ (_e797 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e691.x), mix((f32(((_e816 ^ (_e816 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e834 ^ (_e834 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e691.x), _e691.y), _e691.z) * 0.65f) + (mix(mix(mix((f32(((_e864 ^ (_e864 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e882 ^ (_e882 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e853.x), mix((f32(((_e902 ^ (_e902 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e920 ^ (_e920 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e853.x), _e853.y), mix(mix((f32(((_e941 ^ (_e941 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e959 ^ (_e959 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e853.x), mix((f32(((_e978 ^ (_e978 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e996 ^ (_e996 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e853.x), _e853.y), _e853.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e667))));
                break;
            }
        }
        let _e1018 = phi_36971_;
        let _e1020 = local_51;
        let _e13752 = local_101;
        phi_37637_ = _e13752;
        phi_37586_ = _e1018;
        phi_37227_ = mix(_e630, ((_e595 * _e1020) * mix(vec3<f32>(1f, 1f, 1f), (_e600 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e1018));
    }
    let _e1028 = phi_37637_;
    let _e1030 = phi_37586_;
    let _e1032 = phi_37227_;
    let _e1033 = global_9;
    let _e1034 = normalize(_e1033);
    let _e1037 = global_8.member_6[1u];
    let _e1038 = (_e1037 > 0.5f);
    if (_e1038 && _e439) {
        let _e1042 = global_8.member_7[1u];
        let _e1045 = ((_e1042 > 0.5f) && (_e1042 < 1.5f));
        let _e1047 = sign((_e591 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_37088_ = vec3<f32>(0f, 0f, 0f);
        if (_e589.x > 0f) {
            let _e1050 = vec3(_e1045);
            let _e1051 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1050);
            let _e1052 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1050);
            let _e1054 = vec3<f32>(_e1047.x, 0f, 0f);
            let _e1057 = textureSampleGrad(global_15, global_5, _e587, _e585.xy, _e585.zw);
            let _e1060 = global_8.member_6[2u];
            if (_e1060 > 0.5f) {
                if (_e1060 > 1.5f) {
                    phi_37043_ = _e1057.xw;
                } else {
                    phi_37043_ = _e1057.xy;
                }
                let _e1066 = phi_37043_;
                let _e1068 = ((_e1066 * 2f) - vec2<f32>(1f, 1f));
                phi_37044_ = vec3<f32>(_e1068.x, _e1068.y, sqrt(clamp((1f - dot(_e1068, _e1068)), 0f, 1f)));
            } else {
                phi_37044_ = ((_e1057.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1080 = phi_37044_;
            let _e1083 = global_8.member_4[2u];
            let _e1085 = (_e1080.xy * _e1083);
            let _e1090 = vec3<f32>(_e1085.x, _e1080.y, _e1080.z);
            let _e1100 = (vec3<f32>(dot(_e591, _e1051), dot(_e591, _e1052), dot(_e591, _e1054)) + vec3<f32>(0f, 0f, 1f));
            let _e1101 = (vec3<f32>(_e1090.x, _e1085.y, _e1090.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1107 = (((_e1100 * dot(_e1100, _e1101)) / vec3(_e1100.z)) - _e1101);
            phi_37088_ = ((((_e1051 * _e1107.x) + (_e1052 * _e1107.y)) + (_e1054 * _e1107.z)) * _e589.x);
        }
        let _e1118 = phi_37088_;
        phi_37131_ = _e1118;
        if (_e589.y > 0f) {
            let _e1122 = vec3((_e1042 > 1.5f));
            let _e1123 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1122);
            let _e1124 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1122);
            let _e1126 = vec3<f32>(0f, _e1047.y, 0f);
            let _e1129 = textureSampleGrad(global_15, global_5, _e583, _e581.xy, _e581.zw);
            let _e1132 = global_8.member_6[2u];
            if (_e1132 > 0.5f) {
                if (_e1132 > 1.5f) {
                    phi_37081_ = _e1129.xw;
                } else {
                    phi_37081_ = _e1129.xy;
                }
                let _e1138 = phi_37081_;
                let _e1140 = ((_e1138 * 2f) - vec2<f32>(1f, 1f));
                phi_37082_ = vec3<f32>(_e1140.x, _e1140.y, sqrt(clamp((1f - dot(_e1140, _e1140)), 0f, 1f)));
            } else {
                phi_37082_ = ((_e1129.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1152 = phi_37082_;
            let _e1155 = global_8.member_4[2u];
            let _e1157 = (_e1152.xy * _e1155);
            let _e1162 = vec3<f32>(_e1157.x, _e1152.y, _e1152.z);
            let _e1172 = (vec3<f32>(dot(_e591, _e1123), dot(_e591, _e1124), dot(_e591, _e1126)) + vec3<f32>(0f, 0f, 1f));
            let _e1173 = (vec3<f32>(_e1162.x, _e1157.y, _e1162.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1179 = (((_e1172 * dot(_e1172, _e1173)) / vec3(_e1172.z)) - _e1173);
            phi_37131_ = (_e1118 + ((((_e1123 * _e1179.x) + (_e1124 * _e1179.y)) + (_e1126 * _e1179.z)) * _e589.y));
        }
        let _e1191 = phi_37131_;
        phi_37132_ = _e1191;
        if (_e589.z > 0f) {
            let _e1194 = vec3(_e1045);
            let _e1195 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1194);
            let _e1196 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1194);
            let _e1198 = vec3<f32>(0f, 0f, _e1047.z);
            let _e1201 = textureSampleGrad(global_15, global_5, _e579, _e577.xy, _e577.zw);
            let _e1204 = global_8.member_6[2u];
            if (_e1204 > 0.5f) {
                if (_e1204 > 1.5f) {
                    phi_37124_ = _e1201.xw;
                } else {
                    phi_37124_ = _e1201.xy;
                }
                let _e1210 = phi_37124_;
                let _e1212 = ((_e1210 * 2f) - vec2<f32>(1f, 1f));
                phi_37125_ = vec3<f32>(_e1212.x, _e1212.y, sqrt(clamp((1f - dot(_e1212, _e1212)), 0f, 1f)));
            } else {
                phi_37125_ = ((_e1201.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1224 = phi_37125_;
            let _e1227 = global_8.member_4[2u];
            let _e1229 = (_e1224.xy * _e1227);
            let _e1234 = vec3<f32>(_e1229.x, _e1224.y, _e1224.z);
            let _e1244 = (vec3<f32>(dot(_e591, _e1195), dot(_e591, _e1196), dot(_e591, _e1198)) + vec3<f32>(0f, 0f, 1f));
            let _e1245 = (vec3<f32>(_e1234.x, _e1229.y, _e1234.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1251 = (((_e1244 * dot(_e1244, _e1245)) / vec3(_e1244.z)) - _e1245);
            phi_37132_ = (_e1191 + ((((_e1195 * _e1251.x) + (_e1196 * _e1251.y)) + (_e1198 * _e1251.z)) * _e589.z));
        }
        let _e1263 = phi_37132_;
        let _e1264 = global_12;
        let _e1265 = global_13;
        let _e1266 = global_14;
        let _e1269 = cross(_e1264, _e1265);
        phi_37136_ = normalize(((mat3x3<f32>(cross(_e1265, _e1266), cross(_e1266, _e1264), _e1269) * _e1263) * select(1f, -1f, (dot(_e1269, _e1266) < 0f))));
    } else {
        phi_37137_ = _e1034;
        if _e1038 {
            let _e1277 = global_10;
            let _e1278 = _e1277.xyz;
            let _e1281 = (_e1278 - (_e1034 * dot(_e1034, _e1278)));
            phi_37138_ = _e1034;
            if (dot(_e1281, _e1281) > 0.000000000001f) {
                let _e1284 = normalize(_e1281);
                let _e1287 = global_10[3u];
                let _e1291 = textureSample(global_15, global_5, _e435);
                let _e1294 = global_8.member_6[2u];
                if (_e1294 > 0.5f) {
                    if (_e1294 > 1.5f) {
                        phi_36976_ = _e1291.xw;
                    } else {
                        phi_36976_ = _e1291.xy;
                    }
                    let _e1300 = phi_36976_;
                    let _e1302 = ((_e1300 * 2f) - vec2<f32>(1f, 1f));
                    phi_36977_ = vec3<f32>(_e1302.x, _e1302.y, sqrt(clamp((1f - dot(_e1302, _e1302)), 0f, 1f)));
                } else {
                    phi_36977_ = ((_e1291.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1314 = phi_36977_;
                let _e1317 = global_8.member_4[2u];
                let _e1319 = (_e1314.xy * _e1317);
                phi_37138_ = normalize((((_e1284 * _e1319.x) + ((cross(_e1034, _e1284) * select(1f, -1f, (_e1287 < 0f))) * _e1319.y)) + (_e1034 * _e1314.z)));
            }
            let _e1330 = phi_37138_;
            phi_37137_ = _e1330;
        }
        let _e1332 = phi_37137_;
        phi_37136_ = _e1332;
    }
    let _e1334 = phi_37136_;
    let _e1337 = global_8.member_5[3u];
    let _e1338 = (_e1337 > 0.5f);
    if _e1338 {
        let _e1341 = global_8.member_1[2u];
        phi_37133_ = clamp(_e1341, 0f, 1f);
    } else {
        phi_37133_ = 0f;
    }
    let _e1344 = phi_37133_;
    phi_6458_ = _e1338;
    if _e1338 {
        let _e1345 = global_24;
        phi_6458_ = !(_e1345);
    }
    let _e1348 = phi_6458_;
    phi_37694_ = _e1334;
    if (_e1348 && (_e1344 <= 0f)) {
        phi_37694_ = -(_e1334);
    }
    let _e1353 = phi_37694_;
    let _e1355 = global.member_4;
    let _e1357 = normalize(_e1355.xyz);
    let _e1359 = global.member_6;
    let _e1360 = _e1359.xyz;
    let _e1361 = global_17;
    let _e1362 = (_e1360 - _e1361);
    let _e1363 = normalize(_e1362);
    let _e1365 = normalize((_e1357 + _e1363));
    let _e1366 = global_24;
    let _e1368 = (_e1034 * select(-1f, 1f, _e1366));
    let _e1370 = global_28[0u];
    let _e1371 = (_e1370 > 0.5f);
    let _e1374 = global.member_5[3u];
    phi_37728_ = 1f;
    phi_37681_ = _e1032;
    if ((_e1374 > 0.5f) && _e1371) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1380 = global.member_21[0u];
                let _e1381 = i32(_e1380);
                let _e1383 = global.member_20;
                let _e1388 = global.member_20[3u];
                let _e1389 = (dot(_e1383.xyz, _e1361) + _e1388);
                phi_37139_ = 0i;
                loop {
                    let _e1391 = phi_37139_;
                    local_52 = _e1391;
                    local_53 = _e1391;
                    local_54 = _e1391;
                    local_55 = _e1391;
                    local_56 = _e1391;
                    local_57 = _e1391;
                    local_59 = _e1391;
                    local_60 = _e1391;
                    local_61 = _e1391;
                    let _e1393 = (_e1391 < (_e1381 - 1i));
                    phi_8710_ = _e1393;
                    if _e1393 {
                        let _e1396 = global.member_16[_e1391];
                        phi_8710_ = (_e1389 > _e1396);
                    }
                    let _e1399 = phi_8710_;
                    if _e1399 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_37139_ = (_e1391 + 1i);
                    }
                }
                let _e1403 = local_52;
                let _e1405 = global.member_16[_e1403];
                if (_e1389 > _e1405) {
                    phi_37195_ = vec3<f32>(1f, 1f, 1f);
                    phi_37194_ = 1f;
                    break;
                }
                let _e1409 = local_53;
                let _e1411 = global.member_18[_e1409];
                let _e1413 = (_e1361 + (_e1368 * _e1411));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1417 = local_54;
                        let _e1419 = global.member_14[_e1417];
                        let _e1424 = (_e1419 * vec4<f32>(_e1413.x, _e1413.y, _e1413.z, 1f));
                        let _e1426 = (_e1424.x < 0f);
                        phi_8823_ = _e1426;
                        if !(_e1426) {
                            phi_8823_ = (_e1424.x > 1f);
                        }
                        let _e1430 = phi_8823_;
                        phi_8830_ = _e1430;
                        if !(_e1430) {
                            phi_8830_ = (_e1424.y < 0f);
                        }
                        let _e1435 = phi_8830_;
                        phi_8837_ = _e1435;
                        if !(_e1435) {
                            phi_8837_ = (_e1424.y > 1f);
                        }
                        let _e1440 = phi_8837_;
                        if _e1440 {
                            phi_37152_ = 1f;
                            break;
                        }
                        let _e1442 = local_55;
                        let _e1446 = local_56;
                        let _e1452 = global.member_23;
                        let _e1453 = _e1452.xy;
                        let _e1454 = (vec2<f32>(f32((_e1442 & 1i)), f32((_e1446 >> bitcast<u32>(1i)))) * _e1453);
                        let _e1459 = local_57;
                        let _e1461 = global.member_19[_e1459];
                        let _e1462 = (min(_e1424.z, 1f) - _e1461);
                        let _e1465 = global.member_22;
                        let _e1466 = _e1465.xy;
                        let _e1467 = (_e1466 * 0.5f);
                        let _e1469 = (_e1454 + (_e1424.xy * _e1453));
                        let _e1470 = (_e1454 + _e1467);
                        let _e1472 = ((_e1454 + _e1453) - _e1467);
                        let _e1477 = vec4<f32>(_e1470.x, _e1470.y, _e1472.x, _e1472.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1481 = global.member_22[2u];
                                let _e1482 = i32(_e1481);
                                if (_e1482 <= 0i) {
                                    let _e1486 = clamp(_e1469, _e1477.xy, _e1477.zw);
                                    let _e1491 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1486.x, _e1486.y, _e1462).xy, _e1462);
                                    phi_37151_ = _e1491;
                                    break;
                                }
                                let _e1493 = ((_e1469 / _e1466) + vec2<f32>(0.5f, 0.5f));
                                let _e1494 = floor(_e1493);
                                let _e1495 = (_e1493 - _e1494);
                                let _e1497 = (_e1482 == 1i);
                                if _e1497 {
                                    let _e1498 = (_e1495 * 2f);
                                    local_47[0i] = (vec2<f32>(3f, 3f) - _e1498);
                                    local_47[1i] = (vec2<f32>(1f, 1f) + _e1498);
                                    let _e1504 = local_47[0i];
                                    local_48[0i] = (((vec2<f32>(2f, 2f) - _e1495) / _e1504) - vec2<f32>(1f, 1f));
                                    let _e1508 = local_47[1i];
                                    local_48[1i] = ((_e1495 / _e1508) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1512 = (_e1495 * 3f);
                                    local_47[0i] = (vec2<f32>(4f, 4f) - _e1512);
                                    local_47[1i] = vec2<f32>(7f, 7f);
                                    local_47[2i] = (vec2<f32>(1f, 1f) + _e1512);
                                    let _e1520 = local_47[0i];
                                    local_48[0i] = (((vec2<f32>(3f, 3f) - (_e1495 * 2f)) / _e1520) - vec2<f32>(2f, 2f));
                                    let _e1525 = local_47[1i];
                                    local_48[1i] = ((vec2<f32>(3f, 3f) + _e1495) / _e1525);
                                    let _e1528 = local_47[2i];
                                    local_48[2i] = ((_e1495 / _e1528) + vec2<f32>(2f, 2f));
                                }
                                let _e1533 = select(3i, 2i, _e1497);
                                phi_37144_ = 0f;
                                phi_37141_ = 0i;
                                loop {
                                    let _e1535 = phi_37144_;
                                    let _e1537 = phi_37141_;
                                    local_58 = _e1535;
                                    if (_e1537 < _e1533) {
                                        phi_37150_ = _e1535;
                                        phi_37147_ = 0i;
                                        loop {
                                            let _e1540 = phi_37150_;
                                            let _e1542 = phi_37147_;
                                            local_102 = _e1540;
                                            if (_e1542 < _e1533) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1546 = local_48[_e1542][0u];
                                                let _e1549 = local_48[_e1537][1u];
                                                let _e1555 = clamp((_e1466 * ((_e1494 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1546, _e1549))), _e1477.xy, _e1477.zw);
                                                let _e1558 = local_47[_e1542][0u];
                                                let _e1561 = local_47[_e1537][1u];
                                                let _e1567 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1555.x, _e1555.y, _e1462).xy, _e1462);
                                                phi_37150_ = (_e1540 + ((_e1558 * _e1561) * _e1567));
                                                phi_37147_ = (_e1542 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e13785 = local_102;
                                        phi_37144_ = _e13785;
                                        phi_37141_ = (_e1537 + 1i);
                                    }
                                }
                                let _e1573 = local_58;
                                phi_37151_ = (_e1573 * select(0.0069444445f, 0.0625f, _e1497));
                                break;
                            }
                        }
                        let _e1576 = phi_37151_;
                        phi_37152_ = _e1576;
                        break;
                    }
                }
                let _e1578 = phi_37152_;
                local_49 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1580 = local_59;
                let _e1582 = local_49[_e1580];
                let _e1585 = local_60;
                let _e1587 = global.member_17[_e1585];
                phi_37192_ = _e1578;
                phi_37189_ = _e1582;
                if (_e1389 > _e1587) {
                    let _e1591 = ((_e1389 - _e1587) / (_e1405 - _e1587));
                    let _e1593 = local_61;
                    let _e1594 = (_e1593 + 1i);
                    if (_e1594 < _e1381) {
                        let _e1598 = global.member_18[_e1594];
                        let _e1600 = (_e1361 + (_e1368 * _e1598));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1604 = global.member_14[_e1594];
                                let _e1609 = (_e1604 * vec4<f32>(_e1600.x, _e1600.y, _e1600.z, 1f));
                                let _e1611 = (_e1609.x < 0f);
                                phi_9110_ = _e1611;
                                if !(_e1611) {
                                    phi_9110_ = (_e1609.x > 1f);
                                }
                                let _e1615 = phi_9110_;
                                phi_9117_ = _e1615;
                                if !(_e1615) {
                                    phi_9117_ = (_e1609.y < 0f);
                                }
                                let _e1620 = phi_9117_;
                                phi_9124_ = _e1620;
                                if !(_e1620) {
                                    phi_9124_ = (_e1609.y > 1f);
                                }
                                let _e1625 = phi_9124_;
                                if _e1625 {
                                    phi_37172_ = 1f;
                                    break;
                                }
                                let _e1633 = global.member_23;
                                let _e1634 = _e1633.xy;
                                let _e1635 = (vec2<f32>(f32((_e1594 & 1i)), f32((_e1594 >> bitcast<u32>(1i)))) * _e1634);
                                let _e1640 = global.member_19[_e1594];
                                let _e1641 = (min(_e1609.z, 1f) - _e1640);
                                let _e1644 = global.member_22;
                                let _e1645 = _e1644.xy;
                                let _e1646 = (_e1645 * 0.5f);
                                let _e1648 = (_e1635 + (_e1609.xy * _e1634));
                                let _e1649 = (_e1635 + _e1646);
                                let _e1651 = ((_e1635 + _e1634) - _e1646);
                                let _e1656 = vec4<f32>(_e1649.x, _e1649.y, _e1651.x, _e1651.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1660 = global.member_22[2u];
                                        let _e1661 = i32(_e1660);
                                        if (_e1661 <= 0i) {
                                            let _e1665 = clamp(_e1648, _e1656.xy, _e1656.zw);
                                            let _e1670 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1665.x, _e1665.y, _e1641).xy, _e1641);
                                            phi_37171_ = _e1670;
                                            break;
                                        }
                                        let _e1672 = ((_e1648 / _e1645) + vec2<f32>(0.5f, 0.5f));
                                        let _e1673 = floor(_e1672);
                                        let _e1674 = (_e1672 - _e1673);
                                        let _e1676 = (_e1661 == 1i);
                                        if _e1676 {
                                            let _e1677 = (_e1674 * 2f);
                                            local_45[0i] = (vec2<f32>(3f, 3f) - _e1677);
                                            local_45[1i] = (vec2<f32>(1f, 1f) + _e1677);
                                            let _e1683 = local_45[0i];
                                            local_46[0i] = (((vec2<f32>(2f, 2f) - _e1674) / _e1683) - vec2<f32>(1f, 1f));
                                            let _e1687 = local_45[1i];
                                            local_46[1i] = ((_e1674 / _e1687) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1691 = (_e1674 * 3f);
                                            local_45[0i] = (vec2<f32>(4f, 4f) - _e1691);
                                            local_45[1i] = vec2<f32>(7f, 7f);
                                            local_45[2i] = (vec2<f32>(1f, 1f) + _e1691);
                                            let _e1699 = local_45[0i];
                                            local_46[0i] = (((vec2<f32>(3f, 3f) - (_e1674 * 2f)) / _e1699) - vec2<f32>(2f, 2f));
                                            let _e1704 = local_45[1i];
                                            local_46[1i] = ((vec2<f32>(3f, 3f) + _e1674) / _e1704);
                                            let _e1707 = local_45[2i];
                                            local_46[2i] = ((_e1674 / _e1707) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1712 = select(3i, 2i, _e1676);
                                        phi_37164_ = 0f;
                                        phi_37161_ = 0i;
                                        loop {
                                            let _e1714 = phi_37164_;
                                            let _e1716 = phi_37161_;
                                            local_62 = _e1714;
                                            if (_e1716 < _e1712) {
                                                phi_37170_ = _e1714;
                                                phi_37167_ = 0i;
                                                loop {
                                                    let _e1719 = phi_37170_;
                                                    let _e1721 = phi_37167_;
                                                    local_103 = _e1719;
                                                    if (_e1721 < _e1712) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1725 = local_46[_e1721][0u];
                                                        let _e1728 = local_46[_e1716][1u];
                                                        let _e1734 = clamp((_e1645 * ((_e1673 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1725, _e1728))), _e1656.xy, _e1656.zw);
                                                        let _e1737 = local_45[_e1721][0u];
                                                        let _e1740 = local_45[_e1716][1u];
                                                        let _e1746 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1734.x, _e1734.y, _e1641).xy, _e1641);
                                                        phi_37170_ = (_e1719 + ((_e1737 * _e1740) * _e1746));
                                                        phi_37167_ = (_e1721 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e13800 = local_103;
                                                phi_37164_ = _e13800;
                                                phi_37161_ = (_e1716 + 1i);
                                            }
                                        }
                                        let _e1752 = local_62;
                                        phi_37171_ = (_e1752 * select(0.0069444445f, 0.0625f, _e1676));
                                        break;
                                    }
                                }
                                let _e1755 = phi_37171_;
                                phi_37172_ = _e1755;
                                break;
                            }
                        }
                        let _e1757 = phi_37172_;
                        local_50 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1760 = local_50[_e1594];
                        phi_37193_ = mix(_e1578, _e1757, _e1591);
                        phi_37190_ = mix(_e1582, _e1760, vec3(_e1591));
                    } else {
                        phi_37193_ = mix(_e1578, 1f, _e1591);
                        phi_37190_ = _e1582;
                    }
                    let _e1765 = phi_37193_;
                    let _e1767 = phi_37190_;
                    phi_37192_ = _e1765;
                    phi_37189_ = _e1767;
                }
                let _e1769 = phi_37192_;
                let _e1771 = phi_37189_;
                let _e1774 = global.member_22[3u];
                phi_37195_ = select(vec3<f32>(1f, 1f, 1f), _e1771, vec3((_e1774 > 0.5f)));
                phi_37194_ = _e1769;
                break;
            }
        }
        let _e1779 = phi_37195_;
        let _e1781 = phi_37194_;
        phi_37728_ = _e1781;
        phi_37681_ = (_e1032 * _e1779);
    }
    let _e1784 = phi_37728_;
    let _e1786 = phi_37681_;
    let _e1788 = global.member_5;
    let _e1792 = global.member_4[3u];
    let _e1793 = (_e1788.xyz * _e1792);
    let _e1796 = global_8.member_6[3u];
    if (_e1796 > 0.5f) {
        phi_37525_ = 1f;
    } else {
        let _e1800 = global_8.member_4[3u];
        if _e439 {
            phi_37448_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e589.x > 0f) {
                let _e1805 = textureSampleGrad(global_29, global_5, _e587, _e585.xy, _e585.zw);
                phi_37448_ = (_e1805 * _e589.x);
            }
            let _e1808 = phi_37448_;
            phi_37522_ = _e1808;
            if (_e589.y > 0f) {
                let _e1813 = textureSampleGrad(global_29, global_5, _e583, _e581.xy, _e581.zw);
                phi_37522_ = (_e1808 + (_e1813 * _e589.y));
            }
            let _e1817 = phi_37522_;
            phi_37523_ = _e1817;
            if (_e589.z > 0f) {
                let _e1822 = textureSampleGrad(global_29, global_5, _e579, _e577.xy, _e577.zw);
                phi_37523_ = (_e1817 + (_e1822 * _e589.z));
            }
            let _e1826 = phi_37523_;
            phi_37524_ = _e1826;
        } else {
            let _e1827 = textureSample(global_29, global_5, _e435);
            phi_37524_ = _e1827;
        }
        let _e1829 = phi_37524_;
        phi_37525_ = (1f + (_e1800 * (_e1829.x - 1f)));
    }
    let _e1835 = phi_37525_;
    let _e1837 = global_10[3u];
    let _e1838 = abs(_e1837);
    phi_37738_ = _e1835;
    if (_e1838 > 0f) {
        phi_37738_ = (_e1835 * min(_e1838, 1f));
    }
    let _e1843 = phi_37738_;
    if !(_e1338) {
        let _e1845 = dot(_e1353, _e1357);
        let _e1852 = global_8.member_1[3u];
        let _e1856 = global_8.member_1[2u];
        let _e1863 = global.member_29[0u];
        let _e1864 = (_e1863 > 0.5f);
        if _e1864 {
            let _e1866 = global.member_29;
            let _e1873 = ((_e1866.z * _e1353.x) - (_e1866.w * _e1353.z));
            let _e1877 = ((_e1866.w * _e1353.x) + (_e1866.z * _e1353.z));
            let _e1881 = (1.092548f * _e1873);
            local_44 = array<f32, 9>(0.282095f, (0.488603f * _e1353.y), (0.488603f * _e1877), (0.488603f * _e1873), (_e1881 * _e1353.y), ((1.092548f * _e1353.y) * _e1877), (0.315392f * (((3f * _e1877) * _e1877) - 1f)), (_e1881 * _e1877), (0.546274f * ((_e1873 * _e1873) - (_e1353.y * _e1353.y))));
            phi_38730_ = vec3<f32>(0f, 0f, 0f);
            phi_38729_ = 0i;
            loop {
                let _e1896 = phi_38730_;
                let _e1898 = phi_38729_;
                local_63 = _e1896;
                if (_e1898 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1902 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1898, 0i)), 0i);
                    let _e1905 = local_44[_e1898];
                    phi_38730_ = (_e1896 + (_e1902.xyz * _e1905));
                    phi_38729_ = (_e1898 + 1i);
                }
            }
            let _e1910 = local_63;
            let _e1914 = global.member_29[1u];
            phi_38731_ = (max(_e1910, vec3<f32>(0f, 0f, 0f)) * _e1914);
        } else {
            let _e1917 = global.member_9;
            let _e1920 = global.member_8;
            let _e1929 = global.member_8[3u];
            phi_38731_ = (mix(_e1917.xyz, _e1920.xyz, vec3(((_e1353.y * 0.5f) + 0.5f))) * _e1929);
        }
        let _e1932 = phi_38731_;
        let _e1938 = ((_e1786 * ((_e1932 * _e1843) + ((_e1793 * max(_e1845, 0f)) * _e1784))) + ((_e1793 * ((pow(max(dot(_e1353, _e1365), 0f), _e1852) * _e1856) * step(0f, _e1845))) * _e1784));
        let _e1941 = global.member_34[1u];
        phi_38758_ = _e1938;
        if (_e1941 > 0.5f) {
            if _e1864 {
                let _e1944 = global.member_29;
                let _e1951 = ((_e1944.z * _e1353.x) - (_e1944.w * _e1353.z));
                let _e1955 = ((_e1944.w * _e1353.x) + (_e1944.z * _e1353.z));
                let _e1959 = (1.092548f * _e1951);
                local_43 = array<f32, 9>(0.282095f, (0.488603f * _e1353.y), (0.488603f * _e1955), (0.488603f * _e1951), (_e1959 * _e1353.y), ((1.092548f * _e1353.y) * _e1955), (0.315392f * (((3f * _e1955) * _e1955) - 1f)), (_e1959 * _e1955), (0.546274f * ((_e1951 * _e1951) - (_e1353.y * _e1353.y))));
                phi_38741_ = vec3<f32>(0f, 0f, 0f);
                phi_38740_ = 0i;
                loop {
                    let _e1974 = phi_38741_;
                    let _e1976 = phi_38740_;
                    local_64 = _e1974;
                    if (_e1976 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1980 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1976, 0i)), 0i);
                        let _e1983 = local_43[_e1976];
                        phi_38741_ = (_e1974 + (_e1980.xyz * _e1983));
                        phi_38740_ = (_e1976 + 1i);
                    }
                }
                let _e1988 = local_64;
                let _e1992 = global.member_29[1u];
                phi_38742_ = (max(_e1988, vec3<f32>(0f, 0f, 0f)) * _e1992);
            } else {
                let _e1995 = global.member_9;
                let _e1998 = global.member_8;
                let _e2007 = global.member_8[3u];
                phi_38742_ = (mix(_e1995.xyz, _e1998.xyz, vec3(((_e1353.y * 0.5f) + 0.5f))) * _e2007);
            }
            let _e2010 = phi_38742_;
            let _e2014 = global.member_34[0u];
            phi_38748_ = _e2010;
            phi_38747_ = 0i;
            loop {
                let _e2017 = phi_38748_;
                let _e2019 = phi_38747_;
                local_65 = _e2017;
                if (_e2019 < i32(_e1941)) {
                    let _e2022 = (8i * (i32(_e2014) + _e2019));
                    let _e2026 = global_3.member[(_e2022 + 3i)];
                    let _e2027 = bitcast<vec4<f32>>(_e2026);
                    let _e2030 = global_3.member[_e2022];
                    let _e2031 = bitcast<vec4<f32>>(_e2030);
                    let _e2035 = global_3.member[(_e2022 + 1i)];
                    let _e2036 = bitcast<vec4<f32>>(_e2035);
                    let _e2040 = global_3.member[(_e2022 + 2i)];
                    let _e2041 = bitcast<vec4<f32>>(_e2040);
                    let _e2042 = _e2031.xyz;
                    let _e2046 = _e2036.xyz;
                    let _e2050 = _e2041.xyz;
                    let _e2054 = vec3<f32>((dot(_e2042, _e1361) + _e2031.w), (dot(_e2046, _e1361) + _e2036.w), (dot(_e2050, _e1361) + _e2041.w));
                    let _e2055 = _e2027.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2059 = (_e2055 - abs(_e2054));
                            let _e2064 = min(_e2059.x, min(_e2059.y, _e2059.z));
                            if (_e2064 <= 0f) {
                                phi_39728_ = 0f;
                                break;
                            }
                            if (_e2027.w <= 0f) {
                                phi_39728_ = 1f;
                                break;
                            }
                            let _e2068 = min((_e2064 / _e2027.w), 1f);
                            phi_39728_ = ((_e2068 * _e2068) * (3f - (2f * _e2068)));
                            break;
                        }
                    }
                    let _e2074 = phi_39728_;
                    if (_e2074 <= 0f) {
                        phi_39863_ = _e2017;
                        continue;
                    }
                    let _e2079 = global_3.member[(_e2022 + 4i)];
                    let _e2081 = bitcast<vec4<f32>>(_e2079).xyz;
                    let _e2085 = global_3.member[(_e2022 + 5i)];
                    let _e2086 = bitcast<vec4<f32>>(_e2085);
                    let _e2091 = global_3.member[(_e2022 + 6i)][0u];
                    let _e2092 = bitcast<i32>(_e2091);
                    let _e2093 = dot(_e2042, _e1353);
                    let _e2094 = dot(_e2046, _e1353);
                    let _e2095 = dot(_e2050, _e1353);
                    let _e2096 = vec3<f32>(_e2093, _e2094, _e2095);
                    let _e2102 = ((_e1361 + (_e1353 * _e2086.x)) + (_e1363 * _e2086.y));
                    let _e2117 = clamp(((((vec3<f32>((dot(_e2042, _e2102) + _e2031.w), (dot(_e2046, _e2102) + _e2036.w), (dot(_e2050, _e2102) + _e2041.w)) + _e2055) / max((_e2055 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2081) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2081 - vec3<f32>(1f, 1f, 1f)));
                    let _e2118 = vec3<i32>(_e2081);
                    let _e2122 = min(vec3<i32>(_e2117), max((_e2118 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2124 = (_e2117 - vec3<f32>(_e2122));
                    let _e2125 = (0.488603f * _e2094);
                    let _e2126 = (0.488603f * _e2095);
                    let _e2127 = (0.488603f * _e2093);
                    let _e2128 = (1.092548f * _e2093);
                    let _e2129 = (_e2128 * _e2094);
                    let _e2131 = ((1.092548f * _e2094) * _e2095);
                    let _e2135 = (0.315392f * (((3f * _e2095) * _e2095) - 1f));
                    let _e2136 = (_e2128 * _e2095);
                    let _e2140 = (0.546274f * ((_e2093 * _e2093) - (_e2094 * _e2094)));
                    let _e2141 = (_e2118 - vec3<i32>(1i, 1i, 1i));
                    let _e2142 = min(_e2122, _e2141);
                    let _e2153 = (_e2092 + ((_e2142.x + (_e2118.x * (_e2142.y + (_e2118.y * _e2142.z)))) * 4i));
                    let _e2154 = (vec3<f32>(1f, 1f, 1f) - _e2124);
                    let _e2161 = ((((((vec3<f32>(_e2142) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2081) * _e2055) * 2f) - _e2055) - _e2054);
                    let _e2167 = (dot((_e2161 * inverseSqrt(max(dot(_e2161, _e2161), 0.0000000001f))), _e2096) + 1f);
                    let _e2170 = (_e2154.x * _e2154.y);
                    let _e2177 = (_e2153 + 3i);
                    let _e2181 = global_3.member[_e2177][1u];
                    let _e2186 = (((_e2170 * _e2154.z) * ((0.25f * (_e2167 * _e2167)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2181).y > 0.5f)));
                    let _e2189 = global_3.member[_e2153];
                    let _e2193 = global_3.member[(_e2153 + 1i)];
                    let _e2197 = global_3.member[(_e2153 + 2i)];
                    let _e2200 = global_3.member[_e2177];
                    let _e2202 = unpack2x16float(_e2189.x);
                    let _e2204 = unpack2x16float(_e2189.y);
                    let _e2206 = unpack2x16float(_e2189.z);
                    let _e2208 = unpack2x16float(_e2189.w);
                    let _e2210 = unpack2x16float(_e2193.x);
                    let _e2212 = unpack2x16float(_e2193.y);
                    let _e2214 = unpack2x16float(_e2193.z);
                    let _e2216 = unpack2x16float(_e2193.w);
                    let _e2218 = unpack2x16float(_e2197.x);
                    let _e2220 = unpack2x16float(_e2197.y);
                    let _e2222 = unpack2x16float(_e2197.z);
                    let _e2224 = unpack2x16float(_e2197.w);
                    let _e2226 = unpack2x16float(_e2200.x);
                    let _e2282 = ((((((((((vec3<f32>(_e2202.x, _e2202.y, _e2204.x) * 0.282095f) + (vec3<f32>(_e2204.y, _e2206.x, _e2206.y) * _e2125)) + (vec3<f32>(_e2208.x, _e2208.y, _e2210.x) * _e2126)) + (vec3<f32>(_e2210.y, _e2212.x, _e2212.y) * _e2127)) + (vec3<f32>(_e2214.x, _e2214.y, _e2216.x) * _e2129)) + (vec3<f32>(_e2216.y, _e2218.x, _e2218.y) * _e2131)) + (vec3<f32>(_e2220.x, _e2220.y, _e2222.x) * _e2135)) + (vec3<f32>(_e2222.y, _e2224.x, _e2224.y) * _e2136)) + (vec3<f32>(_e2226.x, _e2226.y, unpack2x16float(_e2200.y).x) * _e2140)) * _e2186);
                    let _e2288 = min((_e2122 + vec3<i32>(1i, 0i, 0i)), _e2141);
                    let _e2297 = (_e2092 + ((_e2288.x + (_e2118.x * (_e2288.y + (_e2118.y * _e2288.z)))) * 4i));
                    let _e2304 = ((((((vec3<f32>(_e2288) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2081) * _e2055) * 2f) - _e2055) - _e2054);
                    let _e2310 = (dot((_e2304 * inverseSqrt(max(dot(_e2304, _e2304), 0.0000000001f))), _e2096) + 1f);
                    let _e2312 = (_e2124.x * _e2154.y);
                    let _e2318 = (_e2297 + 3i);
                    let _e2322 = global_3.member[_e2318][1u];
                    let _e2327 = (((_e2312 * _e2154.z) * ((0.25f * (_e2310 * _e2310)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2322).y > 0.5f)));
                    let _e2330 = global_3.member[_e2297];
                    let _e2334 = global_3.member[(_e2297 + 1i)];
                    let _e2338 = global_3.member[(_e2297 + 2i)];
                    let _e2341 = global_3.member[_e2318];
                    let _e2343 = unpack2x16float(_e2330.x);
                    let _e2345 = unpack2x16float(_e2330.y);
                    let _e2347 = unpack2x16float(_e2330.z);
                    let _e2349 = unpack2x16float(_e2330.w);
                    let _e2351 = unpack2x16float(_e2334.x);
                    let _e2353 = unpack2x16float(_e2334.y);
                    let _e2355 = unpack2x16float(_e2334.z);
                    let _e2357 = unpack2x16float(_e2334.w);
                    let _e2359 = unpack2x16float(_e2338.x);
                    let _e2361 = unpack2x16float(_e2338.y);
                    let _e2363 = unpack2x16float(_e2338.z);
                    let _e2365 = unpack2x16float(_e2338.w);
                    let _e2367 = unpack2x16float(_e2341.x);
                    let _e2423 = ((((((((((vec3<f32>(_e2343.x, _e2343.y, _e2345.x) * 0.282095f) + (vec3<f32>(_e2345.y, _e2347.x, _e2347.y) * _e2125)) + (vec3<f32>(_e2349.x, _e2349.y, _e2351.x) * _e2126)) + (vec3<f32>(_e2351.y, _e2353.x, _e2353.y) * _e2127)) + (vec3<f32>(_e2355.x, _e2355.y, _e2357.x) * _e2129)) + (vec3<f32>(_e2357.y, _e2359.x, _e2359.y) * _e2131)) + (vec3<f32>(_e2361.x, _e2361.y, _e2363.x) * _e2135)) + (vec3<f32>(_e2363.y, _e2365.x, _e2365.y) * _e2136)) + (vec3<f32>(_e2367.x, _e2367.y, unpack2x16float(_e2341.y).x) * _e2140)) * _e2327);
                    let _e2430 = min((_e2122 + vec3<i32>(0i, 1i, 0i)), _e2141);
                    let _e2439 = (_e2092 + ((_e2430.x + (_e2118.x * (_e2430.y + (_e2118.y * _e2430.z)))) * 4i));
                    let _e2446 = ((((((vec3<f32>(_e2430) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2081) * _e2055) * 2f) - _e2055) - _e2054);
                    let _e2452 = (dot((_e2446 * inverseSqrt(max(dot(_e2446, _e2446), 0.0000000001f))), _e2096) + 1f);
                    let _e2454 = (_e2154.x * _e2124.y);
                    let _e2460 = (_e2439 + 3i);
                    let _e2464 = global_3.member[_e2460][1u];
                    let _e2469 = (((_e2454 * _e2154.z) * ((0.25f * (_e2452 * _e2452)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2464).y > 0.5f)));
                    let _e2472 = global_3.member[_e2439];
                    let _e2476 = global_3.member[(_e2439 + 1i)];
                    let _e2480 = global_3.member[(_e2439 + 2i)];
                    let _e2483 = global_3.member[_e2460];
                    let _e2485 = unpack2x16float(_e2472.x);
                    let _e2487 = unpack2x16float(_e2472.y);
                    let _e2489 = unpack2x16float(_e2472.z);
                    let _e2491 = unpack2x16float(_e2472.w);
                    let _e2493 = unpack2x16float(_e2476.x);
                    let _e2495 = unpack2x16float(_e2476.y);
                    let _e2497 = unpack2x16float(_e2476.z);
                    let _e2499 = unpack2x16float(_e2476.w);
                    let _e2501 = unpack2x16float(_e2480.x);
                    let _e2503 = unpack2x16float(_e2480.y);
                    let _e2505 = unpack2x16float(_e2480.z);
                    let _e2507 = unpack2x16float(_e2480.w);
                    let _e2509 = unpack2x16float(_e2483.x);
                    let _e2565 = ((((((((((vec3<f32>(_e2485.x, _e2485.y, _e2487.x) * 0.282095f) + (vec3<f32>(_e2487.y, _e2489.x, _e2489.y) * _e2125)) + (vec3<f32>(_e2491.x, _e2491.y, _e2493.x) * _e2126)) + (vec3<f32>(_e2493.y, _e2495.x, _e2495.y) * _e2127)) + (vec3<f32>(_e2497.x, _e2497.y, _e2499.x) * _e2129)) + (vec3<f32>(_e2499.y, _e2501.x, _e2501.y) * _e2131)) + (vec3<f32>(_e2503.x, _e2503.y, _e2505.x) * _e2135)) + (vec3<f32>(_e2505.y, _e2507.x, _e2507.y) * _e2136)) + (vec3<f32>(_e2509.x, _e2509.y, unpack2x16float(_e2483.y).x) * _e2140)) * _e2469);
                    let _e2572 = min((_e2122 + vec3<i32>(1i, 1i, 0i)), _e2141);
                    let _e2581 = (_e2092 + ((_e2572.x + (_e2118.x * (_e2572.y + (_e2118.y * _e2572.z)))) * 4i));
                    let _e2588 = ((((((vec3<f32>(_e2572) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2081) * _e2055) * 2f) - _e2055) - _e2054);
                    let _e2594 = (dot((_e2588 * inverseSqrt(max(dot(_e2588, _e2588), 0.0000000001f))), _e2096) + 1f);
                    let _e2595 = (_e2124.x * _e2124.y);
                    let _e2601 = (_e2581 + 3i);
                    let _e2605 = global_3.member[_e2601][1u];
                    let _e2610 = (((_e2595 * _e2154.z) * ((0.25f * (_e2594 * _e2594)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2605).y > 0.5f)));
                    let _e2613 = global_3.member[_e2581];
                    let _e2617 = global_3.member[(_e2581 + 1i)];
                    let _e2621 = global_3.member[(_e2581 + 2i)];
                    let _e2624 = global_3.member[_e2601];
                    let _e2626 = unpack2x16float(_e2613.x);
                    let _e2628 = unpack2x16float(_e2613.y);
                    let _e2630 = unpack2x16float(_e2613.z);
                    let _e2632 = unpack2x16float(_e2613.w);
                    let _e2634 = unpack2x16float(_e2617.x);
                    let _e2636 = unpack2x16float(_e2617.y);
                    let _e2638 = unpack2x16float(_e2617.z);
                    let _e2640 = unpack2x16float(_e2617.w);
                    let _e2642 = unpack2x16float(_e2621.x);
                    let _e2644 = unpack2x16float(_e2621.y);
                    let _e2646 = unpack2x16float(_e2621.z);
                    let _e2648 = unpack2x16float(_e2621.w);
                    let _e2650 = unpack2x16float(_e2624.x);
                    let _e2706 = ((((((((((vec3<f32>(_e2626.x, _e2626.y, _e2628.x) * 0.282095f) + (vec3<f32>(_e2628.y, _e2630.x, _e2630.y) * _e2125)) + (vec3<f32>(_e2632.x, _e2632.y, _e2634.x) * _e2126)) + (vec3<f32>(_e2634.y, _e2636.x, _e2636.y) * _e2127)) + (vec3<f32>(_e2638.x, _e2638.y, _e2640.x) * _e2129)) + (vec3<f32>(_e2640.y, _e2642.x, _e2642.y) * _e2131)) + (vec3<f32>(_e2644.x, _e2644.y, _e2646.x) * _e2135)) + (vec3<f32>(_e2646.y, _e2648.x, _e2648.y) * _e2136)) + (vec3<f32>(_e2650.x, _e2650.y, unpack2x16float(_e2624.y).x) * _e2140)) * _e2610);
                    let _e2713 = min((_e2122 + vec3<i32>(0i, 0i, 1i)), _e2141);
                    let _e2722 = (_e2092 + ((_e2713.x + (_e2118.x * (_e2713.y + (_e2118.y * _e2713.z)))) * 4i));
                    let _e2729 = ((((((vec3<f32>(_e2713) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2081) * _e2055) * 2f) - _e2055) - _e2054);
                    let _e2735 = (dot((_e2729 * inverseSqrt(max(dot(_e2729, _e2729), 0.0000000001f))), _e2096) + 1f);
                    let _e2742 = (_e2722 + 3i);
                    let _e2746 = global_3.member[_e2742][1u];
                    let _e2751 = (((_e2170 * _e2124.z) * ((0.25f * (_e2735 * _e2735)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2746).y > 0.5f)));
                    let _e2754 = global_3.member[_e2722];
                    let _e2758 = global_3.member[(_e2722 + 1i)];
                    let _e2762 = global_3.member[(_e2722 + 2i)];
                    let _e2765 = global_3.member[_e2742];
                    let _e2767 = unpack2x16float(_e2754.x);
                    let _e2769 = unpack2x16float(_e2754.y);
                    let _e2771 = unpack2x16float(_e2754.z);
                    let _e2773 = unpack2x16float(_e2754.w);
                    let _e2775 = unpack2x16float(_e2758.x);
                    let _e2777 = unpack2x16float(_e2758.y);
                    let _e2779 = unpack2x16float(_e2758.z);
                    let _e2781 = unpack2x16float(_e2758.w);
                    let _e2783 = unpack2x16float(_e2762.x);
                    let _e2785 = unpack2x16float(_e2762.y);
                    let _e2787 = unpack2x16float(_e2762.z);
                    let _e2789 = unpack2x16float(_e2762.w);
                    let _e2791 = unpack2x16float(_e2765.x);
                    let _e2847 = ((((((((((vec3<f32>(_e2767.x, _e2767.y, _e2769.x) * 0.282095f) + (vec3<f32>(_e2769.y, _e2771.x, _e2771.y) * _e2125)) + (vec3<f32>(_e2773.x, _e2773.y, _e2775.x) * _e2126)) + (vec3<f32>(_e2775.y, _e2777.x, _e2777.y) * _e2127)) + (vec3<f32>(_e2779.x, _e2779.y, _e2781.x) * _e2129)) + (vec3<f32>(_e2781.y, _e2783.x, _e2783.y) * _e2131)) + (vec3<f32>(_e2785.x, _e2785.y, _e2787.x) * _e2135)) + (vec3<f32>(_e2787.y, _e2789.x, _e2789.y) * _e2136)) + (vec3<f32>(_e2791.x, _e2791.y, unpack2x16float(_e2765.y).x) * _e2140)) * _e2751);
                    let _e2854 = min((_e2122 + vec3<i32>(1i, 0i, 1i)), _e2141);
                    let _e2863 = (_e2092 + ((_e2854.x + (_e2118.x * (_e2854.y + (_e2118.y * _e2854.z)))) * 4i));
                    let _e2870 = ((((((vec3<f32>(_e2854) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2081) * _e2055) * 2f) - _e2055) - _e2054);
                    let _e2876 = (dot((_e2870 * inverseSqrt(max(dot(_e2870, _e2870), 0.0000000001f))), _e2096) + 1f);
                    let _e2882 = (_e2863 + 3i);
                    let _e2886 = global_3.member[_e2882][1u];
                    let _e2891 = (((_e2312 * _e2124.z) * ((0.25f * (_e2876 * _e2876)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2886).y > 0.5f)));
                    let _e2894 = global_3.member[_e2863];
                    let _e2898 = global_3.member[(_e2863 + 1i)];
                    let _e2902 = global_3.member[(_e2863 + 2i)];
                    let _e2905 = global_3.member[_e2882];
                    let _e2907 = unpack2x16float(_e2894.x);
                    let _e2909 = unpack2x16float(_e2894.y);
                    let _e2911 = unpack2x16float(_e2894.z);
                    let _e2913 = unpack2x16float(_e2894.w);
                    let _e2915 = unpack2x16float(_e2898.x);
                    let _e2917 = unpack2x16float(_e2898.y);
                    let _e2919 = unpack2x16float(_e2898.z);
                    let _e2921 = unpack2x16float(_e2898.w);
                    let _e2923 = unpack2x16float(_e2902.x);
                    let _e2925 = unpack2x16float(_e2902.y);
                    let _e2927 = unpack2x16float(_e2902.z);
                    let _e2929 = unpack2x16float(_e2902.w);
                    let _e2931 = unpack2x16float(_e2905.x);
                    let _e2987 = ((((((((((vec3<f32>(_e2907.x, _e2907.y, _e2909.x) * 0.282095f) + (vec3<f32>(_e2909.y, _e2911.x, _e2911.y) * _e2125)) + (vec3<f32>(_e2913.x, _e2913.y, _e2915.x) * _e2126)) + (vec3<f32>(_e2915.y, _e2917.x, _e2917.y) * _e2127)) + (vec3<f32>(_e2919.x, _e2919.y, _e2921.x) * _e2129)) + (vec3<f32>(_e2921.y, _e2923.x, _e2923.y) * _e2131)) + (vec3<f32>(_e2925.x, _e2925.y, _e2927.x) * _e2135)) + (vec3<f32>(_e2927.y, _e2929.x, _e2929.y) * _e2136)) + (vec3<f32>(_e2931.x, _e2931.y, unpack2x16float(_e2905.y).x) * _e2140)) * _e2891);
                    let _e2994 = min((_e2122 + vec3<i32>(0i, 1i, 1i)), _e2141);
                    let _e3003 = (_e2092 + ((_e2994.x + (_e2118.x * (_e2994.y + (_e2118.y * _e2994.z)))) * 4i));
                    let _e3010 = ((((((vec3<f32>(_e2994) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2081) * _e2055) * 2f) - _e2055) - _e2054);
                    let _e3016 = (dot((_e3010 * inverseSqrt(max(dot(_e3010, _e3010), 0.0000000001f))), _e2096) + 1f);
                    let _e3022 = (_e3003 + 3i);
                    let _e3026 = global_3.member[_e3022][1u];
                    let _e3031 = (((_e2454 * _e2124.z) * ((0.25f * (_e3016 * _e3016)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3026).y > 0.5f)));
                    let _e3034 = global_3.member[_e3003];
                    let _e3038 = global_3.member[(_e3003 + 1i)];
                    let _e3042 = global_3.member[(_e3003 + 2i)];
                    let _e3045 = global_3.member[_e3022];
                    let _e3047 = unpack2x16float(_e3034.x);
                    let _e3049 = unpack2x16float(_e3034.y);
                    let _e3051 = unpack2x16float(_e3034.z);
                    let _e3053 = unpack2x16float(_e3034.w);
                    let _e3055 = unpack2x16float(_e3038.x);
                    let _e3057 = unpack2x16float(_e3038.y);
                    let _e3059 = unpack2x16float(_e3038.z);
                    let _e3061 = unpack2x16float(_e3038.w);
                    let _e3063 = unpack2x16float(_e3042.x);
                    let _e3065 = unpack2x16float(_e3042.y);
                    let _e3067 = unpack2x16float(_e3042.z);
                    let _e3069 = unpack2x16float(_e3042.w);
                    let _e3071 = unpack2x16float(_e3045.x);
                    let _e3127 = ((((((((((vec3<f32>(_e3047.x, _e3047.y, _e3049.x) * 0.282095f) + (vec3<f32>(_e3049.y, _e3051.x, _e3051.y) * _e2125)) + (vec3<f32>(_e3053.x, _e3053.y, _e3055.x) * _e2126)) + (vec3<f32>(_e3055.y, _e3057.x, _e3057.y) * _e2127)) + (vec3<f32>(_e3059.x, _e3059.y, _e3061.x) * _e2129)) + (vec3<f32>(_e3061.y, _e3063.x, _e3063.y) * _e2131)) + (vec3<f32>(_e3065.x, _e3065.y, _e3067.x) * _e2135)) + (vec3<f32>(_e3067.y, _e3069.x, _e3069.y) * _e2136)) + (vec3<f32>(_e3071.x, _e3071.y, unpack2x16float(_e3045.y).x) * _e2140)) * _e3031);
                    let _e3134 = min((_e2122 + vec3<i32>(1i, 1i, 1i)), _e2141);
                    let _e3143 = (_e2092 + ((_e3134.x + (_e2118.x * (_e3134.y + (_e2118.y * _e3134.z)))) * 4i));
                    let _e3150 = ((((((vec3<f32>(_e3134) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2081) * _e2055) * 2f) - _e2055) - _e2054);
                    let _e3156 = (dot((_e3150 * inverseSqrt(max(dot(_e3150, _e3150), 0.0000000001f))), _e2096) + 1f);
                    let _e3162 = (_e3143 + 3i);
                    let _e3166 = global_3.member[_e3162][1u];
                    let _e3171 = (((_e2595 * _e2124.z) * ((0.25f * (_e3156 * _e3156)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3166).y > 0.5f)));
                    let _e3174 = global_3.member[_e3143];
                    let _e3178 = global_3.member[(_e3143 + 1i)];
                    let _e3182 = global_3.member[(_e3143 + 2i)];
                    let _e3185 = global_3.member[_e3162];
                    let _e3187 = unpack2x16float(_e3174.x);
                    let _e3189 = unpack2x16float(_e3174.y);
                    let _e3191 = unpack2x16float(_e3174.z);
                    let _e3193 = unpack2x16float(_e3174.w);
                    let _e3195 = unpack2x16float(_e3178.x);
                    let _e3197 = unpack2x16float(_e3178.y);
                    let _e3199 = unpack2x16float(_e3178.z);
                    let _e3201 = unpack2x16float(_e3178.w);
                    let _e3203 = unpack2x16float(_e3182.x);
                    let _e3205 = unpack2x16float(_e3182.y);
                    let _e3207 = unpack2x16float(_e3182.z);
                    let _e3209 = unpack2x16float(_e3182.w);
                    let _e3211 = unpack2x16float(_e3185.x);
                    let _e3267 = ((((((((((vec3<f32>(_e3187.x, _e3187.y, _e3189.x) * 0.282095f) + (vec3<f32>(_e3189.y, _e3191.x, _e3191.y) * _e2125)) + (vec3<f32>(_e3193.x, _e3193.y, _e3195.x) * _e2126)) + (vec3<f32>(_e3195.y, _e3197.x, _e3197.y) * _e2127)) + (vec3<f32>(_e3199.x, _e3199.y, _e3201.x) * _e2129)) + (vec3<f32>(_e3201.y, _e3203.x, _e3203.y) * _e2131)) + (vec3<f32>(_e3205.x, _e3205.y, _e3207.x) * _e2135)) + (vec3<f32>(_e3207.y, _e3209.x, _e3209.y) * _e2136)) + (vec3<f32>(_e3211.x, _e3211.y, unpack2x16float(_e3185.y).x) * _e2140)) * _e3171);
                    let _e3272 = (((((((vec4<f32>(_e2282.x, _e2282.y, _e2282.z, _e2186) + vec4<f32>(_e2423.x, _e2423.y, _e2423.z, _e2327)) + vec4<f32>(_e2565.x, _e2565.y, _e2565.z, _e2469)) + vec4<f32>(_e2706.x, _e2706.y, _e2706.z, _e2610)) + vec4<f32>(_e2847.x, _e2847.y, _e2847.z, _e2751)) + vec4<f32>(_e2987.x, _e2987.y, _e2987.z, _e2891)) + vec4<f32>(_e3127.x, _e3127.y, _e3127.z, _e3031)) + vec4<f32>(_e3267.x, _e3267.y, _e3267.z, _e3171));
                    phi_39864_ = _e2017;
                    if (_e3272.w > 0.00001f) {
                        phi_39864_ = mix(_e2017, ((max(_e3272.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3272.w)) * _e2086.z), vec3(_e2074));
                    }
                    let _e3284 = phi_39864_;
                    phi_39863_ = _e3284;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3286 = phi_39863_;
                    phi_38748_ = _e3286;
                    phi_38747_ = (_e2019 + 1i);
                }
            }
            let _e3289 = local_65;
            phi_38758_ = (_e1938 + ((_e1786 * (_e3289 - _e2010)) * _e1843));
        }
        let _e3295 = phi_38758_;
        let _e3298 = global.member_13[3u];
        phi_38757_ = _e3295;
        if (_e3298 > 0.5f) {
            let _e3301 = global.member_11;
            let _e3306 = global.member_11[3u];
            let _e3308 = global_20;
            let _e3311 = global.member_12;
            let _e3316 = global.member_13;
            let _e3319 = clamp(floor((_e3308.xy * _e3311.xy)), vec2<f32>(0f, 0f), (_e3316.xy - vec2<f32>(1f, 1f)));
            let _e3324 = global.member_12[2u];
            let _e3328 = global.member_12[3u];
            let _e3333 = global.member_13[2u];
            let _e3338 = global.member_13[1u];
            let _e3344 = global.member_13[0u];
            let _e3348 = u32(((((clamp(floor(((log2(max((dot(_e3301.xyz, _e1361) + _e3306), 0.000001f)) * _e3324) + _e3328)), 0f, (_e3333 - 1f)) * _e3338) + _e3319.y) * _e3344) + _e3319.x));
            let _e3355 = global_21.member[(_e3348 >> bitcast<u32>(2i))][(_e3348 & 3u)];
            let _e3356 = (_e3355 & 65535u);
            phi_38759_ = _e3295;
            phi_38755_ = _e3356;
            loop {
                let _e3360 = phi_38759_;
                let _e3362 = phi_38755_;
                local_107 = _e3360;
                if (_e3362 < (_e3356 + (_e3355 >> bitcast<u32>(16i)))) {
                    let _e3365 = (_e3362 / 3u);
                    let _e3372 = global_22.member[(_e3365 >> bitcast<u32>(2i))][(_e3365 & 3u)];
                    let _e3378 = ((_e3372 >> bitcast<u32>(((_e3362 - (_e3365 * 3u)) * 10u))) & 1023u);
                    let _e3381 = global_16.member[_e3378];
                    let _e3383 = (_e3381.xyz - _e1361);
                    let _e3384 = dot(_e3383, _e3383);
                    let _e3386 = (_e3384 * _e3381.w);
                    let _e3389 = clamp((1f - (_e3386 * _e3386)), 0f, 1f);
                    let _e3392 = (_e3383 * inverseSqrt(max(_e3384, 0.00000001f)));
                    let _e3395 = global_18.member[_e3378];
                    let _e3398 = global_19.member[_e3378];
                    let _e3406 = clamp(((dot(-(_e3392), _e3398.xyz) * _e3395.w) + _e3398.w), 0f, 1f);
                    let _e3413 = (_e3395.xyz * ((((_e3389 * _e3389) * _e3406) * _e3406) / max(_e3384, 0.0001f)));
                    phi_39693_ = _e3413;
                    if _e1371 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3417 = global.member_21[2u];
                                let _e3418 = u32(_e3417);
                                if (_e3378 < _e3418) {
                                    let _e3422 = global.member_26[_e3378];
                                    let _e3425 = global.member_15[_e3378];
                                    let _e3434 = (_e3422.z * max((_e3425 * vec4<f32>(_e1361.x, _e1361.y, _e1361.z, 1f)).w, 0f));
                                    let _e3437 = global.member_25[0u];
                                    let _e3443 = global.member_25[1u];
                                    let _e3446 = ((_e1361 + (_e1368 * (_e3434 * _e3437))) + (_e3392 * (_e3434 * _e3443)));
                                    let _e3451 = (_e3425 * vec4<f32>(_e3446.x, _e3446.y, _e3446.z, 1f));
                                    if (_e3451.w <= 0f) {
                                        phi_39642_ = 1f;
                                        break;
                                    }
                                    let _e3456 = (_e3451.xyz / vec3(_e3451.w));
                                    let _e3458 = (_e3456.x < 0f);
                                    phi_12736_ = _e3458;
                                    if !(_e3458) {
                                        phi_12736_ = (_e3456.x > 1f);
                                    }
                                    let _e3462 = phi_12736_;
                                    phi_12743_ = _e3462;
                                    if !(_e3462) {
                                        phi_12743_ = (_e3456.y < 0f);
                                    }
                                    let _e3467 = phi_12743_;
                                    phi_12750_ = _e3467;
                                    if !(_e3467) {
                                        phi_12750_ = (_e3456.y > 1f);
                                    }
                                    let _e3472 = phi_12750_;
                                    phi_12757_ = _e3472;
                                    if !(_e3472) {
                                        phi_12757_ = (_e3456.z > 1f);
                                    }
                                    let _e3477 = phi_12757_;
                                    if _e3477 {
                                        phi_39642_ = 1f;
                                        break;
                                    }
                                    let _e3480 = _e3422.xy;
                                    let _e3482 = global.member_23;
                                    let _e3483 = _e3482.zw;
                                    let _e3485 = global.member_22;
                                    let _e3486 = _e3485.xy;
                                    let _e3487 = (_e3486 * 0.5f);
                                    let _e3489 = (_e3480 + (_e3456.xy * _e3483));
                                    let _e3490 = (_e3480 + _e3487);
                                    let _e3492 = ((_e3480 + _e3483) - _e3487);
                                    let _e3497 = vec4<f32>(_e3490.x, _e3490.y, _e3492.x, _e3492.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3501 = global.member_22[2u];
                                            let _e3502 = i32(_e3501);
                                            if (_e3502 <= 0i) {
                                                let _e3506 = clamp(_e3489, _e3497.xy, _e3497.zw);
                                                let _e3511 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3506.x, _e3506.y, _e3456.z).xy, _e3456.z);
                                                phi_39641_ = _e3511;
                                                break;
                                            }
                                            let _e3513 = ((_e3489 / _e3486) + vec2<f32>(0.5f, 0.5f));
                                            let _e3514 = floor(_e3513);
                                            let _e3515 = (_e3513 - _e3514);
                                            let _e3517 = (_e3502 == 1i);
                                            if _e3517 {
                                                let _e3518 = (_e3515 * 2f);
                                                local_39[0i] = (vec2<f32>(3f, 3f) - _e3518);
                                                local_39[1i] = (vec2<f32>(1f, 1f) + _e3518);
                                                let _e3524 = local_39[0i];
                                                local_40[0i] = (((vec2<f32>(2f, 2f) - _e3515) / _e3524) - vec2<f32>(1f, 1f));
                                                let _e3528 = local_39[1i];
                                                local_40[1i] = ((_e3515 / _e3528) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e3532 = (_e3515 * 3f);
                                                local_39[0i] = (vec2<f32>(4f, 4f) - _e3532);
                                                local_39[1i] = vec2<f32>(7f, 7f);
                                                local_39[2i] = (vec2<f32>(1f, 1f) + _e3532);
                                                let _e3540 = local_39[0i];
                                                local_40[0i] = (((vec2<f32>(3f, 3f) - (_e3515 * 2f)) / _e3540) - vec2<f32>(2f, 2f));
                                                let _e3545 = local_39[1i];
                                                local_40[1i] = ((vec2<f32>(3f, 3f) + _e3515) / _e3545);
                                                let _e3548 = local_39[2i];
                                                local_40[2i] = ((_e3515 / _e3548) + vec2<f32>(2f, 2f));
                                            }
                                            let _e3553 = select(3i, 2i, _e3517);
                                            phi_39634_ = 0f;
                                            phi_39631_ = 0i;
                                            loop {
                                                let _e3555 = phi_39634_;
                                                let _e3557 = phi_39631_;
                                                local_66 = _e3555;
                                                if (_e3557 < _e3553) {
                                                    phi_39640_ = _e3555;
                                                    phi_39637_ = 0i;
                                                    loop {
                                                        let _e3560 = phi_39640_;
                                                        let _e3562 = phi_39637_;
                                                        local_105 = _e3560;
                                                        if (_e3562 < _e3553) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3566 = local_40[_e3562][0u];
                                                            let _e3569 = local_40[_e3557][1u];
                                                            let _e3575 = clamp((_e3486 * ((_e3514 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3566, _e3569))), _e3497.xy, _e3497.zw);
                                                            let _e3578 = local_39[_e3562][0u];
                                                            let _e3581 = local_39[_e3557][1u];
                                                            let _e3587 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3575.x, _e3575.y, _e3456.z).xy, _e3456.z);
                                                            phi_39640_ = (_e3560 + ((_e3578 * _e3581) * _e3587));
                                                            phi_39637_ = (_e3562 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e13846 = local_105;
                                                    phi_39634_ = _e13846;
                                                    phi_39631_ = (_e3557 + 1i);
                                                }
                                            }
                                            let _e3593 = local_66;
                                            phi_39641_ = (_e3593 * select(0.0069444445f, 0.0625f, _e3517));
                                            break;
                                        }
                                    }
                                    let _e3596 = phi_39641_;
                                    phi_39642_ = _e3596;
                                    break;
                                }
                                let _e3597 = (_e3378 - _e3418);
                                let _e3600 = global.member_21[3u];
                                if (_e3597 >= u32(_e3600)) {
                                    phi_39642_ = 1f;
                                    break;
                                }
                                let _e3605 = global.member_27[_e3597];
                                let _e3608 = global.member_28[_e3597];
                                let _e3610 = _e3605.xyz;
                                let _e3613 = (_e3605.w * length((_e1361 - _e3610)));
                                let _e3616 = global.member_25[0u];
                                let _e3622 = global.member_25[1u];
                                let _e3626 = (((_e1361 + (_e1368 * (_e3613 * _e3616))) + (_e3392 * (_e3613 * _e3622))) - _e3610);
                                let _e3627 = abs(_e3626);
                                let _e3630 = (_e3627.x >= _e3627.y);
                                phi_12827_ = _e3630;
                                if _e3630 {
                                    phi_12827_ = (_e3627.x >= _e3627.z);
                                }
                                let _e3634 = phi_12827_;
                                if _e3634 {
                                    phi_39618_ = select(1i, 0i, (_e3626.x > 0f));
                                    phi_39616_ = _e3627.x;
                                } else {
                                    let _e3639 = (_e3627.y >= _e3627.z);
                                    if _e3639 {
                                        phi_39619_ = select(3i, 2i, (_e3626.y > 0f));
                                    } else {
                                        phi_39619_ = select(5i, 4i, (_e3626.z > 0f));
                                    }
                                    let _e3647 = phi_39619_;
                                    phi_39618_ = _e3647;
                                    phi_39616_ = select(_e3627.z, _e3627.y, _e3639);
                                }
                                let _e3650 = phi_39618_;
                                let _e3652 = phi_39616_;
                                if (_e3652 <= 0f) {
                                    phi_39642_ = 1f;
                                    break;
                                }
                                local_41 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3655 = local_41[_e3650];
                                local_42 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3658 = local_42[_e3650];
                                let _e3663 = global.member_24[2u];
                                let _e3666 = (vec2<f32>(dot(_e3626, _e3655), dot(_e3626, _e3658)) / vec2((_e3652 * _e3663)));
                                let _e3670 = (_e3608.z + (_e3608.w / _e3652));
                                if (_e3670 > 1f) {
                                    phi_39642_ = 1f;
                                    break;
                                }
                                let _e3685 = global.member_24;
                                let _e3686 = _e3685.xy;
                                let _e3688 = (_e3608.xy + (vec2<f32>(f32((_e3650 - (i32(floor((f32(_e3650) / f32(3i)))) * 3i))), f32((_e3650 / 3i))) * _e3686));
                                let _e3697 = global.member_22;
                                let _e3698 = _e3697.xy;
                                let _e3699 = (_e3698 * 0.5f);
                                let _e3701 = (_e3688 + (vec2<f32>((0.5f + (0.5f * _e3666.x)), (0.5f - (0.5f * _e3666.y))) * _e3686));
                                let _e3702 = (_e3688 + _e3699);
                                let _e3704 = ((_e3688 + _e3686) - _e3699);
                                let _e3709 = vec4<f32>(_e3702.x, _e3702.y, _e3704.x, _e3704.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3713 = global.member_22[2u];
                                        let _e3714 = i32(_e3713);
                                        if (_e3714 <= 0i) {
                                            let _e3718 = clamp(_e3701, _e3709.xy, _e3709.zw);
                                            let _e3723 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3718.x, _e3718.y, _e3670).xy, _e3670);
                                            phi_39630_ = _e3723;
                                            break;
                                        }
                                        let _e3725 = ((_e3701 / _e3698) + vec2<f32>(0.5f, 0.5f));
                                        let _e3726 = floor(_e3725);
                                        let _e3727 = (_e3725 - _e3726);
                                        let _e3729 = (_e3714 == 1i);
                                        if _e3729 {
                                            let _e3730 = (_e3727 * 2f);
                                            local_37[0i] = (vec2<f32>(3f, 3f) - _e3730);
                                            local_37[1i] = (vec2<f32>(1f, 1f) + _e3730);
                                            let _e3736 = local_37[0i];
                                            local_38[0i] = (((vec2<f32>(2f, 2f) - _e3727) / _e3736) - vec2<f32>(1f, 1f));
                                            let _e3740 = local_37[1i];
                                            local_38[1i] = ((_e3727 / _e3740) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e3744 = (_e3727 * 3f);
                                            local_37[0i] = (vec2<f32>(4f, 4f) - _e3744);
                                            local_37[1i] = vec2<f32>(7f, 7f);
                                            local_37[2i] = (vec2<f32>(1f, 1f) + _e3744);
                                            let _e3752 = local_37[0i];
                                            local_38[0i] = (((vec2<f32>(3f, 3f) - (_e3727 * 2f)) / _e3752) - vec2<f32>(2f, 2f));
                                            let _e3757 = local_37[1i];
                                            local_38[1i] = ((vec2<f32>(3f, 3f) + _e3727) / _e3757);
                                            let _e3760 = local_37[2i];
                                            local_38[2i] = ((_e3727 / _e3760) + vec2<f32>(2f, 2f));
                                        }
                                        let _e3765 = select(3i, 2i, _e3729);
                                        phi_39623_ = 0f;
                                        phi_39620_ = 0i;
                                        loop {
                                            let _e3767 = phi_39623_;
                                            let _e3769 = phi_39620_;
                                            local_67 = _e3767;
                                            if (_e3769 < _e3765) {
                                                phi_39629_ = _e3767;
                                                phi_39626_ = 0i;
                                                loop {
                                                    let _e3772 = phi_39629_;
                                                    let _e3774 = phi_39626_;
                                                    local_106 = _e3772;
                                                    if (_e3774 < _e3765) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3778 = local_38[_e3774][0u];
                                                        let _e3781 = local_38[_e3769][1u];
                                                        let _e3787 = clamp((_e3698 * ((_e3726 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3778, _e3781))), _e3709.xy, _e3709.zw);
                                                        let _e3790 = local_37[_e3774][0u];
                                                        let _e3793 = local_37[_e3769][1u];
                                                        let _e3799 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3787.x, _e3787.y, _e3670).xy, _e3670);
                                                        phi_39629_ = (_e3772 + ((_e3790 * _e3793) * _e3799));
                                                        phi_39626_ = (_e3774 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e13858 = local_106;
                                                phi_39623_ = _e13858;
                                                phi_39620_ = (_e3769 + 1i);
                                            }
                                        }
                                        let _e3805 = local_67;
                                        phi_39630_ = (_e3805 * select(0.0069444445f, 0.0625f, _e3729));
                                        break;
                                    }
                                }
                                let _e3808 = phi_39630_;
                                phi_39642_ = _e3808;
                                break;
                            }
                        }
                        let _e3810 = phi_39642_;
                        phi_39693_ = (_e3413 * _e3810);
                    }
                    let _e3813 = phi_39693_;
                    let _e3814 = dot(_e1353, _e3392);
                    local_104 = (_e3360 + (((_e1786 * max(_e3814, 0f)) * _e3813) + (_e3813 * ((pow(max(dot(_e1353, normalize((_e3392 + _e1363))), 0f), _e1852) * _e1856) * step(0f, _e3814)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e13838 = local_104;
                    phi_38759_ = _e13838;
                    phi_38755_ = (_e3362 + bitcast<u32>(1i));
                }
            }
            let _e13868 = local_107;
            phi_38757_ = _e13868;
        }
        let _e3832 = phi_38757_;
        phi_39334_ = vec3<f32>(0f, 0f, 0f);
        phi_38756_ = _e3832;
    } else {
        if _e439 {
            phi_37555_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e589.x > 0f) {
                let _e3837 = textureSampleGrad(global_30, global_5, _e587, _e585.xy, _e585.zw);
                phi_37555_ = (_e3837 * _e589.x);
            }
            let _e3840 = phi_37555_;
            phi_37569_ = _e3840;
            if (_e589.y > 0f) {
                let _e3845 = textureSampleGrad(global_30, global_5, _e583, _e581.xy, _e581.zw);
                phi_37569_ = (_e3840 + (_e3845 * _e589.y));
            }
            let _e3849 = phi_37569_;
            phi_37570_ = _e3849;
            if (_e589.z > 0f) {
                let _e3854 = textureSampleGrad(global_30, global_5, _e579, _e577.xy, _e577.zw);
                phi_37570_ = (_e3849 + (_e3854 * _e589.z));
            }
            let _e3858 = phi_37570_;
            phi_37571_ = _e3858;
        } else {
            let _e3859 = textureSample(global_30, global_5, _e435);
            phi_37571_ = _e3859;
        }
        let _e3861 = phi_37571_;
        let _e3864 = global_8.member_4[0u];
        let _e3867 = clamp((_e3864 * _e3861.z), 0f, 1f);
        let _e3870 = global_8.member_4[1u];
        let _e3873 = clamp((_e3870 * _e3861.y), 0.045f, 1f);
        phi_37740_ = _e3867;
        phi_37739_ = _e3873;
        if (_e1030 > 0f) {
            phi_37740_ = mix(_e3867, _e1028.y, _e1030);
            phi_37739_ = mix(_e3873, max(_e1028.x, 0.045f), _e1030);
        }
        let _e3881 = phi_37740_;
        let _e3883 = phi_37739_;
        let _e3886 = global_23.member_1[2u];
        if (_e3886 > 0.5f) {
            let _e3889 = ((_e421 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e3890 = length(_e3889);
            let _e3893 = global_23.member_4[3u];
            let _e3896 = global_23.member_5[3u];
            let _e3897 = (_e3890 > 1f);
            if _e3897 {
                phi_38396_ = (_e3889 / vec2(_e3890));
            } else {
                phi_38396_ = _e3889;
            }
            let _e3901 = phi_38396_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e3905 = asin(min(length(_e3901), 1f));
                    let _e3907 = asin(clamp(_e3893, 0.05f, 0.95f));
                    let _e3909 = min((_e3905 / _e3907), 1f);
                    let _e3911 = (1f - (_e3909 * _e3909));
                    let _e3917 = atan2(_e3901.y, (_e3901.x + 0.000000001f));
                    let _e3918 = sin(_e3905);
                    let _e3919 = cos(_e3917);
                    let _e3921 = sin(_e3917);
                    let _e3923 = cos(_e3905);
                    let _e3924 = vec3<f32>((_e3918 * _e3919), (_e3918 * _e3921), _e3923);
                    let _e3925 = (1f + ((0.08f * _e3911) * _e3911));
                    let _e3926 = (_e3924 * _e3925);
                    local_68 = _e3926;
                    local_69 = _e3926;
                    local_70 = _e3926;
                    local_71 = _e3926;
                    if (_e3905 >= _e3907) {
                        phi_38397_ = _e3924;
                        break;
                    }
                    phi_38397_ = normalize((_e3924 + ((vec3<f32>((_e3923 * _e3919), (_e3923 * _e3921), -(_e3918)) * (((0.32f * _e3909) * _e3911) / _e3907)) / vec3(_e3925))));
                    break;
                }
            }
            let _e3941 = phi_38397_;
            phi_38398_ = _e3941;
            if _e3897 {
                phi_38398_ = vec3<f32>(_e3941.x, _e3941.y, -(_e3941.z));
            }
            let _e3948 = phi_38398_;
            let _e3949 = global_10;
            let _e3950 = _e3949.xyz;
            if (dot(_e3950, _e3950) < 0.000000000001f) {
                let _e3955 = normalize((cross(_e1368, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_38403_ = _e1368;
                phi_38402_ = _e3955;
                phi_38401_ = cross(_e3955, _e1368);
            } else {
                let _e3957 = normalize(_e3950);
                let _e3960 = (_e1368 - (_e3957 * _e3948.x));
                let _e3961 = length(_e3960);
                let _e3962 = _e3948.yz;
                let _e3966 = (_e3962 / vec2(max(length(_e3962), 0.000001f)));
                if (_e3961 > 0.000001f) {
                    phi_38399_ = (_e3960 / vec3(_e3961));
                } else {
                    phi_38399_ = _e1368;
                }
                let _e3971 = phi_38399_;
                let _e3972 = cross(_e3957, _e3971);
                phi_38403_ = ((_e3971 * _e3966.y) + (_e3972 * _e3966.x));
                phi_38402_ = ((_e3971 * _e3966.x) - (_e3972 * _e3966.y));
                phi_38401_ = _e3957;
            }
            let _e3982 = phi_38403_;
            let _e3984 = phi_38402_;
            let _e3986 = phi_38401_;
            let _e3993 = global_23.member_6[2u];
            let _e3994 = (1.08f - _e3993);
            let _e3995 = (_e3890 < 1f);
            phi_13637_ = _e3995;
            if _e3995 {
                let _e3997 = local_68;
                phi_13637_ = (_e3997.z > _e3994);
            }
            let _e4001 = phi_13637_;
            if _e4001 {
                let _e4003 = refract(-(vec3<f32>(dot(_e1363, _e3986), dot(_e1363, _e3984), dot(_e1363, _e3982))), _e3948, 0.74850297f);
                phi_38407_ = _e3889;
                if (_e4003.z < -0.001f) {
                    let _e4007 = local_69;
                    let _e4013 = local_71;
                    phi_38407_ = (_e4007.xy + (_e4003.xy * ((_e3994 - _e4013.z) / _e4003.z)));
                }
                let _e4020 = phi_38407_;
                let _e4023 = length(_e4020);
                let _e4024 = smoothstep((_e3893 - 0.035f), (_e3893 + 0.015f), _e4023);
                let _e4026 = global_23.member_4;
                let _e4027 = _e4026.xyz;
                let _e4028 = (_e4023 / _e3893);
                let _e4032 = atan2(_e4020.y, (_e4020.x + 0.000000001f));
                let _e4035 = vec2<f32>(cos(_e4032), sin(_e4032));
                let _e4036 = (_e4035 * 26f);
                let _e4040 = vec3<f32>(_e4036.x, _e4036.y, (_e4028 * 2.2f));
                let _e4041 = floor(_e4040);
                let _e4042 = (_e4040 - _e4041);
                let _e4046 = ((_e4042 * _e4042) * (vec3<f32>(3f, 3f, 3f) - (_e4042 * 2f)));
                let _e4048 = bitcast<vec3<u32>>(vec3<i32>(_e4041));
                let _e4057 = ((((_e4048.x * 1597334677u) ^ (_e4048.y * 3812015801u)) ^ (_e4048.z * 2798796415u)) * 1597334677u);
                let _e4066 = bitcast<vec3<u32>>(vec3<i32>((_e4041 + vec3<f32>(1f, 0f, 0f))));
                let _e4075 = ((((_e4066.x * 1597334677u) ^ (_e4066.y * 3812015801u)) ^ (_e4066.z * 2798796415u)) * 1597334677u);
                let _e4086 = bitcast<vec3<u32>>(vec3<i32>((_e4041 + vec3<f32>(0f, 1f, 0f))));
                let _e4095 = ((((_e4086.x * 1597334677u) ^ (_e4086.y * 3812015801u)) ^ (_e4086.z * 2798796415u)) * 1597334677u);
                let _e4104 = bitcast<vec3<u32>>(vec3<i32>((_e4041 + vec3<f32>(1f, 1f, 0f))));
                let _e4113 = ((((_e4104.x * 1597334677u) ^ (_e4104.y * 3812015801u)) ^ (_e4104.z * 2798796415u)) * 1597334677u);
                let _e4125 = bitcast<vec3<u32>>(vec3<i32>((_e4041 + vec3<f32>(0f, 0f, 1f))));
                let _e4134 = ((((_e4125.x * 1597334677u) ^ (_e4125.y * 3812015801u)) ^ (_e4125.z * 2798796415u)) * 1597334677u);
                let _e4143 = bitcast<vec3<u32>>(vec3<i32>((_e4041 + vec3<f32>(1f, 0f, 1f))));
                let _e4152 = ((((_e4143.x * 1597334677u) ^ (_e4143.y * 3812015801u)) ^ (_e4143.z * 2798796415u)) * 1597334677u);
                let _e4162 = bitcast<vec3<u32>>(vec3<i32>((_e4041 + vec3<f32>(0f, 1f, 1f))));
                let _e4171 = ((((_e4162.x * 1597334677u) ^ (_e4162.y * 3812015801u)) ^ (_e4162.z * 2798796415u)) * 1597334677u);
                let _e4180 = bitcast<vec3<u32>>(vec3<i32>((_e4041 + vec3<f32>(1f, 1f, 1f))));
                let _e4189 = ((((_e4180.x * 1597334677u) ^ (_e4180.y * 3812015801u)) ^ (_e4180.z * 2798796415u)) * 1597334677u);
                let _e4201 = (_e4035 * 61f);
                let _e4206 = vec3<f32>(_e4201.x, _e4201.y, ((_e4028 * 4f) + 7f));
                let _e4207 = floor(_e4206);
                let _e4208 = (_e4206 - _e4207);
                let _e4212 = ((_e4208 * _e4208) * (vec3<f32>(3f, 3f, 3f) - (_e4208 * 2f)));
                let _e4214 = bitcast<vec3<u32>>(vec3<i32>(_e4207));
                let _e4223 = ((((_e4214.x * 1597334677u) ^ (_e4214.y * 3812015801u)) ^ (_e4214.z * 2798796415u)) * 1597334677u);
                let _e4232 = bitcast<vec3<u32>>(vec3<i32>((_e4207 + vec3<f32>(1f, 0f, 0f))));
                let _e4241 = ((((_e4232.x * 1597334677u) ^ (_e4232.y * 3812015801u)) ^ (_e4232.z * 2798796415u)) * 1597334677u);
                let _e4252 = bitcast<vec3<u32>>(vec3<i32>((_e4207 + vec3<f32>(0f, 1f, 0f))));
                let _e4261 = ((((_e4252.x * 1597334677u) ^ (_e4252.y * 3812015801u)) ^ (_e4252.z * 2798796415u)) * 1597334677u);
                let _e4270 = bitcast<vec3<u32>>(vec3<i32>((_e4207 + vec3<f32>(1f, 1f, 0f))));
                let _e4279 = ((((_e4270.x * 1597334677u) ^ (_e4270.y * 3812015801u)) ^ (_e4270.z * 2798796415u)) * 1597334677u);
                let _e4291 = bitcast<vec3<u32>>(vec3<i32>((_e4207 + vec3<f32>(0f, 0f, 1f))));
                let _e4300 = ((((_e4291.x * 1597334677u) ^ (_e4291.y * 3812015801u)) ^ (_e4291.z * 2798796415u)) * 1597334677u);
                let _e4309 = bitcast<vec3<u32>>(vec3<i32>((_e4207 + vec3<f32>(1f, 0f, 1f))));
                let _e4318 = ((((_e4309.x * 1597334677u) ^ (_e4309.y * 3812015801u)) ^ (_e4309.z * 2798796415u)) * 1597334677u);
                let _e4328 = bitcast<vec3<u32>>(vec3<i32>((_e4207 + vec3<f32>(0f, 1f, 1f))));
                let _e4337 = ((((_e4328.x * 1597334677u) ^ (_e4328.y * 3812015801u)) ^ (_e4328.z * 2798796415u)) * 1597334677u);
                let _e4346 = bitcast<vec3<u32>>(vec3<i32>((_e4207 + vec3<f32>(1f, 1f, 1f))));
                let _e4355 = ((((_e4346.x * 1597334677u) ^ (_e4346.y * 3812015801u)) ^ (_e4346.z * 2798796415u)) * 1597334677u);
                let _e4368 = (_e4035 * 9f);
                let _e4373 = vec3<f32>(_e4368.x, _e4368.y, ((_e4028 * 7f) + 3f));
                let _e4374 = floor(_e4373);
                let _e4375 = (_e4373 - _e4374);
                let _e4379 = ((_e4375 * _e4375) * (vec3<f32>(3f, 3f, 3f) - (_e4375 * 2f)));
                let _e4381 = bitcast<vec3<u32>>(vec3<i32>(_e4374));
                let _e4390 = ((((_e4381.x * 1597334677u) ^ (_e4381.y * 3812015801u)) ^ (_e4381.z * 2798796415u)) * 1597334677u);
                let _e4399 = bitcast<vec3<u32>>(vec3<i32>((_e4374 + vec3<f32>(1f, 0f, 0f))));
                let _e4408 = ((((_e4399.x * 1597334677u) ^ (_e4399.y * 3812015801u)) ^ (_e4399.z * 2798796415u)) * 1597334677u);
                let _e4419 = bitcast<vec3<u32>>(vec3<i32>((_e4374 + vec3<f32>(0f, 1f, 0f))));
                let _e4428 = ((((_e4419.x * 1597334677u) ^ (_e4419.y * 3812015801u)) ^ (_e4419.z * 2798796415u)) * 1597334677u);
                let _e4437 = bitcast<vec3<u32>>(vec3<i32>((_e4374 + vec3<f32>(1f, 1f, 0f))));
                let _e4446 = ((((_e4437.x * 1597334677u) ^ (_e4437.y * 3812015801u)) ^ (_e4437.z * 2798796415u)) * 1597334677u);
                let _e4458 = bitcast<vec3<u32>>(vec3<i32>((_e4374 + vec3<f32>(0f, 0f, 1f))));
                let _e4467 = ((((_e4458.x * 1597334677u) ^ (_e4458.y * 3812015801u)) ^ (_e4458.z * 2798796415u)) * 1597334677u);
                let _e4476 = bitcast<vec3<u32>>(vec3<i32>((_e4374 + vec3<f32>(1f, 0f, 1f))));
                let _e4485 = ((((_e4476.x * 1597334677u) ^ (_e4476.y * 3812015801u)) ^ (_e4476.z * 2798796415u)) * 1597334677u);
                let _e4495 = bitcast<vec3<u32>>(vec3<i32>((_e4374 + vec3<f32>(0f, 1f, 1f))));
                let _e4504 = ((((_e4495.x * 1597334677u) ^ (_e4495.y * 3812015801u)) ^ (_e4495.z * 2798796415u)) * 1597334677u);
                let _e4513 = bitcast<vec3<u32>>(vec3<i32>((_e4374 + vec3<f32>(1f, 1f, 1f))));
                let _e4522 = ((((_e4513.x * 1597334677u) ^ (_e4513.y * 3812015801u)) ^ (_e4513.z * 2798796415u)) * 1597334677u);
                let _e4552 = global_23.member_6[0u];
                let _e4564 = global_23.member_5;
                let _e4572 = (_e3889 / vec2(max(_e3890, 0.0001f)));
                let _e4573 = (_e4572 * 6f);
                let _e4578 = vec3<f32>(_e4573.x, _e4573.y, ((_e3890 * 2.2f) + 1.7f));
                let _e4579 = floor(_e4578);
                let _e4580 = (_e4578 - _e4579);
                let _e4584 = ((_e4580 * _e4580) * (vec3<f32>(3f, 3f, 3f) - (_e4580 * 2f)));
                let _e4586 = bitcast<vec3<u32>>(vec3<i32>(_e4579));
                let _e4595 = ((((_e4586.x * 1597334677u) ^ (_e4586.y * 3812015801u)) ^ (_e4586.z * 2798796415u)) * 1597334677u);
                let _e4604 = bitcast<vec3<u32>>(vec3<i32>((_e4579 + vec3<f32>(1f, 0f, 0f))));
                let _e4613 = ((((_e4604.x * 1597334677u) ^ (_e4604.y * 3812015801u)) ^ (_e4604.z * 2798796415u)) * 1597334677u);
                let _e4624 = bitcast<vec3<u32>>(vec3<i32>((_e4579 + vec3<f32>(0f, 1f, 0f))));
                let _e4633 = ((((_e4624.x * 1597334677u) ^ (_e4624.y * 3812015801u)) ^ (_e4624.z * 2798796415u)) * 1597334677u);
                let _e4642 = bitcast<vec3<u32>>(vec3<i32>((_e4579 + vec3<f32>(1f, 1f, 0f))));
                let _e4651 = ((((_e4642.x * 1597334677u) ^ (_e4642.y * 3812015801u)) ^ (_e4642.z * 2798796415u)) * 1597334677u);
                let _e4663 = bitcast<vec3<u32>>(vec3<i32>((_e4579 + vec3<f32>(0f, 0f, 1f))));
                let _e4672 = ((((_e4663.x * 1597334677u) ^ (_e4663.y * 3812015801u)) ^ (_e4663.z * 2798796415u)) * 1597334677u);
                let _e4681 = bitcast<vec3<u32>>(vec3<i32>((_e4579 + vec3<f32>(1f, 0f, 1f))));
                let _e4690 = ((((_e4681.x * 1597334677u) ^ (_e4681.y * 3812015801u)) ^ (_e4681.z * 2798796415u)) * 1597334677u);
                let _e4700 = bitcast<vec3<u32>>(vec3<i32>((_e4579 + vec3<f32>(0f, 1f, 1f))));
                let _e4709 = ((((_e4700.x * 1597334677u) ^ (_e4700.y * 3812015801u)) ^ (_e4700.z * 2798796415u)) * 1597334677u);
                let _e4718 = bitcast<vec3<u32>>(vec3<i32>((_e4579 + vec3<f32>(1f, 1f, 1f))));
                let _e4727 = ((((_e4718.x * 1597334677u) ^ (_e4718.y * 3812015801u)) ^ (_e4718.z * 2798796415u)) * 1597334677u);
                let _e4738 = (_e4572 * 15f);
                let _e4743 = vec3<f32>(_e4738.x, _e4738.y, ((_e3890 * 5f) + 9.3f));
                let _e4744 = floor(_e4743);
                let _e4745 = (_e4743 - _e4744);
                let _e4749 = ((_e4745 * _e4745) * (vec3<f32>(3f, 3f, 3f) - (_e4745 * 2f)));
                let _e4751 = bitcast<vec3<u32>>(vec3<i32>(_e4744));
                let _e4760 = ((((_e4751.x * 1597334677u) ^ (_e4751.y * 3812015801u)) ^ (_e4751.z * 2798796415u)) * 1597334677u);
                let _e4769 = bitcast<vec3<u32>>(vec3<i32>((_e4744 + vec3<f32>(1f, 0f, 0f))));
                let _e4778 = ((((_e4769.x * 1597334677u) ^ (_e4769.y * 3812015801u)) ^ (_e4769.z * 2798796415u)) * 1597334677u);
                let _e4789 = bitcast<vec3<u32>>(vec3<i32>((_e4744 + vec3<f32>(0f, 1f, 0f))));
                let _e4798 = ((((_e4789.x * 1597334677u) ^ (_e4789.y * 3812015801u)) ^ (_e4789.z * 2798796415u)) * 1597334677u);
                let _e4807 = bitcast<vec3<u32>>(vec3<i32>((_e4744 + vec3<f32>(1f, 1f, 0f))));
                let _e4816 = ((((_e4807.x * 1597334677u) ^ (_e4807.y * 3812015801u)) ^ (_e4807.z * 2798796415u)) * 1597334677u);
                let _e4828 = bitcast<vec3<u32>>(vec3<i32>((_e4744 + vec3<f32>(0f, 0f, 1f))));
                let _e4837 = ((((_e4828.x * 1597334677u) ^ (_e4828.y * 3812015801u)) ^ (_e4828.z * 2798796415u)) * 1597334677u);
                let _e4846 = bitcast<vec3<u32>>(vec3<i32>((_e4744 + vec3<f32>(1f, 0f, 1f))));
                let _e4855 = ((((_e4846.x * 1597334677u) ^ (_e4846.y * 3812015801u)) ^ (_e4846.z * 2798796415u)) * 1597334677u);
                let _e4865 = bitcast<vec3<u32>>(vec3<i32>((_e4744 + vec3<f32>(0f, 1f, 1f))));
                let _e4874 = ((((_e4865.x * 1597334677u) ^ (_e4865.y * 3812015801u)) ^ (_e4865.z * 2798796415u)) * 1597334677u);
                let _e4883 = bitcast<vec3<u32>>(vec3<i32>((_e4744 + vec3<f32>(1f, 1f, 1f))));
                let _e4892 = ((((_e4883.x * 1597334677u) ^ (_e4883.y * 3812015801u)) ^ (_e4883.z * 2798796415u)) * 1597334677u);
                let _e4922 = global_23.member_6[1u];
                phi_38414_ = _e4024;
                phi_38412_ = (1f - _e4024);
                phi_38408_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e4027 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e4057 ^ (_e4057 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4075 ^ (_e4075 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4046.x), mix((f32(((_e4095 ^ (_e4095 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4113 ^ (_e4113 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4046.x), _e4046.y), mix(mix((f32(((_e4134 ^ (_e4134 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4152 ^ (_e4152 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4046.x), mix((f32(((_e4171 ^ (_e4171 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4189 ^ (_e4189 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4046.x), _e4046.y), _e4046.z) * 0.65f) + (mix(mix(mix((f32(((_e4223 ^ (_e4223 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4241 ^ (_e4241 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4212.x), mix((f32(((_e4261 ^ (_e4261 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4279 ^ (_e4279 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4212.x), _e4212.y), mix(mix((f32(((_e4300 ^ (_e4300 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4318 ^ (_e4318 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4212.x), mix((f32(((_e4337 ^ (_e4337 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4355 ^ (_e4355 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4212.x), _e4212.y), _e4212.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e4390 ^ (_e4390 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4408 ^ (_e4408 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4379.x), mix((f32(((_e4428 ^ (_e4428 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4446 ^ (_e4446 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4379.x), _e4379.y), mix(mix((f32(((_e4467 ^ (_e4467 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4485 ^ (_e4485 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4379.x), mix((f32(((_e4504 ^ (_e4504 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4522 ^ (_e4522 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4379.x), _e4379.y), _e4379.z)))), ((_e4027 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e4028 - (_e3896 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e4552 * 0.85f) * smoothstep(0.72f, 1f, _e4028)))), vec3(smoothstep((_e3896 - 0.025f), (_e3896 + 0.025f), _e4028))), (mix((_e4564.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e3890)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e4595 ^ (_e4595 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4613 ^ (_e4613 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4584.x), mix((f32(((_e4633 ^ (_e4633 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4651 ^ (_e4651 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4584.x), _e4584.y), mix(mix((f32(((_e4672 ^ (_e4672 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4690 ^ (_e4690 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4584.x), mix((f32(((_e4709 ^ (_e4709 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4727 ^ (_e4727 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4584.x), _e4584.y), _e4584.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e4760 ^ (_e4760 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4778 ^ (_e4778 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4749.x), mix((f32(((_e4798 ^ (_e4798 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4816 ^ (_e4816 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4749.x), _e4749.y), mix(mix((f32(((_e4837 ^ (_e4837 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4855 ^ (_e4855 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4749.x), mix((f32(((_e4874 ^ (_e4874 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4892 ^ (_e4892 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4749.x), _e4749.y), _e4749.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e3890))) * smoothstep((_e3893 + 0.08f), 0.95f, _e3890)) * _e4922) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e4552))), vec3(_e4024));
            } else {
                let _e4935 = global_23.member_5;
                let _e4943 = (_e3889 / vec2(max(_e3890, 0.0001f)));
                let _e4944 = (_e4943 * 6f);
                let _e4949 = vec3<f32>(_e4944.x, _e4944.y, ((_e3890 * 2.2f) + 1.7f));
                let _e4950 = floor(_e4949);
                let _e4951 = (_e4949 - _e4950);
                let _e4955 = ((_e4951 * _e4951) * (vec3<f32>(3f, 3f, 3f) - (_e4951 * 2f)));
                let _e4957 = bitcast<vec3<u32>>(vec3<i32>(_e4950));
                let _e4966 = ((((_e4957.x * 1597334677u) ^ (_e4957.y * 3812015801u)) ^ (_e4957.z * 2798796415u)) * 1597334677u);
                let _e4975 = bitcast<vec3<u32>>(vec3<i32>((_e4950 + vec3<f32>(1f, 0f, 0f))));
                let _e4984 = ((((_e4975.x * 1597334677u) ^ (_e4975.y * 3812015801u)) ^ (_e4975.z * 2798796415u)) * 1597334677u);
                let _e4995 = bitcast<vec3<u32>>(vec3<i32>((_e4950 + vec3<f32>(0f, 1f, 0f))));
                let _e5004 = ((((_e4995.x * 1597334677u) ^ (_e4995.y * 3812015801u)) ^ (_e4995.z * 2798796415u)) * 1597334677u);
                let _e5013 = bitcast<vec3<u32>>(vec3<i32>((_e4950 + vec3<f32>(1f, 1f, 0f))));
                let _e5022 = ((((_e5013.x * 1597334677u) ^ (_e5013.y * 3812015801u)) ^ (_e5013.z * 2798796415u)) * 1597334677u);
                let _e5034 = bitcast<vec3<u32>>(vec3<i32>((_e4950 + vec3<f32>(0f, 0f, 1f))));
                let _e5043 = ((((_e5034.x * 1597334677u) ^ (_e5034.y * 3812015801u)) ^ (_e5034.z * 2798796415u)) * 1597334677u);
                let _e5052 = bitcast<vec3<u32>>(vec3<i32>((_e4950 + vec3<f32>(1f, 0f, 1f))));
                let _e5061 = ((((_e5052.x * 1597334677u) ^ (_e5052.y * 3812015801u)) ^ (_e5052.z * 2798796415u)) * 1597334677u);
                let _e5071 = bitcast<vec3<u32>>(vec3<i32>((_e4950 + vec3<f32>(0f, 1f, 1f))));
                let _e5080 = ((((_e5071.x * 1597334677u) ^ (_e5071.y * 3812015801u)) ^ (_e5071.z * 2798796415u)) * 1597334677u);
                let _e5089 = bitcast<vec3<u32>>(vec3<i32>((_e4950 + vec3<f32>(1f, 1f, 1f))));
                let _e5098 = ((((_e5089.x * 1597334677u) ^ (_e5089.y * 3812015801u)) ^ (_e5089.z * 2798796415u)) * 1597334677u);
                let _e5109 = (_e4943 * 15f);
                let _e5114 = vec3<f32>(_e5109.x, _e5109.y, ((_e3890 * 5f) + 9.3f));
                let _e5115 = floor(_e5114);
                let _e5116 = (_e5114 - _e5115);
                let _e5120 = ((_e5116 * _e5116) * (vec3<f32>(3f, 3f, 3f) - (_e5116 * 2f)));
                let _e5122 = bitcast<vec3<u32>>(vec3<i32>(_e5115));
                let _e5131 = ((((_e5122.x * 1597334677u) ^ (_e5122.y * 3812015801u)) ^ (_e5122.z * 2798796415u)) * 1597334677u);
                let _e5140 = bitcast<vec3<u32>>(vec3<i32>((_e5115 + vec3<f32>(1f, 0f, 0f))));
                let _e5149 = ((((_e5140.x * 1597334677u) ^ (_e5140.y * 3812015801u)) ^ (_e5140.z * 2798796415u)) * 1597334677u);
                let _e5160 = bitcast<vec3<u32>>(vec3<i32>((_e5115 + vec3<f32>(0f, 1f, 0f))));
                let _e5169 = ((((_e5160.x * 1597334677u) ^ (_e5160.y * 3812015801u)) ^ (_e5160.z * 2798796415u)) * 1597334677u);
                let _e5178 = bitcast<vec3<u32>>(vec3<i32>((_e5115 + vec3<f32>(1f, 1f, 0f))));
                let _e5187 = ((((_e5178.x * 1597334677u) ^ (_e5178.y * 3812015801u)) ^ (_e5178.z * 2798796415u)) * 1597334677u);
                let _e5199 = bitcast<vec3<u32>>(vec3<i32>((_e5115 + vec3<f32>(0f, 0f, 1f))));
                let _e5208 = ((((_e5199.x * 1597334677u) ^ (_e5199.y * 3812015801u)) ^ (_e5199.z * 2798796415u)) * 1597334677u);
                let _e5217 = bitcast<vec3<u32>>(vec3<i32>((_e5115 + vec3<f32>(1f, 0f, 1f))));
                let _e5226 = ((((_e5217.x * 1597334677u) ^ (_e5217.y * 3812015801u)) ^ (_e5217.z * 2798796415u)) * 1597334677u);
                let _e5236 = bitcast<vec3<u32>>(vec3<i32>((_e5115 + vec3<f32>(0f, 1f, 1f))));
                let _e5245 = ((((_e5236.x * 1597334677u) ^ (_e5236.y * 3812015801u)) ^ (_e5236.z * 2798796415u)) * 1597334677u);
                let _e5254 = bitcast<vec3<u32>>(vec3<i32>((_e5115 + vec3<f32>(1f, 1f, 1f))));
                let _e5263 = ((((_e5254.x * 1597334677u) ^ (_e5254.y * 3812015801u)) ^ (_e5254.z * 2798796415u)) * 1597334677u);
                let _e5293 = global_23.member_6[1u];
                let _e5301 = global_23.member_6[0u];
                phi_38414_ = 1f;
                phi_38412_ = 0f;
                phi_38408_ = (mix((_e4935.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e3890)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e4966 ^ (_e4966 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4984 ^ (_e4984 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4955.x), mix((f32(((_e5004 ^ (_e5004 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5022 ^ (_e5022 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4955.x), _e4955.y), mix(mix((f32(((_e5043 ^ (_e5043 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5061 ^ (_e5061 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4955.x), mix((f32(((_e5080 ^ (_e5080 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5098 ^ (_e5098 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4955.x), _e4955.y), _e4955.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e5131 ^ (_e5131 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5149 ^ (_e5149 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5120.x), mix((f32(((_e5169 ^ (_e5169 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5187 ^ (_e5187 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5120.x), _e5120.y), mix(mix((f32(((_e5208 ^ (_e5208 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5226 ^ (_e5226 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5120.x), mix((f32(((_e5245 ^ (_e5245 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5263 ^ (_e5263 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5120.x), _e5120.y), _e5120.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e3890))) * smoothstep((_e3893 + 0.08f), 0.95f, _e3890)) * _e5293) * 1.4f), 0f, 0.8f))) * (1f - ((_e5301 * 0.35f) * (1f - smoothstep(_e3893, (_e3893 + 0.07f), _e3890)))));
            }
            let _e5310 = phi_38414_;
            let _e5312 = phi_38412_;
            let _e5314 = phi_38408_;
            let _e5331 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e3889.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e3889.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e3889.y))))), 0.2f, _e3897);
            let _e5332 = mix(1f, _e5331, 0.6f);
            let _e5333 = dot(_e1368, _e1357);
            let _e5350 = mix(_e1368, _e3982, vec3(_e5312));
            let _e5352 = reflect(-(_e1363), _e1368);
            let _e5355 = global.member_29[0u];
            let _e5356 = (_e5355 > 0.5f);
            if _e5356 {
                let _e5358 = global.member_29;
                let _e5365 = ((_e5358.z * _e5350.x) - (_e5358.w * _e5350.z));
                let _e5369 = ((_e5358.w * _e5350.x) + (_e5358.z * _e5350.z));
                let _e5373 = (1.092548f * _e5365);
                local_36 = array<f32, 9>(0.282095f, (0.488603f * _e5350.y), (0.488603f * _e5369), (0.488603f * _e5365), (_e5373 * _e5350.y), ((1.092548f * _e5350.y) * _e5369), (0.315392f * (((3f * _e5369) * _e5369) - 1f)), (_e5373 * _e5369), (0.546274f * ((_e5365 * _e5365) - (_e5350.y * _e5350.y))));
                phi_38417_ = vec3<f32>(0f, 0f, 0f);
                phi_38416_ = 0i;
                loop {
                    let _e5388 = phi_38417_;
                    let _e5390 = phi_38416_;
                    local_72 = _e5388;
                    if (_e5390 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5394 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e5390, 0i)), 0i);
                        let _e5397 = local_36[_e5390];
                        phi_38417_ = (_e5388 + (_e5394.xyz * _e5397));
                        phi_38416_ = (_e5390 + 1i);
                    }
                }
                let _e5402 = local_72;
                let _e5406 = global.member_29[1u];
                let _e5424 = vec2<f32>(((atan2(((_e5358.z * _e5352.x) - (_e5358.w * _e5352.z)), -(((_e5358.w * _e5352.x) + (_e5358.z * _e5352.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5352.y, -1f, 1f)) * 0.31830987f));
                let _e5426 = ((_e5424 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e5427 = floor(_e5426);
                let _e5428 = (_e5426 - _e5427);
                let _e5430 = i32(_e5427.x);
                let _e5432 = i32(_e5427.y);
                phi_38418_ = _e5430;
                if (_e5430 < 0i) {
                    phi_38418_ = (_e5430 + 512i);
                }
                let _e5436 = phi_38418_;
                phi_38419_ = _e5436;
                if (_e5436 >= 512i) {
                    phi_38419_ = (_e5436 - 512i);
                }
                let _e5440 = phi_38419_;
                let _e5441 = (_e5440 + 1i);
                let _e5443 = select(_e5441, 0i, (_e5441 == 512i));
                let _e5445 = min((_e5432 + 1i), 255i);
                let _e5446 = max(_e5432, 0i);
                let _e5448 = textureLoad(global_4, vec2<i32>(_e5440, _e5446), 0i);
                let _e5451 = textureLoad(global_4, vec2<i32>(_e5443, _e5446), 0i);
                let _e5454 = textureLoad(global_4, vec2<i32>(_e5440, _e5445), 0i);
                let _e5457 = textureLoad(global_4, vec2<i32>(_e5443, _e5445), 0i);
                let _e5460 = vec3(_e5428.x);
                let _e5467 = ((_e5424 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e5468 = floor(_e5467);
                let _e5469 = (_e5467 - _e5468);
                let _e5471 = i32(_e5468.x);
                let _e5473 = i32(_e5468.y);
                phi_38425_ = _e5471;
                if (_e5471 < 0i) {
                    phi_38425_ = (_e5471 + 256i);
                }
                let _e5477 = phi_38425_;
                phi_38426_ = _e5477;
                if (_e5477 >= 256i) {
                    phi_38426_ = (_e5477 - 256i);
                }
                let _e5481 = phi_38426_;
                let _e5482 = (_e5481 + 1i);
                let _e5484 = select(_e5482, 0i, (_e5482 == 256i));
                let _e5486 = min((_e5473 + 1i), 127i);
                let _e5487 = max(_e5473, 0i);
                let _e5490 = textureLoad(global_4, (vec2<i32>(0i, 256i) + vec2<i32>(_e5481, _e5487)), 0i);
                let _e5494 = textureLoad(global_4, (vec2<i32>(0i, 256i) + vec2<i32>(_e5484, _e5487)), 0i);
                let _e5498 = textureLoad(global_4, (vec2<i32>(0i, 256i) + vec2<i32>(_e5481, _e5486)), 0i);
                let _e5502 = textureLoad(global_4, (vec2<i32>(0i, 256i) + vec2<i32>(_e5484, _e5486)), 0i);
                let _e5505 = vec3(_e5469.x);
                phi_38442_ = (mix(mix(mix(_e5448.xyz, _e5451.xyz, _e5460), mix(_e5454.xyz, _e5457.xyz, _e5460), vec3(_e5428.y)), mix(mix(_e5490.xyz, _e5494.xyz, _e5505), mix(_e5498.xyz, _e5502.xyz, _e5505), vec3(_e5469.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e5406);
                phi_38432_ = (max(_e5402, vec3<f32>(0f, 0f, 0f)) * _e5406);
            } else {
                let _e5514 = global.member_9;
                let _e5515 = _e5514.xyz;
                let _e5517 = global.member_8;
                let _e5518 = _e5517.xyz;
                let _e5526 = global.member_8[3u];
                let _e5527 = (mix(_e5515, _e5518, vec3(((_e5350.y * 0.5f) + 0.5f))) * _e5526);
                phi_38442_ = mix((mix(_e5515, _e5518, vec3(((_e5352.y * 0.5f) + 0.5f))) * _e5526), _e5527, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_38432_ = _e5527;
            }
            let _e5536 = phi_38442_;
            let _e5538 = phi_38432_;
            let _e5541 = global.member_34[1u];
            phi_38533_ = _e5538;
            if (_e5541 > 0.5f) {
                let _e5546 = global.member_34[0u];
                phi_38440_ = _e5538;
                phi_38439_ = 0i;
                loop {
                    let _e5549 = phi_38440_;
                    let _e5551 = phi_38439_;
                    local_108 = _e5549;
                    if (_e5551 < i32(_e5541)) {
                        let _e5554 = (8i * (i32(_e5546) + _e5551));
                        let _e5558 = global_3.member[(_e5554 + 3i)];
                        let _e5559 = bitcast<vec4<f32>>(_e5558);
                        let _e5562 = global_3.member[_e5554];
                        let _e5563 = bitcast<vec4<f32>>(_e5562);
                        let _e5567 = global_3.member[(_e5554 + 1i)];
                        let _e5568 = bitcast<vec4<f32>>(_e5567);
                        let _e5572 = global_3.member[(_e5554 + 2i)];
                        let _e5573 = bitcast<vec4<f32>>(_e5572);
                        let _e5574 = _e5563.xyz;
                        let _e5578 = _e5568.xyz;
                        let _e5582 = _e5573.xyz;
                        let _e5586 = vec3<f32>((dot(_e5574, _e1361) + _e5563.w), (dot(_e5578, _e1361) + _e5568.w), (dot(_e5582, _e1361) + _e5573.w));
                        let _e5587 = _e5559.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5591 = (_e5587 - abs(_e5586));
                                let _e5596 = min(_e5591.x, min(_e5591.y, _e5591.z));
                                if (_e5596 <= 0f) {
                                    phi_38724_ = 0f;
                                    break;
                                }
                                if (_e5559.w <= 0f) {
                                    phi_38724_ = 1f;
                                    break;
                                }
                                let _e5600 = min((_e5596 / _e5559.w), 1f);
                                phi_38724_ = ((_e5600 * _e5600) * (3f - (2f * _e5600)));
                                break;
                            }
                        }
                        let _e5606 = phi_38724_;
                        if (_e5606 <= 0f) {
                            phi_39841_ = _e5549;
                            continue;
                        }
                        let _e5611 = global_3.member[(_e5554 + 4i)];
                        let _e5613 = bitcast<vec4<f32>>(_e5611).xyz;
                        let _e5617 = global_3.member[(_e5554 + 5i)];
                        let _e5618 = bitcast<vec4<f32>>(_e5617);
                        let _e5623 = global_3.member[(_e5554 + 6i)][0u];
                        let _e5624 = bitcast<i32>(_e5623);
                        let _e5625 = dot(_e5574, _e5350);
                        let _e5626 = dot(_e5578, _e5350);
                        let _e5627 = dot(_e5582, _e5350);
                        let _e5628 = vec3<f32>(_e5625, _e5626, _e5627);
                        let _e5634 = ((_e1361 + (_e5350 * _e5618.x)) + (_e1363 * _e5618.y));
                        let _e5649 = clamp(((((vec3<f32>((dot(_e5574, _e5634) + _e5563.w), (dot(_e5578, _e5634) + _e5568.w), (dot(_e5582, _e5634) + _e5573.w)) + _e5587) / max((_e5587 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e5613) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e5613 - vec3<f32>(1f, 1f, 1f)));
                        let _e5650 = vec3<i32>(_e5613);
                        let _e5654 = min(vec3<i32>(_e5649), max((_e5650 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e5656 = (_e5649 - vec3<f32>(_e5654));
                        let _e5657 = (0.488603f * _e5626);
                        let _e5658 = (0.488603f * _e5627);
                        let _e5659 = (0.488603f * _e5625);
                        let _e5660 = (1.092548f * _e5625);
                        let _e5661 = (_e5660 * _e5626);
                        let _e5663 = ((1.092548f * _e5626) * _e5627);
                        let _e5667 = (0.315392f * (((3f * _e5627) * _e5627) - 1f));
                        let _e5668 = (_e5660 * _e5627);
                        let _e5672 = (0.546274f * ((_e5625 * _e5625) - (_e5626 * _e5626)));
                        let _e5673 = (_e5650 - vec3<i32>(1i, 1i, 1i));
                        let _e5674 = min(_e5654, _e5673);
                        let _e5685 = (_e5624 + ((_e5674.x + (_e5650.x * (_e5674.y + (_e5650.y * _e5674.z)))) * 4i));
                        let _e5686 = (vec3<f32>(1f, 1f, 1f) - _e5656);
                        let _e5693 = ((((((vec3<f32>(_e5674) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5613) * _e5587) * 2f) - _e5587) - _e5586);
                        let _e5699 = (dot((_e5693 * inverseSqrt(max(dot(_e5693, _e5693), 0.0000000001f))), _e5628) + 1f);
                        let _e5702 = (_e5686.x * _e5686.y);
                        let _e5709 = (_e5685 + 3i);
                        let _e5713 = global_3.member[_e5709][1u];
                        let _e5718 = (((_e5702 * _e5686.z) * ((0.25f * (_e5699 * _e5699)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5713).y > 0.5f)));
                        let _e5721 = global_3.member[_e5685];
                        let _e5725 = global_3.member[(_e5685 + 1i)];
                        let _e5729 = global_3.member[(_e5685 + 2i)];
                        let _e5732 = global_3.member[_e5709];
                        let _e5734 = unpack2x16float(_e5721.x);
                        let _e5736 = unpack2x16float(_e5721.y);
                        let _e5738 = unpack2x16float(_e5721.z);
                        let _e5740 = unpack2x16float(_e5721.w);
                        let _e5742 = unpack2x16float(_e5725.x);
                        let _e5744 = unpack2x16float(_e5725.y);
                        let _e5746 = unpack2x16float(_e5725.z);
                        let _e5748 = unpack2x16float(_e5725.w);
                        let _e5750 = unpack2x16float(_e5729.x);
                        let _e5752 = unpack2x16float(_e5729.y);
                        let _e5754 = unpack2x16float(_e5729.z);
                        let _e5756 = unpack2x16float(_e5729.w);
                        let _e5758 = unpack2x16float(_e5732.x);
                        let _e5814 = ((((((((((vec3<f32>(_e5734.x, _e5734.y, _e5736.x) * 0.282095f) + (vec3<f32>(_e5736.y, _e5738.x, _e5738.y) * _e5657)) + (vec3<f32>(_e5740.x, _e5740.y, _e5742.x) * _e5658)) + (vec3<f32>(_e5742.y, _e5744.x, _e5744.y) * _e5659)) + (vec3<f32>(_e5746.x, _e5746.y, _e5748.x) * _e5661)) + (vec3<f32>(_e5748.y, _e5750.x, _e5750.y) * _e5663)) + (vec3<f32>(_e5752.x, _e5752.y, _e5754.x) * _e5667)) + (vec3<f32>(_e5754.y, _e5756.x, _e5756.y) * _e5668)) + (vec3<f32>(_e5758.x, _e5758.y, unpack2x16float(_e5732.y).x) * _e5672)) * _e5718);
                        let _e5820 = min((_e5654 + vec3<i32>(1i, 0i, 0i)), _e5673);
                        let _e5829 = (_e5624 + ((_e5820.x + (_e5650.x * (_e5820.y + (_e5650.y * _e5820.z)))) * 4i));
                        let _e5836 = ((((((vec3<f32>(_e5820) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5613) * _e5587) * 2f) - _e5587) - _e5586);
                        let _e5842 = (dot((_e5836 * inverseSqrt(max(dot(_e5836, _e5836), 0.0000000001f))), _e5628) + 1f);
                        let _e5844 = (_e5656.x * _e5686.y);
                        let _e5850 = (_e5829 + 3i);
                        let _e5854 = global_3.member[_e5850][1u];
                        let _e5859 = (((_e5844 * _e5686.z) * ((0.25f * (_e5842 * _e5842)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5854).y > 0.5f)));
                        let _e5862 = global_3.member[_e5829];
                        let _e5866 = global_3.member[(_e5829 + 1i)];
                        let _e5870 = global_3.member[(_e5829 + 2i)];
                        let _e5873 = global_3.member[_e5850];
                        let _e5875 = unpack2x16float(_e5862.x);
                        let _e5877 = unpack2x16float(_e5862.y);
                        let _e5879 = unpack2x16float(_e5862.z);
                        let _e5881 = unpack2x16float(_e5862.w);
                        let _e5883 = unpack2x16float(_e5866.x);
                        let _e5885 = unpack2x16float(_e5866.y);
                        let _e5887 = unpack2x16float(_e5866.z);
                        let _e5889 = unpack2x16float(_e5866.w);
                        let _e5891 = unpack2x16float(_e5870.x);
                        let _e5893 = unpack2x16float(_e5870.y);
                        let _e5895 = unpack2x16float(_e5870.z);
                        let _e5897 = unpack2x16float(_e5870.w);
                        let _e5899 = unpack2x16float(_e5873.x);
                        let _e5955 = ((((((((((vec3<f32>(_e5875.x, _e5875.y, _e5877.x) * 0.282095f) + (vec3<f32>(_e5877.y, _e5879.x, _e5879.y) * _e5657)) + (vec3<f32>(_e5881.x, _e5881.y, _e5883.x) * _e5658)) + (vec3<f32>(_e5883.y, _e5885.x, _e5885.y) * _e5659)) + (vec3<f32>(_e5887.x, _e5887.y, _e5889.x) * _e5661)) + (vec3<f32>(_e5889.y, _e5891.x, _e5891.y) * _e5663)) + (vec3<f32>(_e5893.x, _e5893.y, _e5895.x) * _e5667)) + (vec3<f32>(_e5895.y, _e5897.x, _e5897.y) * _e5668)) + (vec3<f32>(_e5899.x, _e5899.y, unpack2x16float(_e5873.y).x) * _e5672)) * _e5859);
                        let _e5962 = min((_e5654 + vec3<i32>(0i, 1i, 0i)), _e5673);
                        let _e5971 = (_e5624 + ((_e5962.x + (_e5650.x * (_e5962.y + (_e5650.y * _e5962.z)))) * 4i));
                        let _e5978 = ((((((vec3<f32>(_e5962) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5613) * _e5587) * 2f) - _e5587) - _e5586);
                        let _e5984 = (dot((_e5978 * inverseSqrt(max(dot(_e5978, _e5978), 0.0000000001f))), _e5628) + 1f);
                        let _e5986 = (_e5686.x * _e5656.y);
                        let _e5992 = (_e5971 + 3i);
                        let _e5996 = global_3.member[_e5992][1u];
                        let _e6001 = (((_e5986 * _e5686.z) * ((0.25f * (_e5984 * _e5984)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5996).y > 0.5f)));
                        let _e6004 = global_3.member[_e5971];
                        let _e6008 = global_3.member[(_e5971 + 1i)];
                        let _e6012 = global_3.member[(_e5971 + 2i)];
                        let _e6015 = global_3.member[_e5992];
                        let _e6017 = unpack2x16float(_e6004.x);
                        let _e6019 = unpack2x16float(_e6004.y);
                        let _e6021 = unpack2x16float(_e6004.z);
                        let _e6023 = unpack2x16float(_e6004.w);
                        let _e6025 = unpack2x16float(_e6008.x);
                        let _e6027 = unpack2x16float(_e6008.y);
                        let _e6029 = unpack2x16float(_e6008.z);
                        let _e6031 = unpack2x16float(_e6008.w);
                        let _e6033 = unpack2x16float(_e6012.x);
                        let _e6035 = unpack2x16float(_e6012.y);
                        let _e6037 = unpack2x16float(_e6012.z);
                        let _e6039 = unpack2x16float(_e6012.w);
                        let _e6041 = unpack2x16float(_e6015.x);
                        let _e6097 = ((((((((((vec3<f32>(_e6017.x, _e6017.y, _e6019.x) * 0.282095f) + (vec3<f32>(_e6019.y, _e6021.x, _e6021.y) * _e5657)) + (vec3<f32>(_e6023.x, _e6023.y, _e6025.x) * _e5658)) + (vec3<f32>(_e6025.y, _e6027.x, _e6027.y) * _e5659)) + (vec3<f32>(_e6029.x, _e6029.y, _e6031.x) * _e5661)) + (vec3<f32>(_e6031.y, _e6033.x, _e6033.y) * _e5663)) + (vec3<f32>(_e6035.x, _e6035.y, _e6037.x) * _e5667)) + (vec3<f32>(_e6037.y, _e6039.x, _e6039.y) * _e5668)) + (vec3<f32>(_e6041.x, _e6041.y, unpack2x16float(_e6015.y).x) * _e5672)) * _e6001);
                        let _e6104 = min((_e5654 + vec3<i32>(1i, 1i, 0i)), _e5673);
                        let _e6113 = (_e5624 + ((_e6104.x + (_e5650.x * (_e6104.y + (_e5650.y * _e6104.z)))) * 4i));
                        let _e6120 = ((((((vec3<f32>(_e6104) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5613) * _e5587) * 2f) - _e5587) - _e5586);
                        let _e6126 = (dot((_e6120 * inverseSqrt(max(dot(_e6120, _e6120), 0.0000000001f))), _e5628) + 1f);
                        let _e6127 = (_e5656.x * _e5656.y);
                        let _e6133 = (_e6113 + 3i);
                        let _e6137 = global_3.member[_e6133][1u];
                        let _e6142 = (((_e6127 * _e5686.z) * ((0.25f * (_e6126 * _e6126)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6137).y > 0.5f)));
                        let _e6145 = global_3.member[_e6113];
                        let _e6149 = global_3.member[(_e6113 + 1i)];
                        let _e6153 = global_3.member[(_e6113 + 2i)];
                        let _e6156 = global_3.member[_e6133];
                        let _e6158 = unpack2x16float(_e6145.x);
                        let _e6160 = unpack2x16float(_e6145.y);
                        let _e6162 = unpack2x16float(_e6145.z);
                        let _e6164 = unpack2x16float(_e6145.w);
                        let _e6166 = unpack2x16float(_e6149.x);
                        let _e6168 = unpack2x16float(_e6149.y);
                        let _e6170 = unpack2x16float(_e6149.z);
                        let _e6172 = unpack2x16float(_e6149.w);
                        let _e6174 = unpack2x16float(_e6153.x);
                        let _e6176 = unpack2x16float(_e6153.y);
                        let _e6178 = unpack2x16float(_e6153.z);
                        let _e6180 = unpack2x16float(_e6153.w);
                        let _e6182 = unpack2x16float(_e6156.x);
                        let _e6238 = ((((((((((vec3<f32>(_e6158.x, _e6158.y, _e6160.x) * 0.282095f) + (vec3<f32>(_e6160.y, _e6162.x, _e6162.y) * _e5657)) + (vec3<f32>(_e6164.x, _e6164.y, _e6166.x) * _e5658)) + (vec3<f32>(_e6166.y, _e6168.x, _e6168.y) * _e5659)) + (vec3<f32>(_e6170.x, _e6170.y, _e6172.x) * _e5661)) + (vec3<f32>(_e6172.y, _e6174.x, _e6174.y) * _e5663)) + (vec3<f32>(_e6176.x, _e6176.y, _e6178.x) * _e5667)) + (vec3<f32>(_e6178.y, _e6180.x, _e6180.y) * _e5668)) + (vec3<f32>(_e6182.x, _e6182.y, unpack2x16float(_e6156.y).x) * _e5672)) * _e6142);
                        let _e6245 = min((_e5654 + vec3<i32>(0i, 0i, 1i)), _e5673);
                        let _e6254 = (_e5624 + ((_e6245.x + (_e5650.x * (_e6245.y + (_e5650.y * _e6245.z)))) * 4i));
                        let _e6261 = ((((((vec3<f32>(_e6245) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5613) * _e5587) * 2f) - _e5587) - _e5586);
                        let _e6267 = (dot((_e6261 * inverseSqrt(max(dot(_e6261, _e6261), 0.0000000001f))), _e5628) + 1f);
                        let _e6274 = (_e6254 + 3i);
                        let _e6278 = global_3.member[_e6274][1u];
                        let _e6283 = (((_e5702 * _e5656.z) * ((0.25f * (_e6267 * _e6267)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6278).y > 0.5f)));
                        let _e6286 = global_3.member[_e6254];
                        let _e6290 = global_3.member[(_e6254 + 1i)];
                        let _e6294 = global_3.member[(_e6254 + 2i)];
                        let _e6297 = global_3.member[_e6274];
                        let _e6299 = unpack2x16float(_e6286.x);
                        let _e6301 = unpack2x16float(_e6286.y);
                        let _e6303 = unpack2x16float(_e6286.z);
                        let _e6305 = unpack2x16float(_e6286.w);
                        let _e6307 = unpack2x16float(_e6290.x);
                        let _e6309 = unpack2x16float(_e6290.y);
                        let _e6311 = unpack2x16float(_e6290.z);
                        let _e6313 = unpack2x16float(_e6290.w);
                        let _e6315 = unpack2x16float(_e6294.x);
                        let _e6317 = unpack2x16float(_e6294.y);
                        let _e6319 = unpack2x16float(_e6294.z);
                        let _e6321 = unpack2x16float(_e6294.w);
                        let _e6323 = unpack2x16float(_e6297.x);
                        let _e6379 = ((((((((((vec3<f32>(_e6299.x, _e6299.y, _e6301.x) * 0.282095f) + (vec3<f32>(_e6301.y, _e6303.x, _e6303.y) * _e5657)) + (vec3<f32>(_e6305.x, _e6305.y, _e6307.x) * _e5658)) + (vec3<f32>(_e6307.y, _e6309.x, _e6309.y) * _e5659)) + (vec3<f32>(_e6311.x, _e6311.y, _e6313.x) * _e5661)) + (vec3<f32>(_e6313.y, _e6315.x, _e6315.y) * _e5663)) + (vec3<f32>(_e6317.x, _e6317.y, _e6319.x) * _e5667)) + (vec3<f32>(_e6319.y, _e6321.x, _e6321.y) * _e5668)) + (vec3<f32>(_e6323.x, _e6323.y, unpack2x16float(_e6297.y).x) * _e5672)) * _e6283);
                        let _e6386 = min((_e5654 + vec3<i32>(1i, 0i, 1i)), _e5673);
                        let _e6395 = (_e5624 + ((_e6386.x + (_e5650.x * (_e6386.y + (_e5650.y * _e6386.z)))) * 4i));
                        let _e6402 = ((((((vec3<f32>(_e6386) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5613) * _e5587) * 2f) - _e5587) - _e5586);
                        let _e6408 = (dot((_e6402 * inverseSqrt(max(dot(_e6402, _e6402), 0.0000000001f))), _e5628) + 1f);
                        let _e6414 = (_e6395 + 3i);
                        let _e6418 = global_3.member[_e6414][1u];
                        let _e6423 = (((_e5844 * _e5656.z) * ((0.25f * (_e6408 * _e6408)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6418).y > 0.5f)));
                        let _e6426 = global_3.member[_e6395];
                        let _e6430 = global_3.member[(_e6395 + 1i)];
                        let _e6434 = global_3.member[(_e6395 + 2i)];
                        let _e6437 = global_3.member[_e6414];
                        let _e6439 = unpack2x16float(_e6426.x);
                        let _e6441 = unpack2x16float(_e6426.y);
                        let _e6443 = unpack2x16float(_e6426.z);
                        let _e6445 = unpack2x16float(_e6426.w);
                        let _e6447 = unpack2x16float(_e6430.x);
                        let _e6449 = unpack2x16float(_e6430.y);
                        let _e6451 = unpack2x16float(_e6430.z);
                        let _e6453 = unpack2x16float(_e6430.w);
                        let _e6455 = unpack2x16float(_e6434.x);
                        let _e6457 = unpack2x16float(_e6434.y);
                        let _e6459 = unpack2x16float(_e6434.z);
                        let _e6461 = unpack2x16float(_e6434.w);
                        let _e6463 = unpack2x16float(_e6437.x);
                        let _e6519 = ((((((((((vec3<f32>(_e6439.x, _e6439.y, _e6441.x) * 0.282095f) + (vec3<f32>(_e6441.y, _e6443.x, _e6443.y) * _e5657)) + (vec3<f32>(_e6445.x, _e6445.y, _e6447.x) * _e5658)) + (vec3<f32>(_e6447.y, _e6449.x, _e6449.y) * _e5659)) + (vec3<f32>(_e6451.x, _e6451.y, _e6453.x) * _e5661)) + (vec3<f32>(_e6453.y, _e6455.x, _e6455.y) * _e5663)) + (vec3<f32>(_e6457.x, _e6457.y, _e6459.x) * _e5667)) + (vec3<f32>(_e6459.y, _e6461.x, _e6461.y) * _e5668)) + (vec3<f32>(_e6463.x, _e6463.y, unpack2x16float(_e6437.y).x) * _e5672)) * _e6423);
                        let _e6526 = min((_e5654 + vec3<i32>(0i, 1i, 1i)), _e5673);
                        let _e6535 = (_e5624 + ((_e6526.x + (_e5650.x * (_e6526.y + (_e5650.y * _e6526.z)))) * 4i));
                        let _e6542 = ((((((vec3<f32>(_e6526) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5613) * _e5587) * 2f) - _e5587) - _e5586);
                        let _e6548 = (dot((_e6542 * inverseSqrt(max(dot(_e6542, _e6542), 0.0000000001f))), _e5628) + 1f);
                        let _e6554 = (_e6535 + 3i);
                        let _e6558 = global_3.member[_e6554][1u];
                        let _e6563 = (((_e5986 * _e5656.z) * ((0.25f * (_e6548 * _e6548)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6558).y > 0.5f)));
                        let _e6566 = global_3.member[_e6535];
                        let _e6570 = global_3.member[(_e6535 + 1i)];
                        let _e6574 = global_3.member[(_e6535 + 2i)];
                        let _e6577 = global_3.member[_e6554];
                        let _e6579 = unpack2x16float(_e6566.x);
                        let _e6581 = unpack2x16float(_e6566.y);
                        let _e6583 = unpack2x16float(_e6566.z);
                        let _e6585 = unpack2x16float(_e6566.w);
                        let _e6587 = unpack2x16float(_e6570.x);
                        let _e6589 = unpack2x16float(_e6570.y);
                        let _e6591 = unpack2x16float(_e6570.z);
                        let _e6593 = unpack2x16float(_e6570.w);
                        let _e6595 = unpack2x16float(_e6574.x);
                        let _e6597 = unpack2x16float(_e6574.y);
                        let _e6599 = unpack2x16float(_e6574.z);
                        let _e6601 = unpack2x16float(_e6574.w);
                        let _e6603 = unpack2x16float(_e6577.x);
                        let _e6659 = ((((((((((vec3<f32>(_e6579.x, _e6579.y, _e6581.x) * 0.282095f) + (vec3<f32>(_e6581.y, _e6583.x, _e6583.y) * _e5657)) + (vec3<f32>(_e6585.x, _e6585.y, _e6587.x) * _e5658)) + (vec3<f32>(_e6587.y, _e6589.x, _e6589.y) * _e5659)) + (vec3<f32>(_e6591.x, _e6591.y, _e6593.x) * _e5661)) + (vec3<f32>(_e6593.y, _e6595.x, _e6595.y) * _e5663)) + (vec3<f32>(_e6597.x, _e6597.y, _e6599.x) * _e5667)) + (vec3<f32>(_e6599.y, _e6601.x, _e6601.y) * _e5668)) + (vec3<f32>(_e6603.x, _e6603.y, unpack2x16float(_e6577.y).x) * _e5672)) * _e6563);
                        let _e6666 = min((_e5654 + vec3<i32>(1i, 1i, 1i)), _e5673);
                        let _e6675 = (_e5624 + ((_e6666.x + (_e5650.x * (_e6666.y + (_e5650.y * _e6666.z)))) * 4i));
                        let _e6682 = ((((((vec3<f32>(_e6666) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5613) * _e5587) * 2f) - _e5587) - _e5586);
                        let _e6688 = (dot((_e6682 * inverseSqrt(max(dot(_e6682, _e6682), 0.0000000001f))), _e5628) + 1f);
                        let _e6694 = (_e6675 + 3i);
                        let _e6698 = global_3.member[_e6694][1u];
                        let _e6703 = (((_e6127 * _e5656.z) * ((0.25f * (_e6688 * _e6688)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6698).y > 0.5f)));
                        let _e6706 = global_3.member[_e6675];
                        let _e6710 = global_3.member[(_e6675 + 1i)];
                        let _e6714 = global_3.member[(_e6675 + 2i)];
                        let _e6717 = global_3.member[_e6694];
                        let _e6719 = unpack2x16float(_e6706.x);
                        let _e6721 = unpack2x16float(_e6706.y);
                        let _e6723 = unpack2x16float(_e6706.z);
                        let _e6725 = unpack2x16float(_e6706.w);
                        let _e6727 = unpack2x16float(_e6710.x);
                        let _e6729 = unpack2x16float(_e6710.y);
                        let _e6731 = unpack2x16float(_e6710.z);
                        let _e6733 = unpack2x16float(_e6710.w);
                        let _e6735 = unpack2x16float(_e6714.x);
                        let _e6737 = unpack2x16float(_e6714.y);
                        let _e6739 = unpack2x16float(_e6714.z);
                        let _e6741 = unpack2x16float(_e6714.w);
                        let _e6743 = unpack2x16float(_e6717.x);
                        let _e6799 = ((((((((((vec3<f32>(_e6719.x, _e6719.y, _e6721.x) * 0.282095f) + (vec3<f32>(_e6721.y, _e6723.x, _e6723.y) * _e5657)) + (vec3<f32>(_e6725.x, _e6725.y, _e6727.x) * _e5658)) + (vec3<f32>(_e6727.y, _e6729.x, _e6729.y) * _e5659)) + (vec3<f32>(_e6731.x, _e6731.y, _e6733.x) * _e5661)) + (vec3<f32>(_e6733.y, _e6735.x, _e6735.y) * _e5663)) + (vec3<f32>(_e6737.x, _e6737.y, _e6739.x) * _e5667)) + (vec3<f32>(_e6739.y, _e6741.x, _e6741.y) * _e5668)) + (vec3<f32>(_e6743.x, _e6743.y, unpack2x16float(_e6717.y).x) * _e5672)) * _e6703);
                        let _e6804 = (((((((vec4<f32>(_e5814.x, _e5814.y, _e5814.z, _e5718) + vec4<f32>(_e5955.x, _e5955.y, _e5955.z, _e5859)) + vec4<f32>(_e6097.x, _e6097.y, _e6097.z, _e6001)) + vec4<f32>(_e6238.x, _e6238.y, _e6238.z, _e6142)) + vec4<f32>(_e6379.x, _e6379.y, _e6379.z, _e6283)) + vec4<f32>(_e6519.x, _e6519.y, _e6519.z, _e6423)) + vec4<f32>(_e6659.x, _e6659.y, _e6659.z, _e6563)) + vec4<f32>(_e6799.x, _e6799.y, _e6799.z, _e6703));
                        phi_39842_ = _e5549;
                        if (_e6804.w > 0.00001f) {
                            phi_39842_ = mix(_e5549, ((max(_e6804.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6804.w)) * _e5618.z), vec3(_e5606));
                        }
                        let _e6816 = phi_39842_;
                        phi_39841_ = _e6816;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6818 = phi_39841_;
                        phi_38440_ = _e6818;
                        phi_38439_ = (_e5551 + 1i);
                    }
                }
                let _e13907 = local_108;
                phi_38533_ = _e13907;
            }
            let _e6821 = phi_38533_;
            let _e6824 = global.member_34[0u];
            phi_38554_ = _e5536;
            if (_e6824 > 0.5f) {
                phi_38511_ = vec3<f32>(0f, 0f, 0f);
                phi_38445_ = 0f;
                phi_38444_ = 0i;
                loop {
                    let _e6828 = phi_38511_;
                    let _e6830 = phi_38445_;
                    let _e6832 = phi_38444_;
                    local_73 = _e6830;
                    local_74 = _e6828;
                    if (_e6832 < i32(_e6824)) {
                        if (_e6830 > 0.999f) {
                            break;
                        }
                        let _e6835 = (_e6832 * 8i);
                        let _e6838 = global_3.member[_e6835];
                        let _e6839 = bitcast<vec4<f32>>(_e6838);
                        let _e6843 = global_3.member[(_e6835 + 1i)];
                        let _e6844 = bitcast<vec4<f32>>(_e6843);
                        let _e6848 = global_3.member[(_e6835 + 2i)];
                        let _e6849 = bitcast<vec4<f32>>(_e6848);
                        let _e6850 = _e6839.xyz;
                        let _e6854 = _e6844.xyz;
                        let _e6858 = _e6849.xyz;
                        let _e6862 = vec3<f32>((dot(_e6850, _e1361) + _e6839.w), (dot(_e6854, _e1361) + _e6844.w), (dot(_e6858, _e1361) + _e6849.w));
                        let _e6866 = global_3.member[(_e6835 + 3i)];
                        let _e6867 = bitcast<vec4<f32>>(_e6866);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6872 = (_e6867.xyz - abs(_e6862));
                                let _e6877 = min(_e6872.x, min(_e6872.y, _e6872.z));
                                if (_e6877 <= 0f) {
                                    phi_38446_ = 0f;
                                    break;
                                }
                                if (_e6867.w <= 0f) {
                                    phi_38446_ = 1f;
                                    break;
                                }
                                let _e6881 = min((_e6877 / _e6867.w), 1f);
                                phi_38446_ = ((_e6881 * _e6881) * (3f - (2f * _e6881)));
                                break;
                            }
                        }
                        let _e6887 = phi_38446_;
                        if (_e6887 <= 0f) {
                            phi_39847_ = _e6828;
                            phi_39846_ = _e6830;
                            continue;
                        }
                        let _e6892 = global_3.member[(_e6835 + 4i)];
                        let _e6893 = bitcast<vec4<f32>>(_e6892);
                        let _e6897 = global_3.member[(_e6835 + 5i)];
                        let _e6898 = bitcast<vec4<f32>>(_e6897);
                        let _e6902 = vec3<f32>(dot(_e6850, _e5352), dot(_e6854, _e5352), dot(_e6858, _e5352));
                        if (_e6893.w > 0.5f) {
                            let _e6905 = _e6893.xyz;
                            let _e6907 = -(_e6905);
                            let _e6908 = clamp(_e6862, _e6907, _e6905);
                            let _e6912 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e6902));
                            let _e6916 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e6907, _e6905, step(vec3<f32>(0f, 0f, 0f), _e6902)) - _e6908) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e6902, _e6912)), _e6912);
                            let _e6925 = ((_e6908 + (_e6902 * max(min(_e6916.x, min(_e6916.y, _e6916.z)), 0f))) - _e6898.xyz);
                            if (dot(_e6925, _e6925) > 0.000000000001f) {
                                phi_38447_ = normalize(_e6925);
                            } else {
                                phi_38447_ = _e6902;
                            }
                            let _e6930 = phi_38447_;
                            phi_38448_ = _e6930;
                        } else {
                            phi_38448_ = _e6902;
                        }
                        let _e6932 = phi_38448_;
                        let _e6937 = global_3.member[(_e6835 + 6i)][0u];
                        let _e6938 = bitcast<i32>(_e6937);
                        let _e6949 = vec2<f32>(((atan2(_e6932.x, -(_e6932.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e6932.y, -1f, 1f)) * 0.31830987f));
                        let _e6951 = ((_e6949 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                        let _e6952 = floor(_e6951);
                        let _e6953 = (_e6951 - _e6952);
                        let _e6955 = i32(_e6952.x);
                        let _e6957 = i32(_e6952.y);
                        phi_38449_ = _e6955;
                        if (_e6955 < 0i) {
                            phi_38449_ = (_e6955 + 256i);
                        }
                        let _e6961 = phi_38449_;
                        phi_38450_ = _e6961;
                        if (_e6961 >= 256i) {
                            phi_38450_ = (_e6961 - 256i);
                        }
                        let _e6965 = phi_38450_;
                        let _e6966 = (_e6965 + 1i);
                        let _e6968 = select(_e6966, 0i, (_e6966 == 256i));
                        let _e6973 = (_e6938 + (max(_e6957, 0i) * 256i));
                        let _e6974 = (_e6973 + _e6965);
                        let _e6979 = global_3.member[(_e6974 >> bitcast<u32>(1i))];
                        if ((_e6974 & 1i) == 0i) {
                            phi_38456_ = _e6979.xy;
                        } else {
                            phi_38456_ = _e6979.zw;
                        }
                        let _e6985 = phi_38456_;
                        let _e6987 = unpack2x16float(_e6985.x);
                        let _e6994 = (_e6973 + _e6968);
                        let _e6999 = global_3.member[(_e6994 >> bitcast<u32>(1i))];
                        if ((_e6994 & 1i) == 0i) {
                            phi_38458_ = _e6999.xy;
                        } else {
                            phi_38458_ = _e6999.zw;
                        }
                        let _e7005 = phi_38458_;
                        let _e7007 = unpack2x16float(_e7005.x);
                        let _e7015 = (_e6938 + (min((_e6957 + 1i), 127i) * 256i));
                        let _e7016 = (_e7015 + _e6965);
                        let _e7021 = global_3.member[(_e7016 >> bitcast<u32>(1i))];
                        if ((_e7016 & 1i) == 0i) {
                            phi_38461_ = _e7021.xy;
                        } else {
                            phi_38461_ = _e7021.zw;
                        }
                        let _e7027 = phi_38461_;
                        let _e7029 = unpack2x16float(_e7027.x);
                        let _e7036 = (_e7015 + _e6968);
                        let _e7041 = global_3.member[(_e7036 >> bitcast<u32>(1i))];
                        if ((_e7036 & 1i) == 0i) {
                            phi_38462_ = _e7041.xy;
                        } else {
                            phi_38462_ = _e7041.zw;
                        }
                        let _e7047 = phi_38462_;
                        let _e7049 = unpack2x16float(_e7047.x);
                        let _e7057 = vec3(_e6953.x);
                        let _e7063 = (_e6938 + 32768i);
                        let _e7065 = ((_e6949 * vec2<f32>(128f, 64f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7066 = floor(_e7065);
                        let _e7067 = (_e7065 - _e7066);
                        let _e7069 = i32(_e7066.x);
                        let _e7071 = i32(_e7066.y);
                        phi_38463_ = _e7069;
                        if (_e7069 < 0i) {
                            phi_38463_ = (_e7069 + 128i);
                        }
                        let _e7075 = phi_38463_;
                        phi_38464_ = _e7075;
                        if (_e7075 >= 128i) {
                            phi_38464_ = (_e7075 - 128i);
                        }
                        let _e7079 = phi_38464_;
                        let _e7080 = (_e7079 + 1i);
                        let _e7082 = select(_e7080, 0i, (_e7080 == 128i));
                        let _e7087 = (_e7063 + (max(_e7071, 0i) * 128i));
                        let _e7088 = (_e7087 + _e7079);
                        let _e7093 = global_3.member[(_e7088 >> bitcast<u32>(1i))];
                        if ((_e7088 & 1i) == 0i) {
                            phi_38470_ = _e7093.xy;
                        } else {
                            phi_38470_ = _e7093.zw;
                        }
                        let _e7099 = phi_38470_;
                        let _e7101 = unpack2x16float(_e7099.x);
                        let _e7108 = (_e7087 + _e7082);
                        let _e7113 = global_3.member[(_e7108 >> bitcast<u32>(1i))];
                        if ((_e7108 & 1i) == 0i) {
                            phi_38472_ = _e7113.xy;
                        } else {
                            phi_38472_ = _e7113.zw;
                        }
                        let _e7119 = phi_38472_;
                        let _e7121 = unpack2x16float(_e7119.x);
                        let _e7129 = (_e7063 + (min((_e7071 + 1i), 63i) * 128i));
                        let _e7130 = (_e7129 + _e7079);
                        let _e7135 = global_3.member[(_e7130 >> bitcast<u32>(1i))];
                        if ((_e7130 & 1i) == 0i) {
                            phi_38475_ = _e7135.xy;
                        } else {
                            phi_38475_ = _e7135.zw;
                        }
                        let _e7141 = phi_38475_;
                        let _e7143 = unpack2x16float(_e7141.x);
                        let _e7150 = (_e7129 + _e7082);
                        let _e7155 = global_3.member[(_e7150 >> bitcast<u32>(1i))];
                        if ((_e7150 & 1i) == 0i) {
                            phi_38476_ = _e7155.xy;
                        } else {
                            phi_38476_ = _e7155.zw;
                        }
                        let _e7161 = phi_38476_;
                        let _e7163 = unpack2x16float(_e7161.x);
                        let _e7171 = vec3(_e7067.x);
                        let _e7181 = (_e6887 * (1f - _e6830));
                        phi_39847_ = (_e6828 + ((mix(mix(mix(vec3<f32>(_e6987.x, _e6987.y, unpack2x16float(_e6985.y).x), vec3<f32>(_e7007.x, _e7007.y, unpack2x16float(_e7005.y).x), _e7057), mix(vec3<f32>(_e7029.x, _e7029.y, unpack2x16float(_e7027.y).x), vec3<f32>(_e7049.x, _e7049.y, unpack2x16float(_e7047.y).x), _e7057), vec3(_e6953.y)), mix(mix(vec3<f32>(_e7101.x, _e7101.y, unpack2x16float(_e7099.y).x), vec3<f32>(_e7121.x, _e7121.y, unpack2x16float(_e7119.y).x), _e7171), mix(vec3<f32>(_e7143.x, _e7143.y, unpack2x16float(_e7141.y).x), vec3<f32>(_e7163.x, _e7163.y, unpack2x16float(_e7161.y).x), _e7171), vec3(_e7067.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e6898.w) * _e7181));
                        phi_39846_ = (_e6830 + _e7181);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7186 = phi_39847_;
                        let _e7188 = phi_39846_;
                        phi_38511_ = _e7186;
                        phi_38445_ = _e7188;
                        phi_38444_ = (_e6832 + 1i);
                    }
                }
                let _e7191 = local_73;
                let _e7195 = local_74;
                phi_38554_ = (_e7195 + (_e5536 * (1f - _e7191)));
            }
            let _e7198 = phi_38554_;
            let _e7201 = ((((vec3(((max(((dot(_e3982, _e1357) * 0.65f) + (_e5333 * 0.35f)), 0f) * _e5312) + (max(((_e5333 + 0.3f) * 0.7692308f), 0f) * _e5310))) * _e1793) * _e1784) * _e5332) + ((_e6821 * _e1843) * _e5331));
            let _e7203 = max(dot(_e1368, _e1363), 0.0001f);
            let _e7204 = clamp(_e5333, 0f, 1f);
            let _e7212 = clamp(dot(_e1368, _e1365), 0f, 1f);
            let _e7215 = (((_e7212 * _e7212) * -0.999976f) + 1f);
            let _e7221 = sqrt((((_e7203 * _e7203) * 0.999976f) + 0.00002401f));
            let _e7237 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1363, _e1365), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e7215) * _e7215) * max(((_e7204 * _e7221) + (_e7203 * sqrt((((_e7204 * _e7204) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e7204) * _e1793) * _e1784) * _e5332);
            let _e7240 = global.member_13[3u];
            phi_38626_ = _e7201;
            phi_38589_ = _e7237;
            if (_e7240 > 0.5f) {
                let _e7243 = global.member_11;
                let _e7248 = global.member_11[3u];
                let _e7250 = global_20;
                let _e7253 = global.member_12;
                let _e7258 = global.member_13;
                let _e7261 = clamp(floor((_e7250.xy * _e7253.xy)), vec2<f32>(0f, 0f), (_e7258.xy - vec2<f32>(1f, 1f)));
                let _e7266 = global.member_12[2u];
                let _e7270 = global.member_12[3u];
                let _e7275 = global.member_13[2u];
                let _e7280 = global.member_13[1u];
                let _e7286 = global.member_13[0u];
                let _e7290 = u32(((((clamp(floor(((log2(max((dot(_e7243.xyz, _e1361) + _e7248), 0.000001f)) * _e7266) + _e7270)), 0f, (_e7275 - 1f)) * _e7280) + _e7261.y) * _e7286) + _e7261.x));
                let _e7297 = global_21.member[(_e7290 >> bitcast<u32>(2i))][(_e7290 & 3u)];
                let _e7298 = (_e7297 & 65535u);
                phi_38627_ = _e7201;
                phi_38590_ = _e7237;
                phi_38586_ = _e7298;
                loop {
                    let _e7302 = phi_38627_;
                    let _e7304 = phi_38590_;
                    let _e7306 = phi_38586_;
                    local_109 = _e7302;
                    local_110 = _e7304;
                    if (_e7306 < (_e7298 + (_e7297 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7309 = (_e7306 / 3u);
                        let _e7316 = global_22.member[(_e7309 >> bitcast<u32>(2i))][(_e7309 & 3u)];
                        let _e7322 = ((_e7316 >> bitcast<u32>(((_e7306 - (_e7309 * 3u)) * 10u))) & 1023u);
                        let _e7325 = global_16.member[_e7322];
                        let _e7327 = (_e7325.xyz - _e1361);
                        let _e7328 = dot(_e7327, _e7327);
                        let _e7330 = (_e7328 * _e7325.w);
                        let _e7333 = clamp((1f - (_e7330 * _e7330)), 0f, 1f);
                        let _e7336 = (_e7327 * inverseSqrt(max(_e7328, 0.00000001f)));
                        let _e7339 = global_18.member[_e7322];
                        let _e7342 = global_19.member[_e7322];
                        let _e7350 = clamp(((dot(-(_e7336), _e7342.xyz) * _e7339.w) + _e7342.w), 0f, 1f);
                        let _e7358 = ((_e7339.xyz * ((((_e7333 * _e7333) * _e7350) * _e7350) / max(_e7328, 0.0001f))) * _e5332);
                        let _e7359 = dot(_e1368, _e7336);
                        let _e7375 = normalize((_e7336 + _e1363));
                        let _e7376 = clamp(_e7359, 0f, 1f);
                        let _e7384 = clamp(dot(_e1368, _e7375), 0f, 1f);
                        let _e7387 = (((_e7384 * _e7384) * -0.999976f) + 1f);
                        phi_38627_ = (_e7302 + (vec3(((max(((dot(_e3982, _e7336) * 0.65f) + (_e7359 * 0.35f)), 0f) * _e5312) + (max(((_e7359 + 0.3f) * 0.7692308f), 0f) * _e5310))) * _e7358));
                        phi_38590_ = (_e7304 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1363, _e7375), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e7387) * _e7387) * max(((_e7376 * _e7221) + (_e7203 * sqrt((((_e7376 * _e7376) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e7376) * _e7358));
                        phi_38586_ = (_e7306 + bitcast<u32>(1i));
                    }
                }
                let _e13936 = local_109;
                phi_38626_ = _e13936;
                let _e13939 = local_110;
                phi_38589_ = _e13939;
            }
            let _e7408 = phi_38626_;
            let _e7410 = phi_38589_;
            if _e5356 {
                let _e7415 = textureSample(global_6, global_7, (((vec2<f32>(_e7203, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_38587_ = _e7415.xy;
            } else {
                phi_38587_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e7203))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e7425 = phi_38587_;
            let _e7430 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e7425.x) + vec3(_e7425.y));
            let _e7434 = (_e7410 + ((_e7430 * _e7198) * mix(1f, _e5331, 0.7f)));
            phi_39343_ = _e7434;
            phi_38760_ = ((((_e5314 * _e1786) * _e7408) * (vec3<f32>(1f, 1f, 1f) - _e7430)) + _e7434);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e7442 = global_23.member_3[1u];
                    let _e7445 = global_23.member_3[0u];
                    if ((_e7445 <= 0f) || (_e7442 <= 0f)) {
                        phi_37741_ = _e1353;
                        break;
                    }
                    let _e7449 = global_11;
                    let _e7450 = dpdx(_e7449);
                    let _e7451 = dpdy(_e7449);
                    let _e7455 = (max(length(_e7450), length(_e7451)) * _e7442);
                    let _e7457 = (1f - smoothstep(0.25f, 0.7f, _e7455));
                    if (_e7457 <= 0f) {
                        phi_37741_ = _e1353;
                        break;
                    }
                    let _e7459 = (_e7449 * _e7442);
                    let _e7460 = floor(_e7459);
                    let _e7461 = (_e7459 - _e7460);
                    let _e7465 = ((_e7461 * _e7461) * (vec3<f32>(3f, 3f, 3f) - (_e7461 * 2f)));
                    let _e7470 = bitcast<vec3<u32>>(vec3<i32>(_e7460));
                    let _e7479 = ((((_e7470.x * 1597334677u) ^ (_e7470.y * 3812015801u)) ^ (_e7470.z * 2798796415u)) * 1597334677u);
                    let _e7484 = f32(((_e7479 ^ (_e7479 >> bitcast<u32>(16i))) & 65535u));
                    let _e7485 = (_e7484 * 0.000015259022f);
                    let _e7488 = bitcast<vec3<u32>>(vec3<i32>((_e7460 + vec3<f32>(1f, 0f, 0f))));
                    let _e7497 = ((((_e7488.x * 1597334677u) ^ (_e7488.y * 3812015801u)) ^ (_e7488.z * 2798796415u)) * 1597334677u);
                    let _e7503 = (f32(((_e7497 ^ (_e7497 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7506 = bitcast<vec3<u32>>(vec3<i32>((_e7460 + vec3<f32>(0f, 1f, 0f))));
                    let _e7515 = ((((_e7506.x * 1597334677u) ^ (_e7506.y * 3812015801u)) ^ (_e7506.z * 2798796415u)) * 1597334677u);
                    let _e7521 = (f32(((_e7515 ^ (_e7515 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7524 = bitcast<vec3<u32>>(vec3<i32>((_e7460 + vec3<f32>(1f, 1f, 0f))));
                    let _e7533 = ((((_e7524.x * 1597334677u) ^ (_e7524.y * 3812015801u)) ^ (_e7524.z * 2798796415u)) * 1597334677u);
                    let _e7539 = (f32(((_e7533 ^ (_e7533 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7542 = bitcast<vec3<u32>>(vec3<i32>((_e7460 + vec3<f32>(0f, 0f, 1f))));
                    let _e7551 = ((((_e7542.x * 1597334677u) ^ (_e7542.y * 3812015801u)) ^ (_e7542.z * 2798796415u)) * 1597334677u);
                    let _e7557 = (f32(((_e7551 ^ (_e7551 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7560 = bitcast<vec3<u32>>(vec3<i32>((_e7460 + vec3<f32>(1f, 0f, 1f))));
                    let _e7569 = ((((_e7560.x * 1597334677u) ^ (_e7560.y * 3812015801u)) ^ (_e7560.z * 2798796415u)) * 1597334677u);
                    let _e7575 = (f32(((_e7569 ^ (_e7569 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7578 = bitcast<vec3<u32>>(vec3<i32>((_e7460 + vec3<f32>(0f, 1f, 1f))));
                    let _e7587 = ((((_e7578.x * 1597334677u) ^ (_e7578.y * 3812015801u)) ^ (_e7578.z * 2798796415u)) * 1597334677u);
                    let _e7593 = (f32(((_e7587 ^ (_e7587 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7596 = bitcast<vec3<u32>>(vec3<i32>((_e7460 + vec3<f32>(1f, 1f, 1f))));
                    let _e7605 = ((((_e7596.x * 1597334677u) ^ (_e7596.y * 3812015801u)) ^ (_e7596.z * 2798796415u)) * 1597334677u);
                    let _e7612 = (_e7503 - _e7485);
                    let _e7613 = (_e7521 - _e7485);
                    let _e7614 = (_e7557 - _e7485);
                    let _e7615 = (_e7485 - _e7503);
                    let _e7617 = ((_e7615 - _e7521) + _e7539);
                    let _e7620 = (((_e7485 - _e7521) - _e7557) + _e7593);
                    let _e7622 = ((_e7615 - _e7557) + _e7575);
                    let _e7630 = ((((((((_e7484 * -0.000015259022f) + _e7503) + _e7521) - _e7539) + _e7557) - _e7575) - _e7593) + (f32(((_e7605 ^ (_e7605 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e7640 = (_e7617 * _e7465.x);
                    let _e7643 = (_e7620 * _e7465.y);
                    let _e7646 = (_e7622 * _e7465.z);
                    let _e7650 = ((_e7630 * _e7465.x) * _e7465.y);
                    let _e7652 = (((((((_e7485 + (_e7612 * _e7465.x)) + (_e7613 * _e7465.y)) + (_e7614 * _e7465.z)) + (_e7640 * _e7465.y)) + (_e7643 * _e7465.z)) + (_e7646 * _e7465.x)) + (_e7650 * _e7465.z));
                    let _e7670 = (((_e7461 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e7461)) * vec3<f32>((((_e7612 + (_e7617 * _e7465.y)) + _e7646) + ((_e7630 * _e7465.y) * _e7465.z)), (((_e7613 + (_e7620 * _e7465.z)) + _e7640) + ((_e7630 * _e7465.z) * _e7465.x)), (((_e7614 + (_e7622 * _e7465.x)) + _e7643) + _e7650)));
                    let _e7675 = (1f - _e7652);
                    let _e7682 = ((_e7459 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e7683 = floor(_e7682);
                    let _e7684 = (_e7682 - _e7683);
                    let _e7688 = ((_e7684 * _e7684) * (vec3<f32>(3f, 3f, 3f) - (_e7684 * 2f)));
                    let _e7693 = bitcast<vec3<u32>>(vec3<i32>(_e7683));
                    let _e7702 = ((((_e7693.x * 1597334677u) ^ (_e7693.y * 3812015801u)) ^ (_e7693.z * 2798796415u)) * 1597334677u);
                    let _e7707 = f32(((_e7702 ^ (_e7702 >> bitcast<u32>(16i))) & 65535u));
                    let _e7708 = (_e7707 * 0.000015259022f);
                    let _e7711 = bitcast<vec3<u32>>(vec3<i32>((_e7683 + vec3<f32>(1f, 0f, 0f))));
                    let _e7720 = ((((_e7711.x * 1597334677u) ^ (_e7711.y * 3812015801u)) ^ (_e7711.z * 2798796415u)) * 1597334677u);
                    let _e7726 = (f32(((_e7720 ^ (_e7720 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7729 = bitcast<vec3<u32>>(vec3<i32>((_e7683 + vec3<f32>(0f, 1f, 0f))));
                    let _e7738 = ((((_e7729.x * 1597334677u) ^ (_e7729.y * 3812015801u)) ^ (_e7729.z * 2798796415u)) * 1597334677u);
                    let _e7744 = (f32(((_e7738 ^ (_e7738 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7747 = bitcast<vec3<u32>>(vec3<i32>((_e7683 + vec3<f32>(1f, 1f, 0f))));
                    let _e7756 = ((((_e7747.x * 1597334677u) ^ (_e7747.y * 3812015801u)) ^ (_e7747.z * 2798796415u)) * 1597334677u);
                    let _e7762 = (f32(((_e7756 ^ (_e7756 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7765 = bitcast<vec3<u32>>(vec3<i32>((_e7683 + vec3<f32>(0f, 0f, 1f))));
                    let _e7774 = ((((_e7765.x * 1597334677u) ^ (_e7765.y * 3812015801u)) ^ (_e7765.z * 2798796415u)) * 1597334677u);
                    let _e7780 = (f32(((_e7774 ^ (_e7774 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7783 = bitcast<vec3<u32>>(vec3<i32>((_e7683 + vec3<f32>(1f, 0f, 1f))));
                    let _e7792 = ((((_e7783.x * 1597334677u) ^ (_e7783.y * 3812015801u)) ^ (_e7783.z * 2798796415u)) * 1597334677u);
                    let _e7798 = (f32(((_e7792 ^ (_e7792 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7801 = bitcast<vec3<u32>>(vec3<i32>((_e7683 + vec3<f32>(0f, 1f, 1f))));
                    let _e7810 = ((((_e7801.x * 1597334677u) ^ (_e7801.y * 3812015801u)) ^ (_e7801.z * 2798796415u)) * 1597334677u);
                    let _e7816 = (f32(((_e7810 ^ (_e7810 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7819 = bitcast<vec3<u32>>(vec3<i32>((_e7683 + vec3<f32>(1f, 1f, 1f))));
                    let _e7828 = ((((_e7819.x * 1597334677u) ^ (_e7819.y * 3812015801u)) ^ (_e7819.z * 2798796415u)) * 1597334677u);
                    let _e7838 = (_e7708 - _e7726);
                    let _e7840 = ((_e7838 - _e7744) + _e7762);
                    let _e7843 = (((_e7708 - _e7744) - _e7780) + _e7816);
                    let _e7845 = ((_e7838 - _e7780) + _e7798);
                    let _e7853 = ((((((((_e7707 * -0.000015259022f) + _e7726) + _e7744) - _e7762) + _e7780) - _e7798) - _e7816) + (f32(((_e7828 ^ (_e7828 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e7879 = (((_e7684 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e7684)) * vec3<f32>(((((_e7726 - _e7708) + (_e7840 * _e7688.y)) + (_e7845 * _e7688.z)) + ((_e7853 * _e7688.y) * _e7688.z)), ((((_e7744 - _e7708) + (_e7843 * _e7688.z)) + (_e7840 * _e7688.x)) + ((_e7853 * _e7688.z) * _e7688.x)), ((((_e7780 - _e7708) + (_e7845 * _e7688.x)) + (_e7843 * _e7688.y)) + ((_e7853 * _e7688.x) * _e7688.y))));
                    let _e7893 = (((vec4<f32>(_e7652, _e7670.x, _e7670.y, _e7670.z).yzw * (((4f * _e7675) * _e7675) * _e7675)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e7879.x, _e7879.y, _e7879.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e7455 * 2.9f))))) * ((0.25f * _e7445) * _e7457));
                    let _e7896 = dpdx(_e1361);
                    let _e7897 = dpdy(_e1361);
                    let _e7898 = cross(_e7897, _e1353);
                    let _e7900 = dot(_e7896, _e7898);
                    let _e7901 = abs(_e7900);
                    if (_e7901 < 0.00000000000000000001f) {
                        phi_37741_ = _e1353;
                        break;
                    }
                    phi_37741_ = normalize(((_e1353 * _e7901) - (((_e7898 * dot(_e7893, _e7450)) + (cross(_e1353, _e7896) * dot(_e7893, _e7451))) * sign(_e7900))));
                    break;
                }
            }
            let _e7912 = phi_37741_;
            let _e7914 = max(dot(_e7912, _e1363), 0.0001f);
            let _e7918 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e1786, vec3(_e3881));
            let _e7921 = global_23.member[3u];
            let _e7923 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e7921), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e7924 = (_e7921 > 0f);
            phi_21282_ = _e7924;
            if _e7924 {
                let _e7927 = global_23.member_1[0u];
                phi_21282_ = (_e7927 > 0f);
            }
            let _e7930 = phi_21282_;
            let _e7933 = global_23.member_1[3u];
            let _e7935 = (_e7930 && (_e7933 <= 0.5f));
            if _e7930 {
                let _e7938 = global_23.member_1[1u];
                phi_37742_ = _e7938;
            } else {
                phi_37742_ = 0f;
            }
            let _e7940 = phi_37742_;
            let _e7941 = (_e7940 > 0f);
            phi_37743_ = 0f;
            if (_e7935 || _e7941) {
                let _e7943 = fwidth(_e1368);
                let _e7945 = fwidth(_e1361);
                phi_37743_ = clamp((length(_e7943) / max(length(_e7945), 0.0000001f)), 0f, 400f);
            }
            let _e7951 = phi_37743_;
            let _e7952 = max(_e7951, 2f);
            if _e7935 {
                let _e7954 = global_23.member;
                let _e7958 = global_23.member_1[0u];
                phi_37744_ = 0i;
                loop {
                    let _e7963 = phi_37744_;
                    if (_e7963 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7967 = (((_e7954.xyz * (_e7958 * 0.5f)) * _e7951) * select(1.72f, 0.52f, (_e7963 == 0i)));
                        let _e7968 = (_e7967 * 1.3556262f);
                        local_3[_e7963] = cos(_e7968);
                        local_2[_e7963] = sin(_e7968);
                        let _e7973 = (_e7967 * 2.85697f);
                        local_1[_e7963] = cos(_e7973);
                        local[_e7963] = sin(_e7973);
                        phi_37744_ = (_e7963 + 1i);
                    }
                }
            }
            if _e7935 {
                phi_37750_ = normalize(mix(_e7912, _e1368, vec3(_e7923.x)));
            } else {
                phi_37750_ = _e7912;
            }
            let _e7984 = phi_37750_;
            if _e7935 {
                phi_37752_ = normalize(mix(_e7912, _e1368, vec3((_e7923.y * 0.6f))));
            } else {
                phi_37752_ = _e7912;
            }
            let _e7991 = phi_37752_;
            if _e7935 {
                phi_37754_ = normalize(mix(_e7912, _e1368, vec3((_e7923.z * 0.4f))));
            } else {
                phi_37754_ = _e7912;
            }
            let _e7998 = phi_37754_;
            let _e8000 = dot(_e7991, _e1357);
            let _e8002 = vec3<f32>(dot(_e7984, _e1357), _e8000, dot(_e7998, _e1357));
            if _e7935 {
                let _e8003 = clamp(_e8002, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e8007 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e8003 * _e8003)), vec3<f32>(0f, 0f, 0f)));
                phi_37756_ = vec3<f32>(0f, 0f, 0f);
                phi_37755_ = 0i;
                loop {
                    let _e8009 = phi_37756_;
                    let _e8011 = phi_37755_;
                    local_75 = _e8009;
                    if (_e8011 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8016 = local_3[_e8011];
                        let _e8019 = local_2[_e8011];
                        let _e8023 = local_3[_e8011];
                        let _e8025 = local_2[_e8011];
                        let _e8033 = local_1[_e8011];
                        let _e8036 = local[_e8011];
                        let _e8040 = local_1[_e8011];
                        let _e8042 = local[_e8011];
                        phi_37756_ = (_e8009 + ((((max(_e8003, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e8003 * _e8016) - (_e8007 * _e8019)), vec3<f32>(0f, 0f, 0f)) + max(((_e8003 * _e8023) + (_e8007 * _e8025)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e8003 * _e8033) - (_e8007 * _e8036)), vec3<f32>(0f, 0f, 0f)) + max(((_e8003 * _e8040) + (_e8007 * _e8042)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e8011 == 0i))));
                        phi_37755_ = (_e8011 + 1i);
                    }
                }
                let _e8056 = local_75;
                phi_37757_ = mix(max(_e8002, vec3<f32>(0f, 0f, 0f)), _e8056, _e7923);
            } else {
                phi_37757_ = vec3(max(_e8000, 0f));
            }
            let _e8061 = phi_37757_;
            let _e8063 = ((_e8061 * _e1793) * _e1784);
            switch bitcast<i32>(0u) {
                default: {
                    let _e8066 = clamp(dot(_e7912, _e1357), 0f, 1f);
                    if (_e8066 <= 0f) {
                        phi_37764_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e8069 = clamp(dot(_e7912, _e1365), 0f, 1f);
                    let _e8079 = global_23.member_2[0u];
                    let _e8081 = clamp((_e3883 * _e8079), 0.045f, 1f);
                    let _e8082 = (_e8081 * _e8081);
                    let _e8083 = (_e8082 * _e8082);
                    let _e8084 = (_e8069 * _e8069);
                    let _e8087 = ((_e8084 * (_e8083 - 1f)) + 1f);
                    let _e8091 = (_e7914 * _e7914);
                    let _e8092 = (1f - _e8083);
                    let _e8097 = (_e8066 * _e8066);
                    let _e8105 = ((_e8083 / ((3.1415927f * _e8087) * _e8087)) * (0.5f / max(((_e8066 * sqrt(((_e8091 * _e8092) + _e8083))) + (_e7914 * sqrt(((_e8097 * _e8092) + _e8083)))), 0.00001f)));
                    let _e8108 = global_23.member_2[3u];
                    phi_37763_ = _e8105;
                    if (_e8108 > 0.5f) {
                        let _e8112 = global_23.member_2[1u];
                        let _e8114 = clamp((_e3883 * _e8112), 0.045f, 1f);
                        let _e8115 = (_e8114 * _e8114);
                        let _e8116 = (_e8115 * _e8115);
                        let _e8119 = ((_e8084 * (_e8116 - 1f)) + 1f);
                        let _e8123 = (1f - _e8116);
                        let _e8138 = global_23.member_2[2u];
                        phi_37763_ = mix(_e8105, ((_e8116 / ((3.1415927f * _e8119) * _e8119)) * (0.5f / max(((_e8066 * sqrt(((_e8091 * _e8123) + _e8116))) + (_e7914 * sqrt(((_e8097 * _e8123) + _e8116)))), 0.00001f))), _e8138);
                    }
                    let _e8141 = phi_37763_;
                    phi_37764_ = ((_e7918 + ((vec3<f32>(1f, 1f, 1f) - _e7918) * pow((1f - clamp(dot(_e1363, _e1365), 0f, 1f)), 5f))) * ((_e8141 * 3.1415927f) * _e8066));
                    break;
                }
            }
            let _e8146 = phi_37764_;
            let _e8148 = ((_e8146 * _e1793) * _e1784);
            phi_21411_ = _e7941;
            if _e7941 {
                phi_21411_ = (dot(_e1368, _e1357) < 0.35f);
            }
            let _e8152 = phi_21411_;
            phi_21417_ = _e8152;
            if _e8152 {
                phi_21417_ = (_e1792 > 0f);
            }
            let _e8155 = phi_21417_;
            phi_38031_ = _e8063;
            if _e8155 {
                if _e1371 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e8159 = global.member_21[0u];
                            let _e8160 = i32(_e8159);
                            if ((_e1374 < 0.5f) || (_e8160 == 0i)) {
                                let _e8167 = global_23.member_1[1u];
                                let _e8170 = ((1200f / _e7952) / (0.6f + (6f * _e8167)));
                                let _e8172 = (-(_e8170) * _e8170);
                                phi_37823_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8172 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8172 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8172 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8172 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8172 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8172 * 0.13495277f))));
                                break;
                            }
                            let _e8197 = global.member_20;
                            let _e8202 = global.member_20[3u];
                            let _e8203 = (dot(_e8197.xyz, _e1361) + _e8202);
                            phi_37769_ = 0i;
                            loop {
                                let _e8205 = phi_37769_;
                                local_76 = _e8205;
                                local_77 = _e8205;
                                local_78 = _e8205;
                                local_79 = _e8205;
                                local_80 = _e8205;
                                local_81 = _e8205;
                                local_84 = _e8205;
                                local_85 = _e8205;
                                local_86 = _e8205;
                                let _e8207 = (_e8205 < (_e8160 - 1i));
                                phi_23104_ = _e8207;
                                if _e8207 {
                                    let _e8210 = global.member_16[_e8205];
                                    phi_23104_ = (_e8203 > _e8210);
                                }
                                let _e8213 = phi_23104_;
                                if _e8213 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_37769_ = (_e8205 + 1i);
                                }
                            }
                            let _e8217 = local_76;
                            let _e8219 = global.member_16[_e8217];
                            if (_e8203 > _e8219) {
                                let _e8224 = global_23.member_1[1u];
                                let _e8227 = ((1200f / _e7952) / (0.6f + (6f * _e8224)));
                                let _e8229 = (-(_e8227) * _e8227);
                                phi_37823_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8229 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8229 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8229 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8229 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8229 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8229 * 0.13495277f))));
                                break;
                            }
                            let _e8255 = local_77;
                            let _e8257 = global.member_18[_e8255];
                            let _e8261 = (_e1361 - (_e1368 * max((_e8257 * 2f), 0.004f)));
                            let _e8263 = (_e8261 + (_e1357 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e8267 = local_78;
                                    let _e8269 = global.member_14[_e8267];
                                    let _e8274 = (_e8269 * vec4<f32>(_e8263.x, _e8263.y, _e8263.z, 1f));
                                    let _e8276 = (_e8274.x < 0f);
                                    phi_23291_ = _e8276;
                                    local_83 = _e8269;
                                    if !(_e8276) {
                                        phi_23291_ = (_e8274.x > 1f);
                                    }
                                    let _e8280 = phi_23291_;
                                    phi_23298_ = _e8280;
                                    if !(_e8280) {
                                        phi_23298_ = (_e8274.y < 0f);
                                    }
                                    let _e8285 = phi_23298_;
                                    phi_23305_ = _e8285;
                                    if !(_e8285) {
                                        phi_23305_ = (_e8274.y > 1f);
                                    }
                                    let _e8290 = phi_23305_;
                                    if _e8290 {
                                        phi_37782_ = 1f;
                                        break;
                                    }
                                    let _e8292 = local_79;
                                    let _e8296 = local_80;
                                    let _e8302 = global.member_23;
                                    let _e8303 = _e8302.xy;
                                    let _e8304 = (vec2<f32>(f32((_e8292 & 1i)), f32((_e8296 >> bitcast<u32>(1i)))) * _e8303);
                                    let _e8309 = local_81;
                                    let _e8311 = global.member_19[_e8309];
                                    let _e8312 = (min(_e8274.z, 1f) - _e8311);
                                    let _e8315 = global.member_22;
                                    let _e8316 = _e8315.xy;
                                    let _e8317 = (_e8316 * 0.5f);
                                    let _e8319 = (_e8304 + (_e8274.xy * _e8303));
                                    let _e8320 = (_e8304 + _e8317);
                                    let _e8322 = ((_e8304 + _e8303) - _e8317);
                                    let _e8327 = vec4<f32>(_e8320.x, _e8320.y, _e8322.x, _e8322.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8331 = global.member_22[2u];
                                            let _e8332 = i32(_e8331);
                                            if (_e8332 <= 0i) {
                                                let _e8336 = clamp(_e8319, _e8327.xy, _e8327.zw);
                                                let _e8341 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8336.x, _e8336.y, _e8312).xy, _e8312);
                                                phi_37781_ = _e8341;
                                                break;
                                            }
                                            let _e8343 = ((_e8319 / _e8316) + vec2<f32>(0.5f, 0.5f));
                                            let _e8344 = floor(_e8343);
                                            let _e8345 = (_e8343 - _e8344);
                                            let _e8347 = (_e8332 == 1i);
                                            if _e8347 {
                                                let _e8348 = (_e8345 * 2f);
                                                local_32[0i] = (vec2<f32>(3f, 3f) - _e8348);
                                                local_32[1i] = (vec2<f32>(1f, 1f) + _e8348);
                                                let _e8354 = local_32[0i];
                                                local_33[0i] = (((vec2<f32>(2f, 2f) - _e8345) / _e8354) - vec2<f32>(1f, 1f));
                                                let _e8358 = local_32[1i];
                                                local_33[1i] = ((_e8345 / _e8358) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e8362 = (_e8345 * 3f);
                                                local_32[0i] = (vec2<f32>(4f, 4f) - _e8362);
                                                local_32[1i] = vec2<f32>(7f, 7f);
                                                local_32[2i] = (vec2<f32>(1f, 1f) + _e8362);
                                                let _e8370 = local_32[0i];
                                                local_33[0i] = (((vec2<f32>(3f, 3f) - (_e8345 * 2f)) / _e8370) - vec2<f32>(2f, 2f));
                                                let _e8375 = local_32[1i];
                                                local_33[1i] = ((vec2<f32>(3f, 3f) + _e8345) / _e8375);
                                                let _e8378 = local_32[2i];
                                                local_33[2i] = ((_e8345 / _e8378) + vec2<f32>(2f, 2f));
                                            }
                                            let _e8383 = select(3i, 2i, _e8347);
                                            phi_37774_ = 0f;
                                            phi_37771_ = 0i;
                                            loop {
                                                let _e8385 = phi_37774_;
                                                let _e8387 = phi_37771_;
                                                local_82 = _e8385;
                                                if (_e8387 < _e8383) {
                                                    phi_37780_ = _e8385;
                                                    phi_37777_ = 0i;
                                                    loop {
                                                        let _e8390 = phi_37780_;
                                                        let _e8392 = phi_37777_;
                                                        local_111 = _e8390;
                                                        if (_e8392 < _e8383) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e8396 = local_33[_e8392][0u];
                                                            let _e8399 = local_33[_e8387][1u];
                                                            let _e8405 = clamp((_e8316 * ((_e8344 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8396, _e8399))), _e8327.xy, _e8327.zw);
                                                            let _e8408 = local_32[_e8392][0u];
                                                            let _e8411 = local_32[_e8387][1u];
                                                            let _e8417 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8405.x, _e8405.y, _e8312).xy, _e8312);
                                                            phi_37780_ = (_e8390 + ((_e8408 * _e8411) * _e8417));
                                                            phi_37777_ = (_e8392 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e13970 = local_111;
                                                    phi_37774_ = _e13970;
                                                    phi_37771_ = (_e8387 + 1i);
                                                }
                                            }
                                            let _e8423 = local_82;
                                            phi_37781_ = (_e8423 * select(0.0069444445f, 0.0625f, _e8347));
                                            break;
                                        }
                                    }
                                    let _e8426 = phi_37781_;
                                    phi_37782_ = _e8426;
                                    break;
                                }
                            }
                            let _e8428 = phi_37782_;
                            if (_e8428 <= 0f) {
                                phi_37823_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_37785_ = vec3<f32>(1f, 1f, 1f);
                            phi_37784_ = vec3<f32>(0f, 0f, 0f);
                            phi_37783_ = 0i;
                            loop {
                                let _e8431 = phi_37785_;
                                let _e8433 = phi_37784_;
                                let _e8435 = phi_37783_;
                                local_115 = _e8433;
                                if (_e8435 < 4i) {
                                    local_34 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e8438 = local_34[_e8435];
                                    let _e8442 = global_23.member_1[1u];
                                    let _e8445 = ((_e8438 * 1000f) / (0.6f + (6f * _e8442)));
                                    let _e8447 = (-(_e8445) * _e8445);
                                    let _e8470 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8447 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8447 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8447 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8447 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8447 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8447 * 0.13495277f))));
                                    local_35 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e8473 = local_35[_e8435];
                                    let _e8475 = (_e8261 + (_e1357 * _e8473));
                                    local_112 = _e8470;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8482 = local_83;
                                            let _e8483 = (_e8482 * vec4<f32>(_e8475.x, _e8475.y, _e8475.z, 1f));
                                            let _e8485 = (_e8483.x < 0f);
                                            phi_23623_ = _e8485;
                                            if !(_e8485) {
                                                phi_23623_ = (_e8483.x > 1f);
                                            }
                                            let _e8489 = phi_23623_;
                                            phi_23630_ = _e8489;
                                            if !(_e8489) {
                                                phi_23630_ = (_e8483.y < 0f);
                                            }
                                            let _e8494 = phi_23630_;
                                            phi_23637_ = _e8494;
                                            if !(_e8494) {
                                                phi_23637_ = (_e8483.y > 1f);
                                            }
                                            let _e8499 = phi_23637_;
                                            if _e8499 {
                                                phi_37806_ = 1f;
                                                break;
                                            }
                                            let _e8501 = local_84;
                                            let _e8505 = local_85;
                                            let _e8511 = global.member_23;
                                            let _e8512 = _e8511.xy;
                                            let _e8513 = (vec2<f32>(f32((_e8501 & 1i)), f32((_e8505 >> bitcast<u32>(1i)))) * _e8512);
                                            let _e8518 = local_86;
                                            let _e8520 = global.member_19[_e8518];
                                            let _e8521 = (min(_e8483.z, 1f) - _e8520);
                                            let _e8524 = global.member_22;
                                            let _e8525 = _e8524.xy;
                                            let _e8526 = (_e8525 * 0.5f);
                                            let _e8528 = (_e8513 + (_e8483.xy * _e8512));
                                            let _e8529 = (_e8513 + _e8526);
                                            let _e8531 = ((_e8513 + _e8512) - _e8526);
                                            let _e8536 = vec4<f32>(_e8529.x, _e8529.y, _e8531.x, _e8531.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e8540 = global.member_22[2u];
                                                    let _e8541 = i32(_e8540);
                                                    if (_e8541 <= 0i) {
                                                        let _e8545 = clamp(_e8528, _e8536.xy, _e8536.zw);
                                                        let _e8550 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8545.x, _e8545.y, _e8521).xy, _e8521);
                                                        phi_37805_ = _e8550;
                                                        break;
                                                    }
                                                    let _e8552 = ((_e8528 / _e8525) + vec2<f32>(0.5f, 0.5f));
                                                    let _e8553 = floor(_e8552);
                                                    let _e8554 = (_e8552 - _e8553);
                                                    let _e8556 = (_e8541 == 1i);
                                                    if _e8556 {
                                                        let _e8557 = (_e8554 * 2f);
                                                        local_30[0i] = (vec2<f32>(3f, 3f) - _e8557);
                                                        local_30[1i] = (vec2<f32>(1f, 1f) + _e8557);
                                                        let _e8563 = local_30[0i];
                                                        local_31[0i] = (((vec2<f32>(2f, 2f) - _e8554) / _e8563) - vec2<f32>(1f, 1f));
                                                        let _e8567 = local_30[1i];
                                                        local_31[1i] = ((_e8554 / _e8567) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e8571 = (_e8554 * 3f);
                                                        local_30[0i] = (vec2<f32>(4f, 4f) - _e8571);
                                                        local_30[1i] = vec2<f32>(7f, 7f);
                                                        local_30[2i] = (vec2<f32>(1f, 1f) + _e8571);
                                                        let _e8579 = local_30[0i];
                                                        local_31[0i] = (((vec2<f32>(3f, 3f) - (_e8554 * 2f)) / _e8579) - vec2<f32>(2f, 2f));
                                                        let _e8584 = local_30[1i];
                                                        local_31[1i] = ((vec2<f32>(3f, 3f) + _e8554) / _e8584);
                                                        let _e8587 = local_30[2i];
                                                        local_31[2i] = ((_e8554 / _e8587) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e8592 = select(3i, 2i, _e8556);
                                                    phi_37798_ = 0f;
                                                    phi_37795_ = 0i;
                                                    loop {
                                                        let _e8594 = phi_37798_;
                                                        let _e8596 = phi_37795_;
                                                        local_87 = _e8594;
                                                        if (_e8596 < _e8592) {
                                                            phi_37804_ = _e8594;
                                                            phi_37801_ = 0i;
                                                            loop {
                                                                let _e8599 = phi_37804_;
                                                                let _e8601 = phi_37801_;
                                                                local_114 = _e8599;
                                                                if (_e8601 < _e8592) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e8605 = local_31[_e8601][0u];
                                                                    let _e8608 = local_31[_e8596][1u];
                                                                    let _e8614 = clamp((_e8525 * ((_e8553 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8605, _e8608))), _e8536.xy, _e8536.zw);
                                                                    let _e8617 = local_30[_e8601][0u];
                                                                    let _e8620 = local_30[_e8596][1u];
                                                                    let _e8626 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8614.x, _e8614.y, _e8521).xy, _e8521);
                                                                    phi_37804_ = (_e8599 + ((_e8617 * _e8620) * _e8626));
                                                                    phi_37801_ = (_e8601 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e13993 = local_114;
                                                            phi_37798_ = _e13993;
                                                            phi_37795_ = (_e8596 + 1i);
                                                        }
                                                    }
                                                    let _e8632 = local_87;
                                                    phi_37805_ = (_e8632 * select(0.0069444445f, 0.0625f, _e8556));
                                                    break;
                                                }
                                            }
                                            let _e8635 = phi_37805_;
                                            phi_37806_ = _e8635;
                                            break;
                                        }
                                    }
                                    let _e8637 = phi_37806_;
                                    local_113 = (_e8433 + ((_e8431 - _e8470) * _e8637));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e13979 = local_112;
                                    phi_37785_ = _e13979;
                                    let _e13982 = local_113;
                                    phi_37784_ = _e13982;
                                    phi_37783_ = (_e8435 + 1i);
                                }
                            }
                            let _e14002 = local_115;
                            phi_37823_ = _e14002;
                            break;
                        }
                    }
                    let _e8642 = phi_37823_;
                    phi_37824_ = _e8642;
                } else {
                    let _e8646 = global_23.member_1[1u];
                    let _e8649 = ((1200f / _e7952) / (0.6f + (6f * _e8646)));
                    let _e8651 = (-(_e8649) * _e8649);
                    phi_37824_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8651 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8651 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8651 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8651 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8651 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8651 * 0.13495277f))));
                }
                let _e8676 = phi_37824_;
                phi_38031_ = (_e8063 + ((_e8676 * _e1793) * ((clamp((0.3f - dot(_e1368, _e1357)), 0f, 1f) * _e7940) * 2f)));
            }
            let _e8686 = phi_38031_;
            let _e8689 = global.member_13[3u];
            phi_38065_ = _e8148;
            phi_38030_ = _e8686;
            if (_e8689 > 0.5f) {
                let _e8692 = global.member_11;
                let _e8697 = global.member_11[3u];
                let _e8699 = global_20;
                let _e8702 = global.member_12;
                let _e8707 = global.member_13;
                let _e8710 = clamp(floor((_e8699.xy * _e8702.xy)), vec2<f32>(0f, 0f), (_e8707.xy - vec2<f32>(1f, 1f)));
                let _e8715 = global.member_12[2u];
                let _e8719 = global.member_12[3u];
                let _e8724 = global.member_13[2u];
                let _e8729 = global.member_13[1u];
                let _e8735 = global.member_13[0u];
                let _e8739 = u32(((((clamp(floor(((log2(max((dot(_e8692.xyz, _e1361) + _e8697), 0.000001f)) * _e8715) + _e8719)), 0f, (_e8724 - 1f)) * _e8729) + _e8710.y) * _e8735) + _e8710.x));
                let _e8746 = global_21.member[(_e8739 >> bitcast<u32>(2i))][(_e8739 & 3u)];
                let _e8747 = (_e8746 & 65535u);
                phi_38090_ = _e8148;
                phi_38032_ = _e8686;
                phi_37850_ = _e8747;
                loop {
                    let _e8751 = phi_38090_;
                    let _e8753 = phi_38032_;
                    let _e8755 = phi_37850_;
                    local_127 = _e8751;
                    local_128 = _e8753;
                    if (_e8755 < (_e8747 + (_e8746 >> bitcast<u32>(16i)))) {
                        let _e8758 = (_e8755 / 3u);
                        let _e8765 = global_22.member[(_e8758 >> bitcast<u32>(2i))][(_e8758 & 3u)];
                        let _e8771 = ((_e8765 >> bitcast<u32>(((_e8755 - (_e8758 * 3u)) * 10u))) & 1023u);
                        let _e8774 = global_16.member[_e8771];
                        let _e8776 = (_e8774.xyz - _e1361);
                        let _e8777 = dot(_e8776, _e8776);
                        let _e8779 = (_e8777 * _e8774.w);
                        let _e8782 = clamp((1f - (_e8779 * _e8779)), 0f, 1f);
                        let _e8785 = (_e8776 * inverseSqrt(max(_e8777, 0.00000001f)));
                        let _e8788 = global_18.member[_e8771];
                        let _e8791 = global_19.member[_e8771];
                        let _e8799 = clamp(((dot(-(_e8785), _e8791.xyz) * _e8788.w) + _e8791.w), 0f, 1f);
                        let _e8806 = (_e8788.xyz * ((((_e8782 * _e8782) * _e8799) * _e8799) / max(_e8777, 0.0001f)));
                        if _e1371 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e8810 = global.member_21[2u];
                                    let _e8811 = u32(_e8810);
                                    if (_e8771 < _e8811) {
                                        let _e8815 = global.member_26[_e8771];
                                        let _e8818 = global.member_15[_e8771];
                                        let _e8827 = (_e8815.z * max((_e8818 * vec4<f32>(_e1361.x, _e1361.y, _e1361.z, 1f)).w, 0f));
                                        let _e8830 = global.member_25[0u];
                                        let _e8836 = global.member_25[1u];
                                        let _e8839 = ((_e1361 + (_e1368 * (_e8827 * _e8830))) + (_e8785 * (_e8827 * _e8836)));
                                        let _e8844 = (_e8818 * vec4<f32>(_e8839.x, _e8839.y, _e8839.z, 1f));
                                        if (_e8844.w <= 0f) {
                                            phi_38143_ = 1f;
                                            break;
                                        }
                                        let _e8849 = (_e8844.xyz / vec3(_e8844.w));
                                        let _e8851 = (_e8849.x < 0f);
                                        phi_24177_ = _e8851;
                                        if !(_e8851) {
                                            phi_24177_ = (_e8849.x > 1f);
                                        }
                                        let _e8855 = phi_24177_;
                                        phi_24184_ = _e8855;
                                        if !(_e8855) {
                                            phi_24184_ = (_e8849.y < 0f);
                                        }
                                        let _e8860 = phi_24184_;
                                        phi_24191_ = _e8860;
                                        if !(_e8860) {
                                            phi_24191_ = (_e8849.y > 1f);
                                        }
                                        let _e8865 = phi_24191_;
                                        phi_24198_ = _e8865;
                                        if !(_e8865) {
                                            phi_24198_ = (_e8849.z > 1f);
                                        }
                                        let _e8870 = phi_24198_;
                                        if _e8870 {
                                            phi_38143_ = 1f;
                                            break;
                                        }
                                        let _e8873 = _e8815.xy;
                                        let _e8875 = global.member_23;
                                        let _e8876 = _e8875.zw;
                                        let _e8878 = global.member_22;
                                        let _e8879 = _e8878.xy;
                                        let _e8880 = (_e8879 * 0.5f);
                                        let _e8882 = (_e8873 + (_e8849.xy * _e8876));
                                        let _e8883 = (_e8873 + _e8880);
                                        let _e8885 = ((_e8873 + _e8876) - _e8880);
                                        let _e8890 = vec4<f32>(_e8883.x, _e8883.y, _e8885.x, _e8885.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e8894 = global.member_22[2u];
                                                let _e8895 = i32(_e8894);
                                                if (_e8895 <= 0i) {
                                                    let _e8899 = clamp(_e8882, _e8890.xy, _e8890.zw);
                                                    let _e8904 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8899.x, _e8899.y, _e8849.z).xy, _e8849.z);
                                                    phi_38142_ = _e8904;
                                                    break;
                                                }
                                                let _e8906 = ((_e8882 / _e8879) + vec2<f32>(0.5f, 0.5f));
                                                let _e8907 = floor(_e8906);
                                                let _e8908 = (_e8906 - _e8907);
                                                let _e8910 = (_e8895 == 1i);
                                                if _e8910 {
                                                    let _e8911 = (_e8908 * 2f);
                                                    local_26[0i] = (vec2<f32>(3f, 3f) - _e8911);
                                                    local_26[1i] = (vec2<f32>(1f, 1f) + _e8911);
                                                    let _e8917 = local_26[0i];
                                                    local_27[0i] = (((vec2<f32>(2f, 2f) - _e8908) / _e8917) - vec2<f32>(1f, 1f));
                                                    let _e8921 = local_26[1i];
                                                    local_27[1i] = ((_e8908 / _e8921) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e8925 = (_e8908 * 3f);
                                                    local_26[0i] = (vec2<f32>(4f, 4f) - _e8925);
                                                    local_26[1i] = vec2<f32>(7f, 7f);
                                                    local_26[2i] = (vec2<f32>(1f, 1f) + _e8925);
                                                    let _e8933 = local_26[0i];
                                                    local_27[0i] = (((vec2<f32>(3f, 3f) - (_e8908 * 2f)) / _e8933) - vec2<f32>(2f, 2f));
                                                    let _e8938 = local_26[1i];
                                                    local_27[1i] = ((vec2<f32>(3f, 3f) + _e8908) / _e8938);
                                                    let _e8941 = local_26[2i];
                                                    local_27[2i] = ((_e8908 / _e8941) + vec2<f32>(2f, 2f));
                                                }
                                                let _e8946 = select(3i, 2i, _e8910);
                                                phi_38135_ = 0f;
                                                phi_38132_ = 0i;
                                                loop {
                                                    let _e8948 = phi_38135_;
                                                    let _e8950 = phi_38132_;
                                                    local_88 = _e8948;
                                                    if (_e8950 < _e8946) {
                                                        phi_38141_ = _e8948;
                                                        phi_38138_ = 0i;
                                                        loop {
                                                            let _e8953 = phi_38141_;
                                                            let _e8955 = phi_38138_;
                                                            local_118 = _e8953;
                                                            if (_e8955 < _e8946) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8959 = local_27[_e8955][0u];
                                                                let _e8962 = local_27[_e8950][1u];
                                                                let _e8968 = clamp((_e8879 * ((_e8907 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8959, _e8962))), _e8890.xy, _e8890.zw);
                                                                let _e8971 = local_26[_e8955][0u];
                                                                let _e8974 = local_26[_e8950][1u];
                                                                let _e8980 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8968.x, _e8968.y, _e8849.z).xy, _e8849.z);
                                                                phi_38141_ = (_e8953 + ((_e8971 * _e8974) * _e8980));
                                                                phi_38138_ = (_e8955 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e14018 = local_118;
                                                        phi_38135_ = _e14018;
                                                        phi_38132_ = (_e8950 + 1i);
                                                    }
                                                }
                                                let _e8986 = local_88;
                                                phi_38142_ = (_e8986 * select(0.0069444445f, 0.0625f, _e8910));
                                                break;
                                            }
                                        }
                                        let _e8989 = phi_38142_;
                                        phi_38143_ = _e8989;
                                        break;
                                    }
                                    let _e8990 = (_e8771 - _e8811);
                                    let _e8993 = global.member_21[3u];
                                    if (_e8990 >= u32(_e8993)) {
                                        phi_38143_ = 1f;
                                        break;
                                    }
                                    let _e8998 = global.member_27[_e8990];
                                    let _e9001 = global.member_28[_e8990];
                                    let _e9003 = _e8998.xyz;
                                    let _e9006 = (_e8998.w * length((_e1361 - _e9003)));
                                    let _e9009 = global.member_25[0u];
                                    let _e9015 = global.member_25[1u];
                                    let _e9019 = (((_e1361 + (_e1368 * (_e9006 * _e9009))) + (_e8785 * (_e9006 * _e9015))) - _e9003);
                                    let _e9020 = abs(_e9019);
                                    let _e9023 = (_e9020.x >= _e9020.y);
                                    phi_24268_ = _e9023;
                                    if _e9023 {
                                        phi_24268_ = (_e9020.x >= _e9020.z);
                                    }
                                    let _e9027 = phi_24268_;
                                    if _e9027 {
                                        phi_38119_ = select(1i, 0i, (_e9019.x > 0f));
                                        phi_38117_ = _e9020.x;
                                    } else {
                                        let _e9032 = (_e9020.y >= _e9020.z);
                                        if _e9032 {
                                            phi_38120_ = select(3i, 2i, (_e9019.y > 0f));
                                        } else {
                                            phi_38120_ = select(5i, 4i, (_e9019.z > 0f));
                                        }
                                        let _e9040 = phi_38120_;
                                        phi_38119_ = _e9040;
                                        phi_38117_ = select(_e9020.z, _e9020.y, _e9032);
                                    }
                                    let _e9043 = phi_38119_;
                                    let _e9045 = phi_38117_;
                                    if (_e9045 <= 0f) {
                                        phi_38143_ = 1f;
                                        break;
                                    }
                                    local_28 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e9048 = local_28[_e9043];
                                    local_29 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e9051 = local_29[_e9043];
                                    let _e9056 = global.member_24[2u];
                                    let _e9059 = (vec2<f32>(dot(_e9019, _e9048), dot(_e9019, _e9051)) / vec2((_e9045 * _e9056)));
                                    let _e9063 = (_e9001.z + (_e9001.w / _e9045));
                                    if (_e9063 > 1f) {
                                        phi_38143_ = 1f;
                                        break;
                                    }
                                    let _e9078 = global.member_24;
                                    let _e9079 = _e9078.xy;
                                    let _e9081 = (_e9001.xy + (vec2<f32>(f32((_e9043 - (i32(floor((f32(_e9043) / f32(3i)))) * 3i))), f32((_e9043 / 3i))) * _e9079));
                                    let _e9090 = global.member_22;
                                    let _e9091 = _e9090.xy;
                                    let _e9092 = (_e9091 * 0.5f);
                                    let _e9094 = (_e9081 + (vec2<f32>((0.5f + (0.5f * _e9059.x)), (0.5f - (0.5f * _e9059.y))) * _e9079));
                                    let _e9095 = (_e9081 + _e9092);
                                    let _e9097 = ((_e9081 + _e9079) - _e9092);
                                    let _e9102 = vec4<f32>(_e9095.x, _e9095.y, _e9097.x, _e9097.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e9106 = global.member_22[2u];
                                            let _e9107 = i32(_e9106);
                                            if (_e9107 <= 0i) {
                                                let _e9111 = clamp(_e9094, _e9102.xy, _e9102.zw);
                                                let _e9116 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9111.x, _e9111.y, _e9063).xy, _e9063);
                                                phi_38131_ = _e9116;
                                                break;
                                            }
                                            let _e9118 = ((_e9094 / _e9091) + vec2<f32>(0.5f, 0.5f));
                                            let _e9119 = floor(_e9118);
                                            let _e9120 = (_e9118 - _e9119);
                                            let _e9122 = (_e9107 == 1i);
                                            if _e9122 {
                                                let _e9123 = (_e9120 * 2f);
                                                local_24[0i] = (vec2<f32>(3f, 3f) - _e9123);
                                                local_24[1i] = (vec2<f32>(1f, 1f) + _e9123);
                                                let _e9129 = local_24[0i];
                                                local_25[0i] = (((vec2<f32>(2f, 2f) - _e9120) / _e9129) - vec2<f32>(1f, 1f));
                                                let _e9133 = local_24[1i];
                                                local_25[1i] = ((_e9120 / _e9133) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e9137 = (_e9120 * 3f);
                                                local_24[0i] = (vec2<f32>(4f, 4f) - _e9137);
                                                local_24[1i] = vec2<f32>(7f, 7f);
                                                local_24[2i] = (vec2<f32>(1f, 1f) + _e9137);
                                                let _e9145 = local_24[0i];
                                                local_25[0i] = (((vec2<f32>(3f, 3f) - (_e9120 * 2f)) / _e9145) - vec2<f32>(2f, 2f));
                                                let _e9150 = local_24[1i];
                                                local_25[1i] = ((vec2<f32>(3f, 3f) + _e9120) / _e9150);
                                                let _e9153 = local_24[2i];
                                                local_25[2i] = ((_e9120 / _e9153) + vec2<f32>(2f, 2f));
                                            }
                                            let _e9158 = select(3i, 2i, _e9122);
                                            phi_38124_ = 0f;
                                            phi_38121_ = 0i;
                                            loop {
                                                let _e9160 = phi_38124_;
                                                let _e9162 = phi_38121_;
                                                local_89 = _e9160;
                                                if (_e9162 < _e9158) {
                                                    phi_38130_ = _e9160;
                                                    phi_38127_ = 0i;
                                                    loop {
                                                        let _e9165 = phi_38130_;
                                                        let _e9167 = phi_38127_;
                                                        local_119 = _e9165;
                                                        if (_e9167 < _e9158) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9171 = local_25[_e9167][0u];
                                                            let _e9174 = local_25[_e9162][1u];
                                                            let _e9180 = clamp((_e9091 * ((_e9119 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9171, _e9174))), _e9102.xy, _e9102.zw);
                                                            let _e9183 = local_24[_e9167][0u];
                                                            let _e9186 = local_24[_e9162][1u];
                                                            let _e9192 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9180.x, _e9180.y, _e9063).xy, _e9063);
                                                            phi_38130_ = (_e9165 + ((_e9183 * _e9186) * _e9192));
                                                            phi_38127_ = (_e9167 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e14030 = local_119;
                                                    phi_38124_ = _e14030;
                                                    phi_38121_ = (_e9162 + 1i);
                                                }
                                            }
                                            let _e9198 = local_89;
                                            phi_38131_ = (_e9198 * select(0.0069444445f, 0.0625f, _e9122));
                                            break;
                                        }
                                    }
                                    let _e9201 = phi_38131_;
                                    phi_38143_ = _e9201;
                                    break;
                                }
                            }
                            let _e9203 = phi_38143_;
                            phi_38144_ = _e9203;
                        } else {
                            phi_38144_ = 1f;
                        }
                        let _e9205 = phi_38144_;
                        let _e9207 = dot(_e7991, _e8785);
                        let _e9209 = vec3<f32>(dot(_e7984, _e8785), _e9207, dot(_e7998, _e8785));
                        if _e7935 {
                            let _e9210 = clamp(_e9209, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e9214 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e9210 * _e9210)), vec3<f32>(0f, 0f, 0f)));
                            phi_38146_ = vec3<f32>(0f, 0f, 0f);
                            phi_38145_ = 0i;
                            loop {
                                let _e9216 = phi_38146_;
                                let _e9218 = phi_38145_;
                                local_90 = _e9216;
                                if (_e9218 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e9223 = local_3[_e9218];
                                    let _e9226 = local_2[_e9218];
                                    let _e9230 = local_3[_e9218];
                                    let _e9232 = local_2[_e9218];
                                    let _e9240 = local_1[_e9218];
                                    let _e9243 = local[_e9218];
                                    let _e9247 = local_1[_e9218];
                                    let _e9249 = local[_e9218];
                                    phi_38146_ = (_e9216 + ((((max(_e9210, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e9210 * _e9223) - (_e9214 * _e9226)), vec3<f32>(0f, 0f, 0f)) + max(((_e9210 * _e9230) + (_e9214 * _e9232)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e9210 * _e9240) - (_e9214 * _e9243)), vec3<f32>(0f, 0f, 0f)) + max(((_e9210 * _e9247) + (_e9214 * _e9249)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e9218 == 0i))));
                                    phi_38145_ = (_e9218 + 1i);
                                }
                            }
                            let _e9263 = local_90;
                            phi_38147_ = mix(max(_e9209, vec3<f32>(0f, 0f, 0f)), _e9263, _e7923);
                        } else {
                            phi_38147_ = vec3(max(_e9207, 0f));
                        }
                        let _e9268 = phi_38147_;
                        let _e9271 = (_e8753 + ((_e9268 * _e8806) * _e9205));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e9274 = normalize((_e8785 + _e1363));
                                let _e9276 = clamp(dot(_e7912, _e8785), 0f, 1f);
                                if (_e9276 <= 0f) {
                                    phi_38187_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e9279 = clamp(dot(_e7912, _e9274), 0f, 1f);
                                let _e9289 = global_23.member_2[0u];
                                let _e9291 = clamp((_e3883 * _e9289), 0.045f, 1f);
                                let _e9292 = (_e9291 * _e9291);
                                let _e9293 = (_e9292 * _e9292);
                                let _e9294 = (_e9279 * _e9279);
                                let _e9297 = ((_e9294 * (_e9293 - 1f)) + 1f);
                                let _e9301 = (_e7914 * _e7914);
                                let _e9302 = (1f - _e9293);
                                let _e9307 = (_e9276 * _e9276);
                                let _e9315 = ((_e9293 / ((3.1415927f * _e9297) * _e9297)) * (0.5f / max(((_e9276 * sqrt(((_e9301 * _e9302) + _e9293))) + (_e7914 * sqrt(((_e9307 * _e9302) + _e9293)))), 0.00001f)));
                                let _e9318 = global_23.member_2[3u];
                                phi_38186_ = _e9315;
                                if (_e9318 > 0.5f) {
                                    let _e9322 = global_23.member_2[1u];
                                    let _e9324 = clamp((_e3883 * _e9322), 0.045f, 1f);
                                    let _e9325 = (_e9324 * _e9324);
                                    let _e9326 = (_e9325 * _e9325);
                                    let _e9329 = ((_e9294 * (_e9326 - 1f)) + 1f);
                                    let _e9333 = (1f - _e9326);
                                    let _e9348 = global_23.member_2[2u];
                                    phi_38186_ = mix(_e9315, ((_e9326 / ((3.1415927f * _e9329) * _e9329)) * (0.5f / max(((_e9276 * sqrt(((_e9301 * _e9333) + _e9326))) + (_e7914 * sqrt(((_e9307 * _e9333) + _e9326)))), 0.00001f))), _e9348);
                                }
                                let _e9351 = phi_38186_;
                                phi_38187_ = ((_e7918 + ((vec3<f32>(1f, 1f, 1f) - _e7918) * pow((1f - clamp(dot(_e1363, _e9274), 0f, 1f)), 5f))) * ((_e9351 * 3.1415927f) * _e9276));
                                break;
                            }
                        }
                        let _e9356 = phi_38187_;
                        local_116 = (_e8751 + ((_e9356 * _e8806) * _e9205));
                        phi_21530_ = _e7941;
                        if _e7941 {
                            phi_21530_ = (dot(_e1368, _e8785) < 0.35f);
                        }
                        let _e9363 = phi_21530_;
                        phi_39791_ = _e9271;
                        if _e9363 {
                            if _e1371 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e9367 = global.member_21[2u];
                                        let _e9370 = global.member_21[3u];
                                        if (_e8771 >= u32((_e9367 + _e9370))) {
                                            let _e9377 = global_23.member_1[1u];
                                            let _e9380 = ((1200f / _e7952) / (0.6f + (6f * _e9377)));
                                            let _e9382 = (-(_e9380) * _e9380);
                                            phi_38298_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9382 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9382 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9382 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9382 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9382 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9382 * 0.13495277f))));
                                            break;
                                        }
                                        let _e9407 = (_e1361 - (_e1368 * 0.004f));
                                        let _e9409 = (_e9407 + (_e8785 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e9411 = u32(_e9367);
                                                let _e9412 = (_e8771 < _e9411);
                                                local_93 = _e9412;
                                                local_95 = _e9411;
                                                if _e9412 {
                                                    let _e9415 = global.member_26[_e8771];
                                                    let _e9418 = global.member_15[_e8771];
                                                    let _e9427 = (_e9415.z * max((_e9418 * vec4<f32>(_e9409.x, _e9409.y, _e9409.z, 1f)).w, 0f));
                                                    let _e9430 = global.member_25[0u];
                                                    let _e9436 = global.member_25[1u];
                                                    let _e9439 = ((_e9409 + (_e1368 * (_e9427 * _e9430))) + (_e8785 * (_e9427 * _e9436)));
                                                    let _e9444 = (_e9418 * vec4<f32>(_e9439.x, _e9439.y, _e9439.z, 1f));
                                                    if (_e9444.w <= 0f) {
                                                        phi_38235_ = 1f;
                                                        break;
                                                    }
                                                    let _e9449 = (_e9444.xyz / vec3(_e9444.w));
                                                    let _e9451 = (_e9449.x < 0f);
                                                    phi_25338_ = _e9451;
                                                    if !(_e9451) {
                                                        phi_25338_ = (_e9449.x > 1f);
                                                    }
                                                    let _e9455 = phi_25338_;
                                                    phi_25345_ = _e9455;
                                                    if !(_e9455) {
                                                        phi_25345_ = (_e9449.y < 0f);
                                                    }
                                                    let _e9460 = phi_25345_;
                                                    phi_25352_ = _e9460;
                                                    if !(_e9460) {
                                                        phi_25352_ = (_e9449.y > 1f);
                                                    }
                                                    let _e9465 = phi_25352_;
                                                    phi_25359_ = _e9465;
                                                    if !(_e9465) {
                                                        phi_25359_ = (_e9449.z > 1f);
                                                    }
                                                    let _e9470 = phi_25359_;
                                                    if _e9470 {
                                                        phi_38235_ = 1f;
                                                        break;
                                                    }
                                                    let _e9473 = _e9415.xy;
                                                    let _e9475 = global.member_23;
                                                    let _e9476 = _e9475.zw;
                                                    let _e9478 = global.member_22;
                                                    let _e9479 = _e9478.xy;
                                                    let _e9480 = (_e9479 * 0.5f);
                                                    let _e9482 = (_e9473 + (_e9449.xy * _e9476));
                                                    let _e9483 = (_e9473 + _e9480);
                                                    let _e9485 = ((_e9473 + _e9476) - _e9480);
                                                    let _e9490 = vec4<f32>(_e9483.x, _e9483.y, _e9485.x, _e9485.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e9494 = global.member_22[2u];
                                                            let _e9495 = i32(_e9494);
                                                            if (_e9495 <= 0i) {
                                                                let _e9499 = clamp(_e9482, _e9490.xy, _e9490.zw);
                                                                let _e9504 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9499.x, _e9499.y, _e9449.z).xy, _e9449.z);
                                                                phi_38234_ = _e9504;
                                                                break;
                                                            }
                                                            let _e9506 = ((_e9482 / _e9479) + vec2<f32>(0.5f, 0.5f));
                                                            let _e9507 = floor(_e9506);
                                                            let _e9508 = (_e9506 - _e9507);
                                                            let _e9510 = (_e9495 == 1i);
                                                            if _e9510 {
                                                                let _e9511 = (_e9508 * 2f);
                                                                local_18[0i] = (vec2<f32>(3f, 3f) - _e9511);
                                                                local_18[1i] = (vec2<f32>(1f, 1f) + _e9511);
                                                                let _e9517 = local_18[0i];
                                                                local_19[0i] = (((vec2<f32>(2f, 2f) - _e9508) / _e9517) - vec2<f32>(1f, 1f));
                                                                let _e9521 = local_18[1i];
                                                                local_19[1i] = ((_e9508 / _e9521) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e9525 = (_e9508 * 3f);
                                                                local_18[0i] = (vec2<f32>(4f, 4f) - _e9525);
                                                                local_18[1i] = vec2<f32>(7f, 7f);
                                                                local_18[2i] = (vec2<f32>(1f, 1f) + _e9525);
                                                                let _e9533 = local_18[0i];
                                                                local_19[0i] = (((vec2<f32>(3f, 3f) - (_e9508 * 2f)) / _e9533) - vec2<f32>(2f, 2f));
                                                                let _e9538 = local_18[1i];
                                                                local_19[1i] = ((vec2<f32>(3f, 3f) + _e9508) / _e9538);
                                                                let _e9541 = local_18[2i];
                                                                local_19[2i] = ((_e9508 / _e9541) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e9546 = select(3i, 2i, _e9510);
                                                            phi_38227_ = 0f;
                                                            phi_38224_ = 0i;
                                                            loop {
                                                                let _e9548 = phi_38227_;
                                                                let _e9550 = phi_38224_;
                                                                local_91 = _e9548;
                                                                if (_e9550 < _e9546) {
                                                                    phi_38233_ = _e9548;
                                                                    phi_38230_ = 0i;
                                                                    loop {
                                                                        let _e9553 = phi_38233_;
                                                                        let _e9555 = phi_38230_;
                                                                        local_120 = _e9553;
                                                                        if (_e9555 < _e9546) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e9559 = local_19[_e9555][0u];
                                                                            let _e9562 = local_19[_e9550][1u];
                                                                            let _e9568 = clamp((_e9479 * ((_e9507 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9559, _e9562))), _e9490.xy, _e9490.zw);
                                                                            let _e9571 = local_18[_e9555][0u];
                                                                            let _e9574 = local_18[_e9550][1u];
                                                                            let _e9580 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9568.x, _e9568.y, _e9449.z).xy, _e9449.z);
                                                                            phi_38233_ = (_e9553 + ((_e9571 * _e9574) * _e9580));
                                                                            phi_38230_ = (_e9555 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e14051 = local_120;
                                                                    phi_38227_ = _e14051;
                                                                    phi_38224_ = (_e9550 + 1i);
                                                                }
                                                            }
                                                            let _e9586 = local_91;
                                                            phi_38234_ = (_e9586 * select(0.0069444445f, 0.0625f, _e9510));
                                                            break;
                                                        }
                                                    }
                                                    let _e9589 = phi_38234_;
                                                    phi_38235_ = _e9589;
                                                    break;
                                                }
                                                let _e9590 = (_e8771 - _e9411);
                                                if (_e9590 >= u32(_e9370)) {
                                                    phi_38235_ = 1f;
                                                    break;
                                                }
                                                let _e9595 = global.member_27[_e9590];
                                                let _e9598 = global.member_28[_e9590];
                                                let _e9600 = _e9595.xyz;
                                                let _e9603 = (_e9595.w * length((_e9409 - _e9600)));
                                                let _e9606 = global.member_25[0u];
                                                let _e9612 = global.member_25[1u];
                                                let _e9616 = (((_e9409 + (_e1368 * (_e9603 * _e9606))) + (_e8785 * (_e9603 * _e9612))) - _e9600);
                                                let _e9617 = abs(_e9616);
                                                let _e9620 = (_e9617.x >= _e9617.y);
                                                phi_25429_ = _e9620;
                                                if _e9620 {
                                                    phi_25429_ = (_e9617.x >= _e9617.z);
                                                }
                                                let _e9624 = phi_25429_;
                                                if _e9624 {
                                                    phi_38211_ = select(1i, 0i, (_e9616.x > 0f));
                                                    phi_38209_ = _e9617.x;
                                                } else {
                                                    let _e9629 = (_e9617.y >= _e9617.z);
                                                    if _e9629 {
                                                        phi_38212_ = select(3i, 2i, (_e9616.y > 0f));
                                                    } else {
                                                        phi_38212_ = select(5i, 4i, (_e9616.z > 0f));
                                                    }
                                                    let _e9637 = phi_38212_;
                                                    phi_38211_ = _e9637;
                                                    phi_38209_ = select(_e9617.z, _e9617.y, _e9629);
                                                }
                                                let _e9640 = phi_38211_;
                                                let _e9642 = phi_38209_;
                                                if (_e9642 <= 0f) {
                                                    phi_38235_ = 1f;
                                                    break;
                                                }
                                                local_20 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e9645 = local_20[_e9640];
                                                local_21 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e9648 = local_21[_e9640];
                                                let _e9653 = global.member_24[2u];
                                                let _e9656 = (vec2<f32>(dot(_e9616, _e9645), dot(_e9616, _e9648)) / vec2((_e9642 * _e9653)));
                                                let _e9660 = (_e9598.z + (_e9598.w / _e9642));
                                                if (_e9660 > 1f) {
                                                    phi_38235_ = 1f;
                                                    break;
                                                }
                                                let _e9675 = global.member_24;
                                                let _e9676 = _e9675.xy;
                                                let _e9678 = (_e9598.xy + (vec2<f32>(f32((_e9640 - (i32(floor((f32(_e9640) / f32(3i)))) * 3i))), f32((_e9640 / 3i))) * _e9676));
                                                let _e9687 = global.member_22;
                                                let _e9688 = _e9687.xy;
                                                let _e9689 = (_e9688 * 0.5f);
                                                let _e9691 = (_e9678 + (vec2<f32>((0.5f + (0.5f * _e9656.x)), (0.5f - (0.5f * _e9656.y))) * _e9676));
                                                let _e9692 = (_e9678 + _e9689);
                                                let _e9694 = ((_e9678 + _e9676) - _e9689);
                                                let _e9699 = vec4<f32>(_e9692.x, _e9692.y, _e9694.x, _e9694.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e9703 = global.member_22[2u];
                                                        let _e9704 = i32(_e9703);
                                                        if (_e9704 <= 0i) {
                                                            let _e9708 = clamp(_e9691, _e9699.xy, _e9699.zw);
                                                            let _e9713 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9708.x, _e9708.y, _e9660).xy, _e9660);
                                                            phi_38223_ = _e9713;
                                                            break;
                                                        }
                                                        let _e9715 = ((_e9691 / _e9688) + vec2<f32>(0.5f, 0.5f));
                                                        let _e9716 = floor(_e9715);
                                                        let _e9717 = (_e9715 - _e9716);
                                                        let _e9719 = (_e9704 == 1i);
                                                        if _e9719 {
                                                            let _e9720 = (_e9717 * 2f);
                                                            local_16[0i] = (vec2<f32>(3f, 3f) - _e9720);
                                                            local_16[1i] = (vec2<f32>(1f, 1f) + _e9720);
                                                            let _e9726 = local_16[0i];
                                                            local_17[0i] = (((vec2<f32>(2f, 2f) - _e9717) / _e9726) - vec2<f32>(1f, 1f));
                                                            let _e9730 = local_16[1i];
                                                            local_17[1i] = ((_e9717 / _e9730) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e9734 = (_e9717 * 3f);
                                                            local_16[0i] = (vec2<f32>(4f, 4f) - _e9734);
                                                            local_16[1i] = vec2<f32>(7f, 7f);
                                                            local_16[2i] = (vec2<f32>(1f, 1f) + _e9734);
                                                            let _e9742 = local_16[0i];
                                                            local_17[0i] = (((vec2<f32>(3f, 3f) - (_e9717 * 2f)) / _e9742) - vec2<f32>(2f, 2f));
                                                            let _e9747 = local_16[1i];
                                                            local_17[1i] = ((vec2<f32>(3f, 3f) + _e9717) / _e9747);
                                                            let _e9750 = local_16[2i];
                                                            local_17[2i] = ((_e9717 / _e9750) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e9755 = select(3i, 2i, _e9719);
                                                        phi_38216_ = 0f;
                                                        phi_38213_ = 0i;
                                                        loop {
                                                            let _e9757 = phi_38216_;
                                                            let _e9759 = phi_38213_;
                                                            local_92 = _e9757;
                                                            if (_e9759 < _e9755) {
                                                                phi_38222_ = _e9757;
                                                                phi_38219_ = 0i;
                                                                loop {
                                                                    let _e9762 = phi_38222_;
                                                                    let _e9764 = phi_38219_;
                                                                    local_121 = _e9762;
                                                                    if (_e9764 < _e9755) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e9768 = local_17[_e9764][0u];
                                                                        let _e9771 = local_17[_e9759][1u];
                                                                        let _e9777 = clamp((_e9688 * ((_e9716 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9768, _e9771))), _e9699.xy, _e9699.zw);
                                                                        let _e9780 = local_16[_e9764][0u];
                                                                        let _e9783 = local_16[_e9759][1u];
                                                                        let _e9789 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9777.x, _e9777.y, _e9660).xy, _e9660);
                                                                        phi_38222_ = (_e9762 + ((_e9780 * _e9783) * _e9789));
                                                                        phi_38219_ = (_e9764 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e14063 = local_121;
                                                                phi_38216_ = _e14063;
                                                                phi_38213_ = (_e9759 + 1i);
                                                            }
                                                        }
                                                        let _e9795 = local_92;
                                                        phi_38223_ = (_e9795 * select(0.0069444445f, 0.0625f, _e9719));
                                                        break;
                                                    }
                                                }
                                                let _e9798 = phi_38223_;
                                                phi_38235_ = _e9798;
                                                break;
                                            }
                                        }
                                        let _e9800 = phi_38235_;
                                        if (_e9800 <= 0f) {
                                            phi_38298_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_38238_ = vec3<f32>(1f, 1f, 1f);
                                        phi_38237_ = vec3<f32>(0f, 0f, 0f);
                                        phi_38236_ = 0i;
                                        loop {
                                            let _e9803 = phi_38238_;
                                            let _e9805 = phi_38237_;
                                            let _e9807 = phi_38236_;
                                            local_126 = _e9805;
                                            if (_e9807 < 4i) {
                                                local_22 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e9810 = local_22[_e9807];
                                                let _e9814 = global_23.member_1[1u];
                                                let _e9817 = ((_e9810 * 1000f) / (0.6f + (6f * _e9814)));
                                                let _e9819 = (-(_e9817) * _e9817);
                                                let _e9842 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9819 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9819 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9819 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9819 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9819 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9819 * 0.13495277f))));
                                                local_23 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e9845 = local_23[_e9807];
                                                let _e9847 = (_e9407 + (_e8785 * _e9845));
                                                local_122 = _e9842;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e9850 = local_93;
                                                        if _e9850 {
                                                            let _e9853 = global.member_26[_e8771];
                                                            let _e9856 = global.member_15[_e8771];
                                                            let _e9865 = (_e9853.z * max((_e9856 * vec4<f32>(_e9847.x, _e9847.y, _e9847.z, 1f)).w, 0f));
                                                            let _e9868 = global.member_25[0u];
                                                            let _e9874 = global.member_25[1u];
                                                            let _e9877 = ((_e9847 + (_e1368 * (_e9865 * _e9868))) + (_e8785 * (_e9865 * _e9874)));
                                                            let _e9882 = (_e9856 * vec4<f32>(_e9877.x, _e9877.y, _e9877.z, 1f));
                                                            if (_e9882.w <= 0f) {
                                                                phi_38265_ = 1f;
                                                                break;
                                                            }
                                                            let _e9887 = (_e9882.xyz / vec3(_e9882.w));
                                                            let _e9889 = (_e9887.x < 0f);
                                                            phi_26095_ = _e9889;
                                                            if !(_e9889) {
                                                                phi_26095_ = (_e9887.x > 1f);
                                                            }
                                                            let _e9893 = phi_26095_;
                                                            phi_26102_ = _e9893;
                                                            if !(_e9893) {
                                                                phi_26102_ = (_e9887.y < 0f);
                                                            }
                                                            let _e9898 = phi_26102_;
                                                            phi_26109_ = _e9898;
                                                            if !(_e9898) {
                                                                phi_26109_ = (_e9887.y > 1f);
                                                            }
                                                            let _e9903 = phi_26109_;
                                                            phi_26116_ = _e9903;
                                                            if !(_e9903) {
                                                                phi_26116_ = (_e9887.z > 1f);
                                                            }
                                                            let _e9908 = phi_26116_;
                                                            if _e9908 {
                                                                phi_38265_ = 1f;
                                                                break;
                                                            }
                                                            let _e9911 = _e9853.xy;
                                                            let _e9913 = global.member_23;
                                                            let _e9914 = _e9913.zw;
                                                            let _e9916 = global.member_22;
                                                            let _e9917 = _e9916.xy;
                                                            let _e9918 = (_e9917 * 0.5f);
                                                            let _e9920 = (_e9911 + (_e9887.xy * _e9914));
                                                            let _e9921 = (_e9911 + _e9918);
                                                            let _e9923 = ((_e9911 + _e9914) - _e9918);
                                                            let _e9928 = vec4<f32>(_e9921.x, _e9921.y, _e9923.x, _e9923.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e9932 = global.member_22[2u];
                                                                    let _e9933 = i32(_e9932);
                                                                    if (_e9933 <= 0i) {
                                                                        let _e9937 = clamp(_e9920, _e9928.xy, _e9928.zw);
                                                                        let _e9942 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9937.x, _e9937.y, _e9887.z).xy, _e9887.z);
                                                                        phi_38264_ = _e9942;
                                                                        break;
                                                                    }
                                                                    let _e9944 = ((_e9920 / _e9917) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e9945 = floor(_e9944);
                                                                    let _e9946 = (_e9944 - _e9945);
                                                                    let _e9948 = (_e9933 == 1i);
                                                                    if _e9948 {
                                                                        let _e9949 = (_e9946 * 2f);
                                                                        local_12[0i] = (vec2<f32>(3f, 3f) - _e9949);
                                                                        local_12[1i] = (vec2<f32>(1f, 1f) + _e9949);
                                                                        let _e9955 = local_12[0i];
                                                                        local_13[0i] = (((vec2<f32>(2f, 2f) - _e9946) / _e9955) - vec2<f32>(1f, 1f));
                                                                        let _e9959 = local_12[1i];
                                                                        local_13[1i] = ((_e9946 / _e9959) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e9963 = (_e9946 * 3f);
                                                                        local_12[0i] = (vec2<f32>(4f, 4f) - _e9963);
                                                                        local_12[1i] = vec2<f32>(7f, 7f);
                                                                        local_12[2i] = (vec2<f32>(1f, 1f) + _e9963);
                                                                        let _e9971 = local_12[0i];
                                                                        local_13[0i] = (((vec2<f32>(3f, 3f) - (_e9946 * 2f)) / _e9971) - vec2<f32>(2f, 2f));
                                                                        let _e9976 = local_12[1i];
                                                                        local_13[1i] = ((vec2<f32>(3f, 3f) + _e9946) / _e9976);
                                                                        let _e9979 = local_12[2i];
                                                                        local_13[2i] = ((_e9946 / _e9979) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e9984 = select(3i, 2i, _e9948);
                                                                    phi_38257_ = 0f;
                                                                    phi_38254_ = 0i;
                                                                    loop {
                                                                        let _e9986 = phi_38257_;
                                                                        let _e9988 = phi_38254_;
                                                                        local_94 = _e9986;
                                                                        if (_e9988 < _e9984) {
                                                                            phi_38263_ = _e9986;
                                                                            phi_38260_ = 0i;
                                                                            loop {
                                                                                let _e9991 = phi_38263_;
                                                                                let _e9993 = phi_38260_;
                                                                                local_124 = _e9991;
                                                                                if (_e9993 < _e9984) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e9997 = local_13[_e9993][0u];
                                                                                    let _e10000 = local_13[_e9988][1u];
                                                                                    let _e10006 = clamp((_e9917 * ((_e9945 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9997, _e10000))), _e9928.xy, _e9928.zw);
                                                                                    let _e10009 = local_12[_e9993][0u];
                                                                                    let _e10012 = local_12[_e9988][1u];
                                                                                    let _e10018 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10006.x, _e10006.y, _e9887.z).xy, _e9887.z);
                                                                                    phi_38263_ = (_e9991 + ((_e10009 * _e10012) * _e10018));
                                                                                    phi_38260_ = (_e9993 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e14084 = local_124;
                                                                            phi_38257_ = _e14084;
                                                                            phi_38254_ = (_e9988 + 1i);
                                                                        }
                                                                    }
                                                                    let _e10024 = local_94;
                                                                    phi_38264_ = (_e10024 * select(0.0069444445f, 0.0625f, _e9948));
                                                                    break;
                                                                }
                                                            }
                                                            let _e10027 = phi_38264_;
                                                            phi_38265_ = _e10027;
                                                            break;
                                                        }
                                                        let _e10029 = local_95;
                                                        let _e10030 = (_e8771 - _e10029);
                                                        if (_e10030 >= u32(_e9370)) {
                                                            phi_38265_ = 1f;
                                                            break;
                                                        }
                                                        let _e10035 = global.member_27[_e10030];
                                                        let _e10038 = global.member_28[_e10030];
                                                        let _e10040 = _e10035.xyz;
                                                        let _e10043 = (_e10035.w * length((_e9847 - _e10040)));
                                                        let _e10046 = global.member_25[0u];
                                                        let _e10052 = global.member_25[1u];
                                                        let _e10056 = (((_e9847 + (_e1368 * (_e10043 * _e10046))) + (_e8785 * (_e10043 * _e10052))) - _e10040);
                                                        let _e10057 = abs(_e10056);
                                                        let _e10060 = (_e10057.x >= _e10057.y);
                                                        phi_26186_ = _e10060;
                                                        if _e10060 {
                                                            phi_26186_ = (_e10057.x >= _e10057.z);
                                                        }
                                                        let _e10064 = phi_26186_;
                                                        if _e10064 {
                                                            phi_38241_ = select(1i, 0i, (_e10056.x > 0f));
                                                            phi_38239_ = _e10057.x;
                                                        } else {
                                                            let _e10069 = (_e10057.y >= _e10057.z);
                                                            if _e10069 {
                                                                phi_38242_ = select(3i, 2i, (_e10056.y > 0f));
                                                            } else {
                                                                phi_38242_ = select(5i, 4i, (_e10056.z > 0f));
                                                            }
                                                            let _e10077 = phi_38242_;
                                                            phi_38241_ = _e10077;
                                                            phi_38239_ = select(_e10057.z, _e10057.y, _e10069);
                                                        }
                                                        let _e10080 = phi_38241_;
                                                        let _e10082 = phi_38239_;
                                                        if (_e10082 <= 0f) {
                                                            phi_38265_ = 1f;
                                                            break;
                                                        }
                                                        local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e10085 = local_14[_e10080];
                                                        local_15 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e10088 = local_15[_e10080];
                                                        let _e10093 = global.member_24[2u];
                                                        let _e10096 = (vec2<f32>(dot(_e10056, _e10085), dot(_e10056, _e10088)) / vec2((_e10082 * _e10093)));
                                                        let _e10100 = (_e10038.z + (_e10038.w / _e10082));
                                                        if (_e10100 > 1f) {
                                                            phi_38265_ = 1f;
                                                            break;
                                                        }
                                                        let _e10115 = global.member_24;
                                                        let _e10116 = _e10115.xy;
                                                        let _e10118 = (_e10038.xy + (vec2<f32>(f32((_e10080 - (i32(floor((f32(_e10080) / f32(3i)))) * 3i))), f32((_e10080 / 3i))) * _e10116));
                                                        let _e10127 = global.member_22;
                                                        let _e10128 = _e10127.xy;
                                                        let _e10129 = (_e10128 * 0.5f);
                                                        let _e10131 = (_e10118 + (vec2<f32>((0.5f + (0.5f * _e10096.x)), (0.5f - (0.5f * _e10096.y))) * _e10116));
                                                        let _e10132 = (_e10118 + _e10129);
                                                        let _e10134 = ((_e10118 + _e10116) - _e10129);
                                                        let _e10139 = vec4<f32>(_e10132.x, _e10132.y, _e10134.x, _e10134.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e10143 = global.member_22[2u];
                                                                let _e10144 = i32(_e10143);
                                                                if (_e10144 <= 0i) {
                                                                    let _e10148 = clamp(_e10131, _e10139.xy, _e10139.zw);
                                                                    let _e10153 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10148.x, _e10148.y, _e10100).xy, _e10100);
                                                                    phi_38253_ = _e10153;
                                                                    break;
                                                                }
                                                                let _e10155 = ((_e10131 / _e10128) + vec2<f32>(0.5f, 0.5f));
                                                                let _e10156 = floor(_e10155);
                                                                let _e10157 = (_e10155 - _e10156);
                                                                let _e10159 = (_e10144 == 1i);
                                                                if _e10159 {
                                                                    let _e10160 = (_e10157 * 2f);
                                                                    local_10[0i] = (vec2<f32>(3f, 3f) - _e10160);
                                                                    local_10[1i] = (vec2<f32>(1f, 1f) + _e10160);
                                                                    let _e10166 = local_10[0i];
                                                                    local_11[0i] = (((vec2<f32>(2f, 2f) - _e10157) / _e10166) - vec2<f32>(1f, 1f));
                                                                    let _e10170 = local_10[1i];
                                                                    local_11[1i] = ((_e10157 / _e10170) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e10174 = (_e10157 * 3f);
                                                                    local_10[0i] = (vec2<f32>(4f, 4f) - _e10174);
                                                                    local_10[1i] = vec2<f32>(7f, 7f);
                                                                    local_10[2i] = (vec2<f32>(1f, 1f) + _e10174);
                                                                    let _e10182 = local_10[0i];
                                                                    local_11[0i] = (((vec2<f32>(3f, 3f) - (_e10157 * 2f)) / _e10182) - vec2<f32>(2f, 2f));
                                                                    let _e10187 = local_10[1i];
                                                                    local_11[1i] = ((vec2<f32>(3f, 3f) + _e10157) / _e10187);
                                                                    let _e10190 = local_10[2i];
                                                                    local_11[2i] = ((_e10157 / _e10190) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e10195 = select(3i, 2i, _e10159);
                                                                phi_38246_ = 0f;
                                                                phi_38243_ = 0i;
                                                                loop {
                                                                    let _e10197 = phi_38246_;
                                                                    let _e10199 = phi_38243_;
                                                                    local_96 = _e10197;
                                                                    if (_e10199 < _e10195) {
                                                                        phi_38252_ = _e10197;
                                                                        phi_38249_ = 0i;
                                                                        loop {
                                                                            let _e10202 = phi_38252_;
                                                                            let _e10204 = phi_38249_;
                                                                            local_125 = _e10202;
                                                                            if (_e10204 < _e10195) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e10208 = local_11[_e10204][0u];
                                                                                let _e10211 = local_11[_e10199][1u];
                                                                                let _e10217 = clamp((_e10128 * ((_e10156 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10208, _e10211))), _e10139.xy, _e10139.zw);
                                                                                let _e10220 = local_10[_e10204][0u];
                                                                                let _e10223 = local_10[_e10199][1u];
                                                                                let _e10229 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10217.x, _e10217.y, _e10100).xy, _e10100);
                                                                                phi_38252_ = (_e10202 + ((_e10220 * _e10223) * _e10229));
                                                                                phi_38249_ = (_e10204 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e14097 = local_125;
                                                                        phi_38246_ = _e14097;
                                                                        phi_38243_ = (_e10199 + 1i);
                                                                    }
                                                                }
                                                                let _e10235 = local_96;
                                                                phi_38253_ = (_e10235 * select(0.0069444445f, 0.0625f, _e10159));
                                                                break;
                                                            }
                                                        }
                                                        let _e10238 = phi_38253_;
                                                        phi_38265_ = _e10238;
                                                        break;
                                                    }
                                                }
                                                let _e10240 = phi_38265_;
                                                local_123 = (_e9805 + ((_e9803 - _e9842) * _e10240));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e14072 = local_122;
                                                phi_38238_ = _e14072;
                                                let _e14075 = local_123;
                                                phi_38237_ = _e14075;
                                                phi_38236_ = (_e9807 + 1i);
                                            }
                                        }
                                        let _e14106 = local_126;
                                        phi_38298_ = _e14106;
                                        break;
                                    }
                                }
                                let _e10245 = phi_38298_;
                                phi_38299_ = _e10245;
                            } else {
                                let _e10249 = global_23.member_1[1u];
                                let _e10252 = ((1200f / _e7952) / (0.6f + (6f * _e10249)));
                                let _e10254 = (-(_e10252) * _e10252);
                                phi_38299_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e10254 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e10254 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e10254 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e10254 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e10254 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e10254 * 0.13495277f))));
                            }
                            let _e10279 = phi_38299_;
                            phi_39791_ = (_e9271 + ((_e10279 * _e8806) * ((clamp((0.3f - dot(_e1368, _e8785)), 0f, 1f) * _e7940) * 2f)));
                        }
                        let _e10289 = phi_39791_;
                        local_117 = _e10289;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e14007 = local_116;
                        phi_38090_ = _e14007;
                        let _e14010 = local_117;
                        phi_38032_ = _e14010;
                        phi_37850_ = (_e8755 + bitcast<u32>(1i));
                    }
                }
                let _e14111 = local_127;
                phi_38065_ = _e14111;
                let _e14114 = local_128;
                phi_38030_ = _e14114;
            }
            let _e10293 = phi_38065_;
            let _e10295 = phi_38030_;
            let _e10298 = global_23.member_2[0u];
            let _e10301 = global_23.member_2[1u];
            let _e10304 = global_23.member_2[2u];
            let _e10307 = clamp((_e3883 * mix(_e10298, _e10301, _e10304)), 0.045f, 1f);
            let _e10309 = reflect(-(_e1363), _e7912);
            let _e10312 = global.member_29[0u];
            let _e10313 = (_e10312 > 0.5f);
            if _e10313 {
                let _e10315 = global.member_29;
                let _e10322 = ((_e10315.z * _e7912.x) - (_e10315.w * _e7912.z));
                let _e10326 = ((_e10315.w * _e7912.x) + (_e10315.z * _e7912.z));
                let _e10330 = (1.092548f * _e10322);
                local_9 = array<f32, 9>(0.282095f, (0.488603f * _e7912.y), (0.488603f * _e10326), (0.488603f * _e10322), (_e10330 * _e7912.y), ((1.092548f * _e7912.y) * _e10326), (0.315392f * (((3f * _e10326) * _e10326) - 1f)), (_e10330 * _e10326), (0.546274f * ((_e10322 * _e10322) - (_e7912.y * _e7912.y))));
                phi_37880_ = vec3<f32>(0f, 0f, 0f);
                phi_37879_ = 0i;
                loop {
                    let _e10345 = phi_37880_;
                    let _e10347 = phi_37879_;
                    local_97 = _e10345;
                    if (_e10347 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e10351 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e10347, 0i)), 0i);
                        let _e10354 = local_9[_e10347];
                        phi_37880_ = (_e10345 + (_e10351.xyz * _e10354));
                        phi_37879_ = (_e10347 + 1i);
                    }
                }
                let _e10359 = local_97;
                let _e10363 = global.member_29[1u];
                let _e10381 = vec2<f32>(((atan2(((_e10315.z * _e10309.x) - (_e10315.w * _e10309.z)), -(((_e10315.w * _e10309.x) + (_e10315.z * _e10309.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e10309.y, -1f, 1f)) * 0.31830987f));
                let _e10382 = (_e10307 * 5f);
                let _e10384 = min(i32(_e10382), 4i);
                local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e10386 = local_7[_e10384];
                let _e10390 = ((_e10381 * vec2<f32>(_e10386.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e10391 = floor(_e10390);
                let _e10392 = (_e10390 - _e10391);
                let _e10394 = i32(_e10391.x);
                let _e10396 = i32(_e10391.y);
                phi_37881_ = _e10394;
                if (_e10394 < 0i) {
                    phi_37881_ = (_e10394 + _e10386.z);
                }
                let _e10401 = phi_37881_;
                phi_37882_ = _e10401;
                if (_e10401 >= _e10386.z) {
                    phi_37882_ = (_e10401 - _e10386.z);
                }
                let _e10406 = phi_37882_;
                let _e10407 = (_e10406 + 1i);
                let _e10409 = select(_e10407, 0i, (_e10407 == _e10386.z));
                let _e10413 = min((_e10396 + 1i), (_e10386.w - 1i));
                let _e10414 = max(_e10396, 0i);
                let _e10415 = _e10386.xy;
                let _e10418 = textureLoad(global_4, (_e10415 + vec2<i32>(_e10406, _e10414)), 0i);
                let _e10422 = textureLoad(global_4, (_e10415 + vec2<i32>(_e10409, _e10414)), 0i);
                let _e10426 = textureLoad(global_4, (_e10415 + vec2<i32>(_e10406, _e10413)), 0i);
                let _e10430 = textureLoad(global_4, (_e10415 + vec2<i32>(_e10409, _e10413)), 0i);
                let _e10433 = vec3(_e10392.x);
                local_8 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e10441 = local_8[(_e10384 + 1i)];
                let _e10445 = ((_e10381 * vec2<f32>(_e10441.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e10446 = floor(_e10445);
                let _e10447 = (_e10445 - _e10446);
                let _e10449 = i32(_e10446.x);
                let _e10451 = i32(_e10446.y);
                phi_37888_ = _e10449;
                if (_e10449 < 0i) {
                    phi_37888_ = (_e10449 + _e10441.z);
                }
                let _e10456 = phi_37888_;
                phi_37889_ = _e10456;
                if (_e10456 >= _e10441.z) {
                    phi_37889_ = (_e10456 - _e10441.z);
                }
                let _e10461 = phi_37889_;
                let _e10462 = (_e10461 + 1i);
                let _e10464 = select(_e10462, 0i, (_e10462 == _e10441.z));
                let _e10468 = min((_e10451 + 1i), (_e10441.w - 1i));
                let _e10469 = max(_e10451, 0i);
                let _e10470 = _e10441.xy;
                let _e10473 = textureLoad(global_4, (_e10470 + vec2<i32>(_e10461, _e10469)), 0i);
                let _e10477 = textureLoad(global_4, (_e10470 + vec2<i32>(_e10464, _e10469)), 0i);
                let _e10481 = textureLoad(global_4, (_e10470 + vec2<i32>(_e10461, _e10468)), 0i);
                let _e10485 = textureLoad(global_4, (_e10470 + vec2<i32>(_e10464, _e10468)), 0i);
                let _e10488 = vec3(_e10447.x);
                phi_37905_ = (mix(mix(mix(_e10418.xyz, _e10422.xyz, _e10433), mix(_e10426.xyz, _e10430.xyz, _e10433), vec3(_e10392.y)), mix(mix(_e10473.xyz, _e10477.xyz, _e10488), mix(_e10481.xyz, _e10485.xyz, _e10488), vec3(_e10447.y)), vec3((_e10382 - f32(_e10384)))) * _e10363);
                phi_37895_ = (max(_e10359, vec3<f32>(0f, 0f, 0f)) * _e10363);
            } else {
                let _e10500 = global.member_9;
                let _e10501 = _e10500.xyz;
                let _e10503 = global.member_8;
                let _e10504 = _e10503.xyz;
                let _e10512 = global.member_8[3u];
                let _e10513 = (mix(_e10501, _e10504, vec3(((_e7912.y * 0.5f) + 0.5f))) * _e10512);
                phi_37905_ = mix((mix(_e10501, _e10504, vec3(((_e10309.y * 0.5f) + 0.5f))) * _e10512), _e10513, vec3(_e10307));
                phi_37895_ = _e10513;
            }
            let _e10523 = phi_37905_;
            let _e10525 = phi_37895_;
            let _e10528 = global.member_34[1u];
            phi_37996_ = _e10525;
            if (_e10528 > 0.5f) {
                let _e10533 = global.member_34[0u];
                phi_37903_ = _e10525;
                phi_37902_ = 0i;
                loop {
                    let _e10536 = phi_37903_;
                    let _e10538 = phi_37902_;
                    local_129 = _e10536;
                    if (_e10538 < i32(_e10528)) {
                        let _e10541 = (8i * (i32(_e10533) + _e10538));
                        let _e10545 = global_3.member[(_e10541 + 3i)];
                        let _e10546 = bitcast<vec4<f32>>(_e10545);
                        let _e10549 = global_3.member[_e10541];
                        let _e10550 = bitcast<vec4<f32>>(_e10549);
                        let _e10554 = global_3.member[(_e10541 + 1i)];
                        let _e10555 = bitcast<vec4<f32>>(_e10554);
                        let _e10559 = global_3.member[(_e10541 + 2i)];
                        let _e10560 = bitcast<vec4<f32>>(_e10559);
                        let _e10561 = _e10550.xyz;
                        let _e10565 = _e10555.xyz;
                        let _e10569 = _e10560.xyz;
                        let _e10573 = vec3<f32>((dot(_e10561, _e1361) + _e10550.w), (dot(_e10565, _e1361) + _e10555.w), (dot(_e10569, _e1361) + _e10560.w));
                        let _e10574 = _e10546.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e10578 = (_e10574 - abs(_e10573));
                                let _e10583 = min(_e10578.x, min(_e10578.y, _e10578.z));
                                if (_e10583 <= 0f) {
                                    phi_38112_ = 0f;
                                    break;
                                }
                                if (_e10546.w <= 0f) {
                                    phi_38112_ = 1f;
                                    break;
                                }
                                let _e10587 = min((_e10583 / _e10546.w), 1f);
                                phi_38112_ = ((_e10587 * _e10587) * (3f - (2f * _e10587)));
                                break;
                            }
                        }
                        let _e10593 = phi_38112_;
                        if (_e10593 <= 0f) {
                            phi_39784_ = _e10536;
                            continue;
                        }
                        let _e10598 = global_3.member[(_e10541 + 4i)];
                        let _e10600 = bitcast<vec4<f32>>(_e10598).xyz;
                        let _e10604 = global_3.member[(_e10541 + 5i)];
                        let _e10605 = bitcast<vec4<f32>>(_e10604);
                        let _e10610 = global_3.member[(_e10541 + 6i)][0u];
                        let _e10611 = bitcast<i32>(_e10610);
                        let _e10612 = dot(_e10561, _e7912);
                        let _e10613 = dot(_e10565, _e7912);
                        let _e10614 = dot(_e10569, _e7912);
                        let _e10615 = vec3<f32>(_e10612, _e10613, _e10614);
                        let _e10621 = ((_e1361 + (_e7912 * _e10605.x)) + (_e1363 * _e10605.y));
                        let _e10636 = clamp(((((vec3<f32>((dot(_e10561, _e10621) + _e10550.w), (dot(_e10565, _e10621) + _e10555.w), (dot(_e10569, _e10621) + _e10560.w)) + _e10574) / max((_e10574 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e10600) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e10600 - vec3<f32>(1f, 1f, 1f)));
                        let _e10637 = vec3<i32>(_e10600);
                        let _e10641 = min(vec3<i32>(_e10636), max((_e10637 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e10643 = (_e10636 - vec3<f32>(_e10641));
                        let _e10644 = (0.488603f * _e10613);
                        let _e10645 = (0.488603f * _e10614);
                        let _e10646 = (0.488603f * _e10612);
                        let _e10647 = (1.092548f * _e10612);
                        let _e10648 = (_e10647 * _e10613);
                        let _e10650 = ((1.092548f * _e10613) * _e10614);
                        let _e10654 = (0.315392f * (((3f * _e10614) * _e10614) - 1f));
                        let _e10655 = (_e10647 * _e10614);
                        let _e10659 = (0.546274f * ((_e10612 * _e10612) - (_e10613 * _e10613)));
                        let _e10660 = (_e10637 - vec3<i32>(1i, 1i, 1i));
                        let _e10661 = min(_e10641, _e10660);
                        let _e10672 = (_e10611 + ((_e10661.x + (_e10637.x * (_e10661.y + (_e10637.y * _e10661.z)))) * 4i));
                        let _e10673 = (vec3<f32>(1f, 1f, 1f) - _e10643);
                        let _e10680 = ((((((vec3<f32>(_e10661) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10600) * _e10574) * 2f) - _e10574) - _e10573);
                        let _e10686 = (dot((_e10680 * inverseSqrt(max(dot(_e10680, _e10680), 0.0000000001f))), _e10615) + 1f);
                        let _e10689 = (_e10673.x * _e10673.y);
                        let _e10696 = (_e10672 + 3i);
                        let _e10700 = global_3.member[_e10696][1u];
                        let _e10705 = (((_e10689 * _e10673.z) * ((0.25f * (_e10686 * _e10686)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10700).y > 0.5f)));
                        let _e10708 = global_3.member[_e10672];
                        let _e10712 = global_3.member[(_e10672 + 1i)];
                        let _e10716 = global_3.member[(_e10672 + 2i)];
                        let _e10719 = global_3.member[_e10696];
                        let _e10721 = unpack2x16float(_e10708.x);
                        let _e10723 = unpack2x16float(_e10708.y);
                        let _e10725 = unpack2x16float(_e10708.z);
                        let _e10727 = unpack2x16float(_e10708.w);
                        let _e10729 = unpack2x16float(_e10712.x);
                        let _e10731 = unpack2x16float(_e10712.y);
                        let _e10733 = unpack2x16float(_e10712.z);
                        let _e10735 = unpack2x16float(_e10712.w);
                        let _e10737 = unpack2x16float(_e10716.x);
                        let _e10739 = unpack2x16float(_e10716.y);
                        let _e10741 = unpack2x16float(_e10716.z);
                        let _e10743 = unpack2x16float(_e10716.w);
                        let _e10745 = unpack2x16float(_e10719.x);
                        let _e10801 = ((((((((((vec3<f32>(_e10721.x, _e10721.y, _e10723.x) * 0.282095f) + (vec3<f32>(_e10723.y, _e10725.x, _e10725.y) * _e10644)) + (vec3<f32>(_e10727.x, _e10727.y, _e10729.x) * _e10645)) + (vec3<f32>(_e10729.y, _e10731.x, _e10731.y) * _e10646)) + (vec3<f32>(_e10733.x, _e10733.y, _e10735.x) * _e10648)) + (vec3<f32>(_e10735.y, _e10737.x, _e10737.y) * _e10650)) + (vec3<f32>(_e10739.x, _e10739.y, _e10741.x) * _e10654)) + (vec3<f32>(_e10741.y, _e10743.x, _e10743.y) * _e10655)) + (vec3<f32>(_e10745.x, _e10745.y, unpack2x16float(_e10719.y).x) * _e10659)) * _e10705);
                        let _e10807 = min((_e10641 + vec3<i32>(1i, 0i, 0i)), _e10660);
                        let _e10816 = (_e10611 + ((_e10807.x + (_e10637.x * (_e10807.y + (_e10637.y * _e10807.z)))) * 4i));
                        let _e10823 = ((((((vec3<f32>(_e10807) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10600) * _e10574) * 2f) - _e10574) - _e10573);
                        let _e10829 = (dot((_e10823 * inverseSqrt(max(dot(_e10823, _e10823), 0.0000000001f))), _e10615) + 1f);
                        let _e10831 = (_e10643.x * _e10673.y);
                        let _e10837 = (_e10816 + 3i);
                        let _e10841 = global_3.member[_e10837][1u];
                        let _e10846 = (((_e10831 * _e10673.z) * ((0.25f * (_e10829 * _e10829)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10841).y > 0.5f)));
                        let _e10849 = global_3.member[_e10816];
                        let _e10853 = global_3.member[(_e10816 + 1i)];
                        let _e10857 = global_3.member[(_e10816 + 2i)];
                        let _e10860 = global_3.member[_e10837];
                        let _e10862 = unpack2x16float(_e10849.x);
                        let _e10864 = unpack2x16float(_e10849.y);
                        let _e10866 = unpack2x16float(_e10849.z);
                        let _e10868 = unpack2x16float(_e10849.w);
                        let _e10870 = unpack2x16float(_e10853.x);
                        let _e10872 = unpack2x16float(_e10853.y);
                        let _e10874 = unpack2x16float(_e10853.z);
                        let _e10876 = unpack2x16float(_e10853.w);
                        let _e10878 = unpack2x16float(_e10857.x);
                        let _e10880 = unpack2x16float(_e10857.y);
                        let _e10882 = unpack2x16float(_e10857.z);
                        let _e10884 = unpack2x16float(_e10857.w);
                        let _e10886 = unpack2x16float(_e10860.x);
                        let _e10942 = ((((((((((vec3<f32>(_e10862.x, _e10862.y, _e10864.x) * 0.282095f) + (vec3<f32>(_e10864.y, _e10866.x, _e10866.y) * _e10644)) + (vec3<f32>(_e10868.x, _e10868.y, _e10870.x) * _e10645)) + (vec3<f32>(_e10870.y, _e10872.x, _e10872.y) * _e10646)) + (vec3<f32>(_e10874.x, _e10874.y, _e10876.x) * _e10648)) + (vec3<f32>(_e10876.y, _e10878.x, _e10878.y) * _e10650)) + (vec3<f32>(_e10880.x, _e10880.y, _e10882.x) * _e10654)) + (vec3<f32>(_e10882.y, _e10884.x, _e10884.y) * _e10655)) + (vec3<f32>(_e10886.x, _e10886.y, unpack2x16float(_e10860.y).x) * _e10659)) * _e10846);
                        let _e10949 = min((_e10641 + vec3<i32>(0i, 1i, 0i)), _e10660);
                        let _e10958 = (_e10611 + ((_e10949.x + (_e10637.x * (_e10949.y + (_e10637.y * _e10949.z)))) * 4i));
                        let _e10965 = ((((((vec3<f32>(_e10949) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10600) * _e10574) * 2f) - _e10574) - _e10573);
                        let _e10971 = (dot((_e10965 * inverseSqrt(max(dot(_e10965, _e10965), 0.0000000001f))), _e10615) + 1f);
                        let _e10973 = (_e10673.x * _e10643.y);
                        let _e10979 = (_e10958 + 3i);
                        let _e10983 = global_3.member[_e10979][1u];
                        let _e10988 = (((_e10973 * _e10673.z) * ((0.25f * (_e10971 * _e10971)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10983).y > 0.5f)));
                        let _e10991 = global_3.member[_e10958];
                        let _e10995 = global_3.member[(_e10958 + 1i)];
                        let _e10999 = global_3.member[(_e10958 + 2i)];
                        let _e11002 = global_3.member[_e10979];
                        let _e11004 = unpack2x16float(_e10991.x);
                        let _e11006 = unpack2x16float(_e10991.y);
                        let _e11008 = unpack2x16float(_e10991.z);
                        let _e11010 = unpack2x16float(_e10991.w);
                        let _e11012 = unpack2x16float(_e10995.x);
                        let _e11014 = unpack2x16float(_e10995.y);
                        let _e11016 = unpack2x16float(_e10995.z);
                        let _e11018 = unpack2x16float(_e10995.w);
                        let _e11020 = unpack2x16float(_e10999.x);
                        let _e11022 = unpack2x16float(_e10999.y);
                        let _e11024 = unpack2x16float(_e10999.z);
                        let _e11026 = unpack2x16float(_e10999.w);
                        let _e11028 = unpack2x16float(_e11002.x);
                        let _e11084 = ((((((((((vec3<f32>(_e11004.x, _e11004.y, _e11006.x) * 0.282095f) + (vec3<f32>(_e11006.y, _e11008.x, _e11008.y) * _e10644)) + (vec3<f32>(_e11010.x, _e11010.y, _e11012.x) * _e10645)) + (vec3<f32>(_e11012.y, _e11014.x, _e11014.y) * _e10646)) + (vec3<f32>(_e11016.x, _e11016.y, _e11018.x) * _e10648)) + (vec3<f32>(_e11018.y, _e11020.x, _e11020.y) * _e10650)) + (vec3<f32>(_e11022.x, _e11022.y, _e11024.x) * _e10654)) + (vec3<f32>(_e11024.y, _e11026.x, _e11026.y) * _e10655)) + (vec3<f32>(_e11028.x, _e11028.y, unpack2x16float(_e11002.y).x) * _e10659)) * _e10988);
                        let _e11091 = min((_e10641 + vec3<i32>(1i, 1i, 0i)), _e10660);
                        let _e11100 = (_e10611 + ((_e11091.x + (_e10637.x * (_e11091.y + (_e10637.y * _e11091.z)))) * 4i));
                        let _e11107 = ((((((vec3<f32>(_e11091) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10600) * _e10574) * 2f) - _e10574) - _e10573);
                        let _e11113 = (dot((_e11107 * inverseSqrt(max(dot(_e11107, _e11107), 0.0000000001f))), _e10615) + 1f);
                        let _e11114 = (_e10643.x * _e10643.y);
                        let _e11120 = (_e11100 + 3i);
                        let _e11124 = global_3.member[_e11120][1u];
                        let _e11129 = (((_e11114 * _e10673.z) * ((0.25f * (_e11113 * _e11113)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11124).y > 0.5f)));
                        let _e11132 = global_3.member[_e11100];
                        let _e11136 = global_3.member[(_e11100 + 1i)];
                        let _e11140 = global_3.member[(_e11100 + 2i)];
                        let _e11143 = global_3.member[_e11120];
                        let _e11145 = unpack2x16float(_e11132.x);
                        let _e11147 = unpack2x16float(_e11132.y);
                        let _e11149 = unpack2x16float(_e11132.z);
                        let _e11151 = unpack2x16float(_e11132.w);
                        let _e11153 = unpack2x16float(_e11136.x);
                        let _e11155 = unpack2x16float(_e11136.y);
                        let _e11157 = unpack2x16float(_e11136.z);
                        let _e11159 = unpack2x16float(_e11136.w);
                        let _e11161 = unpack2x16float(_e11140.x);
                        let _e11163 = unpack2x16float(_e11140.y);
                        let _e11165 = unpack2x16float(_e11140.z);
                        let _e11167 = unpack2x16float(_e11140.w);
                        let _e11169 = unpack2x16float(_e11143.x);
                        let _e11225 = ((((((((((vec3<f32>(_e11145.x, _e11145.y, _e11147.x) * 0.282095f) + (vec3<f32>(_e11147.y, _e11149.x, _e11149.y) * _e10644)) + (vec3<f32>(_e11151.x, _e11151.y, _e11153.x) * _e10645)) + (vec3<f32>(_e11153.y, _e11155.x, _e11155.y) * _e10646)) + (vec3<f32>(_e11157.x, _e11157.y, _e11159.x) * _e10648)) + (vec3<f32>(_e11159.y, _e11161.x, _e11161.y) * _e10650)) + (vec3<f32>(_e11163.x, _e11163.y, _e11165.x) * _e10654)) + (vec3<f32>(_e11165.y, _e11167.x, _e11167.y) * _e10655)) + (vec3<f32>(_e11169.x, _e11169.y, unpack2x16float(_e11143.y).x) * _e10659)) * _e11129);
                        let _e11232 = min((_e10641 + vec3<i32>(0i, 0i, 1i)), _e10660);
                        let _e11241 = (_e10611 + ((_e11232.x + (_e10637.x * (_e11232.y + (_e10637.y * _e11232.z)))) * 4i));
                        let _e11248 = ((((((vec3<f32>(_e11232) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10600) * _e10574) * 2f) - _e10574) - _e10573);
                        let _e11254 = (dot((_e11248 * inverseSqrt(max(dot(_e11248, _e11248), 0.0000000001f))), _e10615) + 1f);
                        let _e11261 = (_e11241 + 3i);
                        let _e11265 = global_3.member[_e11261][1u];
                        let _e11270 = (((_e10689 * _e10643.z) * ((0.25f * (_e11254 * _e11254)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11265).y > 0.5f)));
                        let _e11273 = global_3.member[_e11241];
                        let _e11277 = global_3.member[(_e11241 + 1i)];
                        let _e11281 = global_3.member[(_e11241 + 2i)];
                        let _e11284 = global_3.member[_e11261];
                        let _e11286 = unpack2x16float(_e11273.x);
                        let _e11288 = unpack2x16float(_e11273.y);
                        let _e11290 = unpack2x16float(_e11273.z);
                        let _e11292 = unpack2x16float(_e11273.w);
                        let _e11294 = unpack2x16float(_e11277.x);
                        let _e11296 = unpack2x16float(_e11277.y);
                        let _e11298 = unpack2x16float(_e11277.z);
                        let _e11300 = unpack2x16float(_e11277.w);
                        let _e11302 = unpack2x16float(_e11281.x);
                        let _e11304 = unpack2x16float(_e11281.y);
                        let _e11306 = unpack2x16float(_e11281.z);
                        let _e11308 = unpack2x16float(_e11281.w);
                        let _e11310 = unpack2x16float(_e11284.x);
                        let _e11366 = ((((((((((vec3<f32>(_e11286.x, _e11286.y, _e11288.x) * 0.282095f) + (vec3<f32>(_e11288.y, _e11290.x, _e11290.y) * _e10644)) + (vec3<f32>(_e11292.x, _e11292.y, _e11294.x) * _e10645)) + (vec3<f32>(_e11294.y, _e11296.x, _e11296.y) * _e10646)) + (vec3<f32>(_e11298.x, _e11298.y, _e11300.x) * _e10648)) + (vec3<f32>(_e11300.y, _e11302.x, _e11302.y) * _e10650)) + (vec3<f32>(_e11304.x, _e11304.y, _e11306.x) * _e10654)) + (vec3<f32>(_e11306.y, _e11308.x, _e11308.y) * _e10655)) + (vec3<f32>(_e11310.x, _e11310.y, unpack2x16float(_e11284.y).x) * _e10659)) * _e11270);
                        let _e11373 = min((_e10641 + vec3<i32>(1i, 0i, 1i)), _e10660);
                        let _e11382 = (_e10611 + ((_e11373.x + (_e10637.x * (_e11373.y + (_e10637.y * _e11373.z)))) * 4i));
                        let _e11389 = ((((((vec3<f32>(_e11373) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10600) * _e10574) * 2f) - _e10574) - _e10573);
                        let _e11395 = (dot((_e11389 * inverseSqrt(max(dot(_e11389, _e11389), 0.0000000001f))), _e10615) + 1f);
                        let _e11401 = (_e11382 + 3i);
                        let _e11405 = global_3.member[_e11401][1u];
                        let _e11410 = (((_e10831 * _e10643.z) * ((0.25f * (_e11395 * _e11395)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11405).y > 0.5f)));
                        let _e11413 = global_3.member[_e11382];
                        let _e11417 = global_3.member[(_e11382 + 1i)];
                        let _e11421 = global_3.member[(_e11382 + 2i)];
                        let _e11424 = global_3.member[_e11401];
                        let _e11426 = unpack2x16float(_e11413.x);
                        let _e11428 = unpack2x16float(_e11413.y);
                        let _e11430 = unpack2x16float(_e11413.z);
                        let _e11432 = unpack2x16float(_e11413.w);
                        let _e11434 = unpack2x16float(_e11417.x);
                        let _e11436 = unpack2x16float(_e11417.y);
                        let _e11438 = unpack2x16float(_e11417.z);
                        let _e11440 = unpack2x16float(_e11417.w);
                        let _e11442 = unpack2x16float(_e11421.x);
                        let _e11444 = unpack2x16float(_e11421.y);
                        let _e11446 = unpack2x16float(_e11421.z);
                        let _e11448 = unpack2x16float(_e11421.w);
                        let _e11450 = unpack2x16float(_e11424.x);
                        let _e11506 = ((((((((((vec3<f32>(_e11426.x, _e11426.y, _e11428.x) * 0.282095f) + (vec3<f32>(_e11428.y, _e11430.x, _e11430.y) * _e10644)) + (vec3<f32>(_e11432.x, _e11432.y, _e11434.x) * _e10645)) + (vec3<f32>(_e11434.y, _e11436.x, _e11436.y) * _e10646)) + (vec3<f32>(_e11438.x, _e11438.y, _e11440.x) * _e10648)) + (vec3<f32>(_e11440.y, _e11442.x, _e11442.y) * _e10650)) + (vec3<f32>(_e11444.x, _e11444.y, _e11446.x) * _e10654)) + (vec3<f32>(_e11446.y, _e11448.x, _e11448.y) * _e10655)) + (vec3<f32>(_e11450.x, _e11450.y, unpack2x16float(_e11424.y).x) * _e10659)) * _e11410);
                        let _e11513 = min((_e10641 + vec3<i32>(0i, 1i, 1i)), _e10660);
                        let _e11522 = (_e10611 + ((_e11513.x + (_e10637.x * (_e11513.y + (_e10637.y * _e11513.z)))) * 4i));
                        let _e11529 = ((((((vec3<f32>(_e11513) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10600) * _e10574) * 2f) - _e10574) - _e10573);
                        let _e11535 = (dot((_e11529 * inverseSqrt(max(dot(_e11529, _e11529), 0.0000000001f))), _e10615) + 1f);
                        let _e11541 = (_e11522 + 3i);
                        let _e11545 = global_3.member[_e11541][1u];
                        let _e11550 = (((_e10973 * _e10643.z) * ((0.25f * (_e11535 * _e11535)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11545).y > 0.5f)));
                        let _e11553 = global_3.member[_e11522];
                        let _e11557 = global_3.member[(_e11522 + 1i)];
                        let _e11561 = global_3.member[(_e11522 + 2i)];
                        let _e11564 = global_3.member[_e11541];
                        let _e11566 = unpack2x16float(_e11553.x);
                        let _e11568 = unpack2x16float(_e11553.y);
                        let _e11570 = unpack2x16float(_e11553.z);
                        let _e11572 = unpack2x16float(_e11553.w);
                        let _e11574 = unpack2x16float(_e11557.x);
                        let _e11576 = unpack2x16float(_e11557.y);
                        let _e11578 = unpack2x16float(_e11557.z);
                        let _e11580 = unpack2x16float(_e11557.w);
                        let _e11582 = unpack2x16float(_e11561.x);
                        let _e11584 = unpack2x16float(_e11561.y);
                        let _e11586 = unpack2x16float(_e11561.z);
                        let _e11588 = unpack2x16float(_e11561.w);
                        let _e11590 = unpack2x16float(_e11564.x);
                        let _e11646 = ((((((((((vec3<f32>(_e11566.x, _e11566.y, _e11568.x) * 0.282095f) + (vec3<f32>(_e11568.y, _e11570.x, _e11570.y) * _e10644)) + (vec3<f32>(_e11572.x, _e11572.y, _e11574.x) * _e10645)) + (vec3<f32>(_e11574.y, _e11576.x, _e11576.y) * _e10646)) + (vec3<f32>(_e11578.x, _e11578.y, _e11580.x) * _e10648)) + (vec3<f32>(_e11580.y, _e11582.x, _e11582.y) * _e10650)) + (vec3<f32>(_e11584.x, _e11584.y, _e11586.x) * _e10654)) + (vec3<f32>(_e11586.y, _e11588.x, _e11588.y) * _e10655)) + (vec3<f32>(_e11590.x, _e11590.y, unpack2x16float(_e11564.y).x) * _e10659)) * _e11550);
                        let _e11653 = min((_e10641 + vec3<i32>(1i, 1i, 1i)), _e10660);
                        let _e11662 = (_e10611 + ((_e11653.x + (_e10637.x * (_e11653.y + (_e10637.y * _e11653.z)))) * 4i));
                        let _e11669 = ((((((vec3<f32>(_e11653) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10600) * _e10574) * 2f) - _e10574) - _e10573);
                        let _e11675 = (dot((_e11669 * inverseSqrt(max(dot(_e11669, _e11669), 0.0000000001f))), _e10615) + 1f);
                        let _e11681 = (_e11662 + 3i);
                        let _e11685 = global_3.member[_e11681][1u];
                        let _e11690 = (((_e11114 * _e10643.z) * ((0.25f * (_e11675 * _e11675)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11685).y > 0.5f)));
                        let _e11693 = global_3.member[_e11662];
                        let _e11697 = global_3.member[(_e11662 + 1i)];
                        let _e11701 = global_3.member[(_e11662 + 2i)];
                        let _e11704 = global_3.member[_e11681];
                        let _e11706 = unpack2x16float(_e11693.x);
                        let _e11708 = unpack2x16float(_e11693.y);
                        let _e11710 = unpack2x16float(_e11693.z);
                        let _e11712 = unpack2x16float(_e11693.w);
                        let _e11714 = unpack2x16float(_e11697.x);
                        let _e11716 = unpack2x16float(_e11697.y);
                        let _e11718 = unpack2x16float(_e11697.z);
                        let _e11720 = unpack2x16float(_e11697.w);
                        let _e11722 = unpack2x16float(_e11701.x);
                        let _e11724 = unpack2x16float(_e11701.y);
                        let _e11726 = unpack2x16float(_e11701.z);
                        let _e11728 = unpack2x16float(_e11701.w);
                        let _e11730 = unpack2x16float(_e11704.x);
                        let _e11786 = ((((((((((vec3<f32>(_e11706.x, _e11706.y, _e11708.x) * 0.282095f) + (vec3<f32>(_e11708.y, _e11710.x, _e11710.y) * _e10644)) + (vec3<f32>(_e11712.x, _e11712.y, _e11714.x) * _e10645)) + (vec3<f32>(_e11714.y, _e11716.x, _e11716.y) * _e10646)) + (vec3<f32>(_e11718.x, _e11718.y, _e11720.x) * _e10648)) + (vec3<f32>(_e11720.y, _e11722.x, _e11722.y) * _e10650)) + (vec3<f32>(_e11724.x, _e11724.y, _e11726.x) * _e10654)) + (vec3<f32>(_e11726.y, _e11728.x, _e11728.y) * _e10655)) + (vec3<f32>(_e11730.x, _e11730.y, unpack2x16float(_e11704.y).x) * _e10659)) * _e11690);
                        let _e11791 = (((((((vec4<f32>(_e10801.x, _e10801.y, _e10801.z, _e10705) + vec4<f32>(_e10942.x, _e10942.y, _e10942.z, _e10846)) + vec4<f32>(_e11084.x, _e11084.y, _e11084.z, _e10988)) + vec4<f32>(_e11225.x, _e11225.y, _e11225.z, _e11129)) + vec4<f32>(_e11366.x, _e11366.y, _e11366.z, _e11270)) + vec4<f32>(_e11506.x, _e11506.y, _e11506.z, _e11410)) + vec4<f32>(_e11646.x, _e11646.y, _e11646.z, _e11550)) + vec4<f32>(_e11786.x, _e11786.y, _e11786.z, _e11690));
                        phi_39785_ = _e10536;
                        if (_e11791.w > 0.00001f) {
                            phi_39785_ = mix(_e10536, ((max(_e11791.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e11791.w)) * _e10605.z), vec3(_e10593));
                        }
                        let _e11803 = phi_39785_;
                        phi_39784_ = _e11803;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e11805 = phi_39784_;
                        phi_37903_ = _e11805;
                        phi_37902_ = (_e10538 + 1i);
                    }
                }
                let _e14131 = local_129;
                phi_37996_ = _e14131;
            }
            let _e11808 = phi_37996_;
            let _e11811 = global.member_34[0u];
            phi_38017_ = _e10523;
            if (_e11811 > 0.5f) {
                phi_37974_ = vec3<f32>(0f, 0f, 0f);
                phi_37908_ = 0f;
                phi_37907_ = 0i;
                loop {
                    let _e11815 = phi_37974_;
                    let _e11817 = phi_37908_;
                    let _e11819 = phi_37907_;
                    local_98 = _e11817;
                    local_99 = _e11815;
                    if (_e11819 < i32(_e11811)) {
                        if (_e11817 > 0.999f) {
                            break;
                        }
                        let _e11822 = (_e11819 * 8i);
                        let _e11825 = global_3.member[_e11822];
                        let _e11826 = bitcast<vec4<f32>>(_e11825);
                        let _e11830 = global_3.member[(_e11822 + 1i)];
                        let _e11831 = bitcast<vec4<f32>>(_e11830);
                        let _e11835 = global_3.member[(_e11822 + 2i)];
                        let _e11836 = bitcast<vec4<f32>>(_e11835);
                        let _e11837 = _e11826.xyz;
                        let _e11841 = _e11831.xyz;
                        let _e11845 = _e11836.xyz;
                        let _e11849 = vec3<f32>((dot(_e11837, _e1361) + _e11826.w), (dot(_e11841, _e1361) + _e11831.w), (dot(_e11845, _e1361) + _e11836.w));
                        let _e11853 = global_3.member[(_e11822 + 3i)];
                        let _e11854 = bitcast<vec4<f32>>(_e11853);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e11859 = (_e11854.xyz - abs(_e11849));
                                let _e11864 = min(_e11859.x, min(_e11859.y, _e11859.z));
                                if (_e11864 <= 0f) {
                                    phi_37909_ = 0f;
                                    break;
                                }
                                if (_e11854.w <= 0f) {
                                    phi_37909_ = 1f;
                                    break;
                                }
                                let _e11868 = min((_e11864 / _e11854.w), 1f);
                                phi_37909_ = ((_e11868 * _e11868) * (3f - (2f * _e11868)));
                                break;
                            }
                        }
                        let _e11874 = phi_37909_;
                        if (_e11874 <= 0f) {
                            phi_39790_ = _e11815;
                            phi_39789_ = _e11817;
                            continue;
                        }
                        let _e11879 = global_3.member[(_e11822 + 4i)];
                        let _e11880 = bitcast<vec4<f32>>(_e11879);
                        let _e11884 = global_3.member[(_e11822 + 5i)];
                        let _e11885 = bitcast<vec4<f32>>(_e11884);
                        let _e11889 = vec3<f32>(dot(_e11837, _e10309), dot(_e11841, _e10309), dot(_e11845, _e10309));
                        if (_e11880.w > 0.5f) {
                            let _e11892 = _e11880.xyz;
                            let _e11894 = -(_e11892);
                            let _e11895 = clamp(_e11849, _e11894, _e11892);
                            let _e11899 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e11889));
                            let _e11903 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e11894, _e11892, step(vec3<f32>(0f, 0f, 0f), _e11889)) - _e11895) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e11889, _e11899)), _e11899);
                            let _e11912 = ((_e11895 + (_e11889 * max(min(_e11903.x, min(_e11903.y, _e11903.z)), 0f))) - _e11885.xyz);
                            if (dot(_e11912, _e11912) > 0.000000000001f) {
                                phi_37910_ = normalize(_e11912);
                            } else {
                                phi_37910_ = _e11889;
                            }
                            let _e11917 = phi_37910_;
                            phi_37911_ = _e11917;
                        } else {
                            phi_37911_ = _e11889;
                        }
                        let _e11919 = phi_37911_;
                        let _e11924 = global_3.member[(_e11822 + 6i)][0u];
                        let _e11925 = bitcast<i32>(_e11924);
                        let _e11936 = vec2<f32>(((atan2(_e11919.x, -(_e11919.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e11919.y, -1f, 1f)) * 0.31830987f));
                        let _e11937 = (_e10307 * 5f);
                        let _e11939 = min(i32(_e11937), 4i);
                        local_6 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e11941 = local_6[_e11939];
                        let _e11943 = (_e11925 + _e11941.x);
                        let _e11947 = ((_e11936 * vec2<f32>(_e11941.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e11948 = floor(_e11947);
                        let _e11949 = (_e11947 - _e11948);
                        let _e11951 = i32(_e11948.x);
                        let _e11953 = i32(_e11948.y);
                        phi_37912_ = _e11951;
                        if (_e11951 < 0i) {
                            phi_37912_ = (_e11951 + _e11941.y);
                        }
                        let _e11958 = phi_37912_;
                        phi_37913_ = _e11958;
                        if (_e11958 >= _e11941.y) {
                            phi_37913_ = (_e11958 - _e11941.y);
                        }
                        let _e11963 = phi_37913_;
                        let _e11964 = (_e11963 + 1i);
                        let _e11966 = select(_e11964, 0i, (_e11964 == _e11941.y));
                        let _e11973 = (_e11943 + (max(_e11953, 0i) * _e11941.y));
                        let _e11974 = (_e11973 + _e11963);
                        let _e11979 = global_3.member[(_e11974 >> bitcast<u32>(1i))];
                        if ((_e11974 & 1i) == 0i) {
                            phi_37919_ = _e11979.xy;
                        } else {
                            phi_37919_ = _e11979.zw;
                        }
                        let _e11985 = phi_37919_;
                        let _e11987 = unpack2x16float(_e11985.x);
                        let _e11994 = (_e11973 + _e11966);
                        let _e11999 = global_3.member[(_e11994 >> bitcast<u32>(1i))];
                        if ((_e11994 & 1i) == 0i) {
                            phi_37921_ = _e11999.xy;
                        } else {
                            phi_37921_ = _e11999.zw;
                        }
                        let _e12005 = phi_37921_;
                        let _e12007 = unpack2x16float(_e12005.x);
                        let _e12015 = (_e11943 + (min((_e11953 + 1i), (_e11941.z - 1i)) * _e11941.y));
                        let _e12016 = (_e12015 + _e11963);
                        let _e12021 = global_3.member[(_e12016 >> bitcast<u32>(1i))];
                        if ((_e12016 & 1i) == 0i) {
                            phi_37924_ = _e12021.xy;
                        } else {
                            phi_37924_ = _e12021.zw;
                        }
                        let _e12027 = phi_37924_;
                        let _e12029 = unpack2x16float(_e12027.x);
                        let _e12036 = (_e12015 + _e11966);
                        let _e12041 = global_3.member[(_e12036 >> bitcast<u32>(1i))];
                        if ((_e12036 & 1i) == 0i) {
                            phi_37925_ = _e12041.xy;
                        } else {
                            phi_37925_ = _e12041.zw;
                        }
                        let _e12047 = phi_37925_;
                        let _e12049 = unpack2x16float(_e12047.x);
                        let _e12057 = vec3(_e11949.x);
                        local_5 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e12065 = local_5[(_e11939 + 1i)];
                        let _e12067 = (_e11925 + _e12065.x);
                        let _e12071 = ((_e11936 * vec2<f32>(_e12065.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e12072 = floor(_e12071);
                        let _e12073 = (_e12071 - _e12072);
                        let _e12075 = i32(_e12072.x);
                        let _e12077 = i32(_e12072.y);
                        phi_37926_ = _e12075;
                        if (_e12075 < 0i) {
                            phi_37926_ = (_e12075 + _e12065.y);
                        }
                        let _e12082 = phi_37926_;
                        phi_37927_ = _e12082;
                        if (_e12082 >= _e12065.y) {
                            phi_37927_ = (_e12082 - _e12065.y);
                        }
                        let _e12087 = phi_37927_;
                        let _e12088 = (_e12087 + 1i);
                        let _e12090 = select(_e12088, 0i, (_e12088 == _e12065.y));
                        let _e12097 = (_e12067 + (max(_e12077, 0i) * _e12065.y));
                        let _e12098 = (_e12097 + _e12087);
                        let _e12103 = global_3.member[(_e12098 >> bitcast<u32>(1i))];
                        if ((_e12098 & 1i) == 0i) {
                            phi_37933_ = _e12103.xy;
                        } else {
                            phi_37933_ = _e12103.zw;
                        }
                        let _e12109 = phi_37933_;
                        let _e12111 = unpack2x16float(_e12109.x);
                        let _e12118 = (_e12097 + _e12090);
                        let _e12123 = global_3.member[(_e12118 >> bitcast<u32>(1i))];
                        if ((_e12118 & 1i) == 0i) {
                            phi_37935_ = _e12123.xy;
                        } else {
                            phi_37935_ = _e12123.zw;
                        }
                        let _e12129 = phi_37935_;
                        let _e12131 = unpack2x16float(_e12129.x);
                        let _e12139 = (_e12067 + (min((_e12077 + 1i), (_e12065.z - 1i)) * _e12065.y));
                        let _e12140 = (_e12139 + _e12087);
                        let _e12145 = global_3.member[(_e12140 >> bitcast<u32>(1i))];
                        if ((_e12140 & 1i) == 0i) {
                            phi_37938_ = _e12145.xy;
                        } else {
                            phi_37938_ = _e12145.zw;
                        }
                        let _e12151 = phi_37938_;
                        let _e12153 = unpack2x16float(_e12151.x);
                        let _e12160 = (_e12139 + _e12090);
                        let _e12165 = global_3.member[(_e12160 >> bitcast<u32>(1i))];
                        if ((_e12160 & 1i) == 0i) {
                            phi_37939_ = _e12165.xy;
                        } else {
                            phi_37939_ = _e12165.zw;
                        }
                        let _e12171 = phi_37939_;
                        let _e12173 = unpack2x16float(_e12171.x);
                        let _e12181 = vec3(_e12073.x);
                        let _e12194 = (_e11874 * (1f - _e11817));
                        phi_39790_ = (_e11815 + ((mix(mix(mix(vec3<f32>(_e11987.x, _e11987.y, unpack2x16float(_e11985.y).x), vec3<f32>(_e12007.x, _e12007.y, unpack2x16float(_e12005.y).x), _e12057), mix(vec3<f32>(_e12029.x, _e12029.y, unpack2x16float(_e12027.y).x), vec3<f32>(_e12049.x, _e12049.y, unpack2x16float(_e12047.y).x), _e12057), vec3(_e11949.y)), mix(mix(vec3<f32>(_e12111.x, _e12111.y, unpack2x16float(_e12109.y).x), vec3<f32>(_e12131.x, _e12131.y, unpack2x16float(_e12129.y).x), _e12181), mix(vec3<f32>(_e12153.x, _e12153.y, unpack2x16float(_e12151.y).x), vec3<f32>(_e12173.x, _e12173.y, unpack2x16float(_e12171.y).x), _e12181), vec3(_e12073.y)), vec3((_e11937 - f32(_e11939)))) * _e11885.w) * _e12194));
                        phi_39789_ = (_e11817 + _e12194);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e12199 = phi_39790_;
                        let _e12201 = phi_39789_;
                        phi_37974_ = _e12199;
                        phi_37908_ = _e12201;
                        phi_37907_ = (_e11819 + 1i);
                    }
                }
                let _e12204 = local_98;
                let _e12208 = local_99;
                phi_38017_ = (_e12208 + (_e10523 * (1f - _e12204)));
            }
            let _e12211 = phi_38017_;
            if _e10313 {
                let _e12216 = textureSample(global_6, global_7, (((vec2<f32>(_e7914, _e10307) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_38018_ = _e12216.xy;
            } else {
                let _e12219 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e10307) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_38018_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e12219.x * _e12219.x), exp2((-9.28f * _e7914))) * _e12219.x) + _e12219.y)) + _e12219.zw);
            }
            let _e12232 = phi_38018_;
            let _e12237 = ((_e7918 * _e12232.x) + vec3(_e12232.y));
            let _e12246 = (_e10293 + ((_e12237 * _e12211) * _e1843));
            phi_39343_ = _e12246;
            phi_38760_ = (((_e1786 * (1f - _e3881)) * ((_e10295 * (vec3<f32>(1f, 1f, 1f) - _e7918)) + (((vec3<f32>(1f, 1f, 1f) - _e12237) * _e11808) * _e1843))) + _e12246);
        }
        let _e12250 = phi_39343_;
        let _e12252 = phi_38760_;
        phi_39334_ = _e12250;
        phi_38756_ = _e12252;
    }
    let _e12254 = phi_39334_;
    let _e12256 = phi_38756_;
    let _e12259 = global_8.member_1[1u];
    let _e12263 = global_8.member_5;
    let _e12265 = textureSample(global_31, global_5, _e435);
    let _e12268 = global_28;
    let _e12274 = -(length(_e1362));
    let _e12277 = global.member_7[3u];
    let _e12283 = global.member_9[3u];
    phi_38947_ = (1f - exp((_e12274 * _e12277)));
    if (_e12283 != 0f) {
        let _e12287 = (_e12283 * (_e1361 - _e1360).y);
        if (abs(_e12287) < 0.0001f) {
            phi_38944_ = (1f - (0.5f * _e12287));
        } else {
            phi_38944_ = ((1f - exp(min(-(_e12287), 60f))) / _e12287);
        }
        let _e12298 = phi_38944_;
        let _e12302 = global.member_6[1u];
        let _e12305 = global.member_6[3u];
        phi_38947_ = (1f - exp(((_e12274 * (_e12277 * exp(min((-(_e12283) * (_e12302 - _e12305)), 30f)))) * _e12298)));
    }
    let _e12316 = phi_38947_;
    let _e12318 = global.member_7;
    let _e12324 = global.member_34[2u];
    phi_39329_ = mix((mix(_e12256, _e1786, vec3(_e12259)) + ((_e12263.xyz * _e12265.xyz) * (vec3<f32>(1f, 1f, 1f) + _e12268.yzw))), _e12318.xyz, vec3(_e12316));
    if (_e12324 > 0.5f) {
        let _e12328 = global.member_29[0u];
        if (_e12328 > 0.5f) {
            let _e12331 = global.member_29;
            let _e12338 = ((_e12331.z * _e1353.x) - (_e12331.w * _e1353.z));
            let _e12342 = ((_e12331.w * _e1353.x) + (_e12331.z * _e1353.z));
            let _e12346 = (1.092548f * _e12338);
            local_4 = array<f32, 9>(0.282095f, (0.488603f * _e1353.y), (0.488603f * _e12342), (0.488603f * _e12338), (_e12346 * _e1353.y), ((1.092548f * _e1353.y) * _e12342), (0.315392f * (((3f * _e12342) * _e12342) - 1f)), (_e12346 * _e12342), (0.546274f * ((_e12338 * _e12338) - (_e1353.y * _e1353.y))));
            phi_39134_ = vec3<f32>(0f, 0f, 0f);
            phi_39133_ = 0i;
            loop {
                let _e12361 = phi_39134_;
                let _e12363 = phi_39133_;
                local_100 = _e12361;
                if (_e12363 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e12367 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e12363, 0i)), 0i);
                    let _e12370 = local_4[_e12363];
                    phi_39134_ = (_e12361 + (_e12367.xyz * _e12370));
                    phi_39133_ = (_e12363 + 1i);
                }
            }
            let _e12375 = local_100;
            let _e12379 = global.member_29[1u];
            phi_39135_ = (max(_e12375, vec3<f32>(0f, 0f, 0f)) * _e12379);
        } else {
            let _e12382 = global.member_9;
            let _e12385 = global.member_8;
            let _e12394 = global.member_8[3u];
            phi_39135_ = (mix(_e12382.xyz, _e12385.xyz, vec3(((_e1353.y * 0.5f) + 0.5f))) * _e12394);
        }
        let _e12397 = phi_39135_;
        let _e12400 = global.member_34[1u];
        phi_39140_ = _e12397;
        if (_e12400 > 0.5f) {
            let _e12405 = global.member_34[0u];
            phi_39139_ = _e12397;
            phi_39138_ = 0i;
            loop {
                let _e12408 = phi_39139_;
                let _e12410 = phi_39138_;
                local_130 = _e12408;
                if (_e12410 < i32(_e12400)) {
                    let _e12413 = (8i * (i32(_e12405) + _e12410));
                    let _e12417 = global_3.member[(_e12413 + 3i)];
                    let _e12418 = bitcast<vec4<f32>>(_e12417);
                    let _e12421 = global_3.member[_e12413];
                    let _e12422 = bitcast<vec4<f32>>(_e12421);
                    let _e12426 = global_3.member[(_e12413 + 1i)];
                    let _e12427 = bitcast<vec4<f32>>(_e12426);
                    let _e12431 = global_3.member[(_e12413 + 2i)];
                    let _e12432 = bitcast<vec4<f32>>(_e12431);
                    let _e12433 = _e12422.xyz;
                    let _e12437 = _e12427.xyz;
                    let _e12441 = _e12432.xyz;
                    let _e12445 = vec3<f32>((dot(_e12433, _e1361) + _e12422.w), (dot(_e12437, _e1361) + _e12427.w), (dot(_e12441, _e1361) + _e12432.w));
                    let _e12446 = _e12418.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e12450 = (_e12446 - abs(_e12445));
                            let _e12455 = min(_e12450.x, min(_e12450.y, _e12450.z));
                            if (_e12455 <= 0f) {
                                phi_39611_ = 0f;
                                break;
                            }
                            if (_e12418.w <= 0f) {
                                phi_39611_ = 1f;
                                break;
                            }
                            let _e12459 = min((_e12455 / _e12418.w), 1f);
                            phi_39611_ = ((_e12459 * _e12459) * (3f - (2f * _e12459)));
                            break;
                        }
                    }
                    let _e12465 = phi_39611_;
                    if (_e12465 <= 0f) {
                        phi_39877_ = _e12408;
                        continue;
                    }
                    let _e12470 = global_3.member[(_e12413 + 4i)];
                    let _e12472 = bitcast<vec4<f32>>(_e12470).xyz;
                    let _e12476 = global_3.member[(_e12413 + 5i)];
                    let _e12477 = bitcast<vec4<f32>>(_e12476);
                    let _e12482 = global_3.member[(_e12413 + 6i)][0u];
                    let _e12483 = bitcast<i32>(_e12482);
                    let _e12484 = dot(_e12433, _e1353);
                    let _e12485 = dot(_e12437, _e1353);
                    let _e12486 = dot(_e12441, _e1353);
                    let _e12487 = vec3<f32>(_e12484, _e12485, _e12486);
                    let _e12493 = ((_e1361 + (_e1353 * _e12477.x)) + (_e1363 * _e12477.y));
                    let _e12508 = clamp(((((vec3<f32>((dot(_e12433, _e12493) + _e12422.w), (dot(_e12437, _e12493) + _e12427.w), (dot(_e12441, _e12493) + _e12432.w)) + _e12446) / max((_e12446 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e12472) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e12472 - vec3<f32>(1f, 1f, 1f)));
                    let _e12509 = vec3<i32>(_e12472);
                    let _e12513 = min(vec3<i32>(_e12508), max((_e12509 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e12515 = (_e12508 - vec3<f32>(_e12513));
                    let _e12516 = (0.488603f * _e12485);
                    let _e12517 = (0.488603f * _e12486);
                    let _e12518 = (0.488603f * _e12484);
                    let _e12519 = (1.092548f * _e12484);
                    let _e12520 = (_e12519 * _e12485);
                    let _e12522 = ((1.092548f * _e12485) * _e12486);
                    let _e12526 = (0.315392f * (((3f * _e12486) * _e12486) - 1f));
                    let _e12527 = (_e12519 * _e12486);
                    let _e12531 = (0.546274f * ((_e12484 * _e12484) - (_e12485 * _e12485)));
                    let _e12532 = (_e12509 - vec3<i32>(1i, 1i, 1i));
                    let _e12533 = min(_e12513, _e12532);
                    let _e12544 = (_e12483 + ((_e12533.x + (_e12509.x * (_e12533.y + (_e12509.y * _e12533.z)))) * 4i));
                    let _e12545 = (vec3<f32>(1f, 1f, 1f) - _e12515);
                    let _e12552 = ((((((vec3<f32>(_e12533) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12472) * _e12446) * 2f) - _e12446) - _e12445);
                    let _e12558 = (dot((_e12552 * inverseSqrt(max(dot(_e12552, _e12552), 0.0000000001f))), _e12487) + 1f);
                    let _e12561 = (_e12545.x * _e12545.y);
                    let _e12568 = (_e12544 + 3i);
                    let _e12572 = global_3.member[_e12568][1u];
                    let _e12577 = (((_e12561 * _e12545.z) * ((0.25f * (_e12558 * _e12558)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12572).y > 0.5f)));
                    let _e12580 = global_3.member[_e12544];
                    let _e12584 = global_3.member[(_e12544 + 1i)];
                    let _e12588 = global_3.member[(_e12544 + 2i)];
                    let _e12591 = global_3.member[_e12568];
                    let _e12593 = unpack2x16float(_e12580.x);
                    let _e12595 = unpack2x16float(_e12580.y);
                    let _e12597 = unpack2x16float(_e12580.z);
                    let _e12599 = unpack2x16float(_e12580.w);
                    let _e12601 = unpack2x16float(_e12584.x);
                    let _e12603 = unpack2x16float(_e12584.y);
                    let _e12605 = unpack2x16float(_e12584.z);
                    let _e12607 = unpack2x16float(_e12584.w);
                    let _e12609 = unpack2x16float(_e12588.x);
                    let _e12611 = unpack2x16float(_e12588.y);
                    let _e12613 = unpack2x16float(_e12588.z);
                    let _e12615 = unpack2x16float(_e12588.w);
                    let _e12617 = unpack2x16float(_e12591.x);
                    let _e12673 = ((((((((((vec3<f32>(_e12593.x, _e12593.y, _e12595.x) * 0.282095f) + (vec3<f32>(_e12595.y, _e12597.x, _e12597.y) * _e12516)) + (vec3<f32>(_e12599.x, _e12599.y, _e12601.x) * _e12517)) + (vec3<f32>(_e12601.y, _e12603.x, _e12603.y) * _e12518)) + (vec3<f32>(_e12605.x, _e12605.y, _e12607.x) * _e12520)) + (vec3<f32>(_e12607.y, _e12609.x, _e12609.y) * _e12522)) + (vec3<f32>(_e12611.x, _e12611.y, _e12613.x) * _e12526)) + (vec3<f32>(_e12613.y, _e12615.x, _e12615.y) * _e12527)) + (vec3<f32>(_e12617.x, _e12617.y, unpack2x16float(_e12591.y).x) * _e12531)) * _e12577);
                    let _e12679 = min((_e12513 + vec3<i32>(1i, 0i, 0i)), _e12532);
                    let _e12688 = (_e12483 + ((_e12679.x + (_e12509.x * (_e12679.y + (_e12509.y * _e12679.z)))) * 4i));
                    let _e12695 = ((((((vec3<f32>(_e12679) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12472) * _e12446) * 2f) - _e12446) - _e12445);
                    let _e12701 = (dot((_e12695 * inverseSqrt(max(dot(_e12695, _e12695), 0.0000000001f))), _e12487) + 1f);
                    let _e12703 = (_e12515.x * _e12545.y);
                    let _e12709 = (_e12688 + 3i);
                    let _e12713 = global_3.member[_e12709][1u];
                    let _e12718 = (((_e12703 * _e12545.z) * ((0.25f * (_e12701 * _e12701)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12713).y > 0.5f)));
                    let _e12721 = global_3.member[_e12688];
                    let _e12725 = global_3.member[(_e12688 + 1i)];
                    let _e12729 = global_3.member[(_e12688 + 2i)];
                    let _e12732 = global_3.member[_e12709];
                    let _e12734 = unpack2x16float(_e12721.x);
                    let _e12736 = unpack2x16float(_e12721.y);
                    let _e12738 = unpack2x16float(_e12721.z);
                    let _e12740 = unpack2x16float(_e12721.w);
                    let _e12742 = unpack2x16float(_e12725.x);
                    let _e12744 = unpack2x16float(_e12725.y);
                    let _e12746 = unpack2x16float(_e12725.z);
                    let _e12748 = unpack2x16float(_e12725.w);
                    let _e12750 = unpack2x16float(_e12729.x);
                    let _e12752 = unpack2x16float(_e12729.y);
                    let _e12754 = unpack2x16float(_e12729.z);
                    let _e12756 = unpack2x16float(_e12729.w);
                    let _e12758 = unpack2x16float(_e12732.x);
                    let _e12814 = ((((((((((vec3<f32>(_e12734.x, _e12734.y, _e12736.x) * 0.282095f) + (vec3<f32>(_e12736.y, _e12738.x, _e12738.y) * _e12516)) + (vec3<f32>(_e12740.x, _e12740.y, _e12742.x) * _e12517)) + (vec3<f32>(_e12742.y, _e12744.x, _e12744.y) * _e12518)) + (vec3<f32>(_e12746.x, _e12746.y, _e12748.x) * _e12520)) + (vec3<f32>(_e12748.y, _e12750.x, _e12750.y) * _e12522)) + (vec3<f32>(_e12752.x, _e12752.y, _e12754.x) * _e12526)) + (vec3<f32>(_e12754.y, _e12756.x, _e12756.y) * _e12527)) + (vec3<f32>(_e12758.x, _e12758.y, unpack2x16float(_e12732.y).x) * _e12531)) * _e12718);
                    let _e12821 = min((_e12513 + vec3<i32>(0i, 1i, 0i)), _e12532);
                    let _e12830 = (_e12483 + ((_e12821.x + (_e12509.x * (_e12821.y + (_e12509.y * _e12821.z)))) * 4i));
                    let _e12837 = ((((((vec3<f32>(_e12821) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12472) * _e12446) * 2f) - _e12446) - _e12445);
                    let _e12843 = (dot((_e12837 * inverseSqrt(max(dot(_e12837, _e12837), 0.0000000001f))), _e12487) + 1f);
                    let _e12845 = (_e12545.x * _e12515.y);
                    let _e12851 = (_e12830 + 3i);
                    let _e12855 = global_3.member[_e12851][1u];
                    let _e12860 = (((_e12845 * _e12545.z) * ((0.25f * (_e12843 * _e12843)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12855).y > 0.5f)));
                    let _e12863 = global_3.member[_e12830];
                    let _e12867 = global_3.member[(_e12830 + 1i)];
                    let _e12871 = global_3.member[(_e12830 + 2i)];
                    let _e12874 = global_3.member[_e12851];
                    let _e12876 = unpack2x16float(_e12863.x);
                    let _e12878 = unpack2x16float(_e12863.y);
                    let _e12880 = unpack2x16float(_e12863.z);
                    let _e12882 = unpack2x16float(_e12863.w);
                    let _e12884 = unpack2x16float(_e12867.x);
                    let _e12886 = unpack2x16float(_e12867.y);
                    let _e12888 = unpack2x16float(_e12867.z);
                    let _e12890 = unpack2x16float(_e12867.w);
                    let _e12892 = unpack2x16float(_e12871.x);
                    let _e12894 = unpack2x16float(_e12871.y);
                    let _e12896 = unpack2x16float(_e12871.z);
                    let _e12898 = unpack2x16float(_e12871.w);
                    let _e12900 = unpack2x16float(_e12874.x);
                    let _e12956 = ((((((((((vec3<f32>(_e12876.x, _e12876.y, _e12878.x) * 0.282095f) + (vec3<f32>(_e12878.y, _e12880.x, _e12880.y) * _e12516)) + (vec3<f32>(_e12882.x, _e12882.y, _e12884.x) * _e12517)) + (vec3<f32>(_e12884.y, _e12886.x, _e12886.y) * _e12518)) + (vec3<f32>(_e12888.x, _e12888.y, _e12890.x) * _e12520)) + (vec3<f32>(_e12890.y, _e12892.x, _e12892.y) * _e12522)) + (vec3<f32>(_e12894.x, _e12894.y, _e12896.x) * _e12526)) + (vec3<f32>(_e12896.y, _e12898.x, _e12898.y) * _e12527)) + (vec3<f32>(_e12900.x, _e12900.y, unpack2x16float(_e12874.y).x) * _e12531)) * _e12860);
                    let _e12963 = min((_e12513 + vec3<i32>(1i, 1i, 0i)), _e12532);
                    let _e12972 = (_e12483 + ((_e12963.x + (_e12509.x * (_e12963.y + (_e12509.y * _e12963.z)))) * 4i));
                    let _e12979 = ((((((vec3<f32>(_e12963) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12472) * _e12446) * 2f) - _e12446) - _e12445);
                    let _e12985 = (dot((_e12979 * inverseSqrt(max(dot(_e12979, _e12979), 0.0000000001f))), _e12487) + 1f);
                    let _e12986 = (_e12515.x * _e12515.y);
                    let _e12992 = (_e12972 + 3i);
                    let _e12996 = global_3.member[_e12992][1u];
                    let _e13001 = (((_e12986 * _e12545.z) * ((0.25f * (_e12985 * _e12985)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12996).y > 0.5f)));
                    let _e13004 = global_3.member[_e12972];
                    let _e13008 = global_3.member[(_e12972 + 1i)];
                    let _e13012 = global_3.member[(_e12972 + 2i)];
                    let _e13015 = global_3.member[_e12992];
                    let _e13017 = unpack2x16float(_e13004.x);
                    let _e13019 = unpack2x16float(_e13004.y);
                    let _e13021 = unpack2x16float(_e13004.z);
                    let _e13023 = unpack2x16float(_e13004.w);
                    let _e13025 = unpack2x16float(_e13008.x);
                    let _e13027 = unpack2x16float(_e13008.y);
                    let _e13029 = unpack2x16float(_e13008.z);
                    let _e13031 = unpack2x16float(_e13008.w);
                    let _e13033 = unpack2x16float(_e13012.x);
                    let _e13035 = unpack2x16float(_e13012.y);
                    let _e13037 = unpack2x16float(_e13012.z);
                    let _e13039 = unpack2x16float(_e13012.w);
                    let _e13041 = unpack2x16float(_e13015.x);
                    let _e13097 = ((((((((((vec3<f32>(_e13017.x, _e13017.y, _e13019.x) * 0.282095f) + (vec3<f32>(_e13019.y, _e13021.x, _e13021.y) * _e12516)) + (vec3<f32>(_e13023.x, _e13023.y, _e13025.x) * _e12517)) + (vec3<f32>(_e13025.y, _e13027.x, _e13027.y) * _e12518)) + (vec3<f32>(_e13029.x, _e13029.y, _e13031.x) * _e12520)) + (vec3<f32>(_e13031.y, _e13033.x, _e13033.y) * _e12522)) + (vec3<f32>(_e13035.x, _e13035.y, _e13037.x) * _e12526)) + (vec3<f32>(_e13037.y, _e13039.x, _e13039.y) * _e12527)) + (vec3<f32>(_e13041.x, _e13041.y, unpack2x16float(_e13015.y).x) * _e12531)) * _e13001);
                    let _e13104 = min((_e12513 + vec3<i32>(0i, 0i, 1i)), _e12532);
                    let _e13113 = (_e12483 + ((_e13104.x + (_e12509.x * (_e13104.y + (_e12509.y * _e13104.z)))) * 4i));
                    let _e13120 = ((((((vec3<f32>(_e13104) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12472) * _e12446) * 2f) - _e12446) - _e12445);
                    let _e13126 = (dot((_e13120 * inverseSqrt(max(dot(_e13120, _e13120), 0.0000000001f))), _e12487) + 1f);
                    let _e13133 = (_e13113 + 3i);
                    let _e13137 = global_3.member[_e13133][1u];
                    let _e13142 = (((_e12561 * _e12515.z) * ((0.25f * (_e13126 * _e13126)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13137).y > 0.5f)));
                    let _e13145 = global_3.member[_e13113];
                    let _e13149 = global_3.member[(_e13113 + 1i)];
                    let _e13153 = global_3.member[(_e13113 + 2i)];
                    let _e13156 = global_3.member[_e13133];
                    let _e13158 = unpack2x16float(_e13145.x);
                    let _e13160 = unpack2x16float(_e13145.y);
                    let _e13162 = unpack2x16float(_e13145.z);
                    let _e13164 = unpack2x16float(_e13145.w);
                    let _e13166 = unpack2x16float(_e13149.x);
                    let _e13168 = unpack2x16float(_e13149.y);
                    let _e13170 = unpack2x16float(_e13149.z);
                    let _e13172 = unpack2x16float(_e13149.w);
                    let _e13174 = unpack2x16float(_e13153.x);
                    let _e13176 = unpack2x16float(_e13153.y);
                    let _e13178 = unpack2x16float(_e13153.z);
                    let _e13180 = unpack2x16float(_e13153.w);
                    let _e13182 = unpack2x16float(_e13156.x);
                    let _e13238 = ((((((((((vec3<f32>(_e13158.x, _e13158.y, _e13160.x) * 0.282095f) + (vec3<f32>(_e13160.y, _e13162.x, _e13162.y) * _e12516)) + (vec3<f32>(_e13164.x, _e13164.y, _e13166.x) * _e12517)) + (vec3<f32>(_e13166.y, _e13168.x, _e13168.y) * _e12518)) + (vec3<f32>(_e13170.x, _e13170.y, _e13172.x) * _e12520)) + (vec3<f32>(_e13172.y, _e13174.x, _e13174.y) * _e12522)) + (vec3<f32>(_e13176.x, _e13176.y, _e13178.x) * _e12526)) + (vec3<f32>(_e13178.y, _e13180.x, _e13180.y) * _e12527)) + (vec3<f32>(_e13182.x, _e13182.y, unpack2x16float(_e13156.y).x) * _e12531)) * _e13142);
                    let _e13245 = min((_e12513 + vec3<i32>(1i, 0i, 1i)), _e12532);
                    let _e13254 = (_e12483 + ((_e13245.x + (_e12509.x * (_e13245.y + (_e12509.y * _e13245.z)))) * 4i));
                    let _e13261 = ((((((vec3<f32>(_e13245) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12472) * _e12446) * 2f) - _e12446) - _e12445);
                    let _e13267 = (dot((_e13261 * inverseSqrt(max(dot(_e13261, _e13261), 0.0000000001f))), _e12487) + 1f);
                    let _e13273 = (_e13254 + 3i);
                    let _e13277 = global_3.member[_e13273][1u];
                    let _e13282 = (((_e12703 * _e12515.z) * ((0.25f * (_e13267 * _e13267)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13277).y > 0.5f)));
                    let _e13285 = global_3.member[_e13254];
                    let _e13289 = global_3.member[(_e13254 + 1i)];
                    let _e13293 = global_3.member[(_e13254 + 2i)];
                    let _e13296 = global_3.member[_e13273];
                    let _e13298 = unpack2x16float(_e13285.x);
                    let _e13300 = unpack2x16float(_e13285.y);
                    let _e13302 = unpack2x16float(_e13285.z);
                    let _e13304 = unpack2x16float(_e13285.w);
                    let _e13306 = unpack2x16float(_e13289.x);
                    let _e13308 = unpack2x16float(_e13289.y);
                    let _e13310 = unpack2x16float(_e13289.z);
                    let _e13312 = unpack2x16float(_e13289.w);
                    let _e13314 = unpack2x16float(_e13293.x);
                    let _e13316 = unpack2x16float(_e13293.y);
                    let _e13318 = unpack2x16float(_e13293.z);
                    let _e13320 = unpack2x16float(_e13293.w);
                    let _e13322 = unpack2x16float(_e13296.x);
                    let _e13378 = ((((((((((vec3<f32>(_e13298.x, _e13298.y, _e13300.x) * 0.282095f) + (vec3<f32>(_e13300.y, _e13302.x, _e13302.y) * _e12516)) + (vec3<f32>(_e13304.x, _e13304.y, _e13306.x) * _e12517)) + (vec3<f32>(_e13306.y, _e13308.x, _e13308.y) * _e12518)) + (vec3<f32>(_e13310.x, _e13310.y, _e13312.x) * _e12520)) + (vec3<f32>(_e13312.y, _e13314.x, _e13314.y) * _e12522)) + (vec3<f32>(_e13316.x, _e13316.y, _e13318.x) * _e12526)) + (vec3<f32>(_e13318.y, _e13320.x, _e13320.y) * _e12527)) + (vec3<f32>(_e13322.x, _e13322.y, unpack2x16float(_e13296.y).x) * _e12531)) * _e13282);
                    let _e13385 = min((_e12513 + vec3<i32>(0i, 1i, 1i)), _e12532);
                    let _e13394 = (_e12483 + ((_e13385.x + (_e12509.x * (_e13385.y + (_e12509.y * _e13385.z)))) * 4i));
                    let _e13401 = ((((((vec3<f32>(_e13385) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12472) * _e12446) * 2f) - _e12446) - _e12445);
                    let _e13407 = (dot((_e13401 * inverseSqrt(max(dot(_e13401, _e13401), 0.0000000001f))), _e12487) + 1f);
                    let _e13413 = (_e13394 + 3i);
                    let _e13417 = global_3.member[_e13413][1u];
                    let _e13422 = (((_e12845 * _e12515.z) * ((0.25f * (_e13407 * _e13407)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13417).y > 0.5f)));
                    let _e13425 = global_3.member[_e13394];
                    let _e13429 = global_3.member[(_e13394 + 1i)];
                    let _e13433 = global_3.member[(_e13394 + 2i)];
                    let _e13436 = global_3.member[_e13413];
                    let _e13438 = unpack2x16float(_e13425.x);
                    let _e13440 = unpack2x16float(_e13425.y);
                    let _e13442 = unpack2x16float(_e13425.z);
                    let _e13444 = unpack2x16float(_e13425.w);
                    let _e13446 = unpack2x16float(_e13429.x);
                    let _e13448 = unpack2x16float(_e13429.y);
                    let _e13450 = unpack2x16float(_e13429.z);
                    let _e13452 = unpack2x16float(_e13429.w);
                    let _e13454 = unpack2x16float(_e13433.x);
                    let _e13456 = unpack2x16float(_e13433.y);
                    let _e13458 = unpack2x16float(_e13433.z);
                    let _e13460 = unpack2x16float(_e13433.w);
                    let _e13462 = unpack2x16float(_e13436.x);
                    let _e13518 = ((((((((((vec3<f32>(_e13438.x, _e13438.y, _e13440.x) * 0.282095f) + (vec3<f32>(_e13440.y, _e13442.x, _e13442.y) * _e12516)) + (vec3<f32>(_e13444.x, _e13444.y, _e13446.x) * _e12517)) + (vec3<f32>(_e13446.y, _e13448.x, _e13448.y) * _e12518)) + (vec3<f32>(_e13450.x, _e13450.y, _e13452.x) * _e12520)) + (vec3<f32>(_e13452.y, _e13454.x, _e13454.y) * _e12522)) + (vec3<f32>(_e13456.x, _e13456.y, _e13458.x) * _e12526)) + (vec3<f32>(_e13458.y, _e13460.x, _e13460.y) * _e12527)) + (vec3<f32>(_e13462.x, _e13462.y, unpack2x16float(_e13436.y).x) * _e12531)) * _e13422);
                    let _e13525 = min((_e12513 + vec3<i32>(1i, 1i, 1i)), _e12532);
                    let _e13534 = (_e12483 + ((_e13525.x + (_e12509.x * (_e13525.y + (_e12509.y * _e13525.z)))) * 4i));
                    let _e13541 = ((((((vec3<f32>(_e13525) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12472) * _e12446) * 2f) - _e12446) - _e12445);
                    let _e13547 = (dot((_e13541 * inverseSqrt(max(dot(_e13541, _e13541), 0.0000000001f))), _e12487) + 1f);
                    let _e13553 = (_e13534 + 3i);
                    let _e13557 = global_3.member[_e13553][1u];
                    let _e13562 = (((_e12986 * _e12515.z) * ((0.25f * (_e13547 * _e13547)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13557).y > 0.5f)));
                    let _e13565 = global_3.member[_e13534];
                    let _e13569 = global_3.member[(_e13534 + 1i)];
                    let _e13573 = global_3.member[(_e13534 + 2i)];
                    let _e13576 = global_3.member[_e13553];
                    let _e13578 = unpack2x16float(_e13565.x);
                    let _e13580 = unpack2x16float(_e13565.y);
                    let _e13582 = unpack2x16float(_e13565.z);
                    let _e13584 = unpack2x16float(_e13565.w);
                    let _e13586 = unpack2x16float(_e13569.x);
                    let _e13588 = unpack2x16float(_e13569.y);
                    let _e13590 = unpack2x16float(_e13569.z);
                    let _e13592 = unpack2x16float(_e13569.w);
                    let _e13594 = unpack2x16float(_e13573.x);
                    let _e13596 = unpack2x16float(_e13573.y);
                    let _e13598 = unpack2x16float(_e13573.z);
                    let _e13600 = unpack2x16float(_e13573.w);
                    let _e13602 = unpack2x16float(_e13576.x);
                    let _e13658 = ((((((((((vec3<f32>(_e13578.x, _e13578.y, _e13580.x) * 0.282095f) + (vec3<f32>(_e13580.y, _e13582.x, _e13582.y) * _e12516)) + (vec3<f32>(_e13584.x, _e13584.y, _e13586.x) * _e12517)) + (vec3<f32>(_e13586.y, _e13588.x, _e13588.y) * _e12518)) + (vec3<f32>(_e13590.x, _e13590.y, _e13592.x) * _e12520)) + (vec3<f32>(_e13592.y, _e13594.x, _e13594.y) * _e12522)) + (vec3<f32>(_e13596.x, _e13596.y, _e13598.x) * _e12526)) + (vec3<f32>(_e13598.y, _e13600.x, _e13600.y) * _e12527)) + (vec3<f32>(_e13602.x, _e13602.y, unpack2x16float(_e13576.y).x) * _e12531)) * _e13562);
                    let _e13663 = (((((((vec4<f32>(_e12673.x, _e12673.y, _e12673.z, _e12577) + vec4<f32>(_e12814.x, _e12814.y, _e12814.z, _e12718)) + vec4<f32>(_e12956.x, _e12956.y, _e12956.z, _e12860)) + vec4<f32>(_e13097.x, _e13097.y, _e13097.z, _e13001)) + vec4<f32>(_e13238.x, _e13238.y, _e13238.z, _e13142)) + vec4<f32>(_e13378.x, _e13378.y, _e13378.z, _e13282)) + vec4<f32>(_e13518.x, _e13518.y, _e13518.z, _e13422)) + vec4<f32>(_e13658.x, _e13658.y, _e13658.z, _e13562));
                    phi_39878_ = _e12408;
                    if (_e13663.w > 0.00001f) {
                        phi_39878_ = mix(_e12408, ((max(_e13663.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e13663.w)) * _e12477.z), vec3(_e12465));
                    }
                    let _e13675 = phi_39878_;
                    phi_39877_ = _e13675;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e13677 = phi_39877_;
                    phi_39139_ = _e13677;
                    phi_39138_ = (_e12410 + 1i);
                }
            }
            let _e14173 = local_130;
            phi_39140_ = _e14173;
        }
        let _e13680 = phi_39140_;
        phi_39329_ = (_e13680 * _e1843);
    }
    let _e13683 = phi_39329_;
    let _e13686 = global.member_33[3u];
    phi_39358_ = _e13683;
    if (_e13686 > 0.5f) {
        phi_39358_ = (_e13683 / (vec3<f32>(1f, 1f, 1f) + _e13683));
    }
    let _e13691 = phi_39358_;
    let _e13694 = global_23.member_1[3u];
    let _e13695 = (_e13694 > 0.5f);
    phi_6991_ = _e13695;
    if _e13695 {
        phi_6991_ = (_e13686 < 0.5f);
    }
    let _e13698 = phi_6991_;
    phi_39359_ = ((_e603 * _e606) * _e593.w);
    if _e13698 {
        phi_39359_ = (-1f - max(dot((_e12254 * (1f - _e12316)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e13705 = phi_39359_;
    global_32 = vec4<f32>(_e13691.x, _e13691.y, _e13691.z, _e13705);
    let _e13710 = global_34;
    let _e13711 = global_35;
    switch bitcast<i32>(0u) {
        default: {
            if (_e13711.w <= 0f) {
                phi_39610_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_39610_ = (((_e13711.xy / vec2(_e13711.w)) - (_e13710.xy / vec2(_e13710.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e13725 = phi_39610_;
    global_33 = _e13725;
    return;
}

@fragment 
fn main(@location(1) param: vec3<f32>, @location(8) param_1: vec4<f32>, @location(4) param_2: vec3<f32>, @location(11) param_3: vec3<f32>, @location(12) param_4: vec3<f32>, @location(13) param_5: vec3<f32>, @location(0) param_6: vec3<f32>, @builtin(position) param_7: vec4<f32>, @builtin(front_facing) param_8: bool, @location(2) param_9: vec2<f32>, @location(3) param_10: vec4<f32>, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
    global_9 = param;
    global_10 = param_1;
    global_11 = param_2;
    global_12 = param_3;
    global_13 = param_4;
    global_14 = param_5;
    global_17 = param_6;
    global_20 = param_7;
    global_24 = param_8;
    global_25 = param_9;
    global_27 = param_10;
    global_28 = param_11;
    global_34 = param_12;
    global_35 = param_13;
    function_();
    let _e30 = global_32;
    let _e31 = global_33;
    return FragmentOutput(_e30, _e31);
}

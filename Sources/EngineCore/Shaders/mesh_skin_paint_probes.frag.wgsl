// Generated from mesh_skin_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 68b00a0837bd24ae
// glsl-fnv1a64: 3e99cbfaaa810ad9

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
    member: array<u32>,
}

struct type_44 {
    member: array<vec4<u32>>,
}

struct type_52 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_58 {
    member: array<vec4<f32>, 1024>,
}

struct type_61 {
    member: array<vec4<u32>, 1024>,
}

struct type_64 {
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
@group(2) @binding(26) 
var<storage> global_4: type_39;
@group(2) @binding(25) 
var<storage> global_5: type_44;
@group(2) @binding(14) 
var global_6: texture_2d<f32>;
@group(2) @binding(17) 
var global_7: sampler;
@group(2) @binding(15) 
var global_8: texture_2d<f32>;
@group(2) @binding(23) 
var global_9: sampler;
@group(2) @binding(2) 
var<uniform> global_10: type_52;
var<private> global_11: vec3<f32>;
var<private> global_12: vec4<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec3<f32>;
var<private> global_16: vec3<f32>;
@group(2) @binding(11) 
var global_17: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_18: type_58;
var<private> global_19: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_20: type_58;
@group(2) @binding(5) 
var<uniform> global_21: type_58;
@group(2) @binding(6) 
var<uniform> global_22: type_61;
@group(2) @binding(7) 
var<uniform> global_23: type_61;
@group(3) @binding(0) 
var<uniform> global_24: type_64;
var<private> global_25: bool;
var<private> global_26: vec2<f32>;
@group(2) @binding(9) 
var global_27: texture_2d<f32>;
var<private> global_28: vec4<f32>;
var<private> global_29: vec4<f32>;
@group(2) @binding(12) 
var global_30: texture_2d<f32>;
var<private> global_31: vec4<f32>;
@group(2) @binding(10) 
var global_32: texture_2d<f32>;
var<private> global_33: vec4<f32>;
@group(2) @binding(13) 
var global_34: texture_2d<f32>;
var<private> global_35: vec4<f32>;
var<private> global_36: vec2<f32>;
var<private> global_37: vec4<f32>;
var<private> global_38: vec4<f32>;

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
    var phi_40048_: vec2<f32>;
    var phi_40049_: vec2<f32>;
    var phi_40050_: vec2<f32>;
    var phi_40051_: vec2<f32>;
    var phi_40052_: vec2<f32>;
    var phi_40053_: vec2<f32>;
    var phi_40054_: vec2<f32>;
    var phi_40055_: vec2<f32>;
    var phi_40056_: vec2<f32>;
    var phi_40057_: vec4<f32>;
    var phi_40058_: vec4<f32>;
    var phi_40059_: vec4<f32>;
    var phi_40230_: vec4<f32>;
    var phi_40208_: vec2<f32>;
    var phi_40181_: vec4<f32>;
    var phi_40161_: vec2<f32>;
    var phi_40136_: vec4<f32>;
    var phi_40117_: vec2<f32>;
    var phi_40098_: vec3<f32>;
    var phi_40078_: vec3<f32>;
    var phi_40060_: vec4<f32>;
    var phi_40063_: vec3<f32>;
    var phi_40061_: f32;
    var local_51: vec3<f32>;
    var phi_41052_: vec2<f32>;
    var phi_40979_: f32;
    var phi_40399_: vec3<f32>;
    var phi_40066_: vec3<f32>;
    var phi_40093_: vec3<f32>;
    var phi_40863_: vec4<f32>;
    var phi_40075_: vec3<f32>;
    var phi_40067_: vec3<f32>;
    var phi_40148_: vec2<f32>;
    var phi_40149_: vec3<f32>;
    var phi_40199_: vec3<f32>;
    var phi_40192_: vec2<f32>;
    var phi_40193_: vec3<f32>;
    var phi_40248_: vec3<f32>;
    var phi_40241_: vec2<f32>;
    var phi_40242_: vec3<f32>;
    var phi_40249_: vec3<f32>;
    var phi_40069_: vec2<f32>;
    var phi_40070_: vec3<f32>;
    var phi_40255_: vec3<f32>;
    var phi_40254_: vec3<f32>;
    var phi_40253_: vec3<f32>;
    var phi_40250_: f32;
    var phi_7094_: bool;
    var phi_41135_: vec3<f32>;
    var phi_40256_: i32;
    var phi_9420_: bool;
    var local_52: i32;
    var local_53: i32;
    var phi_40258_: f32;
    var local_54: i32;
    var local_55: i32;
    var phi_9610_: bool;
    var phi_9617_: bool;
    var phi_9624_: bool;
    var local_56: i32;
    var local_57: i32;
    var local_58: i32;
    var local_59: f32;
    var phi_40275_: vec2<f32>;
    var phi_40273_: f32;
    var phi_40272_: f32;
    var phi_40271_: i32;
    var local_60: f32;
    var local_61: f32;
    var phi_40263_: f32;
    var phi_40260_: i32;
    var phi_40269_: f32;
    var phi_40266_: i32;
    var local_62: f32;
    var phi_40270_: f32;
    var phi_40274_: f32;
    var phi_40276_: f32;
    var local_63: i32;
    var local_64: i32;
    var local_65: i32;
    var local_66: bool;
    var phi_40287_: f32;
    var phi_10096_: bool;
    var phi_10103_: bool;
    var phi_10110_: bool;
    var local_67: f32;
    var phi_40305_: vec2<f32>;
    var phi_40303_: f32;
    var phi_40302_: f32;
    var phi_40301_: i32;
    var local_68: f32;
    var local_69: f32;
    var phi_40293_: f32;
    var phi_40290_: i32;
    var phi_40299_: f32;
    var phi_40296_: i32;
    var local_70: f32;
    var phi_40300_: f32;
    var phi_40304_: f32;
    var phi_40306_: f32;
    var phi_40332_: f32;
    var phi_40329_: vec3<f32>;
    var phi_40331_: f32;
    var phi_40328_: vec3<f32>;
    var phi_40334_: vec3<f32>;
    var phi_40333_: f32;
    var local_71: f32;
    var phi_40364_: f32;
    var phi_40363_: f32;
    var phi_40362_: i32;
    var phi_40374_: f32;
    var phi_40370_: f32;
    var phi_40365_: i32;
    var phi_10593_: bool;
    var phi_10601_: bool;
    var local_72: f32;
    var phi_10638_: bool;
    var phi_43438_: f32;
    var phi_43437_: f32;
    var local_73: f32;
    var local_74: f32;
    var local_75: f32;
    var phi_40379_: f32;
    var phi_41189_: f32;
    var phi_41188_: f32;
    var phi_41117_: vec3<f32>;
    var phi_40705_: vec4<f32>;
    var phi_40807_: vec4<f32>;
    var phi_40808_: vec4<f32>;
    var phi_40809_: vec4<f32>;
    var phi_40810_: f32;
    var phi_40835_: vec4<f32>;
    var phi_40847_: vec4<f32>;
    var phi_40848_: vec4<f32>;
    var phi_40849_: vec4<f32>;
    var phi_40916_: f32;
    var phi_41203_: f32;
    var phi_42304_: vec3<f32>;
    var phi_42303_: i32;
    var local_76: vec3<f32>;
    var phi_42305_: vec3<f32>;
    var phi_42315_: vec3<f32>;
    var phi_42314_: i32;
    var local_77: vec3<f32>;
    var phi_42316_: vec3<f32>;
    var phi_42322_: vec3<f32>;
    var phi_42321_: i32;
    var phi_43426_: f32;
    var phi_43587_: vec3<f32>;
    var phi_43586_: vec3<f32>;
    var local_78: vec3<f32>;
    var phi_42332_: vec3<f32>;
    var phi_42333_: vec3<f32>;
    var phi_42329_: u32;
    var phi_14104_: bool;
    var phi_14111_: bool;
    var phi_14118_: bool;
    var phi_14125_: bool;
    var phi_43319_: vec2<f32>;
    var phi_43317_: f32;
    var phi_43316_: f32;
    var phi_43315_: i32;
    var local_79: f32;
    var local_80: f32;
    var phi_43307_: f32;
    var phi_43304_: i32;
    var phi_43313_: f32;
    var phi_43310_: i32;
    var local_81: f32;
    var phi_43314_: f32;
    var phi_43318_: f32;
    var phi_14197_: bool;
    var phi_43287_: i32;
    var phi_43286_: i32;
    var phi_43284_: f32;
    var phi_43303_: vec2<f32>;
    var phi_43301_: f32;
    var phi_43300_: f32;
    var phi_43299_: i32;
    var local_82: f32;
    var local_83: f32;
    var phi_43291_: f32;
    var phi_43288_: i32;
    var phi_43297_: f32;
    var phi_43294_: i32;
    var local_84: f32;
    var phi_43298_: f32;
    var phi_43302_: f32;
    var phi_43320_: f32;
    var phi_43383_: vec3<f32>;
    var phi_42331_: vec3<f32>;
    var phi_40946_: vec4<f32>;
    var phi_40960_: vec4<f32>;
    var phi_40961_: vec4<f32>;
    var phi_40962_: vec4<f32>;
    var phi_41205_: f32;
    var phi_41204_: f32;
    var phi_41970_: vec2<f32>;
    var phi_41971_: vec3<f32>;
    var phi_41972_: vec3<f32>;
    var phi_41973_: vec3<f32>;
    var phi_41977_: vec3<f32>;
    var phi_41976_: vec3<f32>;
    var phi_41975_: vec3<f32>;
    var local_85: vec3<f32>;
    var phi_15309_: bool;
    var local_86: vec3<f32>;
    var local_87: vec3<f32>;
    var local_88: vec3<f32>;
    var phi_41981_: vec2<f32>;
    var phi_41988_: f32;
    var phi_41986_: f32;
    var phi_41982_: vec3<f32>;
    var phi_41991_: vec3<f32>;
    var phi_41990_: i32;
    var local_89: vec3<f32>;
    var phi_41992_: i32;
    var phi_41993_: i32;
    var phi_41999_: i32;
    var phi_42000_: i32;
    var phi_42016_: vec3<f32>;
    var phi_42006_: vec3<f32>;
    var phi_42014_: vec3<f32>;
    var phi_42013_: i32;
    var phi_42298_: f32;
    var phi_43565_: vec3<f32>;
    var phi_43564_: vec3<f32>;
    var phi_42107_: vec3<f32>;
    var phi_42085_: vec3<f32>;
    var phi_42019_: f32;
    var phi_42018_: i32;
    var phi_42020_: f32;
    var phi_42021_: vec3<f32>;
    var phi_42022_: vec3<f32>;
    var phi_42023_: i32;
    var phi_42024_: i32;
    var phi_42030_: vec2<u32>;
    var phi_42032_: vec2<u32>;
    var phi_42035_: vec2<u32>;
    var phi_42036_: vec2<u32>;
    var phi_42037_: i32;
    var phi_42038_: i32;
    var phi_42044_: vec2<u32>;
    var phi_42046_: vec2<u32>;
    var phi_42049_: vec2<u32>;
    var phi_42050_: vec2<u32>;
    var phi_43570_: vec3<f32>;
    var phi_43569_: f32;
    var local_90: f32;
    var local_91: vec3<f32>;
    var phi_42128_: vec3<f32>;
    var phi_42201_: vec3<f32>;
    var phi_42164_: vec3<f32>;
    var phi_42160_: u32;
    var phi_42200_: vec3<f32>;
    var phi_42163_: vec3<f32>;
    var phi_42161_: vec2<f32>;
    var phi_41206_: vec3<f32>;
    var phi_22956_: bool;
    var phi_41207_: f32;
    var phi_41208_: f32;
    var phi_41209_: i32;
    var phi_41215_: vec3<f32>;
    var phi_41217_: vec3<f32>;
    var phi_41219_: vec3<f32>;
    var phi_41221_: vec3<f32>;
    var phi_41220_: i32;
    var local_92: vec3<f32>;
    var phi_41222_: vec3<f32>;
    var phi_41228_: f32;
    var phi_41229_: vec3<f32>;
    var phi_23085_: bool;
    var phi_23091_: bool;
    var phi_41234_: i32;
    var phi_24776_: bool;
    var local_93: i32;
    var local_94: i32;
    var local_95: i32;
    var phi_24965_: bool;
    var phi_24972_: bool;
    var phi_24979_: bool;
    var local_96: i32;
    var local_97: i32;
    var phi_41236_: f32;
    var local_98: f32;
    var phi_41252_: vec2<f32>;
    var phi_41250_: f32;
    var phi_41249_: f32;
    var phi_41248_: i32;
    var local_99: f32;
    var local_100: f32;
    var phi_41240_: f32;
    var phi_41237_: i32;
    var phi_41246_: f32;
    var phi_41243_: i32;
    var local_101: f32;
    var phi_41247_: f32;
    var phi_41251_: f32;
    var phi_41253_: f32;
    var phi_41256_: vec3<f32>;
    var phi_41255_: vec3<f32>;
    var phi_41254_: i32;
    var local_102: mat4x4<f32>;
    var phi_25494_: bool;
    var phi_25501_: bool;
    var phi_25508_: bool;
    var local_103: i32;
    var local_104: i32;
    var local_105: mat4x4<f32>;
    var local_106: mat4x4<f32>;
    var local_107: mat4x4<f32>;
    var phi_41269_: f32;
    var local_108: f32;
    var phi_41285_: vec2<f32>;
    var phi_41283_: f32;
    var phi_41282_: f32;
    var phi_41281_: i32;
    var local_109: f32;
    var local_110: f32;
    var phi_41273_: f32;
    var phi_41270_: i32;
    var phi_41279_: f32;
    var phi_41276_: i32;
    var local_111: f32;
    var phi_41280_: f32;
    var phi_41284_: f32;
    var phi_41286_: f32;
    var phi_41309_: vec3<f32>;
    var phi_41310_: vec3<f32>;
    var phi_41529_: vec3<f32>;
    var phi_41594_: vec3<f32>;
    var phi_41530_: vec3<f32>;
    var phi_41342_: u32;
    var phi_26253_: bool;
    var phi_26260_: bool;
    var phi_26267_: bool;
    var phi_26274_: bool;
    var phi_41656_: vec2<f32>;
    var phi_41654_: f32;
    var phi_41653_: f32;
    var phi_41652_: i32;
    var local_112: f32;
    var local_113: f32;
    var phi_41644_: f32;
    var phi_41641_: i32;
    var phi_41650_: f32;
    var phi_41647_: i32;
    var local_114: f32;
    var phi_41651_: f32;
    var phi_41655_: f32;
    var phi_26346_: bool;
    var phi_41624_: i32;
    var phi_41623_: i32;
    var phi_41621_: f32;
    var phi_41640_: vec2<f32>;
    var phi_41638_: f32;
    var phi_41637_: f32;
    var phi_41636_: i32;
    var local_115: f32;
    var local_116: f32;
    var phi_41628_: f32;
    var phi_41625_: i32;
    var phi_41634_: f32;
    var phi_41631_: i32;
    var local_117: f32;
    var phi_41635_: f32;
    var phi_41639_: f32;
    var phi_41657_: f32;
    var phi_41658_: f32;
    var phi_41660_: vec3<f32>;
    var phi_41659_: i32;
    var local_118: vec3<f32>;
    var phi_41661_: vec3<f32>;
    var phi_41708_: f32;
    var phi_41709_: vec3<f32>;
    var phi_23203_: bool;
    var phi_27720_: bool;
    var phi_27727_: bool;
    var phi_27734_: bool;
    var phi_27741_: bool;
    var phi_41770_: vec2<f32>;
    var phi_41768_: f32;
    var phi_41767_: f32;
    var phi_41766_: i32;
    var local_119: f32;
    var local_120: f32;
    var phi_41758_: f32;
    var phi_41755_: i32;
    var phi_41764_: f32;
    var phi_41761_: i32;
    var local_121: f32;
    var phi_41765_: f32;
    var phi_41769_: f32;
    var phi_27813_: bool;
    var phi_41738_: i32;
    var phi_41737_: i32;
    var phi_41735_: f32;
    var phi_41754_: vec2<f32>;
    var phi_41752_: f32;
    var phi_41751_: f32;
    var phi_41750_: i32;
    var local_122: f32;
    var local_123: f32;
    var phi_41742_: f32;
    var phi_41739_: i32;
    var phi_41748_: f32;
    var phi_41745_: i32;
    var local_124: f32;
    var phi_41749_: f32;
    var phi_41753_: f32;
    var phi_41771_: f32;
    var phi_41774_: vec3<f32>;
    var phi_41773_: vec3<f32>;
    var phi_41772_: i32;
    var local_125: bool;
    var phi_28783_: bool;
    var phi_28790_: bool;
    var phi_28797_: bool;
    var phi_28804_: bool;
    var phi_41810_: vec2<f32>;
    var phi_41808_: f32;
    var phi_41807_: f32;
    var phi_41806_: i32;
    var local_126: f32;
    var local_127: f32;
    var phi_41798_: f32;
    var phi_41795_: i32;
    var phi_41804_: f32;
    var phi_41801_: i32;
    var local_128: f32;
    var phi_41805_: f32;
    var phi_41809_: f32;
    var local_129: u32;
    var phi_28876_: bool;
    var phi_41778_: i32;
    var phi_41777_: i32;
    var phi_41775_: f32;
    var phi_41794_: vec2<f32>;
    var phi_41792_: f32;
    var phi_41791_: f32;
    var phi_41790_: i32;
    var local_130: f32;
    var local_131: f32;
    var phi_41782_: f32;
    var phi_41779_: i32;
    var phi_41788_: f32;
    var phi_41785_: i32;
    var local_132: f32;
    var phi_41789_: f32;
    var phi_41793_: f32;
    var phi_41811_: f32;
    var phi_41852_: vec3<f32>;
    var phi_41853_: vec3<f32>;
    var phi_43506_: vec3<f32>;
    var phi_41563_: vec3<f32>;
    var phi_41528_: vec3<f32>;
    var phi_41378_: vec3<f32>;
    var phi_41377_: i32;
    var local_133: vec3<f32>;
    var phi_41379_: i32;
    var phi_41380_: i32;
    var phi_41386_: i32;
    var phi_41387_: i32;
    var phi_41403_: vec3<f32>;
    var phi_41393_: vec3<f32>;
    var phi_41401_: vec3<f32>;
    var phi_41400_: i32;
    var phi_41616_: f32;
    var phi_43500_: vec3<f32>;
    var phi_43499_: vec3<f32>;
    var phi_41494_: vec3<f32>;
    var phi_41472_: vec3<f32>;
    var phi_41406_: f32;
    var phi_41405_: i32;
    var phi_41407_: f32;
    var phi_41408_: vec3<f32>;
    var phi_41409_: vec3<f32>;
    var phi_41410_: i32;
    var phi_41411_: i32;
    var phi_41417_: vec2<u32>;
    var phi_41419_: vec2<u32>;
    var phi_41422_: vec2<u32>;
    var phi_41423_: vec2<u32>;
    var phi_41424_: i32;
    var phi_41425_: i32;
    var phi_41431_: vec2<u32>;
    var phi_41433_: vec2<u32>;
    var phi_41436_: vec2<u32>;
    var phi_41437_: vec2<u32>;
    var phi_43505_: vec3<f32>;
    var phi_43504_: f32;
    var local_134: f32;
    var local_135: vec3<f32>;
    var phi_41515_: vec3<f32>;
    var phi_41516_: vec2<f32>;
    var phi_42971_: vec3<f32>;
    var phi_42334_: vec3<f32>;
    var phi_42962_: vec3<f32>;
    var phi_42330_: vec3<f32>;
    var phi_42536_: f32;
    var phi_42539_: f32;
    var phi_42744_: vec3<f32>;
    var phi_42743_: i32;
    var local_136: vec3<f32>;
    var phi_42745_: vec3<f32>;
    var phi_42749_: vec3<f32>;
    var phi_42748_: i32;
    var phi_43279_: f32;
    var phi_43601_: vec3<f32>;
    var phi_43600_: vec3<f32>;
    var phi_42750_: vec3<f32>;
    var phi_42957_: vec3<f32>;
    var phi_42986_: vec3<f32>;
    var phi_7673_: bool;
    var phi_42987_: f32;
    var phi_43278_: vec2<f32>;
    var local_137: vec2<f32>;
    var local_138: f32;
    var local_139: f32;
    var local_140: f32;
    var local_141: f32;
    var local_142: vec3<f32>;
    var local_143: f32;
    var local_144: f32;
    var local_145: vec3<f32>;
    var local_146: vec3<f32>;
    var local_147: vec3<f32>;
    var local_148: vec3<f32>;
    var local_149: f32;
    var local_150: vec3<f32>;
    var local_151: vec3<f32>;
    var local_152: f32;
    var local_153: vec3<f32>;
    var local_154: vec3<f32>;
    var local_155: vec3<f32>;
    var local_156: f32;
    var local_157: f32;
    var local_158: f32;
    var local_159: f32;
    var local_160: vec3<f32>;
    var local_161: vec3<f32>;
    var local_162: f32;
    var local_163: f32;
    var local_164: vec3<f32>;
    var local_165: vec3<f32>;
    var local_166: vec3<f32>;
    var local_167: vec3<f32>;
    var local_168: vec3<f32>;

    let _e438 = global_10.member_2;
    let _e440 = global_26;
    let _e444 = global_10.member_2[2u];
    let _e447 = global_10.member_3;
    let _e452 = global_10.member_3[2u];
    let _e454 = vec2<f32>((dot(_e438.xy, _e440) + _e444), (dot(_e447.xy, _e440) + _e452));
    let _e457 = global_10.member_7[0u];
    let _e458 = (_e457 > 0f);
    if _e458 {
        let _e461 = global_10.member_7[1u];
        let _e462 = global_14;
        let _e463 = global_15;
        let _e464 = global_16;
        let _e467 = global_11;
        let _e470 = normalize((transpose(mat3x3<f32>(_e462, _e463, _e464)) * normalize(_e467)));
        let _e473 = max((abs(_e470) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e474 = (_e473 * _e473);
        let _e482 = (_e474 / vec3(max(((_e474.x + _e474.y) + _e474.z), 0.00000001f)));
        let _e483 = global_13;
        let _e484 = (_e483 * _e457);
        let _e485 = dpdx(_e483);
        let _e486 = (_e485 * _e457);
        let _e487 = dpdy(_e483);
        let _e488 = (_e487 * _e457);
        let _e490 = global_10.member_7;
        let _e491 = _e490.zw;
        let _e494 = ((_e461 > 0.5f) && (_e461 < 1.5f));
        if _e494 {
            phi_40048_ = _e484.yz;
        } else {
            phi_40048_ = vec2<f32>(_e484.z, -(_e484.y));
        }
        let _e501 = phi_40048_;
        let _e502 = (_e501 + _e491);
        let _e503 = (_e461 > 1.5f);
        if _e503 {
            phi_40049_ = _e484.zx;
        } else {
            phi_40049_ = _e484.xz;
        }
        let _e507 = phi_40049_;
        let _e508 = (_e507 + _e491);
        if _e494 {
            phi_40050_ = _e484.yx;
        } else {
            phi_40050_ = vec2<f32>(_e484.x, -(_e484.y));
        }
        let _e515 = phi_40050_;
        let _e516 = (_e515 + _e491);
        if _e494 {
            phi_40051_ = _e486.yz;
        } else {
            phi_40051_ = vec2<f32>(_e486.z, -(_e486.y));
        }
        let _e523 = phi_40051_;
        if _e494 {
            phi_40052_ = _e488.yz;
        } else {
            phi_40052_ = vec2<f32>(_e488.z, -(_e488.y));
        }
        let _e530 = phi_40052_;
        let _e535 = vec4<f32>(_e523.x, _e523.y, _e530.x, _e530.y);
        if _e503 {
            phi_40053_ = _e486.zx;
        } else {
            phi_40053_ = _e486.xz;
        }
        let _e539 = phi_40053_;
        if _e503 {
            phi_40054_ = _e488.zx;
        } else {
            phi_40054_ = _e488.xz;
        }
        let _e543 = phi_40054_;
        let _e548 = vec4<f32>(_e539.x, _e539.y, _e543.x, _e543.y);
        if _e494 {
            phi_40055_ = _e486.yx;
        } else {
            phi_40055_ = vec2<f32>(_e486.x, -(_e486.y));
        }
        let _e555 = phi_40055_;
        if _e494 {
            phi_40056_ = _e488.yx;
        } else {
            phi_40056_ = vec2<f32>(_e488.x, -(_e488.y));
        }
        let _e562 = phi_40056_;
        let _e567 = vec4<f32>(_e555.x, _e555.y, _e562.x, _e562.y);
        phi_40057_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e482.x > 0f) {
            let _e572 = textureSampleGrad(global_27, global_7, _e502, _e535.xy, _e535.zw);
            phi_40057_ = (_e572 * _e482.x);
        }
        let _e575 = phi_40057_;
        phi_40058_ = _e575;
        if (_e482.y > 0f) {
            let _e580 = textureSampleGrad(global_27, global_7, _e508, _e548.xy, _e548.zw);
            phi_40058_ = (_e575 + (_e580 * _e482.y));
        }
        let _e584 = phi_40058_;
        phi_40059_ = _e584;
        if (_e482.z > 0f) {
            let _e589 = textureSampleGrad(global_27, global_7, _e516, _e567.xy, _e567.zw);
            phi_40059_ = (_e584 + (_e589 * _e482.z));
        }
        let _e593 = phi_40059_;
        phi_40230_ = _e567;
        phi_40208_ = _e516;
        phi_40181_ = _e548;
        phi_40161_ = _e508;
        phi_40136_ = _e535;
        phi_40117_ = _e502;
        phi_40098_ = _e482;
        phi_40078_ = _e470;
        phi_40060_ = _e593;
    } else {
        let _e594 = textureSample(global_27, global_7, _e454);
        phi_40230_ = vec4<f32>();
        phi_40208_ = vec2<f32>();
        phi_40181_ = vec4<f32>();
        phi_40161_ = vec2<f32>();
        phi_40136_ = vec4<f32>();
        phi_40117_ = vec2<f32>();
        phi_40098_ = vec3<f32>();
        phi_40078_ = vec3<f32>();
        phi_40060_ = _e594;
    }
    let _e596 = phi_40230_;
    let _e598 = phi_40208_;
    let _e600 = phi_40181_;
    let _e602 = phi_40161_;
    let _e604 = phi_40136_;
    let _e606 = phi_40117_;
    let _e608 = phi_40098_;
    let _e610 = phi_40078_;
    let _e612 = phi_40060_;
    let _e613 = global_28;
    let _e614 = _e613.xyz;
    let _e616 = global_10.member;
    let _e619 = _e612.xyz;
    let _e622 = global_28[3u];
    let _e625 = global_10.member[3u];
    let _e629 = global_29;
    let _e631 = (((_e614 * _e616.xyz) * _e619) * _e629.xyz);
    let _e633 = global_29[3u];
    let _e637 = global_10.member_1[0u];
    phi_40063_ = _e631;
    if (_e637 > 0.5f) {
        let _e639 = global_19;
        let _e642 = floor((_e639.xz * vec2<f32>(0.5f, 0.5f)));
        let _e646 = abs((_e642.x + _e642.y));
        phi_40063_ = (_e631 * select(0.75f, 1f, ((_e646 - (floor((_e646 / 2f)) * 2f)) < 0.5f)));
    }
    let _e655 = phi_40063_;
    let _e658 = global_10.member_3[3u];
    phi_41052_ = vec2<f32>(0f, 0f);
    phi_40979_ = 0f;
    phi_40399_ = _e655;
    if (_e658 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e663 = global_10.member_2[3u];
                let _e665 = vec4<f32>(_e663, _e658, 0f, 0f).xyy;
                let _e667 = floor((_e665 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e669 = (_e665 - (_e667 * 65536f));
                let _e671 = floor((_e669 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e673 = (_e669 - (_e671 * 256f));
                let _e685 = (_e667.y - 128f);
                let _e692 = (floor((_e685 * 0.03125f)) * 0.33333334f);
                let _e696 = global_11;
                let _e697 = normalize(_e696);
                let _e698 = global_12;
                let _e699 = _e698.xyz;
                let _e700 = dot(_e697, _e699);
                let _e706 = ((_e700 / max(length((_e699 - (_e697 * _e700))), 0.000001f)) * 25.5f);
                local_51 = ((vec3<f32>(_e673.x, _e671.x, _e667.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_137 = (vec2<f32>(_e673.y, _e671.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e706) < -2f) {
                    phi_40061_ = 0f;
                    break;
                }
                let _e709 = global_13;
                let _e710 = (_e709 * (4f * exp2(((_e685 - (floor((_e685 / 32f)) * 32f)) * 0.33333334f))));
                let _e711 = floor(_e710);
                let _e712 = (_e710 - _e711);
                let _e716 = ((_e712 * _e712) * (vec3<f32>(3f, 3f, 3f) - (_e712 * 2f)));
                let _e718 = bitcast<vec3<u32>>(vec3<i32>(_e711));
                let _e727 = ((((_e718.x * 1597334677u) ^ (_e718.y * 3812015801u)) ^ (_e718.z * 2798796415u)) * 1597334677u);
                let _e736 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(1f, 0f, 0f))));
                let _e745 = ((((_e736.x * 1597334677u) ^ (_e736.y * 3812015801u)) ^ (_e736.z * 2798796415u)) * 1597334677u);
                let _e756 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(0f, 1f, 0f))));
                let _e765 = ((((_e756.x * 1597334677u) ^ (_e756.y * 3812015801u)) ^ (_e756.z * 2798796415u)) * 1597334677u);
                let _e774 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(1f, 1f, 0f))));
                let _e783 = ((((_e774.x * 1597334677u) ^ (_e774.y * 3812015801u)) ^ (_e774.z * 2798796415u)) * 1597334677u);
                let _e795 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(0f, 0f, 1f))));
                let _e804 = ((((_e795.x * 1597334677u) ^ (_e795.y * 3812015801u)) ^ (_e795.z * 2798796415u)) * 1597334677u);
                let _e813 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(1f, 0f, 1f))));
                let _e822 = ((((_e813.x * 1597334677u) ^ (_e813.y * 3812015801u)) ^ (_e813.z * 2798796415u)) * 1597334677u);
                let _e832 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(0f, 1f, 1f))));
                let _e841 = ((((_e832.x * 1597334677u) ^ (_e832.y * 3812015801u)) ^ (_e832.z * 2798796415u)) * 1597334677u);
                let _e850 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(1f, 1f, 1f))));
                let _e859 = ((((_e850.x * 1597334677u) ^ (_e850.y * 3812015801u)) ^ (_e850.z * 2798796415u)) * 1597334677u);
                let _e872 = ((_e710 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e873 = floor(_e872);
                let _e874 = (_e872 - _e873);
                let _e878 = ((_e874 * _e874) * (vec3<f32>(3f, 3f, 3f) - (_e874 * 2f)));
                let _e880 = bitcast<vec3<u32>>(vec3<i32>(_e873));
                let _e889 = ((((_e880.x * 1597334677u) ^ (_e880.y * 3812015801u)) ^ (_e880.z * 2798796415u)) * 1597334677u);
                let _e898 = bitcast<vec3<u32>>(vec3<i32>((_e873 + vec3<f32>(1f, 0f, 0f))));
                let _e907 = ((((_e898.x * 1597334677u) ^ (_e898.y * 3812015801u)) ^ (_e898.z * 2798796415u)) * 1597334677u);
                let _e918 = bitcast<vec3<u32>>(vec3<i32>((_e873 + vec3<f32>(0f, 1f, 0f))));
                let _e927 = ((((_e918.x * 1597334677u) ^ (_e918.y * 3812015801u)) ^ (_e918.z * 2798796415u)) * 1597334677u);
                let _e936 = bitcast<vec3<u32>>(vec3<i32>((_e873 + vec3<f32>(1f, 1f, 0f))));
                let _e945 = ((((_e936.x * 1597334677u) ^ (_e936.y * 3812015801u)) ^ (_e936.z * 2798796415u)) * 1597334677u);
                let _e957 = bitcast<vec3<u32>>(vec3<i32>((_e873 + vec3<f32>(0f, 0f, 1f))));
                let _e966 = ((((_e957.x * 1597334677u) ^ (_e957.y * 3812015801u)) ^ (_e957.z * 2798796415u)) * 1597334677u);
                let _e975 = bitcast<vec3<u32>>(vec3<i32>((_e873 + vec3<f32>(1f, 0f, 1f))));
                let _e984 = ((((_e975.x * 1597334677u) ^ (_e975.y * 3812015801u)) ^ (_e975.z * 2798796415u)) * 1597334677u);
                let _e994 = bitcast<vec3<u32>>(vec3<i32>((_e873 + vec3<f32>(0f, 1f, 1f))));
                let _e1003 = ((((_e994.x * 1597334677u) ^ (_e994.y * 3812015801u)) ^ (_e994.z * 2798796415u)) * 1597334677u);
                let _e1012 = bitcast<vec3<u32>>(vec3<i32>((_e873 + vec3<f32>(1f, 1f, 1f))));
                let _e1021 = ((((_e1012.x * 1597334677u) ^ (_e1012.y * 3812015801u)) ^ (_e1012.z * 2798796415u)) * 1597334677u);
                let _e1034 = mix(0.45f, 0.05f, _e692);
                phi_40061_ = smoothstep(-(_e1034), _e1034, ((_e706 + -24.45f) + ((((mix(mix(mix((f32(((_e727 ^ (_e727 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e745 ^ (_e745 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e716.x), mix((f32(((_e765 ^ (_e765 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e783 ^ (_e783 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e716.x), _e716.y), mix(mix((f32(((_e804 ^ (_e804 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e822 ^ (_e822 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e716.x), mix((f32(((_e841 ^ (_e841 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e859 ^ (_e859 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e716.x), _e716.y), _e716.z) * 0.65f) + (mix(mix(mix((f32(((_e889 ^ (_e889 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e907 ^ (_e907 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e878.x), mix((f32(((_e927 ^ (_e927 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e945 ^ (_e945 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e878.x), _e878.y), mix(mix((f32(((_e966 ^ (_e966 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e984 ^ (_e984 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e878.x), mix((f32(((_e1003 ^ (_e1003 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1021 ^ (_e1021 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e878.x), _e878.y), _e878.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e692))));
                break;
            }
        }
        let _e1043 = phi_40061_;
        let _e1045 = local_51;
        let _e14998 = local_137;
        phi_41052_ = _e14998;
        phi_40979_ = _e1043;
        phi_40399_ = mix(_e655, ((_e614 * _e1045) * mix(vec3<f32>(1f, 1f, 1f), (_e619 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e1043));
    }
    let _e1053 = phi_41052_;
    let _e1055 = phi_40979_;
    let _e1057 = phi_40399_;
    let _e1058 = global_11;
    let _e1059 = normalize(_e1058);
    let _e1062 = global_10.member_6[3u];
    let _e1063 = (_e1062 < -0.5f);
    phi_40863_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_40075_ = _e610;
    phi_40067_ = _e1059;
    if _e1063 {
        let _e1064 = textureSample(global_30, global_7, _e440);
        let _e1065 = global_12;
        let _e1066 = _e1065.xyz;
        let _e1069 = (_e1066 - (_e1059 * dot(_e1059, _e1066)));
        phi_40066_ = _e1059;
        if (dot(_e1069, _e1069) > 0.000000000001f) {
            let _e1072 = normalize(_e1069);
            let _e1075 = global_12[3u];
            phi_40066_ = normalize((((_e1072 * ((_e1064.x * 2f) - 1f)) + ((cross(_e1059, _e1072) * select(1f, -1f, (_e1075 < 0f))) * ((_e1064.y * 2f) - 1f))) + (_e1059 * ((_e1064.z * 2f) - 1f))));
        }
        let _e1095 = phi_40066_;
        phi_40093_ = _e610;
        if _e458 {
            let _e1096 = global_14;
            let _e1097 = global_15;
            let _e1098 = global_16;
            phi_40093_ = normalize((transpose(mat3x3<f32>(_e1096, _e1097, _e1098)) * _e1095));
        }
        let _e1104 = phi_40093_;
        phi_40863_ = _e1064;
        phi_40075_ = _e1104;
        phi_40067_ = _e1095;
    }
    let _e1106 = phi_40863_;
    let _e1108 = phi_40075_;
    let _e1110 = phi_40067_;
    let _e1113 = global_10.member_6[1u];
    let _e1114 = (_e1113 > 0.5f);
    if (_e1114 && _e458) {
        let _e1118 = global_10.member_7[1u];
        let _e1121 = ((_e1118 > 0.5f) && (_e1118 < 1.5f));
        let _e1123 = sign((_e1108 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_40199_ = vec3<f32>(0f, 0f, 0f);
        if (_e608.x > 0f) {
            let _e1126 = vec3(_e1121);
            let _e1127 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1126);
            let _e1128 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1126);
            let _e1130 = vec3<f32>(_e1123.x, 0f, 0f);
            let _e1133 = textureSampleGrad(global_17, global_7, _e606, _e604.xy, _e604.zw);
            let _e1136 = global_10.member_6[2u];
            if (_e1136 > 0.5f) {
                if (_e1136 > 1.5f) {
                    phi_40148_ = _e1133.xw;
                } else {
                    phi_40148_ = _e1133.xy;
                }
                let _e1142 = phi_40148_;
                let _e1144 = ((_e1142 * 2f) - vec2<f32>(1f, 1f));
                phi_40149_ = vec3<f32>(_e1144.x, _e1144.y, sqrt(clamp((1f - dot(_e1144, _e1144)), 0f, 1f)));
            } else {
                phi_40149_ = ((_e1133.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1156 = phi_40149_;
            let _e1159 = global_10.member_4[2u];
            let _e1161 = (_e1156.xy * _e1159);
            let _e1166 = vec3<f32>(_e1161.x, _e1156.y, _e1156.z);
            let _e1176 = (vec3<f32>(dot(_e1108, _e1127), dot(_e1108, _e1128), dot(_e1108, _e1130)) + vec3<f32>(0f, 0f, 1f));
            let _e1177 = (vec3<f32>(_e1166.x, _e1161.y, _e1166.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1183 = (((_e1176 * dot(_e1176, _e1177)) / vec3(_e1176.z)) - _e1177);
            phi_40199_ = ((((_e1127 * _e1183.x) + (_e1128 * _e1183.y)) + (_e1130 * _e1183.z)) * _e608.x);
        }
        let _e1194 = phi_40199_;
        phi_40248_ = _e1194;
        if (_e608.y > 0f) {
            let _e1198 = vec3((_e1118 > 1.5f));
            let _e1199 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1198);
            let _e1200 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1198);
            let _e1202 = vec3<f32>(0f, _e1123.y, 0f);
            let _e1205 = textureSampleGrad(global_17, global_7, _e602, _e600.xy, _e600.zw);
            let _e1208 = global_10.member_6[2u];
            if (_e1208 > 0.5f) {
                if (_e1208 > 1.5f) {
                    phi_40192_ = _e1205.xw;
                } else {
                    phi_40192_ = _e1205.xy;
                }
                let _e1214 = phi_40192_;
                let _e1216 = ((_e1214 * 2f) - vec2<f32>(1f, 1f));
                phi_40193_ = vec3<f32>(_e1216.x, _e1216.y, sqrt(clamp((1f - dot(_e1216, _e1216)), 0f, 1f)));
            } else {
                phi_40193_ = ((_e1205.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1228 = phi_40193_;
            let _e1231 = global_10.member_4[2u];
            let _e1233 = (_e1228.xy * _e1231);
            let _e1238 = vec3<f32>(_e1233.x, _e1228.y, _e1228.z);
            let _e1248 = (vec3<f32>(dot(_e1108, _e1199), dot(_e1108, _e1200), dot(_e1108, _e1202)) + vec3<f32>(0f, 0f, 1f));
            let _e1249 = (vec3<f32>(_e1238.x, _e1233.y, _e1238.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1255 = (((_e1248 * dot(_e1248, _e1249)) / vec3(_e1248.z)) - _e1249);
            phi_40248_ = (_e1194 + ((((_e1199 * _e1255.x) + (_e1200 * _e1255.y)) + (_e1202 * _e1255.z)) * _e608.y));
        }
        let _e1267 = phi_40248_;
        phi_40249_ = _e1267;
        if (_e608.z > 0f) {
            let _e1270 = vec3(_e1121);
            let _e1271 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1270);
            let _e1272 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1270);
            let _e1274 = vec3<f32>(0f, 0f, _e1123.z);
            let _e1277 = textureSampleGrad(global_17, global_7, _e598, _e596.xy, _e596.zw);
            let _e1280 = global_10.member_6[2u];
            if (_e1280 > 0.5f) {
                if (_e1280 > 1.5f) {
                    phi_40241_ = _e1277.xw;
                } else {
                    phi_40241_ = _e1277.xy;
                }
                let _e1286 = phi_40241_;
                let _e1288 = ((_e1286 * 2f) - vec2<f32>(1f, 1f));
                phi_40242_ = vec3<f32>(_e1288.x, _e1288.y, sqrt(clamp((1f - dot(_e1288, _e1288)), 0f, 1f)));
            } else {
                phi_40242_ = ((_e1277.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1300 = phi_40242_;
            let _e1303 = global_10.member_4[2u];
            let _e1305 = (_e1300.xy * _e1303);
            let _e1310 = vec3<f32>(_e1305.x, _e1300.y, _e1300.z);
            let _e1320 = (vec3<f32>(dot(_e1108, _e1271), dot(_e1108, _e1272), dot(_e1108, _e1274)) + vec3<f32>(0f, 0f, 1f));
            let _e1321 = (vec3<f32>(_e1310.x, _e1305.y, _e1310.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1327 = (((_e1320 * dot(_e1320, _e1321)) / vec3(_e1320.z)) - _e1321);
            phi_40249_ = (_e1267 + ((((_e1271 * _e1327.x) + (_e1272 * _e1327.y)) + (_e1274 * _e1327.z)) * _e608.z));
        }
        let _e1339 = phi_40249_;
        let _e1340 = global_14;
        let _e1341 = global_15;
        let _e1342 = global_16;
        let _e1345 = cross(_e1340, _e1341);
        phi_40253_ = normalize(((mat3x3<f32>(cross(_e1341, _e1342), cross(_e1342, _e1340), _e1345) * _e1339) * select(1f, -1f, (dot(_e1345, _e1342) < 0f))));
    } else {
        phi_40254_ = _e1110;
        if _e1114 {
            let _e1353 = global_12;
            let _e1354 = _e1353.xyz;
            let _e1357 = (_e1354 - (_e1110 * dot(_e1110, _e1354)));
            phi_40255_ = _e1110;
            if (dot(_e1357, _e1357) > 0.000000000001f) {
                let _e1360 = normalize(_e1357);
                let _e1363 = global_12[3u];
                let _e1367 = textureSample(global_17, global_7, _e454);
                let _e1370 = global_10.member_6[2u];
                if (_e1370 > 0.5f) {
                    if (_e1370 > 1.5f) {
                        phi_40069_ = _e1367.xw;
                    } else {
                        phi_40069_ = _e1367.xy;
                    }
                    let _e1376 = phi_40069_;
                    let _e1378 = ((_e1376 * 2f) - vec2<f32>(1f, 1f));
                    phi_40070_ = vec3<f32>(_e1378.x, _e1378.y, sqrt(clamp((1f - dot(_e1378, _e1378)), 0f, 1f)));
                } else {
                    phi_40070_ = ((_e1367.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1390 = phi_40070_;
                let _e1393 = global_10.member_4[2u];
                let _e1395 = (_e1390.xy * _e1393);
                phi_40255_ = normalize((((_e1360 * _e1395.x) + ((cross(_e1110, _e1360) * select(1f, -1f, (_e1363 < 0f))) * _e1395.y)) + (_e1110 * _e1390.z)));
            }
            let _e1406 = phi_40255_;
            phi_40254_ = _e1406;
        }
        let _e1408 = phi_40254_;
        phi_40253_ = _e1408;
    }
    let _e1410 = phi_40253_;
    let _e1413 = global_10.member_5[3u];
    let _e1414 = (_e1413 > 0.5f);
    if _e1414 {
        let _e1417 = global_10.member_1[2u];
        phi_40250_ = clamp(_e1417, 0f, 1f);
    } else {
        phi_40250_ = 0f;
    }
    let _e1420 = phi_40250_;
    phi_7094_ = _e1414;
    if _e1414 {
        let _e1421 = global_25;
        phi_7094_ = !(_e1421);
    }
    let _e1424 = phi_7094_;
    phi_41135_ = _e1410;
    if (_e1424 && (_e1420 <= 0f)) {
        phi_41135_ = -(_e1410);
    }
    let _e1429 = phi_41135_;
    let _e1431 = global.member_4;
    let _e1433 = normalize(_e1431.xyz);
    let _e1435 = global.member_6;
    let _e1436 = _e1435.xyz;
    let _e1437 = global_19;
    let _e1438 = (_e1436 - _e1437);
    let _e1439 = normalize(_e1438);
    let _e1441 = normalize((_e1433 + _e1439));
    let _e1442 = global_25;
    let _e1444 = (_e1059 * select(-1f, 1f, _e1442));
    let _e1446 = global_31[0u];
    let _e1447 = (_e1446 > 0.5f);
    let _e1450 = global.member_5[3u];
    phi_41188_ = 1f;
    phi_41117_ = _e1057;
    if ((_e1450 > 0.5f) && _e1447) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1456 = global.member_21[0u];
                let _e1457 = i32(_e1456);
                let _e1459 = global.member_20;
                let _e1464 = global.member_20[3u];
                let _e1465 = (dot(_e1459.xyz, _e1437) + _e1464);
                phi_40256_ = 0i;
                local_71 = _e1465;
                local_72 = _e1465;
                loop {
                    let _e1467 = phi_40256_;
                    local_52 = _e1467;
                    local_53 = _e1467;
                    local_54 = _e1467;
                    local_55 = _e1467;
                    local_56 = _e1467;
                    local_57 = _e1467;
                    local_58 = _e1467;
                    local_63 = _e1467;
                    local_64 = _e1467;
                    local_65 = _e1467;
                    let _e1469 = (_e1467 < (_e1457 - 1i));
                    phi_9420_ = _e1469;
                    if _e1469 {
                        let _e1472 = global.member_16[_e1467];
                        phi_9420_ = (_e1465 > _e1472);
                    }
                    let _e1475 = phi_9420_;
                    if _e1475 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_40256_ = (_e1467 + 1i);
                    }
                }
                let _e1479 = local_52;
                let _e1481 = global.member_16[_e1479];
                if (_e1465 > _e1481) {
                    phi_40334_ = vec3<f32>(1f, 1f, 1f);
                    phi_40333_ = 1f;
                    break;
                }
                let _e1483 = dot(_e1444, _e1433);
                let _e1487 = sqrt(max((1f - (_e1483 * _e1483)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1491 = global.member_25[2u];
                        let _e1492 = (_e1491 <= 0f);
                        local_59 = _e1491;
                        local_66 = _e1492;
                        local_67 = _e1491;
                        if _e1492 {
                            let _e1495 = global.member_22[2u];
                            phi_40258_ = _e1495;
                            break;
                        }
                        let _e1498 = global.member_14[0i];
                        let _e1501 = local_53;
                        let _e1503 = global.member_14[_e1501];
                        let _e1523 = global.member_25[3u];
                        phi_40258_ = max((_e1523 * (length(vec3<f32>(_e1503[0].x, _e1503[1].x, _e1503[2].x)) / length(vec3<f32>(_e1498[0].x, _e1498[1].x, _e1498[2].x)))), min(_e1523, 1f));
                        break;
                    }
                }
                let _e1528 = phi_40258_;
                let _e1531 = local_54;
                let _e1533 = global.member_18[_e1531];
                let _e1538 = (_e1437 + (_e1444 * (_e1533 * (1f + (_e1528 * _e1487)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1542 = local_55;
                        let _e1544 = global.member_14[_e1542];
                        let _e1549 = (_e1544 * vec4<f32>(_e1538.x, _e1538.y, _e1538.z, 1f));
                        let _e1551 = (_e1549.x < 0f);
                        phi_9610_ = _e1551;
                        if !(_e1551) {
                            phi_9610_ = (_e1549.x > 1f);
                        }
                        let _e1555 = phi_9610_;
                        phi_9617_ = _e1555;
                        if !(_e1555) {
                            phi_9617_ = (_e1549.y < 0f);
                        }
                        let _e1560 = phi_9617_;
                        phi_9624_ = _e1560;
                        if !(_e1560) {
                            phi_9624_ = (_e1549.y > 1f);
                        }
                        let _e1565 = phi_9624_;
                        if _e1565 {
                            phi_40276_ = 1f;
                            break;
                        }
                        let _e1567 = local_56;
                        let _e1571 = local_57;
                        let _e1577 = global.member_23;
                        let _e1578 = _e1577.xy;
                        let _e1579 = (vec2<f32>(f32((_e1567 & 1i)), f32((_e1571 >> bitcast<u32>(1i)))) * _e1578);
                        let _e1584 = local_58;
                        let _e1586 = global.member_19[_e1584];
                        let _e1587 = (min(_e1549.z, 1f) - _e1586);
                        let _e1590 = (_e1579 + (_e1549.xy * _e1578));
                        let _e1592 = global.member_22;
                        let _e1593 = _e1592.xy;
                        let _e1594 = (_e1593 * 0.5f);
                        let _e1595 = (_e1579 + _e1594);
                        let _e1597 = ((_e1579 + _e1578) - _e1594);
                        let _e1602 = vec4<f32>(_e1595.x, _e1595.y, _e1597.x, _e1597.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1605 = local_59;
                                let _e1606 = i32(_e1605);
                                if (_e1606 > 0i) {
                                    let _e1609 = global_3;
                                    let _e1613 = global.member_10[3u];
                                    let _e1621 = (fract((52.982918f * fract(dot((_e1609.xy + vec2((5.588238f * _e1613))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_40275_ = vec2<f32>(cos(_e1621), sin(_e1621));
                                    phi_40273_ = 0f;
                                    phi_40272_ = 0f;
                                    phi_40271_ = 0i;
                                    loop {
                                        let _e1628 = phi_40275_;
                                        let _e1630 = phi_40273_;
                                        let _e1632 = phi_40272_;
                                        let _e1634 = phi_40271_;
                                        local_60 = _e1632;
                                        local_61 = _e1630;
                                        if (_e1634 < _e1606) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1638 = ((f32(_e1634) + 0.5f) * (1f / f32(_e1606)));
                                            let _e1642 = (1f - (0.5f * _e1638));
                                            let _e1647 = clamp((_e1590 + ((_e1628 * sqrt(_e1638)) * (_e1593 * _e1528))), _e1602.xy, _e1602.zw);
                                            let _e1652 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1647.x, _e1647.y, _e1587).xy, _e1587);
                                            phi_40275_ = vec2<f32>(((_e1628.x * -0.7373688f) - (_e1628.y * 0.6754903f)), ((_e1628.x * 0.6754903f) + (_e1628.y * -0.7373688f)));
                                            phi_40273_ = (_e1630 + _e1642);
                                            phi_40272_ = (_e1632 + (_e1642 * _e1652));
                                            phi_40271_ = (_e1634 + 1i);
                                        }
                                    }
                                    let _e1667 = local_60;
                                    let _e1669 = local_61;
                                    phi_40274_ = (_e1667 / _e1669);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1674 = global.member_22[2u];
                                        let _e1675 = i32(_e1674);
                                        if (_e1675 <= 0i) {
                                            let _e1679 = clamp(_e1590, _e1602.xy, _e1602.zw);
                                            let _e1684 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1679.x, _e1679.y, _e1587).xy, _e1587);
                                            phi_40270_ = _e1684;
                                            break;
                                        }
                                        let _e1686 = ((_e1590 / _e1593) + vec2<f32>(0.5f, 0.5f));
                                        let _e1687 = floor(_e1686);
                                        let _e1688 = (_e1686 - _e1687);
                                        let _e1690 = (_e1675 == 1i);
                                        if _e1690 {
                                            let _e1691 = (_e1688 * 2f);
                                            local_47[0i] = (vec2<f32>(3f, 3f) - _e1691);
                                            local_47[1i] = (vec2<f32>(1f, 1f) + _e1691);
                                            let _e1697 = local_47[0i];
                                            local_48[0i] = (((vec2<f32>(2f, 2f) - _e1688) / _e1697) - vec2<f32>(1f, 1f));
                                            let _e1701 = local_47[1i];
                                            local_48[1i] = ((_e1688 / _e1701) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1705 = (_e1688 * 3f);
                                            local_47[0i] = (vec2<f32>(4f, 4f) - _e1705);
                                            local_47[1i] = vec2<f32>(7f, 7f);
                                            local_47[2i] = (vec2<f32>(1f, 1f) + _e1705);
                                            let _e1713 = local_47[0i];
                                            local_48[0i] = (((vec2<f32>(3f, 3f) - (_e1688 * 2f)) / _e1713) - vec2<f32>(2f, 2f));
                                            let _e1718 = local_47[1i];
                                            local_48[1i] = ((vec2<f32>(3f, 3f) + _e1688) / _e1718);
                                            let _e1721 = local_47[2i];
                                            local_48[2i] = ((_e1688 / _e1721) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1726 = select(3i, 2i, _e1690);
                                        phi_40263_ = 0f;
                                        phi_40260_ = 0i;
                                        loop {
                                            let _e1728 = phi_40263_;
                                            let _e1730 = phi_40260_;
                                            local_62 = _e1728;
                                            if (_e1730 < _e1726) {
                                                phi_40269_ = _e1728;
                                                phi_40266_ = 0i;
                                                loop {
                                                    let _e1733 = phi_40269_;
                                                    let _e1735 = phi_40266_;
                                                    local_138 = _e1733;
                                                    if (_e1735 < _e1726) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1739 = local_48[_e1735][0u];
                                                        let _e1742 = local_48[_e1730][1u];
                                                        let _e1748 = clamp((_e1593 * ((_e1687 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1739, _e1742))), _e1602.xy, _e1602.zw);
                                                        let _e1751 = local_47[_e1735][0u];
                                                        let _e1754 = local_47[_e1730][1u];
                                                        let _e1760 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1748.x, _e1748.y, _e1587).xy, _e1587);
                                                        phi_40269_ = (_e1733 + ((_e1751 * _e1754) * _e1760));
                                                        phi_40266_ = (_e1735 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e15045 = local_138;
                                                phi_40263_ = _e15045;
                                                phi_40260_ = (_e1730 + 1i);
                                            }
                                        }
                                        let _e1766 = local_62;
                                        phi_40270_ = (_e1766 * select(0.0069444445f, 0.0625f, _e1690));
                                        break;
                                    }
                                }
                                let _e1769 = phi_40270_;
                                phi_40274_ = _e1769;
                                break;
                            }
                        }
                        let _e1771 = phi_40274_;
                        phi_40276_ = _e1771;
                        break;
                    }
                }
                let _e1773 = phi_40276_;
                local_49 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1775 = local_63;
                let _e1777 = local_49[_e1775];
                let _e1780 = local_64;
                let _e1782 = global.member_17[_e1780];
                phi_40331_ = _e1773;
                phi_40328_ = _e1777;
                if (_e1465 > _e1782) {
                    let _e1786 = ((_e1465 - _e1782) / (_e1481 - _e1782));
                    let _e1788 = local_65;
                    let _e1789 = (_e1788 + 1i);
                    if (_e1789 < _e1457) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1793 = local_66;
                                if _e1793 {
                                    let _e1796 = global.member_22[2u];
                                    phi_40287_ = _e1796;
                                    break;
                                }
                                let _e1799 = global.member_14[0i];
                                let _e1802 = global.member_14[_e1789];
                                let _e1822 = global.member_25[3u];
                                phi_40287_ = max((_e1822 * (length(vec3<f32>(_e1802[0].x, _e1802[1].x, _e1802[2].x)) / length(vec3<f32>(_e1799[0].x, _e1799[1].x, _e1799[2].x)))), min(_e1822, 1f));
                                break;
                            }
                        }
                        let _e1827 = phi_40287_;
                        let _e1830 = global.member_18[_e1789];
                        let _e1835 = (_e1437 + (_e1444 * (_e1830 * (1f + (_e1827 * _e1487)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1839 = global.member_14[_e1789];
                                let _e1844 = (_e1839 * vec4<f32>(_e1835.x, _e1835.y, _e1835.z, 1f));
                                let _e1846 = (_e1844.x < 0f);
                                phi_10096_ = _e1846;
                                if !(_e1846) {
                                    phi_10096_ = (_e1844.x > 1f);
                                }
                                let _e1850 = phi_10096_;
                                phi_10103_ = _e1850;
                                if !(_e1850) {
                                    phi_10103_ = (_e1844.y < 0f);
                                }
                                let _e1855 = phi_10103_;
                                phi_10110_ = _e1855;
                                if !(_e1855) {
                                    phi_10110_ = (_e1844.y > 1f);
                                }
                                let _e1860 = phi_10110_;
                                if _e1860 {
                                    phi_40306_ = 1f;
                                    break;
                                }
                                let _e1868 = global.member_23;
                                let _e1869 = _e1868.xy;
                                let _e1870 = (vec2<f32>(f32((_e1789 & 1i)), f32((_e1789 >> bitcast<u32>(1i)))) * _e1869);
                                let _e1875 = global.member_19[_e1789];
                                let _e1876 = (min(_e1844.z, 1f) - _e1875);
                                let _e1879 = (_e1870 + (_e1844.xy * _e1869));
                                let _e1881 = global.member_22;
                                let _e1882 = _e1881.xy;
                                let _e1883 = (_e1882 * 0.5f);
                                let _e1884 = (_e1870 + _e1883);
                                let _e1886 = ((_e1870 + _e1869) - _e1883);
                                let _e1891 = vec4<f32>(_e1884.x, _e1884.y, _e1886.x, _e1886.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1894 = local_67;
                                        let _e1895 = i32(_e1894);
                                        if (_e1895 > 0i) {
                                            let _e1898 = global_3;
                                            let _e1902 = global.member_10[3u];
                                            let _e1910 = (fract((52.982918f * fract(dot((_e1898.xy + vec2((5.588238f * _e1902))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_40305_ = vec2<f32>(cos(_e1910), sin(_e1910));
                                            phi_40303_ = 0f;
                                            phi_40302_ = 0f;
                                            phi_40301_ = 0i;
                                            loop {
                                                let _e1917 = phi_40305_;
                                                let _e1919 = phi_40303_;
                                                let _e1921 = phi_40302_;
                                                let _e1923 = phi_40301_;
                                                local_68 = _e1921;
                                                local_69 = _e1919;
                                                if (_e1923 < _e1895) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1927 = ((f32(_e1923) + 0.5f) * (1f / f32(_e1895)));
                                                    let _e1931 = (1f - (0.5f * _e1927));
                                                    let _e1936 = clamp((_e1879 + ((_e1917 * sqrt(_e1927)) * (_e1882 * _e1827))), _e1891.xy, _e1891.zw);
                                                    let _e1941 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1936.x, _e1936.y, _e1876).xy, _e1876);
                                                    phi_40305_ = vec2<f32>(((_e1917.x * -0.7373688f) - (_e1917.y * 0.6754903f)), ((_e1917.x * 0.6754903f) + (_e1917.y * -0.7373688f)));
                                                    phi_40303_ = (_e1919 + _e1931);
                                                    phi_40302_ = (_e1921 + (_e1931 * _e1941));
                                                    phi_40301_ = (_e1923 + 1i);
                                                }
                                            }
                                            let _e1956 = local_68;
                                            let _e1958 = local_69;
                                            phi_40304_ = (_e1956 / _e1958);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1963 = global.member_22[2u];
                                                let _e1964 = i32(_e1963);
                                                if (_e1964 <= 0i) {
                                                    let _e1968 = clamp(_e1879, _e1891.xy, _e1891.zw);
                                                    let _e1973 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1968.x, _e1968.y, _e1876).xy, _e1876);
                                                    phi_40300_ = _e1973;
                                                    break;
                                                }
                                                let _e1975 = ((_e1879 / _e1882) + vec2<f32>(0.5f, 0.5f));
                                                let _e1976 = floor(_e1975);
                                                let _e1977 = (_e1975 - _e1976);
                                                let _e1979 = (_e1964 == 1i);
                                                if _e1979 {
                                                    let _e1980 = (_e1977 * 2f);
                                                    local_45[0i] = (vec2<f32>(3f, 3f) - _e1980);
                                                    local_45[1i] = (vec2<f32>(1f, 1f) + _e1980);
                                                    let _e1986 = local_45[0i];
                                                    local_46[0i] = (((vec2<f32>(2f, 2f) - _e1977) / _e1986) - vec2<f32>(1f, 1f));
                                                    let _e1990 = local_45[1i];
                                                    local_46[1i] = ((_e1977 / _e1990) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1994 = (_e1977 * 3f);
                                                    local_45[0i] = (vec2<f32>(4f, 4f) - _e1994);
                                                    local_45[1i] = vec2<f32>(7f, 7f);
                                                    local_45[2i] = (vec2<f32>(1f, 1f) + _e1994);
                                                    let _e2002 = local_45[0i];
                                                    local_46[0i] = (((vec2<f32>(3f, 3f) - (_e1977 * 2f)) / _e2002) - vec2<f32>(2f, 2f));
                                                    let _e2007 = local_45[1i];
                                                    local_46[1i] = ((vec2<f32>(3f, 3f) + _e1977) / _e2007);
                                                    let _e2010 = local_45[2i];
                                                    local_46[2i] = ((_e1977 / _e2010) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2015 = select(3i, 2i, _e1979);
                                                phi_40293_ = 0f;
                                                phi_40290_ = 0i;
                                                loop {
                                                    let _e2017 = phi_40293_;
                                                    let _e2019 = phi_40290_;
                                                    local_70 = _e2017;
                                                    if (_e2019 < _e2015) {
                                                        phi_40299_ = _e2017;
                                                        phi_40296_ = 0i;
                                                        loop {
                                                            let _e2022 = phi_40299_;
                                                            let _e2024 = phi_40296_;
                                                            local_139 = _e2022;
                                                            if (_e2024 < _e2015) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2028 = local_46[_e2024][0u];
                                                                let _e2031 = local_46[_e2019][1u];
                                                                let _e2037 = clamp((_e1882 * ((_e1976 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2028, _e2031))), _e1891.xy, _e1891.zw);
                                                                let _e2040 = local_45[_e2024][0u];
                                                                let _e2043 = local_45[_e2019][1u];
                                                                let _e2049 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2037.x, _e2037.y, _e1876).xy, _e1876);
                                                                phi_40299_ = (_e2022 + ((_e2040 * _e2043) * _e2049));
                                                                phi_40296_ = (_e2024 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e15070 = local_139;
                                                        phi_40293_ = _e15070;
                                                        phi_40290_ = (_e2019 + 1i);
                                                    }
                                                }
                                                let _e2055 = local_70;
                                                phi_40300_ = (_e2055 * select(0.0069444445f, 0.0625f, _e1979));
                                                break;
                                            }
                                        }
                                        let _e2058 = phi_40300_;
                                        phi_40304_ = _e2058;
                                        break;
                                    }
                                }
                                let _e2060 = phi_40304_;
                                phi_40306_ = _e2060;
                                break;
                            }
                        }
                        let _e2062 = phi_40306_;
                        local_50 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2065 = local_50[_e1789];
                        phi_40332_ = mix(_e1773, _e2062, _e1786);
                        phi_40329_ = mix(_e1777, _e2065, vec3(_e1786));
                    } else {
                        phi_40332_ = mix(_e1773, 1f, _e1786);
                        phi_40329_ = _e1777;
                    }
                    let _e2070 = phi_40332_;
                    let _e2072 = phi_40329_;
                    phi_40331_ = _e2070;
                    phi_40328_ = _e2072;
                }
                let _e2074 = phi_40331_;
                let _e2076 = phi_40328_;
                let _e2079 = global.member_22[3u];
                phi_40334_ = select(vec3<f32>(1f, 1f, 1f), _e2076, vec3((_e2079 > 0.5f)));
                phi_40333_ = _e2074;
                break;
            }
        }
        let _e2084 = phi_40334_;
        let _e2086 = phi_40333_;
        phi_41189_ = _e2086;
        if (_e2086 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2090 = smoothstep(0f, 0.1f, dot(_e1444, _e1433));
                    let _e2093 = global.member_21[1u];
                    if ((_e2093 < 0.5f) || (_e2090 <= 0f)) {
                        phi_40379_ = 1f;
                        break;
                    }
                    let _e2099 = global.member_24[3u];
                    let _e2100 = i32(_e2099);
                    let _e2101 = global_3;
                    let _e2103 = vec2<i32>(_e2101.xy);
                    let _e2113 = i32(_e2093);
                    let _e2115 = local_71;
                    phi_40364_ = 0f;
                    phi_40363_ = 0f;
                    phi_40362_ = -1i;
                    loop {
                        let _e2119 = phi_40364_;
                        let _e2121 = phi_40363_;
                        let _e2123 = phi_40362_;
                        local_73 = _e2121;
                        local_74 = _e2121;
                        local_75 = _e2119;
                        if (_e2123 <= 1i) {
                            phi_40374_ = _e2121;
                            phi_40370_ = _e2119;
                            phi_40365_ = -1i;
                            loop {
                                let _e2126 = phi_40374_;
                                let _e2128 = phi_40370_;
                                let _e2130 = phi_40365_;
                                local_140 = _e2128;
                                local_141 = _e2126;
                                if (_e2130 <= 1i) {
                                    let _e2133 = ((_e2103 >> bitcast<vec2<u32>>(vec2(_e2100))) + vec2<i32>(_e2130, _e2123));
                                    let _e2135 = (_e2133.x < 0i);
                                    phi_10593_ = _e2135;
                                    if !(_e2135) {
                                        phi_10593_ = (_e2133.y < 0i);
                                    }
                                    let _e2140 = phi_10593_;
                                    phi_10601_ = _e2140;
                                    if !(_e2140) {
                                        phi_10601_ = (_e2133.x >= _e2113);
                                    }
                                    let _e2144 = phi_10601_;
                                    if _e2144 {
                                        phi_43438_ = _e2126;
                                        phi_43437_ = _e2128;
                                        continue;
                                    }
                                    let _e2149 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2103) / vec2(f32((1i << bitcast<u32>(_e2100))))) - vec2<f32>(_e2133)))), vec2<f32>(0f, 0f));
                                    let _e2152 = (_e2149.x * _e2149.y);
                                    let _e2158 = global_4.member[((_e2133.y * _e2113) + _e2133.x)];
                                    let _e2159 = (_e2152 <= 0f);
                                    phi_10638_ = _e2159;
                                    if !(_e2159) {
                                        let _e2164 = local_72;
                                        phi_10638_ = (abs((bitcast<f32>((_e2158 & 4294967040u)) - _e2164)) > ((0.01f * _e2115) + 0.002f));
                                    }
                                    let _e2169 = phi_10638_;
                                    if _e2169 {
                                        phi_43438_ = _e2126;
                                        phi_43437_ = _e2128;
                                        continue;
                                    }
                                    phi_43438_ = (_e2126 + _e2152);
                                    phi_43437_ = (_e2128 + (_e2152 * f32((_e2158 & 255u))));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2176 = phi_43438_;
                                    let _e2178 = phi_43437_;
                                    phi_40374_ = _e2176;
                                    phi_40370_ = _e2178;
                                    phi_40365_ = (_e2130 + 1i);
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e15087 = local_140;
                            phi_40364_ = _e15087;
                            let _e15090 = local_141;
                            phi_40363_ = _e15090;
                            phi_40362_ = (_e2123 + 1i);
                        }
                    }
                    let _e2182 = local_73;
                    if (_e2182 <= 0f) {
                        phi_40379_ = 1f;
                        break;
                    }
                    let _e2185 = local_74;
                    let _e2188 = local_75;
                    phi_40379_ = mix(1f, (_e2188 / (255f * _e2185)), _e2090);
                    break;
                }
            }
            let _e2192 = phi_40379_;
            phi_41189_ = (_e2086 * _e2192);
        }
        let _e2195 = phi_41189_;
        phi_41188_ = _e2195;
        phi_41117_ = (_e1057 * _e2084);
    }
    let _e2198 = phi_41188_;
    let _e2200 = phi_41117_;
    let _e2202 = global.member_5;
    let _e2206 = global.member_4[3u];
    let _e2207 = (_e2202.xyz * _e2206);
    if (_e1062 > 0.5f) {
        phi_40810_ = 1f;
    } else {
        let _e2211 = global_10.member_4[3u];
        if _e458 {
            phi_40705_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e608.x > 0f) {
                let _e2216 = textureSampleGrad(global_30, global_7, _e606, _e604.xy, _e604.zw);
                phi_40705_ = (_e2216 * _e608.x);
            }
            let _e2219 = phi_40705_;
            phi_40807_ = _e2219;
            if (_e608.y > 0f) {
                let _e2224 = textureSampleGrad(global_30, global_7, _e602, _e600.xy, _e600.zw);
                phi_40807_ = (_e2219 + (_e2224 * _e608.y));
            }
            let _e2228 = phi_40807_;
            phi_40808_ = _e2228;
            if (_e608.z > 0f) {
                let _e2233 = textureSampleGrad(global_30, global_7, _e598, _e596.xy, _e596.zw);
                phi_40808_ = (_e2228 + (_e2233 * _e608.z));
            }
            let _e2237 = phi_40808_;
            phi_40809_ = _e2237;
        } else {
            let _e2238 = textureSample(global_30, global_7, _e454);
            phi_40809_ = _e2238;
        }
        let _e2240 = phi_40809_;
        phi_40810_ = (1f + (_e2211 * (_e2240.x - 1f)));
    }
    let _e2246 = phi_40810_;
    phi_40916_ = _e2246;
    if _e1063 {
        let _e2249 = global_10.member_4[3u];
        if _e458 {
            phi_40835_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e608.x > 0f) {
                let _e2254 = textureSampleGrad(global_32, global_7, _e606, _e604.xy, _e604.zw);
                phi_40835_ = (_e2254 * _e608.x);
            }
            let _e2257 = phi_40835_;
            phi_40847_ = _e2257;
            if (_e608.y > 0f) {
                let _e2262 = textureSampleGrad(global_32, global_7, _e602, _e600.xy, _e600.zw);
                phi_40847_ = (_e2257 + (_e2262 * _e608.y));
            }
            let _e2266 = phi_40847_;
            phi_40848_ = _e2266;
            if (_e608.z > 0f) {
                let _e2271 = textureSampleGrad(global_32, global_7, _e598, _e596.xy, _e596.zw);
                phi_40848_ = (_e2266 + (_e2271 * _e608.z));
            }
            let _e2275 = phi_40848_;
            phi_40849_ = _e2275;
        } else {
            let _e2276 = textureSample(global_32, global_7, _e454);
            phi_40849_ = _e2276;
        }
        let _e2278 = phi_40849_;
        phi_40916_ = ((1f + (_e2249 * (_e2278.x - 1f))) * _e1106.w);
    }
    let _e2286 = phi_40916_;
    let _e2288 = global_12[3u];
    let _e2289 = abs(_e2288);
    phi_41203_ = _e2286;
    if (_e2289 > 0f) {
        phi_41203_ = (_e2286 * min(_e2289, 1f));
    }
    let _e2294 = phi_41203_;
    if !(_e1414) {
        let _e2296 = dot(_e1429, _e1433);
        let _e2303 = global_10.member_1[3u];
        let _e2307 = global_10.member_1[2u];
        let _e2314 = global.member_29[0u];
        let _e2315 = (_e2314 > 0.5f);
        if _e2315 {
            let _e2317 = global.member_29;
            let _e2324 = ((_e2317.z * _e1429.x) - (_e2317.w * _e1429.z));
            let _e2328 = ((_e2317.w * _e1429.x) + (_e2317.z * _e1429.z));
            let _e2332 = (1.092548f * _e2324);
            local_44 = array<f32, 9>(0.282095f, (0.488603f * _e1429.y), (0.488603f * _e2328), (0.488603f * _e2324), (_e2332 * _e1429.y), ((1.092548f * _e1429.y) * _e2328), (0.315392f * (((3f * _e2328) * _e2328) - 1f)), (_e2332 * _e2328), (0.546274f * ((_e2324 * _e2324) - (_e1429.y * _e1429.y))));
            phi_42304_ = vec3<f32>(0f, 0f, 0f);
            phi_42303_ = 0i;
            loop {
                let _e2347 = phi_42304_;
                let _e2349 = phi_42303_;
                local_76 = _e2347;
                if (_e2349 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2353 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2349, 0i)), 0i);
                    let _e2356 = local_44[_e2349];
                    phi_42304_ = (_e2347 + (_e2353.xyz * _e2356));
                    phi_42303_ = (_e2349 + 1i);
                }
            }
            let _e2361 = local_76;
            let _e2365 = global.member_29[1u];
            phi_42305_ = (max(_e2361, vec3<f32>(0f, 0f, 0f)) * _e2365);
        } else {
            let _e2368 = global.member_9;
            let _e2371 = global.member_8;
            let _e2380 = global.member_8[3u];
            phi_42305_ = (mix(_e2368.xyz, _e2371.xyz, vec3(((_e1429.y * 0.5f) + 0.5f))) * _e2380);
        }
        let _e2383 = phi_42305_;
        let _e2389 = ((_e2200 * ((_e2383 * _e2294) + ((_e2207 * max(_e2296, 0f)) * _e2198))) + ((_e2207 * ((pow(max(dot(_e1429, _e1441), 0f), _e2303) * _e2307) * step(0f, _e2296))) * _e2198));
        let _e2392 = global.member_34[1u];
        phi_42332_ = _e2389;
        if (_e2392 > 0.5f) {
            if _e2315 {
                let _e2395 = global.member_29;
                let _e2402 = ((_e2395.z * _e1429.x) - (_e2395.w * _e1429.z));
                let _e2406 = ((_e2395.w * _e1429.x) + (_e2395.z * _e1429.z));
                let _e2410 = (1.092548f * _e2402);
                local_43 = array<f32, 9>(0.282095f, (0.488603f * _e1429.y), (0.488603f * _e2406), (0.488603f * _e2402), (_e2410 * _e1429.y), ((1.092548f * _e1429.y) * _e2406), (0.315392f * (((3f * _e2406) * _e2406) - 1f)), (_e2410 * _e2406), (0.546274f * ((_e2402 * _e2402) - (_e1429.y * _e1429.y))));
                phi_42315_ = vec3<f32>(0f, 0f, 0f);
                phi_42314_ = 0i;
                loop {
                    let _e2425 = phi_42315_;
                    let _e2427 = phi_42314_;
                    local_77 = _e2425;
                    if (_e2427 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2431 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2427, 0i)), 0i);
                        let _e2434 = local_43[_e2427];
                        phi_42315_ = (_e2425 + (_e2431.xyz * _e2434));
                        phi_42314_ = (_e2427 + 1i);
                    }
                }
                let _e2439 = local_77;
                let _e2443 = global.member_29[1u];
                phi_42316_ = (max(_e2439, vec3<f32>(0f, 0f, 0f)) * _e2443);
            } else {
                let _e2446 = global.member_9;
                let _e2449 = global.member_8;
                let _e2458 = global.member_8[3u];
                phi_42316_ = (mix(_e2446.xyz, _e2449.xyz, vec3(((_e1429.y * 0.5f) + 0.5f))) * _e2458);
            }
            let _e2461 = phi_42316_;
            let _e2465 = global.member_34[0u];
            phi_42322_ = _e2461;
            phi_42321_ = 0i;
            loop {
                let _e2468 = phi_42322_;
                let _e2470 = phi_42321_;
                local_78 = _e2468;
                if (_e2470 < i32(_e2392)) {
                    let _e2473 = (8i * (i32(_e2465) + _e2470));
                    let _e2477 = global_5.member[(_e2473 + 3i)];
                    let _e2478 = bitcast<vec4<f32>>(_e2477);
                    let _e2481 = global_5.member[_e2473];
                    let _e2482 = bitcast<vec4<f32>>(_e2481);
                    let _e2486 = global_5.member[(_e2473 + 1i)];
                    let _e2487 = bitcast<vec4<f32>>(_e2486);
                    let _e2491 = global_5.member[(_e2473 + 2i)];
                    let _e2492 = bitcast<vec4<f32>>(_e2491);
                    let _e2493 = _e2482.xyz;
                    let _e2497 = _e2487.xyz;
                    let _e2501 = _e2492.xyz;
                    let _e2505 = vec3<f32>((dot(_e2493, _e1437) + _e2482.w), (dot(_e2497, _e1437) + _e2487.w), (dot(_e2501, _e1437) + _e2492.w));
                    let _e2506 = _e2478.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2510 = (_e2506 - abs(_e2505));
                            let _e2515 = min(_e2510.x, min(_e2510.y, _e2510.z));
                            if (_e2515 <= 0f) {
                                phi_43426_ = 0f;
                                break;
                            }
                            if (_e2478.w <= 0f) {
                                phi_43426_ = 1f;
                                break;
                            }
                            let _e2519 = min((_e2515 / _e2478.w), 1f);
                            phi_43426_ = ((_e2519 * _e2519) * (3f - (2f * _e2519)));
                            break;
                        }
                    }
                    let _e2525 = phi_43426_;
                    if (_e2525 <= 0f) {
                        phi_43586_ = _e2468;
                        continue;
                    }
                    let _e2530 = global_5.member[(_e2473 + 4i)];
                    let _e2532 = bitcast<vec4<f32>>(_e2530).xyz;
                    let _e2536 = global_5.member[(_e2473 + 5i)];
                    let _e2537 = bitcast<vec4<f32>>(_e2536);
                    let _e2542 = global_5.member[(_e2473 + 6i)][0u];
                    let _e2543 = bitcast<i32>(_e2542);
                    let _e2544 = dot(_e2493, _e1429);
                    let _e2545 = dot(_e2497, _e1429);
                    let _e2546 = dot(_e2501, _e1429);
                    let _e2547 = vec3<f32>(_e2544, _e2545, _e2546);
                    let _e2553 = ((_e1437 + (_e1429 * _e2537.x)) + (_e1439 * _e2537.y));
                    let _e2568 = clamp(((((vec3<f32>((dot(_e2493, _e2553) + _e2482.w), (dot(_e2497, _e2553) + _e2487.w), (dot(_e2501, _e2553) + _e2492.w)) + _e2506) / max((_e2506 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2532) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2532 - vec3<f32>(1f, 1f, 1f)));
                    let _e2569 = vec3<i32>(_e2532);
                    let _e2573 = min(vec3<i32>(_e2568), max((_e2569 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2575 = (_e2568 - vec3<f32>(_e2573));
                    let _e2576 = (0.488603f * _e2545);
                    let _e2577 = (0.488603f * _e2546);
                    let _e2578 = (0.488603f * _e2544);
                    let _e2579 = (1.092548f * _e2544);
                    let _e2580 = (_e2579 * _e2545);
                    let _e2582 = ((1.092548f * _e2545) * _e2546);
                    let _e2586 = (0.315392f * (((3f * _e2546) * _e2546) - 1f));
                    let _e2587 = (_e2579 * _e2546);
                    let _e2591 = (0.546274f * ((_e2544 * _e2544) - (_e2545 * _e2545)));
                    let _e2592 = (_e2569 - vec3<i32>(1i, 1i, 1i));
                    let _e2593 = min(_e2573, _e2592);
                    let _e2604 = (_e2543 + ((_e2593.x + (_e2569.x * (_e2593.y + (_e2569.y * _e2593.z)))) * 4i));
                    let _e2605 = (vec3<f32>(1f, 1f, 1f) - _e2575);
                    let _e2612 = ((((((vec3<f32>(_e2593) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2532) * _e2506) * 2f) - _e2506) - _e2505);
                    let _e2618 = (dot((_e2612 * inverseSqrt(max(dot(_e2612, _e2612), 0.0000000001f))), _e2547) + 1f);
                    let _e2621 = (_e2605.x * _e2605.y);
                    let _e2628 = (_e2604 + 3i);
                    let _e2632 = global_5.member[_e2628][1u];
                    let _e2637 = (((_e2621 * _e2605.z) * ((0.25f * (_e2618 * _e2618)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2632).y > 0.5f)));
                    let _e2640 = global_5.member[_e2604];
                    let _e2644 = global_5.member[(_e2604 + 1i)];
                    let _e2648 = global_5.member[(_e2604 + 2i)];
                    let _e2651 = global_5.member[_e2628];
                    let _e2653 = unpack2x16float(_e2640.x);
                    let _e2655 = unpack2x16float(_e2640.y);
                    let _e2657 = unpack2x16float(_e2640.z);
                    let _e2659 = unpack2x16float(_e2640.w);
                    let _e2661 = unpack2x16float(_e2644.x);
                    let _e2663 = unpack2x16float(_e2644.y);
                    let _e2665 = unpack2x16float(_e2644.z);
                    let _e2667 = unpack2x16float(_e2644.w);
                    let _e2669 = unpack2x16float(_e2648.x);
                    let _e2671 = unpack2x16float(_e2648.y);
                    let _e2673 = unpack2x16float(_e2648.z);
                    let _e2675 = unpack2x16float(_e2648.w);
                    let _e2677 = unpack2x16float(_e2651.x);
                    let _e2733 = ((((((((((vec3<f32>(_e2653.x, _e2653.y, _e2655.x) * 0.282095f) + (vec3<f32>(_e2655.y, _e2657.x, _e2657.y) * _e2576)) + (vec3<f32>(_e2659.x, _e2659.y, _e2661.x) * _e2577)) + (vec3<f32>(_e2661.y, _e2663.x, _e2663.y) * _e2578)) + (vec3<f32>(_e2665.x, _e2665.y, _e2667.x) * _e2580)) + (vec3<f32>(_e2667.y, _e2669.x, _e2669.y) * _e2582)) + (vec3<f32>(_e2671.x, _e2671.y, _e2673.x) * _e2586)) + (vec3<f32>(_e2673.y, _e2675.x, _e2675.y) * _e2587)) + (vec3<f32>(_e2677.x, _e2677.y, unpack2x16float(_e2651.y).x) * _e2591)) * _e2637);
                    let _e2739 = min((_e2573 + vec3<i32>(1i, 0i, 0i)), _e2592);
                    let _e2748 = (_e2543 + ((_e2739.x + (_e2569.x * (_e2739.y + (_e2569.y * _e2739.z)))) * 4i));
                    let _e2755 = ((((((vec3<f32>(_e2739) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2532) * _e2506) * 2f) - _e2506) - _e2505);
                    let _e2761 = (dot((_e2755 * inverseSqrt(max(dot(_e2755, _e2755), 0.0000000001f))), _e2547) + 1f);
                    let _e2763 = (_e2575.x * _e2605.y);
                    let _e2769 = (_e2748 + 3i);
                    let _e2773 = global_5.member[_e2769][1u];
                    let _e2778 = (((_e2763 * _e2605.z) * ((0.25f * (_e2761 * _e2761)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2773).y > 0.5f)));
                    let _e2781 = global_5.member[_e2748];
                    let _e2785 = global_5.member[(_e2748 + 1i)];
                    let _e2789 = global_5.member[(_e2748 + 2i)];
                    let _e2792 = global_5.member[_e2769];
                    let _e2794 = unpack2x16float(_e2781.x);
                    let _e2796 = unpack2x16float(_e2781.y);
                    let _e2798 = unpack2x16float(_e2781.z);
                    let _e2800 = unpack2x16float(_e2781.w);
                    let _e2802 = unpack2x16float(_e2785.x);
                    let _e2804 = unpack2x16float(_e2785.y);
                    let _e2806 = unpack2x16float(_e2785.z);
                    let _e2808 = unpack2x16float(_e2785.w);
                    let _e2810 = unpack2x16float(_e2789.x);
                    let _e2812 = unpack2x16float(_e2789.y);
                    let _e2814 = unpack2x16float(_e2789.z);
                    let _e2816 = unpack2x16float(_e2789.w);
                    let _e2818 = unpack2x16float(_e2792.x);
                    let _e2874 = ((((((((((vec3<f32>(_e2794.x, _e2794.y, _e2796.x) * 0.282095f) + (vec3<f32>(_e2796.y, _e2798.x, _e2798.y) * _e2576)) + (vec3<f32>(_e2800.x, _e2800.y, _e2802.x) * _e2577)) + (vec3<f32>(_e2802.y, _e2804.x, _e2804.y) * _e2578)) + (vec3<f32>(_e2806.x, _e2806.y, _e2808.x) * _e2580)) + (vec3<f32>(_e2808.y, _e2810.x, _e2810.y) * _e2582)) + (vec3<f32>(_e2812.x, _e2812.y, _e2814.x) * _e2586)) + (vec3<f32>(_e2814.y, _e2816.x, _e2816.y) * _e2587)) + (vec3<f32>(_e2818.x, _e2818.y, unpack2x16float(_e2792.y).x) * _e2591)) * _e2778);
                    let _e2881 = min((_e2573 + vec3<i32>(0i, 1i, 0i)), _e2592);
                    let _e2890 = (_e2543 + ((_e2881.x + (_e2569.x * (_e2881.y + (_e2569.y * _e2881.z)))) * 4i));
                    let _e2897 = ((((((vec3<f32>(_e2881) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2532) * _e2506) * 2f) - _e2506) - _e2505);
                    let _e2903 = (dot((_e2897 * inverseSqrt(max(dot(_e2897, _e2897), 0.0000000001f))), _e2547) + 1f);
                    let _e2905 = (_e2605.x * _e2575.y);
                    let _e2911 = (_e2890 + 3i);
                    let _e2915 = global_5.member[_e2911][1u];
                    let _e2920 = (((_e2905 * _e2605.z) * ((0.25f * (_e2903 * _e2903)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2915).y > 0.5f)));
                    let _e2923 = global_5.member[_e2890];
                    let _e2927 = global_5.member[(_e2890 + 1i)];
                    let _e2931 = global_5.member[(_e2890 + 2i)];
                    let _e2934 = global_5.member[_e2911];
                    let _e2936 = unpack2x16float(_e2923.x);
                    let _e2938 = unpack2x16float(_e2923.y);
                    let _e2940 = unpack2x16float(_e2923.z);
                    let _e2942 = unpack2x16float(_e2923.w);
                    let _e2944 = unpack2x16float(_e2927.x);
                    let _e2946 = unpack2x16float(_e2927.y);
                    let _e2948 = unpack2x16float(_e2927.z);
                    let _e2950 = unpack2x16float(_e2927.w);
                    let _e2952 = unpack2x16float(_e2931.x);
                    let _e2954 = unpack2x16float(_e2931.y);
                    let _e2956 = unpack2x16float(_e2931.z);
                    let _e2958 = unpack2x16float(_e2931.w);
                    let _e2960 = unpack2x16float(_e2934.x);
                    let _e3016 = ((((((((((vec3<f32>(_e2936.x, _e2936.y, _e2938.x) * 0.282095f) + (vec3<f32>(_e2938.y, _e2940.x, _e2940.y) * _e2576)) + (vec3<f32>(_e2942.x, _e2942.y, _e2944.x) * _e2577)) + (vec3<f32>(_e2944.y, _e2946.x, _e2946.y) * _e2578)) + (vec3<f32>(_e2948.x, _e2948.y, _e2950.x) * _e2580)) + (vec3<f32>(_e2950.y, _e2952.x, _e2952.y) * _e2582)) + (vec3<f32>(_e2954.x, _e2954.y, _e2956.x) * _e2586)) + (vec3<f32>(_e2956.y, _e2958.x, _e2958.y) * _e2587)) + (vec3<f32>(_e2960.x, _e2960.y, unpack2x16float(_e2934.y).x) * _e2591)) * _e2920);
                    let _e3023 = min((_e2573 + vec3<i32>(1i, 1i, 0i)), _e2592);
                    let _e3032 = (_e2543 + ((_e3023.x + (_e2569.x * (_e3023.y + (_e2569.y * _e3023.z)))) * 4i));
                    let _e3039 = ((((((vec3<f32>(_e3023) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2532) * _e2506) * 2f) - _e2506) - _e2505);
                    let _e3045 = (dot((_e3039 * inverseSqrt(max(dot(_e3039, _e3039), 0.0000000001f))), _e2547) + 1f);
                    let _e3046 = (_e2575.x * _e2575.y);
                    let _e3052 = (_e3032 + 3i);
                    let _e3056 = global_5.member[_e3052][1u];
                    let _e3061 = (((_e3046 * _e2605.z) * ((0.25f * (_e3045 * _e3045)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3056).y > 0.5f)));
                    let _e3064 = global_5.member[_e3032];
                    let _e3068 = global_5.member[(_e3032 + 1i)];
                    let _e3072 = global_5.member[(_e3032 + 2i)];
                    let _e3075 = global_5.member[_e3052];
                    let _e3077 = unpack2x16float(_e3064.x);
                    let _e3079 = unpack2x16float(_e3064.y);
                    let _e3081 = unpack2x16float(_e3064.z);
                    let _e3083 = unpack2x16float(_e3064.w);
                    let _e3085 = unpack2x16float(_e3068.x);
                    let _e3087 = unpack2x16float(_e3068.y);
                    let _e3089 = unpack2x16float(_e3068.z);
                    let _e3091 = unpack2x16float(_e3068.w);
                    let _e3093 = unpack2x16float(_e3072.x);
                    let _e3095 = unpack2x16float(_e3072.y);
                    let _e3097 = unpack2x16float(_e3072.z);
                    let _e3099 = unpack2x16float(_e3072.w);
                    let _e3101 = unpack2x16float(_e3075.x);
                    let _e3157 = ((((((((((vec3<f32>(_e3077.x, _e3077.y, _e3079.x) * 0.282095f) + (vec3<f32>(_e3079.y, _e3081.x, _e3081.y) * _e2576)) + (vec3<f32>(_e3083.x, _e3083.y, _e3085.x) * _e2577)) + (vec3<f32>(_e3085.y, _e3087.x, _e3087.y) * _e2578)) + (vec3<f32>(_e3089.x, _e3089.y, _e3091.x) * _e2580)) + (vec3<f32>(_e3091.y, _e3093.x, _e3093.y) * _e2582)) + (vec3<f32>(_e3095.x, _e3095.y, _e3097.x) * _e2586)) + (vec3<f32>(_e3097.y, _e3099.x, _e3099.y) * _e2587)) + (vec3<f32>(_e3101.x, _e3101.y, unpack2x16float(_e3075.y).x) * _e2591)) * _e3061);
                    let _e3164 = min((_e2573 + vec3<i32>(0i, 0i, 1i)), _e2592);
                    let _e3173 = (_e2543 + ((_e3164.x + (_e2569.x * (_e3164.y + (_e2569.y * _e3164.z)))) * 4i));
                    let _e3180 = ((((((vec3<f32>(_e3164) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2532) * _e2506) * 2f) - _e2506) - _e2505);
                    let _e3186 = (dot((_e3180 * inverseSqrt(max(dot(_e3180, _e3180), 0.0000000001f))), _e2547) + 1f);
                    let _e3193 = (_e3173 + 3i);
                    let _e3197 = global_5.member[_e3193][1u];
                    let _e3202 = (((_e2621 * _e2575.z) * ((0.25f * (_e3186 * _e3186)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3197).y > 0.5f)));
                    let _e3205 = global_5.member[_e3173];
                    let _e3209 = global_5.member[(_e3173 + 1i)];
                    let _e3213 = global_5.member[(_e3173 + 2i)];
                    let _e3216 = global_5.member[_e3193];
                    let _e3218 = unpack2x16float(_e3205.x);
                    let _e3220 = unpack2x16float(_e3205.y);
                    let _e3222 = unpack2x16float(_e3205.z);
                    let _e3224 = unpack2x16float(_e3205.w);
                    let _e3226 = unpack2x16float(_e3209.x);
                    let _e3228 = unpack2x16float(_e3209.y);
                    let _e3230 = unpack2x16float(_e3209.z);
                    let _e3232 = unpack2x16float(_e3209.w);
                    let _e3234 = unpack2x16float(_e3213.x);
                    let _e3236 = unpack2x16float(_e3213.y);
                    let _e3238 = unpack2x16float(_e3213.z);
                    let _e3240 = unpack2x16float(_e3213.w);
                    let _e3242 = unpack2x16float(_e3216.x);
                    let _e3298 = ((((((((((vec3<f32>(_e3218.x, _e3218.y, _e3220.x) * 0.282095f) + (vec3<f32>(_e3220.y, _e3222.x, _e3222.y) * _e2576)) + (vec3<f32>(_e3224.x, _e3224.y, _e3226.x) * _e2577)) + (vec3<f32>(_e3226.y, _e3228.x, _e3228.y) * _e2578)) + (vec3<f32>(_e3230.x, _e3230.y, _e3232.x) * _e2580)) + (vec3<f32>(_e3232.y, _e3234.x, _e3234.y) * _e2582)) + (vec3<f32>(_e3236.x, _e3236.y, _e3238.x) * _e2586)) + (vec3<f32>(_e3238.y, _e3240.x, _e3240.y) * _e2587)) + (vec3<f32>(_e3242.x, _e3242.y, unpack2x16float(_e3216.y).x) * _e2591)) * _e3202);
                    let _e3305 = min((_e2573 + vec3<i32>(1i, 0i, 1i)), _e2592);
                    let _e3314 = (_e2543 + ((_e3305.x + (_e2569.x * (_e3305.y + (_e2569.y * _e3305.z)))) * 4i));
                    let _e3321 = ((((((vec3<f32>(_e3305) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2532) * _e2506) * 2f) - _e2506) - _e2505);
                    let _e3327 = (dot((_e3321 * inverseSqrt(max(dot(_e3321, _e3321), 0.0000000001f))), _e2547) + 1f);
                    let _e3333 = (_e3314 + 3i);
                    let _e3337 = global_5.member[_e3333][1u];
                    let _e3342 = (((_e2763 * _e2575.z) * ((0.25f * (_e3327 * _e3327)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3337).y > 0.5f)));
                    let _e3345 = global_5.member[_e3314];
                    let _e3349 = global_5.member[(_e3314 + 1i)];
                    let _e3353 = global_5.member[(_e3314 + 2i)];
                    let _e3356 = global_5.member[_e3333];
                    let _e3358 = unpack2x16float(_e3345.x);
                    let _e3360 = unpack2x16float(_e3345.y);
                    let _e3362 = unpack2x16float(_e3345.z);
                    let _e3364 = unpack2x16float(_e3345.w);
                    let _e3366 = unpack2x16float(_e3349.x);
                    let _e3368 = unpack2x16float(_e3349.y);
                    let _e3370 = unpack2x16float(_e3349.z);
                    let _e3372 = unpack2x16float(_e3349.w);
                    let _e3374 = unpack2x16float(_e3353.x);
                    let _e3376 = unpack2x16float(_e3353.y);
                    let _e3378 = unpack2x16float(_e3353.z);
                    let _e3380 = unpack2x16float(_e3353.w);
                    let _e3382 = unpack2x16float(_e3356.x);
                    let _e3438 = ((((((((((vec3<f32>(_e3358.x, _e3358.y, _e3360.x) * 0.282095f) + (vec3<f32>(_e3360.y, _e3362.x, _e3362.y) * _e2576)) + (vec3<f32>(_e3364.x, _e3364.y, _e3366.x) * _e2577)) + (vec3<f32>(_e3366.y, _e3368.x, _e3368.y) * _e2578)) + (vec3<f32>(_e3370.x, _e3370.y, _e3372.x) * _e2580)) + (vec3<f32>(_e3372.y, _e3374.x, _e3374.y) * _e2582)) + (vec3<f32>(_e3376.x, _e3376.y, _e3378.x) * _e2586)) + (vec3<f32>(_e3378.y, _e3380.x, _e3380.y) * _e2587)) + (vec3<f32>(_e3382.x, _e3382.y, unpack2x16float(_e3356.y).x) * _e2591)) * _e3342);
                    let _e3445 = min((_e2573 + vec3<i32>(0i, 1i, 1i)), _e2592);
                    let _e3454 = (_e2543 + ((_e3445.x + (_e2569.x * (_e3445.y + (_e2569.y * _e3445.z)))) * 4i));
                    let _e3461 = ((((((vec3<f32>(_e3445) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2532) * _e2506) * 2f) - _e2506) - _e2505);
                    let _e3467 = (dot((_e3461 * inverseSqrt(max(dot(_e3461, _e3461), 0.0000000001f))), _e2547) + 1f);
                    let _e3473 = (_e3454 + 3i);
                    let _e3477 = global_5.member[_e3473][1u];
                    let _e3482 = (((_e2905 * _e2575.z) * ((0.25f * (_e3467 * _e3467)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3477).y > 0.5f)));
                    let _e3485 = global_5.member[_e3454];
                    let _e3489 = global_5.member[(_e3454 + 1i)];
                    let _e3493 = global_5.member[(_e3454 + 2i)];
                    let _e3496 = global_5.member[_e3473];
                    let _e3498 = unpack2x16float(_e3485.x);
                    let _e3500 = unpack2x16float(_e3485.y);
                    let _e3502 = unpack2x16float(_e3485.z);
                    let _e3504 = unpack2x16float(_e3485.w);
                    let _e3506 = unpack2x16float(_e3489.x);
                    let _e3508 = unpack2x16float(_e3489.y);
                    let _e3510 = unpack2x16float(_e3489.z);
                    let _e3512 = unpack2x16float(_e3489.w);
                    let _e3514 = unpack2x16float(_e3493.x);
                    let _e3516 = unpack2x16float(_e3493.y);
                    let _e3518 = unpack2x16float(_e3493.z);
                    let _e3520 = unpack2x16float(_e3493.w);
                    let _e3522 = unpack2x16float(_e3496.x);
                    let _e3578 = ((((((((((vec3<f32>(_e3498.x, _e3498.y, _e3500.x) * 0.282095f) + (vec3<f32>(_e3500.y, _e3502.x, _e3502.y) * _e2576)) + (vec3<f32>(_e3504.x, _e3504.y, _e3506.x) * _e2577)) + (vec3<f32>(_e3506.y, _e3508.x, _e3508.y) * _e2578)) + (vec3<f32>(_e3510.x, _e3510.y, _e3512.x) * _e2580)) + (vec3<f32>(_e3512.y, _e3514.x, _e3514.y) * _e2582)) + (vec3<f32>(_e3516.x, _e3516.y, _e3518.x) * _e2586)) + (vec3<f32>(_e3518.y, _e3520.x, _e3520.y) * _e2587)) + (vec3<f32>(_e3522.x, _e3522.y, unpack2x16float(_e3496.y).x) * _e2591)) * _e3482);
                    let _e3585 = min((_e2573 + vec3<i32>(1i, 1i, 1i)), _e2592);
                    let _e3594 = (_e2543 + ((_e3585.x + (_e2569.x * (_e3585.y + (_e2569.y * _e3585.z)))) * 4i));
                    let _e3601 = ((((((vec3<f32>(_e3585) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2532) * _e2506) * 2f) - _e2506) - _e2505);
                    let _e3607 = (dot((_e3601 * inverseSqrt(max(dot(_e3601, _e3601), 0.0000000001f))), _e2547) + 1f);
                    let _e3613 = (_e3594 + 3i);
                    let _e3617 = global_5.member[_e3613][1u];
                    let _e3622 = (((_e3046 * _e2575.z) * ((0.25f * (_e3607 * _e3607)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3617).y > 0.5f)));
                    let _e3625 = global_5.member[_e3594];
                    let _e3629 = global_5.member[(_e3594 + 1i)];
                    let _e3633 = global_5.member[(_e3594 + 2i)];
                    let _e3636 = global_5.member[_e3613];
                    let _e3638 = unpack2x16float(_e3625.x);
                    let _e3640 = unpack2x16float(_e3625.y);
                    let _e3642 = unpack2x16float(_e3625.z);
                    let _e3644 = unpack2x16float(_e3625.w);
                    let _e3646 = unpack2x16float(_e3629.x);
                    let _e3648 = unpack2x16float(_e3629.y);
                    let _e3650 = unpack2x16float(_e3629.z);
                    let _e3652 = unpack2x16float(_e3629.w);
                    let _e3654 = unpack2x16float(_e3633.x);
                    let _e3656 = unpack2x16float(_e3633.y);
                    let _e3658 = unpack2x16float(_e3633.z);
                    let _e3660 = unpack2x16float(_e3633.w);
                    let _e3662 = unpack2x16float(_e3636.x);
                    let _e3718 = ((((((((((vec3<f32>(_e3638.x, _e3638.y, _e3640.x) * 0.282095f) + (vec3<f32>(_e3640.y, _e3642.x, _e3642.y) * _e2576)) + (vec3<f32>(_e3644.x, _e3644.y, _e3646.x) * _e2577)) + (vec3<f32>(_e3646.y, _e3648.x, _e3648.y) * _e2578)) + (vec3<f32>(_e3650.x, _e3650.y, _e3652.x) * _e2580)) + (vec3<f32>(_e3652.y, _e3654.x, _e3654.y) * _e2582)) + (vec3<f32>(_e3656.x, _e3656.y, _e3658.x) * _e2586)) + (vec3<f32>(_e3658.y, _e3660.x, _e3660.y) * _e2587)) + (vec3<f32>(_e3662.x, _e3662.y, unpack2x16float(_e3636.y).x) * _e2591)) * _e3622);
                    let _e3723 = (((((((vec4<f32>(_e2733.x, _e2733.y, _e2733.z, _e2637) + vec4<f32>(_e2874.x, _e2874.y, _e2874.z, _e2778)) + vec4<f32>(_e3016.x, _e3016.y, _e3016.z, _e2920)) + vec4<f32>(_e3157.x, _e3157.y, _e3157.z, _e3061)) + vec4<f32>(_e3298.x, _e3298.y, _e3298.z, _e3202)) + vec4<f32>(_e3438.x, _e3438.y, _e3438.z, _e3342)) + vec4<f32>(_e3578.x, _e3578.y, _e3578.z, _e3482)) + vec4<f32>(_e3718.x, _e3718.y, _e3718.z, _e3622));
                    phi_43587_ = _e2468;
                    if (_e3723.w > 0.00001f) {
                        phi_43587_ = mix(_e2468, ((max(_e3723.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3723.w)) * _e2537.z), vec3(_e2525));
                    }
                    let _e3735 = phi_43587_;
                    phi_43586_ = _e3735;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3737 = phi_43586_;
                    phi_42322_ = _e3737;
                    phi_42321_ = (_e2470 + 1i);
                }
            }
            let _e3740 = local_78;
            phi_42332_ = (_e2389 + ((_e2200 * (_e3740 - _e2461)) * _e2294));
        }
        let _e3746 = phi_42332_;
        let _e3749 = global.member_13[3u];
        phi_42331_ = _e3746;
        if (_e3749 > 0.5f) {
            let _e3752 = global.member_11;
            let _e3757 = global.member_11[3u];
            let _e3759 = global_3;
            let _e3760 = _e3759.xy;
            let _e3762 = global.member_12;
            let _e3767 = global.member_13;
            let _e3770 = clamp(floor((_e3760 * _e3762.xy)), vec2<f32>(0f, 0f), (_e3767.xy - vec2<f32>(1f, 1f)));
            let _e3775 = global.member_12[2u];
            let _e3779 = global.member_12[3u];
            let _e3784 = global.member_13[2u];
            let _e3789 = global.member_13[1u];
            let _e3795 = global.member_13[0u];
            let _e3799 = u32(((((clamp(floor(((log2(max((dot(_e3752.xyz, _e1437) + _e3757), 0.000001f)) * _e3775) + _e3779)), 0f, (_e3784 - 1f)) * _e3789) + _e3770.y) * _e3795) + _e3770.x));
            let _e3806 = global_22.member[(_e3799 >> bitcast<u32>(2i))][(_e3799 & 3u)];
            let _e3807 = (_e3806 & 65535u);
            phi_42333_ = _e3746;
            phi_42329_ = _e3807;
            loop {
                let _e3811 = phi_42333_;
                let _e3813 = phi_42329_;
                local_145 = _e3811;
                if (_e3813 < (_e3807 + (_e3806 >> bitcast<u32>(16i)))) {
                    let _e3816 = (_e3813 / 3u);
                    let _e3823 = global_23.member[(_e3816 >> bitcast<u32>(2i))][(_e3816 & 3u)];
                    let _e3829 = ((_e3823 >> bitcast<u32>(((_e3813 - (_e3816 * 3u)) * 10u))) & 1023u);
                    let _e3832 = global_18.member[_e3829];
                    let _e3834 = (_e3832.xyz - _e1437);
                    let _e3835 = dot(_e3834, _e3834);
                    let _e3837 = (_e3835 * _e3832.w);
                    let _e3840 = clamp((1f - (_e3837 * _e3837)), 0f, 1f);
                    let _e3843 = (_e3834 * inverseSqrt(max(_e3835, 0.00000001f)));
                    let _e3846 = global_20.member[_e3829];
                    let _e3849 = global_21.member[_e3829];
                    let _e3857 = clamp(((dot(-(_e3843), _e3849.xyz) * _e3846.w) + _e3849.w), 0f, 1f);
                    let _e3864 = (_e3846.xyz * ((((_e3840 * _e3840) * _e3857) * _e3857) / max(_e3835, 0.0001f)));
                    phi_43383_ = _e3864;
                    if _e1447 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3868 = global.member_21[2u];
                                let _e3869 = u32(_e3868);
                                if (_e3829 < _e3869) {
                                    let _e3873 = global.member_26[_e3829];
                                    let _e3876 = global.member_15[_e3829];
                                    let _e3885 = (_e3873.z * max((_e3876 * vec4<f32>(_e1437.x, _e1437.y, _e1437.z, 1f)).w, 0f));
                                    let _e3888 = global.member_25[0u];
                                    let _e3894 = global.member_25[1u];
                                    let _e3897 = ((_e1437 + (_e1444 * (_e3885 * _e3888))) + (_e3843 * (_e3885 * _e3894)));
                                    let _e3902 = (_e3876 * vec4<f32>(_e3897.x, _e3897.y, _e3897.z, 1f));
                                    if (_e3902.w <= 0f) {
                                        phi_43320_ = 1f;
                                        break;
                                    }
                                    let _e3907 = (_e3902.xyz / vec3(_e3902.w));
                                    let _e3909 = (_e3907.x < 0f);
                                    phi_14104_ = _e3909;
                                    if !(_e3909) {
                                        phi_14104_ = (_e3907.x > 1f);
                                    }
                                    let _e3913 = phi_14104_;
                                    phi_14111_ = _e3913;
                                    if !(_e3913) {
                                        phi_14111_ = (_e3907.y < 0f);
                                    }
                                    let _e3918 = phi_14111_;
                                    phi_14118_ = _e3918;
                                    if !(_e3918) {
                                        phi_14118_ = (_e3907.y > 1f);
                                    }
                                    let _e3923 = phi_14118_;
                                    phi_14125_ = _e3923;
                                    if !(_e3923) {
                                        phi_14125_ = (_e3907.z > 1f);
                                    }
                                    let _e3928 = phi_14125_;
                                    if _e3928 {
                                        phi_43320_ = 1f;
                                        break;
                                    }
                                    let _e3931 = _e3873.xy;
                                    let _e3933 = global.member_23;
                                    let _e3934 = _e3933.zw;
                                    let _e3937 = global.member_25[3u];
                                    let _e3939 = (_e3931 + (_e3907.xy * _e3934));
                                    let _e3941 = global.member_22;
                                    let _e3942 = _e3941.xy;
                                    let _e3943 = (_e3942 * 0.5f);
                                    let _e3944 = (_e3931 + _e3943);
                                    let _e3946 = ((_e3931 + _e3934) - _e3943);
                                    let _e3951 = vec4<f32>(_e3944.x, _e3944.y, _e3946.x, _e3946.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3955 = global.member_25[2u];
                                            let _e3956 = i32(_e3955);
                                            if (_e3956 > 0i) {
                                                let _e3961 = global.member_10[3u];
                                                let _e3969 = (fract((52.982918f * fract(dot((_e3760 + vec2((5.588238f * _e3961))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_43319_ = vec2<f32>(cos(_e3969), sin(_e3969));
                                                phi_43317_ = 0f;
                                                phi_43316_ = 0f;
                                                phi_43315_ = 0i;
                                                loop {
                                                    let _e3976 = phi_43319_;
                                                    let _e3978 = phi_43317_;
                                                    let _e3980 = phi_43316_;
                                                    let _e3982 = phi_43315_;
                                                    local_79 = _e3980;
                                                    local_80 = _e3978;
                                                    if (_e3982 < _e3956) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3986 = ((f32(_e3982) + 0.5f) * (1f / f32(_e3956)));
                                                        let _e3990 = (1f - (0.5f * _e3986));
                                                        let _e3995 = clamp((_e3939 + ((_e3976 * sqrt(_e3986)) * (_e3942 * _e3937))), _e3951.xy, _e3951.zw);
                                                        let _e4000 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3995.x, _e3995.y, _e3907.z).xy, _e3907.z);
                                                        phi_43319_ = vec2<f32>(((_e3976.x * -0.7373688f) - (_e3976.y * 0.6754903f)), ((_e3976.x * 0.6754903f) + (_e3976.y * -0.7373688f)));
                                                        phi_43317_ = (_e3978 + _e3990);
                                                        phi_43316_ = (_e3980 + (_e3990 * _e4000));
                                                        phi_43315_ = (_e3982 + 1i);
                                                    }
                                                }
                                                let _e4015 = local_79;
                                                let _e4017 = local_80;
                                                phi_43318_ = (_e4015 / _e4017);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4022 = global.member_22[2u];
                                                    let _e4023 = i32(_e4022);
                                                    if (_e4023 <= 0i) {
                                                        let _e4027 = clamp(_e3939, _e3951.xy, _e3951.zw);
                                                        let _e4032 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4027.x, _e4027.y, _e3907.z).xy, _e3907.z);
                                                        phi_43314_ = _e4032;
                                                        break;
                                                    }
                                                    let _e4034 = ((_e3939 / _e3942) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4035 = floor(_e4034);
                                                    let _e4036 = (_e4034 - _e4035);
                                                    let _e4038 = (_e4023 == 1i);
                                                    if _e4038 {
                                                        let _e4039 = (_e4036 * 2f);
                                                        local_39[0i] = (vec2<f32>(3f, 3f) - _e4039);
                                                        local_39[1i] = (vec2<f32>(1f, 1f) + _e4039);
                                                        let _e4045 = local_39[0i];
                                                        local_40[0i] = (((vec2<f32>(2f, 2f) - _e4036) / _e4045) - vec2<f32>(1f, 1f));
                                                        let _e4049 = local_39[1i];
                                                        local_40[1i] = ((_e4036 / _e4049) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4053 = (_e4036 * 3f);
                                                        local_39[0i] = (vec2<f32>(4f, 4f) - _e4053);
                                                        local_39[1i] = vec2<f32>(7f, 7f);
                                                        local_39[2i] = (vec2<f32>(1f, 1f) + _e4053);
                                                        let _e4061 = local_39[0i];
                                                        local_40[0i] = (((vec2<f32>(3f, 3f) - (_e4036 * 2f)) / _e4061) - vec2<f32>(2f, 2f));
                                                        let _e4066 = local_39[1i];
                                                        local_40[1i] = ((vec2<f32>(3f, 3f) + _e4036) / _e4066);
                                                        let _e4069 = local_39[2i];
                                                        local_40[2i] = ((_e4036 / _e4069) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4074 = select(3i, 2i, _e4038);
                                                    phi_43307_ = 0f;
                                                    phi_43304_ = 0i;
                                                    loop {
                                                        let _e4076 = phi_43307_;
                                                        let _e4078 = phi_43304_;
                                                        local_81 = _e4076;
                                                        if (_e4078 < _e4074) {
                                                            phi_43313_ = _e4076;
                                                            phi_43310_ = 0i;
                                                            loop {
                                                                let _e4081 = phi_43313_;
                                                                let _e4083 = phi_43310_;
                                                                local_143 = _e4081;
                                                                if (_e4083 < _e4074) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4087 = local_40[_e4083][0u];
                                                                    let _e4090 = local_40[_e4078][1u];
                                                                    let _e4096 = clamp((_e3942 * ((_e4035 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4087, _e4090))), _e3951.xy, _e3951.zw);
                                                                    let _e4099 = local_39[_e4083][0u];
                                                                    let _e4102 = local_39[_e4078][1u];
                                                                    let _e4108 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4096.x, _e4096.y, _e3907.z).xy, _e3907.z);
                                                                    phi_43313_ = (_e4081 + ((_e4099 * _e4102) * _e4108));
                                                                    phi_43310_ = (_e4083 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15150 = local_143;
                                                            phi_43307_ = _e15150;
                                                            phi_43304_ = (_e4078 + 1i);
                                                        }
                                                    }
                                                    let _e4114 = local_81;
                                                    phi_43314_ = (_e4114 * select(0.0069444445f, 0.0625f, _e4038));
                                                    break;
                                                }
                                            }
                                            let _e4117 = phi_43314_;
                                            phi_43318_ = _e4117;
                                            break;
                                        }
                                    }
                                    let _e4119 = phi_43318_;
                                    phi_43320_ = _e4119;
                                    break;
                                }
                                let _e4120 = (_e3829 - _e3869);
                                let _e4123 = global.member_21[3u];
                                if (_e4120 >= u32(_e4123)) {
                                    phi_43320_ = 1f;
                                    break;
                                }
                                let _e4128 = global.member_27[_e4120];
                                let _e4131 = global.member_28[_e4120];
                                let _e4133 = _e4128.xyz;
                                let _e4136 = (_e4128.w * length((_e1437 - _e4133)));
                                let _e4139 = global.member_25[0u];
                                let _e4145 = global.member_25[1u];
                                let _e4149 = (((_e1437 + (_e1444 * (_e4136 * _e4139))) + (_e3843 * (_e4136 * _e4145))) - _e4133);
                                let _e4150 = abs(_e4149);
                                let _e4153 = (_e4150.x >= _e4150.y);
                                phi_14197_ = _e4153;
                                if _e4153 {
                                    phi_14197_ = (_e4150.x >= _e4150.z);
                                }
                                let _e4157 = phi_14197_;
                                if _e4157 {
                                    phi_43286_ = select(1i, 0i, (_e4149.x > 0f));
                                    phi_43284_ = _e4150.x;
                                } else {
                                    let _e4162 = (_e4150.y >= _e4150.z);
                                    if _e4162 {
                                        phi_43287_ = select(3i, 2i, (_e4149.y > 0f));
                                    } else {
                                        phi_43287_ = select(5i, 4i, (_e4149.z > 0f));
                                    }
                                    let _e4170 = phi_43287_;
                                    phi_43286_ = _e4170;
                                    phi_43284_ = select(_e4150.z, _e4150.y, _e4162);
                                }
                                let _e4173 = phi_43286_;
                                let _e4175 = phi_43284_;
                                if (_e4175 <= 0f) {
                                    phi_43320_ = 1f;
                                    break;
                                }
                                local_41 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4178 = local_41[_e4173];
                                local_42 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4181 = local_42[_e4173];
                                let _e4186 = global.member_24[2u];
                                let _e4189 = (vec2<f32>(dot(_e4149, _e4178), dot(_e4149, _e4181)) / vec2((_e4175 * _e4186)));
                                let _e4193 = (_e4131.z + (_e4131.w / _e4175));
                                if (_e4193 > 1f) {
                                    phi_43320_ = 1f;
                                    break;
                                }
                                let _e4208 = global.member_24;
                                let _e4209 = _e4208.xy;
                                let _e4211 = (_e4131.xy + (vec2<f32>(f32((_e4173 - (i32(floor((f32(_e4173) / f32(3i)))) * 3i))), f32((_e4173 / 3i))) * _e4209));
                                let _e4221 = global.member_25[3u];
                                let _e4223 = (_e4211 + (vec2<f32>((0.5f + (0.5f * _e4189.x)), (0.5f - (0.5f * _e4189.y))) * _e4209));
                                let _e4225 = global.member_22;
                                let _e4226 = _e4225.xy;
                                let _e4227 = (_e4226 * 0.5f);
                                let _e4228 = (_e4211 + _e4227);
                                let _e4230 = ((_e4211 + _e4209) - _e4227);
                                let _e4235 = vec4<f32>(_e4228.x, _e4228.y, _e4230.x, _e4230.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4239 = global.member_25[2u];
                                        let _e4240 = i32(_e4239);
                                        if (_e4240 > 0i) {
                                            let _e4245 = global.member_10[3u];
                                            let _e4253 = (fract((52.982918f * fract(dot((_e3760 + vec2((5.588238f * _e4245))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_43303_ = vec2<f32>(cos(_e4253), sin(_e4253));
                                            phi_43301_ = 0f;
                                            phi_43300_ = 0f;
                                            phi_43299_ = 0i;
                                            loop {
                                                let _e4260 = phi_43303_;
                                                let _e4262 = phi_43301_;
                                                let _e4264 = phi_43300_;
                                                let _e4266 = phi_43299_;
                                                local_82 = _e4264;
                                                local_83 = _e4262;
                                                if (_e4266 < _e4240) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4270 = ((f32(_e4266) + 0.5f) * (1f / f32(_e4240)));
                                                    let _e4274 = (1f - (0.5f * _e4270));
                                                    let _e4279 = clamp((_e4223 + ((_e4260 * sqrt(_e4270)) * (_e4226 * _e4221))), _e4235.xy, _e4235.zw);
                                                    let _e4284 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4279.x, _e4279.y, _e4193).xy, _e4193);
                                                    phi_43303_ = vec2<f32>(((_e4260.x * -0.7373688f) - (_e4260.y * 0.6754903f)), ((_e4260.x * 0.6754903f) + (_e4260.y * -0.7373688f)));
                                                    phi_43301_ = (_e4262 + _e4274);
                                                    phi_43300_ = (_e4264 + (_e4274 * _e4284));
                                                    phi_43299_ = (_e4266 + 1i);
                                                }
                                            }
                                            let _e4299 = local_82;
                                            let _e4301 = local_83;
                                            phi_43302_ = (_e4299 / _e4301);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4306 = global.member_22[2u];
                                                let _e4307 = i32(_e4306);
                                                if (_e4307 <= 0i) {
                                                    let _e4311 = clamp(_e4223, _e4235.xy, _e4235.zw);
                                                    let _e4316 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4311.x, _e4311.y, _e4193).xy, _e4193);
                                                    phi_43298_ = _e4316;
                                                    break;
                                                }
                                                let _e4318 = ((_e4223 / _e4226) + vec2<f32>(0.5f, 0.5f));
                                                let _e4319 = floor(_e4318);
                                                let _e4320 = (_e4318 - _e4319);
                                                let _e4322 = (_e4307 == 1i);
                                                if _e4322 {
                                                    let _e4323 = (_e4320 * 2f);
                                                    local_37[0i] = (vec2<f32>(3f, 3f) - _e4323);
                                                    local_37[1i] = (vec2<f32>(1f, 1f) + _e4323);
                                                    let _e4329 = local_37[0i];
                                                    local_38[0i] = (((vec2<f32>(2f, 2f) - _e4320) / _e4329) - vec2<f32>(1f, 1f));
                                                    let _e4333 = local_37[1i];
                                                    local_38[1i] = ((_e4320 / _e4333) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4337 = (_e4320 * 3f);
                                                    local_37[0i] = (vec2<f32>(4f, 4f) - _e4337);
                                                    local_37[1i] = vec2<f32>(7f, 7f);
                                                    local_37[2i] = (vec2<f32>(1f, 1f) + _e4337);
                                                    let _e4345 = local_37[0i];
                                                    local_38[0i] = (((vec2<f32>(3f, 3f) - (_e4320 * 2f)) / _e4345) - vec2<f32>(2f, 2f));
                                                    let _e4350 = local_37[1i];
                                                    local_38[1i] = ((vec2<f32>(3f, 3f) + _e4320) / _e4350);
                                                    let _e4353 = local_37[2i];
                                                    local_38[2i] = ((_e4320 / _e4353) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4358 = select(3i, 2i, _e4322);
                                                phi_43291_ = 0f;
                                                phi_43288_ = 0i;
                                                loop {
                                                    let _e4360 = phi_43291_;
                                                    let _e4362 = phi_43288_;
                                                    local_84 = _e4360;
                                                    if (_e4362 < _e4358) {
                                                        phi_43297_ = _e4360;
                                                        phi_43294_ = 0i;
                                                        loop {
                                                            let _e4365 = phi_43297_;
                                                            let _e4367 = phi_43294_;
                                                            local_144 = _e4365;
                                                            if (_e4367 < _e4358) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4371 = local_38[_e4367][0u];
                                                                let _e4374 = local_38[_e4362][1u];
                                                                let _e4380 = clamp((_e4226 * ((_e4319 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4371, _e4374))), _e4235.xy, _e4235.zw);
                                                                let _e4383 = local_37[_e4367][0u];
                                                                let _e4386 = local_37[_e4362][1u];
                                                                let _e4392 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4380.x, _e4380.y, _e4193).xy, _e4193);
                                                                phi_43297_ = (_e4365 + ((_e4383 * _e4386) * _e4392));
                                                                phi_43294_ = (_e4367 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e15169 = local_144;
                                                        phi_43291_ = _e15169;
                                                        phi_43288_ = (_e4362 + 1i);
                                                    }
                                                }
                                                let _e4398 = local_84;
                                                phi_43298_ = (_e4398 * select(0.0069444445f, 0.0625f, _e4322));
                                                break;
                                            }
                                        }
                                        let _e4401 = phi_43298_;
                                        phi_43302_ = _e4401;
                                        break;
                                    }
                                }
                                let _e4403 = phi_43302_;
                                phi_43320_ = _e4403;
                                break;
                            }
                        }
                        let _e4405 = phi_43320_;
                        phi_43383_ = (_e3864 * _e4405);
                    }
                    let _e4408 = phi_43383_;
                    let _e4409 = dot(_e1429, _e3843);
                    local_142 = (_e3811 + (((_e2200 * max(_e4409, 0f)) * _e4408) + (_e4408 * ((pow(max(dot(_e1429, normalize((_e3843 + _e1439))), 0f), _e2303) * _e2307) * step(0f, _e4409)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e15136 = local_142;
                    phi_42333_ = _e15136;
                    phi_42329_ = (_e3813 + bitcast<u32>(1i));
                }
            }
            let _e15180 = local_145;
            phi_42331_ = _e15180;
        }
        let _e4427 = phi_42331_;
        phi_42962_ = vec3<f32>(0f, 0f, 0f);
        phi_42330_ = _e4427;
    } else {
        if _e458 {
            phi_40946_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e608.x > 0f) {
                let _e4432 = textureSampleGrad(global_32, global_7, _e606, _e604.xy, _e604.zw);
                phi_40946_ = (_e4432 * _e608.x);
            }
            let _e4435 = phi_40946_;
            phi_40960_ = _e4435;
            if (_e608.y > 0f) {
                let _e4440 = textureSampleGrad(global_32, global_7, _e602, _e600.xy, _e600.zw);
                phi_40960_ = (_e4435 + (_e4440 * _e608.y));
            }
            let _e4444 = phi_40960_;
            phi_40961_ = _e4444;
            if (_e608.z > 0f) {
                let _e4449 = textureSampleGrad(global_32, global_7, _e598, _e596.xy, _e596.zw);
                phi_40961_ = (_e4444 + (_e4449 * _e608.z));
            }
            let _e4453 = phi_40961_;
            phi_40962_ = _e4453;
        } else {
            let _e4454 = textureSample(global_32, global_7, _e454);
            phi_40962_ = _e4454;
        }
        let _e4456 = phi_40962_;
        let _e4459 = global_10.member_4[0u];
        let _e4463 = global_33[1u];
        let _e4465 = clamp(((_e4459 * _e4456.z) * _e4463), 0f, 1f);
        let _e4468 = global_10.member_4[1u];
        let _e4472 = global_33[0u];
        let _e4474 = clamp(((_e4468 * _e4456.y) * _e4472), 0.045f, 1f);
        phi_41205_ = _e4465;
        phi_41204_ = _e4474;
        if (_e1055 > 0f) {
            phi_41205_ = mix(_e4465, _e1053.y, _e1055);
            phi_41204_ = mix(_e4474, max(_e1053.x, 0.045f), _e1055);
        }
        let _e4482 = phi_41205_;
        let _e4484 = phi_41204_;
        let _e4487 = global_24.member_1[2u];
        if (_e4487 > 0.5f) {
            let _e4490 = ((_e440 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e4491 = length(_e4490);
            let _e4494 = global_24.member_4[3u];
            let _e4497 = global_24.member_5[3u];
            let _e4498 = (_e4491 > 1f);
            if _e4498 {
                phi_41970_ = (_e4490 / vec2(_e4491));
            } else {
                phi_41970_ = _e4490;
            }
            let _e4502 = phi_41970_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e4506 = asin(min(length(_e4502), 1f));
                    let _e4508 = asin(clamp(_e4494, 0.05f, 0.95f));
                    let _e4510 = min((_e4506 / _e4508), 1f);
                    let _e4512 = (1f - (_e4510 * _e4510));
                    let _e4518 = atan2(_e4502.y, (_e4502.x + 0.000000001f));
                    let _e4519 = sin(_e4506);
                    let _e4520 = cos(_e4518);
                    let _e4522 = sin(_e4518);
                    let _e4524 = cos(_e4506);
                    let _e4525 = vec3<f32>((_e4519 * _e4520), (_e4519 * _e4522), _e4524);
                    let _e4526 = (1f + ((0.08f * _e4512) * _e4512));
                    let _e4527 = (_e4525 * _e4526);
                    local_85 = _e4527;
                    local_86 = _e4527;
                    local_87 = _e4527;
                    local_88 = _e4527;
                    if (_e4506 >= _e4508) {
                        phi_41971_ = _e4525;
                        break;
                    }
                    phi_41971_ = normalize((_e4525 + ((vec3<f32>((_e4524 * _e4520), (_e4524 * _e4522), -(_e4519)) * (((0.32f * _e4510) * _e4512) / _e4508)) / vec3(_e4526))));
                    break;
                }
            }
            let _e4542 = phi_41971_;
            phi_41972_ = _e4542;
            if _e4498 {
                phi_41972_ = vec3<f32>(_e4542.x, _e4542.y, -(_e4542.z));
            }
            let _e4549 = phi_41972_;
            let _e4550 = global_12;
            let _e4551 = _e4550.xyz;
            if (dot(_e4551, _e4551) < 0.000000000001f) {
                let _e4556 = normalize((cross(_e1444, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_41977_ = _e1444;
                phi_41976_ = _e4556;
                phi_41975_ = cross(_e4556, _e1444);
            } else {
                let _e4558 = normalize(_e4551);
                let _e4561 = (_e1444 - (_e4558 * _e4549.x));
                let _e4562 = length(_e4561);
                let _e4563 = _e4549.yz;
                let _e4567 = (_e4563 / vec2(max(length(_e4563), 0.000001f)));
                if (_e4562 > 0.000001f) {
                    phi_41973_ = (_e4561 / vec3(_e4562));
                } else {
                    phi_41973_ = _e1444;
                }
                let _e4572 = phi_41973_;
                let _e4573 = cross(_e4558, _e4572);
                phi_41977_ = ((_e4572 * _e4567.y) + (_e4573 * _e4567.x));
                phi_41976_ = ((_e4572 * _e4567.x) - (_e4573 * _e4567.y));
                phi_41975_ = _e4558;
            }
            let _e4583 = phi_41977_;
            let _e4585 = phi_41976_;
            let _e4587 = phi_41975_;
            let _e4594 = global_24.member_6[2u];
            let _e4595 = (1.08f - _e4594);
            let _e4596 = (_e4491 < 1f);
            phi_15309_ = _e4596;
            if _e4596 {
                let _e4598 = local_85;
                phi_15309_ = (_e4598.z > _e4595);
            }
            let _e4602 = phi_15309_;
            if _e4602 {
                let _e4604 = refract(-(vec3<f32>(dot(_e1439, _e4587), dot(_e1439, _e4585), dot(_e1439, _e4583))), _e4549, 0.74850297f);
                phi_41981_ = _e4490;
                if (_e4604.z < -0.001f) {
                    let _e4608 = local_86;
                    let _e4614 = local_88;
                    phi_41981_ = (_e4608.xy + (_e4604.xy * ((_e4595 - _e4614.z) / _e4604.z)));
                }
                let _e4621 = phi_41981_;
                let _e4624 = length(_e4621);
                let _e4625 = smoothstep((_e4494 - 0.035f), (_e4494 + 0.015f), _e4624);
                let _e4627 = global_24.member_4;
                let _e4628 = _e4627.xyz;
                let _e4629 = (_e4624 / _e4494);
                let _e4633 = atan2(_e4621.y, (_e4621.x + 0.000000001f));
                let _e4636 = vec2<f32>(cos(_e4633), sin(_e4633));
                let _e4637 = (_e4636 * 26f);
                let _e4641 = vec3<f32>(_e4637.x, _e4637.y, (_e4629 * 2.2f));
                let _e4642 = floor(_e4641);
                let _e4643 = (_e4641 - _e4642);
                let _e4647 = ((_e4643 * _e4643) * (vec3<f32>(3f, 3f, 3f) - (_e4643 * 2f)));
                let _e4649 = bitcast<vec3<u32>>(vec3<i32>(_e4642));
                let _e4658 = ((((_e4649.x * 1597334677u) ^ (_e4649.y * 3812015801u)) ^ (_e4649.z * 2798796415u)) * 1597334677u);
                let _e4667 = bitcast<vec3<u32>>(vec3<i32>((_e4642 + vec3<f32>(1f, 0f, 0f))));
                let _e4676 = ((((_e4667.x * 1597334677u) ^ (_e4667.y * 3812015801u)) ^ (_e4667.z * 2798796415u)) * 1597334677u);
                let _e4687 = bitcast<vec3<u32>>(vec3<i32>((_e4642 + vec3<f32>(0f, 1f, 0f))));
                let _e4696 = ((((_e4687.x * 1597334677u) ^ (_e4687.y * 3812015801u)) ^ (_e4687.z * 2798796415u)) * 1597334677u);
                let _e4705 = bitcast<vec3<u32>>(vec3<i32>((_e4642 + vec3<f32>(1f, 1f, 0f))));
                let _e4714 = ((((_e4705.x * 1597334677u) ^ (_e4705.y * 3812015801u)) ^ (_e4705.z * 2798796415u)) * 1597334677u);
                let _e4726 = bitcast<vec3<u32>>(vec3<i32>((_e4642 + vec3<f32>(0f, 0f, 1f))));
                let _e4735 = ((((_e4726.x * 1597334677u) ^ (_e4726.y * 3812015801u)) ^ (_e4726.z * 2798796415u)) * 1597334677u);
                let _e4744 = bitcast<vec3<u32>>(vec3<i32>((_e4642 + vec3<f32>(1f, 0f, 1f))));
                let _e4753 = ((((_e4744.x * 1597334677u) ^ (_e4744.y * 3812015801u)) ^ (_e4744.z * 2798796415u)) * 1597334677u);
                let _e4763 = bitcast<vec3<u32>>(vec3<i32>((_e4642 + vec3<f32>(0f, 1f, 1f))));
                let _e4772 = ((((_e4763.x * 1597334677u) ^ (_e4763.y * 3812015801u)) ^ (_e4763.z * 2798796415u)) * 1597334677u);
                let _e4781 = bitcast<vec3<u32>>(vec3<i32>((_e4642 + vec3<f32>(1f, 1f, 1f))));
                let _e4790 = ((((_e4781.x * 1597334677u) ^ (_e4781.y * 3812015801u)) ^ (_e4781.z * 2798796415u)) * 1597334677u);
                let _e4802 = (_e4636 * 61f);
                let _e4807 = vec3<f32>(_e4802.x, _e4802.y, ((_e4629 * 4f) + 7f));
                let _e4808 = floor(_e4807);
                let _e4809 = (_e4807 - _e4808);
                let _e4813 = ((_e4809 * _e4809) * (vec3<f32>(3f, 3f, 3f) - (_e4809 * 2f)));
                let _e4815 = bitcast<vec3<u32>>(vec3<i32>(_e4808));
                let _e4824 = ((((_e4815.x * 1597334677u) ^ (_e4815.y * 3812015801u)) ^ (_e4815.z * 2798796415u)) * 1597334677u);
                let _e4833 = bitcast<vec3<u32>>(vec3<i32>((_e4808 + vec3<f32>(1f, 0f, 0f))));
                let _e4842 = ((((_e4833.x * 1597334677u) ^ (_e4833.y * 3812015801u)) ^ (_e4833.z * 2798796415u)) * 1597334677u);
                let _e4853 = bitcast<vec3<u32>>(vec3<i32>((_e4808 + vec3<f32>(0f, 1f, 0f))));
                let _e4862 = ((((_e4853.x * 1597334677u) ^ (_e4853.y * 3812015801u)) ^ (_e4853.z * 2798796415u)) * 1597334677u);
                let _e4871 = bitcast<vec3<u32>>(vec3<i32>((_e4808 + vec3<f32>(1f, 1f, 0f))));
                let _e4880 = ((((_e4871.x * 1597334677u) ^ (_e4871.y * 3812015801u)) ^ (_e4871.z * 2798796415u)) * 1597334677u);
                let _e4892 = bitcast<vec3<u32>>(vec3<i32>((_e4808 + vec3<f32>(0f, 0f, 1f))));
                let _e4901 = ((((_e4892.x * 1597334677u) ^ (_e4892.y * 3812015801u)) ^ (_e4892.z * 2798796415u)) * 1597334677u);
                let _e4910 = bitcast<vec3<u32>>(vec3<i32>((_e4808 + vec3<f32>(1f, 0f, 1f))));
                let _e4919 = ((((_e4910.x * 1597334677u) ^ (_e4910.y * 3812015801u)) ^ (_e4910.z * 2798796415u)) * 1597334677u);
                let _e4929 = bitcast<vec3<u32>>(vec3<i32>((_e4808 + vec3<f32>(0f, 1f, 1f))));
                let _e4938 = ((((_e4929.x * 1597334677u) ^ (_e4929.y * 3812015801u)) ^ (_e4929.z * 2798796415u)) * 1597334677u);
                let _e4947 = bitcast<vec3<u32>>(vec3<i32>((_e4808 + vec3<f32>(1f, 1f, 1f))));
                let _e4956 = ((((_e4947.x * 1597334677u) ^ (_e4947.y * 3812015801u)) ^ (_e4947.z * 2798796415u)) * 1597334677u);
                let _e4969 = (_e4636 * 9f);
                let _e4974 = vec3<f32>(_e4969.x, _e4969.y, ((_e4629 * 7f) + 3f));
                let _e4975 = floor(_e4974);
                let _e4976 = (_e4974 - _e4975);
                let _e4980 = ((_e4976 * _e4976) * (vec3<f32>(3f, 3f, 3f) - (_e4976 * 2f)));
                let _e4982 = bitcast<vec3<u32>>(vec3<i32>(_e4975));
                let _e4991 = ((((_e4982.x * 1597334677u) ^ (_e4982.y * 3812015801u)) ^ (_e4982.z * 2798796415u)) * 1597334677u);
                let _e5000 = bitcast<vec3<u32>>(vec3<i32>((_e4975 + vec3<f32>(1f, 0f, 0f))));
                let _e5009 = ((((_e5000.x * 1597334677u) ^ (_e5000.y * 3812015801u)) ^ (_e5000.z * 2798796415u)) * 1597334677u);
                let _e5020 = bitcast<vec3<u32>>(vec3<i32>((_e4975 + vec3<f32>(0f, 1f, 0f))));
                let _e5029 = ((((_e5020.x * 1597334677u) ^ (_e5020.y * 3812015801u)) ^ (_e5020.z * 2798796415u)) * 1597334677u);
                let _e5038 = bitcast<vec3<u32>>(vec3<i32>((_e4975 + vec3<f32>(1f, 1f, 0f))));
                let _e5047 = ((((_e5038.x * 1597334677u) ^ (_e5038.y * 3812015801u)) ^ (_e5038.z * 2798796415u)) * 1597334677u);
                let _e5059 = bitcast<vec3<u32>>(vec3<i32>((_e4975 + vec3<f32>(0f, 0f, 1f))));
                let _e5068 = ((((_e5059.x * 1597334677u) ^ (_e5059.y * 3812015801u)) ^ (_e5059.z * 2798796415u)) * 1597334677u);
                let _e5077 = bitcast<vec3<u32>>(vec3<i32>((_e4975 + vec3<f32>(1f, 0f, 1f))));
                let _e5086 = ((((_e5077.x * 1597334677u) ^ (_e5077.y * 3812015801u)) ^ (_e5077.z * 2798796415u)) * 1597334677u);
                let _e5096 = bitcast<vec3<u32>>(vec3<i32>((_e4975 + vec3<f32>(0f, 1f, 1f))));
                let _e5105 = ((((_e5096.x * 1597334677u) ^ (_e5096.y * 3812015801u)) ^ (_e5096.z * 2798796415u)) * 1597334677u);
                let _e5114 = bitcast<vec3<u32>>(vec3<i32>((_e4975 + vec3<f32>(1f, 1f, 1f))));
                let _e5123 = ((((_e5114.x * 1597334677u) ^ (_e5114.y * 3812015801u)) ^ (_e5114.z * 2798796415u)) * 1597334677u);
                let _e5153 = global_24.member_6[0u];
                let _e5165 = global_24.member_5;
                let _e5173 = (_e4490 / vec2(max(_e4491, 0.0001f)));
                let _e5174 = (_e5173 * 6f);
                let _e5179 = vec3<f32>(_e5174.x, _e5174.y, ((_e4491 * 2.2f) + 1.7f));
                let _e5180 = floor(_e5179);
                let _e5181 = (_e5179 - _e5180);
                let _e5185 = ((_e5181 * _e5181) * (vec3<f32>(3f, 3f, 3f) - (_e5181 * 2f)));
                let _e5187 = bitcast<vec3<u32>>(vec3<i32>(_e5180));
                let _e5196 = ((((_e5187.x * 1597334677u) ^ (_e5187.y * 3812015801u)) ^ (_e5187.z * 2798796415u)) * 1597334677u);
                let _e5205 = bitcast<vec3<u32>>(vec3<i32>((_e5180 + vec3<f32>(1f, 0f, 0f))));
                let _e5214 = ((((_e5205.x * 1597334677u) ^ (_e5205.y * 3812015801u)) ^ (_e5205.z * 2798796415u)) * 1597334677u);
                let _e5225 = bitcast<vec3<u32>>(vec3<i32>((_e5180 + vec3<f32>(0f, 1f, 0f))));
                let _e5234 = ((((_e5225.x * 1597334677u) ^ (_e5225.y * 3812015801u)) ^ (_e5225.z * 2798796415u)) * 1597334677u);
                let _e5243 = bitcast<vec3<u32>>(vec3<i32>((_e5180 + vec3<f32>(1f, 1f, 0f))));
                let _e5252 = ((((_e5243.x * 1597334677u) ^ (_e5243.y * 3812015801u)) ^ (_e5243.z * 2798796415u)) * 1597334677u);
                let _e5264 = bitcast<vec3<u32>>(vec3<i32>((_e5180 + vec3<f32>(0f, 0f, 1f))));
                let _e5273 = ((((_e5264.x * 1597334677u) ^ (_e5264.y * 3812015801u)) ^ (_e5264.z * 2798796415u)) * 1597334677u);
                let _e5282 = bitcast<vec3<u32>>(vec3<i32>((_e5180 + vec3<f32>(1f, 0f, 1f))));
                let _e5291 = ((((_e5282.x * 1597334677u) ^ (_e5282.y * 3812015801u)) ^ (_e5282.z * 2798796415u)) * 1597334677u);
                let _e5301 = bitcast<vec3<u32>>(vec3<i32>((_e5180 + vec3<f32>(0f, 1f, 1f))));
                let _e5310 = ((((_e5301.x * 1597334677u) ^ (_e5301.y * 3812015801u)) ^ (_e5301.z * 2798796415u)) * 1597334677u);
                let _e5319 = bitcast<vec3<u32>>(vec3<i32>((_e5180 + vec3<f32>(1f, 1f, 1f))));
                let _e5328 = ((((_e5319.x * 1597334677u) ^ (_e5319.y * 3812015801u)) ^ (_e5319.z * 2798796415u)) * 1597334677u);
                let _e5339 = (_e5173 * 15f);
                let _e5344 = vec3<f32>(_e5339.x, _e5339.y, ((_e4491 * 5f) + 9.3f));
                let _e5345 = floor(_e5344);
                let _e5346 = (_e5344 - _e5345);
                let _e5350 = ((_e5346 * _e5346) * (vec3<f32>(3f, 3f, 3f) - (_e5346 * 2f)));
                let _e5352 = bitcast<vec3<u32>>(vec3<i32>(_e5345));
                let _e5361 = ((((_e5352.x * 1597334677u) ^ (_e5352.y * 3812015801u)) ^ (_e5352.z * 2798796415u)) * 1597334677u);
                let _e5370 = bitcast<vec3<u32>>(vec3<i32>((_e5345 + vec3<f32>(1f, 0f, 0f))));
                let _e5379 = ((((_e5370.x * 1597334677u) ^ (_e5370.y * 3812015801u)) ^ (_e5370.z * 2798796415u)) * 1597334677u);
                let _e5390 = bitcast<vec3<u32>>(vec3<i32>((_e5345 + vec3<f32>(0f, 1f, 0f))));
                let _e5399 = ((((_e5390.x * 1597334677u) ^ (_e5390.y * 3812015801u)) ^ (_e5390.z * 2798796415u)) * 1597334677u);
                let _e5408 = bitcast<vec3<u32>>(vec3<i32>((_e5345 + vec3<f32>(1f, 1f, 0f))));
                let _e5417 = ((((_e5408.x * 1597334677u) ^ (_e5408.y * 3812015801u)) ^ (_e5408.z * 2798796415u)) * 1597334677u);
                let _e5429 = bitcast<vec3<u32>>(vec3<i32>((_e5345 + vec3<f32>(0f, 0f, 1f))));
                let _e5438 = ((((_e5429.x * 1597334677u) ^ (_e5429.y * 3812015801u)) ^ (_e5429.z * 2798796415u)) * 1597334677u);
                let _e5447 = bitcast<vec3<u32>>(vec3<i32>((_e5345 + vec3<f32>(1f, 0f, 1f))));
                let _e5456 = ((((_e5447.x * 1597334677u) ^ (_e5447.y * 3812015801u)) ^ (_e5447.z * 2798796415u)) * 1597334677u);
                let _e5466 = bitcast<vec3<u32>>(vec3<i32>((_e5345 + vec3<f32>(0f, 1f, 1f))));
                let _e5475 = ((((_e5466.x * 1597334677u) ^ (_e5466.y * 3812015801u)) ^ (_e5466.z * 2798796415u)) * 1597334677u);
                let _e5484 = bitcast<vec3<u32>>(vec3<i32>((_e5345 + vec3<f32>(1f, 1f, 1f))));
                let _e5493 = ((((_e5484.x * 1597334677u) ^ (_e5484.y * 3812015801u)) ^ (_e5484.z * 2798796415u)) * 1597334677u);
                let _e5523 = global_24.member_6[1u];
                phi_41988_ = _e4625;
                phi_41986_ = (1f - _e4625);
                phi_41982_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e4628 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e4658 ^ (_e4658 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4676 ^ (_e4676 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4647.x), mix((f32(((_e4696 ^ (_e4696 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4714 ^ (_e4714 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4647.x), _e4647.y), mix(mix((f32(((_e4735 ^ (_e4735 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4753 ^ (_e4753 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4647.x), mix((f32(((_e4772 ^ (_e4772 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4790 ^ (_e4790 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4647.x), _e4647.y), _e4647.z) * 0.65f) + (mix(mix(mix((f32(((_e4824 ^ (_e4824 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4842 ^ (_e4842 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4813.x), mix((f32(((_e4862 ^ (_e4862 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4880 ^ (_e4880 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4813.x), _e4813.y), mix(mix((f32(((_e4901 ^ (_e4901 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4919 ^ (_e4919 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4813.x), mix((f32(((_e4938 ^ (_e4938 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4956 ^ (_e4956 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4813.x), _e4813.y), _e4813.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e4991 ^ (_e4991 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5009 ^ (_e5009 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4980.x), mix((f32(((_e5029 ^ (_e5029 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5047 ^ (_e5047 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4980.x), _e4980.y), mix(mix((f32(((_e5068 ^ (_e5068 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5086 ^ (_e5086 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4980.x), mix((f32(((_e5105 ^ (_e5105 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5123 ^ (_e5123 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4980.x), _e4980.y), _e4980.z)))), ((_e4628 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e4629 - (_e4497 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e5153 * 0.85f) * smoothstep(0.72f, 1f, _e4629)))), vec3(smoothstep((_e4497 - 0.025f), (_e4497 + 0.025f), _e4629))), (mix((_e5165.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e4491)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e5196 ^ (_e5196 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5214 ^ (_e5214 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5185.x), mix((f32(((_e5234 ^ (_e5234 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5252 ^ (_e5252 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5185.x), _e5185.y), mix(mix((f32(((_e5273 ^ (_e5273 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5291 ^ (_e5291 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5185.x), mix((f32(((_e5310 ^ (_e5310 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5328 ^ (_e5328 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5185.x), _e5185.y), _e5185.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e5361 ^ (_e5361 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5379 ^ (_e5379 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5350.x), mix((f32(((_e5399 ^ (_e5399 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5417 ^ (_e5417 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5350.x), _e5350.y), mix(mix((f32(((_e5438 ^ (_e5438 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5456 ^ (_e5456 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5350.x), mix((f32(((_e5475 ^ (_e5475 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5493 ^ (_e5493 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5350.x), _e5350.y), _e5350.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e4491))) * smoothstep((_e4494 + 0.08f), 0.95f, _e4491)) * _e5523) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e5153))), vec3(_e4625));
            } else {
                let _e5536 = global_24.member_5;
                let _e5544 = (_e4490 / vec2(max(_e4491, 0.0001f)));
                let _e5545 = (_e5544 * 6f);
                let _e5550 = vec3<f32>(_e5545.x, _e5545.y, ((_e4491 * 2.2f) + 1.7f));
                let _e5551 = floor(_e5550);
                let _e5552 = (_e5550 - _e5551);
                let _e5556 = ((_e5552 * _e5552) * (vec3<f32>(3f, 3f, 3f) - (_e5552 * 2f)));
                let _e5558 = bitcast<vec3<u32>>(vec3<i32>(_e5551));
                let _e5567 = ((((_e5558.x * 1597334677u) ^ (_e5558.y * 3812015801u)) ^ (_e5558.z * 2798796415u)) * 1597334677u);
                let _e5576 = bitcast<vec3<u32>>(vec3<i32>((_e5551 + vec3<f32>(1f, 0f, 0f))));
                let _e5585 = ((((_e5576.x * 1597334677u) ^ (_e5576.y * 3812015801u)) ^ (_e5576.z * 2798796415u)) * 1597334677u);
                let _e5596 = bitcast<vec3<u32>>(vec3<i32>((_e5551 + vec3<f32>(0f, 1f, 0f))));
                let _e5605 = ((((_e5596.x * 1597334677u) ^ (_e5596.y * 3812015801u)) ^ (_e5596.z * 2798796415u)) * 1597334677u);
                let _e5614 = bitcast<vec3<u32>>(vec3<i32>((_e5551 + vec3<f32>(1f, 1f, 0f))));
                let _e5623 = ((((_e5614.x * 1597334677u) ^ (_e5614.y * 3812015801u)) ^ (_e5614.z * 2798796415u)) * 1597334677u);
                let _e5635 = bitcast<vec3<u32>>(vec3<i32>((_e5551 + vec3<f32>(0f, 0f, 1f))));
                let _e5644 = ((((_e5635.x * 1597334677u) ^ (_e5635.y * 3812015801u)) ^ (_e5635.z * 2798796415u)) * 1597334677u);
                let _e5653 = bitcast<vec3<u32>>(vec3<i32>((_e5551 + vec3<f32>(1f, 0f, 1f))));
                let _e5662 = ((((_e5653.x * 1597334677u) ^ (_e5653.y * 3812015801u)) ^ (_e5653.z * 2798796415u)) * 1597334677u);
                let _e5672 = bitcast<vec3<u32>>(vec3<i32>((_e5551 + vec3<f32>(0f, 1f, 1f))));
                let _e5681 = ((((_e5672.x * 1597334677u) ^ (_e5672.y * 3812015801u)) ^ (_e5672.z * 2798796415u)) * 1597334677u);
                let _e5690 = bitcast<vec3<u32>>(vec3<i32>((_e5551 + vec3<f32>(1f, 1f, 1f))));
                let _e5699 = ((((_e5690.x * 1597334677u) ^ (_e5690.y * 3812015801u)) ^ (_e5690.z * 2798796415u)) * 1597334677u);
                let _e5710 = (_e5544 * 15f);
                let _e5715 = vec3<f32>(_e5710.x, _e5710.y, ((_e4491 * 5f) + 9.3f));
                let _e5716 = floor(_e5715);
                let _e5717 = (_e5715 - _e5716);
                let _e5721 = ((_e5717 * _e5717) * (vec3<f32>(3f, 3f, 3f) - (_e5717 * 2f)));
                let _e5723 = bitcast<vec3<u32>>(vec3<i32>(_e5716));
                let _e5732 = ((((_e5723.x * 1597334677u) ^ (_e5723.y * 3812015801u)) ^ (_e5723.z * 2798796415u)) * 1597334677u);
                let _e5741 = bitcast<vec3<u32>>(vec3<i32>((_e5716 + vec3<f32>(1f, 0f, 0f))));
                let _e5750 = ((((_e5741.x * 1597334677u) ^ (_e5741.y * 3812015801u)) ^ (_e5741.z * 2798796415u)) * 1597334677u);
                let _e5761 = bitcast<vec3<u32>>(vec3<i32>((_e5716 + vec3<f32>(0f, 1f, 0f))));
                let _e5770 = ((((_e5761.x * 1597334677u) ^ (_e5761.y * 3812015801u)) ^ (_e5761.z * 2798796415u)) * 1597334677u);
                let _e5779 = bitcast<vec3<u32>>(vec3<i32>((_e5716 + vec3<f32>(1f, 1f, 0f))));
                let _e5788 = ((((_e5779.x * 1597334677u) ^ (_e5779.y * 3812015801u)) ^ (_e5779.z * 2798796415u)) * 1597334677u);
                let _e5800 = bitcast<vec3<u32>>(vec3<i32>((_e5716 + vec3<f32>(0f, 0f, 1f))));
                let _e5809 = ((((_e5800.x * 1597334677u) ^ (_e5800.y * 3812015801u)) ^ (_e5800.z * 2798796415u)) * 1597334677u);
                let _e5818 = bitcast<vec3<u32>>(vec3<i32>((_e5716 + vec3<f32>(1f, 0f, 1f))));
                let _e5827 = ((((_e5818.x * 1597334677u) ^ (_e5818.y * 3812015801u)) ^ (_e5818.z * 2798796415u)) * 1597334677u);
                let _e5837 = bitcast<vec3<u32>>(vec3<i32>((_e5716 + vec3<f32>(0f, 1f, 1f))));
                let _e5846 = ((((_e5837.x * 1597334677u) ^ (_e5837.y * 3812015801u)) ^ (_e5837.z * 2798796415u)) * 1597334677u);
                let _e5855 = bitcast<vec3<u32>>(vec3<i32>((_e5716 + vec3<f32>(1f, 1f, 1f))));
                let _e5864 = ((((_e5855.x * 1597334677u) ^ (_e5855.y * 3812015801u)) ^ (_e5855.z * 2798796415u)) * 1597334677u);
                let _e5894 = global_24.member_6[1u];
                let _e5902 = global_24.member_6[0u];
                phi_41988_ = 1f;
                phi_41986_ = 0f;
                phi_41982_ = (mix((_e5536.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e4491)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e5567 ^ (_e5567 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5585 ^ (_e5585 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5556.x), mix((f32(((_e5605 ^ (_e5605 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5623 ^ (_e5623 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5556.x), _e5556.y), mix(mix((f32(((_e5644 ^ (_e5644 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5662 ^ (_e5662 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5556.x), mix((f32(((_e5681 ^ (_e5681 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5699 ^ (_e5699 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5556.x), _e5556.y), _e5556.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e5732 ^ (_e5732 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5750 ^ (_e5750 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5721.x), mix((f32(((_e5770 ^ (_e5770 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5788 ^ (_e5788 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5721.x), _e5721.y), mix(mix((f32(((_e5809 ^ (_e5809 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5827 ^ (_e5827 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5721.x), mix((f32(((_e5846 ^ (_e5846 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5864 ^ (_e5864 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5721.x), _e5721.y), _e5721.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e4491))) * smoothstep((_e4494 + 0.08f), 0.95f, _e4491)) * _e5894) * 1.4f), 0f, 0.8f))) * (1f - ((_e5902 * 0.35f) * (1f - smoothstep(_e4494, (_e4494 + 0.07f), _e4491)))));
            }
            let _e5911 = phi_41988_;
            let _e5913 = phi_41986_;
            let _e5915 = phi_41982_;
            let _e5932 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e4490.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e4490.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e4490.y))))), 0.2f, _e4498);
            let _e5933 = mix(1f, _e5932, 0.6f);
            let _e5934 = dot(_e1444, _e1433);
            let _e5951 = mix(_e1444, _e4583, vec3(_e5913));
            let _e5953 = reflect(-(_e1439), _e1444);
            let _e5956 = global.member_29[0u];
            let _e5957 = (_e5956 > 0.5f);
            if _e5957 {
                let _e5959 = global.member_29;
                let _e5966 = ((_e5959.z * _e5951.x) - (_e5959.w * _e5951.z));
                let _e5970 = ((_e5959.w * _e5951.x) + (_e5959.z * _e5951.z));
                let _e5974 = (1.092548f * _e5966);
                local_36 = array<f32, 9>(0.282095f, (0.488603f * _e5951.y), (0.488603f * _e5970), (0.488603f * _e5966), (_e5974 * _e5951.y), ((1.092548f * _e5951.y) * _e5970), (0.315392f * (((3f * _e5970) * _e5970) - 1f)), (_e5974 * _e5970), (0.546274f * ((_e5966 * _e5966) - (_e5951.y * _e5951.y))));
                phi_41991_ = vec3<f32>(0f, 0f, 0f);
                phi_41990_ = 0i;
                loop {
                    let _e5989 = phi_41991_;
                    let _e5991 = phi_41990_;
                    local_89 = _e5989;
                    if (_e5991 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5995 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e5991, 0i)), 0i);
                        let _e5998 = local_36[_e5991];
                        phi_41991_ = (_e5989 + (_e5995.xyz * _e5998));
                        phi_41990_ = (_e5991 + 1i);
                    }
                }
                let _e6003 = local_89;
                let _e6007 = global.member_29[1u];
                let _e6025 = vec2<f32>(((atan2(((_e5959.z * _e5953.x) - (_e5959.w * _e5953.z)), -(((_e5959.w * _e5953.x) + (_e5959.z * _e5953.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5953.y, -1f, 1f)) * 0.31830987f));
                let _e6027 = ((_e6025 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e6028 = floor(_e6027);
                let _e6029 = (_e6027 - _e6028);
                let _e6031 = i32(_e6028.x);
                let _e6033 = i32(_e6028.y);
                phi_41992_ = _e6031;
                if (_e6031 < 0i) {
                    phi_41992_ = (_e6031 + 512i);
                }
                let _e6037 = phi_41992_;
                phi_41993_ = _e6037;
                if (_e6037 >= 512i) {
                    phi_41993_ = (_e6037 - 512i);
                }
                let _e6041 = phi_41993_;
                let _e6042 = (_e6041 + 1i);
                let _e6044 = select(_e6042, 0i, (_e6042 == 512i));
                let _e6046 = min((_e6033 + 1i), 255i);
                let _e6047 = max(_e6033, 0i);
                let _e6049 = textureLoad(global_6, vec2<i32>(_e6041, _e6047), 0i);
                let _e6052 = textureLoad(global_6, vec2<i32>(_e6044, _e6047), 0i);
                let _e6055 = textureLoad(global_6, vec2<i32>(_e6041, _e6046), 0i);
                let _e6058 = textureLoad(global_6, vec2<i32>(_e6044, _e6046), 0i);
                let _e6061 = vec3(_e6029.x);
                let _e6068 = ((_e6025 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e6069 = floor(_e6068);
                let _e6070 = (_e6068 - _e6069);
                let _e6072 = i32(_e6069.x);
                let _e6074 = i32(_e6069.y);
                phi_41999_ = _e6072;
                if (_e6072 < 0i) {
                    phi_41999_ = (_e6072 + 256i);
                }
                let _e6078 = phi_41999_;
                phi_42000_ = _e6078;
                if (_e6078 >= 256i) {
                    phi_42000_ = (_e6078 - 256i);
                }
                let _e6082 = phi_42000_;
                let _e6083 = (_e6082 + 1i);
                let _e6085 = select(_e6083, 0i, (_e6083 == 256i));
                let _e6087 = min((_e6074 + 1i), 127i);
                let _e6088 = max(_e6074, 0i);
                let _e6091 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e6082, _e6088)), 0i);
                let _e6095 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e6085, _e6088)), 0i);
                let _e6099 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e6082, _e6087)), 0i);
                let _e6103 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e6085, _e6087)), 0i);
                let _e6106 = vec3(_e6070.x);
                phi_42016_ = (mix(mix(mix(_e6049.xyz, _e6052.xyz, _e6061), mix(_e6055.xyz, _e6058.xyz, _e6061), vec3(_e6029.y)), mix(mix(_e6091.xyz, _e6095.xyz, _e6106), mix(_e6099.xyz, _e6103.xyz, _e6106), vec3(_e6070.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e6007);
                phi_42006_ = (max(_e6003, vec3<f32>(0f, 0f, 0f)) * _e6007);
            } else {
                let _e6115 = global.member_9;
                let _e6116 = _e6115.xyz;
                let _e6118 = global.member_8;
                let _e6119 = _e6118.xyz;
                let _e6127 = global.member_8[3u];
                let _e6128 = (mix(_e6116, _e6119, vec3(((_e5951.y * 0.5f) + 0.5f))) * _e6127);
                phi_42016_ = mix((mix(_e6116, _e6119, vec3(((_e5953.y * 0.5f) + 0.5f))) * _e6127), _e6128, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_42006_ = _e6128;
            }
            let _e6137 = phi_42016_;
            let _e6139 = phi_42006_;
            let _e6142 = global.member_34[1u];
            phi_42107_ = _e6139;
            if (_e6142 > 0.5f) {
                let _e6147 = global.member_34[0u];
                phi_42014_ = _e6139;
                phi_42013_ = 0i;
                loop {
                    let _e6150 = phi_42014_;
                    let _e6152 = phi_42013_;
                    local_146 = _e6150;
                    if (_e6152 < i32(_e6142)) {
                        let _e6155 = (8i * (i32(_e6147) + _e6152));
                        let _e6159 = global_5.member[(_e6155 + 3i)];
                        let _e6160 = bitcast<vec4<f32>>(_e6159);
                        let _e6163 = global_5.member[_e6155];
                        let _e6164 = bitcast<vec4<f32>>(_e6163);
                        let _e6168 = global_5.member[(_e6155 + 1i)];
                        let _e6169 = bitcast<vec4<f32>>(_e6168);
                        let _e6173 = global_5.member[(_e6155 + 2i)];
                        let _e6174 = bitcast<vec4<f32>>(_e6173);
                        let _e6175 = _e6164.xyz;
                        let _e6179 = _e6169.xyz;
                        let _e6183 = _e6174.xyz;
                        let _e6187 = vec3<f32>((dot(_e6175, _e1437) + _e6164.w), (dot(_e6179, _e1437) + _e6169.w), (dot(_e6183, _e1437) + _e6174.w));
                        let _e6188 = _e6160.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6192 = (_e6188 - abs(_e6187));
                                let _e6197 = min(_e6192.x, min(_e6192.y, _e6192.z));
                                if (_e6197 <= 0f) {
                                    phi_42298_ = 0f;
                                    break;
                                }
                                if (_e6160.w <= 0f) {
                                    phi_42298_ = 1f;
                                    break;
                                }
                                let _e6201 = min((_e6197 / _e6160.w), 1f);
                                phi_42298_ = ((_e6201 * _e6201) * (3f - (2f * _e6201)));
                                break;
                            }
                        }
                        let _e6207 = phi_42298_;
                        if (_e6207 <= 0f) {
                            phi_43564_ = _e6150;
                            continue;
                        }
                        let _e6212 = global_5.member[(_e6155 + 4i)];
                        let _e6214 = bitcast<vec4<f32>>(_e6212).xyz;
                        let _e6218 = global_5.member[(_e6155 + 5i)];
                        let _e6219 = bitcast<vec4<f32>>(_e6218);
                        let _e6224 = global_5.member[(_e6155 + 6i)][0u];
                        let _e6225 = bitcast<i32>(_e6224);
                        let _e6226 = dot(_e6175, _e5951);
                        let _e6227 = dot(_e6179, _e5951);
                        let _e6228 = dot(_e6183, _e5951);
                        let _e6229 = vec3<f32>(_e6226, _e6227, _e6228);
                        let _e6235 = ((_e1437 + (_e5951 * _e6219.x)) + (_e1439 * _e6219.y));
                        let _e6250 = clamp(((((vec3<f32>((dot(_e6175, _e6235) + _e6164.w), (dot(_e6179, _e6235) + _e6169.w), (dot(_e6183, _e6235) + _e6174.w)) + _e6188) / max((_e6188 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e6214) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e6214 - vec3<f32>(1f, 1f, 1f)));
                        let _e6251 = vec3<i32>(_e6214);
                        let _e6255 = min(vec3<i32>(_e6250), max((_e6251 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e6257 = (_e6250 - vec3<f32>(_e6255));
                        let _e6258 = (0.488603f * _e6227);
                        let _e6259 = (0.488603f * _e6228);
                        let _e6260 = (0.488603f * _e6226);
                        let _e6261 = (1.092548f * _e6226);
                        let _e6262 = (_e6261 * _e6227);
                        let _e6264 = ((1.092548f * _e6227) * _e6228);
                        let _e6268 = (0.315392f * (((3f * _e6228) * _e6228) - 1f));
                        let _e6269 = (_e6261 * _e6228);
                        let _e6273 = (0.546274f * ((_e6226 * _e6226) - (_e6227 * _e6227)));
                        let _e6274 = (_e6251 - vec3<i32>(1i, 1i, 1i));
                        let _e6275 = min(_e6255, _e6274);
                        let _e6286 = (_e6225 + ((_e6275.x + (_e6251.x * (_e6275.y + (_e6251.y * _e6275.z)))) * 4i));
                        let _e6287 = (vec3<f32>(1f, 1f, 1f) - _e6257);
                        let _e6294 = ((((((vec3<f32>(_e6275) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6214) * _e6188) * 2f) - _e6188) - _e6187);
                        let _e6300 = (dot((_e6294 * inverseSqrt(max(dot(_e6294, _e6294), 0.0000000001f))), _e6229) + 1f);
                        let _e6303 = (_e6287.x * _e6287.y);
                        let _e6310 = (_e6286 + 3i);
                        let _e6314 = global_5.member[_e6310][1u];
                        let _e6319 = (((_e6303 * _e6287.z) * ((0.25f * (_e6300 * _e6300)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6314).y > 0.5f)));
                        let _e6322 = global_5.member[_e6286];
                        let _e6326 = global_5.member[(_e6286 + 1i)];
                        let _e6330 = global_5.member[(_e6286 + 2i)];
                        let _e6333 = global_5.member[_e6310];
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
                        let _e6415 = ((((((((((vec3<f32>(_e6335.x, _e6335.y, _e6337.x) * 0.282095f) + (vec3<f32>(_e6337.y, _e6339.x, _e6339.y) * _e6258)) + (vec3<f32>(_e6341.x, _e6341.y, _e6343.x) * _e6259)) + (vec3<f32>(_e6343.y, _e6345.x, _e6345.y) * _e6260)) + (vec3<f32>(_e6347.x, _e6347.y, _e6349.x) * _e6262)) + (vec3<f32>(_e6349.y, _e6351.x, _e6351.y) * _e6264)) + (vec3<f32>(_e6353.x, _e6353.y, _e6355.x) * _e6268)) + (vec3<f32>(_e6355.y, _e6357.x, _e6357.y) * _e6269)) + (vec3<f32>(_e6359.x, _e6359.y, unpack2x16float(_e6333.y).x) * _e6273)) * _e6319);
                        let _e6421 = min((_e6255 + vec3<i32>(1i, 0i, 0i)), _e6274);
                        let _e6430 = (_e6225 + ((_e6421.x + (_e6251.x * (_e6421.y + (_e6251.y * _e6421.z)))) * 4i));
                        let _e6437 = ((((((vec3<f32>(_e6421) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6214) * _e6188) * 2f) - _e6188) - _e6187);
                        let _e6443 = (dot((_e6437 * inverseSqrt(max(dot(_e6437, _e6437), 0.0000000001f))), _e6229) + 1f);
                        let _e6445 = (_e6257.x * _e6287.y);
                        let _e6451 = (_e6430 + 3i);
                        let _e6455 = global_5.member[_e6451][1u];
                        let _e6460 = (((_e6445 * _e6287.z) * ((0.25f * (_e6443 * _e6443)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6455).y > 0.5f)));
                        let _e6463 = global_5.member[_e6430];
                        let _e6467 = global_5.member[(_e6430 + 1i)];
                        let _e6471 = global_5.member[(_e6430 + 2i)];
                        let _e6474 = global_5.member[_e6451];
                        let _e6476 = unpack2x16float(_e6463.x);
                        let _e6478 = unpack2x16float(_e6463.y);
                        let _e6480 = unpack2x16float(_e6463.z);
                        let _e6482 = unpack2x16float(_e6463.w);
                        let _e6484 = unpack2x16float(_e6467.x);
                        let _e6486 = unpack2x16float(_e6467.y);
                        let _e6488 = unpack2x16float(_e6467.z);
                        let _e6490 = unpack2x16float(_e6467.w);
                        let _e6492 = unpack2x16float(_e6471.x);
                        let _e6494 = unpack2x16float(_e6471.y);
                        let _e6496 = unpack2x16float(_e6471.z);
                        let _e6498 = unpack2x16float(_e6471.w);
                        let _e6500 = unpack2x16float(_e6474.x);
                        let _e6556 = ((((((((((vec3<f32>(_e6476.x, _e6476.y, _e6478.x) * 0.282095f) + (vec3<f32>(_e6478.y, _e6480.x, _e6480.y) * _e6258)) + (vec3<f32>(_e6482.x, _e6482.y, _e6484.x) * _e6259)) + (vec3<f32>(_e6484.y, _e6486.x, _e6486.y) * _e6260)) + (vec3<f32>(_e6488.x, _e6488.y, _e6490.x) * _e6262)) + (vec3<f32>(_e6490.y, _e6492.x, _e6492.y) * _e6264)) + (vec3<f32>(_e6494.x, _e6494.y, _e6496.x) * _e6268)) + (vec3<f32>(_e6496.y, _e6498.x, _e6498.y) * _e6269)) + (vec3<f32>(_e6500.x, _e6500.y, unpack2x16float(_e6474.y).x) * _e6273)) * _e6460);
                        let _e6563 = min((_e6255 + vec3<i32>(0i, 1i, 0i)), _e6274);
                        let _e6572 = (_e6225 + ((_e6563.x + (_e6251.x * (_e6563.y + (_e6251.y * _e6563.z)))) * 4i));
                        let _e6579 = ((((((vec3<f32>(_e6563) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6214) * _e6188) * 2f) - _e6188) - _e6187);
                        let _e6585 = (dot((_e6579 * inverseSqrt(max(dot(_e6579, _e6579), 0.0000000001f))), _e6229) + 1f);
                        let _e6587 = (_e6287.x * _e6257.y);
                        let _e6593 = (_e6572 + 3i);
                        let _e6597 = global_5.member[_e6593][1u];
                        let _e6602 = (((_e6587 * _e6287.z) * ((0.25f * (_e6585 * _e6585)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6597).y > 0.5f)));
                        let _e6605 = global_5.member[_e6572];
                        let _e6609 = global_5.member[(_e6572 + 1i)];
                        let _e6613 = global_5.member[(_e6572 + 2i)];
                        let _e6616 = global_5.member[_e6593];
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
                        let _e6698 = ((((((((((vec3<f32>(_e6618.x, _e6618.y, _e6620.x) * 0.282095f) + (vec3<f32>(_e6620.y, _e6622.x, _e6622.y) * _e6258)) + (vec3<f32>(_e6624.x, _e6624.y, _e6626.x) * _e6259)) + (vec3<f32>(_e6626.y, _e6628.x, _e6628.y) * _e6260)) + (vec3<f32>(_e6630.x, _e6630.y, _e6632.x) * _e6262)) + (vec3<f32>(_e6632.y, _e6634.x, _e6634.y) * _e6264)) + (vec3<f32>(_e6636.x, _e6636.y, _e6638.x) * _e6268)) + (vec3<f32>(_e6638.y, _e6640.x, _e6640.y) * _e6269)) + (vec3<f32>(_e6642.x, _e6642.y, unpack2x16float(_e6616.y).x) * _e6273)) * _e6602);
                        let _e6705 = min((_e6255 + vec3<i32>(1i, 1i, 0i)), _e6274);
                        let _e6714 = (_e6225 + ((_e6705.x + (_e6251.x * (_e6705.y + (_e6251.y * _e6705.z)))) * 4i));
                        let _e6721 = ((((((vec3<f32>(_e6705) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6214) * _e6188) * 2f) - _e6188) - _e6187);
                        let _e6727 = (dot((_e6721 * inverseSqrt(max(dot(_e6721, _e6721), 0.0000000001f))), _e6229) + 1f);
                        let _e6728 = (_e6257.x * _e6257.y);
                        let _e6734 = (_e6714 + 3i);
                        let _e6738 = global_5.member[_e6734][1u];
                        let _e6743 = (((_e6728 * _e6287.z) * ((0.25f * (_e6727 * _e6727)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6738).y > 0.5f)));
                        let _e6746 = global_5.member[_e6714];
                        let _e6750 = global_5.member[(_e6714 + 1i)];
                        let _e6754 = global_5.member[(_e6714 + 2i)];
                        let _e6757 = global_5.member[_e6734];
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
                        let _e6839 = ((((((((((vec3<f32>(_e6759.x, _e6759.y, _e6761.x) * 0.282095f) + (vec3<f32>(_e6761.y, _e6763.x, _e6763.y) * _e6258)) + (vec3<f32>(_e6765.x, _e6765.y, _e6767.x) * _e6259)) + (vec3<f32>(_e6767.y, _e6769.x, _e6769.y) * _e6260)) + (vec3<f32>(_e6771.x, _e6771.y, _e6773.x) * _e6262)) + (vec3<f32>(_e6773.y, _e6775.x, _e6775.y) * _e6264)) + (vec3<f32>(_e6777.x, _e6777.y, _e6779.x) * _e6268)) + (vec3<f32>(_e6779.y, _e6781.x, _e6781.y) * _e6269)) + (vec3<f32>(_e6783.x, _e6783.y, unpack2x16float(_e6757.y).x) * _e6273)) * _e6743);
                        let _e6846 = min((_e6255 + vec3<i32>(0i, 0i, 1i)), _e6274);
                        let _e6855 = (_e6225 + ((_e6846.x + (_e6251.x * (_e6846.y + (_e6251.y * _e6846.z)))) * 4i));
                        let _e6862 = ((((((vec3<f32>(_e6846) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6214) * _e6188) * 2f) - _e6188) - _e6187);
                        let _e6868 = (dot((_e6862 * inverseSqrt(max(dot(_e6862, _e6862), 0.0000000001f))), _e6229) + 1f);
                        let _e6875 = (_e6855 + 3i);
                        let _e6879 = global_5.member[_e6875][1u];
                        let _e6884 = (((_e6303 * _e6257.z) * ((0.25f * (_e6868 * _e6868)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6879).y > 0.5f)));
                        let _e6887 = global_5.member[_e6855];
                        let _e6891 = global_5.member[(_e6855 + 1i)];
                        let _e6895 = global_5.member[(_e6855 + 2i)];
                        let _e6898 = global_5.member[_e6875];
                        let _e6900 = unpack2x16float(_e6887.x);
                        let _e6902 = unpack2x16float(_e6887.y);
                        let _e6904 = unpack2x16float(_e6887.z);
                        let _e6906 = unpack2x16float(_e6887.w);
                        let _e6908 = unpack2x16float(_e6891.x);
                        let _e6910 = unpack2x16float(_e6891.y);
                        let _e6912 = unpack2x16float(_e6891.z);
                        let _e6914 = unpack2x16float(_e6891.w);
                        let _e6916 = unpack2x16float(_e6895.x);
                        let _e6918 = unpack2x16float(_e6895.y);
                        let _e6920 = unpack2x16float(_e6895.z);
                        let _e6922 = unpack2x16float(_e6895.w);
                        let _e6924 = unpack2x16float(_e6898.x);
                        let _e6980 = ((((((((((vec3<f32>(_e6900.x, _e6900.y, _e6902.x) * 0.282095f) + (vec3<f32>(_e6902.y, _e6904.x, _e6904.y) * _e6258)) + (vec3<f32>(_e6906.x, _e6906.y, _e6908.x) * _e6259)) + (vec3<f32>(_e6908.y, _e6910.x, _e6910.y) * _e6260)) + (vec3<f32>(_e6912.x, _e6912.y, _e6914.x) * _e6262)) + (vec3<f32>(_e6914.y, _e6916.x, _e6916.y) * _e6264)) + (vec3<f32>(_e6918.x, _e6918.y, _e6920.x) * _e6268)) + (vec3<f32>(_e6920.y, _e6922.x, _e6922.y) * _e6269)) + (vec3<f32>(_e6924.x, _e6924.y, unpack2x16float(_e6898.y).x) * _e6273)) * _e6884);
                        let _e6987 = min((_e6255 + vec3<i32>(1i, 0i, 1i)), _e6274);
                        let _e6996 = (_e6225 + ((_e6987.x + (_e6251.x * (_e6987.y + (_e6251.y * _e6987.z)))) * 4i));
                        let _e7003 = ((((((vec3<f32>(_e6987) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6214) * _e6188) * 2f) - _e6188) - _e6187);
                        let _e7009 = (dot((_e7003 * inverseSqrt(max(dot(_e7003, _e7003), 0.0000000001f))), _e6229) + 1f);
                        let _e7015 = (_e6996 + 3i);
                        let _e7019 = global_5.member[_e7015][1u];
                        let _e7024 = (((_e6445 * _e6257.z) * ((0.25f * (_e7009 * _e7009)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7019).y > 0.5f)));
                        let _e7027 = global_5.member[_e6996];
                        let _e7031 = global_5.member[(_e6996 + 1i)];
                        let _e7035 = global_5.member[(_e6996 + 2i)];
                        let _e7038 = global_5.member[_e7015];
                        let _e7040 = unpack2x16float(_e7027.x);
                        let _e7042 = unpack2x16float(_e7027.y);
                        let _e7044 = unpack2x16float(_e7027.z);
                        let _e7046 = unpack2x16float(_e7027.w);
                        let _e7048 = unpack2x16float(_e7031.x);
                        let _e7050 = unpack2x16float(_e7031.y);
                        let _e7052 = unpack2x16float(_e7031.z);
                        let _e7054 = unpack2x16float(_e7031.w);
                        let _e7056 = unpack2x16float(_e7035.x);
                        let _e7058 = unpack2x16float(_e7035.y);
                        let _e7060 = unpack2x16float(_e7035.z);
                        let _e7062 = unpack2x16float(_e7035.w);
                        let _e7064 = unpack2x16float(_e7038.x);
                        let _e7120 = ((((((((((vec3<f32>(_e7040.x, _e7040.y, _e7042.x) * 0.282095f) + (vec3<f32>(_e7042.y, _e7044.x, _e7044.y) * _e6258)) + (vec3<f32>(_e7046.x, _e7046.y, _e7048.x) * _e6259)) + (vec3<f32>(_e7048.y, _e7050.x, _e7050.y) * _e6260)) + (vec3<f32>(_e7052.x, _e7052.y, _e7054.x) * _e6262)) + (vec3<f32>(_e7054.y, _e7056.x, _e7056.y) * _e6264)) + (vec3<f32>(_e7058.x, _e7058.y, _e7060.x) * _e6268)) + (vec3<f32>(_e7060.y, _e7062.x, _e7062.y) * _e6269)) + (vec3<f32>(_e7064.x, _e7064.y, unpack2x16float(_e7038.y).x) * _e6273)) * _e7024);
                        let _e7127 = min((_e6255 + vec3<i32>(0i, 1i, 1i)), _e6274);
                        let _e7136 = (_e6225 + ((_e7127.x + (_e6251.x * (_e7127.y + (_e6251.y * _e7127.z)))) * 4i));
                        let _e7143 = ((((((vec3<f32>(_e7127) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6214) * _e6188) * 2f) - _e6188) - _e6187);
                        let _e7149 = (dot((_e7143 * inverseSqrt(max(dot(_e7143, _e7143), 0.0000000001f))), _e6229) + 1f);
                        let _e7155 = (_e7136 + 3i);
                        let _e7159 = global_5.member[_e7155][1u];
                        let _e7164 = (((_e6587 * _e6257.z) * ((0.25f * (_e7149 * _e7149)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7159).y > 0.5f)));
                        let _e7167 = global_5.member[_e7136];
                        let _e7171 = global_5.member[(_e7136 + 1i)];
                        let _e7175 = global_5.member[(_e7136 + 2i)];
                        let _e7178 = global_5.member[_e7155];
                        let _e7180 = unpack2x16float(_e7167.x);
                        let _e7182 = unpack2x16float(_e7167.y);
                        let _e7184 = unpack2x16float(_e7167.z);
                        let _e7186 = unpack2x16float(_e7167.w);
                        let _e7188 = unpack2x16float(_e7171.x);
                        let _e7190 = unpack2x16float(_e7171.y);
                        let _e7192 = unpack2x16float(_e7171.z);
                        let _e7194 = unpack2x16float(_e7171.w);
                        let _e7196 = unpack2x16float(_e7175.x);
                        let _e7198 = unpack2x16float(_e7175.y);
                        let _e7200 = unpack2x16float(_e7175.z);
                        let _e7202 = unpack2x16float(_e7175.w);
                        let _e7204 = unpack2x16float(_e7178.x);
                        let _e7260 = ((((((((((vec3<f32>(_e7180.x, _e7180.y, _e7182.x) * 0.282095f) + (vec3<f32>(_e7182.y, _e7184.x, _e7184.y) * _e6258)) + (vec3<f32>(_e7186.x, _e7186.y, _e7188.x) * _e6259)) + (vec3<f32>(_e7188.y, _e7190.x, _e7190.y) * _e6260)) + (vec3<f32>(_e7192.x, _e7192.y, _e7194.x) * _e6262)) + (vec3<f32>(_e7194.y, _e7196.x, _e7196.y) * _e6264)) + (vec3<f32>(_e7198.x, _e7198.y, _e7200.x) * _e6268)) + (vec3<f32>(_e7200.y, _e7202.x, _e7202.y) * _e6269)) + (vec3<f32>(_e7204.x, _e7204.y, unpack2x16float(_e7178.y).x) * _e6273)) * _e7164);
                        let _e7267 = min((_e6255 + vec3<i32>(1i, 1i, 1i)), _e6274);
                        let _e7276 = (_e6225 + ((_e7267.x + (_e6251.x * (_e7267.y + (_e6251.y * _e7267.z)))) * 4i));
                        let _e7283 = ((((((vec3<f32>(_e7267) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6214) * _e6188) * 2f) - _e6188) - _e6187);
                        let _e7289 = (dot((_e7283 * inverseSqrt(max(dot(_e7283, _e7283), 0.0000000001f))), _e6229) + 1f);
                        let _e7295 = (_e7276 + 3i);
                        let _e7299 = global_5.member[_e7295][1u];
                        let _e7304 = (((_e6728 * _e6257.z) * ((0.25f * (_e7289 * _e7289)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7299).y > 0.5f)));
                        let _e7307 = global_5.member[_e7276];
                        let _e7311 = global_5.member[(_e7276 + 1i)];
                        let _e7315 = global_5.member[(_e7276 + 2i)];
                        let _e7318 = global_5.member[_e7295];
                        let _e7320 = unpack2x16float(_e7307.x);
                        let _e7322 = unpack2x16float(_e7307.y);
                        let _e7324 = unpack2x16float(_e7307.z);
                        let _e7326 = unpack2x16float(_e7307.w);
                        let _e7328 = unpack2x16float(_e7311.x);
                        let _e7330 = unpack2x16float(_e7311.y);
                        let _e7332 = unpack2x16float(_e7311.z);
                        let _e7334 = unpack2x16float(_e7311.w);
                        let _e7336 = unpack2x16float(_e7315.x);
                        let _e7338 = unpack2x16float(_e7315.y);
                        let _e7340 = unpack2x16float(_e7315.z);
                        let _e7342 = unpack2x16float(_e7315.w);
                        let _e7344 = unpack2x16float(_e7318.x);
                        let _e7400 = ((((((((((vec3<f32>(_e7320.x, _e7320.y, _e7322.x) * 0.282095f) + (vec3<f32>(_e7322.y, _e7324.x, _e7324.y) * _e6258)) + (vec3<f32>(_e7326.x, _e7326.y, _e7328.x) * _e6259)) + (vec3<f32>(_e7328.y, _e7330.x, _e7330.y) * _e6260)) + (vec3<f32>(_e7332.x, _e7332.y, _e7334.x) * _e6262)) + (vec3<f32>(_e7334.y, _e7336.x, _e7336.y) * _e6264)) + (vec3<f32>(_e7338.x, _e7338.y, _e7340.x) * _e6268)) + (vec3<f32>(_e7340.y, _e7342.x, _e7342.y) * _e6269)) + (vec3<f32>(_e7344.x, _e7344.y, unpack2x16float(_e7318.y).x) * _e6273)) * _e7304);
                        let _e7405 = (((((((vec4<f32>(_e6415.x, _e6415.y, _e6415.z, _e6319) + vec4<f32>(_e6556.x, _e6556.y, _e6556.z, _e6460)) + vec4<f32>(_e6698.x, _e6698.y, _e6698.z, _e6602)) + vec4<f32>(_e6839.x, _e6839.y, _e6839.z, _e6743)) + vec4<f32>(_e6980.x, _e6980.y, _e6980.z, _e6884)) + vec4<f32>(_e7120.x, _e7120.y, _e7120.z, _e7024)) + vec4<f32>(_e7260.x, _e7260.y, _e7260.z, _e7164)) + vec4<f32>(_e7400.x, _e7400.y, _e7400.z, _e7304));
                        phi_43565_ = _e6150;
                        if (_e7405.w > 0.00001f) {
                            phi_43565_ = mix(_e6150, ((max(_e7405.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e7405.w)) * _e6219.z), vec3(_e6207));
                        }
                        let _e7417 = phi_43565_;
                        phi_43564_ = _e7417;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7419 = phi_43564_;
                        phi_42014_ = _e7419;
                        phi_42013_ = (_e6152 + 1i);
                    }
                }
                let _e15219 = local_146;
                phi_42107_ = _e15219;
            }
            let _e7422 = phi_42107_;
            let _e7425 = global.member_34[0u];
            phi_42128_ = _e6137;
            if (_e7425 > 0.5f) {
                phi_42085_ = vec3<f32>(0f, 0f, 0f);
                phi_42019_ = 0f;
                phi_42018_ = 0i;
                loop {
                    let _e7429 = phi_42085_;
                    let _e7431 = phi_42019_;
                    let _e7433 = phi_42018_;
                    local_90 = _e7431;
                    local_91 = _e7429;
                    if (_e7433 < i32(_e7425)) {
                        if (_e7431 > 0.999f) {
                            break;
                        }
                        let _e7436 = (_e7433 * 8i);
                        let _e7439 = global_5.member[_e7436];
                        let _e7440 = bitcast<vec4<f32>>(_e7439);
                        let _e7444 = global_5.member[(_e7436 + 1i)];
                        let _e7445 = bitcast<vec4<f32>>(_e7444);
                        let _e7449 = global_5.member[(_e7436 + 2i)];
                        let _e7450 = bitcast<vec4<f32>>(_e7449);
                        let _e7451 = _e7440.xyz;
                        let _e7455 = _e7445.xyz;
                        let _e7459 = _e7450.xyz;
                        let _e7463 = vec3<f32>((dot(_e7451, _e1437) + _e7440.w), (dot(_e7455, _e1437) + _e7445.w), (dot(_e7459, _e1437) + _e7450.w));
                        let _e7467 = global_5.member[(_e7436 + 3i)];
                        let _e7468 = bitcast<vec4<f32>>(_e7467);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7473 = (_e7468.xyz - abs(_e7463));
                                let _e7478 = min(_e7473.x, min(_e7473.y, _e7473.z));
                                if (_e7478 <= 0f) {
                                    phi_42020_ = 0f;
                                    break;
                                }
                                if (_e7468.w <= 0f) {
                                    phi_42020_ = 1f;
                                    break;
                                }
                                let _e7482 = min((_e7478 / _e7468.w), 1f);
                                phi_42020_ = ((_e7482 * _e7482) * (3f - (2f * _e7482)));
                                break;
                            }
                        }
                        let _e7488 = phi_42020_;
                        if (_e7488 <= 0f) {
                            phi_43570_ = _e7429;
                            phi_43569_ = _e7431;
                            continue;
                        }
                        let _e7493 = global_5.member[(_e7436 + 4i)];
                        let _e7494 = bitcast<vec4<f32>>(_e7493);
                        let _e7498 = global_5.member[(_e7436 + 5i)];
                        let _e7499 = bitcast<vec4<f32>>(_e7498);
                        let _e7503 = vec3<f32>(dot(_e7451, _e5953), dot(_e7455, _e5953), dot(_e7459, _e5953));
                        if (_e7494.w > 0.5f) {
                            let _e7506 = _e7494.xyz;
                            let _e7508 = -(_e7506);
                            let _e7509 = clamp(_e7463, _e7508, _e7506);
                            let _e7513 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7503));
                            let _e7517 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7508, _e7506, step(vec3<f32>(0f, 0f, 0f), _e7503)) - _e7509) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7503, _e7513)), _e7513);
                            let _e7526 = ((_e7509 + (_e7503 * max(min(_e7517.x, min(_e7517.y, _e7517.z)), 0f))) - _e7499.xyz);
                            if (dot(_e7526, _e7526) > 0.000000000001f) {
                                phi_42021_ = normalize(_e7526);
                            } else {
                                phi_42021_ = _e7503;
                            }
                            let _e7531 = phi_42021_;
                            phi_42022_ = _e7531;
                        } else {
                            phi_42022_ = _e7503;
                        }
                        let _e7533 = phi_42022_;
                        let _e7538 = global_5.member[(_e7436 + 6i)][0u];
                        let _e7539 = bitcast<i32>(_e7538);
                        let _e7550 = vec2<f32>(((atan2(_e7533.x, -(_e7533.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7533.y, -1f, 1f)) * 0.31830987f));
                        let _e7552 = ((_e7550 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7553 = floor(_e7552);
                        let _e7554 = (_e7552 - _e7553);
                        let _e7556 = i32(_e7553.x);
                        let _e7558 = i32(_e7553.y);
                        phi_42023_ = _e7556;
                        if (_e7556 < 0i) {
                            phi_42023_ = (_e7556 + 256i);
                        }
                        let _e7562 = phi_42023_;
                        phi_42024_ = _e7562;
                        if (_e7562 >= 256i) {
                            phi_42024_ = (_e7562 - 256i);
                        }
                        let _e7566 = phi_42024_;
                        let _e7567 = (_e7566 + 1i);
                        let _e7569 = select(_e7567, 0i, (_e7567 == 256i));
                        let _e7574 = (_e7539 + (max(_e7558, 0i) * 256i));
                        let _e7575 = (_e7574 + _e7566);
                        let _e7580 = global_5.member[(_e7575 >> bitcast<u32>(1i))];
                        if ((_e7575 & 1i) == 0i) {
                            phi_42030_ = _e7580.xy;
                        } else {
                            phi_42030_ = _e7580.zw;
                        }
                        let _e7586 = phi_42030_;
                        let _e7588 = unpack2x16float(_e7586.x);
                        let _e7595 = (_e7574 + _e7569);
                        let _e7600 = global_5.member[(_e7595 >> bitcast<u32>(1i))];
                        if ((_e7595 & 1i) == 0i) {
                            phi_42032_ = _e7600.xy;
                        } else {
                            phi_42032_ = _e7600.zw;
                        }
                        let _e7606 = phi_42032_;
                        let _e7608 = unpack2x16float(_e7606.x);
                        let _e7616 = (_e7539 + (min((_e7558 + 1i), 127i) * 256i));
                        let _e7617 = (_e7616 + _e7566);
                        let _e7622 = global_5.member[(_e7617 >> bitcast<u32>(1i))];
                        if ((_e7617 & 1i) == 0i) {
                            phi_42035_ = _e7622.xy;
                        } else {
                            phi_42035_ = _e7622.zw;
                        }
                        let _e7628 = phi_42035_;
                        let _e7630 = unpack2x16float(_e7628.x);
                        let _e7637 = (_e7616 + _e7569);
                        let _e7642 = global_5.member[(_e7637 >> bitcast<u32>(1i))];
                        if ((_e7637 & 1i) == 0i) {
                            phi_42036_ = _e7642.xy;
                        } else {
                            phi_42036_ = _e7642.zw;
                        }
                        let _e7648 = phi_42036_;
                        let _e7650 = unpack2x16float(_e7648.x);
                        let _e7658 = vec3(_e7554.x);
                        let _e7664 = (_e7539 + 32768i);
                        let _e7666 = ((_e7550 * vec2<f32>(128f, 64f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7667 = floor(_e7666);
                        let _e7668 = (_e7666 - _e7667);
                        let _e7670 = i32(_e7667.x);
                        let _e7672 = i32(_e7667.y);
                        phi_42037_ = _e7670;
                        if (_e7670 < 0i) {
                            phi_42037_ = (_e7670 + 128i);
                        }
                        let _e7676 = phi_42037_;
                        phi_42038_ = _e7676;
                        if (_e7676 >= 128i) {
                            phi_42038_ = (_e7676 - 128i);
                        }
                        let _e7680 = phi_42038_;
                        let _e7681 = (_e7680 + 1i);
                        let _e7683 = select(_e7681, 0i, (_e7681 == 128i));
                        let _e7688 = (_e7664 + (max(_e7672, 0i) * 128i));
                        let _e7689 = (_e7688 + _e7680);
                        let _e7694 = global_5.member[(_e7689 >> bitcast<u32>(1i))];
                        if ((_e7689 & 1i) == 0i) {
                            phi_42044_ = _e7694.xy;
                        } else {
                            phi_42044_ = _e7694.zw;
                        }
                        let _e7700 = phi_42044_;
                        let _e7702 = unpack2x16float(_e7700.x);
                        let _e7709 = (_e7688 + _e7683);
                        let _e7714 = global_5.member[(_e7709 >> bitcast<u32>(1i))];
                        if ((_e7709 & 1i) == 0i) {
                            phi_42046_ = _e7714.xy;
                        } else {
                            phi_42046_ = _e7714.zw;
                        }
                        let _e7720 = phi_42046_;
                        let _e7722 = unpack2x16float(_e7720.x);
                        let _e7730 = (_e7664 + (min((_e7672 + 1i), 63i) * 128i));
                        let _e7731 = (_e7730 + _e7680);
                        let _e7736 = global_5.member[(_e7731 >> bitcast<u32>(1i))];
                        if ((_e7731 & 1i) == 0i) {
                            phi_42049_ = _e7736.xy;
                        } else {
                            phi_42049_ = _e7736.zw;
                        }
                        let _e7742 = phi_42049_;
                        let _e7744 = unpack2x16float(_e7742.x);
                        let _e7751 = (_e7730 + _e7683);
                        let _e7756 = global_5.member[(_e7751 >> bitcast<u32>(1i))];
                        if ((_e7751 & 1i) == 0i) {
                            phi_42050_ = _e7756.xy;
                        } else {
                            phi_42050_ = _e7756.zw;
                        }
                        let _e7762 = phi_42050_;
                        let _e7764 = unpack2x16float(_e7762.x);
                        let _e7772 = vec3(_e7668.x);
                        let _e7782 = (_e7488 * (1f - _e7431));
                        phi_43570_ = (_e7429 + ((mix(mix(mix(vec3<f32>(_e7588.x, _e7588.y, unpack2x16float(_e7586.y).x), vec3<f32>(_e7608.x, _e7608.y, unpack2x16float(_e7606.y).x), _e7658), mix(vec3<f32>(_e7630.x, _e7630.y, unpack2x16float(_e7628.y).x), vec3<f32>(_e7650.x, _e7650.y, unpack2x16float(_e7648.y).x), _e7658), vec3(_e7554.y)), mix(mix(vec3<f32>(_e7702.x, _e7702.y, unpack2x16float(_e7700.y).x), vec3<f32>(_e7722.x, _e7722.y, unpack2x16float(_e7720.y).x), _e7772), mix(vec3<f32>(_e7744.x, _e7744.y, unpack2x16float(_e7742.y).x), vec3<f32>(_e7764.x, _e7764.y, unpack2x16float(_e7762.y).x), _e7772), vec3(_e7668.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e7499.w) * _e7782));
                        phi_43569_ = (_e7431 + _e7782);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7787 = phi_43570_;
                        let _e7789 = phi_43569_;
                        phi_42085_ = _e7787;
                        phi_42019_ = _e7789;
                        phi_42018_ = (_e7433 + 1i);
                    }
                }
                let _e7792 = local_90;
                let _e7796 = local_91;
                phi_42128_ = (_e7796 + (_e6137 * (1f - _e7792)));
            }
            let _e7799 = phi_42128_;
            let _e7802 = ((((vec3(((max(((dot(_e4583, _e1433) * 0.65f) + (_e5934 * 0.35f)), 0f) * _e5913) + (max(((_e5934 + 0.3f) * 0.7692308f), 0f) * _e5911))) * _e2207) * _e2198) * _e5933) + ((_e7422 * _e2294) * _e5932));
            let _e7804 = max(dot(_e1444, _e1439), 0.0001f);
            let _e7805 = clamp(_e5934, 0f, 1f);
            let _e7813 = clamp(dot(_e1444, _e1441), 0f, 1f);
            let _e7816 = (((_e7813 * _e7813) * -0.999976f) + 1f);
            let _e7822 = sqrt((((_e7804 * _e7804) * 0.999976f) + 0.00002401f));
            let _e7838 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1439, _e1441), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e7816) * _e7816) * max(((_e7805 * _e7822) + (_e7804 * sqrt((((_e7805 * _e7805) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e7805) * _e2207) * _e2198) * _e5933);
            let _e7841 = global.member_13[3u];
            phi_42200_ = _e7802;
            phi_42163_ = _e7838;
            if (_e7841 > 0.5f) {
                let _e7844 = global.member_11;
                let _e7849 = global.member_11[3u];
                let _e7851 = global_3;
                let _e7854 = global.member_12;
                let _e7859 = global.member_13;
                let _e7862 = clamp(floor((_e7851.xy * _e7854.xy)), vec2<f32>(0f, 0f), (_e7859.xy - vec2<f32>(1f, 1f)));
                let _e7867 = global.member_12[2u];
                let _e7871 = global.member_12[3u];
                let _e7876 = global.member_13[2u];
                let _e7881 = global.member_13[1u];
                let _e7887 = global.member_13[0u];
                let _e7891 = u32(((((clamp(floor(((log2(max((dot(_e7844.xyz, _e1437) + _e7849), 0.000001f)) * _e7867) + _e7871)), 0f, (_e7876 - 1f)) * _e7881) + _e7862.y) * _e7887) + _e7862.x));
                let _e7898 = global_22.member[(_e7891 >> bitcast<u32>(2i))][(_e7891 & 3u)];
                let _e7899 = (_e7898 & 65535u);
                phi_42201_ = _e7802;
                phi_42164_ = _e7838;
                phi_42160_ = _e7899;
                loop {
                    let _e7903 = phi_42201_;
                    let _e7905 = phi_42164_;
                    let _e7907 = phi_42160_;
                    local_147 = _e7903;
                    local_148 = _e7905;
                    if (_e7907 < (_e7899 + (_e7898 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7910 = (_e7907 / 3u);
                        let _e7917 = global_23.member[(_e7910 >> bitcast<u32>(2i))][(_e7910 & 3u)];
                        let _e7923 = ((_e7917 >> bitcast<u32>(((_e7907 - (_e7910 * 3u)) * 10u))) & 1023u);
                        let _e7926 = global_18.member[_e7923];
                        let _e7928 = (_e7926.xyz - _e1437);
                        let _e7929 = dot(_e7928, _e7928);
                        let _e7931 = (_e7929 * _e7926.w);
                        let _e7934 = clamp((1f - (_e7931 * _e7931)), 0f, 1f);
                        let _e7937 = (_e7928 * inverseSqrt(max(_e7929, 0.00000001f)));
                        let _e7940 = global_20.member[_e7923];
                        let _e7943 = global_21.member[_e7923];
                        let _e7951 = clamp(((dot(-(_e7937), _e7943.xyz) * _e7940.w) + _e7943.w), 0f, 1f);
                        let _e7959 = ((_e7940.xyz * ((((_e7934 * _e7934) * _e7951) * _e7951) / max(_e7929, 0.0001f))) * _e5933);
                        let _e7960 = dot(_e1444, _e7937);
                        let _e7976 = normalize((_e7937 + _e1439));
                        let _e7977 = clamp(_e7960, 0f, 1f);
                        let _e7985 = clamp(dot(_e1444, _e7976), 0f, 1f);
                        let _e7988 = (((_e7985 * _e7985) * -0.999976f) + 1f);
                        phi_42201_ = (_e7903 + (vec3(((max(((dot(_e4583, _e7937) * 0.65f) + (_e7960 * 0.35f)), 0f) * _e5913) + (max(((_e7960 + 0.3f) * 0.7692308f), 0f) * _e5911))) * _e7959));
                        phi_42164_ = (_e7905 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1439, _e7976), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e7988) * _e7988) * max(((_e7977 * _e7822) + (_e7804 * sqrt((((_e7977 * _e7977) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e7977) * _e7959));
                        phi_42160_ = (_e7907 + bitcast<u32>(1i));
                    }
                }
                let _e15248 = local_147;
                phi_42200_ = _e15248;
                let _e15251 = local_148;
                phi_42163_ = _e15251;
            }
            let _e8009 = phi_42200_;
            let _e8011 = phi_42163_;
            if _e5957 {
                let _e8016 = textureSample(global_8, global_9, (((vec2<f32>(_e7804, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_42161_ = _e8016.xy;
            } else {
                phi_42161_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e7804))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e8026 = phi_42161_;
            let _e8031 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e8026.x) + vec3(_e8026.y));
            let _e8035 = (_e8011 + ((_e8031 * _e7799) * mix(1f, _e5932, 0.7f)));
            phi_42971_ = _e8035;
            phi_42334_ = ((((_e5915 * _e2200) * _e8009) * (vec3<f32>(1f, 1f, 1f) - _e8031)) + _e8035);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e8043 = global_24.member_3[1u];
                    let _e8046 = global_24.member_3[0u];
                    if ((_e8046 <= 0f) || (_e8043 <= 0f)) {
                        phi_41206_ = _e1429;
                        break;
                    }
                    let _e8050 = global_13;
                    let _e8051 = dpdx(_e8050);
                    let _e8052 = dpdy(_e8050);
                    let _e8056 = (max(length(_e8051), length(_e8052)) * _e8043);
                    let _e8058 = (1f - smoothstep(0.25f, 0.7f, _e8056));
                    if (_e8058 <= 0f) {
                        phi_41206_ = _e1429;
                        break;
                    }
                    let _e8060 = (_e8050 * _e8043);
                    let _e8061 = floor(_e8060);
                    let _e8062 = (_e8060 - _e8061);
                    let _e8066 = ((_e8062 * _e8062) * (vec3<f32>(3f, 3f, 3f) - (_e8062 * 2f)));
                    let _e8071 = bitcast<vec3<u32>>(vec3<i32>(_e8061));
                    let _e8080 = ((((_e8071.x * 1597334677u) ^ (_e8071.y * 3812015801u)) ^ (_e8071.z * 2798796415u)) * 1597334677u);
                    let _e8085 = f32(((_e8080 ^ (_e8080 >> bitcast<u32>(16i))) & 65535u));
                    let _e8086 = (_e8085 * 0.000015259022f);
                    let _e8089 = bitcast<vec3<u32>>(vec3<i32>((_e8061 + vec3<f32>(1f, 0f, 0f))));
                    let _e8098 = ((((_e8089.x * 1597334677u) ^ (_e8089.y * 3812015801u)) ^ (_e8089.z * 2798796415u)) * 1597334677u);
                    let _e8104 = (f32(((_e8098 ^ (_e8098 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8107 = bitcast<vec3<u32>>(vec3<i32>((_e8061 + vec3<f32>(0f, 1f, 0f))));
                    let _e8116 = ((((_e8107.x * 1597334677u) ^ (_e8107.y * 3812015801u)) ^ (_e8107.z * 2798796415u)) * 1597334677u);
                    let _e8122 = (f32(((_e8116 ^ (_e8116 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8125 = bitcast<vec3<u32>>(vec3<i32>((_e8061 + vec3<f32>(1f, 1f, 0f))));
                    let _e8134 = ((((_e8125.x * 1597334677u) ^ (_e8125.y * 3812015801u)) ^ (_e8125.z * 2798796415u)) * 1597334677u);
                    let _e8140 = (f32(((_e8134 ^ (_e8134 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8143 = bitcast<vec3<u32>>(vec3<i32>((_e8061 + vec3<f32>(0f, 0f, 1f))));
                    let _e8152 = ((((_e8143.x * 1597334677u) ^ (_e8143.y * 3812015801u)) ^ (_e8143.z * 2798796415u)) * 1597334677u);
                    let _e8158 = (f32(((_e8152 ^ (_e8152 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8161 = bitcast<vec3<u32>>(vec3<i32>((_e8061 + vec3<f32>(1f, 0f, 1f))));
                    let _e8170 = ((((_e8161.x * 1597334677u) ^ (_e8161.y * 3812015801u)) ^ (_e8161.z * 2798796415u)) * 1597334677u);
                    let _e8176 = (f32(((_e8170 ^ (_e8170 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8179 = bitcast<vec3<u32>>(vec3<i32>((_e8061 + vec3<f32>(0f, 1f, 1f))));
                    let _e8188 = ((((_e8179.x * 1597334677u) ^ (_e8179.y * 3812015801u)) ^ (_e8179.z * 2798796415u)) * 1597334677u);
                    let _e8194 = (f32(((_e8188 ^ (_e8188 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8197 = bitcast<vec3<u32>>(vec3<i32>((_e8061 + vec3<f32>(1f, 1f, 1f))));
                    let _e8206 = ((((_e8197.x * 1597334677u) ^ (_e8197.y * 3812015801u)) ^ (_e8197.z * 2798796415u)) * 1597334677u);
                    let _e8213 = (_e8104 - _e8086);
                    let _e8214 = (_e8122 - _e8086);
                    let _e8215 = (_e8158 - _e8086);
                    let _e8216 = (_e8086 - _e8104);
                    let _e8218 = ((_e8216 - _e8122) + _e8140);
                    let _e8221 = (((_e8086 - _e8122) - _e8158) + _e8194);
                    let _e8223 = ((_e8216 - _e8158) + _e8176);
                    let _e8231 = ((((((((_e8085 * -0.000015259022f) + _e8104) + _e8122) - _e8140) + _e8158) - _e8176) - _e8194) + (f32(((_e8206 ^ (_e8206 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e8241 = (_e8218 * _e8066.x);
                    let _e8244 = (_e8221 * _e8066.y);
                    let _e8247 = (_e8223 * _e8066.z);
                    let _e8251 = ((_e8231 * _e8066.x) * _e8066.y);
                    let _e8253 = (((((((_e8086 + (_e8213 * _e8066.x)) + (_e8214 * _e8066.y)) + (_e8215 * _e8066.z)) + (_e8241 * _e8066.y)) + (_e8244 * _e8066.z)) + (_e8247 * _e8066.x)) + (_e8251 * _e8066.z));
                    let _e8271 = (((_e8062 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e8062)) * vec3<f32>((((_e8213 + (_e8218 * _e8066.y)) + _e8247) + ((_e8231 * _e8066.y) * _e8066.z)), (((_e8214 + (_e8221 * _e8066.z)) + _e8241) + ((_e8231 * _e8066.z) * _e8066.x)), (((_e8215 + (_e8223 * _e8066.x)) + _e8244) + _e8251)));
                    let _e8276 = (1f - _e8253);
                    let _e8283 = ((_e8060 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e8284 = floor(_e8283);
                    let _e8285 = (_e8283 - _e8284);
                    let _e8289 = ((_e8285 * _e8285) * (vec3<f32>(3f, 3f, 3f) - (_e8285 * 2f)));
                    let _e8294 = bitcast<vec3<u32>>(vec3<i32>(_e8284));
                    let _e8303 = ((((_e8294.x * 1597334677u) ^ (_e8294.y * 3812015801u)) ^ (_e8294.z * 2798796415u)) * 1597334677u);
                    let _e8308 = f32(((_e8303 ^ (_e8303 >> bitcast<u32>(16i))) & 65535u));
                    let _e8309 = (_e8308 * 0.000015259022f);
                    let _e8312 = bitcast<vec3<u32>>(vec3<i32>((_e8284 + vec3<f32>(1f, 0f, 0f))));
                    let _e8321 = ((((_e8312.x * 1597334677u) ^ (_e8312.y * 3812015801u)) ^ (_e8312.z * 2798796415u)) * 1597334677u);
                    let _e8327 = (f32(((_e8321 ^ (_e8321 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8330 = bitcast<vec3<u32>>(vec3<i32>((_e8284 + vec3<f32>(0f, 1f, 0f))));
                    let _e8339 = ((((_e8330.x * 1597334677u) ^ (_e8330.y * 3812015801u)) ^ (_e8330.z * 2798796415u)) * 1597334677u);
                    let _e8345 = (f32(((_e8339 ^ (_e8339 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8348 = bitcast<vec3<u32>>(vec3<i32>((_e8284 + vec3<f32>(1f, 1f, 0f))));
                    let _e8357 = ((((_e8348.x * 1597334677u) ^ (_e8348.y * 3812015801u)) ^ (_e8348.z * 2798796415u)) * 1597334677u);
                    let _e8363 = (f32(((_e8357 ^ (_e8357 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8366 = bitcast<vec3<u32>>(vec3<i32>((_e8284 + vec3<f32>(0f, 0f, 1f))));
                    let _e8375 = ((((_e8366.x * 1597334677u) ^ (_e8366.y * 3812015801u)) ^ (_e8366.z * 2798796415u)) * 1597334677u);
                    let _e8381 = (f32(((_e8375 ^ (_e8375 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8384 = bitcast<vec3<u32>>(vec3<i32>((_e8284 + vec3<f32>(1f, 0f, 1f))));
                    let _e8393 = ((((_e8384.x * 1597334677u) ^ (_e8384.y * 3812015801u)) ^ (_e8384.z * 2798796415u)) * 1597334677u);
                    let _e8399 = (f32(((_e8393 ^ (_e8393 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8402 = bitcast<vec3<u32>>(vec3<i32>((_e8284 + vec3<f32>(0f, 1f, 1f))));
                    let _e8411 = ((((_e8402.x * 1597334677u) ^ (_e8402.y * 3812015801u)) ^ (_e8402.z * 2798796415u)) * 1597334677u);
                    let _e8417 = (f32(((_e8411 ^ (_e8411 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8420 = bitcast<vec3<u32>>(vec3<i32>((_e8284 + vec3<f32>(1f, 1f, 1f))));
                    let _e8429 = ((((_e8420.x * 1597334677u) ^ (_e8420.y * 3812015801u)) ^ (_e8420.z * 2798796415u)) * 1597334677u);
                    let _e8439 = (_e8309 - _e8327);
                    let _e8441 = ((_e8439 - _e8345) + _e8363);
                    let _e8444 = (((_e8309 - _e8345) - _e8381) + _e8417);
                    let _e8446 = ((_e8439 - _e8381) + _e8399);
                    let _e8454 = ((((((((_e8308 * -0.000015259022f) + _e8327) + _e8345) - _e8363) + _e8381) - _e8399) - _e8417) + (f32(((_e8429 ^ (_e8429 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e8480 = (((_e8285 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e8285)) * vec3<f32>(((((_e8327 - _e8309) + (_e8441 * _e8289.y)) + (_e8446 * _e8289.z)) + ((_e8454 * _e8289.y) * _e8289.z)), ((((_e8345 - _e8309) + (_e8444 * _e8289.z)) + (_e8441 * _e8289.x)) + ((_e8454 * _e8289.z) * _e8289.x)), ((((_e8381 - _e8309) + (_e8446 * _e8289.x)) + (_e8444 * _e8289.y)) + ((_e8454 * _e8289.x) * _e8289.y))));
                    let _e8494 = (((vec4<f32>(_e8253, _e8271.x, _e8271.y, _e8271.z).yzw * (((4f * _e8276) * _e8276) * _e8276)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e8480.x, _e8480.y, _e8480.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e8056 * 2.9f))))) * ((0.25f * _e8046) * _e8058));
                    let _e8497 = dpdx(_e1437);
                    let _e8498 = dpdy(_e1437);
                    let _e8499 = cross(_e8498, _e1429);
                    let _e8501 = dot(_e8497, _e8499);
                    let _e8502 = abs(_e8501);
                    if (_e8502 < 0.00000000000000000001f) {
                        phi_41206_ = _e1429;
                        break;
                    }
                    phi_41206_ = normalize(((_e1429 * _e8502) - (((_e8499 * dot(_e8494, _e8051)) + (cross(_e1429, _e8497) * dot(_e8494, _e8052))) * sign(_e8501))));
                    break;
                }
            }
            let _e8513 = phi_41206_;
            let _e8515 = max(dot(_e8513, _e1439), 0.0001f);
            let _e8519 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e2200, vec3(_e4482));
            let _e8522 = global_24.member[3u];
            let _e8524 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e8522), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e8525 = (_e8522 > 0f);
            phi_22956_ = _e8525;
            if _e8525 {
                let _e8528 = global_24.member_1[0u];
                phi_22956_ = (_e8528 > 0f);
            }
            let _e8531 = phi_22956_;
            let _e8534 = global_24.member_1[3u];
            let _e8536 = (_e8531 && (_e8534 <= 0.5f));
            if _e8531 {
                let _e8539 = global_24.member_1[1u];
                phi_41207_ = _e8539;
            } else {
                phi_41207_ = 0f;
            }
            let _e8541 = phi_41207_;
            let _e8542 = (_e8541 > 0f);
            phi_41208_ = 0f;
            if (_e8536 || _e8542) {
                let _e8544 = fwidth(_e1444);
                let _e8546 = fwidth(_e1437);
                phi_41208_ = clamp((length(_e8544) / max(length(_e8546), 0.0000001f)), 0f, 400f);
            }
            let _e8552 = phi_41208_;
            let _e8553 = max(_e8552, 2f);
            if _e8536 {
                let _e8555 = global_24.member;
                let _e8559 = global_24.member_1[0u];
                phi_41209_ = 0i;
                loop {
                    let _e8564 = phi_41209_;
                    if (_e8564 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8568 = (((_e8555.xyz * (_e8559 * 0.5f)) * _e8552) * select(1.72f, 0.52f, (_e8564 == 0i)));
                        let _e8569 = (_e8568 * 1.3556262f);
                        local_3[_e8564] = cos(_e8569);
                        local_2[_e8564] = sin(_e8569);
                        let _e8574 = (_e8568 * 2.85697f);
                        local_1[_e8564] = cos(_e8574);
                        local[_e8564] = sin(_e8574);
                        phi_41209_ = (_e8564 + 1i);
                    }
                }
            }
            if _e8536 {
                phi_41215_ = normalize(mix(_e8513, _e1444, vec3(_e8524.x)));
            } else {
                phi_41215_ = _e8513;
            }
            let _e8585 = phi_41215_;
            if _e8536 {
                phi_41217_ = normalize(mix(_e8513, _e1444, vec3((_e8524.y * 0.6f))));
            } else {
                phi_41217_ = _e8513;
            }
            let _e8592 = phi_41217_;
            if _e8536 {
                phi_41219_ = normalize(mix(_e8513, _e1444, vec3((_e8524.z * 0.4f))));
            } else {
                phi_41219_ = _e8513;
            }
            let _e8599 = phi_41219_;
            let _e8601 = dot(_e8592, _e1433);
            let _e8603 = vec3<f32>(dot(_e8585, _e1433), _e8601, dot(_e8599, _e1433));
            if _e8536 {
                let _e8604 = clamp(_e8603, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e8608 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e8604 * _e8604)), vec3<f32>(0f, 0f, 0f)));
                phi_41221_ = vec3<f32>(0f, 0f, 0f);
                phi_41220_ = 0i;
                loop {
                    let _e8610 = phi_41221_;
                    let _e8612 = phi_41220_;
                    local_92 = _e8610;
                    if (_e8612 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8617 = local_3[_e8612];
                        let _e8620 = local_2[_e8612];
                        let _e8624 = local_3[_e8612];
                        let _e8626 = local_2[_e8612];
                        let _e8634 = local_1[_e8612];
                        let _e8637 = local[_e8612];
                        let _e8641 = local_1[_e8612];
                        let _e8643 = local[_e8612];
                        phi_41221_ = (_e8610 + ((((max(_e8604, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e8604 * _e8617) - (_e8608 * _e8620)), vec3<f32>(0f, 0f, 0f)) + max(((_e8604 * _e8624) + (_e8608 * _e8626)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e8604 * _e8634) - (_e8608 * _e8637)), vec3<f32>(0f, 0f, 0f)) + max(((_e8604 * _e8641) + (_e8608 * _e8643)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e8612 == 0i))));
                        phi_41220_ = (_e8612 + 1i);
                    }
                }
                let _e8657 = local_92;
                phi_41222_ = mix(max(_e8603, vec3<f32>(0f, 0f, 0f)), _e8657, _e8524);
            } else {
                phi_41222_ = vec3(max(_e8601, 0f));
            }
            let _e8662 = phi_41222_;
            let _e8664 = ((_e8662 * _e2207) * _e2198);
            switch bitcast<i32>(0u) {
                default: {
                    let _e8667 = clamp(dot(_e8513, _e1433), 0f, 1f);
                    if (_e8667 <= 0f) {
                        phi_41229_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e8670 = clamp(dot(_e8513, _e1441), 0f, 1f);
                    let _e8680 = global_24.member_2[0u];
                    let _e8682 = clamp((_e4484 * _e8680), 0.045f, 1f);
                    let _e8683 = (_e8682 * _e8682);
                    let _e8684 = (_e8683 * _e8683);
                    let _e8685 = (_e8670 * _e8670);
                    let _e8688 = ((_e8685 * (_e8684 - 1f)) + 1f);
                    let _e8692 = (_e8515 * _e8515);
                    let _e8693 = (1f - _e8684);
                    let _e8698 = (_e8667 * _e8667);
                    let _e8706 = ((_e8684 / ((3.1415927f * _e8688) * _e8688)) * (0.5f / max(((_e8667 * sqrt(((_e8692 * _e8693) + _e8684))) + (_e8515 * sqrt(((_e8698 * _e8693) + _e8684)))), 0.00001f)));
                    let _e8709 = global_24.member_2[3u];
                    phi_41228_ = _e8706;
                    if (_e8709 > 0.5f) {
                        let _e8713 = global_24.member_2[1u];
                        let _e8715 = clamp((_e4484 * _e8713), 0.045f, 1f);
                        let _e8716 = (_e8715 * _e8715);
                        let _e8717 = (_e8716 * _e8716);
                        let _e8720 = ((_e8685 * (_e8717 - 1f)) + 1f);
                        let _e8724 = (1f - _e8717);
                        let _e8739 = global_24.member_2[2u];
                        phi_41228_ = mix(_e8706, ((_e8717 / ((3.1415927f * _e8720) * _e8720)) * (0.5f / max(((_e8667 * sqrt(((_e8692 * _e8724) + _e8717))) + (_e8515 * sqrt(((_e8698 * _e8724) + _e8717)))), 0.00001f))), _e8739);
                    }
                    let _e8742 = phi_41228_;
                    phi_41229_ = ((_e8519 + ((vec3<f32>(1f, 1f, 1f) - _e8519) * pow((1f - clamp(dot(_e1439, _e1441), 0f, 1f)), 5f))) * ((_e8742 * 3.1415927f) * _e8667));
                    break;
                }
            }
            let _e8747 = phi_41229_;
            let _e8749 = ((_e8747 * _e2207) * _e2198);
            phi_23085_ = _e8542;
            if _e8542 {
                phi_23085_ = (dot(_e1444, _e1433) < 0.1f);
            }
            let _e8753 = phi_23085_;
            phi_23091_ = _e8753;
            if _e8753 {
                phi_23091_ = (_e2206 > 0f);
            }
            let _e8756 = phi_23091_;
            phi_41529_ = _e8664;
            if _e8756 {
                if _e1447 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e8760 = global.member_21[0u];
                            let _e8761 = i32(_e8760);
                            if ((_e1450 < 0.5f) || (_e8761 == 0i)) {
                                let _e8768 = global_24.member_1[1u];
                                let _e8771 = ((1200f / _e8553) / (0.6f + (6f * _e8768)));
                                let _e8773 = (-(_e8771) * _e8771);
                                phi_41309_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8773 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8773 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8773 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8773 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8773 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8773 * 0.13495277f))));
                                break;
                            }
                            let _e8798 = global.member_20;
                            let _e8803 = global.member_20[3u];
                            let _e8804 = (dot(_e8798.xyz, _e1437) + _e8803);
                            phi_41234_ = 0i;
                            loop {
                                let _e8806 = phi_41234_;
                                local_93 = _e8806;
                                local_94 = _e8806;
                                local_95 = _e8806;
                                local_96 = _e8806;
                                local_97 = _e8806;
                                local_103 = _e8806;
                                local_104 = _e8806;
                                let _e8808 = (_e8806 < (_e8761 - 1i));
                                phi_24776_ = _e8808;
                                if _e8808 {
                                    let _e8811 = global.member_16[_e8806];
                                    phi_24776_ = (_e8804 > _e8811);
                                }
                                let _e8814 = phi_24776_;
                                if _e8814 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_41234_ = (_e8806 + 1i);
                                }
                            }
                            let _e8818 = local_93;
                            let _e8820 = global.member_16[_e8818];
                            if (_e8804 > _e8820) {
                                let _e8825 = global_24.member_1[1u];
                                let _e8828 = ((1200f / _e8553) / (0.6f + (6f * _e8825)));
                                let _e8830 = (-(_e8828) * _e8828);
                                phi_41309_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8830 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8830 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8830 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8830 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8830 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8830 * 0.13495277f))));
                                break;
                            }
                            let _e8856 = local_94;
                            let _e8858 = global.member_18[_e8856];
                            let _e8862 = (_e1437 - (_e1444 * max((_e8858 * 2f), 0.004f)));
                            let _e8864 = (_e8862 + (_e1433 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e8868 = local_95;
                                    let _e8870 = global.member_14[_e8868];
                                    let _e8875 = (_e8870 * vec4<f32>(_e8864.x, _e8864.y, _e8864.z, 1f));
                                    let _e8877 = (_e8875.x < 0f);
                                    phi_24965_ = _e8877;
                                    local_102 = _e8870;
                                    local_105 = _e8870;
                                    local_106 = _e8870;
                                    local_107 = _e8870;
                                    if !(_e8877) {
                                        phi_24965_ = (_e8875.x > 1f);
                                    }
                                    let _e8881 = phi_24965_;
                                    phi_24972_ = _e8881;
                                    if !(_e8881) {
                                        phi_24972_ = (_e8875.y < 0f);
                                    }
                                    let _e8886 = phi_24972_;
                                    phi_24979_ = _e8886;
                                    if !(_e8886) {
                                        phi_24979_ = (_e8875.y > 1f);
                                    }
                                    let _e8891 = phi_24979_;
                                    if _e8891 {
                                        phi_41253_ = 1f;
                                        break;
                                    }
                                    let _e8893 = local_96;
                                    let _e8897 = local_97;
                                    let _e8903 = global.member_23;
                                    let _e8904 = _e8903.xy;
                                    let _e8905 = (vec2<f32>(f32((_e8893 & 1i)), f32((_e8897 >> bitcast<u32>(1i)))) * _e8904);
                                    let _e8907 = min(_e8875.z, 1f);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8911 = global.member_25[2u];
                                            local_98 = _e8911;
                                            if (_e8911 <= 0f) {
                                                let _e8915 = global.member_22[2u];
                                                phi_41236_ = _e8915;
                                                break;
                                            }
                                            let _e8918 = global.member_14[0i];
                                            let _e8938 = global.member_25[3u];
                                            phi_41236_ = max((_e8938 * (length(vec3<f32>(_e8870[0].x, _e8870[1].x, _e8870[2].x)) / length(vec3<f32>(_e8918[0].x, _e8918[1].x, _e8918[2].x)))), min(_e8938, 1f));
                                            break;
                                        }
                                    }
                                    let _e8943 = phi_41236_;
                                    let _e8946 = (_e8905 + (_e8875.xy * _e8904));
                                    let _e8948 = global.member_22;
                                    let _e8949 = _e8948.xy;
                                    let _e8950 = (_e8949 * 0.5f);
                                    let _e8951 = (_e8905 + _e8950);
                                    let _e8953 = ((_e8905 + _e8904) - _e8950);
                                    let _e8958 = vec4<f32>(_e8951.x, _e8951.y, _e8953.x, _e8953.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8961 = local_98;
                                            let _e8962 = i32(_e8961);
                                            if (_e8962 > 0i) {
                                                let _e8965 = global_3;
                                                let _e8969 = global.member_10[3u];
                                                let _e8977 = (fract((52.982918f * fract(dot((_e8965.xy + vec2((5.588238f * _e8969))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_41252_ = vec2<f32>(cos(_e8977), sin(_e8977));
                                                phi_41250_ = 0f;
                                                phi_41249_ = 0f;
                                                phi_41248_ = 0i;
                                                loop {
                                                    let _e8984 = phi_41252_;
                                                    let _e8986 = phi_41250_;
                                                    let _e8988 = phi_41249_;
                                                    let _e8990 = phi_41248_;
                                                    local_99 = _e8988;
                                                    local_100 = _e8986;
                                                    if (_e8990 < _e8962) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8994 = ((f32(_e8990) + 0.5f) * (1f / f32(_e8962)));
                                                        let _e8998 = (1f - (0.5f * _e8994));
                                                        let _e9003 = clamp((_e8946 + ((_e8984 * sqrt(_e8994)) * (_e8949 * _e8943))), _e8958.xy, _e8958.zw);
                                                        let _e9008 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9003.x, _e9003.y, _e8907).xy, _e8907);
                                                        phi_41252_ = vec2<f32>(((_e8984.x * -0.7373688f) - (_e8984.y * 0.6754903f)), ((_e8984.x * 0.6754903f) + (_e8984.y * -0.7373688f)));
                                                        phi_41250_ = (_e8986 + _e8998);
                                                        phi_41249_ = (_e8988 + (_e8998 * _e9008));
                                                        phi_41248_ = (_e8990 + 1i);
                                                    }
                                                }
                                                let _e9023 = local_99;
                                                let _e9025 = local_100;
                                                phi_41251_ = (_e9023 / _e9025);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9030 = global.member_22[2u];
                                                    let _e9031 = i32(_e9030);
                                                    if (_e9031 <= 0i) {
                                                        let _e9035 = clamp(_e8946, _e8958.xy, _e8958.zw);
                                                        let _e9040 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9035.x, _e9035.y, _e8907).xy, _e8907);
                                                        phi_41247_ = _e9040;
                                                        break;
                                                    }
                                                    let _e9042 = ((_e8946 / _e8949) + vec2<f32>(0.5f, 0.5f));
                                                    let _e9043 = floor(_e9042);
                                                    let _e9044 = (_e9042 - _e9043);
                                                    let _e9046 = (_e9031 == 1i);
                                                    if _e9046 {
                                                        let _e9047 = (_e9044 * 2f);
                                                        local_32[0i] = (vec2<f32>(3f, 3f) - _e9047);
                                                        local_32[1i] = (vec2<f32>(1f, 1f) + _e9047);
                                                        let _e9053 = local_32[0i];
                                                        local_33[0i] = (((vec2<f32>(2f, 2f) - _e9044) / _e9053) - vec2<f32>(1f, 1f));
                                                        let _e9057 = local_32[1i];
                                                        local_33[1i] = ((_e9044 / _e9057) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e9061 = (_e9044 * 3f);
                                                        local_32[0i] = (vec2<f32>(4f, 4f) - _e9061);
                                                        local_32[1i] = vec2<f32>(7f, 7f);
                                                        local_32[2i] = (vec2<f32>(1f, 1f) + _e9061);
                                                        let _e9069 = local_32[0i];
                                                        local_33[0i] = (((vec2<f32>(3f, 3f) - (_e9044 * 2f)) / _e9069) - vec2<f32>(2f, 2f));
                                                        let _e9074 = local_32[1i];
                                                        local_33[1i] = ((vec2<f32>(3f, 3f) + _e9044) / _e9074);
                                                        let _e9077 = local_32[2i];
                                                        local_33[2i] = ((_e9044 / _e9077) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e9082 = select(3i, 2i, _e9046);
                                                    phi_41240_ = 0f;
                                                    phi_41237_ = 0i;
                                                    loop {
                                                        let _e9084 = phi_41240_;
                                                        let _e9086 = phi_41237_;
                                                        local_101 = _e9084;
                                                        if (_e9086 < _e9082) {
                                                            phi_41246_ = _e9084;
                                                            phi_41243_ = 0i;
                                                            loop {
                                                                let _e9089 = phi_41246_;
                                                                let _e9091 = phi_41243_;
                                                                local_149 = _e9089;
                                                                if (_e9091 < _e9082) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e9095 = local_33[_e9091][0u];
                                                                    let _e9098 = local_33[_e9086][1u];
                                                                    let _e9104 = clamp((_e8949 * ((_e9043 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9095, _e9098))), _e8958.xy, _e8958.zw);
                                                                    let _e9107 = local_32[_e9091][0u];
                                                                    let _e9110 = local_32[_e9086][1u];
                                                                    let _e9116 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9104.x, _e9104.y, _e8907).xy, _e8907);
                                                                    phi_41246_ = (_e9089 + ((_e9107 * _e9110) * _e9116));
                                                                    phi_41243_ = (_e9091 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15289 = local_149;
                                                            phi_41240_ = _e15289;
                                                            phi_41237_ = (_e9086 + 1i);
                                                        }
                                                    }
                                                    let _e9122 = local_101;
                                                    phi_41247_ = (_e9122 * select(0.0069444445f, 0.0625f, _e9046));
                                                    break;
                                                }
                                            }
                                            let _e9125 = phi_41247_;
                                            phi_41251_ = _e9125;
                                            break;
                                        }
                                    }
                                    let _e9127 = phi_41251_;
                                    phi_41253_ = _e9127;
                                    break;
                                }
                            }
                            let _e9129 = phi_41253_;
                            if (_e9129 <= 0f) {
                                phi_41309_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_41256_ = vec3<f32>(1f, 1f, 1f);
                            phi_41255_ = vec3<f32>(0f, 0f, 0f);
                            phi_41254_ = 0i;
                            loop {
                                let _e9132 = phi_41256_;
                                let _e9134 = phi_41255_;
                                let _e9136 = phi_41254_;
                                local_153 = _e9134;
                                if (_e9136 < 4i) {
                                    local_34 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e9139 = local_34[_e9136];
                                    let _e9143 = global_24.member_1[1u];
                                    let _e9146 = ((_e9139 * 1000f) / (0.6f + (6f * _e9143)));
                                    let _e9148 = (-(_e9146) * _e9146);
                                    let _e9171 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9148 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9148 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9148 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9148 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9148 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9148 * 0.13495277f))));
                                    local_35 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e9174 = local_35[_e9136];
                                    let _e9176 = (_e8862 + (_e1433 * _e9174));
                                    local_150 = _e9171;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e9183 = local_102;
                                            let _e9184 = (_e9183 * vec4<f32>(_e9176.x, _e9176.y, _e9176.z, 1f));
                                            let _e9186 = (_e9184.x < 0f);
                                            phi_25494_ = _e9186;
                                            if !(_e9186) {
                                                phi_25494_ = (_e9184.x > 1f);
                                            }
                                            let _e9190 = phi_25494_;
                                            phi_25501_ = _e9190;
                                            if !(_e9190) {
                                                phi_25501_ = (_e9184.y < 0f);
                                            }
                                            let _e9195 = phi_25501_;
                                            phi_25508_ = _e9195;
                                            if !(_e9195) {
                                                phi_25508_ = (_e9184.y > 1f);
                                            }
                                            let _e9200 = phi_25508_;
                                            if _e9200 {
                                                phi_41286_ = 1f;
                                                break;
                                            }
                                            let _e9202 = local_103;
                                            let _e9206 = local_104;
                                            let _e9212 = global.member_23;
                                            let _e9213 = _e9212.xy;
                                            let _e9214 = (vec2<f32>(f32((_e9202 & 1i)), f32((_e9206 >> bitcast<u32>(1i)))) * _e9213);
                                            let _e9216 = min(_e9184.z, 1f);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9220 = global.member_25[2u];
                                                    local_108 = _e9220;
                                                    if (_e9220 <= 0f) {
                                                        let _e9224 = global.member_22[2u];
                                                        phi_41269_ = _e9224;
                                                        break;
                                                    }
                                                    let _e9227 = global.member_14[0i];
                                                    let _e9229 = local_105;
                                                    let _e9233 = local_106;
                                                    let _e9237 = local_107;
                                                    let _e9253 = global.member_25[3u];
                                                    phi_41269_ = max((_e9253 * (length(vec3<f32>(_e9229[0].x, _e9233[1].x, _e9237[2].x)) / length(vec3<f32>(_e9227[0].x, _e9227[1].x, _e9227[2].x)))), min(_e9253, 1f));
                                                    break;
                                                }
                                            }
                                            let _e9258 = phi_41269_;
                                            let _e9261 = (_e9214 + (_e9184.xy * _e9213));
                                            let _e9263 = global.member_22;
                                            let _e9264 = _e9263.xy;
                                            let _e9265 = (_e9264 * 0.5f);
                                            let _e9266 = (_e9214 + _e9265);
                                            let _e9268 = ((_e9214 + _e9213) - _e9265);
                                            let _e9273 = vec4<f32>(_e9266.x, _e9266.y, _e9268.x, _e9268.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9276 = local_108;
                                                    let _e9277 = i32(_e9276);
                                                    if (_e9277 > 0i) {
                                                        let _e9280 = global_3;
                                                        let _e9284 = global.member_10[3u];
                                                        let _e9292 = (fract((52.982918f * fract(dot((_e9280.xy + vec2((5.588238f * _e9284))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                        phi_41285_ = vec2<f32>(cos(_e9292), sin(_e9292));
                                                        phi_41283_ = 0f;
                                                        phi_41282_ = 0f;
                                                        phi_41281_ = 0i;
                                                        loop {
                                                            let _e9299 = phi_41285_;
                                                            let _e9301 = phi_41283_;
                                                            let _e9303 = phi_41282_;
                                                            let _e9305 = phi_41281_;
                                                            local_109 = _e9303;
                                                            local_110 = _e9301;
                                                            if (_e9305 < _e9277) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e9309 = ((f32(_e9305) + 0.5f) * (1f / f32(_e9277)));
                                                                let _e9313 = (1f - (0.5f * _e9309));
                                                                let _e9318 = clamp((_e9261 + ((_e9299 * sqrt(_e9309)) * (_e9264 * _e9258))), _e9273.xy, _e9273.zw);
                                                                let _e9323 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9318.x, _e9318.y, _e9216).xy, _e9216);
                                                                phi_41285_ = vec2<f32>(((_e9299.x * -0.7373688f) - (_e9299.y * 0.6754903f)), ((_e9299.x * 0.6754903f) + (_e9299.y * -0.7373688f)));
                                                                phi_41283_ = (_e9301 + _e9313);
                                                                phi_41282_ = (_e9303 + (_e9313 * _e9323));
                                                                phi_41281_ = (_e9305 + 1i);
                                                            }
                                                        }
                                                        let _e9338 = local_109;
                                                        let _e9340 = local_110;
                                                        phi_41284_ = (_e9338 / _e9340);
                                                        break;
                                                    }
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e9345 = global.member_22[2u];
                                                            let _e9346 = i32(_e9345);
                                                            if (_e9346 <= 0i) {
                                                                let _e9350 = clamp(_e9261, _e9273.xy, _e9273.zw);
                                                                let _e9355 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9350.x, _e9350.y, _e9216).xy, _e9216);
                                                                phi_41280_ = _e9355;
                                                                break;
                                                            }
                                                            let _e9357 = ((_e9261 / _e9264) + vec2<f32>(0.5f, 0.5f));
                                                            let _e9358 = floor(_e9357);
                                                            let _e9359 = (_e9357 - _e9358);
                                                            let _e9361 = (_e9346 == 1i);
                                                            if _e9361 {
                                                                let _e9362 = (_e9359 * 2f);
                                                                local_30[0i] = (vec2<f32>(3f, 3f) - _e9362);
                                                                local_30[1i] = (vec2<f32>(1f, 1f) + _e9362);
                                                                let _e9368 = local_30[0i];
                                                                local_31[0i] = (((vec2<f32>(2f, 2f) - _e9359) / _e9368) - vec2<f32>(1f, 1f));
                                                                let _e9372 = local_30[1i];
                                                                local_31[1i] = ((_e9359 / _e9372) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e9376 = (_e9359 * 3f);
                                                                local_30[0i] = (vec2<f32>(4f, 4f) - _e9376);
                                                                local_30[1i] = vec2<f32>(7f, 7f);
                                                                local_30[2i] = (vec2<f32>(1f, 1f) + _e9376);
                                                                let _e9384 = local_30[0i];
                                                                local_31[0i] = (((vec2<f32>(3f, 3f) - (_e9359 * 2f)) / _e9384) - vec2<f32>(2f, 2f));
                                                                let _e9389 = local_30[1i];
                                                                local_31[1i] = ((vec2<f32>(3f, 3f) + _e9359) / _e9389);
                                                                let _e9392 = local_30[2i];
                                                                local_31[2i] = ((_e9359 / _e9392) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e9397 = select(3i, 2i, _e9361);
                                                            phi_41273_ = 0f;
                                                            phi_41270_ = 0i;
                                                            loop {
                                                                let _e9399 = phi_41273_;
                                                                let _e9401 = phi_41270_;
                                                                local_111 = _e9399;
                                                                if (_e9401 < _e9397) {
                                                                    phi_41279_ = _e9399;
                                                                    phi_41276_ = 0i;
                                                                    loop {
                                                                        let _e9404 = phi_41279_;
                                                                        let _e9406 = phi_41276_;
                                                                        local_152 = _e9404;
                                                                        if (_e9406 < _e9397) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e9410 = local_31[_e9406][0u];
                                                                            let _e9413 = local_31[_e9401][1u];
                                                                            let _e9419 = clamp((_e9264 * ((_e9358 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9410, _e9413))), _e9273.xy, _e9273.zw);
                                                                            let _e9422 = local_30[_e9406][0u];
                                                                            let _e9425 = local_30[_e9401][1u];
                                                                            let _e9431 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9419.x, _e9419.y, _e9216).xy, _e9216);
                                                                            phi_41279_ = (_e9404 + ((_e9422 * _e9425) * _e9431));
                                                                            phi_41276_ = (_e9406 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e15323 = local_152;
                                                                    phi_41273_ = _e15323;
                                                                    phi_41270_ = (_e9401 + 1i);
                                                                }
                                                            }
                                                            let _e9437 = local_111;
                                                            phi_41280_ = (_e9437 * select(0.0069444445f, 0.0625f, _e9361));
                                                            break;
                                                        }
                                                    }
                                                    let _e9440 = phi_41280_;
                                                    phi_41284_ = _e9440;
                                                    break;
                                                }
                                            }
                                            let _e9442 = phi_41284_;
                                            phi_41286_ = _e9442;
                                            break;
                                        }
                                    }
                                    let _e9444 = phi_41286_;
                                    local_151 = (_e9134 + ((_e9132 - _e9171) * _e9444));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e15299 = local_150;
                                    phi_41256_ = _e15299;
                                    let _e15302 = local_151;
                                    phi_41255_ = _e15302;
                                    phi_41254_ = (_e9136 + 1i);
                                }
                            }
                            let _e15333 = local_153;
                            phi_41309_ = _e15333;
                            break;
                        }
                    }
                    let _e9449 = phi_41309_;
                    phi_41310_ = _e9449;
                } else {
                    let _e9453 = global_24.member_1[1u];
                    let _e9456 = ((1200f / _e8553) / (0.6f + (6f * _e9453)));
                    let _e9458 = (-(_e9456) * _e9456);
                    phi_41310_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9458 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9458 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9458 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9458 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9458 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9458 * 0.13495277f))));
                }
                let _e9483 = phi_41310_;
                let _e9484 = dot(_e1444, _e1433);
                phi_41529_ = (_e8664 + ((_e9483 * _e2207) * (((smoothstep(0.1f, -0.3f, _e9484) * clamp((0.3f - _e9484), 0f, 1f)) * _e8541) * 2f)));
            }
            let _e9495 = phi_41529_;
            let _e9498 = global.member_13[3u];
            phi_41563_ = _e8749;
            phi_41528_ = _e9495;
            if (_e9498 > 0.5f) {
                let _e9501 = global.member_11;
                let _e9506 = global.member_11[3u];
                let _e9508 = global_3;
                let _e9509 = _e9508.xy;
                let _e9511 = global.member_12;
                let _e9516 = global.member_13;
                let _e9519 = clamp(floor((_e9509 * _e9511.xy)), vec2<f32>(0f, 0f), (_e9516.xy - vec2<f32>(1f, 1f)));
                let _e9524 = global.member_12[2u];
                let _e9528 = global.member_12[3u];
                let _e9533 = global.member_13[2u];
                let _e9538 = global.member_13[1u];
                let _e9544 = global.member_13[0u];
                let _e9548 = u32(((((clamp(floor(((log2(max((dot(_e9501.xyz, _e1437) + _e9506), 0.000001f)) * _e9524) + _e9528)), 0f, (_e9533 - 1f)) * _e9538) + _e9519.y) * _e9544) + _e9519.x));
                let _e9555 = global_22.member[(_e9548 >> bitcast<u32>(2i))][(_e9548 & 3u)];
                let _e9556 = (_e9555 & 65535u);
                phi_41594_ = _e8749;
                phi_41530_ = _e9495;
                phi_41342_ = _e9556;
                loop {
                    let _e9560 = phi_41594_;
                    let _e9562 = phi_41530_;
                    let _e9564 = phi_41342_;
                    local_165 = _e9560;
                    local_166 = _e9562;
                    if (_e9564 < (_e9556 + (_e9555 >> bitcast<u32>(16i)))) {
                        let _e9567 = (_e9564 / 3u);
                        let _e9574 = global_23.member[(_e9567 >> bitcast<u32>(2i))][(_e9567 & 3u)];
                        let _e9580 = ((_e9574 >> bitcast<u32>(((_e9564 - (_e9567 * 3u)) * 10u))) & 1023u);
                        let _e9583 = global_18.member[_e9580];
                        let _e9585 = (_e9583.xyz - _e1437);
                        let _e9586 = dot(_e9585, _e9585);
                        let _e9588 = (_e9586 * _e9583.w);
                        let _e9591 = clamp((1f - (_e9588 * _e9588)), 0f, 1f);
                        let _e9594 = (_e9585 * inverseSqrt(max(_e9586, 0.00000001f)));
                        let _e9597 = global_20.member[_e9580];
                        let _e9600 = global_21.member[_e9580];
                        let _e9608 = clamp(((dot(-(_e9594), _e9600.xyz) * _e9597.w) + _e9600.w), 0f, 1f);
                        let _e9615 = (_e9597.xyz * ((((_e9591 * _e9591) * _e9608) * _e9608) / max(_e9586, 0.0001f)));
                        if _e1447 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e9619 = global.member_21[2u];
                                    let _e9620 = u32(_e9619);
                                    if (_e9580 < _e9620) {
                                        let _e9624 = global.member_26[_e9580];
                                        let _e9627 = global.member_15[_e9580];
                                        let _e9636 = (_e9624.z * max((_e9627 * vec4<f32>(_e1437.x, _e1437.y, _e1437.z, 1f)).w, 0f));
                                        let _e9639 = global.member_25[0u];
                                        let _e9645 = global.member_25[1u];
                                        let _e9648 = ((_e1437 + (_e1444 * (_e9636 * _e9639))) + (_e9594 * (_e9636 * _e9645)));
                                        let _e9653 = (_e9627 * vec4<f32>(_e9648.x, _e9648.y, _e9648.z, 1f));
                                        if (_e9653.w <= 0f) {
                                            phi_41657_ = 1f;
                                            break;
                                        }
                                        let _e9658 = (_e9653.xyz / vec3(_e9653.w));
                                        let _e9660 = (_e9658.x < 0f);
                                        phi_26253_ = _e9660;
                                        if !(_e9660) {
                                            phi_26253_ = (_e9658.x > 1f);
                                        }
                                        let _e9664 = phi_26253_;
                                        phi_26260_ = _e9664;
                                        if !(_e9664) {
                                            phi_26260_ = (_e9658.y < 0f);
                                        }
                                        let _e9669 = phi_26260_;
                                        phi_26267_ = _e9669;
                                        if !(_e9669) {
                                            phi_26267_ = (_e9658.y > 1f);
                                        }
                                        let _e9674 = phi_26267_;
                                        phi_26274_ = _e9674;
                                        if !(_e9674) {
                                            phi_26274_ = (_e9658.z > 1f);
                                        }
                                        let _e9679 = phi_26274_;
                                        if _e9679 {
                                            phi_41657_ = 1f;
                                            break;
                                        }
                                        let _e9682 = _e9624.xy;
                                        let _e9684 = global.member_23;
                                        let _e9685 = _e9684.zw;
                                        let _e9688 = global.member_25[3u];
                                        let _e9690 = (_e9682 + (_e9658.xy * _e9685));
                                        let _e9692 = global.member_22;
                                        let _e9693 = _e9692.xy;
                                        let _e9694 = (_e9693 * 0.5f);
                                        let _e9695 = (_e9682 + _e9694);
                                        let _e9697 = ((_e9682 + _e9685) - _e9694);
                                        let _e9702 = vec4<f32>(_e9695.x, _e9695.y, _e9697.x, _e9697.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e9706 = global.member_25[2u];
                                                let _e9707 = i32(_e9706);
                                                if (_e9707 > 0i) {
                                                    let _e9712 = global.member_10[3u];
                                                    let _e9720 = (fract((52.982918f * fract(dot((_e9509 + vec2((5.588238f * _e9712))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                    phi_41656_ = vec2<f32>(cos(_e9720), sin(_e9720));
                                                    phi_41654_ = 0f;
                                                    phi_41653_ = 0f;
                                                    phi_41652_ = 0i;
                                                    loop {
                                                        let _e9727 = phi_41656_;
                                                        let _e9729 = phi_41654_;
                                                        let _e9731 = phi_41653_;
                                                        let _e9733 = phi_41652_;
                                                        local_112 = _e9731;
                                                        local_113 = _e9729;
                                                        if (_e9733 < _e9707) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9737 = ((f32(_e9733) + 0.5f) * (1f / f32(_e9707)));
                                                            let _e9741 = (1f - (0.5f * _e9737));
                                                            let _e9746 = clamp((_e9690 + ((_e9727 * sqrt(_e9737)) * (_e9693 * _e9688))), _e9702.xy, _e9702.zw);
                                                            let _e9751 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9746.x, _e9746.y, _e9658.z).xy, _e9658.z);
                                                            phi_41656_ = vec2<f32>(((_e9727.x * -0.7373688f) - (_e9727.y * 0.6754903f)), ((_e9727.x * 0.6754903f) + (_e9727.y * -0.7373688f)));
                                                            phi_41654_ = (_e9729 + _e9741);
                                                            phi_41653_ = (_e9731 + (_e9741 * _e9751));
                                                            phi_41652_ = (_e9733 + 1i);
                                                        }
                                                    }
                                                    let _e9766 = local_112;
                                                    let _e9768 = local_113;
                                                    phi_41655_ = (_e9766 / _e9768);
                                                    break;
                                                }
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e9773 = global.member_22[2u];
                                                        let _e9774 = i32(_e9773);
                                                        if (_e9774 <= 0i) {
                                                            let _e9778 = clamp(_e9690, _e9702.xy, _e9702.zw);
                                                            let _e9783 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9778.x, _e9778.y, _e9658.z).xy, _e9658.z);
                                                            phi_41651_ = _e9783;
                                                            break;
                                                        }
                                                        let _e9785 = ((_e9690 / _e9693) + vec2<f32>(0.5f, 0.5f));
                                                        let _e9786 = floor(_e9785);
                                                        let _e9787 = (_e9785 - _e9786);
                                                        let _e9789 = (_e9774 == 1i);
                                                        if _e9789 {
                                                            let _e9790 = (_e9787 * 2f);
                                                            local_26[0i] = (vec2<f32>(3f, 3f) - _e9790);
                                                            local_26[1i] = (vec2<f32>(1f, 1f) + _e9790);
                                                            let _e9796 = local_26[0i];
                                                            local_27[0i] = (((vec2<f32>(2f, 2f) - _e9787) / _e9796) - vec2<f32>(1f, 1f));
                                                            let _e9800 = local_26[1i];
                                                            local_27[1i] = ((_e9787 / _e9800) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e9804 = (_e9787 * 3f);
                                                            local_26[0i] = (vec2<f32>(4f, 4f) - _e9804);
                                                            local_26[1i] = vec2<f32>(7f, 7f);
                                                            local_26[2i] = (vec2<f32>(1f, 1f) + _e9804);
                                                            let _e9812 = local_26[0i];
                                                            local_27[0i] = (((vec2<f32>(3f, 3f) - (_e9787 * 2f)) / _e9812) - vec2<f32>(2f, 2f));
                                                            let _e9817 = local_26[1i];
                                                            local_27[1i] = ((vec2<f32>(3f, 3f) + _e9787) / _e9817);
                                                            let _e9820 = local_26[2i];
                                                            local_27[2i] = ((_e9787 / _e9820) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e9825 = select(3i, 2i, _e9789);
                                                        phi_41644_ = 0f;
                                                        phi_41641_ = 0i;
                                                        loop {
                                                            let _e9827 = phi_41644_;
                                                            let _e9829 = phi_41641_;
                                                            local_114 = _e9827;
                                                            if (_e9829 < _e9825) {
                                                                phi_41650_ = _e9827;
                                                                phi_41647_ = 0i;
                                                                loop {
                                                                    let _e9832 = phi_41650_;
                                                                    let _e9834 = phi_41647_;
                                                                    local_156 = _e9832;
                                                                    if (_e9834 < _e9825) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e9838 = local_27[_e9834][0u];
                                                                        let _e9841 = local_27[_e9829][1u];
                                                                        let _e9847 = clamp((_e9693 * ((_e9786 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9838, _e9841))), _e9702.xy, _e9702.zw);
                                                                        let _e9850 = local_26[_e9834][0u];
                                                                        let _e9853 = local_26[_e9829][1u];
                                                                        let _e9859 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9847.x, _e9847.y, _e9658.z).xy, _e9658.z);
                                                                        phi_41650_ = (_e9832 + ((_e9850 * _e9853) * _e9859));
                                                                        phi_41647_ = (_e9834 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e15355 = local_156;
                                                                phi_41644_ = _e15355;
                                                                phi_41641_ = (_e9829 + 1i);
                                                            }
                                                        }
                                                        let _e9865 = local_114;
                                                        phi_41651_ = (_e9865 * select(0.0069444445f, 0.0625f, _e9789));
                                                        break;
                                                    }
                                                }
                                                let _e9868 = phi_41651_;
                                                phi_41655_ = _e9868;
                                                break;
                                            }
                                        }
                                        let _e9870 = phi_41655_;
                                        phi_41657_ = _e9870;
                                        break;
                                    }
                                    let _e9871 = (_e9580 - _e9620);
                                    let _e9874 = global.member_21[3u];
                                    if (_e9871 >= u32(_e9874)) {
                                        phi_41657_ = 1f;
                                        break;
                                    }
                                    let _e9879 = global.member_27[_e9871];
                                    let _e9882 = global.member_28[_e9871];
                                    let _e9884 = _e9879.xyz;
                                    let _e9887 = (_e9879.w * length((_e1437 - _e9884)));
                                    let _e9890 = global.member_25[0u];
                                    let _e9896 = global.member_25[1u];
                                    let _e9900 = (((_e1437 + (_e1444 * (_e9887 * _e9890))) + (_e9594 * (_e9887 * _e9896))) - _e9884);
                                    let _e9901 = abs(_e9900);
                                    let _e9904 = (_e9901.x >= _e9901.y);
                                    phi_26346_ = _e9904;
                                    if _e9904 {
                                        phi_26346_ = (_e9901.x >= _e9901.z);
                                    }
                                    let _e9908 = phi_26346_;
                                    if _e9908 {
                                        phi_41623_ = select(1i, 0i, (_e9900.x > 0f));
                                        phi_41621_ = _e9901.x;
                                    } else {
                                        let _e9913 = (_e9901.y >= _e9901.z);
                                        if _e9913 {
                                            phi_41624_ = select(3i, 2i, (_e9900.y > 0f));
                                        } else {
                                            phi_41624_ = select(5i, 4i, (_e9900.z > 0f));
                                        }
                                        let _e9921 = phi_41624_;
                                        phi_41623_ = _e9921;
                                        phi_41621_ = select(_e9901.z, _e9901.y, _e9913);
                                    }
                                    let _e9924 = phi_41623_;
                                    let _e9926 = phi_41621_;
                                    if (_e9926 <= 0f) {
                                        phi_41657_ = 1f;
                                        break;
                                    }
                                    local_28 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e9929 = local_28[_e9924];
                                    local_29 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e9932 = local_29[_e9924];
                                    let _e9937 = global.member_24[2u];
                                    let _e9940 = (vec2<f32>(dot(_e9900, _e9929), dot(_e9900, _e9932)) / vec2((_e9926 * _e9937)));
                                    let _e9944 = (_e9882.z + (_e9882.w / _e9926));
                                    if (_e9944 > 1f) {
                                        phi_41657_ = 1f;
                                        break;
                                    }
                                    let _e9959 = global.member_24;
                                    let _e9960 = _e9959.xy;
                                    let _e9962 = (_e9882.xy + (vec2<f32>(f32((_e9924 - (i32(floor((f32(_e9924) / f32(3i)))) * 3i))), f32((_e9924 / 3i))) * _e9960));
                                    let _e9972 = global.member_25[3u];
                                    let _e9974 = (_e9962 + (vec2<f32>((0.5f + (0.5f * _e9940.x)), (0.5f - (0.5f * _e9940.y))) * _e9960));
                                    let _e9976 = global.member_22;
                                    let _e9977 = _e9976.xy;
                                    let _e9978 = (_e9977 * 0.5f);
                                    let _e9979 = (_e9962 + _e9978);
                                    let _e9981 = ((_e9962 + _e9960) - _e9978);
                                    let _e9986 = vec4<f32>(_e9979.x, _e9979.y, _e9981.x, _e9981.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e9990 = global.member_25[2u];
                                            let _e9991 = i32(_e9990);
                                            if (_e9991 > 0i) {
                                                let _e9996 = global.member_10[3u];
                                                let _e10004 = (fract((52.982918f * fract(dot((_e9509 + vec2((5.588238f * _e9996))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_41640_ = vec2<f32>(cos(_e10004), sin(_e10004));
                                                phi_41638_ = 0f;
                                                phi_41637_ = 0f;
                                                phi_41636_ = 0i;
                                                loop {
                                                    let _e10011 = phi_41640_;
                                                    let _e10013 = phi_41638_;
                                                    let _e10015 = phi_41637_;
                                                    let _e10017 = phi_41636_;
                                                    local_115 = _e10015;
                                                    local_116 = _e10013;
                                                    if (_e10017 < _e9991) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10021 = ((f32(_e10017) + 0.5f) * (1f / f32(_e9991)));
                                                        let _e10025 = (1f - (0.5f * _e10021));
                                                        let _e10030 = clamp((_e9974 + ((_e10011 * sqrt(_e10021)) * (_e9977 * _e9972))), _e9986.xy, _e9986.zw);
                                                        let _e10035 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10030.x, _e10030.y, _e9944).xy, _e9944);
                                                        phi_41640_ = vec2<f32>(((_e10011.x * -0.7373688f) - (_e10011.y * 0.6754903f)), ((_e10011.x * 0.6754903f) + (_e10011.y * -0.7373688f)));
                                                        phi_41638_ = (_e10013 + _e10025);
                                                        phi_41637_ = (_e10015 + (_e10025 * _e10035));
                                                        phi_41636_ = (_e10017 + 1i);
                                                    }
                                                }
                                                let _e10050 = local_115;
                                                let _e10052 = local_116;
                                                phi_41639_ = (_e10050 / _e10052);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e10057 = global.member_22[2u];
                                                    let _e10058 = i32(_e10057);
                                                    if (_e10058 <= 0i) {
                                                        let _e10062 = clamp(_e9974, _e9986.xy, _e9986.zw);
                                                        let _e10067 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10062.x, _e10062.y, _e9944).xy, _e9944);
                                                        phi_41635_ = _e10067;
                                                        break;
                                                    }
                                                    let _e10069 = ((_e9974 / _e9977) + vec2<f32>(0.5f, 0.5f));
                                                    let _e10070 = floor(_e10069);
                                                    let _e10071 = (_e10069 - _e10070);
                                                    let _e10073 = (_e10058 == 1i);
                                                    if _e10073 {
                                                        let _e10074 = (_e10071 * 2f);
                                                        local_24[0i] = (vec2<f32>(3f, 3f) - _e10074);
                                                        local_24[1i] = (vec2<f32>(1f, 1f) + _e10074);
                                                        let _e10080 = local_24[0i];
                                                        local_25[0i] = (((vec2<f32>(2f, 2f) - _e10071) / _e10080) - vec2<f32>(1f, 1f));
                                                        let _e10084 = local_24[1i];
                                                        local_25[1i] = ((_e10071 / _e10084) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e10088 = (_e10071 * 3f);
                                                        local_24[0i] = (vec2<f32>(4f, 4f) - _e10088);
                                                        local_24[1i] = vec2<f32>(7f, 7f);
                                                        local_24[2i] = (vec2<f32>(1f, 1f) + _e10088);
                                                        let _e10096 = local_24[0i];
                                                        local_25[0i] = (((vec2<f32>(3f, 3f) - (_e10071 * 2f)) / _e10096) - vec2<f32>(2f, 2f));
                                                        let _e10101 = local_24[1i];
                                                        local_25[1i] = ((vec2<f32>(3f, 3f) + _e10071) / _e10101);
                                                        let _e10104 = local_24[2i];
                                                        local_25[2i] = ((_e10071 / _e10104) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e10109 = select(3i, 2i, _e10073);
                                                    phi_41628_ = 0f;
                                                    phi_41625_ = 0i;
                                                    loop {
                                                        let _e10111 = phi_41628_;
                                                        let _e10113 = phi_41625_;
                                                        local_117 = _e10111;
                                                        if (_e10113 < _e10109) {
                                                            phi_41634_ = _e10111;
                                                            phi_41631_ = 0i;
                                                            loop {
                                                                let _e10116 = phi_41634_;
                                                                let _e10118 = phi_41631_;
                                                                local_157 = _e10116;
                                                                if (_e10118 < _e10109) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e10122 = local_25[_e10118][0u];
                                                                    let _e10125 = local_25[_e10113][1u];
                                                                    let _e10131 = clamp((_e9977 * ((_e10070 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10122, _e10125))), _e9986.xy, _e9986.zw);
                                                                    let _e10134 = local_24[_e10118][0u];
                                                                    let _e10137 = local_24[_e10113][1u];
                                                                    let _e10143 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10131.x, _e10131.y, _e9944).xy, _e9944);
                                                                    phi_41634_ = (_e10116 + ((_e10134 * _e10137) * _e10143));
                                                                    phi_41631_ = (_e10118 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15374 = local_157;
                                                            phi_41628_ = _e15374;
                                                            phi_41625_ = (_e10113 + 1i);
                                                        }
                                                    }
                                                    let _e10149 = local_117;
                                                    phi_41635_ = (_e10149 * select(0.0069444445f, 0.0625f, _e10073));
                                                    break;
                                                }
                                            }
                                            let _e10152 = phi_41635_;
                                            phi_41639_ = _e10152;
                                            break;
                                        }
                                    }
                                    let _e10154 = phi_41639_;
                                    phi_41657_ = _e10154;
                                    break;
                                }
                            }
                            let _e10156 = phi_41657_;
                            phi_41658_ = _e10156;
                        } else {
                            phi_41658_ = 1f;
                        }
                        let _e10158 = phi_41658_;
                        let _e10160 = dot(_e8592, _e9594);
                        let _e10162 = vec3<f32>(dot(_e8585, _e9594), _e10160, dot(_e8599, _e9594));
                        if _e8536 {
                            let _e10163 = clamp(_e10162, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e10167 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e10163 * _e10163)), vec3<f32>(0f, 0f, 0f)));
                            phi_41660_ = vec3<f32>(0f, 0f, 0f);
                            phi_41659_ = 0i;
                            loop {
                                let _e10169 = phi_41660_;
                                let _e10171 = phi_41659_;
                                local_118 = _e10169;
                                if (_e10171 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e10176 = local_3[_e10171];
                                    let _e10179 = local_2[_e10171];
                                    let _e10183 = local_3[_e10171];
                                    let _e10185 = local_2[_e10171];
                                    let _e10193 = local_1[_e10171];
                                    let _e10196 = local[_e10171];
                                    let _e10200 = local_1[_e10171];
                                    let _e10202 = local[_e10171];
                                    phi_41660_ = (_e10169 + ((((max(_e10163, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e10163 * _e10176) - (_e10167 * _e10179)), vec3<f32>(0f, 0f, 0f)) + max(((_e10163 * _e10183) + (_e10167 * _e10185)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e10163 * _e10193) - (_e10167 * _e10196)), vec3<f32>(0f, 0f, 0f)) + max(((_e10163 * _e10200) + (_e10167 * _e10202)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e10171 == 0i))));
                                    phi_41659_ = (_e10171 + 1i);
                                }
                            }
                            let _e10216 = local_118;
                            phi_41661_ = mix(max(_e10162, vec3<f32>(0f, 0f, 0f)), _e10216, _e8524);
                        } else {
                            phi_41661_ = vec3(max(_e10160, 0f));
                        }
                        let _e10221 = phi_41661_;
                        let _e10224 = (_e9562 + ((_e10221 * _e9615) * _e10158));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e10227 = normalize((_e9594 + _e1439));
                                let _e10229 = clamp(dot(_e8513, _e9594), 0f, 1f);
                                if (_e10229 <= 0f) {
                                    phi_41709_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e10232 = clamp(dot(_e8513, _e10227), 0f, 1f);
                                let _e10242 = global_24.member_2[0u];
                                let _e10244 = clamp((_e4484 * _e10242), 0.045f, 1f);
                                let _e10245 = (_e10244 * _e10244);
                                let _e10246 = (_e10245 * _e10245);
                                let _e10247 = (_e10232 * _e10232);
                                let _e10250 = ((_e10247 * (_e10246 - 1f)) + 1f);
                                let _e10254 = (_e8515 * _e8515);
                                let _e10255 = (1f - _e10246);
                                let _e10260 = (_e10229 * _e10229);
                                let _e10268 = ((_e10246 / ((3.1415927f * _e10250) * _e10250)) * (0.5f / max(((_e10229 * sqrt(((_e10254 * _e10255) + _e10246))) + (_e8515 * sqrt(((_e10260 * _e10255) + _e10246)))), 0.00001f)));
                                let _e10271 = global_24.member_2[3u];
                                phi_41708_ = _e10268;
                                if (_e10271 > 0.5f) {
                                    let _e10275 = global_24.member_2[1u];
                                    let _e10277 = clamp((_e4484 * _e10275), 0.045f, 1f);
                                    let _e10278 = (_e10277 * _e10277);
                                    let _e10279 = (_e10278 * _e10278);
                                    let _e10282 = ((_e10247 * (_e10279 - 1f)) + 1f);
                                    let _e10286 = (1f - _e10279);
                                    let _e10301 = global_24.member_2[2u];
                                    phi_41708_ = mix(_e10268, ((_e10279 / ((3.1415927f * _e10282) * _e10282)) * (0.5f / max(((_e10229 * sqrt(((_e10254 * _e10286) + _e10279))) + (_e8515 * sqrt(((_e10260 * _e10286) + _e10279)))), 0.00001f))), _e10301);
                                }
                                let _e10304 = phi_41708_;
                                phi_41709_ = ((_e8519 + ((vec3<f32>(1f, 1f, 1f) - _e8519) * pow((1f - clamp(dot(_e1439, _e10227), 0f, 1f)), 5f))) * ((_e10304 * 3.1415927f) * _e10229));
                                break;
                            }
                        }
                        let _e10309 = phi_41709_;
                        local_154 = (_e9560 + ((_e10309 * _e9615) * _e10158));
                        phi_23203_ = _e8542;
                        if _e8542 {
                            phi_23203_ = (dot(_e1444, _e9594) < 0.1f);
                        }
                        let _e10316 = phi_23203_;
                        phi_43506_ = _e10224;
                        if _e10316 {
                            if _e1447 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e10320 = global.member_21[2u];
                                        let _e10323 = global.member_21[3u];
                                        if (_e9580 >= u32((_e10320 + _e10323))) {
                                            let _e10330 = global_24.member_1[1u];
                                            let _e10333 = ((1200f / _e8553) / (0.6f + (6f * _e10330)));
                                            let _e10335 = (-(_e10333) * _e10333);
                                            phi_41852_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e10335 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e10335 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e10335 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e10335 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e10335 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e10335 * 0.13495277f))));
                                            break;
                                        }
                                        let _e10360 = (_e1437 - (_e1444 * 0.004f));
                                        let _e10362 = (_e10360 + (_e9594 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e10364 = u32(_e10320);
                                                let _e10365 = (_e9580 < _e10364);
                                                local_125 = _e10365;
                                                local_129 = _e10364;
                                                if _e10365 {
                                                    let _e10368 = global.member_26[_e9580];
                                                    let _e10371 = global.member_15[_e9580];
                                                    let _e10380 = (_e10368.z * max((_e10371 * vec4<f32>(_e10362.x, _e10362.y, _e10362.z, 1f)).w, 0f));
                                                    let _e10383 = global.member_25[0u];
                                                    let _e10389 = global.member_25[1u];
                                                    let _e10392 = ((_e10362 + (_e1444 * (_e10380 * _e10383))) + (_e9594 * (_e10380 * _e10389)));
                                                    let _e10397 = (_e10371 * vec4<f32>(_e10392.x, _e10392.y, _e10392.z, 1f));
                                                    if (_e10397.w <= 0f) {
                                                        phi_41771_ = 1f;
                                                        break;
                                                    }
                                                    let _e10402 = (_e10397.xyz / vec3(_e10397.w));
                                                    let _e10404 = (_e10402.x < 0f);
                                                    phi_27720_ = _e10404;
                                                    if !(_e10404) {
                                                        phi_27720_ = (_e10402.x > 1f);
                                                    }
                                                    let _e10408 = phi_27720_;
                                                    phi_27727_ = _e10408;
                                                    if !(_e10408) {
                                                        phi_27727_ = (_e10402.y < 0f);
                                                    }
                                                    let _e10413 = phi_27727_;
                                                    phi_27734_ = _e10413;
                                                    if !(_e10413) {
                                                        phi_27734_ = (_e10402.y > 1f);
                                                    }
                                                    let _e10418 = phi_27734_;
                                                    phi_27741_ = _e10418;
                                                    if !(_e10418) {
                                                        phi_27741_ = (_e10402.z > 1f);
                                                    }
                                                    let _e10423 = phi_27741_;
                                                    if _e10423 {
                                                        phi_41771_ = 1f;
                                                        break;
                                                    }
                                                    let _e10426 = _e10368.xy;
                                                    let _e10428 = global.member_23;
                                                    let _e10429 = _e10428.zw;
                                                    let _e10432 = global.member_25[3u];
                                                    let _e10434 = (_e10426 + (_e10402.xy * _e10429));
                                                    let _e10436 = global.member_22;
                                                    let _e10437 = _e10436.xy;
                                                    let _e10438 = (_e10437 * 0.5f);
                                                    let _e10439 = (_e10426 + _e10438);
                                                    let _e10441 = ((_e10426 + _e10429) - _e10438);
                                                    let _e10446 = vec4<f32>(_e10439.x, _e10439.y, _e10441.x, _e10441.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e10450 = global.member_25[2u];
                                                            let _e10451 = i32(_e10450);
                                                            if (_e10451 > 0i) {
                                                                let _e10456 = global.member_10[3u];
                                                                let _e10464 = (fract((52.982918f * fract(dot((_e9509 + vec2((5.588238f * _e10456))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                phi_41770_ = vec2<f32>(cos(_e10464), sin(_e10464));
                                                                phi_41768_ = 0f;
                                                                phi_41767_ = 0f;
                                                                phi_41766_ = 0i;
                                                                loop {
                                                                    let _e10471 = phi_41770_;
                                                                    let _e10473 = phi_41768_;
                                                                    let _e10475 = phi_41767_;
                                                                    let _e10477 = phi_41766_;
                                                                    local_119 = _e10475;
                                                                    local_120 = _e10473;
                                                                    if (_e10477 < _e10451) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e10481 = ((f32(_e10477) + 0.5f) * (1f / f32(_e10451)));
                                                                        let _e10485 = (1f - (0.5f * _e10481));
                                                                        let _e10490 = clamp((_e10434 + ((_e10471 * sqrt(_e10481)) * (_e10437 * _e10432))), _e10446.xy, _e10446.zw);
                                                                        let _e10495 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10490.x, _e10490.y, _e10402.z).xy, _e10402.z);
                                                                        phi_41770_ = vec2<f32>(((_e10471.x * -0.7373688f) - (_e10471.y * 0.6754903f)), ((_e10471.x * 0.6754903f) + (_e10471.y * -0.7373688f)));
                                                                        phi_41768_ = (_e10473 + _e10485);
                                                                        phi_41767_ = (_e10475 + (_e10485 * _e10495));
                                                                        phi_41766_ = (_e10477 + 1i);
                                                                    }
                                                                }
                                                                let _e10510 = local_119;
                                                                let _e10512 = local_120;
                                                                phi_41769_ = (_e10510 / _e10512);
                                                                break;
                                                            }
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e10517 = global.member_22[2u];
                                                                    let _e10518 = i32(_e10517);
                                                                    if (_e10518 <= 0i) {
                                                                        let _e10522 = clamp(_e10434, _e10446.xy, _e10446.zw);
                                                                        let _e10527 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10522.x, _e10522.y, _e10402.z).xy, _e10402.z);
                                                                        phi_41765_ = _e10527;
                                                                        break;
                                                                    }
                                                                    let _e10529 = ((_e10434 / _e10437) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e10530 = floor(_e10529);
                                                                    let _e10531 = (_e10529 - _e10530);
                                                                    let _e10533 = (_e10518 == 1i);
                                                                    if _e10533 {
                                                                        let _e10534 = (_e10531 * 2f);
                                                                        local_18[0i] = (vec2<f32>(3f, 3f) - _e10534);
                                                                        local_18[1i] = (vec2<f32>(1f, 1f) + _e10534);
                                                                        let _e10540 = local_18[0i];
                                                                        local_19[0i] = (((vec2<f32>(2f, 2f) - _e10531) / _e10540) - vec2<f32>(1f, 1f));
                                                                        let _e10544 = local_18[1i];
                                                                        local_19[1i] = ((_e10531 / _e10544) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e10548 = (_e10531 * 3f);
                                                                        local_18[0i] = (vec2<f32>(4f, 4f) - _e10548);
                                                                        local_18[1i] = vec2<f32>(7f, 7f);
                                                                        local_18[2i] = (vec2<f32>(1f, 1f) + _e10548);
                                                                        let _e10556 = local_18[0i];
                                                                        local_19[0i] = (((vec2<f32>(3f, 3f) - (_e10531 * 2f)) / _e10556) - vec2<f32>(2f, 2f));
                                                                        let _e10561 = local_18[1i];
                                                                        local_19[1i] = ((vec2<f32>(3f, 3f) + _e10531) / _e10561);
                                                                        let _e10564 = local_18[2i];
                                                                        local_19[2i] = ((_e10531 / _e10564) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e10569 = select(3i, 2i, _e10533);
                                                                    phi_41758_ = 0f;
                                                                    phi_41755_ = 0i;
                                                                    loop {
                                                                        let _e10571 = phi_41758_;
                                                                        let _e10573 = phi_41755_;
                                                                        local_121 = _e10571;
                                                                        if (_e10573 < _e10569) {
                                                                            phi_41764_ = _e10571;
                                                                            phi_41761_ = 0i;
                                                                            loop {
                                                                                let _e10576 = phi_41764_;
                                                                                let _e10578 = phi_41761_;
                                                                                local_158 = _e10576;
                                                                                if (_e10578 < _e10569) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e10582 = local_19[_e10578][0u];
                                                                                    let _e10585 = local_19[_e10573][1u];
                                                                                    let _e10591 = clamp((_e10437 * ((_e10530 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10582, _e10585))), _e10446.xy, _e10446.zw);
                                                                                    let _e10594 = local_18[_e10578][0u];
                                                                                    let _e10597 = local_18[_e10573][1u];
                                                                                    let _e10603 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10591.x, _e10591.y, _e10402.z).xy, _e10402.z);
                                                                                    phi_41764_ = (_e10576 + ((_e10594 * _e10597) * _e10603));
                                                                                    phi_41761_ = (_e10578 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e15402 = local_158;
                                                                            phi_41758_ = _e15402;
                                                                            phi_41755_ = (_e10573 + 1i);
                                                                        }
                                                                    }
                                                                    let _e10609 = local_121;
                                                                    phi_41765_ = (_e10609 * select(0.0069444445f, 0.0625f, _e10533));
                                                                    break;
                                                                }
                                                            }
                                                            let _e10612 = phi_41765_;
                                                            phi_41769_ = _e10612;
                                                            break;
                                                        }
                                                    }
                                                    let _e10614 = phi_41769_;
                                                    phi_41771_ = _e10614;
                                                    break;
                                                }
                                                let _e10615 = (_e9580 - _e10364);
                                                if (_e10615 >= u32(_e10323)) {
                                                    phi_41771_ = 1f;
                                                    break;
                                                }
                                                let _e10620 = global.member_27[_e10615];
                                                let _e10623 = global.member_28[_e10615];
                                                let _e10625 = _e10620.xyz;
                                                let _e10628 = (_e10620.w * length((_e10362 - _e10625)));
                                                let _e10631 = global.member_25[0u];
                                                let _e10637 = global.member_25[1u];
                                                let _e10641 = (((_e10362 + (_e1444 * (_e10628 * _e10631))) + (_e9594 * (_e10628 * _e10637))) - _e10625);
                                                let _e10642 = abs(_e10641);
                                                let _e10645 = (_e10642.x >= _e10642.y);
                                                phi_27813_ = _e10645;
                                                if _e10645 {
                                                    phi_27813_ = (_e10642.x >= _e10642.z);
                                                }
                                                let _e10649 = phi_27813_;
                                                if _e10649 {
                                                    phi_41737_ = select(1i, 0i, (_e10641.x > 0f));
                                                    phi_41735_ = _e10642.x;
                                                } else {
                                                    let _e10654 = (_e10642.y >= _e10642.z);
                                                    if _e10654 {
                                                        phi_41738_ = select(3i, 2i, (_e10641.y > 0f));
                                                    } else {
                                                        phi_41738_ = select(5i, 4i, (_e10641.z > 0f));
                                                    }
                                                    let _e10662 = phi_41738_;
                                                    phi_41737_ = _e10662;
                                                    phi_41735_ = select(_e10642.z, _e10642.y, _e10654);
                                                }
                                                let _e10665 = phi_41737_;
                                                let _e10667 = phi_41735_;
                                                if (_e10667 <= 0f) {
                                                    phi_41771_ = 1f;
                                                    break;
                                                }
                                                local_20 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e10670 = local_20[_e10665];
                                                local_21 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e10673 = local_21[_e10665];
                                                let _e10678 = global.member_24[2u];
                                                let _e10681 = (vec2<f32>(dot(_e10641, _e10670), dot(_e10641, _e10673)) / vec2((_e10667 * _e10678)));
                                                let _e10685 = (_e10623.z + (_e10623.w / _e10667));
                                                if (_e10685 > 1f) {
                                                    phi_41771_ = 1f;
                                                    break;
                                                }
                                                let _e10700 = global.member_24;
                                                let _e10701 = _e10700.xy;
                                                let _e10703 = (_e10623.xy + (vec2<f32>(f32((_e10665 - (i32(floor((f32(_e10665) / f32(3i)))) * 3i))), f32((_e10665 / 3i))) * _e10701));
                                                let _e10713 = global.member_25[3u];
                                                let _e10715 = (_e10703 + (vec2<f32>((0.5f + (0.5f * _e10681.x)), (0.5f - (0.5f * _e10681.y))) * _e10701));
                                                let _e10717 = global.member_22;
                                                let _e10718 = _e10717.xy;
                                                let _e10719 = (_e10718 * 0.5f);
                                                let _e10720 = (_e10703 + _e10719);
                                                let _e10722 = ((_e10703 + _e10701) - _e10719);
                                                let _e10727 = vec4<f32>(_e10720.x, _e10720.y, _e10722.x, _e10722.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e10731 = global.member_25[2u];
                                                        let _e10732 = i32(_e10731);
                                                        if (_e10732 > 0i) {
                                                            let _e10737 = global.member_10[3u];
                                                            let _e10745 = (fract((52.982918f * fract(dot((_e9509 + vec2((5.588238f * _e10737))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                            phi_41754_ = vec2<f32>(cos(_e10745), sin(_e10745));
                                                            phi_41752_ = 0f;
                                                            phi_41751_ = 0f;
                                                            phi_41750_ = 0i;
                                                            loop {
                                                                let _e10752 = phi_41754_;
                                                                let _e10754 = phi_41752_;
                                                                let _e10756 = phi_41751_;
                                                                let _e10758 = phi_41750_;
                                                                local_122 = _e10756;
                                                                local_123 = _e10754;
                                                                if (_e10758 < _e10732) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e10762 = ((f32(_e10758) + 0.5f) * (1f / f32(_e10732)));
                                                                    let _e10766 = (1f - (0.5f * _e10762));
                                                                    let _e10771 = clamp((_e10715 + ((_e10752 * sqrt(_e10762)) * (_e10718 * _e10713))), _e10727.xy, _e10727.zw);
                                                                    let _e10776 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10771.x, _e10771.y, _e10685).xy, _e10685);
                                                                    phi_41754_ = vec2<f32>(((_e10752.x * -0.7373688f) - (_e10752.y * 0.6754903f)), ((_e10752.x * 0.6754903f) + (_e10752.y * -0.7373688f)));
                                                                    phi_41752_ = (_e10754 + _e10766);
                                                                    phi_41751_ = (_e10756 + (_e10766 * _e10776));
                                                                    phi_41750_ = (_e10758 + 1i);
                                                                }
                                                            }
                                                            let _e10791 = local_122;
                                                            let _e10793 = local_123;
                                                            phi_41753_ = (_e10791 / _e10793);
                                                            break;
                                                        }
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e10798 = global.member_22[2u];
                                                                let _e10799 = i32(_e10798);
                                                                if (_e10799 <= 0i) {
                                                                    let _e10803 = clamp(_e10715, _e10727.xy, _e10727.zw);
                                                                    let _e10808 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10803.x, _e10803.y, _e10685).xy, _e10685);
                                                                    phi_41749_ = _e10808;
                                                                    break;
                                                                }
                                                                let _e10810 = ((_e10715 / _e10718) + vec2<f32>(0.5f, 0.5f));
                                                                let _e10811 = floor(_e10810);
                                                                let _e10812 = (_e10810 - _e10811);
                                                                let _e10814 = (_e10799 == 1i);
                                                                if _e10814 {
                                                                    let _e10815 = (_e10812 * 2f);
                                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e10815);
                                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e10815);
                                                                    let _e10821 = local_16[0i];
                                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e10812) / _e10821) - vec2<f32>(1f, 1f));
                                                                    let _e10825 = local_16[1i];
                                                                    local_17[1i] = ((_e10812 / _e10825) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e10829 = (_e10812 * 3f);
                                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e10829);
                                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e10829);
                                                                    let _e10837 = local_16[0i];
                                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e10812 * 2f)) / _e10837) - vec2<f32>(2f, 2f));
                                                                    let _e10842 = local_16[1i];
                                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e10812) / _e10842);
                                                                    let _e10845 = local_16[2i];
                                                                    local_17[2i] = ((_e10812 / _e10845) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e10850 = select(3i, 2i, _e10814);
                                                                phi_41742_ = 0f;
                                                                phi_41739_ = 0i;
                                                                loop {
                                                                    let _e10852 = phi_41742_;
                                                                    let _e10854 = phi_41739_;
                                                                    local_124 = _e10852;
                                                                    if (_e10854 < _e10850) {
                                                                        phi_41748_ = _e10852;
                                                                        phi_41745_ = 0i;
                                                                        loop {
                                                                            let _e10857 = phi_41748_;
                                                                            let _e10859 = phi_41745_;
                                                                            local_159 = _e10857;
                                                                            if (_e10859 < _e10850) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e10863 = local_17[_e10859][0u];
                                                                                let _e10866 = local_17[_e10854][1u];
                                                                                let _e10872 = clamp((_e10718 * ((_e10811 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10863, _e10866))), _e10727.xy, _e10727.zw);
                                                                                let _e10875 = local_16[_e10859][0u];
                                                                                let _e10878 = local_16[_e10854][1u];
                                                                                let _e10884 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10872.x, _e10872.y, _e10685).xy, _e10685);
                                                                                phi_41748_ = (_e10857 + ((_e10875 * _e10878) * _e10884));
                                                                                phi_41745_ = (_e10859 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e15421 = local_159;
                                                                        phi_41742_ = _e15421;
                                                                        phi_41739_ = (_e10854 + 1i);
                                                                    }
                                                                }
                                                                let _e10890 = local_124;
                                                                phi_41749_ = (_e10890 * select(0.0069444445f, 0.0625f, _e10814));
                                                                break;
                                                            }
                                                        }
                                                        let _e10893 = phi_41749_;
                                                        phi_41753_ = _e10893;
                                                        break;
                                                    }
                                                }
                                                let _e10895 = phi_41753_;
                                                phi_41771_ = _e10895;
                                                break;
                                            }
                                        }
                                        let _e10897 = phi_41771_;
                                        if (_e10897 <= 0f) {
                                            phi_41852_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_41774_ = vec3<f32>(1f, 1f, 1f);
                                        phi_41773_ = vec3<f32>(0f, 0f, 0f);
                                        phi_41772_ = 0i;
                                        loop {
                                            let _e10900 = phi_41774_;
                                            let _e10902 = phi_41773_;
                                            let _e10904 = phi_41772_;
                                            local_164 = _e10902;
                                            if (_e10904 < 4i) {
                                                local_22 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e10907 = local_22[_e10904];
                                                let _e10911 = global_24.member_1[1u];
                                                let _e10914 = ((_e10907 * 1000f) / (0.6f + (6f * _e10911)));
                                                let _e10916 = (-(_e10914) * _e10914);
                                                let _e10939 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e10916 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e10916 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e10916 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e10916 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e10916 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e10916 * 0.13495277f))));
                                                local_23 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e10942 = local_23[_e10904];
                                                let _e10944 = (_e10360 + (_e9594 * _e10942));
                                                local_160 = _e10939;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e10947 = local_125;
                                                        if _e10947 {
                                                            let _e10950 = global.member_26[_e9580];
                                                            let _e10953 = global.member_15[_e9580];
                                                            let _e10962 = (_e10950.z * max((_e10953 * vec4<f32>(_e10944.x, _e10944.y, _e10944.z, 1f)).w, 0f));
                                                            let _e10965 = global.member_25[0u];
                                                            let _e10971 = global.member_25[1u];
                                                            let _e10974 = ((_e10944 + (_e1444 * (_e10962 * _e10965))) + (_e9594 * (_e10962 * _e10971)));
                                                            let _e10979 = (_e10953 * vec4<f32>(_e10974.x, _e10974.y, _e10974.z, 1f));
                                                            if (_e10979.w <= 0f) {
                                                                phi_41811_ = 1f;
                                                                break;
                                                            }
                                                            let _e10984 = (_e10979.xyz / vec3(_e10979.w));
                                                            let _e10986 = (_e10984.x < 0f);
                                                            phi_28783_ = _e10986;
                                                            if !(_e10986) {
                                                                phi_28783_ = (_e10984.x > 1f);
                                                            }
                                                            let _e10990 = phi_28783_;
                                                            phi_28790_ = _e10990;
                                                            if !(_e10990) {
                                                                phi_28790_ = (_e10984.y < 0f);
                                                            }
                                                            let _e10995 = phi_28790_;
                                                            phi_28797_ = _e10995;
                                                            if !(_e10995) {
                                                                phi_28797_ = (_e10984.y > 1f);
                                                            }
                                                            let _e11000 = phi_28797_;
                                                            phi_28804_ = _e11000;
                                                            if !(_e11000) {
                                                                phi_28804_ = (_e10984.z > 1f);
                                                            }
                                                            let _e11005 = phi_28804_;
                                                            if _e11005 {
                                                                phi_41811_ = 1f;
                                                                break;
                                                            }
                                                            let _e11008 = _e10950.xy;
                                                            let _e11010 = global.member_23;
                                                            let _e11011 = _e11010.zw;
                                                            let _e11014 = global.member_25[3u];
                                                            let _e11016 = (_e11008 + (_e10984.xy * _e11011));
                                                            let _e11018 = global.member_22;
                                                            let _e11019 = _e11018.xy;
                                                            let _e11020 = (_e11019 * 0.5f);
                                                            let _e11021 = (_e11008 + _e11020);
                                                            let _e11023 = ((_e11008 + _e11011) - _e11020);
                                                            let _e11028 = vec4<f32>(_e11021.x, _e11021.y, _e11023.x, _e11023.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e11032 = global.member_25[2u];
                                                                    let _e11033 = i32(_e11032);
                                                                    if (_e11033 > 0i) {
                                                                        let _e11038 = global.member_10[3u];
                                                                        let _e11046 = (fract((52.982918f * fract(dot((_e9509 + vec2((5.588238f * _e11038))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                        phi_41810_ = vec2<f32>(cos(_e11046), sin(_e11046));
                                                                        phi_41808_ = 0f;
                                                                        phi_41807_ = 0f;
                                                                        phi_41806_ = 0i;
                                                                        loop {
                                                                            let _e11053 = phi_41810_;
                                                                            let _e11055 = phi_41808_;
                                                                            let _e11057 = phi_41807_;
                                                                            let _e11059 = phi_41806_;
                                                                            local_126 = _e11057;
                                                                            local_127 = _e11055;
                                                                            if (_e11059 < _e11033) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e11063 = ((f32(_e11059) + 0.5f) * (1f / f32(_e11033)));
                                                                                let _e11067 = (1f - (0.5f * _e11063));
                                                                                let _e11072 = clamp((_e11016 + ((_e11053 * sqrt(_e11063)) * (_e11019 * _e11014))), _e11028.xy, _e11028.zw);
                                                                                let _e11077 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11072.x, _e11072.y, _e10984.z).xy, _e10984.z);
                                                                                phi_41810_ = vec2<f32>(((_e11053.x * -0.7373688f) - (_e11053.y * 0.6754903f)), ((_e11053.x * 0.6754903f) + (_e11053.y * -0.7373688f)));
                                                                                phi_41808_ = (_e11055 + _e11067);
                                                                                phi_41807_ = (_e11057 + (_e11067 * _e11077));
                                                                                phi_41806_ = (_e11059 + 1i);
                                                                            }
                                                                        }
                                                                        let _e11092 = local_126;
                                                                        let _e11094 = local_127;
                                                                        phi_41809_ = (_e11092 / _e11094);
                                                                        break;
                                                                    }
                                                                    switch bitcast<i32>(0u) {
                                                                        default: {
                                                                            let _e11099 = global.member_22[2u];
                                                                            let _e11100 = i32(_e11099);
                                                                            if (_e11100 <= 0i) {
                                                                                let _e11104 = clamp(_e11016, _e11028.xy, _e11028.zw);
                                                                                let _e11109 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11104.x, _e11104.y, _e10984.z).xy, _e10984.z);
                                                                                phi_41805_ = _e11109;
                                                                                break;
                                                                            }
                                                                            let _e11111 = ((_e11016 / _e11019) + vec2<f32>(0.5f, 0.5f));
                                                                            let _e11112 = floor(_e11111);
                                                                            let _e11113 = (_e11111 - _e11112);
                                                                            let _e11115 = (_e11100 == 1i);
                                                                            if _e11115 {
                                                                                let _e11116 = (_e11113 * 2f);
                                                                                local_12[0i] = (vec2<f32>(3f, 3f) - _e11116);
                                                                                local_12[1i] = (vec2<f32>(1f, 1f) + _e11116);
                                                                                let _e11122 = local_12[0i];
                                                                                local_13[0i] = (((vec2<f32>(2f, 2f) - _e11113) / _e11122) - vec2<f32>(1f, 1f));
                                                                                let _e11126 = local_12[1i];
                                                                                local_13[1i] = ((_e11113 / _e11126) + vec2<f32>(1f, 1f));
                                                                            } else {
                                                                                let _e11130 = (_e11113 * 3f);
                                                                                local_12[0i] = (vec2<f32>(4f, 4f) - _e11130);
                                                                                local_12[1i] = vec2<f32>(7f, 7f);
                                                                                local_12[2i] = (vec2<f32>(1f, 1f) + _e11130);
                                                                                let _e11138 = local_12[0i];
                                                                                local_13[0i] = (((vec2<f32>(3f, 3f) - (_e11113 * 2f)) / _e11138) - vec2<f32>(2f, 2f));
                                                                                let _e11143 = local_12[1i];
                                                                                local_13[1i] = ((vec2<f32>(3f, 3f) + _e11113) / _e11143);
                                                                                let _e11146 = local_12[2i];
                                                                                local_13[2i] = ((_e11113 / _e11146) + vec2<f32>(2f, 2f));
                                                                            }
                                                                            let _e11151 = select(3i, 2i, _e11115);
                                                                            phi_41798_ = 0f;
                                                                            phi_41795_ = 0i;
                                                                            loop {
                                                                                let _e11153 = phi_41798_;
                                                                                let _e11155 = phi_41795_;
                                                                                local_128 = _e11153;
                                                                                if (_e11155 < _e11151) {
                                                                                    phi_41804_ = _e11153;
                                                                                    phi_41801_ = 0i;
                                                                                    loop {
                                                                                        let _e11158 = phi_41804_;
                                                                                        let _e11160 = phi_41801_;
                                                                                        local_162 = _e11158;
                                                                                        if (_e11160 < _e11151) {
                                                                                            continue;
                                                                                        } else {
                                                                                            break;
                                                                                        }
                                                                                        continuing {
                                                                                            let _e11164 = local_13[_e11160][0u];
                                                                                            let _e11167 = local_13[_e11155][1u];
                                                                                            let _e11173 = clamp((_e11019 * ((_e11112 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e11164, _e11167))), _e11028.xy, _e11028.zw);
                                                                                            let _e11176 = local_12[_e11160][0u];
                                                                                            let _e11179 = local_12[_e11155][1u];
                                                                                            let _e11185 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11173.x, _e11173.y, _e10984.z).xy, _e10984.z);
                                                                                            phi_41804_ = (_e11158 + ((_e11176 * _e11179) * _e11185));
                                                                                            phi_41801_ = (_e11160 + 1i);
                                                                                        }
                                                                                    }
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e15449 = local_162;
                                                                                    phi_41798_ = _e15449;
                                                                                    phi_41795_ = (_e11155 + 1i);
                                                                                }
                                                                            }
                                                                            let _e11191 = local_128;
                                                                            phi_41805_ = (_e11191 * select(0.0069444445f, 0.0625f, _e11115));
                                                                            break;
                                                                        }
                                                                    }
                                                                    let _e11194 = phi_41805_;
                                                                    phi_41809_ = _e11194;
                                                                    break;
                                                                }
                                                            }
                                                            let _e11196 = phi_41809_;
                                                            phi_41811_ = _e11196;
                                                            break;
                                                        }
                                                        let _e11198 = local_129;
                                                        let _e11199 = (_e9580 - _e11198);
                                                        if (_e11199 >= u32(_e10323)) {
                                                            phi_41811_ = 1f;
                                                            break;
                                                        }
                                                        let _e11204 = global.member_27[_e11199];
                                                        let _e11207 = global.member_28[_e11199];
                                                        let _e11209 = _e11204.xyz;
                                                        let _e11212 = (_e11204.w * length((_e10944 - _e11209)));
                                                        let _e11215 = global.member_25[0u];
                                                        let _e11221 = global.member_25[1u];
                                                        let _e11225 = (((_e10944 + (_e1444 * (_e11212 * _e11215))) + (_e9594 * (_e11212 * _e11221))) - _e11209);
                                                        let _e11226 = abs(_e11225);
                                                        let _e11229 = (_e11226.x >= _e11226.y);
                                                        phi_28876_ = _e11229;
                                                        if _e11229 {
                                                            phi_28876_ = (_e11226.x >= _e11226.z);
                                                        }
                                                        let _e11233 = phi_28876_;
                                                        if _e11233 {
                                                            phi_41777_ = select(1i, 0i, (_e11225.x > 0f));
                                                            phi_41775_ = _e11226.x;
                                                        } else {
                                                            let _e11238 = (_e11226.y >= _e11226.z);
                                                            if _e11238 {
                                                                phi_41778_ = select(3i, 2i, (_e11225.y > 0f));
                                                            } else {
                                                                phi_41778_ = select(5i, 4i, (_e11225.z > 0f));
                                                            }
                                                            let _e11246 = phi_41778_;
                                                            phi_41777_ = _e11246;
                                                            phi_41775_ = select(_e11226.z, _e11226.y, _e11238);
                                                        }
                                                        let _e11249 = phi_41777_;
                                                        let _e11251 = phi_41775_;
                                                        if (_e11251 <= 0f) {
                                                            phi_41811_ = 1f;
                                                            break;
                                                        }
                                                        local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e11254 = local_14[_e11249];
                                                        local_15 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e11257 = local_15[_e11249];
                                                        let _e11262 = global.member_24[2u];
                                                        let _e11265 = (vec2<f32>(dot(_e11225, _e11254), dot(_e11225, _e11257)) / vec2((_e11251 * _e11262)));
                                                        let _e11269 = (_e11207.z + (_e11207.w / _e11251));
                                                        if (_e11269 > 1f) {
                                                            phi_41811_ = 1f;
                                                            break;
                                                        }
                                                        let _e11284 = global.member_24;
                                                        let _e11285 = _e11284.xy;
                                                        let _e11287 = (_e11207.xy + (vec2<f32>(f32((_e11249 - (i32(floor((f32(_e11249) / f32(3i)))) * 3i))), f32((_e11249 / 3i))) * _e11285));
                                                        let _e11297 = global.member_25[3u];
                                                        let _e11299 = (_e11287 + (vec2<f32>((0.5f + (0.5f * _e11265.x)), (0.5f - (0.5f * _e11265.y))) * _e11285));
                                                        let _e11301 = global.member_22;
                                                        let _e11302 = _e11301.xy;
                                                        let _e11303 = (_e11302 * 0.5f);
                                                        let _e11304 = (_e11287 + _e11303);
                                                        let _e11306 = ((_e11287 + _e11285) - _e11303);
                                                        let _e11311 = vec4<f32>(_e11304.x, _e11304.y, _e11306.x, _e11306.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e11315 = global.member_25[2u];
                                                                let _e11316 = i32(_e11315);
                                                                if (_e11316 > 0i) {
                                                                    let _e11321 = global.member_10[3u];
                                                                    let _e11329 = (fract((52.982918f * fract(dot((_e9509 + vec2((5.588238f * _e11321))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                    phi_41794_ = vec2<f32>(cos(_e11329), sin(_e11329));
                                                                    phi_41792_ = 0f;
                                                                    phi_41791_ = 0f;
                                                                    phi_41790_ = 0i;
                                                                    loop {
                                                                        let _e11336 = phi_41794_;
                                                                        let _e11338 = phi_41792_;
                                                                        let _e11340 = phi_41791_;
                                                                        let _e11342 = phi_41790_;
                                                                        local_130 = _e11340;
                                                                        local_131 = _e11338;
                                                                        if (_e11342 < _e11316) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e11346 = ((f32(_e11342) + 0.5f) * (1f / f32(_e11316)));
                                                                            let _e11350 = (1f - (0.5f * _e11346));
                                                                            let _e11355 = clamp((_e11299 + ((_e11336 * sqrt(_e11346)) * (_e11302 * _e11297))), _e11311.xy, _e11311.zw);
                                                                            let _e11360 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11355.x, _e11355.y, _e11269).xy, _e11269);
                                                                            phi_41794_ = vec2<f32>(((_e11336.x * -0.7373688f) - (_e11336.y * 0.6754903f)), ((_e11336.x * 0.6754903f) + (_e11336.y * -0.7373688f)));
                                                                            phi_41792_ = (_e11338 + _e11350);
                                                                            phi_41791_ = (_e11340 + (_e11350 * _e11360));
                                                                            phi_41790_ = (_e11342 + 1i);
                                                                        }
                                                                    }
                                                                    let _e11375 = local_130;
                                                                    let _e11377 = local_131;
                                                                    phi_41793_ = (_e11375 / _e11377);
                                                                    break;
                                                                }
                                                                switch bitcast<i32>(0u) {
                                                                    default: {
                                                                        let _e11382 = global.member_22[2u];
                                                                        let _e11383 = i32(_e11382);
                                                                        if (_e11383 <= 0i) {
                                                                            let _e11387 = clamp(_e11299, _e11311.xy, _e11311.zw);
                                                                            let _e11392 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11387.x, _e11387.y, _e11269).xy, _e11269);
                                                                            phi_41789_ = _e11392;
                                                                            break;
                                                                        }
                                                                        let _e11394 = ((_e11299 / _e11302) + vec2<f32>(0.5f, 0.5f));
                                                                        let _e11395 = floor(_e11394);
                                                                        let _e11396 = (_e11394 - _e11395);
                                                                        let _e11398 = (_e11383 == 1i);
                                                                        if _e11398 {
                                                                            let _e11399 = (_e11396 * 2f);
                                                                            local_10[0i] = (vec2<f32>(3f, 3f) - _e11399);
                                                                            local_10[1i] = (vec2<f32>(1f, 1f) + _e11399);
                                                                            let _e11405 = local_10[0i];
                                                                            local_11[0i] = (((vec2<f32>(2f, 2f) - _e11396) / _e11405) - vec2<f32>(1f, 1f));
                                                                            let _e11409 = local_10[1i];
                                                                            local_11[1i] = ((_e11396 / _e11409) + vec2<f32>(1f, 1f));
                                                                        } else {
                                                                            let _e11413 = (_e11396 * 3f);
                                                                            local_10[0i] = (vec2<f32>(4f, 4f) - _e11413);
                                                                            local_10[1i] = vec2<f32>(7f, 7f);
                                                                            local_10[2i] = (vec2<f32>(1f, 1f) + _e11413);
                                                                            let _e11421 = local_10[0i];
                                                                            local_11[0i] = (((vec2<f32>(3f, 3f) - (_e11396 * 2f)) / _e11421) - vec2<f32>(2f, 2f));
                                                                            let _e11426 = local_10[1i];
                                                                            local_11[1i] = ((vec2<f32>(3f, 3f) + _e11396) / _e11426);
                                                                            let _e11429 = local_10[2i];
                                                                            local_11[2i] = ((_e11396 / _e11429) + vec2<f32>(2f, 2f));
                                                                        }
                                                                        let _e11434 = select(3i, 2i, _e11398);
                                                                        phi_41782_ = 0f;
                                                                        phi_41779_ = 0i;
                                                                        loop {
                                                                            let _e11436 = phi_41782_;
                                                                            let _e11438 = phi_41779_;
                                                                            local_132 = _e11436;
                                                                            if (_e11438 < _e11434) {
                                                                                phi_41788_ = _e11436;
                                                                                phi_41785_ = 0i;
                                                                                loop {
                                                                                    let _e11441 = phi_41788_;
                                                                                    let _e11443 = phi_41785_;
                                                                                    local_163 = _e11441;
                                                                                    if (_e11443 < _e11434) {
                                                                                        continue;
                                                                                    } else {
                                                                                        break;
                                                                                    }
                                                                                    continuing {
                                                                                        let _e11447 = local_11[_e11443][0u];
                                                                                        let _e11450 = local_11[_e11438][1u];
                                                                                        let _e11456 = clamp((_e11302 * ((_e11395 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e11447, _e11450))), _e11311.xy, _e11311.zw);
                                                                                        let _e11459 = local_10[_e11443][0u];
                                                                                        let _e11462 = local_10[_e11438][1u];
                                                                                        let _e11468 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11456.x, _e11456.y, _e11269).xy, _e11269);
                                                                                        phi_41788_ = (_e11441 + ((_e11459 * _e11462) * _e11468));
                                                                                        phi_41785_ = (_e11443 + 1i);
                                                                                    }
                                                                                }
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e15469 = local_163;
                                                                                phi_41782_ = _e15469;
                                                                                phi_41779_ = (_e11438 + 1i);
                                                                            }
                                                                        }
                                                                        let _e11474 = local_132;
                                                                        phi_41789_ = (_e11474 * select(0.0069444445f, 0.0625f, _e11398));
                                                                        break;
                                                                    }
                                                                }
                                                                let _e11477 = phi_41789_;
                                                                phi_41793_ = _e11477;
                                                                break;
                                                            }
                                                        }
                                                        let _e11479 = phi_41793_;
                                                        phi_41811_ = _e11479;
                                                        break;
                                                    }
                                                }
                                                let _e11481 = phi_41811_;
                                                local_161 = (_e10902 + ((_e10900 - _e10939) * _e11481));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e15431 = local_160;
                                                phi_41774_ = _e15431;
                                                let _e15434 = local_161;
                                                phi_41773_ = _e15434;
                                                phi_41772_ = (_e10904 + 1i);
                                            }
                                        }
                                        let _e15479 = local_164;
                                        phi_41852_ = _e15479;
                                        break;
                                    }
                                }
                                let _e11486 = phi_41852_;
                                phi_41853_ = _e11486;
                            } else {
                                let _e11490 = global_24.member_1[1u];
                                let _e11493 = ((1200f / _e8553) / (0.6f + (6f * _e11490)));
                                let _e11495 = (-(_e11493) * _e11493);
                                phi_41853_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e11495 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e11495 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e11495 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e11495 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e11495 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e11495 * 0.13495277f))));
                            }
                            let _e11520 = phi_41853_;
                            let _e11521 = dot(_e1444, _e9594);
                            phi_43506_ = (_e10224 + ((_e11520 * _e9615) * (((smoothstep(0.1f, -0.3f, _e11521) * clamp((0.3f - _e11521), 0f, 1f)) * _e8541) * 2f)));
                        }
                        let _e11532 = phi_43506_;
                        local_155 = _e11532;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e15338 = local_154;
                        phi_41594_ = _e15338;
                        let _e15341 = local_155;
                        phi_41530_ = _e15341;
                        phi_41342_ = (_e9564 + bitcast<u32>(1i));
                    }
                }
                let _e15484 = local_165;
                phi_41563_ = _e15484;
                let _e15487 = local_166;
                phi_41528_ = _e15487;
            }
            let _e11536 = phi_41563_;
            let _e11538 = phi_41528_;
            let _e11541 = global_24.member_2[0u];
            let _e11544 = global_24.member_2[1u];
            let _e11547 = global_24.member_2[2u];
            let _e11550 = clamp((_e4484 * mix(_e11541, _e11544, _e11547)), 0.045f, 1f);
            let _e11552 = reflect(-(_e1439), _e8513);
            let _e11555 = global.member_29[0u];
            let _e11556 = (_e11555 > 0.5f);
            if _e11556 {
                let _e11558 = global.member_29;
                let _e11565 = ((_e11558.z * _e8513.x) - (_e11558.w * _e8513.z));
                let _e11569 = ((_e11558.w * _e8513.x) + (_e11558.z * _e8513.z));
                let _e11573 = (1.092548f * _e11565);
                local_9 = array<f32, 9>(0.282095f, (0.488603f * _e8513.y), (0.488603f * _e11569), (0.488603f * _e11565), (_e11573 * _e8513.y), ((1.092548f * _e8513.y) * _e11569), (0.315392f * (((3f * _e11569) * _e11569) - 1f)), (_e11573 * _e11569), (0.546274f * ((_e11565 * _e11565) - (_e8513.y * _e8513.y))));
                phi_41378_ = vec3<f32>(0f, 0f, 0f);
                phi_41377_ = 0i;
                loop {
                    let _e11588 = phi_41378_;
                    let _e11590 = phi_41377_;
                    local_133 = _e11588;
                    if (_e11590 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e11594 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e11590, 0i)), 0i);
                        let _e11597 = local_9[_e11590];
                        phi_41378_ = (_e11588 + (_e11594.xyz * _e11597));
                        phi_41377_ = (_e11590 + 1i);
                    }
                }
                let _e11602 = local_133;
                let _e11606 = global.member_29[1u];
                let _e11624 = vec2<f32>(((atan2(((_e11558.z * _e11552.x) - (_e11558.w * _e11552.z)), -(((_e11558.w * _e11552.x) + (_e11558.z * _e11552.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e11552.y, -1f, 1f)) * 0.31830987f));
                let _e11625 = (_e11550 * 5f);
                let _e11627 = min(i32(_e11625), 4i);
                local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e11629 = local_7[_e11627];
                let _e11633 = ((_e11624 * vec2<f32>(_e11629.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e11634 = floor(_e11633);
                let _e11635 = (_e11633 - _e11634);
                let _e11637 = i32(_e11634.x);
                let _e11639 = i32(_e11634.y);
                phi_41379_ = _e11637;
                if (_e11637 < 0i) {
                    phi_41379_ = (_e11637 + _e11629.z);
                }
                let _e11644 = phi_41379_;
                phi_41380_ = _e11644;
                if (_e11644 >= _e11629.z) {
                    phi_41380_ = (_e11644 - _e11629.z);
                }
                let _e11649 = phi_41380_;
                let _e11650 = (_e11649 + 1i);
                let _e11652 = select(_e11650, 0i, (_e11650 == _e11629.z));
                let _e11656 = min((_e11639 + 1i), (_e11629.w - 1i));
                let _e11657 = max(_e11639, 0i);
                let _e11658 = _e11629.xy;
                let _e11661 = textureLoad(global_6, (_e11658 + vec2<i32>(_e11649, _e11657)), 0i);
                let _e11665 = textureLoad(global_6, (_e11658 + vec2<i32>(_e11652, _e11657)), 0i);
                let _e11669 = textureLoad(global_6, (_e11658 + vec2<i32>(_e11649, _e11656)), 0i);
                let _e11673 = textureLoad(global_6, (_e11658 + vec2<i32>(_e11652, _e11656)), 0i);
                let _e11676 = vec3(_e11635.x);
                local_8 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e11684 = local_8[(_e11627 + 1i)];
                let _e11688 = ((_e11624 * vec2<f32>(_e11684.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e11689 = floor(_e11688);
                let _e11690 = (_e11688 - _e11689);
                let _e11692 = i32(_e11689.x);
                let _e11694 = i32(_e11689.y);
                phi_41386_ = _e11692;
                if (_e11692 < 0i) {
                    phi_41386_ = (_e11692 + _e11684.z);
                }
                let _e11699 = phi_41386_;
                phi_41387_ = _e11699;
                if (_e11699 >= _e11684.z) {
                    phi_41387_ = (_e11699 - _e11684.z);
                }
                let _e11704 = phi_41387_;
                let _e11705 = (_e11704 + 1i);
                let _e11707 = select(_e11705, 0i, (_e11705 == _e11684.z));
                let _e11711 = min((_e11694 + 1i), (_e11684.w - 1i));
                let _e11712 = max(_e11694, 0i);
                let _e11713 = _e11684.xy;
                let _e11716 = textureLoad(global_6, (_e11713 + vec2<i32>(_e11704, _e11712)), 0i);
                let _e11720 = textureLoad(global_6, (_e11713 + vec2<i32>(_e11707, _e11712)), 0i);
                let _e11724 = textureLoad(global_6, (_e11713 + vec2<i32>(_e11704, _e11711)), 0i);
                let _e11728 = textureLoad(global_6, (_e11713 + vec2<i32>(_e11707, _e11711)), 0i);
                let _e11731 = vec3(_e11690.x);
                phi_41403_ = (mix(mix(mix(_e11661.xyz, _e11665.xyz, _e11676), mix(_e11669.xyz, _e11673.xyz, _e11676), vec3(_e11635.y)), mix(mix(_e11716.xyz, _e11720.xyz, _e11731), mix(_e11724.xyz, _e11728.xyz, _e11731), vec3(_e11690.y)), vec3((_e11625 - f32(_e11627)))) * _e11606);
                phi_41393_ = (max(_e11602, vec3<f32>(0f, 0f, 0f)) * _e11606);
            } else {
                let _e11743 = global.member_9;
                let _e11744 = _e11743.xyz;
                let _e11746 = global.member_8;
                let _e11747 = _e11746.xyz;
                let _e11755 = global.member_8[3u];
                let _e11756 = (mix(_e11744, _e11747, vec3(((_e8513.y * 0.5f) + 0.5f))) * _e11755);
                phi_41403_ = mix((mix(_e11744, _e11747, vec3(((_e11552.y * 0.5f) + 0.5f))) * _e11755), _e11756, vec3(_e11550));
                phi_41393_ = _e11756;
            }
            let _e11766 = phi_41403_;
            let _e11768 = phi_41393_;
            let _e11771 = global.member_34[1u];
            phi_41494_ = _e11768;
            if (_e11771 > 0.5f) {
                let _e11776 = global.member_34[0u];
                phi_41401_ = _e11768;
                phi_41400_ = 0i;
                loop {
                    let _e11779 = phi_41401_;
                    let _e11781 = phi_41400_;
                    local_167 = _e11779;
                    if (_e11781 < i32(_e11771)) {
                        let _e11784 = (8i * (i32(_e11776) + _e11781));
                        let _e11788 = global_5.member[(_e11784 + 3i)];
                        let _e11789 = bitcast<vec4<f32>>(_e11788);
                        let _e11792 = global_5.member[_e11784];
                        let _e11793 = bitcast<vec4<f32>>(_e11792);
                        let _e11797 = global_5.member[(_e11784 + 1i)];
                        let _e11798 = bitcast<vec4<f32>>(_e11797);
                        let _e11802 = global_5.member[(_e11784 + 2i)];
                        let _e11803 = bitcast<vec4<f32>>(_e11802);
                        let _e11804 = _e11793.xyz;
                        let _e11808 = _e11798.xyz;
                        let _e11812 = _e11803.xyz;
                        let _e11816 = vec3<f32>((dot(_e11804, _e1437) + _e11793.w), (dot(_e11808, _e1437) + _e11798.w), (dot(_e11812, _e1437) + _e11803.w));
                        let _e11817 = _e11789.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e11821 = (_e11817 - abs(_e11816));
                                let _e11826 = min(_e11821.x, min(_e11821.y, _e11821.z));
                                if (_e11826 <= 0f) {
                                    phi_41616_ = 0f;
                                    break;
                                }
                                if (_e11789.w <= 0f) {
                                    phi_41616_ = 1f;
                                    break;
                                }
                                let _e11830 = min((_e11826 / _e11789.w), 1f);
                                phi_41616_ = ((_e11830 * _e11830) * (3f - (2f * _e11830)));
                                break;
                            }
                        }
                        let _e11836 = phi_41616_;
                        if (_e11836 <= 0f) {
                            phi_43499_ = _e11779;
                            continue;
                        }
                        let _e11841 = global_5.member[(_e11784 + 4i)];
                        let _e11843 = bitcast<vec4<f32>>(_e11841).xyz;
                        let _e11847 = global_5.member[(_e11784 + 5i)];
                        let _e11848 = bitcast<vec4<f32>>(_e11847);
                        let _e11853 = global_5.member[(_e11784 + 6i)][0u];
                        let _e11854 = bitcast<i32>(_e11853);
                        let _e11855 = dot(_e11804, _e8513);
                        let _e11856 = dot(_e11808, _e8513);
                        let _e11857 = dot(_e11812, _e8513);
                        let _e11858 = vec3<f32>(_e11855, _e11856, _e11857);
                        let _e11864 = ((_e1437 + (_e8513 * _e11848.x)) + (_e1439 * _e11848.y));
                        let _e11879 = clamp(((((vec3<f32>((dot(_e11804, _e11864) + _e11793.w), (dot(_e11808, _e11864) + _e11798.w), (dot(_e11812, _e11864) + _e11803.w)) + _e11817) / max((_e11817 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e11843) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e11843 - vec3<f32>(1f, 1f, 1f)));
                        let _e11880 = vec3<i32>(_e11843);
                        let _e11884 = min(vec3<i32>(_e11879), max((_e11880 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e11886 = (_e11879 - vec3<f32>(_e11884));
                        let _e11887 = (0.488603f * _e11856);
                        let _e11888 = (0.488603f * _e11857);
                        let _e11889 = (0.488603f * _e11855);
                        let _e11890 = (1.092548f * _e11855);
                        let _e11891 = (_e11890 * _e11856);
                        let _e11893 = ((1.092548f * _e11856) * _e11857);
                        let _e11897 = (0.315392f * (((3f * _e11857) * _e11857) - 1f));
                        let _e11898 = (_e11890 * _e11857);
                        let _e11902 = (0.546274f * ((_e11855 * _e11855) - (_e11856 * _e11856)));
                        let _e11903 = (_e11880 - vec3<i32>(1i, 1i, 1i));
                        let _e11904 = min(_e11884, _e11903);
                        let _e11915 = (_e11854 + ((_e11904.x + (_e11880.x * (_e11904.y + (_e11880.y * _e11904.z)))) * 4i));
                        let _e11916 = (vec3<f32>(1f, 1f, 1f) - _e11886);
                        let _e11923 = ((((((vec3<f32>(_e11904) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11843) * _e11817) * 2f) - _e11817) - _e11816);
                        let _e11929 = (dot((_e11923 * inverseSqrt(max(dot(_e11923, _e11923), 0.0000000001f))), _e11858) + 1f);
                        let _e11932 = (_e11916.x * _e11916.y);
                        let _e11939 = (_e11915 + 3i);
                        let _e11943 = global_5.member[_e11939][1u];
                        let _e11948 = (((_e11932 * _e11916.z) * ((0.25f * (_e11929 * _e11929)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11943).y > 0.5f)));
                        let _e11951 = global_5.member[_e11915];
                        let _e11955 = global_5.member[(_e11915 + 1i)];
                        let _e11959 = global_5.member[(_e11915 + 2i)];
                        let _e11962 = global_5.member[_e11939];
                        let _e11964 = unpack2x16float(_e11951.x);
                        let _e11966 = unpack2x16float(_e11951.y);
                        let _e11968 = unpack2x16float(_e11951.z);
                        let _e11970 = unpack2x16float(_e11951.w);
                        let _e11972 = unpack2x16float(_e11955.x);
                        let _e11974 = unpack2x16float(_e11955.y);
                        let _e11976 = unpack2x16float(_e11955.z);
                        let _e11978 = unpack2x16float(_e11955.w);
                        let _e11980 = unpack2x16float(_e11959.x);
                        let _e11982 = unpack2x16float(_e11959.y);
                        let _e11984 = unpack2x16float(_e11959.z);
                        let _e11986 = unpack2x16float(_e11959.w);
                        let _e11988 = unpack2x16float(_e11962.x);
                        let _e12044 = ((((((((((vec3<f32>(_e11964.x, _e11964.y, _e11966.x) * 0.282095f) + (vec3<f32>(_e11966.y, _e11968.x, _e11968.y) * _e11887)) + (vec3<f32>(_e11970.x, _e11970.y, _e11972.x) * _e11888)) + (vec3<f32>(_e11972.y, _e11974.x, _e11974.y) * _e11889)) + (vec3<f32>(_e11976.x, _e11976.y, _e11978.x) * _e11891)) + (vec3<f32>(_e11978.y, _e11980.x, _e11980.y) * _e11893)) + (vec3<f32>(_e11982.x, _e11982.y, _e11984.x) * _e11897)) + (vec3<f32>(_e11984.y, _e11986.x, _e11986.y) * _e11898)) + (vec3<f32>(_e11988.x, _e11988.y, unpack2x16float(_e11962.y).x) * _e11902)) * _e11948);
                        let _e12050 = min((_e11884 + vec3<i32>(1i, 0i, 0i)), _e11903);
                        let _e12059 = (_e11854 + ((_e12050.x + (_e11880.x * (_e12050.y + (_e11880.y * _e12050.z)))) * 4i));
                        let _e12066 = ((((((vec3<f32>(_e12050) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11843) * _e11817) * 2f) - _e11817) - _e11816);
                        let _e12072 = (dot((_e12066 * inverseSqrt(max(dot(_e12066, _e12066), 0.0000000001f))), _e11858) + 1f);
                        let _e12074 = (_e11886.x * _e11916.y);
                        let _e12080 = (_e12059 + 3i);
                        let _e12084 = global_5.member[_e12080][1u];
                        let _e12089 = (((_e12074 * _e11916.z) * ((0.25f * (_e12072 * _e12072)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12084).y > 0.5f)));
                        let _e12092 = global_5.member[_e12059];
                        let _e12096 = global_5.member[(_e12059 + 1i)];
                        let _e12100 = global_5.member[(_e12059 + 2i)];
                        let _e12103 = global_5.member[_e12080];
                        let _e12105 = unpack2x16float(_e12092.x);
                        let _e12107 = unpack2x16float(_e12092.y);
                        let _e12109 = unpack2x16float(_e12092.z);
                        let _e12111 = unpack2x16float(_e12092.w);
                        let _e12113 = unpack2x16float(_e12096.x);
                        let _e12115 = unpack2x16float(_e12096.y);
                        let _e12117 = unpack2x16float(_e12096.z);
                        let _e12119 = unpack2x16float(_e12096.w);
                        let _e12121 = unpack2x16float(_e12100.x);
                        let _e12123 = unpack2x16float(_e12100.y);
                        let _e12125 = unpack2x16float(_e12100.z);
                        let _e12127 = unpack2x16float(_e12100.w);
                        let _e12129 = unpack2x16float(_e12103.x);
                        let _e12185 = ((((((((((vec3<f32>(_e12105.x, _e12105.y, _e12107.x) * 0.282095f) + (vec3<f32>(_e12107.y, _e12109.x, _e12109.y) * _e11887)) + (vec3<f32>(_e12111.x, _e12111.y, _e12113.x) * _e11888)) + (vec3<f32>(_e12113.y, _e12115.x, _e12115.y) * _e11889)) + (vec3<f32>(_e12117.x, _e12117.y, _e12119.x) * _e11891)) + (vec3<f32>(_e12119.y, _e12121.x, _e12121.y) * _e11893)) + (vec3<f32>(_e12123.x, _e12123.y, _e12125.x) * _e11897)) + (vec3<f32>(_e12125.y, _e12127.x, _e12127.y) * _e11898)) + (vec3<f32>(_e12129.x, _e12129.y, unpack2x16float(_e12103.y).x) * _e11902)) * _e12089);
                        let _e12192 = min((_e11884 + vec3<i32>(0i, 1i, 0i)), _e11903);
                        let _e12201 = (_e11854 + ((_e12192.x + (_e11880.x * (_e12192.y + (_e11880.y * _e12192.z)))) * 4i));
                        let _e12208 = ((((((vec3<f32>(_e12192) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11843) * _e11817) * 2f) - _e11817) - _e11816);
                        let _e12214 = (dot((_e12208 * inverseSqrt(max(dot(_e12208, _e12208), 0.0000000001f))), _e11858) + 1f);
                        let _e12216 = (_e11916.x * _e11886.y);
                        let _e12222 = (_e12201 + 3i);
                        let _e12226 = global_5.member[_e12222][1u];
                        let _e12231 = (((_e12216 * _e11916.z) * ((0.25f * (_e12214 * _e12214)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12226).y > 0.5f)));
                        let _e12234 = global_5.member[_e12201];
                        let _e12238 = global_5.member[(_e12201 + 1i)];
                        let _e12242 = global_5.member[(_e12201 + 2i)];
                        let _e12245 = global_5.member[_e12222];
                        let _e12247 = unpack2x16float(_e12234.x);
                        let _e12249 = unpack2x16float(_e12234.y);
                        let _e12251 = unpack2x16float(_e12234.z);
                        let _e12253 = unpack2x16float(_e12234.w);
                        let _e12255 = unpack2x16float(_e12238.x);
                        let _e12257 = unpack2x16float(_e12238.y);
                        let _e12259 = unpack2x16float(_e12238.z);
                        let _e12261 = unpack2x16float(_e12238.w);
                        let _e12263 = unpack2x16float(_e12242.x);
                        let _e12265 = unpack2x16float(_e12242.y);
                        let _e12267 = unpack2x16float(_e12242.z);
                        let _e12269 = unpack2x16float(_e12242.w);
                        let _e12271 = unpack2x16float(_e12245.x);
                        let _e12327 = ((((((((((vec3<f32>(_e12247.x, _e12247.y, _e12249.x) * 0.282095f) + (vec3<f32>(_e12249.y, _e12251.x, _e12251.y) * _e11887)) + (vec3<f32>(_e12253.x, _e12253.y, _e12255.x) * _e11888)) + (vec3<f32>(_e12255.y, _e12257.x, _e12257.y) * _e11889)) + (vec3<f32>(_e12259.x, _e12259.y, _e12261.x) * _e11891)) + (vec3<f32>(_e12261.y, _e12263.x, _e12263.y) * _e11893)) + (vec3<f32>(_e12265.x, _e12265.y, _e12267.x) * _e11897)) + (vec3<f32>(_e12267.y, _e12269.x, _e12269.y) * _e11898)) + (vec3<f32>(_e12271.x, _e12271.y, unpack2x16float(_e12245.y).x) * _e11902)) * _e12231);
                        let _e12334 = min((_e11884 + vec3<i32>(1i, 1i, 0i)), _e11903);
                        let _e12343 = (_e11854 + ((_e12334.x + (_e11880.x * (_e12334.y + (_e11880.y * _e12334.z)))) * 4i));
                        let _e12350 = ((((((vec3<f32>(_e12334) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11843) * _e11817) * 2f) - _e11817) - _e11816);
                        let _e12356 = (dot((_e12350 * inverseSqrt(max(dot(_e12350, _e12350), 0.0000000001f))), _e11858) + 1f);
                        let _e12357 = (_e11886.x * _e11886.y);
                        let _e12363 = (_e12343 + 3i);
                        let _e12367 = global_5.member[_e12363][1u];
                        let _e12372 = (((_e12357 * _e11916.z) * ((0.25f * (_e12356 * _e12356)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12367).y > 0.5f)));
                        let _e12375 = global_5.member[_e12343];
                        let _e12379 = global_5.member[(_e12343 + 1i)];
                        let _e12383 = global_5.member[(_e12343 + 2i)];
                        let _e12386 = global_5.member[_e12363];
                        let _e12388 = unpack2x16float(_e12375.x);
                        let _e12390 = unpack2x16float(_e12375.y);
                        let _e12392 = unpack2x16float(_e12375.z);
                        let _e12394 = unpack2x16float(_e12375.w);
                        let _e12396 = unpack2x16float(_e12379.x);
                        let _e12398 = unpack2x16float(_e12379.y);
                        let _e12400 = unpack2x16float(_e12379.z);
                        let _e12402 = unpack2x16float(_e12379.w);
                        let _e12404 = unpack2x16float(_e12383.x);
                        let _e12406 = unpack2x16float(_e12383.y);
                        let _e12408 = unpack2x16float(_e12383.z);
                        let _e12410 = unpack2x16float(_e12383.w);
                        let _e12412 = unpack2x16float(_e12386.x);
                        let _e12468 = ((((((((((vec3<f32>(_e12388.x, _e12388.y, _e12390.x) * 0.282095f) + (vec3<f32>(_e12390.y, _e12392.x, _e12392.y) * _e11887)) + (vec3<f32>(_e12394.x, _e12394.y, _e12396.x) * _e11888)) + (vec3<f32>(_e12396.y, _e12398.x, _e12398.y) * _e11889)) + (vec3<f32>(_e12400.x, _e12400.y, _e12402.x) * _e11891)) + (vec3<f32>(_e12402.y, _e12404.x, _e12404.y) * _e11893)) + (vec3<f32>(_e12406.x, _e12406.y, _e12408.x) * _e11897)) + (vec3<f32>(_e12408.y, _e12410.x, _e12410.y) * _e11898)) + (vec3<f32>(_e12412.x, _e12412.y, unpack2x16float(_e12386.y).x) * _e11902)) * _e12372);
                        let _e12475 = min((_e11884 + vec3<i32>(0i, 0i, 1i)), _e11903);
                        let _e12484 = (_e11854 + ((_e12475.x + (_e11880.x * (_e12475.y + (_e11880.y * _e12475.z)))) * 4i));
                        let _e12491 = ((((((vec3<f32>(_e12475) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11843) * _e11817) * 2f) - _e11817) - _e11816);
                        let _e12497 = (dot((_e12491 * inverseSqrt(max(dot(_e12491, _e12491), 0.0000000001f))), _e11858) + 1f);
                        let _e12504 = (_e12484 + 3i);
                        let _e12508 = global_5.member[_e12504][1u];
                        let _e12513 = (((_e11932 * _e11886.z) * ((0.25f * (_e12497 * _e12497)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12508).y > 0.5f)));
                        let _e12516 = global_5.member[_e12484];
                        let _e12520 = global_5.member[(_e12484 + 1i)];
                        let _e12524 = global_5.member[(_e12484 + 2i)];
                        let _e12527 = global_5.member[_e12504];
                        let _e12529 = unpack2x16float(_e12516.x);
                        let _e12531 = unpack2x16float(_e12516.y);
                        let _e12533 = unpack2x16float(_e12516.z);
                        let _e12535 = unpack2x16float(_e12516.w);
                        let _e12537 = unpack2x16float(_e12520.x);
                        let _e12539 = unpack2x16float(_e12520.y);
                        let _e12541 = unpack2x16float(_e12520.z);
                        let _e12543 = unpack2x16float(_e12520.w);
                        let _e12545 = unpack2x16float(_e12524.x);
                        let _e12547 = unpack2x16float(_e12524.y);
                        let _e12549 = unpack2x16float(_e12524.z);
                        let _e12551 = unpack2x16float(_e12524.w);
                        let _e12553 = unpack2x16float(_e12527.x);
                        let _e12609 = ((((((((((vec3<f32>(_e12529.x, _e12529.y, _e12531.x) * 0.282095f) + (vec3<f32>(_e12531.y, _e12533.x, _e12533.y) * _e11887)) + (vec3<f32>(_e12535.x, _e12535.y, _e12537.x) * _e11888)) + (vec3<f32>(_e12537.y, _e12539.x, _e12539.y) * _e11889)) + (vec3<f32>(_e12541.x, _e12541.y, _e12543.x) * _e11891)) + (vec3<f32>(_e12543.y, _e12545.x, _e12545.y) * _e11893)) + (vec3<f32>(_e12547.x, _e12547.y, _e12549.x) * _e11897)) + (vec3<f32>(_e12549.y, _e12551.x, _e12551.y) * _e11898)) + (vec3<f32>(_e12553.x, _e12553.y, unpack2x16float(_e12527.y).x) * _e11902)) * _e12513);
                        let _e12616 = min((_e11884 + vec3<i32>(1i, 0i, 1i)), _e11903);
                        let _e12625 = (_e11854 + ((_e12616.x + (_e11880.x * (_e12616.y + (_e11880.y * _e12616.z)))) * 4i));
                        let _e12632 = ((((((vec3<f32>(_e12616) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11843) * _e11817) * 2f) - _e11817) - _e11816);
                        let _e12638 = (dot((_e12632 * inverseSqrt(max(dot(_e12632, _e12632), 0.0000000001f))), _e11858) + 1f);
                        let _e12644 = (_e12625 + 3i);
                        let _e12648 = global_5.member[_e12644][1u];
                        let _e12653 = (((_e12074 * _e11886.z) * ((0.25f * (_e12638 * _e12638)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12648).y > 0.5f)));
                        let _e12656 = global_5.member[_e12625];
                        let _e12660 = global_5.member[(_e12625 + 1i)];
                        let _e12664 = global_5.member[(_e12625 + 2i)];
                        let _e12667 = global_5.member[_e12644];
                        let _e12669 = unpack2x16float(_e12656.x);
                        let _e12671 = unpack2x16float(_e12656.y);
                        let _e12673 = unpack2x16float(_e12656.z);
                        let _e12675 = unpack2x16float(_e12656.w);
                        let _e12677 = unpack2x16float(_e12660.x);
                        let _e12679 = unpack2x16float(_e12660.y);
                        let _e12681 = unpack2x16float(_e12660.z);
                        let _e12683 = unpack2x16float(_e12660.w);
                        let _e12685 = unpack2x16float(_e12664.x);
                        let _e12687 = unpack2x16float(_e12664.y);
                        let _e12689 = unpack2x16float(_e12664.z);
                        let _e12691 = unpack2x16float(_e12664.w);
                        let _e12693 = unpack2x16float(_e12667.x);
                        let _e12749 = ((((((((((vec3<f32>(_e12669.x, _e12669.y, _e12671.x) * 0.282095f) + (vec3<f32>(_e12671.y, _e12673.x, _e12673.y) * _e11887)) + (vec3<f32>(_e12675.x, _e12675.y, _e12677.x) * _e11888)) + (vec3<f32>(_e12677.y, _e12679.x, _e12679.y) * _e11889)) + (vec3<f32>(_e12681.x, _e12681.y, _e12683.x) * _e11891)) + (vec3<f32>(_e12683.y, _e12685.x, _e12685.y) * _e11893)) + (vec3<f32>(_e12687.x, _e12687.y, _e12689.x) * _e11897)) + (vec3<f32>(_e12689.y, _e12691.x, _e12691.y) * _e11898)) + (vec3<f32>(_e12693.x, _e12693.y, unpack2x16float(_e12667.y).x) * _e11902)) * _e12653);
                        let _e12756 = min((_e11884 + vec3<i32>(0i, 1i, 1i)), _e11903);
                        let _e12765 = (_e11854 + ((_e12756.x + (_e11880.x * (_e12756.y + (_e11880.y * _e12756.z)))) * 4i));
                        let _e12772 = ((((((vec3<f32>(_e12756) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11843) * _e11817) * 2f) - _e11817) - _e11816);
                        let _e12778 = (dot((_e12772 * inverseSqrt(max(dot(_e12772, _e12772), 0.0000000001f))), _e11858) + 1f);
                        let _e12784 = (_e12765 + 3i);
                        let _e12788 = global_5.member[_e12784][1u];
                        let _e12793 = (((_e12216 * _e11886.z) * ((0.25f * (_e12778 * _e12778)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12788).y > 0.5f)));
                        let _e12796 = global_5.member[_e12765];
                        let _e12800 = global_5.member[(_e12765 + 1i)];
                        let _e12804 = global_5.member[(_e12765 + 2i)];
                        let _e12807 = global_5.member[_e12784];
                        let _e12809 = unpack2x16float(_e12796.x);
                        let _e12811 = unpack2x16float(_e12796.y);
                        let _e12813 = unpack2x16float(_e12796.z);
                        let _e12815 = unpack2x16float(_e12796.w);
                        let _e12817 = unpack2x16float(_e12800.x);
                        let _e12819 = unpack2x16float(_e12800.y);
                        let _e12821 = unpack2x16float(_e12800.z);
                        let _e12823 = unpack2x16float(_e12800.w);
                        let _e12825 = unpack2x16float(_e12804.x);
                        let _e12827 = unpack2x16float(_e12804.y);
                        let _e12829 = unpack2x16float(_e12804.z);
                        let _e12831 = unpack2x16float(_e12804.w);
                        let _e12833 = unpack2x16float(_e12807.x);
                        let _e12889 = ((((((((((vec3<f32>(_e12809.x, _e12809.y, _e12811.x) * 0.282095f) + (vec3<f32>(_e12811.y, _e12813.x, _e12813.y) * _e11887)) + (vec3<f32>(_e12815.x, _e12815.y, _e12817.x) * _e11888)) + (vec3<f32>(_e12817.y, _e12819.x, _e12819.y) * _e11889)) + (vec3<f32>(_e12821.x, _e12821.y, _e12823.x) * _e11891)) + (vec3<f32>(_e12823.y, _e12825.x, _e12825.y) * _e11893)) + (vec3<f32>(_e12827.x, _e12827.y, _e12829.x) * _e11897)) + (vec3<f32>(_e12829.y, _e12831.x, _e12831.y) * _e11898)) + (vec3<f32>(_e12833.x, _e12833.y, unpack2x16float(_e12807.y).x) * _e11902)) * _e12793);
                        let _e12896 = min((_e11884 + vec3<i32>(1i, 1i, 1i)), _e11903);
                        let _e12905 = (_e11854 + ((_e12896.x + (_e11880.x * (_e12896.y + (_e11880.y * _e12896.z)))) * 4i));
                        let _e12912 = ((((((vec3<f32>(_e12896) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11843) * _e11817) * 2f) - _e11817) - _e11816);
                        let _e12918 = (dot((_e12912 * inverseSqrt(max(dot(_e12912, _e12912), 0.0000000001f))), _e11858) + 1f);
                        let _e12924 = (_e12905 + 3i);
                        let _e12928 = global_5.member[_e12924][1u];
                        let _e12933 = (((_e12357 * _e11886.z) * ((0.25f * (_e12918 * _e12918)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12928).y > 0.5f)));
                        let _e12936 = global_5.member[_e12905];
                        let _e12940 = global_5.member[(_e12905 + 1i)];
                        let _e12944 = global_5.member[(_e12905 + 2i)];
                        let _e12947 = global_5.member[_e12924];
                        let _e12949 = unpack2x16float(_e12936.x);
                        let _e12951 = unpack2x16float(_e12936.y);
                        let _e12953 = unpack2x16float(_e12936.z);
                        let _e12955 = unpack2x16float(_e12936.w);
                        let _e12957 = unpack2x16float(_e12940.x);
                        let _e12959 = unpack2x16float(_e12940.y);
                        let _e12961 = unpack2x16float(_e12940.z);
                        let _e12963 = unpack2x16float(_e12940.w);
                        let _e12965 = unpack2x16float(_e12944.x);
                        let _e12967 = unpack2x16float(_e12944.y);
                        let _e12969 = unpack2x16float(_e12944.z);
                        let _e12971 = unpack2x16float(_e12944.w);
                        let _e12973 = unpack2x16float(_e12947.x);
                        let _e13029 = ((((((((((vec3<f32>(_e12949.x, _e12949.y, _e12951.x) * 0.282095f) + (vec3<f32>(_e12951.y, _e12953.x, _e12953.y) * _e11887)) + (vec3<f32>(_e12955.x, _e12955.y, _e12957.x) * _e11888)) + (vec3<f32>(_e12957.y, _e12959.x, _e12959.y) * _e11889)) + (vec3<f32>(_e12961.x, _e12961.y, _e12963.x) * _e11891)) + (vec3<f32>(_e12963.y, _e12965.x, _e12965.y) * _e11893)) + (vec3<f32>(_e12967.x, _e12967.y, _e12969.x) * _e11897)) + (vec3<f32>(_e12969.y, _e12971.x, _e12971.y) * _e11898)) + (vec3<f32>(_e12973.x, _e12973.y, unpack2x16float(_e12947.y).x) * _e11902)) * _e12933);
                        let _e13034 = (((((((vec4<f32>(_e12044.x, _e12044.y, _e12044.z, _e11948) + vec4<f32>(_e12185.x, _e12185.y, _e12185.z, _e12089)) + vec4<f32>(_e12327.x, _e12327.y, _e12327.z, _e12231)) + vec4<f32>(_e12468.x, _e12468.y, _e12468.z, _e12372)) + vec4<f32>(_e12609.x, _e12609.y, _e12609.z, _e12513)) + vec4<f32>(_e12749.x, _e12749.y, _e12749.z, _e12653)) + vec4<f32>(_e12889.x, _e12889.y, _e12889.z, _e12793)) + vec4<f32>(_e13029.x, _e13029.y, _e13029.z, _e12933));
                        phi_43500_ = _e11779;
                        if (_e13034.w > 0.00001f) {
                            phi_43500_ = mix(_e11779, ((max(_e13034.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e13034.w)) * _e11848.z), vec3(_e11836));
                        }
                        let _e13046 = phi_43500_;
                        phi_43499_ = _e13046;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e13048 = phi_43499_;
                        phi_41401_ = _e13048;
                        phi_41400_ = (_e11781 + 1i);
                    }
                }
                let _e15504 = local_167;
                phi_41494_ = _e15504;
            }
            let _e13051 = phi_41494_;
            let _e13054 = global.member_34[0u];
            phi_41515_ = _e11766;
            if (_e13054 > 0.5f) {
                phi_41472_ = vec3<f32>(0f, 0f, 0f);
                phi_41406_ = 0f;
                phi_41405_ = 0i;
                loop {
                    let _e13058 = phi_41472_;
                    let _e13060 = phi_41406_;
                    let _e13062 = phi_41405_;
                    local_134 = _e13060;
                    local_135 = _e13058;
                    if (_e13062 < i32(_e13054)) {
                        if (_e13060 > 0.999f) {
                            break;
                        }
                        let _e13065 = (_e13062 * 8i);
                        let _e13068 = global_5.member[_e13065];
                        let _e13069 = bitcast<vec4<f32>>(_e13068);
                        let _e13073 = global_5.member[(_e13065 + 1i)];
                        let _e13074 = bitcast<vec4<f32>>(_e13073);
                        let _e13078 = global_5.member[(_e13065 + 2i)];
                        let _e13079 = bitcast<vec4<f32>>(_e13078);
                        let _e13080 = _e13069.xyz;
                        let _e13084 = _e13074.xyz;
                        let _e13088 = _e13079.xyz;
                        let _e13092 = vec3<f32>((dot(_e13080, _e1437) + _e13069.w), (dot(_e13084, _e1437) + _e13074.w), (dot(_e13088, _e1437) + _e13079.w));
                        let _e13096 = global_5.member[(_e13065 + 3i)];
                        let _e13097 = bitcast<vec4<f32>>(_e13096);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e13102 = (_e13097.xyz - abs(_e13092));
                                let _e13107 = min(_e13102.x, min(_e13102.y, _e13102.z));
                                if (_e13107 <= 0f) {
                                    phi_41407_ = 0f;
                                    break;
                                }
                                if (_e13097.w <= 0f) {
                                    phi_41407_ = 1f;
                                    break;
                                }
                                let _e13111 = min((_e13107 / _e13097.w), 1f);
                                phi_41407_ = ((_e13111 * _e13111) * (3f - (2f * _e13111)));
                                break;
                            }
                        }
                        let _e13117 = phi_41407_;
                        if (_e13117 <= 0f) {
                            phi_43505_ = _e13058;
                            phi_43504_ = _e13060;
                            continue;
                        }
                        let _e13122 = global_5.member[(_e13065 + 4i)];
                        let _e13123 = bitcast<vec4<f32>>(_e13122);
                        let _e13127 = global_5.member[(_e13065 + 5i)];
                        let _e13128 = bitcast<vec4<f32>>(_e13127);
                        let _e13132 = vec3<f32>(dot(_e13080, _e11552), dot(_e13084, _e11552), dot(_e13088, _e11552));
                        if (_e13123.w > 0.5f) {
                            let _e13135 = _e13123.xyz;
                            let _e13137 = -(_e13135);
                            let _e13138 = clamp(_e13092, _e13137, _e13135);
                            let _e13142 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e13132));
                            let _e13146 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e13137, _e13135, step(vec3<f32>(0f, 0f, 0f), _e13132)) - _e13138) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e13132, _e13142)), _e13142);
                            let _e13155 = ((_e13138 + (_e13132 * max(min(_e13146.x, min(_e13146.y, _e13146.z)), 0f))) - _e13128.xyz);
                            if (dot(_e13155, _e13155) > 0.000000000001f) {
                                phi_41408_ = normalize(_e13155);
                            } else {
                                phi_41408_ = _e13132;
                            }
                            let _e13160 = phi_41408_;
                            phi_41409_ = _e13160;
                        } else {
                            phi_41409_ = _e13132;
                        }
                        let _e13162 = phi_41409_;
                        let _e13167 = global_5.member[(_e13065 + 6i)][0u];
                        let _e13168 = bitcast<i32>(_e13167);
                        let _e13179 = vec2<f32>(((atan2(_e13162.x, -(_e13162.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e13162.y, -1f, 1f)) * 0.31830987f));
                        let _e13180 = (_e11550 * 5f);
                        let _e13182 = min(i32(_e13180), 4i);
                        local_6 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e13184 = local_6[_e13182];
                        let _e13186 = (_e13168 + _e13184.x);
                        let _e13190 = ((_e13179 * vec2<f32>(_e13184.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e13191 = floor(_e13190);
                        let _e13192 = (_e13190 - _e13191);
                        let _e13194 = i32(_e13191.x);
                        let _e13196 = i32(_e13191.y);
                        phi_41410_ = _e13194;
                        if (_e13194 < 0i) {
                            phi_41410_ = (_e13194 + _e13184.y);
                        }
                        let _e13201 = phi_41410_;
                        phi_41411_ = _e13201;
                        if (_e13201 >= _e13184.y) {
                            phi_41411_ = (_e13201 - _e13184.y);
                        }
                        let _e13206 = phi_41411_;
                        let _e13207 = (_e13206 + 1i);
                        let _e13209 = select(_e13207, 0i, (_e13207 == _e13184.y));
                        let _e13216 = (_e13186 + (max(_e13196, 0i) * _e13184.y));
                        let _e13217 = (_e13216 + _e13206);
                        let _e13222 = global_5.member[(_e13217 >> bitcast<u32>(1i))];
                        if ((_e13217 & 1i) == 0i) {
                            phi_41417_ = _e13222.xy;
                        } else {
                            phi_41417_ = _e13222.zw;
                        }
                        let _e13228 = phi_41417_;
                        let _e13230 = unpack2x16float(_e13228.x);
                        let _e13237 = (_e13216 + _e13209);
                        let _e13242 = global_5.member[(_e13237 >> bitcast<u32>(1i))];
                        if ((_e13237 & 1i) == 0i) {
                            phi_41419_ = _e13242.xy;
                        } else {
                            phi_41419_ = _e13242.zw;
                        }
                        let _e13248 = phi_41419_;
                        let _e13250 = unpack2x16float(_e13248.x);
                        let _e13258 = (_e13186 + (min((_e13196 + 1i), (_e13184.z - 1i)) * _e13184.y));
                        let _e13259 = (_e13258 + _e13206);
                        let _e13264 = global_5.member[(_e13259 >> bitcast<u32>(1i))];
                        if ((_e13259 & 1i) == 0i) {
                            phi_41422_ = _e13264.xy;
                        } else {
                            phi_41422_ = _e13264.zw;
                        }
                        let _e13270 = phi_41422_;
                        let _e13272 = unpack2x16float(_e13270.x);
                        let _e13279 = (_e13258 + _e13209);
                        let _e13284 = global_5.member[(_e13279 >> bitcast<u32>(1i))];
                        if ((_e13279 & 1i) == 0i) {
                            phi_41423_ = _e13284.xy;
                        } else {
                            phi_41423_ = _e13284.zw;
                        }
                        let _e13290 = phi_41423_;
                        let _e13292 = unpack2x16float(_e13290.x);
                        let _e13300 = vec3(_e13192.x);
                        local_5 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e13308 = local_5[(_e13182 + 1i)];
                        let _e13310 = (_e13168 + _e13308.x);
                        let _e13314 = ((_e13179 * vec2<f32>(_e13308.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e13315 = floor(_e13314);
                        let _e13316 = (_e13314 - _e13315);
                        let _e13318 = i32(_e13315.x);
                        let _e13320 = i32(_e13315.y);
                        phi_41424_ = _e13318;
                        if (_e13318 < 0i) {
                            phi_41424_ = (_e13318 + _e13308.y);
                        }
                        let _e13325 = phi_41424_;
                        phi_41425_ = _e13325;
                        if (_e13325 >= _e13308.y) {
                            phi_41425_ = (_e13325 - _e13308.y);
                        }
                        let _e13330 = phi_41425_;
                        let _e13331 = (_e13330 + 1i);
                        let _e13333 = select(_e13331, 0i, (_e13331 == _e13308.y));
                        let _e13340 = (_e13310 + (max(_e13320, 0i) * _e13308.y));
                        let _e13341 = (_e13340 + _e13330);
                        let _e13346 = global_5.member[(_e13341 >> bitcast<u32>(1i))];
                        if ((_e13341 & 1i) == 0i) {
                            phi_41431_ = _e13346.xy;
                        } else {
                            phi_41431_ = _e13346.zw;
                        }
                        let _e13352 = phi_41431_;
                        let _e13354 = unpack2x16float(_e13352.x);
                        let _e13361 = (_e13340 + _e13333);
                        let _e13366 = global_5.member[(_e13361 >> bitcast<u32>(1i))];
                        if ((_e13361 & 1i) == 0i) {
                            phi_41433_ = _e13366.xy;
                        } else {
                            phi_41433_ = _e13366.zw;
                        }
                        let _e13372 = phi_41433_;
                        let _e13374 = unpack2x16float(_e13372.x);
                        let _e13382 = (_e13310 + (min((_e13320 + 1i), (_e13308.z - 1i)) * _e13308.y));
                        let _e13383 = (_e13382 + _e13330);
                        let _e13388 = global_5.member[(_e13383 >> bitcast<u32>(1i))];
                        if ((_e13383 & 1i) == 0i) {
                            phi_41436_ = _e13388.xy;
                        } else {
                            phi_41436_ = _e13388.zw;
                        }
                        let _e13394 = phi_41436_;
                        let _e13396 = unpack2x16float(_e13394.x);
                        let _e13403 = (_e13382 + _e13333);
                        let _e13408 = global_5.member[(_e13403 >> bitcast<u32>(1i))];
                        if ((_e13403 & 1i) == 0i) {
                            phi_41437_ = _e13408.xy;
                        } else {
                            phi_41437_ = _e13408.zw;
                        }
                        let _e13414 = phi_41437_;
                        let _e13416 = unpack2x16float(_e13414.x);
                        let _e13424 = vec3(_e13316.x);
                        let _e13437 = (_e13117 * (1f - _e13060));
                        phi_43505_ = (_e13058 + ((mix(mix(mix(vec3<f32>(_e13230.x, _e13230.y, unpack2x16float(_e13228.y).x), vec3<f32>(_e13250.x, _e13250.y, unpack2x16float(_e13248.y).x), _e13300), mix(vec3<f32>(_e13272.x, _e13272.y, unpack2x16float(_e13270.y).x), vec3<f32>(_e13292.x, _e13292.y, unpack2x16float(_e13290.y).x), _e13300), vec3(_e13192.y)), mix(mix(vec3<f32>(_e13354.x, _e13354.y, unpack2x16float(_e13352.y).x), vec3<f32>(_e13374.x, _e13374.y, unpack2x16float(_e13372.y).x), _e13424), mix(vec3<f32>(_e13396.x, _e13396.y, unpack2x16float(_e13394.y).x), vec3<f32>(_e13416.x, _e13416.y, unpack2x16float(_e13414.y).x), _e13424), vec3(_e13316.y)), vec3((_e13180 - f32(_e13182)))) * _e13128.w) * _e13437));
                        phi_43504_ = (_e13060 + _e13437);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e13442 = phi_43505_;
                        let _e13444 = phi_43504_;
                        phi_41472_ = _e13442;
                        phi_41406_ = _e13444;
                        phi_41405_ = (_e13062 + 1i);
                    }
                }
                let _e13447 = local_134;
                let _e13451 = local_135;
                phi_41515_ = (_e13451 + (_e11766 * (1f - _e13447)));
            }
            let _e13454 = phi_41515_;
            if _e11556 {
                let _e13459 = textureSample(global_8, global_9, (((vec2<f32>(_e8515, _e11550) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_41516_ = _e13459.xy;
            } else {
                let _e13462 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e11550) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_41516_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e13462.x * _e13462.x), exp2((-9.28f * _e8515))) * _e13462.x) + _e13462.y)) + _e13462.zw);
            }
            let _e13475 = phi_41516_;
            let _e13480 = ((_e8519 * _e13475.x) + vec3(_e13475.y));
            let _e13489 = (_e11536 + ((_e13480 * _e13454) * _e2294));
            phi_42971_ = _e13489;
            phi_42334_ = (((_e2200 * (1f - _e4482)) * ((_e11538 * (vec3<f32>(1f, 1f, 1f) - _e8519)) + (((vec3<f32>(1f, 1f, 1f) - _e13480) * _e13051) * _e2294))) + _e13489);
        }
        let _e13493 = phi_42971_;
        let _e13495 = phi_42334_;
        phi_42962_ = _e13493;
        phi_42330_ = _e13495;
    }
    let _e13497 = phi_42962_;
    let _e13499 = phi_42330_;
    let _e13502 = global_10.member_1[1u];
    let _e13506 = global_10.member_5;
    let _e13508 = textureSample(global_34, global_7, _e454);
    let _e13511 = global_31;
    let _e13516 = global_33[2u];
    let _e13520 = -(length(_e1438));
    let _e13523 = global.member_7[3u];
    let _e13529 = global.member_9[3u];
    phi_42539_ = (1f - exp((_e13520 * _e13523)));
    if (_e13529 != 0f) {
        let _e13533 = (_e13529 * (_e1437 - _e1436).y);
        if (abs(_e13533) < 0.0001f) {
            phi_42536_ = (1f - (0.5f * _e13533));
        } else {
            phi_42536_ = ((1f - exp(min(-(_e13533), 60f))) / _e13533);
        }
        let _e13544 = phi_42536_;
        let _e13548 = global.member_6[1u];
        let _e13551 = global.member_6[3u];
        phi_42539_ = (1f - exp(((_e13520 * (_e13523 * exp(min((-(_e13529) * (_e13548 - _e13551)), 30f)))) * _e13544)));
    }
    let _e13562 = phi_42539_;
    let _e13564 = global.member_7;
    let _e13570 = global.member_34[2u];
    phi_42957_ = mix((mix(_e13499, _e2200, vec3(_e13502)) + (((_e13506.xyz * _e13508.xyz) * (vec3<f32>(1f, 1f, 1f) + _e13511.yzw)) * _e13516)), _e13564.xyz, vec3(_e13562));
    if (_e13570 > 0.5f) {
        let _e13574 = global.member_29[0u];
        if (_e13574 > 0.5f) {
            let _e13577 = global.member_29;
            let _e13584 = ((_e13577.z * _e1429.x) - (_e13577.w * _e1429.z));
            let _e13588 = ((_e13577.w * _e1429.x) + (_e13577.z * _e1429.z));
            let _e13592 = (1.092548f * _e13584);
            local_4 = array<f32, 9>(0.282095f, (0.488603f * _e1429.y), (0.488603f * _e13588), (0.488603f * _e13584), (_e13592 * _e1429.y), ((1.092548f * _e1429.y) * _e13588), (0.315392f * (((3f * _e13588) * _e13588) - 1f)), (_e13592 * _e13588), (0.546274f * ((_e13584 * _e13584) - (_e1429.y * _e1429.y))));
            phi_42744_ = vec3<f32>(0f, 0f, 0f);
            phi_42743_ = 0i;
            loop {
                let _e13607 = phi_42744_;
                let _e13609 = phi_42743_;
                local_136 = _e13607;
                if (_e13609 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e13613 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e13609, 0i)), 0i);
                    let _e13616 = local_4[_e13609];
                    phi_42744_ = (_e13607 + (_e13613.xyz * _e13616));
                    phi_42743_ = (_e13609 + 1i);
                }
            }
            let _e13621 = local_136;
            let _e13625 = global.member_29[1u];
            phi_42745_ = (max(_e13621, vec3<f32>(0f, 0f, 0f)) * _e13625);
        } else {
            let _e13628 = global.member_9;
            let _e13631 = global.member_8;
            let _e13640 = global.member_8[3u];
            phi_42745_ = (mix(_e13628.xyz, _e13631.xyz, vec3(((_e1429.y * 0.5f) + 0.5f))) * _e13640);
        }
        let _e13643 = phi_42745_;
        let _e13646 = global.member_34[1u];
        phi_42750_ = _e13643;
        if (_e13646 > 0.5f) {
            let _e13651 = global.member_34[0u];
            phi_42749_ = _e13643;
            phi_42748_ = 0i;
            loop {
                let _e13654 = phi_42749_;
                let _e13656 = phi_42748_;
                local_168 = _e13654;
                if (_e13656 < i32(_e13646)) {
                    let _e13659 = (8i * (i32(_e13651) + _e13656));
                    let _e13663 = global_5.member[(_e13659 + 3i)];
                    let _e13664 = bitcast<vec4<f32>>(_e13663);
                    let _e13667 = global_5.member[_e13659];
                    let _e13668 = bitcast<vec4<f32>>(_e13667);
                    let _e13672 = global_5.member[(_e13659 + 1i)];
                    let _e13673 = bitcast<vec4<f32>>(_e13672);
                    let _e13677 = global_5.member[(_e13659 + 2i)];
                    let _e13678 = bitcast<vec4<f32>>(_e13677);
                    let _e13679 = _e13668.xyz;
                    let _e13683 = _e13673.xyz;
                    let _e13687 = _e13678.xyz;
                    let _e13691 = vec3<f32>((dot(_e13679, _e1437) + _e13668.w), (dot(_e13683, _e1437) + _e13673.w), (dot(_e13687, _e1437) + _e13678.w));
                    let _e13692 = _e13664.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e13696 = (_e13692 - abs(_e13691));
                            let _e13701 = min(_e13696.x, min(_e13696.y, _e13696.z));
                            if (_e13701 <= 0f) {
                                phi_43279_ = 0f;
                                break;
                            }
                            if (_e13664.w <= 0f) {
                                phi_43279_ = 1f;
                                break;
                            }
                            let _e13705 = min((_e13701 / _e13664.w), 1f);
                            phi_43279_ = ((_e13705 * _e13705) * (3f - (2f * _e13705)));
                            break;
                        }
                    }
                    let _e13711 = phi_43279_;
                    if (_e13711 <= 0f) {
                        phi_43600_ = _e13654;
                        continue;
                    }
                    let _e13716 = global_5.member[(_e13659 + 4i)];
                    let _e13718 = bitcast<vec4<f32>>(_e13716).xyz;
                    let _e13722 = global_5.member[(_e13659 + 5i)];
                    let _e13723 = bitcast<vec4<f32>>(_e13722);
                    let _e13728 = global_5.member[(_e13659 + 6i)][0u];
                    let _e13729 = bitcast<i32>(_e13728);
                    let _e13730 = dot(_e13679, _e1429);
                    let _e13731 = dot(_e13683, _e1429);
                    let _e13732 = dot(_e13687, _e1429);
                    let _e13733 = vec3<f32>(_e13730, _e13731, _e13732);
                    let _e13739 = ((_e1437 + (_e1429 * _e13723.x)) + (_e1439 * _e13723.y));
                    let _e13754 = clamp(((((vec3<f32>((dot(_e13679, _e13739) + _e13668.w), (dot(_e13683, _e13739) + _e13673.w), (dot(_e13687, _e13739) + _e13678.w)) + _e13692) / max((_e13692 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e13718) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e13718 - vec3<f32>(1f, 1f, 1f)));
                    let _e13755 = vec3<i32>(_e13718);
                    let _e13759 = min(vec3<i32>(_e13754), max((_e13755 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e13761 = (_e13754 - vec3<f32>(_e13759));
                    let _e13762 = (0.488603f * _e13731);
                    let _e13763 = (0.488603f * _e13732);
                    let _e13764 = (0.488603f * _e13730);
                    let _e13765 = (1.092548f * _e13730);
                    let _e13766 = (_e13765 * _e13731);
                    let _e13768 = ((1.092548f * _e13731) * _e13732);
                    let _e13772 = (0.315392f * (((3f * _e13732) * _e13732) - 1f));
                    let _e13773 = (_e13765 * _e13732);
                    let _e13777 = (0.546274f * ((_e13730 * _e13730) - (_e13731 * _e13731)));
                    let _e13778 = (_e13755 - vec3<i32>(1i, 1i, 1i));
                    let _e13779 = min(_e13759, _e13778);
                    let _e13790 = (_e13729 + ((_e13779.x + (_e13755.x * (_e13779.y + (_e13755.y * _e13779.z)))) * 4i));
                    let _e13791 = (vec3<f32>(1f, 1f, 1f) - _e13761);
                    let _e13798 = ((((((vec3<f32>(_e13779) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13718) * _e13692) * 2f) - _e13692) - _e13691);
                    let _e13804 = (dot((_e13798 * inverseSqrt(max(dot(_e13798, _e13798), 0.0000000001f))), _e13733) + 1f);
                    let _e13807 = (_e13791.x * _e13791.y);
                    let _e13814 = (_e13790 + 3i);
                    let _e13818 = global_5.member[_e13814][1u];
                    let _e13823 = (((_e13807 * _e13791.z) * ((0.25f * (_e13804 * _e13804)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13818).y > 0.5f)));
                    let _e13826 = global_5.member[_e13790];
                    let _e13830 = global_5.member[(_e13790 + 1i)];
                    let _e13834 = global_5.member[(_e13790 + 2i)];
                    let _e13837 = global_5.member[_e13814];
                    let _e13839 = unpack2x16float(_e13826.x);
                    let _e13841 = unpack2x16float(_e13826.y);
                    let _e13843 = unpack2x16float(_e13826.z);
                    let _e13845 = unpack2x16float(_e13826.w);
                    let _e13847 = unpack2x16float(_e13830.x);
                    let _e13849 = unpack2x16float(_e13830.y);
                    let _e13851 = unpack2x16float(_e13830.z);
                    let _e13853 = unpack2x16float(_e13830.w);
                    let _e13855 = unpack2x16float(_e13834.x);
                    let _e13857 = unpack2x16float(_e13834.y);
                    let _e13859 = unpack2x16float(_e13834.z);
                    let _e13861 = unpack2x16float(_e13834.w);
                    let _e13863 = unpack2x16float(_e13837.x);
                    let _e13919 = ((((((((((vec3<f32>(_e13839.x, _e13839.y, _e13841.x) * 0.282095f) + (vec3<f32>(_e13841.y, _e13843.x, _e13843.y) * _e13762)) + (vec3<f32>(_e13845.x, _e13845.y, _e13847.x) * _e13763)) + (vec3<f32>(_e13847.y, _e13849.x, _e13849.y) * _e13764)) + (vec3<f32>(_e13851.x, _e13851.y, _e13853.x) * _e13766)) + (vec3<f32>(_e13853.y, _e13855.x, _e13855.y) * _e13768)) + (vec3<f32>(_e13857.x, _e13857.y, _e13859.x) * _e13772)) + (vec3<f32>(_e13859.y, _e13861.x, _e13861.y) * _e13773)) + (vec3<f32>(_e13863.x, _e13863.y, unpack2x16float(_e13837.y).x) * _e13777)) * _e13823);
                    let _e13925 = min((_e13759 + vec3<i32>(1i, 0i, 0i)), _e13778);
                    let _e13934 = (_e13729 + ((_e13925.x + (_e13755.x * (_e13925.y + (_e13755.y * _e13925.z)))) * 4i));
                    let _e13941 = ((((((vec3<f32>(_e13925) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13718) * _e13692) * 2f) - _e13692) - _e13691);
                    let _e13947 = (dot((_e13941 * inverseSqrt(max(dot(_e13941, _e13941), 0.0000000001f))), _e13733) + 1f);
                    let _e13949 = (_e13761.x * _e13791.y);
                    let _e13955 = (_e13934 + 3i);
                    let _e13959 = global_5.member[_e13955][1u];
                    let _e13964 = (((_e13949 * _e13791.z) * ((0.25f * (_e13947 * _e13947)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13959).y > 0.5f)));
                    let _e13967 = global_5.member[_e13934];
                    let _e13971 = global_5.member[(_e13934 + 1i)];
                    let _e13975 = global_5.member[(_e13934 + 2i)];
                    let _e13978 = global_5.member[_e13955];
                    let _e13980 = unpack2x16float(_e13967.x);
                    let _e13982 = unpack2x16float(_e13967.y);
                    let _e13984 = unpack2x16float(_e13967.z);
                    let _e13986 = unpack2x16float(_e13967.w);
                    let _e13988 = unpack2x16float(_e13971.x);
                    let _e13990 = unpack2x16float(_e13971.y);
                    let _e13992 = unpack2x16float(_e13971.z);
                    let _e13994 = unpack2x16float(_e13971.w);
                    let _e13996 = unpack2x16float(_e13975.x);
                    let _e13998 = unpack2x16float(_e13975.y);
                    let _e14000 = unpack2x16float(_e13975.z);
                    let _e14002 = unpack2x16float(_e13975.w);
                    let _e14004 = unpack2x16float(_e13978.x);
                    let _e14060 = ((((((((((vec3<f32>(_e13980.x, _e13980.y, _e13982.x) * 0.282095f) + (vec3<f32>(_e13982.y, _e13984.x, _e13984.y) * _e13762)) + (vec3<f32>(_e13986.x, _e13986.y, _e13988.x) * _e13763)) + (vec3<f32>(_e13988.y, _e13990.x, _e13990.y) * _e13764)) + (vec3<f32>(_e13992.x, _e13992.y, _e13994.x) * _e13766)) + (vec3<f32>(_e13994.y, _e13996.x, _e13996.y) * _e13768)) + (vec3<f32>(_e13998.x, _e13998.y, _e14000.x) * _e13772)) + (vec3<f32>(_e14000.y, _e14002.x, _e14002.y) * _e13773)) + (vec3<f32>(_e14004.x, _e14004.y, unpack2x16float(_e13978.y).x) * _e13777)) * _e13964);
                    let _e14067 = min((_e13759 + vec3<i32>(0i, 1i, 0i)), _e13778);
                    let _e14076 = (_e13729 + ((_e14067.x + (_e13755.x * (_e14067.y + (_e13755.y * _e14067.z)))) * 4i));
                    let _e14083 = ((((((vec3<f32>(_e14067) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13718) * _e13692) * 2f) - _e13692) - _e13691);
                    let _e14089 = (dot((_e14083 * inverseSqrt(max(dot(_e14083, _e14083), 0.0000000001f))), _e13733) + 1f);
                    let _e14091 = (_e13791.x * _e13761.y);
                    let _e14097 = (_e14076 + 3i);
                    let _e14101 = global_5.member[_e14097][1u];
                    let _e14106 = (((_e14091 * _e13791.z) * ((0.25f * (_e14089 * _e14089)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14101).y > 0.5f)));
                    let _e14109 = global_5.member[_e14076];
                    let _e14113 = global_5.member[(_e14076 + 1i)];
                    let _e14117 = global_5.member[(_e14076 + 2i)];
                    let _e14120 = global_5.member[_e14097];
                    let _e14122 = unpack2x16float(_e14109.x);
                    let _e14124 = unpack2x16float(_e14109.y);
                    let _e14126 = unpack2x16float(_e14109.z);
                    let _e14128 = unpack2x16float(_e14109.w);
                    let _e14130 = unpack2x16float(_e14113.x);
                    let _e14132 = unpack2x16float(_e14113.y);
                    let _e14134 = unpack2x16float(_e14113.z);
                    let _e14136 = unpack2x16float(_e14113.w);
                    let _e14138 = unpack2x16float(_e14117.x);
                    let _e14140 = unpack2x16float(_e14117.y);
                    let _e14142 = unpack2x16float(_e14117.z);
                    let _e14144 = unpack2x16float(_e14117.w);
                    let _e14146 = unpack2x16float(_e14120.x);
                    let _e14202 = ((((((((((vec3<f32>(_e14122.x, _e14122.y, _e14124.x) * 0.282095f) + (vec3<f32>(_e14124.y, _e14126.x, _e14126.y) * _e13762)) + (vec3<f32>(_e14128.x, _e14128.y, _e14130.x) * _e13763)) + (vec3<f32>(_e14130.y, _e14132.x, _e14132.y) * _e13764)) + (vec3<f32>(_e14134.x, _e14134.y, _e14136.x) * _e13766)) + (vec3<f32>(_e14136.y, _e14138.x, _e14138.y) * _e13768)) + (vec3<f32>(_e14140.x, _e14140.y, _e14142.x) * _e13772)) + (vec3<f32>(_e14142.y, _e14144.x, _e14144.y) * _e13773)) + (vec3<f32>(_e14146.x, _e14146.y, unpack2x16float(_e14120.y).x) * _e13777)) * _e14106);
                    let _e14209 = min((_e13759 + vec3<i32>(1i, 1i, 0i)), _e13778);
                    let _e14218 = (_e13729 + ((_e14209.x + (_e13755.x * (_e14209.y + (_e13755.y * _e14209.z)))) * 4i));
                    let _e14225 = ((((((vec3<f32>(_e14209) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13718) * _e13692) * 2f) - _e13692) - _e13691);
                    let _e14231 = (dot((_e14225 * inverseSqrt(max(dot(_e14225, _e14225), 0.0000000001f))), _e13733) + 1f);
                    let _e14232 = (_e13761.x * _e13761.y);
                    let _e14238 = (_e14218 + 3i);
                    let _e14242 = global_5.member[_e14238][1u];
                    let _e14247 = (((_e14232 * _e13791.z) * ((0.25f * (_e14231 * _e14231)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14242).y > 0.5f)));
                    let _e14250 = global_5.member[_e14218];
                    let _e14254 = global_5.member[(_e14218 + 1i)];
                    let _e14258 = global_5.member[(_e14218 + 2i)];
                    let _e14261 = global_5.member[_e14238];
                    let _e14263 = unpack2x16float(_e14250.x);
                    let _e14265 = unpack2x16float(_e14250.y);
                    let _e14267 = unpack2x16float(_e14250.z);
                    let _e14269 = unpack2x16float(_e14250.w);
                    let _e14271 = unpack2x16float(_e14254.x);
                    let _e14273 = unpack2x16float(_e14254.y);
                    let _e14275 = unpack2x16float(_e14254.z);
                    let _e14277 = unpack2x16float(_e14254.w);
                    let _e14279 = unpack2x16float(_e14258.x);
                    let _e14281 = unpack2x16float(_e14258.y);
                    let _e14283 = unpack2x16float(_e14258.z);
                    let _e14285 = unpack2x16float(_e14258.w);
                    let _e14287 = unpack2x16float(_e14261.x);
                    let _e14343 = ((((((((((vec3<f32>(_e14263.x, _e14263.y, _e14265.x) * 0.282095f) + (vec3<f32>(_e14265.y, _e14267.x, _e14267.y) * _e13762)) + (vec3<f32>(_e14269.x, _e14269.y, _e14271.x) * _e13763)) + (vec3<f32>(_e14271.y, _e14273.x, _e14273.y) * _e13764)) + (vec3<f32>(_e14275.x, _e14275.y, _e14277.x) * _e13766)) + (vec3<f32>(_e14277.y, _e14279.x, _e14279.y) * _e13768)) + (vec3<f32>(_e14281.x, _e14281.y, _e14283.x) * _e13772)) + (vec3<f32>(_e14283.y, _e14285.x, _e14285.y) * _e13773)) + (vec3<f32>(_e14287.x, _e14287.y, unpack2x16float(_e14261.y).x) * _e13777)) * _e14247);
                    let _e14350 = min((_e13759 + vec3<i32>(0i, 0i, 1i)), _e13778);
                    let _e14359 = (_e13729 + ((_e14350.x + (_e13755.x * (_e14350.y + (_e13755.y * _e14350.z)))) * 4i));
                    let _e14366 = ((((((vec3<f32>(_e14350) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13718) * _e13692) * 2f) - _e13692) - _e13691);
                    let _e14372 = (dot((_e14366 * inverseSqrt(max(dot(_e14366, _e14366), 0.0000000001f))), _e13733) + 1f);
                    let _e14379 = (_e14359 + 3i);
                    let _e14383 = global_5.member[_e14379][1u];
                    let _e14388 = (((_e13807 * _e13761.z) * ((0.25f * (_e14372 * _e14372)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14383).y > 0.5f)));
                    let _e14391 = global_5.member[_e14359];
                    let _e14395 = global_5.member[(_e14359 + 1i)];
                    let _e14399 = global_5.member[(_e14359 + 2i)];
                    let _e14402 = global_5.member[_e14379];
                    let _e14404 = unpack2x16float(_e14391.x);
                    let _e14406 = unpack2x16float(_e14391.y);
                    let _e14408 = unpack2x16float(_e14391.z);
                    let _e14410 = unpack2x16float(_e14391.w);
                    let _e14412 = unpack2x16float(_e14395.x);
                    let _e14414 = unpack2x16float(_e14395.y);
                    let _e14416 = unpack2x16float(_e14395.z);
                    let _e14418 = unpack2x16float(_e14395.w);
                    let _e14420 = unpack2x16float(_e14399.x);
                    let _e14422 = unpack2x16float(_e14399.y);
                    let _e14424 = unpack2x16float(_e14399.z);
                    let _e14426 = unpack2x16float(_e14399.w);
                    let _e14428 = unpack2x16float(_e14402.x);
                    let _e14484 = ((((((((((vec3<f32>(_e14404.x, _e14404.y, _e14406.x) * 0.282095f) + (vec3<f32>(_e14406.y, _e14408.x, _e14408.y) * _e13762)) + (vec3<f32>(_e14410.x, _e14410.y, _e14412.x) * _e13763)) + (vec3<f32>(_e14412.y, _e14414.x, _e14414.y) * _e13764)) + (vec3<f32>(_e14416.x, _e14416.y, _e14418.x) * _e13766)) + (vec3<f32>(_e14418.y, _e14420.x, _e14420.y) * _e13768)) + (vec3<f32>(_e14422.x, _e14422.y, _e14424.x) * _e13772)) + (vec3<f32>(_e14424.y, _e14426.x, _e14426.y) * _e13773)) + (vec3<f32>(_e14428.x, _e14428.y, unpack2x16float(_e14402.y).x) * _e13777)) * _e14388);
                    let _e14491 = min((_e13759 + vec3<i32>(1i, 0i, 1i)), _e13778);
                    let _e14500 = (_e13729 + ((_e14491.x + (_e13755.x * (_e14491.y + (_e13755.y * _e14491.z)))) * 4i));
                    let _e14507 = ((((((vec3<f32>(_e14491) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13718) * _e13692) * 2f) - _e13692) - _e13691);
                    let _e14513 = (dot((_e14507 * inverseSqrt(max(dot(_e14507, _e14507), 0.0000000001f))), _e13733) + 1f);
                    let _e14519 = (_e14500 + 3i);
                    let _e14523 = global_5.member[_e14519][1u];
                    let _e14528 = (((_e13949 * _e13761.z) * ((0.25f * (_e14513 * _e14513)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14523).y > 0.5f)));
                    let _e14531 = global_5.member[_e14500];
                    let _e14535 = global_5.member[(_e14500 + 1i)];
                    let _e14539 = global_5.member[(_e14500 + 2i)];
                    let _e14542 = global_5.member[_e14519];
                    let _e14544 = unpack2x16float(_e14531.x);
                    let _e14546 = unpack2x16float(_e14531.y);
                    let _e14548 = unpack2x16float(_e14531.z);
                    let _e14550 = unpack2x16float(_e14531.w);
                    let _e14552 = unpack2x16float(_e14535.x);
                    let _e14554 = unpack2x16float(_e14535.y);
                    let _e14556 = unpack2x16float(_e14535.z);
                    let _e14558 = unpack2x16float(_e14535.w);
                    let _e14560 = unpack2x16float(_e14539.x);
                    let _e14562 = unpack2x16float(_e14539.y);
                    let _e14564 = unpack2x16float(_e14539.z);
                    let _e14566 = unpack2x16float(_e14539.w);
                    let _e14568 = unpack2x16float(_e14542.x);
                    let _e14624 = ((((((((((vec3<f32>(_e14544.x, _e14544.y, _e14546.x) * 0.282095f) + (vec3<f32>(_e14546.y, _e14548.x, _e14548.y) * _e13762)) + (vec3<f32>(_e14550.x, _e14550.y, _e14552.x) * _e13763)) + (vec3<f32>(_e14552.y, _e14554.x, _e14554.y) * _e13764)) + (vec3<f32>(_e14556.x, _e14556.y, _e14558.x) * _e13766)) + (vec3<f32>(_e14558.y, _e14560.x, _e14560.y) * _e13768)) + (vec3<f32>(_e14562.x, _e14562.y, _e14564.x) * _e13772)) + (vec3<f32>(_e14564.y, _e14566.x, _e14566.y) * _e13773)) + (vec3<f32>(_e14568.x, _e14568.y, unpack2x16float(_e14542.y).x) * _e13777)) * _e14528);
                    let _e14631 = min((_e13759 + vec3<i32>(0i, 1i, 1i)), _e13778);
                    let _e14640 = (_e13729 + ((_e14631.x + (_e13755.x * (_e14631.y + (_e13755.y * _e14631.z)))) * 4i));
                    let _e14647 = ((((((vec3<f32>(_e14631) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13718) * _e13692) * 2f) - _e13692) - _e13691);
                    let _e14653 = (dot((_e14647 * inverseSqrt(max(dot(_e14647, _e14647), 0.0000000001f))), _e13733) + 1f);
                    let _e14659 = (_e14640 + 3i);
                    let _e14663 = global_5.member[_e14659][1u];
                    let _e14668 = (((_e14091 * _e13761.z) * ((0.25f * (_e14653 * _e14653)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14663).y > 0.5f)));
                    let _e14671 = global_5.member[_e14640];
                    let _e14675 = global_5.member[(_e14640 + 1i)];
                    let _e14679 = global_5.member[(_e14640 + 2i)];
                    let _e14682 = global_5.member[_e14659];
                    let _e14684 = unpack2x16float(_e14671.x);
                    let _e14686 = unpack2x16float(_e14671.y);
                    let _e14688 = unpack2x16float(_e14671.z);
                    let _e14690 = unpack2x16float(_e14671.w);
                    let _e14692 = unpack2x16float(_e14675.x);
                    let _e14694 = unpack2x16float(_e14675.y);
                    let _e14696 = unpack2x16float(_e14675.z);
                    let _e14698 = unpack2x16float(_e14675.w);
                    let _e14700 = unpack2x16float(_e14679.x);
                    let _e14702 = unpack2x16float(_e14679.y);
                    let _e14704 = unpack2x16float(_e14679.z);
                    let _e14706 = unpack2x16float(_e14679.w);
                    let _e14708 = unpack2x16float(_e14682.x);
                    let _e14764 = ((((((((((vec3<f32>(_e14684.x, _e14684.y, _e14686.x) * 0.282095f) + (vec3<f32>(_e14686.y, _e14688.x, _e14688.y) * _e13762)) + (vec3<f32>(_e14690.x, _e14690.y, _e14692.x) * _e13763)) + (vec3<f32>(_e14692.y, _e14694.x, _e14694.y) * _e13764)) + (vec3<f32>(_e14696.x, _e14696.y, _e14698.x) * _e13766)) + (vec3<f32>(_e14698.y, _e14700.x, _e14700.y) * _e13768)) + (vec3<f32>(_e14702.x, _e14702.y, _e14704.x) * _e13772)) + (vec3<f32>(_e14704.y, _e14706.x, _e14706.y) * _e13773)) + (vec3<f32>(_e14708.x, _e14708.y, unpack2x16float(_e14682.y).x) * _e13777)) * _e14668);
                    let _e14771 = min((_e13759 + vec3<i32>(1i, 1i, 1i)), _e13778);
                    let _e14780 = (_e13729 + ((_e14771.x + (_e13755.x * (_e14771.y + (_e13755.y * _e14771.z)))) * 4i));
                    let _e14787 = ((((((vec3<f32>(_e14771) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13718) * _e13692) * 2f) - _e13692) - _e13691);
                    let _e14793 = (dot((_e14787 * inverseSqrt(max(dot(_e14787, _e14787), 0.0000000001f))), _e13733) + 1f);
                    let _e14799 = (_e14780 + 3i);
                    let _e14803 = global_5.member[_e14799][1u];
                    let _e14808 = (((_e14232 * _e13761.z) * ((0.25f * (_e14793 * _e14793)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14803).y > 0.5f)));
                    let _e14811 = global_5.member[_e14780];
                    let _e14815 = global_5.member[(_e14780 + 1i)];
                    let _e14819 = global_5.member[(_e14780 + 2i)];
                    let _e14822 = global_5.member[_e14799];
                    let _e14824 = unpack2x16float(_e14811.x);
                    let _e14826 = unpack2x16float(_e14811.y);
                    let _e14828 = unpack2x16float(_e14811.z);
                    let _e14830 = unpack2x16float(_e14811.w);
                    let _e14832 = unpack2x16float(_e14815.x);
                    let _e14834 = unpack2x16float(_e14815.y);
                    let _e14836 = unpack2x16float(_e14815.z);
                    let _e14838 = unpack2x16float(_e14815.w);
                    let _e14840 = unpack2x16float(_e14819.x);
                    let _e14842 = unpack2x16float(_e14819.y);
                    let _e14844 = unpack2x16float(_e14819.z);
                    let _e14846 = unpack2x16float(_e14819.w);
                    let _e14848 = unpack2x16float(_e14822.x);
                    let _e14904 = ((((((((((vec3<f32>(_e14824.x, _e14824.y, _e14826.x) * 0.282095f) + (vec3<f32>(_e14826.y, _e14828.x, _e14828.y) * _e13762)) + (vec3<f32>(_e14830.x, _e14830.y, _e14832.x) * _e13763)) + (vec3<f32>(_e14832.y, _e14834.x, _e14834.y) * _e13764)) + (vec3<f32>(_e14836.x, _e14836.y, _e14838.x) * _e13766)) + (vec3<f32>(_e14838.y, _e14840.x, _e14840.y) * _e13768)) + (vec3<f32>(_e14842.x, _e14842.y, _e14844.x) * _e13772)) + (vec3<f32>(_e14844.y, _e14846.x, _e14846.y) * _e13773)) + (vec3<f32>(_e14848.x, _e14848.y, unpack2x16float(_e14822.y).x) * _e13777)) * _e14808);
                    let _e14909 = (((((((vec4<f32>(_e13919.x, _e13919.y, _e13919.z, _e13823) + vec4<f32>(_e14060.x, _e14060.y, _e14060.z, _e13964)) + vec4<f32>(_e14202.x, _e14202.y, _e14202.z, _e14106)) + vec4<f32>(_e14343.x, _e14343.y, _e14343.z, _e14247)) + vec4<f32>(_e14484.x, _e14484.y, _e14484.z, _e14388)) + vec4<f32>(_e14624.x, _e14624.y, _e14624.z, _e14528)) + vec4<f32>(_e14764.x, _e14764.y, _e14764.z, _e14668)) + vec4<f32>(_e14904.x, _e14904.y, _e14904.z, _e14808));
                    phi_43601_ = _e13654;
                    if (_e14909.w > 0.00001f) {
                        phi_43601_ = mix(_e13654, ((max(_e14909.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e14909.w)) * _e13723.z), vec3(_e13711));
                    }
                    let _e14921 = phi_43601_;
                    phi_43600_ = _e14921;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e14923 = phi_43600_;
                    phi_42749_ = _e14923;
                    phi_42748_ = (_e13656 + 1i);
                }
            }
            let _e15546 = local_168;
            phi_42750_ = _e15546;
        }
        let _e14926 = phi_42750_;
        phi_42957_ = (_e14926 * _e2294);
    }
    let _e14929 = phi_42957_;
    let _e14932 = global.member_33[3u];
    phi_42986_ = _e14929;
    if (_e14932 > 0.5f) {
        phi_42986_ = (_e14929 / (vec3<f32>(1f, 1f, 1f) + _e14929));
    }
    let _e14937 = phi_42986_;
    let _e14940 = global_24.member_1[3u];
    let _e14941 = (_e14940 > 0.5f);
    phi_7673_ = _e14941;
    if _e14941 {
        phi_7673_ = (_e14932 < 0.5f);
    }
    let _e14944 = phi_7673_;
    phi_42987_ = (((_e622 * _e625) * _e612.w) * _e633);
    if _e14944 {
        phi_42987_ = (-1f - max(dot((_e13497 * (1f - _e13562)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e14951 = phi_42987_;
    global_35 = vec4<f32>(_e14937.x, _e14937.y, _e14937.z, _e14951);
    let _e14956 = global_37;
    let _e14957 = global_38;
    switch bitcast<i32>(0u) {
        default: {
            if (_e14957.w <= 0f) {
                phi_43278_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_43278_ = (((_e14957.xy / vec2(_e14957.w)) - (_e14956.xy / vec2(_e14956.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e14971 = phi_43278_;
    global_36 = _e14971;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @builtin(front_facing) param_8: bool, @location(2) param_9: vec2<f32>, @location(3) param_10: vec4<f32>, @location(9) param_11: vec4<f32>, @location(5) param_12: vec4<f32>, @location(10) param_13: vec4<f32>, @location(6) param_14: vec4<f32>, @location(7) param_15: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_11 = param_1;
    global_12 = param_2;
    global_13 = param_3;
    global_14 = param_4;
    global_15 = param_5;
    global_16 = param_6;
    global_19 = param_7;
    global_25 = param_8;
    global_26 = param_9;
    global_28 = param_10;
    global_29 = param_11;
    global_31 = param_12;
    global_33 = param_13;
    global_37 = param_14;
    global_38 = param_15;
    function_();
    let _e34 = global_35;
    let _e35 = global_36;
    return FragmentOutput(_e34, _e35);
}

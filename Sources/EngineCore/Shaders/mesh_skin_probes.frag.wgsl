// Generated from mesh_skin_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: ffab8688a9673aeb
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
    var phi_37139_: vec2<f32>;
    var phi_37140_: vec2<f32>;
    var phi_37141_: vec2<f32>;
    var phi_37142_: vec2<f32>;
    var phi_37143_: vec2<f32>;
    var phi_37144_: vec2<f32>;
    var phi_37145_: vec2<f32>;
    var phi_37146_: vec2<f32>;
    var phi_37147_: vec2<f32>;
    var phi_37148_: vec4<f32>;
    var phi_37149_: vec4<f32>;
    var phi_37150_: vec4<f32>;
    var phi_37321_: vec4<f32>;
    var phi_37299_: vec2<f32>;
    var phi_37272_: vec4<f32>;
    var phi_37252_: vec2<f32>;
    var phi_37227_: vec4<f32>;
    var phi_37208_: vec2<f32>;
    var phi_37189_: vec3<f32>;
    var phi_37169_: vec3<f32>;
    var phi_37151_: vec4<f32>;
    var phi_37154_: vec3<f32>;
    var phi_37152_: f32;
    var local_51: vec3<f32>;
    var phi_37950_: vec2<f32>;
    var phi_37891_: f32;
    var phi_37436_: vec3<f32>;
    var phi_37157_: vec3<f32>;
    var phi_37184_: vec3<f32>;
    var phi_37789_: vec4<f32>;
    var phi_37166_: vec3<f32>;
    var phi_37158_: vec3<f32>;
    var phi_37239_: vec2<f32>;
    var phi_37240_: vec3<f32>;
    var phi_37290_: vec3<f32>;
    var phi_37283_: vec2<f32>;
    var phi_37284_: vec3<f32>;
    var phi_37339_: vec3<f32>;
    var phi_37332_: vec2<f32>;
    var phi_37333_: vec3<f32>;
    var phi_37340_: vec3<f32>;
    var phi_37160_: vec2<f32>;
    var phi_37161_: vec3<f32>;
    var phi_37346_: vec3<f32>;
    var phi_37345_: vec3<f32>;
    var phi_37344_: vec3<f32>;
    var phi_37341_: f32;
    var phi_6544_: bool;
    var phi_38019_: vec3<f32>;
    var phi_37347_: i32;
    var phi_8819_: bool;
    var local_52: i32;
    var local_53: i32;
    var local_54: i32;
    var phi_8932_: bool;
    var phi_8939_: bool;
    var phi_8946_: bool;
    var local_55: i32;
    var local_56: i32;
    var local_57: i32;
    var phi_37352_: f32;
    var phi_37349_: i32;
    var phi_37358_: f32;
    var phi_37355_: i32;
    var local_58: f32;
    var phi_37359_: f32;
    var phi_37360_: f32;
    var local_59: i32;
    var local_60: i32;
    var local_61: i32;
    var phi_9219_: bool;
    var phi_9226_: bool;
    var phi_9233_: bool;
    var phi_37372_: f32;
    var phi_37369_: i32;
    var phi_37378_: f32;
    var phi_37375_: i32;
    var local_62: f32;
    var phi_37379_: f32;
    var phi_37380_: f32;
    var phi_37401_: f32;
    var phi_37398_: vec3<f32>;
    var phi_37400_: f32;
    var phi_37397_: vec3<f32>;
    var phi_37403_: vec3<f32>;
    var phi_37402_: f32;
    var phi_38058_: f32;
    var phi_38001_: vec3<f32>;
    var phi_37659_: vec4<f32>;
    var phi_37733_: vec4<f32>;
    var phi_37734_: vec4<f32>;
    var phi_37735_: vec4<f32>;
    var phi_37736_: f32;
    var phi_37761_: vec4<f32>;
    var phi_37773_: vec4<f32>;
    var phi_37774_: vec4<f32>;
    var phi_37775_: vec4<f32>;
    var phi_37828_: f32;
    var phi_38072_: f32;
    var phi_39064_: vec3<f32>;
    var phi_39063_: i32;
    var local_63: vec3<f32>;
    var phi_39065_: vec3<f32>;
    var phi_39075_: vec3<f32>;
    var phi_39074_: i32;
    var local_64: vec3<f32>;
    var phi_39076_: vec3<f32>;
    var phi_39082_: vec3<f32>;
    var phi_39081_: i32;
    var phi_40070_: f32;
    var phi_40206_: vec3<f32>;
    var phi_40205_: vec3<f32>;
    var local_65: vec3<f32>;
    var phi_39092_: vec3<f32>;
    var phi_39093_: vec3<f32>;
    var phi_39089_: u32;
    var phi_12906_: bool;
    var phi_12913_: bool;
    var phi_12920_: bool;
    var phi_12927_: bool;
    var phi_39976_: f32;
    var phi_39973_: i32;
    var phi_39982_: f32;
    var phi_39979_: i32;
    var local_66: f32;
    var phi_39983_: f32;
    var phi_12997_: bool;
    var phi_39961_: i32;
    var phi_39960_: i32;
    var phi_39958_: f32;
    var phi_39965_: f32;
    var phi_39962_: i32;
    var phi_39971_: f32;
    var phi_39968_: i32;
    var local_67: f32;
    var phi_39972_: f32;
    var phi_39984_: f32;
    var phi_40035_: vec3<f32>;
    var phi_39091_: vec3<f32>;
    var phi_37858_: vec4<f32>;
    var phi_37872_: vec4<f32>;
    var phi_37873_: vec4<f32>;
    var phi_37874_: vec4<f32>;
    var phi_38074_: f32;
    var phi_38073_: f32;
    var phi_38730_: vec2<f32>;
    var phi_38731_: vec3<f32>;
    var phi_38732_: vec3<f32>;
    var phi_38733_: vec3<f32>;
    var phi_38737_: vec3<f32>;
    var phi_38736_: vec3<f32>;
    var phi_38735_: vec3<f32>;
    var local_68: vec3<f32>;
    var phi_13807_: bool;
    var local_69: vec3<f32>;
    var local_70: vec3<f32>;
    var local_71: vec3<f32>;
    var phi_38741_: vec2<f32>;
    var phi_38748_: f32;
    var phi_38746_: f32;
    var phi_38742_: vec3<f32>;
    var phi_38751_: vec3<f32>;
    var phi_38750_: i32;
    var local_72: vec3<f32>;
    var phi_38752_: i32;
    var phi_38753_: i32;
    var phi_38759_: i32;
    var phi_38760_: i32;
    var phi_38776_: vec3<f32>;
    var phi_38766_: vec3<f32>;
    var phi_38774_: vec3<f32>;
    var phi_38773_: i32;
    var phi_39058_: f32;
    var phi_40184_: vec3<f32>;
    var phi_40183_: vec3<f32>;
    var phi_38867_: vec3<f32>;
    var phi_38845_: vec3<f32>;
    var phi_38779_: f32;
    var phi_38778_: i32;
    var phi_38780_: f32;
    var phi_38781_: vec3<f32>;
    var phi_38782_: vec3<f32>;
    var phi_38783_: i32;
    var phi_38784_: i32;
    var phi_38790_: vec2<u32>;
    var phi_38792_: vec2<u32>;
    var phi_38795_: vec2<u32>;
    var phi_38796_: vec2<u32>;
    var phi_38797_: i32;
    var phi_38798_: i32;
    var phi_38804_: vec2<u32>;
    var phi_38806_: vec2<u32>;
    var phi_38809_: vec2<u32>;
    var phi_38810_: vec2<u32>;
    var phi_40189_: vec3<f32>;
    var phi_40188_: f32;
    var local_73: f32;
    var local_74: vec3<f32>;
    var phi_38888_: vec3<f32>;
    var phi_38961_: vec3<f32>;
    var phi_38924_: vec3<f32>;
    var phi_38920_: u32;
    var phi_38960_: vec3<f32>;
    var phi_38923_: vec3<f32>;
    var phi_38921_: vec2<f32>;
    var phi_38075_: vec3<f32>;
    var phi_21452_: bool;
    var phi_38076_: f32;
    var phi_38077_: f32;
    var phi_38078_: i32;
    var phi_38084_: vec3<f32>;
    var phi_38086_: vec3<f32>;
    var phi_38088_: vec3<f32>;
    var phi_38090_: vec3<f32>;
    var phi_38089_: i32;
    var local_75: vec3<f32>;
    var phi_38091_: vec3<f32>;
    var phi_38097_: f32;
    var phi_38098_: vec3<f32>;
    var phi_21581_: bool;
    var phi_21587_: bool;
    var phi_38103_: i32;
    var phi_23274_: bool;
    var local_76: i32;
    var local_77: i32;
    var local_78: i32;
    var phi_23461_: bool;
    var phi_23468_: bool;
    var phi_23475_: bool;
    var local_79: i32;
    var local_80: i32;
    var local_81: i32;
    var phi_38108_: f32;
    var phi_38105_: i32;
    var phi_38114_: f32;
    var phi_38111_: i32;
    var local_82: f32;
    var phi_38115_: f32;
    var phi_38116_: f32;
    var phi_38119_: vec3<f32>;
    var phi_38118_: vec3<f32>;
    var phi_38117_: i32;
    var local_83: mat4x4<f32>;
    var phi_23793_: bool;
    var phi_23800_: bool;
    var phi_23807_: bool;
    var local_84: i32;
    var local_85: i32;
    var local_86: i32;
    var phi_38132_: f32;
    var phi_38129_: i32;
    var phi_38138_: f32;
    var phi_38135_: i32;
    var local_87: f32;
    var phi_38139_: f32;
    var phi_38140_: f32;
    var phi_38157_: vec3<f32>;
    var phi_38158_: vec3<f32>;
    var phi_38365_: vec3<f32>;
    var phi_38424_: vec3<f32>;
    var phi_38366_: vec3<f32>;
    var phi_38184_: u32;
    var phi_24347_: bool;
    var phi_24354_: bool;
    var phi_24361_: bool;
    var phi_24368_: bool;
    var phi_38469_: f32;
    var phi_38466_: i32;
    var phi_38475_: f32;
    var phi_38472_: i32;
    var local_88: f32;
    var phi_38476_: f32;
    var phi_24438_: bool;
    var phi_38454_: i32;
    var phi_38453_: i32;
    var phi_38451_: f32;
    var phi_38458_: f32;
    var phi_38455_: i32;
    var phi_38464_: f32;
    var phi_38461_: i32;
    var local_89: f32;
    var phi_38465_: f32;
    var phi_38477_: f32;
    var phi_38478_: f32;
    var phi_38480_: vec3<f32>;
    var phi_38479_: i32;
    var local_90: vec3<f32>;
    var phi_38481_: vec3<f32>;
    var phi_38520_: f32;
    var phi_38521_: vec3<f32>;
    var phi_21700_: bool;
    var phi_25508_: bool;
    var phi_25515_: bool;
    var phi_25522_: bool;
    var phi_25529_: bool;
    var phi_38561_: f32;
    var phi_38558_: i32;
    var phi_38567_: f32;
    var phi_38564_: i32;
    var local_91: f32;
    var phi_38568_: f32;
    var phi_25599_: bool;
    var phi_38546_: i32;
    var phi_38545_: i32;
    var phi_38543_: f32;
    var phi_38550_: f32;
    var phi_38547_: i32;
    var phi_38556_: f32;
    var phi_38553_: i32;
    var local_92: f32;
    var phi_38557_: f32;
    var phi_38569_: f32;
    var phi_38572_: vec3<f32>;
    var phi_38571_: vec3<f32>;
    var phi_38570_: i32;
    var local_93: bool;
    var phi_26265_: bool;
    var phi_26272_: bool;
    var phi_26279_: bool;
    var phi_26286_: bool;
    var phi_38591_: f32;
    var phi_38588_: i32;
    var phi_38597_: f32;
    var phi_38594_: i32;
    var local_94: f32;
    var phi_38598_: f32;
    var local_95: u32;
    var phi_26356_: bool;
    var phi_38576_: i32;
    var phi_38575_: i32;
    var phi_38573_: f32;
    var phi_38580_: f32;
    var phi_38577_: i32;
    var phi_38586_: f32;
    var phi_38583_: i32;
    var local_96: f32;
    var phi_38587_: f32;
    var phi_38599_: f32;
    var phi_38632_: vec3<f32>;
    var phi_38633_: vec3<f32>;
    var phi_40133_: vec3<f32>;
    var phi_38399_: vec3<f32>;
    var phi_38364_: vec3<f32>;
    var phi_38214_: vec3<f32>;
    var phi_38213_: i32;
    var local_97: vec3<f32>;
    var phi_38215_: i32;
    var phi_38216_: i32;
    var phi_38222_: i32;
    var phi_38223_: i32;
    var phi_38239_: vec3<f32>;
    var phi_38229_: vec3<f32>;
    var phi_38237_: vec3<f32>;
    var phi_38236_: i32;
    var phi_38446_: f32;
    var phi_40127_: vec3<f32>;
    var phi_40126_: vec3<f32>;
    var phi_38330_: vec3<f32>;
    var phi_38308_: vec3<f32>;
    var phi_38242_: f32;
    var phi_38241_: i32;
    var phi_38243_: f32;
    var phi_38244_: vec3<f32>;
    var phi_38245_: vec3<f32>;
    var phi_38246_: i32;
    var phi_38247_: i32;
    var phi_38253_: vec2<u32>;
    var phi_38255_: vec2<u32>;
    var phi_38258_: vec2<u32>;
    var phi_38259_: vec2<u32>;
    var phi_38260_: i32;
    var phi_38261_: i32;
    var phi_38267_: vec2<u32>;
    var phi_38269_: vec2<u32>;
    var phi_38272_: vec2<u32>;
    var phi_38273_: vec2<u32>;
    var phi_40132_: vec3<f32>;
    var phi_40131_: f32;
    var local_98: f32;
    var local_99: vec3<f32>;
    var phi_38351_: vec3<f32>;
    var phi_38352_: vec2<f32>;
    var phi_39677_: vec3<f32>;
    var phi_39094_: vec3<f32>;
    var phi_39668_: vec3<f32>;
    var phi_39090_: vec3<f32>;
    var phi_39278_: f32;
    var phi_39281_: f32;
    var phi_39468_: vec3<f32>;
    var phi_39467_: i32;
    var local_100: vec3<f32>;
    var phi_39469_: vec3<f32>;
    var phi_39473_: vec3<f32>;
    var phi_39472_: i32;
    var phi_39953_: f32;
    var phi_40220_: vec3<f32>;
    var phi_40219_: vec3<f32>;
    var phi_39474_: vec3<f32>;
    var phi_39663_: vec3<f32>;
    var phi_39692_: vec3<f32>;
    var phi_7100_: bool;
    var phi_39693_: f32;
    var phi_39952_: vec2<f32>;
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

    let _e420 = global_8.member_2;
    let _e422 = global_25;
    let _e426 = global_8.member_2[2u];
    let _e429 = global_8.member_3;
    let _e434 = global_8.member_3[2u];
    let _e436 = vec2<f32>((dot(_e420.xy, _e422) + _e426), (dot(_e429.xy, _e422) + _e434));
    let _e439 = global_8.member_7[0u];
    let _e440 = (_e439 > 0f);
    if _e440 {
        let _e443 = global_8.member_7[1u];
        let _e444 = global_12;
        let _e445 = global_13;
        let _e446 = global_14;
        let _e449 = global_9;
        let _e452 = normalize((transpose(mat3x3<f32>(_e444, _e445, _e446)) * normalize(_e449)));
        let _e455 = max((abs(_e452) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e456 = (_e455 * _e455);
        let _e464 = (_e456 / vec3(max(((_e456.x + _e456.y) + _e456.z), 0.00000001f)));
        let _e465 = global_11;
        let _e466 = (_e465 * _e439);
        let _e467 = dpdx(_e465);
        let _e468 = (_e467 * _e439);
        let _e469 = dpdy(_e465);
        let _e470 = (_e469 * _e439);
        let _e472 = global_8.member_7;
        let _e473 = _e472.zw;
        let _e476 = ((_e443 > 0.5f) && (_e443 < 1.5f));
        if _e476 {
            phi_37139_ = _e466.yz;
        } else {
            phi_37139_ = vec2<f32>(_e466.z, -(_e466.y));
        }
        let _e483 = phi_37139_;
        let _e484 = (_e483 + _e473);
        let _e485 = (_e443 > 1.5f);
        if _e485 {
            phi_37140_ = _e466.zx;
        } else {
            phi_37140_ = _e466.xz;
        }
        let _e489 = phi_37140_;
        let _e490 = (_e489 + _e473);
        if _e476 {
            phi_37141_ = _e466.yx;
        } else {
            phi_37141_ = vec2<f32>(_e466.x, -(_e466.y));
        }
        let _e497 = phi_37141_;
        let _e498 = (_e497 + _e473);
        if _e476 {
            phi_37142_ = _e468.yz;
        } else {
            phi_37142_ = vec2<f32>(_e468.z, -(_e468.y));
        }
        let _e505 = phi_37142_;
        if _e476 {
            phi_37143_ = _e470.yz;
        } else {
            phi_37143_ = vec2<f32>(_e470.z, -(_e470.y));
        }
        let _e512 = phi_37143_;
        let _e517 = vec4<f32>(_e505.x, _e505.y, _e512.x, _e512.y);
        if _e485 {
            phi_37144_ = _e468.zx;
        } else {
            phi_37144_ = _e468.xz;
        }
        let _e521 = phi_37144_;
        if _e485 {
            phi_37145_ = _e470.zx;
        } else {
            phi_37145_ = _e470.xz;
        }
        let _e525 = phi_37145_;
        let _e530 = vec4<f32>(_e521.x, _e521.y, _e525.x, _e525.y);
        if _e476 {
            phi_37146_ = _e468.yx;
        } else {
            phi_37146_ = vec2<f32>(_e468.x, -(_e468.y));
        }
        let _e537 = phi_37146_;
        if _e476 {
            phi_37147_ = _e470.yx;
        } else {
            phi_37147_ = vec2<f32>(_e470.x, -(_e470.y));
        }
        let _e544 = phi_37147_;
        let _e549 = vec4<f32>(_e537.x, _e537.y, _e544.x, _e544.y);
        phi_37148_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e464.x > 0f) {
            let _e554 = textureSampleGrad(global_26, global_5, _e484, _e517.xy, _e517.zw);
            phi_37148_ = (_e554 * _e464.x);
        }
        let _e557 = phi_37148_;
        phi_37149_ = _e557;
        if (_e464.y > 0f) {
            let _e562 = textureSampleGrad(global_26, global_5, _e490, _e530.xy, _e530.zw);
            phi_37149_ = (_e557 + (_e562 * _e464.y));
        }
        let _e566 = phi_37149_;
        phi_37150_ = _e566;
        if (_e464.z > 0f) {
            let _e571 = textureSampleGrad(global_26, global_5, _e498, _e549.xy, _e549.zw);
            phi_37150_ = (_e566 + (_e571 * _e464.z));
        }
        let _e575 = phi_37150_;
        phi_37321_ = _e549;
        phi_37299_ = _e498;
        phi_37272_ = _e530;
        phi_37252_ = _e490;
        phi_37227_ = _e517;
        phi_37208_ = _e484;
        phi_37189_ = _e464;
        phi_37169_ = _e452;
        phi_37151_ = _e575;
    } else {
        let _e576 = textureSample(global_26, global_5, _e436);
        phi_37321_ = vec4<f32>();
        phi_37299_ = vec2<f32>();
        phi_37272_ = vec4<f32>();
        phi_37252_ = vec2<f32>();
        phi_37227_ = vec4<f32>();
        phi_37208_ = vec2<f32>();
        phi_37189_ = vec3<f32>();
        phi_37169_ = vec3<f32>();
        phi_37151_ = _e576;
    }
    let _e578 = phi_37321_;
    let _e580 = phi_37299_;
    let _e582 = phi_37272_;
    let _e584 = phi_37252_;
    let _e586 = phi_37227_;
    let _e588 = phi_37208_;
    let _e590 = phi_37189_;
    let _e592 = phi_37169_;
    let _e594 = phi_37151_;
    let _e595 = global_27;
    let _e596 = _e595.xyz;
    let _e598 = global_8.member;
    let _e601 = _e594.xyz;
    let _e602 = ((_e596 * _e598.xyz) * _e601);
    let _e604 = global_27[3u];
    let _e607 = global_8.member[3u];
    let _e613 = global_8.member_1[0u];
    phi_37154_ = _e602;
    if (_e613 > 0.5f) {
        let _e615 = global_17;
        let _e618 = floor((_e615.xz * vec2<f32>(0.5f, 0.5f)));
        let _e622 = abs((_e618.x + _e618.y));
        phi_37154_ = (_e602 * select(0.75f, 1f, ((_e622 - (floor((_e622 / 2f)) * 2f)) < 0.5f)));
    }
    let _e631 = phi_37154_;
    let _e634 = global_8.member_3[3u];
    phi_37950_ = vec2<f32>(0f, 0f);
    phi_37891_ = 0f;
    phi_37436_ = _e631;
    if (_e634 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e639 = global_8.member_2[3u];
                let _e641 = vec4<f32>(_e639, _e634, 0f, 0f).xyy;
                let _e643 = floor((_e641 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e645 = (_e641 - (_e643 * 65536f));
                let _e647 = floor((_e645 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e649 = (_e645 - (_e647 * 256f));
                let _e661 = (_e643.y - 128f);
                let _e668 = (floor((_e661 * 0.03125f)) * 0.33333334f);
                let _e672 = global_9;
                let _e673 = normalize(_e672);
                let _e674 = global_10;
                let _e675 = _e674.xyz;
                let _e676 = dot(_e673, _e675);
                let _e682 = ((_e676 / max(length((_e675 - (_e673 * _e676))), 0.000001f)) * 25.5f);
                local_51 = ((vec3<f32>(_e649.x, _e647.x, _e643.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_101 = (vec2<f32>(_e649.y, _e647.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e682) < -2f) {
                    phi_37152_ = 0f;
                    break;
                }
                let _e685 = global_11;
                let _e686 = (_e685 * (4f * exp2(((_e661 - (floor((_e661 / 32f)) * 32f)) * 0.33333334f))));
                let _e687 = floor(_e686);
                let _e688 = (_e686 - _e687);
                let _e692 = ((_e688 * _e688) * (vec3<f32>(3f, 3f, 3f) - (_e688 * 2f)));
                let _e694 = bitcast<vec3<u32>>(vec3<i32>(_e687));
                let _e703 = ((((_e694.x * 1597334677u) ^ (_e694.y * 3812015801u)) ^ (_e694.z * 2798796415u)) * 1597334677u);
                let _e712 = bitcast<vec3<u32>>(vec3<i32>((_e687 + vec3<f32>(1f, 0f, 0f))));
                let _e721 = ((((_e712.x * 1597334677u) ^ (_e712.y * 3812015801u)) ^ (_e712.z * 2798796415u)) * 1597334677u);
                let _e732 = bitcast<vec3<u32>>(vec3<i32>((_e687 + vec3<f32>(0f, 1f, 0f))));
                let _e741 = ((((_e732.x * 1597334677u) ^ (_e732.y * 3812015801u)) ^ (_e732.z * 2798796415u)) * 1597334677u);
                let _e750 = bitcast<vec3<u32>>(vec3<i32>((_e687 + vec3<f32>(1f, 1f, 0f))));
                let _e759 = ((((_e750.x * 1597334677u) ^ (_e750.y * 3812015801u)) ^ (_e750.z * 2798796415u)) * 1597334677u);
                let _e771 = bitcast<vec3<u32>>(vec3<i32>((_e687 + vec3<f32>(0f, 0f, 1f))));
                let _e780 = ((((_e771.x * 1597334677u) ^ (_e771.y * 3812015801u)) ^ (_e771.z * 2798796415u)) * 1597334677u);
                let _e789 = bitcast<vec3<u32>>(vec3<i32>((_e687 + vec3<f32>(1f, 0f, 1f))));
                let _e798 = ((((_e789.x * 1597334677u) ^ (_e789.y * 3812015801u)) ^ (_e789.z * 2798796415u)) * 1597334677u);
                let _e808 = bitcast<vec3<u32>>(vec3<i32>((_e687 + vec3<f32>(0f, 1f, 1f))));
                let _e817 = ((((_e808.x * 1597334677u) ^ (_e808.y * 3812015801u)) ^ (_e808.z * 2798796415u)) * 1597334677u);
                let _e826 = bitcast<vec3<u32>>(vec3<i32>((_e687 + vec3<f32>(1f, 1f, 1f))));
                let _e835 = ((((_e826.x * 1597334677u) ^ (_e826.y * 3812015801u)) ^ (_e826.z * 2798796415u)) * 1597334677u);
                let _e848 = ((_e686 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e849 = floor(_e848);
                let _e850 = (_e848 - _e849);
                let _e854 = ((_e850 * _e850) * (vec3<f32>(3f, 3f, 3f) - (_e850 * 2f)));
                let _e856 = bitcast<vec3<u32>>(vec3<i32>(_e849));
                let _e865 = ((((_e856.x * 1597334677u) ^ (_e856.y * 3812015801u)) ^ (_e856.z * 2798796415u)) * 1597334677u);
                let _e874 = bitcast<vec3<u32>>(vec3<i32>((_e849 + vec3<f32>(1f, 0f, 0f))));
                let _e883 = ((((_e874.x * 1597334677u) ^ (_e874.y * 3812015801u)) ^ (_e874.z * 2798796415u)) * 1597334677u);
                let _e894 = bitcast<vec3<u32>>(vec3<i32>((_e849 + vec3<f32>(0f, 1f, 0f))));
                let _e903 = ((((_e894.x * 1597334677u) ^ (_e894.y * 3812015801u)) ^ (_e894.z * 2798796415u)) * 1597334677u);
                let _e912 = bitcast<vec3<u32>>(vec3<i32>((_e849 + vec3<f32>(1f, 1f, 0f))));
                let _e921 = ((((_e912.x * 1597334677u) ^ (_e912.y * 3812015801u)) ^ (_e912.z * 2798796415u)) * 1597334677u);
                let _e933 = bitcast<vec3<u32>>(vec3<i32>((_e849 + vec3<f32>(0f, 0f, 1f))));
                let _e942 = ((((_e933.x * 1597334677u) ^ (_e933.y * 3812015801u)) ^ (_e933.z * 2798796415u)) * 1597334677u);
                let _e951 = bitcast<vec3<u32>>(vec3<i32>((_e849 + vec3<f32>(1f, 0f, 1f))));
                let _e960 = ((((_e951.x * 1597334677u) ^ (_e951.y * 3812015801u)) ^ (_e951.z * 2798796415u)) * 1597334677u);
                let _e970 = bitcast<vec3<u32>>(vec3<i32>((_e849 + vec3<f32>(0f, 1f, 1f))));
                let _e979 = ((((_e970.x * 1597334677u) ^ (_e970.y * 3812015801u)) ^ (_e970.z * 2798796415u)) * 1597334677u);
                let _e988 = bitcast<vec3<u32>>(vec3<i32>((_e849 + vec3<f32>(1f, 1f, 1f))));
                let _e997 = ((((_e988.x * 1597334677u) ^ (_e988.y * 3812015801u)) ^ (_e988.z * 2798796415u)) * 1597334677u);
                let _e1010 = mix(0.45f, 0.05f, _e668);
                phi_37152_ = smoothstep(-(_e1010), _e1010, ((_e682 + -24.45f) + ((((mix(mix(mix((f32(((_e703 ^ (_e703 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e721 ^ (_e721 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e692.x), mix((f32(((_e741 ^ (_e741 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e759 ^ (_e759 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e692.x), _e692.y), mix(mix((f32(((_e780 ^ (_e780 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e798 ^ (_e798 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e692.x), mix((f32(((_e817 ^ (_e817 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e835 ^ (_e835 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e692.x), _e692.y), _e692.z) * 0.65f) + (mix(mix(mix((f32(((_e865 ^ (_e865 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e883 ^ (_e883 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e854.x), mix((f32(((_e903 ^ (_e903 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e921 ^ (_e921 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e854.x), _e854.y), mix(mix((f32(((_e942 ^ (_e942 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e960 ^ (_e960 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e854.x), mix((f32(((_e979 ^ (_e979 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e997 ^ (_e997 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e854.x), _e854.y), _e854.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e668))));
                break;
            }
        }
        let _e1019 = phi_37152_;
        let _e1021 = local_51;
        let _e13841 = local_101;
        phi_37950_ = _e13841;
        phi_37891_ = _e1019;
        phi_37436_ = mix(_e631, ((_e596 * _e1021) * mix(vec3<f32>(1f, 1f, 1f), (_e601 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e1019));
    }
    let _e1029 = phi_37950_;
    let _e1031 = phi_37891_;
    let _e1033 = phi_37436_;
    let _e1034 = global_9;
    let _e1035 = normalize(_e1034);
    let _e1038 = global_8.member_6[3u];
    let _e1039 = (_e1038 < -0.5f);
    phi_37789_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_37166_ = _e592;
    phi_37158_ = _e1035;
    if _e1039 {
        let _e1040 = textureSample(global_28, global_5, _e422);
        let _e1041 = global_10;
        let _e1042 = _e1041.xyz;
        let _e1045 = (_e1042 - (_e1035 * dot(_e1035, _e1042)));
        phi_37157_ = _e1035;
        if (dot(_e1045, _e1045) > 0.000000000001f) {
            let _e1048 = normalize(_e1045);
            let _e1051 = global_10[3u];
            phi_37157_ = normalize((((_e1048 * ((_e1040.x * 2f) - 1f)) + ((cross(_e1035, _e1048) * select(1f, -1f, (_e1051 < 0f))) * ((_e1040.y * 2f) - 1f))) + (_e1035 * ((_e1040.z * 2f) - 1f))));
        }
        let _e1071 = phi_37157_;
        phi_37184_ = _e592;
        if _e440 {
            let _e1072 = global_12;
            let _e1073 = global_13;
            let _e1074 = global_14;
            phi_37184_ = normalize((transpose(mat3x3<f32>(_e1072, _e1073, _e1074)) * _e1071));
        }
        let _e1080 = phi_37184_;
        phi_37789_ = _e1040;
        phi_37166_ = _e1080;
        phi_37158_ = _e1071;
    }
    let _e1082 = phi_37789_;
    let _e1084 = phi_37166_;
    let _e1086 = phi_37158_;
    let _e1089 = global_8.member_6[1u];
    let _e1090 = (_e1089 > 0.5f);
    if (_e1090 && _e440) {
        let _e1094 = global_8.member_7[1u];
        let _e1097 = ((_e1094 > 0.5f) && (_e1094 < 1.5f));
        let _e1099 = sign((_e1084 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_37290_ = vec3<f32>(0f, 0f, 0f);
        if (_e590.x > 0f) {
            let _e1102 = vec3(_e1097);
            let _e1103 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1102);
            let _e1104 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1102);
            let _e1106 = vec3<f32>(_e1099.x, 0f, 0f);
            let _e1109 = textureSampleGrad(global_15, global_5, _e588, _e586.xy, _e586.zw);
            let _e1112 = global_8.member_6[2u];
            if (_e1112 > 0.5f) {
                if (_e1112 > 1.5f) {
                    phi_37239_ = _e1109.xw;
                } else {
                    phi_37239_ = _e1109.xy;
                }
                let _e1118 = phi_37239_;
                let _e1120 = ((_e1118 * 2f) - vec2<f32>(1f, 1f));
                phi_37240_ = vec3<f32>(_e1120.x, _e1120.y, sqrt(clamp((1f - dot(_e1120, _e1120)), 0f, 1f)));
            } else {
                phi_37240_ = ((_e1109.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1132 = phi_37240_;
            let _e1135 = global_8.member_4[2u];
            let _e1137 = (_e1132.xy * _e1135);
            let _e1142 = vec3<f32>(_e1137.x, _e1132.y, _e1132.z);
            let _e1152 = (vec3<f32>(dot(_e1084, _e1103), dot(_e1084, _e1104), dot(_e1084, _e1106)) + vec3<f32>(0f, 0f, 1f));
            let _e1153 = (vec3<f32>(_e1142.x, _e1137.y, _e1142.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1159 = (((_e1152 * dot(_e1152, _e1153)) / vec3(_e1152.z)) - _e1153);
            phi_37290_ = ((((_e1103 * _e1159.x) + (_e1104 * _e1159.y)) + (_e1106 * _e1159.z)) * _e590.x);
        }
        let _e1170 = phi_37290_;
        phi_37339_ = _e1170;
        if (_e590.y > 0f) {
            let _e1174 = vec3((_e1094 > 1.5f));
            let _e1175 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1174);
            let _e1176 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1174);
            let _e1178 = vec3<f32>(0f, _e1099.y, 0f);
            let _e1181 = textureSampleGrad(global_15, global_5, _e584, _e582.xy, _e582.zw);
            let _e1184 = global_8.member_6[2u];
            if (_e1184 > 0.5f) {
                if (_e1184 > 1.5f) {
                    phi_37283_ = _e1181.xw;
                } else {
                    phi_37283_ = _e1181.xy;
                }
                let _e1190 = phi_37283_;
                let _e1192 = ((_e1190 * 2f) - vec2<f32>(1f, 1f));
                phi_37284_ = vec3<f32>(_e1192.x, _e1192.y, sqrt(clamp((1f - dot(_e1192, _e1192)), 0f, 1f)));
            } else {
                phi_37284_ = ((_e1181.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1204 = phi_37284_;
            let _e1207 = global_8.member_4[2u];
            let _e1209 = (_e1204.xy * _e1207);
            let _e1214 = vec3<f32>(_e1209.x, _e1204.y, _e1204.z);
            let _e1224 = (vec3<f32>(dot(_e1084, _e1175), dot(_e1084, _e1176), dot(_e1084, _e1178)) + vec3<f32>(0f, 0f, 1f));
            let _e1225 = (vec3<f32>(_e1214.x, _e1209.y, _e1214.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1231 = (((_e1224 * dot(_e1224, _e1225)) / vec3(_e1224.z)) - _e1225);
            phi_37339_ = (_e1170 + ((((_e1175 * _e1231.x) + (_e1176 * _e1231.y)) + (_e1178 * _e1231.z)) * _e590.y));
        }
        let _e1243 = phi_37339_;
        phi_37340_ = _e1243;
        if (_e590.z > 0f) {
            let _e1246 = vec3(_e1097);
            let _e1247 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1246);
            let _e1248 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1246);
            let _e1250 = vec3<f32>(0f, 0f, _e1099.z);
            let _e1253 = textureSampleGrad(global_15, global_5, _e580, _e578.xy, _e578.zw);
            let _e1256 = global_8.member_6[2u];
            if (_e1256 > 0.5f) {
                if (_e1256 > 1.5f) {
                    phi_37332_ = _e1253.xw;
                } else {
                    phi_37332_ = _e1253.xy;
                }
                let _e1262 = phi_37332_;
                let _e1264 = ((_e1262 * 2f) - vec2<f32>(1f, 1f));
                phi_37333_ = vec3<f32>(_e1264.x, _e1264.y, sqrt(clamp((1f - dot(_e1264, _e1264)), 0f, 1f)));
            } else {
                phi_37333_ = ((_e1253.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1276 = phi_37333_;
            let _e1279 = global_8.member_4[2u];
            let _e1281 = (_e1276.xy * _e1279);
            let _e1286 = vec3<f32>(_e1281.x, _e1276.y, _e1276.z);
            let _e1296 = (vec3<f32>(dot(_e1084, _e1247), dot(_e1084, _e1248), dot(_e1084, _e1250)) + vec3<f32>(0f, 0f, 1f));
            let _e1297 = (vec3<f32>(_e1286.x, _e1281.y, _e1286.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1303 = (((_e1296 * dot(_e1296, _e1297)) / vec3(_e1296.z)) - _e1297);
            phi_37340_ = (_e1243 + ((((_e1247 * _e1303.x) + (_e1248 * _e1303.y)) + (_e1250 * _e1303.z)) * _e590.z));
        }
        let _e1315 = phi_37340_;
        let _e1316 = global_12;
        let _e1317 = global_13;
        let _e1318 = global_14;
        let _e1321 = cross(_e1316, _e1317);
        phi_37344_ = normalize(((mat3x3<f32>(cross(_e1317, _e1318), cross(_e1318, _e1316), _e1321) * _e1315) * select(1f, -1f, (dot(_e1321, _e1318) < 0f))));
    } else {
        phi_37345_ = _e1086;
        if _e1090 {
            let _e1329 = global_10;
            let _e1330 = _e1329.xyz;
            let _e1333 = (_e1330 - (_e1086 * dot(_e1086, _e1330)));
            phi_37346_ = _e1086;
            if (dot(_e1333, _e1333) > 0.000000000001f) {
                let _e1336 = normalize(_e1333);
                let _e1339 = global_10[3u];
                let _e1343 = textureSample(global_15, global_5, _e436);
                let _e1346 = global_8.member_6[2u];
                if (_e1346 > 0.5f) {
                    if (_e1346 > 1.5f) {
                        phi_37160_ = _e1343.xw;
                    } else {
                        phi_37160_ = _e1343.xy;
                    }
                    let _e1352 = phi_37160_;
                    let _e1354 = ((_e1352 * 2f) - vec2<f32>(1f, 1f));
                    phi_37161_ = vec3<f32>(_e1354.x, _e1354.y, sqrt(clamp((1f - dot(_e1354, _e1354)), 0f, 1f)));
                } else {
                    phi_37161_ = ((_e1343.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1366 = phi_37161_;
                let _e1369 = global_8.member_4[2u];
                let _e1371 = (_e1366.xy * _e1369);
                phi_37346_ = normalize((((_e1336 * _e1371.x) + ((cross(_e1086, _e1336) * select(1f, -1f, (_e1339 < 0f))) * _e1371.y)) + (_e1086 * _e1366.z)));
            }
            let _e1382 = phi_37346_;
            phi_37345_ = _e1382;
        }
        let _e1384 = phi_37345_;
        phi_37344_ = _e1384;
    }
    let _e1386 = phi_37344_;
    let _e1389 = global_8.member_5[3u];
    let _e1390 = (_e1389 > 0.5f);
    if _e1390 {
        let _e1393 = global_8.member_1[2u];
        phi_37341_ = clamp(_e1393, 0f, 1f);
    } else {
        phi_37341_ = 0f;
    }
    let _e1396 = phi_37341_;
    phi_6544_ = _e1390;
    if _e1390 {
        let _e1397 = global_24;
        phi_6544_ = !(_e1397);
    }
    let _e1400 = phi_6544_;
    phi_38019_ = _e1386;
    if (_e1400 && (_e1396 <= 0f)) {
        phi_38019_ = -(_e1386);
    }
    let _e1405 = phi_38019_;
    let _e1407 = global.member_4;
    let _e1409 = normalize(_e1407.xyz);
    let _e1411 = global.member_6;
    let _e1412 = _e1411.xyz;
    let _e1413 = global_17;
    let _e1414 = (_e1412 - _e1413);
    let _e1415 = normalize(_e1414);
    let _e1417 = normalize((_e1409 + _e1415));
    let _e1418 = global_24;
    let _e1420 = (_e1035 * select(-1f, 1f, _e1418));
    let _e1422 = global_29[0u];
    let _e1423 = (_e1422 > 0.5f);
    let _e1426 = global.member_5[3u];
    phi_38058_ = 1f;
    phi_38001_ = _e1033;
    if ((_e1426 > 0.5f) && _e1423) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1432 = global.member_21[0u];
                let _e1433 = i32(_e1432);
                let _e1435 = global.member_20;
                let _e1440 = global.member_20[3u];
                let _e1441 = (dot(_e1435.xyz, _e1413) + _e1440);
                phi_37347_ = 0i;
                loop {
                    let _e1443 = phi_37347_;
                    local_52 = _e1443;
                    local_53 = _e1443;
                    local_54 = _e1443;
                    local_55 = _e1443;
                    local_56 = _e1443;
                    local_57 = _e1443;
                    local_59 = _e1443;
                    local_60 = _e1443;
                    local_61 = _e1443;
                    let _e1445 = (_e1443 < (_e1433 - 1i));
                    phi_8819_ = _e1445;
                    if _e1445 {
                        let _e1448 = global.member_16[_e1443];
                        phi_8819_ = (_e1441 > _e1448);
                    }
                    let _e1451 = phi_8819_;
                    if _e1451 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_37347_ = (_e1443 + 1i);
                    }
                }
                let _e1455 = local_52;
                let _e1457 = global.member_16[_e1455];
                if (_e1441 > _e1457) {
                    phi_37403_ = vec3<f32>(1f, 1f, 1f);
                    phi_37402_ = 1f;
                    break;
                }
                let _e1461 = local_53;
                let _e1463 = global.member_18[_e1461];
                let _e1465 = (_e1413 + (_e1420 * _e1463));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1469 = local_54;
                        let _e1471 = global.member_14[_e1469];
                        let _e1476 = (_e1471 * vec4<f32>(_e1465.x, _e1465.y, _e1465.z, 1f));
                        let _e1478 = (_e1476.x < 0f);
                        phi_8932_ = _e1478;
                        if !(_e1478) {
                            phi_8932_ = (_e1476.x > 1f);
                        }
                        let _e1482 = phi_8932_;
                        phi_8939_ = _e1482;
                        if !(_e1482) {
                            phi_8939_ = (_e1476.y < 0f);
                        }
                        let _e1487 = phi_8939_;
                        phi_8946_ = _e1487;
                        if !(_e1487) {
                            phi_8946_ = (_e1476.y > 1f);
                        }
                        let _e1492 = phi_8946_;
                        if _e1492 {
                            phi_37360_ = 1f;
                            break;
                        }
                        let _e1494 = local_55;
                        let _e1498 = local_56;
                        let _e1504 = global.member_23;
                        let _e1505 = _e1504.xy;
                        let _e1506 = (vec2<f32>(f32((_e1494 & 1i)), f32((_e1498 >> bitcast<u32>(1i)))) * _e1505);
                        let _e1511 = local_57;
                        let _e1513 = global.member_19[_e1511];
                        let _e1514 = (min(_e1476.z, 1f) - _e1513);
                        let _e1517 = global.member_22;
                        let _e1518 = _e1517.xy;
                        let _e1519 = (_e1518 * 0.5f);
                        let _e1521 = (_e1506 + (_e1476.xy * _e1505));
                        let _e1522 = (_e1506 + _e1519);
                        let _e1524 = ((_e1506 + _e1505) - _e1519);
                        let _e1529 = vec4<f32>(_e1522.x, _e1522.y, _e1524.x, _e1524.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1533 = global.member_22[2u];
                                let _e1534 = i32(_e1533);
                                if (_e1534 <= 0i) {
                                    let _e1538 = clamp(_e1521, _e1529.xy, _e1529.zw);
                                    let _e1543 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1538.x, _e1538.y, _e1514).xy, _e1514);
                                    phi_37359_ = _e1543;
                                    break;
                                }
                                let _e1545 = ((_e1521 / _e1518) + vec2<f32>(0.5f, 0.5f));
                                let _e1546 = floor(_e1545);
                                let _e1547 = (_e1545 - _e1546);
                                let _e1549 = (_e1534 == 1i);
                                if _e1549 {
                                    let _e1550 = (_e1547 * 2f);
                                    local_47[0i] = (vec2<f32>(3f, 3f) - _e1550);
                                    local_47[1i] = (vec2<f32>(1f, 1f) + _e1550);
                                    let _e1556 = local_47[0i];
                                    local_48[0i] = (((vec2<f32>(2f, 2f) - _e1547) / _e1556) - vec2<f32>(1f, 1f));
                                    let _e1560 = local_47[1i];
                                    local_48[1i] = ((_e1547 / _e1560) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1564 = (_e1547 * 3f);
                                    local_47[0i] = (vec2<f32>(4f, 4f) - _e1564);
                                    local_47[1i] = vec2<f32>(7f, 7f);
                                    local_47[2i] = (vec2<f32>(1f, 1f) + _e1564);
                                    let _e1572 = local_47[0i];
                                    local_48[0i] = (((vec2<f32>(3f, 3f) - (_e1547 * 2f)) / _e1572) - vec2<f32>(2f, 2f));
                                    let _e1577 = local_47[1i];
                                    local_48[1i] = ((vec2<f32>(3f, 3f) + _e1547) / _e1577);
                                    let _e1580 = local_47[2i];
                                    local_48[2i] = ((_e1547 / _e1580) + vec2<f32>(2f, 2f));
                                }
                                let _e1585 = select(3i, 2i, _e1549);
                                phi_37352_ = 0f;
                                phi_37349_ = 0i;
                                loop {
                                    let _e1587 = phi_37352_;
                                    let _e1589 = phi_37349_;
                                    local_58 = _e1587;
                                    if (_e1589 < _e1585) {
                                        phi_37358_ = _e1587;
                                        phi_37355_ = 0i;
                                        loop {
                                            let _e1592 = phi_37358_;
                                            let _e1594 = phi_37355_;
                                            local_102 = _e1592;
                                            if (_e1594 < _e1585) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1598 = local_48[_e1594][0u];
                                                let _e1601 = local_48[_e1589][1u];
                                                let _e1607 = clamp((_e1518 * ((_e1546 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1598, _e1601))), _e1529.xy, _e1529.zw);
                                                let _e1610 = local_47[_e1594][0u];
                                                let _e1613 = local_47[_e1589][1u];
                                                let _e1619 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1607.x, _e1607.y, _e1514).xy, _e1514);
                                                phi_37358_ = (_e1592 + ((_e1610 * _e1613) * _e1619));
                                                phi_37355_ = (_e1594 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e13879 = local_102;
                                        phi_37352_ = _e13879;
                                        phi_37349_ = (_e1589 + 1i);
                                    }
                                }
                                let _e1625 = local_58;
                                phi_37359_ = (_e1625 * select(0.0069444445f, 0.0625f, _e1549));
                                break;
                            }
                        }
                        let _e1628 = phi_37359_;
                        phi_37360_ = _e1628;
                        break;
                    }
                }
                let _e1630 = phi_37360_;
                local_49 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1632 = local_59;
                let _e1634 = local_49[_e1632];
                let _e1637 = local_60;
                let _e1639 = global.member_17[_e1637];
                phi_37400_ = _e1630;
                phi_37397_ = _e1634;
                if (_e1441 > _e1639) {
                    let _e1643 = ((_e1441 - _e1639) / (_e1457 - _e1639));
                    let _e1645 = local_61;
                    let _e1646 = (_e1645 + 1i);
                    if (_e1646 < _e1433) {
                        let _e1650 = global.member_18[_e1646];
                        let _e1652 = (_e1413 + (_e1420 * _e1650));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1656 = global.member_14[_e1646];
                                let _e1661 = (_e1656 * vec4<f32>(_e1652.x, _e1652.y, _e1652.z, 1f));
                                let _e1663 = (_e1661.x < 0f);
                                phi_9219_ = _e1663;
                                if !(_e1663) {
                                    phi_9219_ = (_e1661.x > 1f);
                                }
                                let _e1667 = phi_9219_;
                                phi_9226_ = _e1667;
                                if !(_e1667) {
                                    phi_9226_ = (_e1661.y < 0f);
                                }
                                let _e1672 = phi_9226_;
                                phi_9233_ = _e1672;
                                if !(_e1672) {
                                    phi_9233_ = (_e1661.y > 1f);
                                }
                                let _e1677 = phi_9233_;
                                if _e1677 {
                                    phi_37380_ = 1f;
                                    break;
                                }
                                let _e1685 = global.member_23;
                                let _e1686 = _e1685.xy;
                                let _e1687 = (vec2<f32>(f32((_e1646 & 1i)), f32((_e1646 >> bitcast<u32>(1i)))) * _e1686);
                                let _e1692 = global.member_19[_e1646];
                                let _e1693 = (min(_e1661.z, 1f) - _e1692);
                                let _e1696 = global.member_22;
                                let _e1697 = _e1696.xy;
                                let _e1698 = (_e1697 * 0.5f);
                                let _e1700 = (_e1687 + (_e1661.xy * _e1686));
                                let _e1701 = (_e1687 + _e1698);
                                let _e1703 = ((_e1687 + _e1686) - _e1698);
                                let _e1708 = vec4<f32>(_e1701.x, _e1701.y, _e1703.x, _e1703.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1712 = global.member_22[2u];
                                        let _e1713 = i32(_e1712);
                                        if (_e1713 <= 0i) {
                                            let _e1717 = clamp(_e1700, _e1708.xy, _e1708.zw);
                                            let _e1722 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1717.x, _e1717.y, _e1693).xy, _e1693);
                                            phi_37379_ = _e1722;
                                            break;
                                        }
                                        let _e1724 = ((_e1700 / _e1697) + vec2<f32>(0.5f, 0.5f));
                                        let _e1725 = floor(_e1724);
                                        let _e1726 = (_e1724 - _e1725);
                                        let _e1728 = (_e1713 == 1i);
                                        if _e1728 {
                                            let _e1729 = (_e1726 * 2f);
                                            local_45[0i] = (vec2<f32>(3f, 3f) - _e1729);
                                            local_45[1i] = (vec2<f32>(1f, 1f) + _e1729);
                                            let _e1735 = local_45[0i];
                                            local_46[0i] = (((vec2<f32>(2f, 2f) - _e1726) / _e1735) - vec2<f32>(1f, 1f));
                                            let _e1739 = local_45[1i];
                                            local_46[1i] = ((_e1726 / _e1739) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1743 = (_e1726 * 3f);
                                            local_45[0i] = (vec2<f32>(4f, 4f) - _e1743);
                                            local_45[1i] = vec2<f32>(7f, 7f);
                                            local_45[2i] = (vec2<f32>(1f, 1f) + _e1743);
                                            let _e1751 = local_45[0i];
                                            local_46[0i] = (((vec2<f32>(3f, 3f) - (_e1726 * 2f)) / _e1751) - vec2<f32>(2f, 2f));
                                            let _e1756 = local_45[1i];
                                            local_46[1i] = ((vec2<f32>(3f, 3f) + _e1726) / _e1756);
                                            let _e1759 = local_45[2i];
                                            local_46[2i] = ((_e1726 / _e1759) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1764 = select(3i, 2i, _e1728);
                                        phi_37372_ = 0f;
                                        phi_37369_ = 0i;
                                        loop {
                                            let _e1766 = phi_37372_;
                                            let _e1768 = phi_37369_;
                                            local_62 = _e1766;
                                            if (_e1768 < _e1764) {
                                                phi_37378_ = _e1766;
                                                phi_37375_ = 0i;
                                                loop {
                                                    let _e1771 = phi_37378_;
                                                    let _e1773 = phi_37375_;
                                                    local_103 = _e1771;
                                                    if (_e1773 < _e1764) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1777 = local_46[_e1773][0u];
                                                        let _e1780 = local_46[_e1768][1u];
                                                        let _e1786 = clamp((_e1697 * ((_e1725 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1777, _e1780))), _e1708.xy, _e1708.zw);
                                                        let _e1789 = local_45[_e1773][0u];
                                                        let _e1792 = local_45[_e1768][1u];
                                                        let _e1798 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1786.x, _e1786.y, _e1693).xy, _e1693);
                                                        phi_37378_ = (_e1771 + ((_e1789 * _e1792) * _e1798));
                                                        phi_37375_ = (_e1773 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e13894 = local_103;
                                                phi_37372_ = _e13894;
                                                phi_37369_ = (_e1768 + 1i);
                                            }
                                        }
                                        let _e1804 = local_62;
                                        phi_37379_ = (_e1804 * select(0.0069444445f, 0.0625f, _e1728));
                                        break;
                                    }
                                }
                                let _e1807 = phi_37379_;
                                phi_37380_ = _e1807;
                                break;
                            }
                        }
                        let _e1809 = phi_37380_;
                        local_50 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1812 = local_50[_e1646];
                        phi_37401_ = mix(_e1630, _e1809, _e1643);
                        phi_37398_ = mix(_e1634, _e1812, vec3(_e1643));
                    } else {
                        phi_37401_ = mix(_e1630, 1f, _e1643);
                        phi_37398_ = _e1634;
                    }
                    let _e1817 = phi_37401_;
                    let _e1819 = phi_37398_;
                    phi_37400_ = _e1817;
                    phi_37397_ = _e1819;
                }
                let _e1821 = phi_37400_;
                let _e1823 = phi_37397_;
                let _e1826 = global.member_22[3u];
                phi_37403_ = select(vec3<f32>(1f, 1f, 1f), _e1823, vec3((_e1826 > 0.5f)));
                phi_37402_ = _e1821;
                break;
            }
        }
        let _e1831 = phi_37403_;
        let _e1833 = phi_37402_;
        phi_38058_ = _e1833;
        phi_38001_ = (_e1033 * _e1831);
    }
    let _e1836 = phi_38058_;
    let _e1838 = phi_38001_;
    let _e1840 = global.member_5;
    let _e1844 = global.member_4[3u];
    let _e1845 = (_e1840.xyz * _e1844);
    if (_e1038 > 0.5f) {
        phi_37736_ = 1f;
    } else {
        let _e1849 = global_8.member_4[3u];
        if _e440 {
            phi_37659_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e590.x > 0f) {
                let _e1854 = textureSampleGrad(global_28, global_5, _e588, _e586.xy, _e586.zw);
                phi_37659_ = (_e1854 * _e590.x);
            }
            let _e1857 = phi_37659_;
            phi_37733_ = _e1857;
            if (_e590.y > 0f) {
                let _e1862 = textureSampleGrad(global_28, global_5, _e584, _e582.xy, _e582.zw);
                phi_37733_ = (_e1857 + (_e1862 * _e590.y));
            }
            let _e1866 = phi_37733_;
            phi_37734_ = _e1866;
            if (_e590.z > 0f) {
                let _e1871 = textureSampleGrad(global_28, global_5, _e580, _e578.xy, _e578.zw);
                phi_37734_ = (_e1866 + (_e1871 * _e590.z));
            }
            let _e1875 = phi_37734_;
            phi_37735_ = _e1875;
        } else {
            let _e1876 = textureSample(global_28, global_5, _e436);
            phi_37735_ = _e1876;
        }
        let _e1878 = phi_37735_;
        phi_37736_ = (1f + (_e1849 * (_e1878.x - 1f)));
    }
    let _e1884 = phi_37736_;
    phi_37828_ = _e1884;
    if _e1039 {
        let _e1887 = global_8.member_4[3u];
        if _e440 {
            phi_37761_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e590.x > 0f) {
                let _e1892 = textureSampleGrad(global_30, global_5, _e588, _e586.xy, _e586.zw);
                phi_37761_ = (_e1892 * _e590.x);
            }
            let _e1895 = phi_37761_;
            phi_37773_ = _e1895;
            if (_e590.y > 0f) {
                let _e1900 = textureSampleGrad(global_30, global_5, _e584, _e582.xy, _e582.zw);
                phi_37773_ = (_e1895 + (_e1900 * _e590.y));
            }
            let _e1904 = phi_37773_;
            phi_37774_ = _e1904;
            if (_e590.z > 0f) {
                let _e1909 = textureSampleGrad(global_30, global_5, _e580, _e578.xy, _e578.zw);
                phi_37774_ = (_e1904 + (_e1909 * _e590.z));
            }
            let _e1913 = phi_37774_;
            phi_37775_ = _e1913;
        } else {
            let _e1914 = textureSample(global_30, global_5, _e436);
            phi_37775_ = _e1914;
        }
        let _e1916 = phi_37775_;
        phi_37828_ = ((1f + (_e1887 * (_e1916.x - 1f))) * _e1082.w);
    }
    let _e1924 = phi_37828_;
    let _e1926 = global_10[3u];
    let _e1927 = abs(_e1926);
    phi_38072_ = _e1924;
    if (_e1927 > 0f) {
        phi_38072_ = (_e1924 * min(_e1927, 1f));
    }
    let _e1932 = phi_38072_;
    if !(_e1390) {
        let _e1934 = dot(_e1405, _e1409);
        let _e1941 = global_8.member_1[3u];
        let _e1945 = global_8.member_1[2u];
        let _e1952 = global.member_29[0u];
        let _e1953 = (_e1952 > 0.5f);
        if _e1953 {
            let _e1955 = global.member_29;
            let _e1962 = ((_e1955.z * _e1405.x) - (_e1955.w * _e1405.z));
            let _e1966 = ((_e1955.w * _e1405.x) + (_e1955.z * _e1405.z));
            let _e1970 = (1.092548f * _e1962);
            local_44 = array<f32, 9>(0.282095f, (0.488603f * _e1405.y), (0.488603f * _e1966), (0.488603f * _e1962), (_e1970 * _e1405.y), ((1.092548f * _e1405.y) * _e1966), (0.315392f * (((3f * _e1966) * _e1966) - 1f)), (_e1970 * _e1966), (0.546274f * ((_e1962 * _e1962) - (_e1405.y * _e1405.y))));
            phi_39064_ = vec3<f32>(0f, 0f, 0f);
            phi_39063_ = 0i;
            loop {
                let _e1985 = phi_39064_;
                let _e1987 = phi_39063_;
                local_63 = _e1985;
                if (_e1987 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1991 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1987, 0i)), 0i);
                    let _e1994 = local_44[_e1987];
                    phi_39064_ = (_e1985 + (_e1991.xyz * _e1994));
                    phi_39063_ = (_e1987 + 1i);
                }
            }
            let _e1999 = local_63;
            let _e2003 = global.member_29[1u];
            phi_39065_ = (max(_e1999, vec3<f32>(0f, 0f, 0f)) * _e2003);
        } else {
            let _e2006 = global.member_9;
            let _e2009 = global.member_8;
            let _e2018 = global.member_8[3u];
            phi_39065_ = (mix(_e2006.xyz, _e2009.xyz, vec3(((_e1405.y * 0.5f) + 0.5f))) * _e2018);
        }
        let _e2021 = phi_39065_;
        let _e2027 = ((_e1838 * ((_e2021 * _e1932) + ((_e1845 * max(_e1934, 0f)) * _e1836))) + ((_e1845 * ((pow(max(dot(_e1405, _e1417), 0f), _e1941) * _e1945) * step(0f, _e1934))) * _e1836));
        let _e2030 = global.member_34[1u];
        phi_39092_ = _e2027;
        if (_e2030 > 0.5f) {
            if _e1953 {
                let _e2033 = global.member_29;
                let _e2040 = ((_e2033.z * _e1405.x) - (_e2033.w * _e1405.z));
                let _e2044 = ((_e2033.w * _e1405.x) + (_e2033.z * _e1405.z));
                let _e2048 = (1.092548f * _e2040);
                local_43 = array<f32, 9>(0.282095f, (0.488603f * _e1405.y), (0.488603f * _e2044), (0.488603f * _e2040), (_e2048 * _e1405.y), ((1.092548f * _e1405.y) * _e2044), (0.315392f * (((3f * _e2044) * _e2044) - 1f)), (_e2048 * _e2044), (0.546274f * ((_e2040 * _e2040) - (_e1405.y * _e1405.y))));
                phi_39075_ = vec3<f32>(0f, 0f, 0f);
                phi_39074_ = 0i;
                loop {
                    let _e2063 = phi_39075_;
                    let _e2065 = phi_39074_;
                    local_64 = _e2063;
                    if (_e2065 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2069 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e2065, 0i)), 0i);
                        let _e2072 = local_43[_e2065];
                        phi_39075_ = (_e2063 + (_e2069.xyz * _e2072));
                        phi_39074_ = (_e2065 + 1i);
                    }
                }
                let _e2077 = local_64;
                let _e2081 = global.member_29[1u];
                phi_39076_ = (max(_e2077, vec3<f32>(0f, 0f, 0f)) * _e2081);
            } else {
                let _e2084 = global.member_9;
                let _e2087 = global.member_8;
                let _e2096 = global.member_8[3u];
                phi_39076_ = (mix(_e2084.xyz, _e2087.xyz, vec3(((_e1405.y * 0.5f) + 0.5f))) * _e2096);
            }
            let _e2099 = phi_39076_;
            let _e2103 = global.member_34[0u];
            phi_39082_ = _e2099;
            phi_39081_ = 0i;
            loop {
                let _e2106 = phi_39082_;
                let _e2108 = phi_39081_;
                local_65 = _e2106;
                if (_e2108 < i32(_e2030)) {
                    let _e2111 = (8i * (i32(_e2103) + _e2108));
                    let _e2115 = global_3.member[(_e2111 + 3i)];
                    let _e2116 = bitcast<vec4<f32>>(_e2115);
                    let _e2119 = global_3.member[_e2111];
                    let _e2120 = bitcast<vec4<f32>>(_e2119);
                    let _e2124 = global_3.member[(_e2111 + 1i)];
                    let _e2125 = bitcast<vec4<f32>>(_e2124);
                    let _e2129 = global_3.member[(_e2111 + 2i)];
                    let _e2130 = bitcast<vec4<f32>>(_e2129);
                    let _e2131 = _e2120.xyz;
                    let _e2135 = _e2125.xyz;
                    let _e2139 = _e2130.xyz;
                    let _e2143 = vec3<f32>((dot(_e2131, _e1413) + _e2120.w), (dot(_e2135, _e1413) + _e2125.w), (dot(_e2139, _e1413) + _e2130.w));
                    let _e2144 = _e2116.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2148 = (_e2144 - abs(_e2143));
                            let _e2153 = min(_e2148.x, min(_e2148.y, _e2148.z));
                            if (_e2153 <= 0f) {
                                phi_40070_ = 0f;
                                break;
                            }
                            if (_e2116.w <= 0f) {
                                phi_40070_ = 1f;
                                break;
                            }
                            let _e2157 = min((_e2153 / _e2116.w), 1f);
                            phi_40070_ = ((_e2157 * _e2157) * (3f - (2f * _e2157)));
                            break;
                        }
                    }
                    let _e2163 = phi_40070_;
                    if (_e2163 <= 0f) {
                        phi_40205_ = _e2106;
                        continue;
                    }
                    let _e2168 = global_3.member[(_e2111 + 4i)];
                    let _e2170 = bitcast<vec4<f32>>(_e2168).xyz;
                    let _e2174 = global_3.member[(_e2111 + 5i)];
                    let _e2175 = bitcast<vec4<f32>>(_e2174);
                    let _e2180 = global_3.member[(_e2111 + 6i)][0u];
                    let _e2181 = bitcast<i32>(_e2180);
                    let _e2182 = dot(_e2131, _e1405);
                    let _e2183 = dot(_e2135, _e1405);
                    let _e2184 = dot(_e2139, _e1405);
                    let _e2185 = vec3<f32>(_e2182, _e2183, _e2184);
                    let _e2191 = ((_e1413 + (_e1405 * _e2175.x)) + (_e1415 * _e2175.y));
                    let _e2206 = clamp(((((vec3<f32>((dot(_e2131, _e2191) + _e2120.w), (dot(_e2135, _e2191) + _e2125.w), (dot(_e2139, _e2191) + _e2130.w)) + _e2144) / max((_e2144 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2170) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2170 - vec3<f32>(1f, 1f, 1f)));
                    let _e2207 = vec3<i32>(_e2170);
                    let _e2211 = min(vec3<i32>(_e2206), max((_e2207 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2213 = (_e2206 - vec3<f32>(_e2211));
                    let _e2214 = (0.488603f * _e2183);
                    let _e2215 = (0.488603f * _e2184);
                    let _e2216 = (0.488603f * _e2182);
                    let _e2217 = (1.092548f * _e2182);
                    let _e2218 = (_e2217 * _e2183);
                    let _e2220 = ((1.092548f * _e2183) * _e2184);
                    let _e2224 = (0.315392f * (((3f * _e2184) * _e2184) - 1f));
                    let _e2225 = (_e2217 * _e2184);
                    let _e2229 = (0.546274f * ((_e2182 * _e2182) - (_e2183 * _e2183)));
                    let _e2230 = (_e2207 - vec3<i32>(1i, 1i, 1i));
                    let _e2231 = min(_e2211, _e2230);
                    let _e2242 = (_e2181 + ((_e2231.x + (_e2207.x * (_e2231.y + (_e2207.y * _e2231.z)))) * 4i));
                    let _e2243 = (vec3<f32>(1f, 1f, 1f) - _e2213);
                    let _e2250 = ((((((vec3<f32>(_e2231) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2170) * _e2144) * 2f) - _e2144) - _e2143);
                    let _e2256 = (dot((_e2250 * inverseSqrt(max(dot(_e2250, _e2250), 0.0000000001f))), _e2185) + 1f);
                    let _e2259 = (_e2243.x * _e2243.y);
                    let _e2266 = (_e2242 + 3i);
                    let _e2270 = global_3.member[_e2266][1u];
                    let _e2275 = (((_e2259 * _e2243.z) * ((0.25f * (_e2256 * _e2256)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2270).y > 0.5f)));
                    let _e2278 = global_3.member[_e2242];
                    let _e2282 = global_3.member[(_e2242 + 1i)];
                    let _e2286 = global_3.member[(_e2242 + 2i)];
                    let _e2289 = global_3.member[_e2266];
                    let _e2291 = unpack2x16float(_e2278.x);
                    let _e2293 = unpack2x16float(_e2278.y);
                    let _e2295 = unpack2x16float(_e2278.z);
                    let _e2297 = unpack2x16float(_e2278.w);
                    let _e2299 = unpack2x16float(_e2282.x);
                    let _e2301 = unpack2x16float(_e2282.y);
                    let _e2303 = unpack2x16float(_e2282.z);
                    let _e2305 = unpack2x16float(_e2282.w);
                    let _e2307 = unpack2x16float(_e2286.x);
                    let _e2309 = unpack2x16float(_e2286.y);
                    let _e2311 = unpack2x16float(_e2286.z);
                    let _e2313 = unpack2x16float(_e2286.w);
                    let _e2315 = unpack2x16float(_e2289.x);
                    let _e2371 = ((((((((((vec3<f32>(_e2291.x, _e2291.y, _e2293.x) * 0.282095f) + (vec3<f32>(_e2293.y, _e2295.x, _e2295.y) * _e2214)) + (vec3<f32>(_e2297.x, _e2297.y, _e2299.x) * _e2215)) + (vec3<f32>(_e2299.y, _e2301.x, _e2301.y) * _e2216)) + (vec3<f32>(_e2303.x, _e2303.y, _e2305.x) * _e2218)) + (vec3<f32>(_e2305.y, _e2307.x, _e2307.y) * _e2220)) + (vec3<f32>(_e2309.x, _e2309.y, _e2311.x) * _e2224)) + (vec3<f32>(_e2311.y, _e2313.x, _e2313.y) * _e2225)) + (vec3<f32>(_e2315.x, _e2315.y, unpack2x16float(_e2289.y).x) * _e2229)) * _e2275);
                    let _e2377 = min((_e2211 + vec3<i32>(1i, 0i, 0i)), _e2230);
                    let _e2386 = (_e2181 + ((_e2377.x + (_e2207.x * (_e2377.y + (_e2207.y * _e2377.z)))) * 4i));
                    let _e2393 = ((((((vec3<f32>(_e2377) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2170) * _e2144) * 2f) - _e2144) - _e2143);
                    let _e2399 = (dot((_e2393 * inverseSqrt(max(dot(_e2393, _e2393), 0.0000000001f))), _e2185) + 1f);
                    let _e2401 = (_e2213.x * _e2243.y);
                    let _e2407 = (_e2386 + 3i);
                    let _e2411 = global_3.member[_e2407][1u];
                    let _e2416 = (((_e2401 * _e2243.z) * ((0.25f * (_e2399 * _e2399)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2411).y > 0.5f)));
                    let _e2419 = global_3.member[_e2386];
                    let _e2423 = global_3.member[(_e2386 + 1i)];
                    let _e2427 = global_3.member[(_e2386 + 2i)];
                    let _e2430 = global_3.member[_e2407];
                    let _e2432 = unpack2x16float(_e2419.x);
                    let _e2434 = unpack2x16float(_e2419.y);
                    let _e2436 = unpack2x16float(_e2419.z);
                    let _e2438 = unpack2x16float(_e2419.w);
                    let _e2440 = unpack2x16float(_e2423.x);
                    let _e2442 = unpack2x16float(_e2423.y);
                    let _e2444 = unpack2x16float(_e2423.z);
                    let _e2446 = unpack2x16float(_e2423.w);
                    let _e2448 = unpack2x16float(_e2427.x);
                    let _e2450 = unpack2x16float(_e2427.y);
                    let _e2452 = unpack2x16float(_e2427.z);
                    let _e2454 = unpack2x16float(_e2427.w);
                    let _e2456 = unpack2x16float(_e2430.x);
                    let _e2512 = ((((((((((vec3<f32>(_e2432.x, _e2432.y, _e2434.x) * 0.282095f) + (vec3<f32>(_e2434.y, _e2436.x, _e2436.y) * _e2214)) + (vec3<f32>(_e2438.x, _e2438.y, _e2440.x) * _e2215)) + (vec3<f32>(_e2440.y, _e2442.x, _e2442.y) * _e2216)) + (vec3<f32>(_e2444.x, _e2444.y, _e2446.x) * _e2218)) + (vec3<f32>(_e2446.y, _e2448.x, _e2448.y) * _e2220)) + (vec3<f32>(_e2450.x, _e2450.y, _e2452.x) * _e2224)) + (vec3<f32>(_e2452.y, _e2454.x, _e2454.y) * _e2225)) + (vec3<f32>(_e2456.x, _e2456.y, unpack2x16float(_e2430.y).x) * _e2229)) * _e2416);
                    let _e2519 = min((_e2211 + vec3<i32>(0i, 1i, 0i)), _e2230);
                    let _e2528 = (_e2181 + ((_e2519.x + (_e2207.x * (_e2519.y + (_e2207.y * _e2519.z)))) * 4i));
                    let _e2535 = ((((((vec3<f32>(_e2519) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2170) * _e2144) * 2f) - _e2144) - _e2143);
                    let _e2541 = (dot((_e2535 * inverseSqrt(max(dot(_e2535, _e2535), 0.0000000001f))), _e2185) + 1f);
                    let _e2543 = (_e2243.x * _e2213.y);
                    let _e2549 = (_e2528 + 3i);
                    let _e2553 = global_3.member[_e2549][1u];
                    let _e2558 = (((_e2543 * _e2243.z) * ((0.25f * (_e2541 * _e2541)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2553).y > 0.5f)));
                    let _e2561 = global_3.member[_e2528];
                    let _e2565 = global_3.member[(_e2528 + 1i)];
                    let _e2569 = global_3.member[(_e2528 + 2i)];
                    let _e2572 = global_3.member[_e2549];
                    let _e2574 = unpack2x16float(_e2561.x);
                    let _e2576 = unpack2x16float(_e2561.y);
                    let _e2578 = unpack2x16float(_e2561.z);
                    let _e2580 = unpack2x16float(_e2561.w);
                    let _e2582 = unpack2x16float(_e2565.x);
                    let _e2584 = unpack2x16float(_e2565.y);
                    let _e2586 = unpack2x16float(_e2565.z);
                    let _e2588 = unpack2x16float(_e2565.w);
                    let _e2590 = unpack2x16float(_e2569.x);
                    let _e2592 = unpack2x16float(_e2569.y);
                    let _e2594 = unpack2x16float(_e2569.z);
                    let _e2596 = unpack2x16float(_e2569.w);
                    let _e2598 = unpack2x16float(_e2572.x);
                    let _e2654 = ((((((((((vec3<f32>(_e2574.x, _e2574.y, _e2576.x) * 0.282095f) + (vec3<f32>(_e2576.y, _e2578.x, _e2578.y) * _e2214)) + (vec3<f32>(_e2580.x, _e2580.y, _e2582.x) * _e2215)) + (vec3<f32>(_e2582.y, _e2584.x, _e2584.y) * _e2216)) + (vec3<f32>(_e2586.x, _e2586.y, _e2588.x) * _e2218)) + (vec3<f32>(_e2588.y, _e2590.x, _e2590.y) * _e2220)) + (vec3<f32>(_e2592.x, _e2592.y, _e2594.x) * _e2224)) + (vec3<f32>(_e2594.y, _e2596.x, _e2596.y) * _e2225)) + (vec3<f32>(_e2598.x, _e2598.y, unpack2x16float(_e2572.y).x) * _e2229)) * _e2558);
                    let _e2661 = min((_e2211 + vec3<i32>(1i, 1i, 0i)), _e2230);
                    let _e2670 = (_e2181 + ((_e2661.x + (_e2207.x * (_e2661.y + (_e2207.y * _e2661.z)))) * 4i));
                    let _e2677 = ((((((vec3<f32>(_e2661) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2170) * _e2144) * 2f) - _e2144) - _e2143);
                    let _e2683 = (dot((_e2677 * inverseSqrt(max(dot(_e2677, _e2677), 0.0000000001f))), _e2185) + 1f);
                    let _e2684 = (_e2213.x * _e2213.y);
                    let _e2690 = (_e2670 + 3i);
                    let _e2694 = global_3.member[_e2690][1u];
                    let _e2699 = (((_e2684 * _e2243.z) * ((0.25f * (_e2683 * _e2683)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2694).y > 0.5f)));
                    let _e2702 = global_3.member[_e2670];
                    let _e2706 = global_3.member[(_e2670 + 1i)];
                    let _e2710 = global_3.member[(_e2670 + 2i)];
                    let _e2713 = global_3.member[_e2690];
                    let _e2715 = unpack2x16float(_e2702.x);
                    let _e2717 = unpack2x16float(_e2702.y);
                    let _e2719 = unpack2x16float(_e2702.z);
                    let _e2721 = unpack2x16float(_e2702.w);
                    let _e2723 = unpack2x16float(_e2706.x);
                    let _e2725 = unpack2x16float(_e2706.y);
                    let _e2727 = unpack2x16float(_e2706.z);
                    let _e2729 = unpack2x16float(_e2706.w);
                    let _e2731 = unpack2x16float(_e2710.x);
                    let _e2733 = unpack2x16float(_e2710.y);
                    let _e2735 = unpack2x16float(_e2710.z);
                    let _e2737 = unpack2x16float(_e2710.w);
                    let _e2739 = unpack2x16float(_e2713.x);
                    let _e2795 = ((((((((((vec3<f32>(_e2715.x, _e2715.y, _e2717.x) * 0.282095f) + (vec3<f32>(_e2717.y, _e2719.x, _e2719.y) * _e2214)) + (vec3<f32>(_e2721.x, _e2721.y, _e2723.x) * _e2215)) + (vec3<f32>(_e2723.y, _e2725.x, _e2725.y) * _e2216)) + (vec3<f32>(_e2727.x, _e2727.y, _e2729.x) * _e2218)) + (vec3<f32>(_e2729.y, _e2731.x, _e2731.y) * _e2220)) + (vec3<f32>(_e2733.x, _e2733.y, _e2735.x) * _e2224)) + (vec3<f32>(_e2735.y, _e2737.x, _e2737.y) * _e2225)) + (vec3<f32>(_e2739.x, _e2739.y, unpack2x16float(_e2713.y).x) * _e2229)) * _e2699);
                    let _e2802 = min((_e2211 + vec3<i32>(0i, 0i, 1i)), _e2230);
                    let _e2811 = (_e2181 + ((_e2802.x + (_e2207.x * (_e2802.y + (_e2207.y * _e2802.z)))) * 4i));
                    let _e2818 = ((((((vec3<f32>(_e2802) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2170) * _e2144) * 2f) - _e2144) - _e2143);
                    let _e2824 = (dot((_e2818 * inverseSqrt(max(dot(_e2818, _e2818), 0.0000000001f))), _e2185) + 1f);
                    let _e2831 = (_e2811 + 3i);
                    let _e2835 = global_3.member[_e2831][1u];
                    let _e2840 = (((_e2259 * _e2213.z) * ((0.25f * (_e2824 * _e2824)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2835).y > 0.5f)));
                    let _e2843 = global_3.member[_e2811];
                    let _e2847 = global_3.member[(_e2811 + 1i)];
                    let _e2851 = global_3.member[(_e2811 + 2i)];
                    let _e2854 = global_3.member[_e2831];
                    let _e2856 = unpack2x16float(_e2843.x);
                    let _e2858 = unpack2x16float(_e2843.y);
                    let _e2860 = unpack2x16float(_e2843.z);
                    let _e2862 = unpack2x16float(_e2843.w);
                    let _e2864 = unpack2x16float(_e2847.x);
                    let _e2866 = unpack2x16float(_e2847.y);
                    let _e2868 = unpack2x16float(_e2847.z);
                    let _e2870 = unpack2x16float(_e2847.w);
                    let _e2872 = unpack2x16float(_e2851.x);
                    let _e2874 = unpack2x16float(_e2851.y);
                    let _e2876 = unpack2x16float(_e2851.z);
                    let _e2878 = unpack2x16float(_e2851.w);
                    let _e2880 = unpack2x16float(_e2854.x);
                    let _e2936 = ((((((((((vec3<f32>(_e2856.x, _e2856.y, _e2858.x) * 0.282095f) + (vec3<f32>(_e2858.y, _e2860.x, _e2860.y) * _e2214)) + (vec3<f32>(_e2862.x, _e2862.y, _e2864.x) * _e2215)) + (vec3<f32>(_e2864.y, _e2866.x, _e2866.y) * _e2216)) + (vec3<f32>(_e2868.x, _e2868.y, _e2870.x) * _e2218)) + (vec3<f32>(_e2870.y, _e2872.x, _e2872.y) * _e2220)) + (vec3<f32>(_e2874.x, _e2874.y, _e2876.x) * _e2224)) + (vec3<f32>(_e2876.y, _e2878.x, _e2878.y) * _e2225)) + (vec3<f32>(_e2880.x, _e2880.y, unpack2x16float(_e2854.y).x) * _e2229)) * _e2840);
                    let _e2943 = min((_e2211 + vec3<i32>(1i, 0i, 1i)), _e2230);
                    let _e2952 = (_e2181 + ((_e2943.x + (_e2207.x * (_e2943.y + (_e2207.y * _e2943.z)))) * 4i));
                    let _e2959 = ((((((vec3<f32>(_e2943) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2170) * _e2144) * 2f) - _e2144) - _e2143);
                    let _e2965 = (dot((_e2959 * inverseSqrt(max(dot(_e2959, _e2959), 0.0000000001f))), _e2185) + 1f);
                    let _e2971 = (_e2952 + 3i);
                    let _e2975 = global_3.member[_e2971][1u];
                    let _e2980 = (((_e2401 * _e2213.z) * ((0.25f * (_e2965 * _e2965)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2975).y > 0.5f)));
                    let _e2983 = global_3.member[_e2952];
                    let _e2987 = global_3.member[(_e2952 + 1i)];
                    let _e2991 = global_3.member[(_e2952 + 2i)];
                    let _e2994 = global_3.member[_e2971];
                    let _e2996 = unpack2x16float(_e2983.x);
                    let _e2998 = unpack2x16float(_e2983.y);
                    let _e3000 = unpack2x16float(_e2983.z);
                    let _e3002 = unpack2x16float(_e2983.w);
                    let _e3004 = unpack2x16float(_e2987.x);
                    let _e3006 = unpack2x16float(_e2987.y);
                    let _e3008 = unpack2x16float(_e2987.z);
                    let _e3010 = unpack2x16float(_e2987.w);
                    let _e3012 = unpack2x16float(_e2991.x);
                    let _e3014 = unpack2x16float(_e2991.y);
                    let _e3016 = unpack2x16float(_e2991.z);
                    let _e3018 = unpack2x16float(_e2991.w);
                    let _e3020 = unpack2x16float(_e2994.x);
                    let _e3076 = ((((((((((vec3<f32>(_e2996.x, _e2996.y, _e2998.x) * 0.282095f) + (vec3<f32>(_e2998.y, _e3000.x, _e3000.y) * _e2214)) + (vec3<f32>(_e3002.x, _e3002.y, _e3004.x) * _e2215)) + (vec3<f32>(_e3004.y, _e3006.x, _e3006.y) * _e2216)) + (vec3<f32>(_e3008.x, _e3008.y, _e3010.x) * _e2218)) + (vec3<f32>(_e3010.y, _e3012.x, _e3012.y) * _e2220)) + (vec3<f32>(_e3014.x, _e3014.y, _e3016.x) * _e2224)) + (vec3<f32>(_e3016.y, _e3018.x, _e3018.y) * _e2225)) + (vec3<f32>(_e3020.x, _e3020.y, unpack2x16float(_e2994.y).x) * _e2229)) * _e2980);
                    let _e3083 = min((_e2211 + vec3<i32>(0i, 1i, 1i)), _e2230);
                    let _e3092 = (_e2181 + ((_e3083.x + (_e2207.x * (_e3083.y + (_e2207.y * _e3083.z)))) * 4i));
                    let _e3099 = ((((((vec3<f32>(_e3083) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2170) * _e2144) * 2f) - _e2144) - _e2143);
                    let _e3105 = (dot((_e3099 * inverseSqrt(max(dot(_e3099, _e3099), 0.0000000001f))), _e2185) + 1f);
                    let _e3111 = (_e3092 + 3i);
                    let _e3115 = global_3.member[_e3111][1u];
                    let _e3120 = (((_e2543 * _e2213.z) * ((0.25f * (_e3105 * _e3105)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3115).y > 0.5f)));
                    let _e3123 = global_3.member[_e3092];
                    let _e3127 = global_3.member[(_e3092 + 1i)];
                    let _e3131 = global_3.member[(_e3092 + 2i)];
                    let _e3134 = global_3.member[_e3111];
                    let _e3136 = unpack2x16float(_e3123.x);
                    let _e3138 = unpack2x16float(_e3123.y);
                    let _e3140 = unpack2x16float(_e3123.z);
                    let _e3142 = unpack2x16float(_e3123.w);
                    let _e3144 = unpack2x16float(_e3127.x);
                    let _e3146 = unpack2x16float(_e3127.y);
                    let _e3148 = unpack2x16float(_e3127.z);
                    let _e3150 = unpack2x16float(_e3127.w);
                    let _e3152 = unpack2x16float(_e3131.x);
                    let _e3154 = unpack2x16float(_e3131.y);
                    let _e3156 = unpack2x16float(_e3131.z);
                    let _e3158 = unpack2x16float(_e3131.w);
                    let _e3160 = unpack2x16float(_e3134.x);
                    let _e3216 = ((((((((((vec3<f32>(_e3136.x, _e3136.y, _e3138.x) * 0.282095f) + (vec3<f32>(_e3138.y, _e3140.x, _e3140.y) * _e2214)) + (vec3<f32>(_e3142.x, _e3142.y, _e3144.x) * _e2215)) + (vec3<f32>(_e3144.y, _e3146.x, _e3146.y) * _e2216)) + (vec3<f32>(_e3148.x, _e3148.y, _e3150.x) * _e2218)) + (vec3<f32>(_e3150.y, _e3152.x, _e3152.y) * _e2220)) + (vec3<f32>(_e3154.x, _e3154.y, _e3156.x) * _e2224)) + (vec3<f32>(_e3156.y, _e3158.x, _e3158.y) * _e2225)) + (vec3<f32>(_e3160.x, _e3160.y, unpack2x16float(_e3134.y).x) * _e2229)) * _e3120);
                    let _e3223 = min((_e2211 + vec3<i32>(1i, 1i, 1i)), _e2230);
                    let _e3232 = (_e2181 + ((_e3223.x + (_e2207.x * (_e3223.y + (_e2207.y * _e3223.z)))) * 4i));
                    let _e3239 = ((((((vec3<f32>(_e3223) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2170) * _e2144) * 2f) - _e2144) - _e2143);
                    let _e3245 = (dot((_e3239 * inverseSqrt(max(dot(_e3239, _e3239), 0.0000000001f))), _e2185) + 1f);
                    let _e3251 = (_e3232 + 3i);
                    let _e3255 = global_3.member[_e3251][1u];
                    let _e3260 = (((_e2684 * _e2213.z) * ((0.25f * (_e3245 * _e3245)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3255).y > 0.5f)));
                    let _e3263 = global_3.member[_e3232];
                    let _e3267 = global_3.member[(_e3232 + 1i)];
                    let _e3271 = global_3.member[(_e3232 + 2i)];
                    let _e3274 = global_3.member[_e3251];
                    let _e3276 = unpack2x16float(_e3263.x);
                    let _e3278 = unpack2x16float(_e3263.y);
                    let _e3280 = unpack2x16float(_e3263.z);
                    let _e3282 = unpack2x16float(_e3263.w);
                    let _e3284 = unpack2x16float(_e3267.x);
                    let _e3286 = unpack2x16float(_e3267.y);
                    let _e3288 = unpack2x16float(_e3267.z);
                    let _e3290 = unpack2x16float(_e3267.w);
                    let _e3292 = unpack2x16float(_e3271.x);
                    let _e3294 = unpack2x16float(_e3271.y);
                    let _e3296 = unpack2x16float(_e3271.z);
                    let _e3298 = unpack2x16float(_e3271.w);
                    let _e3300 = unpack2x16float(_e3274.x);
                    let _e3356 = ((((((((((vec3<f32>(_e3276.x, _e3276.y, _e3278.x) * 0.282095f) + (vec3<f32>(_e3278.y, _e3280.x, _e3280.y) * _e2214)) + (vec3<f32>(_e3282.x, _e3282.y, _e3284.x) * _e2215)) + (vec3<f32>(_e3284.y, _e3286.x, _e3286.y) * _e2216)) + (vec3<f32>(_e3288.x, _e3288.y, _e3290.x) * _e2218)) + (vec3<f32>(_e3290.y, _e3292.x, _e3292.y) * _e2220)) + (vec3<f32>(_e3294.x, _e3294.y, _e3296.x) * _e2224)) + (vec3<f32>(_e3296.y, _e3298.x, _e3298.y) * _e2225)) + (vec3<f32>(_e3300.x, _e3300.y, unpack2x16float(_e3274.y).x) * _e2229)) * _e3260);
                    let _e3361 = (((((((vec4<f32>(_e2371.x, _e2371.y, _e2371.z, _e2275) + vec4<f32>(_e2512.x, _e2512.y, _e2512.z, _e2416)) + vec4<f32>(_e2654.x, _e2654.y, _e2654.z, _e2558)) + vec4<f32>(_e2795.x, _e2795.y, _e2795.z, _e2699)) + vec4<f32>(_e2936.x, _e2936.y, _e2936.z, _e2840)) + vec4<f32>(_e3076.x, _e3076.y, _e3076.z, _e2980)) + vec4<f32>(_e3216.x, _e3216.y, _e3216.z, _e3120)) + vec4<f32>(_e3356.x, _e3356.y, _e3356.z, _e3260));
                    phi_40206_ = _e2106;
                    if (_e3361.w > 0.00001f) {
                        phi_40206_ = mix(_e2106, ((max(_e3361.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3361.w)) * _e2175.z), vec3(_e2163));
                    }
                    let _e3373 = phi_40206_;
                    phi_40205_ = _e3373;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3375 = phi_40205_;
                    phi_39082_ = _e3375;
                    phi_39081_ = (_e2108 + 1i);
                }
            }
            let _e3378 = local_65;
            phi_39092_ = (_e2027 + ((_e1838 * (_e3378 - _e2099)) * _e1932));
        }
        let _e3384 = phi_39092_;
        let _e3387 = global.member_13[3u];
        phi_39091_ = _e3384;
        if (_e3387 > 0.5f) {
            let _e3390 = global.member_11;
            let _e3395 = global.member_11[3u];
            let _e3397 = global_20;
            let _e3400 = global.member_12;
            let _e3405 = global.member_13;
            let _e3408 = clamp(floor((_e3397.xy * _e3400.xy)), vec2<f32>(0f, 0f), (_e3405.xy - vec2<f32>(1f, 1f)));
            let _e3413 = global.member_12[2u];
            let _e3417 = global.member_12[3u];
            let _e3422 = global.member_13[2u];
            let _e3427 = global.member_13[1u];
            let _e3433 = global.member_13[0u];
            let _e3437 = u32(((((clamp(floor(((log2(max((dot(_e3390.xyz, _e1413) + _e3395), 0.000001f)) * _e3413) + _e3417)), 0f, (_e3422 - 1f)) * _e3427) + _e3408.y) * _e3433) + _e3408.x));
            let _e3444 = global_21.member[(_e3437 >> bitcast<u32>(2i))][(_e3437 & 3u)];
            let _e3445 = (_e3444 & 65535u);
            phi_39093_ = _e3384;
            phi_39089_ = _e3445;
            loop {
                let _e3449 = phi_39093_;
                let _e3451 = phi_39089_;
                local_107 = _e3449;
                if (_e3451 < (_e3445 + (_e3444 >> bitcast<u32>(16i)))) {
                    let _e3454 = (_e3451 / 3u);
                    let _e3461 = global_22.member[(_e3454 >> bitcast<u32>(2i))][(_e3454 & 3u)];
                    let _e3467 = ((_e3461 >> bitcast<u32>(((_e3451 - (_e3454 * 3u)) * 10u))) & 1023u);
                    let _e3470 = global_16.member[_e3467];
                    let _e3472 = (_e3470.xyz - _e1413);
                    let _e3473 = dot(_e3472, _e3472);
                    let _e3475 = (_e3473 * _e3470.w);
                    let _e3478 = clamp((1f - (_e3475 * _e3475)), 0f, 1f);
                    let _e3481 = (_e3472 * inverseSqrt(max(_e3473, 0.00000001f)));
                    let _e3484 = global_18.member[_e3467];
                    let _e3487 = global_19.member[_e3467];
                    let _e3495 = clamp(((dot(-(_e3481), _e3487.xyz) * _e3484.w) + _e3487.w), 0f, 1f);
                    let _e3502 = (_e3484.xyz * ((((_e3478 * _e3478) * _e3495) * _e3495) / max(_e3473, 0.0001f)));
                    phi_40035_ = _e3502;
                    if _e1423 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3506 = global.member_21[2u];
                                let _e3507 = u32(_e3506);
                                if (_e3467 < _e3507) {
                                    let _e3511 = global.member_26[_e3467];
                                    let _e3514 = global.member_15[_e3467];
                                    let _e3523 = (_e3511.z * max((_e3514 * vec4<f32>(_e1413.x, _e1413.y, _e1413.z, 1f)).w, 0f));
                                    let _e3526 = global.member_25[0u];
                                    let _e3532 = global.member_25[1u];
                                    let _e3535 = ((_e1413 + (_e1420 * (_e3523 * _e3526))) + (_e3481 * (_e3523 * _e3532)));
                                    let _e3540 = (_e3514 * vec4<f32>(_e3535.x, _e3535.y, _e3535.z, 1f));
                                    if (_e3540.w <= 0f) {
                                        phi_39984_ = 1f;
                                        break;
                                    }
                                    let _e3545 = (_e3540.xyz / vec3(_e3540.w));
                                    let _e3547 = (_e3545.x < 0f);
                                    phi_12906_ = _e3547;
                                    if !(_e3547) {
                                        phi_12906_ = (_e3545.x > 1f);
                                    }
                                    let _e3551 = phi_12906_;
                                    phi_12913_ = _e3551;
                                    if !(_e3551) {
                                        phi_12913_ = (_e3545.y < 0f);
                                    }
                                    let _e3556 = phi_12913_;
                                    phi_12920_ = _e3556;
                                    if !(_e3556) {
                                        phi_12920_ = (_e3545.y > 1f);
                                    }
                                    let _e3561 = phi_12920_;
                                    phi_12927_ = _e3561;
                                    if !(_e3561) {
                                        phi_12927_ = (_e3545.z > 1f);
                                    }
                                    let _e3566 = phi_12927_;
                                    if _e3566 {
                                        phi_39984_ = 1f;
                                        break;
                                    }
                                    let _e3569 = _e3511.xy;
                                    let _e3571 = global.member_23;
                                    let _e3572 = _e3571.zw;
                                    let _e3574 = global.member_22;
                                    let _e3575 = _e3574.xy;
                                    let _e3576 = (_e3575 * 0.5f);
                                    let _e3578 = (_e3569 + (_e3545.xy * _e3572));
                                    let _e3579 = (_e3569 + _e3576);
                                    let _e3581 = ((_e3569 + _e3572) - _e3576);
                                    let _e3586 = vec4<f32>(_e3579.x, _e3579.y, _e3581.x, _e3581.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3590 = global.member_22[2u];
                                            let _e3591 = i32(_e3590);
                                            if (_e3591 <= 0i) {
                                                let _e3595 = clamp(_e3578, _e3586.xy, _e3586.zw);
                                                let _e3600 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3595.x, _e3595.y, _e3545.z).xy, _e3545.z);
                                                phi_39983_ = _e3600;
                                                break;
                                            }
                                            let _e3602 = ((_e3578 / _e3575) + vec2<f32>(0.5f, 0.5f));
                                            let _e3603 = floor(_e3602);
                                            let _e3604 = (_e3602 - _e3603);
                                            let _e3606 = (_e3591 == 1i);
                                            if _e3606 {
                                                let _e3607 = (_e3604 * 2f);
                                                local_39[0i] = (vec2<f32>(3f, 3f) - _e3607);
                                                local_39[1i] = (vec2<f32>(1f, 1f) + _e3607);
                                                let _e3613 = local_39[0i];
                                                local_40[0i] = (((vec2<f32>(2f, 2f) - _e3604) / _e3613) - vec2<f32>(1f, 1f));
                                                let _e3617 = local_39[1i];
                                                local_40[1i] = ((_e3604 / _e3617) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e3621 = (_e3604 * 3f);
                                                local_39[0i] = (vec2<f32>(4f, 4f) - _e3621);
                                                local_39[1i] = vec2<f32>(7f, 7f);
                                                local_39[2i] = (vec2<f32>(1f, 1f) + _e3621);
                                                let _e3629 = local_39[0i];
                                                local_40[0i] = (((vec2<f32>(3f, 3f) - (_e3604 * 2f)) / _e3629) - vec2<f32>(2f, 2f));
                                                let _e3634 = local_39[1i];
                                                local_40[1i] = ((vec2<f32>(3f, 3f) + _e3604) / _e3634);
                                                let _e3637 = local_39[2i];
                                                local_40[2i] = ((_e3604 / _e3637) + vec2<f32>(2f, 2f));
                                            }
                                            let _e3642 = select(3i, 2i, _e3606);
                                            phi_39976_ = 0f;
                                            phi_39973_ = 0i;
                                            loop {
                                                let _e3644 = phi_39976_;
                                                let _e3646 = phi_39973_;
                                                local_66 = _e3644;
                                                if (_e3646 < _e3642) {
                                                    phi_39982_ = _e3644;
                                                    phi_39979_ = 0i;
                                                    loop {
                                                        let _e3649 = phi_39982_;
                                                        let _e3651 = phi_39979_;
                                                        local_105 = _e3649;
                                                        if (_e3651 < _e3642) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3655 = local_40[_e3651][0u];
                                                            let _e3658 = local_40[_e3646][1u];
                                                            let _e3664 = clamp((_e3575 * ((_e3603 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3655, _e3658))), _e3586.xy, _e3586.zw);
                                                            let _e3667 = local_39[_e3651][0u];
                                                            let _e3670 = local_39[_e3646][1u];
                                                            let _e3676 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3664.x, _e3664.y, _e3545.z).xy, _e3545.z);
                                                            phi_39982_ = (_e3649 + ((_e3667 * _e3670) * _e3676));
                                                            phi_39979_ = (_e3651 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e13945 = local_105;
                                                    phi_39976_ = _e13945;
                                                    phi_39973_ = (_e3646 + 1i);
                                                }
                                            }
                                            let _e3682 = local_66;
                                            phi_39983_ = (_e3682 * select(0.0069444445f, 0.0625f, _e3606));
                                            break;
                                        }
                                    }
                                    let _e3685 = phi_39983_;
                                    phi_39984_ = _e3685;
                                    break;
                                }
                                let _e3686 = (_e3467 - _e3507);
                                let _e3689 = global.member_21[3u];
                                if (_e3686 >= u32(_e3689)) {
                                    phi_39984_ = 1f;
                                    break;
                                }
                                let _e3694 = global.member_27[_e3686];
                                let _e3697 = global.member_28[_e3686];
                                let _e3699 = _e3694.xyz;
                                let _e3702 = (_e3694.w * length((_e1413 - _e3699)));
                                let _e3705 = global.member_25[0u];
                                let _e3711 = global.member_25[1u];
                                let _e3715 = (((_e1413 + (_e1420 * (_e3702 * _e3705))) + (_e3481 * (_e3702 * _e3711))) - _e3699);
                                let _e3716 = abs(_e3715);
                                let _e3719 = (_e3716.x >= _e3716.y);
                                phi_12997_ = _e3719;
                                if _e3719 {
                                    phi_12997_ = (_e3716.x >= _e3716.z);
                                }
                                let _e3723 = phi_12997_;
                                if _e3723 {
                                    phi_39960_ = select(1i, 0i, (_e3715.x > 0f));
                                    phi_39958_ = _e3716.x;
                                } else {
                                    let _e3728 = (_e3716.y >= _e3716.z);
                                    if _e3728 {
                                        phi_39961_ = select(3i, 2i, (_e3715.y > 0f));
                                    } else {
                                        phi_39961_ = select(5i, 4i, (_e3715.z > 0f));
                                    }
                                    let _e3736 = phi_39961_;
                                    phi_39960_ = _e3736;
                                    phi_39958_ = select(_e3716.z, _e3716.y, _e3728);
                                }
                                let _e3739 = phi_39960_;
                                let _e3741 = phi_39958_;
                                if (_e3741 <= 0f) {
                                    phi_39984_ = 1f;
                                    break;
                                }
                                local_41 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3744 = local_41[_e3739];
                                local_42 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3747 = local_42[_e3739];
                                let _e3752 = global.member_24[2u];
                                let _e3755 = (vec2<f32>(dot(_e3715, _e3744), dot(_e3715, _e3747)) / vec2((_e3741 * _e3752)));
                                let _e3759 = (_e3697.z + (_e3697.w / _e3741));
                                if (_e3759 > 1f) {
                                    phi_39984_ = 1f;
                                    break;
                                }
                                let _e3774 = global.member_24;
                                let _e3775 = _e3774.xy;
                                let _e3777 = (_e3697.xy + (vec2<f32>(f32((_e3739 - (i32(floor((f32(_e3739) / f32(3i)))) * 3i))), f32((_e3739 / 3i))) * _e3775));
                                let _e3786 = global.member_22;
                                let _e3787 = _e3786.xy;
                                let _e3788 = (_e3787 * 0.5f);
                                let _e3790 = (_e3777 + (vec2<f32>((0.5f + (0.5f * _e3755.x)), (0.5f - (0.5f * _e3755.y))) * _e3775));
                                let _e3791 = (_e3777 + _e3788);
                                let _e3793 = ((_e3777 + _e3775) - _e3788);
                                let _e3798 = vec4<f32>(_e3791.x, _e3791.y, _e3793.x, _e3793.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3802 = global.member_22[2u];
                                        let _e3803 = i32(_e3802);
                                        if (_e3803 <= 0i) {
                                            let _e3807 = clamp(_e3790, _e3798.xy, _e3798.zw);
                                            let _e3812 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3807.x, _e3807.y, _e3759).xy, _e3759);
                                            phi_39972_ = _e3812;
                                            break;
                                        }
                                        let _e3814 = ((_e3790 / _e3787) + vec2<f32>(0.5f, 0.5f));
                                        let _e3815 = floor(_e3814);
                                        let _e3816 = (_e3814 - _e3815);
                                        let _e3818 = (_e3803 == 1i);
                                        if _e3818 {
                                            let _e3819 = (_e3816 * 2f);
                                            local_37[0i] = (vec2<f32>(3f, 3f) - _e3819);
                                            local_37[1i] = (vec2<f32>(1f, 1f) + _e3819);
                                            let _e3825 = local_37[0i];
                                            local_38[0i] = (((vec2<f32>(2f, 2f) - _e3816) / _e3825) - vec2<f32>(1f, 1f));
                                            let _e3829 = local_37[1i];
                                            local_38[1i] = ((_e3816 / _e3829) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e3833 = (_e3816 * 3f);
                                            local_37[0i] = (vec2<f32>(4f, 4f) - _e3833);
                                            local_37[1i] = vec2<f32>(7f, 7f);
                                            local_37[2i] = (vec2<f32>(1f, 1f) + _e3833);
                                            let _e3841 = local_37[0i];
                                            local_38[0i] = (((vec2<f32>(3f, 3f) - (_e3816 * 2f)) / _e3841) - vec2<f32>(2f, 2f));
                                            let _e3846 = local_37[1i];
                                            local_38[1i] = ((vec2<f32>(3f, 3f) + _e3816) / _e3846);
                                            let _e3849 = local_37[2i];
                                            local_38[2i] = ((_e3816 / _e3849) + vec2<f32>(2f, 2f));
                                        }
                                        let _e3854 = select(3i, 2i, _e3818);
                                        phi_39965_ = 0f;
                                        phi_39962_ = 0i;
                                        loop {
                                            let _e3856 = phi_39965_;
                                            let _e3858 = phi_39962_;
                                            local_67 = _e3856;
                                            if (_e3858 < _e3854) {
                                                phi_39971_ = _e3856;
                                                phi_39968_ = 0i;
                                                loop {
                                                    let _e3861 = phi_39971_;
                                                    let _e3863 = phi_39968_;
                                                    local_106 = _e3861;
                                                    if (_e3863 < _e3854) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3867 = local_38[_e3863][0u];
                                                        let _e3870 = local_38[_e3858][1u];
                                                        let _e3876 = clamp((_e3787 * ((_e3815 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3867, _e3870))), _e3798.xy, _e3798.zw);
                                                        let _e3879 = local_37[_e3863][0u];
                                                        let _e3882 = local_37[_e3858][1u];
                                                        let _e3888 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3876.x, _e3876.y, _e3759).xy, _e3759);
                                                        phi_39971_ = (_e3861 + ((_e3879 * _e3882) * _e3888));
                                                        phi_39968_ = (_e3863 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e13957 = local_106;
                                                phi_39965_ = _e13957;
                                                phi_39962_ = (_e3858 + 1i);
                                            }
                                        }
                                        let _e3894 = local_67;
                                        phi_39972_ = (_e3894 * select(0.0069444445f, 0.0625f, _e3818));
                                        break;
                                    }
                                }
                                let _e3897 = phi_39972_;
                                phi_39984_ = _e3897;
                                break;
                            }
                        }
                        let _e3899 = phi_39984_;
                        phi_40035_ = (_e3502 * _e3899);
                    }
                    let _e3902 = phi_40035_;
                    let _e3903 = dot(_e1405, _e3481);
                    local_104 = (_e3449 + (((_e1838 * max(_e3903, 0f)) * _e3902) + (_e3902 * ((pow(max(dot(_e1405, normalize((_e3481 + _e1415))), 0f), _e1941) * _e1945) * step(0f, _e3903)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e13937 = local_104;
                    phi_39093_ = _e13937;
                    phi_39089_ = (_e3451 + bitcast<u32>(1i));
                }
            }
            let _e13967 = local_107;
            phi_39091_ = _e13967;
        }
        let _e3921 = phi_39091_;
        phi_39668_ = vec3<f32>(0f, 0f, 0f);
        phi_39090_ = _e3921;
    } else {
        if _e440 {
            phi_37858_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e590.x > 0f) {
                let _e3926 = textureSampleGrad(global_30, global_5, _e588, _e586.xy, _e586.zw);
                phi_37858_ = (_e3926 * _e590.x);
            }
            let _e3929 = phi_37858_;
            phi_37872_ = _e3929;
            if (_e590.y > 0f) {
                let _e3934 = textureSampleGrad(global_30, global_5, _e584, _e582.xy, _e582.zw);
                phi_37872_ = (_e3929 + (_e3934 * _e590.y));
            }
            let _e3938 = phi_37872_;
            phi_37873_ = _e3938;
            if (_e590.z > 0f) {
                let _e3943 = textureSampleGrad(global_30, global_5, _e580, _e578.xy, _e578.zw);
                phi_37873_ = (_e3938 + (_e3943 * _e590.z));
            }
            let _e3947 = phi_37873_;
            phi_37874_ = _e3947;
        } else {
            let _e3948 = textureSample(global_30, global_5, _e436);
            phi_37874_ = _e3948;
        }
        let _e3950 = phi_37874_;
        let _e3953 = global_8.member_4[0u];
        let _e3956 = clamp((_e3953 * _e3950.z), 0f, 1f);
        let _e3959 = global_8.member_4[1u];
        let _e3962 = clamp((_e3959 * _e3950.y), 0.045f, 1f);
        phi_38074_ = _e3956;
        phi_38073_ = _e3962;
        if (_e1031 > 0f) {
            phi_38074_ = mix(_e3956, _e1029.y, _e1031);
            phi_38073_ = mix(_e3962, max(_e1029.x, 0.045f), _e1031);
        }
        let _e3970 = phi_38074_;
        let _e3972 = phi_38073_;
        let _e3975 = global_23.member_1[2u];
        if (_e3975 > 0.5f) {
            let _e3978 = ((_e422 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e3979 = length(_e3978);
            let _e3982 = global_23.member_4[3u];
            let _e3985 = global_23.member_5[3u];
            let _e3986 = (_e3979 > 1f);
            if _e3986 {
                phi_38730_ = (_e3978 / vec2(_e3979));
            } else {
                phi_38730_ = _e3978;
            }
            let _e3990 = phi_38730_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e3994 = asin(min(length(_e3990), 1f));
                    let _e3996 = asin(clamp(_e3982, 0.05f, 0.95f));
                    let _e3998 = min((_e3994 / _e3996), 1f);
                    let _e4000 = (1f - (_e3998 * _e3998));
                    let _e4006 = atan2(_e3990.y, (_e3990.x + 0.000000001f));
                    let _e4007 = sin(_e3994);
                    let _e4008 = cos(_e4006);
                    let _e4010 = sin(_e4006);
                    let _e4012 = cos(_e3994);
                    let _e4013 = vec3<f32>((_e4007 * _e4008), (_e4007 * _e4010), _e4012);
                    let _e4014 = (1f + ((0.08f * _e4000) * _e4000));
                    let _e4015 = (_e4013 * _e4014);
                    local_68 = _e4015;
                    local_69 = _e4015;
                    local_70 = _e4015;
                    local_71 = _e4015;
                    if (_e3994 >= _e3996) {
                        phi_38731_ = _e4013;
                        break;
                    }
                    phi_38731_ = normalize((_e4013 + ((vec3<f32>((_e4012 * _e4008), (_e4012 * _e4010), -(_e4007)) * (((0.32f * _e3998) * _e4000) / _e3996)) / vec3(_e4014))));
                    break;
                }
            }
            let _e4030 = phi_38731_;
            phi_38732_ = _e4030;
            if _e3986 {
                phi_38732_ = vec3<f32>(_e4030.x, _e4030.y, -(_e4030.z));
            }
            let _e4037 = phi_38732_;
            let _e4038 = global_10;
            let _e4039 = _e4038.xyz;
            if (dot(_e4039, _e4039) < 0.000000000001f) {
                let _e4044 = normalize((cross(_e1420, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_38737_ = _e1420;
                phi_38736_ = _e4044;
                phi_38735_ = cross(_e4044, _e1420);
            } else {
                let _e4046 = normalize(_e4039);
                let _e4049 = (_e1420 - (_e4046 * _e4037.x));
                let _e4050 = length(_e4049);
                let _e4051 = _e4037.yz;
                let _e4055 = (_e4051 / vec2(max(length(_e4051), 0.000001f)));
                if (_e4050 > 0.000001f) {
                    phi_38733_ = (_e4049 / vec3(_e4050));
                } else {
                    phi_38733_ = _e1420;
                }
                let _e4060 = phi_38733_;
                let _e4061 = cross(_e4046, _e4060);
                phi_38737_ = ((_e4060 * _e4055.y) + (_e4061 * _e4055.x));
                phi_38736_ = ((_e4060 * _e4055.x) - (_e4061 * _e4055.y));
                phi_38735_ = _e4046;
            }
            let _e4071 = phi_38737_;
            let _e4073 = phi_38736_;
            let _e4075 = phi_38735_;
            let _e4082 = global_23.member_6[2u];
            let _e4083 = (1.08f - _e4082);
            let _e4084 = (_e3979 < 1f);
            phi_13807_ = _e4084;
            if _e4084 {
                let _e4086 = local_68;
                phi_13807_ = (_e4086.z > _e4083);
            }
            let _e4090 = phi_13807_;
            if _e4090 {
                let _e4092 = refract(-(vec3<f32>(dot(_e1415, _e4075), dot(_e1415, _e4073), dot(_e1415, _e4071))), _e4037, 0.74850297f);
                phi_38741_ = _e3978;
                if (_e4092.z < -0.001f) {
                    let _e4096 = local_69;
                    let _e4102 = local_71;
                    phi_38741_ = (_e4096.xy + (_e4092.xy * ((_e4083 - _e4102.z) / _e4092.z)));
                }
                let _e4109 = phi_38741_;
                let _e4112 = length(_e4109);
                let _e4113 = smoothstep((_e3982 - 0.035f), (_e3982 + 0.015f), _e4112);
                let _e4115 = global_23.member_4;
                let _e4116 = _e4115.xyz;
                let _e4117 = (_e4112 / _e3982);
                let _e4121 = atan2(_e4109.y, (_e4109.x + 0.000000001f));
                let _e4124 = vec2<f32>(cos(_e4121), sin(_e4121));
                let _e4125 = (_e4124 * 26f);
                let _e4129 = vec3<f32>(_e4125.x, _e4125.y, (_e4117 * 2.2f));
                let _e4130 = floor(_e4129);
                let _e4131 = (_e4129 - _e4130);
                let _e4135 = ((_e4131 * _e4131) * (vec3<f32>(3f, 3f, 3f) - (_e4131 * 2f)));
                let _e4137 = bitcast<vec3<u32>>(vec3<i32>(_e4130));
                let _e4146 = ((((_e4137.x * 1597334677u) ^ (_e4137.y * 3812015801u)) ^ (_e4137.z * 2798796415u)) * 1597334677u);
                let _e4155 = bitcast<vec3<u32>>(vec3<i32>((_e4130 + vec3<f32>(1f, 0f, 0f))));
                let _e4164 = ((((_e4155.x * 1597334677u) ^ (_e4155.y * 3812015801u)) ^ (_e4155.z * 2798796415u)) * 1597334677u);
                let _e4175 = bitcast<vec3<u32>>(vec3<i32>((_e4130 + vec3<f32>(0f, 1f, 0f))));
                let _e4184 = ((((_e4175.x * 1597334677u) ^ (_e4175.y * 3812015801u)) ^ (_e4175.z * 2798796415u)) * 1597334677u);
                let _e4193 = bitcast<vec3<u32>>(vec3<i32>((_e4130 + vec3<f32>(1f, 1f, 0f))));
                let _e4202 = ((((_e4193.x * 1597334677u) ^ (_e4193.y * 3812015801u)) ^ (_e4193.z * 2798796415u)) * 1597334677u);
                let _e4214 = bitcast<vec3<u32>>(vec3<i32>((_e4130 + vec3<f32>(0f, 0f, 1f))));
                let _e4223 = ((((_e4214.x * 1597334677u) ^ (_e4214.y * 3812015801u)) ^ (_e4214.z * 2798796415u)) * 1597334677u);
                let _e4232 = bitcast<vec3<u32>>(vec3<i32>((_e4130 + vec3<f32>(1f, 0f, 1f))));
                let _e4241 = ((((_e4232.x * 1597334677u) ^ (_e4232.y * 3812015801u)) ^ (_e4232.z * 2798796415u)) * 1597334677u);
                let _e4251 = bitcast<vec3<u32>>(vec3<i32>((_e4130 + vec3<f32>(0f, 1f, 1f))));
                let _e4260 = ((((_e4251.x * 1597334677u) ^ (_e4251.y * 3812015801u)) ^ (_e4251.z * 2798796415u)) * 1597334677u);
                let _e4269 = bitcast<vec3<u32>>(vec3<i32>((_e4130 + vec3<f32>(1f, 1f, 1f))));
                let _e4278 = ((((_e4269.x * 1597334677u) ^ (_e4269.y * 3812015801u)) ^ (_e4269.z * 2798796415u)) * 1597334677u);
                let _e4290 = (_e4124 * 61f);
                let _e4295 = vec3<f32>(_e4290.x, _e4290.y, ((_e4117 * 4f) + 7f));
                let _e4296 = floor(_e4295);
                let _e4297 = (_e4295 - _e4296);
                let _e4301 = ((_e4297 * _e4297) * (vec3<f32>(3f, 3f, 3f) - (_e4297 * 2f)));
                let _e4303 = bitcast<vec3<u32>>(vec3<i32>(_e4296));
                let _e4312 = ((((_e4303.x * 1597334677u) ^ (_e4303.y * 3812015801u)) ^ (_e4303.z * 2798796415u)) * 1597334677u);
                let _e4321 = bitcast<vec3<u32>>(vec3<i32>((_e4296 + vec3<f32>(1f, 0f, 0f))));
                let _e4330 = ((((_e4321.x * 1597334677u) ^ (_e4321.y * 3812015801u)) ^ (_e4321.z * 2798796415u)) * 1597334677u);
                let _e4341 = bitcast<vec3<u32>>(vec3<i32>((_e4296 + vec3<f32>(0f, 1f, 0f))));
                let _e4350 = ((((_e4341.x * 1597334677u) ^ (_e4341.y * 3812015801u)) ^ (_e4341.z * 2798796415u)) * 1597334677u);
                let _e4359 = bitcast<vec3<u32>>(vec3<i32>((_e4296 + vec3<f32>(1f, 1f, 0f))));
                let _e4368 = ((((_e4359.x * 1597334677u) ^ (_e4359.y * 3812015801u)) ^ (_e4359.z * 2798796415u)) * 1597334677u);
                let _e4380 = bitcast<vec3<u32>>(vec3<i32>((_e4296 + vec3<f32>(0f, 0f, 1f))));
                let _e4389 = ((((_e4380.x * 1597334677u) ^ (_e4380.y * 3812015801u)) ^ (_e4380.z * 2798796415u)) * 1597334677u);
                let _e4398 = bitcast<vec3<u32>>(vec3<i32>((_e4296 + vec3<f32>(1f, 0f, 1f))));
                let _e4407 = ((((_e4398.x * 1597334677u) ^ (_e4398.y * 3812015801u)) ^ (_e4398.z * 2798796415u)) * 1597334677u);
                let _e4417 = bitcast<vec3<u32>>(vec3<i32>((_e4296 + vec3<f32>(0f, 1f, 1f))));
                let _e4426 = ((((_e4417.x * 1597334677u) ^ (_e4417.y * 3812015801u)) ^ (_e4417.z * 2798796415u)) * 1597334677u);
                let _e4435 = bitcast<vec3<u32>>(vec3<i32>((_e4296 + vec3<f32>(1f, 1f, 1f))));
                let _e4444 = ((((_e4435.x * 1597334677u) ^ (_e4435.y * 3812015801u)) ^ (_e4435.z * 2798796415u)) * 1597334677u);
                let _e4457 = (_e4124 * 9f);
                let _e4462 = vec3<f32>(_e4457.x, _e4457.y, ((_e4117 * 7f) + 3f));
                let _e4463 = floor(_e4462);
                let _e4464 = (_e4462 - _e4463);
                let _e4468 = ((_e4464 * _e4464) * (vec3<f32>(3f, 3f, 3f) - (_e4464 * 2f)));
                let _e4470 = bitcast<vec3<u32>>(vec3<i32>(_e4463));
                let _e4479 = ((((_e4470.x * 1597334677u) ^ (_e4470.y * 3812015801u)) ^ (_e4470.z * 2798796415u)) * 1597334677u);
                let _e4488 = bitcast<vec3<u32>>(vec3<i32>((_e4463 + vec3<f32>(1f, 0f, 0f))));
                let _e4497 = ((((_e4488.x * 1597334677u) ^ (_e4488.y * 3812015801u)) ^ (_e4488.z * 2798796415u)) * 1597334677u);
                let _e4508 = bitcast<vec3<u32>>(vec3<i32>((_e4463 + vec3<f32>(0f, 1f, 0f))));
                let _e4517 = ((((_e4508.x * 1597334677u) ^ (_e4508.y * 3812015801u)) ^ (_e4508.z * 2798796415u)) * 1597334677u);
                let _e4526 = bitcast<vec3<u32>>(vec3<i32>((_e4463 + vec3<f32>(1f, 1f, 0f))));
                let _e4535 = ((((_e4526.x * 1597334677u) ^ (_e4526.y * 3812015801u)) ^ (_e4526.z * 2798796415u)) * 1597334677u);
                let _e4547 = bitcast<vec3<u32>>(vec3<i32>((_e4463 + vec3<f32>(0f, 0f, 1f))));
                let _e4556 = ((((_e4547.x * 1597334677u) ^ (_e4547.y * 3812015801u)) ^ (_e4547.z * 2798796415u)) * 1597334677u);
                let _e4565 = bitcast<vec3<u32>>(vec3<i32>((_e4463 + vec3<f32>(1f, 0f, 1f))));
                let _e4574 = ((((_e4565.x * 1597334677u) ^ (_e4565.y * 3812015801u)) ^ (_e4565.z * 2798796415u)) * 1597334677u);
                let _e4584 = bitcast<vec3<u32>>(vec3<i32>((_e4463 + vec3<f32>(0f, 1f, 1f))));
                let _e4593 = ((((_e4584.x * 1597334677u) ^ (_e4584.y * 3812015801u)) ^ (_e4584.z * 2798796415u)) * 1597334677u);
                let _e4602 = bitcast<vec3<u32>>(vec3<i32>((_e4463 + vec3<f32>(1f, 1f, 1f))));
                let _e4611 = ((((_e4602.x * 1597334677u) ^ (_e4602.y * 3812015801u)) ^ (_e4602.z * 2798796415u)) * 1597334677u);
                let _e4641 = global_23.member_6[0u];
                let _e4653 = global_23.member_5;
                let _e4661 = (_e3978 / vec2(max(_e3979, 0.0001f)));
                let _e4662 = (_e4661 * 6f);
                let _e4667 = vec3<f32>(_e4662.x, _e4662.y, ((_e3979 * 2.2f) + 1.7f));
                let _e4668 = floor(_e4667);
                let _e4669 = (_e4667 - _e4668);
                let _e4673 = ((_e4669 * _e4669) * (vec3<f32>(3f, 3f, 3f) - (_e4669 * 2f)));
                let _e4675 = bitcast<vec3<u32>>(vec3<i32>(_e4668));
                let _e4684 = ((((_e4675.x * 1597334677u) ^ (_e4675.y * 3812015801u)) ^ (_e4675.z * 2798796415u)) * 1597334677u);
                let _e4693 = bitcast<vec3<u32>>(vec3<i32>((_e4668 + vec3<f32>(1f, 0f, 0f))));
                let _e4702 = ((((_e4693.x * 1597334677u) ^ (_e4693.y * 3812015801u)) ^ (_e4693.z * 2798796415u)) * 1597334677u);
                let _e4713 = bitcast<vec3<u32>>(vec3<i32>((_e4668 + vec3<f32>(0f, 1f, 0f))));
                let _e4722 = ((((_e4713.x * 1597334677u) ^ (_e4713.y * 3812015801u)) ^ (_e4713.z * 2798796415u)) * 1597334677u);
                let _e4731 = bitcast<vec3<u32>>(vec3<i32>((_e4668 + vec3<f32>(1f, 1f, 0f))));
                let _e4740 = ((((_e4731.x * 1597334677u) ^ (_e4731.y * 3812015801u)) ^ (_e4731.z * 2798796415u)) * 1597334677u);
                let _e4752 = bitcast<vec3<u32>>(vec3<i32>((_e4668 + vec3<f32>(0f, 0f, 1f))));
                let _e4761 = ((((_e4752.x * 1597334677u) ^ (_e4752.y * 3812015801u)) ^ (_e4752.z * 2798796415u)) * 1597334677u);
                let _e4770 = bitcast<vec3<u32>>(vec3<i32>((_e4668 + vec3<f32>(1f, 0f, 1f))));
                let _e4779 = ((((_e4770.x * 1597334677u) ^ (_e4770.y * 3812015801u)) ^ (_e4770.z * 2798796415u)) * 1597334677u);
                let _e4789 = bitcast<vec3<u32>>(vec3<i32>((_e4668 + vec3<f32>(0f, 1f, 1f))));
                let _e4798 = ((((_e4789.x * 1597334677u) ^ (_e4789.y * 3812015801u)) ^ (_e4789.z * 2798796415u)) * 1597334677u);
                let _e4807 = bitcast<vec3<u32>>(vec3<i32>((_e4668 + vec3<f32>(1f, 1f, 1f))));
                let _e4816 = ((((_e4807.x * 1597334677u) ^ (_e4807.y * 3812015801u)) ^ (_e4807.z * 2798796415u)) * 1597334677u);
                let _e4827 = (_e4661 * 15f);
                let _e4832 = vec3<f32>(_e4827.x, _e4827.y, ((_e3979 * 5f) + 9.3f));
                let _e4833 = floor(_e4832);
                let _e4834 = (_e4832 - _e4833);
                let _e4838 = ((_e4834 * _e4834) * (vec3<f32>(3f, 3f, 3f) - (_e4834 * 2f)));
                let _e4840 = bitcast<vec3<u32>>(vec3<i32>(_e4833));
                let _e4849 = ((((_e4840.x * 1597334677u) ^ (_e4840.y * 3812015801u)) ^ (_e4840.z * 2798796415u)) * 1597334677u);
                let _e4858 = bitcast<vec3<u32>>(vec3<i32>((_e4833 + vec3<f32>(1f, 0f, 0f))));
                let _e4867 = ((((_e4858.x * 1597334677u) ^ (_e4858.y * 3812015801u)) ^ (_e4858.z * 2798796415u)) * 1597334677u);
                let _e4878 = bitcast<vec3<u32>>(vec3<i32>((_e4833 + vec3<f32>(0f, 1f, 0f))));
                let _e4887 = ((((_e4878.x * 1597334677u) ^ (_e4878.y * 3812015801u)) ^ (_e4878.z * 2798796415u)) * 1597334677u);
                let _e4896 = bitcast<vec3<u32>>(vec3<i32>((_e4833 + vec3<f32>(1f, 1f, 0f))));
                let _e4905 = ((((_e4896.x * 1597334677u) ^ (_e4896.y * 3812015801u)) ^ (_e4896.z * 2798796415u)) * 1597334677u);
                let _e4917 = bitcast<vec3<u32>>(vec3<i32>((_e4833 + vec3<f32>(0f, 0f, 1f))));
                let _e4926 = ((((_e4917.x * 1597334677u) ^ (_e4917.y * 3812015801u)) ^ (_e4917.z * 2798796415u)) * 1597334677u);
                let _e4935 = bitcast<vec3<u32>>(vec3<i32>((_e4833 + vec3<f32>(1f, 0f, 1f))));
                let _e4944 = ((((_e4935.x * 1597334677u) ^ (_e4935.y * 3812015801u)) ^ (_e4935.z * 2798796415u)) * 1597334677u);
                let _e4954 = bitcast<vec3<u32>>(vec3<i32>((_e4833 + vec3<f32>(0f, 1f, 1f))));
                let _e4963 = ((((_e4954.x * 1597334677u) ^ (_e4954.y * 3812015801u)) ^ (_e4954.z * 2798796415u)) * 1597334677u);
                let _e4972 = bitcast<vec3<u32>>(vec3<i32>((_e4833 + vec3<f32>(1f, 1f, 1f))));
                let _e4981 = ((((_e4972.x * 1597334677u) ^ (_e4972.y * 3812015801u)) ^ (_e4972.z * 2798796415u)) * 1597334677u);
                let _e5011 = global_23.member_6[1u];
                phi_38748_ = _e4113;
                phi_38746_ = (1f - _e4113);
                phi_38742_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e4116 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e4146 ^ (_e4146 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4164 ^ (_e4164 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4135.x), mix((f32(((_e4184 ^ (_e4184 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4202 ^ (_e4202 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4135.x), _e4135.y), mix(mix((f32(((_e4223 ^ (_e4223 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4241 ^ (_e4241 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4135.x), mix((f32(((_e4260 ^ (_e4260 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4278 ^ (_e4278 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4135.x), _e4135.y), _e4135.z) * 0.65f) + (mix(mix(mix((f32(((_e4312 ^ (_e4312 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4330 ^ (_e4330 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4301.x), mix((f32(((_e4350 ^ (_e4350 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4368 ^ (_e4368 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4301.x), _e4301.y), mix(mix((f32(((_e4389 ^ (_e4389 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4407 ^ (_e4407 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4301.x), mix((f32(((_e4426 ^ (_e4426 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4444 ^ (_e4444 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4301.x), _e4301.y), _e4301.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e4479 ^ (_e4479 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4497 ^ (_e4497 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4468.x), mix((f32(((_e4517 ^ (_e4517 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4535 ^ (_e4535 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4468.x), _e4468.y), mix(mix((f32(((_e4556 ^ (_e4556 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4574 ^ (_e4574 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4468.x), mix((f32(((_e4593 ^ (_e4593 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4611 ^ (_e4611 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4468.x), _e4468.y), _e4468.z)))), ((_e4116 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e4117 - (_e3985 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e4641 * 0.85f) * smoothstep(0.72f, 1f, _e4117)))), vec3(smoothstep((_e3985 - 0.025f), (_e3985 + 0.025f), _e4117))), (mix((_e4653.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e3979)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e4684 ^ (_e4684 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4702 ^ (_e4702 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4673.x), mix((f32(((_e4722 ^ (_e4722 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4740 ^ (_e4740 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4673.x), _e4673.y), mix(mix((f32(((_e4761 ^ (_e4761 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4779 ^ (_e4779 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4673.x), mix((f32(((_e4798 ^ (_e4798 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4816 ^ (_e4816 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4673.x), _e4673.y), _e4673.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e4849 ^ (_e4849 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4867 ^ (_e4867 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4838.x), mix((f32(((_e4887 ^ (_e4887 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4905 ^ (_e4905 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4838.x), _e4838.y), mix(mix((f32(((_e4926 ^ (_e4926 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4944 ^ (_e4944 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4838.x), mix((f32(((_e4963 ^ (_e4963 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4981 ^ (_e4981 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4838.x), _e4838.y), _e4838.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e3979))) * smoothstep((_e3982 + 0.08f), 0.95f, _e3979)) * _e5011) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e4641))), vec3(_e4113));
            } else {
                let _e5024 = global_23.member_5;
                let _e5032 = (_e3978 / vec2(max(_e3979, 0.0001f)));
                let _e5033 = (_e5032 * 6f);
                let _e5038 = vec3<f32>(_e5033.x, _e5033.y, ((_e3979 * 2.2f) + 1.7f));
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
                let _e5203 = vec3<f32>(_e5198.x, _e5198.y, ((_e3979 * 5f) + 9.3f));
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
                let _e5390 = global_23.member_6[0u];
                phi_38748_ = 1f;
                phi_38746_ = 0f;
                phi_38742_ = (mix((_e5024.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e3979)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e5055 ^ (_e5055 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5073 ^ (_e5073 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5044.x), mix((f32(((_e5093 ^ (_e5093 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5111 ^ (_e5111 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5044.x), _e5044.y), mix(mix((f32(((_e5132 ^ (_e5132 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5150 ^ (_e5150 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5044.x), mix((f32(((_e5169 ^ (_e5169 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5187 ^ (_e5187 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5044.x), _e5044.y), _e5044.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e5220 ^ (_e5220 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5238 ^ (_e5238 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5209.x), mix((f32(((_e5258 ^ (_e5258 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5276 ^ (_e5276 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5209.x), _e5209.y), mix(mix((f32(((_e5297 ^ (_e5297 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5315 ^ (_e5315 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5209.x), mix((f32(((_e5334 ^ (_e5334 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5352 ^ (_e5352 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5209.x), _e5209.y), _e5209.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e3979))) * smoothstep((_e3982 + 0.08f), 0.95f, _e3979)) * _e5382) * 1.4f), 0f, 0.8f))) * (1f - ((_e5390 * 0.35f) * (1f - smoothstep(_e3982, (_e3982 + 0.07f), _e3979)))));
            }
            let _e5399 = phi_38748_;
            let _e5401 = phi_38746_;
            let _e5403 = phi_38742_;
            let _e5420 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e3978.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e3978.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e3978.y))))), 0.2f, _e3986);
            let _e5421 = mix(1f, _e5420, 0.6f);
            let _e5422 = dot(_e1420, _e1409);
            let _e5439 = mix(_e1420, _e4071, vec3(_e5401));
            let _e5441 = reflect(-(_e1415), _e1420);
            let _e5444 = global.member_29[0u];
            let _e5445 = (_e5444 > 0.5f);
            if _e5445 {
                let _e5447 = global.member_29;
                let _e5454 = ((_e5447.z * _e5439.x) - (_e5447.w * _e5439.z));
                let _e5458 = ((_e5447.w * _e5439.x) + (_e5447.z * _e5439.z));
                let _e5462 = (1.092548f * _e5454);
                local_36 = array<f32, 9>(0.282095f, (0.488603f * _e5439.y), (0.488603f * _e5458), (0.488603f * _e5454), (_e5462 * _e5439.y), ((1.092548f * _e5439.y) * _e5458), (0.315392f * (((3f * _e5458) * _e5458) - 1f)), (_e5462 * _e5458), (0.546274f * ((_e5454 * _e5454) - (_e5439.y * _e5439.y))));
                phi_38751_ = vec3<f32>(0f, 0f, 0f);
                phi_38750_ = 0i;
                loop {
                    let _e5477 = phi_38751_;
                    let _e5479 = phi_38750_;
                    local_72 = _e5477;
                    if (_e5479 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5483 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e5479, 0i)), 0i);
                        let _e5486 = local_36[_e5479];
                        phi_38751_ = (_e5477 + (_e5483.xyz * _e5486));
                        phi_38750_ = (_e5479 + 1i);
                    }
                }
                let _e5491 = local_72;
                let _e5495 = global.member_29[1u];
                let _e5513 = vec2<f32>(((atan2(((_e5447.z * _e5441.x) - (_e5447.w * _e5441.z)), -(((_e5447.w * _e5441.x) + (_e5447.z * _e5441.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5441.y, -1f, 1f)) * 0.31830987f));
                let _e5515 = ((_e5513 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e5516 = floor(_e5515);
                let _e5517 = (_e5515 - _e5516);
                let _e5519 = i32(_e5516.x);
                let _e5521 = i32(_e5516.y);
                phi_38752_ = _e5519;
                if (_e5519 < 0i) {
                    phi_38752_ = (_e5519 + 512i);
                }
                let _e5525 = phi_38752_;
                phi_38753_ = _e5525;
                if (_e5525 >= 512i) {
                    phi_38753_ = (_e5525 - 512i);
                }
                let _e5529 = phi_38753_;
                let _e5530 = (_e5529 + 1i);
                let _e5532 = select(_e5530, 0i, (_e5530 == 512i));
                let _e5534 = min((_e5521 + 1i), 255i);
                let _e5535 = max(_e5521, 0i);
                let _e5537 = textureLoad(global_4, vec2<i32>(_e5529, _e5535), 0i);
                let _e5540 = textureLoad(global_4, vec2<i32>(_e5532, _e5535), 0i);
                let _e5543 = textureLoad(global_4, vec2<i32>(_e5529, _e5534), 0i);
                let _e5546 = textureLoad(global_4, vec2<i32>(_e5532, _e5534), 0i);
                let _e5549 = vec3(_e5517.x);
                let _e5556 = ((_e5513 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e5557 = floor(_e5556);
                let _e5558 = (_e5556 - _e5557);
                let _e5560 = i32(_e5557.x);
                let _e5562 = i32(_e5557.y);
                phi_38759_ = _e5560;
                if (_e5560 < 0i) {
                    phi_38759_ = (_e5560 + 256i);
                }
                let _e5566 = phi_38759_;
                phi_38760_ = _e5566;
                if (_e5566 >= 256i) {
                    phi_38760_ = (_e5566 - 256i);
                }
                let _e5570 = phi_38760_;
                let _e5571 = (_e5570 + 1i);
                let _e5573 = select(_e5571, 0i, (_e5571 == 256i));
                let _e5575 = min((_e5562 + 1i), 127i);
                let _e5576 = max(_e5562, 0i);
                let _e5579 = textureLoad(global_4, (vec2<i32>(0i, 256i) + vec2<i32>(_e5570, _e5576)), 0i);
                let _e5583 = textureLoad(global_4, (vec2<i32>(0i, 256i) + vec2<i32>(_e5573, _e5576)), 0i);
                let _e5587 = textureLoad(global_4, (vec2<i32>(0i, 256i) + vec2<i32>(_e5570, _e5575)), 0i);
                let _e5591 = textureLoad(global_4, (vec2<i32>(0i, 256i) + vec2<i32>(_e5573, _e5575)), 0i);
                let _e5594 = vec3(_e5558.x);
                phi_38776_ = (mix(mix(mix(_e5537.xyz, _e5540.xyz, _e5549), mix(_e5543.xyz, _e5546.xyz, _e5549), vec3(_e5517.y)), mix(mix(_e5579.xyz, _e5583.xyz, _e5594), mix(_e5587.xyz, _e5591.xyz, _e5594), vec3(_e5558.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e5495);
                phi_38766_ = (max(_e5491, vec3<f32>(0f, 0f, 0f)) * _e5495);
            } else {
                let _e5603 = global.member_9;
                let _e5604 = _e5603.xyz;
                let _e5606 = global.member_8;
                let _e5607 = _e5606.xyz;
                let _e5615 = global.member_8[3u];
                let _e5616 = (mix(_e5604, _e5607, vec3(((_e5439.y * 0.5f) + 0.5f))) * _e5615);
                phi_38776_ = mix((mix(_e5604, _e5607, vec3(((_e5441.y * 0.5f) + 0.5f))) * _e5615), _e5616, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_38766_ = _e5616;
            }
            let _e5625 = phi_38776_;
            let _e5627 = phi_38766_;
            let _e5630 = global.member_34[1u];
            phi_38867_ = _e5627;
            if (_e5630 > 0.5f) {
                let _e5635 = global.member_34[0u];
                phi_38774_ = _e5627;
                phi_38773_ = 0i;
                loop {
                    let _e5638 = phi_38774_;
                    let _e5640 = phi_38773_;
                    local_108 = _e5638;
                    if (_e5640 < i32(_e5630)) {
                        let _e5643 = (8i * (i32(_e5635) + _e5640));
                        let _e5647 = global_3.member[(_e5643 + 3i)];
                        let _e5648 = bitcast<vec4<f32>>(_e5647);
                        let _e5651 = global_3.member[_e5643];
                        let _e5652 = bitcast<vec4<f32>>(_e5651);
                        let _e5656 = global_3.member[(_e5643 + 1i)];
                        let _e5657 = bitcast<vec4<f32>>(_e5656);
                        let _e5661 = global_3.member[(_e5643 + 2i)];
                        let _e5662 = bitcast<vec4<f32>>(_e5661);
                        let _e5663 = _e5652.xyz;
                        let _e5667 = _e5657.xyz;
                        let _e5671 = _e5662.xyz;
                        let _e5675 = vec3<f32>((dot(_e5663, _e1413) + _e5652.w), (dot(_e5667, _e1413) + _e5657.w), (dot(_e5671, _e1413) + _e5662.w));
                        let _e5676 = _e5648.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5680 = (_e5676 - abs(_e5675));
                                let _e5685 = min(_e5680.x, min(_e5680.y, _e5680.z));
                                if (_e5685 <= 0f) {
                                    phi_39058_ = 0f;
                                    break;
                                }
                                if (_e5648.w <= 0f) {
                                    phi_39058_ = 1f;
                                    break;
                                }
                                let _e5689 = min((_e5685 / _e5648.w), 1f);
                                phi_39058_ = ((_e5689 * _e5689) * (3f - (2f * _e5689)));
                                break;
                            }
                        }
                        let _e5695 = phi_39058_;
                        if (_e5695 <= 0f) {
                            phi_40183_ = _e5638;
                            continue;
                        }
                        let _e5700 = global_3.member[(_e5643 + 4i)];
                        let _e5702 = bitcast<vec4<f32>>(_e5700).xyz;
                        let _e5706 = global_3.member[(_e5643 + 5i)];
                        let _e5707 = bitcast<vec4<f32>>(_e5706);
                        let _e5712 = global_3.member[(_e5643 + 6i)][0u];
                        let _e5713 = bitcast<i32>(_e5712);
                        let _e5714 = dot(_e5663, _e5439);
                        let _e5715 = dot(_e5667, _e5439);
                        let _e5716 = dot(_e5671, _e5439);
                        let _e5717 = vec3<f32>(_e5714, _e5715, _e5716);
                        let _e5723 = ((_e1413 + (_e5439 * _e5707.x)) + (_e1415 * _e5707.y));
                        let _e5738 = clamp(((((vec3<f32>((dot(_e5663, _e5723) + _e5652.w), (dot(_e5667, _e5723) + _e5657.w), (dot(_e5671, _e5723) + _e5662.w)) + _e5676) / max((_e5676 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e5702) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e5702 - vec3<f32>(1f, 1f, 1f)));
                        let _e5739 = vec3<i32>(_e5702);
                        let _e5743 = min(vec3<i32>(_e5738), max((_e5739 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e5745 = (_e5738 - vec3<f32>(_e5743));
                        let _e5746 = (0.488603f * _e5715);
                        let _e5747 = (0.488603f * _e5716);
                        let _e5748 = (0.488603f * _e5714);
                        let _e5749 = (1.092548f * _e5714);
                        let _e5750 = (_e5749 * _e5715);
                        let _e5752 = ((1.092548f * _e5715) * _e5716);
                        let _e5756 = (0.315392f * (((3f * _e5716) * _e5716) - 1f));
                        let _e5757 = (_e5749 * _e5716);
                        let _e5761 = (0.546274f * ((_e5714 * _e5714) - (_e5715 * _e5715)));
                        let _e5762 = (_e5739 - vec3<i32>(1i, 1i, 1i));
                        let _e5763 = min(_e5743, _e5762);
                        let _e5774 = (_e5713 + ((_e5763.x + (_e5739.x * (_e5763.y + (_e5739.y * _e5763.z)))) * 4i));
                        let _e5775 = (vec3<f32>(1f, 1f, 1f) - _e5745);
                        let _e5782 = ((((((vec3<f32>(_e5763) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5702) * _e5676) * 2f) - _e5676) - _e5675);
                        let _e5788 = (dot((_e5782 * inverseSqrt(max(dot(_e5782, _e5782), 0.0000000001f))), _e5717) + 1f);
                        let _e5791 = (_e5775.x * _e5775.y);
                        let _e5798 = (_e5774 + 3i);
                        let _e5802 = global_3.member[_e5798][1u];
                        let _e5807 = (((_e5791 * _e5775.z) * ((0.25f * (_e5788 * _e5788)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5802).y > 0.5f)));
                        let _e5810 = global_3.member[_e5774];
                        let _e5814 = global_3.member[(_e5774 + 1i)];
                        let _e5818 = global_3.member[(_e5774 + 2i)];
                        let _e5821 = global_3.member[_e5798];
                        let _e5823 = unpack2x16float(_e5810.x);
                        let _e5825 = unpack2x16float(_e5810.y);
                        let _e5827 = unpack2x16float(_e5810.z);
                        let _e5829 = unpack2x16float(_e5810.w);
                        let _e5831 = unpack2x16float(_e5814.x);
                        let _e5833 = unpack2x16float(_e5814.y);
                        let _e5835 = unpack2x16float(_e5814.z);
                        let _e5837 = unpack2x16float(_e5814.w);
                        let _e5839 = unpack2x16float(_e5818.x);
                        let _e5841 = unpack2x16float(_e5818.y);
                        let _e5843 = unpack2x16float(_e5818.z);
                        let _e5845 = unpack2x16float(_e5818.w);
                        let _e5847 = unpack2x16float(_e5821.x);
                        let _e5903 = ((((((((((vec3<f32>(_e5823.x, _e5823.y, _e5825.x) * 0.282095f) + (vec3<f32>(_e5825.y, _e5827.x, _e5827.y) * _e5746)) + (vec3<f32>(_e5829.x, _e5829.y, _e5831.x) * _e5747)) + (vec3<f32>(_e5831.y, _e5833.x, _e5833.y) * _e5748)) + (vec3<f32>(_e5835.x, _e5835.y, _e5837.x) * _e5750)) + (vec3<f32>(_e5837.y, _e5839.x, _e5839.y) * _e5752)) + (vec3<f32>(_e5841.x, _e5841.y, _e5843.x) * _e5756)) + (vec3<f32>(_e5843.y, _e5845.x, _e5845.y) * _e5757)) + (vec3<f32>(_e5847.x, _e5847.y, unpack2x16float(_e5821.y).x) * _e5761)) * _e5807);
                        let _e5909 = min((_e5743 + vec3<i32>(1i, 0i, 0i)), _e5762);
                        let _e5918 = (_e5713 + ((_e5909.x + (_e5739.x * (_e5909.y + (_e5739.y * _e5909.z)))) * 4i));
                        let _e5925 = ((((((vec3<f32>(_e5909) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5702) * _e5676) * 2f) - _e5676) - _e5675);
                        let _e5931 = (dot((_e5925 * inverseSqrt(max(dot(_e5925, _e5925), 0.0000000001f))), _e5717) + 1f);
                        let _e5933 = (_e5745.x * _e5775.y);
                        let _e5939 = (_e5918 + 3i);
                        let _e5943 = global_3.member[_e5939][1u];
                        let _e5948 = (((_e5933 * _e5775.z) * ((0.25f * (_e5931 * _e5931)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5943).y > 0.5f)));
                        let _e5951 = global_3.member[_e5918];
                        let _e5955 = global_3.member[(_e5918 + 1i)];
                        let _e5959 = global_3.member[(_e5918 + 2i)];
                        let _e5962 = global_3.member[_e5939];
                        let _e5964 = unpack2x16float(_e5951.x);
                        let _e5966 = unpack2x16float(_e5951.y);
                        let _e5968 = unpack2x16float(_e5951.z);
                        let _e5970 = unpack2x16float(_e5951.w);
                        let _e5972 = unpack2x16float(_e5955.x);
                        let _e5974 = unpack2x16float(_e5955.y);
                        let _e5976 = unpack2x16float(_e5955.z);
                        let _e5978 = unpack2x16float(_e5955.w);
                        let _e5980 = unpack2x16float(_e5959.x);
                        let _e5982 = unpack2x16float(_e5959.y);
                        let _e5984 = unpack2x16float(_e5959.z);
                        let _e5986 = unpack2x16float(_e5959.w);
                        let _e5988 = unpack2x16float(_e5962.x);
                        let _e6044 = ((((((((((vec3<f32>(_e5964.x, _e5964.y, _e5966.x) * 0.282095f) + (vec3<f32>(_e5966.y, _e5968.x, _e5968.y) * _e5746)) + (vec3<f32>(_e5970.x, _e5970.y, _e5972.x) * _e5747)) + (vec3<f32>(_e5972.y, _e5974.x, _e5974.y) * _e5748)) + (vec3<f32>(_e5976.x, _e5976.y, _e5978.x) * _e5750)) + (vec3<f32>(_e5978.y, _e5980.x, _e5980.y) * _e5752)) + (vec3<f32>(_e5982.x, _e5982.y, _e5984.x) * _e5756)) + (vec3<f32>(_e5984.y, _e5986.x, _e5986.y) * _e5757)) + (vec3<f32>(_e5988.x, _e5988.y, unpack2x16float(_e5962.y).x) * _e5761)) * _e5948);
                        let _e6051 = min((_e5743 + vec3<i32>(0i, 1i, 0i)), _e5762);
                        let _e6060 = (_e5713 + ((_e6051.x + (_e5739.x * (_e6051.y + (_e5739.y * _e6051.z)))) * 4i));
                        let _e6067 = ((((((vec3<f32>(_e6051) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5702) * _e5676) * 2f) - _e5676) - _e5675);
                        let _e6073 = (dot((_e6067 * inverseSqrt(max(dot(_e6067, _e6067), 0.0000000001f))), _e5717) + 1f);
                        let _e6075 = (_e5775.x * _e5745.y);
                        let _e6081 = (_e6060 + 3i);
                        let _e6085 = global_3.member[_e6081][1u];
                        let _e6090 = (((_e6075 * _e5775.z) * ((0.25f * (_e6073 * _e6073)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6085).y > 0.5f)));
                        let _e6093 = global_3.member[_e6060];
                        let _e6097 = global_3.member[(_e6060 + 1i)];
                        let _e6101 = global_3.member[(_e6060 + 2i)];
                        let _e6104 = global_3.member[_e6081];
                        let _e6106 = unpack2x16float(_e6093.x);
                        let _e6108 = unpack2x16float(_e6093.y);
                        let _e6110 = unpack2x16float(_e6093.z);
                        let _e6112 = unpack2x16float(_e6093.w);
                        let _e6114 = unpack2x16float(_e6097.x);
                        let _e6116 = unpack2x16float(_e6097.y);
                        let _e6118 = unpack2x16float(_e6097.z);
                        let _e6120 = unpack2x16float(_e6097.w);
                        let _e6122 = unpack2x16float(_e6101.x);
                        let _e6124 = unpack2x16float(_e6101.y);
                        let _e6126 = unpack2x16float(_e6101.z);
                        let _e6128 = unpack2x16float(_e6101.w);
                        let _e6130 = unpack2x16float(_e6104.x);
                        let _e6186 = ((((((((((vec3<f32>(_e6106.x, _e6106.y, _e6108.x) * 0.282095f) + (vec3<f32>(_e6108.y, _e6110.x, _e6110.y) * _e5746)) + (vec3<f32>(_e6112.x, _e6112.y, _e6114.x) * _e5747)) + (vec3<f32>(_e6114.y, _e6116.x, _e6116.y) * _e5748)) + (vec3<f32>(_e6118.x, _e6118.y, _e6120.x) * _e5750)) + (vec3<f32>(_e6120.y, _e6122.x, _e6122.y) * _e5752)) + (vec3<f32>(_e6124.x, _e6124.y, _e6126.x) * _e5756)) + (vec3<f32>(_e6126.y, _e6128.x, _e6128.y) * _e5757)) + (vec3<f32>(_e6130.x, _e6130.y, unpack2x16float(_e6104.y).x) * _e5761)) * _e6090);
                        let _e6193 = min((_e5743 + vec3<i32>(1i, 1i, 0i)), _e5762);
                        let _e6202 = (_e5713 + ((_e6193.x + (_e5739.x * (_e6193.y + (_e5739.y * _e6193.z)))) * 4i));
                        let _e6209 = ((((((vec3<f32>(_e6193) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5702) * _e5676) * 2f) - _e5676) - _e5675);
                        let _e6215 = (dot((_e6209 * inverseSqrt(max(dot(_e6209, _e6209), 0.0000000001f))), _e5717) + 1f);
                        let _e6216 = (_e5745.x * _e5745.y);
                        let _e6222 = (_e6202 + 3i);
                        let _e6226 = global_3.member[_e6222][1u];
                        let _e6231 = (((_e6216 * _e5775.z) * ((0.25f * (_e6215 * _e6215)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6226).y > 0.5f)));
                        let _e6234 = global_3.member[_e6202];
                        let _e6238 = global_3.member[(_e6202 + 1i)];
                        let _e6242 = global_3.member[(_e6202 + 2i)];
                        let _e6245 = global_3.member[_e6222];
                        let _e6247 = unpack2x16float(_e6234.x);
                        let _e6249 = unpack2x16float(_e6234.y);
                        let _e6251 = unpack2x16float(_e6234.z);
                        let _e6253 = unpack2x16float(_e6234.w);
                        let _e6255 = unpack2x16float(_e6238.x);
                        let _e6257 = unpack2x16float(_e6238.y);
                        let _e6259 = unpack2x16float(_e6238.z);
                        let _e6261 = unpack2x16float(_e6238.w);
                        let _e6263 = unpack2x16float(_e6242.x);
                        let _e6265 = unpack2x16float(_e6242.y);
                        let _e6267 = unpack2x16float(_e6242.z);
                        let _e6269 = unpack2x16float(_e6242.w);
                        let _e6271 = unpack2x16float(_e6245.x);
                        let _e6327 = ((((((((((vec3<f32>(_e6247.x, _e6247.y, _e6249.x) * 0.282095f) + (vec3<f32>(_e6249.y, _e6251.x, _e6251.y) * _e5746)) + (vec3<f32>(_e6253.x, _e6253.y, _e6255.x) * _e5747)) + (vec3<f32>(_e6255.y, _e6257.x, _e6257.y) * _e5748)) + (vec3<f32>(_e6259.x, _e6259.y, _e6261.x) * _e5750)) + (vec3<f32>(_e6261.y, _e6263.x, _e6263.y) * _e5752)) + (vec3<f32>(_e6265.x, _e6265.y, _e6267.x) * _e5756)) + (vec3<f32>(_e6267.y, _e6269.x, _e6269.y) * _e5757)) + (vec3<f32>(_e6271.x, _e6271.y, unpack2x16float(_e6245.y).x) * _e5761)) * _e6231);
                        let _e6334 = min((_e5743 + vec3<i32>(0i, 0i, 1i)), _e5762);
                        let _e6343 = (_e5713 + ((_e6334.x + (_e5739.x * (_e6334.y + (_e5739.y * _e6334.z)))) * 4i));
                        let _e6350 = ((((((vec3<f32>(_e6334) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5702) * _e5676) * 2f) - _e5676) - _e5675);
                        let _e6356 = (dot((_e6350 * inverseSqrt(max(dot(_e6350, _e6350), 0.0000000001f))), _e5717) + 1f);
                        let _e6363 = (_e6343 + 3i);
                        let _e6367 = global_3.member[_e6363][1u];
                        let _e6372 = (((_e5791 * _e5745.z) * ((0.25f * (_e6356 * _e6356)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6367).y > 0.5f)));
                        let _e6375 = global_3.member[_e6343];
                        let _e6379 = global_3.member[(_e6343 + 1i)];
                        let _e6383 = global_3.member[(_e6343 + 2i)];
                        let _e6386 = global_3.member[_e6363];
                        let _e6388 = unpack2x16float(_e6375.x);
                        let _e6390 = unpack2x16float(_e6375.y);
                        let _e6392 = unpack2x16float(_e6375.z);
                        let _e6394 = unpack2x16float(_e6375.w);
                        let _e6396 = unpack2x16float(_e6379.x);
                        let _e6398 = unpack2x16float(_e6379.y);
                        let _e6400 = unpack2x16float(_e6379.z);
                        let _e6402 = unpack2x16float(_e6379.w);
                        let _e6404 = unpack2x16float(_e6383.x);
                        let _e6406 = unpack2x16float(_e6383.y);
                        let _e6408 = unpack2x16float(_e6383.z);
                        let _e6410 = unpack2x16float(_e6383.w);
                        let _e6412 = unpack2x16float(_e6386.x);
                        let _e6468 = ((((((((((vec3<f32>(_e6388.x, _e6388.y, _e6390.x) * 0.282095f) + (vec3<f32>(_e6390.y, _e6392.x, _e6392.y) * _e5746)) + (vec3<f32>(_e6394.x, _e6394.y, _e6396.x) * _e5747)) + (vec3<f32>(_e6396.y, _e6398.x, _e6398.y) * _e5748)) + (vec3<f32>(_e6400.x, _e6400.y, _e6402.x) * _e5750)) + (vec3<f32>(_e6402.y, _e6404.x, _e6404.y) * _e5752)) + (vec3<f32>(_e6406.x, _e6406.y, _e6408.x) * _e5756)) + (vec3<f32>(_e6408.y, _e6410.x, _e6410.y) * _e5757)) + (vec3<f32>(_e6412.x, _e6412.y, unpack2x16float(_e6386.y).x) * _e5761)) * _e6372);
                        let _e6475 = min((_e5743 + vec3<i32>(1i, 0i, 1i)), _e5762);
                        let _e6484 = (_e5713 + ((_e6475.x + (_e5739.x * (_e6475.y + (_e5739.y * _e6475.z)))) * 4i));
                        let _e6491 = ((((((vec3<f32>(_e6475) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5702) * _e5676) * 2f) - _e5676) - _e5675);
                        let _e6497 = (dot((_e6491 * inverseSqrt(max(dot(_e6491, _e6491), 0.0000000001f))), _e5717) + 1f);
                        let _e6503 = (_e6484 + 3i);
                        let _e6507 = global_3.member[_e6503][1u];
                        let _e6512 = (((_e5933 * _e5745.z) * ((0.25f * (_e6497 * _e6497)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6507).y > 0.5f)));
                        let _e6515 = global_3.member[_e6484];
                        let _e6519 = global_3.member[(_e6484 + 1i)];
                        let _e6523 = global_3.member[(_e6484 + 2i)];
                        let _e6526 = global_3.member[_e6503];
                        let _e6528 = unpack2x16float(_e6515.x);
                        let _e6530 = unpack2x16float(_e6515.y);
                        let _e6532 = unpack2x16float(_e6515.z);
                        let _e6534 = unpack2x16float(_e6515.w);
                        let _e6536 = unpack2x16float(_e6519.x);
                        let _e6538 = unpack2x16float(_e6519.y);
                        let _e6540 = unpack2x16float(_e6519.z);
                        let _e6542 = unpack2x16float(_e6519.w);
                        let _e6544 = unpack2x16float(_e6523.x);
                        let _e6546 = unpack2x16float(_e6523.y);
                        let _e6548 = unpack2x16float(_e6523.z);
                        let _e6550 = unpack2x16float(_e6523.w);
                        let _e6552 = unpack2x16float(_e6526.x);
                        let _e6608 = ((((((((((vec3<f32>(_e6528.x, _e6528.y, _e6530.x) * 0.282095f) + (vec3<f32>(_e6530.y, _e6532.x, _e6532.y) * _e5746)) + (vec3<f32>(_e6534.x, _e6534.y, _e6536.x) * _e5747)) + (vec3<f32>(_e6536.y, _e6538.x, _e6538.y) * _e5748)) + (vec3<f32>(_e6540.x, _e6540.y, _e6542.x) * _e5750)) + (vec3<f32>(_e6542.y, _e6544.x, _e6544.y) * _e5752)) + (vec3<f32>(_e6546.x, _e6546.y, _e6548.x) * _e5756)) + (vec3<f32>(_e6548.y, _e6550.x, _e6550.y) * _e5757)) + (vec3<f32>(_e6552.x, _e6552.y, unpack2x16float(_e6526.y).x) * _e5761)) * _e6512);
                        let _e6615 = min((_e5743 + vec3<i32>(0i, 1i, 1i)), _e5762);
                        let _e6624 = (_e5713 + ((_e6615.x + (_e5739.x * (_e6615.y + (_e5739.y * _e6615.z)))) * 4i));
                        let _e6631 = ((((((vec3<f32>(_e6615) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5702) * _e5676) * 2f) - _e5676) - _e5675);
                        let _e6637 = (dot((_e6631 * inverseSqrt(max(dot(_e6631, _e6631), 0.0000000001f))), _e5717) + 1f);
                        let _e6643 = (_e6624 + 3i);
                        let _e6647 = global_3.member[_e6643][1u];
                        let _e6652 = (((_e6075 * _e5745.z) * ((0.25f * (_e6637 * _e6637)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6647).y > 0.5f)));
                        let _e6655 = global_3.member[_e6624];
                        let _e6659 = global_3.member[(_e6624 + 1i)];
                        let _e6663 = global_3.member[(_e6624 + 2i)];
                        let _e6666 = global_3.member[_e6643];
                        let _e6668 = unpack2x16float(_e6655.x);
                        let _e6670 = unpack2x16float(_e6655.y);
                        let _e6672 = unpack2x16float(_e6655.z);
                        let _e6674 = unpack2x16float(_e6655.w);
                        let _e6676 = unpack2x16float(_e6659.x);
                        let _e6678 = unpack2x16float(_e6659.y);
                        let _e6680 = unpack2x16float(_e6659.z);
                        let _e6682 = unpack2x16float(_e6659.w);
                        let _e6684 = unpack2x16float(_e6663.x);
                        let _e6686 = unpack2x16float(_e6663.y);
                        let _e6688 = unpack2x16float(_e6663.z);
                        let _e6690 = unpack2x16float(_e6663.w);
                        let _e6692 = unpack2x16float(_e6666.x);
                        let _e6748 = ((((((((((vec3<f32>(_e6668.x, _e6668.y, _e6670.x) * 0.282095f) + (vec3<f32>(_e6670.y, _e6672.x, _e6672.y) * _e5746)) + (vec3<f32>(_e6674.x, _e6674.y, _e6676.x) * _e5747)) + (vec3<f32>(_e6676.y, _e6678.x, _e6678.y) * _e5748)) + (vec3<f32>(_e6680.x, _e6680.y, _e6682.x) * _e5750)) + (vec3<f32>(_e6682.y, _e6684.x, _e6684.y) * _e5752)) + (vec3<f32>(_e6686.x, _e6686.y, _e6688.x) * _e5756)) + (vec3<f32>(_e6688.y, _e6690.x, _e6690.y) * _e5757)) + (vec3<f32>(_e6692.x, _e6692.y, unpack2x16float(_e6666.y).x) * _e5761)) * _e6652);
                        let _e6755 = min((_e5743 + vec3<i32>(1i, 1i, 1i)), _e5762);
                        let _e6764 = (_e5713 + ((_e6755.x + (_e5739.x * (_e6755.y + (_e5739.y * _e6755.z)))) * 4i));
                        let _e6771 = ((((((vec3<f32>(_e6755) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5702) * _e5676) * 2f) - _e5676) - _e5675);
                        let _e6777 = (dot((_e6771 * inverseSqrt(max(dot(_e6771, _e6771), 0.0000000001f))), _e5717) + 1f);
                        let _e6783 = (_e6764 + 3i);
                        let _e6787 = global_3.member[_e6783][1u];
                        let _e6792 = (((_e6216 * _e5745.z) * ((0.25f * (_e6777 * _e6777)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6787).y > 0.5f)));
                        let _e6795 = global_3.member[_e6764];
                        let _e6799 = global_3.member[(_e6764 + 1i)];
                        let _e6803 = global_3.member[(_e6764 + 2i)];
                        let _e6806 = global_3.member[_e6783];
                        let _e6808 = unpack2x16float(_e6795.x);
                        let _e6810 = unpack2x16float(_e6795.y);
                        let _e6812 = unpack2x16float(_e6795.z);
                        let _e6814 = unpack2x16float(_e6795.w);
                        let _e6816 = unpack2x16float(_e6799.x);
                        let _e6818 = unpack2x16float(_e6799.y);
                        let _e6820 = unpack2x16float(_e6799.z);
                        let _e6822 = unpack2x16float(_e6799.w);
                        let _e6824 = unpack2x16float(_e6803.x);
                        let _e6826 = unpack2x16float(_e6803.y);
                        let _e6828 = unpack2x16float(_e6803.z);
                        let _e6830 = unpack2x16float(_e6803.w);
                        let _e6832 = unpack2x16float(_e6806.x);
                        let _e6888 = ((((((((((vec3<f32>(_e6808.x, _e6808.y, _e6810.x) * 0.282095f) + (vec3<f32>(_e6810.y, _e6812.x, _e6812.y) * _e5746)) + (vec3<f32>(_e6814.x, _e6814.y, _e6816.x) * _e5747)) + (vec3<f32>(_e6816.y, _e6818.x, _e6818.y) * _e5748)) + (vec3<f32>(_e6820.x, _e6820.y, _e6822.x) * _e5750)) + (vec3<f32>(_e6822.y, _e6824.x, _e6824.y) * _e5752)) + (vec3<f32>(_e6826.x, _e6826.y, _e6828.x) * _e5756)) + (vec3<f32>(_e6828.y, _e6830.x, _e6830.y) * _e5757)) + (vec3<f32>(_e6832.x, _e6832.y, unpack2x16float(_e6806.y).x) * _e5761)) * _e6792);
                        let _e6893 = (((((((vec4<f32>(_e5903.x, _e5903.y, _e5903.z, _e5807) + vec4<f32>(_e6044.x, _e6044.y, _e6044.z, _e5948)) + vec4<f32>(_e6186.x, _e6186.y, _e6186.z, _e6090)) + vec4<f32>(_e6327.x, _e6327.y, _e6327.z, _e6231)) + vec4<f32>(_e6468.x, _e6468.y, _e6468.z, _e6372)) + vec4<f32>(_e6608.x, _e6608.y, _e6608.z, _e6512)) + vec4<f32>(_e6748.x, _e6748.y, _e6748.z, _e6652)) + vec4<f32>(_e6888.x, _e6888.y, _e6888.z, _e6792));
                        phi_40184_ = _e5638;
                        if (_e6893.w > 0.00001f) {
                            phi_40184_ = mix(_e5638, ((max(_e6893.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6893.w)) * _e5707.z), vec3(_e5695));
                        }
                        let _e6905 = phi_40184_;
                        phi_40183_ = _e6905;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6907 = phi_40183_;
                        phi_38774_ = _e6907;
                        phi_38773_ = (_e5640 + 1i);
                    }
                }
                let _e14006 = local_108;
                phi_38867_ = _e14006;
            }
            let _e6910 = phi_38867_;
            let _e6913 = global.member_34[0u];
            phi_38888_ = _e5625;
            if (_e6913 > 0.5f) {
                phi_38845_ = vec3<f32>(0f, 0f, 0f);
                phi_38779_ = 0f;
                phi_38778_ = 0i;
                loop {
                    let _e6917 = phi_38845_;
                    let _e6919 = phi_38779_;
                    let _e6921 = phi_38778_;
                    local_73 = _e6919;
                    local_74 = _e6917;
                    if (_e6921 < i32(_e6913)) {
                        if (_e6919 > 0.999f) {
                            break;
                        }
                        let _e6924 = (_e6921 * 8i);
                        let _e6927 = global_3.member[_e6924];
                        let _e6928 = bitcast<vec4<f32>>(_e6927);
                        let _e6932 = global_3.member[(_e6924 + 1i)];
                        let _e6933 = bitcast<vec4<f32>>(_e6932);
                        let _e6937 = global_3.member[(_e6924 + 2i)];
                        let _e6938 = bitcast<vec4<f32>>(_e6937);
                        let _e6939 = _e6928.xyz;
                        let _e6943 = _e6933.xyz;
                        let _e6947 = _e6938.xyz;
                        let _e6951 = vec3<f32>((dot(_e6939, _e1413) + _e6928.w), (dot(_e6943, _e1413) + _e6933.w), (dot(_e6947, _e1413) + _e6938.w));
                        let _e6955 = global_3.member[(_e6924 + 3i)];
                        let _e6956 = bitcast<vec4<f32>>(_e6955);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6961 = (_e6956.xyz - abs(_e6951));
                                let _e6966 = min(_e6961.x, min(_e6961.y, _e6961.z));
                                if (_e6966 <= 0f) {
                                    phi_38780_ = 0f;
                                    break;
                                }
                                if (_e6956.w <= 0f) {
                                    phi_38780_ = 1f;
                                    break;
                                }
                                let _e6970 = min((_e6966 / _e6956.w), 1f);
                                phi_38780_ = ((_e6970 * _e6970) * (3f - (2f * _e6970)));
                                break;
                            }
                        }
                        let _e6976 = phi_38780_;
                        if (_e6976 <= 0f) {
                            phi_40189_ = _e6917;
                            phi_40188_ = _e6919;
                            continue;
                        }
                        let _e6981 = global_3.member[(_e6924 + 4i)];
                        let _e6982 = bitcast<vec4<f32>>(_e6981);
                        let _e6986 = global_3.member[(_e6924 + 5i)];
                        let _e6987 = bitcast<vec4<f32>>(_e6986);
                        let _e6991 = vec3<f32>(dot(_e6939, _e5441), dot(_e6943, _e5441), dot(_e6947, _e5441));
                        if (_e6982.w > 0.5f) {
                            let _e6994 = _e6982.xyz;
                            let _e6996 = -(_e6994);
                            let _e6997 = clamp(_e6951, _e6996, _e6994);
                            let _e7001 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e6991));
                            let _e7005 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e6996, _e6994, step(vec3<f32>(0f, 0f, 0f), _e6991)) - _e6997) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e6991, _e7001)), _e7001);
                            let _e7014 = ((_e6997 + (_e6991 * max(min(_e7005.x, min(_e7005.y, _e7005.z)), 0f))) - _e6987.xyz);
                            if (dot(_e7014, _e7014) > 0.000000000001f) {
                                phi_38781_ = normalize(_e7014);
                            } else {
                                phi_38781_ = _e6991;
                            }
                            let _e7019 = phi_38781_;
                            phi_38782_ = _e7019;
                        } else {
                            phi_38782_ = _e6991;
                        }
                        let _e7021 = phi_38782_;
                        let _e7026 = global_3.member[(_e6924 + 6i)][0u];
                        let _e7027 = bitcast<i32>(_e7026);
                        let _e7038 = vec2<f32>(((atan2(_e7021.x, -(_e7021.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7021.y, -1f, 1f)) * 0.31830987f));
                        let _e7040 = ((_e7038 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7041 = floor(_e7040);
                        let _e7042 = (_e7040 - _e7041);
                        let _e7044 = i32(_e7041.x);
                        let _e7046 = i32(_e7041.y);
                        phi_38783_ = _e7044;
                        if (_e7044 < 0i) {
                            phi_38783_ = (_e7044 + 256i);
                        }
                        let _e7050 = phi_38783_;
                        phi_38784_ = _e7050;
                        if (_e7050 >= 256i) {
                            phi_38784_ = (_e7050 - 256i);
                        }
                        let _e7054 = phi_38784_;
                        let _e7055 = (_e7054 + 1i);
                        let _e7057 = select(_e7055, 0i, (_e7055 == 256i));
                        let _e7062 = (_e7027 + (max(_e7046, 0i) * 256i));
                        let _e7063 = (_e7062 + _e7054);
                        let _e7068 = global_3.member[(_e7063 >> bitcast<u32>(1i))];
                        if ((_e7063 & 1i) == 0i) {
                            phi_38790_ = _e7068.xy;
                        } else {
                            phi_38790_ = _e7068.zw;
                        }
                        let _e7074 = phi_38790_;
                        let _e7076 = unpack2x16float(_e7074.x);
                        let _e7083 = (_e7062 + _e7057);
                        let _e7088 = global_3.member[(_e7083 >> bitcast<u32>(1i))];
                        if ((_e7083 & 1i) == 0i) {
                            phi_38792_ = _e7088.xy;
                        } else {
                            phi_38792_ = _e7088.zw;
                        }
                        let _e7094 = phi_38792_;
                        let _e7096 = unpack2x16float(_e7094.x);
                        let _e7104 = (_e7027 + (min((_e7046 + 1i), 127i) * 256i));
                        let _e7105 = (_e7104 + _e7054);
                        let _e7110 = global_3.member[(_e7105 >> bitcast<u32>(1i))];
                        if ((_e7105 & 1i) == 0i) {
                            phi_38795_ = _e7110.xy;
                        } else {
                            phi_38795_ = _e7110.zw;
                        }
                        let _e7116 = phi_38795_;
                        let _e7118 = unpack2x16float(_e7116.x);
                        let _e7125 = (_e7104 + _e7057);
                        let _e7130 = global_3.member[(_e7125 >> bitcast<u32>(1i))];
                        if ((_e7125 & 1i) == 0i) {
                            phi_38796_ = _e7130.xy;
                        } else {
                            phi_38796_ = _e7130.zw;
                        }
                        let _e7136 = phi_38796_;
                        let _e7138 = unpack2x16float(_e7136.x);
                        let _e7146 = vec3(_e7042.x);
                        let _e7152 = (_e7027 + 32768i);
                        let _e7154 = ((_e7038 * vec2<f32>(128f, 64f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7155 = floor(_e7154);
                        let _e7156 = (_e7154 - _e7155);
                        let _e7158 = i32(_e7155.x);
                        let _e7160 = i32(_e7155.y);
                        phi_38797_ = _e7158;
                        if (_e7158 < 0i) {
                            phi_38797_ = (_e7158 + 128i);
                        }
                        let _e7164 = phi_38797_;
                        phi_38798_ = _e7164;
                        if (_e7164 >= 128i) {
                            phi_38798_ = (_e7164 - 128i);
                        }
                        let _e7168 = phi_38798_;
                        let _e7169 = (_e7168 + 1i);
                        let _e7171 = select(_e7169, 0i, (_e7169 == 128i));
                        let _e7176 = (_e7152 + (max(_e7160, 0i) * 128i));
                        let _e7177 = (_e7176 + _e7168);
                        let _e7182 = global_3.member[(_e7177 >> bitcast<u32>(1i))];
                        if ((_e7177 & 1i) == 0i) {
                            phi_38804_ = _e7182.xy;
                        } else {
                            phi_38804_ = _e7182.zw;
                        }
                        let _e7188 = phi_38804_;
                        let _e7190 = unpack2x16float(_e7188.x);
                        let _e7197 = (_e7176 + _e7171);
                        let _e7202 = global_3.member[(_e7197 >> bitcast<u32>(1i))];
                        if ((_e7197 & 1i) == 0i) {
                            phi_38806_ = _e7202.xy;
                        } else {
                            phi_38806_ = _e7202.zw;
                        }
                        let _e7208 = phi_38806_;
                        let _e7210 = unpack2x16float(_e7208.x);
                        let _e7218 = (_e7152 + (min((_e7160 + 1i), 63i) * 128i));
                        let _e7219 = (_e7218 + _e7168);
                        let _e7224 = global_3.member[(_e7219 >> bitcast<u32>(1i))];
                        if ((_e7219 & 1i) == 0i) {
                            phi_38809_ = _e7224.xy;
                        } else {
                            phi_38809_ = _e7224.zw;
                        }
                        let _e7230 = phi_38809_;
                        let _e7232 = unpack2x16float(_e7230.x);
                        let _e7239 = (_e7218 + _e7171);
                        let _e7244 = global_3.member[(_e7239 >> bitcast<u32>(1i))];
                        if ((_e7239 & 1i) == 0i) {
                            phi_38810_ = _e7244.xy;
                        } else {
                            phi_38810_ = _e7244.zw;
                        }
                        let _e7250 = phi_38810_;
                        let _e7252 = unpack2x16float(_e7250.x);
                        let _e7260 = vec3(_e7156.x);
                        let _e7270 = (_e6976 * (1f - _e6919));
                        phi_40189_ = (_e6917 + ((mix(mix(mix(vec3<f32>(_e7076.x, _e7076.y, unpack2x16float(_e7074.y).x), vec3<f32>(_e7096.x, _e7096.y, unpack2x16float(_e7094.y).x), _e7146), mix(vec3<f32>(_e7118.x, _e7118.y, unpack2x16float(_e7116.y).x), vec3<f32>(_e7138.x, _e7138.y, unpack2x16float(_e7136.y).x), _e7146), vec3(_e7042.y)), mix(mix(vec3<f32>(_e7190.x, _e7190.y, unpack2x16float(_e7188.y).x), vec3<f32>(_e7210.x, _e7210.y, unpack2x16float(_e7208.y).x), _e7260), mix(vec3<f32>(_e7232.x, _e7232.y, unpack2x16float(_e7230.y).x), vec3<f32>(_e7252.x, _e7252.y, unpack2x16float(_e7250.y).x), _e7260), vec3(_e7156.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e6987.w) * _e7270));
                        phi_40188_ = (_e6919 + _e7270);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7275 = phi_40189_;
                        let _e7277 = phi_40188_;
                        phi_38845_ = _e7275;
                        phi_38779_ = _e7277;
                        phi_38778_ = (_e6921 + 1i);
                    }
                }
                let _e7280 = local_73;
                let _e7284 = local_74;
                phi_38888_ = (_e7284 + (_e5625 * (1f - _e7280)));
            }
            let _e7287 = phi_38888_;
            let _e7290 = ((((vec3(((max(((dot(_e4071, _e1409) * 0.65f) + (_e5422 * 0.35f)), 0f) * _e5401) + (max(((_e5422 + 0.3f) * 0.7692308f), 0f) * _e5399))) * _e1845) * _e1836) * _e5421) + ((_e6910 * _e1932) * _e5420));
            let _e7292 = max(dot(_e1420, _e1415), 0.0001f);
            let _e7293 = clamp(_e5422, 0f, 1f);
            let _e7301 = clamp(dot(_e1420, _e1417), 0f, 1f);
            let _e7304 = (((_e7301 * _e7301) * -0.999976f) + 1f);
            let _e7310 = sqrt((((_e7292 * _e7292) * 0.999976f) + 0.00002401f));
            let _e7326 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1415, _e1417), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e7304) * _e7304) * max(((_e7293 * _e7310) + (_e7292 * sqrt((((_e7293 * _e7293) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e7293) * _e1845) * _e1836) * _e5421);
            let _e7329 = global.member_13[3u];
            phi_38960_ = _e7290;
            phi_38923_ = _e7326;
            if (_e7329 > 0.5f) {
                let _e7332 = global.member_11;
                let _e7337 = global.member_11[3u];
                let _e7339 = global_20;
                let _e7342 = global.member_12;
                let _e7347 = global.member_13;
                let _e7350 = clamp(floor((_e7339.xy * _e7342.xy)), vec2<f32>(0f, 0f), (_e7347.xy - vec2<f32>(1f, 1f)));
                let _e7355 = global.member_12[2u];
                let _e7359 = global.member_12[3u];
                let _e7364 = global.member_13[2u];
                let _e7369 = global.member_13[1u];
                let _e7375 = global.member_13[0u];
                let _e7379 = u32(((((clamp(floor(((log2(max((dot(_e7332.xyz, _e1413) + _e7337), 0.000001f)) * _e7355) + _e7359)), 0f, (_e7364 - 1f)) * _e7369) + _e7350.y) * _e7375) + _e7350.x));
                let _e7386 = global_21.member[(_e7379 >> bitcast<u32>(2i))][(_e7379 & 3u)];
                let _e7387 = (_e7386 & 65535u);
                phi_38961_ = _e7290;
                phi_38924_ = _e7326;
                phi_38920_ = _e7387;
                loop {
                    let _e7391 = phi_38961_;
                    let _e7393 = phi_38924_;
                    let _e7395 = phi_38920_;
                    local_109 = _e7391;
                    local_110 = _e7393;
                    if (_e7395 < (_e7387 + (_e7386 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7398 = (_e7395 / 3u);
                        let _e7405 = global_22.member[(_e7398 >> bitcast<u32>(2i))][(_e7398 & 3u)];
                        let _e7411 = ((_e7405 >> bitcast<u32>(((_e7395 - (_e7398 * 3u)) * 10u))) & 1023u);
                        let _e7414 = global_16.member[_e7411];
                        let _e7416 = (_e7414.xyz - _e1413);
                        let _e7417 = dot(_e7416, _e7416);
                        let _e7419 = (_e7417 * _e7414.w);
                        let _e7422 = clamp((1f - (_e7419 * _e7419)), 0f, 1f);
                        let _e7425 = (_e7416 * inverseSqrt(max(_e7417, 0.00000001f)));
                        let _e7428 = global_18.member[_e7411];
                        let _e7431 = global_19.member[_e7411];
                        let _e7439 = clamp(((dot(-(_e7425), _e7431.xyz) * _e7428.w) + _e7431.w), 0f, 1f);
                        let _e7447 = ((_e7428.xyz * ((((_e7422 * _e7422) * _e7439) * _e7439) / max(_e7417, 0.0001f))) * _e5421);
                        let _e7448 = dot(_e1420, _e7425);
                        let _e7464 = normalize((_e7425 + _e1415));
                        let _e7465 = clamp(_e7448, 0f, 1f);
                        let _e7473 = clamp(dot(_e1420, _e7464), 0f, 1f);
                        let _e7476 = (((_e7473 * _e7473) * -0.999976f) + 1f);
                        phi_38961_ = (_e7391 + (vec3(((max(((dot(_e4071, _e7425) * 0.65f) + (_e7448 * 0.35f)), 0f) * _e5401) + (max(((_e7448 + 0.3f) * 0.7692308f), 0f) * _e5399))) * _e7447));
                        phi_38924_ = (_e7393 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1415, _e7464), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e7476) * _e7476) * max(((_e7465 * _e7310) + (_e7292 * sqrt((((_e7465 * _e7465) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e7465) * _e7447));
                        phi_38920_ = (_e7395 + bitcast<u32>(1i));
                    }
                }
                let _e14035 = local_109;
                phi_38960_ = _e14035;
                let _e14038 = local_110;
                phi_38923_ = _e14038;
            }
            let _e7497 = phi_38960_;
            let _e7499 = phi_38923_;
            if _e5445 {
                let _e7504 = textureSample(global_6, global_7, (((vec2<f32>(_e7292, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_38921_ = _e7504.xy;
            } else {
                phi_38921_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e7292))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e7514 = phi_38921_;
            let _e7519 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e7514.x) + vec3(_e7514.y));
            let _e7523 = (_e7499 + ((_e7519 * _e7287) * mix(1f, _e5420, 0.7f)));
            phi_39677_ = _e7523;
            phi_39094_ = ((((_e5403 * _e1838) * _e7497) * (vec3<f32>(1f, 1f, 1f) - _e7519)) + _e7523);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e7531 = global_23.member_3[1u];
                    let _e7534 = global_23.member_3[0u];
                    if ((_e7534 <= 0f) || (_e7531 <= 0f)) {
                        phi_38075_ = _e1405;
                        break;
                    }
                    let _e7538 = global_11;
                    let _e7539 = dpdx(_e7538);
                    let _e7540 = dpdy(_e7538);
                    let _e7544 = (max(length(_e7539), length(_e7540)) * _e7531);
                    let _e7546 = (1f - smoothstep(0.25f, 0.7f, _e7544));
                    if (_e7546 <= 0f) {
                        phi_38075_ = _e1405;
                        break;
                    }
                    let _e7548 = (_e7538 * _e7531);
                    let _e7549 = floor(_e7548);
                    let _e7550 = (_e7548 - _e7549);
                    let _e7554 = ((_e7550 * _e7550) * (vec3<f32>(3f, 3f, 3f) - (_e7550 * 2f)));
                    let _e7559 = bitcast<vec3<u32>>(vec3<i32>(_e7549));
                    let _e7568 = ((((_e7559.x * 1597334677u) ^ (_e7559.y * 3812015801u)) ^ (_e7559.z * 2798796415u)) * 1597334677u);
                    let _e7573 = f32(((_e7568 ^ (_e7568 >> bitcast<u32>(16i))) & 65535u));
                    let _e7574 = (_e7573 * 0.000015259022f);
                    let _e7577 = bitcast<vec3<u32>>(vec3<i32>((_e7549 + vec3<f32>(1f, 0f, 0f))));
                    let _e7586 = ((((_e7577.x * 1597334677u) ^ (_e7577.y * 3812015801u)) ^ (_e7577.z * 2798796415u)) * 1597334677u);
                    let _e7592 = (f32(((_e7586 ^ (_e7586 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7595 = bitcast<vec3<u32>>(vec3<i32>((_e7549 + vec3<f32>(0f, 1f, 0f))));
                    let _e7604 = ((((_e7595.x * 1597334677u) ^ (_e7595.y * 3812015801u)) ^ (_e7595.z * 2798796415u)) * 1597334677u);
                    let _e7610 = (f32(((_e7604 ^ (_e7604 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7613 = bitcast<vec3<u32>>(vec3<i32>((_e7549 + vec3<f32>(1f, 1f, 0f))));
                    let _e7622 = ((((_e7613.x * 1597334677u) ^ (_e7613.y * 3812015801u)) ^ (_e7613.z * 2798796415u)) * 1597334677u);
                    let _e7628 = (f32(((_e7622 ^ (_e7622 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7631 = bitcast<vec3<u32>>(vec3<i32>((_e7549 + vec3<f32>(0f, 0f, 1f))));
                    let _e7640 = ((((_e7631.x * 1597334677u) ^ (_e7631.y * 3812015801u)) ^ (_e7631.z * 2798796415u)) * 1597334677u);
                    let _e7646 = (f32(((_e7640 ^ (_e7640 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7649 = bitcast<vec3<u32>>(vec3<i32>((_e7549 + vec3<f32>(1f, 0f, 1f))));
                    let _e7658 = ((((_e7649.x * 1597334677u) ^ (_e7649.y * 3812015801u)) ^ (_e7649.z * 2798796415u)) * 1597334677u);
                    let _e7664 = (f32(((_e7658 ^ (_e7658 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7667 = bitcast<vec3<u32>>(vec3<i32>((_e7549 + vec3<f32>(0f, 1f, 1f))));
                    let _e7676 = ((((_e7667.x * 1597334677u) ^ (_e7667.y * 3812015801u)) ^ (_e7667.z * 2798796415u)) * 1597334677u);
                    let _e7682 = (f32(((_e7676 ^ (_e7676 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7685 = bitcast<vec3<u32>>(vec3<i32>((_e7549 + vec3<f32>(1f, 1f, 1f))));
                    let _e7694 = ((((_e7685.x * 1597334677u) ^ (_e7685.y * 3812015801u)) ^ (_e7685.z * 2798796415u)) * 1597334677u);
                    let _e7701 = (_e7592 - _e7574);
                    let _e7702 = (_e7610 - _e7574);
                    let _e7703 = (_e7646 - _e7574);
                    let _e7704 = (_e7574 - _e7592);
                    let _e7706 = ((_e7704 - _e7610) + _e7628);
                    let _e7709 = (((_e7574 - _e7610) - _e7646) + _e7682);
                    let _e7711 = ((_e7704 - _e7646) + _e7664);
                    let _e7719 = ((((((((_e7573 * -0.000015259022f) + _e7592) + _e7610) - _e7628) + _e7646) - _e7664) - _e7682) + (f32(((_e7694 ^ (_e7694 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e7729 = (_e7706 * _e7554.x);
                    let _e7732 = (_e7709 * _e7554.y);
                    let _e7735 = (_e7711 * _e7554.z);
                    let _e7739 = ((_e7719 * _e7554.x) * _e7554.y);
                    let _e7741 = (((((((_e7574 + (_e7701 * _e7554.x)) + (_e7702 * _e7554.y)) + (_e7703 * _e7554.z)) + (_e7729 * _e7554.y)) + (_e7732 * _e7554.z)) + (_e7735 * _e7554.x)) + (_e7739 * _e7554.z));
                    let _e7759 = (((_e7550 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e7550)) * vec3<f32>((((_e7701 + (_e7706 * _e7554.y)) + _e7735) + ((_e7719 * _e7554.y) * _e7554.z)), (((_e7702 + (_e7709 * _e7554.z)) + _e7729) + ((_e7719 * _e7554.z) * _e7554.x)), (((_e7703 + (_e7711 * _e7554.x)) + _e7732) + _e7739)));
                    let _e7764 = (1f - _e7741);
                    let _e7771 = ((_e7548 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e7772 = floor(_e7771);
                    let _e7773 = (_e7771 - _e7772);
                    let _e7777 = ((_e7773 * _e7773) * (vec3<f32>(3f, 3f, 3f) - (_e7773 * 2f)));
                    let _e7782 = bitcast<vec3<u32>>(vec3<i32>(_e7772));
                    let _e7791 = ((((_e7782.x * 1597334677u) ^ (_e7782.y * 3812015801u)) ^ (_e7782.z * 2798796415u)) * 1597334677u);
                    let _e7796 = f32(((_e7791 ^ (_e7791 >> bitcast<u32>(16i))) & 65535u));
                    let _e7797 = (_e7796 * 0.000015259022f);
                    let _e7800 = bitcast<vec3<u32>>(vec3<i32>((_e7772 + vec3<f32>(1f, 0f, 0f))));
                    let _e7809 = ((((_e7800.x * 1597334677u) ^ (_e7800.y * 3812015801u)) ^ (_e7800.z * 2798796415u)) * 1597334677u);
                    let _e7815 = (f32(((_e7809 ^ (_e7809 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7818 = bitcast<vec3<u32>>(vec3<i32>((_e7772 + vec3<f32>(0f, 1f, 0f))));
                    let _e7827 = ((((_e7818.x * 1597334677u) ^ (_e7818.y * 3812015801u)) ^ (_e7818.z * 2798796415u)) * 1597334677u);
                    let _e7833 = (f32(((_e7827 ^ (_e7827 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7836 = bitcast<vec3<u32>>(vec3<i32>((_e7772 + vec3<f32>(1f, 1f, 0f))));
                    let _e7845 = ((((_e7836.x * 1597334677u) ^ (_e7836.y * 3812015801u)) ^ (_e7836.z * 2798796415u)) * 1597334677u);
                    let _e7851 = (f32(((_e7845 ^ (_e7845 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7854 = bitcast<vec3<u32>>(vec3<i32>((_e7772 + vec3<f32>(0f, 0f, 1f))));
                    let _e7863 = ((((_e7854.x * 1597334677u) ^ (_e7854.y * 3812015801u)) ^ (_e7854.z * 2798796415u)) * 1597334677u);
                    let _e7869 = (f32(((_e7863 ^ (_e7863 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7872 = bitcast<vec3<u32>>(vec3<i32>((_e7772 + vec3<f32>(1f, 0f, 1f))));
                    let _e7881 = ((((_e7872.x * 1597334677u) ^ (_e7872.y * 3812015801u)) ^ (_e7872.z * 2798796415u)) * 1597334677u);
                    let _e7887 = (f32(((_e7881 ^ (_e7881 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7890 = bitcast<vec3<u32>>(vec3<i32>((_e7772 + vec3<f32>(0f, 1f, 1f))));
                    let _e7899 = ((((_e7890.x * 1597334677u) ^ (_e7890.y * 3812015801u)) ^ (_e7890.z * 2798796415u)) * 1597334677u);
                    let _e7905 = (f32(((_e7899 ^ (_e7899 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e7908 = bitcast<vec3<u32>>(vec3<i32>((_e7772 + vec3<f32>(1f, 1f, 1f))));
                    let _e7917 = ((((_e7908.x * 1597334677u) ^ (_e7908.y * 3812015801u)) ^ (_e7908.z * 2798796415u)) * 1597334677u);
                    let _e7927 = (_e7797 - _e7815);
                    let _e7929 = ((_e7927 - _e7833) + _e7851);
                    let _e7932 = (((_e7797 - _e7833) - _e7869) + _e7905);
                    let _e7934 = ((_e7927 - _e7869) + _e7887);
                    let _e7942 = ((((((((_e7796 * -0.000015259022f) + _e7815) + _e7833) - _e7851) + _e7869) - _e7887) - _e7905) + (f32(((_e7917 ^ (_e7917 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e7968 = (((_e7773 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e7773)) * vec3<f32>(((((_e7815 - _e7797) + (_e7929 * _e7777.y)) + (_e7934 * _e7777.z)) + ((_e7942 * _e7777.y) * _e7777.z)), ((((_e7833 - _e7797) + (_e7932 * _e7777.z)) + (_e7929 * _e7777.x)) + ((_e7942 * _e7777.z) * _e7777.x)), ((((_e7869 - _e7797) + (_e7934 * _e7777.x)) + (_e7932 * _e7777.y)) + ((_e7942 * _e7777.x) * _e7777.y))));
                    let _e7982 = (((vec4<f32>(_e7741, _e7759.x, _e7759.y, _e7759.z).yzw * (((4f * _e7764) * _e7764) * _e7764)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e7968.x, _e7968.y, _e7968.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e7544 * 2.9f))))) * ((0.25f * _e7534) * _e7546));
                    let _e7985 = dpdx(_e1413);
                    let _e7986 = dpdy(_e1413);
                    let _e7987 = cross(_e7986, _e1405);
                    let _e7989 = dot(_e7985, _e7987);
                    let _e7990 = abs(_e7989);
                    if (_e7990 < 0.00000000000000000001f) {
                        phi_38075_ = _e1405;
                        break;
                    }
                    phi_38075_ = normalize(((_e1405 * _e7990) - (((_e7987 * dot(_e7982, _e7539)) + (cross(_e1405, _e7985) * dot(_e7982, _e7540))) * sign(_e7989))));
                    break;
                }
            }
            let _e8001 = phi_38075_;
            let _e8003 = max(dot(_e8001, _e1415), 0.0001f);
            let _e8007 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e1838, vec3(_e3970));
            let _e8010 = global_23.member[3u];
            let _e8012 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e8010), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e8013 = (_e8010 > 0f);
            phi_21452_ = _e8013;
            if _e8013 {
                let _e8016 = global_23.member_1[0u];
                phi_21452_ = (_e8016 > 0f);
            }
            let _e8019 = phi_21452_;
            let _e8022 = global_23.member_1[3u];
            let _e8024 = (_e8019 && (_e8022 <= 0.5f));
            if _e8019 {
                let _e8027 = global_23.member_1[1u];
                phi_38076_ = _e8027;
            } else {
                phi_38076_ = 0f;
            }
            let _e8029 = phi_38076_;
            let _e8030 = (_e8029 > 0f);
            phi_38077_ = 0f;
            if (_e8024 || _e8030) {
                let _e8032 = fwidth(_e1420);
                let _e8034 = fwidth(_e1413);
                phi_38077_ = clamp((length(_e8032) / max(length(_e8034), 0.0000001f)), 0f, 400f);
            }
            let _e8040 = phi_38077_;
            let _e8041 = max(_e8040, 2f);
            if _e8024 {
                let _e8043 = global_23.member;
                let _e8047 = global_23.member_1[0u];
                phi_38078_ = 0i;
                loop {
                    let _e8052 = phi_38078_;
                    if (_e8052 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8056 = (((_e8043.xyz * (_e8047 * 0.5f)) * _e8040) * select(1.72f, 0.52f, (_e8052 == 0i)));
                        let _e8057 = (_e8056 * 1.3556262f);
                        local_3[_e8052] = cos(_e8057);
                        local_2[_e8052] = sin(_e8057);
                        let _e8062 = (_e8056 * 2.85697f);
                        local_1[_e8052] = cos(_e8062);
                        local[_e8052] = sin(_e8062);
                        phi_38078_ = (_e8052 + 1i);
                    }
                }
            }
            if _e8024 {
                phi_38084_ = normalize(mix(_e8001, _e1420, vec3(_e8012.x)));
            } else {
                phi_38084_ = _e8001;
            }
            let _e8073 = phi_38084_;
            if _e8024 {
                phi_38086_ = normalize(mix(_e8001, _e1420, vec3((_e8012.y * 0.6f))));
            } else {
                phi_38086_ = _e8001;
            }
            let _e8080 = phi_38086_;
            if _e8024 {
                phi_38088_ = normalize(mix(_e8001, _e1420, vec3((_e8012.z * 0.4f))));
            } else {
                phi_38088_ = _e8001;
            }
            let _e8087 = phi_38088_;
            let _e8089 = dot(_e8080, _e1409);
            let _e8091 = vec3<f32>(dot(_e8073, _e1409), _e8089, dot(_e8087, _e1409));
            if _e8024 {
                let _e8092 = clamp(_e8091, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e8096 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e8092 * _e8092)), vec3<f32>(0f, 0f, 0f)));
                phi_38090_ = vec3<f32>(0f, 0f, 0f);
                phi_38089_ = 0i;
                loop {
                    let _e8098 = phi_38090_;
                    let _e8100 = phi_38089_;
                    local_75 = _e8098;
                    if (_e8100 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8105 = local_3[_e8100];
                        let _e8108 = local_2[_e8100];
                        let _e8112 = local_3[_e8100];
                        let _e8114 = local_2[_e8100];
                        let _e8122 = local_1[_e8100];
                        let _e8125 = local[_e8100];
                        let _e8129 = local_1[_e8100];
                        let _e8131 = local[_e8100];
                        phi_38090_ = (_e8098 + ((((max(_e8092, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e8092 * _e8105) - (_e8096 * _e8108)), vec3<f32>(0f, 0f, 0f)) + max(((_e8092 * _e8112) + (_e8096 * _e8114)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e8092 * _e8122) - (_e8096 * _e8125)), vec3<f32>(0f, 0f, 0f)) + max(((_e8092 * _e8129) + (_e8096 * _e8131)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e8100 == 0i))));
                        phi_38089_ = (_e8100 + 1i);
                    }
                }
                let _e8145 = local_75;
                phi_38091_ = mix(max(_e8091, vec3<f32>(0f, 0f, 0f)), _e8145, _e8012);
            } else {
                phi_38091_ = vec3(max(_e8089, 0f));
            }
            let _e8150 = phi_38091_;
            let _e8152 = ((_e8150 * _e1845) * _e1836);
            switch bitcast<i32>(0u) {
                default: {
                    let _e8155 = clamp(dot(_e8001, _e1409), 0f, 1f);
                    if (_e8155 <= 0f) {
                        phi_38098_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e8158 = clamp(dot(_e8001, _e1417), 0f, 1f);
                    let _e8168 = global_23.member_2[0u];
                    let _e8170 = clamp((_e3972 * _e8168), 0.045f, 1f);
                    let _e8171 = (_e8170 * _e8170);
                    let _e8172 = (_e8171 * _e8171);
                    let _e8173 = (_e8158 * _e8158);
                    let _e8176 = ((_e8173 * (_e8172 - 1f)) + 1f);
                    let _e8180 = (_e8003 * _e8003);
                    let _e8181 = (1f - _e8172);
                    let _e8186 = (_e8155 * _e8155);
                    let _e8194 = ((_e8172 / ((3.1415927f * _e8176) * _e8176)) * (0.5f / max(((_e8155 * sqrt(((_e8180 * _e8181) + _e8172))) + (_e8003 * sqrt(((_e8186 * _e8181) + _e8172)))), 0.00001f)));
                    let _e8197 = global_23.member_2[3u];
                    phi_38097_ = _e8194;
                    if (_e8197 > 0.5f) {
                        let _e8201 = global_23.member_2[1u];
                        let _e8203 = clamp((_e3972 * _e8201), 0.045f, 1f);
                        let _e8204 = (_e8203 * _e8203);
                        let _e8205 = (_e8204 * _e8204);
                        let _e8208 = ((_e8173 * (_e8205 - 1f)) + 1f);
                        let _e8212 = (1f - _e8205);
                        let _e8227 = global_23.member_2[2u];
                        phi_38097_ = mix(_e8194, ((_e8205 / ((3.1415927f * _e8208) * _e8208)) * (0.5f / max(((_e8155 * sqrt(((_e8180 * _e8212) + _e8205))) + (_e8003 * sqrt(((_e8186 * _e8212) + _e8205)))), 0.00001f))), _e8227);
                    }
                    let _e8230 = phi_38097_;
                    phi_38098_ = ((_e8007 + ((vec3<f32>(1f, 1f, 1f) - _e8007) * pow((1f - clamp(dot(_e1415, _e1417), 0f, 1f)), 5f))) * ((_e8230 * 3.1415927f) * _e8155));
                    break;
                }
            }
            let _e8235 = phi_38098_;
            let _e8237 = ((_e8235 * _e1845) * _e1836);
            phi_21581_ = _e8030;
            if _e8030 {
                phi_21581_ = (dot(_e1420, _e1409) < 0.35f);
            }
            let _e8241 = phi_21581_;
            phi_21587_ = _e8241;
            if _e8241 {
                phi_21587_ = (_e1844 > 0f);
            }
            let _e8244 = phi_21587_;
            phi_38365_ = _e8152;
            if _e8244 {
                if _e1423 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e8248 = global.member_21[0u];
                            let _e8249 = i32(_e8248);
                            if ((_e1426 < 0.5f) || (_e8249 == 0i)) {
                                let _e8256 = global_23.member_1[1u];
                                let _e8259 = ((1200f / _e8041) / (0.6f + (6f * _e8256)));
                                let _e8261 = (-(_e8259) * _e8259);
                                phi_38157_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8261 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8261 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8261 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8261 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8261 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8261 * 0.13495277f))));
                                break;
                            }
                            let _e8286 = global.member_20;
                            let _e8291 = global.member_20[3u];
                            let _e8292 = (dot(_e8286.xyz, _e1413) + _e8291);
                            phi_38103_ = 0i;
                            loop {
                                let _e8294 = phi_38103_;
                                local_76 = _e8294;
                                local_77 = _e8294;
                                local_78 = _e8294;
                                local_79 = _e8294;
                                local_80 = _e8294;
                                local_81 = _e8294;
                                local_84 = _e8294;
                                local_85 = _e8294;
                                local_86 = _e8294;
                                let _e8296 = (_e8294 < (_e8249 - 1i));
                                phi_23274_ = _e8296;
                                if _e8296 {
                                    let _e8299 = global.member_16[_e8294];
                                    phi_23274_ = (_e8292 > _e8299);
                                }
                                let _e8302 = phi_23274_;
                                if _e8302 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_38103_ = (_e8294 + 1i);
                                }
                            }
                            let _e8306 = local_76;
                            let _e8308 = global.member_16[_e8306];
                            if (_e8292 > _e8308) {
                                let _e8313 = global_23.member_1[1u];
                                let _e8316 = ((1200f / _e8041) / (0.6f + (6f * _e8313)));
                                let _e8318 = (-(_e8316) * _e8316);
                                phi_38157_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8318 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8318 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8318 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8318 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8318 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8318 * 0.13495277f))));
                                break;
                            }
                            let _e8344 = local_77;
                            let _e8346 = global.member_18[_e8344];
                            let _e8350 = (_e1413 - (_e1420 * max((_e8346 * 2f), 0.004f)));
                            let _e8352 = (_e8350 + (_e1409 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e8356 = local_78;
                                    let _e8358 = global.member_14[_e8356];
                                    let _e8363 = (_e8358 * vec4<f32>(_e8352.x, _e8352.y, _e8352.z, 1f));
                                    let _e8365 = (_e8363.x < 0f);
                                    phi_23461_ = _e8365;
                                    local_83 = _e8358;
                                    if !(_e8365) {
                                        phi_23461_ = (_e8363.x > 1f);
                                    }
                                    let _e8369 = phi_23461_;
                                    phi_23468_ = _e8369;
                                    if !(_e8369) {
                                        phi_23468_ = (_e8363.y < 0f);
                                    }
                                    let _e8374 = phi_23468_;
                                    phi_23475_ = _e8374;
                                    if !(_e8374) {
                                        phi_23475_ = (_e8363.y > 1f);
                                    }
                                    let _e8379 = phi_23475_;
                                    if _e8379 {
                                        phi_38116_ = 1f;
                                        break;
                                    }
                                    let _e8381 = local_79;
                                    let _e8385 = local_80;
                                    let _e8391 = global.member_23;
                                    let _e8392 = _e8391.xy;
                                    let _e8393 = (vec2<f32>(f32((_e8381 & 1i)), f32((_e8385 >> bitcast<u32>(1i)))) * _e8392);
                                    let _e8398 = local_81;
                                    let _e8400 = global.member_19[_e8398];
                                    let _e8401 = (min(_e8363.z, 1f) - _e8400);
                                    let _e8404 = global.member_22;
                                    let _e8405 = _e8404.xy;
                                    let _e8406 = (_e8405 * 0.5f);
                                    let _e8408 = (_e8393 + (_e8363.xy * _e8392));
                                    let _e8409 = (_e8393 + _e8406);
                                    let _e8411 = ((_e8393 + _e8392) - _e8406);
                                    let _e8416 = vec4<f32>(_e8409.x, _e8409.y, _e8411.x, _e8411.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8420 = global.member_22[2u];
                                            let _e8421 = i32(_e8420);
                                            if (_e8421 <= 0i) {
                                                let _e8425 = clamp(_e8408, _e8416.xy, _e8416.zw);
                                                let _e8430 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8425.x, _e8425.y, _e8401).xy, _e8401);
                                                phi_38115_ = _e8430;
                                                break;
                                            }
                                            let _e8432 = ((_e8408 / _e8405) + vec2<f32>(0.5f, 0.5f));
                                            let _e8433 = floor(_e8432);
                                            let _e8434 = (_e8432 - _e8433);
                                            let _e8436 = (_e8421 == 1i);
                                            if _e8436 {
                                                let _e8437 = (_e8434 * 2f);
                                                local_32[0i] = (vec2<f32>(3f, 3f) - _e8437);
                                                local_32[1i] = (vec2<f32>(1f, 1f) + _e8437);
                                                let _e8443 = local_32[0i];
                                                local_33[0i] = (((vec2<f32>(2f, 2f) - _e8434) / _e8443) - vec2<f32>(1f, 1f));
                                                let _e8447 = local_32[1i];
                                                local_33[1i] = ((_e8434 / _e8447) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e8451 = (_e8434 * 3f);
                                                local_32[0i] = (vec2<f32>(4f, 4f) - _e8451);
                                                local_32[1i] = vec2<f32>(7f, 7f);
                                                local_32[2i] = (vec2<f32>(1f, 1f) + _e8451);
                                                let _e8459 = local_32[0i];
                                                local_33[0i] = (((vec2<f32>(3f, 3f) - (_e8434 * 2f)) / _e8459) - vec2<f32>(2f, 2f));
                                                let _e8464 = local_32[1i];
                                                local_33[1i] = ((vec2<f32>(3f, 3f) + _e8434) / _e8464);
                                                let _e8467 = local_32[2i];
                                                local_33[2i] = ((_e8434 / _e8467) + vec2<f32>(2f, 2f));
                                            }
                                            let _e8472 = select(3i, 2i, _e8436);
                                            phi_38108_ = 0f;
                                            phi_38105_ = 0i;
                                            loop {
                                                let _e8474 = phi_38108_;
                                                let _e8476 = phi_38105_;
                                                local_82 = _e8474;
                                                if (_e8476 < _e8472) {
                                                    phi_38114_ = _e8474;
                                                    phi_38111_ = 0i;
                                                    loop {
                                                        let _e8479 = phi_38114_;
                                                        let _e8481 = phi_38111_;
                                                        local_111 = _e8479;
                                                        if (_e8481 < _e8472) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e8485 = local_33[_e8481][0u];
                                                            let _e8488 = local_33[_e8476][1u];
                                                            let _e8494 = clamp((_e8405 * ((_e8433 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8485, _e8488))), _e8416.xy, _e8416.zw);
                                                            let _e8497 = local_32[_e8481][0u];
                                                            let _e8500 = local_32[_e8476][1u];
                                                            let _e8506 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8494.x, _e8494.y, _e8401).xy, _e8401);
                                                            phi_38114_ = (_e8479 + ((_e8497 * _e8500) * _e8506));
                                                            phi_38111_ = (_e8481 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e14069 = local_111;
                                                    phi_38108_ = _e14069;
                                                    phi_38105_ = (_e8476 + 1i);
                                                }
                                            }
                                            let _e8512 = local_82;
                                            phi_38115_ = (_e8512 * select(0.0069444445f, 0.0625f, _e8436));
                                            break;
                                        }
                                    }
                                    let _e8515 = phi_38115_;
                                    phi_38116_ = _e8515;
                                    break;
                                }
                            }
                            let _e8517 = phi_38116_;
                            if (_e8517 <= 0f) {
                                phi_38157_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_38119_ = vec3<f32>(1f, 1f, 1f);
                            phi_38118_ = vec3<f32>(0f, 0f, 0f);
                            phi_38117_ = 0i;
                            loop {
                                let _e8520 = phi_38119_;
                                let _e8522 = phi_38118_;
                                let _e8524 = phi_38117_;
                                local_115 = _e8522;
                                if (_e8524 < 4i) {
                                    local_34 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e8527 = local_34[_e8524];
                                    let _e8531 = global_23.member_1[1u];
                                    let _e8534 = ((_e8527 * 1000f) / (0.6f + (6f * _e8531)));
                                    let _e8536 = (-(_e8534) * _e8534);
                                    let _e8559 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8536 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8536 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8536 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8536 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8536 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8536 * 0.13495277f))));
                                    local_35 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e8562 = local_35[_e8524];
                                    let _e8564 = (_e8350 + (_e1409 * _e8562));
                                    local_112 = _e8559;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8571 = local_83;
                                            let _e8572 = (_e8571 * vec4<f32>(_e8564.x, _e8564.y, _e8564.z, 1f));
                                            let _e8574 = (_e8572.x < 0f);
                                            phi_23793_ = _e8574;
                                            if !(_e8574) {
                                                phi_23793_ = (_e8572.x > 1f);
                                            }
                                            let _e8578 = phi_23793_;
                                            phi_23800_ = _e8578;
                                            if !(_e8578) {
                                                phi_23800_ = (_e8572.y < 0f);
                                            }
                                            let _e8583 = phi_23800_;
                                            phi_23807_ = _e8583;
                                            if !(_e8583) {
                                                phi_23807_ = (_e8572.y > 1f);
                                            }
                                            let _e8588 = phi_23807_;
                                            if _e8588 {
                                                phi_38140_ = 1f;
                                                break;
                                            }
                                            let _e8590 = local_84;
                                            let _e8594 = local_85;
                                            let _e8600 = global.member_23;
                                            let _e8601 = _e8600.xy;
                                            let _e8602 = (vec2<f32>(f32((_e8590 & 1i)), f32((_e8594 >> bitcast<u32>(1i)))) * _e8601);
                                            let _e8607 = local_86;
                                            let _e8609 = global.member_19[_e8607];
                                            let _e8610 = (min(_e8572.z, 1f) - _e8609);
                                            let _e8613 = global.member_22;
                                            let _e8614 = _e8613.xy;
                                            let _e8615 = (_e8614 * 0.5f);
                                            let _e8617 = (_e8602 + (_e8572.xy * _e8601));
                                            let _e8618 = (_e8602 + _e8615);
                                            let _e8620 = ((_e8602 + _e8601) - _e8615);
                                            let _e8625 = vec4<f32>(_e8618.x, _e8618.y, _e8620.x, _e8620.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e8629 = global.member_22[2u];
                                                    let _e8630 = i32(_e8629);
                                                    if (_e8630 <= 0i) {
                                                        let _e8634 = clamp(_e8617, _e8625.xy, _e8625.zw);
                                                        let _e8639 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8634.x, _e8634.y, _e8610).xy, _e8610);
                                                        phi_38139_ = _e8639;
                                                        break;
                                                    }
                                                    let _e8641 = ((_e8617 / _e8614) + vec2<f32>(0.5f, 0.5f));
                                                    let _e8642 = floor(_e8641);
                                                    let _e8643 = (_e8641 - _e8642);
                                                    let _e8645 = (_e8630 == 1i);
                                                    if _e8645 {
                                                        let _e8646 = (_e8643 * 2f);
                                                        local_30[0i] = (vec2<f32>(3f, 3f) - _e8646);
                                                        local_30[1i] = (vec2<f32>(1f, 1f) + _e8646);
                                                        let _e8652 = local_30[0i];
                                                        local_31[0i] = (((vec2<f32>(2f, 2f) - _e8643) / _e8652) - vec2<f32>(1f, 1f));
                                                        let _e8656 = local_30[1i];
                                                        local_31[1i] = ((_e8643 / _e8656) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e8660 = (_e8643 * 3f);
                                                        local_30[0i] = (vec2<f32>(4f, 4f) - _e8660);
                                                        local_30[1i] = vec2<f32>(7f, 7f);
                                                        local_30[2i] = (vec2<f32>(1f, 1f) + _e8660);
                                                        let _e8668 = local_30[0i];
                                                        local_31[0i] = (((vec2<f32>(3f, 3f) - (_e8643 * 2f)) / _e8668) - vec2<f32>(2f, 2f));
                                                        let _e8673 = local_30[1i];
                                                        local_31[1i] = ((vec2<f32>(3f, 3f) + _e8643) / _e8673);
                                                        let _e8676 = local_30[2i];
                                                        local_31[2i] = ((_e8643 / _e8676) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e8681 = select(3i, 2i, _e8645);
                                                    phi_38132_ = 0f;
                                                    phi_38129_ = 0i;
                                                    loop {
                                                        let _e8683 = phi_38132_;
                                                        let _e8685 = phi_38129_;
                                                        local_87 = _e8683;
                                                        if (_e8685 < _e8681) {
                                                            phi_38138_ = _e8683;
                                                            phi_38135_ = 0i;
                                                            loop {
                                                                let _e8688 = phi_38138_;
                                                                let _e8690 = phi_38135_;
                                                                local_114 = _e8688;
                                                                if (_e8690 < _e8681) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e8694 = local_31[_e8690][0u];
                                                                    let _e8697 = local_31[_e8685][1u];
                                                                    let _e8703 = clamp((_e8614 * ((_e8642 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8694, _e8697))), _e8625.xy, _e8625.zw);
                                                                    let _e8706 = local_30[_e8690][0u];
                                                                    let _e8709 = local_30[_e8685][1u];
                                                                    let _e8715 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8703.x, _e8703.y, _e8610).xy, _e8610);
                                                                    phi_38138_ = (_e8688 + ((_e8706 * _e8709) * _e8715));
                                                                    phi_38135_ = (_e8690 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e14092 = local_114;
                                                            phi_38132_ = _e14092;
                                                            phi_38129_ = (_e8685 + 1i);
                                                        }
                                                    }
                                                    let _e8721 = local_87;
                                                    phi_38139_ = (_e8721 * select(0.0069444445f, 0.0625f, _e8645));
                                                    break;
                                                }
                                            }
                                            let _e8724 = phi_38139_;
                                            phi_38140_ = _e8724;
                                            break;
                                        }
                                    }
                                    let _e8726 = phi_38140_;
                                    local_113 = (_e8522 + ((_e8520 - _e8559) * _e8726));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e14078 = local_112;
                                    phi_38119_ = _e14078;
                                    let _e14081 = local_113;
                                    phi_38118_ = _e14081;
                                    phi_38117_ = (_e8524 + 1i);
                                }
                            }
                            let _e14101 = local_115;
                            phi_38157_ = _e14101;
                            break;
                        }
                    }
                    let _e8731 = phi_38157_;
                    phi_38158_ = _e8731;
                } else {
                    let _e8735 = global_23.member_1[1u];
                    let _e8738 = ((1200f / _e8041) / (0.6f + (6f * _e8735)));
                    let _e8740 = (-(_e8738) * _e8738);
                    phi_38158_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8740 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8740 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8740 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8740 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8740 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8740 * 0.13495277f))));
                }
                let _e8765 = phi_38158_;
                phi_38365_ = (_e8152 + ((_e8765 * _e1845) * ((clamp((0.3f - dot(_e1420, _e1409)), 0f, 1f) * _e8029) * 2f)));
            }
            let _e8775 = phi_38365_;
            let _e8778 = global.member_13[3u];
            phi_38399_ = _e8237;
            phi_38364_ = _e8775;
            if (_e8778 > 0.5f) {
                let _e8781 = global.member_11;
                let _e8786 = global.member_11[3u];
                let _e8788 = global_20;
                let _e8791 = global.member_12;
                let _e8796 = global.member_13;
                let _e8799 = clamp(floor((_e8788.xy * _e8791.xy)), vec2<f32>(0f, 0f), (_e8796.xy - vec2<f32>(1f, 1f)));
                let _e8804 = global.member_12[2u];
                let _e8808 = global.member_12[3u];
                let _e8813 = global.member_13[2u];
                let _e8818 = global.member_13[1u];
                let _e8824 = global.member_13[0u];
                let _e8828 = u32(((((clamp(floor(((log2(max((dot(_e8781.xyz, _e1413) + _e8786), 0.000001f)) * _e8804) + _e8808)), 0f, (_e8813 - 1f)) * _e8818) + _e8799.y) * _e8824) + _e8799.x));
                let _e8835 = global_21.member[(_e8828 >> bitcast<u32>(2i))][(_e8828 & 3u)];
                let _e8836 = (_e8835 & 65535u);
                phi_38424_ = _e8237;
                phi_38366_ = _e8775;
                phi_38184_ = _e8836;
                loop {
                    let _e8840 = phi_38424_;
                    let _e8842 = phi_38366_;
                    let _e8844 = phi_38184_;
                    local_127 = _e8840;
                    local_128 = _e8842;
                    if (_e8844 < (_e8836 + (_e8835 >> bitcast<u32>(16i)))) {
                        let _e8847 = (_e8844 / 3u);
                        let _e8854 = global_22.member[(_e8847 >> bitcast<u32>(2i))][(_e8847 & 3u)];
                        let _e8860 = ((_e8854 >> bitcast<u32>(((_e8844 - (_e8847 * 3u)) * 10u))) & 1023u);
                        let _e8863 = global_16.member[_e8860];
                        let _e8865 = (_e8863.xyz - _e1413);
                        let _e8866 = dot(_e8865, _e8865);
                        let _e8868 = (_e8866 * _e8863.w);
                        let _e8871 = clamp((1f - (_e8868 * _e8868)), 0f, 1f);
                        let _e8874 = (_e8865 * inverseSqrt(max(_e8866, 0.00000001f)));
                        let _e8877 = global_18.member[_e8860];
                        let _e8880 = global_19.member[_e8860];
                        let _e8888 = clamp(((dot(-(_e8874), _e8880.xyz) * _e8877.w) + _e8880.w), 0f, 1f);
                        let _e8895 = (_e8877.xyz * ((((_e8871 * _e8871) * _e8888) * _e8888) / max(_e8866, 0.0001f)));
                        if _e1423 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e8899 = global.member_21[2u];
                                    let _e8900 = u32(_e8899);
                                    if (_e8860 < _e8900) {
                                        let _e8904 = global.member_26[_e8860];
                                        let _e8907 = global.member_15[_e8860];
                                        let _e8916 = (_e8904.z * max((_e8907 * vec4<f32>(_e1413.x, _e1413.y, _e1413.z, 1f)).w, 0f));
                                        let _e8919 = global.member_25[0u];
                                        let _e8925 = global.member_25[1u];
                                        let _e8928 = ((_e1413 + (_e1420 * (_e8916 * _e8919))) + (_e8874 * (_e8916 * _e8925)));
                                        let _e8933 = (_e8907 * vec4<f32>(_e8928.x, _e8928.y, _e8928.z, 1f));
                                        if (_e8933.w <= 0f) {
                                            phi_38477_ = 1f;
                                            break;
                                        }
                                        let _e8938 = (_e8933.xyz / vec3(_e8933.w));
                                        let _e8940 = (_e8938.x < 0f);
                                        phi_24347_ = _e8940;
                                        if !(_e8940) {
                                            phi_24347_ = (_e8938.x > 1f);
                                        }
                                        let _e8944 = phi_24347_;
                                        phi_24354_ = _e8944;
                                        if !(_e8944) {
                                            phi_24354_ = (_e8938.y < 0f);
                                        }
                                        let _e8949 = phi_24354_;
                                        phi_24361_ = _e8949;
                                        if !(_e8949) {
                                            phi_24361_ = (_e8938.y > 1f);
                                        }
                                        let _e8954 = phi_24361_;
                                        phi_24368_ = _e8954;
                                        if !(_e8954) {
                                            phi_24368_ = (_e8938.z > 1f);
                                        }
                                        let _e8959 = phi_24368_;
                                        if _e8959 {
                                            phi_38477_ = 1f;
                                            break;
                                        }
                                        let _e8962 = _e8904.xy;
                                        let _e8964 = global.member_23;
                                        let _e8965 = _e8964.zw;
                                        let _e8967 = global.member_22;
                                        let _e8968 = _e8967.xy;
                                        let _e8969 = (_e8968 * 0.5f);
                                        let _e8971 = (_e8962 + (_e8938.xy * _e8965));
                                        let _e8972 = (_e8962 + _e8969);
                                        let _e8974 = ((_e8962 + _e8965) - _e8969);
                                        let _e8979 = vec4<f32>(_e8972.x, _e8972.y, _e8974.x, _e8974.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e8983 = global.member_22[2u];
                                                let _e8984 = i32(_e8983);
                                                if (_e8984 <= 0i) {
                                                    let _e8988 = clamp(_e8971, _e8979.xy, _e8979.zw);
                                                    let _e8993 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8988.x, _e8988.y, _e8938.z).xy, _e8938.z);
                                                    phi_38476_ = _e8993;
                                                    break;
                                                }
                                                let _e8995 = ((_e8971 / _e8968) + vec2<f32>(0.5f, 0.5f));
                                                let _e8996 = floor(_e8995);
                                                let _e8997 = (_e8995 - _e8996);
                                                let _e8999 = (_e8984 == 1i);
                                                if _e8999 {
                                                    let _e9000 = (_e8997 * 2f);
                                                    local_26[0i] = (vec2<f32>(3f, 3f) - _e9000);
                                                    local_26[1i] = (vec2<f32>(1f, 1f) + _e9000);
                                                    let _e9006 = local_26[0i];
                                                    local_27[0i] = (((vec2<f32>(2f, 2f) - _e8997) / _e9006) - vec2<f32>(1f, 1f));
                                                    let _e9010 = local_26[1i];
                                                    local_27[1i] = ((_e8997 / _e9010) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e9014 = (_e8997 * 3f);
                                                    local_26[0i] = (vec2<f32>(4f, 4f) - _e9014);
                                                    local_26[1i] = vec2<f32>(7f, 7f);
                                                    local_26[2i] = (vec2<f32>(1f, 1f) + _e9014);
                                                    let _e9022 = local_26[0i];
                                                    local_27[0i] = (((vec2<f32>(3f, 3f) - (_e8997 * 2f)) / _e9022) - vec2<f32>(2f, 2f));
                                                    let _e9027 = local_26[1i];
                                                    local_27[1i] = ((vec2<f32>(3f, 3f) + _e8997) / _e9027);
                                                    let _e9030 = local_26[2i];
                                                    local_27[2i] = ((_e8997 / _e9030) + vec2<f32>(2f, 2f));
                                                }
                                                let _e9035 = select(3i, 2i, _e8999);
                                                phi_38469_ = 0f;
                                                phi_38466_ = 0i;
                                                loop {
                                                    let _e9037 = phi_38469_;
                                                    let _e9039 = phi_38466_;
                                                    local_88 = _e9037;
                                                    if (_e9039 < _e9035) {
                                                        phi_38475_ = _e9037;
                                                        phi_38472_ = 0i;
                                                        loop {
                                                            let _e9042 = phi_38475_;
                                                            let _e9044 = phi_38472_;
                                                            local_118 = _e9042;
                                                            if (_e9044 < _e9035) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e9048 = local_27[_e9044][0u];
                                                                let _e9051 = local_27[_e9039][1u];
                                                                let _e9057 = clamp((_e8968 * ((_e8996 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9048, _e9051))), _e8979.xy, _e8979.zw);
                                                                let _e9060 = local_26[_e9044][0u];
                                                                let _e9063 = local_26[_e9039][1u];
                                                                let _e9069 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9057.x, _e9057.y, _e8938.z).xy, _e8938.z);
                                                                phi_38475_ = (_e9042 + ((_e9060 * _e9063) * _e9069));
                                                                phi_38472_ = (_e9044 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e14117 = local_118;
                                                        phi_38469_ = _e14117;
                                                        phi_38466_ = (_e9039 + 1i);
                                                    }
                                                }
                                                let _e9075 = local_88;
                                                phi_38476_ = (_e9075 * select(0.0069444445f, 0.0625f, _e8999));
                                                break;
                                            }
                                        }
                                        let _e9078 = phi_38476_;
                                        phi_38477_ = _e9078;
                                        break;
                                    }
                                    let _e9079 = (_e8860 - _e8900);
                                    let _e9082 = global.member_21[3u];
                                    if (_e9079 >= u32(_e9082)) {
                                        phi_38477_ = 1f;
                                        break;
                                    }
                                    let _e9087 = global.member_27[_e9079];
                                    let _e9090 = global.member_28[_e9079];
                                    let _e9092 = _e9087.xyz;
                                    let _e9095 = (_e9087.w * length((_e1413 - _e9092)));
                                    let _e9098 = global.member_25[0u];
                                    let _e9104 = global.member_25[1u];
                                    let _e9108 = (((_e1413 + (_e1420 * (_e9095 * _e9098))) + (_e8874 * (_e9095 * _e9104))) - _e9092);
                                    let _e9109 = abs(_e9108);
                                    let _e9112 = (_e9109.x >= _e9109.y);
                                    phi_24438_ = _e9112;
                                    if _e9112 {
                                        phi_24438_ = (_e9109.x >= _e9109.z);
                                    }
                                    let _e9116 = phi_24438_;
                                    if _e9116 {
                                        phi_38453_ = select(1i, 0i, (_e9108.x > 0f));
                                        phi_38451_ = _e9109.x;
                                    } else {
                                        let _e9121 = (_e9109.y >= _e9109.z);
                                        if _e9121 {
                                            phi_38454_ = select(3i, 2i, (_e9108.y > 0f));
                                        } else {
                                            phi_38454_ = select(5i, 4i, (_e9108.z > 0f));
                                        }
                                        let _e9129 = phi_38454_;
                                        phi_38453_ = _e9129;
                                        phi_38451_ = select(_e9109.z, _e9109.y, _e9121);
                                    }
                                    let _e9132 = phi_38453_;
                                    let _e9134 = phi_38451_;
                                    if (_e9134 <= 0f) {
                                        phi_38477_ = 1f;
                                        break;
                                    }
                                    local_28 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e9137 = local_28[_e9132];
                                    local_29 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e9140 = local_29[_e9132];
                                    let _e9145 = global.member_24[2u];
                                    let _e9148 = (vec2<f32>(dot(_e9108, _e9137), dot(_e9108, _e9140)) / vec2((_e9134 * _e9145)));
                                    let _e9152 = (_e9090.z + (_e9090.w / _e9134));
                                    if (_e9152 > 1f) {
                                        phi_38477_ = 1f;
                                        break;
                                    }
                                    let _e9167 = global.member_24;
                                    let _e9168 = _e9167.xy;
                                    let _e9170 = (_e9090.xy + (vec2<f32>(f32((_e9132 - (i32(floor((f32(_e9132) / f32(3i)))) * 3i))), f32((_e9132 / 3i))) * _e9168));
                                    let _e9179 = global.member_22;
                                    let _e9180 = _e9179.xy;
                                    let _e9181 = (_e9180 * 0.5f);
                                    let _e9183 = (_e9170 + (vec2<f32>((0.5f + (0.5f * _e9148.x)), (0.5f - (0.5f * _e9148.y))) * _e9168));
                                    let _e9184 = (_e9170 + _e9181);
                                    let _e9186 = ((_e9170 + _e9168) - _e9181);
                                    let _e9191 = vec4<f32>(_e9184.x, _e9184.y, _e9186.x, _e9186.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e9195 = global.member_22[2u];
                                            let _e9196 = i32(_e9195);
                                            if (_e9196 <= 0i) {
                                                let _e9200 = clamp(_e9183, _e9191.xy, _e9191.zw);
                                                let _e9205 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9200.x, _e9200.y, _e9152).xy, _e9152);
                                                phi_38465_ = _e9205;
                                                break;
                                            }
                                            let _e9207 = ((_e9183 / _e9180) + vec2<f32>(0.5f, 0.5f));
                                            let _e9208 = floor(_e9207);
                                            let _e9209 = (_e9207 - _e9208);
                                            let _e9211 = (_e9196 == 1i);
                                            if _e9211 {
                                                let _e9212 = (_e9209 * 2f);
                                                local_24[0i] = (vec2<f32>(3f, 3f) - _e9212);
                                                local_24[1i] = (vec2<f32>(1f, 1f) + _e9212);
                                                let _e9218 = local_24[0i];
                                                local_25[0i] = (((vec2<f32>(2f, 2f) - _e9209) / _e9218) - vec2<f32>(1f, 1f));
                                                let _e9222 = local_24[1i];
                                                local_25[1i] = ((_e9209 / _e9222) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e9226 = (_e9209 * 3f);
                                                local_24[0i] = (vec2<f32>(4f, 4f) - _e9226);
                                                local_24[1i] = vec2<f32>(7f, 7f);
                                                local_24[2i] = (vec2<f32>(1f, 1f) + _e9226);
                                                let _e9234 = local_24[0i];
                                                local_25[0i] = (((vec2<f32>(3f, 3f) - (_e9209 * 2f)) / _e9234) - vec2<f32>(2f, 2f));
                                                let _e9239 = local_24[1i];
                                                local_25[1i] = ((vec2<f32>(3f, 3f) + _e9209) / _e9239);
                                                let _e9242 = local_24[2i];
                                                local_25[2i] = ((_e9209 / _e9242) + vec2<f32>(2f, 2f));
                                            }
                                            let _e9247 = select(3i, 2i, _e9211);
                                            phi_38458_ = 0f;
                                            phi_38455_ = 0i;
                                            loop {
                                                let _e9249 = phi_38458_;
                                                let _e9251 = phi_38455_;
                                                local_89 = _e9249;
                                                if (_e9251 < _e9247) {
                                                    phi_38464_ = _e9249;
                                                    phi_38461_ = 0i;
                                                    loop {
                                                        let _e9254 = phi_38464_;
                                                        let _e9256 = phi_38461_;
                                                        local_119 = _e9254;
                                                        if (_e9256 < _e9247) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9260 = local_25[_e9256][0u];
                                                            let _e9263 = local_25[_e9251][1u];
                                                            let _e9269 = clamp((_e9180 * ((_e9208 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9260, _e9263))), _e9191.xy, _e9191.zw);
                                                            let _e9272 = local_24[_e9256][0u];
                                                            let _e9275 = local_24[_e9251][1u];
                                                            let _e9281 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9269.x, _e9269.y, _e9152).xy, _e9152);
                                                            phi_38464_ = (_e9254 + ((_e9272 * _e9275) * _e9281));
                                                            phi_38461_ = (_e9256 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e14129 = local_119;
                                                    phi_38458_ = _e14129;
                                                    phi_38455_ = (_e9251 + 1i);
                                                }
                                            }
                                            let _e9287 = local_89;
                                            phi_38465_ = (_e9287 * select(0.0069444445f, 0.0625f, _e9211));
                                            break;
                                        }
                                    }
                                    let _e9290 = phi_38465_;
                                    phi_38477_ = _e9290;
                                    break;
                                }
                            }
                            let _e9292 = phi_38477_;
                            phi_38478_ = _e9292;
                        } else {
                            phi_38478_ = 1f;
                        }
                        let _e9294 = phi_38478_;
                        let _e9296 = dot(_e8080, _e8874);
                        let _e9298 = vec3<f32>(dot(_e8073, _e8874), _e9296, dot(_e8087, _e8874));
                        if _e8024 {
                            let _e9299 = clamp(_e9298, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e9303 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e9299 * _e9299)), vec3<f32>(0f, 0f, 0f)));
                            phi_38480_ = vec3<f32>(0f, 0f, 0f);
                            phi_38479_ = 0i;
                            loop {
                                let _e9305 = phi_38480_;
                                let _e9307 = phi_38479_;
                                local_90 = _e9305;
                                if (_e9307 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e9312 = local_3[_e9307];
                                    let _e9315 = local_2[_e9307];
                                    let _e9319 = local_3[_e9307];
                                    let _e9321 = local_2[_e9307];
                                    let _e9329 = local_1[_e9307];
                                    let _e9332 = local[_e9307];
                                    let _e9336 = local_1[_e9307];
                                    let _e9338 = local[_e9307];
                                    phi_38480_ = (_e9305 + ((((max(_e9299, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e9299 * _e9312) - (_e9303 * _e9315)), vec3<f32>(0f, 0f, 0f)) + max(((_e9299 * _e9319) + (_e9303 * _e9321)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e9299 * _e9329) - (_e9303 * _e9332)), vec3<f32>(0f, 0f, 0f)) + max(((_e9299 * _e9336) + (_e9303 * _e9338)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e9307 == 0i))));
                                    phi_38479_ = (_e9307 + 1i);
                                }
                            }
                            let _e9352 = local_90;
                            phi_38481_ = mix(max(_e9298, vec3<f32>(0f, 0f, 0f)), _e9352, _e8012);
                        } else {
                            phi_38481_ = vec3(max(_e9296, 0f));
                        }
                        let _e9357 = phi_38481_;
                        let _e9360 = (_e8842 + ((_e9357 * _e8895) * _e9294));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e9363 = normalize((_e8874 + _e1415));
                                let _e9365 = clamp(dot(_e8001, _e8874), 0f, 1f);
                                if (_e9365 <= 0f) {
                                    phi_38521_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e9368 = clamp(dot(_e8001, _e9363), 0f, 1f);
                                let _e9378 = global_23.member_2[0u];
                                let _e9380 = clamp((_e3972 * _e9378), 0.045f, 1f);
                                let _e9381 = (_e9380 * _e9380);
                                let _e9382 = (_e9381 * _e9381);
                                let _e9383 = (_e9368 * _e9368);
                                let _e9386 = ((_e9383 * (_e9382 - 1f)) + 1f);
                                let _e9390 = (_e8003 * _e8003);
                                let _e9391 = (1f - _e9382);
                                let _e9396 = (_e9365 * _e9365);
                                let _e9404 = ((_e9382 / ((3.1415927f * _e9386) * _e9386)) * (0.5f / max(((_e9365 * sqrt(((_e9390 * _e9391) + _e9382))) + (_e8003 * sqrt(((_e9396 * _e9391) + _e9382)))), 0.00001f)));
                                let _e9407 = global_23.member_2[3u];
                                phi_38520_ = _e9404;
                                if (_e9407 > 0.5f) {
                                    let _e9411 = global_23.member_2[1u];
                                    let _e9413 = clamp((_e3972 * _e9411), 0.045f, 1f);
                                    let _e9414 = (_e9413 * _e9413);
                                    let _e9415 = (_e9414 * _e9414);
                                    let _e9418 = ((_e9383 * (_e9415 - 1f)) + 1f);
                                    let _e9422 = (1f - _e9415);
                                    let _e9437 = global_23.member_2[2u];
                                    phi_38520_ = mix(_e9404, ((_e9415 / ((3.1415927f * _e9418) * _e9418)) * (0.5f / max(((_e9365 * sqrt(((_e9390 * _e9422) + _e9415))) + (_e8003 * sqrt(((_e9396 * _e9422) + _e9415)))), 0.00001f))), _e9437);
                                }
                                let _e9440 = phi_38520_;
                                phi_38521_ = ((_e8007 + ((vec3<f32>(1f, 1f, 1f) - _e8007) * pow((1f - clamp(dot(_e1415, _e9363), 0f, 1f)), 5f))) * ((_e9440 * 3.1415927f) * _e9365));
                                break;
                            }
                        }
                        let _e9445 = phi_38521_;
                        local_116 = (_e8840 + ((_e9445 * _e8895) * _e9294));
                        phi_21700_ = _e8030;
                        if _e8030 {
                            phi_21700_ = (dot(_e1420, _e8874) < 0.35f);
                        }
                        let _e9452 = phi_21700_;
                        phi_40133_ = _e9360;
                        if _e9452 {
                            if _e1423 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e9456 = global.member_21[2u];
                                        let _e9459 = global.member_21[3u];
                                        if (_e8860 >= u32((_e9456 + _e9459))) {
                                            let _e9466 = global_23.member_1[1u];
                                            let _e9469 = ((1200f / _e8041) / (0.6f + (6f * _e9466)));
                                            let _e9471 = (-(_e9469) * _e9469);
                                            phi_38632_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9471 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9471 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9471 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9471 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9471 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9471 * 0.13495277f))));
                                            break;
                                        }
                                        let _e9496 = (_e1413 - (_e1420 * 0.004f));
                                        let _e9498 = (_e9496 + (_e8874 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e9500 = u32(_e9456);
                                                let _e9501 = (_e8860 < _e9500);
                                                local_93 = _e9501;
                                                local_95 = _e9500;
                                                if _e9501 {
                                                    let _e9504 = global.member_26[_e8860];
                                                    let _e9507 = global.member_15[_e8860];
                                                    let _e9516 = (_e9504.z * max((_e9507 * vec4<f32>(_e9498.x, _e9498.y, _e9498.z, 1f)).w, 0f));
                                                    let _e9519 = global.member_25[0u];
                                                    let _e9525 = global.member_25[1u];
                                                    let _e9528 = ((_e9498 + (_e1420 * (_e9516 * _e9519))) + (_e8874 * (_e9516 * _e9525)));
                                                    let _e9533 = (_e9507 * vec4<f32>(_e9528.x, _e9528.y, _e9528.z, 1f));
                                                    if (_e9533.w <= 0f) {
                                                        phi_38569_ = 1f;
                                                        break;
                                                    }
                                                    let _e9538 = (_e9533.xyz / vec3(_e9533.w));
                                                    let _e9540 = (_e9538.x < 0f);
                                                    phi_25508_ = _e9540;
                                                    if !(_e9540) {
                                                        phi_25508_ = (_e9538.x > 1f);
                                                    }
                                                    let _e9544 = phi_25508_;
                                                    phi_25515_ = _e9544;
                                                    if !(_e9544) {
                                                        phi_25515_ = (_e9538.y < 0f);
                                                    }
                                                    let _e9549 = phi_25515_;
                                                    phi_25522_ = _e9549;
                                                    if !(_e9549) {
                                                        phi_25522_ = (_e9538.y > 1f);
                                                    }
                                                    let _e9554 = phi_25522_;
                                                    phi_25529_ = _e9554;
                                                    if !(_e9554) {
                                                        phi_25529_ = (_e9538.z > 1f);
                                                    }
                                                    let _e9559 = phi_25529_;
                                                    if _e9559 {
                                                        phi_38569_ = 1f;
                                                        break;
                                                    }
                                                    let _e9562 = _e9504.xy;
                                                    let _e9564 = global.member_23;
                                                    let _e9565 = _e9564.zw;
                                                    let _e9567 = global.member_22;
                                                    let _e9568 = _e9567.xy;
                                                    let _e9569 = (_e9568 * 0.5f);
                                                    let _e9571 = (_e9562 + (_e9538.xy * _e9565));
                                                    let _e9572 = (_e9562 + _e9569);
                                                    let _e9574 = ((_e9562 + _e9565) - _e9569);
                                                    let _e9579 = vec4<f32>(_e9572.x, _e9572.y, _e9574.x, _e9574.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e9583 = global.member_22[2u];
                                                            let _e9584 = i32(_e9583);
                                                            if (_e9584 <= 0i) {
                                                                let _e9588 = clamp(_e9571, _e9579.xy, _e9579.zw);
                                                                let _e9593 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9588.x, _e9588.y, _e9538.z).xy, _e9538.z);
                                                                phi_38568_ = _e9593;
                                                                break;
                                                            }
                                                            let _e9595 = ((_e9571 / _e9568) + vec2<f32>(0.5f, 0.5f));
                                                            let _e9596 = floor(_e9595);
                                                            let _e9597 = (_e9595 - _e9596);
                                                            let _e9599 = (_e9584 == 1i);
                                                            if _e9599 {
                                                                let _e9600 = (_e9597 * 2f);
                                                                local_18[0i] = (vec2<f32>(3f, 3f) - _e9600);
                                                                local_18[1i] = (vec2<f32>(1f, 1f) + _e9600);
                                                                let _e9606 = local_18[0i];
                                                                local_19[0i] = (((vec2<f32>(2f, 2f) - _e9597) / _e9606) - vec2<f32>(1f, 1f));
                                                                let _e9610 = local_18[1i];
                                                                local_19[1i] = ((_e9597 / _e9610) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e9614 = (_e9597 * 3f);
                                                                local_18[0i] = (vec2<f32>(4f, 4f) - _e9614);
                                                                local_18[1i] = vec2<f32>(7f, 7f);
                                                                local_18[2i] = (vec2<f32>(1f, 1f) + _e9614);
                                                                let _e9622 = local_18[0i];
                                                                local_19[0i] = (((vec2<f32>(3f, 3f) - (_e9597 * 2f)) / _e9622) - vec2<f32>(2f, 2f));
                                                                let _e9627 = local_18[1i];
                                                                local_19[1i] = ((vec2<f32>(3f, 3f) + _e9597) / _e9627);
                                                                let _e9630 = local_18[2i];
                                                                local_19[2i] = ((_e9597 / _e9630) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e9635 = select(3i, 2i, _e9599);
                                                            phi_38561_ = 0f;
                                                            phi_38558_ = 0i;
                                                            loop {
                                                                let _e9637 = phi_38561_;
                                                                let _e9639 = phi_38558_;
                                                                local_91 = _e9637;
                                                                if (_e9639 < _e9635) {
                                                                    phi_38567_ = _e9637;
                                                                    phi_38564_ = 0i;
                                                                    loop {
                                                                        let _e9642 = phi_38567_;
                                                                        let _e9644 = phi_38564_;
                                                                        local_120 = _e9642;
                                                                        if (_e9644 < _e9635) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e9648 = local_19[_e9644][0u];
                                                                            let _e9651 = local_19[_e9639][1u];
                                                                            let _e9657 = clamp((_e9568 * ((_e9596 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9648, _e9651))), _e9579.xy, _e9579.zw);
                                                                            let _e9660 = local_18[_e9644][0u];
                                                                            let _e9663 = local_18[_e9639][1u];
                                                                            let _e9669 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9657.x, _e9657.y, _e9538.z).xy, _e9538.z);
                                                                            phi_38567_ = (_e9642 + ((_e9660 * _e9663) * _e9669));
                                                                            phi_38564_ = (_e9644 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e14150 = local_120;
                                                                    phi_38561_ = _e14150;
                                                                    phi_38558_ = (_e9639 + 1i);
                                                                }
                                                            }
                                                            let _e9675 = local_91;
                                                            phi_38568_ = (_e9675 * select(0.0069444445f, 0.0625f, _e9599));
                                                            break;
                                                        }
                                                    }
                                                    let _e9678 = phi_38568_;
                                                    phi_38569_ = _e9678;
                                                    break;
                                                }
                                                let _e9679 = (_e8860 - _e9500);
                                                if (_e9679 >= u32(_e9459)) {
                                                    phi_38569_ = 1f;
                                                    break;
                                                }
                                                let _e9684 = global.member_27[_e9679];
                                                let _e9687 = global.member_28[_e9679];
                                                let _e9689 = _e9684.xyz;
                                                let _e9692 = (_e9684.w * length((_e9498 - _e9689)));
                                                let _e9695 = global.member_25[0u];
                                                let _e9701 = global.member_25[1u];
                                                let _e9705 = (((_e9498 + (_e1420 * (_e9692 * _e9695))) + (_e8874 * (_e9692 * _e9701))) - _e9689);
                                                let _e9706 = abs(_e9705);
                                                let _e9709 = (_e9706.x >= _e9706.y);
                                                phi_25599_ = _e9709;
                                                if _e9709 {
                                                    phi_25599_ = (_e9706.x >= _e9706.z);
                                                }
                                                let _e9713 = phi_25599_;
                                                if _e9713 {
                                                    phi_38545_ = select(1i, 0i, (_e9705.x > 0f));
                                                    phi_38543_ = _e9706.x;
                                                } else {
                                                    let _e9718 = (_e9706.y >= _e9706.z);
                                                    if _e9718 {
                                                        phi_38546_ = select(3i, 2i, (_e9705.y > 0f));
                                                    } else {
                                                        phi_38546_ = select(5i, 4i, (_e9705.z > 0f));
                                                    }
                                                    let _e9726 = phi_38546_;
                                                    phi_38545_ = _e9726;
                                                    phi_38543_ = select(_e9706.z, _e9706.y, _e9718);
                                                }
                                                let _e9729 = phi_38545_;
                                                let _e9731 = phi_38543_;
                                                if (_e9731 <= 0f) {
                                                    phi_38569_ = 1f;
                                                    break;
                                                }
                                                local_20 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e9734 = local_20[_e9729];
                                                local_21 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e9737 = local_21[_e9729];
                                                let _e9742 = global.member_24[2u];
                                                let _e9745 = (vec2<f32>(dot(_e9705, _e9734), dot(_e9705, _e9737)) / vec2((_e9731 * _e9742)));
                                                let _e9749 = (_e9687.z + (_e9687.w / _e9731));
                                                if (_e9749 > 1f) {
                                                    phi_38569_ = 1f;
                                                    break;
                                                }
                                                let _e9764 = global.member_24;
                                                let _e9765 = _e9764.xy;
                                                let _e9767 = (_e9687.xy + (vec2<f32>(f32((_e9729 - (i32(floor((f32(_e9729) / f32(3i)))) * 3i))), f32((_e9729 / 3i))) * _e9765));
                                                let _e9776 = global.member_22;
                                                let _e9777 = _e9776.xy;
                                                let _e9778 = (_e9777 * 0.5f);
                                                let _e9780 = (_e9767 + (vec2<f32>((0.5f + (0.5f * _e9745.x)), (0.5f - (0.5f * _e9745.y))) * _e9765));
                                                let _e9781 = (_e9767 + _e9778);
                                                let _e9783 = ((_e9767 + _e9765) - _e9778);
                                                let _e9788 = vec4<f32>(_e9781.x, _e9781.y, _e9783.x, _e9783.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e9792 = global.member_22[2u];
                                                        let _e9793 = i32(_e9792);
                                                        if (_e9793 <= 0i) {
                                                            let _e9797 = clamp(_e9780, _e9788.xy, _e9788.zw);
                                                            let _e9802 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9797.x, _e9797.y, _e9749).xy, _e9749);
                                                            phi_38557_ = _e9802;
                                                            break;
                                                        }
                                                        let _e9804 = ((_e9780 / _e9777) + vec2<f32>(0.5f, 0.5f));
                                                        let _e9805 = floor(_e9804);
                                                        let _e9806 = (_e9804 - _e9805);
                                                        let _e9808 = (_e9793 == 1i);
                                                        if _e9808 {
                                                            let _e9809 = (_e9806 * 2f);
                                                            local_16[0i] = (vec2<f32>(3f, 3f) - _e9809);
                                                            local_16[1i] = (vec2<f32>(1f, 1f) + _e9809);
                                                            let _e9815 = local_16[0i];
                                                            local_17[0i] = (((vec2<f32>(2f, 2f) - _e9806) / _e9815) - vec2<f32>(1f, 1f));
                                                            let _e9819 = local_16[1i];
                                                            local_17[1i] = ((_e9806 / _e9819) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e9823 = (_e9806 * 3f);
                                                            local_16[0i] = (vec2<f32>(4f, 4f) - _e9823);
                                                            local_16[1i] = vec2<f32>(7f, 7f);
                                                            local_16[2i] = (vec2<f32>(1f, 1f) + _e9823);
                                                            let _e9831 = local_16[0i];
                                                            local_17[0i] = (((vec2<f32>(3f, 3f) - (_e9806 * 2f)) / _e9831) - vec2<f32>(2f, 2f));
                                                            let _e9836 = local_16[1i];
                                                            local_17[1i] = ((vec2<f32>(3f, 3f) + _e9806) / _e9836);
                                                            let _e9839 = local_16[2i];
                                                            local_17[2i] = ((_e9806 / _e9839) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e9844 = select(3i, 2i, _e9808);
                                                        phi_38550_ = 0f;
                                                        phi_38547_ = 0i;
                                                        loop {
                                                            let _e9846 = phi_38550_;
                                                            let _e9848 = phi_38547_;
                                                            local_92 = _e9846;
                                                            if (_e9848 < _e9844) {
                                                                phi_38556_ = _e9846;
                                                                phi_38553_ = 0i;
                                                                loop {
                                                                    let _e9851 = phi_38556_;
                                                                    let _e9853 = phi_38553_;
                                                                    local_121 = _e9851;
                                                                    if (_e9853 < _e9844) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e9857 = local_17[_e9853][0u];
                                                                        let _e9860 = local_17[_e9848][1u];
                                                                        let _e9866 = clamp((_e9777 * ((_e9805 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9857, _e9860))), _e9788.xy, _e9788.zw);
                                                                        let _e9869 = local_16[_e9853][0u];
                                                                        let _e9872 = local_16[_e9848][1u];
                                                                        let _e9878 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9866.x, _e9866.y, _e9749).xy, _e9749);
                                                                        phi_38556_ = (_e9851 + ((_e9869 * _e9872) * _e9878));
                                                                        phi_38553_ = (_e9853 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e14162 = local_121;
                                                                phi_38550_ = _e14162;
                                                                phi_38547_ = (_e9848 + 1i);
                                                            }
                                                        }
                                                        let _e9884 = local_92;
                                                        phi_38557_ = (_e9884 * select(0.0069444445f, 0.0625f, _e9808));
                                                        break;
                                                    }
                                                }
                                                let _e9887 = phi_38557_;
                                                phi_38569_ = _e9887;
                                                break;
                                            }
                                        }
                                        let _e9889 = phi_38569_;
                                        if (_e9889 <= 0f) {
                                            phi_38632_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_38572_ = vec3<f32>(1f, 1f, 1f);
                                        phi_38571_ = vec3<f32>(0f, 0f, 0f);
                                        phi_38570_ = 0i;
                                        loop {
                                            let _e9892 = phi_38572_;
                                            let _e9894 = phi_38571_;
                                            let _e9896 = phi_38570_;
                                            local_126 = _e9894;
                                            if (_e9896 < 4i) {
                                                local_22 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e9899 = local_22[_e9896];
                                                let _e9903 = global_23.member_1[1u];
                                                let _e9906 = ((_e9899 * 1000f) / (0.6f + (6f * _e9903)));
                                                let _e9908 = (-(_e9906) * _e9906);
                                                let _e9931 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9908 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9908 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9908 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9908 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9908 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9908 * 0.13495277f))));
                                                local_23 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e9934 = local_23[_e9896];
                                                let _e9936 = (_e9496 + (_e8874 * _e9934));
                                                local_122 = _e9931;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e9939 = local_93;
                                                        if _e9939 {
                                                            let _e9942 = global.member_26[_e8860];
                                                            let _e9945 = global.member_15[_e8860];
                                                            let _e9954 = (_e9942.z * max((_e9945 * vec4<f32>(_e9936.x, _e9936.y, _e9936.z, 1f)).w, 0f));
                                                            let _e9957 = global.member_25[0u];
                                                            let _e9963 = global.member_25[1u];
                                                            let _e9966 = ((_e9936 + (_e1420 * (_e9954 * _e9957))) + (_e8874 * (_e9954 * _e9963)));
                                                            let _e9971 = (_e9945 * vec4<f32>(_e9966.x, _e9966.y, _e9966.z, 1f));
                                                            if (_e9971.w <= 0f) {
                                                                phi_38599_ = 1f;
                                                                break;
                                                            }
                                                            let _e9976 = (_e9971.xyz / vec3(_e9971.w));
                                                            let _e9978 = (_e9976.x < 0f);
                                                            phi_26265_ = _e9978;
                                                            if !(_e9978) {
                                                                phi_26265_ = (_e9976.x > 1f);
                                                            }
                                                            let _e9982 = phi_26265_;
                                                            phi_26272_ = _e9982;
                                                            if !(_e9982) {
                                                                phi_26272_ = (_e9976.y < 0f);
                                                            }
                                                            let _e9987 = phi_26272_;
                                                            phi_26279_ = _e9987;
                                                            if !(_e9987) {
                                                                phi_26279_ = (_e9976.y > 1f);
                                                            }
                                                            let _e9992 = phi_26279_;
                                                            phi_26286_ = _e9992;
                                                            if !(_e9992) {
                                                                phi_26286_ = (_e9976.z > 1f);
                                                            }
                                                            let _e9997 = phi_26286_;
                                                            if _e9997 {
                                                                phi_38599_ = 1f;
                                                                break;
                                                            }
                                                            let _e10000 = _e9942.xy;
                                                            let _e10002 = global.member_23;
                                                            let _e10003 = _e10002.zw;
                                                            let _e10005 = global.member_22;
                                                            let _e10006 = _e10005.xy;
                                                            let _e10007 = (_e10006 * 0.5f);
                                                            let _e10009 = (_e10000 + (_e9976.xy * _e10003));
                                                            let _e10010 = (_e10000 + _e10007);
                                                            let _e10012 = ((_e10000 + _e10003) - _e10007);
                                                            let _e10017 = vec4<f32>(_e10010.x, _e10010.y, _e10012.x, _e10012.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e10021 = global.member_22[2u];
                                                                    let _e10022 = i32(_e10021);
                                                                    if (_e10022 <= 0i) {
                                                                        let _e10026 = clamp(_e10009, _e10017.xy, _e10017.zw);
                                                                        let _e10031 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10026.x, _e10026.y, _e9976.z).xy, _e9976.z);
                                                                        phi_38598_ = _e10031;
                                                                        break;
                                                                    }
                                                                    let _e10033 = ((_e10009 / _e10006) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e10034 = floor(_e10033);
                                                                    let _e10035 = (_e10033 - _e10034);
                                                                    let _e10037 = (_e10022 == 1i);
                                                                    if _e10037 {
                                                                        let _e10038 = (_e10035 * 2f);
                                                                        local_12[0i] = (vec2<f32>(3f, 3f) - _e10038);
                                                                        local_12[1i] = (vec2<f32>(1f, 1f) + _e10038);
                                                                        let _e10044 = local_12[0i];
                                                                        local_13[0i] = (((vec2<f32>(2f, 2f) - _e10035) / _e10044) - vec2<f32>(1f, 1f));
                                                                        let _e10048 = local_12[1i];
                                                                        local_13[1i] = ((_e10035 / _e10048) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e10052 = (_e10035 * 3f);
                                                                        local_12[0i] = (vec2<f32>(4f, 4f) - _e10052);
                                                                        local_12[1i] = vec2<f32>(7f, 7f);
                                                                        local_12[2i] = (vec2<f32>(1f, 1f) + _e10052);
                                                                        let _e10060 = local_12[0i];
                                                                        local_13[0i] = (((vec2<f32>(3f, 3f) - (_e10035 * 2f)) / _e10060) - vec2<f32>(2f, 2f));
                                                                        let _e10065 = local_12[1i];
                                                                        local_13[1i] = ((vec2<f32>(3f, 3f) + _e10035) / _e10065);
                                                                        let _e10068 = local_12[2i];
                                                                        local_13[2i] = ((_e10035 / _e10068) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e10073 = select(3i, 2i, _e10037);
                                                                    phi_38591_ = 0f;
                                                                    phi_38588_ = 0i;
                                                                    loop {
                                                                        let _e10075 = phi_38591_;
                                                                        let _e10077 = phi_38588_;
                                                                        local_94 = _e10075;
                                                                        if (_e10077 < _e10073) {
                                                                            phi_38597_ = _e10075;
                                                                            phi_38594_ = 0i;
                                                                            loop {
                                                                                let _e10080 = phi_38597_;
                                                                                let _e10082 = phi_38594_;
                                                                                local_124 = _e10080;
                                                                                if (_e10082 < _e10073) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e10086 = local_13[_e10082][0u];
                                                                                    let _e10089 = local_13[_e10077][1u];
                                                                                    let _e10095 = clamp((_e10006 * ((_e10034 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10086, _e10089))), _e10017.xy, _e10017.zw);
                                                                                    let _e10098 = local_12[_e10082][0u];
                                                                                    let _e10101 = local_12[_e10077][1u];
                                                                                    let _e10107 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10095.x, _e10095.y, _e9976.z).xy, _e9976.z);
                                                                                    phi_38597_ = (_e10080 + ((_e10098 * _e10101) * _e10107));
                                                                                    phi_38594_ = (_e10082 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e14183 = local_124;
                                                                            phi_38591_ = _e14183;
                                                                            phi_38588_ = (_e10077 + 1i);
                                                                        }
                                                                    }
                                                                    let _e10113 = local_94;
                                                                    phi_38598_ = (_e10113 * select(0.0069444445f, 0.0625f, _e10037));
                                                                    break;
                                                                }
                                                            }
                                                            let _e10116 = phi_38598_;
                                                            phi_38599_ = _e10116;
                                                            break;
                                                        }
                                                        let _e10118 = local_95;
                                                        let _e10119 = (_e8860 - _e10118);
                                                        if (_e10119 >= u32(_e9459)) {
                                                            phi_38599_ = 1f;
                                                            break;
                                                        }
                                                        let _e10124 = global.member_27[_e10119];
                                                        let _e10127 = global.member_28[_e10119];
                                                        let _e10129 = _e10124.xyz;
                                                        let _e10132 = (_e10124.w * length((_e9936 - _e10129)));
                                                        let _e10135 = global.member_25[0u];
                                                        let _e10141 = global.member_25[1u];
                                                        let _e10145 = (((_e9936 + (_e1420 * (_e10132 * _e10135))) + (_e8874 * (_e10132 * _e10141))) - _e10129);
                                                        let _e10146 = abs(_e10145);
                                                        let _e10149 = (_e10146.x >= _e10146.y);
                                                        phi_26356_ = _e10149;
                                                        if _e10149 {
                                                            phi_26356_ = (_e10146.x >= _e10146.z);
                                                        }
                                                        let _e10153 = phi_26356_;
                                                        if _e10153 {
                                                            phi_38575_ = select(1i, 0i, (_e10145.x > 0f));
                                                            phi_38573_ = _e10146.x;
                                                        } else {
                                                            let _e10158 = (_e10146.y >= _e10146.z);
                                                            if _e10158 {
                                                                phi_38576_ = select(3i, 2i, (_e10145.y > 0f));
                                                            } else {
                                                                phi_38576_ = select(5i, 4i, (_e10145.z > 0f));
                                                            }
                                                            let _e10166 = phi_38576_;
                                                            phi_38575_ = _e10166;
                                                            phi_38573_ = select(_e10146.z, _e10146.y, _e10158);
                                                        }
                                                        let _e10169 = phi_38575_;
                                                        let _e10171 = phi_38573_;
                                                        if (_e10171 <= 0f) {
                                                            phi_38599_ = 1f;
                                                            break;
                                                        }
                                                        local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e10174 = local_14[_e10169];
                                                        local_15 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e10177 = local_15[_e10169];
                                                        let _e10182 = global.member_24[2u];
                                                        let _e10185 = (vec2<f32>(dot(_e10145, _e10174), dot(_e10145, _e10177)) / vec2((_e10171 * _e10182)));
                                                        let _e10189 = (_e10127.z + (_e10127.w / _e10171));
                                                        if (_e10189 > 1f) {
                                                            phi_38599_ = 1f;
                                                            break;
                                                        }
                                                        let _e10204 = global.member_24;
                                                        let _e10205 = _e10204.xy;
                                                        let _e10207 = (_e10127.xy + (vec2<f32>(f32((_e10169 - (i32(floor((f32(_e10169) / f32(3i)))) * 3i))), f32((_e10169 / 3i))) * _e10205));
                                                        let _e10216 = global.member_22;
                                                        let _e10217 = _e10216.xy;
                                                        let _e10218 = (_e10217 * 0.5f);
                                                        let _e10220 = (_e10207 + (vec2<f32>((0.5f + (0.5f * _e10185.x)), (0.5f - (0.5f * _e10185.y))) * _e10205));
                                                        let _e10221 = (_e10207 + _e10218);
                                                        let _e10223 = ((_e10207 + _e10205) - _e10218);
                                                        let _e10228 = vec4<f32>(_e10221.x, _e10221.y, _e10223.x, _e10223.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e10232 = global.member_22[2u];
                                                                let _e10233 = i32(_e10232);
                                                                if (_e10233 <= 0i) {
                                                                    let _e10237 = clamp(_e10220, _e10228.xy, _e10228.zw);
                                                                    let _e10242 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10237.x, _e10237.y, _e10189).xy, _e10189);
                                                                    phi_38587_ = _e10242;
                                                                    break;
                                                                }
                                                                let _e10244 = ((_e10220 / _e10217) + vec2<f32>(0.5f, 0.5f));
                                                                let _e10245 = floor(_e10244);
                                                                let _e10246 = (_e10244 - _e10245);
                                                                let _e10248 = (_e10233 == 1i);
                                                                if _e10248 {
                                                                    let _e10249 = (_e10246 * 2f);
                                                                    local_10[0i] = (vec2<f32>(3f, 3f) - _e10249);
                                                                    local_10[1i] = (vec2<f32>(1f, 1f) + _e10249);
                                                                    let _e10255 = local_10[0i];
                                                                    local_11[0i] = (((vec2<f32>(2f, 2f) - _e10246) / _e10255) - vec2<f32>(1f, 1f));
                                                                    let _e10259 = local_10[1i];
                                                                    local_11[1i] = ((_e10246 / _e10259) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e10263 = (_e10246 * 3f);
                                                                    local_10[0i] = (vec2<f32>(4f, 4f) - _e10263);
                                                                    local_10[1i] = vec2<f32>(7f, 7f);
                                                                    local_10[2i] = (vec2<f32>(1f, 1f) + _e10263);
                                                                    let _e10271 = local_10[0i];
                                                                    local_11[0i] = (((vec2<f32>(3f, 3f) - (_e10246 * 2f)) / _e10271) - vec2<f32>(2f, 2f));
                                                                    let _e10276 = local_10[1i];
                                                                    local_11[1i] = ((vec2<f32>(3f, 3f) + _e10246) / _e10276);
                                                                    let _e10279 = local_10[2i];
                                                                    local_11[2i] = ((_e10246 / _e10279) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e10284 = select(3i, 2i, _e10248);
                                                                phi_38580_ = 0f;
                                                                phi_38577_ = 0i;
                                                                loop {
                                                                    let _e10286 = phi_38580_;
                                                                    let _e10288 = phi_38577_;
                                                                    local_96 = _e10286;
                                                                    if (_e10288 < _e10284) {
                                                                        phi_38586_ = _e10286;
                                                                        phi_38583_ = 0i;
                                                                        loop {
                                                                            let _e10291 = phi_38586_;
                                                                            let _e10293 = phi_38583_;
                                                                            local_125 = _e10291;
                                                                            if (_e10293 < _e10284) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e10297 = local_11[_e10293][0u];
                                                                                let _e10300 = local_11[_e10288][1u];
                                                                                let _e10306 = clamp((_e10217 * ((_e10245 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10297, _e10300))), _e10228.xy, _e10228.zw);
                                                                                let _e10309 = local_10[_e10293][0u];
                                                                                let _e10312 = local_10[_e10288][1u];
                                                                                let _e10318 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10306.x, _e10306.y, _e10189).xy, _e10189);
                                                                                phi_38586_ = (_e10291 + ((_e10309 * _e10312) * _e10318));
                                                                                phi_38583_ = (_e10293 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e14196 = local_125;
                                                                        phi_38580_ = _e14196;
                                                                        phi_38577_ = (_e10288 + 1i);
                                                                    }
                                                                }
                                                                let _e10324 = local_96;
                                                                phi_38587_ = (_e10324 * select(0.0069444445f, 0.0625f, _e10248));
                                                                break;
                                                            }
                                                        }
                                                        let _e10327 = phi_38587_;
                                                        phi_38599_ = _e10327;
                                                        break;
                                                    }
                                                }
                                                let _e10329 = phi_38599_;
                                                local_123 = (_e9894 + ((_e9892 - _e9931) * _e10329));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e14171 = local_122;
                                                phi_38572_ = _e14171;
                                                let _e14174 = local_123;
                                                phi_38571_ = _e14174;
                                                phi_38570_ = (_e9896 + 1i);
                                            }
                                        }
                                        let _e14205 = local_126;
                                        phi_38632_ = _e14205;
                                        break;
                                    }
                                }
                                let _e10334 = phi_38632_;
                                phi_38633_ = _e10334;
                            } else {
                                let _e10338 = global_23.member_1[1u];
                                let _e10341 = ((1200f / _e8041) / (0.6f + (6f * _e10338)));
                                let _e10343 = (-(_e10341) * _e10341);
                                phi_38633_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e10343 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e10343 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e10343 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e10343 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e10343 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e10343 * 0.13495277f))));
                            }
                            let _e10368 = phi_38633_;
                            phi_40133_ = (_e9360 + ((_e10368 * _e8895) * ((clamp((0.3f - dot(_e1420, _e8874)), 0f, 1f) * _e8029) * 2f)));
                        }
                        let _e10378 = phi_40133_;
                        local_117 = _e10378;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e14106 = local_116;
                        phi_38424_ = _e14106;
                        let _e14109 = local_117;
                        phi_38366_ = _e14109;
                        phi_38184_ = (_e8844 + bitcast<u32>(1i));
                    }
                }
                let _e14210 = local_127;
                phi_38399_ = _e14210;
                let _e14213 = local_128;
                phi_38364_ = _e14213;
            }
            let _e10382 = phi_38399_;
            let _e10384 = phi_38364_;
            let _e10387 = global_23.member_2[0u];
            let _e10390 = global_23.member_2[1u];
            let _e10393 = global_23.member_2[2u];
            let _e10396 = clamp((_e3972 * mix(_e10387, _e10390, _e10393)), 0.045f, 1f);
            let _e10398 = reflect(-(_e1415), _e8001);
            let _e10401 = global.member_29[0u];
            let _e10402 = (_e10401 > 0.5f);
            if _e10402 {
                let _e10404 = global.member_29;
                let _e10411 = ((_e10404.z * _e8001.x) - (_e10404.w * _e8001.z));
                let _e10415 = ((_e10404.w * _e8001.x) + (_e10404.z * _e8001.z));
                let _e10419 = (1.092548f * _e10411);
                local_9 = array<f32, 9>(0.282095f, (0.488603f * _e8001.y), (0.488603f * _e10415), (0.488603f * _e10411), (_e10419 * _e8001.y), ((1.092548f * _e8001.y) * _e10415), (0.315392f * (((3f * _e10415) * _e10415) - 1f)), (_e10419 * _e10415), (0.546274f * ((_e10411 * _e10411) - (_e8001.y * _e8001.y))));
                phi_38214_ = vec3<f32>(0f, 0f, 0f);
                phi_38213_ = 0i;
                loop {
                    let _e10434 = phi_38214_;
                    let _e10436 = phi_38213_;
                    local_97 = _e10434;
                    if (_e10436 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e10440 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e10436, 0i)), 0i);
                        let _e10443 = local_9[_e10436];
                        phi_38214_ = (_e10434 + (_e10440.xyz * _e10443));
                        phi_38213_ = (_e10436 + 1i);
                    }
                }
                let _e10448 = local_97;
                let _e10452 = global.member_29[1u];
                let _e10470 = vec2<f32>(((atan2(((_e10404.z * _e10398.x) - (_e10404.w * _e10398.z)), -(((_e10404.w * _e10398.x) + (_e10404.z * _e10398.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e10398.y, -1f, 1f)) * 0.31830987f));
                let _e10471 = (_e10396 * 5f);
                let _e10473 = min(i32(_e10471), 4i);
                local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e10475 = local_7[_e10473];
                let _e10479 = ((_e10470 * vec2<f32>(_e10475.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e10480 = floor(_e10479);
                let _e10481 = (_e10479 - _e10480);
                let _e10483 = i32(_e10480.x);
                let _e10485 = i32(_e10480.y);
                phi_38215_ = _e10483;
                if (_e10483 < 0i) {
                    phi_38215_ = (_e10483 + _e10475.z);
                }
                let _e10490 = phi_38215_;
                phi_38216_ = _e10490;
                if (_e10490 >= _e10475.z) {
                    phi_38216_ = (_e10490 - _e10475.z);
                }
                let _e10495 = phi_38216_;
                let _e10496 = (_e10495 + 1i);
                let _e10498 = select(_e10496, 0i, (_e10496 == _e10475.z));
                let _e10502 = min((_e10485 + 1i), (_e10475.w - 1i));
                let _e10503 = max(_e10485, 0i);
                let _e10504 = _e10475.xy;
                let _e10507 = textureLoad(global_4, (_e10504 + vec2<i32>(_e10495, _e10503)), 0i);
                let _e10511 = textureLoad(global_4, (_e10504 + vec2<i32>(_e10498, _e10503)), 0i);
                let _e10515 = textureLoad(global_4, (_e10504 + vec2<i32>(_e10495, _e10502)), 0i);
                let _e10519 = textureLoad(global_4, (_e10504 + vec2<i32>(_e10498, _e10502)), 0i);
                let _e10522 = vec3(_e10481.x);
                local_8 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e10530 = local_8[(_e10473 + 1i)];
                let _e10534 = ((_e10470 * vec2<f32>(_e10530.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e10535 = floor(_e10534);
                let _e10536 = (_e10534 - _e10535);
                let _e10538 = i32(_e10535.x);
                let _e10540 = i32(_e10535.y);
                phi_38222_ = _e10538;
                if (_e10538 < 0i) {
                    phi_38222_ = (_e10538 + _e10530.z);
                }
                let _e10545 = phi_38222_;
                phi_38223_ = _e10545;
                if (_e10545 >= _e10530.z) {
                    phi_38223_ = (_e10545 - _e10530.z);
                }
                let _e10550 = phi_38223_;
                let _e10551 = (_e10550 + 1i);
                let _e10553 = select(_e10551, 0i, (_e10551 == _e10530.z));
                let _e10557 = min((_e10540 + 1i), (_e10530.w - 1i));
                let _e10558 = max(_e10540, 0i);
                let _e10559 = _e10530.xy;
                let _e10562 = textureLoad(global_4, (_e10559 + vec2<i32>(_e10550, _e10558)), 0i);
                let _e10566 = textureLoad(global_4, (_e10559 + vec2<i32>(_e10553, _e10558)), 0i);
                let _e10570 = textureLoad(global_4, (_e10559 + vec2<i32>(_e10550, _e10557)), 0i);
                let _e10574 = textureLoad(global_4, (_e10559 + vec2<i32>(_e10553, _e10557)), 0i);
                let _e10577 = vec3(_e10536.x);
                phi_38239_ = (mix(mix(mix(_e10507.xyz, _e10511.xyz, _e10522), mix(_e10515.xyz, _e10519.xyz, _e10522), vec3(_e10481.y)), mix(mix(_e10562.xyz, _e10566.xyz, _e10577), mix(_e10570.xyz, _e10574.xyz, _e10577), vec3(_e10536.y)), vec3((_e10471 - f32(_e10473)))) * _e10452);
                phi_38229_ = (max(_e10448, vec3<f32>(0f, 0f, 0f)) * _e10452);
            } else {
                let _e10589 = global.member_9;
                let _e10590 = _e10589.xyz;
                let _e10592 = global.member_8;
                let _e10593 = _e10592.xyz;
                let _e10601 = global.member_8[3u];
                let _e10602 = (mix(_e10590, _e10593, vec3(((_e8001.y * 0.5f) + 0.5f))) * _e10601);
                phi_38239_ = mix((mix(_e10590, _e10593, vec3(((_e10398.y * 0.5f) + 0.5f))) * _e10601), _e10602, vec3(_e10396));
                phi_38229_ = _e10602;
            }
            let _e10612 = phi_38239_;
            let _e10614 = phi_38229_;
            let _e10617 = global.member_34[1u];
            phi_38330_ = _e10614;
            if (_e10617 > 0.5f) {
                let _e10622 = global.member_34[0u];
                phi_38237_ = _e10614;
                phi_38236_ = 0i;
                loop {
                    let _e10625 = phi_38237_;
                    let _e10627 = phi_38236_;
                    local_129 = _e10625;
                    if (_e10627 < i32(_e10617)) {
                        let _e10630 = (8i * (i32(_e10622) + _e10627));
                        let _e10634 = global_3.member[(_e10630 + 3i)];
                        let _e10635 = bitcast<vec4<f32>>(_e10634);
                        let _e10638 = global_3.member[_e10630];
                        let _e10639 = bitcast<vec4<f32>>(_e10638);
                        let _e10643 = global_3.member[(_e10630 + 1i)];
                        let _e10644 = bitcast<vec4<f32>>(_e10643);
                        let _e10648 = global_3.member[(_e10630 + 2i)];
                        let _e10649 = bitcast<vec4<f32>>(_e10648);
                        let _e10650 = _e10639.xyz;
                        let _e10654 = _e10644.xyz;
                        let _e10658 = _e10649.xyz;
                        let _e10662 = vec3<f32>((dot(_e10650, _e1413) + _e10639.w), (dot(_e10654, _e1413) + _e10644.w), (dot(_e10658, _e1413) + _e10649.w));
                        let _e10663 = _e10635.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e10667 = (_e10663 - abs(_e10662));
                                let _e10672 = min(_e10667.x, min(_e10667.y, _e10667.z));
                                if (_e10672 <= 0f) {
                                    phi_38446_ = 0f;
                                    break;
                                }
                                if (_e10635.w <= 0f) {
                                    phi_38446_ = 1f;
                                    break;
                                }
                                let _e10676 = min((_e10672 / _e10635.w), 1f);
                                phi_38446_ = ((_e10676 * _e10676) * (3f - (2f * _e10676)));
                                break;
                            }
                        }
                        let _e10682 = phi_38446_;
                        if (_e10682 <= 0f) {
                            phi_40126_ = _e10625;
                            continue;
                        }
                        let _e10687 = global_3.member[(_e10630 + 4i)];
                        let _e10689 = bitcast<vec4<f32>>(_e10687).xyz;
                        let _e10693 = global_3.member[(_e10630 + 5i)];
                        let _e10694 = bitcast<vec4<f32>>(_e10693);
                        let _e10699 = global_3.member[(_e10630 + 6i)][0u];
                        let _e10700 = bitcast<i32>(_e10699);
                        let _e10701 = dot(_e10650, _e8001);
                        let _e10702 = dot(_e10654, _e8001);
                        let _e10703 = dot(_e10658, _e8001);
                        let _e10704 = vec3<f32>(_e10701, _e10702, _e10703);
                        let _e10710 = ((_e1413 + (_e8001 * _e10694.x)) + (_e1415 * _e10694.y));
                        let _e10725 = clamp(((((vec3<f32>((dot(_e10650, _e10710) + _e10639.w), (dot(_e10654, _e10710) + _e10644.w), (dot(_e10658, _e10710) + _e10649.w)) + _e10663) / max((_e10663 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e10689) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e10689 - vec3<f32>(1f, 1f, 1f)));
                        let _e10726 = vec3<i32>(_e10689);
                        let _e10730 = min(vec3<i32>(_e10725), max((_e10726 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e10732 = (_e10725 - vec3<f32>(_e10730));
                        let _e10733 = (0.488603f * _e10702);
                        let _e10734 = (0.488603f * _e10703);
                        let _e10735 = (0.488603f * _e10701);
                        let _e10736 = (1.092548f * _e10701);
                        let _e10737 = (_e10736 * _e10702);
                        let _e10739 = ((1.092548f * _e10702) * _e10703);
                        let _e10743 = (0.315392f * (((3f * _e10703) * _e10703) - 1f));
                        let _e10744 = (_e10736 * _e10703);
                        let _e10748 = (0.546274f * ((_e10701 * _e10701) - (_e10702 * _e10702)));
                        let _e10749 = (_e10726 - vec3<i32>(1i, 1i, 1i));
                        let _e10750 = min(_e10730, _e10749);
                        let _e10761 = (_e10700 + ((_e10750.x + (_e10726.x * (_e10750.y + (_e10726.y * _e10750.z)))) * 4i));
                        let _e10762 = (vec3<f32>(1f, 1f, 1f) - _e10732);
                        let _e10769 = ((((((vec3<f32>(_e10750) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10689) * _e10663) * 2f) - _e10663) - _e10662);
                        let _e10775 = (dot((_e10769 * inverseSqrt(max(dot(_e10769, _e10769), 0.0000000001f))), _e10704) + 1f);
                        let _e10778 = (_e10762.x * _e10762.y);
                        let _e10785 = (_e10761 + 3i);
                        let _e10789 = global_3.member[_e10785][1u];
                        let _e10794 = (((_e10778 * _e10762.z) * ((0.25f * (_e10775 * _e10775)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10789).y > 0.5f)));
                        let _e10797 = global_3.member[_e10761];
                        let _e10801 = global_3.member[(_e10761 + 1i)];
                        let _e10805 = global_3.member[(_e10761 + 2i)];
                        let _e10808 = global_3.member[_e10785];
                        let _e10810 = unpack2x16float(_e10797.x);
                        let _e10812 = unpack2x16float(_e10797.y);
                        let _e10814 = unpack2x16float(_e10797.z);
                        let _e10816 = unpack2x16float(_e10797.w);
                        let _e10818 = unpack2x16float(_e10801.x);
                        let _e10820 = unpack2x16float(_e10801.y);
                        let _e10822 = unpack2x16float(_e10801.z);
                        let _e10824 = unpack2x16float(_e10801.w);
                        let _e10826 = unpack2x16float(_e10805.x);
                        let _e10828 = unpack2x16float(_e10805.y);
                        let _e10830 = unpack2x16float(_e10805.z);
                        let _e10832 = unpack2x16float(_e10805.w);
                        let _e10834 = unpack2x16float(_e10808.x);
                        let _e10890 = ((((((((((vec3<f32>(_e10810.x, _e10810.y, _e10812.x) * 0.282095f) + (vec3<f32>(_e10812.y, _e10814.x, _e10814.y) * _e10733)) + (vec3<f32>(_e10816.x, _e10816.y, _e10818.x) * _e10734)) + (vec3<f32>(_e10818.y, _e10820.x, _e10820.y) * _e10735)) + (vec3<f32>(_e10822.x, _e10822.y, _e10824.x) * _e10737)) + (vec3<f32>(_e10824.y, _e10826.x, _e10826.y) * _e10739)) + (vec3<f32>(_e10828.x, _e10828.y, _e10830.x) * _e10743)) + (vec3<f32>(_e10830.y, _e10832.x, _e10832.y) * _e10744)) + (vec3<f32>(_e10834.x, _e10834.y, unpack2x16float(_e10808.y).x) * _e10748)) * _e10794);
                        let _e10896 = min((_e10730 + vec3<i32>(1i, 0i, 0i)), _e10749);
                        let _e10905 = (_e10700 + ((_e10896.x + (_e10726.x * (_e10896.y + (_e10726.y * _e10896.z)))) * 4i));
                        let _e10912 = ((((((vec3<f32>(_e10896) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10689) * _e10663) * 2f) - _e10663) - _e10662);
                        let _e10918 = (dot((_e10912 * inverseSqrt(max(dot(_e10912, _e10912), 0.0000000001f))), _e10704) + 1f);
                        let _e10920 = (_e10732.x * _e10762.y);
                        let _e10926 = (_e10905 + 3i);
                        let _e10930 = global_3.member[_e10926][1u];
                        let _e10935 = (((_e10920 * _e10762.z) * ((0.25f * (_e10918 * _e10918)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10930).y > 0.5f)));
                        let _e10938 = global_3.member[_e10905];
                        let _e10942 = global_3.member[(_e10905 + 1i)];
                        let _e10946 = global_3.member[(_e10905 + 2i)];
                        let _e10949 = global_3.member[_e10926];
                        let _e10951 = unpack2x16float(_e10938.x);
                        let _e10953 = unpack2x16float(_e10938.y);
                        let _e10955 = unpack2x16float(_e10938.z);
                        let _e10957 = unpack2x16float(_e10938.w);
                        let _e10959 = unpack2x16float(_e10942.x);
                        let _e10961 = unpack2x16float(_e10942.y);
                        let _e10963 = unpack2x16float(_e10942.z);
                        let _e10965 = unpack2x16float(_e10942.w);
                        let _e10967 = unpack2x16float(_e10946.x);
                        let _e10969 = unpack2x16float(_e10946.y);
                        let _e10971 = unpack2x16float(_e10946.z);
                        let _e10973 = unpack2x16float(_e10946.w);
                        let _e10975 = unpack2x16float(_e10949.x);
                        let _e11031 = ((((((((((vec3<f32>(_e10951.x, _e10951.y, _e10953.x) * 0.282095f) + (vec3<f32>(_e10953.y, _e10955.x, _e10955.y) * _e10733)) + (vec3<f32>(_e10957.x, _e10957.y, _e10959.x) * _e10734)) + (vec3<f32>(_e10959.y, _e10961.x, _e10961.y) * _e10735)) + (vec3<f32>(_e10963.x, _e10963.y, _e10965.x) * _e10737)) + (vec3<f32>(_e10965.y, _e10967.x, _e10967.y) * _e10739)) + (vec3<f32>(_e10969.x, _e10969.y, _e10971.x) * _e10743)) + (vec3<f32>(_e10971.y, _e10973.x, _e10973.y) * _e10744)) + (vec3<f32>(_e10975.x, _e10975.y, unpack2x16float(_e10949.y).x) * _e10748)) * _e10935);
                        let _e11038 = min((_e10730 + vec3<i32>(0i, 1i, 0i)), _e10749);
                        let _e11047 = (_e10700 + ((_e11038.x + (_e10726.x * (_e11038.y + (_e10726.y * _e11038.z)))) * 4i));
                        let _e11054 = ((((((vec3<f32>(_e11038) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10689) * _e10663) * 2f) - _e10663) - _e10662);
                        let _e11060 = (dot((_e11054 * inverseSqrt(max(dot(_e11054, _e11054), 0.0000000001f))), _e10704) + 1f);
                        let _e11062 = (_e10762.x * _e10732.y);
                        let _e11068 = (_e11047 + 3i);
                        let _e11072 = global_3.member[_e11068][1u];
                        let _e11077 = (((_e11062 * _e10762.z) * ((0.25f * (_e11060 * _e11060)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11072).y > 0.5f)));
                        let _e11080 = global_3.member[_e11047];
                        let _e11084 = global_3.member[(_e11047 + 1i)];
                        let _e11088 = global_3.member[(_e11047 + 2i)];
                        let _e11091 = global_3.member[_e11068];
                        let _e11093 = unpack2x16float(_e11080.x);
                        let _e11095 = unpack2x16float(_e11080.y);
                        let _e11097 = unpack2x16float(_e11080.z);
                        let _e11099 = unpack2x16float(_e11080.w);
                        let _e11101 = unpack2x16float(_e11084.x);
                        let _e11103 = unpack2x16float(_e11084.y);
                        let _e11105 = unpack2x16float(_e11084.z);
                        let _e11107 = unpack2x16float(_e11084.w);
                        let _e11109 = unpack2x16float(_e11088.x);
                        let _e11111 = unpack2x16float(_e11088.y);
                        let _e11113 = unpack2x16float(_e11088.z);
                        let _e11115 = unpack2x16float(_e11088.w);
                        let _e11117 = unpack2x16float(_e11091.x);
                        let _e11173 = ((((((((((vec3<f32>(_e11093.x, _e11093.y, _e11095.x) * 0.282095f) + (vec3<f32>(_e11095.y, _e11097.x, _e11097.y) * _e10733)) + (vec3<f32>(_e11099.x, _e11099.y, _e11101.x) * _e10734)) + (vec3<f32>(_e11101.y, _e11103.x, _e11103.y) * _e10735)) + (vec3<f32>(_e11105.x, _e11105.y, _e11107.x) * _e10737)) + (vec3<f32>(_e11107.y, _e11109.x, _e11109.y) * _e10739)) + (vec3<f32>(_e11111.x, _e11111.y, _e11113.x) * _e10743)) + (vec3<f32>(_e11113.y, _e11115.x, _e11115.y) * _e10744)) + (vec3<f32>(_e11117.x, _e11117.y, unpack2x16float(_e11091.y).x) * _e10748)) * _e11077);
                        let _e11180 = min((_e10730 + vec3<i32>(1i, 1i, 0i)), _e10749);
                        let _e11189 = (_e10700 + ((_e11180.x + (_e10726.x * (_e11180.y + (_e10726.y * _e11180.z)))) * 4i));
                        let _e11196 = ((((((vec3<f32>(_e11180) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10689) * _e10663) * 2f) - _e10663) - _e10662);
                        let _e11202 = (dot((_e11196 * inverseSqrt(max(dot(_e11196, _e11196), 0.0000000001f))), _e10704) + 1f);
                        let _e11203 = (_e10732.x * _e10732.y);
                        let _e11209 = (_e11189 + 3i);
                        let _e11213 = global_3.member[_e11209][1u];
                        let _e11218 = (((_e11203 * _e10762.z) * ((0.25f * (_e11202 * _e11202)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11213).y > 0.5f)));
                        let _e11221 = global_3.member[_e11189];
                        let _e11225 = global_3.member[(_e11189 + 1i)];
                        let _e11229 = global_3.member[(_e11189 + 2i)];
                        let _e11232 = global_3.member[_e11209];
                        let _e11234 = unpack2x16float(_e11221.x);
                        let _e11236 = unpack2x16float(_e11221.y);
                        let _e11238 = unpack2x16float(_e11221.z);
                        let _e11240 = unpack2x16float(_e11221.w);
                        let _e11242 = unpack2x16float(_e11225.x);
                        let _e11244 = unpack2x16float(_e11225.y);
                        let _e11246 = unpack2x16float(_e11225.z);
                        let _e11248 = unpack2x16float(_e11225.w);
                        let _e11250 = unpack2x16float(_e11229.x);
                        let _e11252 = unpack2x16float(_e11229.y);
                        let _e11254 = unpack2x16float(_e11229.z);
                        let _e11256 = unpack2x16float(_e11229.w);
                        let _e11258 = unpack2x16float(_e11232.x);
                        let _e11314 = ((((((((((vec3<f32>(_e11234.x, _e11234.y, _e11236.x) * 0.282095f) + (vec3<f32>(_e11236.y, _e11238.x, _e11238.y) * _e10733)) + (vec3<f32>(_e11240.x, _e11240.y, _e11242.x) * _e10734)) + (vec3<f32>(_e11242.y, _e11244.x, _e11244.y) * _e10735)) + (vec3<f32>(_e11246.x, _e11246.y, _e11248.x) * _e10737)) + (vec3<f32>(_e11248.y, _e11250.x, _e11250.y) * _e10739)) + (vec3<f32>(_e11252.x, _e11252.y, _e11254.x) * _e10743)) + (vec3<f32>(_e11254.y, _e11256.x, _e11256.y) * _e10744)) + (vec3<f32>(_e11258.x, _e11258.y, unpack2x16float(_e11232.y).x) * _e10748)) * _e11218);
                        let _e11321 = min((_e10730 + vec3<i32>(0i, 0i, 1i)), _e10749);
                        let _e11330 = (_e10700 + ((_e11321.x + (_e10726.x * (_e11321.y + (_e10726.y * _e11321.z)))) * 4i));
                        let _e11337 = ((((((vec3<f32>(_e11321) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10689) * _e10663) * 2f) - _e10663) - _e10662);
                        let _e11343 = (dot((_e11337 * inverseSqrt(max(dot(_e11337, _e11337), 0.0000000001f))), _e10704) + 1f);
                        let _e11350 = (_e11330 + 3i);
                        let _e11354 = global_3.member[_e11350][1u];
                        let _e11359 = (((_e10778 * _e10732.z) * ((0.25f * (_e11343 * _e11343)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11354).y > 0.5f)));
                        let _e11362 = global_3.member[_e11330];
                        let _e11366 = global_3.member[(_e11330 + 1i)];
                        let _e11370 = global_3.member[(_e11330 + 2i)];
                        let _e11373 = global_3.member[_e11350];
                        let _e11375 = unpack2x16float(_e11362.x);
                        let _e11377 = unpack2x16float(_e11362.y);
                        let _e11379 = unpack2x16float(_e11362.z);
                        let _e11381 = unpack2x16float(_e11362.w);
                        let _e11383 = unpack2x16float(_e11366.x);
                        let _e11385 = unpack2x16float(_e11366.y);
                        let _e11387 = unpack2x16float(_e11366.z);
                        let _e11389 = unpack2x16float(_e11366.w);
                        let _e11391 = unpack2x16float(_e11370.x);
                        let _e11393 = unpack2x16float(_e11370.y);
                        let _e11395 = unpack2x16float(_e11370.z);
                        let _e11397 = unpack2x16float(_e11370.w);
                        let _e11399 = unpack2x16float(_e11373.x);
                        let _e11455 = ((((((((((vec3<f32>(_e11375.x, _e11375.y, _e11377.x) * 0.282095f) + (vec3<f32>(_e11377.y, _e11379.x, _e11379.y) * _e10733)) + (vec3<f32>(_e11381.x, _e11381.y, _e11383.x) * _e10734)) + (vec3<f32>(_e11383.y, _e11385.x, _e11385.y) * _e10735)) + (vec3<f32>(_e11387.x, _e11387.y, _e11389.x) * _e10737)) + (vec3<f32>(_e11389.y, _e11391.x, _e11391.y) * _e10739)) + (vec3<f32>(_e11393.x, _e11393.y, _e11395.x) * _e10743)) + (vec3<f32>(_e11395.y, _e11397.x, _e11397.y) * _e10744)) + (vec3<f32>(_e11399.x, _e11399.y, unpack2x16float(_e11373.y).x) * _e10748)) * _e11359);
                        let _e11462 = min((_e10730 + vec3<i32>(1i, 0i, 1i)), _e10749);
                        let _e11471 = (_e10700 + ((_e11462.x + (_e10726.x * (_e11462.y + (_e10726.y * _e11462.z)))) * 4i));
                        let _e11478 = ((((((vec3<f32>(_e11462) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10689) * _e10663) * 2f) - _e10663) - _e10662);
                        let _e11484 = (dot((_e11478 * inverseSqrt(max(dot(_e11478, _e11478), 0.0000000001f))), _e10704) + 1f);
                        let _e11490 = (_e11471 + 3i);
                        let _e11494 = global_3.member[_e11490][1u];
                        let _e11499 = (((_e10920 * _e10732.z) * ((0.25f * (_e11484 * _e11484)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11494).y > 0.5f)));
                        let _e11502 = global_3.member[_e11471];
                        let _e11506 = global_3.member[(_e11471 + 1i)];
                        let _e11510 = global_3.member[(_e11471 + 2i)];
                        let _e11513 = global_3.member[_e11490];
                        let _e11515 = unpack2x16float(_e11502.x);
                        let _e11517 = unpack2x16float(_e11502.y);
                        let _e11519 = unpack2x16float(_e11502.z);
                        let _e11521 = unpack2x16float(_e11502.w);
                        let _e11523 = unpack2x16float(_e11506.x);
                        let _e11525 = unpack2x16float(_e11506.y);
                        let _e11527 = unpack2x16float(_e11506.z);
                        let _e11529 = unpack2x16float(_e11506.w);
                        let _e11531 = unpack2x16float(_e11510.x);
                        let _e11533 = unpack2x16float(_e11510.y);
                        let _e11535 = unpack2x16float(_e11510.z);
                        let _e11537 = unpack2x16float(_e11510.w);
                        let _e11539 = unpack2x16float(_e11513.x);
                        let _e11595 = ((((((((((vec3<f32>(_e11515.x, _e11515.y, _e11517.x) * 0.282095f) + (vec3<f32>(_e11517.y, _e11519.x, _e11519.y) * _e10733)) + (vec3<f32>(_e11521.x, _e11521.y, _e11523.x) * _e10734)) + (vec3<f32>(_e11523.y, _e11525.x, _e11525.y) * _e10735)) + (vec3<f32>(_e11527.x, _e11527.y, _e11529.x) * _e10737)) + (vec3<f32>(_e11529.y, _e11531.x, _e11531.y) * _e10739)) + (vec3<f32>(_e11533.x, _e11533.y, _e11535.x) * _e10743)) + (vec3<f32>(_e11535.y, _e11537.x, _e11537.y) * _e10744)) + (vec3<f32>(_e11539.x, _e11539.y, unpack2x16float(_e11513.y).x) * _e10748)) * _e11499);
                        let _e11602 = min((_e10730 + vec3<i32>(0i, 1i, 1i)), _e10749);
                        let _e11611 = (_e10700 + ((_e11602.x + (_e10726.x * (_e11602.y + (_e10726.y * _e11602.z)))) * 4i));
                        let _e11618 = ((((((vec3<f32>(_e11602) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10689) * _e10663) * 2f) - _e10663) - _e10662);
                        let _e11624 = (dot((_e11618 * inverseSqrt(max(dot(_e11618, _e11618), 0.0000000001f))), _e10704) + 1f);
                        let _e11630 = (_e11611 + 3i);
                        let _e11634 = global_3.member[_e11630][1u];
                        let _e11639 = (((_e11062 * _e10732.z) * ((0.25f * (_e11624 * _e11624)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11634).y > 0.5f)));
                        let _e11642 = global_3.member[_e11611];
                        let _e11646 = global_3.member[(_e11611 + 1i)];
                        let _e11650 = global_3.member[(_e11611 + 2i)];
                        let _e11653 = global_3.member[_e11630];
                        let _e11655 = unpack2x16float(_e11642.x);
                        let _e11657 = unpack2x16float(_e11642.y);
                        let _e11659 = unpack2x16float(_e11642.z);
                        let _e11661 = unpack2x16float(_e11642.w);
                        let _e11663 = unpack2x16float(_e11646.x);
                        let _e11665 = unpack2x16float(_e11646.y);
                        let _e11667 = unpack2x16float(_e11646.z);
                        let _e11669 = unpack2x16float(_e11646.w);
                        let _e11671 = unpack2x16float(_e11650.x);
                        let _e11673 = unpack2x16float(_e11650.y);
                        let _e11675 = unpack2x16float(_e11650.z);
                        let _e11677 = unpack2x16float(_e11650.w);
                        let _e11679 = unpack2x16float(_e11653.x);
                        let _e11735 = ((((((((((vec3<f32>(_e11655.x, _e11655.y, _e11657.x) * 0.282095f) + (vec3<f32>(_e11657.y, _e11659.x, _e11659.y) * _e10733)) + (vec3<f32>(_e11661.x, _e11661.y, _e11663.x) * _e10734)) + (vec3<f32>(_e11663.y, _e11665.x, _e11665.y) * _e10735)) + (vec3<f32>(_e11667.x, _e11667.y, _e11669.x) * _e10737)) + (vec3<f32>(_e11669.y, _e11671.x, _e11671.y) * _e10739)) + (vec3<f32>(_e11673.x, _e11673.y, _e11675.x) * _e10743)) + (vec3<f32>(_e11675.y, _e11677.x, _e11677.y) * _e10744)) + (vec3<f32>(_e11679.x, _e11679.y, unpack2x16float(_e11653.y).x) * _e10748)) * _e11639);
                        let _e11742 = min((_e10730 + vec3<i32>(1i, 1i, 1i)), _e10749);
                        let _e11751 = (_e10700 + ((_e11742.x + (_e10726.x * (_e11742.y + (_e10726.y * _e11742.z)))) * 4i));
                        let _e11758 = ((((((vec3<f32>(_e11742) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10689) * _e10663) * 2f) - _e10663) - _e10662);
                        let _e11764 = (dot((_e11758 * inverseSqrt(max(dot(_e11758, _e11758), 0.0000000001f))), _e10704) + 1f);
                        let _e11770 = (_e11751 + 3i);
                        let _e11774 = global_3.member[_e11770][1u];
                        let _e11779 = (((_e11203 * _e10732.z) * ((0.25f * (_e11764 * _e11764)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11774).y > 0.5f)));
                        let _e11782 = global_3.member[_e11751];
                        let _e11786 = global_3.member[(_e11751 + 1i)];
                        let _e11790 = global_3.member[(_e11751 + 2i)];
                        let _e11793 = global_3.member[_e11770];
                        let _e11795 = unpack2x16float(_e11782.x);
                        let _e11797 = unpack2x16float(_e11782.y);
                        let _e11799 = unpack2x16float(_e11782.z);
                        let _e11801 = unpack2x16float(_e11782.w);
                        let _e11803 = unpack2x16float(_e11786.x);
                        let _e11805 = unpack2x16float(_e11786.y);
                        let _e11807 = unpack2x16float(_e11786.z);
                        let _e11809 = unpack2x16float(_e11786.w);
                        let _e11811 = unpack2x16float(_e11790.x);
                        let _e11813 = unpack2x16float(_e11790.y);
                        let _e11815 = unpack2x16float(_e11790.z);
                        let _e11817 = unpack2x16float(_e11790.w);
                        let _e11819 = unpack2x16float(_e11793.x);
                        let _e11875 = ((((((((((vec3<f32>(_e11795.x, _e11795.y, _e11797.x) * 0.282095f) + (vec3<f32>(_e11797.y, _e11799.x, _e11799.y) * _e10733)) + (vec3<f32>(_e11801.x, _e11801.y, _e11803.x) * _e10734)) + (vec3<f32>(_e11803.y, _e11805.x, _e11805.y) * _e10735)) + (vec3<f32>(_e11807.x, _e11807.y, _e11809.x) * _e10737)) + (vec3<f32>(_e11809.y, _e11811.x, _e11811.y) * _e10739)) + (vec3<f32>(_e11813.x, _e11813.y, _e11815.x) * _e10743)) + (vec3<f32>(_e11815.y, _e11817.x, _e11817.y) * _e10744)) + (vec3<f32>(_e11819.x, _e11819.y, unpack2x16float(_e11793.y).x) * _e10748)) * _e11779);
                        let _e11880 = (((((((vec4<f32>(_e10890.x, _e10890.y, _e10890.z, _e10794) + vec4<f32>(_e11031.x, _e11031.y, _e11031.z, _e10935)) + vec4<f32>(_e11173.x, _e11173.y, _e11173.z, _e11077)) + vec4<f32>(_e11314.x, _e11314.y, _e11314.z, _e11218)) + vec4<f32>(_e11455.x, _e11455.y, _e11455.z, _e11359)) + vec4<f32>(_e11595.x, _e11595.y, _e11595.z, _e11499)) + vec4<f32>(_e11735.x, _e11735.y, _e11735.z, _e11639)) + vec4<f32>(_e11875.x, _e11875.y, _e11875.z, _e11779));
                        phi_40127_ = _e10625;
                        if (_e11880.w > 0.00001f) {
                            phi_40127_ = mix(_e10625, ((max(_e11880.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e11880.w)) * _e10694.z), vec3(_e10682));
                        }
                        let _e11892 = phi_40127_;
                        phi_40126_ = _e11892;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e11894 = phi_40126_;
                        phi_38237_ = _e11894;
                        phi_38236_ = (_e10627 + 1i);
                    }
                }
                let _e14230 = local_129;
                phi_38330_ = _e14230;
            }
            let _e11897 = phi_38330_;
            let _e11900 = global.member_34[0u];
            phi_38351_ = _e10612;
            if (_e11900 > 0.5f) {
                phi_38308_ = vec3<f32>(0f, 0f, 0f);
                phi_38242_ = 0f;
                phi_38241_ = 0i;
                loop {
                    let _e11904 = phi_38308_;
                    let _e11906 = phi_38242_;
                    let _e11908 = phi_38241_;
                    local_98 = _e11906;
                    local_99 = _e11904;
                    if (_e11908 < i32(_e11900)) {
                        if (_e11906 > 0.999f) {
                            break;
                        }
                        let _e11911 = (_e11908 * 8i);
                        let _e11914 = global_3.member[_e11911];
                        let _e11915 = bitcast<vec4<f32>>(_e11914);
                        let _e11919 = global_3.member[(_e11911 + 1i)];
                        let _e11920 = bitcast<vec4<f32>>(_e11919);
                        let _e11924 = global_3.member[(_e11911 + 2i)];
                        let _e11925 = bitcast<vec4<f32>>(_e11924);
                        let _e11926 = _e11915.xyz;
                        let _e11930 = _e11920.xyz;
                        let _e11934 = _e11925.xyz;
                        let _e11938 = vec3<f32>((dot(_e11926, _e1413) + _e11915.w), (dot(_e11930, _e1413) + _e11920.w), (dot(_e11934, _e1413) + _e11925.w));
                        let _e11942 = global_3.member[(_e11911 + 3i)];
                        let _e11943 = bitcast<vec4<f32>>(_e11942);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e11948 = (_e11943.xyz - abs(_e11938));
                                let _e11953 = min(_e11948.x, min(_e11948.y, _e11948.z));
                                if (_e11953 <= 0f) {
                                    phi_38243_ = 0f;
                                    break;
                                }
                                if (_e11943.w <= 0f) {
                                    phi_38243_ = 1f;
                                    break;
                                }
                                let _e11957 = min((_e11953 / _e11943.w), 1f);
                                phi_38243_ = ((_e11957 * _e11957) * (3f - (2f * _e11957)));
                                break;
                            }
                        }
                        let _e11963 = phi_38243_;
                        if (_e11963 <= 0f) {
                            phi_40132_ = _e11904;
                            phi_40131_ = _e11906;
                            continue;
                        }
                        let _e11968 = global_3.member[(_e11911 + 4i)];
                        let _e11969 = bitcast<vec4<f32>>(_e11968);
                        let _e11973 = global_3.member[(_e11911 + 5i)];
                        let _e11974 = bitcast<vec4<f32>>(_e11973);
                        let _e11978 = vec3<f32>(dot(_e11926, _e10398), dot(_e11930, _e10398), dot(_e11934, _e10398));
                        if (_e11969.w > 0.5f) {
                            let _e11981 = _e11969.xyz;
                            let _e11983 = -(_e11981);
                            let _e11984 = clamp(_e11938, _e11983, _e11981);
                            let _e11988 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e11978));
                            let _e11992 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e11983, _e11981, step(vec3<f32>(0f, 0f, 0f), _e11978)) - _e11984) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e11978, _e11988)), _e11988);
                            let _e12001 = ((_e11984 + (_e11978 * max(min(_e11992.x, min(_e11992.y, _e11992.z)), 0f))) - _e11974.xyz);
                            if (dot(_e12001, _e12001) > 0.000000000001f) {
                                phi_38244_ = normalize(_e12001);
                            } else {
                                phi_38244_ = _e11978;
                            }
                            let _e12006 = phi_38244_;
                            phi_38245_ = _e12006;
                        } else {
                            phi_38245_ = _e11978;
                        }
                        let _e12008 = phi_38245_;
                        let _e12013 = global_3.member[(_e11911 + 6i)][0u];
                        let _e12014 = bitcast<i32>(_e12013);
                        let _e12025 = vec2<f32>(((atan2(_e12008.x, -(_e12008.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e12008.y, -1f, 1f)) * 0.31830987f));
                        let _e12026 = (_e10396 * 5f);
                        let _e12028 = min(i32(_e12026), 4i);
                        local_6 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e12030 = local_6[_e12028];
                        let _e12032 = (_e12014 + _e12030.x);
                        let _e12036 = ((_e12025 * vec2<f32>(_e12030.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e12037 = floor(_e12036);
                        let _e12038 = (_e12036 - _e12037);
                        let _e12040 = i32(_e12037.x);
                        let _e12042 = i32(_e12037.y);
                        phi_38246_ = _e12040;
                        if (_e12040 < 0i) {
                            phi_38246_ = (_e12040 + _e12030.y);
                        }
                        let _e12047 = phi_38246_;
                        phi_38247_ = _e12047;
                        if (_e12047 >= _e12030.y) {
                            phi_38247_ = (_e12047 - _e12030.y);
                        }
                        let _e12052 = phi_38247_;
                        let _e12053 = (_e12052 + 1i);
                        let _e12055 = select(_e12053, 0i, (_e12053 == _e12030.y));
                        let _e12062 = (_e12032 + (max(_e12042, 0i) * _e12030.y));
                        let _e12063 = (_e12062 + _e12052);
                        let _e12068 = global_3.member[(_e12063 >> bitcast<u32>(1i))];
                        if ((_e12063 & 1i) == 0i) {
                            phi_38253_ = _e12068.xy;
                        } else {
                            phi_38253_ = _e12068.zw;
                        }
                        let _e12074 = phi_38253_;
                        let _e12076 = unpack2x16float(_e12074.x);
                        let _e12083 = (_e12062 + _e12055);
                        let _e12088 = global_3.member[(_e12083 >> bitcast<u32>(1i))];
                        if ((_e12083 & 1i) == 0i) {
                            phi_38255_ = _e12088.xy;
                        } else {
                            phi_38255_ = _e12088.zw;
                        }
                        let _e12094 = phi_38255_;
                        let _e12096 = unpack2x16float(_e12094.x);
                        let _e12104 = (_e12032 + (min((_e12042 + 1i), (_e12030.z - 1i)) * _e12030.y));
                        let _e12105 = (_e12104 + _e12052);
                        let _e12110 = global_3.member[(_e12105 >> bitcast<u32>(1i))];
                        if ((_e12105 & 1i) == 0i) {
                            phi_38258_ = _e12110.xy;
                        } else {
                            phi_38258_ = _e12110.zw;
                        }
                        let _e12116 = phi_38258_;
                        let _e12118 = unpack2x16float(_e12116.x);
                        let _e12125 = (_e12104 + _e12055);
                        let _e12130 = global_3.member[(_e12125 >> bitcast<u32>(1i))];
                        if ((_e12125 & 1i) == 0i) {
                            phi_38259_ = _e12130.xy;
                        } else {
                            phi_38259_ = _e12130.zw;
                        }
                        let _e12136 = phi_38259_;
                        let _e12138 = unpack2x16float(_e12136.x);
                        let _e12146 = vec3(_e12038.x);
                        local_5 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e12154 = local_5[(_e12028 + 1i)];
                        let _e12156 = (_e12014 + _e12154.x);
                        let _e12160 = ((_e12025 * vec2<f32>(_e12154.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e12161 = floor(_e12160);
                        let _e12162 = (_e12160 - _e12161);
                        let _e12164 = i32(_e12161.x);
                        let _e12166 = i32(_e12161.y);
                        phi_38260_ = _e12164;
                        if (_e12164 < 0i) {
                            phi_38260_ = (_e12164 + _e12154.y);
                        }
                        let _e12171 = phi_38260_;
                        phi_38261_ = _e12171;
                        if (_e12171 >= _e12154.y) {
                            phi_38261_ = (_e12171 - _e12154.y);
                        }
                        let _e12176 = phi_38261_;
                        let _e12177 = (_e12176 + 1i);
                        let _e12179 = select(_e12177, 0i, (_e12177 == _e12154.y));
                        let _e12186 = (_e12156 + (max(_e12166, 0i) * _e12154.y));
                        let _e12187 = (_e12186 + _e12176);
                        let _e12192 = global_3.member[(_e12187 >> bitcast<u32>(1i))];
                        if ((_e12187 & 1i) == 0i) {
                            phi_38267_ = _e12192.xy;
                        } else {
                            phi_38267_ = _e12192.zw;
                        }
                        let _e12198 = phi_38267_;
                        let _e12200 = unpack2x16float(_e12198.x);
                        let _e12207 = (_e12186 + _e12179);
                        let _e12212 = global_3.member[(_e12207 >> bitcast<u32>(1i))];
                        if ((_e12207 & 1i) == 0i) {
                            phi_38269_ = _e12212.xy;
                        } else {
                            phi_38269_ = _e12212.zw;
                        }
                        let _e12218 = phi_38269_;
                        let _e12220 = unpack2x16float(_e12218.x);
                        let _e12228 = (_e12156 + (min((_e12166 + 1i), (_e12154.z - 1i)) * _e12154.y));
                        let _e12229 = (_e12228 + _e12176);
                        let _e12234 = global_3.member[(_e12229 >> bitcast<u32>(1i))];
                        if ((_e12229 & 1i) == 0i) {
                            phi_38272_ = _e12234.xy;
                        } else {
                            phi_38272_ = _e12234.zw;
                        }
                        let _e12240 = phi_38272_;
                        let _e12242 = unpack2x16float(_e12240.x);
                        let _e12249 = (_e12228 + _e12179);
                        let _e12254 = global_3.member[(_e12249 >> bitcast<u32>(1i))];
                        if ((_e12249 & 1i) == 0i) {
                            phi_38273_ = _e12254.xy;
                        } else {
                            phi_38273_ = _e12254.zw;
                        }
                        let _e12260 = phi_38273_;
                        let _e12262 = unpack2x16float(_e12260.x);
                        let _e12270 = vec3(_e12162.x);
                        let _e12283 = (_e11963 * (1f - _e11906));
                        phi_40132_ = (_e11904 + ((mix(mix(mix(vec3<f32>(_e12076.x, _e12076.y, unpack2x16float(_e12074.y).x), vec3<f32>(_e12096.x, _e12096.y, unpack2x16float(_e12094.y).x), _e12146), mix(vec3<f32>(_e12118.x, _e12118.y, unpack2x16float(_e12116.y).x), vec3<f32>(_e12138.x, _e12138.y, unpack2x16float(_e12136.y).x), _e12146), vec3(_e12038.y)), mix(mix(vec3<f32>(_e12200.x, _e12200.y, unpack2x16float(_e12198.y).x), vec3<f32>(_e12220.x, _e12220.y, unpack2x16float(_e12218.y).x), _e12270), mix(vec3<f32>(_e12242.x, _e12242.y, unpack2x16float(_e12240.y).x), vec3<f32>(_e12262.x, _e12262.y, unpack2x16float(_e12260.y).x), _e12270), vec3(_e12162.y)), vec3((_e12026 - f32(_e12028)))) * _e11974.w) * _e12283));
                        phi_40131_ = (_e11906 + _e12283);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e12288 = phi_40132_;
                        let _e12290 = phi_40131_;
                        phi_38308_ = _e12288;
                        phi_38242_ = _e12290;
                        phi_38241_ = (_e11908 + 1i);
                    }
                }
                let _e12293 = local_98;
                let _e12297 = local_99;
                phi_38351_ = (_e12297 + (_e10612 * (1f - _e12293)));
            }
            let _e12300 = phi_38351_;
            if _e10402 {
                let _e12305 = textureSample(global_6, global_7, (((vec2<f32>(_e8003, _e10396) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_38352_ = _e12305.xy;
            } else {
                let _e12308 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e10396) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_38352_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e12308.x * _e12308.x), exp2((-9.28f * _e8003))) * _e12308.x) + _e12308.y)) + _e12308.zw);
            }
            let _e12321 = phi_38352_;
            let _e12326 = ((_e8007 * _e12321.x) + vec3(_e12321.y));
            let _e12335 = (_e10382 + ((_e12326 * _e12300) * _e1932));
            phi_39677_ = _e12335;
            phi_39094_ = (((_e1838 * (1f - _e3970)) * ((_e10384 * (vec3<f32>(1f, 1f, 1f) - _e8007)) + (((vec3<f32>(1f, 1f, 1f) - _e12326) * _e11897) * _e1932))) + _e12335);
        }
        let _e12339 = phi_39677_;
        let _e12341 = phi_39094_;
        phi_39668_ = _e12339;
        phi_39090_ = _e12341;
    }
    let _e12343 = phi_39668_;
    let _e12345 = phi_39090_;
    let _e12348 = global_8.member_1[1u];
    let _e12352 = global_8.member_5;
    let _e12354 = textureSample(global_31, global_5, _e436);
    let _e12357 = global_29;
    let _e12363 = -(length(_e1414));
    let _e12366 = global.member_7[3u];
    let _e12372 = global.member_9[3u];
    phi_39281_ = (1f - exp((_e12363 * _e12366)));
    if (_e12372 != 0f) {
        let _e12376 = (_e12372 * (_e1413 - _e1412).y);
        if (abs(_e12376) < 0.0001f) {
            phi_39278_ = (1f - (0.5f * _e12376));
        } else {
            phi_39278_ = ((1f - exp(min(-(_e12376), 60f))) / _e12376);
        }
        let _e12387 = phi_39278_;
        let _e12391 = global.member_6[1u];
        let _e12394 = global.member_6[3u];
        phi_39281_ = (1f - exp(((_e12363 * (_e12366 * exp(min((-(_e12372) * (_e12391 - _e12394)), 30f)))) * _e12387)));
    }
    let _e12405 = phi_39281_;
    let _e12407 = global.member_7;
    let _e12413 = global.member_34[2u];
    phi_39663_ = mix((mix(_e12345, _e1838, vec3(_e12348)) + ((_e12352.xyz * _e12354.xyz) * (vec3<f32>(1f, 1f, 1f) + _e12357.yzw))), _e12407.xyz, vec3(_e12405));
    if (_e12413 > 0.5f) {
        let _e12417 = global.member_29[0u];
        if (_e12417 > 0.5f) {
            let _e12420 = global.member_29;
            let _e12427 = ((_e12420.z * _e1405.x) - (_e12420.w * _e1405.z));
            let _e12431 = ((_e12420.w * _e1405.x) + (_e12420.z * _e1405.z));
            let _e12435 = (1.092548f * _e12427);
            local_4 = array<f32, 9>(0.282095f, (0.488603f * _e1405.y), (0.488603f * _e12431), (0.488603f * _e12427), (_e12435 * _e1405.y), ((1.092548f * _e1405.y) * _e12431), (0.315392f * (((3f * _e12431) * _e12431) - 1f)), (_e12435 * _e12431), (0.546274f * ((_e12427 * _e12427) - (_e1405.y * _e1405.y))));
            phi_39468_ = vec3<f32>(0f, 0f, 0f);
            phi_39467_ = 0i;
            loop {
                let _e12450 = phi_39468_;
                let _e12452 = phi_39467_;
                local_100 = _e12450;
                if (_e12452 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e12456 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e12452, 0i)), 0i);
                    let _e12459 = local_4[_e12452];
                    phi_39468_ = (_e12450 + (_e12456.xyz * _e12459));
                    phi_39467_ = (_e12452 + 1i);
                }
            }
            let _e12464 = local_100;
            let _e12468 = global.member_29[1u];
            phi_39469_ = (max(_e12464, vec3<f32>(0f, 0f, 0f)) * _e12468);
        } else {
            let _e12471 = global.member_9;
            let _e12474 = global.member_8;
            let _e12483 = global.member_8[3u];
            phi_39469_ = (mix(_e12471.xyz, _e12474.xyz, vec3(((_e1405.y * 0.5f) + 0.5f))) * _e12483);
        }
        let _e12486 = phi_39469_;
        let _e12489 = global.member_34[1u];
        phi_39474_ = _e12486;
        if (_e12489 > 0.5f) {
            let _e12494 = global.member_34[0u];
            phi_39473_ = _e12486;
            phi_39472_ = 0i;
            loop {
                let _e12497 = phi_39473_;
                let _e12499 = phi_39472_;
                local_130 = _e12497;
                if (_e12499 < i32(_e12489)) {
                    let _e12502 = (8i * (i32(_e12494) + _e12499));
                    let _e12506 = global_3.member[(_e12502 + 3i)];
                    let _e12507 = bitcast<vec4<f32>>(_e12506);
                    let _e12510 = global_3.member[_e12502];
                    let _e12511 = bitcast<vec4<f32>>(_e12510);
                    let _e12515 = global_3.member[(_e12502 + 1i)];
                    let _e12516 = bitcast<vec4<f32>>(_e12515);
                    let _e12520 = global_3.member[(_e12502 + 2i)];
                    let _e12521 = bitcast<vec4<f32>>(_e12520);
                    let _e12522 = _e12511.xyz;
                    let _e12526 = _e12516.xyz;
                    let _e12530 = _e12521.xyz;
                    let _e12534 = vec3<f32>((dot(_e12522, _e1413) + _e12511.w), (dot(_e12526, _e1413) + _e12516.w), (dot(_e12530, _e1413) + _e12521.w));
                    let _e12535 = _e12507.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e12539 = (_e12535 - abs(_e12534));
                            let _e12544 = min(_e12539.x, min(_e12539.y, _e12539.z));
                            if (_e12544 <= 0f) {
                                phi_39953_ = 0f;
                                break;
                            }
                            if (_e12507.w <= 0f) {
                                phi_39953_ = 1f;
                                break;
                            }
                            let _e12548 = min((_e12544 / _e12507.w), 1f);
                            phi_39953_ = ((_e12548 * _e12548) * (3f - (2f * _e12548)));
                            break;
                        }
                    }
                    let _e12554 = phi_39953_;
                    if (_e12554 <= 0f) {
                        phi_40219_ = _e12497;
                        continue;
                    }
                    let _e12559 = global_3.member[(_e12502 + 4i)];
                    let _e12561 = bitcast<vec4<f32>>(_e12559).xyz;
                    let _e12565 = global_3.member[(_e12502 + 5i)];
                    let _e12566 = bitcast<vec4<f32>>(_e12565);
                    let _e12571 = global_3.member[(_e12502 + 6i)][0u];
                    let _e12572 = bitcast<i32>(_e12571);
                    let _e12573 = dot(_e12522, _e1405);
                    let _e12574 = dot(_e12526, _e1405);
                    let _e12575 = dot(_e12530, _e1405);
                    let _e12576 = vec3<f32>(_e12573, _e12574, _e12575);
                    let _e12582 = ((_e1413 + (_e1405 * _e12566.x)) + (_e1415 * _e12566.y));
                    let _e12597 = clamp(((((vec3<f32>((dot(_e12522, _e12582) + _e12511.w), (dot(_e12526, _e12582) + _e12516.w), (dot(_e12530, _e12582) + _e12521.w)) + _e12535) / max((_e12535 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e12561) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e12561 - vec3<f32>(1f, 1f, 1f)));
                    let _e12598 = vec3<i32>(_e12561);
                    let _e12602 = min(vec3<i32>(_e12597), max((_e12598 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e12604 = (_e12597 - vec3<f32>(_e12602));
                    let _e12605 = (0.488603f * _e12574);
                    let _e12606 = (0.488603f * _e12575);
                    let _e12607 = (0.488603f * _e12573);
                    let _e12608 = (1.092548f * _e12573);
                    let _e12609 = (_e12608 * _e12574);
                    let _e12611 = ((1.092548f * _e12574) * _e12575);
                    let _e12615 = (0.315392f * (((3f * _e12575) * _e12575) - 1f));
                    let _e12616 = (_e12608 * _e12575);
                    let _e12620 = (0.546274f * ((_e12573 * _e12573) - (_e12574 * _e12574)));
                    let _e12621 = (_e12598 - vec3<i32>(1i, 1i, 1i));
                    let _e12622 = min(_e12602, _e12621);
                    let _e12633 = (_e12572 + ((_e12622.x + (_e12598.x * (_e12622.y + (_e12598.y * _e12622.z)))) * 4i));
                    let _e12634 = (vec3<f32>(1f, 1f, 1f) - _e12604);
                    let _e12641 = ((((((vec3<f32>(_e12622) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12561) * _e12535) * 2f) - _e12535) - _e12534);
                    let _e12647 = (dot((_e12641 * inverseSqrt(max(dot(_e12641, _e12641), 0.0000000001f))), _e12576) + 1f);
                    let _e12650 = (_e12634.x * _e12634.y);
                    let _e12657 = (_e12633 + 3i);
                    let _e12661 = global_3.member[_e12657][1u];
                    let _e12666 = (((_e12650 * _e12634.z) * ((0.25f * (_e12647 * _e12647)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12661).y > 0.5f)));
                    let _e12669 = global_3.member[_e12633];
                    let _e12673 = global_3.member[(_e12633 + 1i)];
                    let _e12677 = global_3.member[(_e12633 + 2i)];
                    let _e12680 = global_3.member[_e12657];
                    let _e12682 = unpack2x16float(_e12669.x);
                    let _e12684 = unpack2x16float(_e12669.y);
                    let _e12686 = unpack2x16float(_e12669.z);
                    let _e12688 = unpack2x16float(_e12669.w);
                    let _e12690 = unpack2x16float(_e12673.x);
                    let _e12692 = unpack2x16float(_e12673.y);
                    let _e12694 = unpack2x16float(_e12673.z);
                    let _e12696 = unpack2x16float(_e12673.w);
                    let _e12698 = unpack2x16float(_e12677.x);
                    let _e12700 = unpack2x16float(_e12677.y);
                    let _e12702 = unpack2x16float(_e12677.z);
                    let _e12704 = unpack2x16float(_e12677.w);
                    let _e12706 = unpack2x16float(_e12680.x);
                    let _e12762 = ((((((((((vec3<f32>(_e12682.x, _e12682.y, _e12684.x) * 0.282095f) + (vec3<f32>(_e12684.y, _e12686.x, _e12686.y) * _e12605)) + (vec3<f32>(_e12688.x, _e12688.y, _e12690.x) * _e12606)) + (vec3<f32>(_e12690.y, _e12692.x, _e12692.y) * _e12607)) + (vec3<f32>(_e12694.x, _e12694.y, _e12696.x) * _e12609)) + (vec3<f32>(_e12696.y, _e12698.x, _e12698.y) * _e12611)) + (vec3<f32>(_e12700.x, _e12700.y, _e12702.x) * _e12615)) + (vec3<f32>(_e12702.y, _e12704.x, _e12704.y) * _e12616)) + (vec3<f32>(_e12706.x, _e12706.y, unpack2x16float(_e12680.y).x) * _e12620)) * _e12666);
                    let _e12768 = min((_e12602 + vec3<i32>(1i, 0i, 0i)), _e12621);
                    let _e12777 = (_e12572 + ((_e12768.x + (_e12598.x * (_e12768.y + (_e12598.y * _e12768.z)))) * 4i));
                    let _e12784 = ((((((vec3<f32>(_e12768) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12561) * _e12535) * 2f) - _e12535) - _e12534);
                    let _e12790 = (dot((_e12784 * inverseSqrt(max(dot(_e12784, _e12784), 0.0000000001f))), _e12576) + 1f);
                    let _e12792 = (_e12604.x * _e12634.y);
                    let _e12798 = (_e12777 + 3i);
                    let _e12802 = global_3.member[_e12798][1u];
                    let _e12807 = (((_e12792 * _e12634.z) * ((0.25f * (_e12790 * _e12790)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12802).y > 0.5f)));
                    let _e12810 = global_3.member[_e12777];
                    let _e12814 = global_3.member[(_e12777 + 1i)];
                    let _e12818 = global_3.member[(_e12777 + 2i)];
                    let _e12821 = global_3.member[_e12798];
                    let _e12823 = unpack2x16float(_e12810.x);
                    let _e12825 = unpack2x16float(_e12810.y);
                    let _e12827 = unpack2x16float(_e12810.z);
                    let _e12829 = unpack2x16float(_e12810.w);
                    let _e12831 = unpack2x16float(_e12814.x);
                    let _e12833 = unpack2x16float(_e12814.y);
                    let _e12835 = unpack2x16float(_e12814.z);
                    let _e12837 = unpack2x16float(_e12814.w);
                    let _e12839 = unpack2x16float(_e12818.x);
                    let _e12841 = unpack2x16float(_e12818.y);
                    let _e12843 = unpack2x16float(_e12818.z);
                    let _e12845 = unpack2x16float(_e12818.w);
                    let _e12847 = unpack2x16float(_e12821.x);
                    let _e12903 = ((((((((((vec3<f32>(_e12823.x, _e12823.y, _e12825.x) * 0.282095f) + (vec3<f32>(_e12825.y, _e12827.x, _e12827.y) * _e12605)) + (vec3<f32>(_e12829.x, _e12829.y, _e12831.x) * _e12606)) + (vec3<f32>(_e12831.y, _e12833.x, _e12833.y) * _e12607)) + (vec3<f32>(_e12835.x, _e12835.y, _e12837.x) * _e12609)) + (vec3<f32>(_e12837.y, _e12839.x, _e12839.y) * _e12611)) + (vec3<f32>(_e12841.x, _e12841.y, _e12843.x) * _e12615)) + (vec3<f32>(_e12843.y, _e12845.x, _e12845.y) * _e12616)) + (vec3<f32>(_e12847.x, _e12847.y, unpack2x16float(_e12821.y).x) * _e12620)) * _e12807);
                    let _e12910 = min((_e12602 + vec3<i32>(0i, 1i, 0i)), _e12621);
                    let _e12919 = (_e12572 + ((_e12910.x + (_e12598.x * (_e12910.y + (_e12598.y * _e12910.z)))) * 4i));
                    let _e12926 = ((((((vec3<f32>(_e12910) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12561) * _e12535) * 2f) - _e12535) - _e12534);
                    let _e12932 = (dot((_e12926 * inverseSqrt(max(dot(_e12926, _e12926), 0.0000000001f))), _e12576) + 1f);
                    let _e12934 = (_e12634.x * _e12604.y);
                    let _e12940 = (_e12919 + 3i);
                    let _e12944 = global_3.member[_e12940][1u];
                    let _e12949 = (((_e12934 * _e12634.z) * ((0.25f * (_e12932 * _e12932)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12944).y > 0.5f)));
                    let _e12952 = global_3.member[_e12919];
                    let _e12956 = global_3.member[(_e12919 + 1i)];
                    let _e12960 = global_3.member[(_e12919 + 2i)];
                    let _e12963 = global_3.member[_e12940];
                    let _e12965 = unpack2x16float(_e12952.x);
                    let _e12967 = unpack2x16float(_e12952.y);
                    let _e12969 = unpack2x16float(_e12952.z);
                    let _e12971 = unpack2x16float(_e12952.w);
                    let _e12973 = unpack2x16float(_e12956.x);
                    let _e12975 = unpack2x16float(_e12956.y);
                    let _e12977 = unpack2x16float(_e12956.z);
                    let _e12979 = unpack2x16float(_e12956.w);
                    let _e12981 = unpack2x16float(_e12960.x);
                    let _e12983 = unpack2x16float(_e12960.y);
                    let _e12985 = unpack2x16float(_e12960.z);
                    let _e12987 = unpack2x16float(_e12960.w);
                    let _e12989 = unpack2x16float(_e12963.x);
                    let _e13045 = ((((((((((vec3<f32>(_e12965.x, _e12965.y, _e12967.x) * 0.282095f) + (vec3<f32>(_e12967.y, _e12969.x, _e12969.y) * _e12605)) + (vec3<f32>(_e12971.x, _e12971.y, _e12973.x) * _e12606)) + (vec3<f32>(_e12973.y, _e12975.x, _e12975.y) * _e12607)) + (vec3<f32>(_e12977.x, _e12977.y, _e12979.x) * _e12609)) + (vec3<f32>(_e12979.y, _e12981.x, _e12981.y) * _e12611)) + (vec3<f32>(_e12983.x, _e12983.y, _e12985.x) * _e12615)) + (vec3<f32>(_e12985.y, _e12987.x, _e12987.y) * _e12616)) + (vec3<f32>(_e12989.x, _e12989.y, unpack2x16float(_e12963.y).x) * _e12620)) * _e12949);
                    let _e13052 = min((_e12602 + vec3<i32>(1i, 1i, 0i)), _e12621);
                    let _e13061 = (_e12572 + ((_e13052.x + (_e12598.x * (_e13052.y + (_e12598.y * _e13052.z)))) * 4i));
                    let _e13068 = ((((((vec3<f32>(_e13052) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12561) * _e12535) * 2f) - _e12535) - _e12534);
                    let _e13074 = (dot((_e13068 * inverseSqrt(max(dot(_e13068, _e13068), 0.0000000001f))), _e12576) + 1f);
                    let _e13075 = (_e12604.x * _e12604.y);
                    let _e13081 = (_e13061 + 3i);
                    let _e13085 = global_3.member[_e13081][1u];
                    let _e13090 = (((_e13075 * _e12634.z) * ((0.25f * (_e13074 * _e13074)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13085).y > 0.5f)));
                    let _e13093 = global_3.member[_e13061];
                    let _e13097 = global_3.member[(_e13061 + 1i)];
                    let _e13101 = global_3.member[(_e13061 + 2i)];
                    let _e13104 = global_3.member[_e13081];
                    let _e13106 = unpack2x16float(_e13093.x);
                    let _e13108 = unpack2x16float(_e13093.y);
                    let _e13110 = unpack2x16float(_e13093.z);
                    let _e13112 = unpack2x16float(_e13093.w);
                    let _e13114 = unpack2x16float(_e13097.x);
                    let _e13116 = unpack2x16float(_e13097.y);
                    let _e13118 = unpack2x16float(_e13097.z);
                    let _e13120 = unpack2x16float(_e13097.w);
                    let _e13122 = unpack2x16float(_e13101.x);
                    let _e13124 = unpack2x16float(_e13101.y);
                    let _e13126 = unpack2x16float(_e13101.z);
                    let _e13128 = unpack2x16float(_e13101.w);
                    let _e13130 = unpack2x16float(_e13104.x);
                    let _e13186 = ((((((((((vec3<f32>(_e13106.x, _e13106.y, _e13108.x) * 0.282095f) + (vec3<f32>(_e13108.y, _e13110.x, _e13110.y) * _e12605)) + (vec3<f32>(_e13112.x, _e13112.y, _e13114.x) * _e12606)) + (vec3<f32>(_e13114.y, _e13116.x, _e13116.y) * _e12607)) + (vec3<f32>(_e13118.x, _e13118.y, _e13120.x) * _e12609)) + (vec3<f32>(_e13120.y, _e13122.x, _e13122.y) * _e12611)) + (vec3<f32>(_e13124.x, _e13124.y, _e13126.x) * _e12615)) + (vec3<f32>(_e13126.y, _e13128.x, _e13128.y) * _e12616)) + (vec3<f32>(_e13130.x, _e13130.y, unpack2x16float(_e13104.y).x) * _e12620)) * _e13090);
                    let _e13193 = min((_e12602 + vec3<i32>(0i, 0i, 1i)), _e12621);
                    let _e13202 = (_e12572 + ((_e13193.x + (_e12598.x * (_e13193.y + (_e12598.y * _e13193.z)))) * 4i));
                    let _e13209 = ((((((vec3<f32>(_e13193) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12561) * _e12535) * 2f) - _e12535) - _e12534);
                    let _e13215 = (dot((_e13209 * inverseSqrt(max(dot(_e13209, _e13209), 0.0000000001f))), _e12576) + 1f);
                    let _e13222 = (_e13202 + 3i);
                    let _e13226 = global_3.member[_e13222][1u];
                    let _e13231 = (((_e12650 * _e12604.z) * ((0.25f * (_e13215 * _e13215)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13226).y > 0.5f)));
                    let _e13234 = global_3.member[_e13202];
                    let _e13238 = global_3.member[(_e13202 + 1i)];
                    let _e13242 = global_3.member[(_e13202 + 2i)];
                    let _e13245 = global_3.member[_e13222];
                    let _e13247 = unpack2x16float(_e13234.x);
                    let _e13249 = unpack2x16float(_e13234.y);
                    let _e13251 = unpack2x16float(_e13234.z);
                    let _e13253 = unpack2x16float(_e13234.w);
                    let _e13255 = unpack2x16float(_e13238.x);
                    let _e13257 = unpack2x16float(_e13238.y);
                    let _e13259 = unpack2x16float(_e13238.z);
                    let _e13261 = unpack2x16float(_e13238.w);
                    let _e13263 = unpack2x16float(_e13242.x);
                    let _e13265 = unpack2x16float(_e13242.y);
                    let _e13267 = unpack2x16float(_e13242.z);
                    let _e13269 = unpack2x16float(_e13242.w);
                    let _e13271 = unpack2x16float(_e13245.x);
                    let _e13327 = ((((((((((vec3<f32>(_e13247.x, _e13247.y, _e13249.x) * 0.282095f) + (vec3<f32>(_e13249.y, _e13251.x, _e13251.y) * _e12605)) + (vec3<f32>(_e13253.x, _e13253.y, _e13255.x) * _e12606)) + (vec3<f32>(_e13255.y, _e13257.x, _e13257.y) * _e12607)) + (vec3<f32>(_e13259.x, _e13259.y, _e13261.x) * _e12609)) + (vec3<f32>(_e13261.y, _e13263.x, _e13263.y) * _e12611)) + (vec3<f32>(_e13265.x, _e13265.y, _e13267.x) * _e12615)) + (vec3<f32>(_e13267.y, _e13269.x, _e13269.y) * _e12616)) + (vec3<f32>(_e13271.x, _e13271.y, unpack2x16float(_e13245.y).x) * _e12620)) * _e13231);
                    let _e13334 = min((_e12602 + vec3<i32>(1i, 0i, 1i)), _e12621);
                    let _e13343 = (_e12572 + ((_e13334.x + (_e12598.x * (_e13334.y + (_e12598.y * _e13334.z)))) * 4i));
                    let _e13350 = ((((((vec3<f32>(_e13334) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12561) * _e12535) * 2f) - _e12535) - _e12534);
                    let _e13356 = (dot((_e13350 * inverseSqrt(max(dot(_e13350, _e13350), 0.0000000001f))), _e12576) + 1f);
                    let _e13362 = (_e13343 + 3i);
                    let _e13366 = global_3.member[_e13362][1u];
                    let _e13371 = (((_e12792 * _e12604.z) * ((0.25f * (_e13356 * _e13356)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13366).y > 0.5f)));
                    let _e13374 = global_3.member[_e13343];
                    let _e13378 = global_3.member[(_e13343 + 1i)];
                    let _e13382 = global_3.member[(_e13343 + 2i)];
                    let _e13385 = global_3.member[_e13362];
                    let _e13387 = unpack2x16float(_e13374.x);
                    let _e13389 = unpack2x16float(_e13374.y);
                    let _e13391 = unpack2x16float(_e13374.z);
                    let _e13393 = unpack2x16float(_e13374.w);
                    let _e13395 = unpack2x16float(_e13378.x);
                    let _e13397 = unpack2x16float(_e13378.y);
                    let _e13399 = unpack2x16float(_e13378.z);
                    let _e13401 = unpack2x16float(_e13378.w);
                    let _e13403 = unpack2x16float(_e13382.x);
                    let _e13405 = unpack2x16float(_e13382.y);
                    let _e13407 = unpack2x16float(_e13382.z);
                    let _e13409 = unpack2x16float(_e13382.w);
                    let _e13411 = unpack2x16float(_e13385.x);
                    let _e13467 = ((((((((((vec3<f32>(_e13387.x, _e13387.y, _e13389.x) * 0.282095f) + (vec3<f32>(_e13389.y, _e13391.x, _e13391.y) * _e12605)) + (vec3<f32>(_e13393.x, _e13393.y, _e13395.x) * _e12606)) + (vec3<f32>(_e13395.y, _e13397.x, _e13397.y) * _e12607)) + (vec3<f32>(_e13399.x, _e13399.y, _e13401.x) * _e12609)) + (vec3<f32>(_e13401.y, _e13403.x, _e13403.y) * _e12611)) + (vec3<f32>(_e13405.x, _e13405.y, _e13407.x) * _e12615)) + (vec3<f32>(_e13407.y, _e13409.x, _e13409.y) * _e12616)) + (vec3<f32>(_e13411.x, _e13411.y, unpack2x16float(_e13385.y).x) * _e12620)) * _e13371);
                    let _e13474 = min((_e12602 + vec3<i32>(0i, 1i, 1i)), _e12621);
                    let _e13483 = (_e12572 + ((_e13474.x + (_e12598.x * (_e13474.y + (_e12598.y * _e13474.z)))) * 4i));
                    let _e13490 = ((((((vec3<f32>(_e13474) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12561) * _e12535) * 2f) - _e12535) - _e12534);
                    let _e13496 = (dot((_e13490 * inverseSqrt(max(dot(_e13490, _e13490), 0.0000000001f))), _e12576) + 1f);
                    let _e13502 = (_e13483 + 3i);
                    let _e13506 = global_3.member[_e13502][1u];
                    let _e13511 = (((_e12934 * _e12604.z) * ((0.25f * (_e13496 * _e13496)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13506).y > 0.5f)));
                    let _e13514 = global_3.member[_e13483];
                    let _e13518 = global_3.member[(_e13483 + 1i)];
                    let _e13522 = global_3.member[(_e13483 + 2i)];
                    let _e13525 = global_3.member[_e13502];
                    let _e13527 = unpack2x16float(_e13514.x);
                    let _e13529 = unpack2x16float(_e13514.y);
                    let _e13531 = unpack2x16float(_e13514.z);
                    let _e13533 = unpack2x16float(_e13514.w);
                    let _e13535 = unpack2x16float(_e13518.x);
                    let _e13537 = unpack2x16float(_e13518.y);
                    let _e13539 = unpack2x16float(_e13518.z);
                    let _e13541 = unpack2x16float(_e13518.w);
                    let _e13543 = unpack2x16float(_e13522.x);
                    let _e13545 = unpack2x16float(_e13522.y);
                    let _e13547 = unpack2x16float(_e13522.z);
                    let _e13549 = unpack2x16float(_e13522.w);
                    let _e13551 = unpack2x16float(_e13525.x);
                    let _e13607 = ((((((((((vec3<f32>(_e13527.x, _e13527.y, _e13529.x) * 0.282095f) + (vec3<f32>(_e13529.y, _e13531.x, _e13531.y) * _e12605)) + (vec3<f32>(_e13533.x, _e13533.y, _e13535.x) * _e12606)) + (vec3<f32>(_e13535.y, _e13537.x, _e13537.y) * _e12607)) + (vec3<f32>(_e13539.x, _e13539.y, _e13541.x) * _e12609)) + (vec3<f32>(_e13541.y, _e13543.x, _e13543.y) * _e12611)) + (vec3<f32>(_e13545.x, _e13545.y, _e13547.x) * _e12615)) + (vec3<f32>(_e13547.y, _e13549.x, _e13549.y) * _e12616)) + (vec3<f32>(_e13551.x, _e13551.y, unpack2x16float(_e13525.y).x) * _e12620)) * _e13511);
                    let _e13614 = min((_e12602 + vec3<i32>(1i, 1i, 1i)), _e12621);
                    let _e13623 = (_e12572 + ((_e13614.x + (_e12598.x * (_e13614.y + (_e12598.y * _e13614.z)))) * 4i));
                    let _e13630 = ((((((vec3<f32>(_e13614) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12561) * _e12535) * 2f) - _e12535) - _e12534);
                    let _e13636 = (dot((_e13630 * inverseSqrt(max(dot(_e13630, _e13630), 0.0000000001f))), _e12576) + 1f);
                    let _e13642 = (_e13623 + 3i);
                    let _e13646 = global_3.member[_e13642][1u];
                    let _e13651 = (((_e13075 * _e12604.z) * ((0.25f * (_e13636 * _e13636)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13646).y > 0.5f)));
                    let _e13654 = global_3.member[_e13623];
                    let _e13658 = global_3.member[(_e13623 + 1i)];
                    let _e13662 = global_3.member[(_e13623 + 2i)];
                    let _e13665 = global_3.member[_e13642];
                    let _e13667 = unpack2x16float(_e13654.x);
                    let _e13669 = unpack2x16float(_e13654.y);
                    let _e13671 = unpack2x16float(_e13654.z);
                    let _e13673 = unpack2x16float(_e13654.w);
                    let _e13675 = unpack2x16float(_e13658.x);
                    let _e13677 = unpack2x16float(_e13658.y);
                    let _e13679 = unpack2x16float(_e13658.z);
                    let _e13681 = unpack2x16float(_e13658.w);
                    let _e13683 = unpack2x16float(_e13662.x);
                    let _e13685 = unpack2x16float(_e13662.y);
                    let _e13687 = unpack2x16float(_e13662.z);
                    let _e13689 = unpack2x16float(_e13662.w);
                    let _e13691 = unpack2x16float(_e13665.x);
                    let _e13747 = ((((((((((vec3<f32>(_e13667.x, _e13667.y, _e13669.x) * 0.282095f) + (vec3<f32>(_e13669.y, _e13671.x, _e13671.y) * _e12605)) + (vec3<f32>(_e13673.x, _e13673.y, _e13675.x) * _e12606)) + (vec3<f32>(_e13675.y, _e13677.x, _e13677.y) * _e12607)) + (vec3<f32>(_e13679.x, _e13679.y, _e13681.x) * _e12609)) + (vec3<f32>(_e13681.y, _e13683.x, _e13683.y) * _e12611)) + (vec3<f32>(_e13685.x, _e13685.y, _e13687.x) * _e12615)) + (vec3<f32>(_e13687.y, _e13689.x, _e13689.y) * _e12616)) + (vec3<f32>(_e13691.x, _e13691.y, unpack2x16float(_e13665.y).x) * _e12620)) * _e13651);
                    let _e13752 = (((((((vec4<f32>(_e12762.x, _e12762.y, _e12762.z, _e12666) + vec4<f32>(_e12903.x, _e12903.y, _e12903.z, _e12807)) + vec4<f32>(_e13045.x, _e13045.y, _e13045.z, _e12949)) + vec4<f32>(_e13186.x, _e13186.y, _e13186.z, _e13090)) + vec4<f32>(_e13327.x, _e13327.y, _e13327.z, _e13231)) + vec4<f32>(_e13467.x, _e13467.y, _e13467.z, _e13371)) + vec4<f32>(_e13607.x, _e13607.y, _e13607.z, _e13511)) + vec4<f32>(_e13747.x, _e13747.y, _e13747.z, _e13651));
                    phi_40220_ = _e12497;
                    if (_e13752.w > 0.00001f) {
                        phi_40220_ = mix(_e12497, ((max(_e13752.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e13752.w)) * _e12566.z), vec3(_e12554));
                    }
                    let _e13764 = phi_40220_;
                    phi_40219_ = _e13764;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e13766 = phi_40219_;
                    phi_39473_ = _e13766;
                    phi_39472_ = (_e12499 + 1i);
                }
            }
            let _e14272 = local_130;
            phi_39474_ = _e14272;
        }
        let _e13769 = phi_39474_;
        phi_39663_ = (_e13769 * _e1932);
    }
    let _e13772 = phi_39663_;
    let _e13775 = global.member_33[3u];
    phi_39692_ = _e13772;
    if (_e13775 > 0.5f) {
        phi_39692_ = (_e13772 / (vec3<f32>(1f, 1f, 1f) + _e13772));
    }
    let _e13780 = phi_39692_;
    let _e13783 = global_23.member_1[3u];
    let _e13784 = (_e13783 > 0.5f);
    phi_7100_ = _e13784;
    if _e13784 {
        phi_7100_ = (_e13775 < 0.5f);
    }
    let _e13787 = phi_7100_;
    phi_39693_ = ((_e604 * _e607) * _e594.w);
    if _e13787 {
        phi_39693_ = (-1f - max(dot((_e12343 * (1f - _e12405)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e13794 = phi_39693_;
    global_32 = vec4<f32>(_e13780.x, _e13780.y, _e13780.z, _e13794);
    let _e13799 = global_34;
    let _e13800 = global_35;
    switch bitcast<i32>(0u) {
        default: {
            if (_e13800.w <= 0f) {
                phi_39952_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_39952_ = (((_e13800.xy / vec2(_e13800.w)) - (_e13799.xy / vec2(_e13799.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e13814 = phi_39952_;
    global_33 = _e13814;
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
    global_29 = param_11;
    global_34 = param_12;
    global_35 = param_13;
    function_();
    let _e30 = global_32;
    let _e31 = global_33;
    return FragmentOutput(_e30, _e31);
}

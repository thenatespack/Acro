// Generated from mesh_skin_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 7bfae7ba9a056edd
// glsl-fnv1a64: 85dc6b26f875615b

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
@group(2) @binding(12) 
var global_29: texture_2d<f32>;
var<private> global_30: vec4<f32>;
@group(2) @binding(10) 
var global_31: texture_2d<f32>;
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
    var phi_40029_: vec2<f32>;
    var phi_40030_: vec2<f32>;
    var phi_40031_: vec2<f32>;
    var phi_40032_: vec2<f32>;
    var phi_40033_: vec2<f32>;
    var phi_40034_: vec2<f32>;
    var phi_40035_: vec2<f32>;
    var phi_40036_: vec2<f32>;
    var phi_40037_: vec2<f32>;
    var phi_40038_: vec4<f32>;
    var phi_40039_: vec4<f32>;
    var phi_40040_: vec4<f32>;
    var phi_40211_: vec4<f32>;
    var phi_40189_: vec2<f32>;
    var phi_40162_: vec4<f32>;
    var phi_40142_: vec2<f32>;
    var phi_40117_: vec4<f32>;
    var phi_40098_: vec2<f32>;
    var phi_40079_: vec3<f32>;
    var phi_40059_: vec3<f32>;
    var phi_40041_: vec4<f32>;
    var phi_40044_: vec3<f32>;
    var phi_40042_: f32;
    var local_51: vec3<f32>;
    var phi_41033_: vec2<f32>;
    var phi_40960_: f32;
    var phi_40380_: vec3<f32>;
    var phi_40047_: vec3<f32>;
    var phi_40074_: vec3<f32>;
    var phi_40844_: vec4<f32>;
    var phi_40056_: vec3<f32>;
    var phi_40048_: vec3<f32>;
    var phi_40129_: vec2<f32>;
    var phi_40130_: vec3<f32>;
    var phi_40180_: vec3<f32>;
    var phi_40173_: vec2<f32>;
    var phi_40174_: vec3<f32>;
    var phi_40229_: vec3<f32>;
    var phi_40222_: vec2<f32>;
    var phi_40223_: vec3<f32>;
    var phi_40230_: vec3<f32>;
    var phi_40050_: vec2<f32>;
    var phi_40051_: vec3<f32>;
    var phi_40236_: vec3<f32>;
    var phi_40235_: vec3<f32>;
    var phi_40234_: vec3<f32>;
    var phi_40231_: f32;
    var phi_7085_: bool;
    var phi_41116_: vec3<f32>;
    var phi_40237_: i32;
    var phi_9401_: bool;
    var local_52: i32;
    var local_53: i32;
    var phi_40239_: f32;
    var local_54: i32;
    var local_55: i32;
    var phi_9591_: bool;
    var phi_9598_: bool;
    var phi_9605_: bool;
    var local_56: i32;
    var local_57: i32;
    var local_58: i32;
    var local_59: f32;
    var phi_40256_: vec2<f32>;
    var phi_40254_: f32;
    var phi_40253_: f32;
    var phi_40252_: i32;
    var local_60: f32;
    var local_61: f32;
    var phi_40244_: f32;
    var phi_40241_: i32;
    var phi_40250_: f32;
    var phi_40247_: i32;
    var local_62: f32;
    var phi_40251_: f32;
    var phi_40255_: f32;
    var phi_40257_: f32;
    var local_63: i32;
    var local_64: i32;
    var local_65: i32;
    var local_66: bool;
    var phi_40268_: f32;
    var phi_10077_: bool;
    var phi_10084_: bool;
    var phi_10091_: bool;
    var local_67: f32;
    var phi_40286_: vec2<f32>;
    var phi_40284_: f32;
    var phi_40283_: f32;
    var phi_40282_: i32;
    var local_68: f32;
    var local_69: f32;
    var phi_40274_: f32;
    var phi_40271_: i32;
    var phi_40280_: f32;
    var phi_40277_: i32;
    var local_70: f32;
    var phi_40281_: f32;
    var phi_40285_: f32;
    var phi_40287_: f32;
    var phi_40313_: f32;
    var phi_40310_: vec3<f32>;
    var phi_40312_: f32;
    var phi_40309_: vec3<f32>;
    var phi_40315_: vec3<f32>;
    var phi_40314_: f32;
    var local_71: f32;
    var phi_40345_: f32;
    var phi_40344_: f32;
    var phi_40343_: i32;
    var phi_40355_: f32;
    var phi_40351_: f32;
    var phi_40346_: i32;
    var phi_10574_: bool;
    var phi_10582_: bool;
    var local_72: f32;
    var phi_10619_: bool;
    var phi_43419_: f32;
    var phi_43418_: f32;
    var local_73: f32;
    var local_74: f32;
    var local_75: f32;
    var phi_40360_: f32;
    var phi_41170_: f32;
    var phi_41169_: f32;
    var phi_41098_: vec3<f32>;
    var phi_40686_: vec4<f32>;
    var phi_40788_: vec4<f32>;
    var phi_40789_: vec4<f32>;
    var phi_40790_: vec4<f32>;
    var phi_40791_: f32;
    var phi_40816_: vec4<f32>;
    var phi_40828_: vec4<f32>;
    var phi_40829_: vec4<f32>;
    var phi_40830_: vec4<f32>;
    var phi_40897_: f32;
    var phi_41184_: f32;
    var phi_42285_: vec3<f32>;
    var phi_42284_: i32;
    var local_76: vec3<f32>;
    var phi_42286_: vec3<f32>;
    var phi_42296_: vec3<f32>;
    var phi_42295_: i32;
    var local_77: vec3<f32>;
    var phi_42297_: vec3<f32>;
    var phi_42303_: vec3<f32>;
    var phi_42302_: i32;
    var phi_43407_: f32;
    var phi_43568_: vec3<f32>;
    var phi_43567_: vec3<f32>;
    var local_78: vec3<f32>;
    var phi_42313_: vec3<f32>;
    var phi_42314_: vec3<f32>;
    var phi_42310_: u32;
    var phi_14085_: bool;
    var phi_14092_: bool;
    var phi_14099_: bool;
    var phi_14106_: bool;
    var phi_43300_: vec2<f32>;
    var phi_43298_: f32;
    var phi_43297_: f32;
    var phi_43296_: i32;
    var local_79: f32;
    var local_80: f32;
    var phi_43288_: f32;
    var phi_43285_: i32;
    var phi_43294_: f32;
    var phi_43291_: i32;
    var local_81: f32;
    var phi_43295_: f32;
    var phi_43299_: f32;
    var phi_14178_: bool;
    var phi_43268_: i32;
    var phi_43267_: i32;
    var phi_43265_: f32;
    var phi_43284_: vec2<f32>;
    var phi_43282_: f32;
    var phi_43281_: f32;
    var phi_43280_: i32;
    var local_82: f32;
    var local_83: f32;
    var phi_43272_: f32;
    var phi_43269_: i32;
    var phi_43278_: f32;
    var phi_43275_: i32;
    var local_84: f32;
    var phi_43279_: f32;
    var phi_43283_: f32;
    var phi_43301_: f32;
    var phi_43364_: vec3<f32>;
    var phi_42312_: vec3<f32>;
    var phi_40927_: vec4<f32>;
    var phi_40941_: vec4<f32>;
    var phi_40942_: vec4<f32>;
    var phi_40943_: vec4<f32>;
    var phi_41186_: f32;
    var phi_41185_: f32;
    var phi_41951_: vec2<f32>;
    var phi_41952_: vec3<f32>;
    var phi_41953_: vec3<f32>;
    var phi_41954_: vec3<f32>;
    var phi_41958_: vec3<f32>;
    var phi_41957_: vec3<f32>;
    var phi_41956_: vec3<f32>;
    var local_85: vec3<f32>;
    var phi_15290_: bool;
    var local_86: vec3<f32>;
    var local_87: vec3<f32>;
    var local_88: vec3<f32>;
    var phi_41962_: vec2<f32>;
    var phi_41969_: f32;
    var phi_41967_: f32;
    var phi_41963_: vec3<f32>;
    var phi_41972_: vec3<f32>;
    var phi_41971_: i32;
    var local_89: vec3<f32>;
    var phi_41973_: i32;
    var phi_41974_: i32;
    var phi_41980_: i32;
    var phi_41981_: i32;
    var phi_41997_: vec3<f32>;
    var phi_41987_: vec3<f32>;
    var phi_41995_: vec3<f32>;
    var phi_41994_: i32;
    var phi_42279_: f32;
    var phi_43546_: vec3<f32>;
    var phi_43545_: vec3<f32>;
    var phi_42088_: vec3<f32>;
    var phi_42066_: vec3<f32>;
    var phi_42000_: f32;
    var phi_41999_: i32;
    var phi_42001_: f32;
    var phi_42002_: vec3<f32>;
    var phi_42003_: vec3<f32>;
    var phi_42004_: i32;
    var phi_42005_: i32;
    var phi_42011_: vec2<u32>;
    var phi_42013_: vec2<u32>;
    var phi_42016_: vec2<u32>;
    var phi_42017_: vec2<u32>;
    var phi_42018_: i32;
    var phi_42019_: i32;
    var phi_42025_: vec2<u32>;
    var phi_42027_: vec2<u32>;
    var phi_42030_: vec2<u32>;
    var phi_42031_: vec2<u32>;
    var phi_43551_: vec3<f32>;
    var phi_43550_: f32;
    var local_90: f32;
    var local_91: vec3<f32>;
    var phi_42109_: vec3<f32>;
    var phi_42182_: vec3<f32>;
    var phi_42145_: vec3<f32>;
    var phi_42141_: u32;
    var phi_42181_: vec3<f32>;
    var phi_42144_: vec3<f32>;
    var phi_42142_: vec2<f32>;
    var phi_41187_: vec3<f32>;
    var phi_22937_: bool;
    var phi_41188_: f32;
    var phi_41189_: f32;
    var phi_41190_: i32;
    var phi_41196_: vec3<f32>;
    var phi_41198_: vec3<f32>;
    var phi_41200_: vec3<f32>;
    var phi_41202_: vec3<f32>;
    var phi_41201_: i32;
    var local_92: vec3<f32>;
    var phi_41203_: vec3<f32>;
    var phi_41209_: f32;
    var phi_41210_: vec3<f32>;
    var phi_23066_: bool;
    var phi_23072_: bool;
    var phi_41215_: i32;
    var phi_24757_: bool;
    var local_93: i32;
    var local_94: i32;
    var local_95: i32;
    var phi_24946_: bool;
    var phi_24953_: bool;
    var phi_24960_: bool;
    var local_96: i32;
    var local_97: i32;
    var phi_41217_: f32;
    var local_98: f32;
    var phi_41233_: vec2<f32>;
    var phi_41231_: f32;
    var phi_41230_: f32;
    var phi_41229_: i32;
    var local_99: f32;
    var local_100: f32;
    var phi_41221_: f32;
    var phi_41218_: i32;
    var phi_41227_: f32;
    var phi_41224_: i32;
    var local_101: f32;
    var phi_41228_: f32;
    var phi_41232_: f32;
    var phi_41234_: f32;
    var phi_41237_: vec3<f32>;
    var phi_41236_: vec3<f32>;
    var phi_41235_: i32;
    var local_102: mat4x4<f32>;
    var phi_25475_: bool;
    var phi_25482_: bool;
    var phi_25489_: bool;
    var local_103: i32;
    var local_104: i32;
    var local_105: mat4x4<f32>;
    var local_106: mat4x4<f32>;
    var local_107: mat4x4<f32>;
    var phi_41250_: f32;
    var local_108: f32;
    var phi_41266_: vec2<f32>;
    var phi_41264_: f32;
    var phi_41263_: f32;
    var phi_41262_: i32;
    var local_109: f32;
    var local_110: f32;
    var phi_41254_: f32;
    var phi_41251_: i32;
    var phi_41260_: f32;
    var phi_41257_: i32;
    var local_111: f32;
    var phi_41261_: f32;
    var phi_41265_: f32;
    var phi_41267_: f32;
    var phi_41290_: vec3<f32>;
    var phi_41291_: vec3<f32>;
    var phi_41510_: vec3<f32>;
    var phi_41575_: vec3<f32>;
    var phi_41511_: vec3<f32>;
    var phi_41323_: u32;
    var phi_26234_: bool;
    var phi_26241_: bool;
    var phi_26248_: bool;
    var phi_26255_: bool;
    var phi_41637_: vec2<f32>;
    var phi_41635_: f32;
    var phi_41634_: f32;
    var phi_41633_: i32;
    var local_112: f32;
    var local_113: f32;
    var phi_41625_: f32;
    var phi_41622_: i32;
    var phi_41631_: f32;
    var phi_41628_: i32;
    var local_114: f32;
    var phi_41632_: f32;
    var phi_41636_: f32;
    var phi_26327_: bool;
    var phi_41605_: i32;
    var phi_41604_: i32;
    var phi_41602_: f32;
    var phi_41621_: vec2<f32>;
    var phi_41619_: f32;
    var phi_41618_: f32;
    var phi_41617_: i32;
    var local_115: f32;
    var local_116: f32;
    var phi_41609_: f32;
    var phi_41606_: i32;
    var phi_41615_: f32;
    var phi_41612_: i32;
    var local_117: f32;
    var phi_41616_: f32;
    var phi_41620_: f32;
    var phi_41638_: f32;
    var phi_41639_: f32;
    var phi_41641_: vec3<f32>;
    var phi_41640_: i32;
    var local_118: vec3<f32>;
    var phi_41642_: vec3<f32>;
    var phi_41689_: f32;
    var phi_41690_: vec3<f32>;
    var phi_23184_: bool;
    var phi_27701_: bool;
    var phi_27708_: bool;
    var phi_27715_: bool;
    var phi_27722_: bool;
    var phi_41751_: vec2<f32>;
    var phi_41749_: f32;
    var phi_41748_: f32;
    var phi_41747_: i32;
    var local_119: f32;
    var local_120: f32;
    var phi_41739_: f32;
    var phi_41736_: i32;
    var phi_41745_: f32;
    var phi_41742_: i32;
    var local_121: f32;
    var phi_41746_: f32;
    var phi_41750_: f32;
    var phi_27794_: bool;
    var phi_41719_: i32;
    var phi_41718_: i32;
    var phi_41716_: f32;
    var phi_41735_: vec2<f32>;
    var phi_41733_: f32;
    var phi_41732_: f32;
    var phi_41731_: i32;
    var local_122: f32;
    var local_123: f32;
    var phi_41723_: f32;
    var phi_41720_: i32;
    var phi_41729_: f32;
    var phi_41726_: i32;
    var local_124: f32;
    var phi_41730_: f32;
    var phi_41734_: f32;
    var phi_41752_: f32;
    var phi_41755_: vec3<f32>;
    var phi_41754_: vec3<f32>;
    var phi_41753_: i32;
    var local_125: bool;
    var phi_28764_: bool;
    var phi_28771_: bool;
    var phi_28778_: bool;
    var phi_28785_: bool;
    var phi_41791_: vec2<f32>;
    var phi_41789_: f32;
    var phi_41788_: f32;
    var phi_41787_: i32;
    var local_126: f32;
    var local_127: f32;
    var phi_41779_: f32;
    var phi_41776_: i32;
    var phi_41785_: f32;
    var phi_41782_: i32;
    var local_128: f32;
    var phi_41786_: f32;
    var phi_41790_: f32;
    var local_129: u32;
    var phi_28857_: bool;
    var phi_41759_: i32;
    var phi_41758_: i32;
    var phi_41756_: f32;
    var phi_41775_: vec2<f32>;
    var phi_41773_: f32;
    var phi_41772_: f32;
    var phi_41771_: i32;
    var local_130: f32;
    var local_131: f32;
    var phi_41763_: f32;
    var phi_41760_: i32;
    var phi_41769_: f32;
    var phi_41766_: i32;
    var local_132: f32;
    var phi_41770_: f32;
    var phi_41774_: f32;
    var phi_41792_: f32;
    var phi_41833_: vec3<f32>;
    var phi_41834_: vec3<f32>;
    var phi_43487_: vec3<f32>;
    var phi_41544_: vec3<f32>;
    var phi_41509_: vec3<f32>;
    var phi_41359_: vec3<f32>;
    var phi_41358_: i32;
    var local_133: vec3<f32>;
    var phi_41360_: i32;
    var phi_41361_: i32;
    var phi_41367_: i32;
    var phi_41368_: i32;
    var phi_41384_: vec3<f32>;
    var phi_41374_: vec3<f32>;
    var phi_41382_: vec3<f32>;
    var phi_41381_: i32;
    var phi_41597_: f32;
    var phi_43481_: vec3<f32>;
    var phi_43480_: vec3<f32>;
    var phi_41475_: vec3<f32>;
    var phi_41453_: vec3<f32>;
    var phi_41387_: f32;
    var phi_41386_: i32;
    var phi_41388_: f32;
    var phi_41389_: vec3<f32>;
    var phi_41390_: vec3<f32>;
    var phi_41391_: i32;
    var phi_41392_: i32;
    var phi_41398_: vec2<u32>;
    var phi_41400_: vec2<u32>;
    var phi_41403_: vec2<u32>;
    var phi_41404_: vec2<u32>;
    var phi_41405_: i32;
    var phi_41406_: i32;
    var phi_41412_: vec2<u32>;
    var phi_41414_: vec2<u32>;
    var phi_41417_: vec2<u32>;
    var phi_41418_: vec2<u32>;
    var phi_43486_: vec3<f32>;
    var phi_43485_: f32;
    var local_134: f32;
    var local_135: vec3<f32>;
    var phi_41496_: vec3<f32>;
    var phi_41497_: vec2<f32>;
    var phi_42952_: vec3<f32>;
    var phi_42315_: vec3<f32>;
    var phi_42943_: vec3<f32>;
    var phi_42311_: vec3<f32>;
    var phi_42517_: f32;
    var phi_42520_: f32;
    var phi_42725_: vec3<f32>;
    var phi_42724_: i32;
    var local_136: vec3<f32>;
    var phi_42726_: vec3<f32>;
    var phi_42730_: vec3<f32>;
    var phi_42729_: i32;
    var phi_43260_: f32;
    var phi_43582_: vec3<f32>;
    var phi_43581_: vec3<f32>;
    var phi_42731_: vec3<f32>;
    var phi_42938_: vec3<f32>;
    var phi_42967_: vec3<f32>;
    var phi_7654_: bool;
    var phi_42968_: f32;
    var phi_43259_: vec2<f32>;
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

    let _e436 = global_10.member_2;
    let _e438 = global_26;
    let _e442 = global_10.member_2[2u];
    let _e445 = global_10.member_3;
    let _e450 = global_10.member_3[2u];
    let _e452 = vec2<f32>((dot(_e436.xy, _e438) + _e442), (dot(_e445.xy, _e438) + _e450));
    let _e455 = global_10.member_7[0u];
    let _e456 = (_e455 > 0f);
    if _e456 {
        let _e459 = global_10.member_7[1u];
        let _e460 = global_14;
        let _e461 = global_15;
        let _e462 = global_16;
        let _e465 = global_11;
        let _e468 = normalize((transpose(mat3x3<f32>(_e460, _e461, _e462)) * normalize(_e465)));
        let _e471 = max((abs(_e468) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e472 = (_e471 * _e471);
        let _e480 = (_e472 / vec3(max(((_e472.x + _e472.y) + _e472.z), 0.00000001f)));
        let _e481 = global_13;
        let _e482 = (_e481 * _e455);
        let _e483 = dpdx(_e481);
        let _e484 = (_e483 * _e455);
        let _e485 = dpdy(_e481);
        let _e486 = (_e485 * _e455);
        let _e488 = global_10.member_7;
        let _e489 = _e488.zw;
        let _e492 = ((_e459 > 0.5f) && (_e459 < 1.5f));
        if _e492 {
            phi_40029_ = _e482.yz;
        } else {
            phi_40029_ = vec2<f32>(_e482.z, -(_e482.y));
        }
        let _e499 = phi_40029_;
        let _e500 = (_e499 + _e489);
        let _e501 = (_e459 > 1.5f);
        if _e501 {
            phi_40030_ = _e482.zx;
        } else {
            phi_40030_ = _e482.xz;
        }
        let _e505 = phi_40030_;
        let _e506 = (_e505 + _e489);
        if _e492 {
            phi_40031_ = _e482.yx;
        } else {
            phi_40031_ = vec2<f32>(_e482.x, -(_e482.y));
        }
        let _e513 = phi_40031_;
        let _e514 = (_e513 + _e489);
        if _e492 {
            phi_40032_ = _e484.yz;
        } else {
            phi_40032_ = vec2<f32>(_e484.z, -(_e484.y));
        }
        let _e521 = phi_40032_;
        if _e492 {
            phi_40033_ = _e486.yz;
        } else {
            phi_40033_ = vec2<f32>(_e486.z, -(_e486.y));
        }
        let _e528 = phi_40033_;
        let _e533 = vec4<f32>(_e521.x, _e521.y, _e528.x, _e528.y);
        if _e501 {
            phi_40034_ = _e484.zx;
        } else {
            phi_40034_ = _e484.xz;
        }
        let _e537 = phi_40034_;
        if _e501 {
            phi_40035_ = _e486.zx;
        } else {
            phi_40035_ = _e486.xz;
        }
        let _e541 = phi_40035_;
        let _e546 = vec4<f32>(_e537.x, _e537.y, _e541.x, _e541.y);
        if _e492 {
            phi_40036_ = _e484.yx;
        } else {
            phi_40036_ = vec2<f32>(_e484.x, -(_e484.y));
        }
        let _e553 = phi_40036_;
        if _e492 {
            phi_40037_ = _e486.yx;
        } else {
            phi_40037_ = vec2<f32>(_e486.x, -(_e486.y));
        }
        let _e560 = phi_40037_;
        let _e565 = vec4<f32>(_e553.x, _e553.y, _e560.x, _e560.y);
        phi_40038_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e480.x > 0f) {
            let _e570 = textureSampleGrad(global_27, global_7, _e500, _e533.xy, _e533.zw);
            phi_40038_ = (_e570 * _e480.x);
        }
        let _e573 = phi_40038_;
        phi_40039_ = _e573;
        if (_e480.y > 0f) {
            let _e578 = textureSampleGrad(global_27, global_7, _e506, _e546.xy, _e546.zw);
            phi_40039_ = (_e573 + (_e578 * _e480.y));
        }
        let _e582 = phi_40039_;
        phi_40040_ = _e582;
        if (_e480.z > 0f) {
            let _e587 = textureSampleGrad(global_27, global_7, _e514, _e565.xy, _e565.zw);
            phi_40040_ = (_e582 + (_e587 * _e480.z));
        }
        let _e591 = phi_40040_;
        phi_40211_ = _e565;
        phi_40189_ = _e514;
        phi_40162_ = _e546;
        phi_40142_ = _e506;
        phi_40117_ = _e533;
        phi_40098_ = _e500;
        phi_40079_ = _e480;
        phi_40059_ = _e468;
        phi_40041_ = _e591;
    } else {
        let _e592 = textureSample(global_27, global_7, _e452);
        phi_40211_ = vec4<f32>();
        phi_40189_ = vec2<f32>();
        phi_40162_ = vec4<f32>();
        phi_40142_ = vec2<f32>();
        phi_40117_ = vec4<f32>();
        phi_40098_ = vec2<f32>();
        phi_40079_ = vec3<f32>();
        phi_40059_ = vec3<f32>();
        phi_40041_ = _e592;
    }
    let _e594 = phi_40211_;
    let _e596 = phi_40189_;
    let _e598 = phi_40162_;
    let _e600 = phi_40142_;
    let _e602 = phi_40117_;
    let _e604 = phi_40098_;
    let _e606 = phi_40079_;
    let _e608 = phi_40059_;
    let _e610 = phi_40041_;
    let _e611 = global_28;
    let _e612 = _e611.xyz;
    let _e614 = global_10.member;
    let _e617 = _e610.xyz;
    let _e618 = ((_e612 * _e614.xyz) * _e617);
    let _e620 = global_28[3u];
    let _e623 = global_10.member[3u];
    let _e629 = global_10.member_1[0u];
    phi_40044_ = _e618;
    if (_e629 > 0.5f) {
        let _e631 = global_19;
        let _e634 = floor((_e631.xz * vec2<f32>(0.5f, 0.5f)));
        let _e638 = abs((_e634.x + _e634.y));
        phi_40044_ = (_e618 * select(0.75f, 1f, ((_e638 - (floor((_e638 / 2f)) * 2f)) < 0.5f)));
    }
    let _e647 = phi_40044_;
    let _e650 = global_10.member_3[3u];
    phi_41033_ = vec2<f32>(0f, 0f);
    phi_40960_ = 0f;
    phi_40380_ = _e647;
    if (_e650 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e655 = global_10.member_2[3u];
                let _e657 = vec4<f32>(_e655, _e650, 0f, 0f).xyy;
                let _e659 = floor((_e657 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e661 = (_e657 - (_e659 * 65536f));
                let _e663 = floor((_e661 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e665 = (_e661 - (_e663 * 256f));
                let _e677 = (_e659.y - 128f);
                let _e684 = (floor((_e677 * 0.03125f)) * 0.33333334f);
                let _e688 = global_11;
                let _e689 = normalize(_e688);
                let _e690 = global_12;
                let _e691 = _e690.xyz;
                let _e692 = dot(_e689, _e691);
                let _e698 = ((_e692 / max(length((_e691 - (_e689 * _e692))), 0.000001f)) * 25.5f);
                local_51 = ((vec3<f32>(_e665.x, _e663.x, _e659.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_137 = (vec2<f32>(_e665.y, _e663.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e698) < -2f) {
                    phi_40042_ = 0f;
                    break;
                }
                let _e701 = global_13;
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
                phi_40042_ = smoothstep(-(_e1026), _e1026, ((_e698 + -24.45f) + ((((mix(mix(mix((f32(((_e719 ^ (_e719 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e737 ^ (_e737 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e708.x), mix((f32(((_e757 ^ (_e757 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e775 ^ (_e775 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e708.x), _e708.y), mix(mix((f32(((_e796 ^ (_e796 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e814 ^ (_e814 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e708.x), mix((f32(((_e833 ^ (_e833 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e851 ^ (_e851 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e708.x), _e708.y), _e708.z) * 0.65f) + (mix(mix(mix((f32(((_e881 ^ (_e881 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e899 ^ (_e899 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e870.x), mix((f32(((_e919 ^ (_e919 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e937 ^ (_e937 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e870.x), _e870.y), mix(mix((f32(((_e958 ^ (_e958 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e976 ^ (_e976 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e870.x), mix((f32(((_e995 ^ (_e995 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1013 ^ (_e1013 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e870.x), _e870.y), _e870.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e684))));
                break;
            }
        }
        let _e1035 = phi_40042_;
        let _e1037 = local_51;
        let _e14981 = local_137;
        phi_41033_ = _e14981;
        phi_40960_ = _e1035;
        phi_40380_ = mix(_e647, ((_e612 * _e1037) * mix(vec3<f32>(1f, 1f, 1f), (_e617 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e1035));
    }
    let _e1045 = phi_41033_;
    let _e1047 = phi_40960_;
    let _e1049 = phi_40380_;
    let _e1050 = global_11;
    let _e1051 = normalize(_e1050);
    let _e1054 = global_10.member_6[3u];
    let _e1055 = (_e1054 < -0.5f);
    phi_40844_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_40056_ = _e608;
    phi_40048_ = _e1051;
    if _e1055 {
        let _e1056 = textureSample(global_29, global_7, _e438);
        let _e1057 = global_12;
        let _e1058 = _e1057.xyz;
        let _e1061 = (_e1058 - (_e1051 * dot(_e1051, _e1058)));
        phi_40047_ = _e1051;
        if (dot(_e1061, _e1061) > 0.000000000001f) {
            let _e1064 = normalize(_e1061);
            let _e1067 = global_12[3u];
            phi_40047_ = normalize((((_e1064 * ((_e1056.x * 2f) - 1f)) + ((cross(_e1051, _e1064) * select(1f, -1f, (_e1067 < 0f))) * ((_e1056.y * 2f) - 1f))) + (_e1051 * ((_e1056.z * 2f) - 1f))));
        }
        let _e1087 = phi_40047_;
        phi_40074_ = _e608;
        if _e456 {
            let _e1088 = global_14;
            let _e1089 = global_15;
            let _e1090 = global_16;
            phi_40074_ = normalize((transpose(mat3x3<f32>(_e1088, _e1089, _e1090)) * _e1087));
        }
        let _e1096 = phi_40074_;
        phi_40844_ = _e1056;
        phi_40056_ = _e1096;
        phi_40048_ = _e1087;
    }
    let _e1098 = phi_40844_;
    let _e1100 = phi_40056_;
    let _e1102 = phi_40048_;
    let _e1105 = global_10.member_6[1u];
    let _e1106 = (_e1105 > 0.5f);
    if (_e1106 && _e456) {
        let _e1110 = global_10.member_7[1u];
        let _e1113 = ((_e1110 > 0.5f) && (_e1110 < 1.5f));
        let _e1115 = sign((_e1100 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_40180_ = vec3<f32>(0f, 0f, 0f);
        if (_e606.x > 0f) {
            let _e1118 = vec3(_e1113);
            let _e1119 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1118);
            let _e1120 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1118);
            let _e1122 = vec3<f32>(_e1115.x, 0f, 0f);
            let _e1125 = textureSampleGrad(global_17, global_7, _e604, _e602.xy, _e602.zw);
            let _e1128 = global_10.member_6[2u];
            if (_e1128 > 0.5f) {
                if (_e1128 > 1.5f) {
                    phi_40129_ = _e1125.xw;
                } else {
                    phi_40129_ = _e1125.xy;
                }
                let _e1134 = phi_40129_;
                let _e1136 = ((_e1134 * 2f) - vec2<f32>(1f, 1f));
                phi_40130_ = vec3<f32>(_e1136.x, _e1136.y, sqrt(clamp((1f - dot(_e1136, _e1136)), 0f, 1f)));
            } else {
                phi_40130_ = ((_e1125.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1148 = phi_40130_;
            let _e1151 = global_10.member_4[2u];
            let _e1153 = (_e1148.xy * _e1151);
            let _e1158 = vec3<f32>(_e1153.x, _e1148.y, _e1148.z);
            let _e1168 = (vec3<f32>(dot(_e1100, _e1119), dot(_e1100, _e1120), dot(_e1100, _e1122)) + vec3<f32>(0f, 0f, 1f));
            let _e1169 = (vec3<f32>(_e1158.x, _e1153.y, _e1158.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1175 = (((_e1168 * dot(_e1168, _e1169)) / vec3(_e1168.z)) - _e1169);
            phi_40180_ = ((((_e1119 * _e1175.x) + (_e1120 * _e1175.y)) + (_e1122 * _e1175.z)) * _e606.x);
        }
        let _e1186 = phi_40180_;
        phi_40229_ = _e1186;
        if (_e606.y > 0f) {
            let _e1190 = vec3((_e1110 > 1.5f));
            let _e1191 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1190);
            let _e1192 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1190);
            let _e1194 = vec3<f32>(0f, _e1115.y, 0f);
            let _e1197 = textureSampleGrad(global_17, global_7, _e600, _e598.xy, _e598.zw);
            let _e1200 = global_10.member_6[2u];
            if (_e1200 > 0.5f) {
                if (_e1200 > 1.5f) {
                    phi_40173_ = _e1197.xw;
                } else {
                    phi_40173_ = _e1197.xy;
                }
                let _e1206 = phi_40173_;
                let _e1208 = ((_e1206 * 2f) - vec2<f32>(1f, 1f));
                phi_40174_ = vec3<f32>(_e1208.x, _e1208.y, sqrt(clamp((1f - dot(_e1208, _e1208)), 0f, 1f)));
            } else {
                phi_40174_ = ((_e1197.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1220 = phi_40174_;
            let _e1223 = global_10.member_4[2u];
            let _e1225 = (_e1220.xy * _e1223);
            let _e1230 = vec3<f32>(_e1225.x, _e1220.y, _e1220.z);
            let _e1240 = (vec3<f32>(dot(_e1100, _e1191), dot(_e1100, _e1192), dot(_e1100, _e1194)) + vec3<f32>(0f, 0f, 1f));
            let _e1241 = (vec3<f32>(_e1230.x, _e1225.y, _e1230.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1247 = (((_e1240 * dot(_e1240, _e1241)) / vec3(_e1240.z)) - _e1241);
            phi_40229_ = (_e1186 + ((((_e1191 * _e1247.x) + (_e1192 * _e1247.y)) + (_e1194 * _e1247.z)) * _e606.y));
        }
        let _e1259 = phi_40229_;
        phi_40230_ = _e1259;
        if (_e606.z > 0f) {
            let _e1262 = vec3(_e1113);
            let _e1263 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1262);
            let _e1264 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1262);
            let _e1266 = vec3<f32>(0f, 0f, _e1115.z);
            let _e1269 = textureSampleGrad(global_17, global_7, _e596, _e594.xy, _e594.zw);
            let _e1272 = global_10.member_6[2u];
            if (_e1272 > 0.5f) {
                if (_e1272 > 1.5f) {
                    phi_40222_ = _e1269.xw;
                } else {
                    phi_40222_ = _e1269.xy;
                }
                let _e1278 = phi_40222_;
                let _e1280 = ((_e1278 * 2f) - vec2<f32>(1f, 1f));
                phi_40223_ = vec3<f32>(_e1280.x, _e1280.y, sqrt(clamp((1f - dot(_e1280, _e1280)), 0f, 1f)));
            } else {
                phi_40223_ = ((_e1269.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1292 = phi_40223_;
            let _e1295 = global_10.member_4[2u];
            let _e1297 = (_e1292.xy * _e1295);
            let _e1302 = vec3<f32>(_e1297.x, _e1292.y, _e1292.z);
            let _e1312 = (vec3<f32>(dot(_e1100, _e1263), dot(_e1100, _e1264), dot(_e1100, _e1266)) + vec3<f32>(0f, 0f, 1f));
            let _e1313 = (vec3<f32>(_e1302.x, _e1297.y, _e1302.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1319 = (((_e1312 * dot(_e1312, _e1313)) / vec3(_e1312.z)) - _e1313);
            phi_40230_ = (_e1259 + ((((_e1263 * _e1319.x) + (_e1264 * _e1319.y)) + (_e1266 * _e1319.z)) * _e606.z));
        }
        let _e1331 = phi_40230_;
        let _e1332 = global_14;
        let _e1333 = global_15;
        let _e1334 = global_16;
        let _e1337 = cross(_e1332, _e1333);
        phi_40234_ = normalize(((mat3x3<f32>(cross(_e1333, _e1334), cross(_e1334, _e1332), _e1337) * _e1331) * select(1f, -1f, (dot(_e1337, _e1334) < 0f))));
    } else {
        phi_40235_ = _e1102;
        if _e1106 {
            let _e1345 = global_12;
            let _e1346 = _e1345.xyz;
            let _e1349 = (_e1346 - (_e1102 * dot(_e1102, _e1346)));
            phi_40236_ = _e1102;
            if (dot(_e1349, _e1349) > 0.000000000001f) {
                let _e1352 = normalize(_e1349);
                let _e1355 = global_12[3u];
                let _e1359 = textureSample(global_17, global_7, _e452);
                let _e1362 = global_10.member_6[2u];
                if (_e1362 > 0.5f) {
                    if (_e1362 > 1.5f) {
                        phi_40050_ = _e1359.xw;
                    } else {
                        phi_40050_ = _e1359.xy;
                    }
                    let _e1368 = phi_40050_;
                    let _e1370 = ((_e1368 * 2f) - vec2<f32>(1f, 1f));
                    phi_40051_ = vec3<f32>(_e1370.x, _e1370.y, sqrt(clamp((1f - dot(_e1370, _e1370)), 0f, 1f)));
                } else {
                    phi_40051_ = ((_e1359.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1382 = phi_40051_;
                let _e1385 = global_10.member_4[2u];
                let _e1387 = (_e1382.xy * _e1385);
                phi_40236_ = normalize((((_e1352 * _e1387.x) + ((cross(_e1102, _e1352) * select(1f, -1f, (_e1355 < 0f))) * _e1387.y)) + (_e1102 * _e1382.z)));
            }
            let _e1398 = phi_40236_;
            phi_40235_ = _e1398;
        }
        let _e1400 = phi_40235_;
        phi_40234_ = _e1400;
    }
    let _e1402 = phi_40234_;
    let _e1405 = global_10.member_5[3u];
    let _e1406 = (_e1405 > 0.5f);
    if _e1406 {
        let _e1409 = global_10.member_1[2u];
        phi_40231_ = clamp(_e1409, 0f, 1f);
    } else {
        phi_40231_ = 0f;
    }
    let _e1412 = phi_40231_;
    phi_7085_ = _e1406;
    if _e1406 {
        let _e1413 = global_25;
        phi_7085_ = !(_e1413);
    }
    let _e1416 = phi_7085_;
    phi_41116_ = _e1402;
    if (_e1416 && (_e1412 <= 0f)) {
        phi_41116_ = -(_e1402);
    }
    let _e1421 = phi_41116_;
    let _e1423 = global.member_4;
    let _e1425 = normalize(_e1423.xyz);
    let _e1427 = global.member_6;
    let _e1428 = _e1427.xyz;
    let _e1429 = global_19;
    let _e1430 = (_e1428 - _e1429);
    let _e1431 = normalize(_e1430);
    let _e1433 = normalize((_e1425 + _e1431));
    let _e1434 = global_25;
    let _e1436 = (_e1051 * select(-1f, 1f, _e1434));
    let _e1438 = global_30[0u];
    let _e1439 = (_e1438 > 0.5f);
    let _e1442 = global.member_5[3u];
    phi_41169_ = 1f;
    phi_41098_ = _e1049;
    if ((_e1442 > 0.5f) && _e1439) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1448 = global.member_21[0u];
                let _e1449 = i32(_e1448);
                let _e1451 = global.member_20;
                let _e1456 = global.member_20[3u];
                let _e1457 = (dot(_e1451.xyz, _e1429) + _e1456);
                phi_40237_ = 0i;
                local_71 = _e1457;
                local_72 = _e1457;
                loop {
                    let _e1459 = phi_40237_;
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
                    phi_9401_ = _e1461;
                    if _e1461 {
                        let _e1464 = global.member_16[_e1459];
                        phi_9401_ = (_e1457 > _e1464);
                    }
                    let _e1467 = phi_9401_;
                    if _e1467 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_40237_ = (_e1459 + 1i);
                    }
                }
                let _e1471 = local_52;
                let _e1473 = global.member_16[_e1471];
                if (_e1457 > _e1473) {
                    phi_40315_ = vec3<f32>(1f, 1f, 1f);
                    phi_40314_ = 1f;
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
                            phi_40239_ = _e1487;
                            break;
                        }
                        let _e1490 = global.member_14[0i];
                        let _e1493 = local_53;
                        let _e1495 = global.member_14[_e1493];
                        let _e1515 = global.member_25[3u];
                        phi_40239_ = max((_e1515 * (length(vec3<f32>(_e1495[0].x, _e1495[1].x, _e1495[2].x)) / length(vec3<f32>(_e1490[0].x, _e1490[1].x, _e1490[2].x)))), min(_e1515, 1f));
                        break;
                    }
                }
                let _e1520 = phi_40239_;
                let _e1523 = local_54;
                let _e1525 = global.member_18[_e1523];
                let _e1530 = (_e1429 + (_e1436 * (_e1525 * (1f + (_e1520 * _e1479)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1534 = local_55;
                        let _e1536 = global.member_14[_e1534];
                        let _e1541 = (_e1536 * vec4<f32>(_e1530.x, _e1530.y, _e1530.z, 1f));
                        let _e1543 = (_e1541.x < 0f);
                        phi_9591_ = _e1543;
                        if !(_e1543) {
                            phi_9591_ = (_e1541.x > 1f);
                        }
                        let _e1547 = phi_9591_;
                        phi_9598_ = _e1547;
                        if !(_e1547) {
                            phi_9598_ = (_e1541.y < 0f);
                        }
                        let _e1552 = phi_9598_;
                        phi_9605_ = _e1552;
                        if !(_e1552) {
                            phi_9605_ = (_e1541.y > 1f);
                        }
                        let _e1557 = phi_9605_;
                        if _e1557 {
                            phi_40257_ = 1f;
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
                                    let _e1605 = global.member_10[3u];
                                    let _e1613 = (fract((52.982918f * fract(dot((_e1601.xy + vec2((5.588238f * _e1605))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_40256_ = vec2<f32>(cos(_e1613), sin(_e1613));
                                    phi_40254_ = 0f;
                                    phi_40253_ = 0f;
                                    phi_40252_ = 0i;
                                    loop {
                                        let _e1620 = phi_40256_;
                                        let _e1622 = phi_40254_;
                                        let _e1624 = phi_40253_;
                                        let _e1626 = phi_40252_;
                                        local_60 = _e1624;
                                        local_61 = _e1622;
                                        if (_e1626 < _e1598) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1630 = ((f32(_e1626) + 0.5f) * (1f / f32(_e1598)));
                                            let _e1634 = (1f - (0.5f * _e1630));
                                            let _e1639 = clamp((_e1582 + ((_e1620 * sqrt(_e1630)) * (_e1585 * _e1520))), _e1594.xy, _e1594.zw);
                                            let _e1644 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1639.x, _e1639.y, _e1579).xy, _e1579);
                                            phi_40256_ = vec2<f32>(((_e1620.x * -0.7373688f) - (_e1620.y * 0.6754903f)), ((_e1620.x * 0.6754903f) + (_e1620.y * -0.7373688f)));
                                            phi_40254_ = (_e1622 + _e1634);
                                            phi_40253_ = (_e1624 + (_e1634 * _e1644));
                                            phi_40252_ = (_e1626 + 1i);
                                        }
                                    }
                                    let _e1659 = local_60;
                                    let _e1661 = local_61;
                                    phi_40255_ = (_e1659 / _e1661);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1666 = global.member_22[2u];
                                        let _e1667 = i32(_e1666);
                                        if (_e1667 <= 0i) {
                                            let _e1671 = clamp(_e1582, _e1594.xy, _e1594.zw);
                                            let _e1676 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1671.x, _e1671.y, _e1579).xy, _e1579);
                                            phi_40251_ = _e1676;
                                            break;
                                        }
                                        let _e1678 = ((_e1582 / _e1585) + vec2<f32>(0.5f, 0.5f));
                                        let _e1679 = floor(_e1678);
                                        let _e1680 = (_e1678 - _e1679);
                                        let _e1682 = (_e1667 == 1i);
                                        if _e1682 {
                                            let _e1683 = (_e1680 * 2f);
                                            local_47[0i] = (vec2<f32>(3f, 3f) - _e1683);
                                            local_47[1i] = (vec2<f32>(1f, 1f) + _e1683);
                                            let _e1689 = local_47[0i];
                                            local_48[0i] = (((vec2<f32>(2f, 2f) - _e1680) / _e1689) - vec2<f32>(1f, 1f));
                                            let _e1693 = local_47[1i];
                                            local_48[1i] = ((_e1680 / _e1693) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1697 = (_e1680 * 3f);
                                            local_47[0i] = (vec2<f32>(4f, 4f) - _e1697);
                                            local_47[1i] = vec2<f32>(7f, 7f);
                                            local_47[2i] = (vec2<f32>(1f, 1f) + _e1697);
                                            let _e1705 = local_47[0i];
                                            local_48[0i] = (((vec2<f32>(3f, 3f) - (_e1680 * 2f)) / _e1705) - vec2<f32>(2f, 2f));
                                            let _e1710 = local_47[1i];
                                            local_48[1i] = ((vec2<f32>(3f, 3f) + _e1680) / _e1710);
                                            let _e1713 = local_47[2i];
                                            local_48[2i] = ((_e1680 / _e1713) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1718 = select(3i, 2i, _e1682);
                                        phi_40244_ = 0f;
                                        phi_40241_ = 0i;
                                        loop {
                                            let _e1720 = phi_40244_;
                                            let _e1722 = phi_40241_;
                                            local_62 = _e1720;
                                            if (_e1722 < _e1718) {
                                                phi_40250_ = _e1720;
                                                phi_40247_ = 0i;
                                                loop {
                                                    let _e1725 = phi_40250_;
                                                    let _e1727 = phi_40247_;
                                                    local_138 = _e1725;
                                                    if (_e1727 < _e1718) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1731 = local_48[_e1727][0u];
                                                        let _e1734 = local_48[_e1722][1u];
                                                        let _e1740 = clamp((_e1585 * ((_e1679 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1731, _e1734))), _e1594.xy, _e1594.zw);
                                                        let _e1743 = local_47[_e1727][0u];
                                                        let _e1746 = local_47[_e1722][1u];
                                                        let _e1752 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1740.x, _e1740.y, _e1579).xy, _e1579);
                                                        phi_40250_ = (_e1725 + ((_e1743 * _e1746) * _e1752));
                                                        phi_40247_ = (_e1727 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e15028 = local_138;
                                                phi_40244_ = _e15028;
                                                phi_40241_ = (_e1722 + 1i);
                                            }
                                        }
                                        let _e1758 = local_62;
                                        phi_40251_ = (_e1758 * select(0.0069444445f, 0.0625f, _e1682));
                                        break;
                                    }
                                }
                                let _e1761 = phi_40251_;
                                phi_40255_ = _e1761;
                                break;
                            }
                        }
                        let _e1763 = phi_40255_;
                        phi_40257_ = _e1763;
                        break;
                    }
                }
                let _e1765 = phi_40257_;
                local_49 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1767 = local_63;
                let _e1769 = local_49[_e1767];
                let _e1772 = local_64;
                let _e1774 = global.member_17[_e1772];
                phi_40312_ = _e1765;
                phi_40309_ = _e1769;
                if (_e1457 > _e1774) {
                    let _e1778 = ((_e1457 - _e1774) / (_e1473 - _e1774));
                    let _e1780 = local_65;
                    let _e1781 = (_e1780 + 1i);
                    if (_e1781 < _e1449) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1785 = local_66;
                                if _e1785 {
                                    let _e1788 = global.member_22[2u];
                                    phi_40268_ = _e1788;
                                    break;
                                }
                                let _e1791 = global.member_14[0i];
                                let _e1794 = global.member_14[_e1781];
                                let _e1814 = global.member_25[3u];
                                phi_40268_ = max((_e1814 * (length(vec3<f32>(_e1794[0].x, _e1794[1].x, _e1794[2].x)) / length(vec3<f32>(_e1791[0].x, _e1791[1].x, _e1791[2].x)))), min(_e1814, 1f));
                                break;
                            }
                        }
                        let _e1819 = phi_40268_;
                        let _e1822 = global.member_18[_e1781];
                        let _e1827 = (_e1429 + (_e1436 * (_e1822 * (1f + (_e1819 * _e1479)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1831 = global.member_14[_e1781];
                                let _e1836 = (_e1831 * vec4<f32>(_e1827.x, _e1827.y, _e1827.z, 1f));
                                let _e1838 = (_e1836.x < 0f);
                                phi_10077_ = _e1838;
                                if !(_e1838) {
                                    phi_10077_ = (_e1836.x > 1f);
                                }
                                let _e1842 = phi_10077_;
                                phi_10084_ = _e1842;
                                if !(_e1842) {
                                    phi_10084_ = (_e1836.y < 0f);
                                }
                                let _e1847 = phi_10084_;
                                phi_10091_ = _e1847;
                                if !(_e1847) {
                                    phi_10091_ = (_e1836.y > 1f);
                                }
                                let _e1852 = phi_10091_;
                                if _e1852 {
                                    phi_40287_ = 1f;
                                    break;
                                }
                                let _e1860 = global.member_23;
                                let _e1861 = _e1860.xy;
                                let _e1862 = (vec2<f32>(f32((_e1781 & 1i)), f32((_e1781 >> bitcast<u32>(1i)))) * _e1861);
                                let _e1867 = global.member_19[_e1781];
                                let _e1868 = (min(_e1836.z, 1f) - _e1867);
                                let _e1871 = (_e1862 + (_e1836.xy * _e1861));
                                let _e1873 = global.member_22;
                                let _e1874 = _e1873.xy;
                                let _e1875 = (_e1874 * 0.5f);
                                let _e1876 = (_e1862 + _e1875);
                                let _e1878 = ((_e1862 + _e1861) - _e1875);
                                let _e1883 = vec4<f32>(_e1876.x, _e1876.y, _e1878.x, _e1878.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1886 = local_67;
                                        let _e1887 = i32(_e1886);
                                        if (_e1887 > 0i) {
                                            let _e1890 = global_3;
                                            let _e1894 = global.member_10[3u];
                                            let _e1902 = (fract((52.982918f * fract(dot((_e1890.xy + vec2((5.588238f * _e1894))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_40286_ = vec2<f32>(cos(_e1902), sin(_e1902));
                                            phi_40284_ = 0f;
                                            phi_40283_ = 0f;
                                            phi_40282_ = 0i;
                                            loop {
                                                let _e1909 = phi_40286_;
                                                let _e1911 = phi_40284_;
                                                let _e1913 = phi_40283_;
                                                let _e1915 = phi_40282_;
                                                local_68 = _e1913;
                                                local_69 = _e1911;
                                                if (_e1915 < _e1887) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1919 = ((f32(_e1915) + 0.5f) * (1f / f32(_e1887)));
                                                    let _e1923 = (1f - (0.5f * _e1919));
                                                    let _e1928 = clamp((_e1871 + ((_e1909 * sqrt(_e1919)) * (_e1874 * _e1819))), _e1883.xy, _e1883.zw);
                                                    let _e1933 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1928.x, _e1928.y, _e1868).xy, _e1868);
                                                    phi_40286_ = vec2<f32>(((_e1909.x * -0.7373688f) - (_e1909.y * 0.6754903f)), ((_e1909.x * 0.6754903f) + (_e1909.y * -0.7373688f)));
                                                    phi_40284_ = (_e1911 + _e1923);
                                                    phi_40283_ = (_e1913 + (_e1923 * _e1933));
                                                    phi_40282_ = (_e1915 + 1i);
                                                }
                                            }
                                            let _e1948 = local_68;
                                            let _e1950 = local_69;
                                            phi_40285_ = (_e1948 / _e1950);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1955 = global.member_22[2u];
                                                let _e1956 = i32(_e1955);
                                                if (_e1956 <= 0i) {
                                                    let _e1960 = clamp(_e1871, _e1883.xy, _e1883.zw);
                                                    let _e1965 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1960.x, _e1960.y, _e1868).xy, _e1868);
                                                    phi_40281_ = _e1965;
                                                    break;
                                                }
                                                let _e1967 = ((_e1871 / _e1874) + vec2<f32>(0.5f, 0.5f));
                                                let _e1968 = floor(_e1967);
                                                let _e1969 = (_e1967 - _e1968);
                                                let _e1971 = (_e1956 == 1i);
                                                if _e1971 {
                                                    let _e1972 = (_e1969 * 2f);
                                                    local_45[0i] = (vec2<f32>(3f, 3f) - _e1972);
                                                    local_45[1i] = (vec2<f32>(1f, 1f) + _e1972);
                                                    let _e1978 = local_45[0i];
                                                    local_46[0i] = (((vec2<f32>(2f, 2f) - _e1969) / _e1978) - vec2<f32>(1f, 1f));
                                                    let _e1982 = local_45[1i];
                                                    local_46[1i] = ((_e1969 / _e1982) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1986 = (_e1969 * 3f);
                                                    local_45[0i] = (vec2<f32>(4f, 4f) - _e1986);
                                                    local_45[1i] = vec2<f32>(7f, 7f);
                                                    local_45[2i] = (vec2<f32>(1f, 1f) + _e1986);
                                                    let _e1994 = local_45[0i];
                                                    local_46[0i] = (((vec2<f32>(3f, 3f) - (_e1969 * 2f)) / _e1994) - vec2<f32>(2f, 2f));
                                                    let _e1999 = local_45[1i];
                                                    local_46[1i] = ((vec2<f32>(3f, 3f) + _e1969) / _e1999);
                                                    let _e2002 = local_45[2i];
                                                    local_46[2i] = ((_e1969 / _e2002) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2007 = select(3i, 2i, _e1971);
                                                phi_40274_ = 0f;
                                                phi_40271_ = 0i;
                                                loop {
                                                    let _e2009 = phi_40274_;
                                                    let _e2011 = phi_40271_;
                                                    local_70 = _e2009;
                                                    if (_e2011 < _e2007) {
                                                        phi_40280_ = _e2009;
                                                        phi_40277_ = 0i;
                                                        loop {
                                                            let _e2014 = phi_40280_;
                                                            let _e2016 = phi_40277_;
                                                            local_139 = _e2014;
                                                            if (_e2016 < _e2007) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2020 = local_46[_e2016][0u];
                                                                let _e2023 = local_46[_e2011][1u];
                                                                let _e2029 = clamp((_e1874 * ((_e1968 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2020, _e2023))), _e1883.xy, _e1883.zw);
                                                                let _e2032 = local_45[_e2016][0u];
                                                                let _e2035 = local_45[_e2011][1u];
                                                                let _e2041 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2029.x, _e2029.y, _e1868).xy, _e1868);
                                                                phi_40280_ = (_e2014 + ((_e2032 * _e2035) * _e2041));
                                                                phi_40277_ = (_e2016 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e15053 = local_139;
                                                        phi_40274_ = _e15053;
                                                        phi_40271_ = (_e2011 + 1i);
                                                    }
                                                }
                                                let _e2047 = local_70;
                                                phi_40281_ = (_e2047 * select(0.0069444445f, 0.0625f, _e1971));
                                                break;
                                            }
                                        }
                                        let _e2050 = phi_40281_;
                                        phi_40285_ = _e2050;
                                        break;
                                    }
                                }
                                let _e2052 = phi_40285_;
                                phi_40287_ = _e2052;
                                break;
                            }
                        }
                        let _e2054 = phi_40287_;
                        local_50 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2057 = local_50[_e1781];
                        phi_40313_ = mix(_e1765, _e2054, _e1778);
                        phi_40310_ = mix(_e1769, _e2057, vec3(_e1778));
                    } else {
                        phi_40313_ = mix(_e1765, 1f, _e1778);
                        phi_40310_ = _e1769;
                    }
                    let _e2062 = phi_40313_;
                    let _e2064 = phi_40310_;
                    phi_40312_ = _e2062;
                    phi_40309_ = _e2064;
                }
                let _e2066 = phi_40312_;
                let _e2068 = phi_40309_;
                let _e2071 = global.member_22[3u];
                phi_40315_ = select(vec3<f32>(1f, 1f, 1f), _e2068, vec3((_e2071 > 0.5f)));
                phi_40314_ = _e2066;
                break;
            }
        }
        let _e2076 = phi_40315_;
        let _e2078 = phi_40314_;
        phi_41170_ = _e2078;
        if (_e2078 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2082 = smoothstep(0f, 0.1f, dot(_e1436, _e1425));
                    let _e2085 = global.member_21[1u];
                    if ((_e2085 < 0.5f) || (_e2082 <= 0f)) {
                        phi_40360_ = 1f;
                        break;
                    }
                    let _e2091 = global.member_24[3u];
                    let _e2092 = i32(_e2091);
                    let _e2093 = global_3;
                    let _e2095 = vec2<i32>(_e2093.xy);
                    let _e2105 = i32(_e2085);
                    let _e2107 = local_71;
                    phi_40345_ = 0f;
                    phi_40344_ = 0f;
                    phi_40343_ = -1i;
                    loop {
                        let _e2111 = phi_40345_;
                        let _e2113 = phi_40344_;
                        let _e2115 = phi_40343_;
                        local_73 = _e2113;
                        local_74 = _e2113;
                        local_75 = _e2111;
                        if (_e2115 <= 1i) {
                            phi_40355_ = _e2113;
                            phi_40351_ = _e2111;
                            phi_40346_ = -1i;
                            loop {
                                let _e2118 = phi_40355_;
                                let _e2120 = phi_40351_;
                                let _e2122 = phi_40346_;
                                local_140 = _e2120;
                                local_141 = _e2118;
                                if (_e2122 <= 1i) {
                                    let _e2125 = ((_e2095 >> bitcast<vec2<u32>>(vec2(_e2092))) + vec2<i32>(_e2122, _e2115));
                                    let _e2127 = (_e2125.x < 0i);
                                    phi_10574_ = _e2127;
                                    if !(_e2127) {
                                        phi_10574_ = (_e2125.y < 0i);
                                    }
                                    let _e2132 = phi_10574_;
                                    phi_10582_ = _e2132;
                                    if !(_e2132) {
                                        phi_10582_ = (_e2125.x >= _e2105);
                                    }
                                    let _e2136 = phi_10582_;
                                    if _e2136 {
                                        phi_43419_ = _e2118;
                                        phi_43418_ = _e2120;
                                        continue;
                                    }
                                    let _e2141 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2095) / vec2(f32((1i << bitcast<u32>(_e2092))))) - vec2<f32>(_e2125)))), vec2<f32>(0f, 0f));
                                    let _e2144 = (_e2141.x * _e2141.y);
                                    let _e2150 = global_4.member[((_e2125.y * _e2105) + _e2125.x)];
                                    let _e2151 = (_e2144 <= 0f);
                                    phi_10619_ = _e2151;
                                    if !(_e2151) {
                                        let _e2156 = local_72;
                                        phi_10619_ = (abs((bitcast<f32>((_e2150 & 4294967040u)) - _e2156)) > ((0.01f * _e2107) + 0.002f));
                                    }
                                    let _e2161 = phi_10619_;
                                    if _e2161 {
                                        phi_43419_ = _e2118;
                                        phi_43418_ = _e2120;
                                        continue;
                                    }
                                    phi_43419_ = (_e2118 + _e2144);
                                    phi_43418_ = (_e2120 + (_e2144 * f32((_e2150 & 255u))));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2168 = phi_43419_;
                                    let _e2170 = phi_43418_;
                                    phi_40355_ = _e2168;
                                    phi_40351_ = _e2170;
                                    phi_40346_ = (_e2122 + 1i);
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e15070 = local_140;
                            phi_40345_ = _e15070;
                            let _e15073 = local_141;
                            phi_40344_ = _e15073;
                            phi_40343_ = (_e2115 + 1i);
                        }
                    }
                    let _e2174 = local_73;
                    if (_e2174 <= 0f) {
                        phi_40360_ = 1f;
                        break;
                    }
                    let _e2177 = local_74;
                    let _e2180 = local_75;
                    phi_40360_ = mix(1f, (_e2180 / (255f * _e2177)), _e2082);
                    break;
                }
            }
            let _e2184 = phi_40360_;
            phi_41170_ = (_e2078 * _e2184);
        }
        let _e2187 = phi_41170_;
        phi_41169_ = _e2187;
        phi_41098_ = (_e1049 * _e2076);
    }
    let _e2190 = phi_41169_;
    let _e2192 = phi_41098_;
    let _e2194 = global.member_5;
    let _e2198 = global.member_4[3u];
    let _e2199 = (_e2194.xyz * _e2198);
    if (_e1054 > 0.5f) {
        phi_40791_ = 1f;
    } else {
        let _e2203 = global_10.member_4[3u];
        if _e456 {
            phi_40686_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e606.x > 0f) {
                let _e2208 = textureSampleGrad(global_29, global_7, _e604, _e602.xy, _e602.zw);
                phi_40686_ = (_e2208 * _e606.x);
            }
            let _e2211 = phi_40686_;
            phi_40788_ = _e2211;
            if (_e606.y > 0f) {
                let _e2216 = textureSampleGrad(global_29, global_7, _e600, _e598.xy, _e598.zw);
                phi_40788_ = (_e2211 + (_e2216 * _e606.y));
            }
            let _e2220 = phi_40788_;
            phi_40789_ = _e2220;
            if (_e606.z > 0f) {
                let _e2225 = textureSampleGrad(global_29, global_7, _e596, _e594.xy, _e594.zw);
                phi_40789_ = (_e2220 + (_e2225 * _e606.z));
            }
            let _e2229 = phi_40789_;
            phi_40790_ = _e2229;
        } else {
            let _e2230 = textureSample(global_29, global_7, _e452);
            phi_40790_ = _e2230;
        }
        let _e2232 = phi_40790_;
        phi_40791_ = (1f + (_e2203 * (_e2232.x - 1f)));
    }
    let _e2238 = phi_40791_;
    phi_40897_ = _e2238;
    if _e1055 {
        let _e2241 = global_10.member_4[3u];
        if _e456 {
            phi_40816_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e606.x > 0f) {
                let _e2246 = textureSampleGrad(global_31, global_7, _e604, _e602.xy, _e602.zw);
                phi_40816_ = (_e2246 * _e606.x);
            }
            let _e2249 = phi_40816_;
            phi_40828_ = _e2249;
            if (_e606.y > 0f) {
                let _e2254 = textureSampleGrad(global_31, global_7, _e600, _e598.xy, _e598.zw);
                phi_40828_ = (_e2249 + (_e2254 * _e606.y));
            }
            let _e2258 = phi_40828_;
            phi_40829_ = _e2258;
            if (_e606.z > 0f) {
                let _e2263 = textureSampleGrad(global_31, global_7, _e596, _e594.xy, _e594.zw);
                phi_40829_ = (_e2258 + (_e2263 * _e606.z));
            }
            let _e2267 = phi_40829_;
            phi_40830_ = _e2267;
        } else {
            let _e2268 = textureSample(global_31, global_7, _e452);
            phi_40830_ = _e2268;
        }
        let _e2270 = phi_40830_;
        phi_40897_ = ((1f + (_e2241 * (_e2270.x - 1f))) * _e1098.w);
    }
    let _e2278 = phi_40897_;
    let _e2280 = global_12[3u];
    let _e2281 = abs(_e2280);
    phi_41184_ = _e2278;
    if (_e2281 > 0f) {
        phi_41184_ = (_e2278 * min(_e2281, 1f));
    }
    let _e2286 = phi_41184_;
    if !(_e1406) {
        let _e2288 = dot(_e1421, _e1425);
        let _e2295 = global_10.member_1[3u];
        let _e2299 = global_10.member_1[2u];
        let _e2306 = global.member_29[0u];
        let _e2307 = (_e2306 > 0.5f);
        if _e2307 {
            let _e2309 = global.member_29;
            let _e2316 = ((_e2309.z * _e1421.x) - (_e2309.w * _e1421.z));
            let _e2320 = ((_e2309.w * _e1421.x) + (_e2309.z * _e1421.z));
            let _e2324 = (1.092548f * _e2316);
            local_44 = array<f32, 9>(0.282095f, (0.488603f * _e1421.y), (0.488603f * _e2320), (0.488603f * _e2316), (_e2324 * _e1421.y), ((1.092548f * _e1421.y) * _e2320), (0.315392f * (((3f * _e2320) * _e2320) - 1f)), (_e2324 * _e2320), (0.546274f * ((_e2316 * _e2316) - (_e1421.y * _e1421.y))));
            phi_42285_ = vec3<f32>(0f, 0f, 0f);
            phi_42284_ = 0i;
            loop {
                let _e2339 = phi_42285_;
                let _e2341 = phi_42284_;
                local_76 = _e2339;
                if (_e2341 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2345 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2341, 0i)), 0i);
                    let _e2348 = local_44[_e2341];
                    phi_42285_ = (_e2339 + (_e2345.xyz * _e2348));
                    phi_42284_ = (_e2341 + 1i);
                }
            }
            let _e2353 = local_76;
            let _e2357 = global.member_29[1u];
            phi_42286_ = (max(_e2353, vec3<f32>(0f, 0f, 0f)) * _e2357);
        } else {
            let _e2360 = global.member_9;
            let _e2363 = global.member_8;
            let _e2372 = global.member_8[3u];
            phi_42286_ = (mix(_e2360.xyz, _e2363.xyz, vec3(((_e1421.y * 0.5f) + 0.5f))) * _e2372);
        }
        let _e2375 = phi_42286_;
        let _e2381 = ((_e2192 * ((_e2375 * _e2286) + ((_e2199 * max(_e2288, 0f)) * _e2190))) + ((_e2199 * ((pow(max(dot(_e1421, _e1433), 0f), _e2295) * _e2299) * step(0f, _e2288))) * _e2190));
        let _e2384 = global.member_34[1u];
        phi_42313_ = _e2381;
        if (_e2384 > 0.5f) {
            if _e2307 {
                let _e2387 = global.member_29;
                let _e2394 = ((_e2387.z * _e1421.x) - (_e2387.w * _e1421.z));
                let _e2398 = ((_e2387.w * _e1421.x) + (_e2387.z * _e1421.z));
                let _e2402 = (1.092548f * _e2394);
                local_43 = array<f32, 9>(0.282095f, (0.488603f * _e1421.y), (0.488603f * _e2398), (0.488603f * _e2394), (_e2402 * _e1421.y), ((1.092548f * _e1421.y) * _e2398), (0.315392f * (((3f * _e2398) * _e2398) - 1f)), (_e2402 * _e2398), (0.546274f * ((_e2394 * _e2394) - (_e1421.y * _e1421.y))));
                phi_42296_ = vec3<f32>(0f, 0f, 0f);
                phi_42295_ = 0i;
                loop {
                    let _e2417 = phi_42296_;
                    let _e2419 = phi_42295_;
                    local_77 = _e2417;
                    if (_e2419 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2423 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2419, 0i)), 0i);
                        let _e2426 = local_43[_e2419];
                        phi_42296_ = (_e2417 + (_e2423.xyz * _e2426));
                        phi_42295_ = (_e2419 + 1i);
                    }
                }
                let _e2431 = local_77;
                let _e2435 = global.member_29[1u];
                phi_42297_ = (max(_e2431, vec3<f32>(0f, 0f, 0f)) * _e2435);
            } else {
                let _e2438 = global.member_9;
                let _e2441 = global.member_8;
                let _e2450 = global.member_8[3u];
                phi_42297_ = (mix(_e2438.xyz, _e2441.xyz, vec3(((_e1421.y * 0.5f) + 0.5f))) * _e2450);
            }
            let _e2453 = phi_42297_;
            let _e2457 = global.member_34[0u];
            phi_42303_ = _e2453;
            phi_42302_ = 0i;
            loop {
                let _e2460 = phi_42303_;
                let _e2462 = phi_42302_;
                local_78 = _e2460;
                if (_e2462 < i32(_e2384)) {
                    let _e2465 = (8i * (i32(_e2457) + _e2462));
                    let _e2469 = global_5.member[(_e2465 + 3i)];
                    let _e2470 = bitcast<vec4<f32>>(_e2469);
                    let _e2473 = global_5.member[_e2465];
                    let _e2474 = bitcast<vec4<f32>>(_e2473);
                    let _e2478 = global_5.member[(_e2465 + 1i)];
                    let _e2479 = bitcast<vec4<f32>>(_e2478);
                    let _e2483 = global_5.member[(_e2465 + 2i)];
                    let _e2484 = bitcast<vec4<f32>>(_e2483);
                    let _e2485 = _e2474.xyz;
                    let _e2489 = _e2479.xyz;
                    let _e2493 = _e2484.xyz;
                    let _e2497 = vec3<f32>((dot(_e2485, _e1429) + _e2474.w), (dot(_e2489, _e1429) + _e2479.w), (dot(_e2493, _e1429) + _e2484.w));
                    let _e2498 = _e2470.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2502 = (_e2498 - abs(_e2497));
                            let _e2507 = min(_e2502.x, min(_e2502.y, _e2502.z));
                            if (_e2507 <= 0f) {
                                phi_43407_ = 0f;
                                break;
                            }
                            if (_e2470.w <= 0f) {
                                phi_43407_ = 1f;
                                break;
                            }
                            let _e2511 = min((_e2507 / _e2470.w), 1f);
                            phi_43407_ = ((_e2511 * _e2511) * (3f - (2f * _e2511)));
                            break;
                        }
                    }
                    let _e2517 = phi_43407_;
                    if (_e2517 <= 0f) {
                        phi_43567_ = _e2460;
                        continue;
                    }
                    let _e2522 = global_5.member[(_e2465 + 4i)];
                    let _e2524 = bitcast<vec4<f32>>(_e2522).xyz;
                    let _e2528 = global_5.member[(_e2465 + 5i)];
                    let _e2529 = bitcast<vec4<f32>>(_e2528);
                    let _e2534 = global_5.member[(_e2465 + 6i)][0u];
                    let _e2535 = bitcast<i32>(_e2534);
                    let _e2536 = dot(_e2485, _e1421);
                    let _e2537 = dot(_e2489, _e1421);
                    let _e2538 = dot(_e2493, _e1421);
                    let _e2539 = vec3<f32>(_e2536, _e2537, _e2538);
                    let _e2545 = ((_e1429 + (_e1421 * _e2529.x)) + (_e1431 * _e2529.y));
                    let _e2560 = clamp(((((vec3<f32>((dot(_e2485, _e2545) + _e2474.w), (dot(_e2489, _e2545) + _e2479.w), (dot(_e2493, _e2545) + _e2484.w)) + _e2498) / max((_e2498 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2524) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2524 - vec3<f32>(1f, 1f, 1f)));
                    let _e2561 = vec3<i32>(_e2524);
                    let _e2565 = min(vec3<i32>(_e2560), max((_e2561 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2567 = (_e2560 - vec3<f32>(_e2565));
                    let _e2568 = (0.488603f * _e2537);
                    let _e2569 = (0.488603f * _e2538);
                    let _e2570 = (0.488603f * _e2536);
                    let _e2571 = (1.092548f * _e2536);
                    let _e2572 = (_e2571 * _e2537);
                    let _e2574 = ((1.092548f * _e2537) * _e2538);
                    let _e2578 = (0.315392f * (((3f * _e2538) * _e2538) - 1f));
                    let _e2579 = (_e2571 * _e2538);
                    let _e2583 = (0.546274f * ((_e2536 * _e2536) - (_e2537 * _e2537)));
                    let _e2584 = (_e2561 - vec3<i32>(1i, 1i, 1i));
                    let _e2585 = min(_e2565, _e2584);
                    let _e2596 = (_e2535 + ((_e2585.x + (_e2561.x * (_e2585.y + (_e2561.y * _e2585.z)))) * 4i));
                    let _e2597 = (vec3<f32>(1f, 1f, 1f) - _e2567);
                    let _e2604 = ((((((vec3<f32>(_e2585) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2524) * _e2498) * 2f) - _e2498) - _e2497);
                    let _e2610 = (dot((_e2604 * inverseSqrt(max(dot(_e2604, _e2604), 0.0000000001f))), _e2539) + 1f);
                    let _e2613 = (_e2597.x * _e2597.y);
                    let _e2620 = (_e2596 + 3i);
                    let _e2624 = global_5.member[_e2620][1u];
                    let _e2629 = (((_e2613 * _e2597.z) * ((0.25f * (_e2610 * _e2610)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2624).y > 0.5f)));
                    let _e2632 = global_5.member[_e2596];
                    let _e2636 = global_5.member[(_e2596 + 1i)];
                    let _e2640 = global_5.member[(_e2596 + 2i)];
                    let _e2643 = global_5.member[_e2620];
                    let _e2645 = unpack2x16float(_e2632.x);
                    let _e2647 = unpack2x16float(_e2632.y);
                    let _e2649 = unpack2x16float(_e2632.z);
                    let _e2651 = unpack2x16float(_e2632.w);
                    let _e2653 = unpack2x16float(_e2636.x);
                    let _e2655 = unpack2x16float(_e2636.y);
                    let _e2657 = unpack2x16float(_e2636.z);
                    let _e2659 = unpack2x16float(_e2636.w);
                    let _e2661 = unpack2x16float(_e2640.x);
                    let _e2663 = unpack2x16float(_e2640.y);
                    let _e2665 = unpack2x16float(_e2640.z);
                    let _e2667 = unpack2x16float(_e2640.w);
                    let _e2669 = unpack2x16float(_e2643.x);
                    let _e2725 = ((((((((((vec3<f32>(_e2645.x, _e2645.y, _e2647.x) * 0.282095f) + (vec3<f32>(_e2647.y, _e2649.x, _e2649.y) * _e2568)) + (vec3<f32>(_e2651.x, _e2651.y, _e2653.x) * _e2569)) + (vec3<f32>(_e2653.y, _e2655.x, _e2655.y) * _e2570)) + (vec3<f32>(_e2657.x, _e2657.y, _e2659.x) * _e2572)) + (vec3<f32>(_e2659.y, _e2661.x, _e2661.y) * _e2574)) + (vec3<f32>(_e2663.x, _e2663.y, _e2665.x) * _e2578)) + (vec3<f32>(_e2665.y, _e2667.x, _e2667.y) * _e2579)) + (vec3<f32>(_e2669.x, _e2669.y, unpack2x16float(_e2643.y).x) * _e2583)) * _e2629);
                    let _e2731 = min((_e2565 + vec3<i32>(1i, 0i, 0i)), _e2584);
                    let _e2740 = (_e2535 + ((_e2731.x + (_e2561.x * (_e2731.y + (_e2561.y * _e2731.z)))) * 4i));
                    let _e2747 = ((((((vec3<f32>(_e2731) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2524) * _e2498) * 2f) - _e2498) - _e2497);
                    let _e2753 = (dot((_e2747 * inverseSqrt(max(dot(_e2747, _e2747), 0.0000000001f))), _e2539) + 1f);
                    let _e2755 = (_e2567.x * _e2597.y);
                    let _e2761 = (_e2740 + 3i);
                    let _e2765 = global_5.member[_e2761][1u];
                    let _e2770 = (((_e2755 * _e2597.z) * ((0.25f * (_e2753 * _e2753)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2765).y > 0.5f)));
                    let _e2773 = global_5.member[_e2740];
                    let _e2777 = global_5.member[(_e2740 + 1i)];
                    let _e2781 = global_5.member[(_e2740 + 2i)];
                    let _e2784 = global_5.member[_e2761];
                    let _e2786 = unpack2x16float(_e2773.x);
                    let _e2788 = unpack2x16float(_e2773.y);
                    let _e2790 = unpack2x16float(_e2773.z);
                    let _e2792 = unpack2x16float(_e2773.w);
                    let _e2794 = unpack2x16float(_e2777.x);
                    let _e2796 = unpack2x16float(_e2777.y);
                    let _e2798 = unpack2x16float(_e2777.z);
                    let _e2800 = unpack2x16float(_e2777.w);
                    let _e2802 = unpack2x16float(_e2781.x);
                    let _e2804 = unpack2x16float(_e2781.y);
                    let _e2806 = unpack2x16float(_e2781.z);
                    let _e2808 = unpack2x16float(_e2781.w);
                    let _e2810 = unpack2x16float(_e2784.x);
                    let _e2866 = ((((((((((vec3<f32>(_e2786.x, _e2786.y, _e2788.x) * 0.282095f) + (vec3<f32>(_e2788.y, _e2790.x, _e2790.y) * _e2568)) + (vec3<f32>(_e2792.x, _e2792.y, _e2794.x) * _e2569)) + (vec3<f32>(_e2794.y, _e2796.x, _e2796.y) * _e2570)) + (vec3<f32>(_e2798.x, _e2798.y, _e2800.x) * _e2572)) + (vec3<f32>(_e2800.y, _e2802.x, _e2802.y) * _e2574)) + (vec3<f32>(_e2804.x, _e2804.y, _e2806.x) * _e2578)) + (vec3<f32>(_e2806.y, _e2808.x, _e2808.y) * _e2579)) + (vec3<f32>(_e2810.x, _e2810.y, unpack2x16float(_e2784.y).x) * _e2583)) * _e2770);
                    let _e2873 = min((_e2565 + vec3<i32>(0i, 1i, 0i)), _e2584);
                    let _e2882 = (_e2535 + ((_e2873.x + (_e2561.x * (_e2873.y + (_e2561.y * _e2873.z)))) * 4i));
                    let _e2889 = ((((((vec3<f32>(_e2873) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2524) * _e2498) * 2f) - _e2498) - _e2497);
                    let _e2895 = (dot((_e2889 * inverseSqrt(max(dot(_e2889, _e2889), 0.0000000001f))), _e2539) + 1f);
                    let _e2897 = (_e2597.x * _e2567.y);
                    let _e2903 = (_e2882 + 3i);
                    let _e2907 = global_5.member[_e2903][1u];
                    let _e2912 = (((_e2897 * _e2597.z) * ((0.25f * (_e2895 * _e2895)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2907).y > 0.5f)));
                    let _e2915 = global_5.member[_e2882];
                    let _e2919 = global_5.member[(_e2882 + 1i)];
                    let _e2923 = global_5.member[(_e2882 + 2i)];
                    let _e2926 = global_5.member[_e2903];
                    let _e2928 = unpack2x16float(_e2915.x);
                    let _e2930 = unpack2x16float(_e2915.y);
                    let _e2932 = unpack2x16float(_e2915.z);
                    let _e2934 = unpack2x16float(_e2915.w);
                    let _e2936 = unpack2x16float(_e2919.x);
                    let _e2938 = unpack2x16float(_e2919.y);
                    let _e2940 = unpack2x16float(_e2919.z);
                    let _e2942 = unpack2x16float(_e2919.w);
                    let _e2944 = unpack2x16float(_e2923.x);
                    let _e2946 = unpack2x16float(_e2923.y);
                    let _e2948 = unpack2x16float(_e2923.z);
                    let _e2950 = unpack2x16float(_e2923.w);
                    let _e2952 = unpack2x16float(_e2926.x);
                    let _e3008 = ((((((((((vec3<f32>(_e2928.x, _e2928.y, _e2930.x) * 0.282095f) + (vec3<f32>(_e2930.y, _e2932.x, _e2932.y) * _e2568)) + (vec3<f32>(_e2934.x, _e2934.y, _e2936.x) * _e2569)) + (vec3<f32>(_e2936.y, _e2938.x, _e2938.y) * _e2570)) + (vec3<f32>(_e2940.x, _e2940.y, _e2942.x) * _e2572)) + (vec3<f32>(_e2942.y, _e2944.x, _e2944.y) * _e2574)) + (vec3<f32>(_e2946.x, _e2946.y, _e2948.x) * _e2578)) + (vec3<f32>(_e2948.y, _e2950.x, _e2950.y) * _e2579)) + (vec3<f32>(_e2952.x, _e2952.y, unpack2x16float(_e2926.y).x) * _e2583)) * _e2912);
                    let _e3015 = min((_e2565 + vec3<i32>(1i, 1i, 0i)), _e2584);
                    let _e3024 = (_e2535 + ((_e3015.x + (_e2561.x * (_e3015.y + (_e2561.y * _e3015.z)))) * 4i));
                    let _e3031 = ((((((vec3<f32>(_e3015) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2524) * _e2498) * 2f) - _e2498) - _e2497);
                    let _e3037 = (dot((_e3031 * inverseSqrt(max(dot(_e3031, _e3031), 0.0000000001f))), _e2539) + 1f);
                    let _e3038 = (_e2567.x * _e2567.y);
                    let _e3044 = (_e3024 + 3i);
                    let _e3048 = global_5.member[_e3044][1u];
                    let _e3053 = (((_e3038 * _e2597.z) * ((0.25f * (_e3037 * _e3037)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3048).y > 0.5f)));
                    let _e3056 = global_5.member[_e3024];
                    let _e3060 = global_5.member[(_e3024 + 1i)];
                    let _e3064 = global_5.member[(_e3024 + 2i)];
                    let _e3067 = global_5.member[_e3044];
                    let _e3069 = unpack2x16float(_e3056.x);
                    let _e3071 = unpack2x16float(_e3056.y);
                    let _e3073 = unpack2x16float(_e3056.z);
                    let _e3075 = unpack2x16float(_e3056.w);
                    let _e3077 = unpack2x16float(_e3060.x);
                    let _e3079 = unpack2x16float(_e3060.y);
                    let _e3081 = unpack2x16float(_e3060.z);
                    let _e3083 = unpack2x16float(_e3060.w);
                    let _e3085 = unpack2x16float(_e3064.x);
                    let _e3087 = unpack2x16float(_e3064.y);
                    let _e3089 = unpack2x16float(_e3064.z);
                    let _e3091 = unpack2x16float(_e3064.w);
                    let _e3093 = unpack2x16float(_e3067.x);
                    let _e3149 = ((((((((((vec3<f32>(_e3069.x, _e3069.y, _e3071.x) * 0.282095f) + (vec3<f32>(_e3071.y, _e3073.x, _e3073.y) * _e2568)) + (vec3<f32>(_e3075.x, _e3075.y, _e3077.x) * _e2569)) + (vec3<f32>(_e3077.y, _e3079.x, _e3079.y) * _e2570)) + (vec3<f32>(_e3081.x, _e3081.y, _e3083.x) * _e2572)) + (vec3<f32>(_e3083.y, _e3085.x, _e3085.y) * _e2574)) + (vec3<f32>(_e3087.x, _e3087.y, _e3089.x) * _e2578)) + (vec3<f32>(_e3089.y, _e3091.x, _e3091.y) * _e2579)) + (vec3<f32>(_e3093.x, _e3093.y, unpack2x16float(_e3067.y).x) * _e2583)) * _e3053);
                    let _e3156 = min((_e2565 + vec3<i32>(0i, 0i, 1i)), _e2584);
                    let _e3165 = (_e2535 + ((_e3156.x + (_e2561.x * (_e3156.y + (_e2561.y * _e3156.z)))) * 4i));
                    let _e3172 = ((((((vec3<f32>(_e3156) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2524) * _e2498) * 2f) - _e2498) - _e2497);
                    let _e3178 = (dot((_e3172 * inverseSqrt(max(dot(_e3172, _e3172), 0.0000000001f))), _e2539) + 1f);
                    let _e3185 = (_e3165 + 3i);
                    let _e3189 = global_5.member[_e3185][1u];
                    let _e3194 = (((_e2613 * _e2567.z) * ((0.25f * (_e3178 * _e3178)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3189).y > 0.5f)));
                    let _e3197 = global_5.member[_e3165];
                    let _e3201 = global_5.member[(_e3165 + 1i)];
                    let _e3205 = global_5.member[(_e3165 + 2i)];
                    let _e3208 = global_5.member[_e3185];
                    let _e3210 = unpack2x16float(_e3197.x);
                    let _e3212 = unpack2x16float(_e3197.y);
                    let _e3214 = unpack2x16float(_e3197.z);
                    let _e3216 = unpack2x16float(_e3197.w);
                    let _e3218 = unpack2x16float(_e3201.x);
                    let _e3220 = unpack2x16float(_e3201.y);
                    let _e3222 = unpack2x16float(_e3201.z);
                    let _e3224 = unpack2x16float(_e3201.w);
                    let _e3226 = unpack2x16float(_e3205.x);
                    let _e3228 = unpack2x16float(_e3205.y);
                    let _e3230 = unpack2x16float(_e3205.z);
                    let _e3232 = unpack2x16float(_e3205.w);
                    let _e3234 = unpack2x16float(_e3208.x);
                    let _e3290 = ((((((((((vec3<f32>(_e3210.x, _e3210.y, _e3212.x) * 0.282095f) + (vec3<f32>(_e3212.y, _e3214.x, _e3214.y) * _e2568)) + (vec3<f32>(_e3216.x, _e3216.y, _e3218.x) * _e2569)) + (vec3<f32>(_e3218.y, _e3220.x, _e3220.y) * _e2570)) + (vec3<f32>(_e3222.x, _e3222.y, _e3224.x) * _e2572)) + (vec3<f32>(_e3224.y, _e3226.x, _e3226.y) * _e2574)) + (vec3<f32>(_e3228.x, _e3228.y, _e3230.x) * _e2578)) + (vec3<f32>(_e3230.y, _e3232.x, _e3232.y) * _e2579)) + (vec3<f32>(_e3234.x, _e3234.y, unpack2x16float(_e3208.y).x) * _e2583)) * _e3194);
                    let _e3297 = min((_e2565 + vec3<i32>(1i, 0i, 1i)), _e2584);
                    let _e3306 = (_e2535 + ((_e3297.x + (_e2561.x * (_e3297.y + (_e2561.y * _e3297.z)))) * 4i));
                    let _e3313 = ((((((vec3<f32>(_e3297) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2524) * _e2498) * 2f) - _e2498) - _e2497);
                    let _e3319 = (dot((_e3313 * inverseSqrt(max(dot(_e3313, _e3313), 0.0000000001f))), _e2539) + 1f);
                    let _e3325 = (_e3306 + 3i);
                    let _e3329 = global_5.member[_e3325][1u];
                    let _e3334 = (((_e2755 * _e2567.z) * ((0.25f * (_e3319 * _e3319)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3329).y > 0.5f)));
                    let _e3337 = global_5.member[_e3306];
                    let _e3341 = global_5.member[(_e3306 + 1i)];
                    let _e3345 = global_5.member[(_e3306 + 2i)];
                    let _e3348 = global_5.member[_e3325];
                    let _e3350 = unpack2x16float(_e3337.x);
                    let _e3352 = unpack2x16float(_e3337.y);
                    let _e3354 = unpack2x16float(_e3337.z);
                    let _e3356 = unpack2x16float(_e3337.w);
                    let _e3358 = unpack2x16float(_e3341.x);
                    let _e3360 = unpack2x16float(_e3341.y);
                    let _e3362 = unpack2x16float(_e3341.z);
                    let _e3364 = unpack2x16float(_e3341.w);
                    let _e3366 = unpack2x16float(_e3345.x);
                    let _e3368 = unpack2x16float(_e3345.y);
                    let _e3370 = unpack2x16float(_e3345.z);
                    let _e3372 = unpack2x16float(_e3345.w);
                    let _e3374 = unpack2x16float(_e3348.x);
                    let _e3430 = ((((((((((vec3<f32>(_e3350.x, _e3350.y, _e3352.x) * 0.282095f) + (vec3<f32>(_e3352.y, _e3354.x, _e3354.y) * _e2568)) + (vec3<f32>(_e3356.x, _e3356.y, _e3358.x) * _e2569)) + (vec3<f32>(_e3358.y, _e3360.x, _e3360.y) * _e2570)) + (vec3<f32>(_e3362.x, _e3362.y, _e3364.x) * _e2572)) + (vec3<f32>(_e3364.y, _e3366.x, _e3366.y) * _e2574)) + (vec3<f32>(_e3368.x, _e3368.y, _e3370.x) * _e2578)) + (vec3<f32>(_e3370.y, _e3372.x, _e3372.y) * _e2579)) + (vec3<f32>(_e3374.x, _e3374.y, unpack2x16float(_e3348.y).x) * _e2583)) * _e3334);
                    let _e3437 = min((_e2565 + vec3<i32>(0i, 1i, 1i)), _e2584);
                    let _e3446 = (_e2535 + ((_e3437.x + (_e2561.x * (_e3437.y + (_e2561.y * _e3437.z)))) * 4i));
                    let _e3453 = ((((((vec3<f32>(_e3437) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2524) * _e2498) * 2f) - _e2498) - _e2497);
                    let _e3459 = (dot((_e3453 * inverseSqrt(max(dot(_e3453, _e3453), 0.0000000001f))), _e2539) + 1f);
                    let _e3465 = (_e3446 + 3i);
                    let _e3469 = global_5.member[_e3465][1u];
                    let _e3474 = (((_e2897 * _e2567.z) * ((0.25f * (_e3459 * _e3459)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3469).y > 0.5f)));
                    let _e3477 = global_5.member[_e3446];
                    let _e3481 = global_5.member[(_e3446 + 1i)];
                    let _e3485 = global_5.member[(_e3446 + 2i)];
                    let _e3488 = global_5.member[_e3465];
                    let _e3490 = unpack2x16float(_e3477.x);
                    let _e3492 = unpack2x16float(_e3477.y);
                    let _e3494 = unpack2x16float(_e3477.z);
                    let _e3496 = unpack2x16float(_e3477.w);
                    let _e3498 = unpack2x16float(_e3481.x);
                    let _e3500 = unpack2x16float(_e3481.y);
                    let _e3502 = unpack2x16float(_e3481.z);
                    let _e3504 = unpack2x16float(_e3481.w);
                    let _e3506 = unpack2x16float(_e3485.x);
                    let _e3508 = unpack2x16float(_e3485.y);
                    let _e3510 = unpack2x16float(_e3485.z);
                    let _e3512 = unpack2x16float(_e3485.w);
                    let _e3514 = unpack2x16float(_e3488.x);
                    let _e3570 = ((((((((((vec3<f32>(_e3490.x, _e3490.y, _e3492.x) * 0.282095f) + (vec3<f32>(_e3492.y, _e3494.x, _e3494.y) * _e2568)) + (vec3<f32>(_e3496.x, _e3496.y, _e3498.x) * _e2569)) + (vec3<f32>(_e3498.y, _e3500.x, _e3500.y) * _e2570)) + (vec3<f32>(_e3502.x, _e3502.y, _e3504.x) * _e2572)) + (vec3<f32>(_e3504.y, _e3506.x, _e3506.y) * _e2574)) + (vec3<f32>(_e3508.x, _e3508.y, _e3510.x) * _e2578)) + (vec3<f32>(_e3510.y, _e3512.x, _e3512.y) * _e2579)) + (vec3<f32>(_e3514.x, _e3514.y, unpack2x16float(_e3488.y).x) * _e2583)) * _e3474);
                    let _e3577 = min((_e2565 + vec3<i32>(1i, 1i, 1i)), _e2584);
                    let _e3586 = (_e2535 + ((_e3577.x + (_e2561.x * (_e3577.y + (_e2561.y * _e3577.z)))) * 4i));
                    let _e3593 = ((((((vec3<f32>(_e3577) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2524) * _e2498) * 2f) - _e2498) - _e2497);
                    let _e3599 = (dot((_e3593 * inverseSqrt(max(dot(_e3593, _e3593), 0.0000000001f))), _e2539) + 1f);
                    let _e3605 = (_e3586 + 3i);
                    let _e3609 = global_5.member[_e3605][1u];
                    let _e3614 = (((_e3038 * _e2567.z) * ((0.25f * (_e3599 * _e3599)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3609).y > 0.5f)));
                    let _e3617 = global_5.member[_e3586];
                    let _e3621 = global_5.member[(_e3586 + 1i)];
                    let _e3625 = global_5.member[(_e3586 + 2i)];
                    let _e3628 = global_5.member[_e3605];
                    let _e3630 = unpack2x16float(_e3617.x);
                    let _e3632 = unpack2x16float(_e3617.y);
                    let _e3634 = unpack2x16float(_e3617.z);
                    let _e3636 = unpack2x16float(_e3617.w);
                    let _e3638 = unpack2x16float(_e3621.x);
                    let _e3640 = unpack2x16float(_e3621.y);
                    let _e3642 = unpack2x16float(_e3621.z);
                    let _e3644 = unpack2x16float(_e3621.w);
                    let _e3646 = unpack2x16float(_e3625.x);
                    let _e3648 = unpack2x16float(_e3625.y);
                    let _e3650 = unpack2x16float(_e3625.z);
                    let _e3652 = unpack2x16float(_e3625.w);
                    let _e3654 = unpack2x16float(_e3628.x);
                    let _e3710 = ((((((((((vec3<f32>(_e3630.x, _e3630.y, _e3632.x) * 0.282095f) + (vec3<f32>(_e3632.y, _e3634.x, _e3634.y) * _e2568)) + (vec3<f32>(_e3636.x, _e3636.y, _e3638.x) * _e2569)) + (vec3<f32>(_e3638.y, _e3640.x, _e3640.y) * _e2570)) + (vec3<f32>(_e3642.x, _e3642.y, _e3644.x) * _e2572)) + (vec3<f32>(_e3644.y, _e3646.x, _e3646.y) * _e2574)) + (vec3<f32>(_e3648.x, _e3648.y, _e3650.x) * _e2578)) + (vec3<f32>(_e3650.y, _e3652.x, _e3652.y) * _e2579)) + (vec3<f32>(_e3654.x, _e3654.y, unpack2x16float(_e3628.y).x) * _e2583)) * _e3614);
                    let _e3715 = (((((((vec4<f32>(_e2725.x, _e2725.y, _e2725.z, _e2629) + vec4<f32>(_e2866.x, _e2866.y, _e2866.z, _e2770)) + vec4<f32>(_e3008.x, _e3008.y, _e3008.z, _e2912)) + vec4<f32>(_e3149.x, _e3149.y, _e3149.z, _e3053)) + vec4<f32>(_e3290.x, _e3290.y, _e3290.z, _e3194)) + vec4<f32>(_e3430.x, _e3430.y, _e3430.z, _e3334)) + vec4<f32>(_e3570.x, _e3570.y, _e3570.z, _e3474)) + vec4<f32>(_e3710.x, _e3710.y, _e3710.z, _e3614));
                    phi_43568_ = _e2460;
                    if (_e3715.w > 0.00001f) {
                        phi_43568_ = mix(_e2460, ((max(_e3715.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3715.w)) * _e2529.z), vec3(_e2517));
                    }
                    let _e3727 = phi_43568_;
                    phi_43567_ = _e3727;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3729 = phi_43567_;
                    phi_42303_ = _e3729;
                    phi_42302_ = (_e2462 + 1i);
                }
            }
            let _e3732 = local_78;
            phi_42313_ = (_e2381 + ((_e2192 * (_e3732 - _e2453)) * _e2286));
        }
        let _e3738 = phi_42313_;
        let _e3741 = global.member_13[3u];
        phi_42312_ = _e3738;
        if (_e3741 > 0.5f) {
            let _e3744 = global.member_11;
            let _e3749 = global.member_11[3u];
            let _e3751 = global_3;
            let _e3752 = _e3751.xy;
            let _e3754 = global.member_12;
            let _e3759 = global.member_13;
            let _e3762 = clamp(floor((_e3752 * _e3754.xy)), vec2<f32>(0f, 0f), (_e3759.xy - vec2<f32>(1f, 1f)));
            let _e3767 = global.member_12[2u];
            let _e3771 = global.member_12[3u];
            let _e3776 = global.member_13[2u];
            let _e3781 = global.member_13[1u];
            let _e3787 = global.member_13[0u];
            let _e3791 = u32(((((clamp(floor(((log2(max((dot(_e3744.xyz, _e1429) + _e3749), 0.000001f)) * _e3767) + _e3771)), 0f, (_e3776 - 1f)) * _e3781) + _e3762.y) * _e3787) + _e3762.x));
            let _e3798 = global_22.member[(_e3791 >> bitcast<u32>(2i))][(_e3791 & 3u)];
            let _e3799 = (_e3798 & 65535u);
            phi_42314_ = _e3738;
            phi_42310_ = _e3799;
            loop {
                let _e3803 = phi_42314_;
                let _e3805 = phi_42310_;
                local_145 = _e3803;
                if (_e3805 < (_e3799 + (_e3798 >> bitcast<u32>(16i)))) {
                    let _e3808 = (_e3805 / 3u);
                    let _e3815 = global_23.member[(_e3808 >> bitcast<u32>(2i))][(_e3808 & 3u)];
                    let _e3821 = ((_e3815 >> bitcast<u32>(((_e3805 - (_e3808 * 3u)) * 10u))) & 1023u);
                    let _e3824 = global_18.member[_e3821];
                    let _e3826 = (_e3824.xyz - _e1429);
                    let _e3827 = dot(_e3826, _e3826);
                    let _e3829 = (_e3827 * _e3824.w);
                    let _e3832 = clamp((1f - (_e3829 * _e3829)), 0f, 1f);
                    let _e3835 = (_e3826 * inverseSqrt(max(_e3827, 0.00000001f)));
                    let _e3838 = global_20.member[_e3821];
                    let _e3841 = global_21.member[_e3821];
                    let _e3849 = clamp(((dot(-(_e3835), _e3841.xyz) * _e3838.w) + _e3841.w), 0f, 1f);
                    let _e3856 = (_e3838.xyz * ((((_e3832 * _e3832) * _e3849) * _e3849) / max(_e3827, 0.0001f)));
                    phi_43364_ = _e3856;
                    if _e1439 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3860 = global.member_21[2u];
                                let _e3861 = u32(_e3860);
                                if (_e3821 < _e3861) {
                                    let _e3865 = global.member_26[_e3821];
                                    let _e3868 = global.member_15[_e3821];
                                    let _e3877 = (_e3865.z * max((_e3868 * vec4<f32>(_e1429.x, _e1429.y, _e1429.z, 1f)).w, 0f));
                                    let _e3880 = global.member_25[0u];
                                    let _e3886 = global.member_25[1u];
                                    let _e3889 = ((_e1429 + (_e1436 * (_e3877 * _e3880))) + (_e3835 * (_e3877 * _e3886)));
                                    let _e3894 = (_e3868 * vec4<f32>(_e3889.x, _e3889.y, _e3889.z, 1f));
                                    if (_e3894.w <= 0f) {
                                        phi_43301_ = 1f;
                                        break;
                                    }
                                    let _e3899 = (_e3894.xyz / vec3(_e3894.w));
                                    let _e3901 = (_e3899.x < 0f);
                                    phi_14085_ = _e3901;
                                    if !(_e3901) {
                                        phi_14085_ = (_e3899.x > 1f);
                                    }
                                    let _e3905 = phi_14085_;
                                    phi_14092_ = _e3905;
                                    if !(_e3905) {
                                        phi_14092_ = (_e3899.y < 0f);
                                    }
                                    let _e3910 = phi_14092_;
                                    phi_14099_ = _e3910;
                                    if !(_e3910) {
                                        phi_14099_ = (_e3899.y > 1f);
                                    }
                                    let _e3915 = phi_14099_;
                                    phi_14106_ = _e3915;
                                    if !(_e3915) {
                                        phi_14106_ = (_e3899.z > 1f);
                                    }
                                    let _e3920 = phi_14106_;
                                    if _e3920 {
                                        phi_43301_ = 1f;
                                        break;
                                    }
                                    let _e3923 = _e3865.xy;
                                    let _e3925 = global.member_23;
                                    let _e3926 = _e3925.zw;
                                    let _e3929 = global.member_25[3u];
                                    let _e3931 = (_e3923 + (_e3899.xy * _e3926));
                                    let _e3933 = global.member_22;
                                    let _e3934 = _e3933.xy;
                                    let _e3935 = (_e3934 * 0.5f);
                                    let _e3936 = (_e3923 + _e3935);
                                    let _e3938 = ((_e3923 + _e3926) - _e3935);
                                    let _e3943 = vec4<f32>(_e3936.x, _e3936.y, _e3938.x, _e3938.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3947 = global.member_25[2u];
                                            let _e3948 = i32(_e3947);
                                            if (_e3948 > 0i) {
                                                let _e3953 = global.member_10[3u];
                                                let _e3961 = (fract((52.982918f * fract(dot((_e3752 + vec2((5.588238f * _e3953))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_43300_ = vec2<f32>(cos(_e3961), sin(_e3961));
                                                phi_43298_ = 0f;
                                                phi_43297_ = 0f;
                                                phi_43296_ = 0i;
                                                loop {
                                                    let _e3968 = phi_43300_;
                                                    let _e3970 = phi_43298_;
                                                    let _e3972 = phi_43297_;
                                                    let _e3974 = phi_43296_;
                                                    local_79 = _e3972;
                                                    local_80 = _e3970;
                                                    if (_e3974 < _e3948) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3978 = ((f32(_e3974) + 0.5f) * (1f / f32(_e3948)));
                                                        let _e3982 = (1f - (0.5f * _e3978));
                                                        let _e3987 = clamp((_e3931 + ((_e3968 * sqrt(_e3978)) * (_e3934 * _e3929))), _e3943.xy, _e3943.zw);
                                                        let _e3992 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3987.x, _e3987.y, _e3899.z).xy, _e3899.z);
                                                        phi_43300_ = vec2<f32>(((_e3968.x * -0.7373688f) - (_e3968.y * 0.6754903f)), ((_e3968.x * 0.6754903f) + (_e3968.y * -0.7373688f)));
                                                        phi_43298_ = (_e3970 + _e3982);
                                                        phi_43297_ = (_e3972 + (_e3982 * _e3992));
                                                        phi_43296_ = (_e3974 + 1i);
                                                    }
                                                }
                                                let _e4007 = local_79;
                                                let _e4009 = local_80;
                                                phi_43299_ = (_e4007 / _e4009);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4014 = global.member_22[2u];
                                                    let _e4015 = i32(_e4014);
                                                    if (_e4015 <= 0i) {
                                                        let _e4019 = clamp(_e3931, _e3943.xy, _e3943.zw);
                                                        let _e4024 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4019.x, _e4019.y, _e3899.z).xy, _e3899.z);
                                                        phi_43295_ = _e4024;
                                                        break;
                                                    }
                                                    let _e4026 = ((_e3931 / _e3934) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4027 = floor(_e4026);
                                                    let _e4028 = (_e4026 - _e4027);
                                                    let _e4030 = (_e4015 == 1i);
                                                    if _e4030 {
                                                        let _e4031 = (_e4028 * 2f);
                                                        local_39[0i] = (vec2<f32>(3f, 3f) - _e4031);
                                                        local_39[1i] = (vec2<f32>(1f, 1f) + _e4031);
                                                        let _e4037 = local_39[0i];
                                                        local_40[0i] = (((vec2<f32>(2f, 2f) - _e4028) / _e4037) - vec2<f32>(1f, 1f));
                                                        let _e4041 = local_39[1i];
                                                        local_40[1i] = ((_e4028 / _e4041) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4045 = (_e4028 * 3f);
                                                        local_39[0i] = (vec2<f32>(4f, 4f) - _e4045);
                                                        local_39[1i] = vec2<f32>(7f, 7f);
                                                        local_39[2i] = (vec2<f32>(1f, 1f) + _e4045);
                                                        let _e4053 = local_39[0i];
                                                        local_40[0i] = (((vec2<f32>(3f, 3f) - (_e4028 * 2f)) / _e4053) - vec2<f32>(2f, 2f));
                                                        let _e4058 = local_39[1i];
                                                        local_40[1i] = ((vec2<f32>(3f, 3f) + _e4028) / _e4058);
                                                        let _e4061 = local_39[2i];
                                                        local_40[2i] = ((_e4028 / _e4061) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4066 = select(3i, 2i, _e4030);
                                                    phi_43288_ = 0f;
                                                    phi_43285_ = 0i;
                                                    loop {
                                                        let _e4068 = phi_43288_;
                                                        let _e4070 = phi_43285_;
                                                        local_81 = _e4068;
                                                        if (_e4070 < _e4066) {
                                                            phi_43294_ = _e4068;
                                                            phi_43291_ = 0i;
                                                            loop {
                                                                let _e4073 = phi_43294_;
                                                                let _e4075 = phi_43291_;
                                                                local_143 = _e4073;
                                                                if (_e4075 < _e4066) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4079 = local_40[_e4075][0u];
                                                                    let _e4082 = local_40[_e4070][1u];
                                                                    let _e4088 = clamp((_e3934 * ((_e4027 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4079, _e4082))), _e3943.xy, _e3943.zw);
                                                                    let _e4091 = local_39[_e4075][0u];
                                                                    let _e4094 = local_39[_e4070][1u];
                                                                    let _e4100 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4088.x, _e4088.y, _e3899.z).xy, _e3899.z);
                                                                    phi_43294_ = (_e4073 + ((_e4091 * _e4094) * _e4100));
                                                                    phi_43291_ = (_e4075 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15133 = local_143;
                                                            phi_43288_ = _e15133;
                                                            phi_43285_ = (_e4070 + 1i);
                                                        }
                                                    }
                                                    let _e4106 = local_81;
                                                    phi_43295_ = (_e4106 * select(0.0069444445f, 0.0625f, _e4030));
                                                    break;
                                                }
                                            }
                                            let _e4109 = phi_43295_;
                                            phi_43299_ = _e4109;
                                            break;
                                        }
                                    }
                                    let _e4111 = phi_43299_;
                                    phi_43301_ = _e4111;
                                    break;
                                }
                                let _e4112 = (_e3821 - _e3861);
                                let _e4115 = global.member_21[3u];
                                if (_e4112 >= u32(_e4115)) {
                                    phi_43301_ = 1f;
                                    break;
                                }
                                let _e4120 = global.member_27[_e4112];
                                let _e4123 = global.member_28[_e4112];
                                let _e4125 = _e4120.xyz;
                                let _e4128 = (_e4120.w * length((_e1429 - _e4125)));
                                let _e4131 = global.member_25[0u];
                                let _e4137 = global.member_25[1u];
                                let _e4141 = (((_e1429 + (_e1436 * (_e4128 * _e4131))) + (_e3835 * (_e4128 * _e4137))) - _e4125);
                                let _e4142 = abs(_e4141);
                                let _e4145 = (_e4142.x >= _e4142.y);
                                phi_14178_ = _e4145;
                                if _e4145 {
                                    phi_14178_ = (_e4142.x >= _e4142.z);
                                }
                                let _e4149 = phi_14178_;
                                if _e4149 {
                                    phi_43267_ = select(1i, 0i, (_e4141.x > 0f));
                                    phi_43265_ = _e4142.x;
                                } else {
                                    let _e4154 = (_e4142.y >= _e4142.z);
                                    if _e4154 {
                                        phi_43268_ = select(3i, 2i, (_e4141.y > 0f));
                                    } else {
                                        phi_43268_ = select(5i, 4i, (_e4141.z > 0f));
                                    }
                                    let _e4162 = phi_43268_;
                                    phi_43267_ = _e4162;
                                    phi_43265_ = select(_e4142.z, _e4142.y, _e4154);
                                }
                                let _e4165 = phi_43267_;
                                let _e4167 = phi_43265_;
                                if (_e4167 <= 0f) {
                                    phi_43301_ = 1f;
                                    break;
                                }
                                local_41 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4170 = local_41[_e4165];
                                local_42 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4173 = local_42[_e4165];
                                let _e4178 = global.member_24[2u];
                                let _e4181 = (vec2<f32>(dot(_e4141, _e4170), dot(_e4141, _e4173)) / vec2((_e4167 * _e4178)));
                                let _e4185 = (_e4123.z + (_e4123.w / _e4167));
                                if (_e4185 > 1f) {
                                    phi_43301_ = 1f;
                                    break;
                                }
                                let _e4200 = global.member_24;
                                let _e4201 = _e4200.xy;
                                let _e4203 = (_e4123.xy + (vec2<f32>(f32((_e4165 - (i32(floor((f32(_e4165) / f32(3i)))) * 3i))), f32((_e4165 / 3i))) * _e4201));
                                let _e4213 = global.member_25[3u];
                                let _e4215 = (_e4203 + (vec2<f32>((0.5f + (0.5f * _e4181.x)), (0.5f - (0.5f * _e4181.y))) * _e4201));
                                let _e4217 = global.member_22;
                                let _e4218 = _e4217.xy;
                                let _e4219 = (_e4218 * 0.5f);
                                let _e4220 = (_e4203 + _e4219);
                                let _e4222 = ((_e4203 + _e4201) - _e4219);
                                let _e4227 = vec4<f32>(_e4220.x, _e4220.y, _e4222.x, _e4222.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4231 = global.member_25[2u];
                                        let _e4232 = i32(_e4231);
                                        if (_e4232 > 0i) {
                                            let _e4237 = global.member_10[3u];
                                            let _e4245 = (fract((52.982918f * fract(dot((_e3752 + vec2((5.588238f * _e4237))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_43284_ = vec2<f32>(cos(_e4245), sin(_e4245));
                                            phi_43282_ = 0f;
                                            phi_43281_ = 0f;
                                            phi_43280_ = 0i;
                                            loop {
                                                let _e4252 = phi_43284_;
                                                let _e4254 = phi_43282_;
                                                let _e4256 = phi_43281_;
                                                let _e4258 = phi_43280_;
                                                local_82 = _e4256;
                                                local_83 = _e4254;
                                                if (_e4258 < _e4232) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4262 = ((f32(_e4258) + 0.5f) * (1f / f32(_e4232)));
                                                    let _e4266 = (1f - (0.5f * _e4262));
                                                    let _e4271 = clamp((_e4215 + ((_e4252 * sqrt(_e4262)) * (_e4218 * _e4213))), _e4227.xy, _e4227.zw);
                                                    let _e4276 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4271.x, _e4271.y, _e4185).xy, _e4185);
                                                    phi_43284_ = vec2<f32>(((_e4252.x * -0.7373688f) - (_e4252.y * 0.6754903f)), ((_e4252.x * 0.6754903f) + (_e4252.y * -0.7373688f)));
                                                    phi_43282_ = (_e4254 + _e4266);
                                                    phi_43281_ = (_e4256 + (_e4266 * _e4276));
                                                    phi_43280_ = (_e4258 + 1i);
                                                }
                                            }
                                            let _e4291 = local_82;
                                            let _e4293 = local_83;
                                            phi_43283_ = (_e4291 / _e4293);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4298 = global.member_22[2u];
                                                let _e4299 = i32(_e4298);
                                                if (_e4299 <= 0i) {
                                                    let _e4303 = clamp(_e4215, _e4227.xy, _e4227.zw);
                                                    let _e4308 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4303.x, _e4303.y, _e4185).xy, _e4185);
                                                    phi_43279_ = _e4308;
                                                    break;
                                                }
                                                let _e4310 = ((_e4215 / _e4218) + vec2<f32>(0.5f, 0.5f));
                                                let _e4311 = floor(_e4310);
                                                let _e4312 = (_e4310 - _e4311);
                                                let _e4314 = (_e4299 == 1i);
                                                if _e4314 {
                                                    let _e4315 = (_e4312 * 2f);
                                                    local_37[0i] = (vec2<f32>(3f, 3f) - _e4315);
                                                    local_37[1i] = (vec2<f32>(1f, 1f) + _e4315);
                                                    let _e4321 = local_37[0i];
                                                    local_38[0i] = (((vec2<f32>(2f, 2f) - _e4312) / _e4321) - vec2<f32>(1f, 1f));
                                                    let _e4325 = local_37[1i];
                                                    local_38[1i] = ((_e4312 / _e4325) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4329 = (_e4312 * 3f);
                                                    local_37[0i] = (vec2<f32>(4f, 4f) - _e4329);
                                                    local_37[1i] = vec2<f32>(7f, 7f);
                                                    local_37[2i] = (vec2<f32>(1f, 1f) + _e4329);
                                                    let _e4337 = local_37[0i];
                                                    local_38[0i] = (((vec2<f32>(3f, 3f) - (_e4312 * 2f)) / _e4337) - vec2<f32>(2f, 2f));
                                                    let _e4342 = local_37[1i];
                                                    local_38[1i] = ((vec2<f32>(3f, 3f) + _e4312) / _e4342);
                                                    let _e4345 = local_37[2i];
                                                    local_38[2i] = ((_e4312 / _e4345) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4350 = select(3i, 2i, _e4314);
                                                phi_43272_ = 0f;
                                                phi_43269_ = 0i;
                                                loop {
                                                    let _e4352 = phi_43272_;
                                                    let _e4354 = phi_43269_;
                                                    local_84 = _e4352;
                                                    if (_e4354 < _e4350) {
                                                        phi_43278_ = _e4352;
                                                        phi_43275_ = 0i;
                                                        loop {
                                                            let _e4357 = phi_43278_;
                                                            let _e4359 = phi_43275_;
                                                            local_144 = _e4357;
                                                            if (_e4359 < _e4350) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4363 = local_38[_e4359][0u];
                                                                let _e4366 = local_38[_e4354][1u];
                                                                let _e4372 = clamp((_e4218 * ((_e4311 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4363, _e4366))), _e4227.xy, _e4227.zw);
                                                                let _e4375 = local_37[_e4359][0u];
                                                                let _e4378 = local_37[_e4354][1u];
                                                                let _e4384 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4372.x, _e4372.y, _e4185).xy, _e4185);
                                                                phi_43278_ = (_e4357 + ((_e4375 * _e4378) * _e4384));
                                                                phi_43275_ = (_e4359 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e15152 = local_144;
                                                        phi_43272_ = _e15152;
                                                        phi_43269_ = (_e4354 + 1i);
                                                    }
                                                }
                                                let _e4390 = local_84;
                                                phi_43279_ = (_e4390 * select(0.0069444445f, 0.0625f, _e4314));
                                                break;
                                            }
                                        }
                                        let _e4393 = phi_43279_;
                                        phi_43283_ = _e4393;
                                        break;
                                    }
                                }
                                let _e4395 = phi_43283_;
                                phi_43301_ = _e4395;
                                break;
                            }
                        }
                        let _e4397 = phi_43301_;
                        phi_43364_ = (_e3856 * _e4397);
                    }
                    let _e4400 = phi_43364_;
                    let _e4401 = dot(_e1421, _e3835);
                    local_142 = (_e3803 + (((_e2192 * max(_e4401, 0f)) * _e4400) + (_e4400 * ((pow(max(dot(_e1421, normalize((_e3835 + _e1431))), 0f), _e2295) * _e2299) * step(0f, _e4401)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e15119 = local_142;
                    phi_42314_ = _e15119;
                    phi_42310_ = (_e3805 + bitcast<u32>(1i));
                }
            }
            let _e15163 = local_145;
            phi_42312_ = _e15163;
        }
        let _e4419 = phi_42312_;
        phi_42943_ = vec3<f32>(0f, 0f, 0f);
        phi_42311_ = _e4419;
    } else {
        if _e456 {
            phi_40927_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e606.x > 0f) {
                let _e4424 = textureSampleGrad(global_31, global_7, _e604, _e602.xy, _e602.zw);
                phi_40927_ = (_e4424 * _e606.x);
            }
            let _e4427 = phi_40927_;
            phi_40941_ = _e4427;
            if (_e606.y > 0f) {
                let _e4432 = textureSampleGrad(global_31, global_7, _e600, _e598.xy, _e598.zw);
                phi_40941_ = (_e4427 + (_e4432 * _e606.y));
            }
            let _e4436 = phi_40941_;
            phi_40942_ = _e4436;
            if (_e606.z > 0f) {
                let _e4441 = textureSampleGrad(global_31, global_7, _e596, _e594.xy, _e594.zw);
                phi_40942_ = (_e4436 + (_e4441 * _e606.z));
            }
            let _e4445 = phi_40942_;
            phi_40943_ = _e4445;
        } else {
            let _e4446 = textureSample(global_31, global_7, _e452);
            phi_40943_ = _e4446;
        }
        let _e4448 = phi_40943_;
        let _e4451 = global_10.member_4[0u];
        let _e4454 = clamp((_e4451 * _e4448.z), 0f, 1f);
        let _e4457 = global_10.member_4[1u];
        let _e4460 = clamp((_e4457 * _e4448.y), 0.045f, 1f);
        phi_41186_ = _e4454;
        phi_41185_ = _e4460;
        if (_e1047 > 0f) {
            phi_41186_ = mix(_e4454, _e1045.y, _e1047);
            phi_41185_ = mix(_e4460, max(_e1045.x, 0.045f), _e1047);
        }
        let _e4468 = phi_41186_;
        let _e4470 = phi_41185_;
        let _e4473 = global_24.member_1[2u];
        if (_e4473 > 0.5f) {
            let _e4476 = ((_e438 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e4477 = length(_e4476);
            let _e4480 = global_24.member_4[3u];
            let _e4483 = global_24.member_5[3u];
            let _e4484 = (_e4477 > 1f);
            if _e4484 {
                phi_41951_ = (_e4476 / vec2(_e4477));
            } else {
                phi_41951_ = _e4476;
            }
            let _e4488 = phi_41951_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e4492 = asin(min(length(_e4488), 1f));
                    let _e4494 = asin(clamp(_e4480, 0.05f, 0.95f));
                    let _e4496 = min((_e4492 / _e4494), 1f);
                    let _e4498 = (1f - (_e4496 * _e4496));
                    let _e4504 = atan2(_e4488.y, (_e4488.x + 0.000000001f));
                    let _e4505 = sin(_e4492);
                    let _e4506 = cos(_e4504);
                    let _e4508 = sin(_e4504);
                    let _e4510 = cos(_e4492);
                    let _e4511 = vec3<f32>((_e4505 * _e4506), (_e4505 * _e4508), _e4510);
                    let _e4512 = (1f + ((0.08f * _e4498) * _e4498));
                    let _e4513 = (_e4511 * _e4512);
                    local_85 = _e4513;
                    local_86 = _e4513;
                    local_87 = _e4513;
                    local_88 = _e4513;
                    if (_e4492 >= _e4494) {
                        phi_41952_ = _e4511;
                        break;
                    }
                    phi_41952_ = normalize((_e4511 + ((vec3<f32>((_e4510 * _e4506), (_e4510 * _e4508), -(_e4505)) * (((0.32f * _e4496) * _e4498) / _e4494)) / vec3(_e4512))));
                    break;
                }
            }
            let _e4528 = phi_41952_;
            phi_41953_ = _e4528;
            if _e4484 {
                phi_41953_ = vec3<f32>(_e4528.x, _e4528.y, -(_e4528.z));
            }
            let _e4535 = phi_41953_;
            let _e4536 = global_12;
            let _e4537 = _e4536.xyz;
            if (dot(_e4537, _e4537) < 0.000000000001f) {
                let _e4542 = normalize((cross(_e1436, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_41958_ = _e1436;
                phi_41957_ = _e4542;
                phi_41956_ = cross(_e4542, _e1436);
            } else {
                let _e4544 = normalize(_e4537);
                let _e4547 = (_e1436 - (_e4544 * _e4535.x));
                let _e4548 = length(_e4547);
                let _e4549 = _e4535.yz;
                let _e4553 = (_e4549 / vec2(max(length(_e4549), 0.000001f)));
                if (_e4548 > 0.000001f) {
                    phi_41954_ = (_e4547 / vec3(_e4548));
                } else {
                    phi_41954_ = _e1436;
                }
                let _e4558 = phi_41954_;
                let _e4559 = cross(_e4544, _e4558);
                phi_41958_ = ((_e4558 * _e4553.y) + (_e4559 * _e4553.x));
                phi_41957_ = ((_e4558 * _e4553.x) - (_e4559 * _e4553.y));
                phi_41956_ = _e4544;
            }
            let _e4569 = phi_41958_;
            let _e4571 = phi_41957_;
            let _e4573 = phi_41956_;
            let _e4580 = global_24.member_6[2u];
            let _e4581 = (1.08f - _e4580);
            let _e4582 = (_e4477 < 1f);
            phi_15290_ = _e4582;
            if _e4582 {
                let _e4584 = local_85;
                phi_15290_ = (_e4584.z > _e4581);
            }
            let _e4588 = phi_15290_;
            if _e4588 {
                let _e4590 = refract(-(vec3<f32>(dot(_e1431, _e4573), dot(_e1431, _e4571), dot(_e1431, _e4569))), _e4535, 0.74850297f);
                phi_41962_ = _e4476;
                if (_e4590.z < -0.001f) {
                    let _e4594 = local_86;
                    let _e4600 = local_88;
                    phi_41962_ = (_e4594.xy + (_e4590.xy * ((_e4581 - _e4600.z) / _e4590.z)));
                }
                let _e4607 = phi_41962_;
                let _e4610 = length(_e4607);
                let _e4611 = smoothstep((_e4480 - 0.035f), (_e4480 + 0.015f), _e4610);
                let _e4613 = global_24.member_4;
                let _e4614 = _e4613.xyz;
                let _e4615 = (_e4610 / _e4480);
                let _e4619 = atan2(_e4607.y, (_e4607.x + 0.000000001f));
                let _e4622 = vec2<f32>(cos(_e4619), sin(_e4619));
                let _e4623 = (_e4622 * 26f);
                let _e4627 = vec3<f32>(_e4623.x, _e4623.y, (_e4615 * 2.2f));
                let _e4628 = floor(_e4627);
                let _e4629 = (_e4627 - _e4628);
                let _e4633 = ((_e4629 * _e4629) * (vec3<f32>(3f, 3f, 3f) - (_e4629 * 2f)));
                let _e4635 = bitcast<vec3<u32>>(vec3<i32>(_e4628));
                let _e4644 = ((((_e4635.x * 1597334677u) ^ (_e4635.y * 3812015801u)) ^ (_e4635.z * 2798796415u)) * 1597334677u);
                let _e4653 = bitcast<vec3<u32>>(vec3<i32>((_e4628 + vec3<f32>(1f, 0f, 0f))));
                let _e4662 = ((((_e4653.x * 1597334677u) ^ (_e4653.y * 3812015801u)) ^ (_e4653.z * 2798796415u)) * 1597334677u);
                let _e4673 = bitcast<vec3<u32>>(vec3<i32>((_e4628 + vec3<f32>(0f, 1f, 0f))));
                let _e4682 = ((((_e4673.x * 1597334677u) ^ (_e4673.y * 3812015801u)) ^ (_e4673.z * 2798796415u)) * 1597334677u);
                let _e4691 = bitcast<vec3<u32>>(vec3<i32>((_e4628 + vec3<f32>(1f, 1f, 0f))));
                let _e4700 = ((((_e4691.x * 1597334677u) ^ (_e4691.y * 3812015801u)) ^ (_e4691.z * 2798796415u)) * 1597334677u);
                let _e4712 = bitcast<vec3<u32>>(vec3<i32>((_e4628 + vec3<f32>(0f, 0f, 1f))));
                let _e4721 = ((((_e4712.x * 1597334677u) ^ (_e4712.y * 3812015801u)) ^ (_e4712.z * 2798796415u)) * 1597334677u);
                let _e4730 = bitcast<vec3<u32>>(vec3<i32>((_e4628 + vec3<f32>(1f, 0f, 1f))));
                let _e4739 = ((((_e4730.x * 1597334677u) ^ (_e4730.y * 3812015801u)) ^ (_e4730.z * 2798796415u)) * 1597334677u);
                let _e4749 = bitcast<vec3<u32>>(vec3<i32>((_e4628 + vec3<f32>(0f, 1f, 1f))));
                let _e4758 = ((((_e4749.x * 1597334677u) ^ (_e4749.y * 3812015801u)) ^ (_e4749.z * 2798796415u)) * 1597334677u);
                let _e4767 = bitcast<vec3<u32>>(vec3<i32>((_e4628 + vec3<f32>(1f, 1f, 1f))));
                let _e4776 = ((((_e4767.x * 1597334677u) ^ (_e4767.y * 3812015801u)) ^ (_e4767.z * 2798796415u)) * 1597334677u);
                let _e4788 = (_e4622 * 61f);
                let _e4793 = vec3<f32>(_e4788.x, _e4788.y, ((_e4615 * 4f) + 7f));
                let _e4794 = floor(_e4793);
                let _e4795 = (_e4793 - _e4794);
                let _e4799 = ((_e4795 * _e4795) * (vec3<f32>(3f, 3f, 3f) - (_e4795 * 2f)));
                let _e4801 = bitcast<vec3<u32>>(vec3<i32>(_e4794));
                let _e4810 = ((((_e4801.x * 1597334677u) ^ (_e4801.y * 3812015801u)) ^ (_e4801.z * 2798796415u)) * 1597334677u);
                let _e4819 = bitcast<vec3<u32>>(vec3<i32>((_e4794 + vec3<f32>(1f, 0f, 0f))));
                let _e4828 = ((((_e4819.x * 1597334677u) ^ (_e4819.y * 3812015801u)) ^ (_e4819.z * 2798796415u)) * 1597334677u);
                let _e4839 = bitcast<vec3<u32>>(vec3<i32>((_e4794 + vec3<f32>(0f, 1f, 0f))));
                let _e4848 = ((((_e4839.x * 1597334677u) ^ (_e4839.y * 3812015801u)) ^ (_e4839.z * 2798796415u)) * 1597334677u);
                let _e4857 = bitcast<vec3<u32>>(vec3<i32>((_e4794 + vec3<f32>(1f, 1f, 0f))));
                let _e4866 = ((((_e4857.x * 1597334677u) ^ (_e4857.y * 3812015801u)) ^ (_e4857.z * 2798796415u)) * 1597334677u);
                let _e4878 = bitcast<vec3<u32>>(vec3<i32>((_e4794 + vec3<f32>(0f, 0f, 1f))));
                let _e4887 = ((((_e4878.x * 1597334677u) ^ (_e4878.y * 3812015801u)) ^ (_e4878.z * 2798796415u)) * 1597334677u);
                let _e4896 = bitcast<vec3<u32>>(vec3<i32>((_e4794 + vec3<f32>(1f, 0f, 1f))));
                let _e4905 = ((((_e4896.x * 1597334677u) ^ (_e4896.y * 3812015801u)) ^ (_e4896.z * 2798796415u)) * 1597334677u);
                let _e4915 = bitcast<vec3<u32>>(vec3<i32>((_e4794 + vec3<f32>(0f, 1f, 1f))));
                let _e4924 = ((((_e4915.x * 1597334677u) ^ (_e4915.y * 3812015801u)) ^ (_e4915.z * 2798796415u)) * 1597334677u);
                let _e4933 = bitcast<vec3<u32>>(vec3<i32>((_e4794 + vec3<f32>(1f, 1f, 1f))));
                let _e4942 = ((((_e4933.x * 1597334677u) ^ (_e4933.y * 3812015801u)) ^ (_e4933.z * 2798796415u)) * 1597334677u);
                let _e4955 = (_e4622 * 9f);
                let _e4960 = vec3<f32>(_e4955.x, _e4955.y, ((_e4615 * 7f) + 3f));
                let _e4961 = floor(_e4960);
                let _e4962 = (_e4960 - _e4961);
                let _e4966 = ((_e4962 * _e4962) * (vec3<f32>(3f, 3f, 3f) - (_e4962 * 2f)));
                let _e4968 = bitcast<vec3<u32>>(vec3<i32>(_e4961));
                let _e4977 = ((((_e4968.x * 1597334677u) ^ (_e4968.y * 3812015801u)) ^ (_e4968.z * 2798796415u)) * 1597334677u);
                let _e4986 = bitcast<vec3<u32>>(vec3<i32>((_e4961 + vec3<f32>(1f, 0f, 0f))));
                let _e4995 = ((((_e4986.x * 1597334677u) ^ (_e4986.y * 3812015801u)) ^ (_e4986.z * 2798796415u)) * 1597334677u);
                let _e5006 = bitcast<vec3<u32>>(vec3<i32>((_e4961 + vec3<f32>(0f, 1f, 0f))));
                let _e5015 = ((((_e5006.x * 1597334677u) ^ (_e5006.y * 3812015801u)) ^ (_e5006.z * 2798796415u)) * 1597334677u);
                let _e5024 = bitcast<vec3<u32>>(vec3<i32>((_e4961 + vec3<f32>(1f, 1f, 0f))));
                let _e5033 = ((((_e5024.x * 1597334677u) ^ (_e5024.y * 3812015801u)) ^ (_e5024.z * 2798796415u)) * 1597334677u);
                let _e5045 = bitcast<vec3<u32>>(vec3<i32>((_e4961 + vec3<f32>(0f, 0f, 1f))));
                let _e5054 = ((((_e5045.x * 1597334677u) ^ (_e5045.y * 3812015801u)) ^ (_e5045.z * 2798796415u)) * 1597334677u);
                let _e5063 = bitcast<vec3<u32>>(vec3<i32>((_e4961 + vec3<f32>(1f, 0f, 1f))));
                let _e5072 = ((((_e5063.x * 1597334677u) ^ (_e5063.y * 3812015801u)) ^ (_e5063.z * 2798796415u)) * 1597334677u);
                let _e5082 = bitcast<vec3<u32>>(vec3<i32>((_e4961 + vec3<f32>(0f, 1f, 1f))));
                let _e5091 = ((((_e5082.x * 1597334677u) ^ (_e5082.y * 3812015801u)) ^ (_e5082.z * 2798796415u)) * 1597334677u);
                let _e5100 = bitcast<vec3<u32>>(vec3<i32>((_e4961 + vec3<f32>(1f, 1f, 1f))));
                let _e5109 = ((((_e5100.x * 1597334677u) ^ (_e5100.y * 3812015801u)) ^ (_e5100.z * 2798796415u)) * 1597334677u);
                let _e5139 = global_24.member_6[0u];
                let _e5151 = global_24.member_5;
                let _e5159 = (_e4476 / vec2(max(_e4477, 0.0001f)));
                let _e5160 = (_e5159 * 6f);
                let _e5165 = vec3<f32>(_e5160.x, _e5160.y, ((_e4477 * 2.2f) + 1.7f));
                let _e5166 = floor(_e5165);
                let _e5167 = (_e5165 - _e5166);
                let _e5171 = ((_e5167 * _e5167) * (vec3<f32>(3f, 3f, 3f) - (_e5167 * 2f)));
                let _e5173 = bitcast<vec3<u32>>(vec3<i32>(_e5166));
                let _e5182 = ((((_e5173.x * 1597334677u) ^ (_e5173.y * 3812015801u)) ^ (_e5173.z * 2798796415u)) * 1597334677u);
                let _e5191 = bitcast<vec3<u32>>(vec3<i32>((_e5166 + vec3<f32>(1f, 0f, 0f))));
                let _e5200 = ((((_e5191.x * 1597334677u) ^ (_e5191.y * 3812015801u)) ^ (_e5191.z * 2798796415u)) * 1597334677u);
                let _e5211 = bitcast<vec3<u32>>(vec3<i32>((_e5166 + vec3<f32>(0f, 1f, 0f))));
                let _e5220 = ((((_e5211.x * 1597334677u) ^ (_e5211.y * 3812015801u)) ^ (_e5211.z * 2798796415u)) * 1597334677u);
                let _e5229 = bitcast<vec3<u32>>(vec3<i32>((_e5166 + vec3<f32>(1f, 1f, 0f))));
                let _e5238 = ((((_e5229.x * 1597334677u) ^ (_e5229.y * 3812015801u)) ^ (_e5229.z * 2798796415u)) * 1597334677u);
                let _e5250 = bitcast<vec3<u32>>(vec3<i32>((_e5166 + vec3<f32>(0f, 0f, 1f))));
                let _e5259 = ((((_e5250.x * 1597334677u) ^ (_e5250.y * 3812015801u)) ^ (_e5250.z * 2798796415u)) * 1597334677u);
                let _e5268 = bitcast<vec3<u32>>(vec3<i32>((_e5166 + vec3<f32>(1f, 0f, 1f))));
                let _e5277 = ((((_e5268.x * 1597334677u) ^ (_e5268.y * 3812015801u)) ^ (_e5268.z * 2798796415u)) * 1597334677u);
                let _e5287 = bitcast<vec3<u32>>(vec3<i32>((_e5166 + vec3<f32>(0f, 1f, 1f))));
                let _e5296 = ((((_e5287.x * 1597334677u) ^ (_e5287.y * 3812015801u)) ^ (_e5287.z * 2798796415u)) * 1597334677u);
                let _e5305 = bitcast<vec3<u32>>(vec3<i32>((_e5166 + vec3<f32>(1f, 1f, 1f))));
                let _e5314 = ((((_e5305.x * 1597334677u) ^ (_e5305.y * 3812015801u)) ^ (_e5305.z * 2798796415u)) * 1597334677u);
                let _e5325 = (_e5159 * 15f);
                let _e5330 = vec3<f32>(_e5325.x, _e5325.y, ((_e4477 * 5f) + 9.3f));
                let _e5331 = floor(_e5330);
                let _e5332 = (_e5330 - _e5331);
                let _e5336 = ((_e5332 * _e5332) * (vec3<f32>(3f, 3f, 3f) - (_e5332 * 2f)));
                let _e5338 = bitcast<vec3<u32>>(vec3<i32>(_e5331));
                let _e5347 = ((((_e5338.x * 1597334677u) ^ (_e5338.y * 3812015801u)) ^ (_e5338.z * 2798796415u)) * 1597334677u);
                let _e5356 = bitcast<vec3<u32>>(vec3<i32>((_e5331 + vec3<f32>(1f, 0f, 0f))));
                let _e5365 = ((((_e5356.x * 1597334677u) ^ (_e5356.y * 3812015801u)) ^ (_e5356.z * 2798796415u)) * 1597334677u);
                let _e5376 = bitcast<vec3<u32>>(vec3<i32>((_e5331 + vec3<f32>(0f, 1f, 0f))));
                let _e5385 = ((((_e5376.x * 1597334677u) ^ (_e5376.y * 3812015801u)) ^ (_e5376.z * 2798796415u)) * 1597334677u);
                let _e5394 = bitcast<vec3<u32>>(vec3<i32>((_e5331 + vec3<f32>(1f, 1f, 0f))));
                let _e5403 = ((((_e5394.x * 1597334677u) ^ (_e5394.y * 3812015801u)) ^ (_e5394.z * 2798796415u)) * 1597334677u);
                let _e5415 = bitcast<vec3<u32>>(vec3<i32>((_e5331 + vec3<f32>(0f, 0f, 1f))));
                let _e5424 = ((((_e5415.x * 1597334677u) ^ (_e5415.y * 3812015801u)) ^ (_e5415.z * 2798796415u)) * 1597334677u);
                let _e5433 = bitcast<vec3<u32>>(vec3<i32>((_e5331 + vec3<f32>(1f, 0f, 1f))));
                let _e5442 = ((((_e5433.x * 1597334677u) ^ (_e5433.y * 3812015801u)) ^ (_e5433.z * 2798796415u)) * 1597334677u);
                let _e5452 = bitcast<vec3<u32>>(vec3<i32>((_e5331 + vec3<f32>(0f, 1f, 1f))));
                let _e5461 = ((((_e5452.x * 1597334677u) ^ (_e5452.y * 3812015801u)) ^ (_e5452.z * 2798796415u)) * 1597334677u);
                let _e5470 = bitcast<vec3<u32>>(vec3<i32>((_e5331 + vec3<f32>(1f, 1f, 1f))));
                let _e5479 = ((((_e5470.x * 1597334677u) ^ (_e5470.y * 3812015801u)) ^ (_e5470.z * 2798796415u)) * 1597334677u);
                let _e5509 = global_24.member_6[1u];
                phi_41969_ = _e4611;
                phi_41967_ = (1f - _e4611);
                phi_41963_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e4614 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e4644 ^ (_e4644 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4662 ^ (_e4662 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4633.x), mix((f32(((_e4682 ^ (_e4682 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4700 ^ (_e4700 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4633.x), _e4633.y), mix(mix((f32(((_e4721 ^ (_e4721 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4739 ^ (_e4739 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4633.x), mix((f32(((_e4758 ^ (_e4758 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4776 ^ (_e4776 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4633.x), _e4633.y), _e4633.z) * 0.65f) + (mix(mix(mix((f32(((_e4810 ^ (_e4810 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4828 ^ (_e4828 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4799.x), mix((f32(((_e4848 ^ (_e4848 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4866 ^ (_e4866 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4799.x), _e4799.y), mix(mix((f32(((_e4887 ^ (_e4887 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4905 ^ (_e4905 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4799.x), mix((f32(((_e4924 ^ (_e4924 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4942 ^ (_e4942 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4799.x), _e4799.y), _e4799.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e4977 ^ (_e4977 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4995 ^ (_e4995 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4966.x), mix((f32(((_e5015 ^ (_e5015 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5033 ^ (_e5033 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4966.x), _e4966.y), mix(mix((f32(((_e5054 ^ (_e5054 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5072 ^ (_e5072 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4966.x), mix((f32(((_e5091 ^ (_e5091 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5109 ^ (_e5109 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4966.x), _e4966.y), _e4966.z)))), ((_e4614 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e4615 - (_e4483 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e5139 * 0.85f) * smoothstep(0.72f, 1f, _e4615)))), vec3(smoothstep((_e4483 - 0.025f), (_e4483 + 0.025f), _e4615))), (mix((_e5151.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e4477)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e5182 ^ (_e5182 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5200 ^ (_e5200 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5171.x), mix((f32(((_e5220 ^ (_e5220 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5238 ^ (_e5238 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5171.x), _e5171.y), mix(mix((f32(((_e5259 ^ (_e5259 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5277 ^ (_e5277 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5171.x), mix((f32(((_e5296 ^ (_e5296 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5314 ^ (_e5314 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5171.x), _e5171.y), _e5171.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e5347 ^ (_e5347 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5365 ^ (_e5365 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5336.x), mix((f32(((_e5385 ^ (_e5385 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5403 ^ (_e5403 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5336.x), _e5336.y), mix(mix((f32(((_e5424 ^ (_e5424 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5442 ^ (_e5442 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5336.x), mix((f32(((_e5461 ^ (_e5461 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5479 ^ (_e5479 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5336.x), _e5336.y), _e5336.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e4477))) * smoothstep((_e4480 + 0.08f), 0.95f, _e4477)) * _e5509) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e5139))), vec3(_e4611));
            } else {
                let _e5522 = global_24.member_5;
                let _e5530 = (_e4476 / vec2(max(_e4477, 0.0001f)));
                let _e5531 = (_e5530 * 6f);
                let _e5536 = vec3<f32>(_e5531.x, _e5531.y, ((_e4477 * 2.2f) + 1.7f));
                let _e5537 = floor(_e5536);
                let _e5538 = (_e5536 - _e5537);
                let _e5542 = ((_e5538 * _e5538) * (vec3<f32>(3f, 3f, 3f) - (_e5538 * 2f)));
                let _e5544 = bitcast<vec3<u32>>(vec3<i32>(_e5537));
                let _e5553 = ((((_e5544.x * 1597334677u) ^ (_e5544.y * 3812015801u)) ^ (_e5544.z * 2798796415u)) * 1597334677u);
                let _e5562 = bitcast<vec3<u32>>(vec3<i32>((_e5537 + vec3<f32>(1f, 0f, 0f))));
                let _e5571 = ((((_e5562.x * 1597334677u) ^ (_e5562.y * 3812015801u)) ^ (_e5562.z * 2798796415u)) * 1597334677u);
                let _e5582 = bitcast<vec3<u32>>(vec3<i32>((_e5537 + vec3<f32>(0f, 1f, 0f))));
                let _e5591 = ((((_e5582.x * 1597334677u) ^ (_e5582.y * 3812015801u)) ^ (_e5582.z * 2798796415u)) * 1597334677u);
                let _e5600 = bitcast<vec3<u32>>(vec3<i32>((_e5537 + vec3<f32>(1f, 1f, 0f))));
                let _e5609 = ((((_e5600.x * 1597334677u) ^ (_e5600.y * 3812015801u)) ^ (_e5600.z * 2798796415u)) * 1597334677u);
                let _e5621 = bitcast<vec3<u32>>(vec3<i32>((_e5537 + vec3<f32>(0f, 0f, 1f))));
                let _e5630 = ((((_e5621.x * 1597334677u) ^ (_e5621.y * 3812015801u)) ^ (_e5621.z * 2798796415u)) * 1597334677u);
                let _e5639 = bitcast<vec3<u32>>(vec3<i32>((_e5537 + vec3<f32>(1f, 0f, 1f))));
                let _e5648 = ((((_e5639.x * 1597334677u) ^ (_e5639.y * 3812015801u)) ^ (_e5639.z * 2798796415u)) * 1597334677u);
                let _e5658 = bitcast<vec3<u32>>(vec3<i32>((_e5537 + vec3<f32>(0f, 1f, 1f))));
                let _e5667 = ((((_e5658.x * 1597334677u) ^ (_e5658.y * 3812015801u)) ^ (_e5658.z * 2798796415u)) * 1597334677u);
                let _e5676 = bitcast<vec3<u32>>(vec3<i32>((_e5537 + vec3<f32>(1f, 1f, 1f))));
                let _e5685 = ((((_e5676.x * 1597334677u) ^ (_e5676.y * 3812015801u)) ^ (_e5676.z * 2798796415u)) * 1597334677u);
                let _e5696 = (_e5530 * 15f);
                let _e5701 = vec3<f32>(_e5696.x, _e5696.y, ((_e4477 * 5f) + 9.3f));
                let _e5702 = floor(_e5701);
                let _e5703 = (_e5701 - _e5702);
                let _e5707 = ((_e5703 * _e5703) * (vec3<f32>(3f, 3f, 3f) - (_e5703 * 2f)));
                let _e5709 = bitcast<vec3<u32>>(vec3<i32>(_e5702));
                let _e5718 = ((((_e5709.x * 1597334677u) ^ (_e5709.y * 3812015801u)) ^ (_e5709.z * 2798796415u)) * 1597334677u);
                let _e5727 = bitcast<vec3<u32>>(vec3<i32>((_e5702 + vec3<f32>(1f, 0f, 0f))));
                let _e5736 = ((((_e5727.x * 1597334677u) ^ (_e5727.y * 3812015801u)) ^ (_e5727.z * 2798796415u)) * 1597334677u);
                let _e5747 = bitcast<vec3<u32>>(vec3<i32>((_e5702 + vec3<f32>(0f, 1f, 0f))));
                let _e5756 = ((((_e5747.x * 1597334677u) ^ (_e5747.y * 3812015801u)) ^ (_e5747.z * 2798796415u)) * 1597334677u);
                let _e5765 = bitcast<vec3<u32>>(vec3<i32>((_e5702 + vec3<f32>(1f, 1f, 0f))));
                let _e5774 = ((((_e5765.x * 1597334677u) ^ (_e5765.y * 3812015801u)) ^ (_e5765.z * 2798796415u)) * 1597334677u);
                let _e5786 = bitcast<vec3<u32>>(vec3<i32>((_e5702 + vec3<f32>(0f, 0f, 1f))));
                let _e5795 = ((((_e5786.x * 1597334677u) ^ (_e5786.y * 3812015801u)) ^ (_e5786.z * 2798796415u)) * 1597334677u);
                let _e5804 = bitcast<vec3<u32>>(vec3<i32>((_e5702 + vec3<f32>(1f, 0f, 1f))));
                let _e5813 = ((((_e5804.x * 1597334677u) ^ (_e5804.y * 3812015801u)) ^ (_e5804.z * 2798796415u)) * 1597334677u);
                let _e5823 = bitcast<vec3<u32>>(vec3<i32>((_e5702 + vec3<f32>(0f, 1f, 1f))));
                let _e5832 = ((((_e5823.x * 1597334677u) ^ (_e5823.y * 3812015801u)) ^ (_e5823.z * 2798796415u)) * 1597334677u);
                let _e5841 = bitcast<vec3<u32>>(vec3<i32>((_e5702 + vec3<f32>(1f, 1f, 1f))));
                let _e5850 = ((((_e5841.x * 1597334677u) ^ (_e5841.y * 3812015801u)) ^ (_e5841.z * 2798796415u)) * 1597334677u);
                let _e5880 = global_24.member_6[1u];
                let _e5888 = global_24.member_6[0u];
                phi_41969_ = 1f;
                phi_41967_ = 0f;
                phi_41963_ = (mix((_e5522.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e4477)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e5553 ^ (_e5553 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5571 ^ (_e5571 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5542.x), mix((f32(((_e5591 ^ (_e5591 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5609 ^ (_e5609 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5542.x), _e5542.y), mix(mix((f32(((_e5630 ^ (_e5630 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5648 ^ (_e5648 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5542.x), mix((f32(((_e5667 ^ (_e5667 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5685 ^ (_e5685 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5542.x), _e5542.y), _e5542.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e5718 ^ (_e5718 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5736 ^ (_e5736 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5707.x), mix((f32(((_e5756 ^ (_e5756 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5774 ^ (_e5774 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5707.x), _e5707.y), mix(mix((f32(((_e5795 ^ (_e5795 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5813 ^ (_e5813 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5707.x), mix((f32(((_e5832 ^ (_e5832 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5850 ^ (_e5850 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5707.x), _e5707.y), _e5707.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e4477))) * smoothstep((_e4480 + 0.08f), 0.95f, _e4477)) * _e5880) * 1.4f), 0f, 0.8f))) * (1f - ((_e5888 * 0.35f) * (1f - smoothstep(_e4480, (_e4480 + 0.07f), _e4477)))));
            }
            let _e5897 = phi_41969_;
            let _e5899 = phi_41967_;
            let _e5901 = phi_41963_;
            let _e5918 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e4476.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e4476.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e4476.y))))), 0.2f, _e4484);
            let _e5919 = mix(1f, _e5918, 0.6f);
            let _e5920 = dot(_e1436, _e1425);
            let _e5937 = mix(_e1436, _e4569, vec3(_e5899));
            let _e5939 = reflect(-(_e1431), _e1436);
            let _e5942 = global.member_29[0u];
            let _e5943 = (_e5942 > 0.5f);
            if _e5943 {
                let _e5945 = global.member_29;
                let _e5952 = ((_e5945.z * _e5937.x) - (_e5945.w * _e5937.z));
                let _e5956 = ((_e5945.w * _e5937.x) + (_e5945.z * _e5937.z));
                let _e5960 = (1.092548f * _e5952);
                local_36 = array<f32, 9>(0.282095f, (0.488603f * _e5937.y), (0.488603f * _e5956), (0.488603f * _e5952), (_e5960 * _e5937.y), ((1.092548f * _e5937.y) * _e5956), (0.315392f * (((3f * _e5956) * _e5956) - 1f)), (_e5960 * _e5956), (0.546274f * ((_e5952 * _e5952) - (_e5937.y * _e5937.y))));
                phi_41972_ = vec3<f32>(0f, 0f, 0f);
                phi_41971_ = 0i;
                loop {
                    let _e5975 = phi_41972_;
                    let _e5977 = phi_41971_;
                    local_89 = _e5975;
                    if (_e5977 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5981 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e5977, 0i)), 0i);
                        let _e5984 = local_36[_e5977];
                        phi_41972_ = (_e5975 + (_e5981.xyz * _e5984));
                        phi_41971_ = (_e5977 + 1i);
                    }
                }
                let _e5989 = local_89;
                let _e5993 = global.member_29[1u];
                let _e6011 = vec2<f32>(((atan2(((_e5945.z * _e5939.x) - (_e5945.w * _e5939.z)), -(((_e5945.w * _e5939.x) + (_e5945.z * _e5939.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5939.y, -1f, 1f)) * 0.31830987f));
                let _e6013 = ((_e6011 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e6014 = floor(_e6013);
                let _e6015 = (_e6013 - _e6014);
                let _e6017 = i32(_e6014.x);
                let _e6019 = i32(_e6014.y);
                phi_41973_ = _e6017;
                if (_e6017 < 0i) {
                    phi_41973_ = (_e6017 + 512i);
                }
                let _e6023 = phi_41973_;
                phi_41974_ = _e6023;
                if (_e6023 >= 512i) {
                    phi_41974_ = (_e6023 - 512i);
                }
                let _e6027 = phi_41974_;
                let _e6028 = (_e6027 + 1i);
                let _e6030 = select(_e6028, 0i, (_e6028 == 512i));
                let _e6032 = min((_e6019 + 1i), 255i);
                let _e6033 = max(_e6019, 0i);
                let _e6035 = textureLoad(global_6, vec2<i32>(_e6027, _e6033), 0i);
                let _e6038 = textureLoad(global_6, vec2<i32>(_e6030, _e6033), 0i);
                let _e6041 = textureLoad(global_6, vec2<i32>(_e6027, _e6032), 0i);
                let _e6044 = textureLoad(global_6, vec2<i32>(_e6030, _e6032), 0i);
                let _e6047 = vec3(_e6015.x);
                let _e6054 = ((_e6011 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e6055 = floor(_e6054);
                let _e6056 = (_e6054 - _e6055);
                let _e6058 = i32(_e6055.x);
                let _e6060 = i32(_e6055.y);
                phi_41980_ = _e6058;
                if (_e6058 < 0i) {
                    phi_41980_ = (_e6058 + 256i);
                }
                let _e6064 = phi_41980_;
                phi_41981_ = _e6064;
                if (_e6064 >= 256i) {
                    phi_41981_ = (_e6064 - 256i);
                }
                let _e6068 = phi_41981_;
                let _e6069 = (_e6068 + 1i);
                let _e6071 = select(_e6069, 0i, (_e6069 == 256i));
                let _e6073 = min((_e6060 + 1i), 127i);
                let _e6074 = max(_e6060, 0i);
                let _e6077 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e6068, _e6074)), 0i);
                let _e6081 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e6071, _e6074)), 0i);
                let _e6085 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e6068, _e6073)), 0i);
                let _e6089 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e6071, _e6073)), 0i);
                let _e6092 = vec3(_e6056.x);
                phi_41997_ = (mix(mix(mix(_e6035.xyz, _e6038.xyz, _e6047), mix(_e6041.xyz, _e6044.xyz, _e6047), vec3(_e6015.y)), mix(mix(_e6077.xyz, _e6081.xyz, _e6092), mix(_e6085.xyz, _e6089.xyz, _e6092), vec3(_e6056.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e5993);
                phi_41987_ = (max(_e5989, vec3<f32>(0f, 0f, 0f)) * _e5993);
            } else {
                let _e6101 = global.member_9;
                let _e6102 = _e6101.xyz;
                let _e6104 = global.member_8;
                let _e6105 = _e6104.xyz;
                let _e6113 = global.member_8[3u];
                let _e6114 = (mix(_e6102, _e6105, vec3(((_e5937.y * 0.5f) + 0.5f))) * _e6113);
                phi_41997_ = mix((mix(_e6102, _e6105, vec3(((_e5939.y * 0.5f) + 0.5f))) * _e6113), _e6114, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_41987_ = _e6114;
            }
            let _e6123 = phi_41997_;
            let _e6125 = phi_41987_;
            let _e6128 = global.member_34[1u];
            phi_42088_ = _e6125;
            if (_e6128 > 0.5f) {
                let _e6133 = global.member_34[0u];
                phi_41995_ = _e6125;
                phi_41994_ = 0i;
                loop {
                    let _e6136 = phi_41995_;
                    let _e6138 = phi_41994_;
                    local_146 = _e6136;
                    if (_e6138 < i32(_e6128)) {
                        let _e6141 = (8i * (i32(_e6133) + _e6138));
                        let _e6145 = global_5.member[(_e6141 + 3i)];
                        let _e6146 = bitcast<vec4<f32>>(_e6145);
                        let _e6149 = global_5.member[_e6141];
                        let _e6150 = bitcast<vec4<f32>>(_e6149);
                        let _e6154 = global_5.member[(_e6141 + 1i)];
                        let _e6155 = bitcast<vec4<f32>>(_e6154);
                        let _e6159 = global_5.member[(_e6141 + 2i)];
                        let _e6160 = bitcast<vec4<f32>>(_e6159);
                        let _e6161 = _e6150.xyz;
                        let _e6165 = _e6155.xyz;
                        let _e6169 = _e6160.xyz;
                        let _e6173 = vec3<f32>((dot(_e6161, _e1429) + _e6150.w), (dot(_e6165, _e1429) + _e6155.w), (dot(_e6169, _e1429) + _e6160.w));
                        let _e6174 = _e6146.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6178 = (_e6174 - abs(_e6173));
                                let _e6183 = min(_e6178.x, min(_e6178.y, _e6178.z));
                                if (_e6183 <= 0f) {
                                    phi_42279_ = 0f;
                                    break;
                                }
                                if (_e6146.w <= 0f) {
                                    phi_42279_ = 1f;
                                    break;
                                }
                                let _e6187 = min((_e6183 / _e6146.w), 1f);
                                phi_42279_ = ((_e6187 * _e6187) * (3f - (2f * _e6187)));
                                break;
                            }
                        }
                        let _e6193 = phi_42279_;
                        if (_e6193 <= 0f) {
                            phi_43545_ = _e6136;
                            continue;
                        }
                        let _e6198 = global_5.member[(_e6141 + 4i)];
                        let _e6200 = bitcast<vec4<f32>>(_e6198).xyz;
                        let _e6204 = global_5.member[(_e6141 + 5i)];
                        let _e6205 = bitcast<vec4<f32>>(_e6204);
                        let _e6210 = global_5.member[(_e6141 + 6i)][0u];
                        let _e6211 = bitcast<i32>(_e6210);
                        let _e6212 = dot(_e6161, _e5937);
                        let _e6213 = dot(_e6165, _e5937);
                        let _e6214 = dot(_e6169, _e5937);
                        let _e6215 = vec3<f32>(_e6212, _e6213, _e6214);
                        let _e6221 = ((_e1429 + (_e5937 * _e6205.x)) + (_e1431 * _e6205.y));
                        let _e6236 = clamp(((((vec3<f32>((dot(_e6161, _e6221) + _e6150.w), (dot(_e6165, _e6221) + _e6155.w), (dot(_e6169, _e6221) + _e6160.w)) + _e6174) / max((_e6174 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e6200) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e6200 - vec3<f32>(1f, 1f, 1f)));
                        let _e6237 = vec3<i32>(_e6200);
                        let _e6241 = min(vec3<i32>(_e6236), max((_e6237 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e6243 = (_e6236 - vec3<f32>(_e6241));
                        let _e6244 = (0.488603f * _e6213);
                        let _e6245 = (0.488603f * _e6214);
                        let _e6246 = (0.488603f * _e6212);
                        let _e6247 = (1.092548f * _e6212);
                        let _e6248 = (_e6247 * _e6213);
                        let _e6250 = ((1.092548f * _e6213) * _e6214);
                        let _e6254 = (0.315392f * (((3f * _e6214) * _e6214) - 1f));
                        let _e6255 = (_e6247 * _e6214);
                        let _e6259 = (0.546274f * ((_e6212 * _e6212) - (_e6213 * _e6213)));
                        let _e6260 = (_e6237 - vec3<i32>(1i, 1i, 1i));
                        let _e6261 = min(_e6241, _e6260);
                        let _e6272 = (_e6211 + ((_e6261.x + (_e6237.x * (_e6261.y + (_e6237.y * _e6261.z)))) * 4i));
                        let _e6273 = (vec3<f32>(1f, 1f, 1f) - _e6243);
                        let _e6280 = ((((((vec3<f32>(_e6261) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6200) * _e6174) * 2f) - _e6174) - _e6173);
                        let _e6286 = (dot((_e6280 * inverseSqrt(max(dot(_e6280, _e6280), 0.0000000001f))), _e6215) + 1f);
                        let _e6289 = (_e6273.x * _e6273.y);
                        let _e6296 = (_e6272 + 3i);
                        let _e6300 = global_5.member[_e6296][1u];
                        let _e6305 = (((_e6289 * _e6273.z) * ((0.25f * (_e6286 * _e6286)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6300).y > 0.5f)));
                        let _e6308 = global_5.member[_e6272];
                        let _e6312 = global_5.member[(_e6272 + 1i)];
                        let _e6316 = global_5.member[(_e6272 + 2i)];
                        let _e6319 = global_5.member[_e6296];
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
                        let _e6401 = ((((((((((vec3<f32>(_e6321.x, _e6321.y, _e6323.x) * 0.282095f) + (vec3<f32>(_e6323.y, _e6325.x, _e6325.y) * _e6244)) + (vec3<f32>(_e6327.x, _e6327.y, _e6329.x) * _e6245)) + (vec3<f32>(_e6329.y, _e6331.x, _e6331.y) * _e6246)) + (vec3<f32>(_e6333.x, _e6333.y, _e6335.x) * _e6248)) + (vec3<f32>(_e6335.y, _e6337.x, _e6337.y) * _e6250)) + (vec3<f32>(_e6339.x, _e6339.y, _e6341.x) * _e6254)) + (vec3<f32>(_e6341.y, _e6343.x, _e6343.y) * _e6255)) + (vec3<f32>(_e6345.x, _e6345.y, unpack2x16float(_e6319.y).x) * _e6259)) * _e6305);
                        let _e6407 = min((_e6241 + vec3<i32>(1i, 0i, 0i)), _e6260);
                        let _e6416 = (_e6211 + ((_e6407.x + (_e6237.x * (_e6407.y + (_e6237.y * _e6407.z)))) * 4i));
                        let _e6423 = ((((((vec3<f32>(_e6407) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6200) * _e6174) * 2f) - _e6174) - _e6173);
                        let _e6429 = (dot((_e6423 * inverseSqrt(max(dot(_e6423, _e6423), 0.0000000001f))), _e6215) + 1f);
                        let _e6431 = (_e6243.x * _e6273.y);
                        let _e6437 = (_e6416 + 3i);
                        let _e6441 = global_5.member[_e6437][1u];
                        let _e6446 = (((_e6431 * _e6273.z) * ((0.25f * (_e6429 * _e6429)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6441).y > 0.5f)));
                        let _e6449 = global_5.member[_e6416];
                        let _e6453 = global_5.member[(_e6416 + 1i)];
                        let _e6457 = global_5.member[(_e6416 + 2i)];
                        let _e6460 = global_5.member[_e6437];
                        let _e6462 = unpack2x16float(_e6449.x);
                        let _e6464 = unpack2x16float(_e6449.y);
                        let _e6466 = unpack2x16float(_e6449.z);
                        let _e6468 = unpack2x16float(_e6449.w);
                        let _e6470 = unpack2x16float(_e6453.x);
                        let _e6472 = unpack2x16float(_e6453.y);
                        let _e6474 = unpack2x16float(_e6453.z);
                        let _e6476 = unpack2x16float(_e6453.w);
                        let _e6478 = unpack2x16float(_e6457.x);
                        let _e6480 = unpack2x16float(_e6457.y);
                        let _e6482 = unpack2x16float(_e6457.z);
                        let _e6484 = unpack2x16float(_e6457.w);
                        let _e6486 = unpack2x16float(_e6460.x);
                        let _e6542 = ((((((((((vec3<f32>(_e6462.x, _e6462.y, _e6464.x) * 0.282095f) + (vec3<f32>(_e6464.y, _e6466.x, _e6466.y) * _e6244)) + (vec3<f32>(_e6468.x, _e6468.y, _e6470.x) * _e6245)) + (vec3<f32>(_e6470.y, _e6472.x, _e6472.y) * _e6246)) + (vec3<f32>(_e6474.x, _e6474.y, _e6476.x) * _e6248)) + (vec3<f32>(_e6476.y, _e6478.x, _e6478.y) * _e6250)) + (vec3<f32>(_e6480.x, _e6480.y, _e6482.x) * _e6254)) + (vec3<f32>(_e6482.y, _e6484.x, _e6484.y) * _e6255)) + (vec3<f32>(_e6486.x, _e6486.y, unpack2x16float(_e6460.y).x) * _e6259)) * _e6446);
                        let _e6549 = min((_e6241 + vec3<i32>(0i, 1i, 0i)), _e6260);
                        let _e6558 = (_e6211 + ((_e6549.x + (_e6237.x * (_e6549.y + (_e6237.y * _e6549.z)))) * 4i));
                        let _e6565 = ((((((vec3<f32>(_e6549) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6200) * _e6174) * 2f) - _e6174) - _e6173);
                        let _e6571 = (dot((_e6565 * inverseSqrt(max(dot(_e6565, _e6565), 0.0000000001f))), _e6215) + 1f);
                        let _e6573 = (_e6273.x * _e6243.y);
                        let _e6579 = (_e6558 + 3i);
                        let _e6583 = global_5.member[_e6579][1u];
                        let _e6588 = (((_e6573 * _e6273.z) * ((0.25f * (_e6571 * _e6571)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6583).y > 0.5f)));
                        let _e6591 = global_5.member[_e6558];
                        let _e6595 = global_5.member[(_e6558 + 1i)];
                        let _e6599 = global_5.member[(_e6558 + 2i)];
                        let _e6602 = global_5.member[_e6579];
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
                        let _e6684 = ((((((((((vec3<f32>(_e6604.x, _e6604.y, _e6606.x) * 0.282095f) + (vec3<f32>(_e6606.y, _e6608.x, _e6608.y) * _e6244)) + (vec3<f32>(_e6610.x, _e6610.y, _e6612.x) * _e6245)) + (vec3<f32>(_e6612.y, _e6614.x, _e6614.y) * _e6246)) + (vec3<f32>(_e6616.x, _e6616.y, _e6618.x) * _e6248)) + (vec3<f32>(_e6618.y, _e6620.x, _e6620.y) * _e6250)) + (vec3<f32>(_e6622.x, _e6622.y, _e6624.x) * _e6254)) + (vec3<f32>(_e6624.y, _e6626.x, _e6626.y) * _e6255)) + (vec3<f32>(_e6628.x, _e6628.y, unpack2x16float(_e6602.y).x) * _e6259)) * _e6588);
                        let _e6691 = min((_e6241 + vec3<i32>(1i, 1i, 0i)), _e6260);
                        let _e6700 = (_e6211 + ((_e6691.x + (_e6237.x * (_e6691.y + (_e6237.y * _e6691.z)))) * 4i));
                        let _e6707 = ((((((vec3<f32>(_e6691) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6200) * _e6174) * 2f) - _e6174) - _e6173);
                        let _e6713 = (dot((_e6707 * inverseSqrt(max(dot(_e6707, _e6707), 0.0000000001f))), _e6215) + 1f);
                        let _e6714 = (_e6243.x * _e6243.y);
                        let _e6720 = (_e6700 + 3i);
                        let _e6724 = global_5.member[_e6720][1u];
                        let _e6729 = (((_e6714 * _e6273.z) * ((0.25f * (_e6713 * _e6713)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6724).y > 0.5f)));
                        let _e6732 = global_5.member[_e6700];
                        let _e6736 = global_5.member[(_e6700 + 1i)];
                        let _e6740 = global_5.member[(_e6700 + 2i)];
                        let _e6743 = global_5.member[_e6720];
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
                        let _e6825 = ((((((((((vec3<f32>(_e6745.x, _e6745.y, _e6747.x) * 0.282095f) + (vec3<f32>(_e6747.y, _e6749.x, _e6749.y) * _e6244)) + (vec3<f32>(_e6751.x, _e6751.y, _e6753.x) * _e6245)) + (vec3<f32>(_e6753.y, _e6755.x, _e6755.y) * _e6246)) + (vec3<f32>(_e6757.x, _e6757.y, _e6759.x) * _e6248)) + (vec3<f32>(_e6759.y, _e6761.x, _e6761.y) * _e6250)) + (vec3<f32>(_e6763.x, _e6763.y, _e6765.x) * _e6254)) + (vec3<f32>(_e6765.y, _e6767.x, _e6767.y) * _e6255)) + (vec3<f32>(_e6769.x, _e6769.y, unpack2x16float(_e6743.y).x) * _e6259)) * _e6729);
                        let _e6832 = min((_e6241 + vec3<i32>(0i, 0i, 1i)), _e6260);
                        let _e6841 = (_e6211 + ((_e6832.x + (_e6237.x * (_e6832.y + (_e6237.y * _e6832.z)))) * 4i));
                        let _e6848 = ((((((vec3<f32>(_e6832) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6200) * _e6174) * 2f) - _e6174) - _e6173);
                        let _e6854 = (dot((_e6848 * inverseSqrt(max(dot(_e6848, _e6848), 0.0000000001f))), _e6215) + 1f);
                        let _e6861 = (_e6841 + 3i);
                        let _e6865 = global_5.member[_e6861][1u];
                        let _e6870 = (((_e6289 * _e6243.z) * ((0.25f * (_e6854 * _e6854)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6865).y > 0.5f)));
                        let _e6873 = global_5.member[_e6841];
                        let _e6877 = global_5.member[(_e6841 + 1i)];
                        let _e6881 = global_5.member[(_e6841 + 2i)];
                        let _e6884 = global_5.member[_e6861];
                        let _e6886 = unpack2x16float(_e6873.x);
                        let _e6888 = unpack2x16float(_e6873.y);
                        let _e6890 = unpack2x16float(_e6873.z);
                        let _e6892 = unpack2x16float(_e6873.w);
                        let _e6894 = unpack2x16float(_e6877.x);
                        let _e6896 = unpack2x16float(_e6877.y);
                        let _e6898 = unpack2x16float(_e6877.z);
                        let _e6900 = unpack2x16float(_e6877.w);
                        let _e6902 = unpack2x16float(_e6881.x);
                        let _e6904 = unpack2x16float(_e6881.y);
                        let _e6906 = unpack2x16float(_e6881.z);
                        let _e6908 = unpack2x16float(_e6881.w);
                        let _e6910 = unpack2x16float(_e6884.x);
                        let _e6966 = ((((((((((vec3<f32>(_e6886.x, _e6886.y, _e6888.x) * 0.282095f) + (vec3<f32>(_e6888.y, _e6890.x, _e6890.y) * _e6244)) + (vec3<f32>(_e6892.x, _e6892.y, _e6894.x) * _e6245)) + (vec3<f32>(_e6894.y, _e6896.x, _e6896.y) * _e6246)) + (vec3<f32>(_e6898.x, _e6898.y, _e6900.x) * _e6248)) + (vec3<f32>(_e6900.y, _e6902.x, _e6902.y) * _e6250)) + (vec3<f32>(_e6904.x, _e6904.y, _e6906.x) * _e6254)) + (vec3<f32>(_e6906.y, _e6908.x, _e6908.y) * _e6255)) + (vec3<f32>(_e6910.x, _e6910.y, unpack2x16float(_e6884.y).x) * _e6259)) * _e6870);
                        let _e6973 = min((_e6241 + vec3<i32>(1i, 0i, 1i)), _e6260);
                        let _e6982 = (_e6211 + ((_e6973.x + (_e6237.x * (_e6973.y + (_e6237.y * _e6973.z)))) * 4i));
                        let _e6989 = ((((((vec3<f32>(_e6973) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6200) * _e6174) * 2f) - _e6174) - _e6173);
                        let _e6995 = (dot((_e6989 * inverseSqrt(max(dot(_e6989, _e6989), 0.0000000001f))), _e6215) + 1f);
                        let _e7001 = (_e6982 + 3i);
                        let _e7005 = global_5.member[_e7001][1u];
                        let _e7010 = (((_e6431 * _e6243.z) * ((0.25f * (_e6995 * _e6995)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7005).y > 0.5f)));
                        let _e7013 = global_5.member[_e6982];
                        let _e7017 = global_5.member[(_e6982 + 1i)];
                        let _e7021 = global_5.member[(_e6982 + 2i)];
                        let _e7024 = global_5.member[_e7001];
                        let _e7026 = unpack2x16float(_e7013.x);
                        let _e7028 = unpack2x16float(_e7013.y);
                        let _e7030 = unpack2x16float(_e7013.z);
                        let _e7032 = unpack2x16float(_e7013.w);
                        let _e7034 = unpack2x16float(_e7017.x);
                        let _e7036 = unpack2x16float(_e7017.y);
                        let _e7038 = unpack2x16float(_e7017.z);
                        let _e7040 = unpack2x16float(_e7017.w);
                        let _e7042 = unpack2x16float(_e7021.x);
                        let _e7044 = unpack2x16float(_e7021.y);
                        let _e7046 = unpack2x16float(_e7021.z);
                        let _e7048 = unpack2x16float(_e7021.w);
                        let _e7050 = unpack2x16float(_e7024.x);
                        let _e7106 = ((((((((((vec3<f32>(_e7026.x, _e7026.y, _e7028.x) * 0.282095f) + (vec3<f32>(_e7028.y, _e7030.x, _e7030.y) * _e6244)) + (vec3<f32>(_e7032.x, _e7032.y, _e7034.x) * _e6245)) + (vec3<f32>(_e7034.y, _e7036.x, _e7036.y) * _e6246)) + (vec3<f32>(_e7038.x, _e7038.y, _e7040.x) * _e6248)) + (vec3<f32>(_e7040.y, _e7042.x, _e7042.y) * _e6250)) + (vec3<f32>(_e7044.x, _e7044.y, _e7046.x) * _e6254)) + (vec3<f32>(_e7046.y, _e7048.x, _e7048.y) * _e6255)) + (vec3<f32>(_e7050.x, _e7050.y, unpack2x16float(_e7024.y).x) * _e6259)) * _e7010);
                        let _e7113 = min((_e6241 + vec3<i32>(0i, 1i, 1i)), _e6260);
                        let _e7122 = (_e6211 + ((_e7113.x + (_e6237.x * (_e7113.y + (_e6237.y * _e7113.z)))) * 4i));
                        let _e7129 = ((((((vec3<f32>(_e7113) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6200) * _e6174) * 2f) - _e6174) - _e6173);
                        let _e7135 = (dot((_e7129 * inverseSqrt(max(dot(_e7129, _e7129), 0.0000000001f))), _e6215) + 1f);
                        let _e7141 = (_e7122 + 3i);
                        let _e7145 = global_5.member[_e7141][1u];
                        let _e7150 = (((_e6573 * _e6243.z) * ((0.25f * (_e7135 * _e7135)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7145).y > 0.5f)));
                        let _e7153 = global_5.member[_e7122];
                        let _e7157 = global_5.member[(_e7122 + 1i)];
                        let _e7161 = global_5.member[(_e7122 + 2i)];
                        let _e7164 = global_5.member[_e7141];
                        let _e7166 = unpack2x16float(_e7153.x);
                        let _e7168 = unpack2x16float(_e7153.y);
                        let _e7170 = unpack2x16float(_e7153.z);
                        let _e7172 = unpack2x16float(_e7153.w);
                        let _e7174 = unpack2x16float(_e7157.x);
                        let _e7176 = unpack2x16float(_e7157.y);
                        let _e7178 = unpack2x16float(_e7157.z);
                        let _e7180 = unpack2x16float(_e7157.w);
                        let _e7182 = unpack2x16float(_e7161.x);
                        let _e7184 = unpack2x16float(_e7161.y);
                        let _e7186 = unpack2x16float(_e7161.z);
                        let _e7188 = unpack2x16float(_e7161.w);
                        let _e7190 = unpack2x16float(_e7164.x);
                        let _e7246 = ((((((((((vec3<f32>(_e7166.x, _e7166.y, _e7168.x) * 0.282095f) + (vec3<f32>(_e7168.y, _e7170.x, _e7170.y) * _e6244)) + (vec3<f32>(_e7172.x, _e7172.y, _e7174.x) * _e6245)) + (vec3<f32>(_e7174.y, _e7176.x, _e7176.y) * _e6246)) + (vec3<f32>(_e7178.x, _e7178.y, _e7180.x) * _e6248)) + (vec3<f32>(_e7180.y, _e7182.x, _e7182.y) * _e6250)) + (vec3<f32>(_e7184.x, _e7184.y, _e7186.x) * _e6254)) + (vec3<f32>(_e7186.y, _e7188.x, _e7188.y) * _e6255)) + (vec3<f32>(_e7190.x, _e7190.y, unpack2x16float(_e7164.y).x) * _e6259)) * _e7150);
                        let _e7253 = min((_e6241 + vec3<i32>(1i, 1i, 1i)), _e6260);
                        let _e7262 = (_e6211 + ((_e7253.x + (_e6237.x * (_e7253.y + (_e6237.y * _e7253.z)))) * 4i));
                        let _e7269 = ((((((vec3<f32>(_e7253) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6200) * _e6174) * 2f) - _e6174) - _e6173);
                        let _e7275 = (dot((_e7269 * inverseSqrt(max(dot(_e7269, _e7269), 0.0000000001f))), _e6215) + 1f);
                        let _e7281 = (_e7262 + 3i);
                        let _e7285 = global_5.member[_e7281][1u];
                        let _e7290 = (((_e6714 * _e6243.z) * ((0.25f * (_e7275 * _e7275)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7285).y > 0.5f)));
                        let _e7293 = global_5.member[_e7262];
                        let _e7297 = global_5.member[(_e7262 + 1i)];
                        let _e7301 = global_5.member[(_e7262 + 2i)];
                        let _e7304 = global_5.member[_e7281];
                        let _e7306 = unpack2x16float(_e7293.x);
                        let _e7308 = unpack2x16float(_e7293.y);
                        let _e7310 = unpack2x16float(_e7293.z);
                        let _e7312 = unpack2x16float(_e7293.w);
                        let _e7314 = unpack2x16float(_e7297.x);
                        let _e7316 = unpack2x16float(_e7297.y);
                        let _e7318 = unpack2x16float(_e7297.z);
                        let _e7320 = unpack2x16float(_e7297.w);
                        let _e7322 = unpack2x16float(_e7301.x);
                        let _e7324 = unpack2x16float(_e7301.y);
                        let _e7326 = unpack2x16float(_e7301.z);
                        let _e7328 = unpack2x16float(_e7301.w);
                        let _e7330 = unpack2x16float(_e7304.x);
                        let _e7386 = ((((((((((vec3<f32>(_e7306.x, _e7306.y, _e7308.x) * 0.282095f) + (vec3<f32>(_e7308.y, _e7310.x, _e7310.y) * _e6244)) + (vec3<f32>(_e7312.x, _e7312.y, _e7314.x) * _e6245)) + (vec3<f32>(_e7314.y, _e7316.x, _e7316.y) * _e6246)) + (vec3<f32>(_e7318.x, _e7318.y, _e7320.x) * _e6248)) + (vec3<f32>(_e7320.y, _e7322.x, _e7322.y) * _e6250)) + (vec3<f32>(_e7324.x, _e7324.y, _e7326.x) * _e6254)) + (vec3<f32>(_e7326.y, _e7328.x, _e7328.y) * _e6255)) + (vec3<f32>(_e7330.x, _e7330.y, unpack2x16float(_e7304.y).x) * _e6259)) * _e7290);
                        let _e7391 = (((((((vec4<f32>(_e6401.x, _e6401.y, _e6401.z, _e6305) + vec4<f32>(_e6542.x, _e6542.y, _e6542.z, _e6446)) + vec4<f32>(_e6684.x, _e6684.y, _e6684.z, _e6588)) + vec4<f32>(_e6825.x, _e6825.y, _e6825.z, _e6729)) + vec4<f32>(_e6966.x, _e6966.y, _e6966.z, _e6870)) + vec4<f32>(_e7106.x, _e7106.y, _e7106.z, _e7010)) + vec4<f32>(_e7246.x, _e7246.y, _e7246.z, _e7150)) + vec4<f32>(_e7386.x, _e7386.y, _e7386.z, _e7290));
                        phi_43546_ = _e6136;
                        if (_e7391.w > 0.00001f) {
                            phi_43546_ = mix(_e6136, ((max(_e7391.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e7391.w)) * _e6205.z), vec3(_e6193));
                        }
                        let _e7403 = phi_43546_;
                        phi_43545_ = _e7403;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7405 = phi_43545_;
                        phi_41995_ = _e7405;
                        phi_41994_ = (_e6138 + 1i);
                    }
                }
                let _e15202 = local_146;
                phi_42088_ = _e15202;
            }
            let _e7408 = phi_42088_;
            let _e7411 = global.member_34[0u];
            phi_42109_ = _e6123;
            if (_e7411 > 0.5f) {
                phi_42066_ = vec3<f32>(0f, 0f, 0f);
                phi_42000_ = 0f;
                phi_41999_ = 0i;
                loop {
                    let _e7415 = phi_42066_;
                    let _e7417 = phi_42000_;
                    let _e7419 = phi_41999_;
                    local_90 = _e7417;
                    local_91 = _e7415;
                    if (_e7419 < i32(_e7411)) {
                        if (_e7417 > 0.999f) {
                            break;
                        }
                        let _e7422 = (_e7419 * 8i);
                        let _e7425 = global_5.member[_e7422];
                        let _e7426 = bitcast<vec4<f32>>(_e7425);
                        let _e7430 = global_5.member[(_e7422 + 1i)];
                        let _e7431 = bitcast<vec4<f32>>(_e7430);
                        let _e7435 = global_5.member[(_e7422 + 2i)];
                        let _e7436 = bitcast<vec4<f32>>(_e7435);
                        let _e7437 = _e7426.xyz;
                        let _e7441 = _e7431.xyz;
                        let _e7445 = _e7436.xyz;
                        let _e7449 = vec3<f32>((dot(_e7437, _e1429) + _e7426.w), (dot(_e7441, _e1429) + _e7431.w), (dot(_e7445, _e1429) + _e7436.w));
                        let _e7453 = global_5.member[(_e7422 + 3i)];
                        let _e7454 = bitcast<vec4<f32>>(_e7453);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7459 = (_e7454.xyz - abs(_e7449));
                                let _e7464 = min(_e7459.x, min(_e7459.y, _e7459.z));
                                if (_e7464 <= 0f) {
                                    phi_42001_ = 0f;
                                    break;
                                }
                                if (_e7454.w <= 0f) {
                                    phi_42001_ = 1f;
                                    break;
                                }
                                let _e7468 = min((_e7464 / _e7454.w), 1f);
                                phi_42001_ = ((_e7468 * _e7468) * (3f - (2f * _e7468)));
                                break;
                            }
                        }
                        let _e7474 = phi_42001_;
                        if (_e7474 <= 0f) {
                            phi_43551_ = _e7415;
                            phi_43550_ = _e7417;
                            continue;
                        }
                        let _e7479 = global_5.member[(_e7422 + 4i)];
                        let _e7480 = bitcast<vec4<f32>>(_e7479);
                        let _e7484 = global_5.member[(_e7422 + 5i)];
                        let _e7485 = bitcast<vec4<f32>>(_e7484);
                        let _e7489 = vec3<f32>(dot(_e7437, _e5939), dot(_e7441, _e5939), dot(_e7445, _e5939));
                        if (_e7480.w > 0.5f) {
                            let _e7492 = _e7480.xyz;
                            let _e7494 = -(_e7492);
                            let _e7495 = clamp(_e7449, _e7494, _e7492);
                            let _e7499 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7489));
                            let _e7503 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7494, _e7492, step(vec3<f32>(0f, 0f, 0f), _e7489)) - _e7495) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7489, _e7499)), _e7499);
                            let _e7512 = ((_e7495 + (_e7489 * max(min(_e7503.x, min(_e7503.y, _e7503.z)), 0f))) - _e7485.xyz);
                            if (dot(_e7512, _e7512) > 0.000000000001f) {
                                phi_42002_ = normalize(_e7512);
                            } else {
                                phi_42002_ = _e7489;
                            }
                            let _e7517 = phi_42002_;
                            phi_42003_ = _e7517;
                        } else {
                            phi_42003_ = _e7489;
                        }
                        let _e7519 = phi_42003_;
                        let _e7524 = global_5.member[(_e7422 + 6i)][0u];
                        let _e7525 = bitcast<i32>(_e7524);
                        let _e7536 = vec2<f32>(((atan2(_e7519.x, -(_e7519.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7519.y, -1f, 1f)) * 0.31830987f));
                        let _e7538 = ((_e7536 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7539 = floor(_e7538);
                        let _e7540 = (_e7538 - _e7539);
                        let _e7542 = i32(_e7539.x);
                        let _e7544 = i32(_e7539.y);
                        phi_42004_ = _e7542;
                        if (_e7542 < 0i) {
                            phi_42004_ = (_e7542 + 256i);
                        }
                        let _e7548 = phi_42004_;
                        phi_42005_ = _e7548;
                        if (_e7548 >= 256i) {
                            phi_42005_ = (_e7548 - 256i);
                        }
                        let _e7552 = phi_42005_;
                        let _e7553 = (_e7552 + 1i);
                        let _e7555 = select(_e7553, 0i, (_e7553 == 256i));
                        let _e7560 = (_e7525 + (max(_e7544, 0i) * 256i));
                        let _e7561 = (_e7560 + _e7552);
                        let _e7566 = global_5.member[(_e7561 >> bitcast<u32>(1i))];
                        if ((_e7561 & 1i) == 0i) {
                            phi_42011_ = _e7566.xy;
                        } else {
                            phi_42011_ = _e7566.zw;
                        }
                        let _e7572 = phi_42011_;
                        let _e7574 = unpack2x16float(_e7572.x);
                        let _e7581 = (_e7560 + _e7555);
                        let _e7586 = global_5.member[(_e7581 >> bitcast<u32>(1i))];
                        if ((_e7581 & 1i) == 0i) {
                            phi_42013_ = _e7586.xy;
                        } else {
                            phi_42013_ = _e7586.zw;
                        }
                        let _e7592 = phi_42013_;
                        let _e7594 = unpack2x16float(_e7592.x);
                        let _e7602 = (_e7525 + (min((_e7544 + 1i), 127i) * 256i));
                        let _e7603 = (_e7602 + _e7552);
                        let _e7608 = global_5.member[(_e7603 >> bitcast<u32>(1i))];
                        if ((_e7603 & 1i) == 0i) {
                            phi_42016_ = _e7608.xy;
                        } else {
                            phi_42016_ = _e7608.zw;
                        }
                        let _e7614 = phi_42016_;
                        let _e7616 = unpack2x16float(_e7614.x);
                        let _e7623 = (_e7602 + _e7555);
                        let _e7628 = global_5.member[(_e7623 >> bitcast<u32>(1i))];
                        if ((_e7623 & 1i) == 0i) {
                            phi_42017_ = _e7628.xy;
                        } else {
                            phi_42017_ = _e7628.zw;
                        }
                        let _e7634 = phi_42017_;
                        let _e7636 = unpack2x16float(_e7634.x);
                        let _e7644 = vec3(_e7540.x);
                        let _e7650 = (_e7525 + 32768i);
                        let _e7652 = ((_e7536 * vec2<f32>(128f, 64f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7653 = floor(_e7652);
                        let _e7654 = (_e7652 - _e7653);
                        let _e7656 = i32(_e7653.x);
                        let _e7658 = i32(_e7653.y);
                        phi_42018_ = _e7656;
                        if (_e7656 < 0i) {
                            phi_42018_ = (_e7656 + 128i);
                        }
                        let _e7662 = phi_42018_;
                        phi_42019_ = _e7662;
                        if (_e7662 >= 128i) {
                            phi_42019_ = (_e7662 - 128i);
                        }
                        let _e7666 = phi_42019_;
                        let _e7667 = (_e7666 + 1i);
                        let _e7669 = select(_e7667, 0i, (_e7667 == 128i));
                        let _e7674 = (_e7650 + (max(_e7658, 0i) * 128i));
                        let _e7675 = (_e7674 + _e7666);
                        let _e7680 = global_5.member[(_e7675 >> bitcast<u32>(1i))];
                        if ((_e7675 & 1i) == 0i) {
                            phi_42025_ = _e7680.xy;
                        } else {
                            phi_42025_ = _e7680.zw;
                        }
                        let _e7686 = phi_42025_;
                        let _e7688 = unpack2x16float(_e7686.x);
                        let _e7695 = (_e7674 + _e7669);
                        let _e7700 = global_5.member[(_e7695 >> bitcast<u32>(1i))];
                        if ((_e7695 & 1i) == 0i) {
                            phi_42027_ = _e7700.xy;
                        } else {
                            phi_42027_ = _e7700.zw;
                        }
                        let _e7706 = phi_42027_;
                        let _e7708 = unpack2x16float(_e7706.x);
                        let _e7716 = (_e7650 + (min((_e7658 + 1i), 63i) * 128i));
                        let _e7717 = (_e7716 + _e7666);
                        let _e7722 = global_5.member[(_e7717 >> bitcast<u32>(1i))];
                        if ((_e7717 & 1i) == 0i) {
                            phi_42030_ = _e7722.xy;
                        } else {
                            phi_42030_ = _e7722.zw;
                        }
                        let _e7728 = phi_42030_;
                        let _e7730 = unpack2x16float(_e7728.x);
                        let _e7737 = (_e7716 + _e7669);
                        let _e7742 = global_5.member[(_e7737 >> bitcast<u32>(1i))];
                        if ((_e7737 & 1i) == 0i) {
                            phi_42031_ = _e7742.xy;
                        } else {
                            phi_42031_ = _e7742.zw;
                        }
                        let _e7748 = phi_42031_;
                        let _e7750 = unpack2x16float(_e7748.x);
                        let _e7758 = vec3(_e7654.x);
                        let _e7768 = (_e7474 * (1f - _e7417));
                        phi_43551_ = (_e7415 + ((mix(mix(mix(vec3<f32>(_e7574.x, _e7574.y, unpack2x16float(_e7572.y).x), vec3<f32>(_e7594.x, _e7594.y, unpack2x16float(_e7592.y).x), _e7644), mix(vec3<f32>(_e7616.x, _e7616.y, unpack2x16float(_e7614.y).x), vec3<f32>(_e7636.x, _e7636.y, unpack2x16float(_e7634.y).x), _e7644), vec3(_e7540.y)), mix(mix(vec3<f32>(_e7688.x, _e7688.y, unpack2x16float(_e7686.y).x), vec3<f32>(_e7708.x, _e7708.y, unpack2x16float(_e7706.y).x), _e7758), mix(vec3<f32>(_e7730.x, _e7730.y, unpack2x16float(_e7728.y).x), vec3<f32>(_e7750.x, _e7750.y, unpack2x16float(_e7748.y).x), _e7758), vec3(_e7654.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e7485.w) * _e7768));
                        phi_43550_ = (_e7417 + _e7768);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7773 = phi_43551_;
                        let _e7775 = phi_43550_;
                        phi_42066_ = _e7773;
                        phi_42000_ = _e7775;
                        phi_41999_ = (_e7419 + 1i);
                    }
                }
                let _e7778 = local_90;
                let _e7782 = local_91;
                phi_42109_ = (_e7782 + (_e6123 * (1f - _e7778)));
            }
            let _e7785 = phi_42109_;
            let _e7788 = ((((vec3(((max(((dot(_e4569, _e1425) * 0.65f) + (_e5920 * 0.35f)), 0f) * _e5899) + (max(((_e5920 + 0.3f) * 0.7692308f), 0f) * _e5897))) * _e2199) * _e2190) * _e5919) + ((_e7408 * _e2286) * _e5918));
            let _e7790 = max(dot(_e1436, _e1431), 0.0001f);
            let _e7791 = clamp(_e5920, 0f, 1f);
            let _e7799 = clamp(dot(_e1436, _e1433), 0f, 1f);
            let _e7802 = (((_e7799 * _e7799) * -0.999976f) + 1f);
            let _e7808 = sqrt((((_e7790 * _e7790) * 0.999976f) + 0.00002401f));
            let _e7824 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1431, _e1433), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e7802) * _e7802) * max(((_e7791 * _e7808) + (_e7790 * sqrt((((_e7791 * _e7791) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e7791) * _e2199) * _e2190) * _e5919);
            let _e7827 = global.member_13[3u];
            phi_42181_ = _e7788;
            phi_42144_ = _e7824;
            if (_e7827 > 0.5f) {
                let _e7830 = global.member_11;
                let _e7835 = global.member_11[3u];
                let _e7837 = global_3;
                let _e7840 = global.member_12;
                let _e7845 = global.member_13;
                let _e7848 = clamp(floor((_e7837.xy * _e7840.xy)), vec2<f32>(0f, 0f), (_e7845.xy - vec2<f32>(1f, 1f)));
                let _e7853 = global.member_12[2u];
                let _e7857 = global.member_12[3u];
                let _e7862 = global.member_13[2u];
                let _e7867 = global.member_13[1u];
                let _e7873 = global.member_13[0u];
                let _e7877 = u32(((((clamp(floor(((log2(max((dot(_e7830.xyz, _e1429) + _e7835), 0.000001f)) * _e7853) + _e7857)), 0f, (_e7862 - 1f)) * _e7867) + _e7848.y) * _e7873) + _e7848.x));
                let _e7884 = global_22.member[(_e7877 >> bitcast<u32>(2i))][(_e7877 & 3u)];
                let _e7885 = (_e7884 & 65535u);
                phi_42182_ = _e7788;
                phi_42145_ = _e7824;
                phi_42141_ = _e7885;
                loop {
                    let _e7889 = phi_42182_;
                    let _e7891 = phi_42145_;
                    let _e7893 = phi_42141_;
                    local_147 = _e7889;
                    local_148 = _e7891;
                    if (_e7893 < (_e7885 + (_e7884 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7896 = (_e7893 / 3u);
                        let _e7903 = global_23.member[(_e7896 >> bitcast<u32>(2i))][(_e7896 & 3u)];
                        let _e7909 = ((_e7903 >> bitcast<u32>(((_e7893 - (_e7896 * 3u)) * 10u))) & 1023u);
                        let _e7912 = global_18.member[_e7909];
                        let _e7914 = (_e7912.xyz - _e1429);
                        let _e7915 = dot(_e7914, _e7914);
                        let _e7917 = (_e7915 * _e7912.w);
                        let _e7920 = clamp((1f - (_e7917 * _e7917)), 0f, 1f);
                        let _e7923 = (_e7914 * inverseSqrt(max(_e7915, 0.00000001f)));
                        let _e7926 = global_20.member[_e7909];
                        let _e7929 = global_21.member[_e7909];
                        let _e7937 = clamp(((dot(-(_e7923), _e7929.xyz) * _e7926.w) + _e7929.w), 0f, 1f);
                        let _e7945 = ((_e7926.xyz * ((((_e7920 * _e7920) * _e7937) * _e7937) / max(_e7915, 0.0001f))) * _e5919);
                        let _e7946 = dot(_e1436, _e7923);
                        let _e7962 = normalize((_e7923 + _e1431));
                        let _e7963 = clamp(_e7946, 0f, 1f);
                        let _e7971 = clamp(dot(_e1436, _e7962), 0f, 1f);
                        let _e7974 = (((_e7971 * _e7971) * -0.999976f) + 1f);
                        phi_42182_ = (_e7889 + (vec3(((max(((dot(_e4569, _e7923) * 0.65f) + (_e7946 * 0.35f)), 0f) * _e5899) + (max(((_e7946 + 0.3f) * 0.7692308f), 0f) * _e5897))) * _e7945));
                        phi_42145_ = (_e7891 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1431, _e7962), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e7974) * _e7974) * max(((_e7963 * _e7808) + (_e7790 * sqrt((((_e7963 * _e7963) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e7963) * _e7945));
                        phi_42141_ = (_e7893 + bitcast<u32>(1i));
                    }
                }
                let _e15231 = local_147;
                phi_42181_ = _e15231;
                let _e15234 = local_148;
                phi_42144_ = _e15234;
            }
            let _e7995 = phi_42181_;
            let _e7997 = phi_42144_;
            if _e5943 {
                let _e8002 = textureSample(global_8, global_9, (((vec2<f32>(_e7790, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_42142_ = _e8002.xy;
            } else {
                phi_42142_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e7790))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e8012 = phi_42142_;
            let _e8017 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e8012.x) + vec3(_e8012.y));
            let _e8021 = (_e7997 + ((_e8017 * _e7785) * mix(1f, _e5918, 0.7f)));
            phi_42952_ = _e8021;
            phi_42315_ = ((((_e5901 * _e2192) * _e7995) * (vec3<f32>(1f, 1f, 1f) - _e8017)) + _e8021);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e8029 = global_24.member_3[1u];
                    let _e8032 = global_24.member_3[0u];
                    if ((_e8032 <= 0f) || (_e8029 <= 0f)) {
                        phi_41187_ = _e1421;
                        break;
                    }
                    let _e8036 = global_13;
                    let _e8037 = dpdx(_e8036);
                    let _e8038 = dpdy(_e8036);
                    let _e8042 = (max(length(_e8037), length(_e8038)) * _e8029);
                    let _e8044 = (1f - smoothstep(0.25f, 0.7f, _e8042));
                    if (_e8044 <= 0f) {
                        phi_41187_ = _e1421;
                        break;
                    }
                    let _e8046 = (_e8036 * _e8029);
                    let _e8047 = floor(_e8046);
                    let _e8048 = (_e8046 - _e8047);
                    let _e8052 = ((_e8048 * _e8048) * (vec3<f32>(3f, 3f, 3f) - (_e8048 * 2f)));
                    let _e8057 = bitcast<vec3<u32>>(vec3<i32>(_e8047));
                    let _e8066 = ((((_e8057.x * 1597334677u) ^ (_e8057.y * 3812015801u)) ^ (_e8057.z * 2798796415u)) * 1597334677u);
                    let _e8071 = f32(((_e8066 ^ (_e8066 >> bitcast<u32>(16i))) & 65535u));
                    let _e8072 = (_e8071 * 0.000015259022f);
                    let _e8075 = bitcast<vec3<u32>>(vec3<i32>((_e8047 + vec3<f32>(1f, 0f, 0f))));
                    let _e8084 = ((((_e8075.x * 1597334677u) ^ (_e8075.y * 3812015801u)) ^ (_e8075.z * 2798796415u)) * 1597334677u);
                    let _e8090 = (f32(((_e8084 ^ (_e8084 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8093 = bitcast<vec3<u32>>(vec3<i32>((_e8047 + vec3<f32>(0f, 1f, 0f))));
                    let _e8102 = ((((_e8093.x * 1597334677u) ^ (_e8093.y * 3812015801u)) ^ (_e8093.z * 2798796415u)) * 1597334677u);
                    let _e8108 = (f32(((_e8102 ^ (_e8102 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8111 = bitcast<vec3<u32>>(vec3<i32>((_e8047 + vec3<f32>(1f, 1f, 0f))));
                    let _e8120 = ((((_e8111.x * 1597334677u) ^ (_e8111.y * 3812015801u)) ^ (_e8111.z * 2798796415u)) * 1597334677u);
                    let _e8126 = (f32(((_e8120 ^ (_e8120 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8129 = bitcast<vec3<u32>>(vec3<i32>((_e8047 + vec3<f32>(0f, 0f, 1f))));
                    let _e8138 = ((((_e8129.x * 1597334677u) ^ (_e8129.y * 3812015801u)) ^ (_e8129.z * 2798796415u)) * 1597334677u);
                    let _e8144 = (f32(((_e8138 ^ (_e8138 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8147 = bitcast<vec3<u32>>(vec3<i32>((_e8047 + vec3<f32>(1f, 0f, 1f))));
                    let _e8156 = ((((_e8147.x * 1597334677u) ^ (_e8147.y * 3812015801u)) ^ (_e8147.z * 2798796415u)) * 1597334677u);
                    let _e8162 = (f32(((_e8156 ^ (_e8156 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8165 = bitcast<vec3<u32>>(vec3<i32>((_e8047 + vec3<f32>(0f, 1f, 1f))));
                    let _e8174 = ((((_e8165.x * 1597334677u) ^ (_e8165.y * 3812015801u)) ^ (_e8165.z * 2798796415u)) * 1597334677u);
                    let _e8180 = (f32(((_e8174 ^ (_e8174 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8183 = bitcast<vec3<u32>>(vec3<i32>((_e8047 + vec3<f32>(1f, 1f, 1f))));
                    let _e8192 = ((((_e8183.x * 1597334677u) ^ (_e8183.y * 3812015801u)) ^ (_e8183.z * 2798796415u)) * 1597334677u);
                    let _e8199 = (_e8090 - _e8072);
                    let _e8200 = (_e8108 - _e8072);
                    let _e8201 = (_e8144 - _e8072);
                    let _e8202 = (_e8072 - _e8090);
                    let _e8204 = ((_e8202 - _e8108) + _e8126);
                    let _e8207 = (((_e8072 - _e8108) - _e8144) + _e8180);
                    let _e8209 = ((_e8202 - _e8144) + _e8162);
                    let _e8217 = ((((((((_e8071 * -0.000015259022f) + _e8090) + _e8108) - _e8126) + _e8144) - _e8162) - _e8180) + (f32(((_e8192 ^ (_e8192 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e8227 = (_e8204 * _e8052.x);
                    let _e8230 = (_e8207 * _e8052.y);
                    let _e8233 = (_e8209 * _e8052.z);
                    let _e8237 = ((_e8217 * _e8052.x) * _e8052.y);
                    let _e8239 = (((((((_e8072 + (_e8199 * _e8052.x)) + (_e8200 * _e8052.y)) + (_e8201 * _e8052.z)) + (_e8227 * _e8052.y)) + (_e8230 * _e8052.z)) + (_e8233 * _e8052.x)) + (_e8237 * _e8052.z));
                    let _e8257 = (((_e8048 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e8048)) * vec3<f32>((((_e8199 + (_e8204 * _e8052.y)) + _e8233) + ((_e8217 * _e8052.y) * _e8052.z)), (((_e8200 + (_e8207 * _e8052.z)) + _e8227) + ((_e8217 * _e8052.z) * _e8052.x)), (((_e8201 + (_e8209 * _e8052.x)) + _e8230) + _e8237)));
                    let _e8262 = (1f - _e8239);
                    let _e8269 = ((_e8046 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e8270 = floor(_e8269);
                    let _e8271 = (_e8269 - _e8270);
                    let _e8275 = ((_e8271 * _e8271) * (vec3<f32>(3f, 3f, 3f) - (_e8271 * 2f)));
                    let _e8280 = bitcast<vec3<u32>>(vec3<i32>(_e8270));
                    let _e8289 = ((((_e8280.x * 1597334677u) ^ (_e8280.y * 3812015801u)) ^ (_e8280.z * 2798796415u)) * 1597334677u);
                    let _e8294 = f32(((_e8289 ^ (_e8289 >> bitcast<u32>(16i))) & 65535u));
                    let _e8295 = (_e8294 * 0.000015259022f);
                    let _e8298 = bitcast<vec3<u32>>(vec3<i32>((_e8270 + vec3<f32>(1f, 0f, 0f))));
                    let _e8307 = ((((_e8298.x * 1597334677u) ^ (_e8298.y * 3812015801u)) ^ (_e8298.z * 2798796415u)) * 1597334677u);
                    let _e8313 = (f32(((_e8307 ^ (_e8307 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8316 = bitcast<vec3<u32>>(vec3<i32>((_e8270 + vec3<f32>(0f, 1f, 0f))));
                    let _e8325 = ((((_e8316.x * 1597334677u) ^ (_e8316.y * 3812015801u)) ^ (_e8316.z * 2798796415u)) * 1597334677u);
                    let _e8331 = (f32(((_e8325 ^ (_e8325 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8334 = bitcast<vec3<u32>>(vec3<i32>((_e8270 + vec3<f32>(1f, 1f, 0f))));
                    let _e8343 = ((((_e8334.x * 1597334677u) ^ (_e8334.y * 3812015801u)) ^ (_e8334.z * 2798796415u)) * 1597334677u);
                    let _e8349 = (f32(((_e8343 ^ (_e8343 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8352 = bitcast<vec3<u32>>(vec3<i32>((_e8270 + vec3<f32>(0f, 0f, 1f))));
                    let _e8361 = ((((_e8352.x * 1597334677u) ^ (_e8352.y * 3812015801u)) ^ (_e8352.z * 2798796415u)) * 1597334677u);
                    let _e8367 = (f32(((_e8361 ^ (_e8361 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8370 = bitcast<vec3<u32>>(vec3<i32>((_e8270 + vec3<f32>(1f, 0f, 1f))));
                    let _e8379 = ((((_e8370.x * 1597334677u) ^ (_e8370.y * 3812015801u)) ^ (_e8370.z * 2798796415u)) * 1597334677u);
                    let _e8385 = (f32(((_e8379 ^ (_e8379 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8388 = bitcast<vec3<u32>>(vec3<i32>((_e8270 + vec3<f32>(0f, 1f, 1f))));
                    let _e8397 = ((((_e8388.x * 1597334677u) ^ (_e8388.y * 3812015801u)) ^ (_e8388.z * 2798796415u)) * 1597334677u);
                    let _e8403 = (f32(((_e8397 ^ (_e8397 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8406 = bitcast<vec3<u32>>(vec3<i32>((_e8270 + vec3<f32>(1f, 1f, 1f))));
                    let _e8415 = ((((_e8406.x * 1597334677u) ^ (_e8406.y * 3812015801u)) ^ (_e8406.z * 2798796415u)) * 1597334677u);
                    let _e8425 = (_e8295 - _e8313);
                    let _e8427 = ((_e8425 - _e8331) + _e8349);
                    let _e8430 = (((_e8295 - _e8331) - _e8367) + _e8403);
                    let _e8432 = ((_e8425 - _e8367) + _e8385);
                    let _e8440 = ((((((((_e8294 * -0.000015259022f) + _e8313) + _e8331) - _e8349) + _e8367) - _e8385) - _e8403) + (f32(((_e8415 ^ (_e8415 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e8466 = (((_e8271 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e8271)) * vec3<f32>(((((_e8313 - _e8295) + (_e8427 * _e8275.y)) + (_e8432 * _e8275.z)) + ((_e8440 * _e8275.y) * _e8275.z)), ((((_e8331 - _e8295) + (_e8430 * _e8275.z)) + (_e8427 * _e8275.x)) + ((_e8440 * _e8275.z) * _e8275.x)), ((((_e8367 - _e8295) + (_e8432 * _e8275.x)) + (_e8430 * _e8275.y)) + ((_e8440 * _e8275.x) * _e8275.y))));
                    let _e8480 = (((vec4<f32>(_e8239, _e8257.x, _e8257.y, _e8257.z).yzw * (((4f * _e8262) * _e8262) * _e8262)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e8466.x, _e8466.y, _e8466.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e8042 * 2.9f))))) * ((0.25f * _e8032) * _e8044));
                    let _e8483 = dpdx(_e1429);
                    let _e8484 = dpdy(_e1429);
                    let _e8485 = cross(_e8484, _e1421);
                    let _e8487 = dot(_e8483, _e8485);
                    let _e8488 = abs(_e8487);
                    if (_e8488 < 0.00000000000000000001f) {
                        phi_41187_ = _e1421;
                        break;
                    }
                    phi_41187_ = normalize(((_e1421 * _e8488) - (((_e8485 * dot(_e8480, _e8037)) + (cross(_e1421, _e8483) * dot(_e8480, _e8038))) * sign(_e8487))));
                    break;
                }
            }
            let _e8499 = phi_41187_;
            let _e8501 = max(dot(_e8499, _e1431), 0.0001f);
            let _e8505 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e2192, vec3(_e4468));
            let _e8508 = global_24.member[3u];
            let _e8510 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e8508), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e8511 = (_e8508 > 0f);
            phi_22937_ = _e8511;
            if _e8511 {
                let _e8514 = global_24.member_1[0u];
                phi_22937_ = (_e8514 > 0f);
            }
            let _e8517 = phi_22937_;
            let _e8520 = global_24.member_1[3u];
            let _e8522 = (_e8517 && (_e8520 <= 0.5f));
            if _e8517 {
                let _e8525 = global_24.member_1[1u];
                phi_41188_ = _e8525;
            } else {
                phi_41188_ = 0f;
            }
            let _e8527 = phi_41188_;
            let _e8528 = (_e8527 > 0f);
            phi_41189_ = 0f;
            if (_e8522 || _e8528) {
                let _e8530 = fwidth(_e1436);
                let _e8532 = fwidth(_e1429);
                phi_41189_ = clamp((length(_e8530) / max(length(_e8532), 0.0000001f)), 0f, 400f);
            }
            let _e8538 = phi_41189_;
            let _e8539 = max(_e8538, 2f);
            if _e8522 {
                let _e8541 = global_24.member;
                let _e8545 = global_24.member_1[0u];
                phi_41190_ = 0i;
                loop {
                    let _e8550 = phi_41190_;
                    if (_e8550 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8554 = (((_e8541.xyz * (_e8545 * 0.5f)) * _e8538) * select(1.72f, 0.52f, (_e8550 == 0i)));
                        let _e8555 = (_e8554 * 1.3556262f);
                        local_3[_e8550] = cos(_e8555);
                        local_2[_e8550] = sin(_e8555);
                        let _e8560 = (_e8554 * 2.85697f);
                        local_1[_e8550] = cos(_e8560);
                        local[_e8550] = sin(_e8560);
                        phi_41190_ = (_e8550 + 1i);
                    }
                }
            }
            if _e8522 {
                phi_41196_ = normalize(mix(_e8499, _e1436, vec3(_e8510.x)));
            } else {
                phi_41196_ = _e8499;
            }
            let _e8571 = phi_41196_;
            if _e8522 {
                phi_41198_ = normalize(mix(_e8499, _e1436, vec3((_e8510.y * 0.6f))));
            } else {
                phi_41198_ = _e8499;
            }
            let _e8578 = phi_41198_;
            if _e8522 {
                phi_41200_ = normalize(mix(_e8499, _e1436, vec3((_e8510.z * 0.4f))));
            } else {
                phi_41200_ = _e8499;
            }
            let _e8585 = phi_41200_;
            let _e8587 = dot(_e8578, _e1425);
            let _e8589 = vec3<f32>(dot(_e8571, _e1425), _e8587, dot(_e8585, _e1425));
            if _e8522 {
                let _e8590 = clamp(_e8589, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e8594 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e8590 * _e8590)), vec3<f32>(0f, 0f, 0f)));
                phi_41202_ = vec3<f32>(0f, 0f, 0f);
                phi_41201_ = 0i;
                loop {
                    let _e8596 = phi_41202_;
                    let _e8598 = phi_41201_;
                    local_92 = _e8596;
                    if (_e8598 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8603 = local_3[_e8598];
                        let _e8606 = local_2[_e8598];
                        let _e8610 = local_3[_e8598];
                        let _e8612 = local_2[_e8598];
                        let _e8620 = local_1[_e8598];
                        let _e8623 = local[_e8598];
                        let _e8627 = local_1[_e8598];
                        let _e8629 = local[_e8598];
                        phi_41202_ = (_e8596 + ((((max(_e8590, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e8590 * _e8603) - (_e8594 * _e8606)), vec3<f32>(0f, 0f, 0f)) + max(((_e8590 * _e8610) + (_e8594 * _e8612)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e8590 * _e8620) - (_e8594 * _e8623)), vec3<f32>(0f, 0f, 0f)) + max(((_e8590 * _e8627) + (_e8594 * _e8629)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e8598 == 0i))));
                        phi_41201_ = (_e8598 + 1i);
                    }
                }
                let _e8643 = local_92;
                phi_41203_ = mix(max(_e8589, vec3<f32>(0f, 0f, 0f)), _e8643, _e8510);
            } else {
                phi_41203_ = vec3(max(_e8587, 0f));
            }
            let _e8648 = phi_41203_;
            let _e8650 = ((_e8648 * _e2199) * _e2190);
            switch bitcast<i32>(0u) {
                default: {
                    let _e8653 = clamp(dot(_e8499, _e1425), 0f, 1f);
                    if (_e8653 <= 0f) {
                        phi_41210_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e8656 = clamp(dot(_e8499, _e1433), 0f, 1f);
                    let _e8666 = global_24.member_2[0u];
                    let _e8668 = clamp((_e4470 * _e8666), 0.045f, 1f);
                    let _e8669 = (_e8668 * _e8668);
                    let _e8670 = (_e8669 * _e8669);
                    let _e8671 = (_e8656 * _e8656);
                    let _e8674 = ((_e8671 * (_e8670 - 1f)) + 1f);
                    let _e8678 = (_e8501 * _e8501);
                    let _e8679 = (1f - _e8670);
                    let _e8684 = (_e8653 * _e8653);
                    let _e8692 = ((_e8670 / ((3.1415927f * _e8674) * _e8674)) * (0.5f / max(((_e8653 * sqrt(((_e8678 * _e8679) + _e8670))) + (_e8501 * sqrt(((_e8684 * _e8679) + _e8670)))), 0.00001f)));
                    let _e8695 = global_24.member_2[3u];
                    phi_41209_ = _e8692;
                    if (_e8695 > 0.5f) {
                        let _e8699 = global_24.member_2[1u];
                        let _e8701 = clamp((_e4470 * _e8699), 0.045f, 1f);
                        let _e8702 = (_e8701 * _e8701);
                        let _e8703 = (_e8702 * _e8702);
                        let _e8706 = ((_e8671 * (_e8703 - 1f)) + 1f);
                        let _e8710 = (1f - _e8703);
                        let _e8725 = global_24.member_2[2u];
                        phi_41209_ = mix(_e8692, ((_e8703 / ((3.1415927f * _e8706) * _e8706)) * (0.5f / max(((_e8653 * sqrt(((_e8678 * _e8710) + _e8703))) + (_e8501 * sqrt(((_e8684 * _e8710) + _e8703)))), 0.00001f))), _e8725);
                    }
                    let _e8728 = phi_41209_;
                    phi_41210_ = ((_e8505 + ((vec3<f32>(1f, 1f, 1f) - _e8505) * pow((1f - clamp(dot(_e1431, _e1433), 0f, 1f)), 5f))) * ((_e8728 * 3.1415927f) * _e8653));
                    break;
                }
            }
            let _e8733 = phi_41210_;
            let _e8735 = ((_e8733 * _e2199) * _e2190);
            phi_23066_ = _e8528;
            if _e8528 {
                phi_23066_ = (dot(_e1436, _e1425) < 0.1f);
            }
            let _e8739 = phi_23066_;
            phi_23072_ = _e8739;
            if _e8739 {
                phi_23072_ = (_e2198 > 0f);
            }
            let _e8742 = phi_23072_;
            phi_41510_ = _e8650;
            if _e8742 {
                if _e1439 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e8746 = global.member_21[0u];
                            let _e8747 = i32(_e8746);
                            if ((_e1442 < 0.5f) || (_e8747 == 0i)) {
                                let _e8754 = global_24.member_1[1u];
                                let _e8757 = ((1200f / _e8539) / (0.6f + (6f * _e8754)));
                                let _e8759 = (-(_e8757) * _e8757);
                                phi_41290_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8759 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8759 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8759 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8759 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8759 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8759 * 0.13495277f))));
                                break;
                            }
                            let _e8784 = global.member_20;
                            let _e8789 = global.member_20[3u];
                            let _e8790 = (dot(_e8784.xyz, _e1429) + _e8789);
                            phi_41215_ = 0i;
                            loop {
                                let _e8792 = phi_41215_;
                                local_93 = _e8792;
                                local_94 = _e8792;
                                local_95 = _e8792;
                                local_96 = _e8792;
                                local_97 = _e8792;
                                local_103 = _e8792;
                                local_104 = _e8792;
                                let _e8794 = (_e8792 < (_e8747 - 1i));
                                phi_24757_ = _e8794;
                                if _e8794 {
                                    let _e8797 = global.member_16[_e8792];
                                    phi_24757_ = (_e8790 > _e8797);
                                }
                                let _e8800 = phi_24757_;
                                if _e8800 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_41215_ = (_e8792 + 1i);
                                }
                            }
                            let _e8804 = local_93;
                            let _e8806 = global.member_16[_e8804];
                            if (_e8790 > _e8806) {
                                let _e8811 = global_24.member_1[1u];
                                let _e8814 = ((1200f / _e8539) / (0.6f + (6f * _e8811)));
                                let _e8816 = (-(_e8814) * _e8814);
                                phi_41290_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8816 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8816 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8816 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8816 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8816 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8816 * 0.13495277f))));
                                break;
                            }
                            let _e8842 = local_94;
                            let _e8844 = global.member_18[_e8842];
                            let _e8848 = (_e1429 - (_e1436 * max((_e8844 * 2f), 0.004f)));
                            let _e8850 = (_e8848 + (_e1425 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e8854 = local_95;
                                    let _e8856 = global.member_14[_e8854];
                                    let _e8861 = (_e8856 * vec4<f32>(_e8850.x, _e8850.y, _e8850.z, 1f));
                                    let _e8863 = (_e8861.x < 0f);
                                    phi_24946_ = _e8863;
                                    local_102 = _e8856;
                                    local_105 = _e8856;
                                    local_106 = _e8856;
                                    local_107 = _e8856;
                                    if !(_e8863) {
                                        phi_24946_ = (_e8861.x > 1f);
                                    }
                                    let _e8867 = phi_24946_;
                                    phi_24953_ = _e8867;
                                    if !(_e8867) {
                                        phi_24953_ = (_e8861.y < 0f);
                                    }
                                    let _e8872 = phi_24953_;
                                    phi_24960_ = _e8872;
                                    if !(_e8872) {
                                        phi_24960_ = (_e8861.y > 1f);
                                    }
                                    let _e8877 = phi_24960_;
                                    if _e8877 {
                                        phi_41234_ = 1f;
                                        break;
                                    }
                                    let _e8879 = local_96;
                                    let _e8883 = local_97;
                                    let _e8889 = global.member_23;
                                    let _e8890 = _e8889.xy;
                                    let _e8891 = (vec2<f32>(f32((_e8879 & 1i)), f32((_e8883 >> bitcast<u32>(1i)))) * _e8890);
                                    let _e8893 = min(_e8861.z, 1f);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8897 = global.member_25[2u];
                                            local_98 = _e8897;
                                            if (_e8897 <= 0f) {
                                                let _e8901 = global.member_22[2u];
                                                phi_41217_ = _e8901;
                                                break;
                                            }
                                            let _e8904 = global.member_14[0i];
                                            let _e8924 = global.member_25[3u];
                                            phi_41217_ = max((_e8924 * (length(vec3<f32>(_e8856[0].x, _e8856[1].x, _e8856[2].x)) / length(vec3<f32>(_e8904[0].x, _e8904[1].x, _e8904[2].x)))), min(_e8924, 1f));
                                            break;
                                        }
                                    }
                                    let _e8929 = phi_41217_;
                                    let _e8932 = (_e8891 + (_e8861.xy * _e8890));
                                    let _e8934 = global.member_22;
                                    let _e8935 = _e8934.xy;
                                    let _e8936 = (_e8935 * 0.5f);
                                    let _e8937 = (_e8891 + _e8936);
                                    let _e8939 = ((_e8891 + _e8890) - _e8936);
                                    let _e8944 = vec4<f32>(_e8937.x, _e8937.y, _e8939.x, _e8939.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8947 = local_98;
                                            let _e8948 = i32(_e8947);
                                            if (_e8948 > 0i) {
                                                let _e8951 = global_3;
                                                let _e8955 = global.member_10[3u];
                                                let _e8963 = (fract((52.982918f * fract(dot((_e8951.xy + vec2((5.588238f * _e8955))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_41233_ = vec2<f32>(cos(_e8963), sin(_e8963));
                                                phi_41231_ = 0f;
                                                phi_41230_ = 0f;
                                                phi_41229_ = 0i;
                                                loop {
                                                    let _e8970 = phi_41233_;
                                                    let _e8972 = phi_41231_;
                                                    let _e8974 = phi_41230_;
                                                    let _e8976 = phi_41229_;
                                                    local_99 = _e8974;
                                                    local_100 = _e8972;
                                                    if (_e8976 < _e8948) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8980 = ((f32(_e8976) + 0.5f) * (1f / f32(_e8948)));
                                                        let _e8984 = (1f - (0.5f * _e8980));
                                                        let _e8989 = clamp((_e8932 + ((_e8970 * sqrt(_e8980)) * (_e8935 * _e8929))), _e8944.xy, _e8944.zw);
                                                        let _e8994 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8989.x, _e8989.y, _e8893).xy, _e8893);
                                                        phi_41233_ = vec2<f32>(((_e8970.x * -0.7373688f) - (_e8970.y * 0.6754903f)), ((_e8970.x * 0.6754903f) + (_e8970.y * -0.7373688f)));
                                                        phi_41231_ = (_e8972 + _e8984);
                                                        phi_41230_ = (_e8974 + (_e8984 * _e8994));
                                                        phi_41229_ = (_e8976 + 1i);
                                                    }
                                                }
                                                let _e9009 = local_99;
                                                let _e9011 = local_100;
                                                phi_41232_ = (_e9009 / _e9011);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9016 = global.member_22[2u];
                                                    let _e9017 = i32(_e9016);
                                                    if (_e9017 <= 0i) {
                                                        let _e9021 = clamp(_e8932, _e8944.xy, _e8944.zw);
                                                        let _e9026 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9021.x, _e9021.y, _e8893).xy, _e8893);
                                                        phi_41228_ = _e9026;
                                                        break;
                                                    }
                                                    let _e9028 = ((_e8932 / _e8935) + vec2<f32>(0.5f, 0.5f));
                                                    let _e9029 = floor(_e9028);
                                                    let _e9030 = (_e9028 - _e9029);
                                                    let _e9032 = (_e9017 == 1i);
                                                    if _e9032 {
                                                        let _e9033 = (_e9030 * 2f);
                                                        local_32[0i] = (vec2<f32>(3f, 3f) - _e9033);
                                                        local_32[1i] = (vec2<f32>(1f, 1f) + _e9033);
                                                        let _e9039 = local_32[0i];
                                                        local_33[0i] = (((vec2<f32>(2f, 2f) - _e9030) / _e9039) - vec2<f32>(1f, 1f));
                                                        let _e9043 = local_32[1i];
                                                        local_33[1i] = ((_e9030 / _e9043) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e9047 = (_e9030 * 3f);
                                                        local_32[0i] = (vec2<f32>(4f, 4f) - _e9047);
                                                        local_32[1i] = vec2<f32>(7f, 7f);
                                                        local_32[2i] = (vec2<f32>(1f, 1f) + _e9047);
                                                        let _e9055 = local_32[0i];
                                                        local_33[0i] = (((vec2<f32>(3f, 3f) - (_e9030 * 2f)) / _e9055) - vec2<f32>(2f, 2f));
                                                        let _e9060 = local_32[1i];
                                                        local_33[1i] = ((vec2<f32>(3f, 3f) + _e9030) / _e9060);
                                                        let _e9063 = local_32[2i];
                                                        local_33[2i] = ((_e9030 / _e9063) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e9068 = select(3i, 2i, _e9032);
                                                    phi_41221_ = 0f;
                                                    phi_41218_ = 0i;
                                                    loop {
                                                        let _e9070 = phi_41221_;
                                                        let _e9072 = phi_41218_;
                                                        local_101 = _e9070;
                                                        if (_e9072 < _e9068) {
                                                            phi_41227_ = _e9070;
                                                            phi_41224_ = 0i;
                                                            loop {
                                                                let _e9075 = phi_41227_;
                                                                let _e9077 = phi_41224_;
                                                                local_149 = _e9075;
                                                                if (_e9077 < _e9068) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e9081 = local_33[_e9077][0u];
                                                                    let _e9084 = local_33[_e9072][1u];
                                                                    let _e9090 = clamp((_e8935 * ((_e9029 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9081, _e9084))), _e8944.xy, _e8944.zw);
                                                                    let _e9093 = local_32[_e9077][0u];
                                                                    let _e9096 = local_32[_e9072][1u];
                                                                    let _e9102 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9090.x, _e9090.y, _e8893).xy, _e8893);
                                                                    phi_41227_ = (_e9075 + ((_e9093 * _e9096) * _e9102));
                                                                    phi_41224_ = (_e9077 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15272 = local_149;
                                                            phi_41221_ = _e15272;
                                                            phi_41218_ = (_e9072 + 1i);
                                                        }
                                                    }
                                                    let _e9108 = local_101;
                                                    phi_41228_ = (_e9108 * select(0.0069444445f, 0.0625f, _e9032));
                                                    break;
                                                }
                                            }
                                            let _e9111 = phi_41228_;
                                            phi_41232_ = _e9111;
                                            break;
                                        }
                                    }
                                    let _e9113 = phi_41232_;
                                    phi_41234_ = _e9113;
                                    break;
                                }
                            }
                            let _e9115 = phi_41234_;
                            if (_e9115 <= 0f) {
                                phi_41290_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_41237_ = vec3<f32>(1f, 1f, 1f);
                            phi_41236_ = vec3<f32>(0f, 0f, 0f);
                            phi_41235_ = 0i;
                            loop {
                                let _e9118 = phi_41237_;
                                let _e9120 = phi_41236_;
                                let _e9122 = phi_41235_;
                                local_153 = _e9120;
                                if (_e9122 < 4i) {
                                    local_34 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e9125 = local_34[_e9122];
                                    let _e9129 = global_24.member_1[1u];
                                    let _e9132 = ((_e9125 * 1000f) / (0.6f + (6f * _e9129)));
                                    let _e9134 = (-(_e9132) * _e9132);
                                    let _e9157 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9134 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9134 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9134 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9134 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9134 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9134 * 0.13495277f))));
                                    local_35 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e9160 = local_35[_e9122];
                                    let _e9162 = (_e8848 + (_e1425 * _e9160));
                                    local_150 = _e9157;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e9169 = local_102;
                                            let _e9170 = (_e9169 * vec4<f32>(_e9162.x, _e9162.y, _e9162.z, 1f));
                                            let _e9172 = (_e9170.x < 0f);
                                            phi_25475_ = _e9172;
                                            if !(_e9172) {
                                                phi_25475_ = (_e9170.x > 1f);
                                            }
                                            let _e9176 = phi_25475_;
                                            phi_25482_ = _e9176;
                                            if !(_e9176) {
                                                phi_25482_ = (_e9170.y < 0f);
                                            }
                                            let _e9181 = phi_25482_;
                                            phi_25489_ = _e9181;
                                            if !(_e9181) {
                                                phi_25489_ = (_e9170.y > 1f);
                                            }
                                            let _e9186 = phi_25489_;
                                            if _e9186 {
                                                phi_41267_ = 1f;
                                                break;
                                            }
                                            let _e9188 = local_103;
                                            let _e9192 = local_104;
                                            let _e9198 = global.member_23;
                                            let _e9199 = _e9198.xy;
                                            let _e9200 = (vec2<f32>(f32((_e9188 & 1i)), f32((_e9192 >> bitcast<u32>(1i)))) * _e9199);
                                            let _e9202 = min(_e9170.z, 1f);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9206 = global.member_25[2u];
                                                    local_108 = _e9206;
                                                    if (_e9206 <= 0f) {
                                                        let _e9210 = global.member_22[2u];
                                                        phi_41250_ = _e9210;
                                                        break;
                                                    }
                                                    let _e9213 = global.member_14[0i];
                                                    let _e9215 = local_105;
                                                    let _e9219 = local_106;
                                                    let _e9223 = local_107;
                                                    let _e9239 = global.member_25[3u];
                                                    phi_41250_ = max((_e9239 * (length(vec3<f32>(_e9215[0].x, _e9219[1].x, _e9223[2].x)) / length(vec3<f32>(_e9213[0].x, _e9213[1].x, _e9213[2].x)))), min(_e9239, 1f));
                                                    break;
                                                }
                                            }
                                            let _e9244 = phi_41250_;
                                            let _e9247 = (_e9200 + (_e9170.xy * _e9199));
                                            let _e9249 = global.member_22;
                                            let _e9250 = _e9249.xy;
                                            let _e9251 = (_e9250 * 0.5f);
                                            let _e9252 = (_e9200 + _e9251);
                                            let _e9254 = ((_e9200 + _e9199) - _e9251);
                                            let _e9259 = vec4<f32>(_e9252.x, _e9252.y, _e9254.x, _e9254.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9262 = local_108;
                                                    let _e9263 = i32(_e9262);
                                                    if (_e9263 > 0i) {
                                                        let _e9266 = global_3;
                                                        let _e9270 = global.member_10[3u];
                                                        let _e9278 = (fract((52.982918f * fract(dot((_e9266.xy + vec2((5.588238f * _e9270))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                        phi_41266_ = vec2<f32>(cos(_e9278), sin(_e9278));
                                                        phi_41264_ = 0f;
                                                        phi_41263_ = 0f;
                                                        phi_41262_ = 0i;
                                                        loop {
                                                            let _e9285 = phi_41266_;
                                                            let _e9287 = phi_41264_;
                                                            let _e9289 = phi_41263_;
                                                            let _e9291 = phi_41262_;
                                                            local_109 = _e9289;
                                                            local_110 = _e9287;
                                                            if (_e9291 < _e9263) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e9295 = ((f32(_e9291) + 0.5f) * (1f / f32(_e9263)));
                                                                let _e9299 = (1f - (0.5f * _e9295));
                                                                let _e9304 = clamp((_e9247 + ((_e9285 * sqrt(_e9295)) * (_e9250 * _e9244))), _e9259.xy, _e9259.zw);
                                                                let _e9309 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9304.x, _e9304.y, _e9202).xy, _e9202);
                                                                phi_41266_ = vec2<f32>(((_e9285.x * -0.7373688f) - (_e9285.y * 0.6754903f)), ((_e9285.x * 0.6754903f) + (_e9285.y * -0.7373688f)));
                                                                phi_41264_ = (_e9287 + _e9299);
                                                                phi_41263_ = (_e9289 + (_e9299 * _e9309));
                                                                phi_41262_ = (_e9291 + 1i);
                                                            }
                                                        }
                                                        let _e9324 = local_109;
                                                        let _e9326 = local_110;
                                                        phi_41265_ = (_e9324 / _e9326);
                                                        break;
                                                    }
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e9331 = global.member_22[2u];
                                                            let _e9332 = i32(_e9331);
                                                            if (_e9332 <= 0i) {
                                                                let _e9336 = clamp(_e9247, _e9259.xy, _e9259.zw);
                                                                let _e9341 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9336.x, _e9336.y, _e9202).xy, _e9202);
                                                                phi_41261_ = _e9341;
                                                                break;
                                                            }
                                                            let _e9343 = ((_e9247 / _e9250) + vec2<f32>(0.5f, 0.5f));
                                                            let _e9344 = floor(_e9343);
                                                            let _e9345 = (_e9343 - _e9344);
                                                            let _e9347 = (_e9332 == 1i);
                                                            if _e9347 {
                                                                let _e9348 = (_e9345 * 2f);
                                                                local_30[0i] = (vec2<f32>(3f, 3f) - _e9348);
                                                                local_30[1i] = (vec2<f32>(1f, 1f) + _e9348);
                                                                let _e9354 = local_30[0i];
                                                                local_31[0i] = (((vec2<f32>(2f, 2f) - _e9345) / _e9354) - vec2<f32>(1f, 1f));
                                                                let _e9358 = local_30[1i];
                                                                local_31[1i] = ((_e9345 / _e9358) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e9362 = (_e9345 * 3f);
                                                                local_30[0i] = (vec2<f32>(4f, 4f) - _e9362);
                                                                local_30[1i] = vec2<f32>(7f, 7f);
                                                                local_30[2i] = (vec2<f32>(1f, 1f) + _e9362);
                                                                let _e9370 = local_30[0i];
                                                                local_31[0i] = (((vec2<f32>(3f, 3f) - (_e9345 * 2f)) / _e9370) - vec2<f32>(2f, 2f));
                                                                let _e9375 = local_30[1i];
                                                                local_31[1i] = ((vec2<f32>(3f, 3f) + _e9345) / _e9375);
                                                                let _e9378 = local_30[2i];
                                                                local_31[2i] = ((_e9345 / _e9378) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e9383 = select(3i, 2i, _e9347);
                                                            phi_41254_ = 0f;
                                                            phi_41251_ = 0i;
                                                            loop {
                                                                let _e9385 = phi_41254_;
                                                                let _e9387 = phi_41251_;
                                                                local_111 = _e9385;
                                                                if (_e9387 < _e9383) {
                                                                    phi_41260_ = _e9385;
                                                                    phi_41257_ = 0i;
                                                                    loop {
                                                                        let _e9390 = phi_41260_;
                                                                        let _e9392 = phi_41257_;
                                                                        local_152 = _e9390;
                                                                        if (_e9392 < _e9383) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e9396 = local_31[_e9392][0u];
                                                                            let _e9399 = local_31[_e9387][1u];
                                                                            let _e9405 = clamp((_e9250 * ((_e9344 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9396, _e9399))), _e9259.xy, _e9259.zw);
                                                                            let _e9408 = local_30[_e9392][0u];
                                                                            let _e9411 = local_30[_e9387][1u];
                                                                            let _e9417 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9405.x, _e9405.y, _e9202).xy, _e9202);
                                                                            phi_41260_ = (_e9390 + ((_e9408 * _e9411) * _e9417));
                                                                            phi_41257_ = (_e9392 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e15306 = local_152;
                                                                    phi_41254_ = _e15306;
                                                                    phi_41251_ = (_e9387 + 1i);
                                                                }
                                                            }
                                                            let _e9423 = local_111;
                                                            phi_41261_ = (_e9423 * select(0.0069444445f, 0.0625f, _e9347));
                                                            break;
                                                        }
                                                    }
                                                    let _e9426 = phi_41261_;
                                                    phi_41265_ = _e9426;
                                                    break;
                                                }
                                            }
                                            let _e9428 = phi_41265_;
                                            phi_41267_ = _e9428;
                                            break;
                                        }
                                    }
                                    let _e9430 = phi_41267_;
                                    local_151 = (_e9120 + ((_e9118 - _e9157) * _e9430));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e15282 = local_150;
                                    phi_41237_ = _e15282;
                                    let _e15285 = local_151;
                                    phi_41236_ = _e15285;
                                    phi_41235_ = (_e9122 + 1i);
                                }
                            }
                            let _e15316 = local_153;
                            phi_41290_ = _e15316;
                            break;
                        }
                    }
                    let _e9435 = phi_41290_;
                    phi_41291_ = _e9435;
                } else {
                    let _e9439 = global_24.member_1[1u];
                    let _e9442 = ((1200f / _e8539) / (0.6f + (6f * _e9439)));
                    let _e9444 = (-(_e9442) * _e9442);
                    phi_41291_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9444 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9444 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9444 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9444 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9444 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9444 * 0.13495277f))));
                }
                let _e9469 = phi_41291_;
                let _e9470 = dot(_e1436, _e1425);
                phi_41510_ = (_e8650 + ((_e9469 * _e2199) * (((smoothstep(0.1f, -0.3f, _e9470) * clamp((0.3f - _e9470), 0f, 1f)) * _e8527) * 2f)));
            }
            let _e9481 = phi_41510_;
            let _e9484 = global.member_13[3u];
            phi_41544_ = _e8735;
            phi_41509_ = _e9481;
            if (_e9484 > 0.5f) {
                let _e9487 = global.member_11;
                let _e9492 = global.member_11[3u];
                let _e9494 = global_3;
                let _e9495 = _e9494.xy;
                let _e9497 = global.member_12;
                let _e9502 = global.member_13;
                let _e9505 = clamp(floor((_e9495 * _e9497.xy)), vec2<f32>(0f, 0f), (_e9502.xy - vec2<f32>(1f, 1f)));
                let _e9510 = global.member_12[2u];
                let _e9514 = global.member_12[3u];
                let _e9519 = global.member_13[2u];
                let _e9524 = global.member_13[1u];
                let _e9530 = global.member_13[0u];
                let _e9534 = u32(((((clamp(floor(((log2(max((dot(_e9487.xyz, _e1429) + _e9492), 0.000001f)) * _e9510) + _e9514)), 0f, (_e9519 - 1f)) * _e9524) + _e9505.y) * _e9530) + _e9505.x));
                let _e9541 = global_22.member[(_e9534 >> bitcast<u32>(2i))][(_e9534 & 3u)];
                let _e9542 = (_e9541 & 65535u);
                phi_41575_ = _e8735;
                phi_41511_ = _e9481;
                phi_41323_ = _e9542;
                loop {
                    let _e9546 = phi_41575_;
                    let _e9548 = phi_41511_;
                    let _e9550 = phi_41323_;
                    local_165 = _e9546;
                    local_166 = _e9548;
                    if (_e9550 < (_e9542 + (_e9541 >> bitcast<u32>(16i)))) {
                        let _e9553 = (_e9550 / 3u);
                        let _e9560 = global_23.member[(_e9553 >> bitcast<u32>(2i))][(_e9553 & 3u)];
                        let _e9566 = ((_e9560 >> bitcast<u32>(((_e9550 - (_e9553 * 3u)) * 10u))) & 1023u);
                        let _e9569 = global_18.member[_e9566];
                        let _e9571 = (_e9569.xyz - _e1429);
                        let _e9572 = dot(_e9571, _e9571);
                        let _e9574 = (_e9572 * _e9569.w);
                        let _e9577 = clamp((1f - (_e9574 * _e9574)), 0f, 1f);
                        let _e9580 = (_e9571 * inverseSqrt(max(_e9572, 0.00000001f)));
                        let _e9583 = global_20.member[_e9566];
                        let _e9586 = global_21.member[_e9566];
                        let _e9594 = clamp(((dot(-(_e9580), _e9586.xyz) * _e9583.w) + _e9586.w), 0f, 1f);
                        let _e9601 = (_e9583.xyz * ((((_e9577 * _e9577) * _e9594) * _e9594) / max(_e9572, 0.0001f)));
                        if _e1439 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e9605 = global.member_21[2u];
                                    let _e9606 = u32(_e9605);
                                    if (_e9566 < _e9606) {
                                        let _e9610 = global.member_26[_e9566];
                                        let _e9613 = global.member_15[_e9566];
                                        let _e9622 = (_e9610.z * max((_e9613 * vec4<f32>(_e1429.x, _e1429.y, _e1429.z, 1f)).w, 0f));
                                        let _e9625 = global.member_25[0u];
                                        let _e9631 = global.member_25[1u];
                                        let _e9634 = ((_e1429 + (_e1436 * (_e9622 * _e9625))) + (_e9580 * (_e9622 * _e9631)));
                                        let _e9639 = (_e9613 * vec4<f32>(_e9634.x, _e9634.y, _e9634.z, 1f));
                                        if (_e9639.w <= 0f) {
                                            phi_41638_ = 1f;
                                            break;
                                        }
                                        let _e9644 = (_e9639.xyz / vec3(_e9639.w));
                                        let _e9646 = (_e9644.x < 0f);
                                        phi_26234_ = _e9646;
                                        if !(_e9646) {
                                            phi_26234_ = (_e9644.x > 1f);
                                        }
                                        let _e9650 = phi_26234_;
                                        phi_26241_ = _e9650;
                                        if !(_e9650) {
                                            phi_26241_ = (_e9644.y < 0f);
                                        }
                                        let _e9655 = phi_26241_;
                                        phi_26248_ = _e9655;
                                        if !(_e9655) {
                                            phi_26248_ = (_e9644.y > 1f);
                                        }
                                        let _e9660 = phi_26248_;
                                        phi_26255_ = _e9660;
                                        if !(_e9660) {
                                            phi_26255_ = (_e9644.z > 1f);
                                        }
                                        let _e9665 = phi_26255_;
                                        if _e9665 {
                                            phi_41638_ = 1f;
                                            break;
                                        }
                                        let _e9668 = _e9610.xy;
                                        let _e9670 = global.member_23;
                                        let _e9671 = _e9670.zw;
                                        let _e9674 = global.member_25[3u];
                                        let _e9676 = (_e9668 + (_e9644.xy * _e9671));
                                        let _e9678 = global.member_22;
                                        let _e9679 = _e9678.xy;
                                        let _e9680 = (_e9679 * 0.5f);
                                        let _e9681 = (_e9668 + _e9680);
                                        let _e9683 = ((_e9668 + _e9671) - _e9680);
                                        let _e9688 = vec4<f32>(_e9681.x, _e9681.y, _e9683.x, _e9683.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e9692 = global.member_25[2u];
                                                let _e9693 = i32(_e9692);
                                                if (_e9693 > 0i) {
                                                    let _e9698 = global.member_10[3u];
                                                    let _e9706 = (fract((52.982918f * fract(dot((_e9495 + vec2((5.588238f * _e9698))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                    phi_41637_ = vec2<f32>(cos(_e9706), sin(_e9706));
                                                    phi_41635_ = 0f;
                                                    phi_41634_ = 0f;
                                                    phi_41633_ = 0i;
                                                    loop {
                                                        let _e9713 = phi_41637_;
                                                        let _e9715 = phi_41635_;
                                                        let _e9717 = phi_41634_;
                                                        let _e9719 = phi_41633_;
                                                        local_112 = _e9717;
                                                        local_113 = _e9715;
                                                        if (_e9719 < _e9693) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9723 = ((f32(_e9719) + 0.5f) * (1f / f32(_e9693)));
                                                            let _e9727 = (1f - (0.5f * _e9723));
                                                            let _e9732 = clamp((_e9676 + ((_e9713 * sqrt(_e9723)) * (_e9679 * _e9674))), _e9688.xy, _e9688.zw);
                                                            let _e9737 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9732.x, _e9732.y, _e9644.z).xy, _e9644.z);
                                                            phi_41637_ = vec2<f32>(((_e9713.x * -0.7373688f) - (_e9713.y * 0.6754903f)), ((_e9713.x * 0.6754903f) + (_e9713.y * -0.7373688f)));
                                                            phi_41635_ = (_e9715 + _e9727);
                                                            phi_41634_ = (_e9717 + (_e9727 * _e9737));
                                                            phi_41633_ = (_e9719 + 1i);
                                                        }
                                                    }
                                                    let _e9752 = local_112;
                                                    let _e9754 = local_113;
                                                    phi_41636_ = (_e9752 / _e9754);
                                                    break;
                                                }
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e9759 = global.member_22[2u];
                                                        let _e9760 = i32(_e9759);
                                                        if (_e9760 <= 0i) {
                                                            let _e9764 = clamp(_e9676, _e9688.xy, _e9688.zw);
                                                            let _e9769 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9764.x, _e9764.y, _e9644.z).xy, _e9644.z);
                                                            phi_41632_ = _e9769;
                                                            break;
                                                        }
                                                        let _e9771 = ((_e9676 / _e9679) + vec2<f32>(0.5f, 0.5f));
                                                        let _e9772 = floor(_e9771);
                                                        let _e9773 = (_e9771 - _e9772);
                                                        let _e9775 = (_e9760 == 1i);
                                                        if _e9775 {
                                                            let _e9776 = (_e9773 * 2f);
                                                            local_26[0i] = (vec2<f32>(3f, 3f) - _e9776);
                                                            local_26[1i] = (vec2<f32>(1f, 1f) + _e9776);
                                                            let _e9782 = local_26[0i];
                                                            local_27[0i] = (((vec2<f32>(2f, 2f) - _e9773) / _e9782) - vec2<f32>(1f, 1f));
                                                            let _e9786 = local_26[1i];
                                                            local_27[1i] = ((_e9773 / _e9786) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e9790 = (_e9773 * 3f);
                                                            local_26[0i] = (vec2<f32>(4f, 4f) - _e9790);
                                                            local_26[1i] = vec2<f32>(7f, 7f);
                                                            local_26[2i] = (vec2<f32>(1f, 1f) + _e9790);
                                                            let _e9798 = local_26[0i];
                                                            local_27[0i] = (((vec2<f32>(3f, 3f) - (_e9773 * 2f)) / _e9798) - vec2<f32>(2f, 2f));
                                                            let _e9803 = local_26[1i];
                                                            local_27[1i] = ((vec2<f32>(3f, 3f) + _e9773) / _e9803);
                                                            let _e9806 = local_26[2i];
                                                            local_27[2i] = ((_e9773 / _e9806) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e9811 = select(3i, 2i, _e9775);
                                                        phi_41625_ = 0f;
                                                        phi_41622_ = 0i;
                                                        loop {
                                                            let _e9813 = phi_41625_;
                                                            let _e9815 = phi_41622_;
                                                            local_114 = _e9813;
                                                            if (_e9815 < _e9811) {
                                                                phi_41631_ = _e9813;
                                                                phi_41628_ = 0i;
                                                                loop {
                                                                    let _e9818 = phi_41631_;
                                                                    let _e9820 = phi_41628_;
                                                                    local_156 = _e9818;
                                                                    if (_e9820 < _e9811) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e9824 = local_27[_e9820][0u];
                                                                        let _e9827 = local_27[_e9815][1u];
                                                                        let _e9833 = clamp((_e9679 * ((_e9772 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9824, _e9827))), _e9688.xy, _e9688.zw);
                                                                        let _e9836 = local_26[_e9820][0u];
                                                                        let _e9839 = local_26[_e9815][1u];
                                                                        let _e9845 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9833.x, _e9833.y, _e9644.z).xy, _e9644.z);
                                                                        phi_41631_ = (_e9818 + ((_e9836 * _e9839) * _e9845));
                                                                        phi_41628_ = (_e9820 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e15338 = local_156;
                                                                phi_41625_ = _e15338;
                                                                phi_41622_ = (_e9815 + 1i);
                                                            }
                                                        }
                                                        let _e9851 = local_114;
                                                        phi_41632_ = (_e9851 * select(0.0069444445f, 0.0625f, _e9775));
                                                        break;
                                                    }
                                                }
                                                let _e9854 = phi_41632_;
                                                phi_41636_ = _e9854;
                                                break;
                                            }
                                        }
                                        let _e9856 = phi_41636_;
                                        phi_41638_ = _e9856;
                                        break;
                                    }
                                    let _e9857 = (_e9566 - _e9606);
                                    let _e9860 = global.member_21[3u];
                                    if (_e9857 >= u32(_e9860)) {
                                        phi_41638_ = 1f;
                                        break;
                                    }
                                    let _e9865 = global.member_27[_e9857];
                                    let _e9868 = global.member_28[_e9857];
                                    let _e9870 = _e9865.xyz;
                                    let _e9873 = (_e9865.w * length((_e1429 - _e9870)));
                                    let _e9876 = global.member_25[0u];
                                    let _e9882 = global.member_25[1u];
                                    let _e9886 = (((_e1429 + (_e1436 * (_e9873 * _e9876))) + (_e9580 * (_e9873 * _e9882))) - _e9870);
                                    let _e9887 = abs(_e9886);
                                    let _e9890 = (_e9887.x >= _e9887.y);
                                    phi_26327_ = _e9890;
                                    if _e9890 {
                                        phi_26327_ = (_e9887.x >= _e9887.z);
                                    }
                                    let _e9894 = phi_26327_;
                                    if _e9894 {
                                        phi_41604_ = select(1i, 0i, (_e9886.x > 0f));
                                        phi_41602_ = _e9887.x;
                                    } else {
                                        let _e9899 = (_e9887.y >= _e9887.z);
                                        if _e9899 {
                                            phi_41605_ = select(3i, 2i, (_e9886.y > 0f));
                                        } else {
                                            phi_41605_ = select(5i, 4i, (_e9886.z > 0f));
                                        }
                                        let _e9907 = phi_41605_;
                                        phi_41604_ = _e9907;
                                        phi_41602_ = select(_e9887.z, _e9887.y, _e9899);
                                    }
                                    let _e9910 = phi_41604_;
                                    let _e9912 = phi_41602_;
                                    if (_e9912 <= 0f) {
                                        phi_41638_ = 1f;
                                        break;
                                    }
                                    local_28 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e9915 = local_28[_e9910];
                                    local_29 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e9918 = local_29[_e9910];
                                    let _e9923 = global.member_24[2u];
                                    let _e9926 = (vec2<f32>(dot(_e9886, _e9915), dot(_e9886, _e9918)) / vec2((_e9912 * _e9923)));
                                    let _e9930 = (_e9868.z + (_e9868.w / _e9912));
                                    if (_e9930 > 1f) {
                                        phi_41638_ = 1f;
                                        break;
                                    }
                                    let _e9945 = global.member_24;
                                    let _e9946 = _e9945.xy;
                                    let _e9948 = (_e9868.xy + (vec2<f32>(f32((_e9910 - (i32(floor((f32(_e9910) / f32(3i)))) * 3i))), f32((_e9910 / 3i))) * _e9946));
                                    let _e9958 = global.member_25[3u];
                                    let _e9960 = (_e9948 + (vec2<f32>((0.5f + (0.5f * _e9926.x)), (0.5f - (0.5f * _e9926.y))) * _e9946));
                                    let _e9962 = global.member_22;
                                    let _e9963 = _e9962.xy;
                                    let _e9964 = (_e9963 * 0.5f);
                                    let _e9965 = (_e9948 + _e9964);
                                    let _e9967 = ((_e9948 + _e9946) - _e9964);
                                    let _e9972 = vec4<f32>(_e9965.x, _e9965.y, _e9967.x, _e9967.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e9976 = global.member_25[2u];
                                            let _e9977 = i32(_e9976);
                                            if (_e9977 > 0i) {
                                                let _e9982 = global.member_10[3u];
                                                let _e9990 = (fract((52.982918f * fract(dot((_e9495 + vec2((5.588238f * _e9982))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_41621_ = vec2<f32>(cos(_e9990), sin(_e9990));
                                                phi_41619_ = 0f;
                                                phi_41618_ = 0f;
                                                phi_41617_ = 0i;
                                                loop {
                                                    let _e9997 = phi_41621_;
                                                    let _e9999 = phi_41619_;
                                                    let _e10001 = phi_41618_;
                                                    let _e10003 = phi_41617_;
                                                    local_115 = _e10001;
                                                    local_116 = _e9999;
                                                    if (_e10003 < _e9977) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10007 = ((f32(_e10003) + 0.5f) * (1f / f32(_e9977)));
                                                        let _e10011 = (1f - (0.5f * _e10007));
                                                        let _e10016 = clamp((_e9960 + ((_e9997 * sqrt(_e10007)) * (_e9963 * _e9958))), _e9972.xy, _e9972.zw);
                                                        let _e10021 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10016.x, _e10016.y, _e9930).xy, _e9930);
                                                        phi_41621_ = vec2<f32>(((_e9997.x * -0.7373688f) - (_e9997.y * 0.6754903f)), ((_e9997.x * 0.6754903f) + (_e9997.y * -0.7373688f)));
                                                        phi_41619_ = (_e9999 + _e10011);
                                                        phi_41618_ = (_e10001 + (_e10011 * _e10021));
                                                        phi_41617_ = (_e10003 + 1i);
                                                    }
                                                }
                                                let _e10036 = local_115;
                                                let _e10038 = local_116;
                                                phi_41620_ = (_e10036 / _e10038);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e10043 = global.member_22[2u];
                                                    let _e10044 = i32(_e10043);
                                                    if (_e10044 <= 0i) {
                                                        let _e10048 = clamp(_e9960, _e9972.xy, _e9972.zw);
                                                        let _e10053 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10048.x, _e10048.y, _e9930).xy, _e9930);
                                                        phi_41616_ = _e10053;
                                                        break;
                                                    }
                                                    let _e10055 = ((_e9960 / _e9963) + vec2<f32>(0.5f, 0.5f));
                                                    let _e10056 = floor(_e10055);
                                                    let _e10057 = (_e10055 - _e10056);
                                                    let _e10059 = (_e10044 == 1i);
                                                    if _e10059 {
                                                        let _e10060 = (_e10057 * 2f);
                                                        local_24[0i] = (vec2<f32>(3f, 3f) - _e10060);
                                                        local_24[1i] = (vec2<f32>(1f, 1f) + _e10060);
                                                        let _e10066 = local_24[0i];
                                                        local_25[0i] = (((vec2<f32>(2f, 2f) - _e10057) / _e10066) - vec2<f32>(1f, 1f));
                                                        let _e10070 = local_24[1i];
                                                        local_25[1i] = ((_e10057 / _e10070) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e10074 = (_e10057 * 3f);
                                                        local_24[0i] = (vec2<f32>(4f, 4f) - _e10074);
                                                        local_24[1i] = vec2<f32>(7f, 7f);
                                                        local_24[2i] = (vec2<f32>(1f, 1f) + _e10074);
                                                        let _e10082 = local_24[0i];
                                                        local_25[0i] = (((vec2<f32>(3f, 3f) - (_e10057 * 2f)) / _e10082) - vec2<f32>(2f, 2f));
                                                        let _e10087 = local_24[1i];
                                                        local_25[1i] = ((vec2<f32>(3f, 3f) + _e10057) / _e10087);
                                                        let _e10090 = local_24[2i];
                                                        local_25[2i] = ((_e10057 / _e10090) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e10095 = select(3i, 2i, _e10059);
                                                    phi_41609_ = 0f;
                                                    phi_41606_ = 0i;
                                                    loop {
                                                        let _e10097 = phi_41609_;
                                                        let _e10099 = phi_41606_;
                                                        local_117 = _e10097;
                                                        if (_e10099 < _e10095) {
                                                            phi_41615_ = _e10097;
                                                            phi_41612_ = 0i;
                                                            loop {
                                                                let _e10102 = phi_41615_;
                                                                let _e10104 = phi_41612_;
                                                                local_157 = _e10102;
                                                                if (_e10104 < _e10095) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e10108 = local_25[_e10104][0u];
                                                                    let _e10111 = local_25[_e10099][1u];
                                                                    let _e10117 = clamp((_e9963 * ((_e10056 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10108, _e10111))), _e9972.xy, _e9972.zw);
                                                                    let _e10120 = local_24[_e10104][0u];
                                                                    let _e10123 = local_24[_e10099][1u];
                                                                    let _e10129 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10117.x, _e10117.y, _e9930).xy, _e9930);
                                                                    phi_41615_ = (_e10102 + ((_e10120 * _e10123) * _e10129));
                                                                    phi_41612_ = (_e10104 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15357 = local_157;
                                                            phi_41609_ = _e15357;
                                                            phi_41606_ = (_e10099 + 1i);
                                                        }
                                                    }
                                                    let _e10135 = local_117;
                                                    phi_41616_ = (_e10135 * select(0.0069444445f, 0.0625f, _e10059));
                                                    break;
                                                }
                                            }
                                            let _e10138 = phi_41616_;
                                            phi_41620_ = _e10138;
                                            break;
                                        }
                                    }
                                    let _e10140 = phi_41620_;
                                    phi_41638_ = _e10140;
                                    break;
                                }
                            }
                            let _e10142 = phi_41638_;
                            phi_41639_ = _e10142;
                        } else {
                            phi_41639_ = 1f;
                        }
                        let _e10144 = phi_41639_;
                        let _e10146 = dot(_e8578, _e9580);
                        let _e10148 = vec3<f32>(dot(_e8571, _e9580), _e10146, dot(_e8585, _e9580));
                        if _e8522 {
                            let _e10149 = clamp(_e10148, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e10153 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e10149 * _e10149)), vec3<f32>(0f, 0f, 0f)));
                            phi_41641_ = vec3<f32>(0f, 0f, 0f);
                            phi_41640_ = 0i;
                            loop {
                                let _e10155 = phi_41641_;
                                let _e10157 = phi_41640_;
                                local_118 = _e10155;
                                if (_e10157 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e10162 = local_3[_e10157];
                                    let _e10165 = local_2[_e10157];
                                    let _e10169 = local_3[_e10157];
                                    let _e10171 = local_2[_e10157];
                                    let _e10179 = local_1[_e10157];
                                    let _e10182 = local[_e10157];
                                    let _e10186 = local_1[_e10157];
                                    let _e10188 = local[_e10157];
                                    phi_41641_ = (_e10155 + ((((max(_e10149, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e10149 * _e10162) - (_e10153 * _e10165)), vec3<f32>(0f, 0f, 0f)) + max(((_e10149 * _e10169) + (_e10153 * _e10171)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e10149 * _e10179) - (_e10153 * _e10182)), vec3<f32>(0f, 0f, 0f)) + max(((_e10149 * _e10186) + (_e10153 * _e10188)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e10157 == 0i))));
                                    phi_41640_ = (_e10157 + 1i);
                                }
                            }
                            let _e10202 = local_118;
                            phi_41642_ = mix(max(_e10148, vec3<f32>(0f, 0f, 0f)), _e10202, _e8510);
                        } else {
                            phi_41642_ = vec3(max(_e10146, 0f));
                        }
                        let _e10207 = phi_41642_;
                        let _e10210 = (_e9548 + ((_e10207 * _e9601) * _e10144));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e10213 = normalize((_e9580 + _e1431));
                                let _e10215 = clamp(dot(_e8499, _e9580), 0f, 1f);
                                if (_e10215 <= 0f) {
                                    phi_41690_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e10218 = clamp(dot(_e8499, _e10213), 0f, 1f);
                                let _e10228 = global_24.member_2[0u];
                                let _e10230 = clamp((_e4470 * _e10228), 0.045f, 1f);
                                let _e10231 = (_e10230 * _e10230);
                                let _e10232 = (_e10231 * _e10231);
                                let _e10233 = (_e10218 * _e10218);
                                let _e10236 = ((_e10233 * (_e10232 - 1f)) + 1f);
                                let _e10240 = (_e8501 * _e8501);
                                let _e10241 = (1f - _e10232);
                                let _e10246 = (_e10215 * _e10215);
                                let _e10254 = ((_e10232 / ((3.1415927f * _e10236) * _e10236)) * (0.5f / max(((_e10215 * sqrt(((_e10240 * _e10241) + _e10232))) + (_e8501 * sqrt(((_e10246 * _e10241) + _e10232)))), 0.00001f)));
                                let _e10257 = global_24.member_2[3u];
                                phi_41689_ = _e10254;
                                if (_e10257 > 0.5f) {
                                    let _e10261 = global_24.member_2[1u];
                                    let _e10263 = clamp((_e4470 * _e10261), 0.045f, 1f);
                                    let _e10264 = (_e10263 * _e10263);
                                    let _e10265 = (_e10264 * _e10264);
                                    let _e10268 = ((_e10233 * (_e10265 - 1f)) + 1f);
                                    let _e10272 = (1f - _e10265);
                                    let _e10287 = global_24.member_2[2u];
                                    phi_41689_ = mix(_e10254, ((_e10265 / ((3.1415927f * _e10268) * _e10268)) * (0.5f / max(((_e10215 * sqrt(((_e10240 * _e10272) + _e10265))) + (_e8501 * sqrt(((_e10246 * _e10272) + _e10265)))), 0.00001f))), _e10287);
                                }
                                let _e10290 = phi_41689_;
                                phi_41690_ = ((_e8505 + ((vec3<f32>(1f, 1f, 1f) - _e8505) * pow((1f - clamp(dot(_e1431, _e10213), 0f, 1f)), 5f))) * ((_e10290 * 3.1415927f) * _e10215));
                                break;
                            }
                        }
                        let _e10295 = phi_41690_;
                        local_154 = (_e9546 + ((_e10295 * _e9601) * _e10144));
                        phi_23184_ = _e8528;
                        if _e8528 {
                            phi_23184_ = (dot(_e1436, _e9580) < 0.1f);
                        }
                        let _e10302 = phi_23184_;
                        phi_43487_ = _e10210;
                        if _e10302 {
                            if _e1439 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e10306 = global.member_21[2u];
                                        let _e10309 = global.member_21[3u];
                                        if (_e9566 >= u32((_e10306 + _e10309))) {
                                            let _e10316 = global_24.member_1[1u];
                                            let _e10319 = ((1200f / _e8539) / (0.6f + (6f * _e10316)));
                                            let _e10321 = (-(_e10319) * _e10319);
                                            phi_41833_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e10321 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e10321 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e10321 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e10321 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e10321 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e10321 * 0.13495277f))));
                                            break;
                                        }
                                        let _e10346 = (_e1429 - (_e1436 * 0.004f));
                                        let _e10348 = (_e10346 + (_e9580 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e10350 = u32(_e10306);
                                                let _e10351 = (_e9566 < _e10350);
                                                local_125 = _e10351;
                                                local_129 = _e10350;
                                                if _e10351 {
                                                    let _e10354 = global.member_26[_e9566];
                                                    let _e10357 = global.member_15[_e9566];
                                                    let _e10366 = (_e10354.z * max((_e10357 * vec4<f32>(_e10348.x, _e10348.y, _e10348.z, 1f)).w, 0f));
                                                    let _e10369 = global.member_25[0u];
                                                    let _e10375 = global.member_25[1u];
                                                    let _e10378 = ((_e10348 + (_e1436 * (_e10366 * _e10369))) + (_e9580 * (_e10366 * _e10375)));
                                                    let _e10383 = (_e10357 * vec4<f32>(_e10378.x, _e10378.y, _e10378.z, 1f));
                                                    if (_e10383.w <= 0f) {
                                                        phi_41752_ = 1f;
                                                        break;
                                                    }
                                                    let _e10388 = (_e10383.xyz / vec3(_e10383.w));
                                                    let _e10390 = (_e10388.x < 0f);
                                                    phi_27701_ = _e10390;
                                                    if !(_e10390) {
                                                        phi_27701_ = (_e10388.x > 1f);
                                                    }
                                                    let _e10394 = phi_27701_;
                                                    phi_27708_ = _e10394;
                                                    if !(_e10394) {
                                                        phi_27708_ = (_e10388.y < 0f);
                                                    }
                                                    let _e10399 = phi_27708_;
                                                    phi_27715_ = _e10399;
                                                    if !(_e10399) {
                                                        phi_27715_ = (_e10388.y > 1f);
                                                    }
                                                    let _e10404 = phi_27715_;
                                                    phi_27722_ = _e10404;
                                                    if !(_e10404) {
                                                        phi_27722_ = (_e10388.z > 1f);
                                                    }
                                                    let _e10409 = phi_27722_;
                                                    if _e10409 {
                                                        phi_41752_ = 1f;
                                                        break;
                                                    }
                                                    let _e10412 = _e10354.xy;
                                                    let _e10414 = global.member_23;
                                                    let _e10415 = _e10414.zw;
                                                    let _e10418 = global.member_25[3u];
                                                    let _e10420 = (_e10412 + (_e10388.xy * _e10415));
                                                    let _e10422 = global.member_22;
                                                    let _e10423 = _e10422.xy;
                                                    let _e10424 = (_e10423 * 0.5f);
                                                    let _e10425 = (_e10412 + _e10424);
                                                    let _e10427 = ((_e10412 + _e10415) - _e10424);
                                                    let _e10432 = vec4<f32>(_e10425.x, _e10425.y, _e10427.x, _e10427.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e10436 = global.member_25[2u];
                                                            let _e10437 = i32(_e10436);
                                                            if (_e10437 > 0i) {
                                                                let _e10442 = global.member_10[3u];
                                                                let _e10450 = (fract((52.982918f * fract(dot((_e9495 + vec2((5.588238f * _e10442))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                phi_41751_ = vec2<f32>(cos(_e10450), sin(_e10450));
                                                                phi_41749_ = 0f;
                                                                phi_41748_ = 0f;
                                                                phi_41747_ = 0i;
                                                                loop {
                                                                    let _e10457 = phi_41751_;
                                                                    let _e10459 = phi_41749_;
                                                                    let _e10461 = phi_41748_;
                                                                    let _e10463 = phi_41747_;
                                                                    local_119 = _e10461;
                                                                    local_120 = _e10459;
                                                                    if (_e10463 < _e10437) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e10467 = ((f32(_e10463) + 0.5f) * (1f / f32(_e10437)));
                                                                        let _e10471 = (1f - (0.5f * _e10467));
                                                                        let _e10476 = clamp((_e10420 + ((_e10457 * sqrt(_e10467)) * (_e10423 * _e10418))), _e10432.xy, _e10432.zw);
                                                                        let _e10481 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10476.x, _e10476.y, _e10388.z).xy, _e10388.z);
                                                                        phi_41751_ = vec2<f32>(((_e10457.x * -0.7373688f) - (_e10457.y * 0.6754903f)), ((_e10457.x * 0.6754903f) + (_e10457.y * -0.7373688f)));
                                                                        phi_41749_ = (_e10459 + _e10471);
                                                                        phi_41748_ = (_e10461 + (_e10471 * _e10481));
                                                                        phi_41747_ = (_e10463 + 1i);
                                                                    }
                                                                }
                                                                let _e10496 = local_119;
                                                                let _e10498 = local_120;
                                                                phi_41750_ = (_e10496 / _e10498);
                                                                break;
                                                            }
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e10503 = global.member_22[2u];
                                                                    let _e10504 = i32(_e10503);
                                                                    if (_e10504 <= 0i) {
                                                                        let _e10508 = clamp(_e10420, _e10432.xy, _e10432.zw);
                                                                        let _e10513 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10508.x, _e10508.y, _e10388.z).xy, _e10388.z);
                                                                        phi_41746_ = _e10513;
                                                                        break;
                                                                    }
                                                                    let _e10515 = ((_e10420 / _e10423) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e10516 = floor(_e10515);
                                                                    let _e10517 = (_e10515 - _e10516);
                                                                    let _e10519 = (_e10504 == 1i);
                                                                    if _e10519 {
                                                                        let _e10520 = (_e10517 * 2f);
                                                                        local_18[0i] = (vec2<f32>(3f, 3f) - _e10520);
                                                                        local_18[1i] = (vec2<f32>(1f, 1f) + _e10520);
                                                                        let _e10526 = local_18[0i];
                                                                        local_19[0i] = (((vec2<f32>(2f, 2f) - _e10517) / _e10526) - vec2<f32>(1f, 1f));
                                                                        let _e10530 = local_18[1i];
                                                                        local_19[1i] = ((_e10517 / _e10530) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e10534 = (_e10517 * 3f);
                                                                        local_18[0i] = (vec2<f32>(4f, 4f) - _e10534);
                                                                        local_18[1i] = vec2<f32>(7f, 7f);
                                                                        local_18[2i] = (vec2<f32>(1f, 1f) + _e10534);
                                                                        let _e10542 = local_18[0i];
                                                                        local_19[0i] = (((vec2<f32>(3f, 3f) - (_e10517 * 2f)) / _e10542) - vec2<f32>(2f, 2f));
                                                                        let _e10547 = local_18[1i];
                                                                        local_19[1i] = ((vec2<f32>(3f, 3f) + _e10517) / _e10547);
                                                                        let _e10550 = local_18[2i];
                                                                        local_19[2i] = ((_e10517 / _e10550) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e10555 = select(3i, 2i, _e10519);
                                                                    phi_41739_ = 0f;
                                                                    phi_41736_ = 0i;
                                                                    loop {
                                                                        let _e10557 = phi_41739_;
                                                                        let _e10559 = phi_41736_;
                                                                        local_121 = _e10557;
                                                                        if (_e10559 < _e10555) {
                                                                            phi_41745_ = _e10557;
                                                                            phi_41742_ = 0i;
                                                                            loop {
                                                                                let _e10562 = phi_41745_;
                                                                                let _e10564 = phi_41742_;
                                                                                local_158 = _e10562;
                                                                                if (_e10564 < _e10555) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e10568 = local_19[_e10564][0u];
                                                                                    let _e10571 = local_19[_e10559][1u];
                                                                                    let _e10577 = clamp((_e10423 * ((_e10516 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10568, _e10571))), _e10432.xy, _e10432.zw);
                                                                                    let _e10580 = local_18[_e10564][0u];
                                                                                    let _e10583 = local_18[_e10559][1u];
                                                                                    let _e10589 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10577.x, _e10577.y, _e10388.z).xy, _e10388.z);
                                                                                    phi_41745_ = (_e10562 + ((_e10580 * _e10583) * _e10589));
                                                                                    phi_41742_ = (_e10564 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e15385 = local_158;
                                                                            phi_41739_ = _e15385;
                                                                            phi_41736_ = (_e10559 + 1i);
                                                                        }
                                                                    }
                                                                    let _e10595 = local_121;
                                                                    phi_41746_ = (_e10595 * select(0.0069444445f, 0.0625f, _e10519));
                                                                    break;
                                                                }
                                                            }
                                                            let _e10598 = phi_41746_;
                                                            phi_41750_ = _e10598;
                                                            break;
                                                        }
                                                    }
                                                    let _e10600 = phi_41750_;
                                                    phi_41752_ = _e10600;
                                                    break;
                                                }
                                                let _e10601 = (_e9566 - _e10350);
                                                if (_e10601 >= u32(_e10309)) {
                                                    phi_41752_ = 1f;
                                                    break;
                                                }
                                                let _e10606 = global.member_27[_e10601];
                                                let _e10609 = global.member_28[_e10601];
                                                let _e10611 = _e10606.xyz;
                                                let _e10614 = (_e10606.w * length((_e10348 - _e10611)));
                                                let _e10617 = global.member_25[0u];
                                                let _e10623 = global.member_25[1u];
                                                let _e10627 = (((_e10348 + (_e1436 * (_e10614 * _e10617))) + (_e9580 * (_e10614 * _e10623))) - _e10611);
                                                let _e10628 = abs(_e10627);
                                                let _e10631 = (_e10628.x >= _e10628.y);
                                                phi_27794_ = _e10631;
                                                if _e10631 {
                                                    phi_27794_ = (_e10628.x >= _e10628.z);
                                                }
                                                let _e10635 = phi_27794_;
                                                if _e10635 {
                                                    phi_41718_ = select(1i, 0i, (_e10627.x > 0f));
                                                    phi_41716_ = _e10628.x;
                                                } else {
                                                    let _e10640 = (_e10628.y >= _e10628.z);
                                                    if _e10640 {
                                                        phi_41719_ = select(3i, 2i, (_e10627.y > 0f));
                                                    } else {
                                                        phi_41719_ = select(5i, 4i, (_e10627.z > 0f));
                                                    }
                                                    let _e10648 = phi_41719_;
                                                    phi_41718_ = _e10648;
                                                    phi_41716_ = select(_e10628.z, _e10628.y, _e10640);
                                                }
                                                let _e10651 = phi_41718_;
                                                let _e10653 = phi_41716_;
                                                if (_e10653 <= 0f) {
                                                    phi_41752_ = 1f;
                                                    break;
                                                }
                                                local_20 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e10656 = local_20[_e10651];
                                                local_21 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e10659 = local_21[_e10651];
                                                let _e10664 = global.member_24[2u];
                                                let _e10667 = (vec2<f32>(dot(_e10627, _e10656), dot(_e10627, _e10659)) / vec2((_e10653 * _e10664)));
                                                let _e10671 = (_e10609.z + (_e10609.w / _e10653));
                                                if (_e10671 > 1f) {
                                                    phi_41752_ = 1f;
                                                    break;
                                                }
                                                let _e10686 = global.member_24;
                                                let _e10687 = _e10686.xy;
                                                let _e10689 = (_e10609.xy + (vec2<f32>(f32((_e10651 - (i32(floor((f32(_e10651) / f32(3i)))) * 3i))), f32((_e10651 / 3i))) * _e10687));
                                                let _e10699 = global.member_25[3u];
                                                let _e10701 = (_e10689 + (vec2<f32>((0.5f + (0.5f * _e10667.x)), (0.5f - (0.5f * _e10667.y))) * _e10687));
                                                let _e10703 = global.member_22;
                                                let _e10704 = _e10703.xy;
                                                let _e10705 = (_e10704 * 0.5f);
                                                let _e10706 = (_e10689 + _e10705);
                                                let _e10708 = ((_e10689 + _e10687) - _e10705);
                                                let _e10713 = vec4<f32>(_e10706.x, _e10706.y, _e10708.x, _e10708.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e10717 = global.member_25[2u];
                                                        let _e10718 = i32(_e10717);
                                                        if (_e10718 > 0i) {
                                                            let _e10723 = global.member_10[3u];
                                                            let _e10731 = (fract((52.982918f * fract(dot((_e9495 + vec2((5.588238f * _e10723))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                            phi_41735_ = vec2<f32>(cos(_e10731), sin(_e10731));
                                                            phi_41733_ = 0f;
                                                            phi_41732_ = 0f;
                                                            phi_41731_ = 0i;
                                                            loop {
                                                                let _e10738 = phi_41735_;
                                                                let _e10740 = phi_41733_;
                                                                let _e10742 = phi_41732_;
                                                                let _e10744 = phi_41731_;
                                                                local_122 = _e10742;
                                                                local_123 = _e10740;
                                                                if (_e10744 < _e10718) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e10748 = ((f32(_e10744) + 0.5f) * (1f / f32(_e10718)));
                                                                    let _e10752 = (1f - (0.5f * _e10748));
                                                                    let _e10757 = clamp((_e10701 + ((_e10738 * sqrt(_e10748)) * (_e10704 * _e10699))), _e10713.xy, _e10713.zw);
                                                                    let _e10762 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10757.x, _e10757.y, _e10671).xy, _e10671);
                                                                    phi_41735_ = vec2<f32>(((_e10738.x * -0.7373688f) - (_e10738.y * 0.6754903f)), ((_e10738.x * 0.6754903f) + (_e10738.y * -0.7373688f)));
                                                                    phi_41733_ = (_e10740 + _e10752);
                                                                    phi_41732_ = (_e10742 + (_e10752 * _e10762));
                                                                    phi_41731_ = (_e10744 + 1i);
                                                                }
                                                            }
                                                            let _e10777 = local_122;
                                                            let _e10779 = local_123;
                                                            phi_41734_ = (_e10777 / _e10779);
                                                            break;
                                                        }
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e10784 = global.member_22[2u];
                                                                let _e10785 = i32(_e10784);
                                                                if (_e10785 <= 0i) {
                                                                    let _e10789 = clamp(_e10701, _e10713.xy, _e10713.zw);
                                                                    let _e10794 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10789.x, _e10789.y, _e10671).xy, _e10671);
                                                                    phi_41730_ = _e10794;
                                                                    break;
                                                                }
                                                                let _e10796 = ((_e10701 / _e10704) + vec2<f32>(0.5f, 0.5f));
                                                                let _e10797 = floor(_e10796);
                                                                let _e10798 = (_e10796 - _e10797);
                                                                let _e10800 = (_e10785 == 1i);
                                                                if _e10800 {
                                                                    let _e10801 = (_e10798 * 2f);
                                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e10801);
                                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e10801);
                                                                    let _e10807 = local_16[0i];
                                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e10798) / _e10807) - vec2<f32>(1f, 1f));
                                                                    let _e10811 = local_16[1i];
                                                                    local_17[1i] = ((_e10798 / _e10811) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e10815 = (_e10798 * 3f);
                                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e10815);
                                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e10815);
                                                                    let _e10823 = local_16[0i];
                                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e10798 * 2f)) / _e10823) - vec2<f32>(2f, 2f));
                                                                    let _e10828 = local_16[1i];
                                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e10798) / _e10828);
                                                                    let _e10831 = local_16[2i];
                                                                    local_17[2i] = ((_e10798 / _e10831) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e10836 = select(3i, 2i, _e10800);
                                                                phi_41723_ = 0f;
                                                                phi_41720_ = 0i;
                                                                loop {
                                                                    let _e10838 = phi_41723_;
                                                                    let _e10840 = phi_41720_;
                                                                    local_124 = _e10838;
                                                                    if (_e10840 < _e10836) {
                                                                        phi_41729_ = _e10838;
                                                                        phi_41726_ = 0i;
                                                                        loop {
                                                                            let _e10843 = phi_41729_;
                                                                            let _e10845 = phi_41726_;
                                                                            local_159 = _e10843;
                                                                            if (_e10845 < _e10836) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e10849 = local_17[_e10845][0u];
                                                                                let _e10852 = local_17[_e10840][1u];
                                                                                let _e10858 = clamp((_e10704 * ((_e10797 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10849, _e10852))), _e10713.xy, _e10713.zw);
                                                                                let _e10861 = local_16[_e10845][0u];
                                                                                let _e10864 = local_16[_e10840][1u];
                                                                                let _e10870 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10858.x, _e10858.y, _e10671).xy, _e10671);
                                                                                phi_41729_ = (_e10843 + ((_e10861 * _e10864) * _e10870));
                                                                                phi_41726_ = (_e10845 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e15404 = local_159;
                                                                        phi_41723_ = _e15404;
                                                                        phi_41720_ = (_e10840 + 1i);
                                                                    }
                                                                }
                                                                let _e10876 = local_124;
                                                                phi_41730_ = (_e10876 * select(0.0069444445f, 0.0625f, _e10800));
                                                                break;
                                                            }
                                                        }
                                                        let _e10879 = phi_41730_;
                                                        phi_41734_ = _e10879;
                                                        break;
                                                    }
                                                }
                                                let _e10881 = phi_41734_;
                                                phi_41752_ = _e10881;
                                                break;
                                            }
                                        }
                                        let _e10883 = phi_41752_;
                                        if (_e10883 <= 0f) {
                                            phi_41833_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_41755_ = vec3<f32>(1f, 1f, 1f);
                                        phi_41754_ = vec3<f32>(0f, 0f, 0f);
                                        phi_41753_ = 0i;
                                        loop {
                                            let _e10886 = phi_41755_;
                                            let _e10888 = phi_41754_;
                                            let _e10890 = phi_41753_;
                                            local_164 = _e10888;
                                            if (_e10890 < 4i) {
                                                local_22 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e10893 = local_22[_e10890];
                                                let _e10897 = global_24.member_1[1u];
                                                let _e10900 = ((_e10893 * 1000f) / (0.6f + (6f * _e10897)));
                                                let _e10902 = (-(_e10900) * _e10900);
                                                let _e10925 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e10902 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e10902 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e10902 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e10902 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e10902 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e10902 * 0.13495277f))));
                                                local_23 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e10928 = local_23[_e10890];
                                                let _e10930 = (_e10346 + (_e9580 * _e10928));
                                                local_160 = _e10925;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e10933 = local_125;
                                                        if _e10933 {
                                                            let _e10936 = global.member_26[_e9566];
                                                            let _e10939 = global.member_15[_e9566];
                                                            let _e10948 = (_e10936.z * max((_e10939 * vec4<f32>(_e10930.x, _e10930.y, _e10930.z, 1f)).w, 0f));
                                                            let _e10951 = global.member_25[0u];
                                                            let _e10957 = global.member_25[1u];
                                                            let _e10960 = ((_e10930 + (_e1436 * (_e10948 * _e10951))) + (_e9580 * (_e10948 * _e10957)));
                                                            let _e10965 = (_e10939 * vec4<f32>(_e10960.x, _e10960.y, _e10960.z, 1f));
                                                            if (_e10965.w <= 0f) {
                                                                phi_41792_ = 1f;
                                                                break;
                                                            }
                                                            let _e10970 = (_e10965.xyz / vec3(_e10965.w));
                                                            let _e10972 = (_e10970.x < 0f);
                                                            phi_28764_ = _e10972;
                                                            if !(_e10972) {
                                                                phi_28764_ = (_e10970.x > 1f);
                                                            }
                                                            let _e10976 = phi_28764_;
                                                            phi_28771_ = _e10976;
                                                            if !(_e10976) {
                                                                phi_28771_ = (_e10970.y < 0f);
                                                            }
                                                            let _e10981 = phi_28771_;
                                                            phi_28778_ = _e10981;
                                                            if !(_e10981) {
                                                                phi_28778_ = (_e10970.y > 1f);
                                                            }
                                                            let _e10986 = phi_28778_;
                                                            phi_28785_ = _e10986;
                                                            if !(_e10986) {
                                                                phi_28785_ = (_e10970.z > 1f);
                                                            }
                                                            let _e10991 = phi_28785_;
                                                            if _e10991 {
                                                                phi_41792_ = 1f;
                                                                break;
                                                            }
                                                            let _e10994 = _e10936.xy;
                                                            let _e10996 = global.member_23;
                                                            let _e10997 = _e10996.zw;
                                                            let _e11000 = global.member_25[3u];
                                                            let _e11002 = (_e10994 + (_e10970.xy * _e10997));
                                                            let _e11004 = global.member_22;
                                                            let _e11005 = _e11004.xy;
                                                            let _e11006 = (_e11005 * 0.5f);
                                                            let _e11007 = (_e10994 + _e11006);
                                                            let _e11009 = ((_e10994 + _e10997) - _e11006);
                                                            let _e11014 = vec4<f32>(_e11007.x, _e11007.y, _e11009.x, _e11009.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e11018 = global.member_25[2u];
                                                                    let _e11019 = i32(_e11018);
                                                                    if (_e11019 > 0i) {
                                                                        let _e11024 = global.member_10[3u];
                                                                        let _e11032 = (fract((52.982918f * fract(dot((_e9495 + vec2((5.588238f * _e11024))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                        phi_41791_ = vec2<f32>(cos(_e11032), sin(_e11032));
                                                                        phi_41789_ = 0f;
                                                                        phi_41788_ = 0f;
                                                                        phi_41787_ = 0i;
                                                                        loop {
                                                                            let _e11039 = phi_41791_;
                                                                            let _e11041 = phi_41789_;
                                                                            let _e11043 = phi_41788_;
                                                                            let _e11045 = phi_41787_;
                                                                            local_126 = _e11043;
                                                                            local_127 = _e11041;
                                                                            if (_e11045 < _e11019) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e11049 = ((f32(_e11045) + 0.5f) * (1f / f32(_e11019)));
                                                                                let _e11053 = (1f - (0.5f * _e11049));
                                                                                let _e11058 = clamp((_e11002 + ((_e11039 * sqrt(_e11049)) * (_e11005 * _e11000))), _e11014.xy, _e11014.zw);
                                                                                let _e11063 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11058.x, _e11058.y, _e10970.z).xy, _e10970.z);
                                                                                phi_41791_ = vec2<f32>(((_e11039.x * -0.7373688f) - (_e11039.y * 0.6754903f)), ((_e11039.x * 0.6754903f) + (_e11039.y * -0.7373688f)));
                                                                                phi_41789_ = (_e11041 + _e11053);
                                                                                phi_41788_ = (_e11043 + (_e11053 * _e11063));
                                                                                phi_41787_ = (_e11045 + 1i);
                                                                            }
                                                                        }
                                                                        let _e11078 = local_126;
                                                                        let _e11080 = local_127;
                                                                        phi_41790_ = (_e11078 / _e11080);
                                                                        break;
                                                                    }
                                                                    switch bitcast<i32>(0u) {
                                                                        default: {
                                                                            let _e11085 = global.member_22[2u];
                                                                            let _e11086 = i32(_e11085);
                                                                            if (_e11086 <= 0i) {
                                                                                let _e11090 = clamp(_e11002, _e11014.xy, _e11014.zw);
                                                                                let _e11095 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11090.x, _e11090.y, _e10970.z).xy, _e10970.z);
                                                                                phi_41786_ = _e11095;
                                                                                break;
                                                                            }
                                                                            let _e11097 = ((_e11002 / _e11005) + vec2<f32>(0.5f, 0.5f));
                                                                            let _e11098 = floor(_e11097);
                                                                            let _e11099 = (_e11097 - _e11098);
                                                                            let _e11101 = (_e11086 == 1i);
                                                                            if _e11101 {
                                                                                let _e11102 = (_e11099 * 2f);
                                                                                local_12[0i] = (vec2<f32>(3f, 3f) - _e11102);
                                                                                local_12[1i] = (vec2<f32>(1f, 1f) + _e11102);
                                                                                let _e11108 = local_12[0i];
                                                                                local_13[0i] = (((vec2<f32>(2f, 2f) - _e11099) / _e11108) - vec2<f32>(1f, 1f));
                                                                                let _e11112 = local_12[1i];
                                                                                local_13[1i] = ((_e11099 / _e11112) + vec2<f32>(1f, 1f));
                                                                            } else {
                                                                                let _e11116 = (_e11099 * 3f);
                                                                                local_12[0i] = (vec2<f32>(4f, 4f) - _e11116);
                                                                                local_12[1i] = vec2<f32>(7f, 7f);
                                                                                local_12[2i] = (vec2<f32>(1f, 1f) + _e11116);
                                                                                let _e11124 = local_12[0i];
                                                                                local_13[0i] = (((vec2<f32>(3f, 3f) - (_e11099 * 2f)) / _e11124) - vec2<f32>(2f, 2f));
                                                                                let _e11129 = local_12[1i];
                                                                                local_13[1i] = ((vec2<f32>(3f, 3f) + _e11099) / _e11129);
                                                                                let _e11132 = local_12[2i];
                                                                                local_13[2i] = ((_e11099 / _e11132) + vec2<f32>(2f, 2f));
                                                                            }
                                                                            let _e11137 = select(3i, 2i, _e11101);
                                                                            phi_41779_ = 0f;
                                                                            phi_41776_ = 0i;
                                                                            loop {
                                                                                let _e11139 = phi_41779_;
                                                                                let _e11141 = phi_41776_;
                                                                                local_128 = _e11139;
                                                                                if (_e11141 < _e11137) {
                                                                                    phi_41785_ = _e11139;
                                                                                    phi_41782_ = 0i;
                                                                                    loop {
                                                                                        let _e11144 = phi_41785_;
                                                                                        let _e11146 = phi_41782_;
                                                                                        local_162 = _e11144;
                                                                                        if (_e11146 < _e11137) {
                                                                                            continue;
                                                                                        } else {
                                                                                            break;
                                                                                        }
                                                                                        continuing {
                                                                                            let _e11150 = local_13[_e11146][0u];
                                                                                            let _e11153 = local_13[_e11141][1u];
                                                                                            let _e11159 = clamp((_e11005 * ((_e11098 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e11150, _e11153))), _e11014.xy, _e11014.zw);
                                                                                            let _e11162 = local_12[_e11146][0u];
                                                                                            let _e11165 = local_12[_e11141][1u];
                                                                                            let _e11171 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11159.x, _e11159.y, _e10970.z).xy, _e10970.z);
                                                                                            phi_41785_ = (_e11144 + ((_e11162 * _e11165) * _e11171));
                                                                                            phi_41782_ = (_e11146 + 1i);
                                                                                        }
                                                                                    }
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e15432 = local_162;
                                                                                    phi_41779_ = _e15432;
                                                                                    phi_41776_ = (_e11141 + 1i);
                                                                                }
                                                                            }
                                                                            let _e11177 = local_128;
                                                                            phi_41786_ = (_e11177 * select(0.0069444445f, 0.0625f, _e11101));
                                                                            break;
                                                                        }
                                                                    }
                                                                    let _e11180 = phi_41786_;
                                                                    phi_41790_ = _e11180;
                                                                    break;
                                                                }
                                                            }
                                                            let _e11182 = phi_41790_;
                                                            phi_41792_ = _e11182;
                                                            break;
                                                        }
                                                        let _e11184 = local_129;
                                                        let _e11185 = (_e9566 - _e11184);
                                                        if (_e11185 >= u32(_e10309)) {
                                                            phi_41792_ = 1f;
                                                            break;
                                                        }
                                                        let _e11190 = global.member_27[_e11185];
                                                        let _e11193 = global.member_28[_e11185];
                                                        let _e11195 = _e11190.xyz;
                                                        let _e11198 = (_e11190.w * length((_e10930 - _e11195)));
                                                        let _e11201 = global.member_25[0u];
                                                        let _e11207 = global.member_25[1u];
                                                        let _e11211 = (((_e10930 + (_e1436 * (_e11198 * _e11201))) + (_e9580 * (_e11198 * _e11207))) - _e11195);
                                                        let _e11212 = abs(_e11211);
                                                        let _e11215 = (_e11212.x >= _e11212.y);
                                                        phi_28857_ = _e11215;
                                                        if _e11215 {
                                                            phi_28857_ = (_e11212.x >= _e11212.z);
                                                        }
                                                        let _e11219 = phi_28857_;
                                                        if _e11219 {
                                                            phi_41758_ = select(1i, 0i, (_e11211.x > 0f));
                                                            phi_41756_ = _e11212.x;
                                                        } else {
                                                            let _e11224 = (_e11212.y >= _e11212.z);
                                                            if _e11224 {
                                                                phi_41759_ = select(3i, 2i, (_e11211.y > 0f));
                                                            } else {
                                                                phi_41759_ = select(5i, 4i, (_e11211.z > 0f));
                                                            }
                                                            let _e11232 = phi_41759_;
                                                            phi_41758_ = _e11232;
                                                            phi_41756_ = select(_e11212.z, _e11212.y, _e11224);
                                                        }
                                                        let _e11235 = phi_41758_;
                                                        let _e11237 = phi_41756_;
                                                        if (_e11237 <= 0f) {
                                                            phi_41792_ = 1f;
                                                            break;
                                                        }
                                                        local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e11240 = local_14[_e11235];
                                                        local_15 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e11243 = local_15[_e11235];
                                                        let _e11248 = global.member_24[2u];
                                                        let _e11251 = (vec2<f32>(dot(_e11211, _e11240), dot(_e11211, _e11243)) / vec2((_e11237 * _e11248)));
                                                        let _e11255 = (_e11193.z + (_e11193.w / _e11237));
                                                        if (_e11255 > 1f) {
                                                            phi_41792_ = 1f;
                                                            break;
                                                        }
                                                        let _e11270 = global.member_24;
                                                        let _e11271 = _e11270.xy;
                                                        let _e11273 = (_e11193.xy + (vec2<f32>(f32((_e11235 - (i32(floor((f32(_e11235) / f32(3i)))) * 3i))), f32((_e11235 / 3i))) * _e11271));
                                                        let _e11283 = global.member_25[3u];
                                                        let _e11285 = (_e11273 + (vec2<f32>((0.5f + (0.5f * _e11251.x)), (0.5f - (0.5f * _e11251.y))) * _e11271));
                                                        let _e11287 = global.member_22;
                                                        let _e11288 = _e11287.xy;
                                                        let _e11289 = (_e11288 * 0.5f);
                                                        let _e11290 = (_e11273 + _e11289);
                                                        let _e11292 = ((_e11273 + _e11271) - _e11289);
                                                        let _e11297 = vec4<f32>(_e11290.x, _e11290.y, _e11292.x, _e11292.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e11301 = global.member_25[2u];
                                                                let _e11302 = i32(_e11301);
                                                                if (_e11302 > 0i) {
                                                                    let _e11307 = global.member_10[3u];
                                                                    let _e11315 = (fract((52.982918f * fract(dot((_e9495 + vec2((5.588238f * _e11307))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                    phi_41775_ = vec2<f32>(cos(_e11315), sin(_e11315));
                                                                    phi_41773_ = 0f;
                                                                    phi_41772_ = 0f;
                                                                    phi_41771_ = 0i;
                                                                    loop {
                                                                        let _e11322 = phi_41775_;
                                                                        let _e11324 = phi_41773_;
                                                                        let _e11326 = phi_41772_;
                                                                        let _e11328 = phi_41771_;
                                                                        local_130 = _e11326;
                                                                        local_131 = _e11324;
                                                                        if (_e11328 < _e11302) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e11332 = ((f32(_e11328) + 0.5f) * (1f / f32(_e11302)));
                                                                            let _e11336 = (1f - (0.5f * _e11332));
                                                                            let _e11341 = clamp((_e11285 + ((_e11322 * sqrt(_e11332)) * (_e11288 * _e11283))), _e11297.xy, _e11297.zw);
                                                                            let _e11346 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11341.x, _e11341.y, _e11255).xy, _e11255);
                                                                            phi_41775_ = vec2<f32>(((_e11322.x * -0.7373688f) - (_e11322.y * 0.6754903f)), ((_e11322.x * 0.6754903f) + (_e11322.y * -0.7373688f)));
                                                                            phi_41773_ = (_e11324 + _e11336);
                                                                            phi_41772_ = (_e11326 + (_e11336 * _e11346));
                                                                            phi_41771_ = (_e11328 + 1i);
                                                                        }
                                                                    }
                                                                    let _e11361 = local_130;
                                                                    let _e11363 = local_131;
                                                                    phi_41774_ = (_e11361 / _e11363);
                                                                    break;
                                                                }
                                                                switch bitcast<i32>(0u) {
                                                                    default: {
                                                                        let _e11368 = global.member_22[2u];
                                                                        let _e11369 = i32(_e11368);
                                                                        if (_e11369 <= 0i) {
                                                                            let _e11373 = clamp(_e11285, _e11297.xy, _e11297.zw);
                                                                            let _e11378 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11373.x, _e11373.y, _e11255).xy, _e11255);
                                                                            phi_41770_ = _e11378;
                                                                            break;
                                                                        }
                                                                        let _e11380 = ((_e11285 / _e11288) + vec2<f32>(0.5f, 0.5f));
                                                                        let _e11381 = floor(_e11380);
                                                                        let _e11382 = (_e11380 - _e11381);
                                                                        let _e11384 = (_e11369 == 1i);
                                                                        if _e11384 {
                                                                            let _e11385 = (_e11382 * 2f);
                                                                            local_10[0i] = (vec2<f32>(3f, 3f) - _e11385);
                                                                            local_10[1i] = (vec2<f32>(1f, 1f) + _e11385);
                                                                            let _e11391 = local_10[0i];
                                                                            local_11[0i] = (((vec2<f32>(2f, 2f) - _e11382) / _e11391) - vec2<f32>(1f, 1f));
                                                                            let _e11395 = local_10[1i];
                                                                            local_11[1i] = ((_e11382 / _e11395) + vec2<f32>(1f, 1f));
                                                                        } else {
                                                                            let _e11399 = (_e11382 * 3f);
                                                                            local_10[0i] = (vec2<f32>(4f, 4f) - _e11399);
                                                                            local_10[1i] = vec2<f32>(7f, 7f);
                                                                            local_10[2i] = (vec2<f32>(1f, 1f) + _e11399);
                                                                            let _e11407 = local_10[0i];
                                                                            local_11[0i] = (((vec2<f32>(3f, 3f) - (_e11382 * 2f)) / _e11407) - vec2<f32>(2f, 2f));
                                                                            let _e11412 = local_10[1i];
                                                                            local_11[1i] = ((vec2<f32>(3f, 3f) + _e11382) / _e11412);
                                                                            let _e11415 = local_10[2i];
                                                                            local_11[2i] = ((_e11382 / _e11415) + vec2<f32>(2f, 2f));
                                                                        }
                                                                        let _e11420 = select(3i, 2i, _e11384);
                                                                        phi_41763_ = 0f;
                                                                        phi_41760_ = 0i;
                                                                        loop {
                                                                            let _e11422 = phi_41763_;
                                                                            let _e11424 = phi_41760_;
                                                                            local_132 = _e11422;
                                                                            if (_e11424 < _e11420) {
                                                                                phi_41769_ = _e11422;
                                                                                phi_41766_ = 0i;
                                                                                loop {
                                                                                    let _e11427 = phi_41769_;
                                                                                    let _e11429 = phi_41766_;
                                                                                    local_163 = _e11427;
                                                                                    if (_e11429 < _e11420) {
                                                                                        continue;
                                                                                    } else {
                                                                                        break;
                                                                                    }
                                                                                    continuing {
                                                                                        let _e11433 = local_11[_e11429][0u];
                                                                                        let _e11436 = local_11[_e11424][1u];
                                                                                        let _e11442 = clamp((_e11288 * ((_e11381 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e11433, _e11436))), _e11297.xy, _e11297.zw);
                                                                                        let _e11445 = local_10[_e11429][0u];
                                                                                        let _e11448 = local_10[_e11424][1u];
                                                                                        let _e11454 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11442.x, _e11442.y, _e11255).xy, _e11255);
                                                                                        phi_41769_ = (_e11427 + ((_e11445 * _e11448) * _e11454));
                                                                                        phi_41766_ = (_e11429 + 1i);
                                                                                    }
                                                                                }
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e15452 = local_163;
                                                                                phi_41763_ = _e15452;
                                                                                phi_41760_ = (_e11424 + 1i);
                                                                            }
                                                                        }
                                                                        let _e11460 = local_132;
                                                                        phi_41770_ = (_e11460 * select(0.0069444445f, 0.0625f, _e11384));
                                                                        break;
                                                                    }
                                                                }
                                                                let _e11463 = phi_41770_;
                                                                phi_41774_ = _e11463;
                                                                break;
                                                            }
                                                        }
                                                        let _e11465 = phi_41774_;
                                                        phi_41792_ = _e11465;
                                                        break;
                                                    }
                                                }
                                                let _e11467 = phi_41792_;
                                                local_161 = (_e10888 + ((_e10886 - _e10925) * _e11467));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e15414 = local_160;
                                                phi_41755_ = _e15414;
                                                let _e15417 = local_161;
                                                phi_41754_ = _e15417;
                                                phi_41753_ = (_e10890 + 1i);
                                            }
                                        }
                                        let _e15462 = local_164;
                                        phi_41833_ = _e15462;
                                        break;
                                    }
                                }
                                let _e11472 = phi_41833_;
                                phi_41834_ = _e11472;
                            } else {
                                let _e11476 = global_24.member_1[1u];
                                let _e11479 = ((1200f / _e8539) / (0.6f + (6f * _e11476)));
                                let _e11481 = (-(_e11479) * _e11479);
                                phi_41834_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e11481 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e11481 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e11481 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e11481 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e11481 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e11481 * 0.13495277f))));
                            }
                            let _e11506 = phi_41834_;
                            let _e11507 = dot(_e1436, _e9580);
                            phi_43487_ = (_e10210 + ((_e11506 * _e9601) * (((smoothstep(0.1f, -0.3f, _e11507) * clamp((0.3f - _e11507), 0f, 1f)) * _e8527) * 2f)));
                        }
                        let _e11518 = phi_43487_;
                        local_155 = _e11518;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e15321 = local_154;
                        phi_41575_ = _e15321;
                        let _e15324 = local_155;
                        phi_41511_ = _e15324;
                        phi_41323_ = (_e9550 + bitcast<u32>(1i));
                    }
                }
                let _e15467 = local_165;
                phi_41544_ = _e15467;
                let _e15470 = local_166;
                phi_41509_ = _e15470;
            }
            let _e11522 = phi_41544_;
            let _e11524 = phi_41509_;
            let _e11527 = global_24.member_2[0u];
            let _e11530 = global_24.member_2[1u];
            let _e11533 = global_24.member_2[2u];
            let _e11536 = clamp((_e4470 * mix(_e11527, _e11530, _e11533)), 0.045f, 1f);
            let _e11538 = reflect(-(_e1431), _e8499);
            let _e11541 = global.member_29[0u];
            let _e11542 = (_e11541 > 0.5f);
            if _e11542 {
                let _e11544 = global.member_29;
                let _e11551 = ((_e11544.z * _e8499.x) - (_e11544.w * _e8499.z));
                let _e11555 = ((_e11544.w * _e8499.x) + (_e11544.z * _e8499.z));
                let _e11559 = (1.092548f * _e11551);
                local_9 = array<f32, 9>(0.282095f, (0.488603f * _e8499.y), (0.488603f * _e11555), (0.488603f * _e11551), (_e11559 * _e8499.y), ((1.092548f * _e8499.y) * _e11555), (0.315392f * (((3f * _e11555) * _e11555) - 1f)), (_e11559 * _e11555), (0.546274f * ((_e11551 * _e11551) - (_e8499.y * _e8499.y))));
                phi_41359_ = vec3<f32>(0f, 0f, 0f);
                phi_41358_ = 0i;
                loop {
                    let _e11574 = phi_41359_;
                    let _e11576 = phi_41358_;
                    local_133 = _e11574;
                    if (_e11576 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e11580 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e11576, 0i)), 0i);
                        let _e11583 = local_9[_e11576];
                        phi_41359_ = (_e11574 + (_e11580.xyz * _e11583));
                        phi_41358_ = (_e11576 + 1i);
                    }
                }
                let _e11588 = local_133;
                let _e11592 = global.member_29[1u];
                let _e11610 = vec2<f32>(((atan2(((_e11544.z * _e11538.x) - (_e11544.w * _e11538.z)), -(((_e11544.w * _e11538.x) + (_e11544.z * _e11538.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e11538.y, -1f, 1f)) * 0.31830987f));
                let _e11611 = (_e11536 * 5f);
                let _e11613 = min(i32(_e11611), 4i);
                local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e11615 = local_7[_e11613];
                let _e11619 = ((_e11610 * vec2<f32>(_e11615.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e11620 = floor(_e11619);
                let _e11621 = (_e11619 - _e11620);
                let _e11623 = i32(_e11620.x);
                let _e11625 = i32(_e11620.y);
                phi_41360_ = _e11623;
                if (_e11623 < 0i) {
                    phi_41360_ = (_e11623 + _e11615.z);
                }
                let _e11630 = phi_41360_;
                phi_41361_ = _e11630;
                if (_e11630 >= _e11615.z) {
                    phi_41361_ = (_e11630 - _e11615.z);
                }
                let _e11635 = phi_41361_;
                let _e11636 = (_e11635 + 1i);
                let _e11638 = select(_e11636, 0i, (_e11636 == _e11615.z));
                let _e11642 = min((_e11625 + 1i), (_e11615.w - 1i));
                let _e11643 = max(_e11625, 0i);
                let _e11644 = _e11615.xy;
                let _e11647 = textureLoad(global_6, (_e11644 + vec2<i32>(_e11635, _e11643)), 0i);
                let _e11651 = textureLoad(global_6, (_e11644 + vec2<i32>(_e11638, _e11643)), 0i);
                let _e11655 = textureLoad(global_6, (_e11644 + vec2<i32>(_e11635, _e11642)), 0i);
                let _e11659 = textureLoad(global_6, (_e11644 + vec2<i32>(_e11638, _e11642)), 0i);
                let _e11662 = vec3(_e11621.x);
                local_8 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e11670 = local_8[(_e11613 + 1i)];
                let _e11674 = ((_e11610 * vec2<f32>(_e11670.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e11675 = floor(_e11674);
                let _e11676 = (_e11674 - _e11675);
                let _e11678 = i32(_e11675.x);
                let _e11680 = i32(_e11675.y);
                phi_41367_ = _e11678;
                if (_e11678 < 0i) {
                    phi_41367_ = (_e11678 + _e11670.z);
                }
                let _e11685 = phi_41367_;
                phi_41368_ = _e11685;
                if (_e11685 >= _e11670.z) {
                    phi_41368_ = (_e11685 - _e11670.z);
                }
                let _e11690 = phi_41368_;
                let _e11691 = (_e11690 + 1i);
                let _e11693 = select(_e11691, 0i, (_e11691 == _e11670.z));
                let _e11697 = min((_e11680 + 1i), (_e11670.w - 1i));
                let _e11698 = max(_e11680, 0i);
                let _e11699 = _e11670.xy;
                let _e11702 = textureLoad(global_6, (_e11699 + vec2<i32>(_e11690, _e11698)), 0i);
                let _e11706 = textureLoad(global_6, (_e11699 + vec2<i32>(_e11693, _e11698)), 0i);
                let _e11710 = textureLoad(global_6, (_e11699 + vec2<i32>(_e11690, _e11697)), 0i);
                let _e11714 = textureLoad(global_6, (_e11699 + vec2<i32>(_e11693, _e11697)), 0i);
                let _e11717 = vec3(_e11676.x);
                phi_41384_ = (mix(mix(mix(_e11647.xyz, _e11651.xyz, _e11662), mix(_e11655.xyz, _e11659.xyz, _e11662), vec3(_e11621.y)), mix(mix(_e11702.xyz, _e11706.xyz, _e11717), mix(_e11710.xyz, _e11714.xyz, _e11717), vec3(_e11676.y)), vec3((_e11611 - f32(_e11613)))) * _e11592);
                phi_41374_ = (max(_e11588, vec3<f32>(0f, 0f, 0f)) * _e11592);
            } else {
                let _e11729 = global.member_9;
                let _e11730 = _e11729.xyz;
                let _e11732 = global.member_8;
                let _e11733 = _e11732.xyz;
                let _e11741 = global.member_8[3u];
                let _e11742 = (mix(_e11730, _e11733, vec3(((_e8499.y * 0.5f) + 0.5f))) * _e11741);
                phi_41384_ = mix((mix(_e11730, _e11733, vec3(((_e11538.y * 0.5f) + 0.5f))) * _e11741), _e11742, vec3(_e11536));
                phi_41374_ = _e11742;
            }
            let _e11752 = phi_41384_;
            let _e11754 = phi_41374_;
            let _e11757 = global.member_34[1u];
            phi_41475_ = _e11754;
            if (_e11757 > 0.5f) {
                let _e11762 = global.member_34[0u];
                phi_41382_ = _e11754;
                phi_41381_ = 0i;
                loop {
                    let _e11765 = phi_41382_;
                    let _e11767 = phi_41381_;
                    local_167 = _e11765;
                    if (_e11767 < i32(_e11757)) {
                        let _e11770 = (8i * (i32(_e11762) + _e11767));
                        let _e11774 = global_5.member[(_e11770 + 3i)];
                        let _e11775 = bitcast<vec4<f32>>(_e11774);
                        let _e11778 = global_5.member[_e11770];
                        let _e11779 = bitcast<vec4<f32>>(_e11778);
                        let _e11783 = global_5.member[(_e11770 + 1i)];
                        let _e11784 = bitcast<vec4<f32>>(_e11783);
                        let _e11788 = global_5.member[(_e11770 + 2i)];
                        let _e11789 = bitcast<vec4<f32>>(_e11788);
                        let _e11790 = _e11779.xyz;
                        let _e11794 = _e11784.xyz;
                        let _e11798 = _e11789.xyz;
                        let _e11802 = vec3<f32>((dot(_e11790, _e1429) + _e11779.w), (dot(_e11794, _e1429) + _e11784.w), (dot(_e11798, _e1429) + _e11789.w));
                        let _e11803 = _e11775.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e11807 = (_e11803 - abs(_e11802));
                                let _e11812 = min(_e11807.x, min(_e11807.y, _e11807.z));
                                if (_e11812 <= 0f) {
                                    phi_41597_ = 0f;
                                    break;
                                }
                                if (_e11775.w <= 0f) {
                                    phi_41597_ = 1f;
                                    break;
                                }
                                let _e11816 = min((_e11812 / _e11775.w), 1f);
                                phi_41597_ = ((_e11816 * _e11816) * (3f - (2f * _e11816)));
                                break;
                            }
                        }
                        let _e11822 = phi_41597_;
                        if (_e11822 <= 0f) {
                            phi_43480_ = _e11765;
                            continue;
                        }
                        let _e11827 = global_5.member[(_e11770 + 4i)];
                        let _e11829 = bitcast<vec4<f32>>(_e11827).xyz;
                        let _e11833 = global_5.member[(_e11770 + 5i)];
                        let _e11834 = bitcast<vec4<f32>>(_e11833);
                        let _e11839 = global_5.member[(_e11770 + 6i)][0u];
                        let _e11840 = bitcast<i32>(_e11839);
                        let _e11841 = dot(_e11790, _e8499);
                        let _e11842 = dot(_e11794, _e8499);
                        let _e11843 = dot(_e11798, _e8499);
                        let _e11844 = vec3<f32>(_e11841, _e11842, _e11843);
                        let _e11850 = ((_e1429 + (_e8499 * _e11834.x)) + (_e1431 * _e11834.y));
                        let _e11865 = clamp(((((vec3<f32>((dot(_e11790, _e11850) + _e11779.w), (dot(_e11794, _e11850) + _e11784.w), (dot(_e11798, _e11850) + _e11789.w)) + _e11803) / max((_e11803 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e11829) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e11829 - vec3<f32>(1f, 1f, 1f)));
                        let _e11866 = vec3<i32>(_e11829);
                        let _e11870 = min(vec3<i32>(_e11865), max((_e11866 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e11872 = (_e11865 - vec3<f32>(_e11870));
                        let _e11873 = (0.488603f * _e11842);
                        let _e11874 = (0.488603f * _e11843);
                        let _e11875 = (0.488603f * _e11841);
                        let _e11876 = (1.092548f * _e11841);
                        let _e11877 = (_e11876 * _e11842);
                        let _e11879 = ((1.092548f * _e11842) * _e11843);
                        let _e11883 = (0.315392f * (((3f * _e11843) * _e11843) - 1f));
                        let _e11884 = (_e11876 * _e11843);
                        let _e11888 = (0.546274f * ((_e11841 * _e11841) - (_e11842 * _e11842)));
                        let _e11889 = (_e11866 - vec3<i32>(1i, 1i, 1i));
                        let _e11890 = min(_e11870, _e11889);
                        let _e11901 = (_e11840 + ((_e11890.x + (_e11866.x * (_e11890.y + (_e11866.y * _e11890.z)))) * 4i));
                        let _e11902 = (vec3<f32>(1f, 1f, 1f) - _e11872);
                        let _e11909 = ((((((vec3<f32>(_e11890) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11829) * _e11803) * 2f) - _e11803) - _e11802);
                        let _e11915 = (dot((_e11909 * inverseSqrt(max(dot(_e11909, _e11909), 0.0000000001f))), _e11844) + 1f);
                        let _e11918 = (_e11902.x * _e11902.y);
                        let _e11925 = (_e11901 + 3i);
                        let _e11929 = global_5.member[_e11925][1u];
                        let _e11934 = (((_e11918 * _e11902.z) * ((0.25f * (_e11915 * _e11915)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11929).y > 0.5f)));
                        let _e11937 = global_5.member[_e11901];
                        let _e11941 = global_5.member[(_e11901 + 1i)];
                        let _e11945 = global_5.member[(_e11901 + 2i)];
                        let _e11948 = global_5.member[_e11925];
                        let _e11950 = unpack2x16float(_e11937.x);
                        let _e11952 = unpack2x16float(_e11937.y);
                        let _e11954 = unpack2x16float(_e11937.z);
                        let _e11956 = unpack2x16float(_e11937.w);
                        let _e11958 = unpack2x16float(_e11941.x);
                        let _e11960 = unpack2x16float(_e11941.y);
                        let _e11962 = unpack2x16float(_e11941.z);
                        let _e11964 = unpack2x16float(_e11941.w);
                        let _e11966 = unpack2x16float(_e11945.x);
                        let _e11968 = unpack2x16float(_e11945.y);
                        let _e11970 = unpack2x16float(_e11945.z);
                        let _e11972 = unpack2x16float(_e11945.w);
                        let _e11974 = unpack2x16float(_e11948.x);
                        let _e12030 = ((((((((((vec3<f32>(_e11950.x, _e11950.y, _e11952.x) * 0.282095f) + (vec3<f32>(_e11952.y, _e11954.x, _e11954.y) * _e11873)) + (vec3<f32>(_e11956.x, _e11956.y, _e11958.x) * _e11874)) + (vec3<f32>(_e11958.y, _e11960.x, _e11960.y) * _e11875)) + (vec3<f32>(_e11962.x, _e11962.y, _e11964.x) * _e11877)) + (vec3<f32>(_e11964.y, _e11966.x, _e11966.y) * _e11879)) + (vec3<f32>(_e11968.x, _e11968.y, _e11970.x) * _e11883)) + (vec3<f32>(_e11970.y, _e11972.x, _e11972.y) * _e11884)) + (vec3<f32>(_e11974.x, _e11974.y, unpack2x16float(_e11948.y).x) * _e11888)) * _e11934);
                        let _e12036 = min((_e11870 + vec3<i32>(1i, 0i, 0i)), _e11889);
                        let _e12045 = (_e11840 + ((_e12036.x + (_e11866.x * (_e12036.y + (_e11866.y * _e12036.z)))) * 4i));
                        let _e12052 = ((((((vec3<f32>(_e12036) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11829) * _e11803) * 2f) - _e11803) - _e11802);
                        let _e12058 = (dot((_e12052 * inverseSqrt(max(dot(_e12052, _e12052), 0.0000000001f))), _e11844) + 1f);
                        let _e12060 = (_e11872.x * _e11902.y);
                        let _e12066 = (_e12045 + 3i);
                        let _e12070 = global_5.member[_e12066][1u];
                        let _e12075 = (((_e12060 * _e11902.z) * ((0.25f * (_e12058 * _e12058)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12070).y > 0.5f)));
                        let _e12078 = global_5.member[_e12045];
                        let _e12082 = global_5.member[(_e12045 + 1i)];
                        let _e12086 = global_5.member[(_e12045 + 2i)];
                        let _e12089 = global_5.member[_e12066];
                        let _e12091 = unpack2x16float(_e12078.x);
                        let _e12093 = unpack2x16float(_e12078.y);
                        let _e12095 = unpack2x16float(_e12078.z);
                        let _e12097 = unpack2x16float(_e12078.w);
                        let _e12099 = unpack2x16float(_e12082.x);
                        let _e12101 = unpack2x16float(_e12082.y);
                        let _e12103 = unpack2x16float(_e12082.z);
                        let _e12105 = unpack2x16float(_e12082.w);
                        let _e12107 = unpack2x16float(_e12086.x);
                        let _e12109 = unpack2x16float(_e12086.y);
                        let _e12111 = unpack2x16float(_e12086.z);
                        let _e12113 = unpack2x16float(_e12086.w);
                        let _e12115 = unpack2x16float(_e12089.x);
                        let _e12171 = ((((((((((vec3<f32>(_e12091.x, _e12091.y, _e12093.x) * 0.282095f) + (vec3<f32>(_e12093.y, _e12095.x, _e12095.y) * _e11873)) + (vec3<f32>(_e12097.x, _e12097.y, _e12099.x) * _e11874)) + (vec3<f32>(_e12099.y, _e12101.x, _e12101.y) * _e11875)) + (vec3<f32>(_e12103.x, _e12103.y, _e12105.x) * _e11877)) + (vec3<f32>(_e12105.y, _e12107.x, _e12107.y) * _e11879)) + (vec3<f32>(_e12109.x, _e12109.y, _e12111.x) * _e11883)) + (vec3<f32>(_e12111.y, _e12113.x, _e12113.y) * _e11884)) + (vec3<f32>(_e12115.x, _e12115.y, unpack2x16float(_e12089.y).x) * _e11888)) * _e12075);
                        let _e12178 = min((_e11870 + vec3<i32>(0i, 1i, 0i)), _e11889);
                        let _e12187 = (_e11840 + ((_e12178.x + (_e11866.x * (_e12178.y + (_e11866.y * _e12178.z)))) * 4i));
                        let _e12194 = ((((((vec3<f32>(_e12178) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11829) * _e11803) * 2f) - _e11803) - _e11802);
                        let _e12200 = (dot((_e12194 * inverseSqrt(max(dot(_e12194, _e12194), 0.0000000001f))), _e11844) + 1f);
                        let _e12202 = (_e11902.x * _e11872.y);
                        let _e12208 = (_e12187 + 3i);
                        let _e12212 = global_5.member[_e12208][1u];
                        let _e12217 = (((_e12202 * _e11902.z) * ((0.25f * (_e12200 * _e12200)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12212).y > 0.5f)));
                        let _e12220 = global_5.member[_e12187];
                        let _e12224 = global_5.member[(_e12187 + 1i)];
                        let _e12228 = global_5.member[(_e12187 + 2i)];
                        let _e12231 = global_5.member[_e12208];
                        let _e12233 = unpack2x16float(_e12220.x);
                        let _e12235 = unpack2x16float(_e12220.y);
                        let _e12237 = unpack2x16float(_e12220.z);
                        let _e12239 = unpack2x16float(_e12220.w);
                        let _e12241 = unpack2x16float(_e12224.x);
                        let _e12243 = unpack2x16float(_e12224.y);
                        let _e12245 = unpack2x16float(_e12224.z);
                        let _e12247 = unpack2x16float(_e12224.w);
                        let _e12249 = unpack2x16float(_e12228.x);
                        let _e12251 = unpack2x16float(_e12228.y);
                        let _e12253 = unpack2x16float(_e12228.z);
                        let _e12255 = unpack2x16float(_e12228.w);
                        let _e12257 = unpack2x16float(_e12231.x);
                        let _e12313 = ((((((((((vec3<f32>(_e12233.x, _e12233.y, _e12235.x) * 0.282095f) + (vec3<f32>(_e12235.y, _e12237.x, _e12237.y) * _e11873)) + (vec3<f32>(_e12239.x, _e12239.y, _e12241.x) * _e11874)) + (vec3<f32>(_e12241.y, _e12243.x, _e12243.y) * _e11875)) + (vec3<f32>(_e12245.x, _e12245.y, _e12247.x) * _e11877)) + (vec3<f32>(_e12247.y, _e12249.x, _e12249.y) * _e11879)) + (vec3<f32>(_e12251.x, _e12251.y, _e12253.x) * _e11883)) + (vec3<f32>(_e12253.y, _e12255.x, _e12255.y) * _e11884)) + (vec3<f32>(_e12257.x, _e12257.y, unpack2x16float(_e12231.y).x) * _e11888)) * _e12217);
                        let _e12320 = min((_e11870 + vec3<i32>(1i, 1i, 0i)), _e11889);
                        let _e12329 = (_e11840 + ((_e12320.x + (_e11866.x * (_e12320.y + (_e11866.y * _e12320.z)))) * 4i));
                        let _e12336 = ((((((vec3<f32>(_e12320) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11829) * _e11803) * 2f) - _e11803) - _e11802);
                        let _e12342 = (dot((_e12336 * inverseSqrt(max(dot(_e12336, _e12336), 0.0000000001f))), _e11844) + 1f);
                        let _e12343 = (_e11872.x * _e11872.y);
                        let _e12349 = (_e12329 + 3i);
                        let _e12353 = global_5.member[_e12349][1u];
                        let _e12358 = (((_e12343 * _e11902.z) * ((0.25f * (_e12342 * _e12342)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12353).y > 0.5f)));
                        let _e12361 = global_5.member[_e12329];
                        let _e12365 = global_5.member[(_e12329 + 1i)];
                        let _e12369 = global_5.member[(_e12329 + 2i)];
                        let _e12372 = global_5.member[_e12349];
                        let _e12374 = unpack2x16float(_e12361.x);
                        let _e12376 = unpack2x16float(_e12361.y);
                        let _e12378 = unpack2x16float(_e12361.z);
                        let _e12380 = unpack2x16float(_e12361.w);
                        let _e12382 = unpack2x16float(_e12365.x);
                        let _e12384 = unpack2x16float(_e12365.y);
                        let _e12386 = unpack2x16float(_e12365.z);
                        let _e12388 = unpack2x16float(_e12365.w);
                        let _e12390 = unpack2x16float(_e12369.x);
                        let _e12392 = unpack2x16float(_e12369.y);
                        let _e12394 = unpack2x16float(_e12369.z);
                        let _e12396 = unpack2x16float(_e12369.w);
                        let _e12398 = unpack2x16float(_e12372.x);
                        let _e12454 = ((((((((((vec3<f32>(_e12374.x, _e12374.y, _e12376.x) * 0.282095f) + (vec3<f32>(_e12376.y, _e12378.x, _e12378.y) * _e11873)) + (vec3<f32>(_e12380.x, _e12380.y, _e12382.x) * _e11874)) + (vec3<f32>(_e12382.y, _e12384.x, _e12384.y) * _e11875)) + (vec3<f32>(_e12386.x, _e12386.y, _e12388.x) * _e11877)) + (vec3<f32>(_e12388.y, _e12390.x, _e12390.y) * _e11879)) + (vec3<f32>(_e12392.x, _e12392.y, _e12394.x) * _e11883)) + (vec3<f32>(_e12394.y, _e12396.x, _e12396.y) * _e11884)) + (vec3<f32>(_e12398.x, _e12398.y, unpack2x16float(_e12372.y).x) * _e11888)) * _e12358);
                        let _e12461 = min((_e11870 + vec3<i32>(0i, 0i, 1i)), _e11889);
                        let _e12470 = (_e11840 + ((_e12461.x + (_e11866.x * (_e12461.y + (_e11866.y * _e12461.z)))) * 4i));
                        let _e12477 = ((((((vec3<f32>(_e12461) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11829) * _e11803) * 2f) - _e11803) - _e11802);
                        let _e12483 = (dot((_e12477 * inverseSqrt(max(dot(_e12477, _e12477), 0.0000000001f))), _e11844) + 1f);
                        let _e12490 = (_e12470 + 3i);
                        let _e12494 = global_5.member[_e12490][1u];
                        let _e12499 = (((_e11918 * _e11872.z) * ((0.25f * (_e12483 * _e12483)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12494).y > 0.5f)));
                        let _e12502 = global_5.member[_e12470];
                        let _e12506 = global_5.member[(_e12470 + 1i)];
                        let _e12510 = global_5.member[(_e12470 + 2i)];
                        let _e12513 = global_5.member[_e12490];
                        let _e12515 = unpack2x16float(_e12502.x);
                        let _e12517 = unpack2x16float(_e12502.y);
                        let _e12519 = unpack2x16float(_e12502.z);
                        let _e12521 = unpack2x16float(_e12502.w);
                        let _e12523 = unpack2x16float(_e12506.x);
                        let _e12525 = unpack2x16float(_e12506.y);
                        let _e12527 = unpack2x16float(_e12506.z);
                        let _e12529 = unpack2x16float(_e12506.w);
                        let _e12531 = unpack2x16float(_e12510.x);
                        let _e12533 = unpack2x16float(_e12510.y);
                        let _e12535 = unpack2x16float(_e12510.z);
                        let _e12537 = unpack2x16float(_e12510.w);
                        let _e12539 = unpack2x16float(_e12513.x);
                        let _e12595 = ((((((((((vec3<f32>(_e12515.x, _e12515.y, _e12517.x) * 0.282095f) + (vec3<f32>(_e12517.y, _e12519.x, _e12519.y) * _e11873)) + (vec3<f32>(_e12521.x, _e12521.y, _e12523.x) * _e11874)) + (vec3<f32>(_e12523.y, _e12525.x, _e12525.y) * _e11875)) + (vec3<f32>(_e12527.x, _e12527.y, _e12529.x) * _e11877)) + (vec3<f32>(_e12529.y, _e12531.x, _e12531.y) * _e11879)) + (vec3<f32>(_e12533.x, _e12533.y, _e12535.x) * _e11883)) + (vec3<f32>(_e12535.y, _e12537.x, _e12537.y) * _e11884)) + (vec3<f32>(_e12539.x, _e12539.y, unpack2x16float(_e12513.y).x) * _e11888)) * _e12499);
                        let _e12602 = min((_e11870 + vec3<i32>(1i, 0i, 1i)), _e11889);
                        let _e12611 = (_e11840 + ((_e12602.x + (_e11866.x * (_e12602.y + (_e11866.y * _e12602.z)))) * 4i));
                        let _e12618 = ((((((vec3<f32>(_e12602) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11829) * _e11803) * 2f) - _e11803) - _e11802);
                        let _e12624 = (dot((_e12618 * inverseSqrt(max(dot(_e12618, _e12618), 0.0000000001f))), _e11844) + 1f);
                        let _e12630 = (_e12611 + 3i);
                        let _e12634 = global_5.member[_e12630][1u];
                        let _e12639 = (((_e12060 * _e11872.z) * ((0.25f * (_e12624 * _e12624)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12634).y > 0.5f)));
                        let _e12642 = global_5.member[_e12611];
                        let _e12646 = global_5.member[(_e12611 + 1i)];
                        let _e12650 = global_5.member[(_e12611 + 2i)];
                        let _e12653 = global_5.member[_e12630];
                        let _e12655 = unpack2x16float(_e12642.x);
                        let _e12657 = unpack2x16float(_e12642.y);
                        let _e12659 = unpack2x16float(_e12642.z);
                        let _e12661 = unpack2x16float(_e12642.w);
                        let _e12663 = unpack2x16float(_e12646.x);
                        let _e12665 = unpack2x16float(_e12646.y);
                        let _e12667 = unpack2x16float(_e12646.z);
                        let _e12669 = unpack2x16float(_e12646.w);
                        let _e12671 = unpack2x16float(_e12650.x);
                        let _e12673 = unpack2x16float(_e12650.y);
                        let _e12675 = unpack2x16float(_e12650.z);
                        let _e12677 = unpack2x16float(_e12650.w);
                        let _e12679 = unpack2x16float(_e12653.x);
                        let _e12735 = ((((((((((vec3<f32>(_e12655.x, _e12655.y, _e12657.x) * 0.282095f) + (vec3<f32>(_e12657.y, _e12659.x, _e12659.y) * _e11873)) + (vec3<f32>(_e12661.x, _e12661.y, _e12663.x) * _e11874)) + (vec3<f32>(_e12663.y, _e12665.x, _e12665.y) * _e11875)) + (vec3<f32>(_e12667.x, _e12667.y, _e12669.x) * _e11877)) + (vec3<f32>(_e12669.y, _e12671.x, _e12671.y) * _e11879)) + (vec3<f32>(_e12673.x, _e12673.y, _e12675.x) * _e11883)) + (vec3<f32>(_e12675.y, _e12677.x, _e12677.y) * _e11884)) + (vec3<f32>(_e12679.x, _e12679.y, unpack2x16float(_e12653.y).x) * _e11888)) * _e12639);
                        let _e12742 = min((_e11870 + vec3<i32>(0i, 1i, 1i)), _e11889);
                        let _e12751 = (_e11840 + ((_e12742.x + (_e11866.x * (_e12742.y + (_e11866.y * _e12742.z)))) * 4i));
                        let _e12758 = ((((((vec3<f32>(_e12742) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11829) * _e11803) * 2f) - _e11803) - _e11802);
                        let _e12764 = (dot((_e12758 * inverseSqrt(max(dot(_e12758, _e12758), 0.0000000001f))), _e11844) + 1f);
                        let _e12770 = (_e12751 + 3i);
                        let _e12774 = global_5.member[_e12770][1u];
                        let _e12779 = (((_e12202 * _e11872.z) * ((0.25f * (_e12764 * _e12764)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12774).y > 0.5f)));
                        let _e12782 = global_5.member[_e12751];
                        let _e12786 = global_5.member[(_e12751 + 1i)];
                        let _e12790 = global_5.member[(_e12751 + 2i)];
                        let _e12793 = global_5.member[_e12770];
                        let _e12795 = unpack2x16float(_e12782.x);
                        let _e12797 = unpack2x16float(_e12782.y);
                        let _e12799 = unpack2x16float(_e12782.z);
                        let _e12801 = unpack2x16float(_e12782.w);
                        let _e12803 = unpack2x16float(_e12786.x);
                        let _e12805 = unpack2x16float(_e12786.y);
                        let _e12807 = unpack2x16float(_e12786.z);
                        let _e12809 = unpack2x16float(_e12786.w);
                        let _e12811 = unpack2x16float(_e12790.x);
                        let _e12813 = unpack2x16float(_e12790.y);
                        let _e12815 = unpack2x16float(_e12790.z);
                        let _e12817 = unpack2x16float(_e12790.w);
                        let _e12819 = unpack2x16float(_e12793.x);
                        let _e12875 = ((((((((((vec3<f32>(_e12795.x, _e12795.y, _e12797.x) * 0.282095f) + (vec3<f32>(_e12797.y, _e12799.x, _e12799.y) * _e11873)) + (vec3<f32>(_e12801.x, _e12801.y, _e12803.x) * _e11874)) + (vec3<f32>(_e12803.y, _e12805.x, _e12805.y) * _e11875)) + (vec3<f32>(_e12807.x, _e12807.y, _e12809.x) * _e11877)) + (vec3<f32>(_e12809.y, _e12811.x, _e12811.y) * _e11879)) + (vec3<f32>(_e12813.x, _e12813.y, _e12815.x) * _e11883)) + (vec3<f32>(_e12815.y, _e12817.x, _e12817.y) * _e11884)) + (vec3<f32>(_e12819.x, _e12819.y, unpack2x16float(_e12793.y).x) * _e11888)) * _e12779);
                        let _e12882 = min((_e11870 + vec3<i32>(1i, 1i, 1i)), _e11889);
                        let _e12891 = (_e11840 + ((_e12882.x + (_e11866.x * (_e12882.y + (_e11866.y * _e12882.z)))) * 4i));
                        let _e12898 = ((((((vec3<f32>(_e12882) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11829) * _e11803) * 2f) - _e11803) - _e11802);
                        let _e12904 = (dot((_e12898 * inverseSqrt(max(dot(_e12898, _e12898), 0.0000000001f))), _e11844) + 1f);
                        let _e12910 = (_e12891 + 3i);
                        let _e12914 = global_5.member[_e12910][1u];
                        let _e12919 = (((_e12343 * _e11872.z) * ((0.25f * (_e12904 * _e12904)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12914).y > 0.5f)));
                        let _e12922 = global_5.member[_e12891];
                        let _e12926 = global_5.member[(_e12891 + 1i)];
                        let _e12930 = global_5.member[(_e12891 + 2i)];
                        let _e12933 = global_5.member[_e12910];
                        let _e12935 = unpack2x16float(_e12922.x);
                        let _e12937 = unpack2x16float(_e12922.y);
                        let _e12939 = unpack2x16float(_e12922.z);
                        let _e12941 = unpack2x16float(_e12922.w);
                        let _e12943 = unpack2x16float(_e12926.x);
                        let _e12945 = unpack2x16float(_e12926.y);
                        let _e12947 = unpack2x16float(_e12926.z);
                        let _e12949 = unpack2x16float(_e12926.w);
                        let _e12951 = unpack2x16float(_e12930.x);
                        let _e12953 = unpack2x16float(_e12930.y);
                        let _e12955 = unpack2x16float(_e12930.z);
                        let _e12957 = unpack2x16float(_e12930.w);
                        let _e12959 = unpack2x16float(_e12933.x);
                        let _e13015 = ((((((((((vec3<f32>(_e12935.x, _e12935.y, _e12937.x) * 0.282095f) + (vec3<f32>(_e12937.y, _e12939.x, _e12939.y) * _e11873)) + (vec3<f32>(_e12941.x, _e12941.y, _e12943.x) * _e11874)) + (vec3<f32>(_e12943.y, _e12945.x, _e12945.y) * _e11875)) + (vec3<f32>(_e12947.x, _e12947.y, _e12949.x) * _e11877)) + (vec3<f32>(_e12949.y, _e12951.x, _e12951.y) * _e11879)) + (vec3<f32>(_e12953.x, _e12953.y, _e12955.x) * _e11883)) + (vec3<f32>(_e12955.y, _e12957.x, _e12957.y) * _e11884)) + (vec3<f32>(_e12959.x, _e12959.y, unpack2x16float(_e12933.y).x) * _e11888)) * _e12919);
                        let _e13020 = (((((((vec4<f32>(_e12030.x, _e12030.y, _e12030.z, _e11934) + vec4<f32>(_e12171.x, _e12171.y, _e12171.z, _e12075)) + vec4<f32>(_e12313.x, _e12313.y, _e12313.z, _e12217)) + vec4<f32>(_e12454.x, _e12454.y, _e12454.z, _e12358)) + vec4<f32>(_e12595.x, _e12595.y, _e12595.z, _e12499)) + vec4<f32>(_e12735.x, _e12735.y, _e12735.z, _e12639)) + vec4<f32>(_e12875.x, _e12875.y, _e12875.z, _e12779)) + vec4<f32>(_e13015.x, _e13015.y, _e13015.z, _e12919));
                        phi_43481_ = _e11765;
                        if (_e13020.w > 0.00001f) {
                            phi_43481_ = mix(_e11765, ((max(_e13020.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e13020.w)) * _e11834.z), vec3(_e11822));
                        }
                        let _e13032 = phi_43481_;
                        phi_43480_ = _e13032;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e13034 = phi_43480_;
                        phi_41382_ = _e13034;
                        phi_41381_ = (_e11767 + 1i);
                    }
                }
                let _e15487 = local_167;
                phi_41475_ = _e15487;
            }
            let _e13037 = phi_41475_;
            let _e13040 = global.member_34[0u];
            phi_41496_ = _e11752;
            if (_e13040 > 0.5f) {
                phi_41453_ = vec3<f32>(0f, 0f, 0f);
                phi_41387_ = 0f;
                phi_41386_ = 0i;
                loop {
                    let _e13044 = phi_41453_;
                    let _e13046 = phi_41387_;
                    let _e13048 = phi_41386_;
                    local_134 = _e13046;
                    local_135 = _e13044;
                    if (_e13048 < i32(_e13040)) {
                        if (_e13046 > 0.999f) {
                            break;
                        }
                        let _e13051 = (_e13048 * 8i);
                        let _e13054 = global_5.member[_e13051];
                        let _e13055 = bitcast<vec4<f32>>(_e13054);
                        let _e13059 = global_5.member[(_e13051 + 1i)];
                        let _e13060 = bitcast<vec4<f32>>(_e13059);
                        let _e13064 = global_5.member[(_e13051 + 2i)];
                        let _e13065 = bitcast<vec4<f32>>(_e13064);
                        let _e13066 = _e13055.xyz;
                        let _e13070 = _e13060.xyz;
                        let _e13074 = _e13065.xyz;
                        let _e13078 = vec3<f32>((dot(_e13066, _e1429) + _e13055.w), (dot(_e13070, _e1429) + _e13060.w), (dot(_e13074, _e1429) + _e13065.w));
                        let _e13082 = global_5.member[(_e13051 + 3i)];
                        let _e13083 = bitcast<vec4<f32>>(_e13082);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e13088 = (_e13083.xyz - abs(_e13078));
                                let _e13093 = min(_e13088.x, min(_e13088.y, _e13088.z));
                                if (_e13093 <= 0f) {
                                    phi_41388_ = 0f;
                                    break;
                                }
                                if (_e13083.w <= 0f) {
                                    phi_41388_ = 1f;
                                    break;
                                }
                                let _e13097 = min((_e13093 / _e13083.w), 1f);
                                phi_41388_ = ((_e13097 * _e13097) * (3f - (2f * _e13097)));
                                break;
                            }
                        }
                        let _e13103 = phi_41388_;
                        if (_e13103 <= 0f) {
                            phi_43486_ = _e13044;
                            phi_43485_ = _e13046;
                            continue;
                        }
                        let _e13108 = global_5.member[(_e13051 + 4i)];
                        let _e13109 = bitcast<vec4<f32>>(_e13108);
                        let _e13113 = global_5.member[(_e13051 + 5i)];
                        let _e13114 = bitcast<vec4<f32>>(_e13113);
                        let _e13118 = vec3<f32>(dot(_e13066, _e11538), dot(_e13070, _e11538), dot(_e13074, _e11538));
                        if (_e13109.w > 0.5f) {
                            let _e13121 = _e13109.xyz;
                            let _e13123 = -(_e13121);
                            let _e13124 = clamp(_e13078, _e13123, _e13121);
                            let _e13128 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e13118));
                            let _e13132 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e13123, _e13121, step(vec3<f32>(0f, 0f, 0f), _e13118)) - _e13124) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e13118, _e13128)), _e13128);
                            let _e13141 = ((_e13124 + (_e13118 * max(min(_e13132.x, min(_e13132.y, _e13132.z)), 0f))) - _e13114.xyz);
                            if (dot(_e13141, _e13141) > 0.000000000001f) {
                                phi_41389_ = normalize(_e13141);
                            } else {
                                phi_41389_ = _e13118;
                            }
                            let _e13146 = phi_41389_;
                            phi_41390_ = _e13146;
                        } else {
                            phi_41390_ = _e13118;
                        }
                        let _e13148 = phi_41390_;
                        let _e13153 = global_5.member[(_e13051 + 6i)][0u];
                        let _e13154 = bitcast<i32>(_e13153);
                        let _e13165 = vec2<f32>(((atan2(_e13148.x, -(_e13148.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e13148.y, -1f, 1f)) * 0.31830987f));
                        let _e13166 = (_e11536 * 5f);
                        let _e13168 = min(i32(_e13166), 4i);
                        local_6 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e13170 = local_6[_e13168];
                        let _e13172 = (_e13154 + _e13170.x);
                        let _e13176 = ((_e13165 * vec2<f32>(_e13170.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e13177 = floor(_e13176);
                        let _e13178 = (_e13176 - _e13177);
                        let _e13180 = i32(_e13177.x);
                        let _e13182 = i32(_e13177.y);
                        phi_41391_ = _e13180;
                        if (_e13180 < 0i) {
                            phi_41391_ = (_e13180 + _e13170.y);
                        }
                        let _e13187 = phi_41391_;
                        phi_41392_ = _e13187;
                        if (_e13187 >= _e13170.y) {
                            phi_41392_ = (_e13187 - _e13170.y);
                        }
                        let _e13192 = phi_41392_;
                        let _e13193 = (_e13192 + 1i);
                        let _e13195 = select(_e13193, 0i, (_e13193 == _e13170.y));
                        let _e13202 = (_e13172 + (max(_e13182, 0i) * _e13170.y));
                        let _e13203 = (_e13202 + _e13192);
                        let _e13208 = global_5.member[(_e13203 >> bitcast<u32>(1i))];
                        if ((_e13203 & 1i) == 0i) {
                            phi_41398_ = _e13208.xy;
                        } else {
                            phi_41398_ = _e13208.zw;
                        }
                        let _e13214 = phi_41398_;
                        let _e13216 = unpack2x16float(_e13214.x);
                        let _e13223 = (_e13202 + _e13195);
                        let _e13228 = global_5.member[(_e13223 >> bitcast<u32>(1i))];
                        if ((_e13223 & 1i) == 0i) {
                            phi_41400_ = _e13228.xy;
                        } else {
                            phi_41400_ = _e13228.zw;
                        }
                        let _e13234 = phi_41400_;
                        let _e13236 = unpack2x16float(_e13234.x);
                        let _e13244 = (_e13172 + (min((_e13182 + 1i), (_e13170.z - 1i)) * _e13170.y));
                        let _e13245 = (_e13244 + _e13192);
                        let _e13250 = global_5.member[(_e13245 >> bitcast<u32>(1i))];
                        if ((_e13245 & 1i) == 0i) {
                            phi_41403_ = _e13250.xy;
                        } else {
                            phi_41403_ = _e13250.zw;
                        }
                        let _e13256 = phi_41403_;
                        let _e13258 = unpack2x16float(_e13256.x);
                        let _e13265 = (_e13244 + _e13195);
                        let _e13270 = global_5.member[(_e13265 >> bitcast<u32>(1i))];
                        if ((_e13265 & 1i) == 0i) {
                            phi_41404_ = _e13270.xy;
                        } else {
                            phi_41404_ = _e13270.zw;
                        }
                        let _e13276 = phi_41404_;
                        let _e13278 = unpack2x16float(_e13276.x);
                        let _e13286 = vec3(_e13178.x);
                        local_5 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e13294 = local_5[(_e13168 + 1i)];
                        let _e13296 = (_e13154 + _e13294.x);
                        let _e13300 = ((_e13165 * vec2<f32>(_e13294.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e13301 = floor(_e13300);
                        let _e13302 = (_e13300 - _e13301);
                        let _e13304 = i32(_e13301.x);
                        let _e13306 = i32(_e13301.y);
                        phi_41405_ = _e13304;
                        if (_e13304 < 0i) {
                            phi_41405_ = (_e13304 + _e13294.y);
                        }
                        let _e13311 = phi_41405_;
                        phi_41406_ = _e13311;
                        if (_e13311 >= _e13294.y) {
                            phi_41406_ = (_e13311 - _e13294.y);
                        }
                        let _e13316 = phi_41406_;
                        let _e13317 = (_e13316 + 1i);
                        let _e13319 = select(_e13317, 0i, (_e13317 == _e13294.y));
                        let _e13326 = (_e13296 + (max(_e13306, 0i) * _e13294.y));
                        let _e13327 = (_e13326 + _e13316);
                        let _e13332 = global_5.member[(_e13327 >> bitcast<u32>(1i))];
                        if ((_e13327 & 1i) == 0i) {
                            phi_41412_ = _e13332.xy;
                        } else {
                            phi_41412_ = _e13332.zw;
                        }
                        let _e13338 = phi_41412_;
                        let _e13340 = unpack2x16float(_e13338.x);
                        let _e13347 = (_e13326 + _e13319);
                        let _e13352 = global_5.member[(_e13347 >> bitcast<u32>(1i))];
                        if ((_e13347 & 1i) == 0i) {
                            phi_41414_ = _e13352.xy;
                        } else {
                            phi_41414_ = _e13352.zw;
                        }
                        let _e13358 = phi_41414_;
                        let _e13360 = unpack2x16float(_e13358.x);
                        let _e13368 = (_e13296 + (min((_e13306 + 1i), (_e13294.z - 1i)) * _e13294.y));
                        let _e13369 = (_e13368 + _e13316);
                        let _e13374 = global_5.member[(_e13369 >> bitcast<u32>(1i))];
                        if ((_e13369 & 1i) == 0i) {
                            phi_41417_ = _e13374.xy;
                        } else {
                            phi_41417_ = _e13374.zw;
                        }
                        let _e13380 = phi_41417_;
                        let _e13382 = unpack2x16float(_e13380.x);
                        let _e13389 = (_e13368 + _e13319);
                        let _e13394 = global_5.member[(_e13389 >> bitcast<u32>(1i))];
                        if ((_e13389 & 1i) == 0i) {
                            phi_41418_ = _e13394.xy;
                        } else {
                            phi_41418_ = _e13394.zw;
                        }
                        let _e13400 = phi_41418_;
                        let _e13402 = unpack2x16float(_e13400.x);
                        let _e13410 = vec3(_e13302.x);
                        let _e13423 = (_e13103 * (1f - _e13046));
                        phi_43486_ = (_e13044 + ((mix(mix(mix(vec3<f32>(_e13216.x, _e13216.y, unpack2x16float(_e13214.y).x), vec3<f32>(_e13236.x, _e13236.y, unpack2x16float(_e13234.y).x), _e13286), mix(vec3<f32>(_e13258.x, _e13258.y, unpack2x16float(_e13256.y).x), vec3<f32>(_e13278.x, _e13278.y, unpack2x16float(_e13276.y).x), _e13286), vec3(_e13178.y)), mix(mix(vec3<f32>(_e13340.x, _e13340.y, unpack2x16float(_e13338.y).x), vec3<f32>(_e13360.x, _e13360.y, unpack2x16float(_e13358.y).x), _e13410), mix(vec3<f32>(_e13382.x, _e13382.y, unpack2x16float(_e13380.y).x), vec3<f32>(_e13402.x, _e13402.y, unpack2x16float(_e13400.y).x), _e13410), vec3(_e13302.y)), vec3((_e13166 - f32(_e13168)))) * _e13114.w) * _e13423));
                        phi_43485_ = (_e13046 + _e13423);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e13428 = phi_43486_;
                        let _e13430 = phi_43485_;
                        phi_41453_ = _e13428;
                        phi_41387_ = _e13430;
                        phi_41386_ = (_e13048 + 1i);
                    }
                }
                let _e13433 = local_134;
                let _e13437 = local_135;
                phi_41496_ = (_e13437 + (_e11752 * (1f - _e13433)));
            }
            let _e13440 = phi_41496_;
            if _e11542 {
                let _e13445 = textureSample(global_8, global_9, (((vec2<f32>(_e8501, _e11536) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_41497_ = _e13445.xy;
            } else {
                let _e13448 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e11536) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_41497_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e13448.x * _e13448.x), exp2((-9.28f * _e8501))) * _e13448.x) + _e13448.y)) + _e13448.zw);
            }
            let _e13461 = phi_41497_;
            let _e13466 = ((_e8505 * _e13461.x) + vec3(_e13461.y));
            let _e13475 = (_e11522 + ((_e13466 * _e13440) * _e2286));
            phi_42952_ = _e13475;
            phi_42315_ = (((_e2192 * (1f - _e4468)) * ((_e11524 * (vec3<f32>(1f, 1f, 1f) - _e8505)) + (((vec3<f32>(1f, 1f, 1f) - _e13466) * _e13037) * _e2286))) + _e13475);
        }
        let _e13479 = phi_42952_;
        let _e13481 = phi_42315_;
        phi_42943_ = _e13479;
        phi_42311_ = _e13481;
    }
    let _e13483 = phi_42943_;
    let _e13485 = phi_42311_;
    let _e13488 = global_10.member_1[1u];
    let _e13492 = global_10.member_5;
    let _e13494 = textureSample(global_32, global_7, _e452);
    let _e13497 = global_30;
    let _e13503 = -(length(_e1430));
    let _e13506 = global.member_7[3u];
    let _e13512 = global.member_9[3u];
    phi_42520_ = (1f - exp((_e13503 * _e13506)));
    if (_e13512 != 0f) {
        let _e13516 = (_e13512 * (_e1429 - _e1428).y);
        if (abs(_e13516) < 0.0001f) {
            phi_42517_ = (1f - (0.5f * _e13516));
        } else {
            phi_42517_ = ((1f - exp(min(-(_e13516), 60f))) / _e13516);
        }
        let _e13527 = phi_42517_;
        let _e13531 = global.member_6[1u];
        let _e13534 = global.member_6[3u];
        phi_42520_ = (1f - exp(((_e13503 * (_e13506 * exp(min((-(_e13512) * (_e13531 - _e13534)), 30f)))) * _e13527)));
    }
    let _e13545 = phi_42520_;
    let _e13547 = global.member_7;
    let _e13553 = global.member_34[2u];
    phi_42938_ = mix((mix(_e13485, _e2192, vec3(_e13488)) + ((_e13492.xyz * _e13494.xyz) * (vec3<f32>(1f, 1f, 1f) + _e13497.yzw))), _e13547.xyz, vec3(_e13545));
    if (_e13553 > 0.5f) {
        let _e13557 = global.member_29[0u];
        if (_e13557 > 0.5f) {
            let _e13560 = global.member_29;
            let _e13567 = ((_e13560.z * _e1421.x) - (_e13560.w * _e1421.z));
            let _e13571 = ((_e13560.w * _e1421.x) + (_e13560.z * _e1421.z));
            let _e13575 = (1.092548f * _e13567);
            local_4 = array<f32, 9>(0.282095f, (0.488603f * _e1421.y), (0.488603f * _e13571), (0.488603f * _e13567), (_e13575 * _e1421.y), ((1.092548f * _e1421.y) * _e13571), (0.315392f * (((3f * _e13571) * _e13571) - 1f)), (_e13575 * _e13571), (0.546274f * ((_e13567 * _e13567) - (_e1421.y * _e1421.y))));
            phi_42725_ = vec3<f32>(0f, 0f, 0f);
            phi_42724_ = 0i;
            loop {
                let _e13590 = phi_42725_;
                let _e13592 = phi_42724_;
                local_136 = _e13590;
                if (_e13592 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e13596 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e13592, 0i)), 0i);
                    let _e13599 = local_4[_e13592];
                    phi_42725_ = (_e13590 + (_e13596.xyz * _e13599));
                    phi_42724_ = (_e13592 + 1i);
                }
            }
            let _e13604 = local_136;
            let _e13608 = global.member_29[1u];
            phi_42726_ = (max(_e13604, vec3<f32>(0f, 0f, 0f)) * _e13608);
        } else {
            let _e13611 = global.member_9;
            let _e13614 = global.member_8;
            let _e13623 = global.member_8[3u];
            phi_42726_ = (mix(_e13611.xyz, _e13614.xyz, vec3(((_e1421.y * 0.5f) + 0.5f))) * _e13623);
        }
        let _e13626 = phi_42726_;
        let _e13629 = global.member_34[1u];
        phi_42731_ = _e13626;
        if (_e13629 > 0.5f) {
            let _e13634 = global.member_34[0u];
            phi_42730_ = _e13626;
            phi_42729_ = 0i;
            loop {
                let _e13637 = phi_42730_;
                let _e13639 = phi_42729_;
                local_168 = _e13637;
                if (_e13639 < i32(_e13629)) {
                    let _e13642 = (8i * (i32(_e13634) + _e13639));
                    let _e13646 = global_5.member[(_e13642 + 3i)];
                    let _e13647 = bitcast<vec4<f32>>(_e13646);
                    let _e13650 = global_5.member[_e13642];
                    let _e13651 = bitcast<vec4<f32>>(_e13650);
                    let _e13655 = global_5.member[(_e13642 + 1i)];
                    let _e13656 = bitcast<vec4<f32>>(_e13655);
                    let _e13660 = global_5.member[(_e13642 + 2i)];
                    let _e13661 = bitcast<vec4<f32>>(_e13660);
                    let _e13662 = _e13651.xyz;
                    let _e13666 = _e13656.xyz;
                    let _e13670 = _e13661.xyz;
                    let _e13674 = vec3<f32>((dot(_e13662, _e1429) + _e13651.w), (dot(_e13666, _e1429) + _e13656.w), (dot(_e13670, _e1429) + _e13661.w));
                    let _e13675 = _e13647.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e13679 = (_e13675 - abs(_e13674));
                            let _e13684 = min(_e13679.x, min(_e13679.y, _e13679.z));
                            if (_e13684 <= 0f) {
                                phi_43260_ = 0f;
                                break;
                            }
                            if (_e13647.w <= 0f) {
                                phi_43260_ = 1f;
                                break;
                            }
                            let _e13688 = min((_e13684 / _e13647.w), 1f);
                            phi_43260_ = ((_e13688 * _e13688) * (3f - (2f * _e13688)));
                            break;
                        }
                    }
                    let _e13694 = phi_43260_;
                    if (_e13694 <= 0f) {
                        phi_43581_ = _e13637;
                        continue;
                    }
                    let _e13699 = global_5.member[(_e13642 + 4i)];
                    let _e13701 = bitcast<vec4<f32>>(_e13699).xyz;
                    let _e13705 = global_5.member[(_e13642 + 5i)];
                    let _e13706 = bitcast<vec4<f32>>(_e13705);
                    let _e13711 = global_5.member[(_e13642 + 6i)][0u];
                    let _e13712 = bitcast<i32>(_e13711);
                    let _e13713 = dot(_e13662, _e1421);
                    let _e13714 = dot(_e13666, _e1421);
                    let _e13715 = dot(_e13670, _e1421);
                    let _e13716 = vec3<f32>(_e13713, _e13714, _e13715);
                    let _e13722 = ((_e1429 + (_e1421 * _e13706.x)) + (_e1431 * _e13706.y));
                    let _e13737 = clamp(((((vec3<f32>((dot(_e13662, _e13722) + _e13651.w), (dot(_e13666, _e13722) + _e13656.w), (dot(_e13670, _e13722) + _e13661.w)) + _e13675) / max((_e13675 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e13701) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e13701 - vec3<f32>(1f, 1f, 1f)));
                    let _e13738 = vec3<i32>(_e13701);
                    let _e13742 = min(vec3<i32>(_e13737), max((_e13738 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e13744 = (_e13737 - vec3<f32>(_e13742));
                    let _e13745 = (0.488603f * _e13714);
                    let _e13746 = (0.488603f * _e13715);
                    let _e13747 = (0.488603f * _e13713);
                    let _e13748 = (1.092548f * _e13713);
                    let _e13749 = (_e13748 * _e13714);
                    let _e13751 = ((1.092548f * _e13714) * _e13715);
                    let _e13755 = (0.315392f * (((3f * _e13715) * _e13715) - 1f));
                    let _e13756 = (_e13748 * _e13715);
                    let _e13760 = (0.546274f * ((_e13713 * _e13713) - (_e13714 * _e13714)));
                    let _e13761 = (_e13738 - vec3<i32>(1i, 1i, 1i));
                    let _e13762 = min(_e13742, _e13761);
                    let _e13773 = (_e13712 + ((_e13762.x + (_e13738.x * (_e13762.y + (_e13738.y * _e13762.z)))) * 4i));
                    let _e13774 = (vec3<f32>(1f, 1f, 1f) - _e13744);
                    let _e13781 = ((((((vec3<f32>(_e13762) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13701) * _e13675) * 2f) - _e13675) - _e13674);
                    let _e13787 = (dot((_e13781 * inverseSqrt(max(dot(_e13781, _e13781), 0.0000000001f))), _e13716) + 1f);
                    let _e13790 = (_e13774.x * _e13774.y);
                    let _e13797 = (_e13773 + 3i);
                    let _e13801 = global_5.member[_e13797][1u];
                    let _e13806 = (((_e13790 * _e13774.z) * ((0.25f * (_e13787 * _e13787)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13801).y > 0.5f)));
                    let _e13809 = global_5.member[_e13773];
                    let _e13813 = global_5.member[(_e13773 + 1i)];
                    let _e13817 = global_5.member[(_e13773 + 2i)];
                    let _e13820 = global_5.member[_e13797];
                    let _e13822 = unpack2x16float(_e13809.x);
                    let _e13824 = unpack2x16float(_e13809.y);
                    let _e13826 = unpack2x16float(_e13809.z);
                    let _e13828 = unpack2x16float(_e13809.w);
                    let _e13830 = unpack2x16float(_e13813.x);
                    let _e13832 = unpack2x16float(_e13813.y);
                    let _e13834 = unpack2x16float(_e13813.z);
                    let _e13836 = unpack2x16float(_e13813.w);
                    let _e13838 = unpack2x16float(_e13817.x);
                    let _e13840 = unpack2x16float(_e13817.y);
                    let _e13842 = unpack2x16float(_e13817.z);
                    let _e13844 = unpack2x16float(_e13817.w);
                    let _e13846 = unpack2x16float(_e13820.x);
                    let _e13902 = ((((((((((vec3<f32>(_e13822.x, _e13822.y, _e13824.x) * 0.282095f) + (vec3<f32>(_e13824.y, _e13826.x, _e13826.y) * _e13745)) + (vec3<f32>(_e13828.x, _e13828.y, _e13830.x) * _e13746)) + (vec3<f32>(_e13830.y, _e13832.x, _e13832.y) * _e13747)) + (vec3<f32>(_e13834.x, _e13834.y, _e13836.x) * _e13749)) + (vec3<f32>(_e13836.y, _e13838.x, _e13838.y) * _e13751)) + (vec3<f32>(_e13840.x, _e13840.y, _e13842.x) * _e13755)) + (vec3<f32>(_e13842.y, _e13844.x, _e13844.y) * _e13756)) + (vec3<f32>(_e13846.x, _e13846.y, unpack2x16float(_e13820.y).x) * _e13760)) * _e13806);
                    let _e13908 = min((_e13742 + vec3<i32>(1i, 0i, 0i)), _e13761);
                    let _e13917 = (_e13712 + ((_e13908.x + (_e13738.x * (_e13908.y + (_e13738.y * _e13908.z)))) * 4i));
                    let _e13924 = ((((((vec3<f32>(_e13908) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13701) * _e13675) * 2f) - _e13675) - _e13674);
                    let _e13930 = (dot((_e13924 * inverseSqrt(max(dot(_e13924, _e13924), 0.0000000001f))), _e13716) + 1f);
                    let _e13932 = (_e13744.x * _e13774.y);
                    let _e13938 = (_e13917 + 3i);
                    let _e13942 = global_5.member[_e13938][1u];
                    let _e13947 = (((_e13932 * _e13774.z) * ((0.25f * (_e13930 * _e13930)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13942).y > 0.5f)));
                    let _e13950 = global_5.member[_e13917];
                    let _e13954 = global_5.member[(_e13917 + 1i)];
                    let _e13958 = global_5.member[(_e13917 + 2i)];
                    let _e13961 = global_5.member[_e13938];
                    let _e13963 = unpack2x16float(_e13950.x);
                    let _e13965 = unpack2x16float(_e13950.y);
                    let _e13967 = unpack2x16float(_e13950.z);
                    let _e13969 = unpack2x16float(_e13950.w);
                    let _e13971 = unpack2x16float(_e13954.x);
                    let _e13973 = unpack2x16float(_e13954.y);
                    let _e13975 = unpack2x16float(_e13954.z);
                    let _e13977 = unpack2x16float(_e13954.w);
                    let _e13979 = unpack2x16float(_e13958.x);
                    let _e13981 = unpack2x16float(_e13958.y);
                    let _e13983 = unpack2x16float(_e13958.z);
                    let _e13985 = unpack2x16float(_e13958.w);
                    let _e13987 = unpack2x16float(_e13961.x);
                    let _e14043 = ((((((((((vec3<f32>(_e13963.x, _e13963.y, _e13965.x) * 0.282095f) + (vec3<f32>(_e13965.y, _e13967.x, _e13967.y) * _e13745)) + (vec3<f32>(_e13969.x, _e13969.y, _e13971.x) * _e13746)) + (vec3<f32>(_e13971.y, _e13973.x, _e13973.y) * _e13747)) + (vec3<f32>(_e13975.x, _e13975.y, _e13977.x) * _e13749)) + (vec3<f32>(_e13977.y, _e13979.x, _e13979.y) * _e13751)) + (vec3<f32>(_e13981.x, _e13981.y, _e13983.x) * _e13755)) + (vec3<f32>(_e13983.y, _e13985.x, _e13985.y) * _e13756)) + (vec3<f32>(_e13987.x, _e13987.y, unpack2x16float(_e13961.y).x) * _e13760)) * _e13947);
                    let _e14050 = min((_e13742 + vec3<i32>(0i, 1i, 0i)), _e13761);
                    let _e14059 = (_e13712 + ((_e14050.x + (_e13738.x * (_e14050.y + (_e13738.y * _e14050.z)))) * 4i));
                    let _e14066 = ((((((vec3<f32>(_e14050) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13701) * _e13675) * 2f) - _e13675) - _e13674);
                    let _e14072 = (dot((_e14066 * inverseSqrt(max(dot(_e14066, _e14066), 0.0000000001f))), _e13716) + 1f);
                    let _e14074 = (_e13774.x * _e13744.y);
                    let _e14080 = (_e14059 + 3i);
                    let _e14084 = global_5.member[_e14080][1u];
                    let _e14089 = (((_e14074 * _e13774.z) * ((0.25f * (_e14072 * _e14072)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14084).y > 0.5f)));
                    let _e14092 = global_5.member[_e14059];
                    let _e14096 = global_5.member[(_e14059 + 1i)];
                    let _e14100 = global_5.member[(_e14059 + 2i)];
                    let _e14103 = global_5.member[_e14080];
                    let _e14105 = unpack2x16float(_e14092.x);
                    let _e14107 = unpack2x16float(_e14092.y);
                    let _e14109 = unpack2x16float(_e14092.z);
                    let _e14111 = unpack2x16float(_e14092.w);
                    let _e14113 = unpack2x16float(_e14096.x);
                    let _e14115 = unpack2x16float(_e14096.y);
                    let _e14117 = unpack2x16float(_e14096.z);
                    let _e14119 = unpack2x16float(_e14096.w);
                    let _e14121 = unpack2x16float(_e14100.x);
                    let _e14123 = unpack2x16float(_e14100.y);
                    let _e14125 = unpack2x16float(_e14100.z);
                    let _e14127 = unpack2x16float(_e14100.w);
                    let _e14129 = unpack2x16float(_e14103.x);
                    let _e14185 = ((((((((((vec3<f32>(_e14105.x, _e14105.y, _e14107.x) * 0.282095f) + (vec3<f32>(_e14107.y, _e14109.x, _e14109.y) * _e13745)) + (vec3<f32>(_e14111.x, _e14111.y, _e14113.x) * _e13746)) + (vec3<f32>(_e14113.y, _e14115.x, _e14115.y) * _e13747)) + (vec3<f32>(_e14117.x, _e14117.y, _e14119.x) * _e13749)) + (vec3<f32>(_e14119.y, _e14121.x, _e14121.y) * _e13751)) + (vec3<f32>(_e14123.x, _e14123.y, _e14125.x) * _e13755)) + (vec3<f32>(_e14125.y, _e14127.x, _e14127.y) * _e13756)) + (vec3<f32>(_e14129.x, _e14129.y, unpack2x16float(_e14103.y).x) * _e13760)) * _e14089);
                    let _e14192 = min((_e13742 + vec3<i32>(1i, 1i, 0i)), _e13761);
                    let _e14201 = (_e13712 + ((_e14192.x + (_e13738.x * (_e14192.y + (_e13738.y * _e14192.z)))) * 4i));
                    let _e14208 = ((((((vec3<f32>(_e14192) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13701) * _e13675) * 2f) - _e13675) - _e13674);
                    let _e14214 = (dot((_e14208 * inverseSqrt(max(dot(_e14208, _e14208), 0.0000000001f))), _e13716) + 1f);
                    let _e14215 = (_e13744.x * _e13744.y);
                    let _e14221 = (_e14201 + 3i);
                    let _e14225 = global_5.member[_e14221][1u];
                    let _e14230 = (((_e14215 * _e13774.z) * ((0.25f * (_e14214 * _e14214)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14225).y > 0.5f)));
                    let _e14233 = global_5.member[_e14201];
                    let _e14237 = global_5.member[(_e14201 + 1i)];
                    let _e14241 = global_5.member[(_e14201 + 2i)];
                    let _e14244 = global_5.member[_e14221];
                    let _e14246 = unpack2x16float(_e14233.x);
                    let _e14248 = unpack2x16float(_e14233.y);
                    let _e14250 = unpack2x16float(_e14233.z);
                    let _e14252 = unpack2x16float(_e14233.w);
                    let _e14254 = unpack2x16float(_e14237.x);
                    let _e14256 = unpack2x16float(_e14237.y);
                    let _e14258 = unpack2x16float(_e14237.z);
                    let _e14260 = unpack2x16float(_e14237.w);
                    let _e14262 = unpack2x16float(_e14241.x);
                    let _e14264 = unpack2x16float(_e14241.y);
                    let _e14266 = unpack2x16float(_e14241.z);
                    let _e14268 = unpack2x16float(_e14241.w);
                    let _e14270 = unpack2x16float(_e14244.x);
                    let _e14326 = ((((((((((vec3<f32>(_e14246.x, _e14246.y, _e14248.x) * 0.282095f) + (vec3<f32>(_e14248.y, _e14250.x, _e14250.y) * _e13745)) + (vec3<f32>(_e14252.x, _e14252.y, _e14254.x) * _e13746)) + (vec3<f32>(_e14254.y, _e14256.x, _e14256.y) * _e13747)) + (vec3<f32>(_e14258.x, _e14258.y, _e14260.x) * _e13749)) + (vec3<f32>(_e14260.y, _e14262.x, _e14262.y) * _e13751)) + (vec3<f32>(_e14264.x, _e14264.y, _e14266.x) * _e13755)) + (vec3<f32>(_e14266.y, _e14268.x, _e14268.y) * _e13756)) + (vec3<f32>(_e14270.x, _e14270.y, unpack2x16float(_e14244.y).x) * _e13760)) * _e14230);
                    let _e14333 = min((_e13742 + vec3<i32>(0i, 0i, 1i)), _e13761);
                    let _e14342 = (_e13712 + ((_e14333.x + (_e13738.x * (_e14333.y + (_e13738.y * _e14333.z)))) * 4i));
                    let _e14349 = ((((((vec3<f32>(_e14333) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13701) * _e13675) * 2f) - _e13675) - _e13674);
                    let _e14355 = (dot((_e14349 * inverseSqrt(max(dot(_e14349, _e14349), 0.0000000001f))), _e13716) + 1f);
                    let _e14362 = (_e14342 + 3i);
                    let _e14366 = global_5.member[_e14362][1u];
                    let _e14371 = (((_e13790 * _e13744.z) * ((0.25f * (_e14355 * _e14355)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14366).y > 0.5f)));
                    let _e14374 = global_5.member[_e14342];
                    let _e14378 = global_5.member[(_e14342 + 1i)];
                    let _e14382 = global_5.member[(_e14342 + 2i)];
                    let _e14385 = global_5.member[_e14362];
                    let _e14387 = unpack2x16float(_e14374.x);
                    let _e14389 = unpack2x16float(_e14374.y);
                    let _e14391 = unpack2x16float(_e14374.z);
                    let _e14393 = unpack2x16float(_e14374.w);
                    let _e14395 = unpack2x16float(_e14378.x);
                    let _e14397 = unpack2x16float(_e14378.y);
                    let _e14399 = unpack2x16float(_e14378.z);
                    let _e14401 = unpack2x16float(_e14378.w);
                    let _e14403 = unpack2x16float(_e14382.x);
                    let _e14405 = unpack2x16float(_e14382.y);
                    let _e14407 = unpack2x16float(_e14382.z);
                    let _e14409 = unpack2x16float(_e14382.w);
                    let _e14411 = unpack2x16float(_e14385.x);
                    let _e14467 = ((((((((((vec3<f32>(_e14387.x, _e14387.y, _e14389.x) * 0.282095f) + (vec3<f32>(_e14389.y, _e14391.x, _e14391.y) * _e13745)) + (vec3<f32>(_e14393.x, _e14393.y, _e14395.x) * _e13746)) + (vec3<f32>(_e14395.y, _e14397.x, _e14397.y) * _e13747)) + (vec3<f32>(_e14399.x, _e14399.y, _e14401.x) * _e13749)) + (vec3<f32>(_e14401.y, _e14403.x, _e14403.y) * _e13751)) + (vec3<f32>(_e14405.x, _e14405.y, _e14407.x) * _e13755)) + (vec3<f32>(_e14407.y, _e14409.x, _e14409.y) * _e13756)) + (vec3<f32>(_e14411.x, _e14411.y, unpack2x16float(_e14385.y).x) * _e13760)) * _e14371);
                    let _e14474 = min((_e13742 + vec3<i32>(1i, 0i, 1i)), _e13761);
                    let _e14483 = (_e13712 + ((_e14474.x + (_e13738.x * (_e14474.y + (_e13738.y * _e14474.z)))) * 4i));
                    let _e14490 = ((((((vec3<f32>(_e14474) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13701) * _e13675) * 2f) - _e13675) - _e13674);
                    let _e14496 = (dot((_e14490 * inverseSqrt(max(dot(_e14490, _e14490), 0.0000000001f))), _e13716) + 1f);
                    let _e14502 = (_e14483 + 3i);
                    let _e14506 = global_5.member[_e14502][1u];
                    let _e14511 = (((_e13932 * _e13744.z) * ((0.25f * (_e14496 * _e14496)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14506).y > 0.5f)));
                    let _e14514 = global_5.member[_e14483];
                    let _e14518 = global_5.member[(_e14483 + 1i)];
                    let _e14522 = global_5.member[(_e14483 + 2i)];
                    let _e14525 = global_5.member[_e14502];
                    let _e14527 = unpack2x16float(_e14514.x);
                    let _e14529 = unpack2x16float(_e14514.y);
                    let _e14531 = unpack2x16float(_e14514.z);
                    let _e14533 = unpack2x16float(_e14514.w);
                    let _e14535 = unpack2x16float(_e14518.x);
                    let _e14537 = unpack2x16float(_e14518.y);
                    let _e14539 = unpack2x16float(_e14518.z);
                    let _e14541 = unpack2x16float(_e14518.w);
                    let _e14543 = unpack2x16float(_e14522.x);
                    let _e14545 = unpack2x16float(_e14522.y);
                    let _e14547 = unpack2x16float(_e14522.z);
                    let _e14549 = unpack2x16float(_e14522.w);
                    let _e14551 = unpack2x16float(_e14525.x);
                    let _e14607 = ((((((((((vec3<f32>(_e14527.x, _e14527.y, _e14529.x) * 0.282095f) + (vec3<f32>(_e14529.y, _e14531.x, _e14531.y) * _e13745)) + (vec3<f32>(_e14533.x, _e14533.y, _e14535.x) * _e13746)) + (vec3<f32>(_e14535.y, _e14537.x, _e14537.y) * _e13747)) + (vec3<f32>(_e14539.x, _e14539.y, _e14541.x) * _e13749)) + (vec3<f32>(_e14541.y, _e14543.x, _e14543.y) * _e13751)) + (vec3<f32>(_e14545.x, _e14545.y, _e14547.x) * _e13755)) + (vec3<f32>(_e14547.y, _e14549.x, _e14549.y) * _e13756)) + (vec3<f32>(_e14551.x, _e14551.y, unpack2x16float(_e14525.y).x) * _e13760)) * _e14511);
                    let _e14614 = min((_e13742 + vec3<i32>(0i, 1i, 1i)), _e13761);
                    let _e14623 = (_e13712 + ((_e14614.x + (_e13738.x * (_e14614.y + (_e13738.y * _e14614.z)))) * 4i));
                    let _e14630 = ((((((vec3<f32>(_e14614) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13701) * _e13675) * 2f) - _e13675) - _e13674);
                    let _e14636 = (dot((_e14630 * inverseSqrt(max(dot(_e14630, _e14630), 0.0000000001f))), _e13716) + 1f);
                    let _e14642 = (_e14623 + 3i);
                    let _e14646 = global_5.member[_e14642][1u];
                    let _e14651 = (((_e14074 * _e13744.z) * ((0.25f * (_e14636 * _e14636)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14646).y > 0.5f)));
                    let _e14654 = global_5.member[_e14623];
                    let _e14658 = global_5.member[(_e14623 + 1i)];
                    let _e14662 = global_5.member[(_e14623 + 2i)];
                    let _e14665 = global_5.member[_e14642];
                    let _e14667 = unpack2x16float(_e14654.x);
                    let _e14669 = unpack2x16float(_e14654.y);
                    let _e14671 = unpack2x16float(_e14654.z);
                    let _e14673 = unpack2x16float(_e14654.w);
                    let _e14675 = unpack2x16float(_e14658.x);
                    let _e14677 = unpack2x16float(_e14658.y);
                    let _e14679 = unpack2x16float(_e14658.z);
                    let _e14681 = unpack2x16float(_e14658.w);
                    let _e14683 = unpack2x16float(_e14662.x);
                    let _e14685 = unpack2x16float(_e14662.y);
                    let _e14687 = unpack2x16float(_e14662.z);
                    let _e14689 = unpack2x16float(_e14662.w);
                    let _e14691 = unpack2x16float(_e14665.x);
                    let _e14747 = ((((((((((vec3<f32>(_e14667.x, _e14667.y, _e14669.x) * 0.282095f) + (vec3<f32>(_e14669.y, _e14671.x, _e14671.y) * _e13745)) + (vec3<f32>(_e14673.x, _e14673.y, _e14675.x) * _e13746)) + (vec3<f32>(_e14675.y, _e14677.x, _e14677.y) * _e13747)) + (vec3<f32>(_e14679.x, _e14679.y, _e14681.x) * _e13749)) + (vec3<f32>(_e14681.y, _e14683.x, _e14683.y) * _e13751)) + (vec3<f32>(_e14685.x, _e14685.y, _e14687.x) * _e13755)) + (vec3<f32>(_e14687.y, _e14689.x, _e14689.y) * _e13756)) + (vec3<f32>(_e14691.x, _e14691.y, unpack2x16float(_e14665.y).x) * _e13760)) * _e14651);
                    let _e14754 = min((_e13742 + vec3<i32>(1i, 1i, 1i)), _e13761);
                    let _e14763 = (_e13712 + ((_e14754.x + (_e13738.x * (_e14754.y + (_e13738.y * _e14754.z)))) * 4i));
                    let _e14770 = ((((((vec3<f32>(_e14754) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13701) * _e13675) * 2f) - _e13675) - _e13674);
                    let _e14776 = (dot((_e14770 * inverseSqrt(max(dot(_e14770, _e14770), 0.0000000001f))), _e13716) + 1f);
                    let _e14782 = (_e14763 + 3i);
                    let _e14786 = global_5.member[_e14782][1u];
                    let _e14791 = (((_e14215 * _e13744.z) * ((0.25f * (_e14776 * _e14776)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14786).y > 0.5f)));
                    let _e14794 = global_5.member[_e14763];
                    let _e14798 = global_5.member[(_e14763 + 1i)];
                    let _e14802 = global_5.member[(_e14763 + 2i)];
                    let _e14805 = global_5.member[_e14782];
                    let _e14807 = unpack2x16float(_e14794.x);
                    let _e14809 = unpack2x16float(_e14794.y);
                    let _e14811 = unpack2x16float(_e14794.z);
                    let _e14813 = unpack2x16float(_e14794.w);
                    let _e14815 = unpack2x16float(_e14798.x);
                    let _e14817 = unpack2x16float(_e14798.y);
                    let _e14819 = unpack2x16float(_e14798.z);
                    let _e14821 = unpack2x16float(_e14798.w);
                    let _e14823 = unpack2x16float(_e14802.x);
                    let _e14825 = unpack2x16float(_e14802.y);
                    let _e14827 = unpack2x16float(_e14802.z);
                    let _e14829 = unpack2x16float(_e14802.w);
                    let _e14831 = unpack2x16float(_e14805.x);
                    let _e14887 = ((((((((((vec3<f32>(_e14807.x, _e14807.y, _e14809.x) * 0.282095f) + (vec3<f32>(_e14809.y, _e14811.x, _e14811.y) * _e13745)) + (vec3<f32>(_e14813.x, _e14813.y, _e14815.x) * _e13746)) + (vec3<f32>(_e14815.y, _e14817.x, _e14817.y) * _e13747)) + (vec3<f32>(_e14819.x, _e14819.y, _e14821.x) * _e13749)) + (vec3<f32>(_e14821.y, _e14823.x, _e14823.y) * _e13751)) + (vec3<f32>(_e14825.x, _e14825.y, _e14827.x) * _e13755)) + (vec3<f32>(_e14827.y, _e14829.x, _e14829.y) * _e13756)) + (vec3<f32>(_e14831.x, _e14831.y, unpack2x16float(_e14805.y).x) * _e13760)) * _e14791);
                    let _e14892 = (((((((vec4<f32>(_e13902.x, _e13902.y, _e13902.z, _e13806) + vec4<f32>(_e14043.x, _e14043.y, _e14043.z, _e13947)) + vec4<f32>(_e14185.x, _e14185.y, _e14185.z, _e14089)) + vec4<f32>(_e14326.x, _e14326.y, _e14326.z, _e14230)) + vec4<f32>(_e14467.x, _e14467.y, _e14467.z, _e14371)) + vec4<f32>(_e14607.x, _e14607.y, _e14607.z, _e14511)) + vec4<f32>(_e14747.x, _e14747.y, _e14747.z, _e14651)) + vec4<f32>(_e14887.x, _e14887.y, _e14887.z, _e14791));
                    phi_43582_ = _e13637;
                    if (_e14892.w > 0.00001f) {
                        phi_43582_ = mix(_e13637, ((max(_e14892.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e14892.w)) * _e13706.z), vec3(_e13694));
                    }
                    let _e14904 = phi_43582_;
                    phi_43581_ = _e14904;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e14906 = phi_43581_;
                    phi_42730_ = _e14906;
                    phi_42729_ = (_e13639 + 1i);
                }
            }
            let _e15529 = local_168;
            phi_42731_ = _e15529;
        }
        let _e14909 = phi_42731_;
        phi_42938_ = (_e14909 * _e2286);
    }
    let _e14912 = phi_42938_;
    let _e14915 = global.member_33[3u];
    phi_42967_ = _e14912;
    if (_e14915 > 0.5f) {
        phi_42967_ = (_e14912 / (vec3<f32>(1f, 1f, 1f) + _e14912));
    }
    let _e14920 = phi_42967_;
    let _e14923 = global_24.member_1[3u];
    let _e14924 = (_e14923 > 0.5f);
    phi_7654_ = _e14924;
    if _e14924 {
        phi_7654_ = (_e14915 < 0.5f);
    }
    let _e14927 = phi_7654_;
    phi_42968_ = ((_e620 * _e623) * _e610.w);
    if _e14927 {
        phi_42968_ = (-1f - max(dot((_e13483 * (1f - _e13545)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e14934 = phi_42968_;
    global_33 = vec4<f32>(_e14920.x, _e14920.y, _e14920.z, _e14934);
    let _e14939 = global_35;
    let _e14940 = global_36;
    switch bitcast<i32>(0u) {
        default: {
            if (_e14940.w <= 0f) {
                phi_43259_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_43259_ = (((_e14940.xy / vec2(_e14940.w)) - (_e14939.xy / vec2(_e14939.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e14954 = phi_43259_;
    global_34 = _e14954;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @builtin(front_facing) param_8: bool, @location(2) param_9: vec2<f32>, @location(3) param_10: vec4<f32>, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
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
    global_30 = param_11;
    global_35 = param_12;
    global_36 = param_13;
    function_();
    let _e30 = global_33;
    let _e31 = global_34;
    return FragmentOutput(_e30, _e31);
}

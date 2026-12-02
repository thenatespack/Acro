// Generated from mesh_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 53ac2d2b510ab4c9
// glsl-fnv1a64: dc6b24bfa5314702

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
@group(2) @binding(12) 
var global_23: texture_2d<f32>;
var<private> global_24: vec2<f32>;
@group(2) @binding(9) 
var global_25: texture_2d<f32>;
var<private> global_26: vec4<f32>;
var<private> global_27: bool;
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
    var local: array<f32, 9>;
    var local_1: array<vec2<f32>, 3>;
    var local_2: array<vec2<f32>, 3>;
    var local_3: array<vec2<f32>, 3>;
    var local_4: array<vec2<f32>, 3>;
    var local_5: array<vec3<f32>, 6>;
    var local_6: array<vec3<f32>, 6>;
    var local_7: array<vec3<i32>, 6>;
    var local_8: array<vec3<i32>, 6>;
    var local_9: array<vec4<i32>, 6>;
    var local_10: array<vec4<i32>, 6>;
    var local_11: array<vec4<i32>, 6>;
    var local_12: array<vec4<i32>, 6>;
    var local_13: array<f32, 9>;
    var local_14: array<vec2<f32>, 3>;
    var local_15: array<vec2<f32>, 3>;
    var local_16: array<vec2<f32>, 3>;
    var local_17: array<vec2<f32>, 3>;
    var local_18: array<vec3<f32>, 6>;
    var local_19: array<vec3<f32>, 6>;
    var local_20: array<f32, 9>;
    var local_21: array<f32, 9>;
    var local_22: array<vec2<f32>, 3>;
    var local_23: array<vec2<f32>, 3>;
    var local_24: array<vec2<f32>, 3>;
    var local_25: array<vec2<f32>, 3>;
    var local_26: array<vec3<f32>, 4>;
    var local_27: array<vec3<f32>, 4>;
    var phi_23925_: vec2<f32>;
    var phi_23926_: vec2<f32>;
    var phi_23927_: vec2<f32>;
    var phi_23928_: vec2<f32>;
    var phi_23929_: vec2<f32>;
    var phi_23930_: vec2<f32>;
    var phi_23931_: vec2<f32>;
    var phi_23932_: vec2<f32>;
    var phi_23933_: vec2<f32>;
    var phi_23934_: vec4<f32>;
    var phi_23935_: vec4<f32>;
    var phi_23936_: vec4<f32>;
    var phi_24107_: vec4<f32>;
    var phi_24085_: vec2<f32>;
    var phi_24058_: vec4<f32>;
    var phi_24038_: vec2<f32>;
    var phi_24013_: vec4<f32>;
    var phi_23994_: vec2<f32>;
    var phi_23975_: vec3<f32>;
    var phi_23955_: vec3<f32>;
    var phi_23937_: vec4<f32>;
    var phi_23940_: vec3<f32>;
    var phi_23938_: f32;
    var local_28: vec3<f32>;
    var phi_24824_: vec2<f32>;
    var phi_24759_: f32;
    var phi_24250_: vec3<f32>;
    var phi_23943_: vec3<f32>;
    var phi_23970_: vec3<f32>;
    var phi_24651_: vec4<f32>;
    var phi_23952_: vec3<f32>;
    var phi_23944_: vec3<f32>;
    var phi_24025_: vec2<f32>;
    var phi_24026_: vec3<f32>;
    var phi_24076_: vec3<f32>;
    var phi_24069_: vec2<f32>;
    var phi_24070_: vec3<f32>;
    var phi_24125_: vec3<f32>;
    var phi_24118_: vec2<f32>;
    var phi_24119_: vec3<f32>;
    var phi_24126_: vec3<f32>;
    var phi_23946_: vec2<f32>;
    var phi_23947_: vec3<f32>;
    var phi_24132_: vec3<f32>;
    var phi_24131_: vec3<f32>;
    var phi_24130_: vec3<f32>;
    var phi_24127_: f32;
    var phi_4554_: bool;
    var phi_24901_: vec3<f32>;
    var phi_24133_: i32;
    var phi_7209_: bool;
    var local_29: i32;
    var local_30: i32;
    var phi_24135_: f32;
    var local_31: i32;
    var local_32: i32;
    var phi_7399_: bool;
    var phi_7406_: bool;
    var phi_7413_: bool;
    var local_33: i32;
    var local_34: i32;
    var local_35: i32;
    var local_36: f32;
    var phi_24152_: vec2<f32>;
    var phi_24150_: f32;
    var phi_24149_: f32;
    var phi_24148_: i32;
    var local_37: f32;
    var local_38: f32;
    var phi_24140_: f32;
    var phi_24137_: i32;
    var phi_24146_: f32;
    var phi_24143_: i32;
    var local_39: f32;
    var phi_24147_: f32;
    var phi_24151_: f32;
    var phi_24153_: f32;
    var local_40: i32;
    var local_41: i32;
    var local_42: i32;
    var local_43: bool;
    var phi_24164_: f32;
    var phi_7878_: bool;
    var phi_7885_: bool;
    var phi_7892_: bool;
    var local_44: f32;
    var phi_24182_: vec2<f32>;
    var phi_24180_: f32;
    var phi_24179_: f32;
    var phi_24178_: i32;
    var local_45: f32;
    var local_46: f32;
    var phi_24170_: f32;
    var phi_24167_: i32;
    var phi_24176_: f32;
    var phi_24173_: i32;
    var local_47: f32;
    var phi_24177_: f32;
    var phi_24181_: f32;
    var phi_24183_: f32;
    var phi_24209_: f32;
    var phi_24206_: vec3<f32>;
    var phi_24208_: f32;
    var phi_24205_: vec3<f32>;
    var phi_24211_: vec3<f32>;
    var phi_24210_: f32;
    var phi_24954_: f32;
    var phi_24882_: vec3<f32>;
    var phi_24509_: vec4<f32>;
    var phi_24595_: vec4<f32>;
    var phi_24596_: vec4<f32>;
    var phi_24597_: vec4<f32>;
    var phi_24598_: f32;
    var phi_24623_: vec4<f32>;
    var phi_24635_: vec4<f32>;
    var phi_24636_: vec4<f32>;
    var phi_24637_: vec4<f32>;
    var phi_24696_: f32;
    var phi_25056_: f32;
    var phi_25613_: vec3<f32>;
    var phi_25612_: i32;
    var local_48: vec3<f32>;
    var phi_25614_: vec3<f32>;
    var phi_25624_: vec3<f32>;
    var phi_25623_: i32;
    var local_49: vec3<f32>;
    var phi_25625_: vec3<f32>;
    var phi_25631_: vec3<f32>;
    var phi_25630_: i32;
    var phi_25930_: f32;
    var phi_25968_: vec3<f32>;
    var phi_25967_: vec3<f32>;
    var local_50: vec3<f32>;
    var phi_25641_: vec3<f32>;
    var phi_25642_: vec3<f32>;
    var phi_25638_: u32;
    var phi_11711_: bool;
    var phi_11718_: bool;
    var phi_11725_: bool;
    var phi_11732_: bool;
    var phi_25823_: vec2<f32>;
    var phi_25821_: f32;
    var phi_25820_: f32;
    var phi_25819_: i32;
    var local_51: f32;
    var local_52: f32;
    var phi_25811_: f32;
    var phi_25808_: i32;
    var phi_25817_: f32;
    var phi_25814_: i32;
    var local_53: f32;
    var phi_25818_: f32;
    var phi_25822_: f32;
    var phi_11804_: bool;
    var phi_25791_: i32;
    var phi_25790_: i32;
    var phi_25788_: f32;
    var phi_25807_: vec2<f32>;
    var phi_25805_: f32;
    var phi_25804_: f32;
    var phi_25803_: i32;
    var local_54: f32;
    var local_55: f32;
    var phi_25795_: f32;
    var phi_25792_: i32;
    var phi_25801_: f32;
    var phi_25798_: i32;
    var local_56: f32;
    var phi_25802_: f32;
    var phi_25806_: f32;
    var phi_25824_: f32;
    var phi_25887_: vec3<f32>;
    var phi_25640_: vec3<f32>;
    var phi_24726_: vec4<f32>;
    var phi_24740_: vec4<f32>;
    var phi_24741_: vec4<f32>;
    var phi_24742_: vec4<f32>;
    var phi_24891_: f32;
    var phi_24873_: f32;
    var phi_24939_: vec3<f32>;
    var phi_24938_: vec3<f32>;
    var phi_24943_: f32;
    var phi_24942_: f32;
    var phi_25070_: vec3<f32>;
    var phi_24974_: vec3<f32>;
    var phi_24973_: i32;
    var local_57: vec3<f32>;
    var phi_24977_: i32;
    var phi_24978_: i32;
    var phi_24984_: i32;
    var phi_24985_: i32;
    var phi_25028_: vec3<f32>;
    var phi_25016_: vec2<f32>;
    var phi_24992_: vec3<f32>;
    var phi_5103_: bool;
    var phi_25012_: f32;
    var phi_25011_: vec3<f32>;
    var phi_25010_: i32;
    var local_58: vec3<f32>;
    var local_59: f32;
    var phi_25013_: vec3<f32>;
    var phi_25037_: vec3<f32>;
    var phi_25077_: vec3<f32>;
    var phi_25076_: i32;
    var phi_25607_: f32;
    var phi_25938_: vec3<f32>;
    var phi_25937_: vec3<f32>;
    var phi_25078_: vec3<f32>;
    var phi_25101_: i32;
    var phi_25102_: i32;
    var phi_25108_: i32;
    var phi_25109_: i32;
    var phi_25115_: vec3<f32>;
    var phi_25197_: vec3<f32>;
    var phi_25131_: f32;
    var phi_25130_: i32;
    var phi_25132_: f32;
    var phi_25133_: vec3<f32>;
    var phi_25134_: vec3<f32>;
    var phi_25135_: i32;
    var phi_25136_: i32;
    var phi_25142_: vec2<u32>;
    var phi_25144_: vec2<u32>;
    var phi_25147_: vec2<u32>;
    var phi_25148_: vec2<u32>;
    var phi_25149_: i32;
    var phi_25150_: i32;
    var phi_25156_: vec2<u32>;
    var phi_25158_: vec2<u32>;
    var phi_25161_: vec2<u32>;
    var phi_25162_: vec2<u32>;
    var phi_25952_: vec3<f32>;
    var phi_25951_: f32;
    var local_60: f32;
    var local_61: vec3<f32>;
    var phi_5221_: bool;
    var phi_25272_: f32;
    var phi_25271_: vec3<f32>;
    var phi_25270_: i32;
    var local_62: vec3<f32>;
    var local_63: f32;
    var phi_25273_: vec3<f32>;
    var phi_25307_: vec3<f32>;
    var phi_25306_: vec3<f32>;
    var phi_25565_: vec3<f32>;
    var phi_25564_: vec3<f32>;
    var phi_25408_: u32;
    var phi_18041_: bool;
    var phi_18048_: bool;
    var phi_18055_: bool;
    var phi_18062_: bool;
    var phi_25444_: vec2<f32>;
    var phi_25442_: f32;
    var phi_25441_: f32;
    var phi_25440_: i32;
    var local_64: f32;
    var local_65: f32;
    var phi_25432_: f32;
    var phi_25429_: i32;
    var phi_25438_: f32;
    var phi_25435_: i32;
    var local_66: f32;
    var phi_25439_: f32;
    var phi_25443_: f32;
    var phi_18134_: bool;
    var phi_25412_: i32;
    var phi_25411_: i32;
    var phi_25409_: f32;
    var phi_25428_: vec2<f32>;
    var phi_25426_: f32;
    var phi_25425_: f32;
    var phi_25424_: i32;
    var local_67: f32;
    var local_68: f32;
    var phi_25416_: f32;
    var phi_25413_: i32;
    var phi_25422_: f32;
    var phi_25419_: i32;
    var local_69: f32;
    var phi_25423_: f32;
    var phi_25427_: f32;
    var phi_25445_: f32;
    var phi_25562_: vec3<f32>;
    var phi_25643_: vec3<f32>;
    var phi_25639_: vec3<f32>;
    var phi_25726_: f32;
    var phi_25729_: f32;
    var phi_25739_: vec3<f32>;
    var phi_25738_: i32;
    var local_70: vec3<f32>;
    var phi_25740_: vec3<f32>;
    var phi_25744_: vec3<f32>;
    var phi_25743_: i32;
    var phi_25783_: f32;
    var phi_25982_: vec3<f32>;
    var phi_25981_: vec3<f32>;
    var phi_25745_: vec3<f32>;
    var phi_25780_: vec3<f32>;
    var phi_25781_: vec3<f32>;
    var phi_25782_: vec2<f32>;
    var local_71: vec2<f32>;
    var local_72: f32;
    var local_73: f32;
    var local_74: vec3<f32>;
    var local_75: f32;
    var local_76: f32;
    var local_77: vec3<f32>;
    var local_78: vec3<f32>;
    var local_79: vec3<f32>;
    var local_80: f32;
    var local_81: f32;
    var local_82: vec3<f32>;
    var local_83: vec3<f32>;

    let _e281 = global_9.member_2;
    let _e283 = global_24;
    let _e287 = global_9.member_2[2u];
    let _e290 = global_9.member_3;
    let _e295 = global_9.member_3[2u];
    let _e297 = vec2<f32>((dot(_e281.xy, _e283) + _e287), (dot(_e290.xy, _e283) + _e295));
    let _e300 = global_9.member_7[0u];
    let _e301 = (_e300 > 0f);
    if _e301 {
        let _e304 = global_9.member_7[1u];
        let _e305 = global_13;
        let _e306 = global_14;
        let _e307 = global_15;
        let _e310 = global_10;
        let _e313 = normalize((transpose(mat3x3<f32>(_e305, _e306, _e307)) * normalize(_e310)));
        let _e316 = max((abs(_e313) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e317 = (_e316 * _e316);
        let _e325 = (_e317 / vec3(max(((_e317.x + _e317.y) + _e317.z), 0.00000001f)));
        let _e326 = global_12;
        let _e327 = (_e326 * _e300);
        let _e328 = dpdx(_e326);
        let _e329 = (_e328 * _e300);
        let _e330 = dpdy(_e326);
        let _e331 = (_e330 * _e300);
        let _e333 = global_9.member_7;
        let _e334 = _e333.zw;
        let _e337 = ((_e304 > 0.5f) && (_e304 < 1.5f));
        if _e337 {
            phi_23925_ = _e327.yz;
        } else {
            phi_23925_ = vec2<f32>(_e327.z, -(_e327.y));
        }
        let _e344 = phi_23925_;
        let _e345 = (_e344 + _e334);
        let _e346 = (_e304 > 1.5f);
        if _e346 {
            phi_23926_ = _e327.zx;
        } else {
            phi_23926_ = _e327.xz;
        }
        let _e350 = phi_23926_;
        let _e351 = (_e350 + _e334);
        if _e337 {
            phi_23927_ = _e327.yx;
        } else {
            phi_23927_ = vec2<f32>(_e327.x, -(_e327.y));
        }
        let _e358 = phi_23927_;
        let _e359 = (_e358 + _e334);
        if _e337 {
            phi_23928_ = _e329.yz;
        } else {
            phi_23928_ = vec2<f32>(_e329.z, -(_e329.y));
        }
        let _e366 = phi_23928_;
        if _e337 {
            phi_23929_ = _e331.yz;
        } else {
            phi_23929_ = vec2<f32>(_e331.z, -(_e331.y));
        }
        let _e373 = phi_23929_;
        let _e378 = vec4<f32>(_e366.x, _e366.y, _e373.x, _e373.y);
        if _e346 {
            phi_23930_ = _e329.zx;
        } else {
            phi_23930_ = _e329.xz;
        }
        let _e382 = phi_23930_;
        if _e346 {
            phi_23931_ = _e331.zx;
        } else {
            phi_23931_ = _e331.xz;
        }
        let _e386 = phi_23931_;
        let _e391 = vec4<f32>(_e382.x, _e382.y, _e386.x, _e386.y);
        if _e337 {
            phi_23932_ = _e329.yx;
        } else {
            phi_23932_ = vec2<f32>(_e329.x, -(_e329.y));
        }
        let _e398 = phi_23932_;
        if _e337 {
            phi_23933_ = _e331.yx;
        } else {
            phi_23933_ = vec2<f32>(_e331.x, -(_e331.y));
        }
        let _e405 = phi_23933_;
        let _e410 = vec4<f32>(_e398.x, _e398.y, _e405.x, _e405.y);
        phi_23934_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e325.x > 0f) {
            let _e415 = textureSampleGrad(global_25, global_6, _e345, _e378.xy, _e378.zw);
            phi_23934_ = (_e415 * _e325.x);
        }
        let _e418 = phi_23934_;
        phi_23935_ = _e418;
        if (_e325.y > 0f) {
            let _e423 = textureSampleGrad(global_25, global_6, _e351, _e391.xy, _e391.zw);
            phi_23935_ = (_e418 + (_e423 * _e325.y));
        }
        let _e427 = phi_23935_;
        phi_23936_ = _e427;
        if (_e325.z > 0f) {
            let _e432 = textureSampleGrad(global_25, global_6, _e359, _e410.xy, _e410.zw);
            phi_23936_ = (_e427 + (_e432 * _e325.z));
        }
        let _e436 = phi_23936_;
        phi_24107_ = _e410;
        phi_24085_ = _e359;
        phi_24058_ = _e391;
        phi_24038_ = _e351;
        phi_24013_ = _e378;
        phi_23994_ = _e345;
        phi_23975_ = _e325;
        phi_23955_ = _e313;
        phi_23937_ = _e436;
    } else {
        let _e437 = textureSample(global_25, global_6, _e297);
        phi_24107_ = vec4<f32>();
        phi_24085_ = vec2<f32>();
        phi_24058_ = vec4<f32>();
        phi_24038_ = vec2<f32>();
        phi_24013_ = vec4<f32>();
        phi_23994_ = vec2<f32>();
        phi_23975_ = vec3<f32>();
        phi_23955_ = vec3<f32>();
        phi_23937_ = _e437;
    }
    let _e439 = phi_24107_;
    let _e441 = phi_24085_;
    let _e443 = phi_24058_;
    let _e445 = phi_24038_;
    let _e447 = phi_24013_;
    let _e449 = phi_23994_;
    let _e451 = phi_23975_;
    let _e453 = phi_23955_;
    let _e455 = phi_23937_;
    let _e456 = global_26;
    let _e457 = _e456.xyz;
    let _e459 = global_9.member;
    let _e462 = _e455.xyz;
    let _e463 = ((_e457 * _e459.xyz) * _e462);
    let _e465 = global_26[3u];
    let _e468 = global_9.member[3u];
    let _e474 = global_9.member_1[0u];
    phi_23940_ = _e463;
    if (_e474 > 0.5f) {
        let _e476 = global_18;
        let _e479 = floor((_e476.xz * vec2<f32>(0.5f, 0.5f)));
        let _e483 = abs((_e479.x + _e479.y));
        phi_23940_ = (_e463 * select(0.75f, 1f, ((_e483 - (floor((_e483 / 2f)) * 2f)) < 0.5f)));
    }
    let _e492 = phi_23940_;
    let _e495 = global_9.member_3[3u];
    phi_24824_ = vec2<f32>(0f, 0f);
    phi_24759_ = 0f;
    phi_24250_ = _e492;
    if (_e495 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e500 = global_9.member_2[3u];
                let _e502 = vec4<f32>(_e500, _e495, 0f, 0f).xyy;
                let _e504 = floor((_e502 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e506 = (_e502 - (_e504 * 65536f));
                let _e508 = floor((_e506 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e510 = (_e506 - (_e508 * 256f));
                let _e522 = (_e504.y - 128f);
                let _e529 = (floor((_e522 * 0.03125f)) * 0.33333334f);
                let _e533 = global_10;
                let _e534 = normalize(_e533);
                let _e535 = global_11;
                let _e536 = _e535.xyz;
                let _e537 = dot(_e534, _e536);
                let _e543 = ((_e537 / max(length((_e536 - (_e534 * _e537))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e510.x, _e508.x, _e504.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_71 = (vec2<f32>(_e510.y, _e508.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e543) < -2f) {
                    phi_23938_ = 0f;
                    break;
                }
                let _e546 = global_12;
                let _e547 = (_e546 * (4f * exp2(((_e522 - (floor((_e522 / 32f)) * 32f)) * 0.33333334f))));
                let _e548 = floor(_e547);
                let _e549 = (_e547 - _e548);
                let _e553 = ((_e549 * _e549) * (vec3<f32>(3f, 3f, 3f) - (_e549 * 2f)));
                let _e555 = bitcast<vec3<u32>>(vec3<i32>(_e548));
                let _e564 = ((((_e555.x * 1597334677u) ^ (_e555.y * 3812015801u)) ^ (_e555.z * 2798796415u)) * 1597334677u);
                let _e573 = bitcast<vec3<u32>>(vec3<i32>((_e548 + vec3<f32>(1f, 0f, 0f))));
                let _e582 = ((((_e573.x * 1597334677u) ^ (_e573.y * 3812015801u)) ^ (_e573.z * 2798796415u)) * 1597334677u);
                let _e593 = bitcast<vec3<u32>>(vec3<i32>((_e548 + vec3<f32>(0f, 1f, 0f))));
                let _e602 = ((((_e593.x * 1597334677u) ^ (_e593.y * 3812015801u)) ^ (_e593.z * 2798796415u)) * 1597334677u);
                let _e611 = bitcast<vec3<u32>>(vec3<i32>((_e548 + vec3<f32>(1f, 1f, 0f))));
                let _e620 = ((((_e611.x * 1597334677u) ^ (_e611.y * 3812015801u)) ^ (_e611.z * 2798796415u)) * 1597334677u);
                let _e632 = bitcast<vec3<u32>>(vec3<i32>((_e548 + vec3<f32>(0f, 0f, 1f))));
                let _e641 = ((((_e632.x * 1597334677u) ^ (_e632.y * 3812015801u)) ^ (_e632.z * 2798796415u)) * 1597334677u);
                let _e650 = bitcast<vec3<u32>>(vec3<i32>((_e548 + vec3<f32>(1f, 0f, 1f))));
                let _e659 = ((((_e650.x * 1597334677u) ^ (_e650.y * 3812015801u)) ^ (_e650.z * 2798796415u)) * 1597334677u);
                let _e669 = bitcast<vec3<u32>>(vec3<i32>((_e548 + vec3<f32>(0f, 1f, 1f))));
                let _e678 = ((((_e669.x * 1597334677u) ^ (_e669.y * 3812015801u)) ^ (_e669.z * 2798796415u)) * 1597334677u);
                let _e687 = bitcast<vec3<u32>>(vec3<i32>((_e548 + vec3<f32>(1f, 1f, 1f))));
                let _e696 = ((((_e687.x * 1597334677u) ^ (_e687.y * 3812015801u)) ^ (_e687.z * 2798796415u)) * 1597334677u);
                let _e709 = ((_e547 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e710 = floor(_e709);
                let _e711 = (_e709 - _e710);
                let _e715 = ((_e711 * _e711) * (vec3<f32>(3f, 3f, 3f) - (_e711 * 2f)));
                let _e717 = bitcast<vec3<u32>>(vec3<i32>(_e710));
                let _e726 = ((((_e717.x * 1597334677u) ^ (_e717.y * 3812015801u)) ^ (_e717.z * 2798796415u)) * 1597334677u);
                let _e735 = bitcast<vec3<u32>>(vec3<i32>((_e710 + vec3<f32>(1f, 0f, 0f))));
                let _e744 = ((((_e735.x * 1597334677u) ^ (_e735.y * 3812015801u)) ^ (_e735.z * 2798796415u)) * 1597334677u);
                let _e755 = bitcast<vec3<u32>>(vec3<i32>((_e710 + vec3<f32>(0f, 1f, 0f))));
                let _e764 = ((((_e755.x * 1597334677u) ^ (_e755.y * 3812015801u)) ^ (_e755.z * 2798796415u)) * 1597334677u);
                let _e773 = bitcast<vec3<u32>>(vec3<i32>((_e710 + vec3<f32>(1f, 1f, 0f))));
                let _e782 = ((((_e773.x * 1597334677u) ^ (_e773.y * 3812015801u)) ^ (_e773.z * 2798796415u)) * 1597334677u);
                let _e794 = bitcast<vec3<u32>>(vec3<i32>((_e710 + vec3<f32>(0f, 0f, 1f))));
                let _e803 = ((((_e794.x * 1597334677u) ^ (_e794.y * 3812015801u)) ^ (_e794.z * 2798796415u)) * 1597334677u);
                let _e812 = bitcast<vec3<u32>>(vec3<i32>((_e710 + vec3<f32>(1f, 0f, 1f))));
                let _e821 = ((((_e812.x * 1597334677u) ^ (_e812.y * 3812015801u)) ^ (_e812.z * 2798796415u)) * 1597334677u);
                let _e831 = bitcast<vec3<u32>>(vec3<i32>((_e710 + vec3<f32>(0f, 1f, 1f))));
                let _e840 = ((((_e831.x * 1597334677u) ^ (_e831.y * 3812015801u)) ^ (_e831.z * 2798796415u)) * 1597334677u);
                let _e849 = bitcast<vec3<u32>>(vec3<i32>((_e710 + vec3<f32>(1f, 1f, 1f))));
                let _e858 = ((((_e849.x * 1597334677u) ^ (_e849.y * 3812015801u)) ^ (_e849.z * 2798796415u)) * 1597334677u);
                let _e871 = mix(0.45f, 0.05f, _e529);
                phi_23938_ = smoothstep(-(_e871), _e871, ((_e543 + -24.45f) + ((((mix(mix(mix((f32(((_e564 ^ (_e564 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e582 ^ (_e582 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e553.x), mix((f32(((_e602 ^ (_e602 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e620 ^ (_e620 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e553.x), _e553.y), mix(mix((f32(((_e641 ^ (_e641 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e659 ^ (_e659 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e553.x), mix((f32(((_e678 ^ (_e678 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e696 ^ (_e696 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e553.x), _e553.y), _e553.z) * 0.65f) + (mix(mix(mix((f32(((_e726 ^ (_e726 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e744 ^ (_e744 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e715.x), mix((f32(((_e764 ^ (_e764 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e782 ^ (_e782 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e715.x), _e715.y), mix(mix((f32(((_e803 ^ (_e803 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e821 ^ (_e821 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e715.x), mix((f32(((_e840 ^ (_e840 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e858 ^ (_e858 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e715.x), _e715.y), _e715.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e529))));
                break;
            }
        }
        let _e880 = phi_23938_;
        let _e882 = local_28;
        let _e8801 = local_71;
        phi_24824_ = _e8801;
        phi_24759_ = _e880;
        phi_24250_ = mix(_e492, ((_e457 * _e882) * mix(vec3<f32>(1f, 1f, 1f), (_e462 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e880));
    }
    let _e890 = phi_24824_;
    let _e892 = phi_24759_;
    let _e894 = phi_24250_;
    let _e895 = global_10;
    let _e896 = normalize(_e895);
    let _e899 = global_9.member_6[3u];
    let _e900 = (_e899 < -0.5f);
    phi_24651_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_23952_ = _e453;
    phi_23944_ = _e896;
    if _e900 {
        let _e901 = textureSample(global_23, global_6, _e283);
        let _e902 = global_11;
        let _e903 = _e902.xyz;
        let _e906 = (_e903 - (_e896 * dot(_e896, _e903)));
        phi_23943_ = _e896;
        if (dot(_e906, _e906) > 0.000000000001f) {
            let _e909 = normalize(_e906);
            let _e912 = global_11[3u];
            phi_23943_ = normalize((((_e909 * ((_e901.x * 2f) - 1f)) + ((cross(_e896, _e909) * select(1f, -1f, (_e912 < 0f))) * ((_e901.y * 2f) - 1f))) + (_e896 * ((_e901.z * 2f) - 1f))));
        }
        let _e932 = phi_23943_;
        phi_23970_ = _e453;
        if _e301 {
            let _e933 = global_13;
            let _e934 = global_14;
            let _e935 = global_15;
            phi_23970_ = normalize((transpose(mat3x3<f32>(_e933, _e934, _e935)) * _e932));
        }
        let _e941 = phi_23970_;
        phi_24651_ = _e901;
        phi_23952_ = _e941;
        phi_23944_ = _e932;
    }
    let _e943 = phi_24651_;
    let _e945 = phi_23952_;
    let _e947 = phi_23944_;
    let _e950 = global_9.member_6[1u];
    let _e951 = (_e950 > 0.5f);
    if (_e951 && _e301) {
        let _e955 = global_9.member_7[1u];
        let _e958 = ((_e955 > 0.5f) && (_e955 < 1.5f));
        let _e960 = sign((_e945 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_24076_ = vec3<f32>(0f, 0f, 0f);
        if (_e451.x > 0f) {
            let _e963 = vec3(_e958);
            let _e964 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e963);
            let _e965 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e963);
            let _e967 = vec3<f32>(_e960.x, 0f, 0f);
            let _e970 = textureSampleGrad(global_16, global_6, _e449, _e447.xy, _e447.zw);
            let _e973 = global_9.member_6[2u];
            if (_e973 > 0.5f) {
                if (_e973 > 1.5f) {
                    phi_24025_ = _e970.xw;
                } else {
                    phi_24025_ = _e970.xy;
                }
                let _e979 = phi_24025_;
                let _e981 = ((_e979 * 2f) - vec2<f32>(1f, 1f));
                phi_24026_ = vec3<f32>(_e981.x, _e981.y, sqrt(clamp((1f - dot(_e981, _e981)), 0f, 1f)));
            } else {
                phi_24026_ = ((_e970.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e993 = phi_24026_;
            let _e996 = global_9.member_4[2u];
            let _e998 = (_e993.xy * _e996);
            let _e1003 = vec3<f32>(_e998.x, _e993.y, _e993.z);
            let _e1013 = (vec3<f32>(dot(_e945, _e964), dot(_e945, _e965), dot(_e945, _e967)) + vec3<f32>(0f, 0f, 1f));
            let _e1014 = (vec3<f32>(_e1003.x, _e998.y, _e1003.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1020 = (((_e1013 * dot(_e1013, _e1014)) / vec3(_e1013.z)) - _e1014);
            phi_24076_ = ((((_e964 * _e1020.x) + (_e965 * _e1020.y)) + (_e967 * _e1020.z)) * _e451.x);
        }
        let _e1031 = phi_24076_;
        phi_24125_ = _e1031;
        if (_e451.y > 0f) {
            let _e1035 = vec3((_e955 > 1.5f));
            let _e1036 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1035);
            let _e1037 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1035);
            let _e1039 = vec3<f32>(0f, _e960.y, 0f);
            let _e1042 = textureSampleGrad(global_16, global_6, _e445, _e443.xy, _e443.zw);
            let _e1045 = global_9.member_6[2u];
            if (_e1045 > 0.5f) {
                if (_e1045 > 1.5f) {
                    phi_24069_ = _e1042.xw;
                } else {
                    phi_24069_ = _e1042.xy;
                }
                let _e1051 = phi_24069_;
                let _e1053 = ((_e1051 * 2f) - vec2<f32>(1f, 1f));
                phi_24070_ = vec3<f32>(_e1053.x, _e1053.y, sqrt(clamp((1f - dot(_e1053, _e1053)), 0f, 1f)));
            } else {
                phi_24070_ = ((_e1042.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1065 = phi_24070_;
            let _e1068 = global_9.member_4[2u];
            let _e1070 = (_e1065.xy * _e1068);
            let _e1075 = vec3<f32>(_e1070.x, _e1065.y, _e1065.z);
            let _e1085 = (vec3<f32>(dot(_e945, _e1036), dot(_e945, _e1037), dot(_e945, _e1039)) + vec3<f32>(0f, 0f, 1f));
            let _e1086 = (vec3<f32>(_e1075.x, _e1070.y, _e1075.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1092 = (((_e1085 * dot(_e1085, _e1086)) / vec3(_e1085.z)) - _e1086);
            phi_24125_ = (_e1031 + ((((_e1036 * _e1092.x) + (_e1037 * _e1092.y)) + (_e1039 * _e1092.z)) * _e451.y));
        }
        let _e1104 = phi_24125_;
        phi_24126_ = _e1104;
        if (_e451.z > 0f) {
            let _e1107 = vec3(_e958);
            let _e1108 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1107);
            let _e1109 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1107);
            let _e1111 = vec3<f32>(0f, 0f, _e960.z);
            let _e1114 = textureSampleGrad(global_16, global_6, _e441, _e439.xy, _e439.zw);
            let _e1117 = global_9.member_6[2u];
            if (_e1117 > 0.5f) {
                if (_e1117 > 1.5f) {
                    phi_24118_ = _e1114.xw;
                } else {
                    phi_24118_ = _e1114.xy;
                }
                let _e1123 = phi_24118_;
                let _e1125 = ((_e1123 * 2f) - vec2<f32>(1f, 1f));
                phi_24119_ = vec3<f32>(_e1125.x, _e1125.y, sqrt(clamp((1f - dot(_e1125, _e1125)), 0f, 1f)));
            } else {
                phi_24119_ = ((_e1114.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1137 = phi_24119_;
            let _e1140 = global_9.member_4[2u];
            let _e1142 = (_e1137.xy * _e1140);
            let _e1147 = vec3<f32>(_e1142.x, _e1137.y, _e1137.z);
            let _e1157 = (vec3<f32>(dot(_e945, _e1108), dot(_e945, _e1109), dot(_e945, _e1111)) + vec3<f32>(0f, 0f, 1f));
            let _e1158 = (vec3<f32>(_e1147.x, _e1142.y, _e1147.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1164 = (((_e1157 * dot(_e1157, _e1158)) / vec3(_e1157.z)) - _e1158);
            phi_24126_ = (_e1104 + ((((_e1108 * _e1164.x) + (_e1109 * _e1164.y)) + (_e1111 * _e1164.z)) * _e451.z));
        }
        let _e1176 = phi_24126_;
        let _e1177 = global_13;
        let _e1178 = global_14;
        let _e1179 = global_15;
        let _e1182 = cross(_e1177, _e1178);
        phi_24130_ = normalize(((mat3x3<f32>(cross(_e1178, _e1179), cross(_e1179, _e1177), _e1182) * _e1176) * select(1f, -1f, (dot(_e1182, _e1179) < 0f))));
    } else {
        phi_24131_ = _e947;
        if _e951 {
            let _e1190 = global_11;
            let _e1191 = _e1190.xyz;
            let _e1194 = (_e1191 - (_e947 * dot(_e947, _e1191)));
            phi_24132_ = _e947;
            if (dot(_e1194, _e1194) > 0.000000000001f) {
                let _e1197 = normalize(_e1194);
                let _e1200 = global_11[3u];
                let _e1204 = textureSample(global_16, global_6, _e297);
                let _e1207 = global_9.member_6[2u];
                if (_e1207 > 0.5f) {
                    if (_e1207 > 1.5f) {
                        phi_23946_ = _e1204.xw;
                    } else {
                        phi_23946_ = _e1204.xy;
                    }
                    let _e1213 = phi_23946_;
                    let _e1215 = ((_e1213 * 2f) - vec2<f32>(1f, 1f));
                    phi_23947_ = vec3<f32>(_e1215.x, _e1215.y, sqrt(clamp((1f - dot(_e1215, _e1215)), 0f, 1f)));
                } else {
                    phi_23947_ = ((_e1204.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1227 = phi_23947_;
                let _e1230 = global_9.member_4[2u];
                let _e1232 = (_e1227.xy * _e1230);
                phi_24132_ = normalize((((_e1197 * _e1232.x) + ((cross(_e947, _e1197) * select(1f, -1f, (_e1200 < 0f))) * _e1232.y)) + (_e947 * _e1227.z)));
            }
            let _e1243 = phi_24132_;
            phi_24131_ = _e1243;
        }
        let _e1245 = phi_24131_;
        phi_24130_ = _e1245;
    }
    let _e1247 = phi_24130_;
    let _e1250 = global_9.member_5[3u];
    let _e1251 = (_e1250 > 0.5f);
    if _e1251 {
        let _e1254 = global_9.member_1[2u];
        phi_24127_ = clamp(_e1254, 0f, 1f);
    } else {
        phi_24127_ = 0f;
    }
    let _e1257 = phi_24127_;
    phi_4554_ = _e1251;
    if _e1251 {
        let _e1258 = global_27;
        phi_4554_ = !(_e1258);
    }
    let _e1261 = phi_4554_;
    phi_24901_ = _e1247;
    if (_e1261 && (_e1257 <= 0f)) {
        phi_24901_ = -(_e1247);
    }
    let _e1266 = phi_24901_;
    let _e1268 = global.member_4;
    let _e1270 = normalize(_e1268.xyz);
    let _e1272 = global.member_6;
    let _e1273 = _e1272.xyz;
    let _e1274 = global_18;
    let _e1275 = (_e1273 - _e1274);
    let _e1276 = normalize(_e1275);
    let _e1278 = normalize((_e1270 + _e1276));
    let _e1279 = global_27;
    let _e1281 = (_e896 * select(-1f, 1f, _e1279));
    let _e1283 = global_28[0u];
    let _e1284 = (_e1283 > 0.5f);
    let _e1287 = global.member_5[3u];
    phi_24954_ = 1f;
    phi_24882_ = _e894;
    if ((_e1287 > 0.5f) && _e1284) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1293 = global.member_21[0u];
                let _e1294 = i32(_e1293);
                let _e1296 = global.member_20;
                let _e1301 = global.member_20[3u];
                let _e1302 = (dot(_e1296.xyz, _e1274) + _e1301);
                phi_24133_ = 0i;
                loop {
                    let _e1304 = phi_24133_;
                    local_29 = _e1304;
                    local_30 = _e1304;
                    local_31 = _e1304;
                    local_32 = _e1304;
                    local_33 = _e1304;
                    local_34 = _e1304;
                    local_35 = _e1304;
                    local_40 = _e1304;
                    local_41 = _e1304;
                    local_42 = _e1304;
                    let _e1306 = (_e1304 < (_e1294 - 1i));
                    phi_7209_ = _e1306;
                    if _e1306 {
                        let _e1309 = global.member_16[_e1304];
                        phi_7209_ = (_e1302 > _e1309);
                    }
                    let _e1312 = phi_7209_;
                    if _e1312 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_24133_ = (_e1304 + 1i);
                    }
                }
                let _e1316 = local_29;
                let _e1318 = global.member_16[_e1316];
                if (_e1302 > _e1318) {
                    phi_24211_ = vec3<f32>(1f, 1f, 1f);
                    phi_24210_ = 1f;
                    break;
                }
                let _e1320 = dot(_e1281, _e1270);
                let _e1324 = sqrt(max((1f - (_e1320 * _e1320)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1328 = global.member_25[2u];
                        let _e1329 = (_e1328 <= 0f);
                        local_36 = _e1328;
                        local_43 = _e1329;
                        local_44 = _e1328;
                        if _e1329 {
                            let _e1332 = global.member_22[2u];
                            phi_24135_ = _e1332;
                            break;
                        }
                        let _e1335 = global.member_14[0i];
                        let _e1338 = local_30;
                        let _e1340 = global.member_14[_e1338];
                        let _e1360 = global.member_25[3u];
                        phi_24135_ = max((_e1360 * (length(vec3<f32>(_e1340[0].x, _e1340[1].x, _e1340[2].x)) / length(vec3<f32>(_e1335[0].x, _e1335[1].x, _e1335[2].x)))), min(_e1360, 1f));
                        break;
                    }
                }
                let _e1365 = phi_24135_;
                let _e1368 = local_31;
                let _e1370 = global.member_18[_e1368];
                let _e1375 = (_e1274 + (_e1281 * (_e1370 * (1f + (_e1365 * _e1324)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1379 = local_32;
                        let _e1381 = global.member_14[_e1379];
                        let _e1386 = (_e1381 * vec4<f32>(_e1375.x, _e1375.y, _e1375.z, 1f));
                        let _e1388 = (_e1386.x < 0f);
                        phi_7399_ = _e1388;
                        if !(_e1388) {
                            phi_7399_ = (_e1386.x > 1f);
                        }
                        let _e1392 = phi_7399_;
                        phi_7406_ = _e1392;
                        if !(_e1392) {
                            phi_7406_ = (_e1386.y < 0f);
                        }
                        let _e1397 = phi_7406_;
                        phi_7413_ = _e1397;
                        if !(_e1397) {
                            phi_7413_ = (_e1386.y > 1f);
                        }
                        let _e1402 = phi_7413_;
                        if _e1402 {
                            phi_24153_ = 1f;
                            break;
                        }
                        let _e1404 = local_33;
                        let _e1408 = local_34;
                        let _e1414 = global.member_23;
                        let _e1415 = _e1414.xy;
                        let _e1416 = (vec2<f32>(f32((_e1404 & 1i)), f32((_e1408 >> bitcast<u32>(1i)))) * _e1415);
                        let _e1421 = local_35;
                        let _e1423 = global.member_19[_e1421];
                        let _e1424 = (min(_e1386.z, 1f) - _e1423);
                        let _e1427 = (_e1416 + (_e1386.xy * _e1415));
                        let _e1429 = global.member_22;
                        let _e1430 = _e1429.xy;
                        let _e1431 = (_e1430 * 0.5f);
                        let _e1432 = (_e1416 + _e1431);
                        let _e1434 = ((_e1416 + _e1415) - _e1431);
                        let _e1439 = vec4<f32>(_e1432.x, _e1432.y, _e1434.x, _e1434.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1442 = local_36;
                                let _e1443 = i32(_e1442);
                                if (_e1443 > 0i) {
                                    let _e1446 = global_3;
                                    let _e1452 = (fract((52.982918f * fract(dot(_e1446.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_24152_ = vec2<f32>(cos(_e1452), sin(_e1452));
                                    phi_24150_ = 0f;
                                    phi_24149_ = 0f;
                                    phi_24148_ = 0i;
                                    loop {
                                        let _e1459 = phi_24152_;
                                        let _e1461 = phi_24150_;
                                        let _e1463 = phi_24149_;
                                        let _e1465 = phi_24148_;
                                        local_37 = _e1463;
                                        local_38 = _e1461;
                                        if (_e1465 < _e1443) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1469 = ((f32(_e1465) + 0.5f) * (1f / f32(_e1443)));
                                            let _e1473 = (1f - (0.5f * _e1469));
                                            let _e1478 = clamp((_e1427 + ((_e1459 * sqrt(_e1469)) * (_e1430 * _e1365))), _e1439.xy, _e1439.zw);
                                            let _e1483 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1478.x, _e1478.y, _e1424).xy, _e1424);
                                            phi_24152_ = vec2<f32>(((_e1459.x * -0.7373688f) - (_e1459.y * 0.6754903f)), ((_e1459.x * 0.6754903f) + (_e1459.y * -0.7373688f)));
                                            phi_24150_ = (_e1461 + _e1473);
                                            phi_24149_ = (_e1463 + (_e1473 * _e1483));
                                            phi_24148_ = (_e1465 + 1i);
                                        }
                                    }
                                    let _e1498 = local_37;
                                    let _e1500 = local_38;
                                    phi_24151_ = (_e1498 / _e1500);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1505 = global.member_22[2u];
                                        let _e1506 = i32(_e1505);
                                        if (_e1506 <= 0i) {
                                            let _e1510 = clamp(_e1427, _e1439.xy, _e1439.zw);
                                            let _e1515 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1510.x, _e1510.y, _e1424).xy, _e1424);
                                            phi_24147_ = _e1515;
                                            break;
                                        }
                                        let _e1517 = ((_e1427 / _e1430) + vec2<f32>(0.5f, 0.5f));
                                        let _e1518 = floor(_e1517);
                                        let _e1519 = (_e1517 - _e1518);
                                        let _e1521 = (_e1506 == 1i);
                                        if _e1521 {
                                            let _e1522 = (_e1519 * 2f);
                                            local_24[0i] = (vec2<f32>(3f, 3f) - _e1522);
                                            local_24[1i] = (vec2<f32>(1f, 1f) + _e1522);
                                            let _e1528 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(2f, 2f) - _e1519) / _e1528) - vec2<f32>(1f, 1f));
                                            let _e1532 = local_24[1i];
                                            local_25[1i] = ((_e1519 / _e1532) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1536 = (_e1519 * 3f);
                                            local_24[0i] = (vec2<f32>(4f, 4f) - _e1536);
                                            local_24[1i] = vec2<f32>(7f, 7f);
                                            local_24[2i] = (vec2<f32>(1f, 1f) + _e1536);
                                            let _e1544 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1519 * 2f)) / _e1544) - vec2<f32>(2f, 2f));
                                            let _e1549 = local_24[1i];
                                            local_25[1i] = ((vec2<f32>(3f, 3f) + _e1519) / _e1549);
                                            let _e1552 = local_24[2i];
                                            local_25[2i] = ((_e1519 / _e1552) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1557 = select(3i, 2i, _e1521);
                                        phi_24140_ = 0f;
                                        phi_24137_ = 0i;
                                        loop {
                                            let _e1559 = phi_24140_;
                                            let _e1561 = phi_24137_;
                                            local_39 = _e1559;
                                            if (_e1561 < _e1557) {
                                                phi_24146_ = _e1559;
                                                phi_24143_ = 0i;
                                                loop {
                                                    let _e1564 = phi_24146_;
                                                    let _e1566 = phi_24143_;
                                                    local_72 = _e1564;
                                                    if (_e1566 < _e1557) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1570 = local_25[_e1566][0u];
                                                        let _e1573 = local_25[_e1561][1u];
                                                        let _e1579 = clamp((_e1430 * ((_e1518 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1570, _e1573))), _e1439.xy, _e1439.zw);
                                                        let _e1582 = local_24[_e1566][0u];
                                                        let _e1585 = local_24[_e1561][1u];
                                                        let _e1591 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1579.x, _e1579.y, _e1424).xy, _e1424);
                                                        phi_24146_ = (_e1564 + ((_e1582 * _e1585) * _e1591));
                                                        phi_24143_ = (_e1566 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8848 = local_72;
                                                phi_24140_ = _e8848;
                                                phi_24137_ = (_e1561 + 1i);
                                            }
                                        }
                                        let _e1597 = local_39;
                                        phi_24147_ = (_e1597 * select(0.0069444445f, 0.0625f, _e1521));
                                        break;
                                    }
                                }
                                let _e1600 = phi_24147_;
                                phi_24151_ = _e1600;
                                break;
                            }
                        }
                        let _e1602 = phi_24151_;
                        phi_24153_ = _e1602;
                        break;
                    }
                }
                let _e1604 = phi_24153_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1606 = local_40;
                let _e1608 = local_26[_e1606];
                let _e1611 = local_41;
                let _e1613 = global.member_17[_e1611];
                phi_24208_ = _e1604;
                phi_24205_ = _e1608;
                if (_e1302 > _e1613) {
                    let _e1617 = ((_e1302 - _e1613) / (_e1318 - _e1613));
                    let _e1619 = local_42;
                    let _e1620 = (_e1619 + 1i);
                    if (_e1620 < _e1294) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1624 = local_43;
                                if _e1624 {
                                    let _e1627 = global.member_22[2u];
                                    phi_24164_ = _e1627;
                                    break;
                                }
                                let _e1630 = global.member_14[0i];
                                let _e1633 = global.member_14[_e1620];
                                let _e1653 = global.member_25[3u];
                                phi_24164_ = max((_e1653 * (length(vec3<f32>(_e1633[0].x, _e1633[1].x, _e1633[2].x)) / length(vec3<f32>(_e1630[0].x, _e1630[1].x, _e1630[2].x)))), min(_e1653, 1f));
                                break;
                            }
                        }
                        let _e1658 = phi_24164_;
                        let _e1661 = global.member_18[_e1620];
                        let _e1666 = (_e1274 + (_e1281 * (_e1661 * (1f + (_e1658 * _e1324)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1670 = global.member_14[_e1620];
                                let _e1675 = (_e1670 * vec4<f32>(_e1666.x, _e1666.y, _e1666.z, 1f));
                                let _e1677 = (_e1675.x < 0f);
                                phi_7878_ = _e1677;
                                if !(_e1677) {
                                    phi_7878_ = (_e1675.x > 1f);
                                }
                                let _e1681 = phi_7878_;
                                phi_7885_ = _e1681;
                                if !(_e1681) {
                                    phi_7885_ = (_e1675.y < 0f);
                                }
                                let _e1686 = phi_7885_;
                                phi_7892_ = _e1686;
                                if !(_e1686) {
                                    phi_7892_ = (_e1675.y > 1f);
                                }
                                let _e1691 = phi_7892_;
                                if _e1691 {
                                    phi_24183_ = 1f;
                                    break;
                                }
                                let _e1699 = global.member_23;
                                let _e1700 = _e1699.xy;
                                let _e1701 = (vec2<f32>(f32((_e1620 & 1i)), f32((_e1620 >> bitcast<u32>(1i)))) * _e1700);
                                let _e1706 = global.member_19[_e1620];
                                let _e1707 = (min(_e1675.z, 1f) - _e1706);
                                let _e1710 = (_e1701 + (_e1675.xy * _e1700));
                                let _e1712 = global.member_22;
                                let _e1713 = _e1712.xy;
                                let _e1714 = (_e1713 * 0.5f);
                                let _e1715 = (_e1701 + _e1714);
                                let _e1717 = ((_e1701 + _e1700) - _e1714);
                                let _e1722 = vec4<f32>(_e1715.x, _e1715.y, _e1717.x, _e1717.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1725 = local_44;
                                        let _e1726 = i32(_e1725);
                                        if (_e1726 > 0i) {
                                            let _e1729 = global_3;
                                            let _e1735 = (fract((52.982918f * fract(dot(_e1729.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_24182_ = vec2<f32>(cos(_e1735), sin(_e1735));
                                            phi_24180_ = 0f;
                                            phi_24179_ = 0f;
                                            phi_24178_ = 0i;
                                            loop {
                                                let _e1742 = phi_24182_;
                                                let _e1744 = phi_24180_;
                                                let _e1746 = phi_24179_;
                                                let _e1748 = phi_24178_;
                                                local_45 = _e1746;
                                                local_46 = _e1744;
                                                if (_e1748 < _e1726) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1752 = ((f32(_e1748) + 0.5f) * (1f / f32(_e1726)));
                                                    let _e1756 = (1f - (0.5f * _e1752));
                                                    let _e1761 = clamp((_e1710 + ((_e1742 * sqrt(_e1752)) * (_e1713 * _e1658))), _e1722.xy, _e1722.zw);
                                                    let _e1766 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1761.x, _e1761.y, _e1707).xy, _e1707);
                                                    phi_24182_ = vec2<f32>(((_e1742.x * -0.7373688f) - (_e1742.y * 0.6754903f)), ((_e1742.x * 0.6754903f) + (_e1742.y * -0.7373688f)));
                                                    phi_24180_ = (_e1744 + _e1756);
                                                    phi_24179_ = (_e1746 + (_e1756 * _e1766));
                                                    phi_24178_ = (_e1748 + 1i);
                                                }
                                            }
                                            let _e1781 = local_45;
                                            let _e1783 = local_46;
                                            phi_24181_ = (_e1781 / _e1783);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1788 = global.member_22[2u];
                                                let _e1789 = i32(_e1788);
                                                if (_e1789 <= 0i) {
                                                    let _e1793 = clamp(_e1710, _e1722.xy, _e1722.zw);
                                                    let _e1798 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1793.x, _e1793.y, _e1707).xy, _e1707);
                                                    phi_24177_ = _e1798;
                                                    break;
                                                }
                                                let _e1800 = ((_e1710 / _e1713) + vec2<f32>(0.5f, 0.5f));
                                                let _e1801 = floor(_e1800);
                                                let _e1802 = (_e1800 - _e1801);
                                                let _e1804 = (_e1789 == 1i);
                                                if _e1804 {
                                                    let _e1805 = (_e1802 * 2f);
                                                    local_22[0i] = (vec2<f32>(3f, 3f) - _e1805);
                                                    local_22[1i] = (vec2<f32>(1f, 1f) + _e1805);
                                                    let _e1811 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(2f, 2f) - _e1802) / _e1811) - vec2<f32>(1f, 1f));
                                                    let _e1815 = local_22[1i];
                                                    local_23[1i] = ((_e1802 / _e1815) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1819 = (_e1802 * 3f);
                                                    local_22[0i] = (vec2<f32>(4f, 4f) - _e1819);
                                                    local_22[1i] = vec2<f32>(7f, 7f);
                                                    local_22[2i] = (vec2<f32>(1f, 1f) + _e1819);
                                                    let _e1827 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1802 * 2f)) / _e1827) - vec2<f32>(2f, 2f));
                                                    let _e1832 = local_22[1i];
                                                    local_23[1i] = ((vec2<f32>(3f, 3f) + _e1802) / _e1832);
                                                    let _e1835 = local_22[2i];
                                                    local_23[2i] = ((_e1802 / _e1835) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1840 = select(3i, 2i, _e1804);
                                                phi_24170_ = 0f;
                                                phi_24167_ = 0i;
                                                loop {
                                                    let _e1842 = phi_24170_;
                                                    let _e1844 = phi_24167_;
                                                    local_47 = _e1842;
                                                    if (_e1844 < _e1840) {
                                                        phi_24176_ = _e1842;
                                                        phi_24173_ = 0i;
                                                        loop {
                                                            let _e1847 = phi_24176_;
                                                            let _e1849 = phi_24173_;
                                                            local_73 = _e1847;
                                                            if (_e1849 < _e1840) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1853 = local_23[_e1849][0u];
                                                                let _e1856 = local_23[_e1844][1u];
                                                                let _e1862 = clamp((_e1713 * ((_e1801 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1853, _e1856))), _e1722.xy, _e1722.zw);
                                                                let _e1865 = local_22[_e1849][0u];
                                                                let _e1868 = local_22[_e1844][1u];
                                                                let _e1874 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1862.x, _e1862.y, _e1707).xy, _e1707);
                                                                phi_24176_ = (_e1847 + ((_e1865 * _e1868) * _e1874));
                                                                phi_24173_ = (_e1849 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8873 = local_73;
                                                        phi_24170_ = _e8873;
                                                        phi_24167_ = (_e1844 + 1i);
                                                    }
                                                }
                                                let _e1880 = local_47;
                                                phi_24177_ = (_e1880 * select(0.0069444445f, 0.0625f, _e1804));
                                                break;
                                            }
                                        }
                                        let _e1883 = phi_24177_;
                                        phi_24181_ = _e1883;
                                        break;
                                    }
                                }
                                let _e1885 = phi_24181_;
                                phi_24183_ = _e1885;
                                break;
                            }
                        }
                        let _e1887 = phi_24183_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1890 = local_27[_e1620];
                        phi_24209_ = mix(_e1604, _e1887, _e1617);
                        phi_24206_ = mix(_e1608, _e1890, vec3(_e1617));
                    } else {
                        phi_24209_ = mix(_e1604, 1f, _e1617);
                        phi_24206_ = _e1608;
                    }
                    let _e1895 = phi_24209_;
                    let _e1897 = phi_24206_;
                    phi_24208_ = _e1895;
                    phi_24205_ = _e1897;
                }
                let _e1899 = phi_24208_;
                let _e1901 = phi_24205_;
                let _e1904 = global.member_22[3u];
                phi_24211_ = select(vec3<f32>(1f, 1f, 1f), _e1901, vec3((_e1904 > 0.5f)));
                phi_24210_ = _e1899;
                break;
            }
        }
        let _e1909 = phi_24211_;
        let _e1911 = phi_24210_;
        phi_24954_ = _e1911;
        phi_24882_ = (_e894 * _e1909);
    }
    let _e1914 = phi_24954_;
    let _e1916 = phi_24882_;
    let _e1918 = global.member_5;
    let _e1922 = global.member_4[3u];
    let _e1923 = (_e1918.xyz * _e1922);
    let _e1924 = (_e899 > 0.5f);
    if _e1924 {
        phi_24598_ = 1f;
    } else {
        let _e1927 = global_9.member_4[3u];
        if _e301 {
            phi_24509_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e451.x > 0f) {
                let _e1932 = textureSampleGrad(global_23, global_6, _e449, _e447.xy, _e447.zw);
                phi_24509_ = (_e1932 * _e451.x);
            }
            let _e1935 = phi_24509_;
            phi_24595_ = _e1935;
            if (_e451.y > 0f) {
                let _e1940 = textureSampleGrad(global_23, global_6, _e445, _e443.xy, _e443.zw);
                phi_24595_ = (_e1935 + (_e1940 * _e451.y));
            }
            let _e1944 = phi_24595_;
            phi_24596_ = _e1944;
            if (_e451.z > 0f) {
                let _e1949 = textureSampleGrad(global_23, global_6, _e441, _e439.xy, _e439.zw);
                phi_24596_ = (_e1944 + (_e1949 * _e451.z));
            }
            let _e1953 = phi_24596_;
            phi_24597_ = _e1953;
        } else {
            let _e1954 = textureSample(global_23, global_6, _e297);
            phi_24597_ = _e1954;
        }
        let _e1956 = phi_24597_;
        phi_24598_ = (1f + (_e1927 * (_e1956.x - 1f)));
    }
    let _e1962 = phi_24598_;
    phi_24696_ = _e1962;
    if _e900 {
        let _e1965 = global_9.member_4[3u];
        if _e301 {
            phi_24623_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e451.x > 0f) {
                let _e1970 = textureSampleGrad(global_29, global_6, _e449, _e447.xy, _e447.zw);
                phi_24623_ = (_e1970 * _e451.x);
            }
            let _e1973 = phi_24623_;
            phi_24635_ = _e1973;
            if (_e451.y > 0f) {
                let _e1978 = textureSampleGrad(global_29, global_6, _e445, _e443.xy, _e443.zw);
                phi_24635_ = (_e1973 + (_e1978 * _e451.y));
            }
            let _e1982 = phi_24635_;
            phi_24636_ = _e1982;
            if (_e451.z > 0f) {
                let _e1987 = textureSampleGrad(global_29, global_6, _e441, _e439.xy, _e439.zw);
                phi_24636_ = (_e1982 + (_e1987 * _e451.z));
            }
            let _e1991 = phi_24636_;
            phi_24637_ = _e1991;
        } else {
            let _e1992 = textureSample(global_29, global_6, _e297);
            phi_24637_ = _e1992;
        }
        let _e1994 = phi_24637_;
        phi_24696_ = ((1f + (_e1965 * (_e1994.x - 1f))) * _e943.w);
    }
    let _e2002 = phi_24696_;
    let _e2004 = global_11[3u];
    let _e2005 = abs(_e2004);
    phi_25056_ = _e2002;
    if (_e2005 > 0f) {
        phi_25056_ = (_e2002 * min(_e2005, 1f));
    }
    let _e2010 = phi_25056_;
    if !(_e1251) {
        let _e2012 = dot(_e1266, _e1270);
        let _e2019 = global_9.member_1[3u];
        let _e2023 = global_9.member_1[2u];
        let _e2030 = global.member_29[0u];
        let _e2031 = (_e2030 > 0.5f);
        if _e2031 {
            let _e2033 = global.member_29;
            let _e2040 = ((_e2033.z * _e1266.x) - (_e2033.w * _e1266.z));
            let _e2044 = ((_e2033.w * _e1266.x) + (_e2033.z * _e1266.z));
            let _e2048 = (1.092548f * _e2040);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1266.y), (0.488603f * _e2044), (0.488603f * _e2040), (_e2048 * _e1266.y), ((1.092548f * _e1266.y) * _e2044), (0.315392f * (((3f * _e2044) * _e2044) - 1f)), (_e2048 * _e2044), (0.546274f * ((_e2040 * _e2040) - (_e1266.y * _e1266.y))));
            phi_25613_ = vec3<f32>(0f, 0f, 0f);
            phi_25612_ = 0i;
            loop {
                let _e2063 = phi_25613_;
                let _e2065 = phi_25612_;
                local_48 = _e2063;
                if (_e2065 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2069 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2065, 0i)), 0i);
                    let _e2072 = local_21[_e2065];
                    phi_25613_ = (_e2063 + (_e2069.xyz * _e2072));
                    phi_25612_ = (_e2065 + 1i);
                }
            }
            let _e2077 = local_48;
            let _e2081 = global.member_29[1u];
            phi_25614_ = (max(_e2077, vec3<f32>(0f, 0f, 0f)) * _e2081);
        } else {
            let _e2084 = global.member_9;
            let _e2087 = global.member_8;
            let _e2096 = global.member_8[3u];
            phi_25614_ = (mix(_e2084.xyz, _e2087.xyz, vec3(((_e1266.y * 0.5f) + 0.5f))) * _e2096);
        }
        let _e2099 = phi_25614_;
        let _e2105 = ((_e1916 * ((_e2099 * _e2010) + ((_e1923 * max(_e2012, 0f)) * _e1914))) + ((_e1923 * ((pow(max(dot(_e1266, _e1278), 0f), _e2019) * _e2023) * step(0f, _e2012))) * _e1914));
        let _e2108 = global.member_34[1u];
        phi_25641_ = _e2105;
        if (_e2108 > 0.5f) {
            if _e2031 {
                let _e2111 = global.member_29;
                let _e2118 = ((_e2111.z * _e1266.x) - (_e2111.w * _e1266.z));
                let _e2122 = ((_e2111.w * _e1266.x) + (_e2111.z * _e1266.z));
                let _e2126 = (1.092548f * _e2118);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1266.y), (0.488603f * _e2122), (0.488603f * _e2118), (_e2126 * _e1266.y), ((1.092548f * _e1266.y) * _e2122), (0.315392f * (((3f * _e2122) * _e2122) - 1f)), (_e2126 * _e2122), (0.546274f * ((_e2118 * _e2118) - (_e1266.y * _e1266.y))));
                phi_25624_ = vec3<f32>(0f, 0f, 0f);
                phi_25623_ = 0i;
                loop {
                    let _e2141 = phi_25624_;
                    let _e2143 = phi_25623_;
                    local_49 = _e2141;
                    if (_e2143 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2147 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2143, 0i)), 0i);
                        let _e2150 = local_20[_e2143];
                        phi_25624_ = (_e2141 + (_e2147.xyz * _e2150));
                        phi_25623_ = (_e2143 + 1i);
                    }
                }
                let _e2155 = local_49;
                let _e2159 = global.member_29[1u];
                phi_25625_ = (max(_e2155, vec3<f32>(0f, 0f, 0f)) * _e2159);
            } else {
                let _e2162 = global.member_9;
                let _e2165 = global.member_8;
                let _e2174 = global.member_8[3u];
                phi_25625_ = (mix(_e2162.xyz, _e2165.xyz, vec3(((_e1266.y * 0.5f) + 0.5f))) * _e2174);
            }
            let _e2177 = phi_25625_;
            let _e2181 = global.member_34[0u];
            phi_25631_ = _e2177;
            phi_25630_ = 0i;
            loop {
                let _e2184 = phi_25631_;
                let _e2186 = phi_25630_;
                local_50 = _e2184;
                if (_e2186 < i32(_e2108)) {
                    let _e2189 = (8i * (i32(_e2181) + _e2186));
                    let _e2193 = global_4.member[(_e2189 + 3i)];
                    let _e2194 = bitcast<vec4<f32>>(_e2193);
                    let _e2197 = global_4.member[_e2189];
                    let _e2198 = bitcast<vec4<f32>>(_e2197);
                    let _e2202 = global_4.member[(_e2189 + 1i)];
                    let _e2203 = bitcast<vec4<f32>>(_e2202);
                    let _e2207 = global_4.member[(_e2189 + 2i)];
                    let _e2208 = bitcast<vec4<f32>>(_e2207);
                    let _e2209 = _e2198.xyz;
                    let _e2213 = _e2203.xyz;
                    let _e2217 = _e2208.xyz;
                    let _e2221 = vec3<f32>((dot(_e2209, _e1274) + _e2198.w), (dot(_e2213, _e1274) + _e2203.w), (dot(_e2217, _e1274) + _e2208.w));
                    let _e2222 = _e2194.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2226 = (_e2222 - abs(_e2221));
                            let _e2231 = min(_e2226.x, min(_e2226.y, _e2226.z));
                            if (_e2231 <= 0f) {
                                phi_25930_ = 0f;
                                break;
                            }
                            if (_e2194.w <= 0f) {
                                phi_25930_ = 1f;
                                break;
                            }
                            let _e2235 = min((_e2231 / _e2194.w), 1f);
                            phi_25930_ = ((_e2235 * _e2235) * (3f - (2f * _e2235)));
                            break;
                        }
                    }
                    let _e2241 = phi_25930_;
                    if (_e2241 <= 0f) {
                        phi_25967_ = _e2184;
                        continue;
                    }
                    let _e2246 = global_4.member[(_e2189 + 4i)];
                    let _e2248 = bitcast<vec4<f32>>(_e2246).xyz;
                    let _e2252 = global_4.member[(_e2189 + 5i)];
                    let _e2253 = bitcast<vec4<f32>>(_e2252);
                    let _e2258 = global_4.member[(_e2189 + 6i)][0u];
                    let _e2259 = bitcast<i32>(_e2258);
                    let _e2260 = dot(_e2209, _e1266);
                    let _e2261 = dot(_e2213, _e1266);
                    let _e2262 = dot(_e2217, _e1266);
                    let _e2263 = vec3<f32>(_e2260, _e2261, _e2262);
                    let _e2269 = ((_e1274 + (_e1266 * _e2253.x)) + (_e1276 * _e2253.y));
                    let _e2284 = clamp(((((vec3<f32>((dot(_e2209, _e2269) + _e2198.w), (dot(_e2213, _e2269) + _e2203.w), (dot(_e2217, _e2269) + _e2208.w)) + _e2222) / max((_e2222 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2248) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2248 - vec3<f32>(1f, 1f, 1f)));
                    let _e2285 = vec3<i32>(_e2248);
                    let _e2289 = min(vec3<i32>(_e2284), max((_e2285 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2291 = (_e2284 - vec3<f32>(_e2289));
                    let _e2292 = (0.488603f * _e2261);
                    let _e2293 = (0.488603f * _e2262);
                    let _e2294 = (0.488603f * _e2260);
                    let _e2295 = (1.092548f * _e2260);
                    let _e2296 = (_e2295 * _e2261);
                    let _e2298 = ((1.092548f * _e2261) * _e2262);
                    let _e2302 = (0.315392f * (((3f * _e2262) * _e2262) - 1f));
                    let _e2303 = (_e2295 * _e2262);
                    let _e2307 = (0.546274f * ((_e2260 * _e2260) - (_e2261 * _e2261)));
                    let _e2308 = (_e2285 - vec3<i32>(1i, 1i, 1i));
                    let _e2309 = min(_e2289, _e2308);
                    let _e2320 = (_e2259 + ((_e2309.x + (_e2285.x * (_e2309.y + (_e2285.y * _e2309.z)))) * 4i));
                    let _e2321 = (vec3<f32>(1f, 1f, 1f) - _e2291);
                    let _e2328 = ((((((vec3<f32>(_e2309) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2248) * _e2222) * 2f) - _e2222) - _e2221);
                    let _e2334 = (dot((_e2328 * inverseSqrt(max(dot(_e2328, _e2328), 0.0000000001f))), _e2263) + 1f);
                    let _e2337 = (_e2321.x * _e2321.y);
                    let _e2344 = (_e2320 + 3i);
                    let _e2348 = global_4.member[_e2344][1u];
                    let _e2353 = (((_e2337 * _e2321.z) * ((0.25f * (_e2334 * _e2334)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2348).y > 0.5f)));
                    let _e2356 = global_4.member[_e2320];
                    let _e2360 = global_4.member[(_e2320 + 1i)];
                    let _e2364 = global_4.member[(_e2320 + 2i)];
                    let _e2367 = global_4.member[_e2344];
                    let _e2369 = unpack2x16float(_e2356.x);
                    let _e2371 = unpack2x16float(_e2356.y);
                    let _e2373 = unpack2x16float(_e2356.z);
                    let _e2375 = unpack2x16float(_e2356.w);
                    let _e2377 = unpack2x16float(_e2360.x);
                    let _e2379 = unpack2x16float(_e2360.y);
                    let _e2381 = unpack2x16float(_e2360.z);
                    let _e2383 = unpack2x16float(_e2360.w);
                    let _e2385 = unpack2x16float(_e2364.x);
                    let _e2387 = unpack2x16float(_e2364.y);
                    let _e2389 = unpack2x16float(_e2364.z);
                    let _e2391 = unpack2x16float(_e2364.w);
                    let _e2393 = unpack2x16float(_e2367.x);
                    let _e2449 = ((((((((((vec3<f32>(_e2369.x, _e2369.y, _e2371.x) * 0.282095f) + (vec3<f32>(_e2371.y, _e2373.x, _e2373.y) * _e2292)) + (vec3<f32>(_e2375.x, _e2375.y, _e2377.x) * _e2293)) + (vec3<f32>(_e2377.y, _e2379.x, _e2379.y) * _e2294)) + (vec3<f32>(_e2381.x, _e2381.y, _e2383.x) * _e2296)) + (vec3<f32>(_e2383.y, _e2385.x, _e2385.y) * _e2298)) + (vec3<f32>(_e2387.x, _e2387.y, _e2389.x) * _e2302)) + (vec3<f32>(_e2389.y, _e2391.x, _e2391.y) * _e2303)) + (vec3<f32>(_e2393.x, _e2393.y, unpack2x16float(_e2367.y).x) * _e2307)) * _e2353);
                    let _e2455 = min((_e2289 + vec3<i32>(1i, 0i, 0i)), _e2308);
                    let _e2464 = (_e2259 + ((_e2455.x + (_e2285.x * (_e2455.y + (_e2285.y * _e2455.z)))) * 4i));
                    let _e2471 = ((((((vec3<f32>(_e2455) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2248) * _e2222) * 2f) - _e2222) - _e2221);
                    let _e2477 = (dot((_e2471 * inverseSqrt(max(dot(_e2471, _e2471), 0.0000000001f))), _e2263) + 1f);
                    let _e2479 = (_e2291.x * _e2321.y);
                    let _e2485 = (_e2464 + 3i);
                    let _e2489 = global_4.member[_e2485][1u];
                    let _e2494 = (((_e2479 * _e2321.z) * ((0.25f * (_e2477 * _e2477)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2489).y > 0.5f)));
                    let _e2497 = global_4.member[_e2464];
                    let _e2501 = global_4.member[(_e2464 + 1i)];
                    let _e2505 = global_4.member[(_e2464 + 2i)];
                    let _e2508 = global_4.member[_e2485];
                    let _e2510 = unpack2x16float(_e2497.x);
                    let _e2512 = unpack2x16float(_e2497.y);
                    let _e2514 = unpack2x16float(_e2497.z);
                    let _e2516 = unpack2x16float(_e2497.w);
                    let _e2518 = unpack2x16float(_e2501.x);
                    let _e2520 = unpack2x16float(_e2501.y);
                    let _e2522 = unpack2x16float(_e2501.z);
                    let _e2524 = unpack2x16float(_e2501.w);
                    let _e2526 = unpack2x16float(_e2505.x);
                    let _e2528 = unpack2x16float(_e2505.y);
                    let _e2530 = unpack2x16float(_e2505.z);
                    let _e2532 = unpack2x16float(_e2505.w);
                    let _e2534 = unpack2x16float(_e2508.x);
                    let _e2590 = ((((((((((vec3<f32>(_e2510.x, _e2510.y, _e2512.x) * 0.282095f) + (vec3<f32>(_e2512.y, _e2514.x, _e2514.y) * _e2292)) + (vec3<f32>(_e2516.x, _e2516.y, _e2518.x) * _e2293)) + (vec3<f32>(_e2518.y, _e2520.x, _e2520.y) * _e2294)) + (vec3<f32>(_e2522.x, _e2522.y, _e2524.x) * _e2296)) + (vec3<f32>(_e2524.y, _e2526.x, _e2526.y) * _e2298)) + (vec3<f32>(_e2528.x, _e2528.y, _e2530.x) * _e2302)) + (vec3<f32>(_e2530.y, _e2532.x, _e2532.y) * _e2303)) + (vec3<f32>(_e2534.x, _e2534.y, unpack2x16float(_e2508.y).x) * _e2307)) * _e2494);
                    let _e2597 = min((_e2289 + vec3<i32>(0i, 1i, 0i)), _e2308);
                    let _e2606 = (_e2259 + ((_e2597.x + (_e2285.x * (_e2597.y + (_e2285.y * _e2597.z)))) * 4i));
                    let _e2613 = ((((((vec3<f32>(_e2597) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2248) * _e2222) * 2f) - _e2222) - _e2221);
                    let _e2619 = (dot((_e2613 * inverseSqrt(max(dot(_e2613, _e2613), 0.0000000001f))), _e2263) + 1f);
                    let _e2621 = (_e2321.x * _e2291.y);
                    let _e2627 = (_e2606 + 3i);
                    let _e2631 = global_4.member[_e2627][1u];
                    let _e2636 = (((_e2621 * _e2321.z) * ((0.25f * (_e2619 * _e2619)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2631).y > 0.5f)));
                    let _e2639 = global_4.member[_e2606];
                    let _e2643 = global_4.member[(_e2606 + 1i)];
                    let _e2647 = global_4.member[(_e2606 + 2i)];
                    let _e2650 = global_4.member[_e2627];
                    let _e2652 = unpack2x16float(_e2639.x);
                    let _e2654 = unpack2x16float(_e2639.y);
                    let _e2656 = unpack2x16float(_e2639.z);
                    let _e2658 = unpack2x16float(_e2639.w);
                    let _e2660 = unpack2x16float(_e2643.x);
                    let _e2662 = unpack2x16float(_e2643.y);
                    let _e2664 = unpack2x16float(_e2643.z);
                    let _e2666 = unpack2x16float(_e2643.w);
                    let _e2668 = unpack2x16float(_e2647.x);
                    let _e2670 = unpack2x16float(_e2647.y);
                    let _e2672 = unpack2x16float(_e2647.z);
                    let _e2674 = unpack2x16float(_e2647.w);
                    let _e2676 = unpack2x16float(_e2650.x);
                    let _e2732 = ((((((((((vec3<f32>(_e2652.x, _e2652.y, _e2654.x) * 0.282095f) + (vec3<f32>(_e2654.y, _e2656.x, _e2656.y) * _e2292)) + (vec3<f32>(_e2658.x, _e2658.y, _e2660.x) * _e2293)) + (vec3<f32>(_e2660.y, _e2662.x, _e2662.y) * _e2294)) + (vec3<f32>(_e2664.x, _e2664.y, _e2666.x) * _e2296)) + (vec3<f32>(_e2666.y, _e2668.x, _e2668.y) * _e2298)) + (vec3<f32>(_e2670.x, _e2670.y, _e2672.x) * _e2302)) + (vec3<f32>(_e2672.y, _e2674.x, _e2674.y) * _e2303)) + (vec3<f32>(_e2676.x, _e2676.y, unpack2x16float(_e2650.y).x) * _e2307)) * _e2636);
                    let _e2739 = min((_e2289 + vec3<i32>(1i, 1i, 0i)), _e2308);
                    let _e2748 = (_e2259 + ((_e2739.x + (_e2285.x * (_e2739.y + (_e2285.y * _e2739.z)))) * 4i));
                    let _e2755 = ((((((vec3<f32>(_e2739) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2248) * _e2222) * 2f) - _e2222) - _e2221);
                    let _e2761 = (dot((_e2755 * inverseSqrt(max(dot(_e2755, _e2755), 0.0000000001f))), _e2263) + 1f);
                    let _e2762 = (_e2291.x * _e2291.y);
                    let _e2768 = (_e2748 + 3i);
                    let _e2772 = global_4.member[_e2768][1u];
                    let _e2777 = (((_e2762 * _e2321.z) * ((0.25f * (_e2761 * _e2761)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2772).y > 0.5f)));
                    let _e2780 = global_4.member[_e2748];
                    let _e2784 = global_4.member[(_e2748 + 1i)];
                    let _e2788 = global_4.member[(_e2748 + 2i)];
                    let _e2791 = global_4.member[_e2768];
                    let _e2793 = unpack2x16float(_e2780.x);
                    let _e2795 = unpack2x16float(_e2780.y);
                    let _e2797 = unpack2x16float(_e2780.z);
                    let _e2799 = unpack2x16float(_e2780.w);
                    let _e2801 = unpack2x16float(_e2784.x);
                    let _e2803 = unpack2x16float(_e2784.y);
                    let _e2805 = unpack2x16float(_e2784.z);
                    let _e2807 = unpack2x16float(_e2784.w);
                    let _e2809 = unpack2x16float(_e2788.x);
                    let _e2811 = unpack2x16float(_e2788.y);
                    let _e2813 = unpack2x16float(_e2788.z);
                    let _e2815 = unpack2x16float(_e2788.w);
                    let _e2817 = unpack2x16float(_e2791.x);
                    let _e2873 = ((((((((((vec3<f32>(_e2793.x, _e2793.y, _e2795.x) * 0.282095f) + (vec3<f32>(_e2795.y, _e2797.x, _e2797.y) * _e2292)) + (vec3<f32>(_e2799.x, _e2799.y, _e2801.x) * _e2293)) + (vec3<f32>(_e2801.y, _e2803.x, _e2803.y) * _e2294)) + (vec3<f32>(_e2805.x, _e2805.y, _e2807.x) * _e2296)) + (vec3<f32>(_e2807.y, _e2809.x, _e2809.y) * _e2298)) + (vec3<f32>(_e2811.x, _e2811.y, _e2813.x) * _e2302)) + (vec3<f32>(_e2813.y, _e2815.x, _e2815.y) * _e2303)) + (vec3<f32>(_e2817.x, _e2817.y, unpack2x16float(_e2791.y).x) * _e2307)) * _e2777);
                    let _e2880 = min((_e2289 + vec3<i32>(0i, 0i, 1i)), _e2308);
                    let _e2889 = (_e2259 + ((_e2880.x + (_e2285.x * (_e2880.y + (_e2285.y * _e2880.z)))) * 4i));
                    let _e2896 = ((((((vec3<f32>(_e2880) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2248) * _e2222) * 2f) - _e2222) - _e2221);
                    let _e2902 = (dot((_e2896 * inverseSqrt(max(dot(_e2896, _e2896), 0.0000000001f))), _e2263) + 1f);
                    let _e2909 = (_e2889 + 3i);
                    let _e2913 = global_4.member[_e2909][1u];
                    let _e2918 = (((_e2337 * _e2291.z) * ((0.25f * (_e2902 * _e2902)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2913).y > 0.5f)));
                    let _e2921 = global_4.member[_e2889];
                    let _e2925 = global_4.member[(_e2889 + 1i)];
                    let _e2929 = global_4.member[(_e2889 + 2i)];
                    let _e2932 = global_4.member[_e2909];
                    let _e2934 = unpack2x16float(_e2921.x);
                    let _e2936 = unpack2x16float(_e2921.y);
                    let _e2938 = unpack2x16float(_e2921.z);
                    let _e2940 = unpack2x16float(_e2921.w);
                    let _e2942 = unpack2x16float(_e2925.x);
                    let _e2944 = unpack2x16float(_e2925.y);
                    let _e2946 = unpack2x16float(_e2925.z);
                    let _e2948 = unpack2x16float(_e2925.w);
                    let _e2950 = unpack2x16float(_e2929.x);
                    let _e2952 = unpack2x16float(_e2929.y);
                    let _e2954 = unpack2x16float(_e2929.z);
                    let _e2956 = unpack2x16float(_e2929.w);
                    let _e2958 = unpack2x16float(_e2932.x);
                    let _e3014 = ((((((((((vec3<f32>(_e2934.x, _e2934.y, _e2936.x) * 0.282095f) + (vec3<f32>(_e2936.y, _e2938.x, _e2938.y) * _e2292)) + (vec3<f32>(_e2940.x, _e2940.y, _e2942.x) * _e2293)) + (vec3<f32>(_e2942.y, _e2944.x, _e2944.y) * _e2294)) + (vec3<f32>(_e2946.x, _e2946.y, _e2948.x) * _e2296)) + (vec3<f32>(_e2948.y, _e2950.x, _e2950.y) * _e2298)) + (vec3<f32>(_e2952.x, _e2952.y, _e2954.x) * _e2302)) + (vec3<f32>(_e2954.y, _e2956.x, _e2956.y) * _e2303)) + (vec3<f32>(_e2958.x, _e2958.y, unpack2x16float(_e2932.y).x) * _e2307)) * _e2918);
                    let _e3021 = min((_e2289 + vec3<i32>(1i, 0i, 1i)), _e2308);
                    let _e3030 = (_e2259 + ((_e3021.x + (_e2285.x * (_e3021.y + (_e2285.y * _e3021.z)))) * 4i));
                    let _e3037 = ((((((vec3<f32>(_e3021) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2248) * _e2222) * 2f) - _e2222) - _e2221);
                    let _e3043 = (dot((_e3037 * inverseSqrt(max(dot(_e3037, _e3037), 0.0000000001f))), _e2263) + 1f);
                    let _e3049 = (_e3030 + 3i);
                    let _e3053 = global_4.member[_e3049][1u];
                    let _e3058 = (((_e2479 * _e2291.z) * ((0.25f * (_e3043 * _e3043)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3053).y > 0.5f)));
                    let _e3061 = global_4.member[_e3030];
                    let _e3065 = global_4.member[(_e3030 + 1i)];
                    let _e3069 = global_4.member[(_e3030 + 2i)];
                    let _e3072 = global_4.member[_e3049];
                    let _e3074 = unpack2x16float(_e3061.x);
                    let _e3076 = unpack2x16float(_e3061.y);
                    let _e3078 = unpack2x16float(_e3061.z);
                    let _e3080 = unpack2x16float(_e3061.w);
                    let _e3082 = unpack2x16float(_e3065.x);
                    let _e3084 = unpack2x16float(_e3065.y);
                    let _e3086 = unpack2x16float(_e3065.z);
                    let _e3088 = unpack2x16float(_e3065.w);
                    let _e3090 = unpack2x16float(_e3069.x);
                    let _e3092 = unpack2x16float(_e3069.y);
                    let _e3094 = unpack2x16float(_e3069.z);
                    let _e3096 = unpack2x16float(_e3069.w);
                    let _e3098 = unpack2x16float(_e3072.x);
                    let _e3154 = ((((((((((vec3<f32>(_e3074.x, _e3074.y, _e3076.x) * 0.282095f) + (vec3<f32>(_e3076.y, _e3078.x, _e3078.y) * _e2292)) + (vec3<f32>(_e3080.x, _e3080.y, _e3082.x) * _e2293)) + (vec3<f32>(_e3082.y, _e3084.x, _e3084.y) * _e2294)) + (vec3<f32>(_e3086.x, _e3086.y, _e3088.x) * _e2296)) + (vec3<f32>(_e3088.y, _e3090.x, _e3090.y) * _e2298)) + (vec3<f32>(_e3092.x, _e3092.y, _e3094.x) * _e2302)) + (vec3<f32>(_e3094.y, _e3096.x, _e3096.y) * _e2303)) + (vec3<f32>(_e3098.x, _e3098.y, unpack2x16float(_e3072.y).x) * _e2307)) * _e3058);
                    let _e3161 = min((_e2289 + vec3<i32>(0i, 1i, 1i)), _e2308);
                    let _e3170 = (_e2259 + ((_e3161.x + (_e2285.x * (_e3161.y + (_e2285.y * _e3161.z)))) * 4i));
                    let _e3177 = ((((((vec3<f32>(_e3161) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2248) * _e2222) * 2f) - _e2222) - _e2221);
                    let _e3183 = (dot((_e3177 * inverseSqrt(max(dot(_e3177, _e3177), 0.0000000001f))), _e2263) + 1f);
                    let _e3189 = (_e3170 + 3i);
                    let _e3193 = global_4.member[_e3189][1u];
                    let _e3198 = (((_e2621 * _e2291.z) * ((0.25f * (_e3183 * _e3183)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3193).y > 0.5f)));
                    let _e3201 = global_4.member[_e3170];
                    let _e3205 = global_4.member[(_e3170 + 1i)];
                    let _e3209 = global_4.member[(_e3170 + 2i)];
                    let _e3212 = global_4.member[_e3189];
                    let _e3214 = unpack2x16float(_e3201.x);
                    let _e3216 = unpack2x16float(_e3201.y);
                    let _e3218 = unpack2x16float(_e3201.z);
                    let _e3220 = unpack2x16float(_e3201.w);
                    let _e3222 = unpack2x16float(_e3205.x);
                    let _e3224 = unpack2x16float(_e3205.y);
                    let _e3226 = unpack2x16float(_e3205.z);
                    let _e3228 = unpack2x16float(_e3205.w);
                    let _e3230 = unpack2x16float(_e3209.x);
                    let _e3232 = unpack2x16float(_e3209.y);
                    let _e3234 = unpack2x16float(_e3209.z);
                    let _e3236 = unpack2x16float(_e3209.w);
                    let _e3238 = unpack2x16float(_e3212.x);
                    let _e3294 = ((((((((((vec3<f32>(_e3214.x, _e3214.y, _e3216.x) * 0.282095f) + (vec3<f32>(_e3216.y, _e3218.x, _e3218.y) * _e2292)) + (vec3<f32>(_e3220.x, _e3220.y, _e3222.x) * _e2293)) + (vec3<f32>(_e3222.y, _e3224.x, _e3224.y) * _e2294)) + (vec3<f32>(_e3226.x, _e3226.y, _e3228.x) * _e2296)) + (vec3<f32>(_e3228.y, _e3230.x, _e3230.y) * _e2298)) + (vec3<f32>(_e3232.x, _e3232.y, _e3234.x) * _e2302)) + (vec3<f32>(_e3234.y, _e3236.x, _e3236.y) * _e2303)) + (vec3<f32>(_e3238.x, _e3238.y, unpack2x16float(_e3212.y).x) * _e2307)) * _e3198);
                    let _e3301 = min((_e2289 + vec3<i32>(1i, 1i, 1i)), _e2308);
                    let _e3310 = (_e2259 + ((_e3301.x + (_e2285.x * (_e3301.y + (_e2285.y * _e3301.z)))) * 4i));
                    let _e3317 = ((((((vec3<f32>(_e3301) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2248) * _e2222) * 2f) - _e2222) - _e2221);
                    let _e3323 = (dot((_e3317 * inverseSqrt(max(dot(_e3317, _e3317), 0.0000000001f))), _e2263) + 1f);
                    let _e3329 = (_e3310 + 3i);
                    let _e3333 = global_4.member[_e3329][1u];
                    let _e3338 = (((_e2762 * _e2291.z) * ((0.25f * (_e3323 * _e3323)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3333).y > 0.5f)));
                    let _e3341 = global_4.member[_e3310];
                    let _e3345 = global_4.member[(_e3310 + 1i)];
                    let _e3349 = global_4.member[(_e3310 + 2i)];
                    let _e3352 = global_4.member[_e3329];
                    let _e3354 = unpack2x16float(_e3341.x);
                    let _e3356 = unpack2x16float(_e3341.y);
                    let _e3358 = unpack2x16float(_e3341.z);
                    let _e3360 = unpack2x16float(_e3341.w);
                    let _e3362 = unpack2x16float(_e3345.x);
                    let _e3364 = unpack2x16float(_e3345.y);
                    let _e3366 = unpack2x16float(_e3345.z);
                    let _e3368 = unpack2x16float(_e3345.w);
                    let _e3370 = unpack2x16float(_e3349.x);
                    let _e3372 = unpack2x16float(_e3349.y);
                    let _e3374 = unpack2x16float(_e3349.z);
                    let _e3376 = unpack2x16float(_e3349.w);
                    let _e3378 = unpack2x16float(_e3352.x);
                    let _e3434 = ((((((((((vec3<f32>(_e3354.x, _e3354.y, _e3356.x) * 0.282095f) + (vec3<f32>(_e3356.y, _e3358.x, _e3358.y) * _e2292)) + (vec3<f32>(_e3360.x, _e3360.y, _e3362.x) * _e2293)) + (vec3<f32>(_e3362.y, _e3364.x, _e3364.y) * _e2294)) + (vec3<f32>(_e3366.x, _e3366.y, _e3368.x) * _e2296)) + (vec3<f32>(_e3368.y, _e3370.x, _e3370.y) * _e2298)) + (vec3<f32>(_e3372.x, _e3372.y, _e3374.x) * _e2302)) + (vec3<f32>(_e3374.y, _e3376.x, _e3376.y) * _e2303)) + (vec3<f32>(_e3378.x, _e3378.y, unpack2x16float(_e3352.y).x) * _e2307)) * _e3338);
                    let _e3439 = (((((((vec4<f32>(_e2449.x, _e2449.y, _e2449.z, _e2353) + vec4<f32>(_e2590.x, _e2590.y, _e2590.z, _e2494)) + vec4<f32>(_e2732.x, _e2732.y, _e2732.z, _e2636)) + vec4<f32>(_e2873.x, _e2873.y, _e2873.z, _e2777)) + vec4<f32>(_e3014.x, _e3014.y, _e3014.z, _e2918)) + vec4<f32>(_e3154.x, _e3154.y, _e3154.z, _e3058)) + vec4<f32>(_e3294.x, _e3294.y, _e3294.z, _e3198)) + vec4<f32>(_e3434.x, _e3434.y, _e3434.z, _e3338));
                    phi_25968_ = _e2184;
                    if (_e3439.w > 0.00001f) {
                        phi_25968_ = mix(_e2184, ((max(_e3439.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3439.w)) * _e2253.z), vec3(_e2241));
                    }
                    let _e3451 = phi_25968_;
                    phi_25967_ = _e3451;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3453 = phi_25967_;
                    phi_25631_ = _e3453;
                    phi_25630_ = (_e2186 + 1i);
                }
            }
            let _e3456 = local_50;
            phi_25641_ = (_e2105 + ((_e1916 * (_e3456 - _e2177)) * _e2010));
        }
        let _e3462 = phi_25641_;
        let _e3465 = global.member_13[3u];
        phi_25640_ = _e3462;
        if (_e3465 > 0.5f) {
            let _e3468 = global.member_11;
            let _e3473 = global.member_11[3u];
            let _e3475 = global_3;
            let _e3476 = _e3475.xy;
            let _e3478 = global.member_12;
            let _e3483 = global.member_13;
            let _e3486 = clamp(floor((_e3476 * _e3478.xy)), vec2<f32>(0f, 0f), (_e3483.xy - vec2<f32>(1f, 1f)));
            let _e3491 = global.member_12[2u];
            let _e3495 = global.member_12[3u];
            let _e3500 = global.member_13[2u];
            let _e3505 = global.member_13[1u];
            let _e3511 = global.member_13[0u];
            let _e3515 = u32(((((clamp(floor(((log2(max((dot(_e3468.xyz, _e1274) + _e3473), 0.000001f)) * _e3491) + _e3495)), 0f, (_e3500 - 1f)) * _e3505) + _e3486.y) * _e3511) + _e3486.x));
            let _e3522 = global_21.member[(_e3515 >> bitcast<u32>(2i))][(_e3515 & 3u)];
            let _e3523 = (_e3522 & 65535u);
            phi_25642_ = _e3462;
            phi_25638_ = _e3523;
            loop {
                let _e3527 = phi_25642_;
                let _e3529 = phi_25638_;
                local_77 = _e3527;
                if (_e3529 < (_e3523 + (_e3522 >> bitcast<u32>(16i)))) {
                    let _e3532 = (_e3529 / 3u);
                    let _e3539 = global_22.member[(_e3532 >> bitcast<u32>(2i))][(_e3532 & 3u)];
                    let _e3545 = ((_e3539 >> bitcast<u32>(((_e3529 - (_e3532 * 3u)) * 10u))) & 1023u);
                    let _e3548 = global_17.member[_e3545];
                    let _e3550 = (_e3548.xyz - _e1274);
                    let _e3551 = dot(_e3550, _e3550);
                    let _e3553 = (_e3551 * _e3548.w);
                    let _e3556 = clamp((1f - (_e3553 * _e3553)), 0f, 1f);
                    let _e3559 = (_e3550 * inverseSqrt(max(_e3551, 0.00000001f)));
                    let _e3562 = global_19.member[_e3545];
                    let _e3565 = global_20.member[_e3545];
                    let _e3573 = clamp(((dot(-(_e3559), _e3565.xyz) * _e3562.w) + _e3565.w), 0f, 1f);
                    let _e3580 = (_e3562.xyz * ((((_e3556 * _e3556) * _e3573) * _e3573) / max(_e3551, 0.0001f)));
                    phi_25887_ = _e3580;
                    if _e1284 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3584 = global.member_21[2u];
                                let _e3585 = u32(_e3584);
                                if (_e3545 < _e3585) {
                                    let _e3589 = global.member_26[_e3545];
                                    let _e3592 = global.member_15[_e3545];
                                    let _e3601 = (_e3589.z * max((_e3592 * vec4<f32>(_e1274.x, _e1274.y, _e1274.z, 1f)).w, 0f));
                                    let _e3604 = global.member_25[0u];
                                    let _e3610 = global.member_25[1u];
                                    let _e3613 = ((_e1274 + (_e1281 * (_e3601 * _e3604))) + (_e3559 * (_e3601 * _e3610)));
                                    let _e3618 = (_e3592 * vec4<f32>(_e3613.x, _e3613.y, _e3613.z, 1f));
                                    if (_e3618.w <= 0f) {
                                        phi_25824_ = 1f;
                                        break;
                                    }
                                    let _e3623 = (_e3618.xyz / vec3(_e3618.w));
                                    let _e3625 = (_e3623.x < 0f);
                                    phi_11711_ = _e3625;
                                    if !(_e3625) {
                                        phi_11711_ = (_e3623.x > 1f);
                                    }
                                    let _e3629 = phi_11711_;
                                    phi_11718_ = _e3629;
                                    if !(_e3629) {
                                        phi_11718_ = (_e3623.y < 0f);
                                    }
                                    let _e3634 = phi_11718_;
                                    phi_11725_ = _e3634;
                                    if !(_e3634) {
                                        phi_11725_ = (_e3623.y > 1f);
                                    }
                                    let _e3639 = phi_11725_;
                                    phi_11732_ = _e3639;
                                    if !(_e3639) {
                                        phi_11732_ = (_e3623.z > 1f);
                                    }
                                    let _e3644 = phi_11732_;
                                    if _e3644 {
                                        phi_25824_ = 1f;
                                        break;
                                    }
                                    let _e3647 = _e3589.xy;
                                    let _e3649 = global.member_23;
                                    let _e3650 = _e3649.zw;
                                    let _e3653 = global.member_25[3u];
                                    let _e3655 = (_e3647 + (_e3623.xy * _e3650));
                                    let _e3657 = global.member_22;
                                    let _e3658 = _e3657.xy;
                                    let _e3659 = (_e3658 * 0.5f);
                                    let _e3660 = (_e3647 + _e3659);
                                    let _e3662 = ((_e3647 + _e3650) - _e3659);
                                    let _e3667 = vec4<f32>(_e3660.x, _e3660.y, _e3662.x, _e3662.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3671 = global.member_25[2u];
                                            let _e3672 = i32(_e3671);
                                            if (_e3672 > 0i) {
                                                let _e3679 = (fract((52.982918f * fract(dot(_e3476, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_25823_ = vec2<f32>(cos(_e3679), sin(_e3679));
                                                phi_25821_ = 0f;
                                                phi_25820_ = 0f;
                                                phi_25819_ = 0i;
                                                loop {
                                                    let _e3686 = phi_25823_;
                                                    let _e3688 = phi_25821_;
                                                    let _e3690 = phi_25820_;
                                                    let _e3692 = phi_25819_;
                                                    local_51 = _e3690;
                                                    local_52 = _e3688;
                                                    if (_e3692 < _e3672) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3696 = ((f32(_e3692) + 0.5f) * (1f / f32(_e3672)));
                                                        let _e3700 = (1f - (0.5f * _e3696));
                                                        let _e3705 = clamp((_e3655 + ((_e3686 * sqrt(_e3696)) * (_e3658 * _e3653))), _e3667.xy, _e3667.zw);
                                                        let _e3710 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3705.x, _e3705.y, _e3623.z).xy, _e3623.z);
                                                        phi_25823_ = vec2<f32>(((_e3686.x * -0.7373688f) - (_e3686.y * 0.6754903f)), ((_e3686.x * 0.6754903f) + (_e3686.y * -0.7373688f)));
                                                        phi_25821_ = (_e3688 + _e3700);
                                                        phi_25820_ = (_e3690 + (_e3700 * _e3710));
                                                        phi_25819_ = (_e3692 + 1i);
                                                    }
                                                }
                                                let _e3725 = local_51;
                                                let _e3727 = local_52;
                                                phi_25822_ = (_e3725 / _e3727);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3732 = global.member_22[2u];
                                                    let _e3733 = i32(_e3732);
                                                    if (_e3733 <= 0i) {
                                                        let _e3737 = clamp(_e3655, _e3667.xy, _e3667.zw);
                                                        let _e3742 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3737.x, _e3737.y, _e3623.z).xy, _e3623.z);
                                                        phi_25818_ = _e3742;
                                                        break;
                                                    }
                                                    let _e3744 = ((_e3655 / _e3658) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3745 = floor(_e3744);
                                                    let _e3746 = (_e3744 - _e3745);
                                                    let _e3748 = (_e3733 == 1i);
                                                    if _e3748 {
                                                        let _e3749 = (_e3746 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e3749);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e3749);
                                                        let _e3755 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e3746) / _e3755) - vec2<f32>(1f, 1f));
                                                        let _e3759 = local_16[1i];
                                                        local_17[1i] = ((_e3746 / _e3759) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3763 = (_e3746 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e3763);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e3763);
                                                        let _e3771 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3746 * 2f)) / _e3771) - vec2<f32>(2f, 2f));
                                                        let _e3776 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e3746) / _e3776);
                                                        let _e3779 = local_16[2i];
                                                        local_17[2i] = ((_e3746 / _e3779) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3784 = select(3i, 2i, _e3748);
                                                    phi_25811_ = 0f;
                                                    phi_25808_ = 0i;
                                                    loop {
                                                        let _e3786 = phi_25811_;
                                                        let _e3788 = phi_25808_;
                                                        local_53 = _e3786;
                                                        if (_e3788 < _e3784) {
                                                            phi_25817_ = _e3786;
                                                            phi_25814_ = 0i;
                                                            loop {
                                                                let _e3791 = phi_25817_;
                                                                let _e3793 = phi_25814_;
                                                                local_75 = _e3791;
                                                                if (_e3793 < _e3784) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3797 = local_17[_e3793][0u];
                                                                    let _e3800 = local_17[_e3788][1u];
                                                                    let _e3806 = clamp((_e3658 * ((_e3745 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3797, _e3800))), _e3667.xy, _e3667.zw);
                                                                    let _e3809 = local_16[_e3793][0u];
                                                                    let _e3812 = local_16[_e3788][1u];
                                                                    let _e3818 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3806.x, _e3806.y, _e3623.z).xy, _e3623.z);
                                                                    phi_25817_ = (_e3791 + ((_e3809 * _e3812) * _e3818));
                                                                    phi_25814_ = (_e3793 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e8931 = local_75;
                                                            phi_25811_ = _e8931;
                                                            phi_25808_ = (_e3788 + 1i);
                                                        }
                                                    }
                                                    let _e3824 = local_53;
                                                    phi_25818_ = (_e3824 * select(0.0069444445f, 0.0625f, _e3748));
                                                    break;
                                                }
                                            }
                                            let _e3827 = phi_25818_;
                                            phi_25822_ = _e3827;
                                            break;
                                        }
                                    }
                                    let _e3829 = phi_25822_;
                                    phi_25824_ = _e3829;
                                    break;
                                }
                                let _e3830 = (_e3545 - _e3585);
                                let _e3833 = global.member_21[3u];
                                if (_e3830 >= u32(_e3833)) {
                                    phi_25824_ = 1f;
                                    break;
                                }
                                let _e3838 = global.member_27[_e3830];
                                let _e3841 = global.member_28[_e3830];
                                let _e3843 = _e3838.xyz;
                                let _e3846 = (_e3838.w * length((_e1274 - _e3843)));
                                let _e3849 = global.member_25[0u];
                                let _e3855 = global.member_25[1u];
                                let _e3859 = (((_e1274 + (_e1281 * (_e3846 * _e3849))) + (_e3559 * (_e3846 * _e3855))) - _e3843);
                                let _e3860 = abs(_e3859);
                                let _e3863 = (_e3860.x >= _e3860.y);
                                phi_11804_ = _e3863;
                                if _e3863 {
                                    phi_11804_ = (_e3860.x >= _e3860.z);
                                }
                                let _e3867 = phi_11804_;
                                if _e3867 {
                                    phi_25790_ = select(1i, 0i, (_e3859.x > 0f));
                                    phi_25788_ = _e3860.x;
                                } else {
                                    let _e3872 = (_e3860.y >= _e3860.z);
                                    if _e3872 {
                                        phi_25791_ = select(3i, 2i, (_e3859.y > 0f));
                                    } else {
                                        phi_25791_ = select(5i, 4i, (_e3859.z > 0f));
                                    }
                                    let _e3880 = phi_25791_;
                                    phi_25790_ = _e3880;
                                    phi_25788_ = select(_e3860.z, _e3860.y, _e3872);
                                }
                                let _e3883 = phi_25790_;
                                let _e3885 = phi_25788_;
                                if (_e3885 <= 0f) {
                                    phi_25824_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3888 = local_18[_e3883];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3891 = local_19[_e3883];
                                let _e3896 = global.member_24[2u];
                                let _e3899 = (vec2<f32>(dot(_e3859, _e3888), dot(_e3859, _e3891)) / vec2((_e3885 * _e3896)));
                                let _e3903 = (_e3841.z + (_e3841.w / _e3885));
                                if (_e3903 > 1f) {
                                    phi_25824_ = 1f;
                                    break;
                                }
                                let _e3918 = global.member_24;
                                let _e3919 = _e3918.xy;
                                let _e3921 = (_e3841.xy + (vec2<f32>(f32((_e3883 - (i32(floor((f32(_e3883) / f32(3i)))) * 3i))), f32((_e3883 / 3i))) * _e3919));
                                let _e3931 = global.member_25[3u];
                                let _e3933 = (_e3921 + (vec2<f32>((0.5f + (0.5f * _e3899.x)), (0.5f - (0.5f * _e3899.y))) * _e3919));
                                let _e3935 = global.member_22;
                                let _e3936 = _e3935.xy;
                                let _e3937 = (_e3936 * 0.5f);
                                let _e3938 = (_e3921 + _e3937);
                                let _e3940 = ((_e3921 + _e3919) - _e3937);
                                let _e3945 = vec4<f32>(_e3938.x, _e3938.y, _e3940.x, _e3940.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3949 = global.member_25[2u];
                                        let _e3950 = i32(_e3949);
                                        if (_e3950 > 0i) {
                                            let _e3957 = (fract((52.982918f * fract(dot(_e3476, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_25807_ = vec2<f32>(cos(_e3957), sin(_e3957));
                                            phi_25805_ = 0f;
                                            phi_25804_ = 0f;
                                            phi_25803_ = 0i;
                                            loop {
                                                let _e3964 = phi_25807_;
                                                let _e3966 = phi_25805_;
                                                let _e3968 = phi_25804_;
                                                let _e3970 = phi_25803_;
                                                local_54 = _e3968;
                                                local_55 = _e3966;
                                                if (_e3970 < _e3950) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3974 = ((f32(_e3970) + 0.5f) * (1f / f32(_e3950)));
                                                    let _e3978 = (1f - (0.5f * _e3974));
                                                    let _e3983 = clamp((_e3933 + ((_e3964 * sqrt(_e3974)) * (_e3936 * _e3931))), _e3945.xy, _e3945.zw);
                                                    let _e3988 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3983.x, _e3983.y, _e3903).xy, _e3903);
                                                    phi_25807_ = vec2<f32>(((_e3964.x * -0.7373688f) - (_e3964.y * 0.6754903f)), ((_e3964.x * 0.6754903f) + (_e3964.y * -0.7373688f)));
                                                    phi_25805_ = (_e3966 + _e3978);
                                                    phi_25804_ = (_e3968 + (_e3978 * _e3988));
                                                    phi_25803_ = (_e3970 + 1i);
                                                }
                                            }
                                            let _e4003 = local_54;
                                            let _e4005 = local_55;
                                            phi_25806_ = (_e4003 / _e4005);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4010 = global.member_22[2u];
                                                let _e4011 = i32(_e4010);
                                                if (_e4011 <= 0i) {
                                                    let _e4015 = clamp(_e3933, _e3945.xy, _e3945.zw);
                                                    let _e4020 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4015.x, _e4015.y, _e3903).xy, _e3903);
                                                    phi_25802_ = _e4020;
                                                    break;
                                                }
                                                let _e4022 = ((_e3933 / _e3936) + vec2<f32>(0.5f, 0.5f));
                                                let _e4023 = floor(_e4022);
                                                let _e4024 = (_e4022 - _e4023);
                                                let _e4026 = (_e4011 == 1i);
                                                if _e4026 {
                                                    let _e4027 = (_e4024 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4027);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4027);
                                                    let _e4033 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4024) / _e4033) - vec2<f32>(1f, 1f));
                                                    let _e4037 = local_14[1i];
                                                    local_15[1i] = ((_e4024 / _e4037) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4041 = (_e4024 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4041);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4041);
                                                    let _e4049 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4024 * 2f)) / _e4049) - vec2<f32>(2f, 2f));
                                                    let _e4054 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4024) / _e4054);
                                                    let _e4057 = local_14[2i];
                                                    local_15[2i] = ((_e4024 / _e4057) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4062 = select(3i, 2i, _e4026);
                                                phi_25795_ = 0f;
                                                phi_25792_ = 0i;
                                                loop {
                                                    let _e4064 = phi_25795_;
                                                    let _e4066 = phi_25792_;
                                                    local_56 = _e4064;
                                                    if (_e4066 < _e4062) {
                                                        phi_25801_ = _e4064;
                                                        phi_25798_ = 0i;
                                                        loop {
                                                            let _e4069 = phi_25801_;
                                                            let _e4071 = phi_25798_;
                                                            local_76 = _e4069;
                                                            if (_e4071 < _e4062) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4075 = local_15[_e4071][0u];
                                                                let _e4078 = local_15[_e4066][1u];
                                                                let _e4084 = clamp((_e3936 * ((_e4023 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4075, _e4078))), _e3945.xy, _e3945.zw);
                                                                let _e4087 = local_14[_e4071][0u];
                                                                let _e4090 = local_14[_e4066][1u];
                                                                let _e4096 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4084.x, _e4084.y, _e3903).xy, _e3903);
                                                                phi_25801_ = (_e4069 + ((_e4087 * _e4090) * _e4096));
                                                                phi_25798_ = (_e4071 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8950 = local_76;
                                                        phi_25795_ = _e8950;
                                                        phi_25792_ = (_e4066 + 1i);
                                                    }
                                                }
                                                let _e4102 = local_56;
                                                phi_25802_ = (_e4102 * select(0.0069444445f, 0.0625f, _e4026));
                                                break;
                                            }
                                        }
                                        let _e4105 = phi_25802_;
                                        phi_25806_ = _e4105;
                                        break;
                                    }
                                }
                                let _e4107 = phi_25806_;
                                phi_25824_ = _e4107;
                                break;
                            }
                        }
                        let _e4109 = phi_25824_;
                        phi_25887_ = (_e3580 * _e4109);
                    }
                    let _e4112 = phi_25887_;
                    let _e4113 = dot(_e1266, _e3559);
                    local_74 = (_e3527 + (((_e1916 * max(_e4113, 0f)) * _e4112) + (_e4112 * ((pow(max(dot(_e1266, normalize((_e3559 + _e1276))), 0f), _e2019) * _e2023) * step(0f, _e4113)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8917 = local_74;
                    phi_25642_ = _e8917;
                    phi_25638_ = (_e3529 + bitcast<u32>(1i));
                }
            }
            let _e8961 = local_77;
            phi_25640_ = _e8961;
        }
        let _e4131 = phi_25640_;
        phi_25639_ = _e4131;
    } else {
        if _e301 {
            phi_24726_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e451.x > 0f) {
                let _e4136 = textureSampleGrad(global_29, global_6, _e449, _e447.xy, _e447.zw);
                phi_24726_ = (_e4136 * _e451.x);
            }
            let _e4139 = phi_24726_;
            phi_24740_ = _e4139;
            if (_e451.y > 0f) {
                let _e4144 = textureSampleGrad(global_29, global_6, _e445, _e443.xy, _e443.zw);
                phi_24740_ = (_e4139 + (_e4144 * _e451.y));
            }
            let _e4148 = phi_24740_;
            phi_24741_ = _e4148;
            if (_e451.z > 0f) {
                let _e4153 = textureSampleGrad(global_29, global_6, _e441, _e439.xy, _e439.zw);
                phi_24741_ = (_e4148 + (_e4153 * _e451.z));
            }
            let _e4157 = phi_24741_;
            phi_24742_ = _e4157;
        } else {
            let _e4158 = textureSample(global_29, global_6, _e297);
            phi_24742_ = _e4158;
        }
        let _e4160 = phi_24742_;
        let _e4163 = global_9.member_4[0u];
        let _e4166 = clamp((_e4163 * _e4160.z), 0f, 1f);
        let _e4169 = global_9.member_4[1u];
        let _e4172 = clamp((_e4169 * _e4160.y), 0.045f, 1f);
        phi_24891_ = _e4166;
        phi_24873_ = _e4172;
        if (_e892 > 0f) {
            phi_24891_ = mix(_e4166, _e890.y, _e892);
            phi_24873_ = mix(_e4172, max(_e890.x, 0.045f), _e892);
        }
        let _e4180 = phi_24891_;
        let _e4182 = phi_24873_;
        let _e4183 = (_e4182 * _e4182);
        let _e4185 = (_e1916 * (1f - _e4180));
        let _e4187 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1916, vec3(_e4180));
        let _e4188 = (_e1257 > 0f);
        phi_24938_ = _e1266;
        if _e4188 {
            let _e4189 = dpdx(_e1274);
            let _e4190 = dpdy(_e1274);
            let _e4191 = cross(_e4189, _e4190);
            phi_24939_ = _e1266;
            if (dot(_e4191, _e4191) > 0.00000000000000000001f) {
                phi_24939_ = normalize(((normalize(_e4191) * select(1f, -1f, (dot(_e4191, _e1276) < 0f))) + (_e1266 - _e896)));
            }
            let _e4203 = phi_24939_;
            phi_24938_ = _e4203;
        }
        let _e4205 = phi_24938_;
        let _e4207 = max(dot(_e4205, _e1276), 0.0001f);
        let _e4210 = dot(_e4205, _e1270);
        let _e4211 = clamp(_e4210, 0f, 1f);
        let _e4213 = clamp(dot(_e4205, _e1278), 0f, 1f);
        let _e4215 = clamp(dot(_e1276, _e1278), 0f, 1f);
        phi_24943_ = _e4207;
        phi_24942_ = _e4215;
        if _e4188 {
            phi_24943_ = max(_e4207, 0.5f);
            phi_24942_ = max(_e4215, 0.5f);
        }
        let _e4219 = phi_24943_;
        let _e4221 = phi_24942_;
        let _e4224 = (vec3<f32>(1f, 1f, 1f) - _e4187);
        let _e4226 = (_e4187 + (_e4224 * pow((1f - _e4221), 5f)));
        let _e4227 = (_e4183 * _e4183);
        let _e4229 = (_e4227 - 1f);
        let _e4231 = (((_e4213 * _e4213) * _e4229) + 1f);
        let _e4236 = (1f - _e4227);
        let _e4239 = sqrt((((_e4219 * _e4219) * _e4236) + _e4227));
        let _e4258 = ((((((vec3<f32>(1f, 1f, 1f) - _e4226) * _e4185) * clamp(dot(_e1266, _e1270), 0f, 1f)) + (((_e4226 * ((_e4227 / ((3.1415927f * _e4231) * _e4231)) * (0.5f / max(((_e4211 * _e4239) + (_e4219 * sqrt((((_e4211 * _e4211) * _e4236) + _e4227)))), 0.00001f)))) * 3.1415927f) * _e4211)) * _e1923) * _e1914);
        phi_25070_ = _e4258;
        if _e4188 {
            phi_25070_ = (_e4258 + (((((_e4185 * _e1923) * _e1914) * _e1257) * clamp(-(_e4210), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1276), _e1270), 0f, 1f), 3f)))));
        }
        let _e4274 = phi_25070_;
        let _e4277 = global.member_29[0u];
        let _e4278 = (_e4277 > 0.5f);
        if _e4278 {
            let _e4283 = textureSample(global_7, global_8, (((vec2<f32>(_e4219, _e4182) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e4286 = global.member_29;
            let _e4293 = ((_e4286.z * _e1266.x) - (_e4286.w * _e1266.z));
            let _e4297 = ((_e4286.w * _e1266.x) + (_e4286.z * _e1266.z));
            let _e4301 = (1.092548f * _e4293);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1266.y), (0.488603f * _e4297), (0.488603f * _e4293), (_e4301 * _e1266.y), ((1.092548f * _e1266.y) * _e4297), (0.315392f * (((3f * _e4297) * _e4297) - 1f)), (_e4301 * _e4297), (0.546274f * ((_e4293 * _e4293) - (_e1266.y * _e1266.y))));
            phi_24974_ = vec3<f32>(0f, 0f, 0f);
            phi_24973_ = 0i;
            loop {
                let _e4316 = phi_24974_;
                let _e4318 = phi_24973_;
                local_57 = _e4316;
                if (_e4318 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4322 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e4318, 0i)), 0i);
                    let _e4325 = local_13[_e4318];
                    phi_24974_ = (_e4316 + (_e4322.xyz * _e4325));
                    phi_24973_ = (_e4318 + 1i);
                }
            }
            let _e4330 = local_57;
            let _e4334 = global.member_29[1u];
            let _e4337 = reflect(-(_e1276), _e4205);
            let _e4354 = vec2<f32>(((atan2(((_e4286.z * _e4337.x) - (_e4286.w * _e4337.z)), -(((_e4286.w * _e4337.x) + (_e4286.z * _e4337.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4337.y, -1f, 1f)) * 0.31830987f));
            let _e4355 = (_e4182 * 5f);
            let _e4357 = min(i32(_e4355), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4359 = local_11[_e4357];
            let _e4363 = ((_e4354 * vec2<f32>(_e4359.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4364 = floor(_e4363);
            let _e4365 = (_e4363 - _e4364);
            let _e4367 = i32(_e4364.x);
            let _e4369 = i32(_e4364.y);
            phi_24977_ = _e4367;
            if (_e4367 < 0i) {
                phi_24977_ = (_e4367 + _e4359.z);
            }
            let _e4374 = phi_24977_;
            phi_24978_ = _e4374;
            if (_e4374 >= _e4359.z) {
                phi_24978_ = (_e4374 - _e4359.z);
            }
            let _e4379 = phi_24978_;
            let _e4380 = (_e4379 + 1i);
            let _e4382 = select(_e4380, 0i, (_e4380 == _e4359.z));
            let _e4386 = min((_e4369 + 1i), (_e4359.w - 1i));
            let _e4387 = max(_e4369, 0i);
            let _e4388 = _e4359.xy;
            let _e4391 = textureLoad(global_5, (_e4388 + vec2<i32>(_e4379, _e4387)), 0i);
            let _e4395 = textureLoad(global_5, (_e4388 + vec2<i32>(_e4382, _e4387)), 0i);
            let _e4399 = textureLoad(global_5, (_e4388 + vec2<i32>(_e4379, _e4386)), 0i);
            let _e4403 = textureLoad(global_5, (_e4388 + vec2<i32>(_e4382, _e4386)), 0i);
            let _e4406 = vec3(_e4365.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4414 = local_12[(_e4357 + 1i)];
            let _e4418 = ((_e4354 * vec2<f32>(_e4414.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4419 = floor(_e4418);
            let _e4420 = (_e4418 - _e4419);
            let _e4422 = i32(_e4419.x);
            let _e4424 = i32(_e4419.y);
            phi_24984_ = _e4422;
            if (_e4422 < 0i) {
                phi_24984_ = (_e4422 + _e4414.z);
            }
            let _e4429 = phi_24984_;
            phi_24985_ = _e4429;
            if (_e4429 >= _e4414.z) {
                phi_24985_ = (_e4429 - _e4414.z);
            }
            let _e4434 = phi_24985_;
            let _e4435 = (_e4434 + 1i);
            let _e4437 = select(_e4435, 0i, (_e4435 == _e4414.z));
            let _e4441 = min((_e4424 + 1i), (_e4414.w - 1i));
            let _e4442 = max(_e4424, 0i);
            let _e4443 = _e4414.xy;
            let _e4446 = textureLoad(global_5, (_e4443 + vec2<i32>(_e4434, _e4442)), 0i);
            let _e4450 = textureLoad(global_5, (_e4443 + vec2<i32>(_e4437, _e4442)), 0i);
            let _e4454 = textureLoad(global_5, (_e4443 + vec2<i32>(_e4434, _e4441)), 0i);
            let _e4458 = textureLoad(global_5, (_e4443 + vec2<i32>(_e4437, _e4441)), 0i);
            let _e4461 = vec3(_e4420.x);
            phi_25028_ = (max(_e4330, vec3<f32>(0f, 0f, 0f)) * _e4334);
            phi_25016_ = _e4283.xy;
            phi_24992_ = (mix(mix(mix(_e4391.xyz, _e4395.xyz, _e4406), mix(_e4399.xyz, _e4403.xyz, _e4406), vec3(_e4365.y)), mix(mix(_e4446.xyz, _e4450.xyz, _e4461), mix(_e4454.xyz, _e4458.xyz, _e4461), vec3(_e4420.y)), vec3((_e4355 - f32(_e4357)))) * _e4334);
        } else {
            let _e4473 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e4182) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4486 = global.member_9;
            let _e4487 = _e4486.xyz;
            let _e4489 = global.member_8;
            let _e4490 = _e4489.xyz;
            let _e4498 = global.member_8[3u];
            let _e4499 = (mix(_e4487, _e4490, vec3(((_e1266.y * 0.5f) + 0.5f))) * _e4498);
            phi_25028_ = _e4499;
            phi_25016_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4473.x * _e4473.x), exp2((-9.28f * _e4219))) * _e4473.x) + _e4473.y)) + _e4473.zw);
            phi_24992_ = mix((mix(_e4487, _e4490, vec3(((reflect(-(_e1276), _e4205).y * 0.5f) + 0.5f))) * _e4498), _e4499, vec3(_e4182));
        }
        let _e4511 = phi_25028_;
        let _e4513 = phi_25016_;
        let _e4515 = phi_24992_;
        phi_5103_ = _e1924;
        if _e1924 {
            let _e4518 = global.member_33[2u];
            phi_5103_ = (_e4518 > 0.5f);
        }
        let _e4521 = phi_5103_;
        phi_25037_ = _e4515;
        if _e4521 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4524 = global.member_31;
                    let _e4525 = _e4524.xyz;
                    let _e4528 = global.member_33[0u];
                    let _e4533 = global.member_31[3u];
                    let _e4542 = global.member_32[1u];
                    let _e4548 = global.member_32[0u];
                    let _e4551 = (((_e4548 * (1f - smoothstep((_e4528 * 0.5f), _e4528, abs((dot(_e4525, _e1274) - _e4533))))) * smoothstep(0.5f, 0.9f, dot(_e1281, _e4525))) * (1f - smoothstep((_e4542 * 0.5f), _e4542, _e4182)));
                    if (_e4551 <= 0f) {
                        phi_25013_ = _e4515;
                        break;
                    }
                    let _e4558 = global.member_32[3u];
                    let _e4560 = (_e1274 + ((_e1266 - (_e4525 * dot(_e1266, _e4525))) * _e4558));
                    let _e4562 = global.member_30;
                    let _e4567 = (_e4562 * vec4<f32>(_e4560.x, _e4560.y, _e4560.z, 1f));
                    let _e4579 = global.member_32[2u];
                    phi_25012_ = 0f;
                    phi_25011_ = vec3<f32>(0f, 0f, 0f);
                    phi_25010_ = 0i;
                    loop {
                        let _e4582 = phi_25012_;
                        let _e4584 = phi_25011_;
                        let _e4586 = phi_25010_;
                        local_58 = _e4584;
                        local_59 = _e4582;
                        if (_e4586 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4588 = f32(_e4586);
                            let _e4593 = (_e4588 * 2.3999631f);
                            let _e4597 = global.member_33[1u];
                            let _e4602 = ((((vec2<f32>(_e4567.x, -(_e4567.y)) / vec2(_e4567.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4593) * _e4597), sin(_e4593)) * (sqrt(((_e4588 + 0.5f) * 0.083333336f)) * (_e4579 * _e4182))));
                            let _e4604 = min(_e4602, (vec2<f32>(1f, 1f) - _e4602));
                            let _e4608 = smoothstep(0f, 0.04f, min(_e4604.x, _e4604.y));
                            let _e4610 = textureSampleLevel(global_23, global_6, clamp(_e4602, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4611 = _e4610.xyz;
                            phi_25012_ = (_e4582 + (_e4610.w * _e4608));
                            phi_25011_ = (_e4584 + ((_e4611 / (vec3<f32>(1f, 1f, 1f) - min(_e4611, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4608));
                            phi_25010_ = (_e4586 + 1i);
                        }
                    }
                    let _e4622 = local_58;
                    let _e4625 = local_59;
                    phi_25013_ = mix(_e4515, ((_e4622 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4515 * (1f - (_e4625 * 0.083333336f)))), vec3(_e4551));
                    break;
                }
            }
            let _e4633 = phi_25013_;
            phi_25037_ = _e4633;
        }
        let _e4635 = phi_25037_;
        let _e4640 = ((_e4187 * _e4513.x) + vec3(_e4513.y));
        let _e4642 = ((vec3<f32>(1f, 1f, 1f) - _e4640) * _e4185);
        let _e4647 = (_e4274 + (((_e4642 * _e4511) + (_e4640 * _e4635)) * _e2010));
        let _e4650 = global.member_34[0u];
        let _e4653 = global.member_34[1u];
        phi_25565_ = _e4647;
        if ((_e4650 + _e4653) > 0.5f) {
            if (_e4653 > 0.5f) {
                phi_25077_ = _e4511;
                phi_25076_ = 0i;
                loop {
                    let _e4660 = phi_25077_;
                    let _e4662 = phi_25076_;
                    local_78 = _e4660;
                    if (_e4662 < i32(_e4653)) {
                        let _e4665 = (8i * (i32(_e4650) + _e4662));
                        let _e4669 = global_4.member[(_e4665 + 3i)];
                        let _e4670 = bitcast<vec4<f32>>(_e4669);
                        let _e4673 = global_4.member[_e4665];
                        let _e4674 = bitcast<vec4<f32>>(_e4673);
                        let _e4678 = global_4.member[(_e4665 + 1i)];
                        let _e4679 = bitcast<vec4<f32>>(_e4678);
                        let _e4683 = global_4.member[(_e4665 + 2i)];
                        let _e4684 = bitcast<vec4<f32>>(_e4683);
                        let _e4685 = _e4674.xyz;
                        let _e4689 = _e4679.xyz;
                        let _e4693 = _e4684.xyz;
                        let _e4697 = vec3<f32>((dot(_e4685, _e1274) + _e4674.w), (dot(_e4689, _e1274) + _e4679.w), (dot(_e4693, _e1274) + _e4684.w));
                        let _e4698 = _e4670.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4702 = (_e4698 - abs(_e4697));
                                let _e4707 = min(_e4702.x, min(_e4702.y, _e4702.z));
                                if (_e4707 <= 0f) {
                                    phi_25607_ = 0f;
                                    break;
                                }
                                if (_e4670.w <= 0f) {
                                    phi_25607_ = 1f;
                                    break;
                                }
                                let _e4711 = min((_e4707 / _e4670.w), 1f);
                                phi_25607_ = ((_e4711 * _e4711) * (3f - (2f * _e4711)));
                                break;
                            }
                        }
                        let _e4717 = phi_25607_;
                        if (_e4717 <= 0f) {
                            phi_25937_ = _e4660;
                            continue;
                        }
                        let _e4722 = global_4.member[(_e4665 + 4i)];
                        let _e4724 = bitcast<vec4<f32>>(_e4722).xyz;
                        let _e4728 = global_4.member[(_e4665 + 5i)];
                        let _e4729 = bitcast<vec4<f32>>(_e4728);
                        let _e4734 = global_4.member[(_e4665 + 6i)][0u];
                        let _e4735 = bitcast<i32>(_e4734);
                        let _e4736 = dot(_e4685, _e1266);
                        let _e4737 = dot(_e4689, _e1266);
                        let _e4738 = dot(_e4693, _e1266);
                        let _e4739 = vec3<f32>(_e4736, _e4737, _e4738);
                        let _e4745 = ((_e1274 + (_e1266 * _e4729.x)) + (_e1276 * _e4729.y));
                        let _e4760 = clamp(((((vec3<f32>((dot(_e4685, _e4745) + _e4674.w), (dot(_e4689, _e4745) + _e4679.w), (dot(_e4693, _e4745) + _e4684.w)) + _e4698) / max((_e4698 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4724) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4724 - vec3<f32>(1f, 1f, 1f)));
                        let _e4761 = vec3<i32>(_e4724);
                        let _e4765 = min(vec3<i32>(_e4760), max((_e4761 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4767 = (_e4760 - vec3<f32>(_e4765));
                        let _e4768 = (0.488603f * _e4737);
                        let _e4769 = (0.488603f * _e4738);
                        let _e4770 = (0.488603f * _e4736);
                        let _e4771 = (1.092548f * _e4736);
                        let _e4772 = (_e4771 * _e4737);
                        let _e4774 = ((1.092548f * _e4737) * _e4738);
                        let _e4778 = (0.315392f * (((3f * _e4738) * _e4738) - 1f));
                        let _e4779 = (_e4771 * _e4738);
                        let _e4783 = (0.546274f * ((_e4736 * _e4736) - (_e4737 * _e4737)));
                        let _e4784 = (_e4761 - vec3<i32>(1i, 1i, 1i));
                        let _e4785 = min(_e4765, _e4784);
                        let _e4796 = (_e4735 + ((_e4785.x + (_e4761.x * (_e4785.y + (_e4761.y * _e4785.z)))) * 4i));
                        let _e4797 = (vec3<f32>(1f, 1f, 1f) - _e4767);
                        let _e4804 = ((((((vec3<f32>(_e4785) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4724) * _e4698) * 2f) - _e4698) - _e4697);
                        let _e4810 = (dot((_e4804 * inverseSqrt(max(dot(_e4804, _e4804), 0.0000000001f))), _e4739) + 1f);
                        let _e4813 = (_e4797.x * _e4797.y);
                        let _e4820 = (_e4796 + 3i);
                        let _e4824 = global_4.member[_e4820][1u];
                        let _e4829 = (((_e4813 * _e4797.z) * ((0.25f * (_e4810 * _e4810)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4824).y > 0.5f)));
                        let _e4832 = global_4.member[_e4796];
                        let _e4836 = global_4.member[(_e4796 + 1i)];
                        let _e4840 = global_4.member[(_e4796 + 2i)];
                        let _e4843 = global_4.member[_e4820];
                        let _e4845 = unpack2x16float(_e4832.x);
                        let _e4847 = unpack2x16float(_e4832.y);
                        let _e4849 = unpack2x16float(_e4832.z);
                        let _e4851 = unpack2x16float(_e4832.w);
                        let _e4853 = unpack2x16float(_e4836.x);
                        let _e4855 = unpack2x16float(_e4836.y);
                        let _e4857 = unpack2x16float(_e4836.z);
                        let _e4859 = unpack2x16float(_e4836.w);
                        let _e4861 = unpack2x16float(_e4840.x);
                        let _e4863 = unpack2x16float(_e4840.y);
                        let _e4865 = unpack2x16float(_e4840.z);
                        let _e4867 = unpack2x16float(_e4840.w);
                        let _e4869 = unpack2x16float(_e4843.x);
                        let _e4925 = ((((((((((vec3<f32>(_e4845.x, _e4845.y, _e4847.x) * 0.282095f) + (vec3<f32>(_e4847.y, _e4849.x, _e4849.y) * _e4768)) + (vec3<f32>(_e4851.x, _e4851.y, _e4853.x) * _e4769)) + (vec3<f32>(_e4853.y, _e4855.x, _e4855.y) * _e4770)) + (vec3<f32>(_e4857.x, _e4857.y, _e4859.x) * _e4772)) + (vec3<f32>(_e4859.y, _e4861.x, _e4861.y) * _e4774)) + (vec3<f32>(_e4863.x, _e4863.y, _e4865.x) * _e4778)) + (vec3<f32>(_e4865.y, _e4867.x, _e4867.y) * _e4779)) + (vec3<f32>(_e4869.x, _e4869.y, unpack2x16float(_e4843.y).x) * _e4783)) * _e4829);
                        let _e4931 = min((_e4765 + vec3<i32>(1i, 0i, 0i)), _e4784);
                        let _e4940 = (_e4735 + ((_e4931.x + (_e4761.x * (_e4931.y + (_e4761.y * _e4931.z)))) * 4i));
                        let _e4947 = ((((((vec3<f32>(_e4931) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4724) * _e4698) * 2f) - _e4698) - _e4697);
                        let _e4953 = (dot((_e4947 * inverseSqrt(max(dot(_e4947, _e4947), 0.0000000001f))), _e4739) + 1f);
                        let _e4955 = (_e4767.x * _e4797.y);
                        let _e4961 = (_e4940 + 3i);
                        let _e4965 = global_4.member[_e4961][1u];
                        let _e4970 = (((_e4955 * _e4797.z) * ((0.25f * (_e4953 * _e4953)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4965).y > 0.5f)));
                        let _e4973 = global_4.member[_e4940];
                        let _e4977 = global_4.member[(_e4940 + 1i)];
                        let _e4981 = global_4.member[(_e4940 + 2i)];
                        let _e4984 = global_4.member[_e4961];
                        let _e4986 = unpack2x16float(_e4973.x);
                        let _e4988 = unpack2x16float(_e4973.y);
                        let _e4990 = unpack2x16float(_e4973.z);
                        let _e4992 = unpack2x16float(_e4973.w);
                        let _e4994 = unpack2x16float(_e4977.x);
                        let _e4996 = unpack2x16float(_e4977.y);
                        let _e4998 = unpack2x16float(_e4977.z);
                        let _e5000 = unpack2x16float(_e4977.w);
                        let _e5002 = unpack2x16float(_e4981.x);
                        let _e5004 = unpack2x16float(_e4981.y);
                        let _e5006 = unpack2x16float(_e4981.z);
                        let _e5008 = unpack2x16float(_e4981.w);
                        let _e5010 = unpack2x16float(_e4984.x);
                        let _e5066 = ((((((((((vec3<f32>(_e4986.x, _e4986.y, _e4988.x) * 0.282095f) + (vec3<f32>(_e4988.y, _e4990.x, _e4990.y) * _e4768)) + (vec3<f32>(_e4992.x, _e4992.y, _e4994.x) * _e4769)) + (vec3<f32>(_e4994.y, _e4996.x, _e4996.y) * _e4770)) + (vec3<f32>(_e4998.x, _e4998.y, _e5000.x) * _e4772)) + (vec3<f32>(_e5000.y, _e5002.x, _e5002.y) * _e4774)) + (vec3<f32>(_e5004.x, _e5004.y, _e5006.x) * _e4778)) + (vec3<f32>(_e5006.y, _e5008.x, _e5008.y) * _e4779)) + (vec3<f32>(_e5010.x, _e5010.y, unpack2x16float(_e4984.y).x) * _e4783)) * _e4970);
                        let _e5073 = min((_e4765 + vec3<i32>(0i, 1i, 0i)), _e4784);
                        let _e5082 = (_e4735 + ((_e5073.x + (_e4761.x * (_e5073.y + (_e4761.y * _e5073.z)))) * 4i));
                        let _e5089 = ((((((vec3<f32>(_e5073) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4724) * _e4698) * 2f) - _e4698) - _e4697);
                        let _e5095 = (dot((_e5089 * inverseSqrt(max(dot(_e5089, _e5089), 0.0000000001f))), _e4739) + 1f);
                        let _e5097 = (_e4797.x * _e4767.y);
                        let _e5103 = (_e5082 + 3i);
                        let _e5107 = global_4.member[_e5103][1u];
                        let _e5112 = (((_e5097 * _e4797.z) * ((0.25f * (_e5095 * _e5095)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5107).y > 0.5f)));
                        let _e5115 = global_4.member[_e5082];
                        let _e5119 = global_4.member[(_e5082 + 1i)];
                        let _e5123 = global_4.member[(_e5082 + 2i)];
                        let _e5126 = global_4.member[_e5103];
                        let _e5128 = unpack2x16float(_e5115.x);
                        let _e5130 = unpack2x16float(_e5115.y);
                        let _e5132 = unpack2x16float(_e5115.z);
                        let _e5134 = unpack2x16float(_e5115.w);
                        let _e5136 = unpack2x16float(_e5119.x);
                        let _e5138 = unpack2x16float(_e5119.y);
                        let _e5140 = unpack2x16float(_e5119.z);
                        let _e5142 = unpack2x16float(_e5119.w);
                        let _e5144 = unpack2x16float(_e5123.x);
                        let _e5146 = unpack2x16float(_e5123.y);
                        let _e5148 = unpack2x16float(_e5123.z);
                        let _e5150 = unpack2x16float(_e5123.w);
                        let _e5152 = unpack2x16float(_e5126.x);
                        let _e5208 = ((((((((((vec3<f32>(_e5128.x, _e5128.y, _e5130.x) * 0.282095f) + (vec3<f32>(_e5130.y, _e5132.x, _e5132.y) * _e4768)) + (vec3<f32>(_e5134.x, _e5134.y, _e5136.x) * _e4769)) + (vec3<f32>(_e5136.y, _e5138.x, _e5138.y) * _e4770)) + (vec3<f32>(_e5140.x, _e5140.y, _e5142.x) * _e4772)) + (vec3<f32>(_e5142.y, _e5144.x, _e5144.y) * _e4774)) + (vec3<f32>(_e5146.x, _e5146.y, _e5148.x) * _e4778)) + (vec3<f32>(_e5148.y, _e5150.x, _e5150.y) * _e4779)) + (vec3<f32>(_e5152.x, _e5152.y, unpack2x16float(_e5126.y).x) * _e4783)) * _e5112);
                        let _e5215 = min((_e4765 + vec3<i32>(1i, 1i, 0i)), _e4784);
                        let _e5224 = (_e4735 + ((_e5215.x + (_e4761.x * (_e5215.y + (_e4761.y * _e5215.z)))) * 4i));
                        let _e5231 = ((((((vec3<f32>(_e5215) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4724) * _e4698) * 2f) - _e4698) - _e4697);
                        let _e5237 = (dot((_e5231 * inverseSqrt(max(dot(_e5231, _e5231), 0.0000000001f))), _e4739) + 1f);
                        let _e5238 = (_e4767.x * _e4767.y);
                        let _e5244 = (_e5224 + 3i);
                        let _e5248 = global_4.member[_e5244][1u];
                        let _e5253 = (((_e5238 * _e4797.z) * ((0.25f * (_e5237 * _e5237)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5248).y > 0.5f)));
                        let _e5256 = global_4.member[_e5224];
                        let _e5260 = global_4.member[(_e5224 + 1i)];
                        let _e5264 = global_4.member[(_e5224 + 2i)];
                        let _e5267 = global_4.member[_e5244];
                        let _e5269 = unpack2x16float(_e5256.x);
                        let _e5271 = unpack2x16float(_e5256.y);
                        let _e5273 = unpack2x16float(_e5256.z);
                        let _e5275 = unpack2x16float(_e5256.w);
                        let _e5277 = unpack2x16float(_e5260.x);
                        let _e5279 = unpack2x16float(_e5260.y);
                        let _e5281 = unpack2x16float(_e5260.z);
                        let _e5283 = unpack2x16float(_e5260.w);
                        let _e5285 = unpack2x16float(_e5264.x);
                        let _e5287 = unpack2x16float(_e5264.y);
                        let _e5289 = unpack2x16float(_e5264.z);
                        let _e5291 = unpack2x16float(_e5264.w);
                        let _e5293 = unpack2x16float(_e5267.x);
                        let _e5349 = ((((((((((vec3<f32>(_e5269.x, _e5269.y, _e5271.x) * 0.282095f) + (vec3<f32>(_e5271.y, _e5273.x, _e5273.y) * _e4768)) + (vec3<f32>(_e5275.x, _e5275.y, _e5277.x) * _e4769)) + (vec3<f32>(_e5277.y, _e5279.x, _e5279.y) * _e4770)) + (vec3<f32>(_e5281.x, _e5281.y, _e5283.x) * _e4772)) + (vec3<f32>(_e5283.y, _e5285.x, _e5285.y) * _e4774)) + (vec3<f32>(_e5287.x, _e5287.y, _e5289.x) * _e4778)) + (vec3<f32>(_e5289.y, _e5291.x, _e5291.y) * _e4779)) + (vec3<f32>(_e5293.x, _e5293.y, unpack2x16float(_e5267.y).x) * _e4783)) * _e5253);
                        let _e5356 = min((_e4765 + vec3<i32>(0i, 0i, 1i)), _e4784);
                        let _e5365 = (_e4735 + ((_e5356.x + (_e4761.x * (_e5356.y + (_e4761.y * _e5356.z)))) * 4i));
                        let _e5372 = ((((((vec3<f32>(_e5356) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4724) * _e4698) * 2f) - _e4698) - _e4697);
                        let _e5378 = (dot((_e5372 * inverseSqrt(max(dot(_e5372, _e5372), 0.0000000001f))), _e4739) + 1f);
                        let _e5385 = (_e5365 + 3i);
                        let _e5389 = global_4.member[_e5385][1u];
                        let _e5394 = (((_e4813 * _e4767.z) * ((0.25f * (_e5378 * _e5378)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5389).y > 0.5f)));
                        let _e5397 = global_4.member[_e5365];
                        let _e5401 = global_4.member[(_e5365 + 1i)];
                        let _e5405 = global_4.member[(_e5365 + 2i)];
                        let _e5408 = global_4.member[_e5385];
                        let _e5410 = unpack2x16float(_e5397.x);
                        let _e5412 = unpack2x16float(_e5397.y);
                        let _e5414 = unpack2x16float(_e5397.z);
                        let _e5416 = unpack2x16float(_e5397.w);
                        let _e5418 = unpack2x16float(_e5401.x);
                        let _e5420 = unpack2x16float(_e5401.y);
                        let _e5422 = unpack2x16float(_e5401.z);
                        let _e5424 = unpack2x16float(_e5401.w);
                        let _e5426 = unpack2x16float(_e5405.x);
                        let _e5428 = unpack2x16float(_e5405.y);
                        let _e5430 = unpack2x16float(_e5405.z);
                        let _e5432 = unpack2x16float(_e5405.w);
                        let _e5434 = unpack2x16float(_e5408.x);
                        let _e5490 = ((((((((((vec3<f32>(_e5410.x, _e5410.y, _e5412.x) * 0.282095f) + (vec3<f32>(_e5412.y, _e5414.x, _e5414.y) * _e4768)) + (vec3<f32>(_e5416.x, _e5416.y, _e5418.x) * _e4769)) + (vec3<f32>(_e5418.y, _e5420.x, _e5420.y) * _e4770)) + (vec3<f32>(_e5422.x, _e5422.y, _e5424.x) * _e4772)) + (vec3<f32>(_e5424.y, _e5426.x, _e5426.y) * _e4774)) + (vec3<f32>(_e5428.x, _e5428.y, _e5430.x) * _e4778)) + (vec3<f32>(_e5430.y, _e5432.x, _e5432.y) * _e4779)) + (vec3<f32>(_e5434.x, _e5434.y, unpack2x16float(_e5408.y).x) * _e4783)) * _e5394);
                        let _e5497 = min((_e4765 + vec3<i32>(1i, 0i, 1i)), _e4784);
                        let _e5506 = (_e4735 + ((_e5497.x + (_e4761.x * (_e5497.y + (_e4761.y * _e5497.z)))) * 4i));
                        let _e5513 = ((((((vec3<f32>(_e5497) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4724) * _e4698) * 2f) - _e4698) - _e4697);
                        let _e5519 = (dot((_e5513 * inverseSqrt(max(dot(_e5513, _e5513), 0.0000000001f))), _e4739) + 1f);
                        let _e5525 = (_e5506 + 3i);
                        let _e5529 = global_4.member[_e5525][1u];
                        let _e5534 = (((_e4955 * _e4767.z) * ((0.25f * (_e5519 * _e5519)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5529).y > 0.5f)));
                        let _e5537 = global_4.member[_e5506];
                        let _e5541 = global_4.member[(_e5506 + 1i)];
                        let _e5545 = global_4.member[(_e5506 + 2i)];
                        let _e5548 = global_4.member[_e5525];
                        let _e5550 = unpack2x16float(_e5537.x);
                        let _e5552 = unpack2x16float(_e5537.y);
                        let _e5554 = unpack2x16float(_e5537.z);
                        let _e5556 = unpack2x16float(_e5537.w);
                        let _e5558 = unpack2x16float(_e5541.x);
                        let _e5560 = unpack2x16float(_e5541.y);
                        let _e5562 = unpack2x16float(_e5541.z);
                        let _e5564 = unpack2x16float(_e5541.w);
                        let _e5566 = unpack2x16float(_e5545.x);
                        let _e5568 = unpack2x16float(_e5545.y);
                        let _e5570 = unpack2x16float(_e5545.z);
                        let _e5572 = unpack2x16float(_e5545.w);
                        let _e5574 = unpack2x16float(_e5548.x);
                        let _e5630 = ((((((((((vec3<f32>(_e5550.x, _e5550.y, _e5552.x) * 0.282095f) + (vec3<f32>(_e5552.y, _e5554.x, _e5554.y) * _e4768)) + (vec3<f32>(_e5556.x, _e5556.y, _e5558.x) * _e4769)) + (vec3<f32>(_e5558.y, _e5560.x, _e5560.y) * _e4770)) + (vec3<f32>(_e5562.x, _e5562.y, _e5564.x) * _e4772)) + (vec3<f32>(_e5564.y, _e5566.x, _e5566.y) * _e4774)) + (vec3<f32>(_e5568.x, _e5568.y, _e5570.x) * _e4778)) + (vec3<f32>(_e5570.y, _e5572.x, _e5572.y) * _e4779)) + (vec3<f32>(_e5574.x, _e5574.y, unpack2x16float(_e5548.y).x) * _e4783)) * _e5534);
                        let _e5637 = min((_e4765 + vec3<i32>(0i, 1i, 1i)), _e4784);
                        let _e5646 = (_e4735 + ((_e5637.x + (_e4761.x * (_e5637.y + (_e4761.y * _e5637.z)))) * 4i));
                        let _e5653 = ((((((vec3<f32>(_e5637) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4724) * _e4698) * 2f) - _e4698) - _e4697);
                        let _e5659 = (dot((_e5653 * inverseSqrt(max(dot(_e5653, _e5653), 0.0000000001f))), _e4739) + 1f);
                        let _e5665 = (_e5646 + 3i);
                        let _e5669 = global_4.member[_e5665][1u];
                        let _e5674 = (((_e5097 * _e4767.z) * ((0.25f * (_e5659 * _e5659)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5669).y > 0.5f)));
                        let _e5677 = global_4.member[_e5646];
                        let _e5681 = global_4.member[(_e5646 + 1i)];
                        let _e5685 = global_4.member[(_e5646 + 2i)];
                        let _e5688 = global_4.member[_e5665];
                        let _e5690 = unpack2x16float(_e5677.x);
                        let _e5692 = unpack2x16float(_e5677.y);
                        let _e5694 = unpack2x16float(_e5677.z);
                        let _e5696 = unpack2x16float(_e5677.w);
                        let _e5698 = unpack2x16float(_e5681.x);
                        let _e5700 = unpack2x16float(_e5681.y);
                        let _e5702 = unpack2x16float(_e5681.z);
                        let _e5704 = unpack2x16float(_e5681.w);
                        let _e5706 = unpack2x16float(_e5685.x);
                        let _e5708 = unpack2x16float(_e5685.y);
                        let _e5710 = unpack2x16float(_e5685.z);
                        let _e5712 = unpack2x16float(_e5685.w);
                        let _e5714 = unpack2x16float(_e5688.x);
                        let _e5770 = ((((((((((vec3<f32>(_e5690.x, _e5690.y, _e5692.x) * 0.282095f) + (vec3<f32>(_e5692.y, _e5694.x, _e5694.y) * _e4768)) + (vec3<f32>(_e5696.x, _e5696.y, _e5698.x) * _e4769)) + (vec3<f32>(_e5698.y, _e5700.x, _e5700.y) * _e4770)) + (vec3<f32>(_e5702.x, _e5702.y, _e5704.x) * _e4772)) + (vec3<f32>(_e5704.y, _e5706.x, _e5706.y) * _e4774)) + (vec3<f32>(_e5708.x, _e5708.y, _e5710.x) * _e4778)) + (vec3<f32>(_e5710.y, _e5712.x, _e5712.y) * _e4779)) + (vec3<f32>(_e5714.x, _e5714.y, unpack2x16float(_e5688.y).x) * _e4783)) * _e5674);
                        let _e5777 = min((_e4765 + vec3<i32>(1i, 1i, 1i)), _e4784);
                        let _e5786 = (_e4735 + ((_e5777.x + (_e4761.x * (_e5777.y + (_e4761.y * _e5777.z)))) * 4i));
                        let _e5793 = ((((((vec3<f32>(_e5777) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4724) * _e4698) * 2f) - _e4698) - _e4697);
                        let _e5799 = (dot((_e5793 * inverseSqrt(max(dot(_e5793, _e5793), 0.0000000001f))), _e4739) + 1f);
                        let _e5805 = (_e5786 + 3i);
                        let _e5809 = global_4.member[_e5805][1u];
                        let _e5814 = (((_e5238 * _e4767.z) * ((0.25f * (_e5799 * _e5799)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5809).y > 0.5f)));
                        let _e5817 = global_4.member[_e5786];
                        let _e5821 = global_4.member[(_e5786 + 1i)];
                        let _e5825 = global_4.member[(_e5786 + 2i)];
                        let _e5828 = global_4.member[_e5805];
                        let _e5830 = unpack2x16float(_e5817.x);
                        let _e5832 = unpack2x16float(_e5817.y);
                        let _e5834 = unpack2x16float(_e5817.z);
                        let _e5836 = unpack2x16float(_e5817.w);
                        let _e5838 = unpack2x16float(_e5821.x);
                        let _e5840 = unpack2x16float(_e5821.y);
                        let _e5842 = unpack2x16float(_e5821.z);
                        let _e5844 = unpack2x16float(_e5821.w);
                        let _e5846 = unpack2x16float(_e5825.x);
                        let _e5848 = unpack2x16float(_e5825.y);
                        let _e5850 = unpack2x16float(_e5825.z);
                        let _e5852 = unpack2x16float(_e5825.w);
                        let _e5854 = unpack2x16float(_e5828.x);
                        let _e5910 = ((((((((((vec3<f32>(_e5830.x, _e5830.y, _e5832.x) * 0.282095f) + (vec3<f32>(_e5832.y, _e5834.x, _e5834.y) * _e4768)) + (vec3<f32>(_e5836.x, _e5836.y, _e5838.x) * _e4769)) + (vec3<f32>(_e5838.y, _e5840.x, _e5840.y) * _e4770)) + (vec3<f32>(_e5842.x, _e5842.y, _e5844.x) * _e4772)) + (vec3<f32>(_e5844.y, _e5846.x, _e5846.y) * _e4774)) + (vec3<f32>(_e5848.x, _e5848.y, _e5850.x) * _e4778)) + (vec3<f32>(_e5850.y, _e5852.x, _e5852.y) * _e4779)) + (vec3<f32>(_e5854.x, _e5854.y, unpack2x16float(_e5828.y).x) * _e4783)) * _e5814);
                        let _e5915 = (((((((vec4<f32>(_e4925.x, _e4925.y, _e4925.z, _e4829) + vec4<f32>(_e5066.x, _e5066.y, _e5066.z, _e4970)) + vec4<f32>(_e5208.x, _e5208.y, _e5208.z, _e5112)) + vec4<f32>(_e5349.x, _e5349.y, _e5349.z, _e5253)) + vec4<f32>(_e5490.x, _e5490.y, _e5490.z, _e5394)) + vec4<f32>(_e5630.x, _e5630.y, _e5630.z, _e5534)) + vec4<f32>(_e5770.x, _e5770.y, _e5770.z, _e5674)) + vec4<f32>(_e5910.x, _e5910.y, _e5910.z, _e5814));
                        phi_25938_ = _e4660;
                        if (_e5915.w > 0.00001f) {
                            phi_25938_ = mix(_e4660, ((max(_e5915.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e5915.w)) * _e4729.z), vec3(_e4717));
                        }
                        let _e5927 = phi_25938_;
                        phi_25937_ = _e5927;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5929 = phi_25937_;
                        phi_25077_ = _e5929;
                        phi_25076_ = (_e4662 + 1i);
                    }
                }
                let _e8998 = local_78;
                phi_25078_ = _e8998;
            } else {
                phi_25078_ = _e4511;
            }
            let _e5932 = phi_25078_;
            phi_25306_ = _e4635;
            if (_e4650 > 0.5f) {
                if _e4278 {
                    let _e5935 = reflect(-(_e1276), _e4205);
                    let _e5937 = global.member_29;
                    let _e5956 = vec2<f32>(((atan2(((_e5937.z * _e5935.x) - (_e5937.w * _e5935.z)), -(((_e5937.w * _e5935.x) + (_e5937.z * _e5935.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5935.y, -1f, 1f)) * 0.31830987f));
                    let _e5957 = (_e4182 * 5f);
                    let _e5959 = min(i32(_e5957), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5961 = local_9[_e5959];
                    let _e5965 = ((_e5956 * vec2<f32>(_e5961.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5966 = floor(_e5965);
                    let _e5967 = (_e5965 - _e5966);
                    let _e5969 = i32(_e5966.x);
                    let _e5971 = i32(_e5966.y);
                    phi_25101_ = _e5969;
                    if (_e5969 < 0i) {
                        phi_25101_ = (_e5969 + _e5961.z);
                    }
                    let _e5976 = phi_25101_;
                    phi_25102_ = _e5976;
                    if (_e5976 >= _e5961.z) {
                        phi_25102_ = (_e5976 - _e5961.z);
                    }
                    let _e5981 = phi_25102_;
                    let _e5982 = (_e5981 + 1i);
                    let _e5984 = select(_e5982, 0i, (_e5982 == _e5961.z));
                    let _e5988 = min((_e5971 + 1i), (_e5961.w - 1i));
                    let _e5989 = max(_e5971, 0i);
                    let _e5990 = _e5961.xy;
                    let _e5993 = textureLoad(global_5, (_e5990 + vec2<i32>(_e5981, _e5989)), 0i);
                    let _e5997 = textureLoad(global_5, (_e5990 + vec2<i32>(_e5984, _e5989)), 0i);
                    let _e6001 = textureLoad(global_5, (_e5990 + vec2<i32>(_e5981, _e5988)), 0i);
                    let _e6005 = textureLoad(global_5, (_e5990 + vec2<i32>(_e5984, _e5988)), 0i);
                    let _e6008 = vec3(_e5967.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6016 = local_10[(_e5959 + 1i)];
                    let _e6020 = ((_e5956 * vec2<f32>(_e6016.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6021 = floor(_e6020);
                    let _e6022 = (_e6020 - _e6021);
                    let _e6024 = i32(_e6021.x);
                    let _e6026 = i32(_e6021.y);
                    phi_25108_ = _e6024;
                    if (_e6024 < 0i) {
                        phi_25108_ = (_e6024 + _e6016.z);
                    }
                    let _e6031 = phi_25108_;
                    phi_25109_ = _e6031;
                    if (_e6031 >= _e6016.z) {
                        phi_25109_ = (_e6031 - _e6016.z);
                    }
                    let _e6036 = phi_25109_;
                    let _e6037 = (_e6036 + 1i);
                    let _e6039 = select(_e6037, 0i, (_e6037 == _e6016.z));
                    let _e6043 = min((_e6026 + 1i), (_e6016.w - 1i));
                    let _e6044 = max(_e6026, 0i);
                    let _e6045 = _e6016.xy;
                    let _e6048 = textureLoad(global_5, (_e6045 + vec2<i32>(_e6036, _e6044)), 0i);
                    let _e6052 = textureLoad(global_5, (_e6045 + vec2<i32>(_e6039, _e6044)), 0i);
                    let _e6056 = textureLoad(global_5, (_e6045 + vec2<i32>(_e6036, _e6043)), 0i);
                    let _e6060 = textureLoad(global_5, (_e6045 + vec2<i32>(_e6039, _e6043)), 0i);
                    let _e6063 = vec3(_e6022.x);
                    let _e6075 = global.member_29[1u];
                    phi_25115_ = (mix(mix(mix(_e5993.xyz, _e5997.xyz, _e6008), mix(_e6001.xyz, _e6005.xyz, _e6008), vec3(_e5967.y)), mix(mix(_e6048.xyz, _e6052.xyz, _e6063), mix(_e6056.xyz, _e6060.xyz, _e6063), vec3(_e6022.y)), vec3((_e5957 - f32(_e5959)))) * _e6075);
                } else {
                    let _e6080 = global.member_9;
                    let _e6083 = global.member_8;
                    let _e6092 = global.member_8[3u];
                    phi_25115_ = mix((mix(_e6080.xyz, _e6083.xyz, vec3(((reflect(-(_e1276), _e4205).y * 0.5f) + 0.5f))) * _e6092), _e4511, vec3(_e4182));
                }
                let _e6097 = phi_25115_;
                let _e6099 = reflect(-(_e1276), _e4205);
                phi_25197_ = vec3<f32>(0f, 0f, 0f);
                phi_25131_ = 0f;
                phi_25130_ = 0i;
                loop {
                    let _e6102 = phi_25197_;
                    let _e6104 = phi_25131_;
                    let _e6106 = phi_25130_;
                    local_60 = _e6104;
                    local_61 = _e6102;
                    if (_e6106 < i32(_e4650)) {
                        if (_e6104 > 0.999f) {
                            break;
                        }
                        let _e6109 = (_e6106 * 8i);
                        let _e6112 = global_4.member[_e6109];
                        let _e6113 = bitcast<vec4<f32>>(_e6112);
                        let _e6117 = global_4.member[(_e6109 + 1i)];
                        let _e6118 = bitcast<vec4<f32>>(_e6117);
                        let _e6122 = global_4.member[(_e6109 + 2i)];
                        let _e6123 = bitcast<vec4<f32>>(_e6122);
                        let _e6124 = _e6113.xyz;
                        let _e6128 = _e6118.xyz;
                        let _e6132 = _e6123.xyz;
                        let _e6136 = vec3<f32>((dot(_e6124, _e1274) + _e6113.w), (dot(_e6128, _e1274) + _e6118.w), (dot(_e6132, _e1274) + _e6123.w));
                        let _e6140 = global_4.member[(_e6109 + 3i)];
                        let _e6141 = bitcast<vec4<f32>>(_e6140);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6146 = (_e6141.xyz - abs(_e6136));
                                let _e6151 = min(_e6146.x, min(_e6146.y, _e6146.z));
                                if (_e6151 <= 0f) {
                                    phi_25132_ = 0f;
                                    break;
                                }
                                if (_e6141.w <= 0f) {
                                    phi_25132_ = 1f;
                                    break;
                                }
                                let _e6155 = min((_e6151 / _e6141.w), 1f);
                                phi_25132_ = ((_e6155 * _e6155) * (3f - (2f * _e6155)));
                                break;
                            }
                        }
                        let _e6161 = phi_25132_;
                        if (_e6161 <= 0f) {
                            phi_25952_ = _e6102;
                            phi_25951_ = _e6104;
                            continue;
                        }
                        let _e6166 = global_4.member[(_e6109 + 4i)];
                        let _e6167 = bitcast<vec4<f32>>(_e6166);
                        let _e6171 = global_4.member[(_e6109 + 5i)];
                        let _e6172 = bitcast<vec4<f32>>(_e6171);
                        let _e6176 = vec3<f32>(dot(_e6124, _e6099), dot(_e6128, _e6099), dot(_e6132, _e6099));
                        if (_e6167.w > 0.5f) {
                            let _e6179 = _e6167.xyz;
                            let _e6181 = -(_e6179);
                            let _e6182 = clamp(_e6136, _e6181, _e6179);
                            let _e6186 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e6176));
                            let _e6190 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e6181, _e6179, step(vec3<f32>(0f, 0f, 0f), _e6176)) - _e6182) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e6176, _e6186)), _e6186);
                            let _e6199 = ((_e6182 + (_e6176 * max(min(_e6190.x, min(_e6190.y, _e6190.z)), 0f))) - _e6172.xyz);
                            if (dot(_e6199, _e6199) > 0.000000000001f) {
                                phi_25133_ = normalize(_e6199);
                            } else {
                                phi_25133_ = _e6176;
                            }
                            let _e6204 = phi_25133_;
                            phi_25134_ = _e6204;
                        } else {
                            phi_25134_ = _e6176;
                        }
                        let _e6206 = phi_25134_;
                        let _e6211 = global_4.member[(_e6109 + 6i)][0u];
                        let _e6212 = bitcast<i32>(_e6211);
                        let _e6223 = vec2<f32>(((atan2(_e6206.x, -(_e6206.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e6206.y, -1f, 1f)) * 0.31830987f));
                        let _e6224 = (_e4182 * 5f);
                        let _e6226 = min(i32(_e6224), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6228 = local_8[_e6226];
                        let _e6230 = (_e6212 + _e6228.x);
                        let _e6234 = ((_e6223 * vec2<f32>(_e6228.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6235 = floor(_e6234);
                        let _e6236 = (_e6234 - _e6235);
                        let _e6238 = i32(_e6235.x);
                        let _e6240 = i32(_e6235.y);
                        phi_25135_ = _e6238;
                        if (_e6238 < 0i) {
                            phi_25135_ = (_e6238 + _e6228.y);
                        }
                        let _e6245 = phi_25135_;
                        phi_25136_ = _e6245;
                        if (_e6245 >= _e6228.y) {
                            phi_25136_ = (_e6245 - _e6228.y);
                        }
                        let _e6250 = phi_25136_;
                        let _e6251 = (_e6250 + 1i);
                        let _e6253 = select(_e6251, 0i, (_e6251 == _e6228.y));
                        let _e6260 = (_e6230 + (max(_e6240, 0i) * _e6228.y));
                        let _e6261 = (_e6260 + _e6250);
                        let _e6266 = global_4.member[(_e6261 >> bitcast<u32>(1i))];
                        if ((_e6261 & 1i) == 0i) {
                            phi_25142_ = _e6266.xy;
                        } else {
                            phi_25142_ = _e6266.zw;
                        }
                        let _e6272 = phi_25142_;
                        let _e6274 = unpack2x16float(_e6272.x);
                        let _e6281 = (_e6260 + _e6253);
                        let _e6286 = global_4.member[(_e6281 >> bitcast<u32>(1i))];
                        if ((_e6281 & 1i) == 0i) {
                            phi_25144_ = _e6286.xy;
                        } else {
                            phi_25144_ = _e6286.zw;
                        }
                        let _e6292 = phi_25144_;
                        let _e6294 = unpack2x16float(_e6292.x);
                        let _e6302 = (_e6230 + (min((_e6240 + 1i), (_e6228.z - 1i)) * _e6228.y));
                        let _e6303 = (_e6302 + _e6250);
                        let _e6308 = global_4.member[(_e6303 >> bitcast<u32>(1i))];
                        if ((_e6303 & 1i) == 0i) {
                            phi_25147_ = _e6308.xy;
                        } else {
                            phi_25147_ = _e6308.zw;
                        }
                        let _e6314 = phi_25147_;
                        let _e6316 = unpack2x16float(_e6314.x);
                        let _e6323 = (_e6302 + _e6253);
                        let _e6328 = global_4.member[(_e6323 >> bitcast<u32>(1i))];
                        if ((_e6323 & 1i) == 0i) {
                            phi_25148_ = _e6328.xy;
                        } else {
                            phi_25148_ = _e6328.zw;
                        }
                        let _e6334 = phi_25148_;
                        let _e6336 = unpack2x16float(_e6334.x);
                        let _e6344 = vec3(_e6236.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6352 = local_7[(_e6226 + 1i)];
                        let _e6354 = (_e6212 + _e6352.x);
                        let _e6358 = ((_e6223 * vec2<f32>(_e6352.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6359 = floor(_e6358);
                        let _e6360 = (_e6358 - _e6359);
                        let _e6362 = i32(_e6359.x);
                        let _e6364 = i32(_e6359.y);
                        phi_25149_ = _e6362;
                        if (_e6362 < 0i) {
                            phi_25149_ = (_e6362 + _e6352.y);
                        }
                        let _e6369 = phi_25149_;
                        phi_25150_ = _e6369;
                        if (_e6369 >= _e6352.y) {
                            phi_25150_ = (_e6369 - _e6352.y);
                        }
                        let _e6374 = phi_25150_;
                        let _e6375 = (_e6374 + 1i);
                        let _e6377 = select(_e6375, 0i, (_e6375 == _e6352.y));
                        let _e6384 = (_e6354 + (max(_e6364, 0i) * _e6352.y));
                        let _e6385 = (_e6384 + _e6374);
                        let _e6390 = global_4.member[(_e6385 >> bitcast<u32>(1i))];
                        if ((_e6385 & 1i) == 0i) {
                            phi_25156_ = _e6390.xy;
                        } else {
                            phi_25156_ = _e6390.zw;
                        }
                        let _e6396 = phi_25156_;
                        let _e6398 = unpack2x16float(_e6396.x);
                        let _e6405 = (_e6384 + _e6377);
                        let _e6410 = global_4.member[(_e6405 >> bitcast<u32>(1i))];
                        if ((_e6405 & 1i) == 0i) {
                            phi_25158_ = _e6410.xy;
                        } else {
                            phi_25158_ = _e6410.zw;
                        }
                        let _e6416 = phi_25158_;
                        let _e6418 = unpack2x16float(_e6416.x);
                        let _e6426 = (_e6354 + (min((_e6364 + 1i), (_e6352.z - 1i)) * _e6352.y));
                        let _e6427 = (_e6426 + _e6374);
                        let _e6432 = global_4.member[(_e6427 >> bitcast<u32>(1i))];
                        if ((_e6427 & 1i) == 0i) {
                            phi_25161_ = _e6432.xy;
                        } else {
                            phi_25161_ = _e6432.zw;
                        }
                        let _e6438 = phi_25161_;
                        let _e6440 = unpack2x16float(_e6438.x);
                        let _e6447 = (_e6426 + _e6377);
                        let _e6452 = global_4.member[(_e6447 >> bitcast<u32>(1i))];
                        if ((_e6447 & 1i) == 0i) {
                            phi_25162_ = _e6452.xy;
                        } else {
                            phi_25162_ = _e6452.zw;
                        }
                        let _e6458 = phi_25162_;
                        let _e6460 = unpack2x16float(_e6458.x);
                        let _e6468 = vec3(_e6360.x);
                        let _e6481 = (_e6161 * (1f - _e6104));
                        phi_25952_ = (_e6102 + ((mix(mix(mix(vec3<f32>(_e6274.x, _e6274.y, unpack2x16float(_e6272.y).x), vec3<f32>(_e6294.x, _e6294.y, unpack2x16float(_e6292.y).x), _e6344), mix(vec3<f32>(_e6316.x, _e6316.y, unpack2x16float(_e6314.y).x), vec3<f32>(_e6336.x, _e6336.y, unpack2x16float(_e6334.y).x), _e6344), vec3(_e6236.y)), mix(mix(vec3<f32>(_e6398.x, _e6398.y, unpack2x16float(_e6396.y).x), vec3<f32>(_e6418.x, _e6418.y, unpack2x16float(_e6416.y).x), _e6468), mix(vec3<f32>(_e6440.x, _e6440.y, unpack2x16float(_e6438.y).x), vec3<f32>(_e6460.x, _e6460.y, unpack2x16float(_e6458.y).x), _e6468), vec3(_e6360.y)), vec3((_e6224 - f32(_e6226)))) * _e6172.w) * _e6481));
                        phi_25951_ = (_e6104 + _e6481);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6486 = phi_25952_;
                        let _e6488 = phi_25951_;
                        phi_25197_ = _e6486;
                        phi_25131_ = _e6488;
                        phi_25130_ = (_e6106 + 1i);
                    }
                }
                let _e6491 = local_60;
                let _e6495 = local_61;
                let _e6496 = (_e6495 + (_e6097 * (1f - _e6491)));
                phi_5221_ = _e1924;
                if _e1924 {
                    let _e6499 = global.member_33[2u];
                    phi_5221_ = (_e6499 > 0.5f);
                }
                let _e6502 = phi_5221_;
                phi_25307_ = _e6496;
                if _e6502 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6505 = global.member_31;
                            let _e6506 = _e6505.xyz;
                            let _e6509 = global.member_33[0u];
                            let _e6514 = global.member_31[3u];
                            let _e6523 = global.member_32[1u];
                            let _e6529 = global.member_32[0u];
                            let _e6532 = (((_e6529 * (1f - smoothstep((_e6509 * 0.5f), _e6509, abs((dot(_e6506, _e1274) - _e6514))))) * smoothstep(0.5f, 0.9f, dot(_e1281, _e6506))) * (1f - smoothstep((_e6523 * 0.5f), _e6523, _e4182)));
                            if (_e6532 <= 0f) {
                                phi_25273_ = _e6496;
                                break;
                            }
                            let _e6539 = global.member_32[3u];
                            let _e6541 = (_e1274 + ((_e1266 - (_e6506 * dot(_e1266, _e6506))) * _e6539));
                            let _e6543 = global.member_30;
                            let _e6548 = (_e6543 * vec4<f32>(_e6541.x, _e6541.y, _e6541.z, 1f));
                            let _e6560 = global.member_32[2u];
                            phi_25272_ = 0f;
                            phi_25271_ = vec3<f32>(0f, 0f, 0f);
                            phi_25270_ = 0i;
                            loop {
                                let _e6563 = phi_25272_;
                                let _e6565 = phi_25271_;
                                let _e6567 = phi_25270_;
                                local_62 = _e6565;
                                local_63 = _e6563;
                                if (_e6567 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6569 = f32(_e6567);
                                    let _e6574 = (_e6569 * 2.3999631f);
                                    let _e6578 = global.member_33[1u];
                                    let _e6583 = ((((vec2<f32>(_e6548.x, -(_e6548.y)) / vec2(_e6548.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6574) * _e6578), sin(_e6574)) * (sqrt(((_e6569 + 0.5f) * 0.083333336f)) * (_e6560 * _e4182))));
                                    let _e6585 = min(_e6583, (vec2<f32>(1f, 1f) - _e6583));
                                    let _e6589 = smoothstep(0f, 0.04f, min(_e6585.x, _e6585.y));
                                    let _e6591 = textureSampleLevel(global_23, global_6, clamp(_e6583, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6592 = _e6591.xyz;
                                    phi_25272_ = (_e6563 + (_e6591.w * _e6589));
                                    phi_25271_ = (_e6565 + ((_e6592 / (vec3<f32>(1f, 1f, 1f) - min(_e6592, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6589));
                                    phi_25270_ = (_e6567 + 1i);
                                }
                            }
                            let _e6603 = local_62;
                            let _e6606 = local_63;
                            phi_25273_ = mix(_e6496, ((_e6603 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6496 * (1f - (_e6606 * 0.083333336f)))), vec3(_e6532));
                            break;
                        }
                    }
                    let _e6614 = phi_25273_;
                    phi_25307_ = _e6614;
                }
                let _e6616 = phi_25307_;
                phi_25306_ = _e6616;
            }
            let _e6618 = phi_25306_;
            phi_25565_ = (_e4647 + (((_e4642 * (_e5932 - _e4511)) + (_e4640 * (_e6618 - _e4635))) * _e2010));
        }
        let _e6627 = phi_25565_;
        let _e6630 = global.member_13[3u];
        phi_25643_ = _e6627;
        if (_e6630 > 0.5f) {
            let _e6633 = global.member_11;
            let _e6638 = global.member_11[3u];
            let _e6640 = global_3;
            let _e6641 = _e6640.xy;
            let _e6643 = global.member_12;
            let _e6648 = global.member_13;
            let _e6651 = clamp(floor((_e6641 * _e6643.xy)), vec2<f32>(0f, 0f), (_e6648.xy - vec2<f32>(1f, 1f)));
            let _e6656 = global.member_12[2u];
            let _e6660 = global.member_12[3u];
            let _e6665 = global.member_13[2u];
            let _e6670 = global.member_13[1u];
            let _e6676 = global.member_13[0u];
            let _e6680 = u32(((((clamp(floor(((log2(max((dot(_e6633.xyz, _e1274) + _e6638), 0.000001f)) * _e6656) + _e6660)), 0f, (_e6665 - 1f)) * _e6670) + _e6651.y) * _e6676) + _e6651.x));
            let _e6687 = global_21.member[(_e6680 >> bitcast<u32>(2i))][(_e6680 & 3u)];
            let _e6688 = (_e6687 & 65535u);
            phi_25564_ = _e6627;
            phi_25408_ = _e6688;
            loop {
                let _e6692 = phi_25564_;
                let _e6694 = phi_25408_;
                local_82 = _e6692;
                if (_e6694 < (_e6688 + (_e6687 >> bitcast<u32>(16i)))) {
                    let _e6697 = (_e6694 / 3u);
                    let _e6704 = global_22.member[(_e6697 >> bitcast<u32>(2i))][(_e6697 & 3u)];
                    let _e6710 = ((_e6704 >> bitcast<u32>(((_e6694 - (_e6697 * 3u)) * 10u))) & 1023u);
                    let _e6713 = global_17.member[_e6710];
                    let _e6715 = (_e6713.xyz - _e1274);
                    let _e6716 = dot(_e6715, _e6715);
                    let _e6718 = (_e6716 * _e6713.w);
                    let _e6721 = clamp((1f - (_e6718 * _e6718)), 0f, 1f);
                    let _e6724 = (_e6715 * inverseSqrt(max(_e6716, 0.00000001f)));
                    let _e6727 = global_19.member[_e6710];
                    let _e6730 = global_20.member[_e6710];
                    let _e6738 = clamp(((dot(-(_e6724), _e6730.xyz) * _e6727.w) + _e6730.w), 0f, 1f);
                    let _e6745 = (_e6727.xyz * ((((_e6721 * _e6721) * _e6738) * _e6738) / max(_e6716, 0.0001f)));
                    phi_25562_ = _e6745;
                    if _e1284 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6749 = global.member_21[2u];
                                let _e6750 = u32(_e6749);
                                if (_e6710 < _e6750) {
                                    let _e6754 = global.member_26[_e6710];
                                    let _e6757 = global.member_15[_e6710];
                                    let _e6766 = (_e6754.z * max((_e6757 * vec4<f32>(_e1274.x, _e1274.y, _e1274.z, 1f)).w, 0f));
                                    let _e6769 = global.member_25[0u];
                                    let _e6775 = global.member_25[1u];
                                    let _e6778 = ((_e1274 + (_e1281 * (_e6766 * _e6769))) + (_e6724 * (_e6766 * _e6775)));
                                    let _e6783 = (_e6757 * vec4<f32>(_e6778.x, _e6778.y, _e6778.z, 1f));
                                    if (_e6783.w <= 0f) {
                                        phi_25445_ = 1f;
                                        break;
                                    }
                                    let _e6788 = (_e6783.xyz / vec3(_e6783.w));
                                    let _e6790 = (_e6788.x < 0f);
                                    phi_18041_ = _e6790;
                                    if !(_e6790) {
                                        phi_18041_ = (_e6788.x > 1f);
                                    }
                                    let _e6794 = phi_18041_;
                                    phi_18048_ = _e6794;
                                    if !(_e6794) {
                                        phi_18048_ = (_e6788.y < 0f);
                                    }
                                    let _e6799 = phi_18048_;
                                    phi_18055_ = _e6799;
                                    if !(_e6799) {
                                        phi_18055_ = (_e6788.y > 1f);
                                    }
                                    let _e6804 = phi_18055_;
                                    phi_18062_ = _e6804;
                                    if !(_e6804) {
                                        phi_18062_ = (_e6788.z > 1f);
                                    }
                                    let _e6809 = phi_18062_;
                                    if _e6809 {
                                        phi_25445_ = 1f;
                                        break;
                                    }
                                    let _e6812 = _e6754.xy;
                                    let _e6814 = global.member_23;
                                    let _e6815 = _e6814.zw;
                                    let _e6818 = global.member_25[3u];
                                    let _e6820 = (_e6812 + (_e6788.xy * _e6815));
                                    let _e6822 = global.member_22;
                                    let _e6823 = _e6822.xy;
                                    let _e6824 = (_e6823 * 0.5f);
                                    let _e6825 = (_e6812 + _e6824);
                                    let _e6827 = ((_e6812 + _e6815) - _e6824);
                                    let _e6832 = vec4<f32>(_e6825.x, _e6825.y, _e6827.x, _e6827.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6836 = global.member_25[2u];
                                            let _e6837 = i32(_e6836);
                                            if (_e6837 > 0i) {
                                                let _e6844 = (fract((52.982918f * fract(dot(_e6641, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_25444_ = vec2<f32>(cos(_e6844), sin(_e6844));
                                                phi_25442_ = 0f;
                                                phi_25441_ = 0f;
                                                phi_25440_ = 0i;
                                                loop {
                                                    let _e6851 = phi_25444_;
                                                    let _e6853 = phi_25442_;
                                                    let _e6855 = phi_25441_;
                                                    let _e6857 = phi_25440_;
                                                    local_64 = _e6855;
                                                    local_65 = _e6853;
                                                    if (_e6857 < _e6837) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6861 = ((f32(_e6857) + 0.5f) * (1f / f32(_e6837)));
                                                        let _e6865 = (1f - (0.5f * _e6861));
                                                        let _e6870 = clamp((_e6820 + ((_e6851 * sqrt(_e6861)) * (_e6823 * _e6818))), _e6832.xy, _e6832.zw);
                                                        let _e6875 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6870.x, _e6870.y, _e6788.z).xy, _e6788.z);
                                                        phi_25444_ = vec2<f32>(((_e6851.x * -0.7373688f) - (_e6851.y * 0.6754903f)), ((_e6851.x * 0.6754903f) + (_e6851.y * -0.7373688f)));
                                                        phi_25442_ = (_e6853 + _e6865);
                                                        phi_25441_ = (_e6855 + (_e6865 * _e6875));
                                                        phi_25440_ = (_e6857 + 1i);
                                                    }
                                                }
                                                let _e6890 = local_64;
                                                let _e6892 = local_65;
                                                phi_25443_ = (_e6890 / _e6892);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6897 = global.member_22[2u];
                                                    let _e6898 = i32(_e6897);
                                                    if (_e6898 <= 0i) {
                                                        let _e6902 = clamp(_e6820, _e6832.xy, _e6832.zw);
                                                        let _e6907 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6902.x, _e6902.y, _e6788.z).xy, _e6788.z);
                                                        phi_25439_ = _e6907;
                                                        break;
                                                    }
                                                    let _e6909 = ((_e6820 / _e6823) + vec2<f32>(0.5f, 0.5f));
                                                    let _e6910 = floor(_e6909);
                                                    let _e6911 = (_e6909 - _e6910);
                                                    let _e6913 = (_e6898 == 1i);
                                                    if _e6913 {
                                                        let _e6914 = (_e6911 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e6914);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e6914);
                                                        let _e6920 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e6911) / _e6920) - vec2<f32>(1f, 1f));
                                                        let _e6924 = local_3[1i];
                                                        local_4[1i] = ((_e6911 / _e6924) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e6928 = (_e6911 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e6928);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e6928);
                                                        let _e6936 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e6911 * 2f)) / _e6936) - vec2<f32>(2f, 2f));
                                                        let _e6941 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e6911) / _e6941);
                                                        let _e6944 = local_3[2i];
                                                        local_4[2i] = ((_e6911 / _e6944) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e6949 = select(3i, 2i, _e6913);
                                                    phi_25432_ = 0f;
                                                    phi_25429_ = 0i;
                                                    loop {
                                                        let _e6951 = phi_25432_;
                                                        let _e6953 = phi_25429_;
                                                        local_66 = _e6951;
                                                        if (_e6953 < _e6949) {
                                                            phi_25438_ = _e6951;
                                                            phi_25435_ = 0i;
                                                            loop {
                                                                let _e6956 = phi_25438_;
                                                                let _e6958 = phi_25435_;
                                                                local_80 = _e6956;
                                                                if (_e6958 < _e6949) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e6962 = local_4[_e6958][0u];
                                                                    let _e6965 = local_4[_e6953][1u];
                                                                    let _e6971 = clamp((_e6823 * ((_e6910 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6962, _e6965))), _e6832.xy, _e6832.zw);
                                                                    let _e6974 = local_3[_e6958][0u];
                                                                    let _e6977 = local_3[_e6953][1u];
                                                                    let _e6983 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6971.x, _e6971.y, _e6788.z).xy, _e6788.z);
                                                                    phi_25438_ = (_e6956 + ((_e6974 * _e6977) * _e6983));
                                                                    phi_25435_ = (_e6958 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9052 = local_80;
                                                            phi_25432_ = _e9052;
                                                            phi_25429_ = (_e6953 + 1i);
                                                        }
                                                    }
                                                    let _e6989 = local_66;
                                                    phi_25439_ = (_e6989 * select(0.0069444445f, 0.0625f, _e6913));
                                                    break;
                                                }
                                            }
                                            let _e6992 = phi_25439_;
                                            phi_25443_ = _e6992;
                                            break;
                                        }
                                    }
                                    let _e6994 = phi_25443_;
                                    phi_25445_ = _e6994;
                                    break;
                                }
                                let _e6995 = (_e6710 - _e6750);
                                let _e6998 = global.member_21[3u];
                                if (_e6995 >= u32(_e6998)) {
                                    phi_25445_ = 1f;
                                    break;
                                }
                                let _e7003 = global.member_27[_e6995];
                                let _e7006 = global.member_28[_e6995];
                                let _e7008 = _e7003.xyz;
                                let _e7011 = (_e7003.w * length((_e1274 - _e7008)));
                                let _e7014 = global.member_25[0u];
                                let _e7020 = global.member_25[1u];
                                let _e7024 = (((_e1274 + (_e1281 * (_e7011 * _e7014))) + (_e6724 * (_e7011 * _e7020))) - _e7008);
                                let _e7025 = abs(_e7024);
                                let _e7028 = (_e7025.x >= _e7025.y);
                                phi_18134_ = _e7028;
                                if _e7028 {
                                    phi_18134_ = (_e7025.x >= _e7025.z);
                                }
                                let _e7032 = phi_18134_;
                                if _e7032 {
                                    phi_25411_ = select(1i, 0i, (_e7024.x > 0f));
                                    phi_25409_ = _e7025.x;
                                } else {
                                    let _e7037 = (_e7025.y >= _e7025.z);
                                    if _e7037 {
                                        phi_25412_ = select(3i, 2i, (_e7024.y > 0f));
                                    } else {
                                        phi_25412_ = select(5i, 4i, (_e7024.z > 0f));
                                    }
                                    let _e7045 = phi_25412_;
                                    phi_25411_ = _e7045;
                                    phi_25409_ = select(_e7025.z, _e7025.y, _e7037);
                                }
                                let _e7048 = phi_25411_;
                                let _e7050 = phi_25409_;
                                if (_e7050 <= 0f) {
                                    phi_25445_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e7053 = local_5[_e7048];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e7056 = local_6[_e7048];
                                let _e7061 = global.member_24[2u];
                                let _e7064 = (vec2<f32>(dot(_e7024, _e7053), dot(_e7024, _e7056)) / vec2((_e7050 * _e7061)));
                                let _e7068 = (_e7006.z + (_e7006.w / _e7050));
                                if (_e7068 > 1f) {
                                    phi_25445_ = 1f;
                                    break;
                                }
                                let _e7083 = global.member_24;
                                let _e7084 = _e7083.xy;
                                let _e7086 = (_e7006.xy + (vec2<f32>(f32((_e7048 - (i32(floor((f32(_e7048) / f32(3i)))) * 3i))), f32((_e7048 / 3i))) * _e7084));
                                let _e7096 = global.member_25[3u];
                                let _e7098 = (_e7086 + (vec2<f32>((0.5f + (0.5f * _e7064.x)), (0.5f - (0.5f * _e7064.y))) * _e7084));
                                let _e7100 = global.member_22;
                                let _e7101 = _e7100.xy;
                                let _e7102 = (_e7101 * 0.5f);
                                let _e7103 = (_e7086 + _e7102);
                                let _e7105 = ((_e7086 + _e7084) - _e7102);
                                let _e7110 = vec4<f32>(_e7103.x, _e7103.y, _e7105.x, _e7105.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7114 = global.member_25[2u];
                                        let _e7115 = i32(_e7114);
                                        if (_e7115 > 0i) {
                                            let _e7122 = (fract((52.982918f * fract(dot(_e6641, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_25428_ = vec2<f32>(cos(_e7122), sin(_e7122));
                                            phi_25426_ = 0f;
                                            phi_25425_ = 0f;
                                            phi_25424_ = 0i;
                                            loop {
                                                let _e7129 = phi_25428_;
                                                let _e7131 = phi_25426_;
                                                let _e7133 = phi_25425_;
                                                let _e7135 = phi_25424_;
                                                local_67 = _e7133;
                                                local_68 = _e7131;
                                                if (_e7135 < _e7115) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7139 = ((f32(_e7135) + 0.5f) * (1f / f32(_e7115)));
                                                    let _e7143 = (1f - (0.5f * _e7139));
                                                    let _e7148 = clamp((_e7098 + ((_e7129 * sqrt(_e7139)) * (_e7101 * _e7096))), _e7110.xy, _e7110.zw);
                                                    let _e7153 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7148.x, _e7148.y, _e7068).xy, _e7068);
                                                    phi_25428_ = vec2<f32>(((_e7129.x * -0.7373688f) - (_e7129.y * 0.6754903f)), ((_e7129.x * 0.6754903f) + (_e7129.y * -0.7373688f)));
                                                    phi_25426_ = (_e7131 + _e7143);
                                                    phi_25425_ = (_e7133 + (_e7143 * _e7153));
                                                    phi_25424_ = (_e7135 + 1i);
                                                }
                                            }
                                            let _e7168 = local_67;
                                            let _e7170 = local_68;
                                            phi_25427_ = (_e7168 / _e7170);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7175 = global.member_22[2u];
                                                let _e7176 = i32(_e7175);
                                                if (_e7176 <= 0i) {
                                                    let _e7180 = clamp(_e7098, _e7110.xy, _e7110.zw);
                                                    let _e7185 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7180.x, _e7180.y, _e7068).xy, _e7068);
                                                    phi_25423_ = _e7185;
                                                    break;
                                                }
                                                let _e7187 = ((_e7098 / _e7101) + vec2<f32>(0.5f, 0.5f));
                                                let _e7188 = floor(_e7187);
                                                let _e7189 = (_e7187 - _e7188);
                                                let _e7191 = (_e7176 == 1i);
                                                if _e7191 {
                                                    let _e7192 = (_e7189 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e7192);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e7192);
                                                    let _e7198 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e7189) / _e7198) - vec2<f32>(1f, 1f));
                                                    let _e7202 = local_1[1i];
                                                    local_2[1i] = ((_e7189 / _e7202) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e7206 = (_e7189 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e7206);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e7206);
                                                    let _e7214 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e7189 * 2f)) / _e7214) - vec2<f32>(2f, 2f));
                                                    let _e7219 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e7189) / _e7219);
                                                    let _e7222 = local_1[2i];
                                                    local_2[2i] = ((_e7189 / _e7222) + vec2<f32>(2f, 2f));
                                                }
                                                let _e7227 = select(3i, 2i, _e7191);
                                                phi_25416_ = 0f;
                                                phi_25413_ = 0i;
                                                loop {
                                                    let _e7229 = phi_25416_;
                                                    let _e7231 = phi_25413_;
                                                    local_69 = _e7229;
                                                    if (_e7231 < _e7227) {
                                                        phi_25422_ = _e7229;
                                                        phi_25419_ = 0i;
                                                        loop {
                                                            let _e7234 = phi_25422_;
                                                            let _e7236 = phi_25419_;
                                                            local_81 = _e7234;
                                                            if (_e7236 < _e7227) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e7240 = local_2[_e7236][0u];
                                                                let _e7243 = local_2[_e7231][1u];
                                                                let _e7249 = clamp((_e7101 * ((_e7188 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7240, _e7243))), _e7110.xy, _e7110.zw);
                                                                let _e7252 = local_1[_e7236][0u];
                                                                let _e7255 = local_1[_e7231][1u];
                                                                let _e7261 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7249.x, _e7249.y, _e7068).xy, _e7068);
                                                                phi_25422_ = (_e7234 + ((_e7252 * _e7255) * _e7261));
                                                                phi_25419_ = (_e7236 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9071 = local_81;
                                                        phi_25416_ = _e9071;
                                                        phi_25413_ = (_e7231 + 1i);
                                                    }
                                                }
                                                let _e7267 = local_69;
                                                phi_25423_ = (_e7267 * select(0.0069444445f, 0.0625f, _e7191));
                                                break;
                                            }
                                        }
                                        let _e7270 = phi_25423_;
                                        phi_25427_ = _e7270;
                                        break;
                                    }
                                }
                                let _e7272 = phi_25427_;
                                phi_25445_ = _e7272;
                                break;
                            }
                        }
                        let _e7274 = phi_25445_;
                        phi_25562_ = (_e6745 * _e7274);
                    }
                    let _e7277 = phi_25562_;
                    let _e7279 = normalize((_e6724 + _e1276));
                    let _e7281 = clamp(dot(_e1266, _e6724), 0f, 1f);
                    let _e7283 = clamp(dot(_e1266, _e7279), 0f, 1f);
                    let _e7289 = (_e4187 + (_e4224 * pow((1f - clamp(dot(_e1276, _e7279), 0f, 1f)), 5f)));
                    let _e7292 = (((_e7283 * _e7283) * _e4229) + 1f);
                    local_79 = (_e6692 + (((((vec3<f32>(1f, 1f, 1f) - _e7289) * _e4185) + ((_e7289 * ((_e4227 / ((3.1415927f * _e7292) * _e7292)) * (0.5f / max(((_e7281 * _e4239) + (_e4219 * sqrt((((_e7281 * _e7281) * _e4236) + _e4227)))), 0.00001f)))) * 3.1415927f)) * _e7281) * _e7277));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9038 = local_79;
                    phi_25564_ = _e9038;
                    phi_25408_ = (_e6694 + bitcast<u32>(1i));
                }
            }
            let _e9082 = local_82;
            phi_25643_ = _e9082;
        }
        let _e7317 = phi_25643_;
        phi_25639_ = _e7317;
    }
    let _e7319 = phi_25639_;
    let _e7322 = global_9.member_1[1u];
    let _e7326 = global_9.member_5;
    let _e7328 = textureSample(global_30, global_6, _e297);
    let _e7331 = global_28;
    let _e7337 = -(length(_e1275));
    let _e7340 = global.member_7[3u];
    let _e7346 = global.member_9[3u];
    phi_25729_ = (1f - exp((_e7337 * _e7340)));
    if (_e7346 != 0f) {
        let _e7350 = (_e7346 * (_e1274 - _e1273).y);
        if (abs(_e7350) < 0.0001f) {
            phi_25726_ = (1f - (0.5f * _e7350));
        } else {
            phi_25726_ = ((1f - exp(min(-(_e7350), 60f))) / _e7350);
        }
        let _e7361 = phi_25726_;
        let _e7365 = global.member_6[1u];
        let _e7368 = global.member_6[3u];
        phi_25729_ = (1f - exp(((_e7337 * (_e7340 * exp(min((-(_e7346) * (_e7365 - _e7368)), 30f)))) * _e7361)));
    }
    let _e7379 = phi_25729_;
    let _e7381 = global.member_7;
    let _e7387 = global.member_34[2u];
    phi_25780_ = mix((mix(_e7319, _e1916, vec3(_e7322)) + ((_e7326.xyz * _e7328.xyz) * (vec3<f32>(1f, 1f, 1f) + _e7331.yzw))), _e7381.xyz, vec3(_e7379));
    if (_e7387 > 0.5f) {
        let _e7391 = global.member_29[0u];
        if (_e7391 > 0.5f) {
            let _e7394 = global.member_29;
            let _e7401 = ((_e7394.z * _e1266.x) - (_e7394.w * _e1266.z));
            let _e7405 = ((_e7394.w * _e1266.x) + (_e7394.z * _e1266.z));
            let _e7409 = (1.092548f * _e7401);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1266.y), (0.488603f * _e7405), (0.488603f * _e7401), (_e7409 * _e1266.y), ((1.092548f * _e1266.y) * _e7405), (0.315392f * (((3f * _e7405) * _e7405) - 1f)), (_e7409 * _e7405), (0.546274f * ((_e7401 * _e7401) - (_e1266.y * _e1266.y))));
            phi_25739_ = vec3<f32>(0f, 0f, 0f);
            phi_25738_ = 0i;
            loop {
                let _e7424 = phi_25739_;
                let _e7426 = phi_25738_;
                local_70 = _e7424;
                if (_e7426 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e7430 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e7426, 0i)), 0i);
                    let _e7433 = local[_e7426];
                    phi_25739_ = (_e7424 + (_e7430.xyz * _e7433));
                    phi_25738_ = (_e7426 + 1i);
                }
            }
            let _e7438 = local_70;
            let _e7442 = global.member_29[1u];
            phi_25740_ = (max(_e7438, vec3<f32>(0f, 0f, 0f)) * _e7442);
        } else {
            let _e7445 = global.member_9;
            let _e7448 = global.member_8;
            let _e7457 = global.member_8[3u];
            phi_25740_ = (mix(_e7445.xyz, _e7448.xyz, vec3(((_e1266.y * 0.5f) + 0.5f))) * _e7457);
        }
        let _e7460 = phi_25740_;
        let _e7463 = global.member_34[1u];
        phi_25745_ = _e7460;
        if (_e7463 > 0.5f) {
            let _e7468 = global.member_34[0u];
            phi_25744_ = _e7460;
            phi_25743_ = 0i;
            loop {
                let _e7471 = phi_25744_;
                let _e7473 = phi_25743_;
                local_83 = _e7471;
                if (_e7473 < i32(_e7463)) {
                    let _e7476 = (8i * (i32(_e7468) + _e7473));
                    let _e7480 = global_4.member[(_e7476 + 3i)];
                    let _e7481 = bitcast<vec4<f32>>(_e7480);
                    let _e7484 = global_4.member[_e7476];
                    let _e7485 = bitcast<vec4<f32>>(_e7484);
                    let _e7489 = global_4.member[(_e7476 + 1i)];
                    let _e7490 = bitcast<vec4<f32>>(_e7489);
                    let _e7494 = global_4.member[(_e7476 + 2i)];
                    let _e7495 = bitcast<vec4<f32>>(_e7494);
                    let _e7496 = _e7485.xyz;
                    let _e7500 = _e7490.xyz;
                    let _e7504 = _e7495.xyz;
                    let _e7508 = vec3<f32>((dot(_e7496, _e1274) + _e7485.w), (dot(_e7500, _e1274) + _e7490.w), (dot(_e7504, _e1274) + _e7495.w));
                    let _e7509 = _e7481.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7513 = (_e7509 - abs(_e7508));
                            let _e7518 = min(_e7513.x, min(_e7513.y, _e7513.z));
                            if (_e7518 <= 0f) {
                                phi_25783_ = 0f;
                                break;
                            }
                            if (_e7481.w <= 0f) {
                                phi_25783_ = 1f;
                                break;
                            }
                            let _e7522 = min((_e7518 / _e7481.w), 1f);
                            phi_25783_ = ((_e7522 * _e7522) * (3f - (2f * _e7522)));
                            break;
                        }
                    }
                    let _e7528 = phi_25783_;
                    if (_e7528 <= 0f) {
                        phi_25981_ = _e7471;
                        continue;
                    }
                    let _e7533 = global_4.member[(_e7476 + 4i)];
                    let _e7535 = bitcast<vec4<f32>>(_e7533).xyz;
                    let _e7539 = global_4.member[(_e7476 + 5i)];
                    let _e7540 = bitcast<vec4<f32>>(_e7539);
                    let _e7545 = global_4.member[(_e7476 + 6i)][0u];
                    let _e7546 = bitcast<i32>(_e7545);
                    let _e7547 = dot(_e7496, _e1266);
                    let _e7548 = dot(_e7500, _e1266);
                    let _e7549 = dot(_e7504, _e1266);
                    let _e7550 = vec3<f32>(_e7547, _e7548, _e7549);
                    let _e7556 = ((_e1274 + (_e1266 * _e7540.x)) + (_e1276 * _e7540.y));
                    let _e7571 = clamp(((((vec3<f32>((dot(_e7496, _e7556) + _e7485.w), (dot(_e7500, _e7556) + _e7490.w), (dot(_e7504, _e7556) + _e7495.w)) + _e7509) / max((_e7509 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e7535) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e7535 - vec3<f32>(1f, 1f, 1f)));
                    let _e7572 = vec3<i32>(_e7535);
                    let _e7576 = min(vec3<i32>(_e7571), max((_e7572 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7578 = (_e7571 - vec3<f32>(_e7576));
                    let _e7579 = (0.488603f * _e7548);
                    let _e7580 = (0.488603f * _e7549);
                    let _e7581 = (0.488603f * _e7547);
                    let _e7582 = (1.092548f * _e7547);
                    let _e7583 = (_e7582 * _e7548);
                    let _e7585 = ((1.092548f * _e7548) * _e7549);
                    let _e7589 = (0.315392f * (((3f * _e7549) * _e7549) - 1f));
                    let _e7590 = (_e7582 * _e7549);
                    let _e7594 = (0.546274f * ((_e7547 * _e7547) - (_e7548 * _e7548)));
                    let _e7595 = (_e7572 - vec3<i32>(1i, 1i, 1i));
                    let _e7596 = min(_e7576, _e7595);
                    let _e7607 = (_e7546 + ((_e7596.x + (_e7572.x * (_e7596.y + (_e7572.y * _e7596.z)))) * 4i));
                    let _e7608 = (vec3<f32>(1f, 1f, 1f) - _e7578);
                    let _e7615 = ((((((vec3<f32>(_e7596) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7535) * _e7509) * 2f) - _e7509) - _e7508);
                    let _e7621 = (dot((_e7615 * inverseSqrt(max(dot(_e7615, _e7615), 0.0000000001f))), _e7550) + 1f);
                    let _e7624 = (_e7608.x * _e7608.y);
                    let _e7631 = (_e7607 + 3i);
                    let _e7635 = global_4.member[_e7631][1u];
                    let _e7640 = (((_e7624 * _e7608.z) * ((0.25f * (_e7621 * _e7621)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7635).y > 0.5f)));
                    let _e7643 = global_4.member[_e7607];
                    let _e7647 = global_4.member[(_e7607 + 1i)];
                    let _e7651 = global_4.member[(_e7607 + 2i)];
                    let _e7654 = global_4.member[_e7631];
                    let _e7656 = unpack2x16float(_e7643.x);
                    let _e7658 = unpack2x16float(_e7643.y);
                    let _e7660 = unpack2x16float(_e7643.z);
                    let _e7662 = unpack2x16float(_e7643.w);
                    let _e7664 = unpack2x16float(_e7647.x);
                    let _e7666 = unpack2x16float(_e7647.y);
                    let _e7668 = unpack2x16float(_e7647.z);
                    let _e7670 = unpack2x16float(_e7647.w);
                    let _e7672 = unpack2x16float(_e7651.x);
                    let _e7674 = unpack2x16float(_e7651.y);
                    let _e7676 = unpack2x16float(_e7651.z);
                    let _e7678 = unpack2x16float(_e7651.w);
                    let _e7680 = unpack2x16float(_e7654.x);
                    let _e7736 = ((((((((((vec3<f32>(_e7656.x, _e7656.y, _e7658.x) * 0.282095f) + (vec3<f32>(_e7658.y, _e7660.x, _e7660.y) * _e7579)) + (vec3<f32>(_e7662.x, _e7662.y, _e7664.x) * _e7580)) + (vec3<f32>(_e7664.y, _e7666.x, _e7666.y) * _e7581)) + (vec3<f32>(_e7668.x, _e7668.y, _e7670.x) * _e7583)) + (vec3<f32>(_e7670.y, _e7672.x, _e7672.y) * _e7585)) + (vec3<f32>(_e7674.x, _e7674.y, _e7676.x) * _e7589)) + (vec3<f32>(_e7676.y, _e7678.x, _e7678.y) * _e7590)) + (vec3<f32>(_e7680.x, _e7680.y, unpack2x16float(_e7654.y).x) * _e7594)) * _e7640);
                    let _e7742 = min((_e7576 + vec3<i32>(1i, 0i, 0i)), _e7595);
                    let _e7751 = (_e7546 + ((_e7742.x + (_e7572.x * (_e7742.y + (_e7572.y * _e7742.z)))) * 4i));
                    let _e7758 = ((((((vec3<f32>(_e7742) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7535) * _e7509) * 2f) - _e7509) - _e7508);
                    let _e7764 = (dot((_e7758 * inverseSqrt(max(dot(_e7758, _e7758), 0.0000000001f))), _e7550) + 1f);
                    let _e7766 = (_e7578.x * _e7608.y);
                    let _e7772 = (_e7751 + 3i);
                    let _e7776 = global_4.member[_e7772][1u];
                    let _e7781 = (((_e7766 * _e7608.z) * ((0.25f * (_e7764 * _e7764)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7776).y > 0.5f)));
                    let _e7784 = global_4.member[_e7751];
                    let _e7788 = global_4.member[(_e7751 + 1i)];
                    let _e7792 = global_4.member[(_e7751 + 2i)];
                    let _e7795 = global_4.member[_e7772];
                    let _e7797 = unpack2x16float(_e7784.x);
                    let _e7799 = unpack2x16float(_e7784.y);
                    let _e7801 = unpack2x16float(_e7784.z);
                    let _e7803 = unpack2x16float(_e7784.w);
                    let _e7805 = unpack2x16float(_e7788.x);
                    let _e7807 = unpack2x16float(_e7788.y);
                    let _e7809 = unpack2x16float(_e7788.z);
                    let _e7811 = unpack2x16float(_e7788.w);
                    let _e7813 = unpack2x16float(_e7792.x);
                    let _e7815 = unpack2x16float(_e7792.y);
                    let _e7817 = unpack2x16float(_e7792.z);
                    let _e7819 = unpack2x16float(_e7792.w);
                    let _e7821 = unpack2x16float(_e7795.x);
                    let _e7877 = ((((((((((vec3<f32>(_e7797.x, _e7797.y, _e7799.x) * 0.282095f) + (vec3<f32>(_e7799.y, _e7801.x, _e7801.y) * _e7579)) + (vec3<f32>(_e7803.x, _e7803.y, _e7805.x) * _e7580)) + (vec3<f32>(_e7805.y, _e7807.x, _e7807.y) * _e7581)) + (vec3<f32>(_e7809.x, _e7809.y, _e7811.x) * _e7583)) + (vec3<f32>(_e7811.y, _e7813.x, _e7813.y) * _e7585)) + (vec3<f32>(_e7815.x, _e7815.y, _e7817.x) * _e7589)) + (vec3<f32>(_e7817.y, _e7819.x, _e7819.y) * _e7590)) + (vec3<f32>(_e7821.x, _e7821.y, unpack2x16float(_e7795.y).x) * _e7594)) * _e7781);
                    let _e7884 = min((_e7576 + vec3<i32>(0i, 1i, 0i)), _e7595);
                    let _e7893 = (_e7546 + ((_e7884.x + (_e7572.x * (_e7884.y + (_e7572.y * _e7884.z)))) * 4i));
                    let _e7900 = ((((((vec3<f32>(_e7884) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7535) * _e7509) * 2f) - _e7509) - _e7508);
                    let _e7906 = (dot((_e7900 * inverseSqrt(max(dot(_e7900, _e7900), 0.0000000001f))), _e7550) + 1f);
                    let _e7908 = (_e7608.x * _e7578.y);
                    let _e7914 = (_e7893 + 3i);
                    let _e7918 = global_4.member[_e7914][1u];
                    let _e7923 = (((_e7908 * _e7608.z) * ((0.25f * (_e7906 * _e7906)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7918).y > 0.5f)));
                    let _e7926 = global_4.member[_e7893];
                    let _e7930 = global_4.member[(_e7893 + 1i)];
                    let _e7934 = global_4.member[(_e7893 + 2i)];
                    let _e7937 = global_4.member[_e7914];
                    let _e7939 = unpack2x16float(_e7926.x);
                    let _e7941 = unpack2x16float(_e7926.y);
                    let _e7943 = unpack2x16float(_e7926.z);
                    let _e7945 = unpack2x16float(_e7926.w);
                    let _e7947 = unpack2x16float(_e7930.x);
                    let _e7949 = unpack2x16float(_e7930.y);
                    let _e7951 = unpack2x16float(_e7930.z);
                    let _e7953 = unpack2x16float(_e7930.w);
                    let _e7955 = unpack2x16float(_e7934.x);
                    let _e7957 = unpack2x16float(_e7934.y);
                    let _e7959 = unpack2x16float(_e7934.z);
                    let _e7961 = unpack2x16float(_e7934.w);
                    let _e7963 = unpack2x16float(_e7937.x);
                    let _e8019 = ((((((((((vec3<f32>(_e7939.x, _e7939.y, _e7941.x) * 0.282095f) + (vec3<f32>(_e7941.y, _e7943.x, _e7943.y) * _e7579)) + (vec3<f32>(_e7945.x, _e7945.y, _e7947.x) * _e7580)) + (vec3<f32>(_e7947.y, _e7949.x, _e7949.y) * _e7581)) + (vec3<f32>(_e7951.x, _e7951.y, _e7953.x) * _e7583)) + (vec3<f32>(_e7953.y, _e7955.x, _e7955.y) * _e7585)) + (vec3<f32>(_e7957.x, _e7957.y, _e7959.x) * _e7589)) + (vec3<f32>(_e7959.y, _e7961.x, _e7961.y) * _e7590)) + (vec3<f32>(_e7963.x, _e7963.y, unpack2x16float(_e7937.y).x) * _e7594)) * _e7923);
                    let _e8026 = min((_e7576 + vec3<i32>(1i, 1i, 0i)), _e7595);
                    let _e8035 = (_e7546 + ((_e8026.x + (_e7572.x * (_e8026.y + (_e7572.y * _e8026.z)))) * 4i));
                    let _e8042 = ((((((vec3<f32>(_e8026) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7535) * _e7509) * 2f) - _e7509) - _e7508);
                    let _e8048 = (dot((_e8042 * inverseSqrt(max(dot(_e8042, _e8042), 0.0000000001f))), _e7550) + 1f);
                    let _e8049 = (_e7578.x * _e7578.y);
                    let _e8055 = (_e8035 + 3i);
                    let _e8059 = global_4.member[_e8055][1u];
                    let _e8064 = (((_e8049 * _e7608.z) * ((0.25f * (_e8048 * _e8048)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8059).y > 0.5f)));
                    let _e8067 = global_4.member[_e8035];
                    let _e8071 = global_4.member[(_e8035 + 1i)];
                    let _e8075 = global_4.member[(_e8035 + 2i)];
                    let _e8078 = global_4.member[_e8055];
                    let _e8080 = unpack2x16float(_e8067.x);
                    let _e8082 = unpack2x16float(_e8067.y);
                    let _e8084 = unpack2x16float(_e8067.z);
                    let _e8086 = unpack2x16float(_e8067.w);
                    let _e8088 = unpack2x16float(_e8071.x);
                    let _e8090 = unpack2x16float(_e8071.y);
                    let _e8092 = unpack2x16float(_e8071.z);
                    let _e8094 = unpack2x16float(_e8071.w);
                    let _e8096 = unpack2x16float(_e8075.x);
                    let _e8098 = unpack2x16float(_e8075.y);
                    let _e8100 = unpack2x16float(_e8075.z);
                    let _e8102 = unpack2x16float(_e8075.w);
                    let _e8104 = unpack2x16float(_e8078.x);
                    let _e8160 = ((((((((((vec3<f32>(_e8080.x, _e8080.y, _e8082.x) * 0.282095f) + (vec3<f32>(_e8082.y, _e8084.x, _e8084.y) * _e7579)) + (vec3<f32>(_e8086.x, _e8086.y, _e8088.x) * _e7580)) + (vec3<f32>(_e8088.y, _e8090.x, _e8090.y) * _e7581)) + (vec3<f32>(_e8092.x, _e8092.y, _e8094.x) * _e7583)) + (vec3<f32>(_e8094.y, _e8096.x, _e8096.y) * _e7585)) + (vec3<f32>(_e8098.x, _e8098.y, _e8100.x) * _e7589)) + (vec3<f32>(_e8100.y, _e8102.x, _e8102.y) * _e7590)) + (vec3<f32>(_e8104.x, _e8104.y, unpack2x16float(_e8078.y).x) * _e7594)) * _e8064);
                    let _e8167 = min((_e7576 + vec3<i32>(0i, 0i, 1i)), _e7595);
                    let _e8176 = (_e7546 + ((_e8167.x + (_e7572.x * (_e8167.y + (_e7572.y * _e8167.z)))) * 4i));
                    let _e8183 = ((((((vec3<f32>(_e8167) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7535) * _e7509) * 2f) - _e7509) - _e7508);
                    let _e8189 = (dot((_e8183 * inverseSqrt(max(dot(_e8183, _e8183), 0.0000000001f))), _e7550) + 1f);
                    let _e8196 = (_e8176 + 3i);
                    let _e8200 = global_4.member[_e8196][1u];
                    let _e8205 = (((_e7624 * _e7578.z) * ((0.25f * (_e8189 * _e8189)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8200).y > 0.5f)));
                    let _e8208 = global_4.member[_e8176];
                    let _e8212 = global_4.member[(_e8176 + 1i)];
                    let _e8216 = global_4.member[(_e8176 + 2i)];
                    let _e8219 = global_4.member[_e8196];
                    let _e8221 = unpack2x16float(_e8208.x);
                    let _e8223 = unpack2x16float(_e8208.y);
                    let _e8225 = unpack2x16float(_e8208.z);
                    let _e8227 = unpack2x16float(_e8208.w);
                    let _e8229 = unpack2x16float(_e8212.x);
                    let _e8231 = unpack2x16float(_e8212.y);
                    let _e8233 = unpack2x16float(_e8212.z);
                    let _e8235 = unpack2x16float(_e8212.w);
                    let _e8237 = unpack2x16float(_e8216.x);
                    let _e8239 = unpack2x16float(_e8216.y);
                    let _e8241 = unpack2x16float(_e8216.z);
                    let _e8243 = unpack2x16float(_e8216.w);
                    let _e8245 = unpack2x16float(_e8219.x);
                    let _e8301 = ((((((((((vec3<f32>(_e8221.x, _e8221.y, _e8223.x) * 0.282095f) + (vec3<f32>(_e8223.y, _e8225.x, _e8225.y) * _e7579)) + (vec3<f32>(_e8227.x, _e8227.y, _e8229.x) * _e7580)) + (vec3<f32>(_e8229.y, _e8231.x, _e8231.y) * _e7581)) + (vec3<f32>(_e8233.x, _e8233.y, _e8235.x) * _e7583)) + (vec3<f32>(_e8235.y, _e8237.x, _e8237.y) * _e7585)) + (vec3<f32>(_e8239.x, _e8239.y, _e8241.x) * _e7589)) + (vec3<f32>(_e8241.y, _e8243.x, _e8243.y) * _e7590)) + (vec3<f32>(_e8245.x, _e8245.y, unpack2x16float(_e8219.y).x) * _e7594)) * _e8205);
                    let _e8308 = min((_e7576 + vec3<i32>(1i, 0i, 1i)), _e7595);
                    let _e8317 = (_e7546 + ((_e8308.x + (_e7572.x * (_e8308.y + (_e7572.y * _e8308.z)))) * 4i));
                    let _e8324 = ((((((vec3<f32>(_e8308) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7535) * _e7509) * 2f) - _e7509) - _e7508);
                    let _e8330 = (dot((_e8324 * inverseSqrt(max(dot(_e8324, _e8324), 0.0000000001f))), _e7550) + 1f);
                    let _e8336 = (_e8317 + 3i);
                    let _e8340 = global_4.member[_e8336][1u];
                    let _e8345 = (((_e7766 * _e7578.z) * ((0.25f * (_e8330 * _e8330)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8340).y > 0.5f)));
                    let _e8348 = global_4.member[_e8317];
                    let _e8352 = global_4.member[(_e8317 + 1i)];
                    let _e8356 = global_4.member[(_e8317 + 2i)];
                    let _e8359 = global_4.member[_e8336];
                    let _e8361 = unpack2x16float(_e8348.x);
                    let _e8363 = unpack2x16float(_e8348.y);
                    let _e8365 = unpack2x16float(_e8348.z);
                    let _e8367 = unpack2x16float(_e8348.w);
                    let _e8369 = unpack2x16float(_e8352.x);
                    let _e8371 = unpack2x16float(_e8352.y);
                    let _e8373 = unpack2x16float(_e8352.z);
                    let _e8375 = unpack2x16float(_e8352.w);
                    let _e8377 = unpack2x16float(_e8356.x);
                    let _e8379 = unpack2x16float(_e8356.y);
                    let _e8381 = unpack2x16float(_e8356.z);
                    let _e8383 = unpack2x16float(_e8356.w);
                    let _e8385 = unpack2x16float(_e8359.x);
                    let _e8441 = ((((((((((vec3<f32>(_e8361.x, _e8361.y, _e8363.x) * 0.282095f) + (vec3<f32>(_e8363.y, _e8365.x, _e8365.y) * _e7579)) + (vec3<f32>(_e8367.x, _e8367.y, _e8369.x) * _e7580)) + (vec3<f32>(_e8369.y, _e8371.x, _e8371.y) * _e7581)) + (vec3<f32>(_e8373.x, _e8373.y, _e8375.x) * _e7583)) + (vec3<f32>(_e8375.y, _e8377.x, _e8377.y) * _e7585)) + (vec3<f32>(_e8379.x, _e8379.y, _e8381.x) * _e7589)) + (vec3<f32>(_e8381.y, _e8383.x, _e8383.y) * _e7590)) + (vec3<f32>(_e8385.x, _e8385.y, unpack2x16float(_e8359.y).x) * _e7594)) * _e8345);
                    let _e8448 = min((_e7576 + vec3<i32>(0i, 1i, 1i)), _e7595);
                    let _e8457 = (_e7546 + ((_e8448.x + (_e7572.x * (_e8448.y + (_e7572.y * _e8448.z)))) * 4i));
                    let _e8464 = ((((((vec3<f32>(_e8448) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7535) * _e7509) * 2f) - _e7509) - _e7508);
                    let _e8470 = (dot((_e8464 * inverseSqrt(max(dot(_e8464, _e8464), 0.0000000001f))), _e7550) + 1f);
                    let _e8476 = (_e8457 + 3i);
                    let _e8480 = global_4.member[_e8476][1u];
                    let _e8485 = (((_e7908 * _e7578.z) * ((0.25f * (_e8470 * _e8470)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8480).y > 0.5f)));
                    let _e8488 = global_4.member[_e8457];
                    let _e8492 = global_4.member[(_e8457 + 1i)];
                    let _e8496 = global_4.member[(_e8457 + 2i)];
                    let _e8499 = global_4.member[_e8476];
                    let _e8501 = unpack2x16float(_e8488.x);
                    let _e8503 = unpack2x16float(_e8488.y);
                    let _e8505 = unpack2x16float(_e8488.z);
                    let _e8507 = unpack2x16float(_e8488.w);
                    let _e8509 = unpack2x16float(_e8492.x);
                    let _e8511 = unpack2x16float(_e8492.y);
                    let _e8513 = unpack2x16float(_e8492.z);
                    let _e8515 = unpack2x16float(_e8492.w);
                    let _e8517 = unpack2x16float(_e8496.x);
                    let _e8519 = unpack2x16float(_e8496.y);
                    let _e8521 = unpack2x16float(_e8496.z);
                    let _e8523 = unpack2x16float(_e8496.w);
                    let _e8525 = unpack2x16float(_e8499.x);
                    let _e8581 = ((((((((((vec3<f32>(_e8501.x, _e8501.y, _e8503.x) * 0.282095f) + (vec3<f32>(_e8503.y, _e8505.x, _e8505.y) * _e7579)) + (vec3<f32>(_e8507.x, _e8507.y, _e8509.x) * _e7580)) + (vec3<f32>(_e8509.y, _e8511.x, _e8511.y) * _e7581)) + (vec3<f32>(_e8513.x, _e8513.y, _e8515.x) * _e7583)) + (vec3<f32>(_e8515.y, _e8517.x, _e8517.y) * _e7585)) + (vec3<f32>(_e8519.x, _e8519.y, _e8521.x) * _e7589)) + (vec3<f32>(_e8521.y, _e8523.x, _e8523.y) * _e7590)) + (vec3<f32>(_e8525.x, _e8525.y, unpack2x16float(_e8499.y).x) * _e7594)) * _e8485);
                    let _e8588 = min((_e7576 + vec3<i32>(1i, 1i, 1i)), _e7595);
                    let _e8597 = (_e7546 + ((_e8588.x + (_e7572.x * (_e8588.y + (_e7572.y * _e8588.z)))) * 4i));
                    let _e8604 = ((((((vec3<f32>(_e8588) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7535) * _e7509) * 2f) - _e7509) - _e7508);
                    let _e8610 = (dot((_e8604 * inverseSqrt(max(dot(_e8604, _e8604), 0.0000000001f))), _e7550) + 1f);
                    let _e8616 = (_e8597 + 3i);
                    let _e8620 = global_4.member[_e8616][1u];
                    let _e8625 = (((_e8049 * _e7578.z) * ((0.25f * (_e8610 * _e8610)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8620).y > 0.5f)));
                    let _e8628 = global_4.member[_e8597];
                    let _e8632 = global_4.member[(_e8597 + 1i)];
                    let _e8636 = global_4.member[(_e8597 + 2i)];
                    let _e8639 = global_4.member[_e8616];
                    let _e8641 = unpack2x16float(_e8628.x);
                    let _e8643 = unpack2x16float(_e8628.y);
                    let _e8645 = unpack2x16float(_e8628.z);
                    let _e8647 = unpack2x16float(_e8628.w);
                    let _e8649 = unpack2x16float(_e8632.x);
                    let _e8651 = unpack2x16float(_e8632.y);
                    let _e8653 = unpack2x16float(_e8632.z);
                    let _e8655 = unpack2x16float(_e8632.w);
                    let _e8657 = unpack2x16float(_e8636.x);
                    let _e8659 = unpack2x16float(_e8636.y);
                    let _e8661 = unpack2x16float(_e8636.z);
                    let _e8663 = unpack2x16float(_e8636.w);
                    let _e8665 = unpack2x16float(_e8639.x);
                    let _e8721 = ((((((((((vec3<f32>(_e8641.x, _e8641.y, _e8643.x) * 0.282095f) + (vec3<f32>(_e8643.y, _e8645.x, _e8645.y) * _e7579)) + (vec3<f32>(_e8647.x, _e8647.y, _e8649.x) * _e7580)) + (vec3<f32>(_e8649.y, _e8651.x, _e8651.y) * _e7581)) + (vec3<f32>(_e8653.x, _e8653.y, _e8655.x) * _e7583)) + (vec3<f32>(_e8655.y, _e8657.x, _e8657.y) * _e7585)) + (vec3<f32>(_e8659.x, _e8659.y, _e8661.x) * _e7589)) + (vec3<f32>(_e8661.y, _e8663.x, _e8663.y) * _e7590)) + (vec3<f32>(_e8665.x, _e8665.y, unpack2x16float(_e8639.y).x) * _e7594)) * _e8625);
                    let _e8726 = (((((((vec4<f32>(_e7736.x, _e7736.y, _e7736.z, _e7640) + vec4<f32>(_e7877.x, _e7877.y, _e7877.z, _e7781)) + vec4<f32>(_e8019.x, _e8019.y, _e8019.z, _e7923)) + vec4<f32>(_e8160.x, _e8160.y, _e8160.z, _e8064)) + vec4<f32>(_e8301.x, _e8301.y, _e8301.z, _e8205)) + vec4<f32>(_e8441.x, _e8441.y, _e8441.z, _e8345)) + vec4<f32>(_e8581.x, _e8581.y, _e8581.z, _e8485)) + vec4<f32>(_e8721.x, _e8721.y, _e8721.z, _e8625));
                    phi_25982_ = _e7471;
                    if (_e8726.w > 0.00001f) {
                        phi_25982_ = mix(_e7471, ((max(_e8726.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8726.w)) * _e7540.z), vec3(_e7528));
                    }
                    let _e8738 = phi_25982_;
                    phi_25981_ = _e8738;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8740 = phi_25981_;
                    phi_25744_ = _e8740;
                    phi_25743_ = (_e7473 + 1i);
                }
            }
            let _e9097 = local_83;
            phi_25745_ = _e9097;
        }
        let _e8743 = phi_25745_;
        phi_25780_ = (_e8743 * _e2010);
    }
    let _e8746 = phi_25780_;
    let _e8749 = global.member_33[3u];
    phi_25781_ = _e8746;
    if (_e8749 > 0.5f) {
        phi_25781_ = (_e8746 / (vec3<f32>(1f, 1f, 1f) + _e8746));
    }
    let _e8754 = phi_25781_;
    global_31 = vec4<f32>(_e8754.x, _e8754.y, _e8754.z, ((_e465 * _e468) * _e455.w));
    let _e8759 = global_33;
    let _e8760 = global_34;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8760.w <= 0f) {
                phi_25782_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_25782_ = (((_e8760.xy / vec2(_e8760.w)) - (_e8759.xy / vec2(_e8759.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8774 = phi_25782_;
    global_32 = _e8774;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @builtin(front_facing) param_10: bool, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_10 = param_1;
    global_11 = param_2;
    global_12 = param_3;
    global_13 = param_4;
    global_14 = param_5;
    global_15 = param_6;
    global_18 = param_7;
    global_24 = param_8;
    global_26 = param_9;
    global_27 = param_10;
    global_28 = param_11;
    global_33 = param_12;
    global_34 = param_13;
    function_();
    let _e30 = global_31;
    let _e31 = global_32;
    return FragmentOutput(_e30, _e31);
}

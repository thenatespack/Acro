// Generated from mesh_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 63627ec04ebdc516
// glsl-fnv1a64: 5c6be677d8a5c6fa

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
    var phi_23939_: vec2<f32>;
    var phi_23940_: vec2<f32>;
    var phi_23941_: vec2<f32>;
    var phi_23942_: vec2<f32>;
    var phi_23943_: vec2<f32>;
    var phi_23944_: vec2<f32>;
    var phi_23945_: vec2<f32>;
    var phi_23946_: vec2<f32>;
    var phi_23947_: vec2<f32>;
    var phi_23948_: vec4<f32>;
    var phi_23949_: vec4<f32>;
    var phi_23950_: vec4<f32>;
    var phi_24121_: vec4<f32>;
    var phi_24099_: vec2<f32>;
    var phi_24072_: vec4<f32>;
    var phi_24052_: vec2<f32>;
    var phi_24027_: vec4<f32>;
    var phi_24008_: vec2<f32>;
    var phi_23989_: vec3<f32>;
    var phi_23969_: vec3<f32>;
    var phi_23951_: vec4<f32>;
    var phi_23954_: vec3<f32>;
    var phi_23952_: f32;
    var local_28: vec3<f32>;
    var phi_24838_: vec2<f32>;
    var phi_24773_: f32;
    var phi_24264_: vec3<f32>;
    var phi_23957_: vec3<f32>;
    var phi_23984_: vec3<f32>;
    var phi_24665_: vec4<f32>;
    var phi_23966_: vec3<f32>;
    var phi_23958_: vec3<f32>;
    var phi_24039_: vec2<f32>;
    var phi_24040_: vec3<f32>;
    var phi_24090_: vec3<f32>;
    var phi_24083_: vec2<f32>;
    var phi_24084_: vec3<f32>;
    var phi_24139_: vec3<f32>;
    var phi_24132_: vec2<f32>;
    var phi_24133_: vec3<f32>;
    var phi_24140_: vec3<f32>;
    var phi_23960_: vec2<f32>;
    var phi_23961_: vec3<f32>;
    var phi_24146_: vec3<f32>;
    var phi_24145_: vec3<f32>;
    var phi_24144_: vec3<f32>;
    var phi_24141_: f32;
    var phi_4567_: bool;
    var phi_24915_: vec3<f32>;
    var phi_24147_: i32;
    var phi_7222_: bool;
    var local_29: i32;
    var local_30: i32;
    var phi_24149_: f32;
    var local_31: i32;
    var local_32: i32;
    var phi_7412_: bool;
    var phi_7419_: bool;
    var phi_7426_: bool;
    var local_33: i32;
    var local_34: i32;
    var local_35: i32;
    var local_36: f32;
    var phi_24166_: vec2<f32>;
    var phi_24164_: f32;
    var phi_24163_: f32;
    var phi_24162_: i32;
    var local_37: f32;
    var local_38: f32;
    var phi_24154_: f32;
    var phi_24151_: i32;
    var phi_24160_: f32;
    var phi_24157_: i32;
    var local_39: f32;
    var phi_24161_: f32;
    var phi_24165_: f32;
    var phi_24167_: f32;
    var local_40: i32;
    var local_41: i32;
    var local_42: i32;
    var local_43: bool;
    var phi_24178_: f32;
    var phi_7891_: bool;
    var phi_7898_: bool;
    var phi_7905_: bool;
    var local_44: f32;
    var phi_24196_: vec2<f32>;
    var phi_24194_: f32;
    var phi_24193_: f32;
    var phi_24192_: i32;
    var local_45: f32;
    var local_46: f32;
    var phi_24184_: f32;
    var phi_24181_: i32;
    var phi_24190_: f32;
    var phi_24187_: i32;
    var local_47: f32;
    var phi_24191_: f32;
    var phi_24195_: f32;
    var phi_24197_: f32;
    var phi_24223_: f32;
    var phi_24220_: vec3<f32>;
    var phi_24222_: f32;
    var phi_24219_: vec3<f32>;
    var phi_24225_: vec3<f32>;
    var phi_24224_: f32;
    var phi_24968_: f32;
    var phi_24896_: vec3<f32>;
    var phi_24523_: vec4<f32>;
    var phi_24609_: vec4<f32>;
    var phi_24610_: vec4<f32>;
    var phi_24611_: vec4<f32>;
    var phi_24612_: f32;
    var phi_24637_: vec4<f32>;
    var phi_24649_: vec4<f32>;
    var phi_24650_: vec4<f32>;
    var phi_24651_: vec4<f32>;
    var phi_24710_: f32;
    var phi_25070_: f32;
    var phi_25627_: vec3<f32>;
    var phi_25626_: i32;
    var local_48: vec3<f32>;
    var phi_25628_: vec3<f32>;
    var phi_25638_: vec3<f32>;
    var phi_25637_: i32;
    var local_49: vec3<f32>;
    var phi_25639_: vec3<f32>;
    var phi_25645_: vec3<f32>;
    var phi_25644_: i32;
    var phi_26106_: f32;
    var phi_26144_: vec3<f32>;
    var phi_26143_: vec3<f32>;
    var local_50: vec3<f32>;
    var phi_25655_: vec3<f32>;
    var phi_25656_: vec3<f32>;
    var phi_25652_: u32;
    var phi_11724_: bool;
    var phi_11731_: bool;
    var phi_11738_: bool;
    var phi_11745_: bool;
    var phi_25999_: vec2<f32>;
    var phi_25997_: f32;
    var phi_25996_: f32;
    var phi_25995_: i32;
    var local_51: f32;
    var local_52: f32;
    var phi_25987_: f32;
    var phi_25984_: i32;
    var phi_25993_: f32;
    var phi_25990_: i32;
    var local_53: f32;
    var phi_25994_: f32;
    var phi_25998_: f32;
    var phi_11817_: bool;
    var phi_25967_: i32;
    var phi_25966_: i32;
    var phi_25964_: f32;
    var phi_25983_: vec2<f32>;
    var phi_25981_: f32;
    var phi_25980_: f32;
    var phi_25979_: i32;
    var local_54: f32;
    var local_55: f32;
    var phi_25971_: f32;
    var phi_25968_: i32;
    var phi_25977_: f32;
    var phi_25974_: i32;
    var local_56: f32;
    var phi_25978_: f32;
    var phi_25982_: f32;
    var phi_26000_: f32;
    var phi_26063_: vec3<f32>;
    var phi_25654_: vec3<f32>;
    var phi_24740_: vec4<f32>;
    var phi_24754_: vec4<f32>;
    var phi_24755_: vec4<f32>;
    var phi_24756_: vec4<f32>;
    var phi_24905_: f32;
    var phi_24887_: f32;
    var phi_24953_: vec3<f32>;
    var phi_24952_: vec3<f32>;
    var phi_24957_: f32;
    var phi_24956_: f32;
    var phi_25084_: vec3<f32>;
    var phi_24988_: vec3<f32>;
    var phi_24987_: i32;
    var local_57: vec3<f32>;
    var phi_24991_: i32;
    var phi_24992_: i32;
    var phi_24998_: i32;
    var phi_24999_: i32;
    var phi_25042_: vec3<f32>;
    var phi_25030_: vec2<f32>;
    var phi_25006_: vec3<f32>;
    var phi_5116_: bool;
    var phi_25026_: f32;
    var phi_25025_: vec3<f32>;
    var phi_25024_: i32;
    var local_58: vec3<f32>;
    var local_59: f32;
    var phi_25027_: vec3<f32>;
    var phi_25051_: vec3<f32>;
    var phi_25091_: vec3<f32>;
    var phi_25090_: i32;
    var phi_25621_: f32;
    var phi_26114_: vec3<f32>;
    var phi_26113_: vec3<f32>;
    var phi_25092_: vec3<f32>;
    var phi_25115_: i32;
    var phi_25116_: i32;
    var phi_25122_: i32;
    var phi_25123_: i32;
    var phi_25129_: vec3<f32>;
    var phi_25211_: vec3<f32>;
    var phi_25145_: f32;
    var phi_25144_: i32;
    var phi_25146_: f32;
    var phi_25147_: vec3<f32>;
    var phi_25148_: vec3<f32>;
    var phi_25149_: i32;
    var phi_25150_: i32;
    var phi_25156_: vec2<u32>;
    var phi_25158_: vec2<u32>;
    var phi_25161_: vec2<u32>;
    var phi_25162_: vec2<u32>;
    var phi_25163_: i32;
    var phi_25164_: i32;
    var phi_25170_: vec2<u32>;
    var phi_25172_: vec2<u32>;
    var phi_25175_: vec2<u32>;
    var phi_25176_: vec2<u32>;
    var phi_26128_: vec3<f32>;
    var phi_26127_: f32;
    var local_60: f32;
    var local_61: vec3<f32>;
    var phi_5234_: bool;
    var phi_25286_: f32;
    var phi_25285_: vec3<f32>;
    var phi_25284_: i32;
    var local_62: vec3<f32>;
    var local_63: f32;
    var phi_25287_: vec3<f32>;
    var phi_25321_: vec3<f32>;
    var phi_25320_: vec3<f32>;
    var phi_25579_: vec3<f32>;
    var phi_25578_: vec3<f32>;
    var phi_25422_: u32;
    var phi_18054_: bool;
    var phi_18061_: bool;
    var phi_18068_: bool;
    var phi_18075_: bool;
    var phi_25458_: vec2<f32>;
    var phi_25456_: f32;
    var phi_25455_: f32;
    var phi_25454_: i32;
    var local_64: f32;
    var local_65: f32;
    var phi_25446_: f32;
    var phi_25443_: i32;
    var phi_25452_: f32;
    var phi_25449_: i32;
    var local_66: f32;
    var phi_25453_: f32;
    var phi_25457_: f32;
    var phi_18147_: bool;
    var phi_25426_: i32;
    var phi_25425_: i32;
    var phi_25423_: f32;
    var phi_25442_: vec2<f32>;
    var phi_25440_: f32;
    var phi_25439_: f32;
    var phi_25438_: i32;
    var local_67: f32;
    var local_68: f32;
    var phi_25430_: f32;
    var phi_25427_: i32;
    var phi_25436_: f32;
    var phi_25433_: i32;
    var local_69: f32;
    var phi_25437_: f32;
    var phi_25441_: f32;
    var phi_25459_: f32;
    var phi_25576_: vec3<f32>;
    var phi_25657_: vec3<f32>;
    var phi_25653_: vec3<f32>;
    var phi_25740_: f32;
    var phi_25743_: f32;
    var phi_25753_: vec3<f32>;
    var phi_25752_: i32;
    var local_70: vec3<f32>;
    var phi_25754_: vec3<f32>;
    var phi_25758_: vec3<f32>;
    var phi_25757_: i32;
    var phi_25959_: f32;
    var phi_26158_: vec3<f32>;
    var phi_26157_: vec3<f32>;
    var phi_25759_: vec3<f32>;
    var phi_25794_: vec3<f32>;
    var phi_25795_: vec3<f32>;
    var phi_25958_: vec2<f32>;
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
            phi_23939_ = _e327.yz;
        } else {
            phi_23939_ = vec2<f32>(_e327.z, -(_e327.y));
        }
        let _e344 = phi_23939_;
        let _e345 = (_e344 + _e334);
        let _e346 = (_e304 > 1.5f);
        if _e346 {
            phi_23940_ = _e327.zx;
        } else {
            phi_23940_ = _e327.xz;
        }
        let _e350 = phi_23940_;
        let _e351 = (_e350 + _e334);
        if _e337 {
            phi_23941_ = _e327.yx;
        } else {
            phi_23941_ = vec2<f32>(_e327.x, -(_e327.y));
        }
        let _e358 = phi_23941_;
        let _e359 = (_e358 + _e334);
        if _e337 {
            phi_23942_ = _e329.yz;
        } else {
            phi_23942_ = vec2<f32>(_e329.z, -(_e329.y));
        }
        let _e366 = phi_23942_;
        if _e337 {
            phi_23943_ = _e331.yz;
        } else {
            phi_23943_ = vec2<f32>(_e331.z, -(_e331.y));
        }
        let _e373 = phi_23943_;
        let _e378 = vec4<f32>(_e366.x, _e366.y, _e373.x, _e373.y);
        if _e346 {
            phi_23944_ = _e329.zx;
        } else {
            phi_23944_ = _e329.xz;
        }
        let _e382 = phi_23944_;
        if _e346 {
            phi_23945_ = _e331.zx;
        } else {
            phi_23945_ = _e331.xz;
        }
        let _e386 = phi_23945_;
        let _e391 = vec4<f32>(_e382.x, _e382.y, _e386.x, _e386.y);
        if _e337 {
            phi_23946_ = _e329.yx;
        } else {
            phi_23946_ = vec2<f32>(_e329.x, -(_e329.y));
        }
        let _e398 = phi_23946_;
        if _e337 {
            phi_23947_ = _e331.yx;
        } else {
            phi_23947_ = vec2<f32>(_e331.x, -(_e331.y));
        }
        let _e405 = phi_23947_;
        let _e410 = vec4<f32>(_e398.x, _e398.y, _e405.x, _e405.y);
        phi_23948_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e325.x > 0f) {
            let _e415 = textureSampleGrad(global_25, global_6, _e345, _e378.xy, _e378.zw);
            phi_23948_ = (_e415 * _e325.x);
        }
        let _e418 = phi_23948_;
        phi_23949_ = _e418;
        if (_e325.y > 0f) {
            let _e423 = textureSampleGrad(global_25, global_6, _e351, _e391.xy, _e391.zw);
            phi_23949_ = (_e418 + (_e423 * _e325.y));
        }
        let _e427 = phi_23949_;
        phi_23950_ = _e427;
        if (_e325.z > 0f) {
            let _e432 = textureSampleGrad(global_25, global_6, _e359, _e410.xy, _e410.zw);
            phi_23950_ = (_e427 + (_e432 * _e325.z));
        }
        let _e436 = phi_23950_;
        phi_24121_ = _e410;
        phi_24099_ = _e359;
        phi_24072_ = _e391;
        phi_24052_ = _e351;
        phi_24027_ = _e378;
        phi_24008_ = _e345;
        phi_23989_ = _e325;
        phi_23969_ = _e313;
        phi_23951_ = _e436;
    } else {
        let _e437 = textureSample(global_25, global_6, _e297);
        phi_24121_ = vec4<f32>();
        phi_24099_ = vec2<f32>();
        phi_24072_ = vec4<f32>();
        phi_24052_ = vec2<f32>();
        phi_24027_ = vec4<f32>();
        phi_24008_ = vec2<f32>();
        phi_23989_ = vec3<f32>();
        phi_23969_ = vec3<f32>();
        phi_23951_ = _e437;
    }
    let _e439 = phi_24121_;
    let _e441 = phi_24099_;
    let _e443 = phi_24072_;
    let _e445 = phi_24052_;
    let _e447 = phi_24027_;
    let _e449 = phi_24008_;
    let _e451 = phi_23989_;
    let _e453 = phi_23969_;
    let _e455 = phi_23951_;
    let _e456 = global_26;
    let _e457 = _e456.xyz;
    let _e459 = global_9.member;
    let _e462 = _e455.xyz;
    let _e463 = ((_e457 * _e459.xyz) * _e462);
    let _e466 = global_9.member[3u];
    let _e471 = global_9.member_6[0u];
    if ((_e466 * _e455.w) < _e471) {
        discard;
    }
    let _e474 = global_26[3u];
    let _e477 = global_9.member_1[0u];
    phi_23954_ = _e463;
    if (_e477 > 0.5f) {
        let _e479 = global_18;
        let _e482 = floor((_e479.xz * vec2<f32>(0.5f, 0.5f)));
        let _e486 = abs((_e482.x + _e482.y));
        phi_23954_ = (_e463 * select(0.75f, 1f, ((_e486 - (floor((_e486 / 2f)) * 2f)) < 0.5f)));
    }
    let _e495 = phi_23954_;
    let _e498 = global_9.member_3[3u];
    phi_24838_ = vec2<f32>(0f, 0f);
    phi_24773_ = 0f;
    phi_24264_ = _e495;
    if (_e498 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e503 = global_9.member_2[3u];
                let _e505 = vec4<f32>(_e503, _e498, 0f, 0f).xyy;
                let _e507 = floor((_e505 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e509 = (_e505 - (_e507 * 65536f));
                let _e511 = floor((_e509 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e513 = (_e509 - (_e511 * 256f));
                let _e525 = (_e507.y - 128f);
                let _e532 = (floor((_e525 * 0.03125f)) * 0.33333334f);
                let _e536 = global_10;
                let _e537 = normalize(_e536);
                let _e538 = global_11;
                let _e539 = _e538.xyz;
                let _e540 = dot(_e537, _e539);
                let _e546 = ((_e540 / max(length((_e539 - (_e537 * _e540))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e513.x, _e511.x, _e507.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_71 = (vec2<f32>(_e513.y, _e511.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e546) < -2f) {
                    phi_23952_ = 0f;
                    break;
                }
                let _e549 = global_12;
                let _e550 = (_e549 * (4f * exp2(((_e525 - (floor((_e525 / 32f)) * 32f)) * 0.33333334f))));
                let _e551 = floor(_e550);
                let _e552 = (_e550 - _e551);
                let _e556 = ((_e552 * _e552) * (vec3<f32>(3f, 3f, 3f) - (_e552 * 2f)));
                let _e558 = bitcast<vec3<u32>>(vec3<i32>(_e551));
                let _e567 = ((((_e558.x * 1597334677u) ^ (_e558.y * 3812015801u)) ^ (_e558.z * 2798796415u)) * 1597334677u);
                let _e576 = bitcast<vec3<u32>>(vec3<i32>((_e551 + vec3<f32>(1f, 0f, 0f))));
                let _e585 = ((((_e576.x * 1597334677u) ^ (_e576.y * 3812015801u)) ^ (_e576.z * 2798796415u)) * 1597334677u);
                let _e596 = bitcast<vec3<u32>>(vec3<i32>((_e551 + vec3<f32>(0f, 1f, 0f))));
                let _e605 = ((((_e596.x * 1597334677u) ^ (_e596.y * 3812015801u)) ^ (_e596.z * 2798796415u)) * 1597334677u);
                let _e614 = bitcast<vec3<u32>>(vec3<i32>((_e551 + vec3<f32>(1f, 1f, 0f))));
                let _e623 = ((((_e614.x * 1597334677u) ^ (_e614.y * 3812015801u)) ^ (_e614.z * 2798796415u)) * 1597334677u);
                let _e635 = bitcast<vec3<u32>>(vec3<i32>((_e551 + vec3<f32>(0f, 0f, 1f))));
                let _e644 = ((((_e635.x * 1597334677u) ^ (_e635.y * 3812015801u)) ^ (_e635.z * 2798796415u)) * 1597334677u);
                let _e653 = bitcast<vec3<u32>>(vec3<i32>((_e551 + vec3<f32>(1f, 0f, 1f))));
                let _e662 = ((((_e653.x * 1597334677u) ^ (_e653.y * 3812015801u)) ^ (_e653.z * 2798796415u)) * 1597334677u);
                let _e672 = bitcast<vec3<u32>>(vec3<i32>((_e551 + vec3<f32>(0f, 1f, 1f))));
                let _e681 = ((((_e672.x * 1597334677u) ^ (_e672.y * 3812015801u)) ^ (_e672.z * 2798796415u)) * 1597334677u);
                let _e690 = bitcast<vec3<u32>>(vec3<i32>((_e551 + vec3<f32>(1f, 1f, 1f))));
                let _e699 = ((((_e690.x * 1597334677u) ^ (_e690.y * 3812015801u)) ^ (_e690.z * 2798796415u)) * 1597334677u);
                let _e712 = ((_e550 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e713 = floor(_e712);
                let _e714 = (_e712 - _e713);
                let _e718 = ((_e714 * _e714) * (vec3<f32>(3f, 3f, 3f) - (_e714 * 2f)));
                let _e720 = bitcast<vec3<u32>>(vec3<i32>(_e713));
                let _e729 = ((((_e720.x * 1597334677u) ^ (_e720.y * 3812015801u)) ^ (_e720.z * 2798796415u)) * 1597334677u);
                let _e738 = bitcast<vec3<u32>>(vec3<i32>((_e713 + vec3<f32>(1f, 0f, 0f))));
                let _e747 = ((((_e738.x * 1597334677u) ^ (_e738.y * 3812015801u)) ^ (_e738.z * 2798796415u)) * 1597334677u);
                let _e758 = bitcast<vec3<u32>>(vec3<i32>((_e713 + vec3<f32>(0f, 1f, 0f))));
                let _e767 = ((((_e758.x * 1597334677u) ^ (_e758.y * 3812015801u)) ^ (_e758.z * 2798796415u)) * 1597334677u);
                let _e776 = bitcast<vec3<u32>>(vec3<i32>((_e713 + vec3<f32>(1f, 1f, 0f))));
                let _e785 = ((((_e776.x * 1597334677u) ^ (_e776.y * 3812015801u)) ^ (_e776.z * 2798796415u)) * 1597334677u);
                let _e797 = bitcast<vec3<u32>>(vec3<i32>((_e713 + vec3<f32>(0f, 0f, 1f))));
                let _e806 = ((((_e797.x * 1597334677u) ^ (_e797.y * 3812015801u)) ^ (_e797.z * 2798796415u)) * 1597334677u);
                let _e815 = bitcast<vec3<u32>>(vec3<i32>((_e713 + vec3<f32>(1f, 0f, 1f))));
                let _e824 = ((((_e815.x * 1597334677u) ^ (_e815.y * 3812015801u)) ^ (_e815.z * 2798796415u)) * 1597334677u);
                let _e834 = bitcast<vec3<u32>>(vec3<i32>((_e713 + vec3<f32>(0f, 1f, 1f))));
                let _e843 = ((((_e834.x * 1597334677u) ^ (_e834.y * 3812015801u)) ^ (_e834.z * 2798796415u)) * 1597334677u);
                let _e852 = bitcast<vec3<u32>>(vec3<i32>((_e713 + vec3<f32>(1f, 1f, 1f))));
                let _e861 = ((((_e852.x * 1597334677u) ^ (_e852.y * 3812015801u)) ^ (_e852.z * 2798796415u)) * 1597334677u);
                let _e874 = mix(0.45f, 0.05f, _e532);
                phi_23952_ = smoothstep(-(_e874), _e874, ((_e546 + -24.45f) + ((((mix(mix(mix((f32(((_e567 ^ (_e567 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e585 ^ (_e585 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e556.x), mix((f32(((_e605 ^ (_e605 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e623 ^ (_e623 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e556.x), _e556.y), mix(mix((f32(((_e644 ^ (_e644 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e662 ^ (_e662 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e556.x), mix((f32(((_e681 ^ (_e681 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e699 ^ (_e699 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e556.x), _e556.y), _e556.z) * 0.65f) + (mix(mix(mix((f32(((_e729 ^ (_e729 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e747 ^ (_e747 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e718.x), mix((f32(((_e767 ^ (_e767 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e785 ^ (_e785 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e718.x), _e718.y), mix(mix((f32(((_e806 ^ (_e806 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e824 ^ (_e824 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e718.x), mix((f32(((_e843 ^ (_e843 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e861 ^ (_e861 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e718.x), _e718.y), _e718.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e532))));
                break;
            }
        }
        let _e883 = phi_23952_;
        let _e885 = local_28;
        let _e8804 = local_71;
        phi_24838_ = _e8804;
        phi_24773_ = _e883;
        phi_24264_ = mix(_e495, ((_e457 * _e885) * mix(vec3<f32>(1f, 1f, 1f), (_e462 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e883));
    }
    let _e893 = phi_24838_;
    let _e895 = phi_24773_;
    let _e897 = phi_24264_;
    let _e898 = global_10;
    let _e899 = normalize(_e898);
    let _e902 = global_9.member_6[3u];
    let _e903 = (_e902 < -0.5f);
    phi_24665_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_23966_ = _e453;
    phi_23958_ = _e899;
    if _e903 {
        let _e904 = textureSample(global_23, global_6, _e283);
        let _e905 = global_11;
        let _e906 = _e905.xyz;
        let _e909 = (_e906 - (_e899 * dot(_e899, _e906)));
        phi_23957_ = _e899;
        if (dot(_e909, _e909) > 0.000000000001f) {
            let _e912 = normalize(_e909);
            let _e915 = global_11[3u];
            phi_23957_ = normalize((((_e912 * ((_e904.x * 2f) - 1f)) + ((cross(_e899, _e912) * select(1f, -1f, (_e915 < 0f))) * ((_e904.y * 2f) - 1f))) + (_e899 * ((_e904.z * 2f) - 1f))));
        }
        let _e935 = phi_23957_;
        phi_23984_ = _e453;
        if _e301 {
            let _e936 = global_13;
            let _e937 = global_14;
            let _e938 = global_15;
            phi_23984_ = normalize((transpose(mat3x3<f32>(_e936, _e937, _e938)) * _e935));
        }
        let _e944 = phi_23984_;
        phi_24665_ = _e904;
        phi_23966_ = _e944;
        phi_23958_ = _e935;
    }
    let _e946 = phi_24665_;
    let _e948 = phi_23966_;
    let _e950 = phi_23958_;
    let _e953 = global_9.member_6[1u];
    let _e954 = (_e953 > 0.5f);
    if (_e954 && _e301) {
        let _e958 = global_9.member_7[1u];
        let _e961 = ((_e958 > 0.5f) && (_e958 < 1.5f));
        let _e963 = sign((_e948 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_24090_ = vec3<f32>(0f, 0f, 0f);
        if (_e451.x > 0f) {
            let _e966 = vec3(_e961);
            let _e967 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e966);
            let _e968 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e966);
            let _e970 = vec3<f32>(_e963.x, 0f, 0f);
            let _e973 = textureSampleGrad(global_16, global_6, _e449, _e447.xy, _e447.zw);
            let _e976 = global_9.member_6[2u];
            if (_e976 > 0.5f) {
                if (_e976 > 1.5f) {
                    phi_24039_ = _e973.xw;
                } else {
                    phi_24039_ = _e973.xy;
                }
                let _e982 = phi_24039_;
                let _e984 = ((_e982 * 2f) - vec2<f32>(1f, 1f));
                phi_24040_ = vec3<f32>(_e984.x, _e984.y, sqrt(clamp((1f - dot(_e984, _e984)), 0f, 1f)));
            } else {
                phi_24040_ = ((_e973.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e996 = phi_24040_;
            let _e999 = global_9.member_4[2u];
            let _e1001 = (_e996.xy * _e999);
            let _e1006 = vec3<f32>(_e1001.x, _e996.y, _e996.z);
            let _e1016 = (vec3<f32>(dot(_e948, _e967), dot(_e948, _e968), dot(_e948, _e970)) + vec3<f32>(0f, 0f, 1f));
            let _e1017 = (vec3<f32>(_e1006.x, _e1001.y, _e1006.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1023 = (((_e1016 * dot(_e1016, _e1017)) / vec3(_e1016.z)) - _e1017);
            phi_24090_ = ((((_e967 * _e1023.x) + (_e968 * _e1023.y)) + (_e970 * _e1023.z)) * _e451.x);
        }
        let _e1034 = phi_24090_;
        phi_24139_ = _e1034;
        if (_e451.y > 0f) {
            let _e1038 = vec3((_e958 > 1.5f));
            let _e1039 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1038);
            let _e1040 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1038);
            let _e1042 = vec3<f32>(0f, _e963.y, 0f);
            let _e1045 = textureSampleGrad(global_16, global_6, _e445, _e443.xy, _e443.zw);
            let _e1048 = global_9.member_6[2u];
            if (_e1048 > 0.5f) {
                if (_e1048 > 1.5f) {
                    phi_24083_ = _e1045.xw;
                } else {
                    phi_24083_ = _e1045.xy;
                }
                let _e1054 = phi_24083_;
                let _e1056 = ((_e1054 * 2f) - vec2<f32>(1f, 1f));
                phi_24084_ = vec3<f32>(_e1056.x, _e1056.y, sqrt(clamp((1f - dot(_e1056, _e1056)), 0f, 1f)));
            } else {
                phi_24084_ = ((_e1045.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1068 = phi_24084_;
            let _e1071 = global_9.member_4[2u];
            let _e1073 = (_e1068.xy * _e1071);
            let _e1078 = vec3<f32>(_e1073.x, _e1068.y, _e1068.z);
            let _e1088 = (vec3<f32>(dot(_e948, _e1039), dot(_e948, _e1040), dot(_e948, _e1042)) + vec3<f32>(0f, 0f, 1f));
            let _e1089 = (vec3<f32>(_e1078.x, _e1073.y, _e1078.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1095 = (((_e1088 * dot(_e1088, _e1089)) / vec3(_e1088.z)) - _e1089);
            phi_24139_ = (_e1034 + ((((_e1039 * _e1095.x) + (_e1040 * _e1095.y)) + (_e1042 * _e1095.z)) * _e451.y));
        }
        let _e1107 = phi_24139_;
        phi_24140_ = _e1107;
        if (_e451.z > 0f) {
            let _e1110 = vec3(_e961);
            let _e1111 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1110);
            let _e1112 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1110);
            let _e1114 = vec3<f32>(0f, 0f, _e963.z);
            let _e1117 = textureSampleGrad(global_16, global_6, _e441, _e439.xy, _e439.zw);
            let _e1120 = global_9.member_6[2u];
            if (_e1120 > 0.5f) {
                if (_e1120 > 1.5f) {
                    phi_24132_ = _e1117.xw;
                } else {
                    phi_24132_ = _e1117.xy;
                }
                let _e1126 = phi_24132_;
                let _e1128 = ((_e1126 * 2f) - vec2<f32>(1f, 1f));
                phi_24133_ = vec3<f32>(_e1128.x, _e1128.y, sqrt(clamp((1f - dot(_e1128, _e1128)), 0f, 1f)));
            } else {
                phi_24133_ = ((_e1117.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1140 = phi_24133_;
            let _e1143 = global_9.member_4[2u];
            let _e1145 = (_e1140.xy * _e1143);
            let _e1150 = vec3<f32>(_e1145.x, _e1140.y, _e1140.z);
            let _e1160 = (vec3<f32>(dot(_e948, _e1111), dot(_e948, _e1112), dot(_e948, _e1114)) + vec3<f32>(0f, 0f, 1f));
            let _e1161 = (vec3<f32>(_e1150.x, _e1145.y, _e1150.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1167 = (((_e1160 * dot(_e1160, _e1161)) / vec3(_e1160.z)) - _e1161);
            phi_24140_ = (_e1107 + ((((_e1111 * _e1167.x) + (_e1112 * _e1167.y)) + (_e1114 * _e1167.z)) * _e451.z));
        }
        let _e1179 = phi_24140_;
        let _e1180 = global_13;
        let _e1181 = global_14;
        let _e1182 = global_15;
        let _e1185 = cross(_e1180, _e1181);
        phi_24144_ = normalize(((mat3x3<f32>(cross(_e1181, _e1182), cross(_e1182, _e1180), _e1185) * _e1179) * select(1f, -1f, (dot(_e1185, _e1182) < 0f))));
    } else {
        phi_24145_ = _e950;
        if _e954 {
            let _e1193 = global_11;
            let _e1194 = _e1193.xyz;
            let _e1197 = (_e1194 - (_e950 * dot(_e950, _e1194)));
            phi_24146_ = _e950;
            if (dot(_e1197, _e1197) > 0.000000000001f) {
                let _e1200 = normalize(_e1197);
                let _e1203 = global_11[3u];
                let _e1207 = textureSample(global_16, global_6, _e297);
                let _e1210 = global_9.member_6[2u];
                if (_e1210 > 0.5f) {
                    if (_e1210 > 1.5f) {
                        phi_23960_ = _e1207.xw;
                    } else {
                        phi_23960_ = _e1207.xy;
                    }
                    let _e1216 = phi_23960_;
                    let _e1218 = ((_e1216 * 2f) - vec2<f32>(1f, 1f));
                    phi_23961_ = vec3<f32>(_e1218.x, _e1218.y, sqrt(clamp((1f - dot(_e1218, _e1218)), 0f, 1f)));
                } else {
                    phi_23961_ = ((_e1207.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1230 = phi_23961_;
                let _e1233 = global_9.member_4[2u];
                let _e1235 = (_e1230.xy * _e1233);
                phi_24146_ = normalize((((_e1200 * _e1235.x) + ((cross(_e950, _e1200) * select(1f, -1f, (_e1203 < 0f))) * _e1235.y)) + (_e950 * _e1230.z)));
            }
            let _e1246 = phi_24146_;
            phi_24145_ = _e1246;
        }
        let _e1248 = phi_24145_;
        phi_24144_ = _e1248;
    }
    let _e1250 = phi_24144_;
    let _e1253 = global_9.member_5[3u];
    let _e1254 = (_e1253 > 0.5f);
    if _e1254 {
        let _e1257 = global_9.member_1[2u];
        phi_24141_ = clamp(_e1257, 0f, 1f);
    } else {
        phi_24141_ = 0f;
    }
    let _e1260 = phi_24141_;
    phi_4567_ = _e1254;
    if _e1254 {
        let _e1261 = global_27;
        phi_4567_ = !(_e1261);
    }
    let _e1264 = phi_4567_;
    phi_24915_ = _e1250;
    if (_e1264 && (_e1260 <= 0f)) {
        phi_24915_ = -(_e1250);
    }
    let _e1269 = phi_24915_;
    let _e1271 = global.member_4;
    let _e1273 = normalize(_e1271.xyz);
    let _e1275 = global.member_6;
    let _e1276 = _e1275.xyz;
    let _e1277 = global_18;
    let _e1278 = (_e1276 - _e1277);
    let _e1279 = normalize(_e1278);
    let _e1281 = normalize((_e1273 + _e1279));
    let _e1282 = global_27;
    let _e1284 = (_e899 * select(-1f, 1f, _e1282));
    let _e1286 = global_28[0u];
    let _e1287 = (_e1286 > 0.5f);
    let _e1290 = global.member_5[3u];
    phi_24968_ = 1f;
    phi_24896_ = _e897;
    if ((_e1290 > 0.5f) && _e1287) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1296 = global.member_21[0u];
                let _e1297 = i32(_e1296);
                let _e1299 = global.member_20;
                let _e1304 = global.member_20[3u];
                let _e1305 = (dot(_e1299.xyz, _e1277) + _e1304);
                phi_24147_ = 0i;
                loop {
                    let _e1307 = phi_24147_;
                    local_29 = _e1307;
                    local_30 = _e1307;
                    local_31 = _e1307;
                    local_32 = _e1307;
                    local_33 = _e1307;
                    local_34 = _e1307;
                    local_35 = _e1307;
                    local_40 = _e1307;
                    local_41 = _e1307;
                    local_42 = _e1307;
                    let _e1309 = (_e1307 < (_e1297 - 1i));
                    phi_7222_ = _e1309;
                    if _e1309 {
                        let _e1312 = global.member_16[_e1307];
                        phi_7222_ = (_e1305 > _e1312);
                    }
                    let _e1315 = phi_7222_;
                    if _e1315 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_24147_ = (_e1307 + 1i);
                    }
                }
                let _e1319 = local_29;
                let _e1321 = global.member_16[_e1319];
                if (_e1305 > _e1321) {
                    phi_24225_ = vec3<f32>(1f, 1f, 1f);
                    phi_24224_ = 1f;
                    break;
                }
                let _e1323 = dot(_e1284, _e1273);
                let _e1327 = sqrt(max((1f - (_e1323 * _e1323)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1331 = global.member_25[2u];
                        let _e1332 = (_e1331 <= 0f);
                        local_36 = _e1331;
                        local_43 = _e1332;
                        local_44 = _e1331;
                        if _e1332 {
                            let _e1335 = global.member_22[2u];
                            phi_24149_ = _e1335;
                            break;
                        }
                        let _e1338 = global.member_14[0i];
                        let _e1341 = local_30;
                        let _e1343 = global.member_14[_e1341];
                        let _e1363 = global.member_25[3u];
                        phi_24149_ = max((_e1363 * (length(vec3<f32>(_e1343[0].x, _e1343[1].x, _e1343[2].x)) / length(vec3<f32>(_e1338[0].x, _e1338[1].x, _e1338[2].x)))), min(_e1363, 1f));
                        break;
                    }
                }
                let _e1368 = phi_24149_;
                let _e1371 = local_31;
                let _e1373 = global.member_18[_e1371];
                let _e1378 = (_e1277 + (_e1284 * (_e1373 * (1f + (_e1368 * _e1327)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1382 = local_32;
                        let _e1384 = global.member_14[_e1382];
                        let _e1389 = (_e1384 * vec4<f32>(_e1378.x, _e1378.y, _e1378.z, 1f));
                        let _e1391 = (_e1389.x < 0f);
                        phi_7412_ = _e1391;
                        if !(_e1391) {
                            phi_7412_ = (_e1389.x > 1f);
                        }
                        let _e1395 = phi_7412_;
                        phi_7419_ = _e1395;
                        if !(_e1395) {
                            phi_7419_ = (_e1389.y < 0f);
                        }
                        let _e1400 = phi_7419_;
                        phi_7426_ = _e1400;
                        if !(_e1400) {
                            phi_7426_ = (_e1389.y > 1f);
                        }
                        let _e1405 = phi_7426_;
                        if _e1405 {
                            phi_24167_ = 1f;
                            break;
                        }
                        let _e1407 = local_33;
                        let _e1411 = local_34;
                        let _e1417 = global.member_23;
                        let _e1418 = _e1417.xy;
                        let _e1419 = (vec2<f32>(f32((_e1407 & 1i)), f32((_e1411 >> bitcast<u32>(1i)))) * _e1418);
                        let _e1424 = local_35;
                        let _e1426 = global.member_19[_e1424];
                        let _e1427 = (min(_e1389.z, 1f) - _e1426);
                        let _e1430 = (_e1419 + (_e1389.xy * _e1418));
                        let _e1432 = global.member_22;
                        let _e1433 = _e1432.xy;
                        let _e1434 = (_e1433 * 0.5f);
                        let _e1435 = (_e1419 + _e1434);
                        let _e1437 = ((_e1419 + _e1418) - _e1434);
                        let _e1442 = vec4<f32>(_e1435.x, _e1435.y, _e1437.x, _e1437.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1445 = local_36;
                                let _e1446 = i32(_e1445);
                                if (_e1446 > 0i) {
                                    let _e1449 = global_3;
                                    let _e1455 = (fract((52.982918f * fract(dot(_e1449.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_24166_ = vec2<f32>(cos(_e1455), sin(_e1455));
                                    phi_24164_ = 0f;
                                    phi_24163_ = 0f;
                                    phi_24162_ = 0i;
                                    loop {
                                        let _e1462 = phi_24166_;
                                        let _e1464 = phi_24164_;
                                        let _e1466 = phi_24163_;
                                        let _e1468 = phi_24162_;
                                        local_37 = _e1466;
                                        local_38 = _e1464;
                                        if (_e1468 < _e1446) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1472 = ((f32(_e1468) + 0.5f) * (1f / f32(_e1446)));
                                            let _e1476 = (1f - (0.5f * _e1472));
                                            let _e1481 = clamp((_e1430 + ((_e1462 * sqrt(_e1472)) * (_e1433 * _e1368))), _e1442.xy, _e1442.zw);
                                            let _e1486 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1481.x, _e1481.y, _e1427).xy, _e1427);
                                            phi_24166_ = vec2<f32>(((_e1462.x * -0.7373688f) - (_e1462.y * 0.6754903f)), ((_e1462.x * 0.6754903f) + (_e1462.y * -0.7373688f)));
                                            phi_24164_ = (_e1464 + _e1476);
                                            phi_24163_ = (_e1466 + (_e1476 * _e1486));
                                            phi_24162_ = (_e1468 + 1i);
                                        }
                                    }
                                    let _e1501 = local_37;
                                    let _e1503 = local_38;
                                    phi_24165_ = (_e1501 / _e1503);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1508 = global.member_22[2u];
                                        let _e1509 = i32(_e1508);
                                        if (_e1509 <= 0i) {
                                            let _e1513 = clamp(_e1430, _e1442.xy, _e1442.zw);
                                            let _e1518 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1513.x, _e1513.y, _e1427).xy, _e1427);
                                            phi_24161_ = _e1518;
                                            break;
                                        }
                                        let _e1520 = ((_e1430 / _e1433) + vec2<f32>(0.5f, 0.5f));
                                        let _e1521 = floor(_e1520);
                                        let _e1522 = (_e1520 - _e1521);
                                        let _e1524 = (_e1509 == 1i);
                                        if _e1524 {
                                            let _e1525 = (_e1522 * 2f);
                                            local_24[0i] = (vec2<f32>(3f, 3f) - _e1525);
                                            local_24[1i] = (vec2<f32>(1f, 1f) + _e1525);
                                            let _e1531 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(2f, 2f) - _e1522) / _e1531) - vec2<f32>(1f, 1f));
                                            let _e1535 = local_24[1i];
                                            local_25[1i] = ((_e1522 / _e1535) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1539 = (_e1522 * 3f);
                                            local_24[0i] = (vec2<f32>(4f, 4f) - _e1539);
                                            local_24[1i] = vec2<f32>(7f, 7f);
                                            local_24[2i] = (vec2<f32>(1f, 1f) + _e1539);
                                            let _e1547 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1522 * 2f)) / _e1547) - vec2<f32>(2f, 2f));
                                            let _e1552 = local_24[1i];
                                            local_25[1i] = ((vec2<f32>(3f, 3f) + _e1522) / _e1552);
                                            let _e1555 = local_24[2i];
                                            local_25[2i] = ((_e1522 / _e1555) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1560 = select(3i, 2i, _e1524);
                                        phi_24154_ = 0f;
                                        phi_24151_ = 0i;
                                        loop {
                                            let _e1562 = phi_24154_;
                                            let _e1564 = phi_24151_;
                                            local_39 = _e1562;
                                            if (_e1564 < _e1560) {
                                                phi_24160_ = _e1562;
                                                phi_24157_ = 0i;
                                                loop {
                                                    let _e1567 = phi_24160_;
                                                    let _e1569 = phi_24157_;
                                                    local_72 = _e1567;
                                                    if (_e1569 < _e1560) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1573 = local_25[_e1569][0u];
                                                        let _e1576 = local_25[_e1564][1u];
                                                        let _e1582 = clamp((_e1433 * ((_e1521 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1573, _e1576))), _e1442.xy, _e1442.zw);
                                                        let _e1585 = local_24[_e1569][0u];
                                                        let _e1588 = local_24[_e1564][1u];
                                                        let _e1594 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1582.x, _e1582.y, _e1427).xy, _e1427);
                                                        phi_24160_ = (_e1567 + ((_e1585 * _e1588) * _e1594));
                                                        phi_24157_ = (_e1569 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8851 = local_72;
                                                phi_24154_ = _e8851;
                                                phi_24151_ = (_e1564 + 1i);
                                            }
                                        }
                                        let _e1600 = local_39;
                                        phi_24161_ = (_e1600 * select(0.0069444445f, 0.0625f, _e1524));
                                        break;
                                    }
                                }
                                let _e1603 = phi_24161_;
                                phi_24165_ = _e1603;
                                break;
                            }
                        }
                        let _e1605 = phi_24165_;
                        phi_24167_ = _e1605;
                        break;
                    }
                }
                let _e1607 = phi_24167_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1609 = local_40;
                let _e1611 = local_26[_e1609];
                let _e1614 = local_41;
                let _e1616 = global.member_17[_e1614];
                phi_24222_ = _e1607;
                phi_24219_ = _e1611;
                if (_e1305 > _e1616) {
                    let _e1620 = ((_e1305 - _e1616) / (_e1321 - _e1616));
                    let _e1622 = local_42;
                    let _e1623 = (_e1622 + 1i);
                    if (_e1623 < _e1297) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1627 = local_43;
                                if _e1627 {
                                    let _e1630 = global.member_22[2u];
                                    phi_24178_ = _e1630;
                                    break;
                                }
                                let _e1633 = global.member_14[0i];
                                let _e1636 = global.member_14[_e1623];
                                let _e1656 = global.member_25[3u];
                                phi_24178_ = max((_e1656 * (length(vec3<f32>(_e1636[0].x, _e1636[1].x, _e1636[2].x)) / length(vec3<f32>(_e1633[0].x, _e1633[1].x, _e1633[2].x)))), min(_e1656, 1f));
                                break;
                            }
                        }
                        let _e1661 = phi_24178_;
                        let _e1664 = global.member_18[_e1623];
                        let _e1669 = (_e1277 + (_e1284 * (_e1664 * (1f + (_e1661 * _e1327)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1673 = global.member_14[_e1623];
                                let _e1678 = (_e1673 * vec4<f32>(_e1669.x, _e1669.y, _e1669.z, 1f));
                                let _e1680 = (_e1678.x < 0f);
                                phi_7891_ = _e1680;
                                if !(_e1680) {
                                    phi_7891_ = (_e1678.x > 1f);
                                }
                                let _e1684 = phi_7891_;
                                phi_7898_ = _e1684;
                                if !(_e1684) {
                                    phi_7898_ = (_e1678.y < 0f);
                                }
                                let _e1689 = phi_7898_;
                                phi_7905_ = _e1689;
                                if !(_e1689) {
                                    phi_7905_ = (_e1678.y > 1f);
                                }
                                let _e1694 = phi_7905_;
                                if _e1694 {
                                    phi_24197_ = 1f;
                                    break;
                                }
                                let _e1702 = global.member_23;
                                let _e1703 = _e1702.xy;
                                let _e1704 = (vec2<f32>(f32((_e1623 & 1i)), f32((_e1623 >> bitcast<u32>(1i)))) * _e1703);
                                let _e1709 = global.member_19[_e1623];
                                let _e1710 = (min(_e1678.z, 1f) - _e1709);
                                let _e1713 = (_e1704 + (_e1678.xy * _e1703));
                                let _e1715 = global.member_22;
                                let _e1716 = _e1715.xy;
                                let _e1717 = (_e1716 * 0.5f);
                                let _e1718 = (_e1704 + _e1717);
                                let _e1720 = ((_e1704 + _e1703) - _e1717);
                                let _e1725 = vec4<f32>(_e1718.x, _e1718.y, _e1720.x, _e1720.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1728 = local_44;
                                        let _e1729 = i32(_e1728);
                                        if (_e1729 > 0i) {
                                            let _e1732 = global_3;
                                            let _e1738 = (fract((52.982918f * fract(dot(_e1732.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_24196_ = vec2<f32>(cos(_e1738), sin(_e1738));
                                            phi_24194_ = 0f;
                                            phi_24193_ = 0f;
                                            phi_24192_ = 0i;
                                            loop {
                                                let _e1745 = phi_24196_;
                                                let _e1747 = phi_24194_;
                                                let _e1749 = phi_24193_;
                                                let _e1751 = phi_24192_;
                                                local_45 = _e1749;
                                                local_46 = _e1747;
                                                if (_e1751 < _e1729) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1755 = ((f32(_e1751) + 0.5f) * (1f / f32(_e1729)));
                                                    let _e1759 = (1f - (0.5f * _e1755));
                                                    let _e1764 = clamp((_e1713 + ((_e1745 * sqrt(_e1755)) * (_e1716 * _e1661))), _e1725.xy, _e1725.zw);
                                                    let _e1769 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1764.x, _e1764.y, _e1710).xy, _e1710);
                                                    phi_24196_ = vec2<f32>(((_e1745.x * -0.7373688f) - (_e1745.y * 0.6754903f)), ((_e1745.x * 0.6754903f) + (_e1745.y * -0.7373688f)));
                                                    phi_24194_ = (_e1747 + _e1759);
                                                    phi_24193_ = (_e1749 + (_e1759 * _e1769));
                                                    phi_24192_ = (_e1751 + 1i);
                                                }
                                            }
                                            let _e1784 = local_45;
                                            let _e1786 = local_46;
                                            phi_24195_ = (_e1784 / _e1786);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1791 = global.member_22[2u];
                                                let _e1792 = i32(_e1791);
                                                if (_e1792 <= 0i) {
                                                    let _e1796 = clamp(_e1713, _e1725.xy, _e1725.zw);
                                                    let _e1801 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1796.x, _e1796.y, _e1710).xy, _e1710);
                                                    phi_24191_ = _e1801;
                                                    break;
                                                }
                                                let _e1803 = ((_e1713 / _e1716) + vec2<f32>(0.5f, 0.5f));
                                                let _e1804 = floor(_e1803);
                                                let _e1805 = (_e1803 - _e1804);
                                                let _e1807 = (_e1792 == 1i);
                                                if _e1807 {
                                                    let _e1808 = (_e1805 * 2f);
                                                    local_22[0i] = (vec2<f32>(3f, 3f) - _e1808);
                                                    local_22[1i] = (vec2<f32>(1f, 1f) + _e1808);
                                                    let _e1814 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(2f, 2f) - _e1805) / _e1814) - vec2<f32>(1f, 1f));
                                                    let _e1818 = local_22[1i];
                                                    local_23[1i] = ((_e1805 / _e1818) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1822 = (_e1805 * 3f);
                                                    local_22[0i] = (vec2<f32>(4f, 4f) - _e1822);
                                                    local_22[1i] = vec2<f32>(7f, 7f);
                                                    local_22[2i] = (vec2<f32>(1f, 1f) + _e1822);
                                                    let _e1830 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1805 * 2f)) / _e1830) - vec2<f32>(2f, 2f));
                                                    let _e1835 = local_22[1i];
                                                    local_23[1i] = ((vec2<f32>(3f, 3f) + _e1805) / _e1835);
                                                    let _e1838 = local_22[2i];
                                                    local_23[2i] = ((_e1805 / _e1838) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1843 = select(3i, 2i, _e1807);
                                                phi_24184_ = 0f;
                                                phi_24181_ = 0i;
                                                loop {
                                                    let _e1845 = phi_24184_;
                                                    let _e1847 = phi_24181_;
                                                    local_47 = _e1845;
                                                    if (_e1847 < _e1843) {
                                                        phi_24190_ = _e1845;
                                                        phi_24187_ = 0i;
                                                        loop {
                                                            let _e1850 = phi_24190_;
                                                            let _e1852 = phi_24187_;
                                                            local_73 = _e1850;
                                                            if (_e1852 < _e1843) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1856 = local_23[_e1852][0u];
                                                                let _e1859 = local_23[_e1847][1u];
                                                                let _e1865 = clamp((_e1716 * ((_e1804 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1856, _e1859))), _e1725.xy, _e1725.zw);
                                                                let _e1868 = local_22[_e1852][0u];
                                                                let _e1871 = local_22[_e1847][1u];
                                                                let _e1877 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1865.x, _e1865.y, _e1710).xy, _e1710);
                                                                phi_24190_ = (_e1850 + ((_e1868 * _e1871) * _e1877));
                                                                phi_24187_ = (_e1852 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8876 = local_73;
                                                        phi_24184_ = _e8876;
                                                        phi_24181_ = (_e1847 + 1i);
                                                    }
                                                }
                                                let _e1883 = local_47;
                                                phi_24191_ = (_e1883 * select(0.0069444445f, 0.0625f, _e1807));
                                                break;
                                            }
                                        }
                                        let _e1886 = phi_24191_;
                                        phi_24195_ = _e1886;
                                        break;
                                    }
                                }
                                let _e1888 = phi_24195_;
                                phi_24197_ = _e1888;
                                break;
                            }
                        }
                        let _e1890 = phi_24197_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1893 = local_27[_e1623];
                        phi_24223_ = mix(_e1607, _e1890, _e1620);
                        phi_24220_ = mix(_e1611, _e1893, vec3(_e1620));
                    } else {
                        phi_24223_ = mix(_e1607, 1f, _e1620);
                        phi_24220_ = _e1611;
                    }
                    let _e1898 = phi_24223_;
                    let _e1900 = phi_24220_;
                    phi_24222_ = _e1898;
                    phi_24219_ = _e1900;
                }
                let _e1902 = phi_24222_;
                let _e1904 = phi_24219_;
                let _e1907 = global.member_22[3u];
                phi_24225_ = select(vec3<f32>(1f, 1f, 1f), _e1904, vec3((_e1907 > 0.5f)));
                phi_24224_ = _e1902;
                break;
            }
        }
        let _e1912 = phi_24225_;
        let _e1914 = phi_24224_;
        phi_24968_ = _e1914;
        phi_24896_ = (_e897 * _e1912);
    }
    let _e1917 = phi_24968_;
    let _e1919 = phi_24896_;
    let _e1921 = global.member_5;
    let _e1925 = global.member_4[3u];
    let _e1926 = (_e1921.xyz * _e1925);
    let _e1927 = (_e902 > 0.5f);
    if _e1927 {
        phi_24612_ = 1f;
    } else {
        let _e1930 = global_9.member_4[3u];
        if _e301 {
            phi_24523_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e451.x > 0f) {
                let _e1935 = textureSampleGrad(global_23, global_6, _e449, _e447.xy, _e447.zw);
                phi_24523_ = (_e1935 * _e451.x);
            }
            let _e1938 = phi_24523_;
            phi_24609_ = _e1938;
            if (_e451.y > 0f) {
                let _e1943 = textureSampleGrad(global_23, global_6, _e445, _e443.xy, _e443.zw);
                phi_24609_ = (_e1938 + (_e1943 * _e451.y));
            }
            let _e1947 = phi_24609_;
            phi_24610_ = _e1947;
            if (_e451.z > 0f) {
                let _e1952 = textureSampleGrad(global_23, global_6, _e441, _e439.xy, _e439.zw);
                phi_24610_ = (_e1947 + (_e1952 * _e451.z));
            }
            let _e1956 = phi_24610_;
            phi_24611_ = _e1956;
        } else {
            let _e1957 = textureSample(global_23, global_6, _e297);
            phi_24611_ = _e1957;
        }
        let _e1959 = phi_24611_;
        phi_24612_ = (1f + (_e1930 * (_e1959.x - 1f)));
    }
    let _e1965 = phi_24612_;
    phi_24710_ = _e1965;
    if _e903 {
        let _e1968 = global_9.member_4[3u];
        if _e301 {
            phi_24637_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e451.x > 0f) {
                let _e1973 = textureSampleGrad(global_29, global_6, _e449, _e447.xy, _e447.zw);
                phi_24637_ = (_e1973 * _e451.x);
            }
            let _e1976 = phi_24637_;
            phi_24649_ = _e1976;
            if (_e451.y > 0f) {
                let _e1981 = textureSampleGrad(global_29, global_6, _e445, _e443.xy, _e443.zw);
                phi_24649_ = (_e1976 + (_e1981 * _e451.y));
            }
            let _e1985 = phi_24649_;
            phi_24650_ = _e1985;
            if (_e451.z > 0f) {
                let _e1990 = textureSampleGrad(global_29, global_6, _e441, _e439.xy, _e439.zw);
                phi_24650_ = (_e1985 + (_e1990 * _e451.z));
            }
            let _e1994 = phi_24650_;
            phi_24651_ = _e1994;
        } else {
            let _e1995 = textureSample(global_29, global_6, _e297);
            phi_24651_ = _e1995;
        }
        let _e1997 = phi_24651_;
        phi_24710_ = ((1f + (_e1968 * (_e1997.x - 1f))) * _e946.w);
    }
    let _e2005 = phi_24710_;
    let _e2007 = global_11[3u];
    let _e2008 = abs(_e2007);
    phi_25070_ = _e2005;
    if (_e2008 > 0f) {
        phi_25070_ = (_e2005 * min(_e2008, 1f));
    }
    let _e2013 = phi_25070_;
    if !(_e1254) {
        let _e2015 = dot(_e1269, _e1273);
        let _e2022 = global_9.member_1[3u];
        let _e2026 = global_9.member_1[2u];
        let _e2033 = global.member_29[0u];
        let _e2034 = (_e2033 > 0.5f);
        if _e2034 {
            let _e2036 = global.member_29;
            let _e2043 = ((_e2036.z * _e1269.x) - (_e2036.w * _e1269.z));
            let _e2047 = ((_e2036.w * _e1269.x) + (_e2036.z * _e1269.z));
            let _e2051 = (1.092548f * _e2043);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1269.y), (0.488603f * _e2047), (0.488603f * _e2043), (_e2051 * _e1269.y), ((1.092548f * _e1269.y) * _e2047), (0.315392f * (((3f * _e2047) * _e2047) - 1f)), (_e2051 * _e2047), (0.546274f * ((_e2043 * _e2043) - (_e1269.y * _e1269.y))));
            phi_25627_ = vec3<f32>(0f, 0f, 0f);
            phi_25626_ = 0i;
            loop {
                let _e2066 = phi_25627_;
                let _e2068 = phi_25626_;
                local_48 = _e2066;
                if (_e2068 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2072 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2068, 0i)), 0i);
                    let _e2075 = local_21[_e2068];
                    phi_25627_ = (_e2066 + (_e2072.xyz * _e2075));
                    phi_25626_ = (_e2068 + 1i);
                }
            }
            let _e2080 = local_48;
            let _e2084 = global.member_29[1u];
            phi_25628_ = (max(_e2080, vec3<f32>(0f, 0f, 0f)) * _e2084);
        } else {
            let _e2087 = global.member_9;
            let _e2090 = global.member_8;
            let _e2099 = global.member_8[3u];
            phi_25628_ = (mix(_e2087.xyz, _e2090.xyz, vec3(((_e1269.y * 0.5f) + 0.5f))) * _e2099);
        }
        let _e2102 = phi_25628_;
        let _e2108 = ((_e1919 * ((_e2102 * _e2013) + ((_e1926 * max(_e2015, 0f)) * _e1917))) + ((_e1926 * ((pow(max(dot(_e1269, _e1281), 0f), _e2022) * _e2026) * step(0f, _e2015))) * _e1917));
        let _e2111 = global.member_34[1u];
        phi_25655_ = _e2108;
        if (_e2111 > 0.5f) {
            if _e2034 {
                let _e2114 = global.member_29;
                let _e2121 = ((_e2114.z * _e1269.x) - (_e2114.w * _e1269.z));
                let _e2125 = ((_e2114.w * _e1269.x) + (_e2114.z * _e1269.z));
                let _e2129 = (1.092548f * _e2121);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1269.y), (0.488603f * _e2125), (0.488603f * _e2121), (_e2129 * _e1269.y), ((1.092548f * _e1269.y) * _e2125), (0.315392f * (((3f * _e2125) * _e2125) - 1f)), (_e2129 * _e2125), (0.546274f * ((_e2121 * _e2121) - (_e1269.y * _e1269.y))));
                phi_25638_ = vec3<f32>(0f, 0f, 0f);
                phi_25637_ = 0i;
                loop {
                    let _e2144 = phi_25638_;
                    let _e2146 = phi_25637_;
                    local_49 = _e2144;
                    if (_e2146 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2150 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2146, 0i)), 0i);
                        let _e2153 = local_20[_e2146];
                        phi_25638_ = (_e2144 + (_e2150.xyz * _e2153));
                        phi_25637_ = (_e2146 + 1i);
                    }
                }
                let _e2158 = local_49;
                let _e2162 = global.member_29[1u];
                phi_25639_ = (max(_e2158, vec3<f32>(0f, 0f, 0f)) * _e2162);
            } else {
                let _e2165 = global.member_9;
                let _e2168 = global.member_8;
                let _e2177 = global.member_8[3u];
                phi_25639_ = (mix(_e2165.xyz, _e2168.xyz, vec3(((_e1269.y * 0.5f) + 0.5f))) * _e2177);
            }
            let _e2180 = phi_25639_;
            let _e2184 = global.member_34[0u];
            phi_25645_ = _e2180;
            phi_25644_ = 0i;
            loop {
                let _e2187 = phi_25645_;
                let _e2189 = phi_25644_;
                local_50 = _e2187;
                if (_e2189 < i32(_e2111)) {
                    let _e2192 = (8i * (i32(_e2184) + _e2189));
                    let _e2196 = global_4.member[(_e2192 + 3i)];
                    let _e2197 = bitcast<vec4<f32>>(_e2196);
                    let _e2200 = global_4.member[_e2192];
                    let _e2201 = bitcast<vec4<f32>>(_e2200);
                    let _e2205 = global_4.member[(_e2192 + 1i)];
                    let _e2206 = bitcast<vec4<f32>>(_e2205);
                    let _e2210 = global_4.member[(_e2192 + 2i)];
                    let _e2211 = bitcast<vec4<f32>>(_e2210);
                    let _e2212 = _e2201.xyz;
                    let _e2216 = _e2206.xyz;
                    let _e2220 = _e2211.xyz;
                    let _e2224 = vec3<f32>((dot(_e2212, _e1277) + _e2201.w), (dot(_e2216, _e1277) + _e2206.w), (dot(_e2220, _e1277) + _e2211.w));
                    let _e2225 = _e2197.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2229 = (_e2225 - abs(_e2224));
                            let _e2234 = min(_e2229.x, min(_e2229.y, _e2229.z));
                            if (_e2234 <= 0f) {
                                phi_26106_ = 0f;
                                break;
                            }
                            if (_e2197.w <= 0f) {
                                phi_26106_ = 1f;
                                break;
                            }
                            let _e2238 = min((_e2234 / _e2197.w), 1f);
                            phi_26106_ = ((_e2238 * _e2238) * (3f - (2f * _e2238)));
                            break;
                        }
                    }
                    let _e2244 = phi_26106_;
                    if (_e2244 <= 0f) {
                        phi_26143_ = _e2187;
                        continue;
                    }
                    let _e2249 = global_4.member[(_e2192 + 4i)];
                    let _e2251 = bitcast<vec4<f32>>(_e2249).xyz;
                    let _e2255 = global_4.member[(_e2192 + 5i)];
                    let _e2256 = bitcast<vec4<f32>>(_e2255);
                    let _e2261 = global_4.member[(_e2192 + 6i)][0u];
                    let _e2262 = bitcast<i32>(_e2261);
                    let _e2263 = dot(_e2212, _e1269);
                    let _e2264 = dot(_e2216, _e1269);
                    let _e2265 = dot(_e2220, _e1269);
                    let _e2266 = vec3<f32>(_e2263, _e2264, _e2265);
                    let _e2272 = ((_e1277 + (_e1269 * _e2256.x)) + (_e1279 * _e2256.y));
                    let _e2287 = clamp(((((vec3<f32>((dot(_e2212, _e2272) + _e2201.w), (dot(_e2216, _e2272) + _e2206.w), (dot(_e2220, _e2272) + _e2211.w)) + _e2225) / max((_e2225 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2251) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2251 - vec3<f32>(1f, 1f, 1f)));
                    let _e2288 = vec3<i32>(_e2251);
                    let _e2292 = min(vec3<i32>(_e2287), max((_e2288 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2294 = (_e2287 - vec3<f32>(_e2292));
                    let _e2295 = (0.488603f * _e2264);
                    let _e2296 = (0.488603f * _e2265);
                    let _e2297 = (0.488603f * _e2263);
                    let _e2298 = (1.092548f * _e2263);
                    let _e2299 = (_e2298 * _e2264);
                    let _e2301 = ((1.092548f * _e2264) * _e2265);
                    let _e2305 = (0.315392f * (((3f * _e2265) * _e2265) - 1f));
                    let _e2306 = (_e2298 * _e2265);
                    let _e2310 = (0.546274f * ((_e2263 * _e2263) - (_e2264 * _e2264)));
                    let _e2311 = (_e2288 - vec3<i32>(1i, 1i, 1i));
                    let _e2312 = min(_e2292, _e2311);
                    let _e2323 = (_e2262 + ((_e2312.x + (_e2288.x * (_e2312.y + (_e2288.y * _e2312.z)))) * 4i));
                    let _e2324 = (vec3<f32>(1f, 1f, 1f) - _e2294);
                    let _e2331 = ((((((vec3<f32>(_e2312) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2251) * _e2225) * 2f) - _e2225) - _e2224);
                    let _e2337 = (dot((_e2331 * inverseSqrt(max(dot(_e2331, _e2331), 0.0000000001f))), _e2266) + 1f);
                    let _e2340 = (_e2324.x * _e2324.y);
                    let _e2347 = (_e2323 + 3i);
                    let _e2351 = global_4.member[_e2347][1u];
                    let _e2356 = (((_e2340 * _e2324.z) * ((0.25f * (_e2337 * _e2337)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2351).y > 0.5f)));
                    let _e2359 = global_4.member[_e2323];
                    let _e2363 = global_4.member[(_e2323 + 1i)];
                    let _e2367 = global_4.member[(_e2323 + 2i)];
                    let _e2370 = global_4.member[_e2347];
                    let _e2372 = unpack2x16float(_e2359.x);
                    let _e2374 = unpack2x16float(_e2359.y);
                    let _e2376 = unpack2x16float(_e2359.z);
                    let _e2378 = unpack2x16float(_e2359.w);
                    let _e2380 = unpack2x16float(_e2363.x);
                    let _e2382 = unpack2x16float(_e2363.y);
                    let _e2384 = unpack2x16float(_e2363.z);
                    let _e2386 = unpack2x16float(_e2363.w);
                    let _e2388 = unpack2x16float(_e2367.x);
                    let _e2390 = unpack2x16float(_e2367.y);
                    let _e2392 = unpack2x16float(_e2367.z);
                    let _e2394 = unpack2x16float(_e2367.w);
                    let _e2396 = unpack2x16float(_e2370.x);
                    let _e2452 = ((((((((((vec3<f32>(_e2372.x, _e2372.y, _e2374.x) * 0.282095f) + (vec3<f32>(_e2374.y, _e2376.x, _e2376.y) * _e2295)) + (vec3<f32>(_e2378.x, _e2378.y, _e2380.x) * _e2296)) + (vec3<f32>(_e2380.y, _e2382.x, _e2382.y) * _e2297)) + (vec3<f32>(_e2384.x, _e2384.y, _e2386.x) * _e2299)) + (vec3<f32>(_e2386.y, _e2388.x, _e2388.y) * _e2301)) + (vec3<f32>(_e2390.x, _e2390.y, _e2392.x) * _e2305)) + (vec3<f32>(_e2392.y, _e2394.x, _e2394.y) * _e2306)) + (vec3<f32>(_e2396.x, _e2396.y, unpack2x16float(_e2370.y).x) * _e2310)) * _e2356);
                    let _e2458 = min((_e2292 + vec3<i32>(1i, 0i, 0i)), _e2311);
                    let _e2467 = (_e2262 + ((_e2458.x + (_e2288.x * (_e2458.y + (_e2288.y * _e2458.z)))) * 4i));
                    let _e2474 = ((((((vec3<f32>(_e2458) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2251) * _e2225) * 2f) - _e2225) - _e2224);
                    let _e2480 = (dot((_e2474 * inverseSqrt(max(dot(_e2474, _e2474), 0.0000000001f))), _e2266) + 1f);
                    let _e2482 = (_e2294.x * _e2324.y);
                    let _e2488 = (_e2467 + 3i);
                    let _e2492 = global_4.member[_e2488][1u];
                    let _e2497 = (((_e2482 * _e2324.z) * ((0.25f * (_e2480 * _e2480)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2492).y > 0.5f)));
                    let _e2500 = global_4.member[_e2467];
                    let _e2504 = global_4.member[(_e2467 + 1i)];
                    let _e2508 = global_4.member[(_e2467 + 2i)];
                    let _e2511 = global_4.member[_e2488];
                    let _e2513 = unpack2x16float(_e2500.x);
                    let _e2515 = unpack2x16float(_e2500.y);
                    let _e2517 = unpack2x16float(_e2500.z);
                    let _e2519 = unpack2x16float(_e2500.w);
                    let _e2521 = unpack2x16float(_e2504.x);
                    let _e2523 = unpack2x16float(_e2504.y);
                    let _e2525 = unpack2x16float(_e2504.z);
                    let _e2527 = unpack2x16float(_e2504.w);
                    let _e2529 = unpack2x16float(_e2508.x);
                    let _e2531 = unpack2x16float(_e2508.y);
                    let _e2533 = unpack2x16float(_e2508.z);
                    let _e2535 = unpack2x16float(_e2508.w);
                    let _e2537 = unpack2x16float(_e2511.x);
                    let _e2593 = ((((((((((vec3<f32>(_e2513.x, _e2513.y, _e2515.x) * 0.282095f) + (vec3<f32>(_e2515.y, _e2517.x, _e2517.y) * _e2295)) + (vec3<f32>(_e2519.x, _e2519.y, _e2521.x) * _e2296)) + (vec3<f32>(_e2521.y, _e2523.x, _e2523.y) * _e2297)) + (vec3<f32>(_e2525.x, _e2525.y, _e2527.x) * _e2299)) + (vec3<f32>(_e2527.y, _e2529.x, _e2529.y) * _e2301)) + (vec3<f32>(_e2531.x, _e2531.y, _e2533.x) * _e2305)) + (vec3<f32>(_e2533.y, _e2535.x, _e2535.y) * _e2306)) + (vec3<f32>(_e2537.x, _e2537.y, unpack2x16float(_e2511.y).x) * _e2310)) * _e2497);
                    let _e2600 = min((_e2292 + vec3<i32>(0i, 1i, 0i)), _e2311);
                    let _e2609 = (_e2262 + ((_e2600.x + (_e2288.x * (_e2600.y + (_e2288.y * _e2600.z)))) * 4i));
                    let _e2616 = ((((((vec3<f32>(_e2600) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2251) * _e2225) * 2f) - _e2225) - _e2224);
                    let _e2622 = (dot((_e2616 * inverseSqrt(max(dot(_e2616, _e2616), 0.0000000001f))), _e2266) + 1f);
                    let _e2624 = (_e2324.x * _e2294.y);
                    let _e2630 = (_e2609 + 3i);
                    let _e2634 = global_4.member[_e2630][1u];
                    let _e2639 = (((_e2624 * _e2324.z) * ((0.25f * (_e2622 * _e2622)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2634).y > 0.5f)));
                    let _e2642 = global_4.member[_e2609];
                    let _e2646 = global_4.member[(_e2609 + 1i)];
                    let _e2650 = global_4.member[(_e2609 + 2i)];
                    let _e2653 = global_4.member[_e2630];
                    let _e2655 = unpack2x16float(_e2642.x);
                    let _e2657 = unpack2x16float(_e2642.y);
                    let _e2659 = unpack2x16float(_e2642.z);
                    let _e2661 = unpack2x16float(_e2642.w);
                    let _e2663 = unpack2x16float(_e2646.x);
                    let _e2665 = unpack2x16float(_e2646.y);
                    let _e2667 = unpack2x16float(_e2646.z);
                    let _e2669 = unpack2x16float(_e2646.w);
                    let _e2671 = unpack2x16float(_e2650.x);
                    let _e2673 = unpack2x16float(_e2650.y);
                    let _e2675 = unpack2x16float(_e2650.z);
                    let _e2677 = unpack2x16float(_e2650.w);
                    let _e2679 = unpack2x16float(_e2653.x);
                    let _e2735 = ((((((((((vec3<f32>(_e2655.x, _e2655.y, _e2657.x) * 0.282095f) + (vec3<f32>(_e2657.y, _e2659.x, _e2659.y) * _e2295)) + (vec3<f32>(_e2661.x, _e2661.y, _e2663.x) * _e2296)) + (vec3<f32>(_e2663.y, _e2665.x, _e2665.y) * _e2297)) + (vec3<f32>(_e2667.x, _e2667.y, _e2669.x) * _e2299)) + (vec3<f32>(_e2669.y, _e2671.x, _e2671.y) * _e2301)) + (vec3<f32>(_e2673.x, _e2673.y, _e2675.x) * _e2305)) + (vec3<f32>(_e2675.y, _e2677.x, _e2677.y) * _e2306)) + (vec3<f32>(_e2679.x, _e2679.y, unpack2x16float(_e2653.y).x) * _e2310)) * _e2639);
                    let _e2742 = min((_e2292 + vec3<i32>(1i, 1i, 0i)), _e2311);
                    let _e2751 = (_e2262 + ((_e2742.x + (_e2288.x * (_e2742.y + (_e2288.y * _e2742.z)))) * 4i));
                    let _e2758 = ((((((vec3<f32>(_e2742) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2251) * _e2225) * 2f) - _e2225) - _e2224);
                    let _e2764 = (dot((_e2758 * inverseSqrt(max(dot(_e2758, _e2758), 0.0000000001f))), _e2266) + 1f);
                    let _e2765 = (_e2294.x * _e2294.y);
                    let _e2771 = (_e2751 + 3i);
                    let _e2775 = global_4.member[_e2771][1u];
                    let _e2780 = (((_e2765 * _e2324.z) * ((0.25f * (_e2764 * _e2764)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2775).y > 0.5f)));
                    let _e2783 = global_4.member[_e2751];
                    let _e2787 = global_4.member[(_e2751 + 1i)];
                    let _e2791 = global_4.member[(_e2751 + 2i)];
                    let _e2794 = global_4.member[_e2771];
                    let _e2796 = unpack2x16float(_e2783.x);
                    let _e2798 = unpack2x16float(_e2783.y);
                    let _e2800 = unpack2x16float(_e2783.z);
                    let _e2802 = unpack2x16float(_e2783.w);
                    let _e2804 = unpack2x16float(_e2787.x);
                    let _e2806 = unpack2x16float(_e2787.y);
                    let _e2808 = unpack2x16float(_e2787.z);
                    let _e2810 = unpack2x16float(_e2787.w);
                    let _e2812 = unpack2x16float(_e2791.x);
                    let _e2814 = unpack2x16float(_e2791.y);
                    let _e2816 = unpack2x16float(_e2791.z);
                    let _e2818 = unpack2x16float(_e2791.w);
                    let _e2820 = unpack2x16float(_e2794.x);
                    let _e2876 = ((((((((((vec3<f32>(_e2796.x, _e2796.y, _e2798.x) * 0.282095f) + (vec3<f32>(_e2798.y, _e2800.x, _e2800.y) * _e2295)) + (vec3<f32>(_e2802.x, _e2802.y, _e2804.x) * _e2296)) + (vec3<f32>(_e2804.y, _e2806.x, _e2806.y) * _e2297)) + (vec3<f32>(_e2808.x, _e2808.y, _e2810.x) * _e2299)) + (vec3<f32>(_e2810.y, _e2812.x, _e2812.y) * _e2301)) + (vec3<f32>(_e2814.x, _e2814.y, _e2816.x) * _e2305)) + (vec3<f32>(_e2816.y, _e2818.x, _e2818.y) * _e2306)) + (vec3<f32>(_e2820.x, _e2820.y, unpack2x16float(_e2794.y).x) * _e2310)) * _e2780);
                    let _e2883 = min((_e2292 + vec3<i32>(0i, 0i, 1i)), _e2311);
                    let _e2892 = (_e2262 + ((_e2883.x + (_e2288.x * (_e2883.y + (_e2288.y * _e2883.z)))) * 4i));
                    let _e2899 = ((((((vec3<f32>(_e2883) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2251) * _e2225) * 2f) - _e2225) - _e2224);
                    let _e2905 = (dot((_e2899 * inverseSqrt(max(dot(_e2899, _e2899), 0.0000000001f))), _e2266) + 1f);
                    let _e2912 = (_e2892 + 3i);
                    let _e2916 = global_4.member[_e2912][1u];
                    let _e2921 = (((_e2340 * _e2294.z) * ((0.25f * (_e2905 * _e2905)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2916).y > 0.5f)));
                    let _e2924 = global_4.member[_e2892];
                    let _e2928 = global_4.member[(_e2892 + 1i)];
                    let _e2932 = global_4.member[(_e2892 + 2i)];
                    let _e2935 = global_4.member[_e2912];
                    let _e2937 = unpack2x16float(_e2924.x);
                    let _e2939 = unpack2x16float(_e2924.y);
                    let _e2941 = unpack2x16float(_e2924.z);
                    let _e2943 = unpack2x16float(_e2924.w);
                    let _e2945 = unpack2x16float(_e2928.x);
                    let _e2947 = unpack2x16float(_e2928.y);
                    let _e2949 = unpack2x16float(_e2928.z);
                    let _e2951 = unpack2x16float(_e2928.w);
                    let _e2953 = unpack2x16float(_e2932.x);
                    let _e2955 = unpack2x16float(_e2932.y);
                    let _e2957 = unpack2x16float(_e2932.z);
                    let _e2959 = unpack2x16float(_e2932.w);
                    let _e2961 = unpack2x16float(_e2935.x);
                    let _e3017 = ((((((((((vec3<f32>(_e2937.x, _e2937.y, _e2939.x) * 0.282095f) + (vec3<f32>(_e2939.y, _e2941.x, _e2941.y) * _e2295)) + (vec3<f32>(_e2943.x, _e2943.y, _e2945.x) * _e2296)) + (vec3<f32>(_e2945.y, _e2947.x, _e2947.y) * _e2297)) + (vec3<f32>(_e2949.x, _e2949.y, _e2951.x) * _e2299)) + (vec3<f32>(_e2951.y, _e2953.x, _e2953.y) * _e2301)) + (vec3<f32>(_e2955.x, _e2955.y, _e2957.x) * _e2305)) + (vec3<f32>(_e2957.y, _e2959.x, _e2959.y) * _e2306)) + (vec3<f32>(_e2961.x, _e2961.y, unpack2x16float(_e2935.y).x) * _e2310)) * _e2921);
                    let _e3024 = min((_e2292 + vec3<i32>(1i, 0i, 1i)), _e2311);
                    let _e3033 = (_e2262 + ((_e3024.x + (_e2288.x * (_e3024.y + (_e2288.y * _e3024.z)))) * 4i));
                    let _e3040 = ((((((vec3<f32>(_e3024) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2251) * _e2225) * 2f) - _e2225) - _e2224);
                    let _e3046 = (dot((_e3040 * inverseSqrt(max(dot(_e3040, _e3040), 0.0000000001f))), _e2266) + 1f);
                    let _e3052 = (_e3033 + 3i);
                    let _e3056 = global_4.member[_e3052][1u];
                    let _e3061 = (((_e2482 * _e2294.z) * ((0.25f * (_e3046 * _e3046)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3056).y > 0.5f)));
                    let _e3064 = global_4.member[_e3033];
                    let _e3068 = global_4.member[(_e3033 + 1i)];
                    let _e3072 = global_4.member[(_e3033 + 2i)];
                    let _e3075 = global_4.member[_e3052];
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
                    let _e3157 = ((((((((((vec3<f32>(_e3077.x, _e3077.y, _e3079.x) * 0.282095f) + (vec3<f32>(_e3079.y, _e3081.x, _e3081.y) * _e2295)) + (vec3<f32>(_e3083.x, _e3083.y, _e3085.x) * _e2296)) + (vec3<f32>(_e3085.y, _e3087.x, _e3087.y) * _e2297)) + (vec3<f32>(_e3089.x, _e3089.y, _e3091.x) * _e2299)) + (vec3<f32>(_e3091.y, _e3093.x, _e3093.y) * _e2301)) + (vec3<f32>(_e3095.x, _e3095.y, _e3097.x) * _e2305)) + (vec3<f32>(_e3097.y, _e3099.x, _e3099.y) * _e2306)) + (vec3<f32>(_e3101.x, _e3101.y, unpack2x16float(_e3075.y).x) * _e2310)) * _e3061);
                    let _e3164 = min((_e2292 + vec3<i32>(0i, 1i, 1i)), _e2311);
                    let _e3173 = (_e2262 + ((_e3164.x + (_e2288.x * (_e3164.y + (_e2288.y * _e3164.z)))) * 4i));
                    let _e3180 = ((((((vec3<f32>(_e3164) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2251) * _e2225) * 2f) - _e2225) - _e2224);
                    let _e3186 = (dot((_e3180 * inverseSqrt(max(dot(_e3180, _e3180), 0.0000000001f))), _e2266) + 1f);
                    let _e3192 = (_e3173 + 3i);
                    let _e3196 = global_4.member[_e3192][1u];
                    let _e3201 = (((_e2624 * _e2294.z) * ((0.25f * (_e3186 * _e3186)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3196).y > 0.5f)));
                    let _e3204 = global_4.member[_e3173];
                    let _e3208 = global_4.member[(_e3173 + 1i)];
                    let _e3212 = global_4.member[(_e3173 + 2i)];
                    let _e3215 = global_4.member[_e3192];
                    let _e3217 = unpack2x16float(_e3204.x);
                    let _e3219 = unpack2x16float(_e3204.y);
                    let _e3221 = unpack2x16float(_e3204.z);
                    let _e3223 = unpack2x16float(_e3204.w);
                    let _e3225 = unpack2x16float(_e3208.x);
                    let _e3227 = unpack2x16float(_e3208.y);
                    let _e3229 = unpack2x16float(_e3208.z);
                    let _e3231 = unpack2x16float(_e3208.w);
                    let _e3233 = unpack2x16float(_e3212.x);
                    let _e3235 = unpack2x16float(_e3212.y);
                    let _e3237 = unpack2x16float(_e3212.z);
                    let _e3239 = unpack2x16float(_e3212.w);
                    let _e3241 = unpack2x16float(_e3215.x);
                    let _e3297 = ((((((((((vec3<f32>(_e3217.x, _e3217.y, _e3219.x) * 0.282095f) + (vec3<f32>(_e3219.y, _e3221.x, _e3221.y) * _e2295)) + (vec3<f32>(_e3223.x, _e3223.y, _e3225.x) * _e2296)) + (vec3<f32>(_e3225.y, _e3227.x, _e3227.y) * _e2297)) + (vec3<f32>(_e3229.x, _e3229.y, _e3231.x) * _e2299)) + (vec3<f32>(_e3231.y, _e3233.x, _e3233.y) * _e2301)) + (vec3<f32>(_e3235.x, _e3235.y, _e3237.x) * _e2305)) + (vec3<f32>(_e3237.y, _e3239.x, _e3239.y) * _e2306)) + (vec3<f32>(_e3241.x, _e3241.y, unpack2x16float(_e3215.y).x) * _e2310)) * _e3201);
                    let _e3304 = min((_e2292 + vec3<i32>(1i, 1i, 1i)), _e2311);
                    let _e3313 = (_e2262 + ((_e3304.x + (_e2288.x * (_e3304.y + (_e2288.y * _e3304.z)))) * 4i));
                    let _e3320 = ((((((vec3<f32>(_e3304) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2251) * _e2225) * 2f) - _e2225) - _e2224);
                    let _e3326 = (dot((_e3320 * inverseSqrt(max(dot(_e3320, _e3320), 0.0000000001f))), _e2266) + 1f);
                    let _e3332 = (_e3313 + 3i);
                    let _e3336 = global_4.member[_e3332][1u];
                    let _e3341 = (((_e2765 * _e2294.z) * ((0.25f * (_e3326 * _e3326)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3336).y > 0.5f)));
                    let _e3344 = global_4.member[_e3313];
                    let _e3348 = global_4.member[(_e3313 + 1i)];
                    let _e3352 = global_4.member[(_e3313 + 2i)];
                    let _e3355 = global_4.member[_e3332];
                    let _e3357 = unpack2x16float(_e3344.x);
                    let _e3359 = unpack2x16float(_e3344.y);
                    let _e3361 = unpack2x16float(_e3344.z);
                    let _e3363 = unpack2x16float(_e3344.w);
                    let _e3365 = unpack2x16float(_e3348.x);
                    let _e3367 = unpack2x16float(_e3348.y);
                    let _e3369 = unpack2x16float(_e3348.z);
                    let _e3371 = unpack2x16float(_e3348.w);
                    let _e3373 = unpack2x16float(_e3352.x);
                    let _e3375 = unpack2x16float(_e3352.y);
                    let _e3377 = unpack2x16float(_e3352.z);
                    let _e3379 = unpack2x16float(_e3352.w);
                    let _e3381 = unpack2x16float(_e3355.x);
                    let _e3437 = ((((((((((vec3<f32>(_e3357.x, _e3357.y, _e3359.x) * 0.282095f) + (vec3<f32>(_e3359.y, _e3361.x, _e3361.y) * _e2295)) + (vec3<f32>(_e3363.x, _e3363.y, _e3365.x) * _e2296)) + (vec3<f32>(_e3365.y, _e3367.x, _e3367.y) * _e2297)) + (vec3<f32>(_e3369.x, _e3369.y, _e3371.x) * _e2299)) + (vec3<f32>(_e3371.y, _e3373.x, _e3373.y) * _e2301)) + (vec3<f32>(_e3375.x, _e3375.y, _e3377.x) * _e2305)) + (vec3<f32>(_e3377.y, _e3379.x, _e3379.y) * _e2306)) + (vec3<f32>(_e3381.x, _e3381.y, unpack2x16float(_e3355.y).x) * _e2310)) * _e3341);
                    let _e3442 = (((((((vec4<f32>(_e2452.x, _e2452.y, _e2452.z, _e2356) + vec4<f32>(_e2593.x, _e2593.y, _e2593.z, _e2497)) + vec4<f32>(_e2735.x, _e2735.y, _e2735.z, _e2639)) + vec4<f32>(_e2876.x, _e2876.y, _e2876.z, _e2780)) + vec4<f32>(_e3017.x, _e3017.y, _e3017.z, _e2921)) + vec4<f32>(_e3157.x, _e3157.y, _e3157.z, _e3061)) + vec4<f32>(_e3297.x, _e3297.y, _e3297.z, _e3201)) + vec4<f32>(_e3437.x, _e3437.y, _e3437.z, _e3341));
                    phi_26144_ = _e2187;
                    if (_e3442.w > 0.00001f) {
                        phi_26144_ = mix(_e2187, ((max(_e3442.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3442.w)) * _e2256.z), vec3(_e2244));
                    }
                    let _e3454 = phi_26144_;
                    phi_26143_ = _e3454;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3456 = phi_26143_;
                    phi_25645_ = _e3456;
                    phi_25644_ = (_e2189 + 1i);
                }
            }
            let _e3459 = local_50;
            phi_25655_ = (_e2108 + ((_e1919 * (_e3459 - _e2180)) * _e2013));
        }
        let _e3465 = phi_25655_;
        let _e3468 = global.member_13[3u];
        phi_25654_ = _e3465;
        if (_e3468 > 0.5f) {
            let _e3471 = global.member_11;
            let _e3476 = global.member_11[3u];
            let _e3478 = global_3;
            let _e3479 = _e3478.xy;
            let _e3481 = global.member_12;
            let _e3486 = global.member_13;
            let _e3489 = clamp(floor((_e3479 * _e3481.xy)), vec2<f32>(0f, 0f), (_e3486.xy - vec2<f32>(1f, 1f)));
            let _e3494 = global.member_12[2u];
            let _e3498 = global.member_12[3u];
            let _e3503 = global.member_13[2u];
            let _e3508 = global.member_13[1u];
            let _e3514 = global.member_13[0u];
            let _e3518 = u32(((((clamp(floor(((log2(max((dot(_e3471.xyz, _e1277) + _e3476), 0.000001f)) * _e3494) + _e3498)), 0f, (_e3503 - 1f)) * _e3508) + _e3489.y) * _e3514) + _e3489.x));
            let _e3525 = global_21.member[(_e3518 >> bitcast<u32>(2i))][(_e3518 & 3u)];
            let _e3526 = (_e3525 & 65535u);
            phi_25656_ = _e3465;
            phi_25652_ = _e3526;
            loop {
                let _e3530 = phi_25656_;
                let _e3532 = phi_25652_;
                local_77 = _e3530;
                if (_e3532 < (_e3526 + (_e3525 >> bitcast<u32>(16i)))) {
                    let _e3535 = (_e3532 / 3u);
                    let _e3542 = global_22.member[(_e3535 >> bitcast<u32>(2i))][(_e3535 & 3u)];
                    let _e3548 = ((_e3542 >> bitcast<u32>(((_e3532 - (_e3535 * 3u)) * 10u))) & 1023u);
                    let _e3551 = global_17.member[_e3548];
                    let _e3553 = (_e3551.xyz - _e1277);
                    let _e3554 = dot(_e3553, _e3553);
                    let _e3556 = (_e3554 * _e3551.w);
                    let _e3559 = clamp((1f - (_e3556 * _e3556)), 0f, 1f);
                    let _e3562 = (_e3553 * inverseSqrt(max(_e3554, 0.00000001f)));
                    let _e3565 = global_19.member[_e3548];
                    let _e3568 = global_20.member[_e3548];
                    let _e3576 = clamp(((dot(-(_e3562), _e3568.xyz) * _e3565.w) + _e3568.w), 0f, 1f);
                    let _e3583 = (_e3565.xyz * ((((_e3559 * _e3559) * _e3576) * _e3576) / max(_e3554, 0.0001f)));
                    phi_26063_ = _e3583;
                    if _e1287 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3587 = global.member_21[2u];
                                let _e3588 = u32(_e3587);
                                if (_e3548 < _e3588) {
                                    let _e3592 = global.member_26[_e3548];
                                    let _e3595 = global.member_15[_e3548];
                                    let _e3604 = (_e3592.z * max((_e3595 * vec4<f32>(_e1277.x, _e1277.y, _e1277.z, 1f)).w, 0f));
                                    let _e3607 = global.member_25[0u];
                                    let _e3613 = global.member_25[1u];
                                    let _e3616 = ((_e1277 + (_e1284 * (_e3604 * _e3607))) + (_e3562 * (_e3604 * _e3613)));
                                    let _e3621 = (_e3595 * vec4<f32>(_e3616.x, _e3616.y, _e3616.z, 1f));
                                    if (_e3621.w <= 0f) {
                                        phi_26000_ = 1f;
                                        break;
                                    }
                                    let _e3626 = (_e3621.xyz / vec3(_e3621.w));
                                    let _e3628 = (_e3626.x < 0f);
                                    phi_11724_ = _e3628;
                                    if !(_e3628) {
                                        phi_11724_ = (_e3626.x > 1f);
                                    }
                                    let _e3632 = phi_11724_;
                                    phi_11731_ = _e3632;
                                    if !(_e3632) {
                                        phi_11731_ = (_e3626.y < 0f);
                                    }
                                    let _e3637 = phi_11731_;
                                    phi_11738_ = _e3637;
                                    if !(_e3637) {
                                        phi_11738_ = (_e3626.y > 1f);
                                    }
                                    let _e3642 = phi_11738_;
                                    phi_11745_ = _e3642;
                                    if !(_e3642) {
                                        phi_11745_ = (_e3626.z > 1f);
                                    }
                                    let _e3647 = phi_11745_;
                                    if _e3647 {
                                        phi_26000_ = 1f;
                                        break;
                                    }
                                    let _e3650 = _e3592.xy;
                                    let _e3652 = global.member_23;
                                    let _e3653 = _e3652.zw;
                                    let _e3656 = global.member_25[3u];
                                    let _e3658 = (_e3650 + (_e3626.xy * _e3653));
                                    let _e3660 = global.member_22;
                                    let _e3661 = _e3660.xy;
                                    let _e3662 = (_e3661 * 0.5f);
                                    let _e3663 = (_e3650 + _e3662);
                                    let _e3665 = ((_e3650 + _e3653) - _e3662);
                                    let _e3670 = vec4<f32>(_e3663.x, _e3663.y, _e3665.x, _e3665.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3674 = global.member_25[2u];
                                            let _e3675 = i32(_e3674);
                                            if (_e3675 > 0i) {
                                                let _e3682 = (fract((52.982918f * fract(dot(_e3479, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_25999_ = vec2<f32>(cos(_e3682), sin(_e3682));
                                                phi_25997_ = 0f;
                                                phi_25996_ = 0f;
                                                phi_25995_ = 0i;
                                                loop {
                                                    let _e3689 = phi_25999_;
                                                    let _e3691 = phi_25997_;
                                                    let _e3693 = phi_25996_;
                                                    let _e3695 = phi_25995_;
                                                    local_51 = _e3693;
                                                    local_52 = _e3691;
                                                    if (_e3695 < _e3675) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3699 = ((f32(_e3695) + 0.5f) * (1f / f32(_e3675)));
                                                        let _e3703 = (1f - (0.5f * _e3699));
                                                        let _e3708 = clamp((_e3658 + ((_e3689 * sqrt(_e3699)) * (_e3661 * _e3656))), _e3670.xy, _e3670.zw);
                                                        let _e3713 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3708.x, _e3708.y, _e3626.z).xy, _e3626.z);
                                                        phi_25999_ = vec2<f32>(((_e3689.x * -0.7373688f) - (_e3689.y * 0.6754903f)), ((_e3689.x * 0.6754903f) + (_e3689.y * -0.7373688f)));
                                                        phi_25997_ = (_e3691 + _e3703);
                                                        phi_25996_ = (_e3693 + (_e3703 * _e3713));
                                                        phi_25995_ = (_e3695 + 1i);
                                                    }
                                                }
                                                let _e3728 = local_51;
                                                let _e3730 = local_52;
                                                phi_25998_ = (_e3728 / _e3730);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3735 = global.member_22[2u];
                                                    let _e3736 = i32(_e3735);
                                                    if (_e3736 <= 0i) {
                                                        let _e3740 = clamp(_e3658, _e3670.xy, _e3670.zw);
                                                        let _e3745 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3740.x, _e3740.y, _e3626.z).xy, _e3626.z);
                                                        phi_25994_ = _e3745;
                                                        break;
                                                    }
                                                    let _e3747 = ((_e3658 / _e3661) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3748 = floor(_e3747);
                                                    let _e3749 = (_e3747 - _e3748);
                                                    let _e3751 = (_e3736 == 1i);
                                                    if _e3751 {
                                                        let _e3752 = (_e3749 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e3752);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e3752);
                                                        let _e3758 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e3749) / _e3758) - vec2<f32>(1f, 1f));
                                                        let _e3762 = local_16[1i];
                                                        local_17[1i] = ((_e3749 / _e3762) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3766 = (_e3749 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e3766);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e3766);
                                                        let _e3774 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3749 * 2f)) / _e3774) - vec2<f32>(2f, 2f));
                                                        let _e3779 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e3749) / _e3779);
                                                        let _e3782 = local_16[2i];
                                                        local_17[2i] = ((_e3749 / _e3782) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3787 = select(3i, 2i, _e3751);
                                                    phi_25987_ = 0f;
                                                    phi_25984_ = 0i;
                                                    loop {
                                                        let _e3789 = phi_25987_;
                                                        let _e3791 = phi_25984_;
                                                        local_53 = _e3789;
                                                        if (_e3791 < _e3787) {
                                                            phi_25993_ = _e3789;
                                                            phi_25990_ = 0i;
                                                            loop {
                                                                let _e3794 = phi_25993_;
                                                                let _e3796 = phi_25990_;
                                                                local_75 = _e3794;
                                                                if (_e3796 < _e3787) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3800 = local_17[_e3796][0u];
                                                                    let _e3803 = local_17[_e3791][1u];
                                                                    let _e3809 = clamp((_e3661 * ((_e3748 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3800, _e3803))), _e3670.xy, _e3670.zw);
                                                                    let _e3812 = local_16[_e3796][0u];
                                                                    let _e3815 = local_16[_e3791][1u];
                                                                    let _e3821 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3809.x, _e3809.y, _e3626.z).xy, _e3626.z);
                                                                    phi_25993_ = (_e3794 + ((_e3812 * _e3815) * _e3821));
                                                                    phi_25990_ = (_e3796 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e8934 = local_75;
                                                            phi_25987_ = _e8934;
                                                            phi_25984_ = (_e3791 + 1i);
                                                        }
                                                    }
                                                    let _e3827 = local_53;
                                                    phi_25994_ = (_e3827 * select(0.0069444445f, 0.0625f, _e3751));
                                                    break;
                                                }
                                            }
                                            let _e3830 = phi_25994_;
                                            phi_25998_ = _e3830;
                                            break;
                                        }
                                    }
                                    let _e3832 = phi_25998_;
                                    phi_26000_ = _e3832;
                                    break;
                                }
                                let _e3833 = (_e3548 - _e3588);
                                let _e3836 = global.member_21[3u];
                                if (_e3833 >= u32(_e3836)) {
                                    phi_26000_ = 1f;
                                    break;
                                }
                                let _e3841 = global.member_27[_e3833];
                                let _e3844 = global.member_28[_e3833];
                                let _e3846 = _e3841.xyz;
                                let _e3849 = (_e3841.w * length((_e1277 - _e3846)));
                                let _e3852 = global.member_25[0u];
                                let _e3858 = global.member_25[1u];
                                let _e3862 = (((_e1277 + (_e1284 * (_e3849 * _e3852))) + (_e3562 * (_e3849 * _e3858))) - _e3846);
                                let _e3863 = abs(_e3862);
                                let _e3866 = (_e3863.x >= _e3863.y);
                                phi_11817_ = _e3866;
                                if _e3866 {
                                    phi_11817_ = (_e3863.x >= _e3863.z);
                                }
                                let _e3870 = phi_11817_;
                                if _e3870 {
                                    phi_25966_ = select(1i, 0i, (_e3862.x > 0f));
                                    phi_25964_ = _e3863.x;
                                } else {
                                    let _e3875 = (_e3863.y >= _e3863.z);
                                    if _e3875 {
                                        phi_25967_ = select(3i, 2i, (_e3862.y > 0f));
                                    } else {
                                        phi_25967_ = select(5i, 4i, (_e3862.z > 0f));
                                    }
                                    let _e3883 = phi_25967_;
                                    phi_25966_ = _e3883;
                                    phi_25964_ = select(_e3863.z, _e3863.y, _e3875);
                                }
                                let _e3886 = phi_25966_;
                                let _e3888 = phi_25964_;
                                if (_e3888 <= 0f) {
                                    phi_26000_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3891 = local_18[_e3886];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3894 = local_19[_e3886];
                                let _e3899 = global.member_24[2u];
                                let _e3902 = (vec2<f32>(dot(_e3862, _e3891), dot(_e3862, _e3894)) / vec2((_e3888 * _e3899)));
                                let _e3906 = (_e3844.z + (_e3844.w / _e3888));
                                if (_e3906 > 1f) {
                                    phi_26000_ = 1f;
                                    break;
                                }
                                let _e3921 = global.member_24;
                                let _e3922 = _e3921.xy;
                                let _e3924 = (_e3844.xy + (vec2<f32>(f32((_e3886 - (i32(floor((f32(_e3886) / f32(3i)))) * 3i))), f32((_e3886 / 3i))) * _e3922));
                                let _e3934 = global.member_25[3u];
                                let _e3936 = (_e3924 + (vec2<f32>((0.5f + (0.5f * _e3902.x)), (0.5f - (0.5f * _e3902.y))) * _e3922));
                                let _e3938 = global.member_22;
                                let _e3939 = _e3938.xy;
                                let _e3940 = (_e3939 * 0.5f);
                                let _e3941 = (_e3924 + _e3940);
                                let _e3943 = ((_e3924 + _e3922) - _e3940);
                                let _e3948 = vec4<f32>(_e3941.x, _e3941.y, _e3943.x, _e3943.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3952 = global.member_25[2u];
                                        let _e3953 = i32(_e3952);
                                        if (_e3953 > 0i) {
                                            let _e3960 = (fract((52.982918f * fract(dot(_e3479, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_25983_ = vec2<f32>(cos(_e3960), sin(_e3960));
                                            phi_25981_ = 0f;
                                            phi_25980_ = 0f;
                                            phi_25979_ = 0i;
                                            loop {
                                                let _e3967 = phi_25983_;
                                                let _e3969 = phi_25981_;
                                                let _e3971 = phi_25980_;
                                                let _e3973 = phi_25979_;
                                                local_54 = _e3971;
                                                local_55 = _e3969;
                                                if (_e3973 < _e3953) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3977 = ((f32(_e3973) + 0.5f) * (1f / f32(_e3953)));
                                                    let _e3981 = (1f - (0.5f * _e3977));
                                                    let _e3986 = clamp((_e3936 + ((_e3967 * sqrt(_e3977)) * (_e3939 * _e3934))), _e3948.xy, _e3948.zw);
                                                    let _e3991 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3986.x, _e3986.y, _e3906).xy, _e3906);
                                                    phi_25983_ = vec2<f32>(((_e3967.x * -0.7373688f) - (_e3967.y * 0.6754903f)), ((_e3967.x * 0.6754903f) + (_e3967.y * -0.7373688f)));
                                                    phi_25981_ = (_e3969 + _e3981);
                                                    phi_25980_ = (_e3971 + (_e3981 * _e3991));
                                                    phi_25979_ = (_e3973 + 1i);
                                                }
                                            }
                                            let _e4006 = local_54;
                                            let _e4008 = local_55;
                                            phi_25982_ = (_e4006 / _e4008);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4013 = global.member_22[2u];
                                                let _e4014 = i32(_e4013);
                                                if (_e4014 <= 0i) {
                                                    let _e4018 = clamp(_e3936, _e3948.xy, _e3948.zw);
                                                    let _e4023 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4018.x, _e4018.y, _e3906).xy, _e3906);
                                                    phi_25978_ = _e4023;
                                                    break;
                                                }
                                                let _e4025 = ((_e3936 / _e3939) + vec2<f32>(0.5f, 0.5f));
                                                let _e4026 = floor(_e4025);
                                                let _e4027 = (_e4025 - _e4026);
                                                let _e4029 = (_e4014 == 1i);
                                                if _e4029 {
                                                    let _e4030 = (_e4027 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4030);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4030);
                                                    let _e4036 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4027) / _e4036) - vec2<f32>(1f, 1f));
                                                    let _e4040 = local_14[1i];
                                                    local_15[1i] = ((_e4027 / _e4040) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4044 = (_e4027 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4044);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4044);
                                                    let _e4052 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4027 * 2f)) / _e4052) - vec2<f32>(2f, 2f));
                                                    let _e4057 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4027) / _e4057);
                                                    let _e4060 = local_14[2i];
                                                    local_15[2i] = ((_e4027 / _e4060) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4065 = select(3i, 2i, _e4029);
                                                phi_25971_ = 0f;
                                                phi_25968_ = 0i;
                                                loop {
                                                    let _e4067 = phi_25971_;
                                                    let _e4069 = phi_25968_;
                                                    local_56 = _e4067;
                                                    if (_e4069 < _e4065) {
                                                        phi_25977_ = _e4067;
                                                        phi_25974_ = 0i;
                                                        loop {
                                                            let _e4072 = phi_25977_;
                                                            let _e4074 = phi_25974_;
                                                            local_76 = _e4072;
                                                            if (_e4074 < _e4065) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4078 = local_15[_e4074][0u];
                                                                let _e4081 = local_15[_e4069][1u];
                                                                let _e4087 = clamp((_e3939 * ((_e4026 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4078, _e4081))), _e3948.xy, _e3948.zw);
                                                                let _e4090 = local_14[_e4074][0u];
                                                                let _e4093 = local_14[_e4069][1u];
                                                                let _e4099 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4087.x, _e4087.y, _e3906).xy, _e3906);
                                                                phi_25977_ = (_e4072 + ((_e4090 * _e4093) * _e4099));
                                                                phi_25974_ = (_e4074 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8953 = local_76;
                                                        phi_25971_ = _e8953;
                                                        phi_25968_ = (_e4069 + 1i);
                                                    }
                                                }
                                                let _e4105 = local_56;
                                                phi_25978_ = (_e4105 * select(0.0069444445f, 0.0625f, _e4029));
                                                break;
                                            }
                                        }
                                        let _e4108 = phi_25978_;
                                        phi_25982_ = _e4108;
                                        break;
                                    }
                                }
                                let _e4110 = phi_25982_;
                                phi_26000_ = _e4110;
                                break;
                            }
                        }
                        let _e4112 = phi_26000_;
                        phi_26063_ = (_e3583 * _e4112);
                    }
                    let _e4115 = phi_26063_;
                    let _e4116 = dot(_e1269, _e3562);
                    local_74 = (_e3530 + (((_e1919 * max(_e4116, 0f)) * _e4115) + (_e4115 * ((pow(max(dot(_e1269, normalize((_e3562 + _e1279))), 0f), _e2022) * _e2026) * step(0f, _e4116)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8920 = local_74;
                    phi_25656_ = _e8920;
                    phi_25652_ = (_e3532 + bitcast<u32>(1i));
                }
            }
            let _e8964 = local_77;
            phi_25654_ = _e8964;
        }
        let _e4134 = phi_25654_;
        phi_25653_ = _e4134;
    } else {
        if _e301 {
            phi_24740_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e451.x > 0f) {
                let _e4139 = textureSampleGrad(global_29, global_6, _e449, _e447.xy, _e447.zw);
                phi_24740_ = (_e4139 * _e451.x);
            }
            let _e4142 = phi_24740_;
            phi_24754_ = _e4142;
            if (_e451.y > 0f) {
                let _e4147 = textureSampleGrad(global_29, global_6, _e445, _e443.xy, _e443.zw);
                phi_24754_ = (_e4142 + (_e4147 * _e451.y));
            }
            let _e4151 = phi_24754_;
            phi_24755_ = _e4151;
            if (_e451.z > 0f) {
                let _e4156 = textureSampleGrad(global_29, global_6, _e441, _e439.xy, _e439.zw);
                phi_24755_ = (_e4151 + (_e4156 * _e451.z));
            }
            let _e4160 = phi_24755_;
            phi_24756_ = _e4160;
        } else {
            let _e4161 = textureSample(global_29, global_6, _e297);
            phi_24756_ = _e4161;
        }
        let _e4163 = phi_24756_;
        let _e4166 = global_9.member_4[0u];
        let _e4169 = clamp((_e4166 * _e4163.z), 0f, 1f);
        let _e4172 = global_9.member_4[1u];
        let _e4175 = clamp((_e4172 * _e4163.y), 0.045f, 1f);
        phi_24905_ = _e4169;
        phi_24887_ = _e4175;
        if (_e895 > 0f) {
            phi_24905_ = mix(_e4169, _e893.y, _e895);
            phi_24887_ = mix(_e4175, max(_e893.x, 0.045f), _e895);
        }
        let _e4183 = phi_24905_;
        let _e4185 = phi_24887_;
        let _e4186 = (_e4185 * _e4185);
        let _e4188 = (_e1919 * (1f - _e4183));
        let _e4190 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1919, vec3(_e4183));
        let _e4191 = (_e1260 > 0f);
        phi_24952_ = _e1269;
        if _e4191 {
            let _e4192 = dpdx(_e1277);
            let _e4193 = dpdy(_e1277);
            let _e4194 = cross(_e4192, _e4193);
            phi_24953_ = _e1269;
            if (dot(_e4194, _e4194) > 0.00000000000000000001f) {
                phi_24953_ = normalize(((normalize(_e4194) * select(1f, -1f, (dot(_e4194, _e1279) < 0f))) + (_e1269 - _e899)));
            }
            let _e4206 = phi_24953_;
            phi_24952_ = _e4206;
        }
        let _e4208 = phi_24952_;
        let _e4210 = max(dot(_e4208, _e1279), 0.0001f);
        let _e4213 = dot(_e4208, _e1273);
        let _e4214 = clamp(_e4213, 0f, 1f);
        let _e4216 = clamp(dot(_e4208, _e1281), 0f, 1f);
        let _e4218 = clamp(dot(_e1279, _e1281), 0f, 1f);
        phi_24957_ = _e4210;
        phi_24956_ = _e4218;
        if _e4191 {
            phi_24957_ = max(_e4210, 0.5f);
            phi_24956_ = max(_e4218, 0.5f);
        }
        let _e4222 = phi_24957_;
        let _e4224 = phi_24956_;
        let _e4227 = (vec3<f32>(1f, 1f, 1f) - _e4190);
        let _e4229 = (_e4190 + (_e4227 * pow((1f - _e4224), 5f)));
        let _e4230 = (_e4186 * _e4186);
        let _e4232 = (_e4230 - 1f);
        let _e4234 = (((_e4216 * _e4216) * _e4232) + 1f);
        let _e4239 = (1f - _e4230);
        let _e4242 = sqrt((((_e4222 * _e4222) * _e4239) + _e4230));
        let _e4261 = ((((((vec3<f32>(1f, 1f, 1f) - _e4229) * _e4188) * clamp(dot(_e1269, _e1273), 0f, 1f)) + (((_e4229 * ((_e4230 / ((3.1415927f * _e4234) * _e4234)) * (0.5f / max(((_e4214 * _e4242) + (_e4222 * sqrt((((_e4214 * _e4214) * _e4239) + _e4230)))), 0.00001f)))) * 3.1415927f) * _e4214)) * _e1926) * _e1917);
        phi_25084_ = _e4261;
        if _e4191 {
            phi_25084_ = (_e4261 + (((((_e4188 * _e1926) * _e1917) * _e1260) * clamp(-(_e4213), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1279), _e1273), 0f, 1f), 3f)))));
        }
        let _e4277 = phi_25084_;
        let _e4280 = global.member_29[0u];
        let _e4281 = (_e4280 > 0.5f);
        if _e4281 {
            let _e4286 = textureSample(global_7, global_8, (((vec2<f32>(_e4222, _e4185) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e4289 = global.member_29;
            let _e4296 = ((_e4289.z * _e1269.x) - (_e4289.w * _e1269.z));
            let _e4300 = ((_e4289.w * _e1269.x) + (_e4289.z * _e1269.z));
            let _e4304 = (1.092548f * _e4296);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1269.y), (0.488603f * _e4300), (0.488603f * _e4296), (_e4304 * _e1269.y), ((1.092548f * _e1269.y) * _e4300), (0.315392f * (((3f * _e4300) * _e4300) - 1f)), (_e4304 * _e4300), (0.546274f * ((_e4296 * _e4296) - (_e1269.y * _e1269.y))));
            phi_24988_ = vec3<f32>(0f, 0f, 0f);
            phi_24987_ = 0i;
            loop {
                let _e4319 = phi_24988_;
                let _e4321 = phi_24987_;
                local_57 = _e4319;
                if (_e4321 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4325 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e4321, 0i)), 0i);
                    let _e4328 = local_13[_e4321];
                    phi_24988_ = (_e4319 + (_e4325.xyz * _e4328));
                    phi_24987_ = (_e4321 + 1i);
                }
            }
            let _e4333 = local_57;
            let _e4337 = global.member_29[1u];
            let _e4340 = reflect(-(_e1279), _e4208);
            let _e4357 = vec2<f32>(((atan2(((_e4289.z * _e4340.x) - (_e4289.w * _e4340.z)), -(((_e4289.w * _e4340.x) + (_e4289.z * _e4340.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4340.y, -1f, 1f)) * 0.31830987f));
            let _e4358 = (_e4185 * 5f);
            let _e4360 = min(i32(_e4358), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4362 = local_11[_e4360];
            let _e4366 = ((_e4357 * vec2<f32>(_e4362.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4367 = floor(_e4366);
            let _e4368 = (_e4366 - _e4367);
            let _e4370 = i32(_e4367.x);
            let _e4372 = i32(_e4367.y);
            phi_24991_ = _e4370;
            if (_e4370 < 0i) {
                phi_24991_ = (_e4370 + _e4362.z);
            }
            let _e4377 = phi_24991_;
            phi_24992_ = _e4377;
            if (_e4377 >= _e4362.z) {
                phi_24992_ = (_e4377 - _e4362.z);
            }
            let _e4382 = phi_24992_;
            let _e4383 = (_e4382 + 1i);
            let _e4385 = select(_e4383, 0i, (_e4383 == _e4362.z));
            let _e4389 = min((_e4372 + 1i), (_e4362.w - 1i));
            let _e4390 = max(_e4372, 0i);
            let _e4391 = _e4362.xy;
            let _e4394 = textureLoad(global_5, (_e4391 + vec2<i32>(_e4382, _e4390)), 0i);
            let _e4398 = textureLoad(global_5, (_e4391 + vec2<i32>(_e4385, _e4390)), 0i);
            let _e4402 = textureLoad(global_5, (_e4391 + vec2<i32>(_e4382, _e4389)), 0i);
            let _e4406 = textureLoad(global_5, (_e4391 + vec2<i32>(_e4385, _e4389)), 0i);
            let _e4409 = vec3(_e4368.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4417 = local_12[(_e4360 + 1i)];
            let _e4421 = ((_e4357 * vec2<f32>(_e4417.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4422 = floor(_e4421);
            let _e4423 = (_e4421 - _e4422);
            let _e4425 = i32(_e4422.x);
            let _e4427 = i32(_e4422.y);
            phi_24998_ = _e4425;
            if (_e4425 < 0i) {
                phi_24998_ = (_e4425 + _e4417.z);
            }
            let _e4432 = phi_24998_;
            phi_24999_ = _e4432;
            if (_e4432 >= _e4417.z) {
                phi_24999_ = (_e4432 - _e4417.z);
            }
            let _e4437 = phi_24999_;
            let _e4438 = (_e4437 + 1i);
            let _e4440 = select(_e4438, 0i, (_e4438 == _e4417.z));
            let _e4444 = min((_e4427 + 1i), (_e4417.w - 1i));
            let _e4445 = max(_e4427, 0i);
            let _e4446 = _e4417.xy;
            let _e4449 = textureLoad(global_5, (_e4446 + vec2<i32>(_e4437, _e4445)), 0i);
            let _e4453 = textureLoad(global_5, (_e4446 + vec2<i32>(_e4440, _e4445)), 0i);
            let _e4457 = textureLoad(global_5, (_e4446 + vec2<i32>(_e4437, _e4444)), 0i);
            let _e4461 = textureLoad(global_5, (_e4446 + vec2<i32>(_e4440, _e4444)), 0i);
            let _e4464 = vec3(_e4423.x);
            phi_25042_ = (max(_e4333, vec3<f32>(0f, 0f, 0f)) * _e4337);
            phi_25030_ = _e4286.xy;
            phi_25006_ = (mix(mix(mix(_e4394.xyz, _e4398.xyz, _e4409), mix(_e4402.xyz, _e4406.xyz, _e4409), vec3(_e4368.y)), mix(mix(_e4449.xyz, _e4453.xyz, _e4464), mix(_e4457.xyz, _e4461.xyz, _e4464), vec3(_e4423.y)), vec3((_e4358 - f32(_e4360)))) * _e4337);
        } else {
            let _e4476 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e4185) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4489 = global.member_9;
            let _e4490 = _e4489.xyz;
            let _e4492 = global.member_8;
            let _e4493 = _e4492.xyz;
            let _e4501 = global.member_8[3u];
            let _e4502 = (mix(_e4490, _e4493, vec3(((_e1269.y * 0.5f) + 0.5f))) * _e4501);
            phi_25042_ = _e4502;
            phi_25030_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4476.x * _e4476.x), exp2((-9.28f * _e4222))) * _e4476.x) + _e4476.y)) + _e4476.zw);
            phi_25006_ = mix((mix(_e4490, _e4493, vec3(((reflect(-(_e1279), _e4208).y * 0.5f) + 0.5f))) * _e4501), _e4502, vec3(_e4185));
        }
        let _e4514 = phi_25042_;
        let _e4516 = phi_25030_;
        let _e4518 = phi_25006_;
        phi_5116_ = _e1927;
        if _e1927 {
            let _e4521 = global.member_33[2u];
            phi_5116_ = (_e4521 > 0.5f);
        }
        let _e4524 = phi_5116_;
        phi_25051_ = _e4518;
        if _e4524 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4527 = global.member_31;
                    let _e4528 = _e4527.xyz;
                    let _e4531 = global.member_33[0u];
                    let _e4536 = global.member_31[3u];
                    let _e4545 = global.member_32[1u];
                    let _e4551 = global.member_32[0u];
                    let _e4554 = (((_e4551 * (1f - smoothstep((_e4531 * 0.5f), _e4531, abs((dot(_e4528, _e1277) - _e4536))))) * smoothstep(0.5f, 0.9f, dot(_e1284, _e4528))) * (1f - smoothstep((_e4545 * 0.5f), _e4545, _e4185)));
                    if (_e4554 <= 0f) {
                        phi_25027_ = _e4518;
                        break;
                    }
                    let _e4561 = global.member_32[3u];
                    let _e4563 = (_e1277 + ((_e1269 - (_e4528 * dot(_e1269, _e4528))) * _e4561));
                    let _e4565 = global.member_30;
                    let _e4570 = (_e4565 * vec4<f32>(_e4563.x, _e4563.y, _e4563.z, 1f));
                    let _e4582 = global.member_32[2u];
                    phi_25026_ = 0f;
                    phi_25025_ = vec3<f32>(0f, 0f, 0f);
                    phi_25024_ = 0i;
                    loop {
                        let _e4585 = phi_25026_;
                        let _e4587 = phi_25025_;
                        let _e4589 = phi_25024_;
                        local_58 = _e4587;
                        local_59 = _e4585;
                        if (_e4589 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4591 = f32(_e4589);
                            let _e4596 = (_e4591 * 2.3999631f);
                            let _e4600 = global.member_33[1u];
                            let _e4605 = ((((vec2<f32>(_e4570.x, -(_e4570.y)) / vec2(_e4570.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4596) * _e4600), sin(_e4596)) * (sqrt(((_e4591 + 0.5f) * 0.083333336f)) * (_e4582 * _e4185))));
                            let _e4607 = min(_e4605, (vec2<f32>(1f, 1f) - _e4605));
                            let _e4611 = smoothstep(0f, 0.04f, min(_e4607.x, _e4607.y));
                            let _e4613 = textureSampleLevel(global_23, global_6, clamp(_e4605, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4614 = _e4613.xyz;
                            phi_25026_ = (_e4585 + (_e4613.w * _e4611));
                            phi_25025_ = (_e4587 + ((_e4614 / (vec3<f32>(1f, 1f, 1f) - min(_e4614, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4611));
                            phi_25024_ = (_e4589 + 1i);
                        }
                    }
                    let _e4625 = local_58;
                    let _e4628 = local_59;
                    phi_25027_ = mix(_e4518, ((_e4625 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4518 * (1f - (_e4628 * 0.083333336f)))), vec3(_e4554));
                    break;
                }
            }
            let _e4636 = phi_25027_;
            phi_25051_ = _e4636;
        }
        let _e4638 = phi_25051_;
        let _e4643 = ((_e4190 * _e4516.x) + vec3(_e4516.y));
        let _e4645 = ((vec3<f32>(1f, 1f, 1f) - _e4643) * _e4188);
        let _e4650 = (_e4277 + (((_e4645 * _e4514) + (_e4643 * _e4638)) * _e2013));
        let _e4653 = global.member_34[0u];
        let _e4656 = global.member_34[1u];
        phi_25579_ = _e4650;
        if ((_e4653 + _e4656) > 0.5f) {
            if (_e4656 > 0.5f) {
                phi_25091_ = _e4514;
                phi_25090_ = 0i;
                loop {
                    let _e4663 = phi_25091_;
                    let _e4665 = phi_25090_;
                    local_78 = _e4663;
                    if (_e4665 < i32(_e4656)) {
                        let _e4668 = (8i * (i32(_e4653) + _e4665));
                        let _e4672 = global_4.member[(_e4668 + 3i)];
                        let _e4673 = bitcast<vec4<f32>>(_e4672);
                        let _e4676 = global_4.member[_e4668];
                        let _e4677 = bitcast<vec4<f32>>(_e4676);
                        let _e4681 = global_4.member[(_e4668 + 1i)];
                        let _e4682 = bitcast<vec4<f32>>(_e4681);
                        let _e4686 = global_4.member[(_e4668 + 2i)];
                        let _e4687 = bitcast<vec4<f32>>(_e4686);
                        let _e4688 = _e4677.xyz;
                        let _e4692 = _e4682.xyz;
                        let _e4696 = _e4687.xyz;
                        let _e4700 = vec3<f32>((dot(_e4688, _e1277) + _e4677.w), (dot(_e4692, _e1277) + _e4682.w), (dot(_e4696, _e1277) + _e4687.w));
                        let _e4701 = _e4673.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4705 = (_e4701 - abs(_e4700));
                                let _e4710 = min(_e4705.x, min(_e4705.y, _e4705.z));
                                if (_e4710 <= 0f) {
                                    phi_25621_ = 0f;
                                    break;
                                }
                                if (_e4673.w <= 0f) {
                                    phi_25621_ = 1f;
                                    break;
                                }
                                let _e4714 = min((_e4710 / _e4673.w), 1f);
                                phi_25621_ = ((_e4714 * _e4714) * (3f - (2f * _e4714)));
                                break;
                            }
                        }
                        let _e4720 = phi_25621_;
                        if (_e4720 <= 0f) {
                            phi_26113_ = _e4663;
                            continue;
                        }
                        let _e4725 = global_4.member[(_e4668 + 4i)];
                        let _e4727 = bitcast<vec4<f32>>(_e4725).xyz;
                        let _e4731 = global_4.member[(_e4668 + 5i)];
                        let _e4732 = bitcast<vec4<f32>>(_e4731);
                        let _e4737 = global_4.member[(_e4668 + 6i)][0u];
                        let _e4738 = bitcast<i32>(_e4737);
                        let _e4739 = dot(_e4688, _e1269);
                        let _e4740 = dot(_e4692, _e1269);
                        let _e4741 = dot(_e4696, _e1269);
                        let _e4742 = vec3<f32>(_e4739, _e4740, _e4741);
                        let _e4748 = ((_e1277 + (_e1269 * _e4732.x)) + (_e1279 * _e4732.y));
                        let _e4763 = clamp(((((vec3<f32>((dot(_e4688, _e4748) + _e4677.w), (dot(_e4692, _e4748) + _e4682.w), (dot(_e4696, _e4748) + _e4687.w)) + _e4701) / max((_e4701 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4727) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4727 - vec3<f32>(1f, 1f, 1f)));
                        let _e4764 = vec3<i32>(_e4727);
                        let _e4768 = min(vec3<i32>(_e4763), max((_e4764 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4770 = (_e4763 - vec3<f32>(_e4768));
                        let _e4771 = (0.488603f * _e4740);
                        let _e4772 = (0.488603f * _e4741);
                        let _e4773 = (0.488603f * _e4739);
                        let _e4774 = (1.092548f * _e4739);
                        let _e4775 = (_e4774 * _e4740);
                        let _e4777 = ((1.092548f * _e4740) * _e4741);
                        let _e4781 = (0.315392f * (((3f * _e4741) * _e4741) - 1f));
                        let _e4782 = (_e4774 * _e4741);
                        let _e4786 = (0.546274f * ((_e4739 * _e4739) - (_e4740 * _e4740)));
                        let _e4787 = (_e4764 - vec3<i32>(1i, 1i, 1i));
                        let _e4788 = min(_e4768, _e4787);
                        let _e4799 = (_e4738 + ((_e4788.x + (_e4764.x * (_e4788.y + (_e4764.y * _e4788.z)))) * 4i));
                        let _e4800 = (vec3<f32>(1f, 1f, 1f) - _e4770);
                        let _e4807 = ((((((vec3<f32>(_e4788) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4727) * _e4701) * 2f) - _e4701) - _e4700);
                        let _e4813 = (dot((_e4807 * inverseSqrt(max(dot(_e4807, _e4807), 0.0000000001f))), _e4742) + 1f);
                        let _e4816 = (_e4800.x * _e4800.y);
                        let _e4823 = (_e4799 + 3i);
                        let _e4827 = global_4.member[_e4823][1u];
                        let _e4832 = (((_e4816 * _e4800.z) * ((0.25f * (_e4813 * _e4813)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4827).y > 0.5f)));
                        let _e4835 = global_4.member[_e4799];
                        let _e4839 = global_4.member[(_e4799 + 1i)];
                        let _e4843 = global_4.member[(_e4799 + 2i)];
                        let _e4846 = global_4.member[_e4823];
                        let _e4848 = unpack2x16float(_e4835.x);
                        let _e4850 = unpack2x16float(_e4835.y);
                        let _e4852 = unpack2x16float(_e4835.z);
                        let _e4854 = unpack2x16float(_e4835.w);
                        let _e4856 = unpack2x16float(_e4839.x);
                        let _e4858 = unpack2x16float(_e4839.y);
                        let _e4860 = unpack2x16float(_e4839.z);
                        let _e4862 = unpack2x16float(_e4839.w);
                        let _e4864 = unpack2x16float(_e4843.x);
                        let _e4866 = unpack2x16float(_e4843.y);
                        let _e4868 = unpack2x16float(_e4843.z);
                        let _e4870 = unpack2x16float(_e4843.w);
                        let _e4872 = unpack2x16float(_e4846.x);
                        let _e4928 = ((((((((((vec3<f32>(_e4848.x, _e4848.y, _e4850.x) * 0.282095f) + (vec3<f32>(_e4850.y, _e4852.x, _e4852.y) * _e4771)) + (vec3<f32>(_e4854.x, _e4854.y, _e4856.x) * _e4772)) + (vec3<f32>(_e4856.y, _e4858.x, _e4858.y) * _e4773)) + (vec3<f32>(_e4860.x, _e4860.y, _e4862.x) * _e4775)) + (vec3<f32>(_e4862.y, _e4864.x, _e4864.y) * _e4777)) + (vec3<f32>(_e4866.x, _e4866.y, _e4868.x) * _e4781)) + (vec3<f32>(_e4868.y, _e4870.x, _e4870.y) * _e4782)) + (vec3<f32>(_e4872.x, _e4872.y, unpack2x16float(_e4846.y).x) * _e4786)) * _e4832);
                        let _e4934 = min((_e4768 + vec3<i32>(1i, 0i, 0i)), _e4787);
                        let _e4943 = (_e4738 + ((_e4934.x + (_e4764.x * (_e4934.y + (_e4764.y * _e4934.z)))) * 4i));
                        let _e4950 = ((((((vec3<f32>(_e4934) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4727) * _e4701) * 2f) - _e4701) - _e4700);
                        let _e4956 = (dot((_e4950 * inverseSqrt(max(dot(_e4950, _e4950), 0.0000000001f))), _e4742) + 1f);
                        let _e4958 = (_e4770.x * _e4800.y);
                        let _e4964 = (_e4943 + 3i);
                        let _e4968 = global_4.member[_e4964][1u];
                        let _e4973 = (((_e4958 * _e4800.z) * ((0.25f * (_e4956 * _e4956)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4968).y > 0.5f)));
                        let _e4976 = global_4.member[_e4943];
                        let _e4980 = global_4.member[(_e4943 + 1i)];
                        let _e4984 = global_4.member[(_e4943 + 2i)];
                        let _e4987 = global_4.member[_e4964];
                        let _e4989 = unpack2x16float(_e4976.x);
                        let _e4991 = unpack2x16float(_e4976.y);
                        let _e4993 = unpack2x16float(_e4976.z);
                        let _e4995 = unpack2x16float(_e4976.w);
                        let _e4997 = unpack2x16float(_e4980.x);
                        let _e4999 = unpack2x16float(_e4980.y);
                        let _e5001 = unpack2x16float(_e4980.z);
                        let _e5003 = unpack2x16float(_e4980.w);
                        let _e5005 = unpack2x16float(_e4984.x);
                        let _e5007 = unpack2x16float(_e4984.y);
                        let _e5009 = unpack2x16float(_e4984.z);
                        let _e5011 = unpack2x16float(_e4984.w);
                        let _e5013 = unpack2x16float(_e4987.x);
                        let _e5069 = ((((((((((vec3<f32>(_e4989.x, _e4989.y, _e4991.x) * 0.282095f) + (vec3<f32>(_e4991.y, _e4993.x, _e4993.y) * _e4771)) + (vec3<f32>(_e4995.x, _e4995.y, _e4997.x) * _e4772)) + (vec3<f32>(_e4997.y, _e4999.x, _e4999.y) * _e4773)) + (vec3<f32>(_e5001.x, _e5001.y, _e5003.x) * _e4775)) + (vec3<f32>(_e5003.y, _e5005.x, _e5005.y) * _e4777)) + (vec3<f32>(_e5007.x, _e5007.y, _e5009.x) * _e4781)) + (vec3<f32>(_e5009.y, _e5011.x, _e5011.y) * _e4782)) + (vec3<f32>(_e5013.x, _e5013.y, unpack2x16float(_e4987.y).x) * _e4786)) * _e4973);
                        let _e5076 = min((_e4768 + vec3<i32>(0i, 1i, 0i)), _e4787);
                        let _e5085 = (_e4738 + ((_e5076.x + (_e4764.x * (_e5076.y + (_e4764.y * _e5076.z)))) * 4i));
                        let _e5092 = ((((((vec3<f32>(_e5076) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4727) * _e4701) * 2f) - _e4701) - _e4700);
                        let _e5098 = (dot((_e5092 * inverseSqrt(max(dot(_e5092, _e5092), 0.0000000001f))), _e4742) + 1f);
                        let _e5100 = (_e4800.x * _e4770.y);
                        let _e5106 = (_e5085 + 3i);
                        let _e5110 = global_4.member[_e5106][1u];
                        let _e5115 = (((_e5100 * _e4800.z) * ((0.25f * (_e5098 * _e5098)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5110).y > 0.5f)));
                        let _e5118 = global_4.member[_e5085];
                        let _e5122 = global_4.member[(_e5085 + 1i)];
                        let _e5126 = global_4.member[(_e5085 + 2i)];
                        let _e5129 = global_4.member[_e5106];
                        let _e5131 = unpack2x16float(_e5118.x);
                        let _e5133 = unpack2x16float(_e5118.y);
                        let _e5135 = unpack2x16float(_e5118.z);
                        let _e5137 = unpack2x16float(_e5118.w);
                        let _e5139 = unpack2x16float(_e5122.x);
                        let _e5141 = unpack2x16float(_e5122.y);
                        let _e5143 = unpack2x16float(_e5122.z);
                        let _e5145 = unpack2x16float(_e5122.w);
                        let _e5147 = unpack2x16float(_e5126.x);
                        let _e5149 = unpack2x16float(_e5126.y);
                        let _e5151 = unpack2x16float(_e5126.z);
                        let _e5153 = unpack2x16float(_e5126.w);
                        let _e5155 = unpack2x16float(_e5129.x);
                        let _e5211 = ((((((((((vec3<f32>(_e5131.x, _e5131.y, _e5133.x) * 0.282095f) + (vec3<f32>(_e5133.y, _e5135.x, _e5135.y) * _e4771)) + (vec3<f32>(_e5137.x, _e5137.y, _e5139.x) * _e4772)) + (vec3<f32>(_e5139.y, _e5141.x, _e5141.y) * _e4773)) + (vec3<f32>(_e5143.x, _e5143.y, _e5145.x) * _e4775)) + (vec3<f32>(_e5145.y, _e5147.x, _e5147.y) * _e4777)) + (vec3<f32>(_e5149.x, _e5149.y, _e5151.x) * _e4781)) + (vec3<f32>(_e5151.y, _e5153.x, _e5153.y) * _e4782)) + (vec3<f32>(_e5155.x, _e5155.y, unpack2x16float(_e5129.y).x) * _e4786)) * _e5115);
                        let _e5218 = min((_e4768 + vec3<i32>(1i, 1i, 0i)), _e4787);
                        let _e5227 = (_e4738 + ((_e5218.x + (_e4764.x * (_e5218.y + (_e4764.y * _e5218.z)))) * 4i));
                        let _e5234 = ((((((vec3<f32>(_e5218) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4727) * _e4701) * 2f) - _e4701) - _e4700);
                        let _e5240 = (dot((_e5234 * inverseSqrt(max(dot(_e5234, _e5234), 0.0000000001f))), _e4742) + 1f);
                        let _e5241 = (_e4770.x * _e4770.y);
                        let _e5247 = (_e5227 + 3i);
                        let _e5251 = global_4.member[_e5247][1u];
                        let _e5256 = (((_e5241 * _e4800.z) * ((0.25f * (_e5240 * _e5240)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5251).y > 0.5f)));
                        let _e5259 = global_4.member[_e5227];
                        let _e5263 = global_4.member[(_e5227 + 1i)];
                        let _e5267 = global_4.member[(_e5227 + 2i)];
                        let _e5270 = global_4.member[_e5247];
                        let _e5272 = unpack2x16float(_e5259.x);
                        let _e5274 = unpack2x16float(_e5259.y);
                        let _e5276 = unpack2x16float(_e5259.z);
                        let _e5278 = unpack2x16float(_e5259.w);
                        let _e5280 = unpack2x16float(_e5263.x);
                        let _e5282 = unpack2x16float(_e5263.y);
                        let _e5284 = unpack2x16float(_e5263.z);
                        let _e5286 = unpack2x16float(_e5263.w);
                        let _e5288 = unpack2x16float(_e5267.x);
                        let _e5290 = unpack2x16float(_e5267.y);
                        let _e5292 = unpack2x16float(_e5267.z);
                        let _e5294 = unpack2x16float(_e5267.w);
                        let _e5296 = unpack2x16float(_e5270.x);
                        let _e5352 = ((((((((((vec3<f32>(_e5272.x, _e5272.y, _e5274.x) * 0.282095f) + (vec3<f32>(_e5274.y, _e5276.x, _e5276.y) * _e4771)) + (vec3<f32>(_e5278.x, _e5278.y, _e5280.x) * _e4772)) + (vec3<f32>(_e5280.y, _e5282.x, _e5282.y) * _e4773)) + (vec3<f32>(_e5284.x, _e5284.y, _e5286.x) * _e4775)) + (vec3<f32>(_e5286.y, _e5288.x, _e5288.y) * _e4777)) + (vec3<f32>(_e5290.x, _e5290.y, _e5292.x) * _e4781)) + (vec3<f32>(_e5292.y, _e5294.x, _e5294.y) * _e4782)) + (vec3<f32>(_e5296.x, _e5296.y, unpack2x16float(_e5270.y).x) * _e4786)) * _e5256);
                        let _e5359 = min((_e4768 + vec3<i32>(0i, 0i, 1i)), _e4787);
                        let _e5368 = (_e4738 + ((_e5359.x + (_e4764.x * (_e5359.y + (_e4764.y * _e5359.z)))) * 4i));
                        let _e5375 = ((((((vec3<f32>(_e5359) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4727) * _e4701) * 2f) - _e4701) - _e4700);
                        let _e5381 = (dot((_e5375 * inverseSqrt(max(dot(_e5375, _e5375), 0.0000000001f))), _e4742) + 1f);
                        let _e5388 = (_e5368 + 3i);
                        let _e5392 = global_4.member[_e5388][1u];
                        let _e5397 = (((_e4816 * _e4770.z) * ((0.25f * (_e5381 * _e5381)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5392).y > 0.5f)));
                        let _e5400 = global_4.member[_e5368];
                        let _e5404 = global_4.member[(_e5368 + 1i)];
                        let _e5408 = global_4.member[(_e5368 + 2i)];
                        let _e5411 = global_4.member[_e5388];
                        let _e5413 = unpack2x16float(_e5400.x);
                        let _e5415 = unpack2x16float(_e5400.y);
                        let _e5417 = unpack2x16float(_e5400.z);
                        let _e5419 = unpack2x16float(_e5400.w);
                        let _e5421 = unpack2x16float(_e5404.x);
                        let _e5423 = unpack2x16float(_e5404.y);
                        let _e5425 = unpack2x16float(_e5404.z);
                        let _e5427 = unpack2x16float(_e5404.w);
                        let _e5429 = unpack2x16float(_e5408.x);
                        let _e5431 = unpack2x16float(_e5408.y);
                        let _e5433 = unpack2x16float(_e5408.z);
                        let _e5435 = unpack2x16float(_e5408.w);
                        let _e5437 = unpack2x16float(_e5411.x);
                        let _e5493 = ((((((((((vec3<f32>(_e5413.x, _e5413.y, _e5415.x) * 0.282095f) + (vec3<f32>(_e5415.y, _e5417.x, _e5417.y) * _e4771)) + (vec3<f32>(_e5419.x, _e5419.y, _e5421.x) * _e4772)) + (vec3<f32>(_e5421.y, _e5423.x, _e5423.y) * _e4773)) + (vec3<f32>(_e5425.x, _e5425.y, _e5427.x) * _e4775)) + (vec3<f32>(_e5427.y, _e5429.x, _e5429.y) * _e4777)) + (vec3<f32>(_e5431.x, _e5431.y, _e5433.x) * _e4781)) + (vec3<f32>(_e5433.y, _e5435.x, _e5435.y) * _e4782)) + (vec3<f32>(_e5437.x, _e5437.y, unpack2x16float(_e5411.y).x) * _e4786)) * _e5397);
                        let _e5500 = min((_e4768 + vec3<i32>(1i, 0i, 1i)), _e4787);
                        let _e5509 = (_e4738 + ((_e5500.x + (_e4764.x * (_e5500.y + (_e4764.y * _e5500.z)))) * 4i));
                        let _e5516 = ((((((vec3<f32>(_e5500) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4727) * _e4701) * 2f) - _e4701) - _e4700);
                        let _e5522 = (dot((_e5516 * inverseSqrt(max(dot(_e5516, _e5516), 0.0000000001f))), _e4742) + 1f);
                        let _e5528 = (_e5509 + 3i);
                        let _e5532 = global_4.member[_e5528][1u];
                        let _e5537 = (((_e4958 * _e4770.z) * ((0.25f * (_e5522 * _e5522)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5532).y > 0.5f)));
                        let _e5540 = global_4.member[_e5509];
                        let _e5544 = global_4.member[(_e5509 + 1i)];
                        let _e5548 = global_4.member[(_e5509 + 2i)];
                        let _e5551 = global_4.member[_e5528];
                        let _e5553 = unpack2x16float(_e5540.x);
                        let _e5555 = unpack2x16float(_e5540.y);
                        let _e5557 = unpack2x16float(_e5540.z);
                        let _e5559 = unpack2x16float(_e5540.w);
                        let _e5561 = unpack2x16float(_e5544.x);
                        let _e5563 = unpack2x16float(_e5544.y);
                        let _e5565 = unpack2x16float(_e5544.z);
                        let _e5567 = unpack2x16float(_e5544.w);
                        let _e5569 = unpack2x16float(_e5548.x);
                        let _e5571 = unpack2x16float(_e5548.y);
                        let _e5573 = unpack2x16float(_e5548.z);
                        let _e5575 = unpack2x16float(_e5548.w);
                        let _e5577 = unpack2x16float(_e5551.x);
                        let _e5633 = ((((((((((vec3<f32>(_e5553.x, _e5553.y, _e5555.x) * 0.282095f) + (vec3<f32>(_e5555.y, _e5557.x, _e5557.y) * _e4771)) + (vec3<f32>(_e5559.x, _e5559.y, _e5561.x) * _e4772)) + (vec3<f32>(_e5561.y, _e5563.x, _e5563.y) * _e4773)) + (vec3<f32>(_e5565.x, _e5565.y, _e5567.x) * _e4775)) + (vec3<f32>(_e5567.y, _e5569.x, _e5569.y) * _e4777)) + (vec3<f32>(_e5571.x, _e5571.y, _e5573.x) * _e4781)) + (vec3<f32>(_e5573.y, _e5575.x, _e5575.y) * _e4782)) + (vec3<f32>(_e5577.x, _e5577.y, unpack2x16float(_e5551.y).x) * _e4786)) * _e5537);
                        let _e5640 = min((_e4768 + vec3<i32>(0i, 1i, 1i)), _e4787);
                        let _e5649 = (_e4738 + ((_e5640.x + (_e4764.x * (_e5640.y + (_e4764.y * _e5640.z)))) * 4i));
                        let _e5656 = ((((((vec3<f32>(_e5640) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4727) * _e4701) * 2f) - _e4701) - _e4700);
                        let _e5662 = (dot((_e5656 * inverseSqrt(max(dot(_e5656, _e5656), 0.0000000001f))), _e4742) + 1f);
                        let _e5668 = (_e5649 + 3i);
                        let _e5672 = global_4.member[_e5668][1u];
                        let _e5677 = (((_e5100 * _e4770.z) * ((0.25f * (_e5662 * _e5662)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5672).y > 0.5f)));
                        let _e5680 = global_4.member[_e5649];
                        let _e5684 = global_4.member[(_e5649 + 1i)];
                        let _e5688 = global_4.member[(_e5649 + 2i)];
                        let _e5691 = global_4.member[_e5668];
                        let _e5693 = unpack2x16float(_e5680.x);
                        let _e5695 = unpack2x16float(_e5680.y);
                        let _e5697 = unpack2x16float(_e5680.z);
                        let _e5699 = unpack2x16float(_e5680.w);
                        let _e5701 = unpack2x16float(_e5684.x);
                        let _e5703 = unpack2x16float(_e5684.y);
                        let _e5705 = unpack2x16float(_e5684.z);
                        let _e5707 = unpack2x16float(_e5684.w);
                        let _e5709 = unpack2x16float(_e5688.x);
                        let _e5711 = unpack2x16float(_e5688.y);
                        let _e5713 = unpack2x16float(_e5688.z);
                        let _e5715 = unpack2x16float(_e5688.w);
                        let _e5717 = unpack2x16float(_e5691.x);
                        let _e5773 = ((((((((((vec3<f32>(_e5693.x, _e5693.y, _e5695.x) * 0.282095f) + (vec3<f32>(_e5695.y, _e5697.x, _e5697.y) * _e4771)) + (vec3<f32>(_e5699.x, _e5699.y, _e5701.x) * _e4772)) + (vec3<f32>(_e5701.y, _e5703.x, _e5703.y) * _e4773)) + (vec3<f32>(_e5705.x, _e5705.y, _e5707.x) * _e4775)) + (vec3<f32>(_e5707.y, _e5709.x, _e5709.y) * _e4777)) + (vec3<f32>(_e5711.x, _e5711.y, _e5713.x) * _e4781)) + (vec3<f32>(_e5713.y, _e5715.x, _e5715.y) * _e4782)) + (vec3<f32>(_e5717.x, _e5717.y, unpack2x16float(_e5691.y).x) * _e4786)) * _e5677);
                        let _e5780 = min((_e4768 + vec3<i32>(1i, 1i, 1i)), _e4787);
                        let _e5789 = (_e4738 + ((_e5780.x + (_e4764.x * (_e5780.y + (_e4764.y * _e5780.z)))) * 4i));
                        let _e5796 = ((((((vec3<f32>(_e5780) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4727) * _e4701) * 2f) - _e4701) - _e4700);
                        let _e5802 = (dot((_e5796 * inverseSqrt(max(dot(_e5796, _e5796), 0.0000000001f))), _e4742) + 1f);
                        let _e5808 = (_e5789 + 3i);
                        let _e5812 = global_4.member[_e5808][1u];
                        let _e5817 = (((_e5241 * _e4770.z) * ((0.25f * (_e5802 * _e5802)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5812).y > 0.5f)));
                        let _e5820 = global_4.member[_e5789];
                        let _e5824 = global_4.member[(_e5789 + 1i)];
                        let _e5828 = global_4.member[(_e5789 + 2i)];
                        let _e5831 = global_4.member[_e5808];
                        let _e5833 = unpack2x16float(_e5820.x);
                        let _e5835 = unpack2x16float(_e5820.y);
                        let _e5837 = unpack2x16float(_e5820.z);
                        let _e5839 = unpack2x16float(_e5820.w);
                        let _e5841 = unpack2x16float(_e5824.x);
                        let _e5843 = unpack2x16float(_e5824.y);
                        let _e5845 = unpack2x16float(_e5824.z);
                        let _e5847 = unpack2x16float(_e5824.w);
                        let _e5849 = unpack2x16float(_e5828.x);
                        let _e5851 = unpack2x16float(_e5828.y);
                        let _e5853 = unpack2x16float(_e5828.z);
                        let _e5855 = unpack2x16float(_e5828.w);
                        let _e5857 = unpack2x16float(_e5831.x);
                        let _e5913 = ((((((((((vec3<f32>(_e5833.x, _e5833.y, _e5835.x) * 0.282095f) + (vec3<f32>(_e5835.y, _e5837.x, _e5837.y) * _e4771)) + (vec3<f32>(_e5839.x, _e5839.y, _e5841.x) * _e4772)) + (vec3<f32>(_e5841.y, _e5843.x, _e5843.y) * _e4773)) + (vec3<f32>(_e5845.x, _e5845.y, _e5847.x) * _e4775)) + (vec3<f32>(_e5847.y, _e5849.x, _e5849.y) * _e4777)) + (vec3<f32>(_e5851.x, _e5851.y, _e5853.x) * _e4781)) + (vec3<f32>(_e5853.y, _e5855.x, _e5855.y) * _e4782)) + (vec3<f32>(_e5857.x, _e5857.y, unpack2x16float(_e5831.y).x) * _e4786)) * _e5817);
                        let _e5918 = (((((((vec4<f32>(_e4928.x, _e4928.y, _e4928.z, _e4832) + vec4<f32>(_e5069.x, _e5069.y, _e5069.z, _e4973)) + vec4<f32>(_e5211.x, _e5211.y, _e5211.z, _e5115)) + vec4<f32>(_e5352.x, _e5352.y, _e5352.z, _e5256)) + vec4<f32>(_e5493.x, _e5493.y, _e5493.z, _e5397)) + vec4<f32>(_e5633.x, _e5633.y, _e5633.z, _e5537)) + vec4<f32>(_e5773.x, _e5773.y, _e5773.z, _e5677)) + vec4<f32>(_e5913.x, _e5913.y, _e5913.z, _e5817));
                        phi_26114_ = _e4663;
                        if (_e5918.w > 0.00001f) {
                            phi_26114_ = mix(_e4663, ((max(_e5918.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e5918.w)) * _e4732.z), vec3(_e4720));
                        }
                        let _e5930 = phi_26114_;
                        phi_26113_ = _e5930;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5932 = phi_26113_;
                        phi_25091_ = _e5932;
                        phi_25090_ = (_e4665 + 1i);
                    }
                }
                let _e9001 = local_78;
                phi_25092_ = _e9001;
            } else {
                phi_25092_ = _e4514;
            }
            let _e5935 = phi_25092_;
            phi_25320_ = _e4638;
            if (_e4653 > 0.5f) {
                if _e4281 {
                    let _e5938 = reflect(-(_e1279), _e4208);
                    let _e5940 = global.member_29;
                    let _e5959 = vec2<f32>(((atan2(((_e5940.z * _e5938.x) - (_e5940.w * _e5938.z)), -(((_e5940.w * _e5938.x) + (_e5940.z * _e5938.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5938.y, -1f, 1f)) * 0.31830987f));
                    let _e5960 = (_e4185 * 5f);
                    let _e5962 = min(i32(_e5960), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5964 = local_9[_e5962];
                    let _e5968 = ((_e5959 * vec2<f32>(_e5964.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5969 = floor(_e5968);
                    let _e5970 = (_e5968 - _e5969);
                    let _e5972 = i32(_e5969.x);
                    let _e5974 = i32(_e5969.y);
                    phi_25115_ = _e5972;
                    if (_e5972 < 0i) {
                        phi_25115_ = (_e5972 + _e5964.z);
                    }
                    let _e5979 = phi_25115_;
                    phi_25116_ = _e5979;
                    if (_e5979 >= _e5964.z) {
                        phi_25116_ = (_e5979 - _e5964.z);
                    }
                    let _e5984 = phi_25116_;
                    let _e5985 = (_e5984 + 1i);
                    let _e5987 = select(_e5985, 0i, (_e5985 == _e5964.z));
                    let _e5991 = min((_e5974 + 1i), (_e5964.w - 1i));
                    let _e5992 = max(_e5974, 0i);
                    let _e5993 = _e5964.xy;
                    let _e5996 = textureLoad(global_5, (_e5993 + vec2<i32>(_e5984, _e5992)), 0i);
                    let _e6000 = textureLoad(global_5, (_e5993 + vec2<i32>(_e5987, _e5992)), 0i);
                    let _e6004 = textureLoad(global_5, (_e5993 + vec2<i32>(_e5984, _e5991)), 0i);
                    let _e6008 = textureLoad(global_5, (_e5993 + vec2<i32>(_e5987, _e5991)), 0i);
                    let _e6011 = vec3(_e5970.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6019 = local_10[(_e5962 + 1i)];
                    let _e6023 = ((_e5959 * vec2<f32>(_e6019.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6024 = floor(_e6023);
                    let _e6025 = (_e6023 - _e6024);
                    let _e6027 = i32(_e6024.x);
                    let _e6029 = i32(_e6024.y);
                    phi_25122_ = _e6027;
                    if (_e6027 < 0i) {
                        phi_25122_ = (_e6027 + _e6019.z);
                    }
                    let _e6034 = phi_25122_;
                    phi_25123_ = _e6034;
                    if (_e6034 >= _e6019.z) {
                        phi_25123_ = (_e6034 - _e6019.z);
                    }
                    let _e6039 = phi_25123_;
                    let _e6040 = (_e6039 + 1i);
                    let _e6042 = select(_e6040, 0i, (_e6040 == _e6019.z));
                    let _e6046 = min((_e6029 + 1i), (_e6019.w - 1i));
                    let _e6047 = max(_e6029, 0i);
                    let _e6048 = _e6019.xy;
                    let _e6051 = textureLoad(global_5, (_e6048 + vec2<i32>(_e6039, _e6047)), 0i);
                    let _e6055 = textureLoad(global_5, (_e6048 + vec2<i32>(_e6042, _e6047)), 0i);
                    let _e6059 = textureLoad(global_5, (_e6048 + vec2<i32>(_e6039, _e6046)), 0i);
                    let _e6063 = textureLoad(global_5, (_e6048 + vec2<i32>(_e6042, _e6046)), 0i);
                    let _e6066 = vec3(_e6025.x);
                    let _e6078 = global.member_29[1u];
                    phi_25129_ = (mix(mix(mix(_e5996.xyz, _e6000.xyz, _e6011), mix(_e6004.xyz, _e6008.xyz, _e6011), vec3(_e5970.y)), mix(mix(_e6051.xyz, _e6055.xyz, _e6066), mix(_e6059.xyz, _e6063.xyz, _e6066), vec3(_e6025.y)), vec3((_e5960 - f32(_e5962)))) * _e6078);
                } else {
                    let _e6083 = global.member_9;
                    let _e6086 = global.member_8;
                    let _e6095 = global.member_8[3u];
                    phi_25129_ = mix((mix(_e6083.xyz, _e6086.xyz, vec3(((reflect(-(_e1279), _e4208).y * 0.5f) + 0.5f))) * _e6095), _e4514, vec3(_e4185));
                }
                let _e6100 = phi_25129_;
                let _e6102 = reflect(-(_e1279), _e4208);
                phi_25211_ = vec3<f32>(0f, 0f, 0f);
                phi_25145_ = 0f;
                phi_25144_ = 0i;
                loop {
                    let _e6105 = phi_25211_;
                    let _e6107 = phi_25145_;
                    let _e6109 = phi_25144_;
                    local_60 = _e6107;
                    local_61 = _e6105;
                    if (_e6109 < i32(_e4653)) {
                        if (_e6107 > 0.999f) {
                            break;
                        }
                        let _e6112 = (_e6109 * 8i);
                        let _e6115 = global_4.member[_e6112];
                        let _e6116 = bitcast<vec4<f32>>(_e6115);
                        let _e6120 = global_4.member[(_e6112 + 1i)];
                        let _e6121 = bitcast<vec4<f32>>(_e6120);
                        let _e6125 = global_4.member[(_e6112 + 2i)];
                        let _e6126 = bitcast<vec4<f32>>(_e6125);
                        let _e6127 = _e6116.xyz;
                        let _e6131 = _e6121.xyz;
                        let _e6135 = _e6126.xyz;
                        let _e6139 = vec3<f32>((dot(_e6127, _e1277) + _e6116.w), (dot(_e6131, _e1277) + _e6121.w), (dot(_e6135, _e1277) + _e6126.w));
                        let _e6143 = global_4.member[(_e6112 + 3i)];
                        let _e6144 = bitcast<vec4<f32>>(_e6143);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6149 = (_e6144.xyz - abs(_e6139));
                                let _e6154 = min(_e6149.x, min(_e6149.y, _e6149.z));
                                if (_e6154 <= 0f) {
                                    phi_25146_ = 0f;
                                    break;
                                }
                                if (_e6144.w <= 0f) {
                                    phi_25146_ = 1f;
                                    break;
                                }
                                let _e6158 = min((_e6154 / _e6144.w), 1f);
                                phi_25146_ = ((_e6158 * _e6158) * (3f - (2f * _e6158)));
                                break;
                            }
                        }
                        let _e6164 = phi_25146_;
                        if (_e6164 <= 0f) {
                            phi_26128_ = _e6105;
                            phi_26127_ = _e6107;
                            continue;
                        }
                        let _e6169 = global_4.member[(_e6112 + 4i)];
                        let _e6170 = bitcast<vec4<f32>>(_e6169);
                        let _e6174 = global_4.member[(_e6112 + 5i)];
                        let _e6175 = bitcast<vec4<f32>>(_e6174);
                        let _e6179 = vec3<f32>(dot(_e6127, _e6102), dot(_e6131, _e6102), dot(_e6135, _e6102));
                        if (_e6170.w > 0.5f) {
                            let _e6182 = _e6170.xyz;
                            let _e6184 = -(_e6182);
                            let _e6185 = clamp(_e6139, _e6184, _e6182);
                            let _e6189 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e6179));
                            let _e6193 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e6184, _e6182, step(vec3<f32>(0f, 0f, 0f), _e6179)) - _e6185) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e6179, _e6189)), _e6189);
                            let _e6202 = ((_e6185 + (_e6179 * max(min(_e6193.x, min(_e6193.y, _e6193.z)), 0f))) - _e6175.xyz);
                            if (dot(_e6202, _e6202) > 0.000000000001f) {
                                phi_25147_ = normalize(_e6202);
                            } else {
                                phi_25147_ = _e6179;
                            }
                            let _e6207 = phi_25147_;
                            phi_25148_ = _e6207;
                        } else {
                            phi_25148_ = _e6179;
                        }
                        let _e6209 = phi_25148_;
                        let _e6214 = global_4.member[(_e6112 + 6i)][0u];
                        let _e6215 = bitcast<i32>(_e6214);
                        let _e6226 = vec2<f32>(((atan2(_e6209.x, -(_e6209.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e6209.y, -1f, 1f)) * 0.31830987f));
                        let _e6227 = (_e4185 * 5f);
                        let _e6229 = min(i32(_e6227), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6231 = local_8[_e6229];
                        let _e6233 = (_e6215 + _e6231.x);
                        let _e6237 = ((_e6226 * vec2<f32>(_e6231.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6238 = floor(_e6237);
                        let _e6239 = (_e6237 - _e6238);
                        let _e6241 = i32(_e6238.x);
                        let _e6243 = i32(_e6238.y);
                        phi_25149_ = _e6241;
                        if (_e6241 < 0i) {
                            phi_25149_ = (_e6241 + _e6231.y);
                        }
                        let _e6248 = phi_25149_;
                        phi_25150_ = _e6248;
                        if (_e6248 >= _e6231.y) {
                            phi_25150_ = (_e6248 - _e6231.y);
                        }
                        let _e6253 = phi_25150_;
                        let _e6254 = (_e6253 + 1i);
                        let _e6256 = select(_e6254, 0i, (_e6254 == _e6231.y));
                        let _e6263 = (_e6233 + (max(_e6243, 0i) * _e6231.y));
                        let _e6264 = (_e6263 + _e6253);
                        let _e6269 = global_4.member[(_e6264 >> bitcast<u32>(1i))];
                        if ((_e6264 & 1i) == 0i) {
                            phi_25156_ = _e6269.xy;
                        } else {
                            phi_25156_ = _e6269.zw;
                        }
                        let _e6275 = phi_25156_;
                        let _e6277 = unpack2x16float(_e6275.x);
                        let _e6284 = (_e6263 + _e6256);
                        let _e6289 = global_4.member[(_e6284 >> bitcast<u32>(1i))];
                        if ((_e6284 & 1i) == 0i) {
                            phi_25158_ = _e6289.xy;
                        } else {
                            phi_25158_ = _e6289.zw;
                        }
                        let _e6295 = phi_25158_;
                        let _e6297 = unpack2x16float(_e6295.x);
                        let _e6305 = (_e6233 + (min((_e6243 + 1i), (_e6231.z - 1i)) * _e6231.y));
                        let _e6306 = (_e6305 + _e6253);
                        let _e6311 = global_4.member[(_e6306 >> bitcast<u32>(1i))];
                        if ((_e6306 & 1i) == 0i) {
                            phi_25161_ = _e6311.xy;
                        } else {
                            phi_25161_ = _e6311.zw;
                        }
                        let _e6317 = phi_25161_;
                        let _e6319 = unpack2x16float(_e6317.x);
                        let _e6326 = (_e6305 + _e6256);
                        let _e6331 = global_4.member[(_e6326 >> bitcast<u32>(1i))];
                        if ((_e6326 & 1i) == 0i) {
                            phi_25162_ = _e6331.xy;
                        } else {
                            phi_25162_ = _e6331.zw;
                        }
                        let _e6337 = phi_25162_;
                        let _e6339 = unpack2x16float(_e6337.x);
                        let _e6347 = vec3(_e6239.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6355 = local_7[(_e6229 + 1i)];
                        let _e6357 = (_e6215 + _e6355.x);
                        let _e6361 = ((_e6226 * vec2<f32>(_e6355.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6362 = floor(_e6361);
                        let _e6363 = (_e6361 - _e6362);
                        let _e6365 = i32(_e6362.x);
                        let _e6367 = i32(_e6362.y);
                        phi_25163_ = _e6365;
                        if (_e6365 < 0i) {
                            phi_25163_ = (_e6365 + _e6355.y);
                        }
                        let _e6372 = phi_25163_;
                        phi_25164_ = _e6372;
                        if (_e6372 >= _e6355.y) {
                            phi_25164_ = (_e6372 - _e6355.y);
                        }
                        let _e6377 = phi_25164_;
                        let _e6378 = (_e6377 + 1i);
                        let _e6380 = select(_e6378, 0i, (_e6378 == _e6355.y));
                        let _e6387 = (_e6357 + (max(_e6367, 0i) * _e6355.y));
                        let _e6388 = (_e6387 + _e6377);
                        let _e6393 = global_4.member[(_e6388 >> bitcast<u32>(1i))];
                        if ((_e6388 & 1i) == 0i) {
                            phi_25170_ = _e6393.xy;
                        } else {
                            phi_25170_ = _e6393.zw;
                        }
                        let _e6399 = phi_25170_;
                        let _e6401 = unpack2x16float(_e6399.x);
                        let _e6408 = (_e6387 + _e6380);
                        let _e6413 = global_4.member[(_e6408 >> bitcast<u32>(1i))];
                        if ((_e6408 & 1i) == 0i) {
                            phi_25172_ = _e6413.xy;
                        } else {
                            phi_25172_ = _e6413.zw;
                        }
                        let _e6419 = phi_25172_;
                        let _e6421 = unpack2x16float(_e6419.x);
                        let _e6429 = (_e6357 + (min((_e6367 + 1i), (_e6355.z - 1i)) * _e6355.y));
                        let _e6430 = (_e6429 + _e6377);
                        let _e6435 = global_4.member[(_e6430 >> bitcast<u32>(1i))];
                        if ((_e6430 & 1i) == 0i) {
                            phi_25175_ = _e6435.xy;
                        } else {
                            phi_25175_ = _e6435.zw;
                        }
                        let _e6441 = phi_25175_;
                        let _e6443 = unpack2x16float(_e6441.x);
                        let _e6450 = (_e6429 + _e6380);
                        let _e6455 = global_4.member[(_e6450 >> bitcast<u32>(1i))];
                        if ((_e6450 & 1i) == 0i) {
                            phi_25176_ = _e6455.xy;
                        } else {
                            phi_25176_ = _e6455.zw;
                        }
                        let _e6461 = phi_25176_;
                        let _e6463 = unpack2x16float(_e6461.x);
                        let _e6471 = vec3(_e6363.x);
                        let _e6484 = (_e6164 * (1f - _e6107));
                        phi_26128_ = (_e6105 + ((mix(mix(mix(vec3<f32>(_e6277.x, _e6277.y, unpack2x16float(_e6275.y).x), vec3<f32>(_e6297.x, _e6297.y, unpack2x16float(_e6295.y).x), _e6347), mix(vec3<f32>(_e6319.x, _e6319.y, unpack2x16float(_e6317.y).x), vec3<f32>(_e6339.x, _e6339.y, unpack2x16float(_e6337.y).x), _e6347), vec3(_e6239.y)), mix(mix(vec3<f32>(_e6401.x, _e6401.y, unpack2x16float(_e6399.y).x), vec3<f32>(_e6421.x, _e6421.y, unpack2x16float(_e6419.y).x), _e6471), mix(vec3<f32>(_e6443.x, _e6443.y, unpack2x16float(_e6441.y).x), vec3<f32>(_e6463.x, _e6463.y, unpack2x16float(_e6461.y).x), _e6471), vec3(_e6363.y)), vec3((_e6227 - f32(_e6229)))) * _e6175.w) * _e6484));
                        phi_26127_ = (_e6107 + _e6484);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6489 = phi_26128_;
                        let _e6491 = phi_26127_;
                        phi_25211_ = _e6489;
                        phi_25145_ = _e6491;
                        phi_25144_ = (_e6109 + 1i);
                    }
                }
                let _e6494 = local_60;
                let _e6498 = local_61;
                let _e6499 = (_e6498 + (_e6100 * (1f - _e6494)));
                phi_5234_ = _e1927;
                if _e1927 {
                    let _e6502 = global.member_33[2u];
                    phi_5234_ = (_e6502 > 0.5f);
                }
                let _e6505 = phi_5234_;
                phi_25321_ = _e6499;
                if _e6505 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6508 = global.member_31;
                            let _e6509 = _e6508.xyz;
                            let _e6512 = global.member_33[0u];
                            let _e6517 = global.member_31[3u];
                            let _e6526 = global.member_32[1u];
                            let _e6532 = global.member_32[0u];
                            let _e6535 = (((_e6532 * (1f - smoothstep((_e6512 * 0.5f), _e6512, abs((dot(_e6509, _e1277) - _e6517))))) * smoothstep(0.5f, 0.9f, dot(_e1284, _e6509))) * (1f - smoothstep((_e6526 * 0.5f), _e6526, _e4185)));
                            if (_e6535 <= 0f) {
                                phi_25287_ = _e6499;
                                break;
                            }
                            let _e6542 = global.member_32[3u];
                            let _e6544 = (_e1277 + ((_e1269 - (_e6509 * dot(_e1269, _e6509))) * _e6542));
                            let _e6546 = global.member_30;
                            let _e6551 = (_e6546 * vec4<f32>(_e6544.x, _e6544.y, _e6544.z, 1f));
                            let _e6563 = global.member_32[2u];
                            phi_25286_ = 0f;
                            phi_25285_ = vec3<f32>(0f, 0f, 0f);
                            phi_25284_ = 0i;
                            loop {
                                let _e6566 = phi_25286_;
                                let _e6568 = phi_25285_;
                                let _e6570 = phi_25284_;
                                local_62 = _e6568;
                                local_63 = _e6566;
                                if (_e6570 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6572 = f32(_e6570);
                                    let _e6577 = (_e6572 * 2.3999631f);
                                    let _e6581 = global.member_33[1u];
                                    let _e6586 = ((((vec2<f32>(_e6551.x, -(_e6551.y)) / vec2(_e6551.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6577) * _e6581), sin(_e6577)) * (sqrt(((_e6572 + 0.5f) * 0.083333336f)) * (_e6563 * _e4185))));
                                    let _e6588 = min(_e6586, (vec2<f32>(1f, 1f) - _e6586));
                                    let _e6592 = smoothstep(0f, 0.04f, min(_e6588.x, _e6588.y));
                                    let _e6594 = textureSampleLevel(global_23, global_6, clamp(_e6586, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6595 = _e6594.xyz;
                                    phi_25286_ = (_e6566 + (_e6594.w * _e6592));
                                    phi_25285_ = (_e6568 + ((_e6595 / (vec3<f32>(1f, 1f, 1f) - min(_e6595, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6592));
                                    phi_25284_ = (_e6570 + 1i);
                                }
                            }
                            let _e6606 = local_62;
                            let _e6609 = local_63;
                            phi_25287_ = mix(_e6499, ((_e6606 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6499 * (1f - (_e6609 * 0.083333336f)))), vec3(_e6535));
                            break;
                        }
                    }
                    let _e6617 = phi_25287_;
                    phi_25321_ = _e6617;
                }
                let _e6619 = phi_25321_;
                phi_25320_ = _e6619;
            }
            let _e6621 = phi_25320_;
            phi_25579_ = (_e4650 + (((_e4645 * (_e5935 - _e4514)) + (_e4643 * (_e6621 - _e4638))) * _e2013));
        }
        let _e6630 = phi_25579_;
        let _e6633 = global.member_13[3u];
        phi_25657_ = _e6630;
        if (_e6633 > 0.5f) {
            let _e6636 = global.member_11;
            let _e6641 = global.member_11[3u];
            let _e6643 = global_3;
            let _e6644 = _e6643.xy;
            let _e6646 = global.member_12;
            let _e6651 = global.member_13;
            let _e6654 = clamp(floor((_e6644 * _e6646.xy)), vec2<f32>(0f, 0f), (_e6651.xy - vec2<f32>(1f, 1f)));
            let _e6659 = global.member_12[2u];
            let _e6663 = global.member_12[3u];
            let _e6668 = global.member_13[2u];
            let _e6673 = global.member_13[1u];
            let _e6679 = global.member_13[0u];
            let _e6683 = u32(((((clamp(floor(((log2(max((dot(_e6636.xyz, _e1277) + _e6641), 0.000001f)) * _e6659) + _e6663)), 0f, (_e6668 - 1f)) * _e6673) + _e6654.y) * _e6679) + _e6654.x));
            let _e6690 = global_21.member[(_e6683 >> bitcast<u32>(2i))][(_e6683 & 3u)];
            let _e6691 = (_e6690 & 65535u);
            phi_25578_ = _e6630;
            phi_25422_ = _e6691;
            loop {
                let _e6695 = phi_25578_;
                let _e6697 = phi_25422_;
                local_82 = _e6695;
                if (_e6697 < (_e6691 + (_e6690 >> bitcast<u32>(16i)))) {
                    let _e6700 = (_e6697 / 3u);
                    let _e6707 = global_22.member[(_e6700 >> bitcast<u32>(2i))][(_e6700 & 3u)];
                    let _e6713 = ((_e6707 >> bitcast<u32>(((_e6697 - (_e6700 * 3u)) * 10u))) & 1023u);
                    let _e6716 = global_17.member[_e6713];
                    let _e6718 = (_e6716.xyz - _e1277);
                    let _e6719 = dot(_e6718, _e6718);
                    let _e6721 = (_e6719 * _e6716.w);
                    let _e6724 = clamp((1f - (_e6721 * _e6721)), 0f, 1f);
                    let _e6727 = (_e6718 * inverseSqrt(max(_e6719, 0.00000001f)));
                    let _e6730 = global_19.member[_e6713];
                    let _e6733 = global_20.member[_e6713];
                    let _e6741 = clamp(((dot(-(_e6727), _e6733.xyz) * _e6730.w) + _e6733.w), 0f, 1f);
                    let _e6748 = (_e6730.xyz * ((((_e6724 * _e6724) * _e6741) * _e6741) / max(_e6719, 0.0001f)));
                    phi_25576_ = _e6748;
                    if _e1287 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6752 = global.member_21[2u];
                                let _e6753 = u32(_e6752);
                                if (_e6713 < _e6753) {
                                    let _e6757 = global.member_26[_e6713];
                                    let _e6760 = global.member_15[_e6713];
                                    let _e6769 = (_e6757.z * max((_e6760 * vec4<f32>(_e1277.x, _e1277.y, _e1277.z, 1f)).w, 0f));
                                    let _e6772 = global.member_25[0u];
                                    let _e6778 = global.member_25[1u];
                                    let _e6781 = ((_e1277 + (_e1284 * (_e6769 * _e6772))) + (_e6727 * (_e6769 * _e6778)));
                                    let _e6786 = (_e6760 * vec4<f32>(_e6781.x, _e6781.y, _e6781.z, 1f));
                                    if (_e6786.w <= 0f) {
                                        phi_25459_ = 1f;
                                        break;
                                    }
                                    let _e6791 = (_e6786.xyz / vec3(_e6786.w));
                                    let _e6793 = (_e6791.x < 0f);
                                    phi_18054_ = _e6793;
                                    if !(_e6793) {
                                        phi_18054_ = (_e6791.x > 1f);
                                    }
                                    let _e6797 = phi_18054_;
                                    phi_18061_ = _e6797;
                                    if !(_e6797) {
                                        phi_18061_ = (_e6791.y < 0f);
                                    }
                                    let _e6802 = phi_18061_;
                                    phi_18068_ = _e6802;
                                    if !(_e6802) {
                                        phi_18068_ = (_e6791.y > 1f);
                                    }
                                    let _e6807 = phi_18068_;
                                    phi_18075_ = _e6807;
                                    if !(_e6807) {
                                        phi_18075_ = (_e6791.z > 1f);
                                    }
                                    let _e6812 = phi_18075_;
                                    if _e6812 {
                                        phi_25459_ = 1f;
                                        break;
                                    }
                                    let _e6815 = _e6757.xy;
                                    let _e6817 = global.member_23;
                                    let _e6818 = _e6817.zw;
                                    let _e6821 = global.member_25[3u];
                                    let _e6823 = (_e6815 + (_e6791.xy * _e6818));
                                    let _e6825 = global.member_22;
                                    let _e6826 = _e6825.xy;
                                    let _e6827 = (_e6826 * 0.5f);
                                    let _e6828 = (_e6815 + _e6827);
                                    let _e6830 = ((_e6815 + _e6818) - _e6827);
                                    let _e6835 = vec4<f32>(_e6828.x, _e6828.y, _e6830.x, _e6830.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6839 = global.member_25[2u];
                                            let _e6840 = i32(_e6839);
                                            if (_e6840 > 0i) {
                                                let _e6847 = (fract((52.982918f * fract(dot(_e6644, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_25458_ = vec2<f32>(cos(_e6847), sin(_e6847));
                                                phi_25456_ = 0f;
                                                phi_25455_ = 0f;
                                                phi_25454_ = 0i;
                                                loop {
                                                    let _e6854 = phi_25458_;
                                                    let _e6856 = phi_25456_;
                                                    let _e6858 = phi_25455_;
                                                    let _e6860 = phi_25454_;
                                                    local_64 = _e6858;
                                                    local_65 = _e6856;
                                                    if (_e6860 < _e6840) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6864 = ((f32(_e6860) + 0.5f) * (1f / f32(_e6840)));
                                                        let _e6868 = (1f - (0.5f * _e6864));
                                                        let _e6873 = clamp((_e6823 + ((_e6854 * sqrt(_e6864)) * (_e6826 * _e6821))), _e6835.xy, _e6835.zw);
                                                        let _e6878 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6873.x, _e6873.y, _e6791.z).xy, _e6791.z);
                                                        phi_25458_ = vec2<f32>(((_e6854.x * -0.7373688f) - (_e6854.y * 0.6754903f)), ((_e6854.x * 0.6754903f) + (_e6854.y * -0.7373688f)));
                                                        phi_25456_ = (_e6856 + _e6868);
                                                        phi_25455_ = (_e6858 + (_e6868 * _e6878));
                                                        phi_25454_ = (_e6860 + 1i);
                                                    }
                                                }
                                                let _e6893 = local_64;
                                                let _e6895 = local_65;
                                                phi_25457_ = (_e6893 / _e6895);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6900 = global.member_22[2u];
                                                    let _e6901 = i32(_e6900);
                                                    if (_e6901 <= 0i) {
                                                        let _e6905 = clamp(_e6823, _e6835.xy, _e6835.zw);
                                                        let _e6910 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6905.x, _e6905.y, _e6791.z).xy, _e6791.z);
                                                        phi_25453_ = _e6910;
                                                        break;
                                                    }
                                                    let _e6912 = ((_e6823 / _e6826) + vec2<f32>(0.5f, 0.5f));
                                                    let _e6913 = floor(_e6912);
                                                    let _e6914 = (_e6912 - _e6913);
                                                    let _e6916 = (_e6901 == 1i);
                                                    if _e6916 {
                                                        let _e6917 = (_e6914 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e6917);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e6917);
                                                        let _e6923 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e6914) / _e6923) - vec2<f32>(1f, 1f));
                                                        let _e6927 = local_3[1i];
                                                        local_4[1i] = ((_e6914 / _e6927) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e6931 = (_e6914 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e6931);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e6931);
                                                        let _e6939 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e6914 * 2f)) / _e6939) - vec2<f32>(2f, 2f));
                                                        let _e6944 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e6914) / _e6944);
                                                        let _e6947 = local_3[2i];
                                                        local_4[2i] = ((_e6914 / _e6947) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e6952 = select(3i, 2i, _e6916);
                                                    phi_25446_ = 0f;
                                                    phi_25443_ = 0i;
                                                    loop {
                                                        let _e6954 = phi_25446_;
                                                        let _e6956 = phi_25443_;
                                                        local_66 = _e6954;
                                                        if (_e6956 < _e6952) {
                                                            phi_25452_ = _e6954;
                                                            phi_25449_ = 0i;
                                                            loop {
                                                                let _e6959 = phi_25452_;
                                                                let _e6961 = phi_25449_;
                                                                local_80 = _e6959;
                                                                if (_e6961 < _e6952) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e6965 = local_4[_e6961][0u];
                                                                    let _e6968 = local_4[_e6956][1u];
                                                                    let _e6974 = clamp((_e6826 * ((_e6913 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6965, _e6968))), _e6835.xy, _e6835.zw);
                                                                    let _e6977 = local_3[_e6961][0u];
                                                                    let _e6980 = local_3[_e6956][1u];
                                                                    let _e6986 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6974.x, _e6974.y, _e6791.z).xy, _e6791.z);
                                                                    phi_25452_ = (_e6959 + ((_e6977 * _e6980) * _e6986));
                                                                    phi_25449_ = (_e6961 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9055 = local_80;
                                                            phi_25446_ = _e9055;
                                                            phi_25443_ = (_e6956 + 1i);
                                                        }
                                                    }
                                                    let _e6992 = local_66;
                                                    phi_25453_ = (_e6992 * select(0.0069444445f, 0.0625f, _e6916));
                                                    break;
                                                }
                                            }
                                            let _e6995 = phi_25453_;
                                            phi_25457_ = _e6995;
                                            break;
                                        }
                                    }
                                    let _e6997 = phi_25457_;
                                    phi_25459_ = _e6997;
                                    break;
                                }
                                let _e6998 = (_e6713 - _e6753);
                                let _e7001 = global.member_21[3u];
                                if (_e6998 >= u32(_e7001)) {
                                    phi_25459_ = 1f;
                                    break;
                                }
                                let _e7006 = global.member_27[_e6998];
                                let _e7009 = global.member_28[_e6998];
                                let _e7011 = _e7006.xyz;
                                let _e7014 = (_e7006.w * length((_e1277 - _e7011)));
                                let _e7017 = global.member_25[0u];
                                let _e7023 = global.member_25[1u];
                                let _e7027 = (((_e1277 + (_e1284 * (_e7014 * _e7017))) + (_e6727 * (_e7014 * _e7023))) - _e7011);
                                let _e7028 = abs(_e7027);
                                let _e7031 = (_e7028.x >= _e7028.y);
                                phi_18147_ = _e7031;
                                if _e7031 {
                                    phi_18147_ = (_e7028.x >= _e7028.z);
                                }
                                let _e7035 = phi_18147_;
                                if _e7035 {
                                    phi_25425_ = select(1i, 0i, (_e7027.x > 0f));
                                    phi_25423_ = _e7028.x;
                                } else {
                                    let _e7040 = (_e7028.y >= _e7028.z);
                                    if _e7040 {
                                        phi_25426_ = select(3i, 2i, (_e7027.y > 0f));
                                    } else {
                                        phi_25426_ = select(5i, 4i, (_e7027.z > 0f));
                                    }
                                    let _e7048 = phi_25426_;
                                    phi_25425_ = _e7048;
                                    phi_25423_ = select(_e7028.z, _e7028.y, _e7040);
                                }
                                let _e7051 = phi_25425_;
                                let _e7053 = phi_25423_;
                                if (_e7053 <= 0f) {
                                    phi_25459_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e7056 = local_5[_e7051];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e7059 = local_6[_e7051];
                                let _e7064 = global.member_24[2u];
                                let _e7067 = (vec2<f32>(dot(_e7027, _e7056), dot(_e7027, _e7059)) / vec2((_e7053 * _e7064)));
                                let _e7071 = (_e7009.z + (_e7009.w / _e7053));
                                if (_e7071 > 1f) {
                                    phi_25459_ = 1f;
                                    break;
                                }
                                let _e7086 = global.member_24;
                                let _e7087 = _e7086.xy;
                                let _e7089 = (_e7009.xy + (vec2<f32>(f32((_e7051 - (i32(floor((f32(_e7051) / f32(3i)))) * 3i))), f32((_e7051 / 3i))) * _e7087));
                                let _e7099 = global.member_25[3u];
                                let _e7101 = (_e7089 + (vec2<f32>((0.5f + (0.5f * _e7067.x)), (0.5f - (0.5f * _e7067.y))) * _e7087));
                                let _e7103 = global.member_22;
                                let _e7104 = _e7103.xy;
                                let _e7105 = (_e7104 * 0.5f);
                                let _e7106 = (_e7089 + _e7105);
                                let _e7108 = ((_e7089 + _e7087) - _e7105);
                                let _e7113 = vec4<f32>(_e7106.x, _e7106.y, _e7108.x, _e7108.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7117 = global.member_25[2u];
                                        let _e7118 = i32(_e7117);
                                        if (_e7118 > 0i) {
                                            let _e7125 = (fract((52.982918f * fract(dot(_e6644, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_25442_ = vec2<f32>(cos(_e7125), sin(_e7125));
                                            phi_25440_ = 0f;
                                            phi_25439_ = 0f;
                                            phi_25438_ = 0i;
                                            loop {
                                                let _e7132 = phi_25442_;
                                                let _e7134 = phi_25440_;
                                                let _e7136 = phi_25439_;
                                                let _e7138 = phi_25438_;
                                                local_67 = _e7136;
                                                local_68 = _e7134;
                                                if (_e7138 < _e7118) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7142 = ((f32(_e7138) + 0.5f) * (1f / f32(_e7118)));
                                                    let _e7146 = (1f - (0.5f * _e7142));
                                                    let _e7151 = clamp((_e7101 + ((_e7132 * sqrt(_e7142)) * (_e7104 * _e7099))), _e7113.xy, _e7113.zw);
                                                    let _e7156 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7151.x, _e7151.y, _e7071).xy, _e7071);
                                                    phi_25442_ = vec2<f32>(((_e7132.x * -0.7373688f) - (_e7132.y * 0.6754903f)), ((_e7132.x * 0.6754903f) + (_e7132.y * -0.7373688f)));
                                                    phi_25440_ = (_e7134 + _e7146);
                                                    phi_25439_ = (_e7136 + (_e7146 * _e7156));
                                                    phi_25438_ = (_e7138 + 1i);
                                                }
                                            }
                                            let _e7171 = local_67;
                                            let _e7173 = local_68;
                                            phi_25441_ = (_e7171 / _e7173);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7178 = global.member_22[2u];
                                                let _e7179 = i32(_e7178);
                                                if (_e7179 <= 0i) {
                                                    let _e7183 = clamp(_e7101, _e7113.xy, _e7113.zw);
                                                    let _e7188 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7183.x, _e7183.y, _e7071).xy, _e7071);
                                                    phi_25437_ = _e7188;
                                                    break;
                                                }
                                                let _e7190 = ((_e7101 / _e7104) + vec2<f32>(0.5f, 0.5f));
                                                let _e7191 = floor(_e7190);
                                                let _e7192 = (_e7190 - _e7191);
                                                let _e7194 = (_e7179 == 1i);
                                                if _e7194 {
                                                    let _e7195 = (_e7192 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e7195);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e7195);
                                                    let _e7201 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e7192) / _e7201) - vec2<f32>(1f, 1f));
                                                    let _e7205 = local_1[1i];
                                                    local_2[1i] = ((_e7192 / _e7205) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e7209 = (_e7192 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e7209);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e7209);
                                                    let _e7217 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e7192 * 2f)) / _e7217) - vec2<f32>(2f, 2f));
                                                    let _e7222 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e7192) / _e7222);
                                                    let _e7225 = local_1[2i];
                                                    local_2[2i] = ((_e7192 / _e7225) + vec2<f32>(2f, 2f));
                                                }
                                                let _e7230 = select(3i, 2i, _e7194);
                                                phi_25430_ = 0f;
                                                phi_25427_ = 0i;
                                                loop {
                                                    let _e7232 = phi_25430_;
                                                    let _e7234 = phi_25427_;
                                                    local_69 = _e7232;
                                                    if (_e7234 < _e7230) {
                                                        phi_25436_ = _e7232;
                                                        phi_25433_ = 0i;
                                                        loop {
                                                            let _e7237 = phi_25436_;
                                                            let _e7239 = phi_25433_;
                                                            local_81 = _e7237;
                                                            if (_e7239 < _e7230) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e7243 = local_2[_e7239][0u];
                                                                let _e7246 = local_2[_e7234][1u];
                                                                let _e7252 = clamp((_e7104 * ((_e7191 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7243, _e7246))), _e7113.xy, _e7113.zw);
                                                                let _e7255 = local_1[_e7239][0u];
                                                                let _e7258 = local_1[_e7234][1u];
                                                                let _e7264 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7252.x, _e7252.y, _e7071).xy, _e7071);
                                                                phi_25436_ = (_e7237 + ((_e7255 * _e7258) * _e7264));
                                                                phi_25433_ = (_e7239 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9074 = local_81;
                                                        phi_25430_ = _e9074;
                                                        phi_25427_ = (_e7234 + 1i);
                                                    }
                                                }
                                                let _e7270 = local_69;
                                                phi_25437_ = (_e7270 * select(0.0069444445f, 0.0625f, _e7194));
                                                break;
                                            }
                                        }
                                        let _e7273 = phi_25437_;
                                        phi_25441_ = _e7273;
                                        break;
                                    }
                                }
                                let _e7275 = phi_25441_;
                                phi_25459_ = _e7275;
                                break;
                            }
                        }
                        let _e7277 = phi_25459_;
                        phi_25576_ = (_e6748 * _e7277);
                    }
                    let _e7280 = phi_25576_;
                    let _e7282 = normalize((_e6727 + _e1279));
                    let _e7284 = clamp(dot(_e1269, _e6727), 0f, 1f);
                    let _e7286 = clamp(dot(_e1269, _e7282), 0f, 1f);
                    let _e7292 = (_e4190 + (_e4227 * pow((1f - clamp(dot(_e1279, _e7282), 0f, 1f)), 5f)));
                    let _e7295 = (((_e7286 * _e7286) * _e4232) + 1f);
                    local_79 = (_e6695 + (((((vec3<f32>(1f, 1f, 1f) - _e7292) * _e4188) + ((_e7292 * ((_e4230 / ((3.1415927f * _e7295) * _e7295)) * (0.5f / max(((_e7284 * _e4242) + (_e4222 * sqrt((((_e7284 * _e7284) * _e4239) + _e4230)))), 0.00001f)))) * 3.1415927f)) * _e7284) * _e7280));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9041 = local_79;
                    phi_25578_ = _e9041;
                    phi_25422_ = (_e6697 + bitcast<u32>(1i));
                }
            }
            let _e9085 = local_82;
            phi_25657_ = _e9085;
        }
        let _e7320 = phi_25657_;
        phi_25653_ = _e7320;
    }
    let _e7322 = phi_25653_;
    let _e7325 = global_9.member_1[1u];
    let _e7329 = global_9.member_5;
    let _e7331 = textureSample(global_30, global_6, _e297);
    let _e7334 = global_28;
    let _e7340 = -(length(_e1278));
    let _e7343 = global.member_7[3u];
    let _e7349 = global.member_9[3u];
    phi_25743_ = (1f - exp((_e7340 * _e7343)));
    if (_e7349 != 0f) {
        let _e7353 = (_e7349 * (_e1277 - _e1276).y);
        if (abs(_e7353) < 0.0001f) {
            phi_25740_ = (1f - (0.5f * _e7353));
        } else {
            phi_25740_ = ((1f - exp(min(-(_e7353), 60f))) / _e7353);
        }
        let _e7364 = phi_25740_;
        let _e7368 = global.member_6[1u];
        let _e7371 = global.member_6[3u];
        phi_25743_ = (1f - exp(((_e7340 * (_e7343 * exp(min((-(_e7349) * (_e7368 - _e7371)), 30f)))) * _e7364)));
    }
    let _e7382 = phi_25743_;
    let _e7384 = global.member_7;
    let _e7390 = global.member_34[2u];
    phi_25794_ = mix((mix(_e7322, _e1919, vec3(_e7325)) + ((_e7329.xyz * _e7331.xyz) * (vec3<f32>(1f, 1f, 1f) + _e7334.yzw))), _e7384.xyz, vec3(_e7382));
    if (_e7390 > 0.5f) {
        let _e7394 = global.member_29[0u];
        if (_e7394 > 0.5f) {
            let _e7397 = global.member_29;
            let _e7404 = ((_e7397.z * _e1269.x) - (_e7397.w * _e1269.z));
            let _e7408 = ((_e7397.w * _e1269.x) + (_e7397.z * _e1269.z));
            let _e7412 = (1.092548f * _e7404);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1269.y), (0.488603f * _e7408), (0.488603f * _e7404), (_e7412 * _e1269.y), ((1.092548f * _e1269.y) * _e7408), (0.315392f * (((3f * _e7408) * _e7408) - 1f)), (_e7412 * _e7408), (0.546274f * ((_e7404 * _e7404) - (_e1269.y * _e1269.y))));
            phi_25753_ = vec3<f32>(0f, 0f, 0f);
            phi_25752_ = 0i;
            loop {
                let _e7427 = phi_25753_;
                let _e7429 = phi_25752_;
                local_70 = _e7427;
                if (_e7429 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e7433 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e7429, 0i)), 0i);
                    let _e7436 = local[_e7429];
                    phi_25753_ = (_e7427 + (_e7433.xyz * _e7436));
                    phi_25752_ = (_e7429 + 1i);
                }
            }
            let _e7441 = local_70;
            let _e7445 = global.member_29[1u];
            phi_25754_ = (max(_e7441, vec3<f32>(0f, 0f, 0f)) * _e7445);
        } else {
            let _e7448 = global.member_9;
            let _e7451 = global.member_8;
            let _e7460 = global.member_8[3u];
            phi_25754_ = (mix(_e7448.xyz, _e7451.xyz, vec3(((_e1269.y * 0.5f) + 0.5f))) * _e7460);
        }
        let _e7463 = phi_25754_;
        let _e7466 = global.member_34[1u];
        phi_25759_ = _e7463;
        if (_e7466 > 0.5f) {
            let _e7471 = global.member_34[0u];
            phi_25758_ = _e7463;
            phi_25757_ = 0i;
            loop {
                let _e7474 = phi_25758_;
                let _e7476 = phi_25757_;
                local_83 = _e7474;
                if (_e7476 < i32(_e7466)) {
                    let _e7479 = (8i * (i32(_e7471) + _e7476));
                    let _e7483 = global_4.member[(_e7479 + 3i)];
                    let _e7484 = bitcast<vec4<f32>>(_e7483);
                    let _e7487 = global_4.member[_e7479];
                    let _e7488 = bitcast<vec4<f32>>(_e7487);
                    let _e7492 = global_4.member[(_e7479 + 1i)];
                    let _e7493 = bitcast<vec4<f32>>(_e7492);
                    let _e7497 = global_4.member[(_e7479 + 2i)];
                    let _e7498 = bitcast<vec4<f32>>(_e7497);
                    let _e7499 = _e7488.xyz;
                    let _e7503 = _e7493.xyz;
                    let _e7507 = _e7498.xyz;
                    let _e7511 = vec3<f32>((dot(_e7499, _e1277) + _e7488.w), (dot(_e7503, _e1277) + _e7493.w), (dot(_e7507, _e1277) + _e7498.w));
                    let _e7512 = _e7484.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7516 = (_e7512 - abs(_e7511));
                            let _e7521 = min(_e7516.x, min(_e7516.y, _e7516.z));
                            if (_e7521 <= 0f) {
                                phi_25959_ = 0f;
                                break;
                            }
                            if (_e7484.w <= 0f) {
                                phi_25959_ = 1f;
                                break;
                            }
                            let _e7525 = min((_e7521 / _e7484.w), 1f);
                            phi_25959_ = ((_e7525 * _e7525) * (3f - (2f * _e7525)));
                            break;
                        }
                    }
                    let _e7531 = phi_25959_;
                    if (_e7531 <= 0f) {
                        phi_26157_ = _e7474;
                        continue;
                    }
                    let _e7536 = global_4.member[(_e7479 + 4i)];
                    let _e7538 = bitcast<vec4<f32>>(_e7536).xyz;
                    let _e7542 = global_4.member[(_e7479 + 5i)];
                    let _e7543 = bitcast<vec4<f32>>(_e7542);
                    let _e7548 = global_4.member[(_e7479 + 6i)][0u];
                    let _e7549 = bitcast<i32>(_e7548);
                    let _e7550 = dot(_e7499, _e1269);
                    let _e7551 = dot(_e7503, _e1269);
                    let _e7552 = dot(_e7507, _e1269);
                    let _e7553 = vec3<f32>(_e7550, _e7551, _e7552);
                    let _e7559 = ((_e1277 + (_e1269 * _e7543.x)) + (_e1279 * _e7543.y));
                    let _e7574 = clamp(((((vec3<f32>((dot(_e7499, _e7559) + _e7488.w), (dot(_e7503, _e7559) + _e7493.w), (dot(_e7507, _e7559) + _e7498.w)) + _e7512) / max((_e7512 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e7538) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e7538 - vec3<f32>(1f, 1f, 1f)));
                    let _e7575 = vec3<i32>(_e7538);
                    let _e7579 = min(vec3<i32>(_e7574), max((_e7575 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7581 = (_e7574 - vec3<f32>(_e7579));
                    let _e7582 = (0.488603f * _e7551);
                    let _e7583 = (0.488603f * _e7552);
                    let _e7584 = (0.488603f * _e7550);
                    let _e7585 = (1.092548f * _e7550);
                    let _e7586 = (_e7585 * _e7551);
                    let _e7588 = ((1.092548f * _e7551) * _e7552);
                    let _e7592 = (0.315392f * (((3f * _e7552) * _e7552) - 1f));
                    let _e7593 = (_e7585 * _e7552);
                    let _e7597 = (0.546274f * ((_e7550 * _e7550) - (_e7551 * _e7551)));
                    let _e7598 = (_e7575 - vec3<i32>(1i, 1i, 1i));
                    let _e7599 = min(_e7579, _e7598);
                    let _e7610 = (_e7549 + ((_e7599.x + (_e7575.x * (_e7599.y + (_e7575.y * _e7599.z)))) * 4i));
                    let _e7611 = (vec3<f32>(1f, 1f, 1f) - _e7581);
                    let _e7618 = ((((((vec3<f32>(_e7599) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7538) * _e7512) * 2f) - _e7512) - _e7511);
                    let _e7624 = (dot((_e7618 * inverseSqrt(max(dot(_e7618, _e7618), 0.0000000001f))), _e7553) + 1f);
                    let _e7627 = (_e7611.x * _e7611.y);
                    let _e7634 = (_e7610 + 3i);
                    let _e7638 = global_4.member[_e7634][1u];
                    let _e7643 = (((_e7627 * _e7611.z) * ((0.25f * (_e7624 * _e7624)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7638).y > 0.5f)));
                    let _e7646 = global_4.member[_e7610];
                    let _e7650 = global_4.member[(_e7610 + 1i)];
                    let _e7654 = global_4.member[(_e7610 + 2i)];
                    let _e7657 = global_4.member[_e7634];
                    let _e7659 = unpack2x16float(_e7646.x);
                    let _e7661 = unpack2x16float(_e7646.y);
                    let _e7663 = unpack2x16float(_e7646.z);
                    let _e7665 = unpack2x16float(_e7646.w);
                    let _e7667 = unpack2x16float(_e7650.x);
                    let _e7669 = unpack2x16float(_e7650.y);
                    let _e7671 = unpack2x16float(_e7650.z);
                    let _e7673 = unpack2x16float(_e7650.w);
                    let _e7675 = unpack2x16float(_e7654.x);
                    let _e7677 = unpack2x16float(_e7654.y);
                    let _e7679 = unpack2x16float(_e7654.z);
                    let _e7681 = unpack2x16float(_e7654.w);
                    let _e7683 = unpack2x16float(_e7657.x);
                    let _e7739 = ((((((((((vec3<f32>(_e7659.x, _e7659.y, _e7661.x) * 0.282095f) + (vec3<f32>(_e7661.y, _e7663.x, _e7663.y) * _e7582)) + (vec3<f32>(_e7665.x, _e7665.y, _e7667.x) * _e7583)) + (vec3<f32>(_e7667.y, _e7669.x, _e7669.y) * _e7584)) + (vec3<f32>(_e7671.x, _e7671.y, _e7673.x) * _e7586)) + (vec3<f32>(_e7673.y, _e7675.x, _e7675.y) * _e7588)) + (vec3<f32>(_e7677.x, _e7677.y, _e7679.x) * _e7592)) + (vec3<f32>(_e7679.y, _e7681.x, _e7681.y) * _e7593)) + (vec3<f32>(_e7683.x, _e7683.y, unpack2x16float(_e7657.y).x) * _e7597)) * _e7643);
                    let _e7745 = min((_e7579 + vec3<i32>(1i, 0i, 0i)), _e7598);
                    let _e7754 = (_e7549 + ((_e7745.x + (_e7575.x * (_e7745.y + (_e7575.y * _e7745.z)))) * 4i));
                    let _e7761 = ((((((vec3<f32>(_e7745) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7538) * _e7512) * 2f) - _e7512) - _e7511);
                    let _e7767 = (dot((_e7761 * inverseSqrt(max(dot(_e7761, _e7761), 0.0000000001f))), _e7553) + 1f);
                    let _e7769 = (_e7581.x * _e7611.y);
                    let _e7775 = (_e7754 + 3i);
                    let _e7779 = global_4.member[_e7775][1u];
                    let _e7784 = (((_e7769 * _e7611.z) * ((0.25f * (_e7767 * _e7767)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7779).y > 0.5f)));
                    let _e7787 = global_4.member[_e7754];
                    let _e7791 = global_4.member[(_e7754 + 1i)];
                    let _e7795 = global_4.member[(_e7754 + 2i)];
                    let _e7798 = global_4.member[_e7775];
                    let _e7800 = unpack2x16float(_e7787.x);
                    let _e7802 = unpack2x16float(_e7787.y);
                    let _e7804 = unpack2x16float(_e7787.z);
                    let _e7806 = unpack2x16float(_e7787.w);
                    let _e7808 = unpack2x16float(_e7791.x);
                    let _e7810 = unpack2x16float(_e7791.y);
                    let _e7812 = unpack2x16float(_e7791.z);
                    let _e7814 = unpack2x16float(_e7791.w);
                    let _e7816 = unpack2x16float(_e7795.x);
                    let _e7818 = unpack2x16float(_e7795.y);
                    let _e7820 = unpack2x16float(_e7795.z);
                    let _e7822 = unpack2x16float(_e7795.w);
                    let _e7824 = unpack2x16float(_e7798.x);
                    let _e7880 = ((((((((((vec3<f32>(_e7800.x, _e7800.y, _e7802.x) * 0.282095f) + (vec3<f32>(_e7802.y, _e7804.x, _e7804.y) * _e7582)) + (vec3<f32>(_e7806.x, _e7806.y, _e7808.x) * _e7583)) + (vec3<f32>(_e7808.y, _e7810.x, _e7810.y) * _e7584)) + (vec3<f32>(_e7812.x, _e7812.y, _e7814.x) * _e7586)) + (vec3<f32>(_e7814.y, _e7816.x, _e7816.y) * _e7588)) + (vec3<f32>(_e7818.x, _e7818.y, _e7820.x) * _e7592)) + (vec3<f32>(_e7820.y, _e7822.x, _e7822.y) * _e7593)) + (vec3<f32>(_e7824.x, _e7824.y, unpack2x16float(_e7798.y).x) * _e7597)) * _e7784);
                    let _e7887 = min((_e7579 + vec3<i32>(0i, 1i, 0i)), _e7598);
                    let _e7896 = (_e7549 + ((_e7887.x + (_e7575.x * (_e7887.y + (_e7575.y * _e7887.z)))) * 4i));
                    let _e7903 = ((((((vec3<f32>(_e7887) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7538) * _e7512) * 2f) - _e7512) - _e7511);
                    let _e7909 = (dot((_e7903 * inverseSqrt(max(dot(_e7903, _e7903), 0.0000000001f))), _e7553) + 1f);
                    let _e7911 = (_e7611.x * _e7581.y);
                    let _e7917 = (_e7896 + 3i);
                    let _e7921 = global_4.member[_e7917][1u];
                    let _e7926 = (((_e7911 * _e7611.z) * ((0.25f * (_e7909 * _e7909)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7921).y > 0.5f)));
                    let _e7929 = global_4.member[_e7896];
                    let _e7933 = global_4.member[(_e7896 + 1i)];
                    let _e7937 = global_4.member[(_e7896 + 2i)];
                    let _e7940 = global_4.member[_e7917];
                    let _e7942 = unpack2x16float(_e7929.x);
                    let _e7944 = unpack2x16float(_e7929.y);
                    let _e7946 = unpack2x16float(_e7929.z);
                    let _e7948 = unpack2x16float(_e7929.w);
                    let _e7950 = unpack2x16float(_e7933.x);
                    let _e7952 = unpack2x16float(_e7933.y);
                    let _e7954 = unpack2x16float(_e7933.z);
                    let _e7956 = unpack2x16float(_e7933.w);
                    let _e7958 = unpack2x16float(_e7937.x);
                    let _e7960 = unpack2x16float(_e7937.y);
                    let _e7962 = unpack2x16float(_e7937.z);
                    let _e7964 = unpack2x16float(_e7937.w);
                    let _e7966 = unpack2x16float(_e7940.x);
                    let _e8022 = ((((((((((vec3<f32>(_e7942.x, _e7942.y, _e7944.x) * 0.282095f) + (vec3<f32>(_e7944.y, _e7946.x, _e7946.y) * _e7582)) + (vec3<f32>(_e7948.x, _e7948.y, _e7950.x) * _e7583)) + (vec3<f32>(_e7950.y, _e7952.x, _e7952.y) * _e7584)) + (vec3<f32>(_e7954.x, _e7954.y, _e7956.x) * _e7586)) + (vec3<f32>(_e7956.y, _e7958.x, _e7958.y) * _e7588)) + (vec3<f32>(_e7960.x, _e7960.y, _e7962.x) * _e7592)) + (vec3<f32>(_e7962.y, _e7964.x, _e7964.y) * _e7593)) + (vec3<f32>(_e7966.x, _e7966.y, unpack2x16float(_e7940.y).x) * _e7597)) * _e7926);
                    let _e8029 = min((_e7579 + vec3<i32>(1i, 1i, 0i)), _e7598);
                    let _e8038 = (_e7549 + ((_e8029.x + (_e7575.x * (_e8029.y + (_e7575.y * _e8029.z)))) * 4i));
                    let _e8045 = ((((((vec3<f32>(_e8029) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7538) * _e7512) * 2f) - _e7512) - _e7511);
                    let _e8051 = (dot((_e8045 * inverseSqrt(max(dot(_e8045, _e8045), 0.0000000001f))), _e7553) + 1f);
                    let _e8052 = (_e7581.x * _e7581.y);
                    let _e8058 = (_e8038 + 3i);
                    let _e8062 = global_4.member[_e8058][1u];
                    let _e8067 = (((_e8052 * _e7611.z) * ((0.25f * (_e8051 * _e8051)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8062).y > 0.5f)));
                    let _e8070 = global_4.member[_e8038];
                    let _e8074 = global_4.member[(_e8038 + 1i)];
                    let _e8078 = global_4.member[(_e8038 + 2i)];
                    let _e8081 = global_4.member[_e8058];
                    let _e8083 = unpack2x16float(_e8070.x);
                    let _e8085 = unpack2x16float(_e8070.y);
                    let _e8087 = unpack2x16float(_e8070.z);
                    let _e8089 = unpack2x16float(_e8070.w);
                    let _e8091 = unpack2x16float(_e8074.x);
                    let _e8093 = unpack2x16float(_e8074.y);
                    let _e8095 = unpack2x16float(_e8074.z);
                    let _e8097 = unpack2x16float(_e8074.w);
                    let _e8099 = unpack2x16float(_e8078.x);
                    let _e8101 = unpack2x16float(_e8078.y);
                    let _e8103 = unpack2x16float(_e8078.z);
                    let _e8105 = unpack2x16float(_e8078.w);
                    let _e8107 = unpack2x16float(_e8081.x);
                    let _e8163 = ((((((((((vec3<f32>(_e8083.x, _e8083.y, _e8085.x) * 0.282095f) + (vec3<f32>(_e8085.y, _e8087.x, _e8087.y) * _e7582)) + (vec3<f32>(_e8089.x, _e8089.y, _e8091.x) * _e7583)) + (vec3<f32>(_e8091.y, _e8093.x, _e8093.y) * _e7584)) + (vec3<f32>(_e8095.x, _e8095.y, _e8097.x) * _e7586)) + (vec3<f32>(_e8097.y, _e8099.x, _e8099.y) * _e7588)) + (vec3<f32>(_e8101.x, _e8101.y, _e8103.x) * _e7592)) + (vec3<f32>(_e8103.y, _e8105.x, _e8105.y) * _e7593)) + (vec3<f32>(_e8107.x, _e8107.y, unpack2x16float(_e8081.y).x) * _e7597)) * _e8067);
                    let _e8170 = min((_e7579 + vec3<i32>(0i, 0i, 1i)), _e7598);
                    let _e8179 = (_e7549 + ((_e8170.x + (_e7575.x * (_e8170.y + (_e7575.y * _e8170.z)))) * 4i));
                    let _e8186 = ((((((vec3<f32>(_e8170) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7538) * _e7512) * 2f) - _e7512) - _e7511);
                    let _e8192 = (dot((_e8186 * inverseSqrt(max(dot(_e8186, _e8186), 0.0000000001f))), _e7553) + 1f);
                    let _e8199 = (_e8179 + 3i);
                    let _e8203 = global_4.member[_e8199][1u];
                    let _e8208 = (((_e7627 * _e7581.z) * ((0.25f * (_e8192 * _e8192)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8203).y > 0.5f)));
                    let _e8211 = global_4.member[_e8179];
                    let _e8215 = global_4.member[(_e8179 + 1i)];
                    let _e8219 = global_4.member[(_e8179 + 2i)];
                    let _e8222 = global_4.member[_e8199];
                    let _e8224 = unpack2x16float(_e8211.x);
                    let _e8226 = unpack2x16float(_e8211.y);
                    let _e8228 = unpack2x16float(_e8211.z);
                    let _e8230 = unpack2x16float(_e8211.w);
                    let _e8232 = unpack2x16float(_e8215.x);
                    let _e8234 = unpack2x16float(_e8215.y);
                    let _e8236 = unpack2x16float(_e8215.z);
                    let _e8238 = unpack2x16float(_e8215.w);
                    let _e8240 = unpack2x16float(_e8219.x);
                    let _e8242 = unpack2x16float(_e8219.y);
                    let _e8244 = unpack2x16float(_e8219.z);
                    let _e8246 = unpack2x16float(_e8219.w);
                    let _e8248 = unpack2x16float(_e8222.x);
                    let _e8304 = ((((((((((vec3<f32>(_e8224.x, _e8224.y, _e8226.x) * 0.282095f) + (vec3<f32>(_e8226.y, _e8228.x, _e8228.y) * _e7582)) + (vec3<f32>(_e8230.x, _e8230.y, _e8232.x) * _e7583)) + (vec3<f32>(_e8232.y, _e8234.x, _e8234.y) * _e7584)) + (vec3<f32>(_e8236.x, _e8236.y, _e8238.x) * _e7586)) + (vec3<f32>(_e8238.y, _e8240.x, _e8240.y) * _e7588)) + (vec3<f32>(_e8242.x, _e8242.y, _e8244.x) * _e7592)) + (vec3<f32>(_e8244.y, _e8246.x, _e8246.y) * _e7593)) + (vec3<f32>(_e8248.x, _e8248.y, unpack2x16float(_e8222.y).x) * _e7597)) * _e8208);
                    let _e8311 = min((_e7579 + vec3<i32>(1i, 0i, 1i)), _e7598);
                    let _e8320 = (_e7549 + ((_e8311.x + (_e7575.x * (_e8311.y + (_e7575.y * _e8311.z)))) * 4i));
                    let _e8327 = ((((((vec3<f32>(_e8311) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7538) * _e7512) * 2f) - _e7512) - _e7511);
                    let _e8333 = (dot((_e8327 * inverseSqrt(max(dot(_e8327, _e8327), 0.0000000001f))), _e7553) + 1f);
                    let _e8339 = (_e8320 + 3i);
                    let _e8343 = global_4.member[_e8339][1u];
                    let _e8348 = (((_e7769 * _e7581.z) * ((0.25f * (_e8333 * _e8333)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8343).y > 0.5f)));
                    let _e8351 = global_4.member[_e8320];
                    let _e8355 = global_4.member[(_e8320 + 1i)];
                    let _e8359 = global_4.member[(_e8320 + 2i)];
                    let _e8362 = global_4.member[_e8339];
                    let _e8364 = unpack2x16float(_e8351.x);
                    let _e8366 = unpack2x16float(_e8351.y);
                    let _e8368 = unpack2x16float(_e8351.z);
                    let _e8370 = unpack2x16float(_e8351.w);
                    let _e8372 = unpack2x16float(_e8355.x);
                    let _e8374 = unpack2x16float(_e8355.y);
                    let _e8376 = unpack2x16float(_e8355.z);
                    let _e8378 = unpack2x16float(_e8355.w);
                    let _e8380 = unpack2x16float(_e8359.x);
                    let _e8382 = unpack2x16float(_e8359.y);
                    let _e8384 = unpack2x16float(_e8359.z);
                    let _e8386 = unpack2x16float(_e8359.w);
                    let _e8388 = unpack2x16float(_e8362.x);
                    let _e8444 = ((((((((((vec3<f32>(_e8364.x, _e8364.y, _e8366.x) * 0.282095f) + (vec3<f32>(_e8366.y, _e8368.x, _e8368.y) * _e7582)) + (vec3<f32>(_e8370.x, _e8370.y, _e8372.x) * _e7583)) + (vec3<f32>(_e8372.y, _e8374.x, _e8374.y) * _e7584)) + (vec3<f32>(_e8376.x, _e8376.y, _e8378.x) * _e7586)) + (vec3<f32>(_e8378.y, _e8380.x, _e8380.y) * _e7588)) + (vec3<f32>(_e8382.x, _e8382.y, _e8384.x) * _e7592)) + (vec3<f32>(_e8384.y, _e8386.x, _e8386.y) * _e7593)) + (vec3<f32>(_e8388.x, _e8388.y, unpack2x16float(_e8362.y).x) * _e7597)) * _e8348);
                    let _e8451 = min((_e7579 + vec3<i32>(0i, 1i, 1i)), _e7598);
                    let _e8460 = (_e7549 + ((_e8451.x + (_e7575.x * (_e8451.y + (_e7575.y * _e8451.z)))) * 4i));
                    let _e8467 = ((((((vec3<f32>(_e8451) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7538) * _e7512) * 2f) - _e7512) - _e7511);
                    let _e8473 = (dot((_e8467 * inverseSqrt(max(dot(_e8467, _e8467), 0.0000000001f))), _e7553) + 1f);
                    let _e8479 = (_e8460 + 3i);
                    let _e8483 = global_4.member[_e8479][1u];
                    let _e8488 = (((_e7911 * _e7581.z) * ((0.25f * (_e8473 * _e8473)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8483).y > 0.5f)));
                    let _e8491 = global_4.member[_e8460];
                    let _e8495 = global_4.member[(_e8460 + 1i)];
                    let _e8499 = global_4.member[(_e8460 + 2i)];
                    let _e8502 = global_4.member[_e8479];
                    let _e8504 = unpack2x16float(_e8491.x);
                    let _e8506 = unpack2x16float(_e8491.y);
                    let _e8508 = unpack2x16float(_e8491.z);
                    let _e8510 = unpack2x16float(_e8491.w);
                    let _e8512 = unpack2x16float(_e8495.x);
                    let _e8514 = unpack2x16float(_e8495.y);
                    let _e8516 = unpack2x16float(_e8495.z);
                    let _e8518 = unpack2x16float(_e8495.w);
                    let _e8520 = unpack2x16float(_e8499.x);
                    let _e8522 = unpack2x16float(_e8499.y);
                    let _e8524 = unpack2x16float(_e8499.z);
                    let _e8526 = unpack2x16float(_e8499.w);
                    let _e8528 = unpack2x16float(_e8502.x);
                    let _e8584 = ((((((((((vec3<f32>(_e8504.x, _e8504.y, _e8506.x) * 0.282095f) + (vec3<f32>(_e8506.y, _e8508.x, _e8508.y) * _e7582)) + (vec3<f32>(_e8510.x, _e8510.y, _e8512.x) * _e7583)) + (vec3<f32>(_e8512.y, _e8514.x, _e8514.y) * _e7584)) + (vec3<f32>(_e8516.x, _e8516.y, _e8518.x) * _e7586)) + (vec3<f32>(_e8518.y, _e8520.x, _e8520.y) * _e7588)) + (vec3<f32>(_e8522.x, _e8522.y, _e8524.x) * _e7592)) + (vec3<f32>(_e8524.y, _e8526.x, _e8526.y) * _e7593)) + (vec3<f32>(_e8528.x, _e8528.y, unpack2x16float(_e8502.y).x) * _e7597)) * _e8488);
                    let _e8591 = min((_e7579 + vec3<i32>(1i, 1i, 1i)), _e7598);
                    let _e8600 = (_e7549 + ((_e8591.x + (_e7575.x * (_e8591.y + (_e7575.y * _e8591.z)))) * 4i));
                    let _e8607 = ((((((vec3<f32>(_e8591) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7538) * _e7512) * 2f) - _e7512) - _e7511);
                    let _e8613 = (dot((_e8607 * inverseSqrt(max(dot(_e8607, _e8607), 0.0000000001f))), _e7553) + 1f);
                    let _e8619 = (_e8600 + 3i);
                    let _e8623 = global_4.member[_e8619][1u];
                    let _e8628 = (((_e8052 * _e7581.z) * ((0.25f * (_e8613 * _e8613)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8623).y > 0.5f)));
                    let _e8631 = global_4.member[_e8600];
                    let _e8635 = global_4.member[(_e8600 + 1i)];
                    let _e8639 = global_4.member[(_e8600 + 2i)];
                    let _e8642 = global_4.member[_e8619];
                    let _e8644 = unpack2x16float(_e8631.x);
                    let _e8646 = unpack2x16float(_e8631.y);
                    let _e8648 = unpack2x16float(_e8631.z);
                    let _e8650 = unpack2x16float(_e8631.w);
                    let _e8652 = unpack2x16float(_e8635.x);
                    let _e8654 = unpack2x16float(_e8635.y);
                    let _e8656 = unpack2x16float(_e8635.z);
                    let _e8658 = unpack2x16float(_e8635.w);
                    let _e8660 = unpack2x16float(_e8639.x);
                    let _e8662 = unpack2x16float(_e8639.y);
                    let _e8664 = unpack2x16float(_e8639.z);
                    let _e8666 = unpack2x16float(_e8639.w);
                    let _e8668 = unpack2x16float(_e8642.x);
                    let _e8724 = ((((((((((vec3<f32>(_e8644.x, _e8644.y, _e8646.x) * 0.282095f) + (vec3<f32>(_e8646.y, _e8648.x, _e8648.y) * _e7582)) + (vec3<f32>(_e8650.x, _e8650.y, _e8652.x) * _e7583)) + (vec3<f32>(_e8652.y, _e8654.x, _e8654.y) * _e7584)) + (vec3<f32>(_e8656.x, _e8656.y, _e8658.x) * _e7586)) + (vec3<f32>(_e8658.y, _e8660.x, _e8660.y) * _e7588)) + (vec3<f32>(_e8662.x, _e8662.y, _e8664.x) * _e7592)) + (vec3<f32>(_e8664.y, _e8666.x, _e8666.y) * _e7593)) + (vec3<f32>(_e8668.x, _e8668.y, unpack2x16float(_e8642.y).x) * _e7597)) * _e8628);
                    let _e8729 = (((((((vec4<f32>(_e7739.x, _e7739.y, _e7739.z, _e7643) + vec4<f32>(_e7880.x, _e7880.y, _e7880.z, _e7784)) + vec4<f32>(_e8022.x, _e8022.y, _e8022.z, _e7926)) + vec4<f32>(_e8163.x, _e8163.y, _e8163.z, _e8067)) + vec4<f32>(_e8304.x, _e8304.y, _e8304.z, _e8208)) + vec4<f32>(_e8444.x, _e8444.y, _e8444.z, _e8348)) + vec4<f32>(_e8584.x, _e8584.y, _e8584.z, _e8488)) + vec4<f32>(_e8724.x, _e8724.y, _e8724.z, _e8628));
                    phi_26158_ = _e7474;
                    if (_e8729.w > 0.00001f) {
                        phi_26158_ = mix(_e7474, ((max(_e8729.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8729.w)) * _e7543.z), vec3(_e7531));
                    }
                    let _e8741 = phi_26158_;
                    phi_26157_ = _e8741;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8743 = phi_26157_;
                    phi_25758_ = _e8743;
                    phi_25757_ = (_e7476 + 1i);
                }
            }
            let _e9100 = local_83;
            phi_25759_ = _e9100;
        }
        let _e8746 = phi_25759_;
        phi_25794_ = (_e8746 * _e2013);
    }
    let _e8749 = phi_25794_;
    let _e8752 = global.member_33[3u];
    phi_25795_ = _e8749;
    if (_e8752 > 0.5f) {
        phi_25795_ = (_e8749 / (vec3<f32>(1f, 1f, 1f) + _e8749));
    }
    let _e8757 = phi_25795_;
    global_31 = vec4<f32>(_e8757.x, _e8757.y, _e8757.z, _e474);
    let _e8762 = global_33;
    let _e8763 = global_34;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8763.w <= 0f) {
                phi_25958_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_25958_ = (((_e8763.xy / vec2(_e8763.w)) - (_e8762.xy / vec2(_e8762.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8777 = phi_25958_;
    global_32 = _e8777;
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

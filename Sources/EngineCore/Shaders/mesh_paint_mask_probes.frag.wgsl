// Generated from mesh_paint_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 00840683fe1a4826
// glsl-fnv1a64: e309292037e28414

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
var<private> global_27: vec4<f32>;
var<private> global_28: bool;
var<private> global_29: vec4<f32>;
@group(2) @binding(10) 
var global_30: texture_2d<f32>;
var<private> global_31: vec4<f32>;
@group(2) @binding(13) 
var global_32: texture_2d<f32>;
var<private> global_33: vec4<f32>;
var<private> global_34: vec2<f32>;
var<private> global_35: vec4<f32>;
var<private> global_36: vec4<f32>;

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
    var phi_23958_: vec2<f32>;
    var phi_23959_: vec2<f32>;
    var phi_23960_: vec2<f32>;
    var phi_23961_: vec2<f32>;
    var phi_23962_: vec2<f32>;
    var phi_23963_: vec2<f32>;
    var phi_23964_: vec2<f32>;
    var phi_23965_: vec2<f32>;
    var phi_23966_: vec2<f32>;
    var phi_23967_: vec4<f32>;
    var phi_23968_: vec4<f32>;
    var phi_23969_: vec4<f32>;
    var phi_24140_: vec4<f32>;
    var phi_24118_: vec2<f32>;
    var phi_24091_: vec4<f32>;
    var phi_24071_: vec2<f32>;
    var phi_24046_: vec4<f32>;
    var phi_24027_: vec2<f32>;
    var phi_24008_: vec3<f32>;
    var phi_23988_: vec3<f32>;
    var phi_23970_: vec4<f32>;
    var phi_23973_: vec3<f32>;
    var phi_23971_: f32;
    var local_28: vec3<f32>;
    var phi_24857_: vec2<f32>;
    var phi_24792_: f32;
    var phi_24283_: vec3<f32>;
    var phi_23976_: vec3<f32>;
    var phi_24003_: vec3<f32>;
    var phi_24684_: vec4<f32>;
    var phi_23985_: vec3<f32>;
    var phi_23977_: vec3<f32>;
    var phi_24058_: vec2<f32>;
    var phi_24059_: vec3<f32>;
    var phi_24109_: vec3<f32>;
    var phi_24102_: vec2<f32>;
    var phi_24103_: vec3<f32>;
    var phi_24158_: vec3<f32>;
    var phi_24151_: vec2<f32>;
    var phi_24152_: vec3<f32>;
    var phi_24159_: vec3<f32>;
    var phi_23979_: vec2<f32>;
    var phi_23980_: vec3<f32>;
    var phi_24165_: vec3<f32>;
    var phi_24164_: vec3<f32>;
    var phi_24163_: vec3<f32>;
    var phi_24160_: f32;
    var phi_4576_: bool;
    var phi_24934_: vec3<f32>;
    var phi_24166_: i32;
    var phi_7241_: bool;
    var local_29: i32;
    var local_30: i32;
    var phi_24168_: f32;
    var local_31: i32;
    var local_32: i32;
    var phi_7431_: bool;
    var phi_7438_: bool;
    var phi_7445_: bool;
    var local_33: i32;
    var local_34: i32;
    var local_35: i32;
    var local_36: f32;
    var phi_24185_: vec2<f32>;
    var phi_24183_: f32;
    var phi_24182_: f32;
    var phi_24181_: i32;
    var local_37: f32;
    var local_38: f32;
    var phi_24173_: f32;
    var phi_24170_: i32;
    var phi_24179_: f32;
    var phi_24176_: i32;
    var local_39: f32;
    var phi_24180_: f32;
    var phi_24184_: f32;
    var phi_24186_: f32;
    var local_40: i32;
    var local_41: i32;
    var local_42: i32;
    var local_43: bool;
    var phi_24197_: f32;
    var phi_7910_: bool;
    var phi_7917_: bool;
    var phi_7924_: bool;
    var local_44: f32;
    var phi_24215_: vec2<f32>;
    var phi_24213_: f32;
    var phi_24212_: f32;
    var phi_24211_: i32;
    var local_45: f32;
    var local_46: f32;
    var phi_24203_: f32;
    var phi_24200_: i32;
    var phi_24209_: f32;
    var phi_24206_: i32;
    var local_47: f32;
    var phi_24210_: f32;
    var phi_24214_: f32;
    var phi_24216_: f32;
    var phi_24242_: f32;
    var phi_24239_: vec3<f32>;
    var phi_24241_: f32;
    var phi_24238_: vec3<f32>;
    var phi_24244_: vec3<f32>;
    var phi_24243_: f32;
    var phi_24987_: f32;
    var phi_24915_: vec3<f32>;
    var phi_24542_: vec4<f32>;
    var phi_24628_: vec4<f32>;
    var phi_24629_: vec4<f32>;
    var phi_24630_: vec4<f32>;
    var phi_24631_: f32;
    var phi_24656_: vec4<f32>;
    var phi_24668_: vec4<f32>;
    var phi_24669_: vec4<f32>;
    var phi_24670_: vec4<f32>;
    var phi_24729_: f32;
    var phi_25089_: f32;
    var phi_25646_: vec3<f32>;
    var phi_25645_: i32;
    var local_48: vec3<f32>;
    var phi_25647_: vec3<f32>;
    var phi_25657_: vec3<f32>;
    var phi_25656_: i32;
    var local_49: vec3<f32>;
    var phi_25658_: vec3<f32>;
    var phi_25664_: vec3<f32>;
    var phi_25663_: i32;
    var phi_26125_: f32;
    var phi_26163_: vec3<f32>;
    var phi_26162_: vec3<f32>;
    var local_50: vec3<f32>;
    var phi_25674_: vec3<f32>;
    var phi_25675_: vec3<f32>;
    var phi_25671_: u32;
    var phi_11743_: bool;
    var phi_11750_: bool;
    var phi_11757_: bool;
    var phi_11764_: bool;
    var phi_26018_: vec2<f32>;
    var phi_26016_: f32;
    var phi_26015_: f32;
    var phi_26014_: i32;
    var local_51: f32;
    var local_52: f32;
    var phi_26006_: f32;
    var phi_26003_: i32;
    var phi_26012_: f32;
    var phi_26009_: i32;
    var local_53: f32;
    var phi_26013_: f32;
    var phi_26017_: f32;
    var phi_11836_: bool;
    var phi_25986_: i32;
    var phi_25985_: i32;
    var phi_25983_: f32;
    var phi_26002_: vec2<f32>;
    var phi_26000_: f32;
    var phi_25999_: f32;
    var phi_25998_: i32;
    var local_54: f32;
    var local_55: f32;
    var phi_25990_: f32;
    var phi_25987_: i32;
    var phi_25996_: f32;
    var phi_25993_: i32;
    var local_56: f32;
    var phi_25997_: f32;
    var phi_26001_: f32;
    var phi_26019_: f32;
    var phi_26082_: vec3<f32>;
    var phi_25673_: vec3<f32>;
    var phi_24759_: vec4<f32>;
    var phi_24773_: vec4<f32>;
    var phi_24774_: vec4<f32>;
    var phi_24775_: vec4<f32>;
    var phi_24924_: f32;
    var phi_24906_: f32;
    var phi_24972_: vec3<f32>;
    var phi_24971_: vec3<f32>;
    var phi_24976_: f32;
    var phi_24975_: f32;
    var phi_25103_: vec3<f32>;
    var phi_25007_: vec3<f32>;
    var phi_25006_: i32;
    var local_57: vec3<f32>;
    var phi_25010_: i32;
    var phi_25011_: i32;
    var phi_25017_: i32;
    var phi_25018_: i32;
    var phi_25061_: vec3<f32>;
    var phi_25049_: vec2<f32>;
    var phi_25025_: vec3<f32>;
    var phi_5132_: bool;
    var phi_25045_: f32;
    var phi_25044_: vec3<f32>;
    var phi_25043_: i32;
    var local_58: vec3<f32>;
    var local_59: f32;
    var phi_25046_: vec3<f32>;
    var phi_25070_: vec3<f32>;
    var phi_25110_: vec3<f32>;
    var phi_25109_: i32;
    var phi_25640_: f32;
    var phi_26133_: vec3<f32>;
    var phi_26132_: vec3<f32>;
    var phi_25111_: vec3<f32>;
    var phi_25134_: i32;
    var phi_25135_: i32;
    var phi_25141_: i32;
    var phi_25142_: i32;
    var phi_25148_: vec3<f32>;
    var phi_25230_: vec3<f32>;
    var phi_25164_: f32;
    var phi_25163_: i32;
    var phi_25165_: f32;
    var phi_25166_: vec3<f32>;
    var phi_25167_: vec3<f32>;
    var phi_25168_: i32;
    var phi_25169_: i32;
    var phi_25175_: vec2<u32>;
    var phi_25177_: vec2<u32>;
    var phi_25180_: vec2<u32>;
    var phi_25181_: vec2<u32>;
    var phi_25182_: i32;
    var phi_25183_: i32;
    var phi_25189_: vec2<u32>;
    var phi_25191_: vec2<u32>;
    var phi_25194_: vec2<u32>;
    var phi_25195_: vec2<u32>;
    var phi_26147_: vec3<f32>;
    var phi_26146_: f32;
    var local_60: f32;
    var local_61: vec3<f32>;
    var phi_5250_: bool;
    var phi_25305_: f32;
    var phi_25304_: vec3<f32>;
    var phi_25303_: i32;
    var local_62: vec3<f32>;
    var local_63: f32;
    var phi_25306_: vec3<f32>;
    var phi_25340_: vec3<f32>;
    var phi_25339_: vec3<f32>;
    var phi_25598_: vec3<f32>;
    var phi_25597_: vec3<f32>;
    var phi_25441_: u32;
    var phi_18073_: bool;
    var phi_18080_: bool;
    var phi_18087_: bool;
    var phi_18094_: bool;
    var phi_25477_: vec2<f32>;
    var phi_25475_: f32;
    var phi_25474_: f32;
    var phi_25473_: i32;
    var local_64: f32;
    var local_65: f32;
    var phi_25465_: f32;
    var phi_25462_: i32;
    var phi_25471_: f32;
    var phi_25468_: i32;
    var local_66: f32;
    var phi_25472_: f32;
    var phi_25476_: f32;
    var phi_18166_: bool;
    var phi_25445_: i32;
    var phi_25444_: i32;
    var phi_25442_: f32;
    var phi_25461_: vec2<f32>;
    var phi_25459_: f32;
    var phi_25458_: f32;
    var phi_25457_: i32;
    var local_67: f32;
    var local_68: f32;
    var phi_25449_: f32;
    var phi_25446_: i32;
    var phi_25455_: f32;
    var phi_25452_: i32;
    var local_69: f32;
    var phi_25456_: f32;
    var phi_25460_: f32;
    var phi_25478_: f32;
    var phi_25595_: vec3<f32>;
    var phi_25676_: vec3<f32>;
    var phi_25672_: vec3<f32>;
    var phi_25759_: f32;
    var phi_25762_: f32;
    var phi_25772_: vec3<f32>;
    var phi_25771_: i32;
    var local_70: vec3<f32>;
    var phi_25773_: vec3<f32>;
    var phi_25777_: vec3<f32>;
    var phi_25776_: i32;
    var phi_25978_: f32;
    var phi_26177_: vec3<f32>;
    var phi_26176_: vec3<f32>;
    var phi_25778_: vec3<f32>;
    var phi_25813_: vec3<f32>;
    var phi_25814_: vec3<f32>;
    var phi_25977_: vec2<f32>;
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

    let _e283 = global_9.member_2;
    let _e285 = global_24;
    let _e289 = global_9.member_2[2u];
    let _e292 = global_9.member_3;
    let _e297 = global_9.member_3[2u];
    let _e299 = vec2<f32>((dot(_e283.xy, _e285) + _e289), (dot(_e292.xy, _e285) + _e297));
    let _e302 = global_9.member_7[0u];
    let _e303 = (_e302 > 0f);
    if _e303 {
        let _e306 = global_9.member_7[1u];
        let _e307 = global_13;
        let _e308 = global_14;
        let _e309 = global_15;
        let _e312 = global_10;
        let _e315 = normalize((transpose(mat3x3<f32>(_e307, _e308, _e309)) * normalize(_e312)));
        let _e318 = max((abs(_e315) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e319 = (_e318 * _e318);
        let _e327 = (_e319 / vec3(max(((_e319.x + _e319.y) + _e319.z), 0.00000001f)));
        let _e328 = global_12;
        let _e329 = (_e328 * _e302);
        let _e330 = dpdx(_e328);
        let _e331 = (_e330 * _e302);
        let _e332 = dpdy(_e328);
        let _e333 = (_e332 * _e302);
        let _e335 = global_9.member_7;
        let _e336 = _e335.zw;
        let _e339 = ((_e306 > 0.5f) && (_e306 < 1.5f));
        if _e339 {
            phi_23958_ = _e329.yz;
        } else {
            phi_23958_ = vec2<f32>(_e329.z, -(_e329.y));
        }
        let _e346 = phi_23958_;
        let _e347 = (_e346 + _e336);
        let _e348 = (_e306 > 1.5f);
        if _e348 {
            phi_23959_ = _e329.zx;
        } else {
            phi_23959_ = _e329.xz;
        }
        let _e352 = phi_23959_;
        let _e353 = (_e352 + _e336);
        if _e339 {
            phi_23960_ = _e329.yx;
        } else {
            phi_23960_ = vec2<f32>(_e329.x, -(_e329.y));
        }
        let _e360 = phi_23960_;
        let _e361 = (_e360 + _e336);
        if _e339 {
            phi_23961_ = _e331.yz;
        } else {
            phi_23961_ = vec2<f32>(_e331.z, -(_e331.y));
        }
        let _e368 = phi_23961_;
        if _e339 {
            phi_23962_ = _e333.yz;
        } else {
            phi_23962_ = vec2<f32>(_e333.z, -(_e333.y));
        }
        let _e375 = phi_23962_;
        let _e380 = vec4<f32>(_e368.x, _e368.y, _e375.x, _e375.y);
        if _e348 {
            phi_23963_ = _e331.zx;
        } else {
            phi_23963_ = _e331.xz;
        }
        let _e384 = phi_23963_;
        if _e348 {
            phi_23964_ = _e333.zx;
        } else {
            phi_23964_ = _e333.xz;
        }
        let _e388 = phi_23964_;
        let _e393 = vec4<f32>(_e384.x, _e384.y, _e388.x, _e388.y);
        if _e339 {
            phi_23965_ = _e331.yx;
        } else {
            phi_23965_ = vec2<f32>(_e331.x, -(_e331.y));
        }
        let _e400 = phi_23965_;
        if _e339 {
            phi_23966_ = _e333.yx;
        } else {
            phi_23966_ = vec2<f32>(_e333.x, -(_e333.y));
        }
        let _e407 = phi_23966_;
        let _e412 = vec4<f32>(_e400.x, _e400.y, _e407.x, _e407.y);
        phi_23967_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e327.x > 0f) {
            let _e417 = textureSampleGrad(global_25, global_6, _e347, _e380.xy, _e380.zw);
            phi_23967_ = (_e417 * _e327.x);
        }
        let _e420 = phi_23967_;
        phi_23968_ = _e420;
        if (_e327.y > 0f) {
            let _e425 = textureSampleGrad(global_25, global_6, _e353, _e393.xy, _e393.zw);
            phi_23968_ = (_e420 + (_e425 * _e327.y));
        }
        let _e429 = phi_23968_;
        phi_23969_ = _e429;
        if (_e327.z > 0f) {
            let _e434 = textureSampleGrad(global_25, global_6, _e361, _e412.xy, _e412.zw);
            phi_23969_ = (_e429 + (_e434 * _e327.z));
        }
        let _e438 = phi_23969_;
        phi_24140_ = _e412;
        phi_24118_ = _e361;
        phi_24091_ = _e393;
        phi_24071_ = _e353;
        phi_24046_ = _e380;
        phi_24027_ = _e347;
        phi_24008_ = _e327;
        phi_23988_ = _e315;
        phi_23970_ = _e438;
    } else {
        let _e439 = textureSample(global_25, global_6, _e299);
        phi_24140_ = vec4<f32>();
        phi_24118_ = vec2<f32>();
        phi_24091_ = vec4<f32>();
        phi_24071_ = vec2<f32>();
        phi_24046_ = vec4<f32>();
        phi_24027_ = vec2<f32>();
        phi_24008_ = vec3<f32>();
        phi_23988_ = vec3<f32>();
        phi_23970_ = _e439;
    }
    let _e441 = phi_24140_;
    let _e443 = phi_24118_;
    let _e445 = phi_24091_;
    let _e447 = phi_24071_;
    let _e449 = phi_24046_;
    let _e451 = phi_24027_;
    let _e453 = phi_24008_;
    let _e455 = phi_23988_;
    let _e457 = phi_23970_;
    let _e458 = global_26;
    let _e459 = _e458.xyz;
    let _e461 = global_9.member;
    let _e464 = _e457.xyz;
    let _e468 = global_9.member[3u];
    let _e473 = global_9.member_6[0u];
    if ((_e468 * _e457.w) < _e473) {
        discard;
    }
    let _e476 = global_26[3u];
    let _e477 = global_27;
    let _e479 = (((_e459 * _e461.xyz) * _e464) * _e477.xyz);
    let _e481 = global_27[3u];
    let _e485 = global_9.member_1[0u];
    phi_23973_ = _e479;
    if (_e485 > 0.5f) {
        let _e487 = global_18;
        let _e490 = floor((_e487.xz * vec2<f32>(0.5f, 0.5f)));
        let _e494 = abs((_e490.x + _e490.y));
        phi_23973_ = (_e479 * select(0.75f, 1f, ((_e494 - (floor((_e494 / 2f)) * 2f)) < 0.5f)));
    }
    let _e503 = phi_23973_;
    let _e506 = global_9.member_3[3u];
    phi_24857_ = vec2<f32>(0f, 0f);
    phi_24792_ = 0f;
    phi_24283_ = _e503;
    if (_e506 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e511 = global_9.member_2[3u];
                let _e513 = vec4<f32>(_e511, _e506, 0f, 0f).xyy;
                let _e515 = floor((_e513 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e517 = (_e513 - (_e515 * 65536f));
                let _e519 = floor((_e517 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e521 = (_e517 - (_e519 * 256f));
                let _e533 = (_e515.y - 128f);
                let _e540 = (floor((_e533 * 0.03125f)) * 0.33333334f);
                let _e544 = global_10;
                let _e545 = normalize(_e544);
                let _e546 = global_11;
                let _e547 = _e546.xyz;
                let _e548 = dot(_e545, _e547);
                let _e554 = ((_e548 / max(length((_e547 - (_e545 * _e548))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e521.x, _e519.x, _e515.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_71 = (vec2<f32>(_e521.y, _e519.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e554) < -2f) {
                    phi_23971_ = 0f;
                    break;
                }
                let _e557 = global_12;
                let _e558 = (_e557 * (4f * exp2(((_e533 - (floor((_e533 / 32f)) * 32f)) * 0.33333334f))));
                let _e559 = floor(_e558);
                let _e560 = (_e558 - _e559);
                let _e564 = ((_e560 * _e560) * (vec3<f32>(3f, 3f, 3f) - (_e560 * 2f)));
                let _e566 = bitcast<vec3<u32>>(vec3<i32>(_e559));
                let _e575 = ((((_e566.x * 1597334677u) ^ (_e566.y * 3812015801u)) ^ (_e566.z * 2798796415u)) * 1597334677u);
                let _e584 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(1f, 0f, 0f))));
                let _e593 = ((((_e584.x * 1597334677u) ^ (_e584.y * 3812015801u)) ^ (_e584.z * 2798796415u)) * 1597334677u);
                let _e604 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(0f, 1f, 0f))));
                let _e613 = ((((_e604.x * 1597334677u) ^ (_e604.y * 3812015801u)) ^ (_e604.z * 2798796415u)) * 1597334677u);
                let _e622 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(1f, 1f, 0f))));
                let _e631 = ((((_e622.x * 1597334677u) ^ (_e622.y * 3812015801u)) ^ (_e622.z * 2798796415u)) * 1597334677u);
                let _e643 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(0f, 0f, 1f))));
                let _e652 = ((((_e643.x * 1597334677u) ^ (_e643.y * 3812015801u)) ^ (_e643.z * 2798796415u)) * 1597334677u);
                let _e661 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(1f, 0f, 1f))));
                let _e670 = ((((_e661.x * 1597334677u) ^ (_e661.y * 3812015801u)) ^ (_e661.z * 2798796415u)) * 1597334677u);
                let _e680 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(0f, 1f, 1f))));
                let _e689 = ((((_e680.x * 1597334677u) ^ (_e680.y * 3812015801u)) ^ (_e680.z * 2798796415u)) * 1597334677u);
                let _e698 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(1f, 1f, 1f))));
                let _e707 = ((((_e698.x * 1597334677u) ^ (_e698.y * 3812015801u)) ^ (_e698.z * 2798796415u)) * 1597334677u);
                let _e720 = ((_e558 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e721 = floor(_e720);
                let _e722 = (_e720 - _e721);
                let _e726 = ((_e722 * _e722) * (vec3<f32>(3f, 3f, 3f) - (_e722 * 2f)));
                let _e728 = bitcast<vec3<u32>>(vec3<i32>(_e721));
                let _e737 = ((((_e728.x * 1597334677u) ^ (_e728.y * 3812015801u)) ^ (_e728.z * 2798796415u)) * 1597334677u);
                let _e746 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(1f, 0f, 0f))));
                let _e755 = ((((_e746.x * 1597334677u) ^ (_e746.y * 3812015801u)) ^ (_e746.z * 2798796415u)) * 1597334677u);
                let _e766 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(0f, 1f, 0f))));
                let _e775 = ((((_e766.x * 1597334677u) ^ (_e766.y * 3812015801u)) ^ (_e766.z * 2798796415u)) * 1597334677u);
                let _e784 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(1f, 1f, 0f))));
                let _e793 = ((((_e784.x * 1597334677u) ^ (_e784.y * 3812015801u)) ^ (_e784.z * 2798796415u)) * 1597334677u);
                let _e805 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(0f, 0f, 1f))));
                let _e814 = ((((_e805.x * 1597334677u) ^ (_e805.y * 3812015801u)) ^ (_e805.z * 2798796415u)) * 1597334677u);
                let _e823 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(1f, 0f, 1f))));
                let _e832 = ((((_e823.x * 1597334677u) ^ (_e823.y * 3812015801u)) ^ (_e823.z * 2798796415u)) * 1597334677u);
                let _e842 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(0f, 1f, 1f))));
                let _e851 = ((((_e842.x * 1597334677u) ^ (_e842.y * 3812015801u)) ^ (_e842.z * 2798796415u)) * 1597334677u);
                let _e860 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(1f, 1f, 1f))));
                let _e869 = ((((_e860.x * 1597334677u) ^ (_e860.y * 3812015801u)) ^ (_e860.z * 2798796415u)) * 1597334677u);
                let _e882 = mix(0.45f, 0.05f, _e540);
                phi_23971_ = smoothstep(-(_e882), _e882, ((_e554 + -24.45f) + ((((mix(mix(mix((f32(((_e575 ^ (_e575 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e593 ^ (_e593 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e564.x), mix((f32(((_e613 ^ (_e613 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e631 ^ (_e631 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e564.x), _e564.y), mix(mix((f32(((_e652 ^ (_e652 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e670 ^ (_e670 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e564.x), mix((f32(((_e689 ^ (_e689 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e707 ^ (_e707 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e564.x), _e564.y), _e564.z) * 0.65f) + (mix(mix(mix((f32(((_e737 ^ (_e737 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e755 ^ (_e755 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e726.x), mix((f32(((_e775 ^ (_e775 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e793 ^ (_e793 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e726.x), _e726.y), mix(mix((f32(((_e814 ^ (_e814 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e832 ^ (_e832 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e726.x), mix((f32(((_e851 ^ (_e851 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e869 ^ (_e869 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e726.x), _e726.y), _e726.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e540))));
                break;
            }
        }
        let _e891 = phi_23971_;
        let _e893 = local_28;
        let _e8821 = local_71;
        phi_24857_ = _e8821;
        phi_24792_ = _e891;
        phi_24283_ = mix(_e503, ((_e459 * _e893) * mix(vec3<f32>(1f, 1f, 1f), (_e464 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e891));
    }
    let _e901 = phi_24857_;
    let _e903 = phi_24792_;
    let _e905 = phi_24283_;
    let _e906 = global_10;
    let _e907 = normalize(_e906);
    let _e910 = global_9.member_6[3u];
    let _e911 = (_e910 < -0.5f);
    phi_24684_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_23985_ = _e455;
    phi_23977_ = _e907;
    if _e911 {
        let _e912 = textureSample(global_23, global_6, _e285);
        let _e913 = global_11;
        let _e914 = _e913.xyz;
        let _e917 = (_e914 - (_e907 * dot(_e907, _e914)));
        phi_23976_ = _e907;
        if (dot(_e917, _e917) > 0.000000000001f) {
            let _e920 = normalize(_e917);
            let _e923 = global_11[3u];
            phi_23976_ = normalize((((_e920 * ((_e912.x * 2f) - 1f)) + ((cross(_e907, _e920) * select(1f, -1f, (_e923 < 0f))) * ((_e912.y * 2f) - 1f))) + (_e907 * ((_e912.z * 2f) - 1f))));
        }
        let _e943 = phi_23976_;
        phi_24003_ = _e455;
        if _e303 {
            let _e944 = global_13;
            let _e945 = global_14;
            let _e946 = global_15;
            phi_24003_ = normalize((transpose(mat3x3<f32>(_e944, _e945, _e946)) * _e943));
        }
        let _e952 = phi_24003_;
        phi_24684_ = _e912;
        phi_23985_ = _e952;
        phi_23977_ = _e943;
    }
    let _e954 = phi_24684_;
    let _e956 = phi_23985_;
    let _e958 = phi_23977_;
    let _e961 = global_9.member_6[1u];
    let _e962 = (_e961 > 0.5f);
    if (_e962 && _e303) {
        let _e966 = global_9.member_7[1u];
        let _e969 = ((_e966 > 0.5f) && (_e966 < 1.5f));
        let _e971 = sign((_e956 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_24109_ = vec3<f32>(0f, 0f, 0f);
        if (_e453.x > 0f) {
            let _e974 = vec3(_e969);
            let _e975 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e974);
            let _e976 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e974);
            let _e978 = vec3<f32>(_e971.x, 0f, 0f);
            let _e981 = textureSampleGrad(global_16, global_6, _e451, _e449.xy, _e449.zw);
            let _e984 = global_9.member_6[2u];
            if (_e984 > 0.5f) {
                if (_e984 > 1.5f) {
                    phi_24058_ = _e981.xw;
                } else {
                    phi_24058_ = _e981.xy;
                }
                let _e990 = phi_24058_;
                let _e992 = ((_e990 * 2f) - vec2<f32>(1f, 1f));
                phi_24059_ = vec3<f32>(_e992.x, _e992.y, sqrt(clamp((1f - dot(_e992, _e992)), 0f, 1f)));
            } else {
                phi_24059_ = ((_e981.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1004 = phi_24059_;
            let _e1007 = global_9.member_4[2u];
            let _e1009 = (_e1004.xy * _e1007);
            let _e1014 = vec3<f32>(_e1009.x, _e1004.y, _e1004.z);
            let _e1024 = (vec3<f32>(dot(_e956, _e975), dot(_e956, _e976), dot(_e956, _e978)) + vec3<f32>(0f, 0f, 1f));
            let _e1025 = (vec3<f32>(_e1014.x, _e1009.y, _e1014.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1031 = (((_e1024 * dot(_e1024, _e1025)) / vec3(_e1024.z)) - _e1025);
            phi_24109_ = ((((_e975 * _e1031.x) + (_e976 * _e1031.y)) + (_e978 * _e1031.z)) * _e453.x);
        }
        let _e1042 = phi_24109_;
        phi_24158_ = _e1042;
        if (_e453.y > 0f) {
            let _e1046 = vec3((_e966 > 1.5f));
            let _e1047 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1046);
            let _e1048 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1046);
            let _e1050 = vec3<f32>(0f, _e971.y, 0f);
            let _e1053 = textureSampleGrad(global_16, global_6, _e447, _e445.xy, _e445.zw);
            let _e1056 = global_9.member_6[2u];
            if (_e1056 > 0.5f) {
                if (_e1056 > 1.5f) {
                    phi_24102_ = _e1053.xw;
                } else {
                    phi_24102_ = _e1053.xy;
                }
                let _e1062 = phi_24102_;
                let _e1064 = ((_e1062 * 2f) - vec2<f32>(1f, 1f));
                phi_24103_ = vec3<f32>(_e1064.x, _e1064.y, sqrt(clamp((1f - dot(_e1064, _e1064)), 0f, 1f)));
            } else {
                phi_24103_ = ((_e1053.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1076 = phi_24103_;
            let _e1079 = global_9.member_4[2u];
            let _e1081 = (_e1076.xy * _e1079);
            let _e1086 = vec3<f32>(_e1081.x, _e1076.y, _e1076.z);
            let _e1096 = (vec3<f32>(dot(_e956, _e1047), dot(_e956, _e1048), dot(_e956, _e1050)) + vec3<f32>(0f, 0f, 1f));
            let _e1097 = (vec3<f32>(_e1086.x, _e1081.y, _e1086.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1103 = (((_e1096 * dot(_e1096, _e1097)) / vec3(_e1096.z)) - _e1097);
            phi_24158_ = (_e1042 + ((((_e1047 * _e1103.x) + (_e1048 * _e1103.y)) + (_e1050 * _e1103.z)) * _e453.y));
        }
        let _e1115 = phi_24158_;
        phi_24159_ = _e1115;
        if (_e453.z > 0f) {
            let _e1118 = vec3(_e969);
            let _e1119 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1118);
            let _e1120 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1118);
            let _e1122 = vec3<f32>(0f, 0f, _e971.z);
            let _e1125 = textureSampleGrad(global_16, global_6, _e443, _e441.xy, _e441.zw);
            let _e1128 = global_9.member_6[2u];
            if (_e1128 > 0.5f) {
                if (_e1128 > 1.5f) {
                    phi_24151_ = _e1125.xw;
                } else {
                    phi_24151_ = _e1125.xy;
                }
                let _e1134 = phi_24151_;
                let _e1136 = ((_e1134 * 2f) - vec2<f32>(1f, 1f));
                phi_24152_ = vec3<f32>(_e1136.x, _e1136.y, sqrt(clamp((1f - dot(_e1136, _e1136)), 0f, 1f)));
            } else {
                phi_24152_ = ((_e1125.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1148 = phi_24152_;
            let _e1151 = global_9.member_4[2u];
            let _e1153 = (_e1148.xy * _e1151);
            let _e1158 = vec3<f32>(_e1153.x, _e1148.y, _e1148.z);
            let _e1168 = (vec3<f32>(dot(_e956, _e1119), dot(_e956, _e1120), dot(_e956, _e1122)) + vec3<f32>(0f, 0f, 1f));
            let _e1169 = (vec3<f32>(_e1158.x, _e1153.y, _e1158.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1175 = (((_e1168 * dot(_e1168, _e1169)) / vec3(_e1168.z)) - _e1169);
            phi_24159_ = (_e1115 + ((((_e1119 * _e1175.x) + (_e1120 * _e1175.y)) + (_e1122 * _e1175.z)) * _e453.z));
        }
        let _e1187 = phi_24159_;
        let _e1188 = global_13;
        let _e1189 = global_14;
        let _e1190 = global_15;
        let _e1193 = cross(_e1188, _e1189);
        phi_24163_ = normalize(((mat3x3<f32>(cross(_e1189, _e1190), cross(_e1190, _e1188), _e1193) * _e1187) * select(1f, -1f, (dot(_e1193, _e1190) < 0f))));
    } else {
        phi_24164_ = _e958;
        if _e962 {
            let _e1201 = global_11;
            let _e1202 = _e1201.xyz;
            let _e1205 = (_e1202 - (_e958 * dot(_e958, _e1202)));
            phi_24165_ = _e958;
            if (dot(_e1205, _e1205) > 0.000000000001f) {
                let _e1208 = normalize(_e1205);
                let _e1211 = global_11[3u];
                let _e1215 = textureSample(global_16, global_6, _e299);
                let _e1218 = global_9.member_6[2u];
                if (_e1218 > 0.5f) {
                    if (_e1218 > 1.5f) {
                        phi_23979_ = _e1215.xw;
                    } else {
                        phi_23979_ = _e1215.xy;
                    }
                    let _e1224 = phi_23979_;
                    let _e1226 = ((_e1224 * 2f) - vec2<f32>(1f, 1f));
                    phi_23980_ = vec3<f32>(_e1226.x, _e1226.y, sqrt(clamp((1f - dot(_e1226, _e1226)), 0f, 1f)));
                } else {
                    phi_23980_ = ((_e1215.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1238 = phi_23980_;
                let _e1241 = global_9.member_4[2u];
                let _e1243 = (_e1238.xy * _e1241);
                phi_24165_ = normalize((((_e1208 * _e1243.x) + ((cross(_e958, _e1208) * select(1f, -1f, (_e1211 < 0f))) * _e1243.y)) + (_e958 * _e1238.z)));
            }
            let _e1254 = phi_24165_;
            phi_24164_ = _e1254;
        }
        let _e1256 = phi_24164_;
        phi_24163_ = _e1256;
    }
    let _e1258 = phi_24163_;
    let _e1261 = global_9.member_5[3u];
    let _e1262 = (_e1261 > 0.5f);
    if _e1262 {
        let _e1265 = global_9.member_1[2u];
        phi_24160_ = clamp(_e1265, 0f, 1f);
    } else {
        phi_24160_ = 0f;
    }
    let _e1268 = phi_24160_;
    phi_4576_ = _e1262;
    if _e1262 {
        let _e1269 = global_28;
        phi_4576_ = !(_e1269);
    }
    let _e1272 = phi_4576_;
    phi_24934_ = _e1258;
    if (_e1272 && (_e1268 <= 0f)) {
        phi_24934_ = -(_e1258);
    }
    let _e1277 = phi_24934_;
    let _e1279 = global.member_4;
    let _e1281 = normalize(_e1279.xyz);
    let _e1283 = global.member_6;
    let _e1284 = _e1283.xyz;
    let _e1285 = global_18;
    let _e1286 = (_e1284 - _e1285);
    let _e1287 = normalize(_e1286);
    let _e1289 = normalize((_e1281 + _e1287));
    let _e1290 = global_28;
    let _e1292 = (_e907 * select(-1f, 1f, _e1290));
    let _e1294 = global_29[0u];
    let _e1295 = (_e1294 > 0.5f);
    let _e1298 = global.member_5[3u];
    phi_24987_ = 1f;
    phi_24915_ = _e905;
    if ((_e1298 > 0.5f) && _e1295) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1304 = global.member_21[0u];
                let _e1305 = i32(_e1304);
                let _e1307 = global.member_20;
                let _e1312 = global.member_20[3u];
                let _e1313 = (dot(_e1307.xyz, _e1285) + _e1312);
                phi_24166_ = 0i;
                loop {
                    let _e1315 = phi_24166_;
                    local_29 = _e1315;
                    local_30 = _e1315;
                    local_31 = _e1315;
                    local_32 = _e1315;
                    local_33 = _e1315;
                    local_34 = _e1315;
                    local_35 = _e1315;
                    local_40 = _e1315;
                    local_41 = _e1315;
                    local_42 = _e1315;
                    let _e1317 = (_e1315 < (_e1305 - 1i));
                    phi_7241_ = _e1317;
                    if _e1317 {
                        let _e1320 = global.member_16[_e1315];
                        phi_7241_ = (_e1313 > _e1320);
                    }
                    let _e1323 = phi_7241_;
                    if _e1323 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_24166_ = (_e1315 + 1i);
                    }
                }
                let _e1327 = local_29;
                let _e1329 = global.member_16[_e1327];
                if (_e1313 > _e1329) {
                    phi_24244_ = vec3<f32>(1f, 1f, 1f);
                    phi_24243_ = 1f;
                    break;
                }
                let _e1331 = dot(_e1292, _e1281);
                let _e1335 = sqrt(max((1f - (_e1331 * _e1331)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1339 = global.member_25[2u];
                        let _e1340 = (_e1339 <= 0f);
                        local_36 = _e1339;
                        local_43 = _e1340;
                        local_44 = _e1339;
                        if _e1340 {
                            let _e1343 = global.member_22[2u];
                            phi_24168_ = _e1343;
                            break;
                        }
                        let _e1346 = global.member_14[0i];
                        let _e1349 = local_30;
                        let _e1351 = global.member_14[_e1349];
                        let _e1371 = global.member_25[3u];
                        phi_24168_ = max((_e1371 * (length(vec3<f32>(_e1351[0].x, _e1351[1].x, _e1351[2].x)) / length(vec3<f32>(_e1346[0].x, _e1346[1].x, _e1346[2].x)))), min(_e1371, 1f));
                        break;
                    }
                }
                let _e1376 = phi_24168_;
                let _e1379 = local_31;
                let _e1381 = global.member_18[_e1379];
                let _e1386 = (_e1285 + (_e1292 * (_e1381 * (1f + (_e1376 * _e1335)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1390 = local_32;
                        let _e1392 = global.member_14[_e1390];
                        let _e1397 = (_e1392 * vec4<f32>(_e1386.x, _e1386.y, _e1386.z, 1f));
                        let _e1399 = (_e1397.x < 0f);
                        phi_7431_ = _e1399;
                        if !(_e1399) {
                            phi_7431_ = (_e1397.x > 1f);
                        }
                        let _e1403 = phi_7431_;
                        phi_7438_ = _e1403;
                        if !(_e1403) {
                            phi_7438_ = (_e1397.y < 0f);
                        }
                        let _e1408 = phi_7438_;
                        phi_7445_ = _e1408;
                        if !(_e1408) {
                            phi_7445_ = (_e1397.y > 1f);
                        }
                        let _e1413 = phi_7445_;
                        if _e1413 {
                            phi_24186_ = 1f;
                            break;
                        }
                        let _e1415 = local_33;
                        let _e1419 = local_34;
                        let _e1425 = global.member_23;
                        let _e1426 = _e1425.xy;
                        let _e1427 = (vec2<f32>(f32((_e1415 & 1i)), f32((_e1419 >> bitcast<u32>(1i)))) * _e1426);
                        let _e1432 = local_35;
                        let _e1434 = global.member_19[_e1432];
                        let _e1435 = (min(_e1397.z, 1f) - _e1434);
                        let _e1438 = (_e1427 + (_e1397.xy * _e1426));
                        let _e1440 = global.member_22;
                        let _e1441 = _e1440.xy;
                        let _e1442 = (_e1441 * 0.5f);
                        let _e1443 = (_e1427 + _e1442);
                        let _e1445 = ((_e1427 + _e1426) - _e1442);
                        let _e1450 = vec4<f32>(_e1443.x, _e1443.y, _e1445.x, _e1445.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1453 = local_36;
                                let _e1454 = i32(_e1453);
                                if (_e1454 > 0i) {
                                    let _e1457 = global_3;
                                    let _e1463 = (fract((52.982918f * fract(dot(_e1457.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_24185_ = vec2<f32>(cos(_e1463), sin(_e1463));
                                    phi_24183_ = 0f;
                                    phi_24182_ = 0f;
                                    phi_24181_ = 0i;
                                    loop {
                                        let _e1470 = phi_24185_;
                                        let _e1472 = phi_24183_;
                                        let _e1474 = phi_24182_;
                                        let _e1476 = phi_24181_;
                                        local_37 = _e1474;
                                        local_38 = _e1472;
                                        if (_e1476 < _e1454) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1480 = ((f32(_e1476) + 0.5f) * (1f / f32(_e1454)));
                                            let _e1484 = (1f - (0.5f * _e1480));
                                            let _e1489 = clamp((_e1438 + ((_e1470 * sqrt(_e1480)) * (_e1441 * _e1376))), _e1450.xy, _e1450.zw);
                                            let _e1494 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1489.x, _e1489.y, _e1435).xy, _e1435);
                                            phi_24185_ = vec2<f32>(((_e1470.x * -0.7373688f) - (_e1470.y * 0.6754903f)), ((_e1470.x * 0.6754903f) + (_e1470.y * -0.7373688f)));
                                            phi_24183_ = (_e1472 + _e1484);
                                            phi_24182_ = (_e1474 + (_e1484 * _e1494));
                                            phi_24181_ = (_e1476 + 1i);
                                        }
                                    }
                                    let _e1509 = local_37;
                                    let _e1511 = local_38;
                                    phi_24184_ = (_e1509 / _e1511);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1516 = global.member_22[2u];
                                        let _e1517 = i32(_e1516);
                                        if (_e1517 <= 0i) {
                                            let _e1521 = clamp(_e1438, _e1450.xy, _e1450.zw);
                                            let _e1526 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1521.x, _e1521.y, _e1435).xy, _e1435);
                                            phi_24180_ = _e1526;
                                            break;
                                        }
                                        let _e1528 = ((_e1438 / _e1441) + vec2<f32>(0.5f, 0.5f));
                                        let _e1529 = floor(_e1528);
                                        let _e1530 = (_e1528 - _e1529);
                                        let _e1532 = (_e1517 == 1i);
                                        if _e1532 {
                                            let _e1533 = (_e1530 * 2f);
                                            local_24[0i] = (vec2<f32>(3f, 3f) - _e1533);
                                            local_24[1i] = (vec2<f32>(1f, 1f) + _e1533);
                                            let _e1539 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(2f, 2f) - _e1530) / _e1539) - vec2<f32>(1f, 1f));
                                            let _e1543 = local_24[1i];
                                            local_25[1i] = ((_e1530 / _e1543) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1547 = (_e1530 * 3f);
                                            local_24[0i] = (vec2<f32>(4f, 4f) - _e1547);
                                            local_24[1i] = vec2<f32>(7f, 7f);
                                            local_24[2i] = (vec2<f32>(1f, 1f) + _e1547);
                                            let _e1555 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1530 * 2f)) / _e1555) - vec2<f32>(2f, 2f));
                                            let _e1560 = local_24[1i];
                                            local_25[1i] = ((vec2<f32>(3f, 3f) + _e1530) / _e1560);
                                            let _e1563 = local_24[2i];
                                            local_25[2i] = ((_e1530 / _e1563) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1568 = select(3i, 2i, _e1532);
                                        phi_24173_ = 0f;
                                        phi_24170_ = 0i;
                                        loop {
                                            let _e1570 = phi_24173_;
                                            let _e1572 = phi_24170_;
                                            local_39 = _e1570;
                                            if (_e1572 < _e1568) {
                                                phi_24179_ = _e1570;
                                                phi_24176_ = 0i;
                                                loop {
                                                    let _e1575 = phi_24179_;
                                                    let _e1577 = phi_24176_;
                                                    local_72 = _e1575;
                                                    if (_e1577 < _e1568) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1581 = local_25[_e1577][0u];
                                                        let _e1584 = local_25[_e1572][1u];
                                                        let _e1590 = clamp((_e1441 * ((_e1529 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1581, _e1584))), _e1450.xy, _e1450.zw);
                                                        let _e1593 = local_24[_e1577][0u];
                                                        let _e1596 = local_24[_e1572][1u];
                                                        let _e1602 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1590.x, _e1590.y, _e1435).xy, _e1435);
                                                        phi_24179_ = (_e1575 + ((_e1593 * _e1596) * _e1602));
                                                        phi_24176_ = (_e1577 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8868 = local_72;
                                                phi_24173_ = _e8868;
                                                phi_24170_ = (_e1572 + 1i);
                                            }
                                        }
                                        let _e1608 = local_39;
                                        phi_24180_ = (_e1608 * select(0.0069444445f, 0.0625f, _e1532));
                                        break;
                                    }
                                }
                                let _e1611 = phi_24180_;
                                phi_24184_ = _e1611;
                                break;
                            }
                        }
                        let _e1613 = phi_24184_;
                        phi_24186_ = _e1613;
                        break;
                    }
                }
                let _e1615 = phi_24186_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1617 = local_40;
                let _e1619 = local_26[_e1617];
                let _e1622 = local_41;
                let _e1624 = global.member_17[_e1622];
                phi_24241_ = _e1615;
                phi_24238_ = _e1619;
                if (_e1313 > _e1624) {
                    let _e1628 = ((_e1313 - _e1624) / (_e1329 - _e1624));
                    let _e1630 = local_42;
                    let _e1631 = (_e1630 + 1i);
                    if (_e1631 < _e1305) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1635 = local_43;
                                if _e1635 {
                                    let _e1638 = global.member_22[2u];
                                    phi_24197_ = _e1638;
                                    break;
                                }
                                let _e1641 = global.member_14[0i];
                                let _e1644 = global.member_14[_e1631];
                                let _e1664 = global.member_25[3u];
                                phi_24197_ = max((_e1664 * (length(vec3<f32>(_e1644[0].x, _e1644[1].x, _e1644[2].x)) / length(vec3<f32>(_e1641[0].x, _e1641[1].x, _e1641[2].x)))), min(_e1664, 1f));
                                break;
                            }
                        }
                        let _e1669 = phi_24197_;
                        let _e1672 = global.member_18[_e1631];
                        let _e1677 = (_e1285 + (_e1292 * (_e1672 * (1f + (_e1669 * _e1335)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1681 = global.member_14[_e1631];
                                let _e1686 = (_e1681 * vec4<f32>(_e1677.x, _e1677.y, _e1677.z, 1f));
                                let _e1688 = (_e1686.x < 0f);
                                phi_7910_ = _e1688;
                                if !(_e1688) {
                                    phi_7910_ = (_e1686.x > 1f);
                                }
                                let _e1692 = phi_7910_;
                                phi_7917_ = _e1692;
                                if !(_e1692) {
                                    phi_7917_ = (_e1686.y < 0f);
                                }
                                let _e1697 = phi_7917_;
                                phi_7924_ = _e1697;
                                if !(_e1697) {
                                    phi_7924_ = (_e1686.y > 1f);
                                }
                                let _e1702 = phi_7924_;
                                if _e1702 {
                                    phi_24216_ = 1f;
                                    break;
                                }
                                let _e1710 = global.member_23;
                                let _e1711 = _e1710.xy;
                                let _e1712 = (vec2<f32>(f32((_e1631 & 1i)), f32((_e1631 >> bitcast<u32>(1i)))) * _e1711);
                                let _e1717 = global.member_19[_e1631];
                                let _e1718 = (min(_e1686.z, 1f) - _e1717);
                                let _e1721 = (_e1712 + (_e1686.xy * _e1711));
                                let _e1723 = global.member_22;
                                let _e1724 = _e1723.xy;
                                let _e1725 = (_e1724 * 0.5f);
                                let _e1726 = (_e1712 + _e1725);
                                let _e1728 = ((_e1712 + _e1711) - _e1725);
                                let _e1733 = vec4<f32>(_e1726.x, _e1726.y, _e1728.x, _e1728.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1736 = local_44;
                                        let _e1737 = i32(_e1736);
                                        if (_e1737 > 0i) {
                                            let _e1740 = global_3;
                                            let _e1746 = (fract((52.982918f * fract(dot(_e1740.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_24215_ = vec2<f32>(cos(_e1746), sin(_e1746));
                                            phi_24213_ = 0f;
                                            phi_24212_ = 0f;
                                            phi_24211_ = 0i;
                                            loop {
                                                let _e1753 = phi_24215_;
                                                let _e1755 = phi_24213_;
                                                let _e1757 = phi_24212_;
                                                let _e1759 = phi_24211_;
                                                local_45 = _e1757;
                                                local_46 = _e1755;
                                                if (_e1759 < _e1737) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1763 = ((f32(_e1759) + 0.5f) * (1f / f32(_e1737)));
                                                    let _e1767 = (1f - (0.5f * _e1763));
                                                    let _e1772 = clamp((_e1721 + ((_e1753 * sqrt(_e1763)) * (_e1724 * _e1669))), _e1733.xy, _e1733.zw);
                                                    let _e1777 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1772.x, _e1772.y, _e1718).xy, _e1718);
                                                    phi_24215_ = vec2<f32>(((_e1753.x * -0.7373688f) - (_e1753.y * 0.6754903f)), ((_e1753.x * 0.6754903f) + (_e1753.y * -0.7373688f)));
                                                    phi_24213_ = (_e1755 + _e1767);
                                                    phi_24212_ = (_e1757 + (_e1767 * _e1777));
                                                    phi_24211_ = (_e1759 + 1i);
                                                }
                                            }
                                            let _e1792 = local_45;
                                            let _e1794 = local_46;
                                            phi_24214_ = (_e1792 / _e1794);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1799 = global.member_22[2u];
                                                let _e1800 = i32(_e1799);
                                                if (_e1800 <= 0i) {
                                                    let _e1804 = clamp(_e1721, _e1733.xy, _e1733.zw);
                                                    let _e1809 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1804.x, _e1804.y, _e1718).xy, _e1718);
                                                    phi_24210_ = _e1809;
                                                    break;
                                                }
                                                let _e1811 = ((_e1721 / _e1724) + vec2<f32>(0.5f, 0.5f));
                                                let _e1812 = floor(_e1811);
                                                let _e1813 = (_e1811 - _e1812);
                                                let _e1815 = (_e1800 == 1i);
                                                if _e1815 {
                                                    let _e1816 = (_e1813 * 2f);
                                                    local_22[0i] = (vec2<f32>(3f, 3f) - _e1816);
                                                    local_22[1i] = (vec2<f32>(1f, 1f) + _e1816);
                                                    let _e1822 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(2f, 2f) - _e1813) / _e1822) - vec2<f32>(1f, 1f));
                                                    let _e1826 = local_22[1i];
                                                    local_23[1i] = ((_e1813 / _e1826) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1830 = (_e1813 * 3f);
                                                    local_22[0i] = (vec2<f32>(4f, 4f) - _e1830);
                                                    local_22[1i] = vec2<f32>(7f, 7f);
                                                    local_22[2i] = (vec2<f32>(1f, 1f) + _e1830);
                                                    let _e1838 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1813 * 2f)) / _e1838) - vec2<f32>(2f, 2f));
                                                    let _e1843 = local_22[1i];
                                                    local_23[1i] = ((vec2<f32>(3f, 3f) + _e1813) / _e1843);
                                                    let _e1846 = local_22[2i];
                                                    local_23[2i] = ((_e1813 / _e1846) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1851 = select(3i, 2i, _e1815);
                                                phi_24203_ = 0f;
                                                phi_24200_ = 0i;
                                                loop {
                                                    let _e1853 = phi_24203_;
                                                    let _e1855 = phi_24200_;
                                                    local_47 = _e1853;
                                                    if (_e1855 < _e1851) {
                                                        phi_24209_ = _e1853;
                                                        phi_24206_ = 0i;
                                                        loop {
                                                            let _e1858 = phi_24209_;
                                                            let _e1860 = phi_24206_;
                                                            local_73 = _e1858;
                                                            if (_e1860 < _e1851) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1864 = local_23[_e1860][0u];
                                                                let _e1867 = local_23[_e1855][1u];
                                                                let _e1873 = clamp((_e1724 * ((_e1812 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1864, _e1867))), _e1733.xy, _e1733.zw);
                                                                let _e1876 = local_22[_e1860][0u];
                                                                let _e1879 = local_22[_e1855][1u];
                                                                let _e1885 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1873.x, _e1873.y, _e1718).xy, _e1718);
                                                                phi_24209_ = (_e1858 + ((_e1876 * _e1879) * _e1885));
                                                                phi_24206_ = (_e1860 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8893 = local_73;
                                                        phi_24203_ = _e8893;
                                                        phi_24200_ = (_e1855 + 1i);
                                                    }
                                                }
                                                let _e1891 = local_47;
                                                phi_24210_ = (_e1891 * select(0.0069444445f, 0.0625f, _e1815));
                                                break;
                                            }
                                        }
                                        let _e1894 = phi_24210_;
                                        phi_24214_ = _e1894;
                                        break;
                                    }
                                }
                                let _e1896 = phi_24214_;
                                phi_24216_ = _e1896;
                                break;
                            }
                        }
                        let _e1898 = phi_24216_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1901 = local_27[_e1631];
                        phi_24242_ = mix(_e1615, _e1898, _e1628);
                        phi_24239_ = mix(_e1619, _e1901, vec3(_e1628));
                    } else {
                        phi_24242_ = mix(_e1615, 1f, _e1628);
                        phi_24239_ = _e1619;
                    }
                    let _e1906 = phi_24242_;
                    let _e1908 = phi_24239_;
                    phi_24241_ = _e1906;
                    phi_24238_ = _e1908;
                }
                let _e1910 = phi_24241_;
                let _e1912 = phi_24238_;
                let _e1915 = global.member_22[3u];
                phi_24244_ = select(vec3<f32>(1f, 1f, 1f), _e1912, vec3((_e1915 > 0.5f)));
                phi_24243_ = _e1910;
                break;
            }
        }
        let _e1920 = phi_24244_;
        let _e1922 = phi_24243_;
        phi_24987_ = _e1922;
        phi_24915_ = (_e905 * _e1920);
    }
    let _e1925 = phi_24987_;
    let _e1927 = phi_24915_;
    let _e1929 = global.member_5;
    let _e1933 = global.member_4[3u];
    let _e1934 = (_e1929.xyz * _e1933);
    let _e1935 = (_e910 > 0.5f);
    if _e1935 {
        phi_24631_ = 1f;
    } else {
        let _e1938 = global_9.member_4[3u];
        if _e303 {
            phi_24542_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e453.x > 0f) {
                let _e1943 = textureSampleGrad(global_23, global_6, _e451, _e449.xy, _e449.zw);
                phi_24542_ = (_e1943 * _e453.x);
            }
            let _e1946 = phi_24542_;
            phi_24628_ = _e1946;
            if (_e453.y > 0f) {
                let _e1951 = textureSampleGrad(global_23, global_6, _e447, _e445.xy, _e445.zw);
                phi_24628_ = (_e1946 + (_e1951 * _e453.y));
            }
            let _e1955 = phi_24628_;
            phi_24629_ = _e1955;
            if (_e453.z > 0f) {
                let _e1960 = textureSampleGrad(global_23, global_6, _e443, _e441.xy, _e441.zw);
                phi_24629_ = (_e1955 + (_e1960 * _e453.z));
            }
            let _e1964 = phi_24629_;
            phi_24630_ = _e1964;
        } else {
            let _e1965 = textureSample(global_23, global_6, _e299);
            phi_24630_ = _e1965;
        }
        let _e1967 = phi_24630_;
        phi_24631_ = (1f + (_e1938 * (_e1967.x - 1f)));
    }
    let _e1973 = phi_24631_;
    phi_24729_ = _e1973;
    if _e911 {
        let _e1976 = global_9.member_4[3u];
        if _e303 {
            phi_24656_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e453.x > 0f) {
                let _e1981 = textureSampleGrad(global_30, global_6, _e451, _e449.xy, _e449.zw);
                phi_24656_ = (_e1981 * _e453.x);
            }
            let _e1984 = phi_24656_;
            phi_24668_ = _e1984;
            if (_e453.y > 0f) {
                let _e1989 = textureSampleGrad(global_30, global_6, _e447, _e445.xy, _e445.zw);
                phi_24668_ = (_e1984 + (_e1989 * _e453.y));
            }
            let _e1993 = phi_24668_;
            phi_24669_ = _e1993;
            if (_e453.z > 0f) {
                let _e1998 = textureSampleGrad(global_30, global_6, _e443, _e441.xy, _e441.zw);
                phi_24669_ = (_e1993 + (_e1998 * _e453.z));
            }
            let _e2002 = phi_24669_;
            phi_24670_ = _e2002;
        } else {
            let _e2003 = textureSample(global_30, global_6, _e299);
            phi_24670_ = _e2003;
        }
        let _e2005 = phi_24670_;
        phi_24729_ = ((1f + (_e1976 * (_e2005.x - 1f))) * _e954.w);
    }
    let _e2013 = phi_24729_;
    let _e2015 = global_11[3u];
    let _e2016 = abs(_e2015);
    phi_25089_ = _e2013;
    if (_e2016 > 0f) {
        phi_25089_ = (_e2013 * min(_e2016, 1f));
    }
    let _e2021 = phi_25089_;
    if !(_e1262) {
        let _e2023 = dot(_e1277, _e1281);
        let _e2030 = global_9.member_1[3u];
        let _e2034 = global_9.member_1[2u];
        let _e2041 = global.member_29[0u];
        let _e2042 = (_e2041 > 0.5f);
        if _e2042 {
            let _e2044 = global.member_29;
            let _e2051 = ((_e2044.z * _e1277.x) - (_e2044.w * _e1277.z));
            let _e2055 = ((_e2044.w * _e1277.x) + (_e2044.z * _e1277.z));
            let _e2059 = (1.092548f * _e2051);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1277.y), (0.488603f * _e2055), (0.488603f * _e2051), (_e2059 * _e1277.y), ((1.092548f * _e1277.y) * _e2055), (0.315392f * (((3f * _e2055) * _e2055) - 1f)), (_e2059 * _e2055), (0.546274f * ((_e2051 * _e2051) - (_e1277.y * _e1277.y))));
            phi_25646_ = vec3<f32>(0f, 0f, 0f);
            phi_25645_ = 0i;
            loop {
                let _e2074 = phi_25646_;
                let _e2076 = phi_25645_;
                local_48 = _e2074;
                if (_e2076 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2080 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2076, 0i)), 0i);
                    let _e2083 = local_21[_e2076];
                    phi_25646_ = (_e2074 + (_e2080.xyz * _e2083));
                    phi_25645_ = (_e2076 + 1i);
                }
            }
            let _e2088 = local_48;
            let _e2092 = global.member_29[1u];
            phi_25647_ = (max(_e2088, vec3<f32>(0f, 0f, 0f)) * _e2092);
        } else {
            let _e2095 = global.member_9;
            let _e2098 = global.member_8;
            let _e2107 = global.member_8[3u];
            phi_25647_ = (mix(_e2095.xyz, _e2098.xyz, vec3(((_e1277.y * 0.5f) + 0.5f))) * _e2107);
        }
        let _e2110 = phi_25647_;
        let _e2116 = ((_e1927 * ((_e2110 * _e2021) + ((_e1934 * max(_e2023, 0f)) * _e1925))) + ((_e1934 * ((pow(max(dot(_e1277, _e1289), 0f), _e2030) * _e2034) * step(0f, _e2023))) * _e1925));
        let _e2119 = global.member_34[1u];
        phi_25674_ = _e2116;
        if (_e2119 > 0.5f) {
            if _e2042 {
                let _e2122 = global.member_29;
                let _e2129 = ((_e2122.z * _e1277.x) - (_e2122.w * _e1277.z));
                let _e2133 = ((_e2122.w * _e1277.x) + (_e2122.z * _e1277.z));
                let _e2137 = (1.092548f * _e2129);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1277.y), (0.488603f * _e2133), (0.488603f * _e2129), (_e2137 * _e1277.y), ((1.092548f * _e1277.y) * _e2133), (0.315392f * (((3f * _e2133) * _e2133) - 1f)), (_e2137 * _e2133), (0.546274f * ((_e2129 * _e2129) - (_e1277.y * _e1277.y))));
                phi_25657_ = vec3<f32>(0f, 0f, 0f);
                phi_25656_ = 0i;
                loop {
                    let _e2152 = phi_25657_;
                    let _e2154 = phi_25656_;
                    local_49 = _e2152;
                    if (_e2154 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2158 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2154, 0i)), 0i);
                        let _e2161 = local_20[_e2154];
                        phi_25657_ = (_e2152 + (_e2158.xyz * _e2161));
                        phi_25656_ = (_e2154 + 1i);
                    }
                }
                let _e2166 = local_49;
                let _e2170 = global.member_29[1u];
                phi_25658_ = (max(_e2166, vec3<f32>(0f, 0f, 0f)) * _e2170);
            } else {
                let _e2173 = global.member_9;
                let _e2176 = global.member_8;
                let _e2185 = global.member_8[3u];
                phi_25658_ = (mix(_e2173.xyz, _e2176.xyz, vec3(((_e1277.y * 0.5f) + 0.5f))) * _e2185);
            }
            let _e2188 = phi_25658_;
            let _e2192 = global.member_34[0u];
            phi_25664_ = _e2188;
            phi_25663_ = 0i;
            loop {
                let _e2195 = phi_25664_;
                let _e2197 = phi_25663_;
                local_50 = _e2195;
                if (_e2197 < i32(_e2119)) {
                    let _e2200 = (8i * (i32(_e2192) + _e2197));
                    let _e2204 = global_4.member[(_e2200 + 3i)];
                    let _e2205 = bitcast<vec4<f32>>(_e2204);
                    let _e2208 = global_4.member[_e2200];
                    let _e2209 = bitcast<vec4<f32>>(_e2208);
                    let _e2213 = global_4.member[(_e2200 + 1i)];
                    let _e2214 = bitcast<vec4<f32>>(_e2213);
                    let _e2218 = global_4.member[(_e2200 + 2i)];
                    let _e2219 = bitcast<vec4<f32>>(_e2218);
                    let _e2220 = _e2209.xyz;
                    let _e2224 = _e2214.xyz;
                    let _e2228 = _e2219.xyz;
                    let _e2232 = vec3<f32>((dot(_e2220, _e1285) + _e2209.w), (dot(_e2224, _e1285) + _e2214.w), (dot(_e2228, _e1285) + _e2219.w));
                    let _e2233 = _e2205.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2237 = (_e2233 - abs(_e2232));
                            let _e2242 = min(_e2237.x, min(_e2237.y, _e2237.z));
                            if (_e2242 <= 0f) {
                                phi_26125_ = 0f;
                                break;
                            }
                            if (_e2205.w <= 0f) {
                                phi_26125_ = 1f;
                                break;
                            }
                            let _e2246 = min((_e2242 / _e2205.w), 1f);
                            phi_26125_ = ((_e2246 * _e2246) * (3f - (2f * _e2246)));
                            break;
                        }
                    }
                    let _e2252 = phi_26125_;
                    if (_e2252 <= 0f) {
                        phi_26162_ = _e2195;
                        continue;
                    }
                    let _e2257 = global_4.member[(_e2200 + 4i)];
                    let _e2259 = bitcast<vec4<f32>>(_e2257).xyz;
                    let _e2263 = global_4.member[(_e2200 + 5i)];
                    let _e2264 = bitcast<vec4<f32>>(_e2263);
                    let _e2269 = global_4.member[(_e2200 + 6i)][0u];
                    let _e2270 = bitcast<i32>(_e2269);
                    let _e2271 = dot(_e2220, _e1277);
                    let _e2272 = dot(_e2224, _e1277);
                    let _e2273 = dot(_e2228, _e1277);
                    let _e2274 = vec3<f32>(_e2271, _e2272, _e2273);
                    let _e2280 = ((_e1285 + (_e1277 * _e2264.x)) + (_e1287 * _e2264.y));
                    let _e2295 = clamp(((((vec3<f32>((dot(_e2220, _e2280) + _e2209.w), (dot(_e2224, _e2280) + _e2214.w), (dot(_e2228, _e2280) + _e2219.w)) + _e2233) / max((_e2233 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2259) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2259 - vec3<f32>(1f, 1f, 1f)));
                    let _e2296 = vec3<i32>(_e2259);
                    let _e2300 = min(vec3<i32>(_e2295), max((_e2296 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2302 = (_e2295 - vec3<f32>(_e2300));
                    let _e2303 = (0.488603f * _e2272);
                    let _e2304 = (0.488603f * _e2273);
                    let _e2305 = (0.488603f * _e2271);
                    let _e2306 = (1.092548f * _e2271);
                    let _e2307 = (_e2306 * _e2272);
                    let _e2309 = ((1.092548f * _e2272) * _e2273);
                    let _e2313 = (0.315392f * (((3f * _e2273) * _e2273) - 1f));
                    let _e2314 = (_e2306 * _e2273);
                    let _e2318 = (0.546274f * ((_e2271 * _e2271) - (_e2272 * _e2272)));
                    let _e2319 = (_e2296 - vec3<i32>(1i, 1i, 1i));
                    let _e2320 = min(_e2300, _e2319);
                    let _e2331 = (_e2270 + ((_e2320.x + (_e2296.x * (_e2320.y + (_e2296.y * _e2320.z)))) * 4i));
                    let _e2332 = (vec3<f32>(1f, 1f, 1f) - _e2302);
                    let _e2339 = ((((((vec3<f32>(_e2320) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2259) * _e2233) * 2f) - _e2233) - _e2232);
                    let _e2345 = (dot((_e2339 * inverseSqrt(max(dot(_e2339, _e2339), 0.0000000001f))), _e2274) + 1f);
                    let _e2348 = (_e2332.x * _e2332.y);
                    let _e2355 = (_e2331 + 3i);
                    let _e2359 = global_4.member[_e2355][1u];
                    let _e2364 = (((_e2348 * _e2332.z) * ((0.25f * (_e2345 * _e2345)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2359).y > 0.5f)));
                    let _e2367 = global_4.member[_e2331];
                    let _e2371 = global_4.member[(_e2331 + 1i)];
                    let _e2375 = global_4.member[(_e2331 + 2i)];
                    let _e2378 = global_4.member[_e2355];
                    let _e2380 = unpack2x16float(_e2367.x);
                    let _e2382 = unpack2x16float(_e2367.y);
                    let _e2384 = unpack2x16float(_e2367.z);
                    let _e2386 = unpack2x16float(_e2367.w);
                    let _e2388 = unpack2x16float(_e2371.x);
                    let _e2390 = unpack2x16float(_e2371.y);
                    let _e2392 = unpack2x16float(_e2371.z);
                    let _e2394 = unpack2x16float(_e2371.w);
                    let _e2396 = unpack2x16float(_e2375.x);
                    let _e2398 = unpack2x16float(_e2375.y);
                    let _e2400 = unpack2x16float(_e2375.z);
                    let _e2402 = unpack2x16float(_e2375.w);
                    let _e2404 = unpack2x16float(_e2378.x);
                    let _e2460 = ((((((((((vec3<f32>(_e2380.x, _e2380.y, _e2382.x) * 0.282095f) + (vec3<f32>(_e2382.y, _e2384.x, _e2384.y) * _e2303)) + (vec3<f32>(_e2386.x, _e2386.y, _e2388.x) * _e2304)) + (vec3<f32>(_e2388.y, _e2390.x, _e2390.y) * _e2305)) + (vec3<f32>(_e2392.x, _e2392.y, _e2394.x) * _e2307)) + (vec3<f32>(_e2394.y, _e2396.x, _e2396.y) * _e2309)) + (vec3<f32>(_e2398.x, _e2398.y, _e2400.x) * _e2313)) + (vec3<f32>(_e2400.y, _e2402.x, _e2402.y) * _e2314)) + (vec3<f32>(_e2404.x, _e2404.y, unpack2x16float(_e2378.y).x) * _e2318)) * _e2364);
                    let _e2466 = min((_e2300 + vec3<i32>(1i, 0i, 0i)), _e2319);
                    let _e2475 = (_e2270 + ((_e2466.x + (_e2296.x * (_e2466.y + (_e2296.y * _e2466.z)))) * 4i));
                    let _e2482 = ((((((vec3<f32>(_e2466) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2259) * _e2233) * 2f) - _e2233) - _e2232);
                    let _e2488 = (dot((_e2482 * inverseSqrt(max(dot(_e2482, _e2482), 0.0000000001f))), _e2274) + 1f);
                    let _e2490 = (_e2302.x * _e2332.y);
                    let _e2496 = (_e2475 + 3i);
                    let _e2500 = global_4.member[_e2496][1u];
                    let _e2505 = (((_e2490 * _e2332.z) * ((0.25f * (_e2488 * _e2488)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2500).y > 0.5f)));
                    let _e2508 = global_4.member[_e2475];
                    let _e2512 = global_4.member[(_e2475 + 1i)];
                    let _e2516 = global_4.member[(_e2475 + 2i)];
                    let _e2519 = global_4.member[_e2496];
                    let _e2521 = unpack2x16float(_e2508.x);
                    let _e2523 = unpack2x16float(_e2508.y);
                    let _e2525 = unpack2x16float(_e2508.z);
                    let _e2527 = unpack2x16float(_e2508.w);
                    let _e2529 = unpack2x16float(_e2512.x);
                    let _e2531 = unpack2x16float(_e2512.y);
                    let _e2533 = unpack2x16float(_e2512.z);
                    let _e2535 = unpack2x16float(_e2512.w);
                    let _e2537 = unpack2x16float(_e2516.x);
                    let _e2539 = unpack2x16float(_e2516.y);
                    let _e2541 = unpack2x16float(_e2516.z);
                    let _e2543 = unpack2x16float(_e2516.w);
                    let _e2545 = unpack2x16float(_e2519.x);
                    let _e2601 = ((((((((((vec3<f32>(_e2521.x, _e2521.y, _e2523.x) * 0.282095f) + (vec3<f32>(_e2523.y, _e2525.x, _e2525.y) * _e2303)) + (vec3<f32>(_e2527.x, _e2527.y, _e2529.x) * _e2304)) + (vec3<f32>(_e2529.y, _e2531.x, _e2531.y) * _e2305)) + (vec3<f32>(_e2533.x, _e2533.y, _e2535.x) * _e2307)) + (vec3<f32>(_e2535.y, _e2537.x, _e2537.y) * _e2309)) + (vec3<f32>(_e2539.x, _e2539.y, _e2541.x) * _e2313)) + (vec3<f32>(_e2541.y, _e2543.x, _e2543.y) * _e2314)) + (vec3<f32>(_e2545.x, _e2545.y, unpack2x16float(_e2519.y).x) * _e2318)) * _e2505);
                    let _e2608 = min((_e2300 + vec3<i32>(0i, 1i, 0i)), _e2319);
                    let _e2617 = (_e2270 + ((_e2608.x + (_e2296.x * (_e2608.y + (_e2296.y * _e2608.z)))) * 4i));
                    let _e2624 = ((((((vec3<f32>(_e2608) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2259) * _e2233) * 2f) - _e2233) - _e2232);
                    let _e2630 = (dot((_e2624 * inverseSqrt(max(dot(_e2624, _e2624), 0.0000000001f))), _e2274) + 1f);
                    let _e2632 = (_e2332.x * _e2302.y);
                    let _e2638 = (_e2617 + 3i);
                    let _e2642 = global_4.member[_e2638][1u];
                    let _e2647 = (((_e2632 * _e2332.z) * ((0.25f * (_e2630 * _e2630)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2642).y > 0.5f)));
                    let _e2650 = global_4.member[_e2617];
                    let _e2654 = global_4.member[(_e2617 + 1i)];
                    let _e2658 = global_4.member[(_e2617 + 2i)];
                    let _e2661 = global_4.member[_e2638];
                    let _e2663 = unpack2x16float(_e2650.x);
                    let _e2665 = unpack2x16float(_e2650.y);
                    let _e2667 = unpack2x16float(_e2650.z);
                    let _e2669 = unpack2x16float(_e2650.w);
                    let _e2671 = unpack2x16float(_e2654.x);
                    let _e2673 = unpack2x16float(_e2654.y);
                    let _e2675 = unpack2x16float(_e2654.z);
                    let _e2677 = unpack2x16float(_e2654.w);
                    let _e2679 = unpack2x16float(_e2658.x);
                    let _e2681 = unpack2x16float(_e2658.y);
                    let _e2683 = unpack2x16float(_e2658.z);
                    let _e2685 = unpack2x16float(_e2658.w);
                    let _e2687 = unpack2x16float(_e2661.x);
                    let _e2743 = ((((((((((vec3<f32>(_e2663.x, _e2663.y, _e2665.x) * 0.282095f) + (vec3<f32>(_e2665.y, _e2667.x, _e2667.y) * _e2303)) + (vec3<f32>(_e2669.x, _e2669.y, _e2671.x) * _e2304)) + (vec3<f32>(_e2671.y, _e2673.x, _e2673.y) * _e2305)) + (vec3<f32>(_e2675.x, _e2675.y, _e2677.x) * _e2307)) + (vec3<f32>(_e2677.y, _e2679.x, _e2679.y) * _e2309)) + (vec3<f32>(_e2681.x, _e2681.y, _e2683.x) * _e2313)) + (vec3<f32>(_e2683.y, _e2685.x, _e2685.y) * _e2314)) + (vec3<f32>(_e2687.x, _e2687.y, unpack2x16float(_e2661.y).x) * _e2318)) * _e2647);
                    let _e2750 = min((_e2300 + vec3<i32>(1i, 1i, 0i)), _e2319);
                    let _e2759 = (_e2270 + ((_e2750.x + (_e2296.x * (_e2750.y + (_e2296.y * _e2750.z)))) * 4i));
                    let _e2766 = ((((((vec3<f32>(_e2750) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2259) * _e2233) * 2f) - _e2233) - _e2232);
                    let _e2772 = (dot((_e2766 * inverseSqrt(max(dot(_e2766, _e2766), 0.0000000001f))), _e2274) + 1f);
                    let _e2773 = (_e2302.x * _e2302.y);
                    let _e2779 = (_e2759 + 3i);
                    let _e2783 = global_4.member[_e2779][1u];
                    let _e2788 = (((_e2773 * _e2332.z) * ((0.25f * (_e2772 * _e2772)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2783).y > 0.5f)));
                    let _e2791 = global_4.member[_e2759];
                    let _e2795 = global_4.member[(_e2759 + 1i)];
                    let _e2799 = global_4.member[(_e2759 + 2i)];
                    let _e2802 = global_4.member[_e2779];
                    let _e2804 = unpack2x16float(_e2791.x);
                    let _e2806 = unpack2x16float(_e2791.y);
                    let _e2808 = unpack2x16float(_e2791.z);
                    let _e2810 = unpack2x16float(_e2791.w);
                    let _e2812 = unpack2x16float(_e2795.x);
                    let _e2814 = unpack2x16float(_e2795.y);
                    let _e2816 = unpack2x16float(_e2795.z);
                    let _e2818 = unpack2x16float(_e2795.w);
                    let _e2820 = unpack2x16float(_e2799.x);
                    let _e2822 = unpack2x16float(_e2799.y);
                    let _e2824 = unpack2x16float(_e2799.z);
                    let _e2826 = unpack2x16float(_e2799.w);
                    let _e2828 = unpack2x16float(_e2802.x);
                    let _e2884 = ((((((((((vec3<f32>(_e2804.x, _e2804.y, _e2806.x) * 0.282095f) + (vec3<f32>(_e2806.y, _e2808.x, _e2808.y) * _e2303)) + (vec3<f32>(_e2810.x, _e2810.y, _e2812.x) * _e2304)) + (vec3<f32>(_e2812.y, _e2814.x, _e2814.y) * _e2305)) + (vec3<f32>(_e2816.x, _e2816.y, _e2818.x) * _e2307)) + (vec3<f32>(_e2818.y, _e2820.x, _e2820.y) * _e2309)) + (vec3<f32>(_e2822.x, _e2822.y, _e2824.x) * _e2313)) + (vec3<f32>(_e2824.y, _e2826.x, _e2826.y) * _e2314)) + (vec3<f32>(_e2828.x, _e2828.y, unpack2x16float(_e2802.y).x) * _e2318)) * _e2788);
                    let _e2891 = min((_e2300 + vec3<i32>(0i, 0i, 1i)), _e2319);
                    let _e2900 = (_e2270 + ((_e2891.x + (_e2296.x * (_e2891.y + (_e2296.y * _e2891.z)))) * 4i));
                    let _e2907 = ((((((vec3<f32>(_e2891) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2259) * _e2233) * 2f) - _e2233) - _e2232);
                    let _e2913 = (dot((_e2907 * inverseSqrt(max(dot(_e2907, _e2907), 0.0000000001f))), _e2274) + 1f);
                    let _e2920 = (_e2900 + 3i);
                    let _e2924 = global_4.member[_e2920][1u];
                    let _e2929 = (((_e2348 * _e2302.z) * ((0.25f * (_e2913 * _e2913)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2924).y > 0.5f)));
                    let _e2932 = global_4.member[_e2900];
                    let _e2936 = global_4.member[(_e2900 + 1i)];
                    let _e2940 = global_4.member[(_e2900 + 2i)];
                    let _e2943 = global_4.member[_e2920];
                    let _e2945 = unpack2x16float(_e2932.x);
                    let _e2947 = unpack2x16float(_e2932.y);
                    let _e2949 = unpack2x16float(_e2932.z);
                    let _e2951 = unpack2x16float(_e2932.w);
                    let _e2953 = unpack2x16float(_e2936.x);
                    let _e2955 = unpack2x16float(_e2936.y);
                    let _e2957 = unpack2x16float(_e2936.z);
                    let _e2959 = unpack2x16float(_e2936.w);
                    let _e2961 = unpack2x16float(_e2940.x);
                    let _e2963 = unpack2x16float(_e2940.y);
                    let _e2965 = unpack2x16float(_e2940.z);
                    let _e2967 = unpack2x16float(_e2940.w);
                    let _e2969 = unpack2x16float(_e2943.x);
                    let _e3025 = ((((((((((vec3<f32>(_e2945.x, _e2945.y, _e2947.x) * 0.282095f) + (vec3<f32>(_e2947.y, _e2949.x, _e2949.y) * _e2303)) + (vec3<f32>(_e2951.x, _e2951.y, _e2953.x) * _e2304)) + (vec3<f32>(_e2953.y, _e2955.x, _e2955.y) * _e2305)) + (vec3<f32>(_e2957.x, _e2957.y, _e2959.x) * _e2307)) + (vec3<f32>(_e2959.y, _e2961.x, _e2961.y) * _e2309)) + (vec3<f32>(_e2963.x, _e2963.y, _e2965.x) * _e2313)) + (vec3<f32>(_e2965.y, _e2967.x, _e2967.y) * _e2314)) + (vec3<f32>(_e2969.x, _e2969.y, unpack2x16float(_e2943.y).x) * _e2318)) * _e2929);
                    let _e3032 = min((_e2300 + vec3<i32>(1i, 0i, 1i)), _e2319);
                    let _e3041 = (_e2270 + ((_e3032.x + (_e2296.x * (_e3032.y + (_e2296.y * _e3032.z)))) * 4i));
                    let _e3048 = ((((((vec3<f32>(_e3032) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2259) * _e2233) * 2f) - _e2233) - _e2232);
                    let _e3054 = (dot((_e3048 * inverseSqrt(max(dot(_e3048, _e3048), 0.0000000001f))), _e2274) + 1f);
                    let _e3060 = (_e3041 + 3i);
                    let _e3064 = global_4.member[_e3060][1u];
                    let _e3069 = (((_e2490 * _e2302.z) * ((0.25f * (_e3054 * _e3054)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3064).y > 0.5f)));
                    let _e3072 = global_4.member[_e3041];
                    let _e3076 = global_4.member[(_e3041 + 1i)];
                    let _e3080 = global_4.member[(_e3041 + 2i)];
                    let _e3083 = global_4.member[_e3060];
                    let _e3085 = unpack2x16float(_e3072.x);
                    let _e3087 = unpack2x16float(_e3072.y);
                    let _e3089 = unpack2x16float(_e3072.z);
                    let _e3091 = unpack2x16float(_e3072.w);
                    let _e3093 = unpack2x16float(_e3076.x);
                    let _e3095 = unpack2x16float(_e3076.y);
                    let _e3097 = unpack2x16float(_e3076.z);
                    let _e3099 = unpack2x16float(_e3076.w);
                    let _e3101 = unpack2x16float(_e3080.x);
                    let _e3103 = unpack2x16float(_e3080.y);
                    let _e3105 = unpack2x16float(_e3080.z);
                    let _e3107 = unpack2x16float(_e3080.w);
                    let _e3109 = unpack2x16float(_e3083.x);
                    let _e3165 = ((((((((((vec3<f32>(_e3085.x, _e3085.y, _e3087.x) * 0.282095f) + (vec3<f32>(_e3087.y, _e3089.x, _e3089.y) * _e2303)) + (vec3<f32>(_e3091.x, _e3091.y, _e3093.x) * _e2304)) + (vec3<f32>(_e3093.y, _e3095.x, _e3095.y) * _e2305)) + (vec3<f32>(_e3097.x, _e3097.y, _e3099.x) * _e2307)) + (vec3<f32>(_e3099.y, _e3101.x, _e3101.y) * _e2309)) + (vec3<f32>(_e3103.x, _e3103.y, _e3105.x) * _e2313)) + (vec3<f32>(_e3105.y, _e3107.x, _e3107.y) * _e2314)) + (vec3<f32>(_e3109.x, _e3109.y, unpack2x16float(_e3083.y).x) * _e2318)) * _e3069);
                    let _e3172 = min((_e2300 + vec3<i32>(0i, 1i, 1i)), _e2319);
                    let _e3181 = (_e2270 + ((_e3172.x + (_e2296.x * (_e3172.y + (_e2296.y * _e3172.z)))) * 4i));
                    let _e3188 = ((((((vec3<f32>(_e3172) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2259) * _e2233) * 2f) - _e2233) - _e2232);
                    let _e3194 = (dot((_e3188 * inverseSqrt(max(dot(_e3188, _e3188), 0.0000000001f))), _e2274) + 1f);
                    let _e3200 = (_e3181 + 3i);
                    let _e3204 = global_4.member[_e3200][1u];
                    let _e3209 = (((_e2632 * _e2302.z) * ((0.25f * (_e3194 * _e3194)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3204).y > 0.5f)));
                    let _e3212 = global_4.member[_e3181];
                    let _e3216 = global_4.member[(_e3181 + 1i)];
                    let _e3220 = global_4.member[(_e3181 + 2i)];
                    let _e3223 = global_4.member[_e3200];
                    let _e3225 = unpack2x16float(_e3212.x);
                    let _e3227 = unpack2x16float(_e3212.y);
                    let _e3229 = unpack2x16float(_e3212.z);
                    let _e3231 = unpack2x16float(_e3212.w);
                    let _e3233 = unpack2x16float(_e3216.x);
                    let _e3235 = unpack2x16float(_e3216.y);
                    let _e3237 = unpack2x16float(_e3216.z);
                    let _e3239 = unpack2x16float(_e3216.w);
                    let _e3241 = unpack2x16float(_e3220.x);
                    let _e3243 = unpack2x16float(_e3220.y);
                    let _e3245 = unpack2x16float(_e3220.z);
                    let _e3247 = unpack2x16float(_e3220.w);
                    let _e3249 = unpack2x16float(_e3223.x);
                    let _e3305 = ((((((((((vec3<f32>(_e3225.x, _e3225.y, _e3227.x) * 0.282095f) + (vec3<f32>(_e3227.y, _e3229.x, _e3229.y) * _e2303)) + (vec3<f32>(_e3231.x, _e3231.y, _e3233.x) * _e2304)) + (vec3<f32>(_e3233.y, _e3235.x, _e3235.y) * _e2305)) + (vec3<f32>(_e3237.x, _e3237.y, _e3239.x) * _e2307)) + (vec3<f32>(_e3239.y, _e3241.x, _e3241.y) * _e2309)) + (vec3<f32>(_e3243.x, _e3243.y, _e3245.x) * _e2313)) + (vec3<f32>(_e3245.y, _e3247.x, _e3247.y) * _e2314)) + (vec3<f32>(_e3249.x, _e3249.y, unpack2x16float(_e3223.y).x) * _e2318)) * _e3209);
                    let _e3312 = min((_e2300 + vec3<i32>(1i, 1i, 1i)), _e2319);
                    let _e3321 = (_e2270 + ((_e3312.x + (_e2296.x * (_e3312.y + (_e2296.y * _e3312.z)))) * 4i));
                    let _e3328 = ((((((vec3<f32>(_e3312) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2259) * _e2233) * 2f) - _e2233) - _e2232);
                    let _e3334 = (dot((_e3328 * inverseSqrt(max(dot(_e3328, _e3328), 0.0000000001f))), _e2274) + 1f);
                    let _e3340 = (_e3321 + 3i);
                    let _e3344 = global_4.member[_e3340][1u];
                    let _e3349 = (((_e2773 * _e2302.z) * ((0.25f * (_e3334 * _e3334)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3344).y > 0.5f)));
                    let _e3352 = global_4.member[_e3321];
                    let _e3356 = global_4.member[(_e3321 + 1i)];
                    let _e3360 = global_4.member[(_e3321 + 2i)];
                    let _e3363 = global_4.member[_e3340];
                    let _e3365 = unpack2x16float(_e3352.x);
                    let _e3367 = unpack2x16float(_e3352.y);
                    let _e3369 = unpack2x16float(_e3352.z);
                    let _e3371 = unpack2x16float(_e3352.w);
                    let _e3373 = unpack2x16float(_e3356.x);
                    let _e3375 = unpack2x16float(_e3356.y);
                    let _e3377 = unpack2x16float(_e3356.z);
                    let _e3379 = unpack2x16float(_e3356.w);
                    let _e3381 = unpack2x16float(_e3360.x);
                    let _e3383 = unpack2x16float(_e3360.y);
                    let _e3385 = unpack2x16float(_e3360.z);
                    let _e3387 = unpack2x16float(_e3360.w);
                    let _e3389 = unpack2x16float(_e3363.x);
                    let _e3445 = ((((((((((vec3<f32>(_e3365.x, _e3365.y, _e3367.x) * 0.282095f) + (vec3<f32>(_e3367.y, _e3369.x, _e3369.y) * _e2303)) + (vec3<f32>(_e3371.x, _e3371.y, _e3373.x) * _e2304)) + (vec3<f32>(_e3373.y, _e3375.x, _e3375.y) * _e2305)) + (vec3<f32>(_e3377.x, _e3377.y, _e3379.x) * _e2307)) + (vec3<f32>(_e3379.y, _e3381.x, _e3381.y) * _e2309)) + (vec3<f32>(_e3383.x, _e3383.y, _e3385.x) * _e2313)) + (vec3<f32>(_e3385.y, _e3387.x, _e3387.y) * _e2314)) + (vec3<f32>(_e3389.x, _e3389.y, unpack2x16float(_e3363.y).x) * _e2318)) * _e3349);
                    let _e3450 = (((((((vec4<f32>(_e2460.x, _e2460.y, _e2460.z, _e2364) + vec4<f32>(_e2601.x, _e2601.y, _e2601.z, _e2505)) + vec4<f32>(_e2743.x, _e2743.y, _e2743.z, _e2647)) + vec4<f32>(_e2884.x, _e2884.y, _e2884.z, _e2788)) + vec4<f32>(_e3025.x, _e3025.y, _e3025.z, _e2929)) + vec4<f32>(_e3165.x, _e3165.y, _e3165.z, _e3069)) + vec4<f32>(_e3305.x, _e3305.y, _e3305.z, _e3209)) + vec4<f32>(_e3445.x, _e3445.y, _e3445.z, _e3349));
                    phi_26163_ = _e2195;
                    if (_e3450.w > 0.00001f) {
                        phi_26163_ = mix(_e2195, ((max(_e3450.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3450.w)) * _e2264.z), vec3(_e2252));
                    }
                    let _e3462 = phi_26163_;
                    phi_26162_ = _e3462;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3464 = phi_26162_;
                    phi_25664_ = _e3464;
                    phi_25663_ = (_e2197 + 1i);
                }
            }
            let _e3467 = local_50;
            phi_25674_ = (_e2116 + ((_e1927 * (_e3467 - _e2188)) * _e2021));
        }
        let _e3473 = phi_25674_;
        let _e3476 = global.member_13[3u];
        phi_25673_ = _e3473;
        if (_e3476 > 0.5f) {
            let _e3479 = global.member_11;
            let _e3484 = global.member_11[3u];
            let _e3486 = global_3;
            let _e3487 = _e3486.xy;
            let _e3489 = global.member_12;
            let _e3494 = global.member_13;
            let _e3497 = clamp(floor((_e3487 * _e3489.xy)), vec2<f32>(0f, 0f), (_e3494.xy - vec2<f32>(1f, 1f)));
            let _e3502 = global.member_12[2u];
            let _e3506 = global.member_12[3u];
            let _e3511 = global.member_13[2u];
            let _e3516 = global.member_13[1u];
            let _e3522 = global.member_13[0u];
            let _e3526 = u32(((((clamp(floor(((log2(max((dot(_e3479.xyz, _e1285) + _e3484), 0.000001f)) * _e3502) + _e3506)), 0f, (_e3511 - 1f)) * _e3516) + _e3497.y) * _e3522) + _e3497.x));
            let _e3533 = global_21.member[(_e3526 >> bitcast<u32>(2i))][(_e3526 & 3u)];
            let _e3534 = (_e3533 & 65535u);
            phi_25675_ = _e3473;
            phi_25671_ = _e3534;
            loop {
                let _e3538 = phi_25675_;
                let _e3540 = phi_25671_;
                local_77 = _e3538;
                if (_e3540 < (_e3534 + (_e3533 >> bitcast<u32>(16i)))) {
                    let _e3543 = (_e3540 / 3u);
                    let _e3550 = global_22.member[(_e3543 >> bitcast<u32>(2i))][(_e3543 & 3u)];
                    let _e3556 = ((_e3550 >> bitcast<u32>(((_e3540 - (_e3543 * 3u)) * 10u))) & 1023u);
                    let _e3559 = global_17.member[_e3556];
                    let _e3561 = (_e3559.xyz - _e1285);
                    let _e3562 = dot(_e3561, _e3561);
                    let _e3564 = (_e3562 * _e3559.w);
                    let _e3567 = clamp((1f - (_e3564 * _e3564)), 0f, 1f);
                    let _e3570 = (_e3561 * inverseSqrt(max(_e3562, 0.00000001f)));
                    let _e3573 = global_19.member[_e3556];
                    let _e3576 = global_20.member[_e3556];
                    let _e3584 = clamp(((dot(-(_e3570), _e3576.xyz) * _e3573.w) + _e3576.w), 0f, 1f);
                    let _e3591 = (_e3573.xyz * ((((_e3567 * _e3567) * _e3584) * _e3584) / max(_e3562, 0.0001f)));
                    phi_26082_ = _e3591;
                    if _e1295 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3595 = global.member_21[2u];
                                let _e3596 = u32(_e3595);
                                if (_e3556 < _e3596) {
                                    let _e3600 = global.member_26[_e3556];
                                    let _e3603 = global.member_15[_e3556];
                                    let _e3612 = (_e3600.z * max((_e3603 * vec4<f32>(_e1285.x, _e1285.y, _e1285.z, 1f)).w, 0f));
                                    let _e3615 = global.member_25[0u];
                                    let _e3621 = global.member_25[1u];
                                    let _e3624 = ((_e1285 + (_e1292 * (_e3612 * _e3615))) + (_e3570 * (_e3612 * _e3621)));
                                    let _e3629 = (_e3603 * vec4<f32>(_e3624.x, _e3624.y, _e3624.z, 1f));
                                    if (_e3629.w <= 0f) {
                                        phi_26019_ = 1f;
                                        break;
                                    }
                                    let _e3634 = (_e3629.xyz / vec3(_e3629.w));
                                    let _e3636 = (_e3634.x < 0f);
                                    phi_11743_ = _e3636;
                                    if !(_e3636) {
                                        phi_11743_ = (_e3634.x > 1f);
                                    }
                                    let _e3640 = phi_11743_;
                                    phi_11750_ = _e3640;
                                    if !(_e3640) {
                                        phi_11750_ = (_e3634.y < 0f);
                                    }
                                    let _e3645 = phi_11750_;
                                    phi_11757_ = _e3645;
                                    if !(_e3645) {
                                        phi_11757_ = (_e3634.y > 1f);
                                    }
                                    let _e3650 = phi_11757_;
                                    phi_11764_ = _e3650;
                                    if !(_e3650) {
                                        phi_11764_ = (_e3634.z > 1f);
                                    }
                                    let _e3655 = phi_11764_;
                                    if _e3655 {
                                        phi_26019_ = 1f;
                                        break;
                                    }
                                    let _e3658 = _e3600.xy;
                                    let _e3660 = global.member_23;
                                    let _e3661 = _e3660.zw;
                                    let _e3664 = global.member_25[3u];
                                    let _e3666 = (_e3658 + (_e3634.xy * _e3661));
                                    let _e3668 = global.member_22;
                                    let _e3669 = _e3668.xy;
                                    let _e3670 = (_e3669 * 0.5f);
                                    let _e3671 = (_e3658 + _e3670);
                                    let _e3673 = ((_e3658 + _e3661) - _e3670);
                                    let _e3678 = vec4<f32>(_e3671.x, _e3671.y, _e3673.x, _e3673.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3682 = global.member_25[2u];
                                            let _e3683 = i32(_e3682);
                                            if (_e3683 > 0i) {
                                                let _e3690 = (fract((52.982918f * fract(dot(_e3487, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_26018_ = vec2<f32>(cos(_e3690), sin(_e3690));
                                                phi_26016_ = 0f;
                                                phi_26015_ = 0f;
                                                phi_26014_ = 0i;
                                                loop {
                                                    let _e3697 = phi_26018_;
                                                    let _e3699 = phi_26016_;
                                                    let _e3701 = phi_26015_;
                                                    let _e3703 = phi_26014_;
                                                    local_51 = _e3701;
                                                    local_52 = _e3699;
                                                    if (_e3703 < _e3683) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3707 = ((f32(_e3703) + 0.5f) * (1f / f32(_e3683)));
                                                        let _e3711 = (1f - (0.5f * _e3707));
                                                        let _e3716 = clamp((_e3666 + ((_e3697 * sqrt(_e3707)) * (_e3669 * _e3664))), _e3678.xy, _e3678.zw);
                                                        let _e3721 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3716.x, _e3716.y, _e3634.z).xy, _e3634.z);
                                                        phi_26018_ = vec2<f32>(((_e3697.x * -0.7373688f) - (_e3697.y * 0.6754903f)), ((_e3697.x * 0.6754903f) + (_e3697.y * -0.7373688f)));
                                                        phi_26016_ = (_e3699 + _e3711);
                                                        phi_26015_ = (_e3701 + (_e3711 * _e3721));
                                                        phi_26014_ = (_e3703 + 1i);
                                                    }
                                                }
                                                let _e3736 = local_51;
                                                let _e3738 = local_52;
                                                phi_26017_ = (_e3736 / _e3738);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3743 = global.member_22[2u];
                                                    let _e3744 = i32(_e3743);
                                                    if (_e3744 <= 0i) {
                                                        let _e3748 = clamp(_e3666, _e3678.xy, _e3678.zw);
                                                        let _e3753 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3748.x, _e3748.y, _e3634.z).xy, _e3634.z);
                                                        phi_26013_ = _e3753;
                                                        break;
                                                    }
                                                    let _e3755 = ((_e3666 / _e3669) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3756 = floor(_e3755);
                                                    let _e3757 = (_e3755 - _e3756);
                                                    let _e3759 = (_e3744 == 1i);
                                                    if _e3759 {
                                                        let _e3760 = (_e3757 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e3760);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e3760);
                                                        let _e3766 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e3757) / _e3766) - vec2<f32>(1f, 1f));
                                                        let _e3770 = local_16[1i];
                                                        local_17[1i] = ((_e3757 / _e3770) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3774 = (_e3757 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e3774);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e3774);
                                                        let _e3782 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3757 * 2f)) / _e3782) - vec2<f32>(2f, 2f));
                                                        let _e3787 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e3757) / _e3787);
                                                        let _e3790 = local_16[2i];
                                                        local_17[2i] = ((_e3757 / _e3790) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3795 = select(3i, 2i, _e3759);
                                                    phi_26006_ = 0f;
                                                    phi_26003_ = 0i;
                                                    loop {
                                                        let _e3797 = phi_26006_;
                                                        let _e3799 = phi_26003_;
                                                        local_53 = _e3797;
                                                        if (_e3799 < _e3795) {
                                                            phi_26012_ = _e3797;
                                                            phi_26009_ = 0i;
                                                            loop {
                                                                let _e3802 = phi_26012_;
                                                                let _e3804 = phi_26009_;
                                                                local_75 = _e3802;
                                                                if (_e3804 < _e3795) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3808 = local_17[_e3804][0u];
                                                                    let _e3811 = local_17[_e3799][1u];
                                                                    let _e3817 = clamp((_e3669 * ((_e3756 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3808, _e3811))), _e3678.xy, _e3678.zw);
                                                                    let _e3820 = local_16[_e3804][0u];
                                                                    let _e3823 = local_16[_e3799][1u];
                                                                    let _e3829 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3817.x, _e3817.y, _e3634.z).xy, _e3634.z);
                                                                    phi_26012_ = (_e3802 + ((_e3820 * _e3823) * _e3829));
                                                                    phi_26009_ = (_e3804 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e8951 = local_75;
                                                            phi_26006_ = _e8951;
                                                            phi_26003_ = (_e3799 + 1i);
                                                        }
                                                    }
                                                    let _e3835 = local_53;
                                                    phi_26013_ = (_e3835 * select(0.0069444445f, 0.0625f, _e3759));
                                                    break;
                                                }
                                            }
                                            let _e3838 = phi_26013_;
                                            phi_26017_ = _e3838;
                                            break;
                                        }
                                    }
                                    let _e3840 = phi_26017_;
                                    phi_26019_ = _e3840;
                                    break;
                                }
                                let _e3841 = (_e3556 - _e3596);
                                let _e3844 = global.member_21[3u];
                                if (_e3841 >= u32(_e3844)) {
                                    phi_26019_ = 1f;
                                    break;
                                }
                                let _e3849 = global.member_27[_e3841];
                                let _e3852 = global.member_28[_e3841];
                                let _e3854 = _e3849.xyz;
                                let _e3857 = (_e3849.w * length((_e1285 - _e3854)));
                                let _e3860 = global.member_25[0u];
                                let _e3866 = global.member_25[1u];
                                let _e3870 = (((_e1285 + (_e1292 * (_e3857 * _e3860))) + (_e3570 * (_e3857 * _e3866))) - _e3854);
                                let _e3871 = abs(_e3870);
                                let _e3874 = (_e3871.x >= _e3871.y);
                                phi_11836_ = _e3874;
                                if _e3874 {
                                    phi_11836_ = (_e3871.x >= _e3871.z);
                                }
                                let _e3878 = phi_11836_;
                                if _e3878 {
                                    phi_25985_ = select(1i, 0i, (_e3870.x > 0f));
                                    phi_25983_ = _e3871.x;
                                } else {
                                    let _e3883 = (_e3871.y >= _e3871.z);
                                    if _e3883 {
                                        phi_25986_ = select(3i, 2i, (_e3870.y > 0f));
                                    } else {
                                        phi_25986_ = select(5i, 4i, (_e3870.z > 0f));
                                    }
                                    let _e3891 = phi_25986_;
                                    phi_25985_ = _e3891;
                                    phi_25983_ = select(_e3871.z, _e3871.y, _e3883);
                                }
                                let _e3894 = phi_25985_;
                                let _e3896 = phi_25983_;
                                if (_e3896 <= 0f) {
                                    phi_26019_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3899 = local_18[_e3894];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3902 = local_19[_e3894];
                                let _e3907 = global.member_24[2u];
                                let _e3910 = (vec2<f32>(dot(_e3870, _e3899), dot(_e3870, _e3902)) / vec2((_e3896 * _e3907)));
                                let _e3914 = (_e3852.z + (_e3852.w / _e3896));
                                if (_e3914 > 1f) {
                                    phi_26019_ = 1f;
                                    break;
                                }
                                let _e3929 = global.member_24;
                                let _e3930 = _e3929.xy;
                                let _e3932 = (_e3852.xy + (vec2<f32>(f32((_e3894 - (i32(floor((f32(_e3894) / f32(3i)))) * 3i))), f32((_e3894 / 3i))) * _e3930));
                                let _e3942 = global.member_25[3u];
                                let _e3944 = (_e3932 + (vec2<f32>((0.5f + (0.5f * _e3910.x)), (0.5f - (0.5f * _e3910.y))) * _e3930));
                                let _e3946 = global.member_22;
                                let _e3947 = _e3946.xy;
                                let _e3948 = (_e3947 * 0.5f);
                                let _e3949 = (_e3932 + _e3948);
                                let _e3951 = ((_e3932 + _e3930) - _e3948);
                                let _e3956 = vec4<f32>(_e3949.x, _e3949.y, _e3951.x, _e3951.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3960 = global.member_25[2u];
                                        let _e3961 = i32(_e3960);
                                        if (_e3961 > 0i) {
                                            let _e3968 = (fract((52.982918f * fract(dot(_e3487, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26002_ = vec2<f32>(cos(_e3968), sin(_e3968));
                                            phi_26000_ = 0f;
                                            phi_25999_ = 0f;
                                            phi_25998_ = 0i;
                                            loop {
                                                let _e3975 = phi_26002_;
                                                let _e3977 = phi_26000_;
                                                let _e3979 = phi_25999_;
                                                let _e3981 = phi_25998_;
                                                local_54 = _e3979;
                                                local_55 = _e3977;
                                                if (_e3981 < _e3961) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3985 = ((f32(_e3981) + 0.5f) * (1f / f32(_e3961)));
                                                    let _e3989 = (1f - (0.5f * _e3985));
                                                    let _e3994 = clamp((_e3944 + ((_e3975 * sqrt(_e3985)) * (_e3947 * _e3942))), _e3956.xy, _e3956.zw);
                                                    let _e3999 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3994.x, _e3994.y, _e3914).xy, _e3914);
                                                    phi_26002_ = vec2<f32>(((_e3975.x * -0.7373688f) - (_e3975.y * 0.6754903f)), ((_e3975.x * 0.6754903f) + (_e3975.y * -0.7373688f)));
                                                    phi_26000_ = (_e3977 + _e3989);
                                                    phi_25999_ = (_e3979 + (_e3989 * _e3999));
                                                    phi_25998_ = (_e3981 + 1i);
                                                }
                                            }
                                            let _e4014 = local_54;
                                            let _e4016 = local_55;
                                            phi_26001_ = (_e4014 / _e4016);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4021 = global.member_22[2u];
                                                let _e4022 = i32(_e4021);
                                                if (_e4022 <= 0i) {
                                                    let _e4026 = clamp(_e3944, _e3956.xy, _e3956.zw);
                                                    let _e4031 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4026.x, _e4026.y, _e3914).xy, _e3914);
                                                    phi_25997_ = _e4031;
                                                    break;
                                                }
                                                let _e4033 = ((_e3944 / _e3947) + vec2<f32>(0.5f, 0.5f));
                                                let _e4034 = floor(_e4033);
                                                let _e4035 = (_e4033 - _e4034);
                                                let _e4037 = (_e4022 == 1i);
                                                if _e4037 {
                                                    let _e4038 = (_e4035 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4038);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4038);
                                                    let _e4044 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4035) / _e4044) - vec2<f32>(1f, 1f));
                                                    let _e4048 = local_14[1i];
                                                    local_15[1i] = ((_e4035 / _e4048) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4052 = (_e4035 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4052);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4052);
                                                    let _e4060 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4035 * 2f)) / _e4060) - vec2<f32>(2f, 2f));
                                                    let _e4065 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4035) / _e4065);
                                                    let _e4068 = local_14[2i];
                                                    local_15[2i] = ((_e4035 / _e4068) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4073 = select(3i, 2i, _e4037);
                                                phi_25990_ = 0f;
                                                phi_25987_ = 0i;
                                                loop {
                                                    let _e4075 = phi_25990_;
                                                    let _e4077 = phi_25987_;
                                                    local_56 = _e4075;
                                                    if (_e4077 < _e4073) {
                                                        phi_25996_ = _e4075;
                                                        phi_25993_ = 0i;
                                                        loop {
                                                            let _e4080 = phi_25996_;
                                                            let _e4082 = phi_25993_;
                                                            local_76 = _e4080;
                                                            if (_e4082 < _e4073) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4086 = local_15[_e4082][0u];
                                                                let _e4089 = local_15[_e4077][1u];
                                                                let _e4095 = clamp((_e3947 * ((_e4034 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4086, _e4089))), _e3956.xy, _e3956.zw);
                                                                let _e4098 = local_14[_e4082][0u];
                                                                let _e4101 = local_14[_e4077][1u];
                                                                let _e4107 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4095.x, _e4095.y, _e3914).xy, _e3914);
                                                                phi_25996_ = (_e4080 + ((_e4098 * _e4101) * _e4107));
                                                                phi_25993_ = (_e4082 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8970 = local_76;
                                                        phi_25990_ = _e8970;
                                                        phi_25987_ = (_e4077 + 1i);
                                                    }
                                                }
                                                let _e4113 = local_56;
                                                phi_25997_ = (_e4113 * select(0.0069444445f, 0.0625f, _e4037));
                                                break;
                                            }
                                        }
                                        let _e4116 = phi_25997_;
                                        phi_26001_ = _e4116;
                                        break;
                                    }
                                }
                                let _e4118 = phi_26001_;
                                phi_26019_ = _e4118;
                                break;
                            }
                        }
                        let _e4120 = phi_26019_;
                        phi_26082_ = (_e3591 * _e4120);
                    }
                    let _e4123 = phi_26082_;
                    let _e4124 = dot(_e1277, _e3570);
                    local_74 = (_e3538 + (((_e1927 * max(_e4124, 0f)) * _e4123) + (_e4123 * ((pow(max(dot(_e1277, normalize((_e3570 + _e1287))), 0f), _e2030) * _e2034) * step(0f, _e4124)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8937 = local_74;
                    phi_25675_ = _e8937;
                    phi_25671_ = (_e3540 + bitcast<u32>(1i));
                }
            }
            let _e8981 = local_77;
            phi_25673_ = _e8981;
        }
        let _e4142 = phi_25673_;
        phi_25672_ = _e4142;
    } else {
        if _e303 {
            phi_24759_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e453.x > 0f) {
                let _e4147 = textureSampleGrad(global_30, global_6, _e451, _e449.xy, _e449.zw);
                phi_24759_ = (_e4147 * _e453.x);
            }
            let _e4150 = phi_24759_;
            phi_24773_ = _e4150;
            if (_e453.y > 0f) {
                let _e4155 = textureSampleGrad(global_30, global_6, _e447, _e445.xy, _e445.zw);
                phi_24773_ = (_e4150 + (_e4155 * _e453.y));
            }
            let _e4159 = phi_24773_;
            phi_24774_ = _e4159;
            if (_e453.z > 0f) {
                let _e4164 = textureSampleGrad(global_30, global_6, _e443, _e441.xy, _e441.zw);
                phi_24774_ = (_e4159 + (_e4164 * _e453.z));
            }
            let _e4168 = phi_24774_;
            phi_24775_ = _e4168;
        } else {
            let _e4169 = textureSample(global_30, global_6, _e299);
            phi_24775_ = _e4169;
        }
        let _e4171 = phi_24775_;
        let _e4174 = global_9.member_4[0u];
        let _e4178 = global_31[1u];
        let _e4180 = clamp(((_e4174 * _e4171.z) * _e4178), 0f, 1f);
        let _e4183 = global_9.member_4[1u];
        let _e4187 = global_31[0u];
        let _e4189 = clamp(((_e4183 * _e4171.y) * _e4187), 0.045f, 1f);
        phi_24924_ = _e4180;
        phi_24906_ = _e4189;
        if (_e903 > 0f) {
            phi_24924_ = mix(_e4180, _e901.y, _e903);
            phi_24906_ = mix(_e4189, max(_e901.x, 0.045f), _e903);
        }
        let _e4197 = phi_24924_;
        let _e4199 = phi_24906_;
        let _e4200 = (_e4199 * _e4199);
        let _e4202 = (_e1927 * (1f - _e4197));
        let _e4204 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1927, vec3(_e4197));
        let _e4205 = (_e1268 > 0f);
        phi_24971_ = _e1277;
        if _e4205 {
            let _e4206 = dpdx(_e1285);
            let _e4207 = dpdy(_e1285);
            let _e4208 = cross(_e4206, _e4207);
            phi_24972_ = _e1277;
            if (dot(_e4208, _e4208) > 0.00000000000000000001f) {
                phi_24972_ = normalize(((normalize(_e4208) * select(1f, -1f, (dot(_e4208, _e1287) < 0f))) + (_e1277 - _e907)));
            }
            let _e4220 = phi_24972_;
            phi_24971_ = _e4220;
        }
        let _e4222 = phi_24971_;
        let _e4224 = max(dot(_e4222, _e1287), 0.0001f);
        let _e4227 = dot(_e4222, _e1281);
        let _e4228 = clamp(_e4227, 0f, 1f);
        let _e4230 = clamp(dot(_e4222, _e1289), 0f, 1f);
        let _e4232 = clamp(dot(_e1287, _e1289), 0f, 1f);
        phi_24976_ = _e4224;
        phi_24975_ = _e4232;
        if _e4205 {
            phi_24976_ = max(_e4224, 0.5f);
            phi_24975_ = max(_e4232, 0.5f);
        }
        let _e4236 = phi_24976_;
        let _e4238 = phi_24975_;
        let _e4241 = (vec3<f32>(1f, 1f, 1f) - _e4204);
        let _e4243 = (_e4204 + (_e4241 * pow((1f - _e4238), 5f)));
        let _e4244 = (_e4200 * _e4200);
        let _e4246 = (_e4244 - 1f);
        let _e4248 = (((_e4230 * _e4230) * _e4246) + 1f);
        let _e4253 = (1f - _e4244);
        let _e4256 = sqrt((((_e4236 * _e4236) * _e4253) + _e4244));
        let _e4275 = ((((((vec3<f32>(1f, 1f, 1f) - _e4243) * _e4202) * clamp(dot(_e1277, _e1281), 0f, 1f)) + (((_e4243 * ((_e4244 / ((3.1415927f * _e4248) * _e4248)) * (0.5f / max(((_e4228 * _e4256) + (_e4236 * sqrt((((_e4228 * _e4228) * _e4253) + _e4244)))), 0.00001f)))) * 3.1415927f) * _e4228)) * _e1934) * _e1925);
        phi_25103_ = _e4275;
        if _e4205 {
            phi_25103_ = (_e4275 + (((((_e4202 * _e1934) * _e1925) * _e1268) * clamp(-(_e4227), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1287), _e1281), 0f, 1f), 3f)))));
        }
        let _e4291 = phi_25103_;
        let _e4294 = global.member_29[0u];
        let _e4295 = (_e4294 > 0.5f);
        if _e4295 {
            let _e4300 = textureSample(global_7, global_8, (((vec2<f32>(_e4236, _e4199) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e4303 = global.member_29;
            let _e4310 = ((_e4303.z * _e1277.x) - (_e4303.w * _e1277.z));
            let _e4314 = ((_e4303.w * _e1277.x) + (_e4303.z * _e1277.z));
            let _e4318 = (1.092548f * _e4310);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1277.y), (0.488603f * _e4314), (0.488603f * _e4310), (_e4318 * _e1277.y), ((1.092548f * _e1277.y) * _e4314), (0.315392f * (((3f * _e4314) * _e4314) - 1f)), (_e4318 * _e4314), (0.546274f * ((_e4310 * _e4310) - (_e1277.y * _e1277.y))));
            phi_25007_ = vec3<f32>(0f, 0f, 0f);
            phi_25006_ = 0i;
            loop {
                let _e4333 = phi_25007_;
                let _e4335 = phi_25006_;
                local_57 = _e4333;
                if (_e4335 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4339 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e4335, 0i)), 0i);
                    let _e4342 = local_13[_e4335];
                    phi_25007_ = (_e4333 + (_e4339.xyz * _e4342));
                    phi_25006_ = (_e4335 + 1i);
                }
            }
            let _e4347 = local_57;
            let _e4351 = global.member_29[1u];
            let _e4354 = reflect(-(_e1287), _e4222);
            let _e4371 = vec2<f32>(((atan2(((_e4303.z * _e4354.x) - (_e4303.w * _e4354.z)), -(((_e4303.w * _e4354.x) + (_e4303.z * _e4354.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4354.y, -1f, 1f)) * 0.31830987f));
            let _e4372 = (_e4199 * 5f);
            let _e4374 = min(i32(_e4372), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4376 = local_11[_e4374];
            let _e4380 = ((_e4371 * vec2<f32>(_e4376.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4381 = floor(_e4380);
            let _e4382 = (_e4380 - _e4381);
            let _e4384 = i32(_e4381.x);
            let _e4386 = i32(_e4381.y);
            phi_25010_ = _e4384;
            if (_e4384 < 0i) {
                phi_25010_ = (_e4384 + _e4376.z);
            }
            let _e4391 = phi_25010_;
            phi_25011_ = _e4391;
            if (_e4391 >= _e4376.z) {
                phi_25011_ = (_e4391 - _e4376.z);
            }
            let _e4396 = phi_25011_;
            let _e4397 = (_e4396 + 1i);
            let _e4399 = select(_e4397, 0i, (_e4397 == _e4376.z));
            let _e4403 = min((_e4386 + 1i), (_e4376.w - 1i));
            let _e4404 = max(_e4386, 0i);
            let _e4405 = _e4376.xy;
            let _e4408 = textureLoad(global_5, (_e4405 + vec2<i32>(_e4396, _e4404)), 0i);
            let _e4412 = textureLoad(global_5, (_e4405 + vec2<i32>(_e4399, _e4404)), 0i);
            let _e4416 = textureLoad(global_5, (_e4405 + vec2<i32>(_e4396, _e4403)), 0i);
            let _e4420 = textureLoad(global_5, (_e4405 + vec2<i32>(_e4399, _e4403)), 0i);
            let _e4423 = vec3(_e4382.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4431 = local_12[(_e4374 + 1i)];
            let _e4435 = ((_e4371 * vec2<f32>(_e4431.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4436 = floor(_e4435);
            let _e4437 = (_e4435 - _e4436);
            let _e4439 = i32(_e4436.x);
            let _e4441 = i32(_e4436.y);
            phi_25017_ = _e4439;
            if (_e4439 < 0i) {
                phi_25017_ = (_e4439 + _e4431.z);
            }
            let _e4446 = phi_25017_;
            phi_25018_ = _e4446;
            if (_e4446 >= _e4431.z) {
                phi_25018_ = (_e4446 - _e4431.z);
            }
            let _e4451 = phi_25018_;
            let _e4452 = (_e4451 + 1i);
            let _e4454 = select(_e4452, 0i, (_e4452 == _e4431.z));
            let _e4458 = min((_e4441 + 1i), (_e4431.w - 1i));
            let _e4459 = max(_e4441, 0i);
            let _e4460 = _e4431.xy;
            let _e4463 = textureLoad(global_5, (_e4460 + vec2<i32>(_e4451, _e4459)), 0i);
            let _e4467 = textureLoad(global_5, (_e4460 + vec2<i32>(_e4454, _e4459)), 0i);
            let _e4471 = textureLoad(global_5, (_e4460 + vec2<i32>(_e4451, _e4458)), 0i);
            let _e4475 = textureLoad(global_5, (_e4460 + vec2<i32>(_e4454, _e4458)), 0i);
            let _e4478 = vec3(_e4437.x);
            phi_25061_ = (max(_e4347, vec3<f32>(0f, 0f, 0f)) * _e4351);
            phi_25049_ = _e4300.xy;
            phi_25025_ = (mix(mix(mix(_e4408.xyz, _e4412.xyz, _e4423), mix(_e4416.xyz, _e4420.xyz, _e4423), vec3(_e4382.y)), mix(mix(_e4463.xyz, _e4467.xyz, _e4478), mix(_e4471.xyz, _e4475.xyz, _e4478), vec3(_e4437.y)), vec3((_e4372 - f32(_e4374)))) * _e4351);
        } else {
            let _e4490 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e4199) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4503 = global.member_9;
            let _e4504 = _e4503.xyz;
            let _e4506 = global.member_8;
            let _e4507 = _e4506.xyz;
            let _e4515 = global.member_8[3u];
            let _e4516 = (mix(_e4504, _e4507, vec3(((_e1277.y * 0.5f) + 0.5f))) * _e4515);
            phi_25061_ = _e4516;
            phi_25049_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4490.x * _e4490.x), exp2((-9.28f * _e4236))) * _e4490.x) + _e4490.y)) + _e4490.zw);
            phi_25025_ = mix((mix(_e4504, _e4507, vec3(((reflect(-(_e1287), _e4222).y * 0.5f) + 0.5f))) * _e4515), _e4516, vec3(_e4199));
        }
        let _e4528 = phi_25061_;
        let _e4530 = phi_25049_;
        let _e4532 = phi_25025_;
        phi_5132_ = _e1935;
        if _e1935 {
            let _e4535 = global.member_33[2u];
            phi_5132_ = (_e4535 > 0.5f);
        }
        let _e4538 = phi_5132_;
        phi_25070_ = _e4532;
        if _e4538 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4541 = global.member_31;
                    let _e4542 = _e4541.xyz;
                    let _e4545 = global.member_33[0u];
                    let _e4550 = global.member_31[3u];
                    let _e4559 = global.member_32[1u];
                    let _e4565 = global.member_32[0u];
                    let _e4568 = (((_e4565 * (1f - smoothstep((_e4545 * 0.5f), _e4545, abs((dot(_e4542, _e1285) - _e4550))))) * smoothstep(0.5f, 0.9f, dot(_e1292, _e4542))) * (1f - smoothstep((_e4559 * 0.5f), _e4559, _e4199)));
                    if (_e4568 <= 0f) {
                        phi_25046_ = _e4532;
                        break;
                    }
                    let _e4575 = global.member_32[3u];
                    let _e4577 = (_e1285 + ((_e1277 - (_e4542 * dot(_e1277, _e4542))) * _e4575));
                    let _e4579 = global.member_30;
                    let _e4584 = (_e4579 * vec4<f32>(_e4577.x, _e4577.y, _e4577.z, 1f));
                    let _e4596 = global.member_32[2u];
                    phi_25045_ = 0f;
                    phi_25044_ = vec3<f32>(0f, 0f, 0f);
                    phi_25043_ = 0i;
                    loop {
                        let _e4599 = phi_25045_;
                        let _e4601 = phi_25044_;
                        let _e4603 = phi_25043_;
                        local_58 = _e4601;
                        local_59 = _e4599;
                        if (_e4603 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4605 = f32(_e4603);
                            let _e4610 = (_e4605 * 2.3999631f);
                            let _e4614 = global.member_33[1u];
                            let _e4619 = ((((vec2<f32>(_e4584.x, -(_e4584.y)) / vec2(_e4584.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4610) * _e4614), sin(_e4610)) * (sqrt(((_e4605 + 0.5f) * 0.083333336f)) * (_e4596 * _e4199))));
                            let _e4621 = min(_e4619, (vec2<f32>(1f, 1f) - _e4619));
                            let _e4625 = smoothstep(0f, 0.04f, min(_e4621.x, _e4621.y));
                            let _e4627 = textureSampleLevel(global_23, global_6, clamp(_e4619, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4628 = _e4627.xyz;
                            phi_25045_ = (_e4599 + (_e4627.w * _e4625));
                            phi_25044_ = (_e4601 + ((_e4628 / (vec3<f32>(1f, 1f, 1f) - min(_e4628, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4625));
                            phi_25043_ = (_e4603 + 1i);
                        }
                    }
                    let _e4639 = local_58;
                    let _e4642 = local_59;
                    phi_25046_ = mix(_e4532, ((_e4639 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4532 * (1f - (_e4642 * 0.083333336f)))), vec3(_e4568));
                    break;
                }
            }
            let _e4650 = phi_25046_;
            phi_25070_ = _e4650;
        }
        let _e4652 = phi_25070_;
        let _e4657 = ((_e4204 * _e4530.x) + vec3(_e4530.y));
        let _e4659 = ((vec3<f32>(1f, 1f, 1f) - _e4657) * _e4202);
        let _e4664 = (_e4291 + (((_e4659 * _e4528) + (_e4657 * _e4652)) * _e2021));
        let _e4667 = global.member_34[0u];
        let _e4670 = global.member_34[1u];
        phi_25598_ = _e4664;
        if ((_e4667 + _e4670) > 0.5f) {
            if (_e4670 > 0.5f) {
                phi_25110_ = _e4528;
                phi_25109_ = 0i;
                loop {
                    let _e4677 = phi_25110_;
                    let _e4679 = phi_25109_;
                    local_78 = _e4677;
                    if (_e4679 < i32(_e4670)) {
                        let _e4682 = (8i * (i32(_e4667) + _e4679));
                        let _e4686 = global_4.member[(_e4682 + 3i)];
                        let _e4687 = bitcast<vec4<f32>>(_e4686);
                        let _e4690 = global_4.member[_e4682];
                        let _e4691 = bitcast<vec4<f32>>(_e4690);
                        let _e4695 = global_4.member[(_e4682 + 1i)];
                        let _e4696 = bitcast<vec4<f32>>(_e4695);
                        let _e4700 = global_4.member[(_e4682 + 2i)];
                        let _e4701 = bitcast<vec4<f32>>(_e4700);
                        let _e4702 = _e4691.xyz;
                        let _e4706 = _e4696.xyz;
                        let _e4710 = _e4701.xyz;
                        let _e4714 = vec3<f32>((dot(_e4702, _e1285) + _e4691.w), (dot(_e4706, _e1285) + _e4696.w), (dot(_e4710, _e1285) + _e4701.w));
                        let _e4715 = _e4687.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4719 = (_e4715 - abs(_e4714));
                                let _e4724 = min(_e4719.x, min(_e4719.y, _e4719.z));
                                if (_e4724 <= 0f) {
                                    phi_25640_ = 0f;
                                    break;
                                }
                                if (_e4687.w <= 0f) {
                                    phi_25640_ = 1f;
                                    break;
                                }
                                let _e4728 = min((_e4724 / _e4687.w), 1f);
                                phi_25640_ = ((_e4728 * _e4728) * (3f - (2f * _e4728)));
                                break;
                            }
                        }
                        let _e4734 = phi_25640_;
                        if (_e4734 <= 0f) {
                            phi_26132_ = _e4677;
                            continue;
                        }
                        let _e4739 = global_4.member[(_e4682 + 4i)];
                        let _e4741 = bitcast<vec4<f32>>(_e4739).xyz;
                        let _e4745 = global_4.member[(_e4682 + 5i)];
                        let _e4746 = bitcast<vec4<f32>>(_e4745);
                        let _e4751 = global_4.member[(_e4682 + 6i)][0u];
                        let _e4752 = bitcast<i32>(_e4751);
                        let _e4753 = dot(_e4702, _e1277);
                        let _e4754 = dot(_e4706, _e1277);
                        let _e4755 = dot(_e4710, _e1277);
                        let _e4756 = vec3<f32>(_e4753, _e4754, _e4755);
                        let _e4762 = ((_e1285 + (_e1277 * _e4746.x)) + (_e1287 * _e4746.y));
                        let _e4777 = clamp(((((vec3<f32>((dot(_e4702, _e4762) + _e4691.w), (dot(_e4706, _e4762) + _e4696.w), (dot(_e4710, _e4762) + _e4701.w)) + _e4715) / max((_e4715 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4741) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4741 - vec3<f32>(1f, 1f, 1f)));
                        let _e4778 = vec3<i32>(_e4741);
                        let _e4782 = min(vec3<i32>(_e4777), max((_e4778 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4784 = (_e4777 - vec3<f32>(_e4782));
                        let _e4785 = (0.488603f * _e4754);
                        let _e4786 = (0.488603f * _e4755);
                        let _e4787 = (0.488603f * _e4753);
                        let _e4788 = (1.092548f * _e4753);
                        let _e4789 = (_e4788 * _e4754);
                        let _e4791 = ((1.092548f * _e4754) * _e4755);
                        let _e4795 = (0.315392f * (((3f * _e4755) * _e4755) - 1f));
                        let _e4796 = (_e4788 * _e4755);
                        let _e4800 = (0.546274f * ((_e4753 * _e4753) - (_e4754 * _e4754)));
                        let _e4801 = (_e4778 - vec3<i32>(1i, 1i, 1i));
                        let _e4802 = min(_e4782, _e4801);
                        let _e4813 = (_e4752 + ((_e4802.x + (_e4778.x * (_e4802.y + (_e4778.y * _e4802.z)))) * 4i));
                        let _e4814 = (vec3<f32>(1f, 1f, 1f) - _e4784);
                        let _e4821 = ((((((vec3<f32>(_e4802) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4741) * _e4715) * 2f) - _e4715) - _e4714);
                        let _e4827 = (dot((_e4821 * inverseSqrt(max(dot(_e4821, _e4821), 0.0000000001f))), _e4756) + 1f);
                        let _e4830 = (_e4814.x * _e4814.y);
                        let _e4837 = (_e4813 + 3i);
                        let _e4841 = global_4.member[_e4837][1u];
                        let _e4846 = (((_e4830 * _e4814.z) * ((0.25f * (_e4827 * _e4827)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4841).y > 0.5f)));
                        let _e4849 = global_4.member[_e4813];
                        let _e4853 = global_4.member[(_e4813 + 1i)];
                        let _e4857 = global_4.member[(_e4813 + 2i)];
                        let _e4860 = global_4.member[_e4837];
                        let _e4862 = unpack2x16float(_e4849.x);
                        let _e4864 = unpack2x16float(_e4849.y);
                        let _e4866 = unpack2x16float(_e4849.z);
                        let _e4868 = unpack2x16float(_e4849.w);
                        let _e4870 = unpack2x16float(_e4853.x);
                        let _e4872 = unpack2x16float(_e4853.y);
                        let _e4874 = unpack2x16float(_e4853.z);
                        let _e4876 = unpack2x16float(_e4853.w);
                        let _e4878 = unpack2x16float(_e4857.x);
                        let _e4880 = unpack2x16float(_e4857.y);
                        let _e4882 = unpack2x16float(_e4857.z);
                        let _e4884 = unpack2x16float(_e4857.w);
                        let _e4886 = unpack2x16float(_e4860.x);
                        let _e4942 = ((((((((((vec3<f32>(_e4862.x, _e4862.y, _e4864.x) * 0.282095f) + (vec3<f32>(_e4864.y, _e4866.x, _e4866.y) * _e4785)) + (vec3<f32>(_e4868.x, _e4868.y, _e4870.x) * _e4786)) + (vec3<f32>(_e4870.y, _e4872.x, _e4872.y) * _e4787)) + (vec3<f32>(_e4874.x, _e4874.y, _e4876.x) * _e4789)) + (vec3<f32>(_e4876.y, _e4878.x, _e4878.y) * _e4791)) + (vec3<f32>(_e4880.x, _e4880.y, _e4882.x) * _e4795)) + (vec3<f32>(_e4882.y, _e4884.x, _e4884.y) * _e4796)) + (vec3<f32>(_e4886.x, _e4886.y, unpack2x16float(_e4860.y).x) * _e4800)) * _e4846);
                        let _e4948 = min((_e4782 + vec3<i32>(1i, 0i, 0i)), _e4801);
                        let _e4957 = (_e4752 + ((_e4948.x + (_e4778.x * (_e4948.y + (_e4778.y * _e4948.z)))) * 4i));
                        let _e4964 = ((((((vec3<f32>(_e4948) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4741) * _e4715) * 2f) - _e4715) - _e4714);
                        let _e4970 = (dot((_e4964 * inverseSqrt(max(dot(_e4964, _e4964), 0.0000000001f))), _e4756) + 1f);
                        let _e4972 = (_e4784.x * _e4814.y);
                        let _e4978 = (_e4957 + 3i);
                        let _e4982 = global_4.member[_e4978][1u];
                        let _e4987 = (((_e4972 * _e4814.z) * ((0.25f * (_e4970 * _e4970)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4982).y > 0.5f)));
                        let _e4990 = global_4.member[_e4957];
                        let _e4994 = global_4.member[(_e4957 + 1i)];
                        let _e4998 = global_4.member[(_e4957 + 2i)];
                        let _e5001 = global_4.member[_e4978];
                        let _e5003 = unpack2x16float(_e4990.x);
                        let _e5005 = unpack2x16float(_e4990.y);
                        let _e5007 = unpack2x16float(_e4990.z);
                        let _e5009 = unpack2x16float(_e4990.w);
                        let _e5011 = unpack2x16float(_e4994.x);
                        let _e5013 = unpack2x16float(_e4994.y);
                        let _e5015 = unpack2x16float(_e4994.z);
                        let _e5017 = unpack2x16float(_e4994.w);
                        let _e5019 = unpack2x16float(_e4998.x);
                        let _e5021 = unpack2x16float(_e4998.y);
                        let _e5023 = unpack2x16float(_e4998.z);
                        let _e5025 = unpack2x16float(_e4998.w);
                        let _e5027 = unpack2x16float(_e5001.x);
                        let _e5083 = ((((((((((vec3<f32>(_e5003.x, _e5003.y, _e5005.x) * 0.282095f) + (vec3<f32>(_e5005.y, _e5007.x, _e5007.y) * _e4785)) + (vec3<f32>(_e5009.x, _e5009.y, _e5011.x) * _e4786)) + (vec3<f32>(_e5011.y, _e5013.x, _e5013.y) * _e4787)) + (vec3<f32>(_e5015.x, _e5015.y, _e5017.x) * _e4789)) + (vec3<f32>(_e5017.y, _e5019.x, _e5019.y) * _e4791)) + (vec3<f32>(_e5021.x, _e5021.y, _e5023.x) * _e4795)) + (vec3<f32>(_e5023.y, _e5025.x, _e5025.y) * _e4796)) + (vec3<f32>(_e5027.x, _e5027.y, unpack2x16float(_e5001.y).x) * _e4800)) * _e4987);
                        let _e5090 = min((_e4782 + vec3<i32>(0i, 1i, 0i)), _e4801);
                        let _e5099 = (_e4752 + ((_e5090.x + (_e4778.x * (_e5090.y + (_e4778.y * _e5090.z)))) * 4i));
                        let _e5106 = ((((((vec3<f32>(_e5090) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4741) * _e4715) * 2f) - _e4715) - _e4714);
                        let _e5112 = (dot((_e5106 * inverseSqrt(max(dot(_e5106, _e5106), 0.0000000001f))), _e4756) + 1f);
                        let _e5114 = (_e4814.x * _e4784.y);
                        let _e5120 = (_e5099 + 3i);
                        let _e5124 = global_4.member[_e5120][1u];
                        let _e5129 = (((_e5114 * _e4814.z) * ((0.25f * (_e5112 * _e5112)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5124).y > 0.5f)));
                        let _e5132 = global_4.member[_e5099];
                        let _e5136 = global_4.member[(_e5099 + 1i)];
                        let _e5140 = global_4.member[(_e5099 + 2i)];
                        let _e5143 = global_4.member[_e5120];
                        let _e5145 = unpack2x16float(_e5132.x);
                        let _e5147 = unpack2x16float(_e5132.y);
                        let _e5149 = unpack2x16float(_e5132.z);
                        let _e5151 = unpack2x16float(_e5132.w);
                        let _e5153 = unpack2x16float(_e5136.x);
                        let _e5155 = unpack2x16float(_e5136.y);
                        let _e5157 = unpack2x16float(_e5136.z);
                        let _e5159 = unpack2x16float(_e5136.w);
                        let _e5161 = unpack2x16float(_e5140.x);
                        let _e5163 = unpack2x16float(_e5140.y);
                        let _e5165 = unpack2x16float(_e5140.z);
                        let _e5167 = unpack2x16float(_e5140.w);
                        let _e5169 = unpack2x16float(_e5143.x);
                        let _e5225 = ((((((((((vec3<f32>(_e5145.x, _e5145.y, _e5147.x) * 0.282095f) + (vec3<f32>(_e5147.y, _e5149.x, _e5149.y) * _e4785)) + (vec3<f32>(_e5151.x, _e5151.y, _e5153.x) * _e4786)) + (vec3<f32>(_e5153.y, _e5155.x, _e5155.y) * _e4787)) + (vec3<f32>(_e5157.x, _e5157.y, _e5159.x) * _e4789)) + (vec3<f32>(_e5159.y, _e5161.x, _e5161.y) * _e4791)) + (vec3<f32>(_e5163.x, _e5163.y, _e5165.x) * _e4795)) + (vec3<f32>(_e5165.y, _e5167.x, _e5167.y) * _e4796)) + (vec3<f32>(_e5169.x, _e5169.y, unpack2x16float(_e5143.y).x) * _e4800)) * _e5129);
                        let _e5232 = min((_e4782 + vec3<i32>(1i, 1i, 0i)), _e4801);
                        let _e5241 = (_e4752 + ((_e5232.x + (_e4778.x * (_e5232.y + (_e4778.y * _e5232.z)))) * 4i));
                        let _e5248 = ((((((vec3<f32>(_e5232) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4741) * _e4715) * 2f) - _e4715) - _e4714);
                        let _e5254 = (dot((_e5248 * inverseSqrt(max(dot(_e5248, _e5248), 0.0000000001f))), _e4756) + 1f);
                        let _e5255 = (_e4784.x * _e4784.y);
                        let _e5261 = (_e5241 + 3i);
                        let _e5265 = global_4.member[_e5261][1u];
                        let _e5270 = (((_e5255 * _e4814.z) * ((0.25f * (_e5254 * _e5254)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5265).y > 0.5f)));
                        let _e5273 = global_4.member[_e5241];
                        let _e5277 = global_4.member[(_e5241 + 1i)];
                        let _e5281 = global_4.member[(_e5241 + 2i)];
                        let _e5284 = global_4.member[_e5261];
                        let _e5286 = unpack2x16float(_e5273.x);
                        let _e5288 = unpack2x16float(_e5273.y);
                        let _e5290 = unpack2x16float(_e5273.z);
                        let _e5292 = unpack2x16float(_e5273.w);
                        let _e5294 = unpack2x16float(_e5277.x);
                        let _e5296 = unpack2x16float(_e5277.y);
                        let _e5298 = unpack2x16float(_e5277.z);
                        let _e5300 = unpack2x16float(_e5277.w);
                        let _e5302 = unpack2x16float(_e5281.x);
                        let _e5304 = unpack2x16float(_e5281.y);
                        let _e5306 = unpack2x16float(_e5281.z);
                        let _e5308 = unpack2x16float(_e5281.w);
                        let _e5310 = unpack2x16float(_e5284.x);
                        let _e5366 = ((((((((((vec3<f32>(_e5286.x, _e5286.y, _e5288.x) * 0.282095f) + (vec3<f32>(_e5288.y, _e5290.x, _e5290.y) * _e4785)) + (vec3<f32>(_e5292.x, _e5292.y, _e5294.x) * _e4786)) + (vec3<f32>(_e5294.y, _e5296.x, _e5296.y) * _e4787)) + (vec3<f32>(_e5298.x, _e5298.y, _e5300.x) * _e4789)) + (vec3<f32>(_e5300.y, _e5302.x, _e5302.y) * _e4791)) + (vec3<f32>(_e5304.x, _e5304.y, _e5306.x) * _e4795)) + (vec3<f32>(_e5306.y, _e5308.x, _e5308.y) * _e4796)) + (vec3<f32>(_e5310.x, _e5310.y, unpack2x16float(_e5284.y).x) * _e4800)) * _e5270);
                        let _e5373 = min((_e4782 + vec3<i32>(0i, 0i, 1i)), _e4801);
                        let _e5382 = (_e4752 + ((_e5373.x + (_e4778.x * (_e5373.y + (_e4778.y * _e5373.z)))) * 4i));
                        let _e5389 = ((((((vec3<f32>(_e5373) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4741) * _e4715) * 2f) - _e4715) - _e4714);
                        let _e5395 = (dot((_e5389 * inverseSqrt(max(dot(_e5389, _e5389), 0.0000000001f))), _e4756) + 1f);
                        let _e5402 = (_e5382 + 3i);
                        let _e5406 = global_4.member[_e5402][1u];
                        let _e5411 = (((_e4830 * _e4784.z) * ((0.25f * (_e5395 * _e5395)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5406).y > 0.5f)));
                        let _e5414 = global_4.member[_e5382];
                        let _e5418 = global_4.member[(_e5382 + 1i)];
                        let _e5422 = global_4.member[(_e5382 + 2i)];
                        let _e5425 = global_4.member[_e5402];
                        let _e5427 = unpack2x16float(_e5414.x);
                        let _e5429 = unpack2x16float(_e5414.y);
                        let _e5431 = unpack2x16float(_e5414.z);
                        let _e5433 = unpack2x16float(_e5414.w);
                        let _e5435 = unpack2x16float(_e5418.x);
                        let _e5437 = unpack2x16float(_e5418.y);
                        let _e5439 = unpack2x16float(_e5418.z);
                        let _e5441 = unpack2x16float(_e5418.w);
                        let _e5443 = unpack2x16float(_e5422.x);
                        let _e5445 = unpack2x16float(_e5422.y);
                        let _e5447 = unpack2x16float(_e5422.z);
                        let _e5449 = unpack2x16float(_e5422.w);
                        let _e5451 = unpack2x16float(_e5425.x);
                        let _e5507 = ((((((((((vec3<f32>(_e5427.x, _e5427.y, _e5429.x) * 0.282095f) + (vec3<f32>(_e5429.y, _e5431.x, _e5431.y) * _e4785)) + (vec3<f32>(_e5433.x, _e5433.y, _e5435.x) * _e4786)) + (vec3<f32>(_e5435.y, _e5437.x, _e5437.y) * _e4787)) + (vec3<f32>(_e5439.x, _e5439.y, _e5441.x) * _e4789)) + (vec3<f32>(_e5441.y, _e5443.x, _e5443.y) * _e4791)) + (vec3<f32>(_e5445.x, _e5445.y, _e5447.x) * _e4795)) + (vec3<f32>(_e5447.y, _e5449.x, _e5449.y) * _e4796)) + (vec3<f32>(_e5451.x, _e5451.y, unpack2x16float(_e5425.y).x) * _e4800)) * _e5411);
                        let _e5514 = min((_e4782 + vec3<i32>(1i, 0i, 1i)), _e4801);
                        let _e5523 = (_e4752 + ((_e5514.x + (_e4778.x * (_e5514.y + (_e4778.y * _e5514.z)))) * 4i));
                        let _e5530 = ((((((vec3<f32>(_e5514) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4741) * _e4715) * 2f) - _e4715) - _e4714);
                        let _e5536 = (dot((_e5530 * inverseSqrt(max(dot(_e5530, _e5530), 0.0000000001f))), _e4756) + 1f);
                        let _e5542 = (_e5523 + 3i);
                        let _e5546 = global_4.member[_e5542][1u];
                        let _e5551 = (((_e4972 * _e4784.z) * ((0.25f * (_e5536 * _e5536)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5546).y > 0.5f)));
                        let _e5554 = global_4.member[_e5523];
                        let _e5558 = global_4.member[(_e5523 + 1i)];
                        let _e5562 = global_4.member[(_e5523 + 2i)];
                        let _e5565 = global_4.member[_e5542];
                        let _e5567 = unpack2x16float(_e5554.x);
                        let _e5569 = unpack2x16float(_e5554.y);
                        let _e5571 = unpack2x16float(_e5554.z);
                        let _e5573 = unpack2x16float(_e5554.w);
                        let _e5575 = unpack2x16float(_e5558.x);
                        let _e5577 = unpack2x16float(_e5558.y);
                        let _e5579 = unpack2x16float(_e5558.z);
                        let _e5581 = unpack2x16float(_e5558.w);
                        let _e5583 = unpack2x16float(_e5562.x);
                        let _e5585 = unpack2x16float(_e5562.y);
                        let _e5587 = unpack2x16float(_e5562.z);
                        let _e5589 = unpack2x16float(_e5562.w);
                        let _e5591 = unpack2x16float(_e5565.x);
                        let _e5647 = ((((((((((vec3<f32>(_e5567.x, _e5567.y, _e5569.x) * 0.282095f) + (vec3<f32>(_e5569.y, _e5571.x, _e5571.y) * _e4785)) + (vec3<f32>(_e5573.x, _e5573.y, _e5575.x) * _e4786)) + (vec3<f32>(_e5575.y, _e5577.x, _e5577.y) * _e4787)) + (vec3<f32>(_e5579.x, _e5579.y, _e5581.x) * _e4789)) + (vec3<f32>(_e5581.y, _e5583.x, _e5583.y) * _e4791)) + (vec3<f32>(_e5585.x, _e5585.y, _e5587.x) * _e4795)) + (vec3<f32>(_e5587.y, _e5589.x, _e5589.y) * _e4796)) + (vec3<f32>(_e5591.x, _e5591.y, unpack2x16float(_e5565.y).x) * _e4800)) * _e5551);
                        let _e5654 = min((_e4782 + vec3<i32>(0i, 1i, 1i)), _e4801);
                        let _e5663 = (_e4752 + ((_e5654.x + (_e4778.x * (_e5654.y + (_e4778.y * _e5654.z)))) * 4i));
                        let _e5670 = ((((((vec3<f32>(_e5654) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4741) * _e4715) * 2f) - _e4715) - _e4714);
                        let _e5676 = (dot((_e5670 * inverseSqrt(max(dot(_e5670, _e5670), 0.0000000001f))), _e4756) + 1f);
                        let _e5682 = (_e5663 + 3i);
                        let _e5686 = global_4.member[_e5682][1u];
                        let _e5691 = (((_e5114 * _e4784.z) * ((0.25f * (_e5676 * _e5676)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5686).y > 0.5f)));
                        let _e5694 = global_4.member[_e5663];
                        let _e5698 = global_4.member[(_e5663 + 1i)];
                        let _e5702 = global_4.member[(_e5663 + 2i)];
                        let _e5705 = global_4.member[_e5682];
                        let _e5707 = unpack2x16float(_e5694.x);
                        let _e5709 = unpack2x16float(_e5694.y);
                        let _e5711 = unpack2x16float(_e5694.z);
                        let _e5713 = unpack2x16float(_e5694.w);
                        let _e5715 = unpack2x16float(_e5698.x);
                        let _e5717 = unpack2x16float(_e5698.y);
                        let _e5719 = unpack2x16float(_e5698.z);
                        let _e5721 = unpack2x16float(_e5698.w);
                        let _e5723 = unpack2x16float(_e5702.x);
                        let _e5725 = unpack2x16float(_e5702.y);
                        let _e5727 = unpack2x16float(_e5702.z);
                        let _e5729 = unpack2x16float(_e5702.w);
                        let _e5731 = unpack2x16float(_e5705.x);
                        let _e5787 = ((((((((((vec3<f32>(_e5707.x, _e5707.y, _e5709.x) * 0.282095f) + (vec3<f32>(_e5709.y, _e5711.x, _e5711.y) * _e4785)) + (vec3<f32>(_e5713.x, _e5713.y, _e5715.x) * _e4786)) + (vec3<f32>(_e5715.y, _e5717.x, _e5717.y) * _e4787)) + (vec3<f32>(_e5719.x, _e5719.y, _e5721.x) * _e4789)) + (vec3<f32>(_e5721.y, _e5723.x, _e5723.y) * _e4791)) + (vec3<f32>(_e5725.x, _e5725.y, _e5727.x) * _e4795)) + (vec3<f32>(_e5727.y, _e5729.x, _e5729.y) * _e4796)) + (vec3<f32>(_e5731.x, _e5731.y, unpack2x16float(_e5705.y).x) * _e4800)) * _e5691);
                        let _e5794 = min((_e4782 + vec3<i32>(1i, 1i, 1i)), _e4801);
                        let _e5803 = (_e4752 + ((_e5794.x + (_e4778.x * (_e5794.y + (_e4778.y * _e5794.z)))) * 4i));
                        let _e5810 = ((((((vec3<f32>(_e5794) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4741) * _e4715) * 2f) - _e4715) - _e4714);
                        let _e5816 = (dot((_e5810 * inverseSqrt(max(dot(_e5810, _e5810), 0.0000000001f))), _e4756) + 1f);
                        let _e5822 = (_e5803 + 3i);
                        let _e5826 = global_4.member[_e5822][1u];
                        let _e5831 = (((_e5255 * _e4784.z) * ((0.25f * (_e5816 * _e5816)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5826).y > 0.5f)));
                        let _e5834 = global_4.member[_e5803];
                        let _e5838 = global_4.member[(_e5803 + 1i)];
                        let _e5842 = global_4.member[(_e5803 + 2i)];
                        let _e5845 = global_4.member[_e5822];
                        let _e5847 = unpack2x16float(_e5834.x);
                        let _e5849 = unpack2x16float(_e5834.y);
                        let _e5851 = unpack2x16float(_e5834.z);
                        let _e5853 = unpack2x16float(_e5834.w);
                        let _e5855 = unpack2x16float(_e5838.x);
                        let _e5857 = unpack2x16float(_e5838.y);
                        let _e5859 = unpack2x16float(_e5838.z);
                        let _e5861 = unpack2x16float(_e5838.w);
                        let _e5863 = unpack2x16float(_e5842.x);
                        let _e5865 = unpack2x16float(_e5842.y);
                        let _e5867 = unpack2x16float(_e5842.z);
                        let _e5869 = unpack2x16float(_e5842.w);
                        let _e5871 = unpack2x16float(_e5845.x);
                        let _e5927 = ((((((((((vec3<f32>(_e5847.x, _e5847.y, _e5849.x) * 0.282095f) + (vec3<f32>(_e5849.y, _e5851.x, _e5851.y) * _e4785)) + (vec3<f32>(_e5853.x, _e5853.y, _e5855.x) * _e4786)) + (vec3<f32>(_e5855.y, _e5857.x, _e5857.y) * _e4787)) + (vec3<f32>(_e5859.x, _e5859.y, _e5861.x) * _e4789)) + (vec3<f32>(_e5861.y, _e5863.x, _e5863.y) * _e4791)) + (vec3<f32>(_e5865.x, _e5865.y, _e5867.x) * _e4795)) + (vec3<f32>(_e5867.y, _e5869.x, _e5869.y) * _e4796)) + (vec3<f32>(_e5871.x, _e5871.y, unpack2x16float(_e5845.y).x) * _e4800)) * _e5831);
                        let _e5932 = (((((((vec4<f32>(_e4942.x, _e4942.y, _e4942.z, _e4846) + vec4<f32>(_e5083.x, _e5083.y, _e5083.z, _e4987)) + vec4<f32>(_e5225.x, _e5225.y, _e5225.z, _e5129)) + vec4<f32>(_e5366.x, _e5366.y, _e5366.z, _e5270)) + vec4<f32>(_e5507.x, _e5507.y, _e5507.z, _e5411)) + vec4<f32>(_e5647.x, _e5647.y, _e5647.z, _e5551)) + vec4<f32>(_e5787.x, _e5787.y, _e5787.z, _e5691)) + vec4<f32>(_e5927.x, _e5927.y, _e5927.z, _e5831));
                        phi_26133_ = _e4677;
                        if (_e5932.w > 0.00001f) {
                            phi_26133_ = mix(_e4677, ((max(_e5932.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e5932.w)) * _e4746.z), vec3(_e4734));
                        }
                        let _e5944 = phi_26133_;
                        phi_26132_ = _e5944;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5946 = phi_26132_;
                        phi_25110_ = _e5946;
                        phi_25109_ = (_e4679 + 1i);
                    }
                }
                let _e9018 = local_78;
                phi_25111_ = _e9018;
            } else {
                phi_25111_ = _e4528;
            }
            let _e5949 = phi_25111_;
            phi_25339_ = _e4652;
            if (_e4667 > 0.5f) {
                if _e4295 {
                    let _e5952 = reflect(-(_e1287), _e4222);
                    let _e5954 = global.member_29;
                    let _e5973 = vec2<f32>(((atan2(((_e5954.z * _e5952.x) - (_e5954.w * _e5952.z)), -(((_e5954.w * _e5952.x) + (_e5954.z * _e5952.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5952.y, -1f, 1f)) * 0.31830987f));
                    let _e5974 = (_e4199 * 5f);
                    let _e5976 = min(i32(_e5974), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5978 = local_9[_e5976];
                    let _e5982 = ((_e5973 * vec2<f32>(_e5978.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5983 = floor(_e5982);
                    let _e5984 = (_e5982 - _e5983);
                    let _e5986 = i32(_e5983.x);
                    let _e5988 = i32(_e5983.y);
                    phi_25134_ = _e5986;
                    if (_e5986 < 0i) {
                        phi_25134_ = (_e5986 + _e5978.z);
                    }
                    let _e5993 = phi_25134_;
                    phi_25135_ = _e5993;
                    if (_e5993 >= _e5978.z) {
                        phi_25135_ = (_e5993 - _e5978.z);
                    }
                    let _e5998 = phi_25135_;
                    let _e5999 = (_e5998 + 1i);
                    let _e6001 = select(_e5999, 0i, (_e5999 == _e5978.z));
                    let _e6005 = min((_e5988 + 1i), (_e5978.w - 1i));
                    let _e6006 = max(_e5988, 0i);
                    let _e6007 = _e5978.xy;
                    let _e6010 = textureLoad(global_5, (_e6007 + vec2<i32>(_e5998, _e6006)), 0i);
                    let _e6014 = textureLoad(global_5, (_e6007 + vec2<i32>(_e6001, _e6006)), 0i);
                    let _e6018 = textureLoad(global_5, (_e6007 + vec2<i32>(_e5998, _e6005)), 0i);
                    let _e6022 = textureLoad(global_5, (_e6007 + vec2<i32>(_e6001, _e6005)), 0i);
                    let _e6025 = vec3(_e5984.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6033 = local_10[(_e5976 + 1i)];
                    let _e6037 = ((_e5973 * vec2<f32>(_e6033.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6038 = floor(_e6037);
                    let _e6039 = (_e6037 - _e6038);
                    let _e6041 = i32(_e6038.x);
                    let _e6043 = i32(_e6038.y);
                    phi_25141_ = _e6041;
                    if (_e6041 < 0i) {
                        phi_25141_ = (_e6041 + _e6033.z);
                    }
                    let _e6048 = phi_25141_;
                    phi_25142_ = _e6048;
                    if (_e6048 >= _e6033.z) {
                        phi_25142_ = (_e6048 - _e6033.z);
                    }
                    let _e6053 = phi_25142_;
                    let _e6054 = (_e6053 + 1i);
                    let _e6056 = select(_e6054, 0i, (_e6054 == _e6033.z));
                    let _e6060 = min((_e6043 + 1i), (_e6033.w - 1i));
                    let _e6061 = max(_e6043, 0i);
                    let _e6062 = _e6033.xy;
                    let _e6065 = textureLoad(global_5, (_e6062 + vec2<i32>(_e6053, _e6061)), 0i);
                    let _e6069 = textureLoad(global_5, (_e6062 + vec2<i32>(_e6056, _e6061)), 0i);
                    let _e6073 = textureLoad(global_5, (_e6062 + vec2<i32>(_e6053, _e6060)), 0i);
                    let _e6077 = textureLoad(global_5, (_e6062 + vec2<i32>(_e6056, _e6060)), 0i);
                    let _e6080 = vec3(_e6039.x);
                    let _e6092 = global.member_29[1u];
                    phi_25148_ = (mix(mix(mix(_e6010.xyz, _e6014.xyz, _e6025), mix(_e6018.xyz, _e6022.xyz, _e6025), vec3(_e5984.y)), mix(mix(_e6065.xyz, _e6069.xyz, _e6080), mix(_e6073.xyz, _e6077.xyz, _e6080), vec3(_e6039.y)), vec3((_e5974 - f32(_e5976)))) * _e6092);
                } else {
                    let _e6097 = global.member_9;
                    let _e6100 = global.member_8;
                    let _e6109 = global.member_8[3u];
                    phi_25148_ = mix((mix(_e6097.xyz, _e6100.xyz, vec3(((reflect(-(_e1287), _e4222).y * 0.5f) + 0.5f))) * _e6109), _e4528, vec3(_e4199));
                }
                let _e6114 = phi_25148_;
                let _e6116 = reflect(-(_e1287), _e4222);
                phi_25230_ = vec3<f32>(0f, 0f, 0f);
                phi_25164_ = 0f;
                phi_25163_ = 0i;
                loop {
                    let _e6119 = phi_25230_;
                    let _e6121 = phi_25164_;
                    let _e6123 = phi_25163_;
                    local_60 = _e6121;
                    local_61 = _e6119;
                    if (_e6123 < i32(_e4667)) {
                        if (_e6121 > 0.999f) {
                            break;
                        }
                        let _e6126 = (_e6123 * 8i);
                        let _e6129 = global_4.member[_e6126];
                        let _e6130 = bitcast<vec4<f32>>(_e6129);
                        let _e6134 = global_4.member[(_e6126 + 1i)];
                        let _e6135 = bitcast<vec4<f32>>(_e6134);
                        let _e6139 = global_4.member[(_e6126 + 2i)];
                        let _e6140 = bitcast<vec4<f32>>(_e6139);
                        let _e6141 = _e6130.xyz;
                        let _e6145 = _e6135.xyz;
                        let _e6149 = _e6140.xyz;
                        let _e6153 = vec3<f32>((dot(_e6141, _e1285) + _e6130.w), (dot(_e6145, _e1285) + _e6135.w), (dot(_e6149, _e1285) + _e6140.w));
                        let _e6157 = global_4.member[(_e6126 + 3i)];
                        let _e6158 = bitcast<vec4<f32>>(_e6157);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6163 = (_e6158.xyz - abs(_e6153));
                                let _e6168 = min(_e6163.x, min(_e6163.y, _e6163.z));
                                if (_e6168 <= 0f) {
                                    phi_25165_ = 0f;
                                    break;
                                }
                                if (_e6158.w <= 0f) {
                                    phi_25165_ = 1f;
                                    break;
                                }
                                let _e6172 = min((_e6168 / _e6158.w), 1f);
                                phi_25165_ = ((_e6172 * _e6172) * (3f - (2f * _e6172)));
                                break;
                            }
                        }
                        let _e6178 = phi_25165_;
                        if (_e6178 <= 0f) {
                            phi_26147_ = _e6119;
                            phi_26146_ = _e6121;
                            continue;
                        }
                        let _e6183 = global_4.member[(_e6126 + 4i)];
                        let _e6184 = bitcast<vec4<f32>>(_e6183);
                        let _e6188 = global_4.member[(_e6126 + 5i)];
                        let _e6189 = bitcast<vec4<f32>>(_e6188);
                        let _e6193 = vec3<f32>(dot(_e6141, _e6116), dot(_e6145, _e6116), dot(_e6149, _e6116));
                        if (_e6184.w > 0.5f) {
                            let _e6196 = _e6184.xyz;
                            let _e6198 = -(_e6196);
                            let _e6199 = clamp(_e6153, _e6198, _e6196);
                            let _e6203 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e6193));
                            let _e6207 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e6198, _e6196, step(vec3<f32>(0f, 0f, 0f), _e6193)) - _e6199) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e6193, _e6203)), _e6203);
                            let _e6216 = ((_e6199 + (_e6193 * max(min(_e6207.x, min(_e6207.y, _e6207.z)), 0f))) - _e6189.xyz);
                            if (dot(_e6216, _e6216) > 0.000000000001f) {
                                phi_25166_ = normalize(_e6216);
                            } else {
                                phi_25166_ = _e6193;
                            }
                            let _e6221 = phi_25166_;
                            phi_25167_ = _e6221;
                        } else {
                            phi_25167_ = _e6193;
                        }
                        let _e6223 = phi_25167_;
                        let _e6228 = global_4.member[(_e6126 + 6i)][0u];
                        let _e6229 = bitcast<i32>(_e6228);
                        let _e6240 = vec2<f32>(((atan2(_e6223.x, -(_e6223.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e6223.y, -1f, 1f)) * 0.31830987f));
                        let _e6241 = (_e4199 * 5f);
                        let _e6243 = min(i32(_e6241), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6245 = local_8[_e6243];
                        let _e6247 = (_e6229 + _e6245.x);
                        let _e6251 = ((_e6240 * vec2<f32>(_e6245.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6252 = floor(_e6251);
                        let _e6253 = (_e6251 - _e6252);
                        let _e6255 = i32(_e6252.x);
                        let _e6257 = i32(_e6252.y);
                        phi_25168_ = _e6255;
                        if (_e6255 < 0i) {
                            phi_25168_ = (_e6255 + _e6245.y);
                        }
                        let _e6262 = phi_25168_;
                        phi_25169_ = _e6262;
                        if (_e6262 >= _e6245.y) {
                            phi_25169_ = (_e6262 - _e6245.y);
                        }
                        let _e6267 = phi_25169_;
                        let _e6268 = (_e6267 + 1i);
                        let _e6270 = select(_e6268, 0i, (_e6268 == _e6245.y));
                        let _e6277 = (_e6247 + (max(_e6257, 0i) * _e6245.y));
                        let _e6278 = (_e6277 + _e6267);
                        let _e6283 = global_4.member[(_e6278 >> bitcast<u32>(1i))];
                        if ((_e6278 & 1i) == 0i) {
                            phi_25175_ = _e6283.xy;
                        } else {
                            phi_25175_ = _e6283.zw;
                        }
                        let _e6289 = phi_25175_;
                        let _e6291 = unpack2x16float(_e6289.x);
                        let _e6298 = (_e6277 + _e6270);
                        let _e6303 = global_4.member[(_e6298 >> bitcast<u32>(1i))];
                        if ((_e6298 & 1i) == 0i) {
                            phi_25177_ = _e6303.xy;
                        } else {
                            phi_25177_ = _e6303.zw;
                        }
                        let _e6309 = phi_25177_;
                        let _e6311 = unpack2x16float(_e6309.x);
                        let _e6319 = (_e6247 + (min((_e6257 + 1i), (_e6245.z - 1i)) * _e6245.y));
                        let _e6320 = (_e6319 + _e6267);
                        let _e6325 = global_4.member[(_e6320 >> bitcast<u32>(1i))];
                        if ((_e6320 & 1i) == 0i) {
                            phi_25180_ = _e6325.xy;
                        } else {
                            phi_25180_ = _e6325.zw;
                        }
                        let _e6331 = phi_25180_;
                        let _e6333 = unpack2x16float(_e6331.x);
                        let _e6340 = (_e6319 + _e6270);
                        let _e6345 = global_4.member[(_e6340 >> bitcast<u32>(1i))];
                        if ((_e6340 & 1i) == 0i) {
                            phi_25181_ = _e6345.xy;
                        } else {
                            phi_25181_ = _e6345.zw;
                        }
                        let _e6351 = phi_25181_;
                        let _e6353 = unpack2x16float(_e6351.x);
                        let _e6361 = vec3(_e6253.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6369 = local_7[(_e6243 + 1i)];
                        let _e6371 = (_e6229 + _e6369.x);
                        let _e6375 = ((_e6240 * vec2<f32>(_e6369.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6376 = floor(_e6375);
                        let _e6377 = (_e6375 - _e6376);
                        let _e6379 = i32(_e6376.x);
                        let _e6381 = i32(_e6376.y);
                        phi_25182_ = _e6379;
                        if (_e6379 < 0i) {
                            phi_25182_ = (_e6379 + _e6369.y);
                        }
                        let _e6386 = phi_25182_;
                        phi_25183_ = _e6386;
                        if (_e6386 >= _e6369.y) {
                            phi_25183_ = (_e6386 - _e6369.y);
                        }
                        let _e6391 = phi_25183_;
                        let _e6392 = (_e6391 + 1i);
                        let _e6394 = select(_e6392, 0i, (_e6392 == _e6369.y));
                        let _e6401 = (_e6371 + (max(_e6381, 0i) * _e6369.y));
                        let _e6402 = (_e6401 + _e6391);
                        let _e6407 = global_4.member[(_e6402 >> bitcast<u32>(1i))];
                        if ((_e6402 & 1i) == 0i) {
                            phi_25189_ = _e6407.xy;
                        } else {
                            phi_25189_ = _e6407.zw;
                        }
                        let _e6413 = phi_25189_;
                        let _e6415 = unpack2x16float(_e6413.x);
                        let _e6422 = (_e6401 + _e6394);
                        let _e6427 = global_4.member[(_e6422 >> bitcast<u32>(1i))];
                        if ((_e6422 & 1i) == 0i) {
                            phi_25191_ = _e6427.xy;
                        } else {
                            phi_25191_ = _e6427.zw;
                        }
                        let _e6433 = phi_25191_;
                        let _e6435 = unpack2x16float(_e6433.x);
                        let _e6443 = (_e6371 + (min((_e6381 + 1i), (_e6369.z - 1i)) * _e6369.y));
                        let _e6444 = (_e6443 + _e6391);
                        let _e6449 = global_4.member[(_e6444 >> bitcast<u32>(1i))];
                        if ((_e6444 & 1i) == 0i) {
                            phi_25194_ = _e6449.xy;
                        } else {
                            phi_25194_ = _e6449.zw;
                        }
                        let _e6455 = phi_25194_;
                        let _e6457 = unpack2x16float(_e6455.x);
                        let _e6464 = (_e6443 + _e6394);
                        let _e6469 = global_4.member[(_e6464 >> bitcast<u32>(1i))];
                        if ((_e6464 & 1i) == 0i) {
                            phi_25195_ = _e6469.xy;
                        } else {
                            phi_25195_ = _e6469.zw;
                        }
                        let _e6475 = phi_25195_;
                        let _e6477 = unpack2x16float(_e6475.x);
                        let _e6485 = vec3(_e6377.x);
                        let _e6498 = (_e6178 * (1f - _e6121));
                        phi_26147_ = (_e6119 + ((mix(mix(mix(vec3<f32>(_e6291.x, _e6291.y, unpack2x16float(_e6289.y).x), vec3<f32>(_e6311.x, _e6311.y, unpack2x16float(_e6309.y).x), _e6361), mix(vec3<f32>(_e6333.x, _e6333.y, unpack2x16float(_e6331.y).x), vec3<f32>(_e6353.x, _e6353.y, unpack2x16float(_e6351.y).x), _e6361), vec3(_e6253.y)), mix(mix(vec3<f32>(_e6415.x, _e6415.y, unpack2x16float(_e6413.y).x), vec3<f32>(_e6435.x, _e6435.y, unpack2x16float(_e6433.y).x), _e6485), mix(vec3<f32>(_e6457.x, _e6457.y, unpack2x16float(_e6455.y).x), vec3<f32>(_e6477.x, _e6477.y, unpack2x16float(_e6475.y).x), _e6485), vec3(_e6377.y)), vec3((_e6241 - f32(_e6243)))) * _e6189.w) * _e6498));
                        phi_26146_ = (_e6121 + _e6498);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6503 = phi_26147_;
                        let _e6505 = phi_26146_;
                        phi_25230_ = _e6503;
                        phi_25164_ = _e6505;
                        phi_25163_ = (_e6123 + 1i);
                    }
                }
                let _e6508 = local_60;
                let _e6512 = local_61;
                let _e6513 = (_e6512 + (_e6114 * (1f - _e6508)));
                phi_5250_ = _e1935;
                if _e1935 {
                    let _e6516 = global.member_33[2u];
                    phi_5250_ = (_e6516 > 0.5f);
                }
                let _e6519 = phi_5250_;
                phi_25340_ = _e6513;
                if _e6519 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6522 = global.member_31;
                            let _e6523 = _e6522.xyz;
                            let _e6526 = global.member_33[0u];
                            let _e6531 = global.member_31[3u];
                            let _e6540 = global.member_32[1u];
                            let _e6546 = global.member_32[0u];
                            let _e6549 = (((_e6546 * (1f - smoothstep((_e6526 * 0.5f), _e6526, abs((dot(_e6523, _e1285) - _e6531))))) * smoothstep(0.5f, 0.9f, dot(_e1292, _e6523))) * (1f - smoothstep((_e6540 * 0.5f), _e6540, _e4199)));
                            if (_e6549 <= 0f) {
                                phi_25306_ = _e6513;
                                break;
                            }
                            let _e6556 = global.member_32[3u];
                            let _e6558 = (_e1285 + ((_e1277 - (_e6523 * dot(_e1277, _e6523))) * _e6556));
                            let _e6560 = global.member_30;
                            let _e6565 = (_e6560 * vec4<f32>(_e6558.x, _e6558.y, _e6558.z, 1f));
                            let _e6577 = global.member_32[2u];
                            phi_25305_ = 0f;
                            phi_25304_ = vec3<f32>(0f, 0f, 0f);
                            phi_25303_ = 0i;
                            loop {
                                let _e6580 = phi_25305_;
                                let _e6582 = phi_25304_;
                                let _e6584 = phi_25303_;
                                local_62 = _e6582;
                                local_63 = _e6580;
                                if (_e6584 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6586 = f32(_e6584);
                                    let _e6591 = (_e6586 * 2.3999631f);
                                    let _e6595 = global.member_33[1u];
                                    let _e6600 = ((((vec2<f32>(_e6565.x, -(_e6565.y)) / vec2(_e6565.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6591) * _e6595), sin(_e6591)) * (sqrt(((_e6586 + 0.5f) * 0.083333336f)) * (_e6577 * _e4199))));
                                    let _e6602 = min(_e6600, (vec2<f32>(1f, 1f) - _e6600));
                                    let _e6606 = smoothstep(0f, 0.04f, min(_e6602.x, _e6602.y));
                                    let _e6608 = textureSampleLevel(global_23, global_6, clamp(_e6600, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6609 = _e6608.xyz;
                                    phi_25305_ = (_e6580 + (_e6608.w * _e6606));
                                    phi_25304_ = (_e6582 + ((_e6609 / (vec3<f32>(1f, 1f, 1f) - min(_e6609, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6606));
                                    phi_25303_ = (_e6584 + 1i);
                                }
                            }
                            let _e6620 = local_62;
                            let _e6623 = local_63;
                            phi_25306_ = mix(_e6513, ((_e6620 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6513 * (1f - (_e6623 * 0.083333336f)))), vec3(_e6549));
                            break;
                        }
                    }
                    let _e6631 = phi_25306_;
                    phi_25340_ = _e6631;
                }
                let _e6633 = phi_25340_;
                phi_25339_ = _e6633;
            }
            let _e6635 = phi_25339_;
            phi_25598_ = (_e4664 + (((_e4659 * (_e5949 - _e4528)) + (_e4657 * (_e6635 - _e4652))) * _e2021));
        }
        let _e6644 = phi_25598_;
        let _e6647 = global.member_13[3u];
        phi_25676_ = _e6644;
        if (_e6647 > 0.5f) {
            let _e6650 = global.member_11;
            let _e6655 = global.member_11[3u];
            let _e6657 = global_3;
            let _e6658 = _e6657.xy;
            let _e6660 = global.member_12;
            let _e6665 = global.member_13;
            let _e6668 = clamp(floor((_e6658 * _e6660.xy)), vec2<f32>(0f, 0f), (_e6665.xy - vec2<f32>(1f, 1f)));
            let _e6673 = global.member_12[2u];
            let _e6677 = global.member_12[3u];
            let _e6682 = global.member_13[2u];
            let _e6687 = global.member_13[1u];
            let _e6693 = global.member_13[0u];
            let _e6697 = u32(((((clamp(floor(((log2(max((dot(_e6650.xyz, _e1285) + _e6655), 0.000001f)) * _e6673) + _e6677)), 0f, (_e6682 - 1f)) * _e6687) + _e6668.y) * _e6693) + _e6668.x));
            let _e6704 = global_21.member[(_e6697 >> bitcast<u32>(2i))][(_e6697 & 3u)];
            let _e6705 = (_e6704 & 65535u);
            phi_25597_ = _e6644;
            phi_25441_ = _e6705;
            loop {
                let _e6709 = phi_25597_;
                let _e6711 = phi_25441_;
                local_82 = _e6709;
                if (_e6711 < (_e6705 + (_e6704 >> bitcast<u32>(16i)))) {
                    let _e6714 = (_e6711 / 3u);
                    let _e6721 = global_22.member[(_e6714 >> bitcast<u32>(2i))][(_e6714 & 3u)];
                    let _e6727 = ((_e6721 >> bitcast<u32>(((_e6711 - (_e6714 * 3u)) * 10u))) & 1023u);
                    let _e6730 = global_17.member[_e6727];
                    let _e6732 = (_e6730.xyz - _e1285);
                    let _e6733 = dot(_e6732, _e6732);
                    let _e6735 = (_e6733 * _e6730.w);
                    let _e6738 = clamp((1f - (_e6735 * _e6735)), 0f, 1f);
                    let _e6741 = (_e6732 * inverseSqrt(max(_e6733, 0.00000001f)));
                    let _e6744 = global_19.member[_e6727];
                    let _e6747 = global_20.member[_e6727];
                    let _e6755 = clamp(((dot(-(_e6741), _e6747.xyz) * _e6744.w) + _e6747.w), 0f, 1f);
                    let _e6762 = (_e6744.xyz * ((((_e6738 * _e6738) * _e6755) * _e6755) / max(_e6733, 0.0001f)));
                    phi_25595_ = _e6762;
                    if _e1295 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6766 = global.member_21[2u];
                                let _e6767 = u32(_e6766);
                                if (_e6727 < _e6767) {
                                    let _e6771 = global.member_26[_e6727];
                                    let _e6774 = global.member_15[_e6727];
                                    let _e6783 = (_e6771.z * max((_e6774 * vec4<f32>(_e1285.x, _e1285.y, _e1285.z, 1f)).w, 0f));
                                    let _e6786 = global.member_25[0u];
                                    let _e6792 = global.member_25[1u];
                                    let _e6795 = ((_e1285 + (_e1292 * (_e6783 * _e6786))) + (_e6741 * (_e6783 * _e6792)));
                                    let _e6800 = (_e6774 * vec4<f32>(_e6795.x, _e6795.y, _e6795.z, 1f));
                                    if (_e6800.w <= 0f) {
                                        phi_25478_ = 1f;
                                        break;
                                    }
                                    let _e6805 = (_e6800.xyz / vec3(_e6800.w));
                                    let _e6807 = (_e6805.x < 0f);
                                    phi_18073_ = _e6807;
                                    if !(_e6807) {
                                        phi_18073_ = (_e6805.x > 1f);
                                    }
                                    let _e6811 = phi_18073_;
                                    phi_18080_ = _e6811;
                                    if !(_e6811) {
                                        phi_18080_ = (_e6805.y < 0f);
                                    }
                                    let _e6816 = phi_18080_;
                                    phi_18087_ = _e6816;
                                    if !(_e6816) {
                                        phi_18087_ = (_e6805.y > 1f);
                                    }
                                    let _e6821 = phi_18087_;
                                    phi_18094_ = _e6821;
                                    if !(_e6821) {
                                        phi_18094_ = (_e6805.z > 1f);
                                    }
                                    let _e6826 = phi_18094_;
                                    if _e6826 {
                                        phi_25478_ = 1f;
                                        break;
                                    }
                                    let _e6829 = _e6771.xy;
                                    let _e6831 = global.member_23;
                                    let _e6832 = _e6831.zw;
                                    let _e6835 = global.member_25[3u];
                                    let _e6837 = (_e6829 + (_e6805.xy * _e6832));
                                    let _e6839 = global.member_22;
                                    let _e6840 = _e6839.xy;
                                    let _e6841 = (_e6840 * 0.5f);
                                    let _e6842 = (_e6829 + _e6841);
                                    let _e6844 = ((_e6829 + _e6832) - _e6841);
                                    let _e6849 = vec4<f32>(_e6842.x, _e6842.y, _e6844.x, _e6844.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6853 = global.member_25[2u];
                                            let _e6854 = i32(_e6853);
                                            if (_e6854 > 0i) {
                                                let _e6861 = (fract((52.982918f * fract(dot(_e6658, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_25477_ = vec2<f32>(cos(_e6861), sin(_e6861));
                                                phi_25475_ = 0f;
                                                phi_25474_ = 0f;
                                                phi_25473_ = 0i;
                                                loop {
                                                    let _e6868 = phi_25477_;
                                                    let _e6870 = phi_25475_;
                                                    let _e6872 = phi_25474_;
                                                    let _e6874 = phi_25473_;
                                                    local_64 = _e6872;
                                                    local_65 = _e6870;
                                                    if (_e6874 < _e6854) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6878 = ((f32(_e6874) + 0.5f) * (1f / f32(_e6854)));
                                                        let _e6882 = (1f - (0.5f * _e6878));
                                                        let _e6887 = clamp((_e6837 + ((_e6868 * sqrt(_e6878)) * (_e6840 * _e6835))), _e6849.xy, _e6849.zw);
                                                        let _e6892 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6887.x, _e6887.y, _e6805.z).xy, _e6805.z);
                                                        phi_25477_ = vec2<f32>(((_e6868.x * -0.7373688f) - (_e6868.y * 0.6754903f)), ((_e6868.x * 0.6754903f) + (_e6868.y * -0.7373688f)));
                                                        phi_25475_ = (_e6870 + _e6882);
                                                        phi_25474_ = (_e6872 + (_e6882 * _e6892));
                                                        phi_25473_ = (_e6874 + 1i);
                                                    }
                                                }
                                                let _e6907 = local_64;
                                                let _e6909 = local_65;
                                                phi_25476_ = (_e6907 / _e6909);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6914 = global.member_22[2u];
                                                    let _e6915 = i32(_e6914);
                                                    if (_e6915 <= 0i) {
                                                        let _e6919 = clamp(_e6837, _e6849.xy, _e6849.zw);
                                                        let _e6924 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6919.x, _e6919.y, _e6805.z).xy, _e6805.z);
                                                        phi_25472_ = _e6924;
                                                        break;
                                                    }
                                                    let _e6926 = ((_e6837 / _e6840) + vec2<f32>(0.5f, 0.5f));
                                                    let _e6927 = floor(_e6926);
                                                    let _e6928 = (_e6926 - _e6927);
                                                    let _e6930 = (_e6915 == 1i);
                                                    if _e6930 {
                                                        let _e6931 = (_e6928 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e6931);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e6931);
                                                        let _e6937 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e6928) / _e6937) - vec2<f32>(1f, 1f));
                                                        let _e6941 = local_3[1i];
                                                        local_4[1i] = ((_e6928 / _e6941) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e6945 = (_e6928 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e6945);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e6945);
                                                        let _e6953 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e6928 * 2f)) / _e6953) - vec2<f32>(2f, 2f));
                                                        let _e6958 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e6928) / _e6958);
                                                        let _e6961 = local_3[2i];
                                                        local_4[2i] = ((_e6928 / _e6961) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e6966 = select(3i, 2i, _e6930);
                                                    phi_25465_ = 0f;
                                                    phi_25462_ = 0i;
                                                    loop {
                                                        let _e6968 = phi_25465_;
                                                        let _e6970 = phi_25462_;
                                                        local_66 = _e6968;
                                                        if (_e6970 < _e6966) {
                                                            phi_25471_ = _e6968;
                                                            phi_25468_ = 0i;
                                                            loop {
                                                                let _e6973 = phi_25471_;
                                                                let _e6975 = phi_25468_;
                                                                local_80 = _e6973;
                                                                if (_e6975 < _e6966) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e6979 = local_4[_e6975][0u];
                                                                    let _e6982 = local_4[_e6970][1u];
                                                                    let _e6988 = clamp((_e6840 * ((_e6927 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6979, _e6982))), _e6849.xy, _e6849.zw);
                                                                    let _e6991 = local_3[_e6975][0u];
                                                                    let _e6994 = local_3[_e6970][1u];
                                                                    let _e7000 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6988.x, _e6988.y, _e6805.z).xy, _e6805.z);
                                                                    phi_25471_ = (_e6973 + ((_e6991 * _e6994) * _e7000));
                                                                    phi_25468_ = (_e6975 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9072 = local_80;
                                                            phi_25465_ = _e9072;
                                                            phi_25462_ = (_e6970 + 1i);
                                                        }
                                                    }
                                                    let _e7006 = local_66;
                                                    phi_25472_ = (_e7006 * select(0.0069444445f, 0.0625f, _e6930));
                                                    break;
                                                }
                                            }
                                            let _e7009 = phi_25472_;
                                            phi_25476_ = _e7009;
                                            break;
                                        }
                                    }
                                    let _e7011 = phi_25476_;
                                    phi_25478_ = _e7011;
                                    break;
                                }
                                let _e7012 = (_e6727 - _e6767);
                                let _e7015 = global.member_21[3u];
                                if (_e7012 >= u32(_e7015)) {
                                    phi_25478_ = 1f;
                                    break;
                                }
                                let _e7020 = global.member_27[_e7012];
                                let _e7023 = global.member_28[_e7012];
                                let _e7025 = _e7020.xyz;
                                let _e7028 = (_e7020.w * length((_e1285 - _e7025)));
                                let _e7031 = global.member_25[0u];
                                let _e7037 = global.member_25[1u];
                                let _e7041 = (((_e1285 + (_e1292 * (_e7028 * _e7031))) + (_e6741 * (_e7028 * _e7037))) - _e7025);
                                let _e7042 = abs(_e7041);
                                let _e7045 = (_e7042.x >= _e7042.y);
                                phi_18166_ = _e7045;
                                if _e7045 {
                                    phi_18166_ = (_e7042.x >= _e7042.z);
                                }
                                let _e7049 = phi_18166_;
                                if _e7049 {
                                    phi_25444_ = select(1i, 0i, (_e7041.x > 0f));
                                    phi_25442_ = _e7042.x;
                                } else {
                                    let _e7054 = (_e7042.y >= _e7042.z);
                                    if _e7054 {
                                        phi_25445_ = select(3i, 2i, (_e7041.y > 0f));
                                    } else {
                                        phi_25445_ = select(5i, 4i, (_e7041.z > 0f));
                                    }
                                    let _e7062 = phi_25445_;
                                    phi_25444_ = _e7062;
                                    phi_25442_ = select(_e7042.z, _e7042.y, _e7054);
                                }
                                let _e7065 = phi_25444_;
                                let _e7067 = phi_25442_;
                                if (_e7067 <= 0f) {
                                    phi_25478_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e7070 = local_5[_e7065];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e7073 = local_6[_e7065];
                                let _e7078 = global.member_24[2u];
                                let _e7081 = (vec2<f32>(dot(_e7041, _e7070), dot(_e7041, _e7073)) / vec2((_e7067 * _e7078)));
                                let _e7085 = (_e7023.z + (_e7023.w / _e7067));
                                if (_e7085 > 1f) {
                                    phi_25478_ = 1f;
                                    break;
                                }
                                let _e7100 = global.member_24;
                                let _e7101 = _e7100.xy;
                                let _e7103 = (_e7023.xy + (vec2<f32>(f32((_e7065 - (i32(floor((f32(_e7065) / f32(3i)))) * 3i))), f32((_e7065 / 3i))) * _e7101));
                                let _e7113 = global.member_25[3u];
                                let _e7115 = (_e7103 + (vec2<f32>((0.5f + (0.5f * _e7081.x)), (0.5f - (0.5f * _e7081.y))) * _e7101));
                                let _e7117 = global.member_22;
                                let _e7118 = _e7117.xy;
                                let _e7119 = (_e7118 * 0.5f);
                                let _e7120 = (_e7103 + _e7119);
                                let _e7122 = ((_e7103 + _e7101) - _e7119);
                                let _e7127 = vec4<f32>(_e7120.x, _e7120.y, _e7122.x, _e7122.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7131 = global.member_25[2u];
                                        let _e7132 = i32(_e7131);
                                        if (_e7132 > 0i) {
                                            let _e7139 = (fract((52.982918f * fract(dot(_e6658, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_25461_ = vec2<f32>(cos(_e7139), sin(_e7139));
                                            phi_25459_ = 0f;
                                            phi_25458_ = 0f;
                                            phi_25457_ = 0i;
                                            loop {
                                                let _e7146 = phi_25461_;
                                                let _e7148 = phi_25459_;
                                                let _e7150 = phi_25458_;
                                                let _e7152 = phi_25457_;
                                                local_67 = _e7150;
                                                local_68 = _e7148;
                                                if (_e7152 < _e7132) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7156 = ((f32(_e7152) + 0.5f) * (1f / f32(_e7132)));
                                                    let _e7160 = (1f - (0.5f * _e7156));
                                                    let _e7165 = clamp((_e7115 + ((_e7146 * sqrt(_e7156)) * (_e7118 * _e7113))), _e7127.xy, _e7127.zw);
                                                    let _e7170 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7165.x, _e7165.y, _e7085).xy, _e7085);
                                                    phi_25461_ = vec2<f32>(((_e7146.x * -0.7373688f) - (_e7146.y * 0.6754903f)), ((_e7146.x * 0.6754903f) + (_e7146.y * -0.7373688f)));
                                                    phi_25459_ = (_e7148 + _e7160);
                                                    phi_25458_ = (_e7150 + (_e7160 * _e7170));
                                                    phi_25457_ = (_e7152 + 1i);
                                                }
                                            }
                                            let _e7185 = local_67;
                                            let _e7187 = local_68;
                                            phi_25460_ = (_e7185 / _e7187);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7192 = global.member_22[2u];
                                                let _e7193 = i32(_e7192);
                                                if (_e7193 <= 0i) {
                                                    let _e7197 = clamp(_e7115, _e7127.xy, _e7127.zw);
                                                    let _e7202 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7197.x, _e7197.y, _e7085).xy, _e7085);
                                                    phi_25456_ = _e7202;
                                                    break;
                                                }
                                                let _e7204 = ((_e7115 / _e7118) + vec2<f32>(0.5f, 0.5f));
                                                let _e7205 = floor(_e7204);
                                                let _e7206 = (_e7204 - _e7205);
                                                let _e7208 = (_e7193 == 1i);
                                                if _e7208 {
                                                    let _e7209 = (_e7206 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e7209);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e7209);
                                                    let _e7215 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e7206) / _e7215) - vec2<f32>(1f, 1f));
                                                    let _e7219 = local_1[1i];
                                                    local_2[1i] = ((_e7206 / _e7219) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e7223 = (_e7206 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e7223);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e7223);
                                                    let _e7231 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e7206 * 2f)) / _e7231) - vec2<f32>(2f, 2f));
                                                    let _e7236 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e7206) / _e7236);
                                                    let _e7239 = local_1[2i];
                                                    local_2[2i] = ((_e7206 / _e7239) + vec2<f32>(2f, 2f));
                                                }
                                                let _e7244 = select(3i, 2i, _e7208);
                                                phi_25449_ = 0f;
                                                phi_25446_ = 0i;
                                                loop {
                                                    let _e7246 = phi_25449_;
                                                    let _e7248 = phi_25446_;
                                                    local_69 = _e7246;
                                                    if (_e7248 < _e7244) {
                                                        phi_25455_ = _e7246;
                                                        phi_25452_ = 0i;
                                                        loop {
                                                            let _e7251 = phi_25455_;
                                                            let _e7253 = phi_25452_;
                                                            local_81 = _e7251;
                                                            if (_e7253 < _e7244) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e7257 = local_2[_e7253][0u];
                                                                let _e7260 = local_2[_e7248][1u];
                                                                let _e7266 = clamp((_e7118 * ((_e7205 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7257, _e7260))), _e7127.xy, _e7127.zw);
                                                                let _e7269 = local_1[_e7253][0u];
                                                                let _e7272 = local_1[_e7248][1u];
                                                                let _e7278 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7266.x, _e7266.y, _e7085).xy, _e7085);
                                                                phi_25455_ = (_e7251 + ((_e7269 * _e7272) * _e7278));
                                                                phi_25452_ = (_e7253 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9091 = local_81;
                                                        phi_25449_ = _e9091;
                                                        phi_25446_ = (_e7248 + 1i);
                                                    }
                                                }
                                                let _e7284 = local_69;
                                                phi_25456_ = (_e7284 * select(0.0069444445f, 0.0625f, _e7208));
                                                break;
                                            }
                                        }
                                        let _e7287 = phi_25456_;
                                        phi_25460_ = _e7287;
                                        break;
                                    }
                                }
                                let _e7289 = phi_25460_;
                                phi_25478_ = _e7289;
                                break;
                            }
                        }
                        let _e7291 = phi_25478_;
                        phi_25595_ = (_e6762 * _e7291);
                    }
                    let _e7294 = phi_25595_;
                    let _e7296 = normalize((_e6741 + _e1287));
                    let _e7298 = clamp(dot(_e1277, _e6741), 0f, 1f);
                    let _e7300 = clamp(dot(_e1277, _e7296), 0f, 1f);
                    let _e7306 = (_e4204 + (_e4241 * pow((1f - clamp(dot(_e1287, _e7296), 0f, 1f)), 5f)));
                    let _e7309 = (((_e7300 * _e7300) * _e4246) + 1f);
                    local_79 = (_e6709 + (((((vec3<f32>(1f, 1f, 1f) - _e7306) * _e4202) + ((_e7306 * ((_e4244 / ((3.1415927f * _e7309) * _e7309)) * (0.5f / max(((_e7298 * _e4256) + (_e4236 * sqrt((((_e7298 * _e7298) * _e4253) + _e4244)))), 0.00001f)))) * 3.1415927f)) * _e7298) * _e7294));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9058 = local_79;
                    phi_25597_ = _e9058;
                    phi_25441_ = (_e6711 + bitcast<u32>(1i));
                }
            }
            let _e9102 = local_82;
            phi_25676_ = _e9102;
        }
        let _e7334 = phi_25676_;
        phi_25672_ = _e7334;
    }
    let _e7336 = phi_25672_;
    let _e7339 = global_9.member_1[1u];
    let _e7343 = global_9.member_5;
    let _e7345 = textureSample(global_32, global_6, _e299);
    let _e7348 = global_29;
    let _e7353 = global_31[2u];
    let _e7357 = -(length(_e1286));
    let _e7360 = global.member_7[3u];
    let _e7366 = global.member_9[3u];
    phi_25762_ = (1f - exp((_e7357 * _e7360)));
    if (_e7366 != 0f) {
        let _e7370 = (_e7366 * (_e1285 - _e1284).y);
        if (abs(_e7370) < 0.0001f) {
            phi_25759_ = (1f - (0.5f * _e7370));
        } else {
            phi_25759_ = ((1f - exp(min(-(_e7370), 60f))) / _e7370);
        }
        let _e7381 = phi_25759_;
        let _e7385 = global.member_6[1u];
        let _e7388 = global.member_6[3u];
        phi_25762_ = (1f - exp(((_e7357 * (_e7360 * exp(min((-(_e7366) * (_e7385 - _e7388)), 30f)))) * _e7381)));
    }
    let _e7399 = phi_25762_;
    let _e7401 = global.member_7;
    let _e7407 = global.member_34[2u];
    phi_25813_ = mix((mix(_e7336, _e1927, vec3(_e7339)) + (((_e7343.xyz * _e7345.xyz) * (vec3<f32>(1f, 1f, 1f) + _e7348.yzw)) * _e7353)), _e7401.xyz, vec3(_e7399));
    if (_e7407 > 0.5f) {
        let _e7411 = global.member_29[0u];
        if (_e7411 > 0.5f) {
            let _e7414 = global.member_29;
            let _e7421 = ((_e7414.z * _e1277.x) - (_e7414.w * _e1277.z));
            let _e7425 = ((_e7414.w * _e1277.x) + (_e7414.z * _e1277.z));
            let _e7429 = (1.092548f * _e7421);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1277.y), (0.488603f * _e7425), (0.488603f * _e7421), (_e7429 * _e1277.y), ((1.092548f * _e1277.y) * _e7425), (0.315392f * (((3f * _e7425) * _e7425) - 1f)), (_e7429 * _e7425), (0.546274f * ((_e7421 * _e7421) - (_e1277.y * _e1277.y))));
            phi_25772_ = vec3<f32>(0f, 0f, 0f);
            phi_25771_ = 0i;
            loop {
                let _e7444 = phi_25772_;
                let _e7446 = phi_25771_;
                local_70 = _e7444;
                if (_e7446 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e7450 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e7446, 0i)), 0i);
                    let _e7453 = local[_e7446];
                    phi_25772_ = (_e7444 + (_e7450.xyz * _e7453));
                    phi_25771_ = (_e7446 + 1i);
                }
            }
            let _e7458 = local_70;
            let _e7462 = global.member_29[1u];
            phi_25773_ = (max(_e7458, vec3<f32>(0f, 0f, 0f)) * _e7462);
        } else {
            let _e7465 = global.member_9;
            let _e7468 = global.member_8;
            let _e7477 = global.member_8[3u];
            phi_25773_ = (mix(_e7465.xyz, _e7468.xyz, vec3(((_e1277.y * 0.5f) + 0.5f))) * _e7477);
        }
        let _e7480 = phi_25773_;
        let _e7483 = global.member_34[1u];
        phi_25778_ = _e7480;
        if (_e7483 > 0.5f) {
            let _e7488 = global.member_34[0u];
            phi_25777_ = _e7480;
            phi_25776_ = 0i;
            loop {
                let _e7491 = phi_25777_;
                let _e7493 = phi_25776_;
                local_83 = _e7491;
                if (_e7493 < i32(_e7483)) {
                    let _e7496 = (8i * (i32(_e7488) + _e7493));
                    let _e7500 = global_4.member[(_e7496 + 3i)];
                    let _e7501 = bitcast<vec4<f32>>(_e7500);
                    let _e7504 = global_4.member[_e7496];
                    let _e7505 = bitcast<vec4<f32>>(_e7504);
                    let _e7509 = global_4.member[(_e7496 + 1i)];
                    let _e7510 = bitcast<vec4<f32>>(_e7509);
                    let _e7514 = global_4.member[(_e7496 + 2i)];
                    let _e7515 = bitcast<vec4<f32>>(_e7514);
                    let _e7516 = _e7505.xyz;
                    let _e7520 = _e7510.xyz;
                    let _e7524 = _e7515.xyz;
                    let _e7528 = vec3<f32>((dot(_e7516, _e1285) + _e7505.w), (dot(_e7520, _e1285) + _e7510.w), (dot(_e7524, _e1285) + _e7515.w));
                    let _e7529 = _e7501.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7533 = (_e7529 - abs(_e7528));
                            let _e7538 = min(_e7533.x, min(_e7533.y, _e7533.z));
                            if (_e7538 <= 0f) {
                                phi_25978_ = 0f;
                                break;
                            }
                            if (_e7501.w <= 0f) {
                                phi_25978_ = 1f;
                                break;
                            }
                            let _e7542 = min((_e7538 / _e7501.w), 1f);
                            phi_25978_ = ((_e7542 * _e7542) * (3f - (2f * _e7542)));
                            break;
                        }
                    }
                    let _e7548 = phi_25978_;
                    if (_e7548 <= 0f) {
                        phi_26176_ = _e7491;
                        continue;
                    }
                    let _e7553 = global_4.member[(_e7496 + 4i)];
                    let _e7555 = bitcast<vec4<f32>>(_e7553).xyz;
                    let _e7559 = global_4.member[(_e7496 + 5i)];
                    let _e7560 = bitcast<vec4<f32>>(_e7559);
                    let _e7565 = global_4.member[(_e7496 + 6i)][0u];
                    let _e7566 = bitcast<i32>(_e7565);
                    let _e7567 = dot(_e7516, _e1277);
                    let _e7568 = dot(_e7520, _e1277);
                    let _e7569 = dot(_e7524, _e1277);
                    let _e7570 = vec3<f32>(_e7567, _e7568, _e7569);
                    let _e7576 = ((_e1285 + (_e1277 * _e7560.x)) + (_e1287 * _e7560.y));
                    let _e7591 = clamp(((((vec3<f32>((dot(_e7516, _e7576) + _e7505.w), (dot(_e7520, _e7576) + _e7510.w), (dot(_e7524, _e7576) + _e7515.w)) + _e7529) / max((_e7529 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e7555) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e7555 - vec3<f32>(1f, 1f, 1f)));
                    let _e7592 = vec3<i32>(_e7555);
                    let _e7596 = min(vec3<i32>(_e7591), max((_e7592 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7598 = (_e7591 - vec3<f32>(_e7596));
                    let _e7599 = (0.488603f * _e7568);
                    let _e7600 = (0.488603f * _e7569);
                    let _e7601 = (0.488603f * _e7567);
                    let _e7602 = (1.092548f * _e7567);
                    let _e7603 = (_e7602 * _e7568);
                    let _e7605 = ((1.092548f * _e7568) * _e7569);
                    let _e7609 = (0.315392f * (((3f * _e7569) * _e7569) - 1f));
                    let _e7610 = (_e7602 * _e7569);
                    let _e7614 = (0.546274f * ((_e7567 * _e7567) - (_e7568 * _e7568)));
                    let _e7615 = (_e7592 - vec3<i32>(1i, 1i, 1i));
                    let _e7616 = min(_e7596, _e7615);
                    let _e7627 = (_e7566 + ((_e7616.x + (_e7592.x * (_e7616.y + (_e7592.y * _e7616.z)))) * 4i));
                    let _e7628 = (vec3<f32>(1f, 1f, 1f) - _e7598);
                    let _e7635 = ((((((vec3<f32>(_e7616) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7555) * _e7529) * 2f) - _e7529) - _e7528);
                    let _e7641 = (dot((_e7635 * inverseSqrt(max(dot(_e7635, _e7635), 0.0000000001f))), _e7570) + 1f);
                    let _e7644 = (_e7628.x * _e7628.y);
                    let _e7651 = (_e7627 + 3i);
                    let _e7655 = global_4.member[_e7651][1u];
                    let _e7660 = (((_e7644 * _e7628.z) * ((0.25f * (_e7641 * _e7641)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7655).y > 0.5f)));
                    let _e7663 = global_4.member[_e7627];
                    let _e7667 = global_4.member[(_e7627 + 1i)];
                    let _e7671 = global_4.member[(_e7627 + 2i)];
                    let _e7674 = global_4.member[_e7651];
                    let _e7676 = unpack2x16float(_e7663.x);
                    let _e7678 = unpack2x16float(_e7663.y);
                    let _e7680 = unpack2x16float(_e7663.z);
                    let _e7682 = unpack2x16float(_e7663.w);
                    let _e7684 = unpack2x16float(_e7667.x);
                    let _e7686 = unpack2x16float(_e7667.y);
                    let _e7688 = unpack2x16float(_e7667.z);
                    let _e7690 = unpack2x16float(_e7667.w);
                    let _e7692 = unpack2x16float(_e7671.x);
                    let _e7694 = unpack2x16float(_e7671.y);
                    let _e7696 = unpack2x16float(_e7671.z);
                    let _e7698 = unpack2x16float(_e7671.w);
                    let _e7700 = unpack2x16float(_e7674.x);
                    let _e7756 = ((((((((((vec3<f32>(_e7676.x, _e7676.y, _e7678.x) * 0.282095f) + (vec3<f32>(_e7678.y, _e7680.x, _e7680.y) * _e7599)) + (vec3<f32>(_e7682.x, _e7682.y, _e7684.x) * _e7600)) + (vec3<f32>(_e7684.y, _e7686.x, _e7686.y) * _e7601)) + (vec3<f32>(_e7688.x, _e7688.y, _e7690.x) * _e7603)) + (vec3<f32>(_e7690.y, _e7692.x, _e7692.y) * _e7605)) + (vec3<f32>(_e7694.x, _e7694.y, _e7696.x) * _e7609)) + (vec3<f32>(_e7696.y, _e7698.x, _e7698.y) * _e7610)) + (vec3<f32>(_e7700.x, _e7700.y, unpack2x16float(_e7674.y).x) * _e7614)) * _e7660);
                    let _e7762 = min((_e7596 + vec3<i32>(1i, 0i, 0i)), _e7615);
                    let _e7771 = (_e7566 + ((_e7762.x + (_e7592.x * (_e7762.y + (_e7592.y * _e7762.z)))) * 4i));
                    let _e7778 = ((((((vec3<f32>(_e7762) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7555) * _e7529) * 2f) - _e7529) - _e7528);
                    let _e7784 = (dot((_e7778 * inverseSqrt(max(dot(_e7778, _e7778), 0.0000000001f))), _e7570) + 1f);
                    let _e7786 = (_e7598.x * _e7628.y);
                    let _e7792 = (_e7771 + 3i);
                    let _e7796 = global_4.member[_e7792][1u];
                    let _e7801 = (((_e7786 * _e7628.z) * ((0.25f * (_e7784 * _e7784)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7796).y > 0.5f)));
                    let _e7804 = global_4.member[_e7771];
                    let _e7808 = global_4.member[(_e7771 + 1i)];
                    let _e7812 = global_4.member[(_e7771 + 2i)];
                    let _e7815 = global_4.member[_e7792];
                    let _e7817 = unpack2x16float(_e7804.x);
                    let _e7819 = unpack2x16float(_e7804.y);
                    let _e7821 = unpack2x16float(_e7804.z);
                    let _e7823 = unpack2x16float(_e7804.w);
                    let _e7825 = unpack2x16float(_e7808.x);
                    let _e7827 = unpack2x16float(_e7808.y);
                    let _e7829 = unpack2x16float(_e7808.z);
                    let _e7831 = unpack2x16float(_e7808.w);
                    let _e7833 = unpack2x16float(_e7812.x);
                    let _e7835 = unpack2x16float(_e7812.y);
                    let _e7837 = unpack2x16float(_e7812.z);
                    let _e7839 = unpack2x16float(_e7812.w);
                    let _e7841 = unpack2x16float(_e7815.x);
                    let _e7897 = ((((((((((vec3<f32>(_e7817.x, _e7817.y, _e7819.x) * 0.282095f) + (vec3<f32>(_e7819.y, _e7821.x, _e7821.y) * _e7599)) + (vec3<f32>(_e7823.x, _e7823.y, _e7825.x) * _e7600)) + (vec3<f32>(_e7825.y, _e7827.x, _e7827.y) * _e7601)) + (vec3<f32>(_e7829.x, _e7829.y, _e7831.x) * _e7603)) + (vec3<f32>(_e7831.y, _e7833.x, _e7833.y) * _e7605)) + (vec3<f32>(_e7835.x, _e7835.y, _e7837.x) * _e7609)) + (vec3<f32>(_e7837.y, _e7839.x, _e7839.y) * _e7610)) + (vec3<f32>(_e7841.x, _e7841.y, unpack2x16float(_e7815.y).x) * _e7614)) * _e7801);
                    let _e7904 = min((_e7596 + vec3<i32>(0i, 1i, 0i)), _e7615);
                    let _e7913 = (_e7566 + ((_e7904.x + (_e7592.x * (_e7904.y + (_e7592.y * _e7904.z)))) * 4i));
                    let _e7920 = ((((((vec3<f32>(_e7904) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7555) * _e7529) * 2f) - _e7529) - _e7528);
                    let _e7926 = (dot((_e7920 * inverseSqrt(max(dot(_e7920, _e7920), 0.0000000001f))), _e7570) + 1f);
                    let _e7928 = (_e7628.x * _e7598.y);
                    let _e7934 = (_e7913 + 3i);
                    let _e7938 = global_4.member[_e7934][1u];
                    let _e7943 = (((_e7928 * _e7628.z) * ((0.25f * (_e7926 * _e7926)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7938).y > 0.5f)));
                    let _e7946 = global_4.member[_e7913];
                    let _e7950 = global_4.member[(_e7913 + 1i)];
                    let _e7954 = global_4.member[(_e7913 + 2i)];
                    let _e7957 = global_4.member[_e7934];
                    let _e7959 = unpack2x16float(_e7946.x);
                    let _e7961 = unpack2x16float(_e7946.y);
                    let _e7963 = unpack2x16float(_e7946.z);
                    let _e7965 = unpack2x16float(_e7946.w);
                    let _e7967 = unpack2x16float(_e7950.x);
                    let _e7969 = unpack2x16float(_e7950.y);
                    let _e7971 = unpack2x16float(_e7950.z);
                    let _e7973 = unpack2x16float(_e7950.w);
                    let _e7975 = unpack2x16float(_e7954.x);
                    let _e7977 = unpack2x16float(_e7954.y);
                    let _e7979 = unpack2x16float(_e7954.z);
                    let _e7981 = unpack2x16float(_e7954.w);
                    let _e7983 = unpack2x16float(_e7957.x);
                    let _e8039 = ((((((((((vec3<f32>(_e7959.x, _e7959.y, _e7961.x) * 0.282095f) + (vec3<f32>(_e7961.y, _e7963.x, _e7963.y) * _e7599)) + (vec3<f32>(_e7965.x, _e7965.y, _e7967.x) * _e7600)) + (vec3<f32>(_e7967.y, _e7969.x, _e7969.y) * _e7601)) + (vec3<f32>(_e7971.x, _e7971.y, _e7973.x) * _e7603)) + (vec3<f32>(_e7973.y, _e7975.x, _e7975.y) * _e7605)) + (vec3<f32>(_e7977.x, _e7977.y, _e7979.x) * _e7609)) + (vec3<f32>(_e7979.y, _e7981.x, _e7981.y) * _e7610)) + (vec3<f32>(_e7983.x, _e7983.y, unpack2x16float(_e7957.y).x) * _e7614)) * _e7943);
                    let _e8046 = min((_e7596 + vec3<i32>(1i, 1i, 0i)), _e7615);
                    let _e8055 = (_e7566 + ((_e8046.x + (_e7592.x * (_e8046.y + (_e7592.y * _e8046.z)))) * 4i));
                    let _e8062 = ((((((vec3<f32>(_e8046) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7555) * _e7529) * 2f) - _e7529) - _e7528);
                    let _e8068 = (dot((_e8062 * inverseSqrt(max(dot(_e8062, _e8062), 0.0000000001f))), _e7570) + 1f);
                    let _e8069 = (_e7598.x * _e7598.y);
                    let _e8075 = (_e8055 + 3i);
                    let _e8079 = global_4.member[_e8075][1u];
                    let _e8084 = (((_e8069 * _e7628.z) * ((0.25f * (_e8068 * _e8068)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8079).y > 0.5f)));
                    let _e8087 = global_4.member[_e8055];
                    let _e8091 = global_4.member[(_e8055 + 1i)];
                    let _e8095 = global_4.member[(_e8055 + 2i)];
                    let _e8098 = global_4.member[_e8075];
                    let _e8100 = unpack2x16float(_e8087.x);
                    let _e8102 = unpack2x16float(_e8087.y);
                    let _e8104 = unpack2x16float(_e8087.z);
                    let _e8106 = unpack2x16float(_e8087.w);
                    let _e8108 = unpack2x16float(_e8091.x);
                    let _e8110 = unpack2x16float(_e8091.y);
                    let _e8112 = unpack2x16float(_e8091.z);
                    let _e8114 = unpack2x16float(_e8091.w);
                    let _e8116 = unpack2x16float(_e8095.x);
                    let _e8118 = unpack2x16float(_e8095.y);
                    let _e8120 = unpack2x16float(_e8095.z);
                    let _e8122 = unpack2x16float(_e8095.w);
                    let _e8124 = unpack2x16float(_e8098.x);
                    let _e8180 = ((((((((((vec3<f32>(_e8100.x, _e8100.y, _e8102.x) * 0.282095f) + (vec3<f32>(_e8102.y, _e8104.x, _e8104.y) * _e7599)) + (vec3<f32>(_e8106.x, _e8106.y, _e8108.x) * _e7600)) + (vec3<f32>(_e8108.y, _e8110.x, _e8110.y) * _e7601)) + (vec3<f32>(_e8112.x, _e8112.y, _e8114.x) * _e7603)) + (vec3<f32>(_e8114.y, _e8116.x, _e8116.y) * _e7605)) + (vec3<f32>(_e8118.x, _e8118.y, _e8120.x) * _e7609)) + (vec3<f32>(_e8120.y, _e8122.x, _e8122.y) * _e7610)) + (vec3<f32>(_e8124.x, _e8124.y, unpack2x16float(_e8098.y).x) * _e7614)) * _e8084);
                    let _e8187 = min((_e7596 + vec3<i32>(0i, 0i, 1i)), _e7615);
                    let _e8196 = (_e7566 + ((_e8187.x + (_e7592.x * (_e8187.y + (_e7592.y * _e8187.z)))) * 4i));
                    let _e8203 = ((((((vec3<f32>(_e8187) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7555) * _e7529) * 2f) - _e7529) - _e7528);
                    let _e8209 = (dot((_e8203 * inverseSqrt(max(dot(_e8203, _e8203), 0.0000000001f))), _e7570) + 1f);
                    let _e8216 = (_e8196 + 3i);
                    let _e8220 = global_4.member[_e8216][1u];
                    let _e8225 = (((_e7644 * _e7598.z) * ((0.25f * (_e8209 * _e8209)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8220).y > 0.5f)));
                    let _e8228 = global_4.member[_e8196];
                    let _e8232 = global_4.member[(_e8196 + 1i)];
                    let _e8236 = global_4.member[(_e8196 + 2i)];
                    let _e8239 = global_4.member[_e8216];
                    let _e8241 = unpack2x16float(_e8228.x);
                    let _e8243 = unpack2x16float(_e8228.y);
                    let _e8245 = unpack2x16float(_e8228.z);
                    let _e8247 = unpack2x16float(_e8228.w);
                    let _e8249 = unpack2x16float(_e8232.x);
                    let _e8251 = unpack2x16float(_e8232.y);
                    let _e8253 = unpack2x16float(_e8232.z);
                    let _e8255 = unpack2x16float(_e8232.w);
                    let _e8257 = unpack2x16float(_e8236.x);
                    let _e8259 = unpack2x16float(_e8236.y);
                    let _e8261 = unpack2x16float(_e8236.z);
                    let _e8263 = unpack2x16float(_e8236.w);
                    let _e8265 = unpack2x16float(_e8239.x);
                    let _e8321 = ((((((((((vec3<f32>(_e8241.x, _e8241.y, _e8243.x) * 0.282095f) + (vec3<f32>(_e8243.y, _e8245.x, _e8245.y) * _e7599)) + (vec3<f32>(_e8247.x, _e8247.y, _e8249.x) * _e7600)) + (vec3<f32>(_e8249.y, _e8251.x, _e8251.y) * _e7601)) + (vec3<f32>(_e8253.x, _e8253.y, _e8255.x) * _e7603)) + (vec3<f32>(_e8255.y, _e8257.x, _e8257.y) * _e7605)) + (vec3<f32>(_e8259.x, _e8259.y, _e8261.x) * _e7609)) + (vec3<f32>(_e8261.y, _e8263.x, _e8263.y) * _e7610)) + (vec3<f32>(_e8265.x, _e8265.y, unpack2x16float(_e8239.y).x) * _e7614)) * _e8225);
                    let _e8328 = min((_e7596 + vec3<i32>(1i, 0i, 1i)), _e7615);
                    let _e8337 = (_e7566 + ((_e8328.x + (_e7592.x * (_e8328.y + (_e7592.y * _e8328.z)))) * 4i));
                    let _e8344 = ((((((vec3<f32>(_e8328) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7555) * _e7529) * 2f) - _e7529) - _e7528);
                    let _e8350 = (dot((_e8344 * inverseSqrt(max(dot(_e8344, _e8344), 0.0000000001f))), _e7570) + 1f);
                    let _e8356 = (_e8337 + 3i);
                    let _e8360 = global_4.member[_e8356][1u];
                    let _e8365 = (((_e7786 * _e7598.z) * ((0.25f * (_e8350 * _e8350)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8360).y > 0.5f)));
                    let _e8368 = global_4.member[_e8337];
                    let _e8372 = global_4.member[(_e8337 + 1i)];
                    let _e8376 = global_4.member[(_e8337 + 2i)];
                    let _e8379 = global_4.member[_e8356];
                    let _e8381 = unpack2x16float(_e8368.x);
                    let _e8383 = unpack2x16float(_e8368.y);
                    let _e8385 = unpack2x16float(_e8368.z);
                    let _e8387 = unpack2x16float(_e8368.w);
                    let _e8389 = unpack2x16float(_e8372.x);
                    let _e8391 = unpack2x16float(_e8372.y);
                    let _e8393 = unpack2x16float(_e8372.z);
                    let _e8395 = unpack2x16float(_e8372.w);
                    let _e8397 = unpack2x16float(_e8376.x);
                    let _e8399 = unpack2x16float(_e8376.y);
                    let _e8401 = unpack2x16float(_e8376.z);
                    let _e8403 = unpack2x16float(_e8376.w);
                    let _e8405 = unpack2x16float(_e8379.x);
                    let _e8461 = ((((((((((vec3<f32>(_e8381.x, _e8381.y, _e8383.x) * 0.282095f) + (vec3<f32>(_e8383.y, _e8385.x, _e8385.y) * _e7599)) + (vec3<f32>(_e8387.x, _e8387.y, _e8389.x) * _e7600)) + (vec3<f32>(_e8389.y, _e8391.x, _e8391.y) * _e7601)) + (vec3<f32>(_e8393.x, _e8393.y, _e8395.x) * _e7603)) + (vec3<f32>(_e8395.y, _e8397.x, _e8397.y) * _e7605)) + (vec3<f32>(_e8399.x, _e8399.y, _e8401.x) * _e7609)) + (vec3<f32>(_e8401.y, _e8403.x, _e8403.y) * _e7610)) + (vec3<f32>(_e8405.x, _e8405.y, unpack2x16float(_e8379.y).x) * _e7614)) * _e8365);
                    let _e8468 = min((_e7596 + vec3<i32>(0i, 1i, 1i)), _e7615);
                    let _e8477 = (_e7566 + ((_e8468.x + (_e7592.x * (_e8468.y + (_e7592.y * _e8468.z)))) * 4i));
                    let _e8484 = ((((((vec3<f32>(_e8468) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7555) * _e7529) * 2f) - _e7529) - _e7528);
                    let _e8490 = (dot((_e8484 * inverseSqrt(max(dot(_e8484, _e8484), 0.0000000001f))), _e7570) + 1f);
                    let _e8496 = (_e8477 + 3i);
                    let _e8500 = global_4.member[_e8496][1u];
                    let _e8505 = (((_e7928 * _e7598.z) * ((0.25f * (_e8490 * _e8490)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8500).y > 0.5f)));
                    let _e8508 = global_4.member[_e8477];
                    let _e8512 = global_4.member[(_e8477 + 1i)];
                    let _e8516 = global_4.member[(_e8477 + 2i)];
                    let _e8519 = global_4.member[_e8496];
                    let _e8521 = unpack2x16float(_e8508.x);
                    let _e8523 = unpack2x16float(_e8508.y);
                    let _e8525 = unpack2x16float(_e8508.z);
                    let _e8527 = unpack2x16float(_e8508.w);
                    let _e8529 = unpack2x16float(_e8512.x);
                    let _e8531 = unpack2x16float(_e8512.y);
                    let _e8533 = unpack2x16float(_e8512.z);
                    let _e8535 = unpack2x16float(_e8512.w);
                    let _e8537 = unpack2x16float(_e8516.x);
                    let _e8539 = unpack2x16float(_e8516.y);
                    let _e8541 = unpack2x16float(_e8516.z);
                    let _e8543 = unpack2x16float(_e8516.w);
                    let _e8545 = unpack2x16float(_e8519.x);
                    let _e8601 = ((((((((((vec3<f32>(_e8521.x, _e8521.y, _e8523.x) * 0.282095f) + (vec3<f32>(_e8523.y, _e8525.x, _e8525.y) * _e7599)) + (vec3<f32>(_e8527.x, _e8527.y, _e8529.x) * _e7600)) + (vec3<f32>(_e8529.y, _e8531.x, _e8531.y) * _e7601)) + (vec3<f32>(_e8533.x, _e8533.y, _e8535.x) * _e7603)) + (vec3<f32>(_e8535.y, _e8537.x, _e8537.y) * _e7605)) + (vec3<f32>(_e8539.x, _e8539.y, _e8541.x) * _e7609)) + (vec3<f32>(_e8541.y, _e8543.x, _e8543.y) * _e7610)) + (vec3<f32>(_e8545.x, _e8545.y, unpack2x16float(_e8519.y).x) * _e7614)) * _e8505);
                    let _e8608 = min((_e7596 + vec3<i32>(1i, 1i, 1i)), _e7615);
                    let _e8617 = (_e7566 + ((_e8608.x + (_e7592.x * (_e8608.y + (_e7592.y * _e8608.z)))) * 4i));
                    let _e8624 = ((((((vec3<f32>(_e8608) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7555) * _e7529) * 2f) - _e7529) - _e7528);
                    let _e8630 = (dot((_e8624 * inverseSqrt(max(dot(_e8624, _e8624), 0.0000000001f))), _e7570) + 1f);
                    let _e8636 = (_e8617 + 3i);
                    let _e8640 = global_4.member[_e8636][1u];
                    let _e8645 = (((_e8069 * _e7598.z) * ((0.25f * (_e8630 * _e8630)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8640).y > 0.5f)));
                    let _e8648 = global_4.member[_e8617];
                    let _e8652 = global_4.member[(_e8617 + 1i)];
                    let _e8656 = global_4.member[(_e8617 + 2i)];
                    let _e8659 = global_4.member[_e8636];
                    let _e8661 = unpack2x16float(_e8648.x);
                    let _e8663 = unpack2x16float(_e8648.y);
                    let _e8665 = unpack2x16float(_e8648.z);
                    let _e8667 = unpack2x16float(_e8648.w);
                    let _e8669 = unpack2x16float(_e8652.x);
                    let _e8671 = unpack2x16float(_e8652.y);
                    let _e8673 = unpack2x16float(_e8652.z);
                    let _e8675 = unpack2x16float(_e8652.w);
                    let _e8677 = unpack2x16float(_e8656.x);
                    let _e8679 = unpack2x16float(_e8656.y);
                    let _e8681 = unpack2x16float(_e8656.z);
                    let _e8683 = unpack2x16float(_e8656.w);
                    let _e8685 = unpack2x16float(_e8659.x);
                    let _e8741 = ((((((((((vec3<f32>(_e8661.x, _e8661.y, _e8663.x) * 0.282095f) + (vec3<f32>(_e8663.y, _e8665.x, _e8665.y) * _e7599)) + (vec3<f32>(_e8667.x, _e8667.y, _e8669.x) * _e7600)) + (vec3<f32>(_e8669.y, _e8671.x, _e8671.y) * _e7601)) + (vec3<f32>(_e8673.x, _e8673.y, _e8675.x) * _e7603)) + (vec3<f32>(_e8675.y, _e8677.x, _e8677.y) * _e7605)) + (vec3<f32>(_e8679.x, _e8679.y, _e8681.x) * _e7609)) + (vec3<f32>(_e8681.y, _e8683.x, _e8683.y) * _e7610)) + (vec3<f32>(_e8685.x, _e8685.y, unpack2x16float(_e8659.y).x) * _e7614)) * _e8645);
                    let _e8746 = (((((((vec4<f32>(_e7756.x, _e7756.y, _e7756.z, _e7660) + vec4<f32>(_e7897.x, _e7897.y, _e7897.z, _e7801)) + vec4<f32>(_e8039.x, _e8039.y, _e8039.z, _e7943)) + vec4<f32>(_e8180.x, _e8180.y, _e8180.z, _e8084)) + vec4<f32>(_e8321.x, _e8321.y, _e8321.z, _e8225)) + vec4<f32>(_e8461.x, _e8461.y, _e8461.z, _e8365)) + vec4<f32>(_e8601.x, _e8601.y, _e8601.z, _e8505)) + vec4<f32>(_e8741.x, _e8741.y, _e8741.z, _e8645));
                    phi_26177_ = _e7491;
                    if (_e8746.w > 0.00001f) {
                        phi_26177_ = mix(_e7491, ((max(_e8746.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8746.w)) * _e7560.z), vec3(_e7548));
                    }
                    let _e8758 = phi_26177_;
                    phi_26176_ = _e8758;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8760 = phi_26176_;
                    phi_25777_ = _e8760;
                    phi_25776_ = (_e7493 + 1i);
                }
            }
            let _e9117 = local_83;
            phi_25778_ = _e9117;
        }
        let _e8763 = phi_25778_;
        phi_25813_ = (_e8763 * _e2021);
    }
    let _e8766 = phi_25813_;
    let _e8769 = global.member_33[3u];
    phi_25814_ = _e8766;
    if (_e8769 > 0.5f) {
        phi_25814_ = (_e8766 / (vec3<f32>(1f, 1f, 1f) + _e8766));
    }
    let _e8774 = phi_25814_;
    global_33 = vec4<f32>(_e8774.x, _e8774.y, _e8774.z, (_e476 * _e481));
    let _e8779 = global_35;
    let _e8780 = global_36;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8780.w <= 0f) {
                phi_25977_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_25977_ = (((_e8780.xy / vec2(_e8780.w)) - (_e8779.xy / vec2(_e8779.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8794 = phi_25977_;
    global_34 = _e8794;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @location(9) param_10: vec4<f32>, @builtin(front_facing) param_11: bool, @location(5) param_12: vec4<f32>, @location(10) param_13: vec4<f32>, @location(6) param_14: vec4<f32>, @location(7) param_15: vec4<f32>) -> FragmentOutput {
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
    global_29 = param_12;
    global_31 = param_13;
    global_35 = param_14;
    global_36 = param_15;
    function_();
    let _e34 = global_33;
    let _e35 = global_34;
    return FragmentOutput(_e34, _e35);
}

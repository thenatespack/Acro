// Generated from mesh_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 53cd4f3a4e698818
// glsl-fnv1a64: 8f48426acfe24a84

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
    var phi_23944_: vec2<f32>;
    var phi_23945_: vec2<f32>;
    var phi_23946_: vec2<f32>;
    var phi_23947_: vec2<f32>;
    var phi_23948_: vec2<f32>;
    var phi_23949_: vec2<f32>;
    var phi_23950_: vec2<f32>;
    var phi_23951_: vec2<f32>;
    var phi_23952_: vec2<f32>;
    var phi_23953_: vec4<f32>;
    var phi_23954_: vec4<f32>;
    var phi_23955_: vec4<f32>;
    var phi_24126_: vec4<f32>;
    var phi_24104_: vec2<f32>;
    var phi_24077_: vec4<f32>;
    var phi_24057_: vec2<f32>;
    var phi_24032_: vec4<f32>;
    var phi_24013_: vec2<f32>;
    var phi_23994_: vec3<f32>;
    var phi_23974_: vec3<f32>;
    var phi_23956_: vec4<f32>;
    var phi_23959_: vec3<f32>;
    var phi_23957_: f32;
    var local_28: vec3<f32>;
    var phi_24843_: vec2<f32>;
    var phi_24778_: f32;
    var phi_24269_: vec3<f32>;
    var phi_23962_: vec3<f32>;
    var phi_23989_: vec3<f32>;
    var phi_24670_: vec4<f32>;
    var phi_23971_: vec3<f32>;
    var phi_23963_: vec3<f32>;
    var phi_24044_: vec2<f32>;
    var phi_24045_: vec3<f32>;
    var phi_24095_: vec3<f32>;
    var phi_24088_: vec2<f32>;
    var phi_24089_: vec3<f32>;
    var phi_24144_: vec3<f32>;
    var phi_24137_: vec2<f32>;
    var phi_24138_: vec3<f32>;
    var phi_24145_: vec3<f32>;
    var phi_23965_: vec2<f32>;
    var phi_23966_: vec3<f32>;
    var phi_24151_: vec3<f32>;
    var phi_24150_: vec3<f32>;
    var phi_24149_: vec3<f32>;
    var phi_24146_: f32;
    var phi_4563_: bool;
    var phi_24920_: vec3<f32>;
    var phi_24152_: i32;
    var phi_7228_: bool;
    var local_29: i32;
    var local_30: i32;
    var phi_24154_: f32;
    var local_31: i32;
    var local_32: i32;
    var phi_7418_: bool;
    var phi_7425_: bool;
    var phi_7432_: bool;
    var local_33: i32;
    var local_34: i32;
    var local_35: i32;
    var local_36: f32;
    var phi_24171_: vec2<f32>;
    var phi_24169_: f32;
    var phi_24168_: f32;
    var phi_24167_: i32;
    var local_37: f32;
    var local_38: f32;
    var phi_24159_: f32;
    var phi_24156_: i32;
    var phi_24165_: f32;
    var phi_24162_: i32;
    var local_39: f32;
    var phi_24166_: f32;
    var phi_24170_: f32;
    var phi_24172_: f32;
    var local_40: i32;
    var local_41: i32;
    var local_42: i32;
    var local_43: bool;
    var phi_24183_: f32;
    var phi_7897_: bool;
    var phi_7904_: bool;
    var phi_7911_: bool;
    var local_44: f32;
    var phi_24201_: vec2<f32>;
    var phi_24199_: f32;
    var phi_24198_: f32;
    var phi_24197_: i32;
    var local_45: f32;
    var local_46: f32;
    var phi_24189_: f32;
    var phi_24186_: i32;
    var phi_24195_: f32;
    var phi_24192_: i32;
    var local_47: f32;
    var phi_24196_: f32;
    var phi_24200_: f32;
    var phi_24202_: f32;
    var phi_24228_: f32;
    var phi_24225_: vec3<f32>;
    var phi_24227_: f32;
    var phi_24224_: vec3<f32>;
    var phi_24230_: vec3<f32>;
    var phi_24229_: f32;
    var phi_24973_: f32;
    var phi_24901_: vec3<f32>;
    var phi_24528_: vec4<f32>;
    var phi_24614_: vec4<f32>;
    var phi_24615_: vec4<f32>;
    var phi_24616_: vec4<f32>;
    var phi_24617_: f32;
    var phi_24642_: vec4<f32>;
    var phi_24654_: vec4<f32>;
    var phi_24655_: vec4<f32>;
    var phi_24656_: vec4<f32>;
    var phi_24715_: f32;
    var phi_25075_: f32;
    var phi_25632_: vec3<f32>;
    var phi_25631_: i32;
    var local_48: vec3<f32>;
    var phi_25633_: vec3<f32>;
    var phi_25643_: vec3<f32>;
    var phi_25642_: i32;
    var local_49: vec3<f32>;
    var phi_25644_: vec3<f32>;
    var phi_25650_: vec3<f32>;
    var phi_25649_: i32;
    var phi_25949_: f32;
    var phi_25987_: vec3<f32>;
    var phi_25986_: vec3<f32>;
    var local_50: vec3<f32>;
    var phi_25660_: vec3<f32>;
    var phi_25661_: vec3<f32>;
    var phi_25657_: u32;
    var phi_11730_: bool;
    var phi_11737_: bool;
    var phi_11744_: bool;
    var phi_11751_: bool;
    var phi_25842_: vec2<f32>;
    var phi_25840_: f32;
    var phi_25839_: f32;
    var phi_25838_: i32;
    var local_51: f32;
    var local_52: f32;
    var phi_25830_: f32;
    var phi_25827_: i32;
    var phi_25836_: f32;
    var phi_25833_: i32;
    var local_53: f32;
    var phi_25837_: f32;
    var phi_25841_: f32;
    var phi_11823_: bool;
    var phi_25810_: i32;
    var phi_25809_: i32;
    var phi_25807_: f32;
    var phi_25826_: vec2<f32>;
    var phi_25824_: f32;
    var phi_25823_: f32;
    var phi_25822_: i32;
    var local_54: f32;
    var local_55: f32;
    var phi_25814_: f32;
    var phi_25811_: i32;
    var phi_25820_: f32;
    var phi_25817_: i32;
    var local_56: f32;
    var phi_25821_: f32;
    var phi_25825_: f32;
    var phi_25843_: f32;
    var phi_25906_: vec3<f32>;
    var phi_25659_: vec3<f32>;
    var phi_24745_: vec4<f32>;
    var phi_24759_: vec4<f32>;
    var phi_24760_: vec4<f32>;
    var phi_24761_: vec4<f32>;
    var phi_24910_: f32;
    var phi_24892_: f32;
    var phi_24958_: vec3<f32>;
    var phi_24957_: vec3<f32>;
    var phi_24962_: f32;
    var phi_24961_: f32;
    var phi_25089_: vec3<f32>;
    var phi_24993_: vec3<f32>;
    var phi_24992_: i32;
    var local_57: vec3<f32>;
    var phi_24996_: i32;
    var phi_24997_: i32;
    var phi_25003_: i32;
    var phi_25004_: i32;
    var phi_25047_: vec3<f32>;
    var phi_25035_: vec2<f32>;
    var phi_25011_: vec3<f32>;
    var phi_5119_: bool;
    var phi_25031_: f32;
    var phi_25030_: vec3<f32>;
    var phi_25029_: i32;
    var local_58: vec3<f32>;
    var local_59: f32;
    var phi_25032_: vec3<f32>;
    var phi_25056_: vec3<f32>;
    var phi_25096_: vec3<f32>;
    var phi_25095_: i32;
    var phi_25626_: f32;
    var phi_25957_: vec3<f32>;
    var phi_25956_: vec3<f32>;
    var phi_25097_: vec3<f32>;
    var phi_25120_: i32;
    var phi_25121_: i32;
    var phi_25127_: i32;
    var phi_25128_: i32;
    var phi_25134_: vec3<f32>;
    var phi_25216_: vec3<f32>;
    var phi_25150_: f32;
    var phi_25149_: i32;
    var phi_25151_: f32;
    var phi_25152_: vec3<f32>;
    var phi_25153_: vec3<f32>;
    var phi_25154_: i32;
    var phi_25155_: i32;
    var phi_25161_: vec2<u32>;
    var phi_25163_: vec2<u32>;
    var phi_25166_: vec2<u32>;
    var phi_25167_: vec2<u32>;
    var phi_25168_: i32;
    var phi_25169_: i32;
    var phi_25175_: vec2<u32>;
    var phi_25177_: vec2<u32>;
    var phi_25180_: vec2<u32>;
    var phi_25181_: vec2<u32>;
    var phi_25971_: vec3<f32>;
    var phi_25970_: f32;
    var local_60: f32;
    var local_61: vec3<f32>;
    var phi_5237_: bool;
    var phi_25291_: f32;
    var phi_25290_: vec3<f32>;
    var phi_25289_: i32;
    var local_62: vec3<f32>;
    var local_63: f32;
    var phi_25292_: vec3<f32>;
    var phi_25326_: vec3<f32>;
    var phi_25325_: vec3<f32>;
    var phi_25584_: vec3<f32>;
    var phi_25583_: vec3<f32>;
    var phi_25427_: u32;
    var phi_18060_: bool;
    var phi_18067_: bool;
    var phi_18074_: bool;
    var phi_18081_: bool;
    var phi_25463_: vec2<f32>;
    var phi_25461_: f32;
    var phi_25460_: f32;
    var phi_25459_: i32;
    var local_64: f32;
    var local_65: f32;
    var phi_25451_: f32;
    var phi_25448_: i32;
    var phi_25457_: f32;
    var phi_25454_: i32;
    var local_66: f32;
    var phi_25458_: f32;
    var phi_25462_: f32;
    var phi_18153_: bool;
    var phi_25431_: i32;
    var phi_25430_: i32;
    var phi_25428_: f32;
    var phi_25447_: vec2<f32>;
    var phi_25445_: f32;
    var phi_25444_: f32;
    var phi_25443_: i32;
    var local_67: f32;
    var local_68: f32;
    var phi_25435_: f32;
    var phi_25432_: i32;
    var phi_25441_: f32;
    var phi_25438_: i32;
    var local_69: f32;
    var phi_25442_: f32;
    var phi_25446_: f32;
    var phi_25464_: f32;
    var phi_25581_: vec3<f32>;
    var phi_25662_: vec3<f32>;
    var phi_25658_: vec3<f32>;
    var phi_25745_: f32;
    var phi_25748_: f32;
    var phi_25758_: vec3<f32>;
    var phi_25757_: i32;
    var local_70: vec3<f32>;
    var phi_25759_: vec3<f32>;
    var phi_25763_: vec3<f32>;
    var phi_25762_: i32;
    var phi_25802_: f32;
    var phi_26001_: vec3<f32>;
    var phi_26000_: vec3<f32>;
    var phi_25764_: vec3<f32>;
    var phi_25799_: vec3<f32>;
    var phi_25800_: vec3<f32>;
    var phi_25801_: vec2<f32>;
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
            phi_23944_ = _e329.yz;
        } else {
            phi_23944_ = vec2<f32>(_e329.z, -(_e329.y));
        }
        let _e346 = phi_23944_;
        let _e347 = (_e346 + _e336);
        let _e348 = (_e306 > 1.5f);
        if _e348 {
            phi_23945_ = _e329.zx;
        } else {
            phi_23945_ = _e329.xz;
        }
        let _e352 = phi_23945_;
        let _e353 = (_e352 + _e336);
        if _e339 {
            phi_23946_ = _e329.yx;
        } else {
            phi_23946_ = vec2<f32>(_e329.x, -(_e329.y));
        }
        let _e360 = phi_23946_;
        let _e361 = (_e360 + _e336);
        if _e339 {
            phi_23947_ = _e331.yz;
        } else {
            phi_23947_ = vec2<f32>(_e331.z, -(_e331.y));
        }
        let _e368 = phi_23947_;
        if _e339 {
            phi_23948_ = _e333.yz;
        } else {
            phi_23948_ = vec2<f32>(_e333.z, -(_e333.y));
        }
        let _e375 = phi_23948_;
        let _e380 = vec4<f32>(_e368.x, _e368.y, _e375.x, _e375.y);
        if _e348 {
            phi_23949_ = _e331.zx;
        } else {
            phi_23949_ = _e331.xz;
        }
        let _e384 = phi_23949_;
        if _e348 {
            phi_23950_ = _e333.zx;
        } else {
            phi_23950_ = _e333.xz;
        }
        let _e388 = phi_23950_;
        let _e393 = vec4<f32>(_e384.x, _e384.y, _e388.x, _e388.y);
        if _e339 {
            phi_23951_ = _e331.yx;
        } else {
            phi_23951_ = vec2<f32>(_e331.x, -(_e331.y));
        }
        let _e400 = phi_23951_;
        if _e339 {
            phi_23952_ = _e333.yx;
        } else {
            phi_23952_ = vec2<f32>(_e333.x, -(_e333.y));
        }
        let _e407 = phi_23952_;
        let _e412 = vec4<f32>(_e400.x, _e400.y, _e407.x, _e407.y);
        phi_23953_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e327.x > 0f) {
            let _e417 = textureSampleGrad(global_25, global_6, _e347, _e380.xy, _e380.zw);
            phi_23953_ = (_e417 * _e327.x);
        }
        let _e420 = phi_23953_;
        phi_23954_ = _e420;
        if (_e327.y > 0f) {
            let _e425 = textureSampleGrad(global_25, global_6, _e353, _e393.xy, _e393.zw);
            phi_23954_ = (_e420 + (_e425 * _e327.y));
        }
        let _e429 = phi_23954_;
        phi_23955_ = _e429;
        if (_e327.z > 0f) {
            let _e434 = textureSampleGrad(global_25, global_6, _e361, _e412.xy, _e412.zw);
            phi_23955_ = (_e429 + (_e434 * _e327.z));
        }
        let _e438 = phi_23955_;
        phi_24126_ = _e412;
        phi_24104_ = _e361;
        phi_24077_ = _e393;
        phi_24057_ = _e353;
        phi_24032_ = _e380;
        phi_24013_ = _e347;
        phi_23994_ = _e327;
        phi_23974_ = _e315;
        phi_23956_ = _e438;
    } else {
        let _e439 = textureSample(global_25, global_6, _e299);
        phi_24126_ = vec4<f32>();
        phi_24104_ = vec2<f32>();
        phi_24077_ = vec4<f32>();
        phi_24057_ = vec2<f32>();
        phi_24032_ = vec4<f32>();
        phi_24013_ = vec2<f32>();
        phi_23994_ = vec3<f32>();
        phi_23974_ = vec3<f32>();
        phi_23956_ = _e439;
    }
    let _e441 = phi_24126_;
    let _e443 = phi_24104_;
    let _e445 = phi_24077_;
    let _e447 = phi_24057_;
    let _e449 = phi_24032_;
    let _e451 = phi_24013_;
    let _e453 = phi_23994_;
    let _e455 = phi_23974_;
    let _e457 = phi_23956_;
    let _e458 = global_26;
    let _e459 = _e458.xyz;
    let _e461 = global_9.member;
    let _e464 = _e457.xyz;
    let _e467 = global_26[3u];
    let _e470 = global_9.member[3u];
    let _e474 = global_27;
    let _e476 = (((_e459 * _e461.xyz) * _e464) * _e474.xyz);
    let _e478 = global_27[3u];
    let _e482 = global_9.member_1[0u];
    phi_23959_ = _e476;
    if (_e482 > 0.5f) {
        let _e484 = global_18;
        let _e487 = floor((_e484.xz * vec2<f32>(0.5f, 0.5f)));
        let _e491 = abs((_e487.x + _e487.y));
        phi_23959_ = (_e476 * select(0.75f, 1f, ((_e491 - (floor((_e491 / 2f)) * 2f)) < 0.5f)));
    }
    let _e500 = phi_23959_;
    let _e503 = global_9.member_3[3u];
    phi_24843_ = vec2<f32>(0f, 0f);
    phi_24778_ = 0f;
    phi_24269_ = _e500;
    if (_e503 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e508 = global_9.member_2[3u];
                let _e510 = vec4<f32>(_e508, _e503, 0f, 0f).xyy;
                let _e512 = floor((_e510 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e514 = (_e510 - (_e512 * 65536f));
                let _e516 = floor((_e514 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e518 = (_e514 - (_e516 * 256f));
                let _e530 = (_e512.y - 128f);
                let _e537 = (floor((_e530 * 0.03125f)) * 0.33333334f);
                let _e541 = global_10;
                let _e542 = normalize(_e541);
                let _e543 = global_11;
                let _e544 = _e543.xyz;
                let _e545 = dot(_e542, _e544);
                let _e551 = ((_e545 / max(length((_e544 - (_e542 * _e545))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e518.x, _e516.x, _e512.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_71 = (vec2<f32>(_e518.y, _e516.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e551) < -2f) {
                    phi_23957_ = 0f;
                    break;
                }
                let _e554 = global_12;
                let _e555 = (_e554 * (4f * exp2(((_e530 - (floor((_e530 / 32f)) * 32f)) * 0.33333334f))));
                let _e556 = floor(_e555);
                let _e557 = (_e555 - _e556);
                let _e561 = ((_e557 * _e557) * (vec3<f32>(3f, 3f, 3f) - (_e557 * 2f)));
                let _e563 = bitcast<vec3<u32>>(vec3<i32>(_e556));
                let _e572 = ((((_e563.x * 1597334677u) ^ (_e563.y * 3812015801u)) ^ (_e563.z * 2798796415u)) * 1597334677u);
                let _e581 = bitcast<vec3<u32>>(vec3<i32>((_e556 + vec3<f32>(1f, 0f, 0f))));
                let _e590 = ((((_e581.x * 1597334677u) ^ (_e581.y * 3812015801u)) ^ (_e581.z * 2798796415u)) * 1597334677u);
                let _e601 = bitcast<vec3<u32>>(vec3<i32>((_e556 + vec3<f32>(0f, 1f, 0f))));
                let _e610 = ((((_e601.x * 1597334677u) ^ (_e601.y * 3812015801u)) ^ (_e601.z * 2798796415u)) * 1597334677u);
                let _e619 = bitcast<vec3<u32>>(vec3<i32>((_e556 + vec3<f32>(1f, 1f, 0f))));
                let _e628 = ((((_e619.x * 1597334677u) ^ (_e619.y * 3812015801u)) ^ (_e619.z * 2798796415u)) * 1597334677u);
                let _e640 = bitcast<vec3<u32>>(vec3<i32>((_e556 + vec3<f32>(0f, 0f, 1f))));
                let _e649 = ((((_e640.x * 1597334677u) ^ (_e640.y * 3812015801u)) ^ (_e640.z * 2798796415u)) * 1597334677u);
                let _e658 = bitcast<vec3<u32>>(vec3<i32>((_e556 + vec3<f32>(1f, 0f, 1f))));
                let _e667 = ((((_e658.x * 1597334677u) ^ (_e658.y * 3812015801u)) ^ (_e658.z * 2798796415u)) * 1597334677u);
                let _e677 = bitcast<vec3<u32>>(vec3<i32>((_e556 + vec3<f32>(0f, 1f, 1f))));
                let _e686 = ((((_e677.x * 1597334677u) ^ (_e677.y * 3812015801u)) ^ (_e677.z * 2798796415u)) * 1597334677u);
                let _e695 = bitcast<vec3<u32>>(vec3<i32>((_e556 + vec3<f32>(1f, 1f, 1f))));
                let _e704 = ((((_e695.x * 1597334677u) ^ (_e695.y * 3812015801u)) ^ (_e695.z * 2798796415u)) * 1597334677u);
                let _e717 = ((_e555 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e718 = floor(_e717);
                let _e719 = (_e717 - _e718);
                let _e723 = ((_e719 * _e719) * (vec3<f32>(3f, 3f, 3f) - (_e719 * 2f)));
                let _e725 = bitcast<vec3<u32>>(vec3<i32>(_e718));
                let _e734 = ((((_e725.x * 1597334677u) ^ (_e725.y * 3812015801u)) ^ (_e725.z * 2798796415u)) * 1597334677u);
                let _e743 = bitcast<vec3<u32>>(vec3<i32>((_e718 + vec3<f32>(1f, 0f, 0f))));
                let _e752 = ((((_e743.x * 1597334677u) ^ (_e743.y * 3812015801u)) ^ (_e743.z * 2798796415u)) * 1597334677u);
                let _e763 = bitcast<vec3<u32>>(vec3<i32>((_e718 + vec3<f32>(0f, 1f, 0f))));
                let _e772 = ((((_e763.x * 1597334677u) ^ (_e763.y * 3812015801u)) ^ (_e763.z * 2798796415u)) * 1597334677u);
                let _e781 = bitcast<vec3<u32>>(vec3<i32>((_e718 + vec3<f32>(1f, 1f, 0f))));
                let _e790 = ((((_e781.x * 1597334677u) ^ (_e781.y * 3812015801u)) ^ (_e781.z * 2798796415u)) * 1597334677u);
                let _e802 = bitcast<vec3<u32>>(vec3<i32>((_e718 + vec3<f32>(0f, 0f, 1f))));
                let _e811 = ((((_e802.x * 1597334677u) ^ (_e802.y * 3812015801u)) ^ (_e802.z * 2798796415u)) * 1597334677u);
                let _e820 = bitcast<vec3<u32>>(vec3<i32>((_e718 + vec3<f32>(1f, 0f, 1f))));
                let _e829 = ((((_e820.x * 1597334677u) ^ (_e820.y * 3812015801u)) ^ (_e820.z * 2798796415u)) * 1597334677u);
                let _e839 = bitcast<vec3<u32>>(vec3<i32>((_e718 + vec3<f32>(0f, 1f, 1f))));
                let _e848 = ((((_e839.x * 1597334677u) ^ (_e839.y * 3812015801u)) ^ (_e839.z * 2798796415u)) * 1597334677u);
                let _e857 = bitcast<vec3<u32>>(vec3<i32>((_e718 + vec3<f32>(1f, 1f, 1f))));
                let _e866 = ((((_e857.x * 1597334677u) ^ (_e857.y * 3812015801u)) ^ (_e857.z * 2798796415u)) * 1597334677u);
                let _e879 = mix(0.45f, 0.05f, _e537);
                phi_23957_ = smoothstep(-(_e879), _e879, ((_e551 + -24.45f) + ((((mix(mix(mix((f32(((_e572 ^ (_e572 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e590 ^ (_e590 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e561.x), mix((f32(((_e610 ^ (_e610 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e628 ^ (_e628 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e561.x), _e561.y), mix(mix((f32(((_e649 ^ (_e649 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e667 ^ (_e667 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e561.x), mix((f32(((_e686 ^ (_e686 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e704 ^ (_e704 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e561.x), _e561.y), _e561.z) * 0.65f) + (mix(mix(mix((f32(((_e734 ^ (_e734 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e752 ^ (_e752 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e723.x), mix((f32(((_e772 ^ (_e772 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e790 ^ (_e790 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e723.x), _e723.y), mix(mix((f32(((_e811 ^ (_e811 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e829 ^ (_e829 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e723.x), mix((f32(((_e848 ^ (_e848 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e866 ^ (_e866 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e723.x), _e723.y), _e723.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e537))));
                break;
            }
        }
        let _e888 = phi_23957_;
        let _e890 = local_28;
        let _e8818 = local_71;
        phi_24843_ = _e8818;
        phi_24778_ = _e888;
        phi_24269_ = mix(_e500, ((_e459 * _e890) * mix(vec3<f32>(1f, 1f, 1f), (_e464 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e888));
    }
    let _e898 = phi_24843_;
    let _e900 = phi_24778_;
    let _e902 = phi_24269_;
    let _e903 = global_10;
    let _e904 = normalize(_e903);
    let _e907 = global_9.member_6[3u];
    let _e908 = (_e907 < -0.5f);
    phi_24670_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_23971_ = _e455;
    phi_23963_ = _e904;
    if _e908 {
        let _e909 = textureSample(global_23, global_6, _e285);
        let _e910 = global_11;
        let _e911 = _e910.xyz;
        let _e914 = (_e911 - (_e904 * dot(_e904, _e911)));
        phi_23962_ = _e904;
        if (dot(_e914, _e914) > 0.000000000001f) {
            let _e917 = normalize(_e914);
            let _e920 = global_11[3u];
            phi_23962_ = normalize((((_e917 * ((_e909.x * 2f) - 1f)) + ((cross(_e904, _e917) * select(1f, -1f, (_e920 < 0f))) * ((_e909.y * 2f) - 1f))) + (_e904 * ((_e909.z * 2f) - 1f))));
        }
        let _e940 = phi_23962_;
        phi_23989_ = _e455;
        if _e303 {
            let _e941 = global_13;
            let _e942 = global_14;
            let _e943 = global_15;
            phi_23989_ = normalize((transpose(mat3x3<f32>(_e941, _e942, _e943)) * _e940));
        }
        let _e949 = phi_23989_;
        phi_24670_ = _e909;
        phi_23971_ = _e949;
        phi_23963_ = _e940;
    }
    let _e951 = phi_24670_;
    let _e953 = phi_23971_;
    let _e955 = phi_23963_;
    let _e958 = global_9.member_6[1u];
    let _e959 = (_e958 > 0.5f);
    if (_e959 && _e303) {
        let _e963 = global_9.member_7[1u];
        let _e966 = ((_e963 > 0.5f) && (_e963 < 1.5f));
        let _e968 = sign((_e953 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_24095_ = vec3<f32>(0f, 0f, 0f);
        if (_e453.x > 0f) {
            let _e971 = vec3(_e966);
            let _e972 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e971);
            let _e973 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e971);
            let _e975 = vec3<f32>(_e968.x, 0f, 0f);
            let _e978 = textureSampleGrad(global_16, global_6, _e451, _e449.xy, _e449.zw);
            let _e981 = global_9.member_6[2u];
            if (_e981 > 0.5f) {
                if (_e981 > 1.5f) {
                    phi_24044_ = _e978.xw;
                } else {
                    phi_24044_ = _e978.xy;
                }
                let _e987 = phi_24044_;
                let _e989 = ((_e987 * 2f) - vec2<f32>(1f, 1f));
                phi_24045_ = vec3<f32>(_e989.x, _e989.y, sqrt(clamp((1f - dot(_e989, _e989)), 0f, 1f)));
            } else {
                phi_24045_ = ((_e978.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1001 = phi_24045_;
            let _e1004 = global_9.member_4[2u];
            let _e1006 = (_e1001.xy * _e1004);
            let _e1011 = vec3<f32>(_e1006.x, _e1001.y, _e1001.z);
            let _e1021 = (vec3<f32>(dot(_e953, _e972), dot(_e953, _e973), dot(_e953, _e975)) + vec3<f32>(0f, 0f, 1f));
            let _e1022 = (vec3<f32>(_e1011.x, _e1006.y, _e1011.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1028 = (((_e1021 * dot(_e1021, _e1022)) / vec3(_e1021.z)) - _e1022);
            phi_24095_ = ((((_e972 * _e1028.x) + (_e973 * _e1028.y)) + (_e975 * _e1028.z)) * _e453.x);
        }
        let _e1039 = phi_24095_;
        phi_24144_ = _e1039;
        if (_e453.y > 0f) {
            let _e1043 = vec3((_e963 > 1.5f));
            let _e1044 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1043);
            let _e1045 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1043);
            let _e1047 = vec3<f32>(0f, _e968.y, 0f);
            let _e1050 = textureSampleGrad(global_16, global_6, _e447, _e445.xy, _e445.zw);
            let _e1053 = global_9.member_6[2u];
            if (_e1053 > 0.5f) {
                if (_e1053 > 1.5f) {
                    phi_24088_ = _e1050.xw;
                } else {
                    phi_24088_ = _e1050.xy;
                }
                let _e1059 = phi_24088_;
                let _e1061 = ((_e1059 * 2f) - vec2<f32>(1f, 1f));
                phi_24089_ = vec3<f32>(_e1061.x, _e1061.y, sqrt(clamp((1f - dot(_e1061, _e1061)), 0f, 1f)));
            } else {
                phi_24089_ = ((_e1050.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1073 = phi_24089_;
            let _e1076 = global_9.member_4[2u];
            let _e1078 = (_e1073.xy * _e1076);
            let _e1083 = vec3<f32>(_e1078.x, _e1073.y, _e1073.z);
            let _e1093 = (vec3<f32>(dot(_e953, _e1044), dot(_e953, _e1045), dot(_e953, _e1047)) + vec3<f32>(0f, 0f, 1f));
            let _e1094 = (vec3<f32>(_e1083.x, _e1078.y, _e1083.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1100 = (((_e1093 * dot(_e1093, _e1094)) / vec3(_e1093.z)) - _e1094);
            phi_24144_ = (_e1039 + ((((_e1044 * _e1100.x) + (_e1045 * _e1100.y)) + (_e1047 * _e1100.z)) * _e453.y));
        }
        let _e1112 = phi_24144_;
        phi_24145_ = _e1112;
        if (_e453.z > 0f) {
            let _e1115 = vec3(_e966);
            let _e1116 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1115);
            let _e1117 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1115);
            let _e1119 = vec3<f32>(0f, 0f, _e968.z);
            let _e1122 = textureSampleGrad(global_16, global_6, _e443, _e441.xy, _e441.zw);
            let _e1125 = global_9.member_6[2u];
            if (_e1125 > 0.5f) {
                if (_e1125 > 1.5f) {
                    phi_24137_ = _e1122.xw;
                } else {
                    phi_24137_ = _e1122.xy;
                }
                let _e1131 = phi_24137_;
                let _e1133 = ((_e1131 * 2f) - vec2<f32>(1f, 1f));
                phi_24138_ = vec3<f32>(_e1133.x, _e1133.y, sqrt(clamp((1f - dot(_e1133, _e1133)), 0f, 1f)));
            } else {
                phi_24138_ = ((_e1122.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1145 = phi_24138_;
            let _e1148 = global_9.member_4[2u];
            let _e1150 = (_e1145.xy * _e1148);
            let _e1155 = vec3<f32>(_e1150.x, _e1145.y, _e1145.z);
            let _e1165 = (vec3<f32>(dot(_e953, _e1116), dot(_e953, _e1117), dot(_e953, _e1119)) + vec3<f32>(0f, 0f, 1f));
            let _e1166 = (vec3<f32>(_e1155.x, _e1150.y, _e1155.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1172 = (((_e1165 * dot(_e1165, _e1166)) / vec3(_e1165.z)) - _e1166);
            phi_24145_ = (_e1112 + ((((_e1116 * _e1172.x) + (_e1117 * _e1172.y)) + (_e1119 * _e1172.z)) * _e453.z));
        }
        let _e1184 = phi_24145_;
        let _e1185 = global_13;
        let _e1186 = global_14;
        let _e1187 = global_15;
        let _e1190 = cross(_e1185, _e1186);
        phi_24149_ = normalize(((mat3x3<f32>(cross(_e1186, _e1187), cross(_e1187, _e1185), _e1190) * _e1184) * select(1f, -1f, (dot(_e1190, _e1187) < 0f))));
    } else {
        phi_24150_ = _e955;
        if _e959 {
            let _e1198 = global_11;
            let _e1199 = _e1198.xyz;
            let _e1202 = (_e1199 - (_e955 * dot(_e955, _e1199)));
            phi_24151_ = _e955;
            if (dot(_e1202, _e1202) > 0.000000000001f) {
                let _e1205 = normalize(_e1202);
                let _e1208 = global_11[3u];
                let _e1212 = textureSample(global_16, global_6, _e299);
                let _e1215 = global_9.member_6[2u];
                if (_e1215 > 0.5f) {
                    if (_e1215 > 1.5f) {
                        phi_23965_ = _e1212.xw;
                    } else {
                        phi_23965_ = _e1212.xy;
                    }
                    let _e1221 = phi_23965_;
                    let _e1223 = ((_e1221 * 2f) - vec2<f32>(1f, 1f));
                    phi_23966_ = vec3<f32>(_e1223.x, _e1223.y, sqrt(clamp((1f - dot(_e1223, _e1223)), 0f, 1f)));
                } else {
                    phi_23966_ = ((_e1212.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1235 = phi_23966_;
                let _e1238 = global_9.member_4[2u];
                let _e1240 = (_e1235.xy * _e1238);
                phi_24151_ = normalize((((_e1205 * _e1240.x) + ((cross(_e955, _e1205) * select(1f, -1f, (_e1208 < 0f))) * _e1240.y)) + (_e955 * _e1235.z)));
            }
            let _e1251 = phi_24151_;
            phi_24150_ = _e1251;
        }
        let _e1253 = phi_24150_;
        phi_24149_ = _e1253;
    }
    let _e1255 = phi_24149_;
    let _e1258 = global_9.member_5[3u];
    let _e1259 = (_e1258 > 0.5f);
    if _e1259 {
        let _e1262 = global_9.member_1[2u];
        phi_24146_ = clamp(_e1262, 0f, 1f);
    } else {
        phi_24146_ = 0f;
    }
    let _e1265 = phi_24146_;
    phi_4563_ = _e1259;
    if _e1259 {
        let _e1266 = global_28;
        phi_4563_ = !(_e1266);
    }
    let _e1269 = phi_4563_;
    phi_24920_ = _e1255;
    if (_e1269 && (_e1265 <= 0f)) {
        phi_24920_ = -(_e1255);
    }
    let _e1274 = phi_24920_;
    let _e1276 = global.member_4;
    let _e1278 = normalize(_e1276.xyz);
    let _e1280 = global.member_6;
    let _e1281 = _e1280.xyz;
    let _e1282 = global_18;
    let _e1283 = (_e1281 - _e1282);
    let _e1284 = normalize(_e1283);
    let _e1286 = normalize((_e1278 + _e1284));
    let _e1287 = global_28;
    let _e1289 = (_e904 * select(-1f, 1f, _e1287));
    let _e1291 = global_29[0u];
    let _e1292 = (_e1291 > 0.5f);
    let _e1295 = global.member_5[3u];
    phi_24973_ = 1f;
    phi_24901_ = _e902;
    if ((_e1295 > 0.5f) && _e1292) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1301 = global.member_21[0u];
                let _e1302 = i32(_e1301);
                let _e1304 = global.member_20;
                let _e1309 = global.member_20[3u];
                let _e1310 = (dot(_e1304.xyz, _e1282) + _e1309);
                phi_24152_ = 0i;
                loop {
                    let _e1312 = phi_24152_;
                    local_29 = _e1312;
                    local_30 = _e1312;
                    local_31 = _e1312;
                    local_32 = _e1312;
                    local_33 = _e1312;
                    local_34 = _e1312;
                    local_35 = _e1312;
                    local_40 = _e1312;
                    local_41 = _e1312;
                    local_42 = _e1312;
                    let _e1314 = (_e1312 < (_e1302 - 1i));
                    phi_7228_ = _e1314;
                    if _e1314 {
                        let _e1317 = global.member_16[_e1312];
                        phi_7228_ = (_e1310 > _e1317);
                    }
                    let _e1320 = phi_7228_;
                    if _e1320 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_24152_ = (_e1312 + 1i);
                    }
                }
                let _e1324 = local_29;
                let _e1326 = global.member_16[_e1324];
                if (_e1310 > _e1326) {
                    phi_24230_ = vec3<f32>(1f, 1f, 1f);
                    phi_24229_ = 1f;
                    break;
                }
                let _e1328 = dot(_e1289, _e1278);
                let _e1332 = sqrt(max((1f - (_e1328 * _e1328)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1336 = global.member_25[2u];
                        let _e1337 = (_e1336 <= 0f);
                        local_36 = _e1336;
                        local_43 = _e1337;
                        local_44 = _e1336;
                        if _e1337 {
                            let _e1340 = global.member_22[2u];
                            phi_24154_ = _e1340;
                            break;
                        }
                        let _e1343 = global.member_14[0i];
                        let _e1346 = local_30;
                        let _e1348 = global.member_14[_e1346];
                        let _e1368 = global.member_25[3u];
                        phi_24154_ = max((_e1368 * (length(vec3<f32>(_e1348[0].x, _e1348[1].x, _e1348[2].x)) / length(vec3<f32>(_e1343[0].x, _e1343[1].x, _e1343[2].x)))), min(_e1368, 1f));
                        break;
                    }
                }
                let _e1373 = phi_24154_;
                let _e1376 = local_31;
                let _e1378 = global.member_18[_e1376];
                let _e1383 = (_e1282 + (_e1289 * (_e1378 * (1f + (_e1373 * _e1332)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1387 = local_32;
                        let _e1389 = global.member_14[_e1387];
                        let _e1394 = (_e1389 * vec4<f32>(_e1383.x, _e1383.y, _e1383.z, 1f));
                        let _e1396 = (_e1394.x < 0f);
                        phi_7418_ = _e1396;
                        if !(_e1396) {
                            phi_7418_ = (_e1394.x > 1f);
                        }
                        let _e1400 = phi_7418_;
                        phi_7425_ = _e1400;
                        if !(_e1400) {
                            phi_7425_ = (_e1394.y < 0f);
                        }
                        let _e1405 = phi_7425_;
                        phi_7432_ = _e1405;
                        if !(_e1405) {
                            phi_7432_ = (_e1394.y > 1f);
                        }
                        let _e1410 = phi_7432_;
                        if _e1410 {
                            phi_24172_ = 1f;
                            break;
                        }
                        let _e1412 = local_33;
                        let _e1416 = local_34;
                        let _e1422 = global.member_23;
                        let _e1423 = _e1422.xy;
                        let _e1424 = (vec2<f32>(f32((_e1412 & 1i)), f32((_e1416 >> bitcast<u32>(1i)))) * _e1423);
                        let _e1429 = local_35;
                        let _e1431 = global.member_19[_e1429];
                        let _e1432 = (min(_e1394.z, 1f) - _e1431);
                        let _e1435 = (_e1424 + (_e1394.xy * _e1423));
                        let _e1437 = global.member_22;
                        let _e1438 = _e1437.xy;
                        let _e1439 = (_e1438 * 0.5f);
                        let _e1440 = (_e1424 + _e1439);
                        let _e1442 = ((_e1424 + _e1423) - _e1439);
                        let _e1447 = vec4<f32>(_e1440.x, _e1440.y, _e1442.x, _e1442.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1450 = local_36;
                                let _e1451 = i32(_e1450);
                                if (_e1451 > 0i) {
                                    let _e1454 = global_3;
                                    let _e1460 = (fract((52.982918f * fract(dot(_e1454.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_24171_ = vec2<f32>(cos(_e1460), sin(_e1460));
                                    phi_24169_ = 0f;
                                    phi_24168_ = 0f;
                                    phi_24167_ = 0i;
                                    loop {
                                        let _e1467 = phi_24171_;
                                        let _e1469 = phi_24169_;
                                        let _e1471 = phi_24168_;
                                        let _e1473 = phi_24167_;
                                        local_37 = _e1471;
                                        local_38 = _e1469;
                                        if (_e1473 < _e1451) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1477 = ((f32(_e1473) + 0.5f) * (1f / f32(_e1451)));
                                            let _e1481 = (1f - (0.5f * _e1477));
                                            let _e1486 = clamp((_e1435 + ((_e1467 * sqrt(_e1477)) * (_e1438 * _e1373))), _e1447.xy, _e1447.zw);
                                            let _e1491 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1486.x, _e1486.y, _e1432).xy, _e1432);
                                            phi_24171_ = vec2<f32>(((_e1467.x * -0.7373688f) - (_e1467.y * 0.6754903f)), ((_e1467.x * 0.6754903f) + (_e1467.y * -0.7373688f)));
                                            phi_24169_ = (_e1469 + _e1481);
                                            phi_24168_ = (_e1471 + (_e1481 * _e1491));
                                            phi_24167_ = (_e1473 + 1i);
                                        }
                                    }
                                    let _e1506 = local_37;
                                    let _e1508 = local_38;
                                    phi_24170_ = (_e1506 / _e1508);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1513 = global.member_22[2u];
                                        let _e1514 = i32(_e1513);
                                        if (_e1514 <= 0i) {
                                            let _e1518 = clamp(_e1435, _e1447.xy, _e1447.zw);
                                            let _e1523 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1518.x, _e1518.y, _e1432).xy, _e1432);
                                            phi_24166_ = _e1523;
                                            break;
                                        }
                                        let _e1525 = ((_e1435 / _e1438) + vec2<f32>(0.5f, 0.5f));
                                        let _e1526 = floor(_e1525);
                                        let _e1527 = (_e1525 - _e1526);
                                        let _e1529 = (_e1514 == 1i);
                                        if _e1529 {
                                            let _e1530 = (_e1527 * 2f);
                                            local_24[0i] = (vec2<f32>(3f, 3f) - _e1530);
                                            local_24[1i] = (vec2<f32>(1f, 1f) + _e1530);
                                            let _e1536 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(2f, 2f) - _e1527) / _e1536) - vec2<f32>(1f, 1f));
                                            let _e1540 = local_24[1i];
                                            local_25[1i] = ((_e1527 / _e1540) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1544 = (_e1527 * 3f);
                                            local_24[0i] = (vec2<f32>(4f, 4f) - _e1544);
                                            local_24[1i] = vec2<f32>(7f, 7f);
                                            local_24[2i] = (vec2<f32>(1f, 1f) + _e1544);
                                            let _e1552 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1527 * 2f)) / _e1552) - vec2<f32>(2f, 2f));
                                            let _e1557 = local_24[1i];
                                            local_25[1i] = ((vec2<f32>(3f, 3f) + _e1527) / _e1557);
                                            let _e1560 = local_24[2i];
                                            local_25[2i] = ((_e1527 / _e1560) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1565 = select(3i, 2i, _e1529);
                                        phi_24159_ = 0f;
                                        phi_24156_ = 0i;
                                        loop {
                                            let _e1567 = phi_24159_;
                                            let _e1569 = phi_24156_;
                                            local_39 = _e1567;
                                            if (_e1569 < _e1565) {
                                                phi_24165_ = _e1567;
                                                phi_24162_ = 0i;
                                                loop {
                                                    let _e1572 = phi_24165_;
                                                    let _e1574 = phi_24162_;
                                                    local_72 = _e1572;
                                                    if (_e1574 < _e1565) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1578 = local_25[_e1574][0u];
                                                        let _e1581 = local_25[_e1569][1u];
                                                        let _e1587 = clamp((_e1438 * ((_e1526 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1578, _e1581))), _e1447.xy, _e1447.zw);
                                                        let _e1590 = local_24[_e1574][0u];
                                                        let _e1593 = local_24[_e1569][1u];
                                                        let _e1599 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1587.x, _e1587.y, _e1432).xy, _e1432);
                                                        phi_24165_ = (_e1572 + ((_e1590 * _e1593) * _e1599));
                                                        phi_24162_ = (_e1574 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8865 = local_72;
                                                phi_24159_ = _e8865;
                                                phi_24156_ = (_e1569 + 1i);
                                            }
                                        }
                                        let _e1605 = local_39;
                                        phi_24166_ = (_e1605 * select(0.0069444445f, 0.0625f, _e1529));
                                        break;
                                    }
                                }
                                let _e1608 = phi_24166_;
                                phi_24170_ = _e1608;
                                break;
                            }
                        }
                        let _e1610 = phi_24170_;
                        phi_24172_ = _e1610;
                        break;
                    }
                }
                let _e1612 = phi_24172_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1614 = local_40;
                let _e1616 = local_26[_e1614];
                let _e1619 = local_41;
                let _e1621 = global.member_17[_e1619];
                phi_24227_ = _e1612;
                phi_24224_ = _e1616;
                if (_e1310 > _e1621) {
                    let _e1625 = ((_e1310 - _e1621) / (_e1326 - _e1621));
                    let _e1627 = local_42;
                    let _e1628 = (_e1627 + 1i);
                    if (_e1628 < _e1302) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1632 = local_43;
                                if _e1632 {
                                    let _e1635 = global.member_22[2u];
                                    phi_24183_ = _e1635;
                                    break;
                                }
                                let _e1638 = global.member_14[0i];
                                let _e1641 = global.member_14[_e1628];
                                let _e1661 = global.member_25[3u];
                                phi_24183_ = max((_e1661 * (length(vec3<f32>(_e1641[0].x, _e1641[1].x, _e1641[2].x)) / length(vec3<f32>(_e1638[0].x, _e1638[1].x, _e1638[2].x)))), min(_e1661, 1f));
                                break;
                            }
                        }
                        let _e1666 = phi_24183_;
                        let _e1669 = global.member_18[_e1628];
                        let _e1674 = (_e1282 + (_e1289 * (_e1669 * (1f + (_e1666 * _e1332)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1678 = global.member_14[_e1628];
                                let _e1683 = (_e1678 * vec4<f32>(_e1674.x, _e1674.y, _e1674.z, 1f));
                                let _e1685 = (_e1683.x < 0f);
                                phi_7897_ = _e1685;
                                if !(_e1685) {
                                    phi_7897_ = (_e1683.x > 1f);
                                }
                                let _e1689 = phi_7897_;
                                phi_7904_ = _e1689;
                                if !(_e1689) {
                                    phi_7904_ = (_e1683.y < 0f);
                                }
                                let _e1694 = phi_7904_;
                                phi_7911_ = _e1694;
                                if !(_e1694) {
                                    phi_7911_ = (_e1683.y > 1f);
                                }
                                let _e1699 = phi_7911_;
                                if _e1699 {
                                    phi_24202_ = 1f;
                                    break;
                                }
                                let _e1707 = global.member_23;
                                let _e1708 = _e1707.xy;
                                let _e1709 = (vec2<f32>(f32((_e1628 & 1i)), f32((_e1628 >> bitcast<u32>(1i)))) * _e1708);
                                let _e1714 = global.member_19[_e1628];
                                let _e1715 = (min(_e1683.z, 1f) - _e1714);
                                let _e1718 = (_e1709 + (_e1683.xy * _e1708));
                                let _e1720 = global.member_22;
                                let _e1721 = _e1720.xy;
                                let _e1722 = (_e1721 * 0.5f);
                                let _e1723 = (_e1709 + _e1722);
                                let _e1725 = ((_e1709 + _e1708) - _e1722);
                                let _e1730 = vec4<f32>(_e1723.x, _e1723.y, _e1725.x, _e1725.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1733 = local_44;
                                        let _e1734 = i32(_e1733);
                                        if (_e1734 > 0i) {
                                            let _e1737 = global_3;
                                            let _e1743 = (fract((52.982918f * fract(dot(_e1737.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_24201_ = vec2<f32>(cos(_e1743), sin(_e1743));
                                            phi_24199_ = 0f;
                                            phi_24198_ = 0f;
                                            phi_24197_ = 0i;
                                            loop {
                                                let _e1750 = phi_24201_;
                                                let _e1752 = phi_24199_;
                                                let _e1754 = phi_24198_;
                                                let _e1756 = phi_24197_;
                                                local_45 = _e1754;
                                                local_46 = _e1752;
                                                if (_e1756 < _e1734) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1760 = ((f32(_e1756) + 0.5f) * (1f / f32(_e1734)));
                                                    let _e1764 = (1f - (0.5f * _e1760));
                                                    let _e1769 = clamp((_e1718 + ((_e1750 * sqrt(_e1760)) * (_e1721 * _e1666))), _e1730.xy, _e1730.zw);
                                                    let _e1774 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1769.x, _e1769.y, _e1715).xy, _e1715);
                                                    phi_24201_ = vec2<f32>(((_e1750.x * -0.7373688f) - (_e1750.y * 0.6754903f)), ((_e1750.x * 0.6754903f) + (_e1750.y * -0.7373688f)));
                                                    phi_24199_ = (_e1752 + _e1764);
                                                    phi_24198_ = (_e1754 + (_e1764 * _e1774));
                                                    phi_24197_ = (_e1756 + 1i);
                                                }
                                            }
                                            let _e1789 = local_45;
                                            let _e1791 = local_46;
                                            phi_24200_ = (_e1789 / _e1791);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1796 = global.member_22[2u];
                                                let _e1797 = i32(_e1796);
                                                if (_e1797 <= 0i) {
                                                    let _e1801 = clamp(_e1718, _e1730.xy, _e1730.zw);
                                                    let _e1806 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1801.x, _e1801.y, _e1715).xy, _e1715);
                                                    phi_24196_ = _e1806;
                                                    break;
                                                }
                                                let _e1808 = ((_e1718 / _e1721) + vec2<f32>(0.5f, 0.5f));
                                                let _e1809 = floor(_e1808);
                                                let _e1810 = (_e1808 - _e1809);
                                                let _e1812 = (_e1797 == 1i);
                                                if _e1812 {
                                                    let _e1813 = (_e1810 * 2f);
                                                    local_22[0i] = (vec2<f32>(3f, 3f) - _e1813);
                                                    local_22[1i] = (vec2<f32>(1f, 1f) + _e1813);
                                                    let _e1819 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(2f, 2f) - _e1810) / _e1819) - vec2<f32>(1f, 1f));
                                                    let _e1823 = local_22[1i];
                                                    local_23[1i] = ((_e1810 / _e1823) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1827 = (_e1810 * 3f);
                                                    local_22[0i] = (vec2<f32>(4f, 4f) - _e1827);
                                                    local_22[1i] = vec2<f32>(7f, 7f);
                                                    local_22[2i] = (vec2<f32>(1f, 1f) + _e1827);
                                                    let _e1835 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1810 * 2f)) / _e1835) - vec2<f32>(2f, 2f));
                                                    let _e1840 = local_22[1i];
                                                    local_23[1i] = ((vec2<f32>(3f, 3f) + _e1810) / _e1840);
                                                    let _e1843 = local_22[2i];
                                                    local_23[2i] = ((_e1810 / _e1843) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1848 = select(3i, 2i, _e1812);
                                                phi_24189_ = 0f;
                                                phi_24186_ = 0i;
                                                loop {
                                                    let _e1850 = phi_24189_;
                                                    let _e1852 = phi_24186_;
                                                    local_47 = _e1850;
                                                    if (_e1852 < _e1848) {
                                                        phi_24195_ = _e1850;
                                                        phi_24192_ = 0i;
                                                        loop {
                                                            let _e1855 = phi_24195_;
                                                            let _e1857 = phi_24192_;
                                                            local_73 = _e1855;
                                                            if (_e1857 < _e1848) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1861 = local_23[_e1857][0u];
                                                                let _e1864 = local_23[_e1852][1u];
                                                                let _e1870 = clamp((_e1721 * ((_e1809 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1861, _e1864))), _e1730.xy, _e1730.zw);
                                                                let _e1873 = local_22[_e1857][0u];
                                                                let _e1876 = local_22[_e1852][1u];
                                                                let _e1882 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1870.x, _e1870.y, _e1715).xy, _e1715);
                                                                phi_24195_ = (_e1855 + ((_e1873 * _e1876) * _e1882));
                                                                phi_24192_ = (_e1857 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8890 = local_73;
                                                        phi_24189_ = _e8890;
                                                        phi_24186_ = (_e1852 + 1i);
                                                    }
                                                }
                                                let _e1888 = local_47;
                                                phi_24196_ = (_e1888 * select(0.0069444445f, 0.0625f, _e1812));
                                                break;
                                            }
                                        }
                                        let _e1891 = phi_24196_;
                                        phi_24200_ = _e1891;
                                        break;
                                    }
                                }
                                let _e1893 = phi_24200_;
                                phi_24202_ = _e1893;
                                break;
                            }
                        }
                        let _e1895 = phi_24202_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1898 = local_27[_e1628];
                        phi_24228_ = mix(_e1612, _e1895, _e1625);
                        phi_24225_ = mix(_e1616, _e1898, vec3(_e1625));
                    } else {
                        phi_24228_ = mix(_e1612, 1f, _e1625);
                        phi_24225_ = _e1616;
                    }
                    let _e1903 = phi_24228_;
                    let _e1905 = phi_24225_;
                    phi_24227_ = _e1903;
                    phi_24224_ = _e1905;
                }
                let _e1907 = phi_24227_;
                let _e1909 = phi_24224_;
                let _e1912 = global.member_22[3u];
                phi_24230_ = select(vec3<f32>(1f, 1f, 1f), _e1909, vec3((_e1912 > 0.5f)));
                phi_24229_ = _e1907;
                break;
            }
        }
        let _e1917 = phi_24230_;
        let _e1919 = phi_24229_;
        phi_24973_ = _e1919;
        phi_24901_ = (_e902 * _e1917);
    }
    let _e1922 = phi_24973_;
    let _e1924 = phi_24901_;
    let _e1926 = global.member_5;
    let _e1930 = global.member_4[3u];
    let _e1931 = (_e1926.xyz * _e1930);
    let _e1932 = (_e907 > 0.5f);
    if _e1932 {
        phi_24617_ = 1f;
    } else {
        let _e1935 = global_9.member_4[3u];
        if _e303 {
            phi_24528_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e453.x > 0f) {
                let _e1940 = textureSampleGrad(global_23, global_6, _e451, _e449.xy, _e449.zw);
                phi_24528_ = (_e1940 * _e453.x);
            }
            let _e1943 = phi_24528_;
            phi_24614_ = _e1943;
            if (_e453.y > 0f) {
                let _e1948 = textureSampleGrad(global_23, global_6, _e447, _e445.xy, _e445.zw);
                phi_24614_ = (_e1943 + (_e1948 * _e453.y));
            }
            let _e1952 = phi_24614_;
            phi_24615_ = _e1952;
            if (_e453.z > 0f) {
                let _e1957 = textureSampleGrad(global_23, global_6, _e443, _e441.xy, _e441.zw);
                phi_24615_ = (_e1952 + (_e1957 * _e453.z));
            }
            let _e1961 = phi_24615_;
            phi_24616_ = _e1961;
        } else {
            let _e1962 = textureSample(global_23, global_6, _e299);
            phi_24616_ = _e1962;
        }
        let _e1964 = phi_24616_;
        phi_24617_ = (1f + (_e1935 * (_e1964.x - 1f)));
    }
    let _e1970 = phi_24617_;
    phi_24715_ = _e1970;
    if _e908 {
        let _e1973 = global_9.member_4[3u];
        if _e303 {
            phi_24642_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e453.x > 0f) {
                let _e1978 = textureSampleGrad(global_30, global_6, _e451, _e449.xy, _e449.zw);
                phi_24642_ = (_e1978 * _e453.x);
            }
            let _e1981 = phi_24642_;
            phi_24654_ = _e1981;
            if (_e453.y > 0f) {
                let _e1986 = textureSampleGrad(global_30, global_6, _e447, _e445.xy, _e445.zw);
                phi_24654_ = (_e1981 + (_e1986 * _e453.y));
            }
            let _e1990 = phi_24654_;
            phi_24655_ = _e1990;
            if (_e453.z > 0f) {
                let _e1995 = textureSampleGrad(global_30, global_6, _e443, _e441.xy, _e441.zw);
                phi_24655_ = (_e1990 + (_e1995 * _e453.z));
            }
            let _e1999 = phi_24655_;
            phi_24656_ = _e1999;
        } else {
            let _e2000 = textureSample(global_30, global_6, _e299);
            phi_24656_ = _e2000;
        }
        let _e2002 = phi_24656_;
        phi_24715_ = ((1f + (_e1973 * (_e2002.x - 1f))) * _e951.w);
    }
    let _e2010 = phi_24715_;
    let _e2012 = global_11[3u];
    let _e2013 = abs(_e2012);
    phi_25075_ = _e2010;
    if (_e2013 > 0f) {
        phi_25075_ = (_e2010 * min(_e2013, 1f));
    }
    let _e2018 = phi_25075_;
    if !(_e1259) {
        let _e2020 = dot(_e1274, _e1278);
        let _e2027 = global_9.member_1[3u];
        let _e2031 = global_9.member_1[2u];
        let _e2038 = global.member_29[0u];
        let _e2039 = (_e2038 > 0.5f);
        if _e2039 {
            let _e2041 = global.member_29;
            let _e2048 = ((_e2041.z * _e1274.x) - (_e2041.w * _e1274.z));
            let _e2052 = ((_e2041.w * _e1274.x) + (_e2041.z * _e1274.z));
            let _e2056 = (1.092548f * _e2048);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1274.y), (0.488603f * _e2052), (0.488603f * _e2048), (_e2056 * _e1274.y), ((1.092548f * _e1274.y) * _e2052), (0.315392f * (((3f * _e2052) * _e2052) - 1f)), (_e2056 * _e2052), (0.546274f * ((_e2048 * _e2048) - (_e1274.y * _e1274.y))));
            phi_25632_ = vec3<f32>(0f, 0f, 0f);
            phi_25631_ = 0i;
            loop {
                let _e2071 = phi_25632_;
                let _e2073 = phi_25631_;
                local_48 = _e2071;
                if (_e2073 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2077 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2073, 0i)), 0i);
                    let _e2080 = local_21[_e2073];
                    phi_25632_ = (_e2071 + (_e2077.xyz * _e2080));
                    phi_25631_ = (_e2073 + 1i);
                }
            }
            let _e2085 = local_48;
            let _e2089 = global.member_29[1u];
            phi_25633_ = (max(_e2085, vec3<f32>(0f, 0f, 0f)) * _e2089);
        } else {
            let _e2092 = global.member_9;
            let _e2095 = global.member_8;
            let _e2104 = global.member_8[3u];
            phi_25633_ = (mix(_e2092.xyz, _e2095.xyz, vec3(((_e1274.y * 0.5f) + 0.5f))) * _e2104);
        }
        let _e2107 = phi_25633_;
        let _e2113 = ((_e1924 * ((_e2107 * _e2018) + ((_e1931 * max(_e2020, 0f)) * _e1922))) + ((_e1931 * ((pow(max(dot(_e1274, _e1286), 0f), _e2027) * _e2031) * step(0f, _e2020))) * _e1922));
        let _e2116 = global.member_34[1u];
        phi_25660_ = _e2113;
        if (_e2116 > 0.5f) {
            if _e2039 {
                let _e2119 = global.member_29;
                let _e2126 = ((_e2119.z * _e1274.x) - (_e2119.w * _e1274.z));
                let _e2130 = ((_e2119.w * _e1274.x) + (_e2119.z * _e1274.z));
                let _e2134 = (1.092548f * _e2126);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1274.y), (0.488603f * _e2130), (0.488603f * _e2126), (_e2134 * _e1274.y), ((1.092548f * _e1274.y) * _e2130), (0.315392f * (((3f * _e2130) * _e2130) - 1f)), (_e2134 * _e2130), (0.546274f * ((_e2126 * _e2126) - (_e1274.y * _e1274.y))));
                phi_25643_ = vec3<f32>(0f, 0f, 0f);
                phi_25642_ = 0i;
                loop {
                    let _e2149 = phi_25643_;
                    let _e2151 = phi_25642_;
                    local_49 = _e2149;
                    if (_e2151 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2155 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2151, 0i)), 0i);
                        let _e2158 = local_20[_e2151];
                        phi_25643_ = (_e2149 + (_e2155.xyz * _e2158));
                        phi_25642_ = (_e2151 + 1i);
                    }
                }
                let _e2163 = local_49;
                let _e2167 = global.member_29[1u];
                phi_25644_ = (max(_e2163, vec3<f32>(0f, 0f, 0f)) * _e2167);
            } else {
                let _e2170 = global.member_9;
                let _e2173 = global.member_8;
                let _e2182 = global.member_8[3u];
                phi_25644_ = (mix(_e2170.xyz, _e2173.xyz, vec3(((_e1274.y * 0.5f) + 0.5f))) * _e2182);
            }
            let _e2185 = phi_25644_;
            let _e2189 = global.member_34[0u];
            phi_25650_ = _e2185;
            phi_25649_ = 0i;
            loop {
                let _e2192 = phi_25650_;
                let _e2194 = phi_25649_;
                local_50 = _e2192;
                if (_e2194 < i32(_e2116)) {
                    let _e2197 = (8i * (i32(_e2189) + _e2194));
                    let _e2201 = global_4.member[(_e2197 + 3i)];
                    let _e2202 = bitcast<vec4<f32>>(_e2201);
                    let _e2205 = global_4.member[_e2197];
                    let _e2206 = bitcast<vec4<f32>>(_e2205);
                    let _e2210 = global_4.member[(_e2197 + 1i)];
                    let _e2211 = bitcast<vec4<f32>>(_e2210);
                    let _e2215 = global_4.member[(_e2197 + 2i)];
                    let _e2216 = bitcast<vec4<f32>>(_e2215);
                    let _e2217 = _e2206.xyz;
                    let _e2221 = _e2211.xyz;
                    let _e2225 = _e2216.xyz;
                    let _e2229 = vec3<f32>((dot(_e2217, _e1282) + _e2206.w), (dot(_e2221, _e1282) + _e2211.w), (dot(_e2225, _e1282) + _e2216.w));
                    let _e2230 = _e2202.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2234 = (_e2230 - abs(_e2229));
                            let _e2239 = min(_e2234.x, min(_e2234.y, _e2234.z));
                            if (_e2239 <= 0f) {
                                phi_25949_ = 0f;
                                break;
                            }
                            if (_e2202.w <= 0f) {
                                phi_25949_ = 1f;
                                break;
                            }
                            let _e2243 = min((_e2239 / _e2202.w), 1f);
                            phi_25949_ = ((_e2243 * _e2243) * (3f - (2f * _e2243)));
                            break;
                        }
                    }
                    let _e2249 = phi_25949_;
                    if (_e2249 <= 0f) {
                        phi_25986_ = _e2192;
                        continue;
                    }
                    let _e2254 = global_4.member[(_e2197 + 4i)];
                    let _e2256 = bitcast<vec4<f32>>(_e2254).xyz;
                    let _e2260 = global_4.member[(_e2197 + 5i)];
                    let _e2261 = bitcast<vec4<f32>>(_e2260);
                    let _e2266 = global_4.member[(_e2197 + 6i)][0u];
                    let _e2267 = bitcast<i32>(_e2266);
                    let _e2268 = dot(_e2217, _e1274);
                    let _e2269 = dot(_e2221, _e1274);
                    let _e2270 = dot(_e2225, _e1274);
                    let _e2271 = vec3<f32>(_e2268, _e2269, _e2270);
                    let _e2277 = ((_e1282 + (_e1274 * _e2261.x)) + (_e1284 * _e2261.y));
                    let _e2292 = clamp(((((vec3<f32>((dot(_e2217, _e2277) + _e2206.w), (dot(_e2221, _e2277) + _e2211.w), (dot(_e2225, _e2277) + _e2216.w)) + _e2230) / max((_e2230 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2256) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2256 - vec3<f32>(1f, 1f, 1f)));
                    let _e2293 = vec3<i32>(_e2256);
                    let _e2297 = min(vec3<i32>(_e2292), max((_e2293 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2299 = (_e2292 - vec3<f32>(_e2297));
                    let _e2300 = (0.488603f * _e2269);
                    let _e2301 = (0.488603f * _e2270);
                    let _e2302 = (0.488603f * _e2268);
                    let _e2303 = (1.092548f * _e2268);
                    let _e2304 = (_e2303 * _e2269);
                    let _e2306 = ((1.092548f * _e2269) * _e2270);
                    let _e2310 = (0.315392f * (((3f * _e2270) * _e2270) - 1f));
                    let _e2311 = (_e2303 * _e2270);
                    let _e2315 = (0.546274f * ((_e2268 * _e2268) - (_e2269 * _e2269)));
                    let _e2316 = (_e2293 - vec3<i32>(1i, 1i, 1i));
                    let _e2317 = min(_e2297, _e2316);
                    let _e2328 = (_e2267 + ((_e2317.x + (_e2293.x * (_e2317.y + (_e2293.y * _e2317.z)))) * 4i));
                    let _e2329 = (vec3<f32>(1f, 1f, 1f) - _e2299);
                    let _e2336 = ((((((vec3<f32>(_e2317) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2256) * _e2230) * 2f) - _e2230) - _e2229);
                    let _e2342 = (dot((_e2336 * inverseSqrt(max(dot(_e2336, _e2336), 0.0000000001f))), _e2271) + 1f);
                    let _e2345 = (_e2329.x * _e2329.y);
                    let _e2352 = (_e2328 + 3i);
                    let _e2356 = global_4.member[_e2352][1u];
                    let _e2361 = (((_e2345 * _e2329.z) * ((0.25f * (_e2342 * _e2342)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2356).y > 0.5f)));
                    let _e2364 = global_4.member[_e2328];
                    let _e2368 = global_4.member[(_e2328 + 1i)];
                    let _e2372 = global_4.member[(_e2328 + 2i)];
                    let _e2375 = global_4.member[_e2352];
                    let _e2377 = unpack2x16float(_e2364.x);
                    let _e2379 = unpack2x16float(_e2364.y);
                    let _e2381 = unpack2x16float(_e2364.z);
                    let _e2383 = unpack2x16float(_e2364.w);
                    let _e2385 = unpack2x16float(_e2368.x);
                    let _e2387 = unpack2x16float(_e2368.y);
                    let _e2389 = unpack2x16float(_e2368.z);
                    let _e2391 = unpack2x16float(_e2368.w);
                    let _e2393 = unpack2x16float(_e2372.x);
                    let _e2395 = unpack2x16float(_e2372.y);
                    let _e2397 = unpack2x16float(_e2372.z);
                    let _e2399 = unpack2x16float(_e2372.w);
                    let _e2401 = unpack2x16float(_e2375.x);
                    let _e2457 = ((((((((((vec3<f32>(_e2377.x, _e2377.y, _e2379.x) * 0.282095f) + (vec3<f32>(_e2379.y, _e2381.x, _e2381.y) * _e2300)) + (vec3<f32>(_e2383.x, _e2383.y, _e2385.x) * _e2301)) + (vec3<f32>(_e2385.y, _e2387.x, _e2387.y) * _e2302)) + (vec3<f32>(_e2389.x, _e2389.y, _e2391.x) * _e2304)) + (vec3<f32>(_e2391.y, _e2393.x, _e2393.y) * _e2306)) + (vec3<f32>(_e2395.x, _e2395.y, _e2397.x) * _e2310)) + (vec3<f32>(_e2397.y, _e2399.x, _e2399.y) * _e2311)) + (vec3<f32>(_e2401.x, _e2401.y, unpack2x16float(_e2375.y).x) * _e2315)) * _e2361);
                    let _e2463 = min((_e2297 + vec3<i32>(1i, 0i, 0i)), _e2316);
                    let _e2472 = (_e2267 + ((_e2463.x + (_e2293.x * (_e2463.y + (_e2293.y * _e2463.z)))) * 4i));
                    let _e2479 = ((((((vec3<f32>(_e2463) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2256) * _e2230) * 2f) - _e2230) - _e2229);
                    let _e2485 = (dot((_e2479 * inverseSqrt(max(dot(_e2479, _e2479), 0.0000000001f))), _e2271) + 1f);
                    let _e2487 = (_e2299.x * _e2329.y);
                    let _e2493 = (_e2472 + 3i);
                    let _e2497 = global_4.member[_e2493][1u];
                    let _e2502 = (((_e2487 * _e2329.z) * ((0.25f * (_e2485 * _e2485)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2497).y > 0.5f)));
                    let _e2505 = global_4.member[_e2472];
                    let _e2509 = global_4.member[(_e2472 + 1i)];
                    let _e2513 = global_4.member[(_e2472 + 2i)];
                    let _e2516 = global_4.member[_e2493];
                    let _e2518 = unpack2x16float(_e2505.x);
                    let _e2520 = unpack2x16float(_e2505.y);
                    let _e2522 = unpack2x16float(_e2505.z);
                    let _e2524 = unpack2x16float(_e2505.w);
                    let _e2526 = unpack2x16float(_e2509.x);
                    let _e2528 = unpack2x16float(_e2509.y);
                    let _e2530 = unpack2x16float(_e2509.z);
                    let _e2532 = unpack2x16float(_e2509.w);
                    let _e2534 = unpack2x16float(_e2513.x);
                    let _e2536 = unpack2x16float(_e2513.y);
                    let _e2538 = unpack2x16float(_e2513.z);
                    let _e2540 = unpack2x16float(_e2513.w);
                    let _e2542 = unpack2x16float(_e2516.x);
                    let _e2598 = ((((((((((vec3<f32>(_e2518.x, _e2518.y, _e2520.x) * 0.282095f) + (vec3<f32>(_e2520.y, _e2522.x, _e2522.y) * _e2300)) + (vec3<f32>(_e2524.x, _e2524.y, _e2526.x) * _e2301)) + (vec3<f32>(_e2526.y, _e2528.x, _e2528.y) * _e2302)) + (vec3<f32>(_e2530.x, _e2530.y, _e2532.x) * _e2304)) + (vec3<f32>(_e2532.y, _e2534.x, _e2534.y) * _e2306)) + (vec3<f32>(_e2536.x, _e2536.y, _e2538.x) * _e2310)) + (vec3<f32>(_e2538.y, _e2540.x, _e2540.y) * _e2311)) + (vec3<f32>(_e2542.x, _e2542.y, unpack2x16float(_e2516.y).x) * _e2315)) * _e2502);
                    let _e2605 = min((_e2297 + vec3<i32>(0i, 1i, 0i)), _e2316);
                    let _e2614 = (_e2267 + ((_e2605.x + (_e2293.x * (_e2605.y + (_e2293.y * _e2605.z)))) * 4i));
                    let _e2621 = ((((((vec3<f32>(_e2605) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2256) * _e2230) * 2f) - _e2230) - _e2229);
                    let _e2627 = (dot((_e2621 * inverseSqrt(max(dot(_e2621, _e2621), 0.0000000001f))), _e2271) + 1f);
                    let _e2629 = (_e2329.x * _e2299.y);
                    let _e2635 = (_e2614 + 3i);
                    let _e2639 = global_4.member[_e2635][1u];
                    let _e2644 = (((_e2629 * _e2329.z) * ((0.25f * (_e2627 * _e2627)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2639).y > 0.5f)));
                    let _e2647 = global_4.member[_e2614];
                    let _e2651 = global_4.member[(_e2614 + 1i)];
                    let _e2655 = global_4.member[(_e2614 + 2i)];
                    let _e2658 = global_4.member[_e2635];
                    let _e2660 = unpack2x16float(_e2647.x);
                    let _e2662 = unpack2x16float(_e2647.y);
                    let _e2664 = unpack2x16float(_e2647.z);
                    let _e2666 = unpack2x16float(_e2647.w);
                    let _e2668 = unpack2x16float(_e2651.x);
                    let _e2670 = unpack2x16float(_e2651.y);
                    let _e2672 = unpack2x16float(_e2651.z);
                    let _e2674 = unpack2x16float(_e2651.w);
                    let _e2676 = unpack2x16float(_e2655.x);
                    let _e2678 = unpack2x16float(_e2655.y);
                    let _e2680 = unpack2x16float(_e2655.z);
                    let _e2682 = unpack2x16float(_e2655.w);
                    let _e2684 = unpack2x16float(_e2658.x);
                    let _e2740 = ((((((((((vec3<f32>(_e2660.x, _e2660.y, _e2662.x) * 0.282095f) + (vec3<f32>(_e2662.y, _e2664.x, _e2664.y) * _e2300)) + (vec3<f32>(_e2666.x, _e2666.y, _e2668.x) * _e2301)) + (vec3<f32>(_e2668.y, _e2670.x, _e2670.y) * _e2302)) + (vec3<f32>(_e2672.x, _e2672.y, _e2674.x) * _e2304)) + (vec3<f32>(_e2674.y, _e2676.x, _e2676.y) * _e2306)) + (vec3<f32>(_e2678.x, _e2678.y, _e2680.x) * _e2310)) + (vec3<f32>(_e2680.y, _e2682.x, _e2682.y) * _e2311)) + (vec3<f32>(_e2684.x, _e2684.y, unpack2x16float(_e2658.y).x) * _e2315)) * _e2644);
                    let _e2747 = min((_e2297 + vec3<i32>(1i, 1i, 0i)), _e2316);
                    let _e2756 = (_e2267 + ((_e2747.x + (_e2293.x * (_e2747.y + (_e2293.y * _e2747.z)))) * 4i));
                    let _e2763 = ((((((vec3<f32>(_e2747) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2256) * _e2230) * 2f) - _e2230) - _e2229);
                    let _e2769 = (dot((_e2763 * inverseSqrt(max(dot(_e2763, _e2763), 0.0000000001f))), _e2271) + 1f);
                    let _e2770 = (_e2299.x * _e2299.y);
                    let _e2776 = (_e2756 + 3i);
                    let _e2780 = global_4.member[_e2776][1u];
                    let _e2785 = (((_e2770 * _e2329.z) * ((0.25f * (_e2769 * _e2769)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2780).y > 0.5f)));
                    let _e2788 = global_4.member[_e2756];
                    let _e2792 = global_4.member[(_e2756 + 1i)];
                    let _e2796 = global_4.member[(_e2756 + 2i)];
                    let _e2799 = global_4.member[_e2776];
                    let _e2801 = unpack2x16float(_e2788.x);
                    let _e2803 = unpack2x16float(_e2788.y);
                    let _e2805 = unpack2x16float(_e2788.z);
                    let _e2807 = unpack2x16float(_e2788.w);
                    let _e2809 = unpack2x16float(_e2792.x);
                    let _e2811 = unpack2x16float(_e2792.y);
                    let _e2813 = unpack2x16float(_e2792.z);
                    let _e2815 = unpack2x16float(_e2792.w);
                    let _e2817 = unpack2x16float(_e2796.x);
                    let _e2819 = unpack2x16float(_e2796.y);
                    let _e2821 = unpack2x16float(_e2796.z);
                    let _e2823 = unpack2x16float(_e2796.w);
                    let _e2825 = unpack2x16float(_e2799.x);
                    let _e2881 = ((((((((((vec3<f32>(_e2801.x, _e2801.y, _e2803.x) * 0.282095f) + (vec3<f32>(_e2803.y, _e2805.x, _e2805.y) * _e2300)) + (vec3<f32>(_e2807.x, _e2807.y, _e2809.x) * _e2301)) + (vec3<f32>(_e2809.y, _e2811.x, _e2811.y) * _e2302)) + (vec3<f32>(_e2813.x, _e2813.y, _e2815.x) * _e2304)) + (vec3<f32>(_e2815.y, _e2817.x, _e2817.y) * _e2306)) + (vec3<f32>(_e2819.x, _e2819.y, _e2821.x) * _e2310)) + (vec3<f32>(_e2821.y, _e2823.x, _e2823.y) * _e2311)) + (vec3<f32>(_e2825.x, _e2825.y, unpack2x16float(_e2799.y).x) * _e2315)) * _e2785);
                    let _e2888 = min((_e2297 + vec3<i32>(0i, 0i, 1i)), _e2316);
                    let _e2897 = (_e2267 + ((_e2888.x + (_e2293.x * (_e2888.y + (_e2293.y * _e2888.z)))) * 4i));
                    let _e2904 = ((((((vec3<f32>(_e2888) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2256) * _e2230) * 2f) - _e2230) - _e2229);
                    let _e2910 = (dot((_e2904 * inverseSqrt(max(dot(_e2904, _e2904), 0.0000000001f))), _e2271) + 1f);
                    let _e2917 = (_e2897 + 3i);
                    let _e2921 = global_4.member[_e2917][1u];
                    let _e2926 = (((_e2345 * _e2299.z) * ((0.25f * (_e2910 * _e2910)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2921).y > 0.5f)));
                    let _e2929 = global_4.member[_e2897];
                    let _e2933 = global_4.member[(_e2897 + 1i)];
                    let _e2937 = global_4.member[(_e2897 + 2i)];
                    let _e2940 = global_4.member[_e2917];
                    let _e2942 = unpack2x16float(_e2929.x);
                    let _e2944 = unpack2x16float(_e2929.y);
                    let _e2946 = unpack2x16float(_e2929.z);
                    let _e2948 = unpack2x16float(_e2929.w);
                    let _e2950 = unpack2x16float(_e2933.x);
                    let _e2952 = unpack2x16float(_e2933.y);
                    let _e2954 = unpack2x16float(_e2933.z);
                    let _e2956 = unpack2x16float(_e2933.w);
                    let _e2958 = unpack2x16float(_e2937.x);
                    let _e2960 = unpack2x16float(_e2937.y);
                    let _e2962 = unpack2x16float(_e2937.z);
                    let _e2964 = unpack2x16float(_e2937.w);
                    let _e2966 = unpack2x16float(_e2940.x);
                    let _e3022 = ((((((((((vec3<f32>(_e2942.x, _e2942.y, _e2944.x) * 0.282095f) + (vec3<f32>(_e2944.y, _e2946.x, _e2946.y) * _e2300)) + (vec3<f32>(_e2948.x, _e2948.y, _e2950.x) * _e2301)) + (vec3<f32>(_e2950.y, _e2952.x, _e2952.y) * _e2302)) + (vec3<f32>(_e2954.x, _e2954.y, _e2956.x) * _e2304)) + (vec3<f32>(_e2956.y, _e2958.x, _e2958.y) * _e2306)) + (vec3<f32>(_e2960.x, _e2960.y, _e2962.x) * _e2310)) + (vec3<f32>(_e2962.y, _e2964.x, _e2964.y) * _e2311)) + (vec3<f32>(_e2966.x, _e2966.y, unpack2x16float(_e2940.y).x) * _e2315)) * _e2926);
                    let _e3029 = min((_e2297 + vec3<i32>(1i, 0i, 1i)), _e2316);
                    let _e3038 = (_e2267 + ((_e3029.x + (_e2293.x * (_e3029.y + (_e2293.y * _e3029.z)))) * 4i));
                    let _e3045 = ((((((vec3<f32>(_e3029) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2256) * _e2230) * 2f) - _e2230) - _e2229);
                    let _e3051 = (dot((_e3045 * inverseSqrt(max(dot(_e3045, _e3045), 0.0000000001f))), _e2271) + 1f);
                    let _e3057 = (_e3038 + 3i);
                    let _e3061 = global_4.member[_e3057][1u];
                    let _e3066 = (((_e2487 * _e2299.z) * ((0.25f * (_e3051 * _e3051)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3061).y > 0.5f)));
                    let _e3069 = global_4.member[_e3038];
                    let _e3073 = global_4.member[(_e3038 + 1i)];
                    let _e3077 = global_4.member[(_e3038 + 2i)];
                    let _e3080 = global_4.member[_e3057];
                    let _e3082 = unpack2x16float(_e3069.x);
                    let _e3084 = unpack2x16float(_e3069.y);
                    let _e3086 = unpack2x16float(_e3069.z);
                    let _e3088 = unpack2x16float(_e3069.w);
                    let _e3090 = unpack2x16float(_e3073.x);
                    let _e3092 = unpack2x16float(_e3073.y);
                    let _e3094 = unpack2x16float(_e3073.z);
                    let _e3096 = unpack2x16float(_e3073.w);
                    let _e3098 = unpack2x16float(_e3077.x);
                    let _e3100 = unpack2x16float(_e3077.y);
                    let _e3102 = unpack2x16float(_e3077.z);
                    let _e3104 = unpack2x16float(_e3077.w);
                    let _e3106 = unpack2x16float(_e3080.x);
                    let _e3162 = ((((((((((vec3<f32>(_e3082.x, _e3082.y, _e3084.x) * 0.282095f) + (vec3<f32>(_e3084.y, _e3086.x, _e3086.y) * _e2300)) + (vec3<f32>(_e3088.x, _e3088.y, _e3090.x) * _e2301)) + (vec3<f32>(_e3090.y, _e3092.x, _e3092.y) * _e2302)) + (vec3<f32>(_e3094.x, _e3094.y, _e3096.x) * _e2304)) + (vec3<f32>(_e3096.y, _e3098.x, _e3098.y) * _e2306)) + (vec3<f32>(_e3100.x, _e3100.y, _e3102.x) * _e2310)) + (vec3<f32>(_e3102.y, _e3104.x, _e3104.y) * _e2311)) + (vec3<f32>(_e3106.x, _e3106.y, unpack2x16float(_e3080.y).x) * _e2315)) * _e3066);
                    let _e3169 = min((_e2297 + vec3<i32>(0i, 1i, 1i)), _e2316);
                    let _e3178 = (_e2267 + ((_e3169.x + (_e2293.x * (_e3169.y + (_e2293.y * _e3169.z)))) * 4i));
                    let _e3185 = ((((((vec3<f32>(_e3169) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2256) * _e2230) * 2f) - _e2230) - _e2229);
                    let _e3191 = (dot((_e3185 * inverseSqrt(max(dot(_e3185, _e3185), 0.0000000001f))), _e2271) + 1f);
                    let _e3197 = (_e3178 + 3i);
                    let _e3201 = global_4.member[_e3197][1u];
                    let _e3206 = (((_e2629 * _e2299.z) * ((0.25f * (_e3191 * _e3191)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3201).y > 0.5f)));
                    let _e3209 = global_4.member[_e3178];
                    let _e3213 = global_4.member[(_e3178 + 1i)];
                    let _e3217 = global_4.member[(_e3178 + 2i)];
                    let _e3220 = global_4.member[_e3197];
                    let _e3222 = unpack2x16float(_e3209.x);
                    let _e3224 = unpack2x16float(_e3209.y);
                    let _e3226 = unpack2x16float(_e3209.z);
                    let _e3228 = unpack2x16float(_e3209.w);
                    let _e3230 = unpack2x16float(_e3213.x);
                    let _e3232 = unpack2x16float(_e3213.y);
                    let _e3234 = unpack2x16float(_e3213.z);
                    let _e3236 = unpack2x16float(_e3213.w);
                    let _e3238 = unpack2x16float(_e3217.x);
                    let _e3240 = unpack2x16float(_e3217.y);
                    let _e3242 = unpack2x16float(_e3217.z);
                    let _e3244 = unpack2x16float(_e3217.w);
                    let _e3246 = unpack2x16float(_e3220.x);
                    let _e3302 = ((((((((((vec3<f32>(_e3222.x, _e3222.y, _e3224.x) * 0.282095f) + (vec3<f32>(_e3224.y, _e3226.x, _e3226.y) * _e2300)) + (vec3<f32>(_e3228.x, _e3228.y, _e3230.x) * _e2301)) + (vec3<f32>(_e3230.y, _e3232.x, _e3232.y) * _e2302)) + (vec3<f32>(_e3234.x, _e3234.y, _e3236.x) * _e2304)) + (vec3<f32>(_e3236.y, _e3238.x, _e3238.y) * _e2306)) + (vec3<f32>(_e3240.x, _e3240.y, _e3242.x) * _e2310)) + (vec3<f32>(_e3242.y, _e3244.x, _e3244.y) * _e2311)) + (vec3<f32>(_e3246.x, _e3246.y, unpack2x16float(_e3220.y).x) * _e2315)) * _e3206);
                    let _e3309 = min((_e2297 + vec3<i32>(1i, 1i, 1i)), _e2316);
                    let _e3318 = (_e2267 + ((_e3309.x + (_e2293.x * (_e3309.y + (_e2293.y * _e3309.z)))) * 4i));
                    let _e3325 = ((((((vec3<f32>(_e3309) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2256) * _e2230) * 2f) - _e2230) - _e2229);
                    let _e3331 = (dot((_e3325 * inverseSqrt(max(dot(_e3325, _e3325), 0.0000000001f))), _e2271) + 1f);
                    let _e3337 = (_e3318 + 3i);
                    let _e3341 = global_4.member[_e3337][1u];
                    let _e3346 = (((_e2770 * _e2299.z) * ((0.25f * (_e3331 * _e3331)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3341).y > 0.5f)));
                    let _e3349 = global_4.member[_e3318];
                    let _e3353 = global_4.member[(_e3318 + 1i)];
                    let _e3357 = global_4.member[(_e3318 + 2i)];
                    let _e3360 = global_4.member[_e3337];
                    let _e3362 = unpack2x16float(_e3349.x);
                    let _e3364 = unpack2x16float(_e3349.y);
                    let _e3366 = unpack2x16float(_e3349.z);
                    let _e3368 = unpack2x16float(_e3349.w);
                    let _e3370 = unpack2x16float(_e3353.x);
                    let _e3372 = unpack2x16float(_e3353.y);
                    let _e3374 = unpack2x16float(_e3353.z);
                    let _e3376 = unpack2x16float(_e3353.w);
                    let _e3378 = unpack2x16float(_e3357.x);
                    let _e3380 = unpack2x16float(_e3357.y);
                    let _e3382 = unpack2x16float(_e3357.z);
                    let _e3384 = unpack2x16float(_e3357.w);
                    let _e3386 = unpack2x16float(_e3360.x);
                    let _e3442 = ((((((((((vec3<f32>(_e3362.x, _e3362.y, _e3364.x) * 0.282095f) + (vec3<f32>(_e3364.y, _e3366.x, _e3366.y) * _e2300)) + (vec3<f32>(_e3368.x, _e3368.y, _e3370.x) * _e2301)) + (vec3<f32>(_e3370.y, _e3372.x, _e3372.y) * _e2302)) + (vec3<f32>(_e3374.x, _e3374.y, _e3376.x) * _e2304)) + (vec3<f32>(_e3376.y, _e3378.x, _e3378.y) * _e2306)) + (vec3<f32>(_e3380.x, _e3380.y, _e3382.x) * _e2310)) + (vec3<f32>(_e3382.y, _e3384.x, _e3384.y) * _e2311)) + (vec3<f32>(_e3386.x, _e3386.y, unpack2x16float(_e3360.y).x) * _e2315)) * _e3346);
                    let _e3447 = (((((((vec4<f32>(_e2457.x, _e2457.y, _e2457.z, _e2361) + vec4<f32>(_e2598.x, _e2598.y, _e2598.z, _e2502)) + vec4<f32>(_e2740.x, _e2740.y, _e2740.z, _e2644)) + vec4<f32>(_e2881.x, _e2881.y, _e2881.z, _e2785)) + vec4<f32>(_e3022.x, _e3022.y, _e3022.z, _e2926)) + vec4<f32>(_e3162.x, _e3162.y, _e3162.z, _e3066)) + vec4<f32>(_e3302.x, _e3302.y, _e3302.z, _e3206)) + vec4<f32>(_e3442.x, _e3442.y, _e3442.z, _e3346));
                    phi_25987_ = _e2192;
                    if (_e3447.w > 0.00001f) {
                        phi_25987_ = mix(_e2192, ((max(_e3447.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3447.w)) * _e2261.z), vec3(_e2249));
                    }
                    let _e3459 = phi_25987_;
                    phi_25986_ = _e3459;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3461 = phi_25986_;
                    phi_25650_ = _e3461;
                    phi_25649_ = (_e2194 + 1i);
                }
            }
            let _e3464 = local_50;
            phi_25660_ = (_e2113 + ((_e1924 * (_e3464 - _e2185)) * _e2018));
        }
        let _e3470 = phi_25660_;
        let _e3473 = global.member_13[3u];
        phi_25659_ = _e3470;
        if (_e3473 > 0.5f) {
            let _e3476 = global.member_11;
            let _e3481 = global.member_11[3u];
            let _e3483 = global_3;
            let _e3484 = _e3483.xy;
            let _e3486 = global.member_12;
            let _e3491 = global.member_13;
            let _e3494 = clamp(floor((_e3484 * _e3486.xy)), vec2<f32>(0f, 0f), (_e3491.xy - vec2<f32>(1f, 1f)));
            let _e3499 = global.member_12[2u];
            let _e3503 = global.member_12[3u];
            let _e3508 = global.member_13[2u];
            let _e3513 = global.member_13[1u];
            let _e3519 = global.member_13[0u];
            let _e3523 = u32(((((clamp(floor(((log2(max((dot(_e3476.xyz, _e1282) + _e3481), 0.000001f)) * _e3499) + _e3503)), 0f, (_e3508 - 1f)) * _e3513) + _e3494.y) * _e3519) + _e3494.x));
            let _e3530 = global_21.member[(_e3523 >> bitcast<u32>(2i))][(_e3523 & 3u)];
            let _e3531 = (_e3530 & 65535u);
            phi_25661_ = _e3470;
            phi_25657_ = _e3531;
            loop {
                let _e3535 = phi_25661_;
                let _e3537 = phi_25657_;
                local_77 = _e3535;
                if (_e3537 < (_e3531 + (_e3530 >> bitcast<u32>(16i)))) {
                    let _e3540 = (_e3537 / 3u);
                    let _e3547 = global_22.member[(_e3540 >> bitcast<u32>(2i))][(_e3540 & 3u)];
                    let _e3553 = ((_e3547 >> bitcast<u32>(((_e3537 - (_e3540 * 3u)) * 10u))) & 1023u);
                    let _e3556 = global_17.member[_e3553];
                    let _e3558 = (_e3556.xyz - _e1282);
                    let _e3559 = dot(_e3558, _e3558);
                    let _e3561 = (_e3559 * _e3556.w);
                    let _e3564 = clamp((1f - (_e3561 * _e3561)), 0f, 1f);
                    let _e3567 = (_e3558 * inverseSqrt(max(_e3559, 0.00000001f)));
                    let _e3570 = global_19.member[_e3553];
                    let _e3573 = global_20.member[_e3553];
                    let _e3581 = clamp(((dot(-(_e3567), _e3573.xyz) * _e3570.w) + _e3573.w), 0f, 1f);
                    let _e3588 = (_e3570.xyz * ((((_e3564 * _e3564) * _e3581) * _e3581) / max(_e3559, 0.0001f)));
                    phi_25906_ = _e3588;
                    if _e1292 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3592 = global.member_21[2u];
                                let _e3593 = u32(_e3592);
                                if (_e3553 < _e3593) {
                                    let _e3597 = global.member_26[_e3553];
                                    let _e3600 = global.member_15[_e3553];
                                    let _e3609 = (_e3597.z * max((_e3600 * vec4<f32>(_e1282.x, _e1282.y, _e1282.z, 1f)).w, 0f));
                                    let _e3612 = global.member_25[0u];
                                    let _e3618 = global.member_25[1u];
                                    let _e3621 = ((_e1282 + (_e1289 * (_e3609 * _e3612))) + (_e3567 * (_e3609 * _e3618)));
                                    let _e3626 = (_e3600 * vec4<f32>(_e3621.x, _e3621.y, _e3621.z, 1f));
                                    if (_e3626.w <= 0f) {
                                        phi_25843_ = 1f;
                                        break;
                                    }
                                    let _e3631 = (_e3626.xyz / vec3(_e3626.w));
                                    let _e3633 = (_e3631.x < 0f);
                                    phi_11730_ = _e3633;
                                    if !(_e3633) {
                                        phi_11730_ = (_e3631.x > 1f);
                                    }
                                    let _e3637 = phi_11730_;
                                    phi_11737_ = _e3637;
                                    if !(_e3637) {
                                        phi_11737_ = (_e3631.y < 0f);
                                    }
                                    let _e3642 = phi_11737_;
                                    phi_11744_ = _e3642;
                                    if !(_e3642) {
                                        phi_11744_ = (_e3631.y > 1f);
                                    }
                                    let _e3647 = phi_11744_;
                                    phi_11751_ = _e3647;
                                    if !(_e3647) {
                                        phi_11751_ = (_e3631.z > 1f);
                                    }
                                    let _e3652 = phi_11751_;
                                    if _e3652 {
                                        phi_25843_ = 1f;
                                        break;
                                    }
                                    let _e3655 = _e3597.xy;
                                    let _e3657 = global.member_23;
                                    let _e3658 = _e3657.zw;
                                    let _e3661 = global.member_25[3u];
                                    let _e3663 = (_e3655 + (_e3631.xy * _e3658));
                                    let _e3665 = global.member_22;
                                    let _e3666 = _e3665.xy;
                                    let _e3667 = (_e3666 * 0.5f);
                                    let _e3668 = (_e3655 + _e3667);
                                    let _e3670 = ((_e3655 + _e3658) - _e3667);
                                    let _e3675 = vec4<f32>(_e3668.x, _e3668.y, _e3670.x, _e3670.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3679 = global.member_25[2u];
                                            let _e3680 = i32(_e3679);
                                            if (_e3680 > 0i) {
                                                let _e3687 = (fract((52.982918f * fract(dot(_e3484, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_25842_ = vec2<f32>(cos(_e3687), sin(_e3687));
                                                phi_25840_ = 0f;
                                                phi_25839_ = 0f;
                                                phi_25838_ = 0i;
                                                loop {
                                                    let _e3694 = phi_25842_;
                                                    let _e3696 = phi_25840_;
                                                    let _e3698 = phi_25839_;
                                                    let _e3700 = phi_25838_;
                                                    local_51 = _e3698;
                                                    local_52 = _e3696;
                                                    if (_e3700 < _e3680) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3704 = ((f32(_e3700) + 0.5f) * (1f / f32(_e3680)));
                                                        let _e3708 = (1f - (0.5f * _e3704));
                                                        let _e3713 = clamp((_e3663 + ((_e3694 * sqrt(_e3704)) * (_e3666 * _e3661))), _e3675.xy, _e3675.zw);
                                                        let _e3718 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3713.x, _e3713.y, _e3631.z).xy, _e3631.z);
                                                        phi_25842_ = vec2<f32>(((_e3694.x * -0.7373688f) - (_e3694.y * 0.6754903f)), ((_e3694.x * 0.6754903f) + (_e3694.y * -0.7373688f)));
                                                        phi_25840_ = (_e3696 + _e3708);
                                                        phi_25839_ = (_e3698 + (_e3708 * _e3718));
                                                        phi_25838_ = (_e3700 + 1i);
                                                    }
                                                }
                                                let _e3733 = local_51;
                                                let _e3735 = local_52;
                                                phi_25841_ = (_e3733 / _e3735);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3740 = global.member_22[2u];
                                                    let _e3741 = i32(_e3740);
                                                    if (_e3741 <= 0i) {
                                                        let _e3745 = clamp(_e3663, _e3675.xy, _e3675.zw);
                                                        let _e3750 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3745.x, _e3745.y, _e3631.z).xy, _e3631.z);
                                                        phi_25837_ = _e3750;
                                                        break;
                                                    }
                                                    let _e3752 = ((_e3663 / _e3666) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3753 = floor(_e3752);
                                                    let _e3754 = (_e3752 - _e3753);
                                                    let _e3756 = (_e3741 == 1i);
                                                    if _e3756 {
                                                        let _e3757 = (_e3754 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e3757);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e3757);
                                                        let _e3763 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e3754) / _e3763) - vec2<f32>(1f, 1f));
                                                        let _e3767 = local_16[1i];
                                                        local_17[1i] = ((_e3754 / _e3767) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3771 = (_e3754 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e3771);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e3771);
                                                        let _e3779 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3754 * 2f)) / _e3779) - vec2<f32>(2f, 2f));
                                                        let _e3784 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e3754) / _e3784);
                                                        let _e3787 = local_16[2i];
                                                        local_17[2i] = ((_e3754 / _e3787) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3792 = select(3i, 2i, _e3756);
                                                    phi_25830_ = 0f;
                                                    phi_25827_ = 0i;
                                                    loop {
                                                        let _e3794 = phi_25830_;
                                                        let _e3796 = phi_25827_;
                                                        local_53 = _e3794;
                                                        if (_e3796 < _e3792) {
                                                            phi_25836_ = _e3794;
                                                            phi_25833_ = 0i;
                                                            loop {
                                                                let _e3799 = phi_25836_;
                                                                let _e3801 = phi_25833_;
                                                                local_75 = _e3799;
                                                                if (_e3801 < _e3792) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3805 = local_17[_e3801][0u];
                                                                    let _e3808 = local_17[_e3796][1u];
                                                                    let _e3814 = clamp((_e3666 * ((_e3753 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3805, _e3808))), _e3675.xy, _e3675.zw);
                                                                    let _e3817 = local_16[_e3801][0u];
                                                                    let _e3820 = local_16[_e3796][1u];
                                                                    let _e3826 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3814.x, _e3814.y, _e3631.z).xy, _e3631.z);
                                                                    phi_25836_ = (_e3799 + ((_e3817 * _e3820) * _e3826));
                                                                    phi_25833_ = (_e3801 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e8948 = local_75;
                                                            phi_25830_ = _e8948;
                                                            phi_25827_ = (_e3796 + 1i);
                                                        }
                                                    }
                                                    let _e3832 = local_53;
                                                    phi_25837_ = (_e3832 * select(0.0069444445f, 0.0625f, _e3756));
                                                    break;
                                                }
                                            }
                                            let _e3835 = phi_25837_;
                                            phi_25841_ = _e3835;
                                            break;
                                        }
                                    }
                                    let _e3837 = phi_25841_;
                                    phi_25843_ = _e3837;
                                    break;
                                }
                                let _e3838 = (_e3553 - _e3593);
                                let _e3841 = global.member_21[3u];
                                if (_e3838 >= u32(_e3841)) {
                                    phi_25843_ = 1f;
                                    break;
                                }
                                let _e3846 = global.member_27[_e3838];
                                let _e3849 = global.member_28[_e3838];
                                let _e3851 = _e3846.xyz;
                                let _e3854 = (_e3846.w * length((_e1282 - _e3851)));
                                let _e3857 = global.member_25[0u];
                                let _e3863 = global.member_25[1u];
                                let _e3867 = (((_e1282 + (_e1289 * (_e3854 * _e3857))) + (_e3567 * (_e3854 * _e3863))) - _e3851);
                                let _e3868 = abs(_e3867);
                                let _e3871 = (_e3868.x >= _e3868.y);
                                phi_11823_ = _e3871;
                                if _e3871 {
                                    phi_11823_ = (_e3868.x >= _e3868.z);
                                }
                                let _e3875 = phi_11823_;
                                if _e3875 {
                                    phi_25809_ = select(1i, 0i, (_e3867.x > 0f));
                                    phi_25807_ = _e3868.x;
                                } else {
                                    let _e3880 = (_e3868.y >= _e3868.z);
                                    if _e3880 {
                                        phi_25810_ = select(3i, 2i, (_e3867.y > 0f));
                                    } else {
                                        phi_25810_ = select(5i, 4i, (_e3867.z > 0f));
                                    }
                                    let _e3888 = phi_25810_;
                                    phi_25809_ = _e3888;
                                    phi_25807_ = select(_e3868.z, _e3868.y, _e3880);
                                }
                                let _e3891 = phi_25809_;
                                let _e3893 = phi_25807_;
                                if (_e3893 <= 0f) {
                                    phi_25843_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3896 = local_18[_e3891];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3899 = local_19[_e3891];
                                let _e3904 = global.member_24[2u];
                                let _e3907 = (vec2<f32>(dot(_e3867, _e3896), dot(_e3867, _e3899)) / vec2((_e3893 * _e3904)));
                                let _e3911 = (_e3849.z + (_e3849.w / _e3893));
                                if (_e3911 > 1f) {
                                    phi_25843_ = 1f;
                                    break;
                                }
                                let _e3926 = global.member_24;
                                let _e3927 = _e3926.xy;
                                let _e3929 = (_e3849.xy + (vec2<f32>(f32((_e3891 - (i32(floor((f32(_e3891) / f32(3i)))) * 3i))), f32((_e3891 / 3i))) * _e3927));
                                let _e3939 = global.member_25[3u];
                                let _e3941 = (_e3929 + (vec2<f32>((0.5f + (0.5f * _e3907.x)), (0.5f - (0.5f * _e3907.y))) * _e3927));
                                let _e3943 = global.member_22;
                                let _e3944 = _e3943.xy;
                                let _e3945 = (_e3944 * 0.5f);
                                let _e3946 = (_e3929 + _e3945);
                                let _e3948 = ((_e3929 + _e3927) - _e3945);
                                let _e3953 = vec4<f32>(_e3946.x, _e3946.y, _e3948.x, _e3948.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3957 = global.member_25[2u];
                                        let _e3958 = i32(_e3957);
                                        if (_e3958 > 0i) {
                                            let _e3965 = (fract((52.982918f * fract(dot(_e3484, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_25826_ = vec2<f32>(cos(_e3965), sin(_e3965));
                                            phi_25824_ = 0f;
                                            phi_25823_ = 0f;
                                            phi_25822_ = 0i;
                                            loop {
                                                let _e3972 = phi_25826_;
                                                let _e3974 = phi_25824_;
                                                let _e3976 = phi_25823_;
                                                let _e3978 = phi_25822_;
                                                local_54 = _e3976;
                                                local_55 = _e3974;
                                                if (_e3978 < _e3958) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3982 = ((f32(_e3978) + 0.5f) * (1f / f32(_e3958)));
                                                    let _e3986 = (1f - (0.5f * _e3982));
                                                    let _e3991 = clamp((_e3941 + ((_e3972 * sqrt(_e3982)) * (_e3944 * _e3939))), _e3953.xy, _e3953.zw);
                                                    let _e3996 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3991.x, _e3991.y, _e3911).xy, _e3911);
                                                    phi_25826_ = vec2<f32>(((_e3972.x * -0.7373688f) - (_e3972.y * 0.6754903f)), ((_e3972.x * 0.6754903f) + (_e3972.y * -0.7373688f)));
                                                    phi_25824_ = (_e3974 + _e3986);
                                                    phi_25823_ = (_e3976 + (_e3986 * _e3996));
                                                    phi_25822_ = (_e3978 + 1i);
                                                }
                                            }
                                            let _e4011 = local_54;
                                            let _e4013 = local_55;
                                            phi_25825_ = (_e4011 / _e4013);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4018 = global.member_22[2u];
                                                let _e4019 = i32(_e4018);
                                                if (_e4019 <= 0i) {
                                                    let _e4023 = clamp(_e3941, _e3953.xy, _e3953.zw);
                                                    let _e4028 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4023.x, _e4023.y, _e3911).xy, _e3911);
                                                    phi_25821_ = _e4028;
                                                    break;
                                                }
                                                let _e4030 = ((_e3941 / _e3944) + vec2<f32>(0.5f, 0.5f));
                                                let _e4031 = floor(_e4030);
                                                let _e4032 = (_e4030 - _e4031);
                                                let _e4034 = (_e4019 == 1i);
                                                if _e4034 {
                                                    let _e4035 = (_e4032 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4035);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4035);
                                                    let _e4041 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4032) / _e4041) - vec2<f32>(1f, 1f));
                                                    let _e4045 = local_14[1i];
                                                    local_15[1i] = ((_e4032 / _e4045) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4049 = (_e4032 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4049);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4049);
                                                    let _e4057 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4032 * 2f)) / _e4057) - vec2<f32>(2f, 2f));
                                                    let _e4062 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4032) / _e4062);
                                                    let _e4065 = local_14[2i];
                                                    local_15[2i] = ((_e4032 / _e4065) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4070 = select(3i, 2i, _e4034);
                                                phi_25814_ = 0f;
                                                phi_25811_ = 0i;
                                                loop {
                                                    let _e4072 = phi_25814_;
                                                    let _e4074 = phi_25811_;
                                                    local_56 = _e4072;
                                                    if (_e4074 < _e4070) {
                                                        phi_25820_ = _e4072;
                                                        phi_25817_ = 0i;
                                                        loop {
                                                            let _e4077 = phi_25820_;
                                                            let _e4079 = phi_25817_;
                                                            local_76 = _e4077;
                                                            if (_e4079 < _e4070) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4083 = local_15[_e4079][0u];
                                                                let _e4086 = local_15[_e4074][1u];
                                                                let _e4092 = clamp((_e3944 * ((_e4031 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4083, _e4086))), _e3953.xy, _e3953.zw);
                                                                let _e4095 = local_14[_e4079][0u];
                                                                let _e4098 = local_14[_e4074][1u];
                                                                let _e4104 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4092.x, _e4092.y, _e3911).xy, _e3911);
                                                                phi_25820_ = (_e4077 + ((_e4095 * _e4098) * _e4104));
                                                                phi_25817_ = (_e4079 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8967 = local_76;
                                                        phi_25814_ = _e8967;
                                                        phi_25811_ = (_e4074 + 1i);
                                                    }
                                                }
                                                let _e4110 = local_56;
                                                phi_25821_ = (_e4110 * select(0.0069444445f, 0.0625f, _e4034));
                                                break;
                                            }
                                        }
                                        let _e4113 = phi_25821_;
                                        phi_25825_ = _e4113;
                                        break;
                                    }
                                }
                                let _e4115 = phi_25825_;
                                phi_25843_ = _e4115;
                                break;
                            }
                        }
                        let _e4117 = phi_25843_;
                        phi_25906_ = (_e3588 * _e4117);
                    }
                    let _e4120 = phi_25906_;
                    let _e4121 = dot(_e1274, _e3567);
                    local_74 = (_e3535 + (((_e1924 * max(_e4121, 0f)) * _e4120) + (_e4120 * ((pow(max(dot(_e1274, normalize((_e3567 + _e1284))), 0f), _e2027) * _e2031) * step(0f, _e4121)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8934 = local_74;
                    phi_25661_ = _e8934;
                    phi_25657_ = (_e3537 + bitcast<u32>(1i));
                }
            }
            let _e8978 = local_77;
            phi_25659_ = _e8978;
        }
        let _e4139 = phi_25659_;
        phi_25658_ = _e4139;
    } else {
        if _e303 {
            phi_24745_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e453.x > 0f) {
                let _e4144 = textureSampleGrad(global_30, global_6, _e451, _e449.xy, _e449.zw);
                phi_24745_ = (_e4144 * _e453.x);
            }
            let _e4147 = phi_24745_;
            phi_24759_ = _e4147;
            if (_e453.y > 0f) {
                let _e4152 = textureSampleGrad(global_30, global_6, _e447, _e445.xy, _e445.zw);
                phi_24759_ = (_e4147 + (_e4152 * _e453.y));
            }
            let _e4156 = phi_24759_;
            phi_24760_ = _e4156;
            if (_e453.z > 0f) {
                let _e4161 = textureSampleGrad(global_30, global_6, _e443, _e441.xy, _e441.zw);
                phi_24760_ = (_e4156 + (_e4161 * _e453.z));
            }
            let _e4165 = phi_24760_;
            phi_24761_ = _e4165;
        } else {
            let _e4166 = textureSample(global_30, global_6, _e299);
            phi_24761_ = _e4166;
        }
        let _e4168 = phi_24761_;
        let _e4171 = global_9.member_4[0u];
        let _e4175 = global_31[1u];
        let _e4177 = clamp(((_e4171 * _e4168.z) * _e4175), 0f, 1f);
        let _e4180 = global_9.member_4[1u];
        let _e4184 = global_31[0u];
        let _e4186 = clamp(((_e4180 * _e4168.y) * _e4184), 0.045f, 1f);
        phi_24910_ = _e4177;
        phi_24892_ = _e4186;
        if (_e900 > 0f) {
            phi_24910_ = mix(_e4177, _e898.y, _e900);
            phi_24892_ = mix(_e4186, max(_e898.x, 0.045f), _e900);
        }
        let _e4194 = phi_24910_;
        let _e4196 = phi_24892_;
        let _e4197 = (_e4196 * _e4196);
        let _e4199 = (_e1924 * (1f - _e4194));
        let _e4201 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1924, vec3(_e4194));
        let _e4202 = (_e1265 > 0f);
        phi_24957_ = _e1274;
        if _e4202 {
            let _e4203 = dpdx(_e1282);
            let _e4204 = dpdy(_e1282);
            let _e4205 = cross(_e4203, _e4204);
            phi_24958_ = _e1274;
            if (dot(_e4205, _e4205) > 0.00000000000000000001f) {
                phi_24958_ = normalize(((normalize(_e4205) * select(1f, -1f, (dot(_e4205, _e1284) < 0f))) + (_e1274 - _e904)));
            }
            let _e4217 = phi_24958_;
            phi_24957_ = _e4217;
        }
        let _e4219 = phi_24957_;
        let _e4221 = max(dot(_e4219, _e1284), 0.0001f);
        let _e4224 = dot(_e4219, _e1278);
        let _e4225 = clamp(_e4224, 0f, 1f);
        let _e4227 = clamp(dot(_e4219, _e1286), 0f, 1f);
        let _e4229 = clamp(dot(_e1284, _e1286), 0f, 1f);
        phi_24962_ = _e4221;
        phi_24961_ = _e4229;
        if _e4202 {
            phi_24962_ = max(_e4221, 0.5f);
            phi_24961_ = max(_e4229, 0.5f);
        }
        let _e4233 = phi_24962_;
        let _e4235 = phi_24961_;
        let _e4238 = (vec3<f32>(1f, 1f, 1f) - _e4201);
        let _e4240 = (_e4201 + (_e4238 * pow((1f - _e4235), 5f)));
        let _e4241 = (_e4197 * _e4197);
        let _e4243 = (_e4241 - 1f);
        let _e4245 = (((_e4227 * _e4227) * _e4243) + 1f);
        let _e4250 = (1f - _e4241);
        let _e4253 = sqrt((((_e4233 * _e4233) * _e4250) + _e4241));
        let _e4272 = ((((((vec3<f32>(1f, 1f, 1f) - _e4240) * _e4199) * clamp(dot(_e1274, _e1278), 0f, 1f)) + (((_e4240 * ((_e4241 / ((3.1415927f * _e4245) * _e4245)) * (0.5f / max(((_e4225 * _e4253) + (_e4233 * sqrt((((_e4225 * _e4225) * _e4250) + _e4241)))), 0.00001f)))) * 3.1415927f) * _e4225)) * _e1931) * _e1922);
        phi_25089_ = _e4272;
        if _e4202 {
            phi_25089_ = (_e4272 + (((((_e4199 * _e1931) * _e1922) * _e1265) * clamp(-(_e4224), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1284), _e1278), 0f, 1f), 3f)))));
        }
        let _e4288 = phi_25089_;
        let _e4291 = global.member_29[0u];
        let _e4292 = (_e4291 > 0.5f);
        if _e4292 {
            let _e4297 = textureSample(global_7, global_8, (((vec2<f32>(_e4233, _e4196) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e4300 = global.member_29;
            let _e4307 = ((_e4300.z * _e1274.x) - (_e4300.w * _e1274.z));
            let _e4311 = ((_e4300.w * _e1274.x) + (_e4300.z * _e1274.z));
            let _e4315 = (1.092548f * _e4307);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1274.y), (0.488603f * _e4311), (0.488603f * _e4307), (_e4315 * _e1274.y), ((1.092548f * _e1274.y) * _e4311), (0.315392f * (((3f * _e4311) * _e4311) - 1f)), (_e4315 * _e4311), (0.546274f * ((_e4307 * _e4307) - (_e1274.y * _e1274.y))));
            phi_24993_ = vec3<f32>(0f, 0f, 0f);
            phi_24992_ = 0i;
            loop {
                let _e4330 = phi_24993_;
                let _e4332 = phi_24992_;
                local_57 = _e4330;
                if (_e4332 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4336 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e4332, 0i)), 0i);
                    let _e4339 = local_13[_e4332];
                    phi_24993_ = (_e4330 + (_e4336.xyz * _e4339));
                    phi_24992_ = (_e4332 + 1i);
                }
            }
            let _e4344 = local_57;
            let _e4348 = global.member_29[1u];
            let _e4351 = reflect(-(_e1284), _e4219);
            let _e4368 = vec2<f32>(((atan2(((_e4300.z * _e4351.x) - (_e4300.w * _e4351.z)), -(((_e4300.w * _e4351.x) + (_e4300.z * _e4351.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4351.y, -1f, 1f)) * 0.31830987f));
            let _e4369 = (_e4196 * 5f);
            let _e4371 = min(i32(_e4369), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4373 = local_11[_e4371];
            let _e4377 = ((_e4368 * vec2<f32>(_e4373.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4378 = floor(_e4377);
            let _e4379 = (_e4377 - _e4378);
            let _e4381 = i32(_e4378.x);
            let _e4383 = i32(_e4378.y);
            phi_24996_ = _e4381;
            if (_e4381 < 0i) {
                phi_24996_ = (_e4381 + _e4373.z);
            }
            let _e4388 = phi_24996_;
            phi_24997_ = _e4388;
            if (_e4388 >= _e4373.z) {
                phi_24997_ = (_e4388 - _e4373.z);
            }
            let _e4393 = phi_24997_;
            let _e4394 = (_e4393 + 1i);
            let _e4396 = select(_e4394, 0i, (_e4394 == _e4373.z));
            let _e4400 = min((_e4383 + 1i), (_e4373.w - 1i));
            let _e4401 = max(_e4383, 0i);
            let _e4402 = _e4373.xy;
            let _e4405 = textureLoad(global_5, (_e4402 + vec2<i32>(_e4393, _e4401)), 0i);
            let _e4409 = textureLoad(global_5, (_e4402 + vec2<i32>(_e4396, _e4401)), 0i);
            let _e4413 = textureLoad(global_5, (_e4402 + vec2<i32>(_e4393, _e4400)), 0i);
            let _e4417 = textureLoad(global_5, (_e4402 + vec2<i32>(_e4396, _e4400)), 0i);
            let _e4420 = vec3(_e4379.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4428 = local_12[(_e4371 + 1i)];
            let _e4432 = ((_e4368 * vec2<f32>(_e4428.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4433 = floor(_e4432);
            let _e4434 = (_e4432 - _e4433);
            let _e4436 = i32(_e4433.x);
            let _e4438 = i32(_e4433.y);
            phi_25003_ = _e4436;
            if (_e4436 < 0i) {
                phi_25003_ = (_e4436 + _e4428.z);
            }
            let _e4443 = phi_25003_;
            phi_25004_ = _e4443;
            if (_e4443 >= _e4428.z) {
                phi_25004_ = (_e4443 - _e4428.z);
            }
            let _e4448 = phi_25004_;
            let _e4449 = (_e4448 + 1i);
            let _e4451 = select(_e4449, 0i, (_e4449 == _e4428.z));
            let _e4455 = min((_e4438 + 1i), (_e4428.w - 1i));
            let _e4456 = max(_e4438, 0i);
            let _e4457 = _e4428.xy;
            let _e4460 = textureLoad(global_5, (_e4457 + vec2<i32>(_e4448, _e4456)), 0i);
            let _e4464 = textureLoad(global_5, (_e4457 + vec2<i32>(_e4451, _e4456)), 0i);
            let _e4468 = textureLoad(global_5, (_e4457 + vec2<i32>(_e4448, _e4455)), 0i);
            let _e4472 = textureLoad(global_5, (_e4457 + vec2<i32>(_e4451, _e4455)), 0i);
            let _e4475 = vec3(_e4434.x);
            phi_25047_ = (max(_e4344, vec3<f32>(0f, 0f, 0f)) * _e4348);
            phi_25035_ = _e4297.xy;
            phi_25011_ = (mix(mix(mix(_e4405.xyz, _e4409.xyz, _e4420), mix(_e4413.xyz, _e4417.xyz, _e4420), vec3(_e4379.y)), mix(mix(_e4460.xyz, _e4464.xyz, _e4475), mix(_e4468.xyz, _e4472.xyz, _e4475), vec3(_e4434.y)), vec3((_e4369 - f32(_e4371)))) * _e4348);
        } else {
            let _e4487 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e4196) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4500 = global.member_9;
            let _e4501 = _e4500.xyz;
            let _e4503 = global.member_8;
            let _e4504 = _e4503.xyz;
            let _e4512 = global.member_8[3u];
            let _e4513 = (mix(_e4501, _e4504, vec3(((_e1274.y * 0.5f) + 0.5f))) * _e4512);
            phi_25047_ = _e4513;
            phi_25035_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4487.x * _e4487.x), exp2((-9.28f * _e4233))) * _e4487.x) + _e4487.y)) + _e4487.zw);
            phi_25011_ = mix((mix(_e4501, _e4504, vec3(((reflect(-(_e1284), _e4219).y * 0.5f) + 0.5f))) * _e4512), _e4513, vec3(_e4196));
        }
        let _e4525 = phi_25047_;
        let _e4527 = phi_25035_;
        let _e4529 = phi_25011_;
        phi_5119_ = _e1932;
        if _e1932 {
            let _e4532 = global.member_33[2u];
            phi_5119_ = (_e4532 > 0.5f);
        }
        let _e4535 = phi_5119_;
        phi_25056_ = _e4529;
        if _e4535 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4538 = global.member_31;
                    let _e4539 = _e4538.xyz;
                    let _e4542 = global.member_33[0u];
                    let _e4547 = global.member_31[3u];
                    let _e4556 = global.member_32[1u];
                    let _e4562 = global.member_32[0u];
                    let _e4565 = (((_e4562 * (1f - smoothstep((_e4542 * 0.5f), _e4542, abs((dot(_e4539, _e1282) - _e4547))))) * smoothstep(0.5f, 0.9f, dot(_e1289, _e4539))) * (1f - smoothstep((_e4556 * 0.5f), _e4556, _e4196)));
                    if (_e4565 <= 0f) {
                        phi_25032_ = _e4529;
                        break;
                    }
                    let _e4572 = global.member_32[3u];
                    let _e4574 = (_e1282 + ((_e1274 - (_e4539 * dot(_e1274, _e4539))) * _e4572));
                    let _e4576 = global.member_30;
                    let _e4581 = (_e4576 * vec4<f32>(_e4574.x, _e4574.y, _e4574.z, 1f));
                    let _e4593 = global.member_32[2u];
                    phi_25031_ = 0f;
                    phi_25030_ = vec3<f32>(0f, 0f, 0f);
                    phi_25029_ = 0i;
                    loop {
                        let _e4596 = phi_25031_;
                        let _e4598 = phi_25030_;
                        let _e4600 = phi_25029_;
                        local_58 = _e4598;
                        local_59 = _e4596;
                        if (_e4600 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4602 = f32(_e4600);
                            let _e4607 = (_e4602 * 2.3999631f);
                            let _e4611 = global.member_33[1u];
                            let _e4616 = ((((vec2<f32>(_e4581.x, -(_e4581.y)) / vec2(_e4581.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4607) * _e4611), sin(_e4607)) * (sqrt(((_e4602 + 0.5f) * 0.083333336f)) * (_e4593 * _e4196))));
                            let _e4618 = min(_e4616, (vec2<f32>(1f, 1f) - _e4616));
                            let _e4622 = smoothstep(0f, 0.04f, min(_e4618.x, _e4618.y));
                            let _e4624 = textureSampleLevel(global_23, global_6, clamp(_e4616, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4625 = _e4624.xyz;
                            phi_25031_ = (_e4596 + (_e4624.w * _e4622));
                            phi_25030_ = (_e4598 + ((_e4625 / (vec3<f32>(1f, 1f, 1f) - min(_e4625, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4622));
                            phi_25029_ = (_e4600 + 1i);
                        }
                    }
                    let _e4636 = local_58;
                    let _e4639 = local_59;
                    phi_25032_ = mix(_e4529, ((_e4636 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4529 * (1f - (_e4639 * 0.083333336f)))), vec3(_e4565));
                    break;
                }
            }
            let _e4647 = phi_25032_;
            phi_25056_ = _e4647;
        }
        let _e4649 = phi_25056_;
        let _e4654 = ((_e4201 * _e4527.x) + vec3(_e4527.y));
        let _e4656 = ((vec3<f32>(1f, 1f, 1f) - _e4654) * _e4199);
        let _e4661 = (_e4288 + (((_e4656 * _e4525) + (_e4654 * _e4649)) * _e2018));
        let _e4664 = global.member_34[0u];
        let _e4667 = global.member_34[1u];
        phi_25584_ = _e4661;
        if ((_e4664 + _e4667) > 0.5f) {
            if (_e4667 > 0.5f) {
                phi_25096_ = _e4525;
                phi_25095_ = 0i;
                loop {
                    let _e4674 = phi_25096_;
                    let _e4676 = phi_25095_;
                    local_78 = _e4674;
                    if (_e4676 < i32(_e4667)) {
                        let _e4679 = (8i * (i32(_e4664) + _e4676));
                        let _e4683 = global_4.member[(_e4679 + 3i)];
                        let _e4684 = bitcast<vec4<f32>>(_e4683);
                        let _e4687 = global_4.member[_e4679];
                        let _e4688 = bitcast<vec4<f32>>(_e4687);
                        let _e4692 = global_4.member[(_e4679 + 1i)];
                        let _e4693 = bitcast<vec4<f32>>(_e4692);
                        let _e4697 = global_4.member[(_e4679 + 2i)];
                        let _e4698 = bitcast<vec4<f32>>(_e4697);
                        let _e4699 = _e4688.xyz;
                        let _e4703 = _e4693.xyz;
                        let _e4707 = _e4698.xyz;
                        let _e4711 = vec3<f32>((dot(_e4699, _e1282) + _e4688.w), (dot(_e4703, _e1282) + _e4693.w), (dot(_e4707, _e1282) + _e4698.w));
                        let _e4712 = _e4684.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4716 = (_e4712 - abs(_e4711));
                                let _e4721 = min(_e4716.x, min(_e4716.y, _e4716.z));
                                if (_e4721 <= 0f) {
                                    phi_25626_ = 0f;
                                    break;
                                }
                                if (_e4684.w <= 0f) {
                                    phi_25626_ = 1f;
                                    break;
                                }
                                let _e4725 = min((_e4721 / _e4684.w), 1f);
                                phi_25626_ = ((_e4725 * _e4725) * (3f - (2f * _e4725)));
                                break;
                            }
                        }
                        let _e4731 = phi_25626_;
                        if (_e4731 <= 0f) {
                            phi_25956_ = _e4674;
                            continue;
                        }
                        let _e4736 = global_4.member[(_e4679 + 4i)];
                        let _e4738 = bitcast<vec4<f32>>(_e4736).xyz;
                        let _e4742 = global_4.member[(_e4679 + 5i)];
                        let _e4743 = bitcast<vec4<f32>>(_e4742);
                        let _e4748 = global_4.member[(_e4679 + 6i)][0u];
                        let _e4749 = bitcast<i32>(_e4748);
                        let _e4750 = dot(_e4699, _e1274);
                        let _e4751 = dot(_e4703, _e1274);
                        let _e4752 = dot(_e4707, _e1274);
                        let _e4753 = vec3<f32>(_e4750, _e4751, _e4752);
                        let _e4759 = ((_e1282 + (_e1274 * _e4743.x)) + (_e1284 * _e4743.y));
                        let _e4774 = clamp(((((vec3<f32>((dot(_e4699, _e4759) + _e4688.w), (dot(_e4703, _e4759) + _e4693.w), (dot(_e4707, _e4759) + _e4698.w)) + _e4712) / max((_e4712 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4738) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4738 - vec3<f32>(1f, 1f, 1f)));
                        let _e4775 = vec3<i32>(_e4738);
                        let _e4779 = min(vec3<i32>(_e4774), max((_e4775 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4781 = (_e4774 - vec3<f32>(_e4779));
                        let _e4782 = (0.488603f * _e4751);
                        let _e4783 = (0.488603f * _e4752);
                        let _e4784 = (0.488603f * _e4750);
                        let _e4785 = (1.092548f * _e4750);
                        let _e4786 = (_e4785 * _e4751);
                        let _e4788 = ((1.092548f * _e4751) * _e4752);
                        let _e4792 = (0.315392f * (((3f * _e4752) * _e4752) - 1f));
                        let _e4793 = (_e4785 * _e4752);
                        let _e4797 = (0.546274f * ((_e4750 * _e4750) - (_e4751 * _e4751)));
                        let _e4798 = (_e4775 - vec3<i32>(1i, 1i, 1i));
                        let _e4799 = min(_e4779, _e4798);
                        let _e4810 = (_e4749 + ((_e4799.x + (_e4775.x * (_e4799.y + (_e4775.y * _e4799.z)))) * 4i));
                        let _e4811 = (vec3<f32>(1f, 1f, 1f) - _e4781);
                        let _e4818 = ((((((vec3<f32>(_e4799) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4738) * _e4712) * 2f) - _e4712) - _e4711);
                        let _e4824 = (dot((_e4818 * inverseSqrt(max(dot(_e4818, _e4818), 0.0000000001f))), _e4753) + 1f);
                        let _e4827 = (_e4811.x * _e4811.y);
                        let _e4834 = (_e4810 + 3i);
                        let _e4838 = global_4.member[_e4834][1u];
                        let _e4843 = (((_e4827 * _e4811.z) * ((0.25f * (_e4824 * _e4824)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4838).y > 0.5f)));
                        let _e4846 = global_4.member[_e4810];
                        let _e4850 = global_4.member[(_e4810 + 1i)];
                        let _e4854 = global_4.member[(_e4810 + 2i)];
                        let _e4857 = global_4.member[_e4834];
                        let _e4859 = unpack2x16float(_e4846.x);
                        let _e4861 = unpack2x16float(_e4846.y);
                        let _e4863 = unpack2x16float(_e4846.z);
                        let _e4865 = unpack2x16float(_e4846.w);
                        let _e4867 = unpack2x16float(_e4850.x);
                        let _e4869 = unpack2x16float(_e4850.y);
                        let _e4871 = unpack2x16float(_e4850.z);
                        let _e4873 = unpack2x16float(_e4850.w);
                        let _e4875 = unpack2x16float(_e4854.x);
                        let _e4877 = unpack2x16float(_e4854.y);
                        let _e4879 = unpack2x16float(_e4854.z);
                        let _e4881 = unpack2x16float(_e4854.w);
                        let _e4883 = unpack2x16float(_e4857.x);
                        let _e4939 = ((((((((((vec3<f32>(_e4859.x, _e4859.y, _e4861.x) * 0.282095f) + (vec3<f32>(_e4861.y, _e4863.x, _e4863.y) * _e4782)) + (vec3<f32>(_e4865.x, _e4865.y, _e4867.x) * _e4783)) + (vec3<f32>(_e4867.y, _e4869.x, _e4869.y) * _e4784)) + (vec3<f32>(_e4871.x, _e4871.y, _e4873.x) * _e4786)) + (vec3<f32>(_e4873.y, _e4875.x, _e4875.y) * _e4788)) + (vec3<f32>(_e4877.x, _e4877.y, _e4879.x) * _e4792)) + (vec3<f32>(_e4879.y, _e4881.x, _e4881.y) * _e4793)) + (vec3<f32>(_e4883.x, _e4883.y, unpack2x16float(_e4857.y).x) * _e4797)) * _e4843);
                        let _e4945 = min((_e4779 + vec3<i32>(1i, 0i, 0i)), _e4798);
                        let _e4954 = (_e4749 + ((_e4945.x + (_e4775.x * (_e4945.y + (_e4775.y * _e4945.z)))) * 4i));
                        let _e4961 = ((((((vec3<f32>(_e4945) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4738) * _e4712) * 2f) - _e4712) - _e4711);
                        let _e4967 = (dot((_e4961 * inverseSqrt(max(dot(_e4961, _e4961), 0.0000000001f))), _e4753) + 1f);
                        let _e4969 = (_e4781.x * _e4811.y);
                        let _e4975 = (_e4954 + 3i);
                        let _e4979 = global_4.member[_e4975][1u];
                        let _e4984 = (((_e4969 * _e4811.z) * ((0.25f * (_e4967 * _e4967)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4979).y > 0.5f)));
                        let _e4987 = global_4.member[_e4954];
                        let _e4991 = global_4.member[(_e4954 + 1i)];
                        let _e4995 = global_4.member[(_e4954 + 2i)];
                        let _e4998 = global_4.member[_e4975];
                        let _e5000 = unpack2x16float(_e4987.x);
                        let _e5002 = unpack2x16float(_e4987.y);
                        let _e5004 = unpack2x16float(_e4987.z);
                        let _e5006 = unpack2x16float(_e4987.w);
                        let _e5008 = unpack2x16float(_e4991.x);
                        let _e5010 = unpack2x16float(_e4991.y);
                        let _e5012 = unpack2x16float(_e4991.z);
                        let _e5014 = unpack2x16float(_e4991.w);
                        let _e5016 = unpack2x16float(_e4995.x);
                        let _e5018 = unpack2x16float(_e4995.y);
                        let _e5020 = unpack2x16float(_e4995.z);
                        let _e5022 = unpack2x16float(_e4995.w);
                        let _e5024 = unpack2x16float(_e4998.x);
                        let _e5080 = ((((((((((vec3<f32>(_e5000.x, _e5000.y, _e5002.x) * 0.282095f) + (vec3<f32>(_e5002.y, _e5004.x, _e5004.y) * _e4782)) + (vec3<f32>(_e5006.x, _e5006.y, _e5008.x) * _e4783)) + (vec3<f32>(_e5008.y, _e5010.x, _e5010.y) * _e4784)) + (vec3<f32>(_e5012.x, _e5012.y, _e5014.x) * _e4786)) + (vec3<f32>(_e5014.y, _e5016.x, _e5016.y) * _e4788)) + (vec3<f32>(_e5018.x, _e5018.y, _e5020.x) * _e4792)) + (vec3<f32>(_e5020.y, _e5022.x, _e5022.y) * _e4793)) + (vec3<f32>(_e5024.x, _e5024.y, unpack2x16float(_e4998.y).x) * _e4797)) * _e4984);
                        let _e5087 = min((_e4779 + vec3<i32>(0i, 1i, 0i)), _e4798);
                        let _e5096 = (_e4749 + ((_e5087.x + (_e4775.x * (_e5087.y + (_e4775.y * _e5087.z)))) * 4i));
                        let _e5103 = ((((((vec3<f32>(_e5087) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4738) * _e4712) * 2f) - _e4712) - _e4711);
                        let _e5109 = (dot((_e5103 * inverseSqrt(max(dot(_e5103, _e5103), 0.0000000001f))), _e4753) + 1f);
                        let _e5111 = (_e4811.x * _e4781.y);
                        let _e5117 = (_e5096 + 3i);
                        let _e5121 = global_4.member[_e5117][1u];
                        let _e5126 = (((_e5111 * _e4811.z) * ((0.25f * (_e5109 * _e5109)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5121).y > 0.5f)));
                        let _e5129 = global_4.member[_e5096];
                        let _e5133 = global_4.member[(_e5096 + 1i)];
                        let _e5137 = global_4.member[(_e5096 + 2i)];
                        let _e5140 = global_4.member[_e5117];
                        let _e5142 = unpack2x16float(_e5129.x);
                        let _e5144 = unpack2x16float(_e5129.y);
                        let _e5146 = unpack2x16float(_e5129.z);
                        let _e5148 = unpack2x16float(_e5129.w);
                        let _e5150 = unpack2x16float(_e5133.x);
                        let _e5152 = unpack2x16float(_e5133.y);
                        let _e5154 = unpack2x16float(_e5133.z);
                        let _e5156 = unpack2x16float(_e5133.w);
                        let _e5158 = unpack2x16float(_e5137.x);
                        let _e5160 = unpack2x16float(_e5137.y);
                        let _e5162 = unpack2x16float(_e5137.z);
                        let _e5164 = unpack2x16float(_e5137.w);
                        let _e5166 = unpack2x16float(_e5140.x);
                        let _e5222 = ((((((((((vec3<f32>(_e5142.x, _e5142.y, _e5144.x) * 0.282095f) + (vec3<f32>(_e5144.y, _e5146.x, _e5146.y) * _e4782)) + (vec3<f32>(_e5148.x, _e5148.y, _e5150.x) * _e4783)) + (vec3<f32>(_e5150.y, _e5152.x, _e5152.y) * _e4784)) + (vec3<f32>(_e5154.x, _e5154.y, _e5156.x) * _e4786)) + (vec3<f32>(_e5156.y, _e5158.x, _e5158.y) * _e4788)) + (vec3<f32>(_e5160.x, _e5160.y, _e5162.x) * _e4792)) + (vec3<f32>(_e5162.y, _e5164.x, _e5164.y) * _e4793)) + (vec3<f32>(_e5166.x, _e5166.y, unpack2x16float(_e5140.y).x) * _e4797)) * _e5126);
                        let _e5229 = min((_e4779 + vec3<i32>(1i, 1i, 0i)), _e4798);
                        let _e5238 = (_e4749 + ((_e5229.x + (_e4775.x * (_e5229.y + (_e4775.y * _e5229.z)))) * 4i));
                        let _e5245 = ((((((vec3<f32>(_e5229) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4738) * _e4712) * 2f) - _e4712) - _e4711);
                        let _e5251 = (dot((_e5245 * inverseSqrt(max(dot(_e5245, _e5245), 0.0000000001f))), _e4753) + 1f);
                        let _e5252 = (_e4781.x * _e4781.y);
                        let _e5258 = (_e5238 + 3i);
                        let _e5262 = global_4.member[_e5258][1u];
                        let _e5267 = (((_e5252 * _e4811.z) * ((0.25f * (_e5251 * _e5251)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5262).y > 0.5f)));
                        let _e5270 = global_4.member[_e5238];
                        let _e5274 = global_4.member[(_e5238 + 1i)];
                        let _e5278 = global_4.member[(_e5238 + 2i)];
                        let _e5281 = global_4.member[_e5258];
                        let _e5283 = unpack2x16float(_e5270.x);
                        let _e5285 = unpack2x16float(_e5270.y);
                        let _e5287 = unpack2x16float(_e5270.z);
                        let _e5289 = unpack2x16float(_e5270.w);
                        let _e5291 = unpack2x16float(_e5274.x);
                        let _e5293 = unpack2x16float(_e5274.y);
                        let _e5295 = unpack2x16float(_e5274.z);
                        let _e5297 = unpack2x16float(_e5274.w);
                        let _e5299 = unpack2x16float(_e5278.x);
                        let _e5301 = unpack2x16float(_e5278.y);
                        let _e5303 = unpack2x16float(_e5278.z);
                        let _e5305 = unpack2x16float(_e5278.w);
                        let _e5307 = unpack2x16float(_e5281.x);
                        let _e5363 = ((((((((((vec3<f32>(_e5283.x, _e5283.y, _e5285.x) * 0.282095f) + (vec3<f32>(_e5285.y, _e5287.x, _e5287.y) * _e4782)) + (vec3<f32>(_e5289.x, _e5289.y, _e5291.x) * _e4783)) + (vec3<f32>(_e5291.y, _e5293.x, _e5293.y) * _e4784)) + (vec3<f32>(_e5295.x, _e5295.y, _e5297.x) * _e4786)) + (vec3<f32>(_e5297.y, _e5299.x, _e5299.y) * _e4788)) + (vec3<f32>(_e5301.x, _e5301.y, _e5303.x) * _e4792)) + (vec3<f32>(_e5303.y, _e5305.x, _e5305.y) * _e4793)) + (vec3<f32>(_e5307.x, _e5307.y, unpack2x16float(_e5281.y).x) * _e4797)) * _e5267);
                        let _e5370 = min((_e4779 + vec3<i32>(0i, 0i, 1i)), _e4798);
                        let _e5379 = (_e4749 + ((_e5370.x + (_e4775.x * (_e5370.y + (_e4775.y * _e5370.z)))) * 4i));
                        let _e5386 = ((((((vec3<f32>(_e5370) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4738) * _e4712) * 2f) - _e4712) - _e4711);
                        let _e5392 = (dot((_e5386 * inverseSqrt(max(dot(_e5386, _e5386), 0.0000000001f))), _e4753) + 1f);
                        let _e5399 = (_e5379 + 3i);
                        let _e5403 = global_4.member[_e5399][1u];
                        let _e5408 = (((_e4827 * _e4781.z) * ((0.25f * (_e5392 * _e5392)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5403).y > 0.5f)));
                        let _e5411 = global_4.member[_e5379];
                        let _e5415 = global_4.member[(_e5379 + 1i)];
                        let _e5419 = global_4.member[(_e5379 + 2i)];
                        let _e5422 = global_4.member[_e5399];
                        let _e5424 = unpack2x16float(_e5411.x);
                        let _e5426 = unpack2x16float(_e5411.y);
                        let _e5428 = unpack2x16float(_e5411.z);
                        let _e5430 = unpack2x16float(_e5411.w);
                        let _e5432 = unpack2x16float(_e5415.x);
                        let _e5434 = unpack2x16float(_e5415.y);
                        let _e5436 = unpack2x16float(_e5415.z);
                        let _e5438 = unpack2x16float(_e5415.w);
                        let _e5440 = unpack2x16float(_e5419.x);
                        let _e5442 = unpack2x16float(_e5419.y);
                        let _e5444 = unpack2x16float(_e5419.z);
                        let _e5446 = unpack2x16float(_e5419.w);
                        let _e5448 = unpack2x16float(_e5422.x);
                        let _e5504 = ((((((((((vec3<f32>(_e5424.x, _e5424.y, _e5426.x) * 0.282095f) + (vec3<f32>(_e5426.y, _e5428.x, _e5428.y) * _e4782)) + (vec3<f32>(_e5430.x, _e5430.y, _e5432.x) * _e4783)) + (vec3<f32>(_e5432.y, _e5434.x, _e5434.y) * _e4784)) + (vec3<f32>(_e5436.x, _e5436.y, _e5438.x) * _e4786)) + (vec3<f32>(_e5438.y, _e5440.x, _e5440.y) * _e4788)) + (vec3<f32>(_e5442.x, _e5442.y, _e5444.x) * _e4792)) + (vec3<f32>(_e5444.y, _e5446.x, _e5446.y) * _e4793)) + (vec3<f32>(_e5448.x, _e5448.y, unpack2x16float(_e5422.y).x) * _e4797)) * _e5408);
                        let _e5511 = min((_e4779 + vec3<i32>(1i, 0i, 1i)), _e4798);
                        let _e5520 = (_e4749 + ((_e5511.x + (_e4775.x * (_e5511.y + (_e4775.y * _e5511.z)))) * 4i));
                        let _e5527 = ((((((vec3<f32>(_e5511) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4738) * _e4712) * 2f) - _e4712) - _e4711);
                        let _e5533 = (dot((_e5527 * inverseSqrt(max(dot(_e5527, _e5527), 0.0000000001f))), _e4753) + 1f);
                        let _e5539 = (_e5520 + 3i);
                        let _e5543 = global_4.member[_e5539][1u];
                        let _e5548 = (((_e4969 * _e4781.z) * ((0.25f * (_e5533 * _e5533)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5543).y > 0.5f)));
                        let _e5551 = global_4.member[_e5520];
                        let _e5555 = global_4.member[(_e5520 + 1i)];
                        let _e5559 = global_4.member[(_e5520 + 2i)];
                        let _e5562 = global_4.member[_e5539];
                        let _e5564 = unpack2x16float(_e5551.x);
                        let _e5566 = unpack2x16float(_e5551.y);
                        let _e5568 = unpack2x16float(_e5551.z);
                        let _e5570 = unpack2x16float(_e5551.w);
                        let _e5572 = unpack2x16float(_e5555.x);
                        let _e5574 = unpack2x16float(_e5555.y);
                        let _e5576 = unpack2x16float(_e5555.z);
                        let _e5578 = unpack2x16float(_e5555.w);
                        let _e5580 = unpack2x16float(_e5559.x);
                        let _e5582 = unpack2x16float(_e5559.y);
                        let _e5584 = unpack2x16float(_e5559.z);
                        let _e5586 = unpack2x16float(_e5559.w);
                        let _e5588 = unpack2x16float(_e5562.x);
                        let _e5644 = ((((((((((vec3<f32>(_e5564.x, _e5564.y, _e5566.x) * 0.282095f) + (vec3<f32>(_e5566.y, _e5568.x, _e5568.y) * _e4782)) + (vec3<f32>(_e5570.x, _e5570.y, _e5572.x) * _e4783)) + (vec3<f32>(_e5572.y, _e5574.x, _e5574.y) * _e4784)) + (vec3<f32>(_e5576.x, _e5576.y, _e5578.x) * _e4786)) + (vec3<f32>(_e5578.y, _e5580.x, _e5580.y) * _e4788)) + (vec3<f32>(_e5582.x, _e5582.y, _e5584.x) * _e4792)) + (vec3<f32>(_e5584.y, _e5586.x, _e5586.y) * _e4793)) + (vec3<f32>(_e5588.x, _e5588.y, unpack2x16float(_e5562.y).x) * _e4797)) * _e5548);
                        let _e5651 = min((_e4779 + vec3<i32>(0i, 1i, 1i)), _e4798);
                        let _e5660 = (_e4749 + ((_e5651.x + (_e4775.x * (_e5651.y + (_e4775.y * _e5651.z)))) * 4i));
                        let _e5667 = ((((((vec3<f32>(_e5651) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4738) * _e4712) * 2f) - _e4712) - _e4711);
                        let _e5673 = (dot((_e5667 * inverseSqrt(max(dot(_e5667, _e5667), 0.0000000001f))), _e4753) + 1f);
                        let _e5679 = (_e5660 + 3i);
                        let _e5683 = global_4.member[_e5679][1u];
                        let _e5688 = (((_e5111 * _e4781.z) * ((0.25f * (_e5673 * _e5673)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5683).y > 0.5f)));
                        let _e5691 = global_4.member[_e5660];
                        let _e5695 = global_4.member[(_e5660 + 1i)];
                        let _e5699 = global_4.member[(_e5660 + 2i)];
                        let _e5702 = global_4.member[_e5679];
                        let _e5704 = unpack2x16float(_e5691.x);
                        let _e5706 = unpack2x16float(_e5691.y);
                        let _e5708 = unpack2x16float(_e5691.z);
                        let _e5710 = unpack2x16float(_e5691.w);
                        let _e5712 = unpack2x16float(_e5695.x);
                        let _e5714 = unpack2x16float(_e5695.y);
                        let _e5716 = unpack2x16float(_e5695.z);
                        let _e5718 = unpack2x16float(_e5695.w);
                        let _e5720 = unpack2x16float(_e5699.x);
                        let _e5722 = unpack2x16float(_e5699.y);
                        let _e5724 = unpack2x16float(_e5699.z);
                        let _e5726 = unpack2x16float(_e5699.w);
                        let _e5728 = unpack2x16float(_e5702.x);
                        let _e5784 = ((((((((((vec3<f32>(_e5704.x, _e5704.y, _e5706.x) * 0.282095f) + (vec3<f32>(_e5706.y, _e5708.x, _e5708.y) * _e4782)) + (vec3<f32>(_e5710.x, _e5710.y, _e5712.x) * _e4783)) + (vec3<f32>(_e5712.y, _e5714.x, _e5714.y) * _e4784)) + (vec3<f32>(_e5716.x, _e5716.y, _e5718.x) * _e4786)) + (vec3<f32>(_e5718.y, _e5720.x, _e5720.y) * _e4788)) + (vec3<f32>(_e5722.x, _e5722.y, _e5724.x) * _e4792)) + (vec3<f32>(_e5724.y, _e5726.x, _e5726.y) * _e4793)) + (vec3<f32>(_e5728.x, _e5728.y, unpack2x16float(_e5702.y).x) * _e4797)) * _e5688);
                        let _e5791 = min((_e4779 + vec3<i32>(1i, 1i, 1i)), _e4798);
                        let _e5800 = (_e4749 + ((_e5791.x + (_e4775.x * (_e5791.y + (_e4775.y * _e5791.z)))) * 4i));
                        let _e5807 = ((((((vec3<f32>(_e5791) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4738) * _e4712) * 2f) - _e4712) - _e4711);
                        let _e5813 = (dot((_e5807 * inverseSqrt(max(dot(_e5807, _e5807), 0.0000000001f))), _e4753) + 1f);
                        let _e5819 = (_e5800 + 3i);
                        let _e5823 = global_4.member[_e5819][1u];
                        let _e5828 = (((_e5252 * _e4781.z) * ((0.25f * (_e5813 * _e5813)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5823).y > 0.5f)));
                        let _e5831 = global_4.member[_e5800];
                        let _e5835 = global_4.member[(_e5800 + 1i)];
                        let _e5839 = global_4.member[(_e5800 + 2i)];
                        let _e5842 = global_4.member[_e5819];
                        let _e5844 = unpack2x16float(_e5831.x);
                        let _e5846 = unpack2x16float(_e5831.y);
                        let _e5848 = unpack2x16float(_e5831.z);
                        let _e5850 = unpack2x16float(_e5831.w);
                        let _e5852 = unpack2x16float(_e5835.x);
                        let _e5854 = unpack2x16float(_e5835.y);
                        let _e5856 = unpack2x16float(_e5835.z);
                        let _e5858 = unpack2x16float(_e5835.w);
                        let _e5860 = unpack2x16float(_e5839.x);
                        let _e5862 = unpack2x16float(_e5839.y);
                        let _e5864 = unpack2x16float(_e5839.z);
                        let _e5866 = unpack2x16float(_e5839.w);
                        let _e5868 = unpack2x16float(_e5842.x);
                        let _e5924 = ((((((((((vec3<f32>(_e5844.x, _e5844.y, _e5846.x) * 0.282095f) + (vec3<f32>(_e5846.y, _e5848.x, _e5848.y) * _e4782)) + (vec3<f32>(_e5850.x, _e5850.y, _e5852.x) * _e4783)) + (vec3<f32>(_e5852.y, _e5854.x, _e5854.y) * _e4784)) + (vec3<f32>(_e5856.x, _e5856.y, _e5858.x) * _e4786)) + (vec3<f32>(_e5858.y, _e5860.x, _e5860.y) * _e4788)) + (vec3<f32>(_e5862.x, _e5862.y, _e5864.x) * _e4792)) + (vec3<f32>(_e5864.y, _e5866.x, _e5866.y) * _e4793)) + (vec3<f32>(_e5868.x, _e5868.y, unpack2x16float(_e5842.y).x) * _e4797)) * _e5828);
                        let _e5929 = (((((((vec4<f32>(_e4939.x, _e4939.y, _e4939.z, _e4843) + vec4<f32>(_e5080.x, _e5080.y, _e5080.z, _e4984)) + vec4<f32>(_e5222.x, _e5222.y, _e5222.z, _e5126)) + vec4<f32>(_e5363.x, _e5363.y, _e5363.z, _e5267)) + vec4<f32>(_e5504.x, _e5504.y, _e5504.z, _e5408)) + vec4<f32>(_e5644.x, _e5644.y, _e5644.z, _e5548)) + vec4<f32>(_e5784.x, _e5784.y, _e5784.z, _e5688)) + vec4<f32>(_e5924.x, _e5924.y, _e5924.z, _e5828));
                        phi_25957_ = _e4674;
                        if (_e5929.w > 0.00001f) {
                            phi_25957_ = mix(_e4674, ((max(_e5929.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e5929.w)) * _e4743.z), vec3(_e4731));
                        }
                        let _e5941 = phi_25957_;
                        phi_25956_ = _e5941;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5943 = phi_25956_;
                        phi_25096_ = _e5943;
                        phi_25095_ = (_e4676 + 1i);
                    }
                }
                let _e9015 = local_78;
                phi_25097_ = _e9015;
            } else {
                phi_25097_ = _e4525;
            }
            let _e5946 = phi_25097_;
            phi_25325_ = _e4649;
            if (_e4664 > 0.5f) {
                if _e4292 {
                    let _e5949 = reflect(-(_e1284), _e4219);
                    let _e5951 = global.member_29;
                    let _e5970 = vec2<f32>(((atan2(((_e5951.z * _e5949.x) - (_e5951.w * _e5949.z)), -(((_e5951.w * _e5949.x) + (_e5951.z * _e5949.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5949.y, -1f, 1f)) * 0.31830987f));
                    let _e5971 = (_e4196 * 5f);
                    let _e5973 = min(i32(_e5971), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5975 = local_9[_e5973];
                    let _e5979 = ((_e5970 * vec2<f32>(_e5975.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5980 = floor(_e5979);
                    let _e5981 = (_e5979 - _e5980);
                    let _e5983 = i32(_e5980.x);
                    let _e5985 = i32(_e5980.y);
                    phi_25120_ = _e5983;
                    if (_e5983 < 0i) {
                        phi_25120_ = (_e5983 + _e5975.z);
                    }
                    let _e5990 = phi_25120_;
                    phi_25121_ = _e5990;
                    if (_e5990 >= _e5975.z) {
                        phi_25121_ = (_e5990 - _e5975.z);
                    }
                    let _e5995 = phi_25121_;
                    let _e5996 = (_e5995 + 1i);
                    let _e5998 = select(_e5996, 0i, (_e5996 == _e5975.z));
                    let _e6002 = min((_e5985 + 1i), (_e5975.w - 1i));
                    let _e6003 = max(_e5985, 0i);
                    let _e6004 = _e5975.xy;
                    let _e6007 = textureLoad(global_5, (_e6004 + vec2<i32>(_e5995, _e6003)), 0i);
                    let _e6011 = textureLoad(global_5, (_e6004 + vec2<i32>(_e5998, _e6003)), 0i);
                    let _e6015 = textureLoad(global_5, (_e6004 + vec2<i32>(_e5995, _e6002)), 0i);
                    let _e6019 = textureLoad(global_5, (_e6004 + vec2<i32>(_e5998, _e6002)), 0i);
                    let _e6022 = vec3(_e5981.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6030 = local_10[(_e5973 + 1i)];
                    let _e6034 = ((_e5970 * vec2<f32>(_e6030.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6035 = floor(_e6034);
                    let _e6036 = (_e6034 - _e6035);
                    let _e6038 = i32(_e6035.x);
                    let _e6040 = i32(_e6035.y);
                    phi_25127_ = _e6038;
                    if (_e6038 < 0i) {
                        phi_25127_ = (_e6038 + _e6030.z);
                    }
                    let _e6045 = phi_25127_;
                    phi_25128_ = _e6045;
                    if (_e6045 >= _e6030.z) {
                        phi_25128_ = (_e6045 - _e6030.z);
                    }
                    let _e6050 = phi_25128_;
                    let _e6051 = (_e6050 + 1i);
                    let _e6053 = select(_e6051, 0i, (_e6051 == _e6030.z));
                    let _e6057 = min((_e6040 + 1i), (_e6030.w - 1i));
                    let _e6058 = max(_e6040, 0i);
                    let _e6059 = _e6030.xy;
                    let _e6062 = textureLoad(global_5, (_e6059 + vec2<i32>(_e6050, _e6058)), 0i);
                    let _e6066 = textureLoad(global_5, (_e6059 + vec2<i32>(_e6053, _e6058)), 0i);
                    let _e6070 = textureLoad(global_5, (_e6059 + vec2<i32>(_e6050, _e6057)), 0i);
                    let _e6074 = textureLoad(global_5, (_e6059 + vec2<i32>(_e6053, _e6057)), 0i);
                    let _e6077 = vec3(_e6036.x);
                    let _e6089 = global.member_29[1u];
                    phi_25134_ = (mix(mix(mix(_e6007.xyz, _e6011.xyz, _e6022), mix(_e6015.xyz, _e6019.xyz, _e6022), vec3(_e5981.y)), mix(mix(_e6062.xyz, _e6066.xyz, _e6077), mix(_e6070.xyz, _e6074.xyz, _e6077), vec3(_e6036.y)), vec3((_e5971 - f32(_e5973)))) * _e6089);
                } else {
                    let _e6094 = global.member_9;
                    let _e6097 = global.member_8;
                    let _e6106 = global.member_8[3u];
                    phi_25134_ = mix((mix(_e6094.xyz, _e6097.xyz, vec3(((reflect(-(_e1284), _e4219).y * 0.5f) + 0.5f))) * _e6106), _e4525, vec3(_e4196));
                }
                let _e6111 = phi_25134_;
                let _e6113 = reflect(-(_e1284), _e4219);
                phi_25216_ = vec3<f32>(0f, 0f, 0f);
                phi_25150_ = 0f;
                phi_25149_ = 0i;
                loop {
                    let _e6116 = phi_25216_;
                    let _e6118 = phi_25150_;
                    let _e6120 = phi_25149_;
                    local_60 = _e6118;
                    local_61 = _e6116;
                    if (_e6120 < i32(_e4664)) {
                        if (_e6118 > 0.999f) {
                            break;
                        }
                        let _e6123 = (_e6120 * 8i);
                        let _e6126 = global_4.member[_e6123];
                        let _e6127 = bitcast<vec4<f32>>(_e6126);
                        let _e6131 = global_4.member[(_e6123 + 1i)];
                        let _e6132 = bitcast<vec4<f32>>(_e6131);
                        let _e6136 = global_4.member[(_e6123 + 2i)];
                        let _e6137 = bitcast<vec4<f32>>(_e6136);
                        let _e6138 = _e6127.xyz;
                        let _e6142 = _e6132.xyz;
                        let _e6146 = _e6137.xyz;
                        let _e6150 = vec3<f32>((dot(_e6138, _e1282) + _e6127.w), (dot(_e6142, _e1282) + _e6132.w), (dot(_e6146, _e1282) + _e6137.w));
                        let _e6154 = global_4.member[(_e6123 + 3i)];
                        let _e6155 = bitcast<vec4<f32>>(_e6154);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6160 = (_e6155.xyz - abs(_e6150));
                                let _e6165 = min(_e6160.x, min(_e6160.y, _e6160.z));
                                if (_e6165 <= 0f) {
                                    phi_25151_ = 0f;
                                    break;
                                }
                                if (_e6155.w <= 0f) {
                                    phi_25151_ = 1f;
                                    break;
                                }
                                let _e6169 = min((_e6165 / _e6155.w), 1f);
                                phi_25151_ = ((_e6169 * _e6169) * (3f - (2f * _e6169)));
                                break;
                            }
                        }
                        let _e6175 = phi_25151_;
                        if (_e6175 <= 0f) {
                            phi_25971_ = _e6116;
                            phi_25970_ = _e6118;
                            continue;
                        }
                        let _e6180 = global_4.member[(_e6123 + 4i)];
                        let _e6181 = bitcast<vec4<f32>>(_e6180);
                        let _e6185 = global_4.member[(_e6123 + 5i)];
                        let _e6186 = bitcast<vec4<f32>>(_e6185);
                        let _e6190 = vec3<f32>(dot(_e6138, _e6113), dot(_e6142, _e6113), dot(_e6146, _e6113));
                        if (_e6181.w > 0.5f) {
                            let _e6193 = _e6181.xyz;
                            let _e6195 = -(_e6193);
                            let _e6196 = clamp(_e6150, _e6195, _e6193);
                            let _e6200 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e6190));
                            let _e6204 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e6195, _e6193, step(vec3<f32>(0f, 0f, 0f), _e6190)) - _e6196) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e6190, _e6200)), _e6200);
                            let _e6213 = ((_e6196 + (_e6190 * max(min(_e6204.x, min(_e6204.y, _e6204.z)), 0f))) - _e6186.xyz);
                            if (dot(_e6213, _e6213) > 0.000000000001f) {
                                phi_25152_ = normalize(_e6213);
                            } else {
                                phi_25152_ = _e6190;
                            }
                            let _e6218 = phi_25152_;
                            phi_25153_ = _e6218;
                        } else {
                            phi_25153_ = _e6190;
                        }
                        let _e6220 = phi_25153_;
                        let _e6225 = global_4.member[(_e6123 + 6i)][0u];
                        let _e6226 = bitcast<i32>(_e6225);
                        let _e6237 = vec2<f32>(((atan2(_e6220.x, -(_e6220.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e6220.y, -1f, 1f)) * 0.31830987f));
                        let _e6238 = (_e4196 * 5f);
                        let _e6240 = min(i32(_e6238), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6242 = local_8[_e6240];
                        let _e6244 = (_e6226 + _e6242.x);
                        let _e6248 = ((_e6237 * vec2<f32>(_e6242.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6249 = floor(_e6248);
                        let _e6250 = (_e6248 - _e6249);
                        let _e6252 = i32(_e6249.x);
                        let _e6254 = i32(_e6249.y);
                        phi_25154_ = _e6252;
                        if (_e6252 < 0i) {
                            phi_25154_ = (_e6252 + _e6242.y);
                        }
                        let _e6259 = phi_25154_;
                        phi_25155_ = _e6259;
                        if (_e6259 >= _e6242.y) {
                            phi_25155_ = (_e6259 - _e6242.y);
                        }
                        let _e6264 = phi_25155_;
                        let _e6265 = (_e6264 + 1i);
                        let _e6267 = select(_e6265, 0i, (_e6265 == _e6242.y));
                        let _e6274 = (_e6244 + (max(_e6254, 0i) * _e6242.y));
                        let _e6275 = (_e6274 + _e6264);
                        let _e6280 = global_4.member[(_e6275 >> bitcast<u32>(1i))];
                        if ((_e6275 & 1i) == 0i) {
                            phi_25161_ = _e6280.xy;
                        } else {
                            phi_25161_ = _e6280.zw;
                        }
                        let _e6286 = phi_25161_;
                        let _e6288 = unpack2x16float(_e6286.x);
                        let _e6295 = (_e6274 + _e6267);
                        let _e6300 = global_4.member[(_e6295 >> bitcast<u32>(1i))];
                        if ((_e6295 & 1i) == 0i) {
                            phi_25163_ = _e6300.xy;
                        } else {
                            phi_25163_ = _e6300.zw;
                        }
                        let _e6306 = phi_25163_;
                        let _e6308 = unpack2x16float(_e6306.x);
                        let _e6316 = (_e6244 + (min((_e6254 + 1i), (_e6242.z - 1i)) * _e6242.y));
                        let _e6317 = (_e6316 + _e6264);
                        let _e6322 = global_4.member[(_e6317 >> bitcast<u32>(1i))];
                        if ((_e6317 & 1i) == 0i) {
                            phi_25166_ = _e6322.xy;
                        } else {
                            phi_25166_ = _e6322.zw;
                        }
                        let _e6328 = phi_25166_;
                        let _e6330 = unpack2x16float(_e6328.x);
                        let _e6337 = (_e6316 + _e6267);
                        let _e6342 = global_4.member[(_e6337 >> bitcast<u32>(1i))];
                        if ((_e6337 & 1i) == 0i) {
                            phi_25167_ = _e6342.xy;
                        } else {
                            phi_25167_ = _e6342.zw;
                        }
                        let _e6348 = phi_25167_;
                        let _e6350 = unpack2x16float(_e6348.x);
                        let _e6358 = vec3(_e6250.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6366 = local_7[(_e6240 + 1i)];
                        let _e6368 = (_e6226 + _e6366.x);
                        let _e6372 = ((_e6237 * vec2<f32>(_e6366.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6373 = floor(_e6372);
                        let _e6374 = (_e6372 - _e6373);
                        let _e6376 = i32(_e6373.x);
                        let _e6378 = i32(_e6373.y);
                        phi_25168_ = _e6376;
                        if (_e6376 < 0i) {
                            phi_25168_ = (_e6376 + _e6366.y);
                        }
                        let _e6383 = phi_25168_;
                        phi_25169_ = _e6383;
                        if (_e6383 >= _e6366.y) {
                            phi_25169_ = (_e6383 - _e6366.y);
                        }
                        let _e6388 = phi_25169_;
                        let _e6389 = (_e6388 + 1i);
                        let _e6391 = select(_e6389, 0i, (_e6389 == _e6366.y));
                        let _e6398 = (_e6368 + (max(_e6378, 0i) * _e6366.y));
                        let _e6399 = (_e6398 + _e6388);
                        let _e6404 = global_4.member[(_e6399 >> bitcast<u32>(1i))];
                        if ((_e6399 & 1i) == 0i) {
                            phi_25175_ = _e6404.xy;
                        } else {
                            phi_25175_ = _e6404.zw;
                        }
                        let _e6410 = phi_25175_;
                        let _e6412 = unpack2x16float(_e6410.x);
                        let _e6419 = (_e6398 + _e6391);
                        let _e6424 = global_4.member[(_e6419 >> bitcast<u32>(1i))];
                        if ((_e6419 & 1i) == 0i) {
                            phi_25177_ = _e6424.xy;
                        } else {
                            phi_25177_ = _e6424.zw;
                        }
                        let _e6430 = phi_25177_;
                        let _e6432 = unpack2x16float(_e6430.x);
                        let _e6440 = (_e6368 + (min((_e6378 + 1i), (_e6366.z - 1i)) * _e6366.y));
                        let _e6441 = (_e6440 + _e6388);
                        let _e6446 = global_4.member[(_e6441 >> bitcast<u32>(1i))];
                        if ((_e6441 & 1i) == 0i) {
                            phi_25180_ = _e6446.xy;
                        } else {
                            phi_25180_ = _e6446.zw;
                        }
                        let _e6452 = phi_25180_;
                        let _e6454 = unpack2x16float(_e6452.x);
                        let _e6461 = (_e6440 + _e6391);
                        let _e6466 = global_4.member[(_e6461 >> bitcast<u32>(1i))];
                        if ((_e6461 & 1i) == 0i) {
                            phi_25181_ = _e6466.xy;
                        } else {
                            phi_25181_ = _e6466.zw;
                        }
                        let _e6472 = phi_25181_;
                        let _e6474 = unpack2x16float(_e6472.x);
                        let _e6482 = vec3(_e6374.x);
                        let _e6495 = (_e6175 * (1f - _e6118));
                        phi_25971_ = (_e6116 + ((mix(mix(mix(vec3<f32>(_e6288.x, _e6288.y, unpack2x16float(_e6286.y).x), vec3<f32>(_e6308.x, _e6308.y, unpack2x16float(_e6306.y).x), _e6358), mix(vec3<f32>(_e6330.x, _e6330.y, unpack2x16float(_e6328.y).x), vec3<f32>(_e6350.x, _e6350.y, unpack2x16float(_e6348.y).x), _e6358), vec3(_e6250.y)), mix(mix(vec3<f32>(_e6412.x, _e6412.y, unpack2x16float(_e6410.y).x), vec3<f32>(_e6432.x, _e6432.y, unpack2x16float(_e6430.y).x), _e6482), mix(vec3<f32>(_e6454.x, _e6454.y, unpack2x16float(_e6452.y).x), vec3<f32>(_e6474.x, _e6474.y, unpack2x16float(_e6472.y).x), _e6482), vec3(_e6374.y)), vec3((_e6238 - f32(_e6240)))) * _e6186.w) * _e6495));
                        phi_25970_ = (_e6118 + _e6495);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6500 = phi_25971_;
                        let _e6502 = phi_25970_;
                        phi_25216_ = _e6500;
                        phi_25150_ = _e6502;
                        phi_25149_ = (_e6120 + 1i);
                    }
                }
                let _e6505 = local_60;
                let _e6509 = local_61;
                let _e6510 = (_e6509 + (_e6111 * (1f - _e6505)));
                phi_5237_ = _e1932;
                if _e1932 {
                    let _e6513 = global.member_33[2u];
                    phi_5237_ = (_e6513 > 0.5f);
                }
                let _e6516 = phi_5237_;
                phi_25326_ = _e6510;
                if _e6516 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6519 = global.member_31;
                            let _e6520 = _e6519.xyz;
                            let _e6523 = global.member_33[0u];
                            let _e6528 = global.member_31[3u];
                            let _e6537 = global.member_32[1u];
                            let _e6543 = global.member_32[0u];
                            let _e6546 = (((_e6543 * (1f - smoothstep((_e6523 * 0.5f), _e6523, abs((dot(_e6520, _e1282) - _e6528))))) * smoothstep(0.5f, 0.9f, dot(_e1289, _e6520))) * (1f - smoothstep((_e6537 * 0.5f), _e6537, _e4196)));
                            if (_e6546 <= 0f) {
                                phi_25292_ = _e6510;
                                break;
                            }
                            let _e6553 = global.member_32[3u];
                            let _e6555 = (_e1282 + ((_e1274 - (_e6520 * dot(_e1274, _e6520))) * _e6553));
                            let _e6557 = global.member_30;
                            let _e6562 = (_e6557 * vec4<f32>(_e6555.x, _e6555.y, _e6555.z, 1f));
                            let _e6574 = global.member_32[2u];
                            phi_25291_ = 0f;
                            phi_25290_ = vec3<f32>(0f, 0f, 0f);
                            phi_25289_ = 0i;
                            loop {
                                let _e6577 = phi_25291_;
                                let _e6579 = phi_25290_;
                                let _e6581 = phi_25289_;
                                local_62 = _e6579;
                                local_63 = _e6577;
                                if (_e6581 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6583 = f32(_e6581);
                                    let _e6588 = (_e6583 * 2.3999631f);
                                    let _e6592 = global.member_33[1u];
                                    let _e6597 = ((((vec2<f32>(_e6562.x, -(_e6562.y)) / vec2(_e6562.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6588) * _e6592), sin(_e6588)) * (sqrt(((_e6583 + 0.5f) * 0.083333336f)) * (_e6574 * _e4196))));
                                    let _e6599 = min(_e6597, (vec2<f32>(1f, 1f) - _e6597));
                                    let _e6603 = smoothstep(0f, 0.04f, min(_e6599.x, _e6599.y));
                                    let _e6605 = textureSampleLevel(global_23, global_6, clamp(_e6597, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6606 = _e6605.xyz;
                                    phi_25291_ = (_e6577 + (_e6605.w * _e6603));
                                    phi_25290_ = (_e6579 + ((_e6606 / (vec3<f32>(1f, 1f, 1f) - min(_e6606, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6603));
                                    phi_25289_ = (_e6581 + 1i);
                                }
                            }
                            let _e6617 = local_62;
                            let _e6620 = local_63;
                            phi_25292_ = mix(_e6510, ((_e6617 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6510 * (1f - (_e6620 * 0.083333336f)))), vec3(_e6546));
                            break;
                        }
                    }
                    let _e6628 = phi_25292_;
                    phi_25326_ = _e6628;
                }
                let _e6630 = phi_25326_;
                phi_25325_ = _e6630;
            }
            let _e6632 = phi_25325_;
            phi_25584_ = (_e4661 + (((_e4656 * (_e5946 - _e4525)) + (_e4654 * (_e6632 - _e4649))) * _e2018));
        }
        let _e6641 = phi_25584_;
        let _e6644 = global.member_13[3u];
        phi_25662_ = _e6641;
        if (_e6644 > 0.5f) {
            let _e6647 = global.member_11;
            let _e6652 = global.member_11[3u];
            let _e6654 = global_3;
            let _e6655 = _e6654.xy;
            let _e6657 = global.member_12;
            let _e6662 = global.member_13;
            let _e6665 = clamp(floor((_e6655 * _e6657.xy)), vec2<f32>(0f, 0f), (_e6662.xy - vec2<f32>(1f, 1f)));
            let _e6670 = global.member_12[2u];
            let _e6674 = global.member_12[3u];
            let _e6679 = global.member_13[2u];
            let _e6684 = global.member_13[1u];
            let _e6690 = global.member_13[0u];
            let _e6694 = u32(((((clamp(floor(((log2(max((dot(_e6647.xyz, _e1282) + _e6652), 0.000001f)) * _e6670) + _e6674)), 0f, (_e6679 - 1f)) * _e6684) + _e6665.y) * _e6690) + _e6665.x));
            let _e6701 = global_21.member[(_e6694 >> bitcast<u32>(2i))][(_e6694 & 3u)];
            let _e6702 = (_e6701 & 65535u);
            phi_25583_ = _e6641;
            phi_25427_ = _e6702;
            loop {
                let _e6706 = phi_25583_;
                let _e6708 = phi_25427_;
                local_82 = _e6706;
                if (_e6708 < (_e6702 + (_e6701 >> bitcast<u32>(16i)))) {
                    let _e6711 = (_e6708 / 3u);
                    let _e6718 = global_22.member[(_e6711 >> bitcast<u32>(2i))][(_e6711 & 3u)];
                    let _e6724 = ((_e6718 >> bitcast<u32>(((_e6708 - (_e6711 * 3u)) * 10u))) & 1023u);
                    let _e6727 = global_17.member[_e6724];
                    let _e6729 = (_e6727.xyz - _e1282);
                    let _e6730 = dot(_e6729, _e6729);
                    let _e6732 = (_e6730 * _e6727.w);
                    let _e6735 = clamp((1f - (_e6732 * _e6732)), 0f, 1f);
                    let _e6738 = (_e6729 * inverseSqrt(max(_e6730, 0.00000001f)));
                    let _e6741 = global_19.member[_e6724];
                    let _e6744 = global_20.member[_e6724];
                    let _e6752 = clamp(((dot(-(_e6738), _e6744.xyz) * _e6741.w) + _e6744.w), 0f, 1f);
                    let _e6759 = (_e6741.xyz * ((((_e6735 * _e6735) * _e6752) * _e6752) / max(_e6730, 0.0001f)));
                    phi_25581_ = _e6759;
                    if _e1292 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6763 = global.member_21[2u];
                                let _e6764 = u32(_e6763);
                                if (_e6724 < _e6764) {
                                    let _e6768 = global.member_26[_e6724];
                                    let _e6771 = global.member_15[_e6724];
                                    let _e6780 = (_e6768.z * max((_e6771 * vec4<f32>(_e1282.x, _e1282.y, _e1282.z, 1f)).w, 0f));
                                    let _e6783 = global.member_25[0u];
                                    let _e6789 = global.member_25[1u];
                                    let _e6792 = ((_e1282 + (_e1289 * (_e6780 * _e6783))) + (_e6738 * (_e6780 * _e6789)));
                                    let _e6797 = (_e6771 * vec4<f32>(_e6792.x, _e6792.y, _e6792.z, 1f));
                                    if (_e6797.w <= 0f) {
                                        phi_25464_ = 1f;
                                        break;
                                    }
                                    let _e6802 = (_e6797.xyz / vec3(_e6797.w));
                                    let _e6804 = (_e6802.x < 0f);
                                    phi_18060_ = _e6804;
                                    if !(_e6804) {
                                        phi_18060_ = (_e6802.x > 1f);
                                    }
                                    let _e6808 = phi_18060_;
                                    phi_18067_ = _e6808;
                                    if !(_e6808) {
                                        phi_18067_ = (_e6802.y < 0f);
                                    }
                                    let _e6813 = phi_18067_;
                                    phi_18074_ = _e6813;
                                    if !(_e6813) {
                                        phi_18074_ = (_e6802.y > 1f);
                                    }
                                    let _e6818 = phi_18074_;
                                    phi_18081_ = _e6818;
                                    if !(_e6818) {
                                        phi_18081_ = (_e6802.z > 1f);
                                    }
                                    let _e6823 = phi_18081_;
                                    if _e6823 {
                                        phi_25464_ = 1f;
                                        break;
                                    }
                                    let _e6826 = _e6768.xy;
                                    let _e6828 = global.member_23;
                                    let _e6829 = _e6828.zw;
                                    let _e6832 = global.member_25[3u];
                                    let _e6834 = (_e6826 + (_e6802.xy * _e6829));
                                    let _e6836 = global.member_22;
                                    let _e6837 = _e6836.xy;
                                    let _e6838 = (_e6837 * 0.5f);
                                    let _e6839 = (_e6826 + _e6838);
                                    let _e6841 = ((_e6826 + _e6829) - _e6838);
                                    let _e6846 = vec4<f32>(_e6839.x, _e6839.y, _e6841.x, _e6841.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6850 = global.member_25[2u];
                                            let _e6851 = i32(_e6850);
                                            if (_e6851 > 0i) {
                                                let _e6858 = (fract((52.982918f * fract(dot(_e6655, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_25463_ = vec2<f32>(cos(_e6858), sin(_e6858));
                                                phi_25461_ = 0f;
                                                phi_25460_ = 0f;
                                                phi_25459_ = 0i;
                                                loop {
                                                    let _e6865 = phi_25463_;
                                                    let _e6867 = phi_25461_;
                                                    let _e6869 = phi_25460_;
                                                    let _e6871 = phi_25459_;
                                                    local_64 = _e6869;
                                                    local_65 = _e6867;
                                                    if (_e6871 < _e6851) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6875 = ((f32(_e6871) + 0.5f) * (1f / f32(_e6851)));
                                                        let _e6879 = (1f - (0.5f * _e6875));
                                                        let _e6884 = clamp((_e6834 + ((_e6865 * sqrt(_e6875)) * (_e6837 * _e6832))), _e6846.xy, _e6846.zw);
                                                        let _e6889 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6884.x, _e6884.y, _e6802.z).xy, _e6802.z);
                                                        phi_25463_ = vec2<f32>(((_e6865.x * -0.7373688f) - (_e6865.y * 0.6754903f)), ((_e6865.x * 0.6754903f) + (_e6865.y * -0.7373688f)));
                                                        phi_25461_ = (_e6867 + _e6879);
                                                        phi_25460_ = (_e6869 + (_e6879 * _e6889));
                                                        phi_25459_ = (_e6871 + 1i);
                                                    }
                                                }
                                                let _e6904 = local_64;
                                                let _e6906 = local_65;
                                                phi_25462_ = (_e6904 / _e6906);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6911 = global.member_22[2u];
                                                    let _e6912 = i32(_e6911);
                                                    if (_e6912 <= 0i) {
                                                        let _e6916 = clamp(_e6834, _e6846.xy, _e6846.zw);
                                                        let _e6921 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6916.x, _e6916.y, _e6802.z).xy, _e6802.z);
                                                        phi_25458_ = _e6921;
                                                        break;
                                                    }
                                                    let _e6923 = ((_e6834 / _e6837) + vec2<f32>(0.5f, 0.5f));
                                                    let _e6924 = floor(_e6923);
                                                    let _e6925 = (_e6923 - _e6924);
                                                    let _e6927 = (_e6912 == 1i);
                                                    if _e6927 {
                                                        let _e6928 = (_e6925 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e6928);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e6928);
                                                        let _e6934 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e6925) / _e6934) - vec2<f32>(1f, 1f));
                                                        let _e6938 = local_3[1i];
                                                        local_4[1i] = ((_e6925 / _e6938) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e6942 = (_e6925 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e6942);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e6942);
                                                        let _e6950 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e6925 * 2f)) / _e6950) - vec2<f32>(2f, 2f));
                                                        let _e6955 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e6925) / _e6955);
                                                        let _e6958 = local_3[2i];
                                                        local_4[2i] = ((_e6925 / _e6958) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e6963 = select(3i, 2i, _e6927);
                                                    phi_25451_ = 0f;
                                                    phi_25448_ = 0i;
                                                    loop {
                                                        let _e6965 = phi_25451_;
                                                        let _e6967 = phi_25448_;
                                                        local_66 = _e6965;
                                                        if (_e6967 < _e6963) {
                                                            phi_25457_ = _e6965;
                                                            phi_25454_ = 0i;
                                                            loop {
                                                                let _e6970 = phi_25457_;
                                                                let _e6972 = phi_25454_;
                                                                local_80 = _e6970;
                                                                if (_e6972 < _e6963) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e6976 = local_4[_e6972][0u];
                                                                    let _e6979 = local_4[_e6967][1u];
                                                                    let _e6985 = clamp((_e6837 * ((_e6924 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6976, _e6979))), _e6846.xy, _e6846.zw);
                                                                    let _e6988 = local_3[_e6972][0u];
                                                                    let _e6991 = local_3[_e6967][1u];
                                                                    let _e6997 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6985.x, _e6985.y, _e6802.z).xy, _e6802.z);
                                                                    phi_25457_ = (_e6970 + ((_e6988 * _e6991) * _e6997));
                                                                    phi_25454_ = (_e6972 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9069 = local_80;
                                                            phi_25451_ = _e9069;
                                                            phi_25448_ = (_e6967 + 1i);
                                                        }
                                                    }
                                                    let _e7003 = local_66;
                                                    phi_25458_ = (_e7003 * select(0.0069444445f, 0.0625f, _e6927));
                                                    break;
                                                }
                                            }
                                            let _e7006 = phi_25458_;
                                            phi_25462_ = _e7006;
                                            break;
                                        }
                                    }
                                    let _e7008 = phi_25462_;
                                    phi_25464_ = _e7008;
                                    break;
                                }
                                let _e7009 = (_e6724 - _e6764);
                                let _e7012 = global.member_21[3u];
                                if (_e7009 >= u32(_e7012)) {
                                    phi_25464_ = 1f;
                                    break;
                                }
                                let _e7017 = global.member_27[_e7009];
                                let _e7020 = global.member_28[_e7009];
                                let _e7022 = _e7017.xyz;
                                let _e7025 = (_e7017.w * length((_e1282 - _e7022)));
                                let _e7028 = global.member_25[0u];
                                let _e7034 = global.member_25[1u];
                                let _e7038 = (((_e1282 + (_e1289 * (_e7025 * _e7028))) + (_e6738 * (_e7025 * _e7034))) - _e7022);
                                let _e7039 = abs(_e7038);
                                let _e7042 = (_e7039.x >= _e7039.y);
                                phi_18153_ = _e7042;
                                if _e7042 {
                                    phi_18153_ = (_e7039.x >= _e7039.z);
                                }
                                let _e7046 = phi_18153_;
                                if _e7046 {
                                    phi_25430_ = select(1i, 0i, (_e7038.x > 0f));
                                    phi_25428_ = _e7039.x;
                                } else {
                                    let _e7051 = (_e7039.y >= _e7039.z);
                                    if _e7051 {
                                        phi_25431_ = select(3i, 2i, (_e7038.y > 0f));
                                    } else {
                                        phi_25431_ = select(5i, 4i, (_e7038.z > 0f));
                                    }
                                    let _e7059 = phi_25431_;
                                    phi_25430_ = _e7059;
                                    phi_25428_ = select(_e7039.z, _e7039.y, _e7051);
                                }
                                let _e7062 = phi_25430_;
                                let _e7064 = phi_25428_;
                                if (_e7064 <= 0f) {
                                    phi_25464_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e7067 = local_5[_e7062];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e7070 = local_6[_e7062];
                                let _e7075 = global.member_24[2u];
                                let _e7078 = (vec2<f32>(dot(_e7038, _e7067), dot(_e7038, _e7070)) / vec2((_e7064 * _e7075)));
                                let _e7082 = (_e7020.z + (_e7020.w / _e7064));
                                if (_e7082 > 1f) {
                                    phi_25464_ = 1f;
                                    break;
                                }
                                let _e7097 = global.member_24;
                                let _e7098 = _e7097.xy;
                                let _e7100 = (_e7020.xy + (vec2<f32>(f32((_e7062 - (i32(floor((f32(_e7062) / f32(3i)))) * 3i))), f32((_e7062 / 3i))) * _e7098));
                                let _e7110 = global.member_25[3u];
                                let _e7112 = (_e7100 + (vec2<f32>((0.5f + (0.5f * _e7078.x)), (0.5f - (0.5f * _e7078.y))) * _e7098));
                                let _e7114 = global.member_22;
                                let _e7115 = _e7114.xy;
                                let _e7116 = (_e7115 * 0.5f);
                                let _e7117 = (_e7100 + _e7116);
                                let _e7119 = ((_e7100 + _e7098) - _e7116);
                                let _e7124 = vec4<f32>(_e7117.x, _e7117.y, _e7119.x, _e7119.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7128 = global.member_25[2u];
                                        let _e7129 = i32(_e7128);
                                        if (_e7129 > 0i) {
                                            let _e7136 = (fract((52.982918f * fract(dot(_e6655, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_25447_ = vec2<f32>(cos(_e7136), sin(_e7136));
                                            phi_25445_ = 0f;
                                            phi_25444_ = 0f;
                                            phi_25443_ = 0i;
                                            loop {
                                                let _e7143 = phi_25447_;
                                                let _e7145 = phi_25445_;
                                                let _e7147 = phi_25444_;
                                                let _e7149 = phi_25443_;
                                                local_67 = _e7147;
                                                local_68 = _e7145;
                                                if (_e7149 < _e7129) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7153 = ((f32(_e7149) + 0.5f) * (1f / f32(_e7129)));
                                                    let _e7157 = (1f - (0.5f * _e7153));
                                                    let _e7162 = clamp((_e7112 + ((_e7143 * sqrt(_e7153)) * (_e7115 * _e7110))), _e7124.xy, _e7124.zw);
                                                    let _e7167 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7162.x, _e7162.y, _e7082).xy, _e7082);
                                                    phi_25447_ = vec2<f32>(((_e7143.x * -0.7373688f) - (_e7143.y * 0.6754903f)), ((_e7143.x * 0.6754903f) + (_e7143.y * -0.7373688f)));
                                                    phi_25445_ = (_e7145 + _e7157);
                                                    phi_25444_ = (_e7147 + (_e7157 * _e7167));
                                                    phi_25443_ = (_e7149 + 1i);
                                                }
                                            }
                                            let _e7182 = local_67;
                                            let _e7184 = local_68;
                                            phi_25446_ = (_e7182 / _e7184);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7189 = global.member_22[2u];
                                                let _e7190 = i32(_e7189);
                                                if (_e7190 <= 0i) {
                                                    let _e7194 = clamp(_e7112, _e7124.xy, _e7124.zw);
                                                    let _e7199 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7194.x, _e7194.y, _e7082).xy, _e7082);
                                                    phi_25442_ = _e7199;
                                                    break;
                                                }
                                                let _e7201 = ((_e7112 / _e7115) + vec2<f32>(0.5f, 0.5f));
                                                let _e7202 = floor(_e7201);
                                                let _e7203 = (_e7201 - _e7202);
                                                let _e7205 = (_e7190 == 1i);
                                                if _e7205 {
                                                    let _e7206 = (_e7203 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e7206);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e7206);
                                                    let _e7212 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e7203) / _e7212) - vec2<f32>(1f, 1f));
                                                    let _e7216 = local_1[1i];
                                                    local_2[1i] = ((_e7203 / _e7216) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e7220 = (_e7203 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e7220);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e7220);
                                                    let _e7228 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e7203 * 2f)) / _e7228) - vec2<f32>(2f, 2f));
                                                    let _e7233 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e7203) / _e7233);
                                                    let _e7236 = local_1[2i];
                                                    local_2[2i] = ((_e7203 / _e7236) + vec2<f32>(2f, 2f));
                                                }
                                                let _e7241 = select(3i, 2i, _e7205);
                                                phi_25435_ = 0f;
                                                phi_25432_ = 0i;
                                                loop {
                                                    let _e7243 = phi_25435_;
                                                    let _e7245 = phi_25432_;
                                                    local_69 = _e7243;
                                                    if (_e7245 < _e7241) {
                                                        phi_25441_ = _e7243;
                                                        phi_25438_ = 0i;
                                                        loop {
                                                            let _e7248 = phi_25441_;
                                                            let _e7250 = phi_25438_;
                                                            local_81 = _e7248;
                                                            if (_e7250 < _e7241) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e7254 = local_2[_e7250][0u];
                                                                let _e7257 = local_2[_e7245][1u];
                                                                let _e7263 = clamp((_e7115 * ((_e7202 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7254, _e7257))), _e7124.xy, _e7124.zw);
                                                                let _e7266 = local_1[_e7250][0u];
                                                                let _e7269 = local_1[_e7245][1u];
                                                                let _e7275 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7263.x, _e7263.y, _e7082).xy, _e7082);
                                                                phi_25441_ = (_e7248 + ((_e7266 * _e7269) * _e7275));
                                                                phi_25438_ = (_e7250 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9088 = local_81;
                                                        phi_25435_ = _e9088;
                                                        phi_25432_ = (_e7245 + 1i);
                                                    }
                                                }
                                                let _e7281 = local_69;
                                                phi_25442_ = (_e7281 * select(0.0069444445f, 0.0625f, _e7205));
                                                break;
                                            }
                                        }
                                        let _e7284 = phi_25442_;
                                        phi_25446_ = _e7284;
                                        break;
                                    }
                                }
                                let _e7286 = phi_25446_;
                                phi_25464_ = _e7286;
                                break;
                            }
                        }
                        let _e7288 = phi_25464_;
                        phi_25581_ = (_e6759 * _e7288);
                    }
                    let _e7291 = phi_25581_;
                    let _e7293 = normalize((_e6738 + _e1284));
                    let _e7295 = clamp(dot(_e1274, _e6738), 0f, 1f);
                    let _e7297 = clamp(dot(_e1274, _e7293), 0f, 1f);
                    let _e7303 = (_e4201 + (_e4238 * pow((1f - clamp(dot(_e1284, _e7293), 0f, 1f)), 5f)));
                    let _e7306 = (((_e7297 * _e7297) * _e4243) + 1f);
                    local_79 = (_e6706 + (((((vec3<f32>(1f, 1f, 1f) - _e7303) * _e4199) + ((_e7303 * ((_e4241 / ((3.1415927f * _e7306) * _e7306)) * (0.5f / max(((_e7295 * _e4253) + (_e4233 * sqrt((((_e7295 * _e7295) * _e4250) + _e4241)))), 0.00001f)))) * 3.1415927f)) * _e7295) * _e7291));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9055 = local_79;
                    phi_25583_ = _e9055;
                    phi_25427_ = (_e6708 + bitcast<u32>(1i));
                }
            }
            let _e9099 = local_82;
            phi_25662_ = _e9099;
        }
        let _e7331 = phi_25662_;
        phi_25658_ = _e7331;
    }
    let _e7333 = phi_25658_;
    let _e7336 = global_9.member_1[1u];
    let _e7340 = global_9.member_5;
    let _e7342 = textureSample(global_32, global_6, _e299);
    let _e7345 = global_29;
    let _e7350 = global_31[2u];
    let _e7354 = -(length(_e1283));
    let _e7357 = global.member_7[3u];
    let _e7363 = global.member_9[3u];
    phi_25748_ = (1f - exp((_e7354 * _e7357)));
    if (_e7363 != 0f) {
        let _e7367 = (_e7363 * (_e1282 - _e1281).y);
        if (abs(_e7367) < 0.0001f) {
            phi_25745_ = (1f - (0.5f * _e7367));
        } else {
            phi_25745_ = ((1f - exp(min(-(_e7367), 60f))) / _e7367);
        }
        let _e7378 = phi_25745_;
        let _e7382 = global.member_6[1u];
        let _e7385 = global.member_6[3u];
        phi_25748_ = (1f - exp(((_e7354 * (_e7357 * exp(min((-(_e7363) * (_e7382 - _e7385)), 30f)))) * _e7378)));
    }
    let _e7396 = phi_25748_;
    let _e7398 = global.member_7;
    let _e7404 = global.member_34[2u];
    phi_25799_ = mix((mix(_e7333, _e1924, vec3(_e7336)) + (((_e7340.xyz * _e7342.xyz) * (vec3<f32>(1f, 1f, 1f) + _e7345.yzw)) * _e7350)), _e7398.xyz, vec3(_e7396));
    if (_e7404 > 0.5f) {
        let _e7408 = global.member_29[0u];
        if (_e7408 > 0.5f) {
            let _e7411 = global.member_29;
            let _e7418 = ((_e7411.z * _e1274.x) - (_e7411.w * _e1274.z));
            let _e7422 = ((_e7411.w * _e1274.x) + (_e7411.z * _e1274.z));
            let _e7426 = (1.092548f * _e7418);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1274.y), (0.488603f * _e7422), (0.488603f * _e7418), (_e7426 * _e1274.y), ((1.092548f * _e1274.y) * _e7422), (0.315392f * (((3f * _e7422) * _e7422) - 1f)), (_e7426 * _e7422), (0.546274f * ((_e7418 * _e7418) - (_e1274.y * _e1274.y))));
            phi_25758_ = vec3<f32>(0f, 0f, 0f);
            phi_25757_ = 0i;
            loop {
                let _e7441 = phi_25758_;
                let _e7443 = phi_25757_;
                local_70 = _e7441;
                if (_e7443 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e7447 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e7443, 0i)), 0i);
                    let _e7450 = local[_e7443];
                    phi_25758_ = (_e7441 + (_e7447.xyz * _e7450));
                    phi_25757_ = (_e7443 + 1i);
                }
            }
            let _e7455 = local_70;
            let _e7459 = global.member_29[1u];
            phi_25759_ = (max(_e7455, vec3<f32>(0f, 0f, 0f)) * _e7459);
        } else {
            let _e7462 = global.member_9;
            let _e7465 = global.member_8;
            let _e7474 = global.member_8[3u];
            phi_25759_ = (mix(_e7462.xyz, _e7465.xyz, vec3(((_e1274.y * 0.5f) + 0.5f))) * _e7474);
        }
        let _e7477 = phi_25759_;
        let _e7480 = global.member_34[1u];
        phi_25764_ = _e7477;
        if (_e7480 > 0.5f) {
            let _e7485 = global.member_34[0u];
            phi_25763_ = _e7477;
            phi_25762_ = 0i;
            loop {
                let _e7488 = phi_25763_;
                let _e7490 = phi_25762_;
                local_83 = _e7488;
                if (_e7490 < i32(_e7480)) {
                    let _e7493 = (8i * (i32(_e7485) + _e7490));
                    let _e7497 = global_4.member[(_e7493 + 3i)];
                    let _e7498 = bitcast<vec4<f32>>(_e7497);
                    let _e7501 = global_4.member[_e7493];
                    let _e7502 = bitcast<vec4<f32>>(_e7501);
                    let _e7506 = global_4.member[(_e7493 + 1i)];
                    let _e7507 = bitcast<vec4<f32>>(_e7506);
                    let _e7511 = global_4.member[(_e7493 + 2i)];
                    let _e7512 = bitcast<vec4<f32>>(_e7511);
                    let _e7513 = _e7502.xyz;
                    let _e7517 = _e7507.xyz;
                    let _e7521 = _e7512.xyz;
                    let _e7525 = vec3<f32>((dot(_e7513, _e1282) + _e7502.w), (dot(_e7517, _e1282) + _e7507.w), (dot(_e7521, _e1282) + _e7512.w));
                    let _e7526 = _e7498.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7530 = (_e7526 - abs(_e7525));
                            let _e7535 = min(_e7530.x, min(_e7530.y, _e7530.z));
                            if (_e7535 <= 0f) {
                                phi_25802_ = 0f;
                                break;
                            }
                            if (_e7498.w <= 0f) {
                                phi_25802_ = 1f;
                                break;
                            }
                            let _e7539 = min((_e7535 / _e7498.w), 1f);
                            phi_25802_ = ((_e7539 * _e7539) * (3f - (2f * _e7539)));
                            break;
                        }
                    }
                    let _e7545 = phi_25802_;
                    if (_e7545 <= 0f) {
                        phi_26000_ = _e7488;
                        continue;
                    }
                    let _e7550 = global_4.member[(_e7493 + 4i)];
                    let _e7552 = bitcast<vec4<f32>>(_e7550).xyz;
                    let _e7556 = global_4.member[(_e7493 + 5i)];
                    let _e7557 = bitcast<vec4<f32>>(_e7556);
                    let _e7562 = global_4.member[(_e7493 + 6i)][0u];
                    let _e7563 = bitcast<i32>(_e7562);
                    let _e7564 = dot(_e7513, _e1274);
                    let _e7565 = dot(_e7517, _e1274);
                    let _e7566 = dot(_e7521, _e1274);
                    let _e7567 = vec3<f32>(_e7564, _e7565, _e7566);
                    let _e7573 = ((_e1282 + (_e1274 * _e7557.x)) + (_e1284 * _e7557.y));
                    let _e7588 = clamp(((((vec3<f32>((dot(_e7513, _e7573) + _e7502.w), (dot(_e7517, _e7573) + _e7507.w), (dot(_e7521, _e7573) + _e7512.w)) + _e7526) / max((_e7526 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e7552) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e7552 - vec3<f32>(1f, 1f, 1f)));
                    let _e7589 = vec3<i32>(_e7552);
                    let _e7593 = min(vec3<i32>(_e7588), max((_e7589 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7595 = (_e7588 - vec3<f32>(_e7593));
                    let _e7596 = (0.488603f * _e7565);
                    let _e7597 = (0.488603f * _e7566);
                    let _e7598 = (0.488603f * _e7564);
                    let _e7599 = (1.092548f * _e7564);
                    let _e7600 = (_e7599 * _e7565);
                    let _e7602 = ((1.092548f * _e7565) * _e7566);
                    let _e7606 = (0.315392f * (((3f * _e7566) * _e7566) - 1f));
                    let _e7607 = (_e7599 * _e7566);
                    let _e7611 = (0.546274f * ((_e7564 * _e7564) - (_e7565 * _e7565)));
                    let _e7612 = (_e7589 - vec3<i32>(1i, 1i, 1i));
                    let _e7613 = min(_e7593, _e7612);
                    let _e7624 = (_e7563 + ((_e7613.x + (_e7589.x * (_e7613.y + (_e7589.y * _e7613.z)))) * 4i));
                    let _e7625 = (vec3<f32>(1f, 1f, 1f) - _e7595);
                    let _e7632 = ((((((vec3<f32>(_e7613) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7552) * _e7526) * 2f) - _e7526) - _e7525);
                    let _e7638 = (dot((_e7632 * inverseSqrt(max(dot(_e7632, _e7632), 0.0000000001f))), _e7567) + 1f);
                    let _e7641 = (_e7625.x * _e7625.y);
                    let _e7648 = (_e7624 + 3i);
                    let _e7652 = global_4.member[_e7648][1u];
                    let _e7657 = (((_e7641 * _e7625.z) * ((0.25f * (_e7638 * _e7638)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7652).y > 0.5f)));
                    let _e7660 = global_4.member[_e7624];
                    let _e7664 = global_4.member[(_e7624 + 1i)];
                    let _e7668 = global_4.member[(_e7624 + 2i)];
                    let _e7671 = global_4.member[_e7648];
                    let _e7673 = unpack2x16float(_e7660.x);
                    let _e7675 = unpack2x16float(_e7660.y);
                    let _e7677 = unpack2x16float(_e7660.z);
                    let _e7679 = unpack2x16float(_e7660.w);
                    let _e7681 = unpack2x16float(_e7664.x);
                    let _e7683 = unpack2x16float(_e7664.y);
                    let _e7685 = unpack2x16float(_e7664.z);
                    let _e7687 = unpack2x16float(_e7664.w);
                    let _e7689 = unpack2x16float(_e7668.x);
                    let _e7691 = unpack2x16float(_e7668.y);
                    let _e7693 = unpack2x16float(_e7668.z);
                    let _e7695 = unpack2x16float(_e7668.w);
                    let _e7697 = unpack2x16float(_e7671.x);
                    let _e7753 = ((((((((((vec3<f32>(_e7673.x, _e7673.y, _e7675.x) * 0.282095f) + (vec3<f32>(_e7675.y, _e7677.x, _e7677.y) * _e7596)) + (vec3<f32>(_e7679.x, _e7679.y, _e7681.x) * _e7597)) + (vec3<f32>(_e7681.y, _e7683.x, _e7683.y) * _e7598)) + (vec3<f32>(_e7685.x, _e7685.y, _e7687.x) * _e7600)) + (vec3<f32>(_e7687.y, _e7689.x, _e7689.y) * _e7602)) + (vec3<f32>(_e7691.x, _e7691.y, _e7693.x) * _e7606)) + (vec3<f32>(_e7693.y, _e7695.x, _e7695.y) * _e7607)) + (vec3<f32>(_e7697.x, _e7697.y, unpack2x16float(_e7671.y).x) * _e7611)) * _e7657);
                    let _e7759 = min((_e7593 + vec3<i32>(1i, 0i, 0i)), _e7612);
                    let _e7768 = (_e7563 + ((_e7759.x + (_e7589.x * (_e7759.y + (_e7589.y * _e7759.z)))) * 4i));
                    let _e7775 = ((((((vec3<f32>(_e7759) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7552) * _e7526) * 2f) - _e7526) - _e7525);
                    let _e7781 = (dot((_e7775 * inverseSqrt(max(dot(_e7775, _e7775), 0.0000000001f))), _e7567) + 1f);
                    let _e7783 = (_e7595.x * _e7625.y);
                    let _e7789 = (_e7768 + 3i);
                    let _e7793 = global_4.member[_e7789][1u];
                    let _e7798 = (((_e7783 * _e7625.z) * ((0.25f * (_e7781 * _e7781)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7793).y > 0.5f)));
                    let _e7801 = global_4.member[_e7768];
                    let _e7805 = global_4.member[(_e7768 + 1i)];
                    let _e7809 = global_4.member[(_e7768 + 2i)];
                    let _e7812 = global_4.member[_e7789];
                    let _e7814 = unpack2x16float(_e7801.x);
                    let _e7816 = unpack2x16float(_e7801.y);
                    let _e7818 = unpack2x16float(_e7801.z);
                    let _e7820 = unpack2x16float(_e7801.w);
                    let _e7822 = unpack2x16float(_e7805.x);
                    let _e7824 = unpack2x16float(_e7805.y);
                    let _e7826 = unpack2x16float(_e7805.z);
                    let _e7828 = unpack2x16float(_e7805.w);
                    let _e7830 = unpack2x16float(_e7809.x);
                    let _e7832 = unpack2x16float(_e7809.y);
                    let _e7834 = unpack2x16float(_e7809.z);
                    let _e7836 = unpack2x16float(_e7809.w);
                    let _e7838 = unpack2x16float(_e7812.x);
                    let _e7894 = ((((((((((vec3<f32>(_e7814.x, _e7814.y, _e7816.x) * 0.282095f) + (vec3<f32>(_e7816.y, _e7818.x, _e7818.y) * _e7596)) + (vec3<f32>(_e7820.x, _e7820.y, _e7822.x) * _e7597)) + (vec3<f32>(_e7822.y, _e7824.x, _e7824.y) * _e7598)) + (vec3<f32>(_e7826.x, _e7826.y, _e7828.x) * _e7600)) + (vec3<f32>(_e7828.y, _e7830.x, _e7830.y) * _e7602)) + (vec3<f32>(_e7832.x, _e7832.y, _e7834.x) * _e7606)) + (vec3<f32>(_e7834.y, _e7836.x, _e7836.y) * _e7607)) + (vec3<f32>(_e7838.x, _e7838.y, unpack2x16float(_e7812.y).x) * _e7611)) * _e7798);
                    let _e7901 = min((_e7593 + vec3<i32>(0i, 1i, 0i)), _e7612);
                    let _e7910 = (_e7563 + ((_e7901.x + (_e7589.x * (_e7901.y + (_e7589.y * _e7901.z)))) * 4i));
                    let _e7917 = ((((((vec3<f32>(_e7901) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7552) * _e7526) * 2f) - _e7526) - _e7525);
                    let _e7923 = (dot((_e7917 * inverseSqrt(max(dot(_e7917, _e7917), 0.0000000001f))), _e7567) + 1f);
                    let _e7925 = (_e7625.x * _e7595.y);
                    let _e7931 = (_e7910 + 3i);
                    let _e7935 = global_4.member[_e7931][1u];
                    let _e7940 = (((_e7925 * _e7625.z) * ((0.25f * (_e7923 * _e7923)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7935).y > 0.5f)));
                    let _e7943 = global_4.member[_e7910];
                    let _e7947 = global_4.member[(_e7910 + 1i)];
                    let _e7951 = global_4.member[(_e7910 + 2i)];
                    let _e7954 = global_4.member[_e7931];
                    let _e7956 = unpack2x16float(_e7943.x);
                    let _e7958 = unpack2x16float(_e7943.y);
                    let _e7960 = unpack2x16float(_e7943.z);
                    let _e7962 = unpack2x16float(_e7943.w);
                    let _e7964 = unpack2x16float(_e7947.x);
                    let _e7966 = unpack2x16float(_e7947.y);
                    let _e7968 = unpack2x16float(_e7947.z);
                    let _e7970 = unpack2x16float(_e7947.w);
                    let _e7972 = unpack2x16float(_e7951.x);
                    let _e7974 = unpack2x16float(_e7951.y);
                    let _e7976 = unpack2x16float(_e7951.z);
                    let _e7978 = unpack2x16float(_e7951.w);
                    let _e7980 = unpack2x16float(_e7954.x);
                    let _e8036 = ((((((((((vec3<f32>(_e7956.x, _e7956.y, _e7958.x) * 0.282095f) + (vec3<f32>(_e7958.y, _e7960.x, _e7960.y) * _e7596)) + (vec3<f32>(_e7962.x, _e7962.y, _e7964.x) * _e7597)) + (vec3<f32>(_e7964.y, _e7966.x, _e7966.y) * _e7598)) + (vec3<f32>(_e7968.x, _e7968.y, _e7970.x) * _e7600)) + (vec3<f32>(_e7970.y, _e7972.x, _e7972.y) * _e7602)) + (vec3<f32>(_e7974.x, _e7974.y, _e7976.x) * _e7606)) + (vec3<f32>(_e7976.y, _e7978.x, _e7978.y) * _e7607)) + (vec3<f32>(_e7980.x, _e7980.y, unpack2x16float(_e7954.y).x) * _e7611)) * _e7940);
                    let _e8043 = min((_e7593 + vec3<i32>(1i, 1i, 0i)), _e7612);
                    let _e8052 = (_e7563 + ((_e8043.x + (_e7589.x * (_e8043.y + (_e7589.y * _e8043.z)))) * 4i));
                    let _e8059 = ((((((vec3<f32>(_e8043) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7552) * _e7526) * 2f) - _e7526) - _e7525);
                    let _e8065 = (dot((_e8059 * inverseSqrt(max(dot(_e8059, _e8059), 0.0000000001f))), _e7567) + 1f);
                    let _e8066 = (_e7595.x * _e7595.y);
                    let _e8072 = (_e8052 + 3i);
                    let _e8076 = global_4.member[_e8072][1u];
                    let _e8081 = (((_e8066 * _e7625.z) * ((0.25f * (_e8065 * _e8065)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8076).y > 0.5f)));
                    let _e8084 = global_4.member[_e8052];
                    let _e8088 = global_4.member[(_e8052 + 1i)];
                    let _e8092 = global_4.member[(_e8052 + 2i)];
                    let _e8095 = global_4.member[_e8072];
                    let _e8097 = unpack2x16float(_e8084.x);
                    let _e8099 = unpack2x16float(_e8084.y);
                    let _e8101 = unpack2x16float(_e8084.z);
                    let _e8103 = unpack2x16float(_e8084.w);
                    let _e8105 = unpack2x16float(_e8088.x);
                    let _e8107 = unpack2x16float(_e8088.y);
                    let _e8109 = unpack2x16float(_e8088.z);
                    let _e8111 = unpack2x16float(_e8088.w);
                    let _e8113 = unpack2x16float(_e8092.x);
                    let _e8115 = unpack2x16float(_e8092.y);
                    let _e8117 = unpack2x16float(_e8092.z);
                    let _e8119 = unpack2x16float(_e8092.w);
                    let _e8121 = unpack2x16float(_e8095.x);
                    let _e8177 = ((((((((((vec3<f32>(_e8097.x, _e8097.y, _e8099.x) * 0.282095f) + (vec3<f32>(_e8099.y, _e8101.x, _e8101.y) * _e7596)) + (vec3<f32>(_e8103.x, _e8103.y, _e8105.x) * _e7597)) + (vec3<f32>(_e8105.y, _e8107.x, _e8107.y) * _e7598)) + (vec3<f32>(_e8109.x, _e8109.y, _e8111.x) * _e7600)) + (vec3<f32>(_e8111.y, _e8113.x, _e8113.y) * _e7602)) + (vec3<f32>(_e8115.x, _e8115.y, _e8117.x) * _e7606)) + (vec3<f32>(_e8117.y, _e8119.x, _e8119.y) * _e7607)) + (vec3<f32>(_e8121.x, _e8121.y, unpack2x16float(_e8095.y).x) * _e7611)) * _e8081);
                    let _e8184 = min((_e7593 + vec3<i32>(0i, 0i, 1i)), _e7612);
                    let _e8193 = (_e7563 + ((_e8184.x + (_e7589.x * (_e8184.y + (_e7589.y * _e8184.z)))) * 4i));
                    let _e8200 = ((((((vec3<f32>(_e8184) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7552) * _e7526) * 2f) - _e7526) - _e7525);
                    let _e8206 = (dot((_e8200 * inverseSqrt(max(dot(_e8200, _e8200), 0.0000000001f))), _e7567) + 1f);
                    let _e8213 = (_e8193 + 3i);
                    let _e8217 = global_4.member[_e8213][1u];
                    let _e8222 = (((_e7641 * _e7595.z) * ((0.25f * (_e8206 * _e8206)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8217).y > 0.5f)));
                    let _e8225 = global_4.member[_e8193];
                    let _e8229 = global_4.member[(_e8193 + 1i)];
                    let _e8233 = global_4.member[(_e8193 + 2i)];
                    let _e8236 = global_4.member[_e8213];
                    let _e8238 = unpack2x16float(_e8225.x);
                    let _e8240 = unpack2x16float(_e8225.y);
                    let _e8242 = unpack2x16float(_e8225.z);
                    let _e8244 = unpack2x16float(_e8225.w);
                    let _e8246 = unpack2x16float(_e8229.x);
                    let _e8248 = unpack2x16float(_e8229.y);
                    let _e8250 = unpack2x16float(_e8229.z);
                    let _e8252 = unpack2x16float(_e8229.w);
                    let _e8254 = unpack2x16float(_e8233.x);
                    let _e8256 = unpack2x16float(_e8233.y);
                    let _e8258 = unpack2x16float(_e8233.z);
                    let _e8260 = unpack2x16float(_e8233.w);
                    let _e8262 = unpack2x16float(_e8236.x);
                    let _e8318 = ((((((((((vec3<f32>(_e8238.x, _e8238.y, _e8240.x) * 0.282095f) + (vec3<f32>(_e8240.y, _e8242.x, _e8242.y) * _e7596)) + (vec3<f32>(_e8244.x, _e8244.y, _e8246.x) * _e7597)) + (vec3<f32>(_e8246.y, _e8248.x, _e8248.y) * _e7598)) + (vec3<f32>(_e8250.x, _e8250.y, _e8252.x) * _e7600)) + (vec3<f32>(_e8252.y, _e8254.x, _e8254.y) * _e7602)) + (vec3<f32>(_e8256.x, _e8256.y, _e8258.x) * _e7606)) + (vec3<f32>(_e8258.y, _e8260.x, _e8260.y) * _e7607)) + (vec3<f32>(_e8262.x, _e8262.y, unpack2x16float(_e8236.y).x) * _e7611)) * _e8222);
                    let _e8325 = min((_e7593 + vec3<i32>(1i, 0i, 1i)), _e7612);
                    let _e8334 = (_e7563 + ((_e8325.x + (_e7589.x * (_e8325.y + (_e7589.y * _e8325.z)))) * 4i));
                    let _e8341 = ((((((vec3<f32>(_e8325) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7552) * _e7526) * 2f) - _e7526) - _e7525);
                    let _e8347 = (dot((_e8341 * inverseSqrt(max(dot(_e8341, _e8341), 0.0000000001f))), _e7567) + 1f);
                    let _e8353 = (_e8334 + 3i);
                    let _e8357 = global_4.member[_e8353][1u];
                    let _e8362 = (((_e7783 * _e7595.z) * ((0.25f * (_e8347 * _e8347)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8357).y > 0.5f)));
                    let _e8365 = global_4.member[_e8334];
                    let _e8369 = global_4.member[(_e8334 + 1i)];
                    let _e8373 = global_4.member[(_e8334 + 2i)];
                    let _e8376 = global_4.member[_e8353];
                    let _e8378 = unpack2x16float(_e8365.x);
                    let _e8380 = unpack2x16float(_e8365.y);
                    let _e8382 = unpack2x16float(_e8365.z);
                    let _e8384 = unpack2x16float(_e8365.w);
                    let _e8386 = unpack2x16float(_e8369.x);
                    let _e8388 = unpack2x16float(_e8369.y);
                    let _e8390 = unpack2x16float(_e8369.z);
                    let _e8392 = unpack2x16float(_e8369.w);
                    let _e8394 = unpack2x16float(_e8373.x);
                    let _e8396 = unpack2x16float(_e8373.y);
                    let _e8398 = unpack2x16float(_e8373.z);
                    let _e8400 = unpack2x16float(_e8373.w);
                    let _e8402 = unpack2x16float(_e8376.x);
                    let _e8458 = ((((((((((vec3<f32>(_e8378.x, _e8378.y, _e8380.x) * 0.282095f) + (vec3<f32>(_e8380.y, _e8382.x, _e8382.y) * _e7596)) + (vec3<f32>(_e8384.x, _e8384.y, _e8386.x) * _e7597)) + (vec3<f32>(_e8386.y, _e8388.x, _e8388.y) * _e7598)) + (vec3<f32>(_e8390.x, _e8390.y, _e8392.x) * _e7600)) + (vec3<f32>(_e8392.y, _e8394.x, _e8394.y) * _e7602)) + (vec3<f32>(_e8396.x, _e8396.y, _e8398.x) * _e7606)) + (vec3<f32>(_e8398.y, _e8400.x, _e8400.y) * _e7607)) + (vec3<f32>(_e8402.x, _e8402.y, unpack2x16float(_e8376.y).x) * _e7611)) * _e8362);
                    let _e8465 = min((_e7593 + vec3<i32>(0i, 1i, 1i)), _e7612);
                    let _e8474 = (_e7563 + ((_e8465.x + (_e7589.x * (_e8465.y + (_e7589.y * _e8465.z)))) * 4i));
                    let _e8481 = ((((((vec3<f32>(_e8465) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7552) * _e7526) * 2f) - _e7526) - _e7525);
                    let _e8487 = (dot((_e8481 * inverseSqrt(max(dot(_e8481, _e8481), 0.0000000001f))), _e7567) + 1f);
                    let _e8493 = (_e8474 + 3i);
                    let _e8497 = global_4.member[_e8493][1u];
                    let _e8502 = (((_e7925 * _e7595.z) * ((0.25f * (_e8487 * _e8487)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8497).y > 0.5f)));
                    let _e8505 = global_4.member[_e8474];
                    let _e8509 = global_4.member[(_e8474 + 1i)];
                    let _e8513 = global_4.member[(_e8474 + 2i)];
                    let _e8516 = global_4.member[_e8493];
                    let _e8518 = unpack2x16float(_e8505.x);
                    let _e8520 = unpack2x16float(_e8505.y);
                    let _e8522 = unpack2x16float(_e8505.z);
                    let _e8524 = unpack2x16float(_e8505.w);
                    let _e8526 = unpack2x16float(_e8509.x);
                    let _e8528 = unpack2x16float(_e8509.y);
                    let _e8530 = unpack2x16float(_e8509.z);
                    let _e8532 = unpack2x16float(_e8509.w);
                    let _e8534 = unpack2x16float(_e8513.x);
                    let _e8536 = unpack2x16float(_e8513.y);
                    let _e8538 = unpack2x16float(_e8513.z);
                    let _e8540 = unpack2x16float(_e8513.w);
                    let _e8542 = unpack2x16float(_e8516.x);
                    let _e8598 = ((((((((((vec3<f32>(_e8518.x, _e8518.y, _e8520.x) * 0.282095f) + (vec3<f32>(_e8520.y, _e8522.x, _e8522.y) * _e7596)) + (vec3<f32>(_e8524.x, _e8524.y, _e8526.x) * _e7597)) + (vec3<f32>(_e8526.y, _e8528.x, _e8528.y) * _e7598)) + (vec3<f32>(_e8530.x, _e8530.y, _e8532.x) * _e7600)) + (vec3<f32>(_e8532.y, _e8534.x, _e8534.y) * _e7602)) + (vec3<f32>(_e8536.x, _e8536.y, _e8538.x) * _e7606)) + (vec3<f32>(_e8538.y, _e8540.x, _e8540.y) * _e7607)) + (vec3<f32>(_e8542.x, _e8542.y, unpack2x16float(_e8516.y).x) * _e7611)) * _e8502);
                    let _e8605 = min((_e7593 + vec3<i32>(1i, 1i, 1i)), _e7612);
                    let _e8614 = (_e7563 + ((_e8605.x + (_e7589.x * (_e8605.y + (_e7589.y * _e8605.z)))) * 4i));
                    let _e8621 = ((((((vec3<f32>(_e8605) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7552) * _e7526) * 2f) - _e7526) - _e7525);
                    let _e8627 = (dot((_e8621 * inverseSqrt(max(dot(_e8621, _e8621), 0.0000000001f))), _e7567) + 1f);
                    let _e8633 = (_e8614 + 3i);
                    let _e8637 = global_4.member[_e8633][1u];
                    let _e8642 = (((_e8066 * _e7595.z) * ((0.25f * (_e8627 * _e8627)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8637).y > 0.5f)));
                    let _e8645 = global_4.member[_e8614];
                    let _e8649 = global_4.member[(_e8614 + 1i)];
                    let _e8653 = global_4.member[(_e8614 + 2i)];
                    let _e8656 = global_4.member[_e8633];
                    let _e8658 = unpack2x16float(_e8645.x);
                    let _e8660 = unpack2x16float(_e8645.y);
                    let _e8662 = unpack2x16float(_e8645.z);
                    let _e8664 = unpack2x16float(_e8645.w);
                    let _e8666 = unpack2x16float(_e8649.x);
                    let _e8668 = unpack2x16float(_e8649.y);
                    let _e8670 = unpack2x16float(_e8649.z);
                    let _e8672 = unpack2x16float(_e8649.w);
                    let _e8674 = unpack2x16float(_e8653.x);
                    let _e8676 = unpack2x16float(_e8653.y);
                    let _e8678 = unpack2x16float(_e8653.z);
                    let _e8680 = unpack2x16float(_e8653.w);
                    let _e8682 = unpack2x16float(_e8656.x);
                    let _e8738 = ((((((((((vec3<f32>(_e8658.x, _e8658.y, _e8660.x) * 0.282095f) + (vec3<f32>(_e8660.y, _e8662.x, _e8662.y) * _e7596)) + (vec3<f32>(_e8664.x, _e8664.y, _e8666.x) * _e7597)) + (vec3<f32>(_e8666.y, _e8668.x, _e8668.y) * _e7598)) + (vec3<f32>(_e8670.x, _e8670.y, _e8672.x) * _e7600)) + (vec3<f32>(_e8672.y, _e8674.x, _e8674.y) * _e7602)) + (vec3<f32>(_e8676.x, _e8676.y, _e8678.x) * _e7606)) + (vec3<f32>(_e8678.y, _e8680.x, _e8680.y) * _e7607)) + (vec3<f32>(_e8682.x, _e8682.y, unpack2x16float(_e8656.y).x) * _e7611)) * _e8642);
                    let _e8743 = (((((((vec4<f32>(_e7753.x, _e7753.y, _e7753.z, _e7657) + vec4<f32>(_e7894.x, _e7894.y, _e7894.z, _e7798)) + vec4<f32>(_e8036.x, _e8036.y, _e8036.z, _e7940)) + vec4<f32>(_e8177.x, _e8177.y, _e8177.z, _e8081)) + vec4<f32>(_e8318.x, _e8318.y, _e8318.z, _e8222)) + vec4<f32>(_e8458.x, _e8458.y, _e8458.z, _e8362)) + vec4<f32>(_e8598.x, _e8598.y, _e8598.z, _e8502)) + vec4<f32>(_e8738.x, _e8738.y, _e8738.z, _e8642));
                    phi_26001_ = _e7488;
                    if (_e8743.w > 0.00001f) {
                        phi_26001_ = mix(_e7488, ((max(_e8743.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8743.w)) * _e7557.z), vec3(_e7545));
                    }
                    let _e8755 = phi_26001_;
                    phi_26000_ = _e8755;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8757 = phi_26000_;
                    phi_25763_ = _e8757;
                    phi_25762_ = (_e7490 + 1i);
                }
            }
            let _e9114 = local_83;
            phi_25764_ = _e9114;
        }
        let _e8760 = phi_25764_;
        phi_25799_ = (_e8760 * _e2018);
    }
    let _e8763 = phi_25799_;
    let _e8766 = global.member_33[3u];
    phi_25800_ = _e8763;
    if (_e8766 > 0.5f) {
        phi_25800_ = (_e8763 / (vec3<f32>(1f, 1f, 1f) + _e8763));
    }
    let _e8771 = phi_25800_;
    global_33 = vec4<f32>(_e8771.x, _e8771.y, _e8771.z, (((_e467 * _e470) * _e457.w) * _e478));
    let _e8776 = global_35;
    let _e8777 = global_36;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8777.w <= 0f) {
                phi_25801_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_25801_ = (((_e8777.xy / vec2(_e8777.w)) - (_e8776.xy / vec2(_e8776.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8791 = phi_25801_;
    global_34 = _e8791;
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

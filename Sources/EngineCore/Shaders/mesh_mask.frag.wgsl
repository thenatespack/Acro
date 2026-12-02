// Generated from mesh_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 507e97cde271f224
// glsl-fnv1a64: 4f56061c7a0a3fa1

diagnostic(off, derivative_uniformity);

struct type_21 {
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
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_45 {
    member: array<vec4<f32>, 1024>,
}

struct type_49 {
    member: array<vec4<u32>, 1024>,
}

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @location(1) member_1: vec2<f32>,
}

@group(0) @binding(0) 
var<uniform> global: type_21;
@group(1) @binding(1) 
var global_1: sampler_comparison;
@group(1) @binding(0) 
var global_2: texture_depth_2d;
var<private> global_3: vec4<f32>;
@group(2) @binding(14) 
var global_4: texture_2d<f32>;
@group(2) @binding(17) 
var global_5: sampler;
@group(2) @binding(15) 
var global_6: texture_2d<f32>;
@group(2) @binding(23) 
var global_7: sampler;
@group(2) @binding(2) 
var<uniform> global_8: type_39;
var<private> global_9: vec3<f32>;
var<private> global_10: vec4<f32>;
var<private> global_11: vec3<f32>;
var<private> global_12: vec3<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
@group(2) @binding(11) 
var global_15: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_16: type_45;
var<private> global_17: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_18: type_45;
@group(2) @binding(5) 
var<uniform> global_19: type_45;
@group(2) @binding(6) 
var<uniform> global_20: type_49;
@group(2) @binding(7) 
var<uniform> global_21: type_49;
@group(2) @binding(12) 
var global_22: texture_2d<f32>;
var<private> global_23: vec2<f32>;
@group(2) @binding(9) 
var global_24: texture_2d<f32>;
var<private> global_25: vec4<f32>;
var<private> global_26: bool;
var<private> global_27: vec4<f32>;
@group(2) @binding(10) 
var global_28: texture_2d<f32>;
@group(2) @binding(13) 
var global_29: texture_2d<f32>;
var<private> global_30: vec4<f32>;
var<private> global_31: vec2<f32>;
var<private> global_32: vec4<f32>;
var<private> global_33: vec4<f32>;

fn function_() {
    var local: array<vec2<f32>, 3>;
    var local_1: array<vec2<f32>, 3>;
    var local_2: array<vec2<f32>, 3>;
    var local_3: array<vec2<f32>, 3>;
    var local_4: array<vec3<f32>, 6>;
    var local_5: array<vec3<f32>, 6>;
    var local_6: array<vec4<i32>, 6>;
    var local_7: array<vec4<i32>, 6>;
    var local_8: array<f32, 9>;
    var local_9: array<vec2<f32>, 3>;
    var local_10: array<vec2<f32>, 3>;
    var local_11: array<vec2<f32>, 3>;
    var local_12: array<vec2<f32>, 3>;
    var local_13: array<vec3<f32>, 6>;
    var local_14: array<vec3<f32>, 6>;
    var local_15: array<f32, 9>;
    var local_16: array<vec2<f32>, 3>;
    var local_17: array<vec2<f32>, 3>;
    var local_18: array<vec2<f32>, 3>;
    var local_19: array<vec2<f32>, 3>;
    var local_20: array<vec3<f32>, 4>;
    var local_21: array<vec3<f32>, 4>;
    var phi_10792_: vec2<f32>;
    var phi_10793_: vec2<f32>;
    var phi_10794_: vec2<f32>;
    var phi_10795_: vec2<f32>;
    var phi_10796_: vec2<f32>;
    var phi_10797_: vec2<f32>;
    var phi_10798_: vec2<f32>;
    var phi_10799_: vec2<f32>;
    var phi_10800_: vec2<f32>;
    var phi_10801_: vec4<f32>;
    var phi_10802_: vec4<f32>;
    var phi_10803_: vec4<f32>;
    var phi_10974_: vec4<f32>;
    var phi_10952_: vec2<f32>;
    var phi_10925_: vec4<f32>;
    var phi_10905_: vec2<f32>;
    var phi_10880_: vec4<f32>;
    var phi_10861_: vec2<f32>;
    var phi_10842_: vec3<f32>;
    var phi_10822_: vec3<f32>;
    var phi_10804_: vec4<f32>;
    var phi_10807_: vec3<f32>;
    var phi_10805_: f32;
    var local_22: vec3<f32>;
    var phi_11691_: vec2<f32>;
    var phi_11626_: f32;
    var phi_11117_: vec3<f32>;
    var phi_10810_: vec3<f32>;
    var phi_10837_: vec3<f32>;
    var phi_11518_: vec4<f32>;
    var phi_10819_: vec3<f32>;
    var phi_10811_: vec3<f32>;
    var phi_10892_: vec2<f32>;
    var phi_10893_: vec3<f32>;
    var phi_10943_: vec3<f32>;
    var phi_10936_: vec2<f32>;
    var phi_10937_: vec3<f32>;
    var phi_10992_: vec3<f32>;
    var phi_10985_: vec2<f32>;
    var phi_10986_: vec3<f32>;
    var phi_10993_: vec3<f32>;
    var phi_10813_: vec2<f32>;
    var phi_10814_: vec3<f32>;
    var phi_10999_: vec3<f32>;
    var phi_10998_: vec3<f32>;
    var phi_10997_: vec3<f32>;
    var phi_10994_: f32;
    var phi_3275_: bool;
    var phi_11768_: vec3<f32>;
    var phi_11000_: i32;
    var phi_5758_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_11002_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_5948_: bool;
    var phi_5955_: bool;
    var phi_5962_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_11019_: vec2<f32>;
    var phi_11017_: f32;
    var phi_11016_: f32;
    var phi_11015_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_11007_: f32;
    var phi_11004_: i32;
    var phi_11013_: f32;
    var phi_11010_: i32;
    var local_33: f32;
    var phi_11014_: f32;
    var phi_11018_: f32;
    var phi_11020_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_11031_: f32;
    var phi_6427_: bool;
    var phi_6434_: bool;
    var phi_6441_: bool;
    var local_38: f32;
    var phi_11049_: vec2<f32>;
    var phi_11047_: f32;
    var phi_11046_: f32;
    var phi_11045_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_11037_: f32;
    var phi_11034_: i32;
    var phi_11043_: f32;
    var phi_11040_: i32;
    var local_41: f32;
    var phi_11044_: f32;
    var phi_11048_: f32;
    var phi_11050_: f32;
    var phi_11076_: f32;
    var phi_11073_: vec3<f32>;
    var phi_11075_: f32;
    var phi_11072_: vec3<f32>;
    var phi_11078_: vec3<f32>;
    var phi_11077_: f32;
    var phi_11821_: f32;
    var phi_11749_: vec3<f32>;
    var phi_11376_: vec4<f32>;
    var phi_11462_: vec4<f32>;
    var phi_11463_: vec4<f32>;
    var phi_11464_: vec4<f32>;
    var phi_11465_: f32;
    var phi_11490_: vec4<f32>;
    var phi_11502_: vec4<f32>;
    var phi_11503_: vec4<f32>;
    var phi_11504_: vec4<f32>;
    var phi_11563_: f32;
    var phi_11923_: f32;
    var phi_12102_: vec3<f32>;
    var phi_12101_: i32;
    var local_42: vec3<f32>;
    var phi_12103_: vec3<f32>;
    var phi_12113_: vec3<f32>;
    var phi_12110_: u32;
    var phi_7350_: bool;
    var phi_7357_: bool;
    var phi_7364_: bool;
    var phi_7371_: bool;
    var phi_12313_: vec2<f32>;
    var phi_12311_: f32;
    var phi_12310_: f32;
    var phi_12309_: i32;
    var local_43: f32;
    var local_44: f32;
    var phi_12301_: f32;
    var phi_12298_: i32;
    var phi_12307_: f32;
    var phi_12304_: i32;
    var local_45: f32;
    var phi_12308_: f32;
    var phi_12312_: f32;
    var phi_7443_: bool;
    var phi_12281_: i32;
    var phi_12280_: i32;
    var phi_12278_: f32;
    var phi_12297_: vec2<f32>;
    var phi_12295_: f32;
    var phi_12294_: f32;
    var phi_12293_: i32;
    var local_46: f32;
    var local_47: f32;
    var phi_12285_: f32;
    var phi_12282_: i32;
    var phi_12291_: f32;
    var phi_12288_: i32;
    var local_48: f32;
    var phi_12292_: f32;
    var phi_12296_: f32;
    var phi_12314_: f32;
    var phi_12380_: vec3<f32>;
    var phi_12112_: vec3<f32>;
    var phi_11593_: vec4<f32>;
    var phi_11607_: vec4<f32>;
    var phi_11608_: vec4<f32>;
    var phi_11609_: vec4<f32>;
    var phi_11758_: f32;
    var phi_11740_: f32;
    var phi_11806_: vec3<f32>;
    var phi_11805_: vec3<f32>;
    var phi_11810_: f32;
    var phi_11809_: f32;
    var phi_11937_: vec3<f32>;
    var phi_11841_: vec3<f32>;
    var phi_11840_: i32;
    var local_49: vec3<f32>;
    var phi_11844_: i32;
    var phi_11845_: i32;
    var phi_11851_: i32;
    var phi_11852_: i32;
    var phi_11895_: vec3<f32>;
    var phi_11883_: vec2<f32>;
    var phi_11859_: vec3<f32>;
    var phi_3788_: bool;
    var phi_11879_: f32;
    var phi_11878_: vec3<f32>;
    var phi_11877_: i32;
    var local_50: vec3<f32>;
    var local_51: f32;
    var phi_11880_: vec3<f32>;
    var phi_11904_: vec3<f32>;
    var phi_12059_: vec3<f32>;
    var phi_11940_: u32;
    var phi_9385_: bool;
    var phi_9392_: bool;
    var phi_9399_: bool;
    var phi_9406_: bool;
    var phi_11976_: vec2<f32>;
    var phi_11974_: f32;
    var phi_11973_: f32;
    var phi_11972_: i32;
    var local_52: f32;
    var local_53: f32;
    var phi_11964_: f32;
    var phi_11961_: i32;
    var phi_11970_: f32;
    var phi_11967_: i32;
    var local_54: f32;
    var phi_11971_: f32;
    var phi_11975_: f32;
    var phi_9478_: bool;
    var phi_11944_: i32;
    var phi_11943_: i32;
    var phi_11941_: f32;
    var phi_11960_: vec2<f32>;
    var phi_11958_: f32;
    var phi_11957_: f32;
    var phi_11956_: i32;
    var local_55: f32;
    var local_56: f32;
    var phi_11948_: f32;
    var phi_11945_: i32;
    var phi_11954_: f32;
    var phi_11951_: i32;
    var local_57: f32;
    var phi_11955_: f32;
    var phi_11959_: f32;
    var phi_11977_: f32;
    var phi_12057_: vec3<f32>;
    var phi_12114_: vec3<f32>;
    var phi_12111_: vec3<f32>;
    var phi_12157_: f32;
    var phi_12160_: f32;
    var phi_12161_: vec3<f32>;
    var phi_12277_: vec2<f32>;
    var local_58: vec2<f32>;
    var local_59: f32;
    var local_60: f32;
    var local_61: vec3<f32>;
    var local_62: f32;
    var local_63: f32;
    var local_64: vec3<f32>;
    var local_65: vec3<f32>;
    var local_66: f32;
    var local_67: f32;
    var local_68: vec3<f32>;

    let _e246 = global_8.member_2;
    let _e248 = global_23;
    let _e252 = global_8.member_2[2u];
    let _e255 = global_8.member_3;
    let _e260 = global_8.member_3[2u];
    let _e262 = vec2<f32>((dot(_e246.xy, _e248) + _e252), (dot(_e255.xy, _e248) + _e260));
    let _e265 = global_8.member_7[0u];
    let _e266 = (_e265 > 0f);
    if _e266 {
        let _e269 = global_8.member_7[1u];
        let _e270 = global_12;
        let _e271 = global_13;
        let _e272 = global_14;
        let _e275 = global_9;
        let _e278 = normalize((transpose(mat3x3<f32>(_e270, _e271, _e272)) * normalize(_e275)));
        let _e281 = max((abs(_e278) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e282 = (_e281 * _e281);
        let _e290 = (_e282 / vec3(max(((_e282.x + _e282.y) + _e282.z), 0.00000001f)));
        let _e291 = global_11;
        let _e292 = (_e291 * _e265);
        let _e293 = dpdx(_e291);
        let _e294 = (_e293 * _e265);
        let _e295 = dpdy(_e291);
        let _e296 = (_e295 * _e265);
        let _e298 = global_8.member_7;
        let _e299 = _e298.zw;
        let _e302 = ((_e269 > 0.5f) && (_e269 < 1.5f));
        if _e302 {
            phi_10792_ = _e292.yz;
        } else {
            phi_10792_ = vec2<f32>(_e292.z, -(_e292.y));
        }
        let _e309 = phi_10792_;
        let _e310 = (_e309 + _e299);
        let _e311 = (_e269 > 1.5f);
        if _e311 {
            phi_10793_ = _e292.zx;
        } else {
            phi_10793_ = _e292.xz;
        }
        let _e315 = phi_10793_;
        let _e316 = (_e315 + _e299);
        if _e302 {
            phi_10794_ = _e292.yx;
        } else {
            phi_10794_ = vec2<f32>(_e292.x, -(_e292.y));
        }
        let _e323 = phi_10794_;
        let _e324 = (_e323 + _e299);
        if _e302 {
            phi_10795_ = _e294.yz;
        } else {
            phi_10795_ = vec2<f32>(_e294.z, -(_e294.y));
        }
        let _e331 = phi_10795_;
        if _e302 {
            phi_10796_ = _e296.yz;
        } else {
            phi_10796_ = vec2<f32>(_e296.z, -(_e296.y));
        }
        let _e338 = phi_10796_;
        let _e343 = vec4<f32>(_e331.x, _e331.y, _e338.x, _e338.y);
        if _e311 {
            phi_10797_ = _e294.zx;
        } else {
            phi_10797_ = _e294.xz;
        }
        let _e347 = phi_10797_;
        if _e311 {
            phi_10798_ = _e296.zx;
        } else {
            phi_10798_ = _e296.xz;
        }
        let _e351 = phi_10798_;
        let _e356 = vec4<f32>(_e347.x, _e347.y, _e351.x, _e351.y);
        if _e302 {
            phi_10799_ = _e294.yx;
        } else {
            phi_10799_ = vec2<f32>(_e294.x, -(_e294.y));
        }
        let _e363 = phi_10799_;
        if _e302 {
            phi_10800_ = _e296.yx;
        } else {
            phi_10800_ = vec2<f32>(_e296.x, -(_e296.y));
        }
        let _e370 = phi_10800_;
        let _e375 = vec4<f32>(_e363.x, _e363.y, _e370.x, _e370.y);
        phi_10801_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e290.x > 0f) {
            let _e380 = textureSampleGrad(global_24, global_5, _e310, _e343.xy, _e343.zw);
            phi_10801_ = (_e380 * _e290.x);
        }
        let _e383 = phi_10801_;
        phi_10802_ = _e383;
        if (_e290.y > 0f) {
            let _e388 = textureSampleGrad(global_24, global_5, _e316, _e356.xy, _e356.zw);
            phi_10802_ = (_e383 + (_e388 * _e290.y));
        }
        let _e392 = phi_10802_;
        phi_10803_ = _e392;
        if (_e290.z > 0f) {
            let _e397 = textureSampleGrad(global_24, global_5, _e324, _e375.xy, _e375.zw);
            phi_10803_ = (_e392 + (_e397 * _e290.z));
        }
        let _e401 = phi_10803_;
        phi_10974_ = _e375;
        phi_10952_ = _e324;
        phi_10925_ = _e356;
        phi_10905_ = _e316;
        phi_10880_ = _e343;
        phi_10861_ = _e310;
        phi_10842_ = _e290;
        phi_10822_ = _e278;
        phi_10804_ = _e401;
    } else {
        let _e402 = textureSample(global_24, global_5, _e262);
        phi_10974_ = vec4<f32>();
        phi_10952_ = vec2<f32>();
        phi_10925_ = vec4<f32>();
        phi_10905_ = vec2<f32>();
        phi_10880_ = vec4<f32>();
        phi_10861_ = vec2<f32>();
        phi_10842_ = vec3<f32>();
        phi_10822_ = vec3<f32>();
        phi_10804_ = _e402;
    }
    let _e404 = phi_10974_;
    let _e406 = phi_10952_;
    let _e408 = phi_10925_;
    let _e410 = phi_10905_;
    let _e412 = phi_10880_;
    let _e414 = phi_10861_;
    let _e416 = phi_10842_;
    let _e418 = phi_10822_;
    let _e420 = phi_10804_;
    let _e421 = global_25;
    let _e422 = _e421.xyz;
    let _e424 = global_8.member;
    let _e427 = _e420.xyz;
    let _e428 = ((_e422 * _e424.xyz) * _e427);
    let _e431 = global_8.member[3u];
    let _e436 = global_8.member_6[0u];
    if ((_e431 * _e420.w) < _e436) {
        discard;
    }
    let _e439 = global_25[3u];
    let _e442 = global_8.member_1[0u];
    phi_10807_ = _e428;
    if (_e442 > 0.5f) {
        let _e444 = global_17;
        let _e447 = floor((_e444.xz * vec2<f32>(0.5f, 0.5f)));
        let _e451 = abs((_e447.x + _e447.y));
        phi_10807_ = (_e428 * select(0.75f, 1f, ((_e451 - (floor((_e451 / 2f)) * 2f)) < 0.5f)));
    }
    let _e460 = phi_10807_;
    let _e463 = global_8.member_3[3u];
    phi_11691_ = vec2<f32>(0f, 0f);
    phi_11626_ = 0f;
    phi_11117_ = _e460;
    if (_e463 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e468 = global_8.member_2[3u];
                let _e470 = vec4<f32>(_e468, _e463, 0f, 0f).xyy;
                let _e472 = floor((_e470 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e474 = (_e470 - (_e472 * 65536f));
                let _e476 = floor((_e474 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e478 = (_e474 - (_e476 * 256f));
                let _e490 = (_e472.y - 128f);
                let _e497 = (floor((_e490 * 0.03125f)) * 0.33333334f);
                let _e501 = global_9;
                let _e502 = normalize(_e501);
                let _e503 = global_10;
                let _e504 = _e503.xyz;
                let _e505 = dot(_e502, _e504);
                let _e511 = ((_e505 / max(length((_e504 - (_e502 * _e505))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e478.x, _e476.x, _e472.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_58 = (vec2<f32>(_e478.y, _e476.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e511) < -2f) {
                    phi_10805_ = 0f;
                    break;
                }
                let _e514 = global_11;
                let _e515 = (_e514 * (4f * exp2(((_e490 - (floor((_e490 / 32f)) * 32f)) * 0.33333334f))));
                let _e516 = floor(_e515);
                let _e517 = (_e515 - _e516);
                let _e521 = ((_e517 * _e517) * (vec3<f32>(3f, 3f, 3f) - (_e517 * 2f)));
                let _e523 = bitcast<vec3<u32>>(vec3<i32>(_e516));
                let _e532 = ((((_e523.x * 1597334677u) ^ (_e523.y * 3812015801u)) ^ (_e523.z * 2798796415u)) * 1597334677u);
                let _e541 = bitcast<vec3<u32>>(vec3<i32>((_e516 + vec3<f32>(1f, 0f, 0f))));
                let _e550 = ((((_e541.x * 1597334677u) ^ (_e541.y * 3812015801u)) ^ (_e541.z * 2798796415u)) * 1597334677u);
                let _e561 = bitcast<vec3<u32>>(vec3<i32>((_e516 + vec3<f32>(0f, 1f, 0f))));
                let _e570 = ((((_e561.x * 1597334677u) ^ (_e561.y * 3812015801u)) ^ (_e561.z * 2798796415u)) * 1597334677u);
                let _e579 = bitcast<vec3<u32>>(vec3<i32>((_e516 + vec3<f32>(1f, 1f, 0f))));
                let _e588 = ((((_e579.x * 1597334677u) ^ (_e579.y * 3812015801u)) ^ (_e579.z * 2798796415u)) * 1597334677u);
                let _e600 = bitcast<vec3<u32>>(vec3<i32>((_e516 + vec3<f32>(0f, 0f, 1f))));
                let _e609 = ((((_e600.x * 1597334677u) ^ (_e600.y * 3812015801u)) ^ (_e600.z * 2798796415u)) * 1597334677u);
                let _e618 = bitcast<vec3<u32>>(vec3<i32>((_e516 + vec3<f32>(1f, 0f, 1f))));
                let _e627 = ((((_e618.x * 1597334677u) ^ (_e618.y * 3812015801u)) ^ (_e618.z * 2798796415u)) * 1597334677u);
                let _e637 = bitcast<vec3<u32>>(vec3<i32>((_e516 + vec3<f32>(0f, 1f, 1f))));
                let _e646 = ((((_e637.x * 1597334677u) ^ (_e637.y * 3812015801u)) ^ (_e637.z * 2798796415u)) * 1597334677u);
                let _e655 = bitcast<vec3<u32>>(vec3<i32>((_e516 + vec3<f32>(1f, 1f, 1f))));
                let _e664 = ((((_e655.x * 1597334677u) ^ (_e655.y * 3812015801u)) ^ (_e655.z * 2798796415u)) * 1597334677u);
                let _e677 = ((_e515 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e678 = floor(_e677);
                let _e679 = (_e677 - _e678);
                let _e683 = ((_e679 * _e679) * (vec3<f32>(3f, 3f, 3f) - (_e679 * 2f)));
                let _e685 = bitcast<vec3<u32>>(vec3<i32>(_e678));
                let _e694 = ((((_e685.x * 1597334677u) ^ (_e685.y * 3812015801u)) ^ (_e685.z * 2798796415u)) * 1597334677u);
                let _e703 = bitcast<vec3<u32>>(vec3<i32>((_e678 + vec3<f32>(1f, 0f, 0f))));
                let _e712 = ((((_e703.x * 1597334677u) ^ (_e703.y * 3812015801u)) ^ (_e703.z * 2798796415u)) * 1597334677u);
                let _e723 = bitcast<vec3<u32>>(vec3<i32>((_e678 + vec3<f32>(0f, 1f, 0f))));
                let _e732 = ((((_e723.x * 1597334677u) ^ (_e723.y * 3812015801u)) ^ (_e723.z * 2798796415u)) * 1597334677u);
                let _e741 = bitcast<vec3<u32>>(vec3<i32>((_e678 + vec3<f32>(1f, 1f, 0f))));
                let _e750 = ((((_e741.x * 1597334677u) ^ (_e741.y * 3812015801u)) ^ (_e741.z * 2798796415u)) * 1597334677u);
                let _e762 = bitcast<vec3<u32>>(vec3<i32>((_e678 + vec3<f32>(0f, 0f, 1f))));
                let _e771 = ((((_e762.x * 1597334677u) ^ (_e762.y * 3812015801u)) ^ (_e762.z * 2798796415u)) * 1597334677u);
                let _e780 = bitcast<vec3<u32>>(vec3<i32>((_e678 + vec3<f32>(1f, 0f, 1f))));
                let _e789 = ((((_e780.x * 1597334677u) ^ (_e780.y * 3812015801u)) ^ (_e780.z * 2798796415u)) * 1597334677u);
                let _e799 = bitcast<vec3<u32>>(vec3<i32>((_e678 + vec3<f32>(0f, 1f, 1f))));
                let _e808 = ((((_e799.x * 1597334677u) ^ (_e799.y * 3812015801u)) ^ (_e799.z * 2798796415u)) * 1597334677u);
                let _e817 = bitcast<vec3<u32>>(vec3<i32>((_e678 + vec3<f32>(1f, 1f, 1f))));
                let _e826 = ((((_e817.x * 1597334677u) ^ (_e817.y * 3812015801u)) ^ (_e817.z * 2798796415u)) * 1597334677u);
                let _e839 = mix(0.45f, 0.05f, _e497);
                phi_10805_ = smoothstep(-(_e839), _e839, ((_e511 + -24.45f) + ((((mix(mix(mix((f32(((_e532 ^ (_e532 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e550 ^ (_e550 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e521.x), mix((f32(((_e570 ^ (_e570 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e588 ^ (_e588 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e521.x), _e521.y), mix(mix((f32(((_e609 ^ (_e609 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e627 ^ (_e627 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e521.x), mix((f32(((_e646 ^ (_e646 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e664 ^ (_e664 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e521.x), _e521.y), _e521.z) * 0.65f) + (mix(mix(mix((f32(((_e694 ^ (_e694 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e712 ^ (_e712 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e683.x), mix((f32(((_e732 ^ (_e732 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e750 ^ (_e750 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e683.x), _e683.y), mix(mix((f32(((_e771 ^ (_e771 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e789 ^ (_e789 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e683.x), mix((f32(((_e808 ^ (_e808 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e826 ^ (_e826 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e683.x), _e683.y), _e683.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e497))));
                break;
            }
        }
        let _e848 = phi_10805_;
        let _e850 = local_22;
        let _e4070 = local_58;
        phi_11691_ = _e4070;
        phi_11626_ = _e848;
        phi_11117_ = mix(_e460, ((_e422 * _e850) * mix(vec3<f32>(1f, 1f, 1f), (_e427 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e848));
    }
    let _e858 = phi_11691_;
    let _e860 = phi_11626_;
    let _e862 = phi_11117_;
    let _e863 = global_9;
    let _e864 = normalize(_e863);
    let _e867 = global_8.member_6[3u];
    let _e868 = (_e867 < -0.5f);
    phi_11518_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_10819_ = _e418;
    phi_10811_ = _e864;
    if _e868 {
        let _e869 = textureSample(global_22, global_5, _e248);
        let _e870 = global_10;
        let _e871 = _e870.xyz;
        let _e874 = (_e871 - (_e864 * dot(_e864, _e871)));
        phi_10810_ = _e864;
        if (dot(_e874, _e874) > 0.000000000001f) {
            let _e877 = normalize(_e874);
            let _e880 = global_10[3u];
            phi_10810_ = normalize((((_e877 * ((_e869.x * 2f) - 1f)) + ((cross(_e864, _e877) * select(1f, -1f, (_e880 < 0f))) * ((_e869.y * 2f) - 1f))) + (_e864 * ((_e869.z * 2f) - 1f))));
        }
        let _e900 = phi_10810_;
        phi_10837_ = _e418;
        if _e266 {
            let _e901 = global_12;
            let _e902 = global_13;
            let _e903 = global_14;
            phi_10837_ = normalize((transpose(mat3x3<f32>(_e901, _e902, _e903)) * _e900));
        }
        let _e909 = phi_10837_;
        phi_11518_ = _e869;
        phi_10819_ = _e909;
        phi_10811_ = _e900;
    }
    let _e911 = phi_11518_;
    let _e913 = phi_10819_;
    let _e915 = phi_10811_;
    let _e918 = global_8.member_6[1u];
    let _e919 = (_e918 > 0.5f);
    if (_e919 && _e266) {
        let _e923 = global_8.member_7[1u];
        let _e926 = ((_e923 > 0.5f) && (_e923 < 1.5f));
        let _e928 = sign((_e913 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_10943_ = vec3<f32>(0f, 0f, 0f);
        if (_e416.x > 0f) {
            let _e931 = vec3(_e926);
            let _e932 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e931);
            let _e933 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e931);
            let _e935 = vec3<f32>(_e928.x, 0f, 0f);
            let _e938 = textureSampleGrad(global_15, global_5, _e414, _e412.xy, _e412.zw);
            let _e941 = global_8.member_6[2u];
            if (_e941 > 0.5f) {
                if (_e941 > 1.5f) {
                    phi_10892_ = _e938.xw;
                } else {
                    phi_10892_ = _e938.xy;
                }
                let _e947 = phi_10892_;
                let _e949 = ((_e947 * 2f) - vec2<f32>(1f, 1f));
                phi_10893_ = vec3<f32>(_e949.x, _e949.y, sqrt(clamp((1f - dot(_e949, _e949)), 0f, 1f)));
            } else {
                phi_10893_ = ((_e938.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e961 = phi_10893_;
            let _e964 = global_8.member_4[2u];
            let _e966 = (_e961.xy * _e964);
            let _e971 = vec3<f32>(_e966.x, _e961.y, _e961.z);
            let _e981 = (vec3<f32>(dot(_e913, _e932), dot(_e913, _e933), dot(_e913, _e935)) + vec3<f32>(0f, 0f, 1f));
            let _e982 = (vec3<f32>(_e971.x, _e966.y, _e971.z) * vec3<f32>(-1f, -1f, 1f));
            let _e988 = (((_e981 * dot(_e981, _e982)) / vec3(_e981.z)) - _e982);
            phi_10943_ = ((((_e932 * _e988.x) + (_e933 * _e988.y)) + (_e935 * _e988.z)) * _e416.x);
        }
        let _e999 = phi_10943_;
        phi_10992_ = _e999;
        if (_e416.y > 0f) {
            let _e1003 = vec3((_e923 > 1.5f));
            let _e1004 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1003);
            let _e1005 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1003);
            let _e1007 = vec3<f32>(0f, _e928.y, 0f);
            let _e1010 = textureSampleGrad(global_15, global_5, _e410, _e408.xy, _e408.zw);
            let _e1013 = global_8.member_6[2u];
            if (_e1013 > 0.5f) {
                if (_e1013 > 1.5f) {
                    phi_10936_ = _e1010.xw;
                } else {
                    phi_10936_ = _e1010.xy;
                }
                let _e1019 = phi_10936_;
                let _e1021 = ((_e1019 * 2f) - vec2<f32>(1f, 1f));
                phi_10937_ = vec3<f32>(_e1021.x, _e1021.y, sqrt(clamp((1f - dot(_e1021, _e1021)), 0f, 1f)));
            } else {
                phi_10937_ = ((_e1010.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1033 = phi_10937_;
            let _e1036 = global_8.member_4[2u];
            let _e1038 = (_e1033.xy * _e1036);
            let _e1043 = vec3<f32>(_e1038.x, _e1033.y, _e1033.z);
            let _e1053 = (vec3<f32>(dot(_e913, _e1004), dot(_e913, _e1005), dot(_e913, _e1007)) + vec3<f32>(0f, 0f, 1f));
            let _e1054 = (vec3<f32>(_e1043.x, _e1038.y, _e1043.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1060 = (((_e1053 * dot(_e1053, _e1054)) / vec3(_e1053.z)) - _e1054);
            phi_10992_ = (_e999 + ((((_e1004 * _e1060.x) + (_e1005 * _e1060.y)) + (_e1007 * _e1060.z)) * _e416.y));
        }
        let _e1072 = phi_10992_;
        phi_10993_ = _e1072;
        if (_e416.z > 0f) {
            let _e1075 = vec3(_e926);
            let _e1076 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1075);
            let _e1077 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1075);
            let _e1079 = vec3<f32>(0f, 0f, _e928.z);
            let _e1082 = textureSampleGrad(global_15, global_5, _e406, _e404.xy, _e404.zw);
            let _e1085 = global_8.member_6[2u];
            if (_e1085 > 0.5f) {
                if (_e1085 > 1.5f) {
                    phi_10985_ = _e1082.xw;
                } else {
                    phi_10985_ = _e1082.xy;
                }
                let _e1091 = phi_10985_;
                let _e1093 = ((_e1091 * 2f) - vec2<f32>(1f, 1f));
                phi_10986_ = vec3<f32>(_e1093.x, _e1093.y, sqrt(clamp((1f - dot(_e1093, _e1093)), 0f, 1f)));
            } else {
                phi_10986_ = ((_e1082.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1105 = phi_10986_;
            let _e1108 = global_8.member_4[2u];
            let _e1110 = (_e1105.xy * _e1108);
            let _e1115 = vec3<f32>(_e1110.x, _e1105.y, _e1105.z);
            let _e1125 = (vec3<f32>(dot(_e913, _e1076), dot(_e913, _e1077), dot(_e913, _e1079)) + vec3<f32>(0f, 0f, 1f));
            let _e1126 = (vec3<f32>(_e1115.x, _e1110.y, _e1115.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1132 = (((_e1125 * dot(_e1125, _e1126)) / vec3(_e1125.z)) - _e1126);
            phi_10993_ = (_e1072 + ((((_e1076 * _e1132.x) + (_e1077 * _e1132.y)) + (_e1079 * _e1132.z)) * _e416.z));
        }
        let _e1144 = phi_10993_;
        let _e1145 = global_12;
        let _e1146 = global_13;
        let _e1147 = global_14;
        let _e1150 = cross(_e1145, _e1146);
        phi_10997_ = normalize(((mat3x3<f32>(cross(_e1146, _e1147), cross(_e1147, _e1145), _e1150) * _e1144) * select(1f, -1f, (dot(_e1150, _e1147) < 0f))));
    } else {
        phi_10998_ = _e915;
        if _e919 {
            let _e1158 = global_10;
            let _e1159 = _e1158.xyz;
            let _e1162 = (_e1159 - (_e915 * dot(_e915, _e1159)));
            phi_10999_ = _e915;
            if (dot(_e1162, _e1162) > 0.000000000001f) {
                let _e1165 = normalize(_e1162);
                let _e1168 = global_10[3u];
                let _e1172 = textureSample(global_15, global_5, _e262);
                let _e1175 = global_8.member_6[2u];
                if (_e1175 > 0.5f) {
                    if (_e1175 > 1.5f) {
                        phi_10813_ = _e1172.xw;
                    } else {
                        phi_10813_ = _e1172.xy;
                    }
                    let _e1181 = phi_10813_;
                    let _e1183 = ((_e1181 * 2f) - vec2<f32>(1f, 1f));
                    phi_10814_ = vec3<f32>(_e1183.x, _e1183.y, sqrt(clamp((1f - dot(_e1183, _e1183)), 0f, 1f)));
                } else {
                    phi_10814_ = ((_e1172.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1195 = phi_10814_;
                let _e1198 = global_8.member_4[2u];
                let _e1200 = (_e1195.xy * _e1198);
                phi_10999_ = normalize((((_e1165 * _e1200.x) + ((cross(_e915, _e1165) * select(1f, -1f, (_e1168 < 0f))) * _e1200.y)) + (_e915 * _e1195.z)));
            }
            let _e1211 = phi_10999_;
            phi_10998_ = _e1211;
        }
        let _e1213 = phi_10998_;
        phi_10997_ = _e1213;
    }
    let _e1215 = phi_10997_;
    let _e1218 = global_8.member_5[3u];
    let _e1219 = (_e1218 > 0.5f);
    if _e1219 {
        let _e1222 = global_8.member_1[2u];
        phi_10994_ = clamp(_e1222, 0f, 1f);
    } else {
        phi_10994_ = 0f;
    }
    let _e1225 = phi_10994_;
    phi_3275_ = _e1219;
    if _e1219 {
        let _e1226 = global_26;
        phi_3275_ = !(_e1226);
    }
    let _e1229 = phi_3275_;
    phi_11768_ = _e1215;
    if (_e1229 && (_e1225 <= 0f)) {
        phi_11768_ = -(_e1215);
    }
    let _e1234 = phi_11768_;
    let _e1236 = global.member_4;
    let _e1238 = normalize(_e1236.xyz);
    let _e1240 = global.member_6;
    let _e1241 = _e1240.xyz;
    let _e1242 = global_17;
    let _e1243 = (_e1241 - _e1242);
    let _e1244 = normalize(_e1243);
    let _e1246 = normalize((_e1238 + _e1244));
    let _e1247 = global_26;
    let _e1249 = (_e864 * select(-1f, 1f, _e1247));
    let _e1251 = global_27[0u];
    let _e1252 = (_e1251 > 0.5f);
    let _e1255 = global.member_5[3u];
    phi_11821_ = 1f;
    phi_11749_ = _e862;
    if ((_e1255 > 0.5f) && _e1252) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1261 = global.member_21[0u];
                let _e1262 = i32(_e1261);
                let _e1264 = global.member_20;
                let _e1269 = global.member_20[3u];
                let _e1270 = (dot(_e1264.xyz, _e1242) + _e1269);
                phi_11000_ = 0i;
                loop {
                    let _e1272 = phi_11000_;
                    local_23 = _e1272;
                    local_24 = _e1272;
                    local_25 = _e1272;
                    local_26 = _e1272;
                    local_27 = _e1272;
                    local_28 = _e1272;
                    local_29 = _e1272;
                    local_34 = _e1272;
                    local_35 = _e1272;
                    local_36 = _e1272;
                    let _e1274 = (_e1272 < (_e1262 - 1i));
                    phi_5758_ = _e1274;
                    if _e1274 {
                        let _e1277 = global.member_16[_e1272];
                        phi_5758_ = (_e1270 > _e1277);
                    }
                    let _e1280 = phi_5758_;
                    if _e1280 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_11000_ = (_e1272 + 1i);
                    }
                }
                let _e1284 = local_23;
                let _e1286 = global.member_16[_e1284];
                if (_e1270 > _e1286) {
                    phi_11078_ = vec3<f32>(1f, 1f, 1f);
                    phi_11077_ = 1f;
                    break;
                }
                let _e1288 = dot(_e1249, _e1238);
                let _e1292 = sqrt(max((1f - (_e1288 * _e1288)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1296 = global.member_25[2u];
                        let _e1297 = (_e1296 <= 0f);
                        local_30 = _e1296;
                        local_37 = _e1297;
                        local_38 = _e1296;
                        if _e1297 {
                            let _e1300 = global.member_22[2u];
                            phi_11002_ = _e1300;
                            break;
                        }
                        let _e1303 = global.member_14[0i];
                        let _e1306 = local_24;
                        let _e1308 = global.member_14[_e1306];
                        let _e1328 = global.member_25[3u];
                        phi_11002_ = max((_e1328 * (length(vec3<f32>(_e1308[0].x, _e1308[1].x, _e1308[2].x)) / length(vec3<f32>(_e1303[0].x, _e1303[1].x, _e1303[2].x)))), min(_e1328, 1f));
                        break;
                    }
                }
                let _e1333 = phi_11002_;
                let _e1336 = local_25;
                let _e1338 = global.member_18[_e1336];
                let _e1343 = (_e1242 + (_e1249 * (_e1338 * (1f + (_e1333 * _e1292)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1347 = local_26;
                        let _e1349 = global.member_14[_e1347];
                        let _e1354 = (_e1349 * vec4<f32>(_e1343.x, _e1343.y, _e1343.z, 1f));
                        let _e1356 = (_e1354.x < 0f);
                        phi_5948_ = _e1356;
                        if !(_e1356) {
                            phi_5948_ = (_e1354.x > 1f);
                        }
                        let _e1360 = phi_5948_;
                        phi_5955_ = _e1360;
                        if !(_e1360) {
                            phi_5955_ = (_e1354.y < 0f);
                        }
                        let _e1365 = phi_5955_;
                        phi_5962_ = _e1365;
                        if !(_e1365) {
                            phi_5962_ = (_e1354.y > 1f);
                        }
                        let _e1370 = phi_5962_;
                        if _e1370 {
                            phi_11020_ = 1f;
                            break;
                        }
                        let _e1372 = local_27;
                        let _e1376 = local_28;
                        let _e1382 = global.member_23;
                        let _e1383 = _e1382.xy;
                        let _e1384 = (vec2<f32>(f32((_e1372 & 1i)), f32((_e1376 >> bitcast<u32>(1i)))) * _e1383);
                        let _e1389 = local_29;
                        let _e1391 = global.member_19[_e1389];
                        let _e1392 = (min(_e1354.z, 1f) - _e1391);
                        let _e1395 = (_e1384 + (_e1354.xy * _e1383));
                        let _e1397 = global.member_22;
                        let _e1398 = _e1397.xy;
                        let _e1399 = (_e1398 * 0.5f);
                        let _e1400 = (_e1384 + _e1399);
                        let _e1402 = ((_e1384 + _e1383) - _e1399);
                        let _e1407 = vec4<f32>(_e1400.x, _e1400.y, _e1402.x, _e1402.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1410 = local_30;
                                let _e1411 = i32(_e1410);
                                if (_e1411 > 0i) {
                                    let _e1414 = global_3;
                                    let _e1420 = (fract((52.982918f * fract(dot(_e1414.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_11019_ = vec2<f32>(cos(_e1420), sin(_e1420));
                                    phi_11017_ = 0f;
                                    phi_11016_ = 0f;
                                    phi_11015_ = 0i;
                                    loop {
                                        let _e1427 = phi_11019_;
                                        let _e1429 = phi_11017_;
                                        let _e1431 = phi_11016_;
                                        let _e1433 = phi_11015_;
                                        local_31 = _e1431;
                                        local_32 = _e1429;
                                        if (_e1433 < _e1411) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1437 = ((f32(_e1433) + 0.5f) * (1f / f32(_e1411)));
                                            let _e1441 = (1f - (0.5f * _e1437));
                                            let _e1446 = clamp((_e1395 + ((_e1427 * sqrt(_e1437)) * (_e1398 * _e1333))), _e1407.xy, _e1407.zw);
                                            let _e1451 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1446.x, _e1446.y, _e1392).xy, _e1392);
                                            phi_11019_ = vec2<f32>(((_e1427.x * -0.7373688f) - (_e1427.y * 0.6754903f)), ((_e1427.x * 0.6754903f) + (_e1427.y * -0.7373688f)));
                                            phi_11017_ = (_e1429 + _e1441);
                                            phi_11016_ = (_e1431 + (_e1441 * _e1451));
                                            phi_11015_ = (_e1433 + 1i);
                                        }
                                    }
                                    let _e1466 = local_31;
                                    let _e1468 = local_32;
                                    phi_11018_ = (_e1466 / _e1468);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1473 = global.member_22[2u];
                                        let _e1474 = i32(_e1473);
                                        if (_e1474 <= 0i) {
                                            let _e1478 = clamp(_e1395, _e1407.xy, _e1407.zw);
                                            let _e1483 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1478.x, _e1478.y, _e1392).xy, _e1392);
                                            phi_11014_ = _e1483;
                                            break;
                                        }
                                        let _e1485 = ((_e1395 / _e1398) + vec2<f32>(0.5f, 0.5f));
                                        let _e1486 = floor(_e1485);
                                        let _e1487 = (_e1485 - _e1486);
                                        let _e1489 = (_e1474 == 1i);
                                        if _e1489 {
                                            let _e1490 = (_e1487 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1490);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1490);
                                            let _e1496 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1487) / _e1496) - vec2<f32>(1f, 1f));
                                            let _e1500 = local_18[1i];
                                            local_19[1i] = ((_e1487 / _e1500) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1504 = (_e1487 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1504);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1504);
                                            let _e1512 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1487 * 2f)) / _e1512) - vec2<f32>(2f, 2f));
                                            let _e1517 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1487) / _e1517);
                                            let _e1520 = local_18[2i];
                                            local_19[2i] = ((_e1487 / _e1520) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1525 = select(3i, 2i, _e1489);
                                        phi_11007_ = 0f;
                                        phi_11004_ = 0i;
                                        loop {
                                            let _e1527 = phi_11007_;
                                            let _e1529 = phi_11004_;
                                            local_33 = _e1527;
                                            if (_e1529 < _e1525) {
                                                phi_11013_ = _e1527;
                                                phi_11010_ = 0i;
                                                loop {
                                                    let _e1532 = phi_11013_;
                                                    let _e1534 = phi_11010_;
                                                    local_59 = _e1532;
                                                    if (_e1534 < _e1525) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1538 = local_19[_e1534][0u];
                                                        let _e1541 = local_19[_e1529][1u];
                                                        let _e1547 = clamp((_e1398 * ((_e1486 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1538, _e1541))), _e1407.xy, _e1407.zw);
                                                        let _e1550 = local_18[_e1534][0u];
                                                        let _e1553 = local_18[_e1529][1u];
                                                        let _e1559 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1547.x, _e1547.y, _e1392).xy, _e1392);
                                                        phi_11013_ = (_e1532 + ((_e1550 * _e1553) * _e1559));
                                                        phi_11010_ = (_e1534 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4117 = local_59;
                                                phi_11007_ = _e4117;
                                                phi_11004_ = (_e1529 + 1i);
                                            }
                                        }
                                        let _e1565 = local_33;
                                        phi_11014_ = (_e1565 * select(0.0069444445f, 0.0625f, _e1489));
                                        break;
                                    }
                                }
                                let _e1568 = phi_11014_;
                                phi_11018_ = _e1568;
                                break;
                            }
                        }
                        let _e1570 = phi_11018_;
                        phi_11020_ = _e1570;
                        break;
                    }
                }
                let _e1572 = phi_11020_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1574 = local_34;
                let _e1576 = local_20[_e1574];
                let _e1579 = local_35;
                let _e1581 = global.member_17[_e1579];
                phi_11075_ = _e1572;
                phi_11072_ = _e1576;
                if (_e1270 > _e1581) {
                    let _e1585 = ((_e1270 - _e1581) / (_e1286 - _e1581));
                    let _e1587 = local_36;
                    let _e1588 = (_e1587 + 1i);
                    if (_e1588 < _e1262) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1592 = local_37;
                                if _e1592 {
                                    let _e1595 = global.member_22[2u];
                                    phi_11031_ = _e1595;
                                    break;
                                }
                                let _e1598 = global.member_14[0i];
                                let _e1601 = global.member_14[_e1588];
                                let _e1621 = global.member_25[3u];
                                phi_11031_ = max((_e1621 * (length(vec3<f32>(_e1601[0].x, _e1601[1].x, _e1601[2].x)) / length(vec3<f32>(_e1598[0].x, _e1598[1].x, _e1598[2].x)))), min(_e1621, 1f));
                                break;
                            }
                        }
                        let _e1626 = phi_11031_;
                        let _e1629 = global.member_18[_e1588];
                        let _e1634 = (_e1242 + (_e1249 * (_e1629 * (1f + (_e1626 * _e1292)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1638 = global.member_14[_e1588];
                                let _e1643 = (_e1638 * vec4<f32>(_e1634.x, _e1634.y, _e1634.z, 1f));
                                let _e1645 = (_e1643.x < 0f);
                                phi_6427_ = _e1645;
                                if !(_e1645) {
                                    phi_6427_ = (_e1643.x > 1f);
                                }
                                let _e1649 = phi_6427_;
                                phi_6434_ = _e1649;
                                if !(_e1649) {
                                    phi_6434_ = (_e1643.y < 0f);
                                }
                                let _e1654 = phi_6434_;
                                phi_6441_ = _e1654;
                                if !(_e1654) {
                                    phi_6441_ = (_e1643.y > 1f);
                                }
                                let _e1659 = phi_6441_;
                                if _e1659 {
                                    phi_11050_ = 1f;
                                    break;
                                }
                                let _e1667 = global.member_23;
                                let _e1668 = _e1667.xy;
                                let _e1669 = (vec2<f32>(f32((_e1588 & 1i)), f32((_e1588 >> bitcast<u32>(1i)))) * _e1668);
                                let _e1674 = global.member_19[_e1588];
                                let _e1675 = (min(_e1643.z, 1f) - _e1674);
                                let _e1678 = (_e1669 + (_e1643.xy * _e1668));
                                let _e1680 = global.member_22;
                                let _e1681 = _e1680.xy;
                                let _e1682 = (_e1681 * 0.5f);
                                let _e1683 = (_e1669 + _e1682);
                                let _e1685 = ((_e1669 + _e1668) - _e1682);
                                let _e1690 = vec4<f32>(_e1683.x, _e1683.y, _e1685.x, _e1685.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1693 = local_38;
                                        let _e1694 = i32(_e1693);
                                        if (_e1694 > 0i) {
                                            let _e1697 = global_3;
                                            let _e1703 = (fract((52.982918f * fract(dot(_e1697.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11049_ = vec2<f32>(cos(_e1703), sin(_e1703));
                                            phi_11047_ = 0f;
                                            phi_11046_ = 0f;
                                            phi_11045_ = 0i;
                                            loop {
                                                let _e1710 = phi_11049_;
                                                let _e1712 = phi_11047_;
                                                let _e1714 = phi_11046_;
                                                let _e1716 = phi_11045_;
                                                local_39 = _e1714;
                                                local_40 = _e1712;
                                                if (_e1716 < _e1694) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1720 = ((f32(_e1716) + 0.5f) * (1f / f32(_e1694)));
                                                    let _e1724 = (1f - (0.5f * _e1720));
                                                    let _e1729 = clamp((_e1678 + ((_e1710 * sqrt(_e1720)) * (_e1681 * _e1626))), _e1690.xy, _e1690.zw);
                                                    let _e1734 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1729.x, _e1729.y, _e1675).xy, _e1675);
                                                    phi_11049_ = vec2<f32>(((_e1710.x * -0.7373688f) - (_e1710.y * 0.6754903f)), ((_e1710.x * 0.6754903f) + (_e1710.y * -0.7373688f)));
                                                    phi_11047_ = (_e1712 + _e1724);
                                                    phi_11046_ = (_e1714 + (_e1724 * _e1734));
                                                    phi_11045_ = (_e1716 + 1i);
                                                }
                                            }
                                            let _e1749 = local_39;
                                            let _e1751 = local_40;
                                            phi_11048_ = (_e1749 / _e1751);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1756 = global.member_22[2u];
                                                let _e1757 = i32(_e1756);
                                                if (_e1757 <= 0i) {
                                                    let _e1761 = clamp(_e1678, _e1690.xy, _e1690.zw);
                                                    let _e1766 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1761.x, _e1761.y, _e1675).xy, _e1675);
                                                    phi_11044_ = _e1766;
                                                    break;
                                                }
                                                let _e1768 = ((_e1678 / _e1681) + vec2<f32>(0.5f, 0.5f));
                                                let _e1769 = floor(_e1768);
                                                let _e1770 = (_e1768 - _e1769);
                                                let _e1772 = (_e1757 == 1i);
                                                if _e1772 {
                                                    let _e1773 = (_e1770 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1773);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1773);
                                                    let _e1779 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1770) / _e1779) - vec2<f32>(1f, 1f));
                                                    let _e1783 = local_16[1i];
                                                    local_17[1i] = ((_e1770 / _e1783) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1787 = (_e1770 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1787);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1787);
                                                    let _e1795 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1770 * 2f)) / _e1795) - vec2<f32>(2f, 2f));
                                                    let _e1800 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1770) / _e1800);
                                                    let _e1803 = local_16[2i];
                                                    local_17[2i] = ((_e1770 / _e1803) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1808 = select(3i, 2i, _e1772);
                                                phi_11037_ = 0f;
                                                phi_11034_ = 0i;
                                                loop {
                                                    let _e1810 = phi_11037_;
                                                    let _e1812 = phi_11034_;
                                                    local_41 = _e1810;
                                                    if (_e1812 < _e1808) {
                                                        phi_11043_ = _e1810;
                                                        phi_11040_ = 0i;
                                                        loop {
                                                            let _e1815 = phi_11043_;
                                                            let _e1817 = phi_11040_;
                                                            local_60 = _e1815;
                                                            if (_e1817 < _e1808) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1821 = local_17[_e1817][0u];
                                                                let _e1824 = local_17[_e1812][1u];
                                                                let _e1830 = clamp((_e1681 * ((_e1769 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1821, _e1824))), _e1690.xy, _e1690.zw);
                                                                let _e1833 = local_16[_e1817][0u];
                                                                let _e1836 = local_16[_e1812][1u];
                                                                let _e1842 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1830.x, _e1830.y, _e1675).xy, _e1675);
                                                                phi_11043_ = (_e1815 + ((_e1833 * _e1836) * _e1842));
                                                                phi_11040_ = (_e1817 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4142 = local_60;
                                                        phi_11037_ = _e4142;
                                                        phi_11034_ = (_e1812 + 1i);
                                                    }
                                                }
                                                let _e1848 = local_41;
                                                phi_11044_ = (_e1848 * select(0.0069444445f, 0.0625f, _e1772));
                                                break;
                                            }
                                        }
                                        let _e1851 = phi_11044_;
                                        phi_11048_ = _e1851;
                                        break;
                                    }
                                }
                                let _e1853 = phi_11048_;
                                phi_11050_ = _e1853;
                                break;
                            }
                        }
                        let _e1855 = phi_11050_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1858 = local_21[_e1588];
                        phi_11076_ = mix(_e1572, _e1855, _e1585);
                        phi_11073_ = mix(_e1576, _e1858, vec3(_e1585));
                    } else {
                        phi_11076_ = mix(_e1572, 1f, _e1585);
                        phi_11073_ = _e1576;
                    }
                    let _e1863 = phi_11076_;
                    let _e1865 = phi_11073_;
                    phi_11075_ = _e1863;
                    phi_11072_ = _e1865;
                }
                let _e1867 = phi_11075_;
                let _e1869 = phi_11072_;
                let _e1872 = global.member_22[3u];
                phi_11078_ = select(vec3<f32>(1f, 1f, 1f), _e1869, vec3((_e1872 > 0.5f)));
                phi_11077_ = _e1867;
                break;
            }
        }
        let _e1877 = phi_11078_;
        let _e1879 = phi_11077_;
        phi_11821_ = _e1879;
        phi_11749_ = (_e862 * _e1877);
    }
    let _e1882 = phi_11821_;
    let _e1884 = phi_11749_;
    let _e1886 = global.member_5;
    let _e1890 = global.member_4[3u];
    let _e1891 = (_e1886.xyz * _e1890);
    let _e1892 = (_e867 > 0.5f);
    if _e1892 {
        phi_11465_ = 1f;
    } else {
        let _e1895 = global_8.member_4[3u];
        if _e266 {
            phi_11376_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e416.x > 0f) {
                let _e1900 = textureSampleGrad(global_22, global_5, _e414, _e412.xy, _e412.zw);
                phi_11376_ = (_e1900 * _e416.x);
            }
            let _e1903 = phi_11376_;
            phi_11462_ = _e1903;
            if (_e416.y > 0f) {
                let _e1908 = textureSampleGrad(global_22, global_5, _e410, _e408.xy, _e408.zw);
                phi_11462_ = (_e1903 + (_e1908 * _e416.y));
            }
            let _e1912 = phi_11462_;
            phi_11463_ = _e1912;
            if (_e416.z > 0f) {
                let _e1917 = textureSampleGrad(global_22, global_5, _e406, _e404.xy, _e404.zw);
                phi_11463_ = (_e1912 + (_e1917 * _e416.z));
            }
            let _e1921 = phi_11463_;
            phi_11464_ = _e1921;
        } else {
            let _e1922 = textureSample(global_22, global_5, _e262);
            phi_11464_ = _e1922;
        }
        let _e1924 = phi_11464_;
        phi_11465_ = (1f + (_e1895 * (_e1924.x - 1f)));
    }
    let _e1930 = phi_11465_;
    phi_11563_ = _e1930;
    if _e868 {
        let _e1933 = global_8.member_4[3u];
        if _e266 {
            phi_11490_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e416.x > 0f) {
                let _e1938 = textureSampleGrad(global_28, global_5, _e414, _e412.xy, _e412.zw);
                phi_11490_ = (_e1938 * _e416.x);
            }
            let _e1941 = phi_11490_;
            phi_11502_ = _e1941;
            if (_e416.y > 0f) {
                let _e1946 = textureSampleGrad(global_28, global_5, _e410, _e408.xy, _e408.zw);
                phi_11502_ = (_e1941 + (_e1946 * _e416.y));
            }
            let _e1950 = phi_11502_;
            phi_11503_ = _e1950;
            if (_e416.z > 0f) {
                let _e1955 = textureSampleGrad(global_28, global_5, _e406, _e404.xy, _e404.zw);
                phi_11503_ = (_e1950 + (_e1955 * _e416.z));
            }
            let _e1959 = phi_11503_;
            phi_11504_ = _e1959;
        } else {
            let _e1960 = textureSample(global_28, global_5, _e262);
            phi_11504_ = _e1960;
        }
        let _e1962 = phi_11504_;
        phi_11563_ = ((1f + (_e1933 * (_e1962.x - 1f))) * _e911.w);
    }
    let _e1970 = phi_11563_;
    let _e1972 = global_10[3u];
    let _e1973 = abs(_e1972);
    phi_11923_ = _e1970;
    if (_e1973 > 0f) {
        phi_11923_ = (_e1970 * min(_e1973, 1f));
    }
    let _e1978 = phi_11923_;
    if !(_e1219) {
        let _e1980 = dot(_e1234, _e1238);
        let _e1987 = global_8.member_1[3u];
        let _e1991 = global_8.member_1[2u];
        let _e1998 = global.member_29[0u];
        if (_e1998 > 0.5f) {
            let _e2001 = global.member_29;
            let _e2008 = ((_e2001.z * _e1234.x) - (_e2001.w * _e1234.z));
            let _e2012 = ((_e2001.w * _e1234.x) + (_e2001.z * _e1234.z));
            let _e2016 = (1.092548f * _e2008);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1234.y), (0.488603f * _e2012), (0.488603f * _e2008), (_e2016 * _e1234.y), ((1.092548f * _e1234.y) * _e2012), (0.315392f * (((3f * _e2012) * _e2012) - 1f)), (_e2016 * _e2012), (0.546274f * ((_e2008 * _e2008) - (_e1234.y * _e1234.y))));
            phi_12102_ = vec3<f32>(0f, 0f, 0f);
            phi_12101_ = 0i;
            loop {
                let _e2031 = phi_12102_;
                let _e2033 = phi_12101_;
                local_42 = _e2031;
                if (_e2033 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2037 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e2033, 0i)), 0i);
                    let _e2040 = local_15[_e2033];
                    phi_12102_ = (_e2031 + (_e2037.xyz * _e2040));
                    phi_12101_ = (_e2033 + 1i);
                }
            }
            let _e2045 = local_42;
            let _e2049 = global.member_29[1u];
            phi_12103_ = (max(_e2045, vec3<f32>(0f, 0f, 0f)) * _e2049);
        } else {
            let _e2052 = global.member_9;
            let _e2055 = global.member_8;
            let _e2064 = global.member_8[3u];
            phi_12103_ = (mix(_e2052.xyz, _e2055.xyz, vec3(((_e1234.y * 0.5f) + 0.5f))) * _e2064);
        }
        let _e2067 = phi_12103_;
        let _e2073 = ((_e1884 * ((_e2067 * _e1978) + ((_e1891 * max(_e1980, 0f)) * _e1882))) + ((_e1891 * ((pow(max(dot(_e1234, _e1246), 0f), _e1987) * _e1991) * step(0f, _e1980))) * _e1882));
        let _e2076 = global.member_13[3u];
        phi_12112_ = _e2073;
        if (_e2076 > 0.5f) {
            let _e2079 = global.member_11;
            let _e2084 = global.member_11[3u];
            let _e2086 = global_3;
            let _e2087 = _e2086.xy;
            let _e2089 = global.member_12;
            let _e2094 = global.member_13;
            let _e2097 = clamp(floor((_e2087 * _e2089.xy)), vec2<f32>(0f, 0f), (_e2094.xy - vec2<f32>(1f, 1f)));
            let _e2102 = global.member_12[2u];
            let _e2106 = global.member_12[3u];
            let _e2111 = global.member_13[2u];
            let _e2116 = global.member_13[1u];
            let _e2122 = global.member_13[0u];
            let _e2126 = u32(((((clamp(floor(((log2(max((dot(_e2079.xyz, _e1242) + _e2084), 0.000001f)) * _e2102) + _e2106)), 0f, (_e2111 - 1f)) * _e2116) + _e2097.y) * _e2122) + _e2097.x));
            let _e2133 = global_20.member[(_e2126 >> bitcast<u32>(2i))][(_e2126 & 3u)];
            let _e2134 = (_e2133 & 65535u);
            phi_12113_ = _e2073;
            phi_12110_ = _e2134;
            loop {
                let _e2138 = phi_12113_;
                let _e2140 = phi_12110_;
                local_64 = _e2138;
                if (_e2140 < (_e2134 + (_e2133 >> bitcast<u32>(16i)))) {
                    let _e2143 = (_e2140 / 3u);
                    let _e2150 = global_21.member[(_e2143 >> bitcast<u32>(2i))][(_e2143 & 3u)];
                    let _e2156 = ((_e2150 >> bitcast<u32>(((_e2140 - (_e2143 * 3u)) * 10u))) & 1023u);
                    let _e2159 = global_16.member[_e2156];
                    let _e2161 = (_e2159.xyz - _e1242);
                    let _e2162 = dot(_e2161, _e2161);
                    let _e2164 = (_e2162 * _e2159.w);
                    let _e2167 = clamp((1f - (_e2164 * _e2164)), 0f, 1f);
                    let _e2170 = (_e2161 * inverseSqrt(max(_e2162, 0.00000001f)));
                    let _e2173 = global_18.member[_e2156];
                    let _e2176 = global_19.member[_e2156];
                    let _e2184 = clamp(((dot(-(_e2170), _e2176.xyz) * _e2173.w) + _e2176.w), 0f, 1f);
                    let _e2191 = (_e2173.xyz * ((((_e2167 * _e2167) * _e2184) * _e2184) / max(_e2162, 0.0001f)));
                    phi_12380_ = _e2191;
                    if _e1252 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2195 = global.member_21[2u];
                                let _e2196 = u32(_e2195);
                                if (_e2156 < _e2196) {
                                    let _e2200 = global.member_26[_e2156];
                                    let _e2203 = global.member_15[_e2156];
                                    let _e2212 = (_e2200.z * max((_e2203 * vec4<f32>(_e1242.x, _e1242.y, _e1242.z, 1f)).w, 0f));
                                    let _e2215 = global.member_25[0u];
                                    let _e2221 = global.member_25[1u];
                                    let _e2224 = ((_e1242 + (_e1249 * (_e2212 * _e2215))) + (_e2170 * (_e2212 * _e2221)));
                                    let _e2229 = (_e2203 * vec4<f32>(_e2224.x, _e2224.y, _e2224.z, 1f));
                                    if (_e2229.w <= 0f) {
                                        phi_12314_ = 1f;
                                        break;
                                    }
                                    let _e2234 = (_e2229.xyz / vec3(_e2229.w));
                                    let _e2236 = (_e2234.x < 0f);
                                    phi_7350_ = _e2236;
                                    if !(_e2236) {
                                        phi_7350_ = (_e2234.x > 1f);
                                    }
                                    let _e2240 = phi_7350_;
                                    phi_7357_ = _e2240;
                                    if !(_e2240) {
                                        phi_7357_ = (_e2234.y < 0f);
                                    }
                                    let _e2245 = phi_7357_;
                                    phi_7364_ = _e2245;
                                    if !(_e2245) {
                                        phi_7364_ = (_e2234.y > 1f);
                                    }
                                    let _e2250 = phi_7364_;
                                    phi_7371_ = _e2250;
                                    if !(_e2250) {
                                        phi_7371_ = (_e2234.z > 1f);
                                    }
                                    let _e2255 = phi_7371_;
                                    if _e2255 {
                                        phi_12314_ = 1f;
                                        break;
                                    }
                                    let _e2258 = _e2200.xy;
                                    let _e2260 = global.member_23;
                                    let _e2261 = _e2260.zw;
                                    let _e2264 = global.member_25[3u];
                                    let _e2266 = (_e2258 + (_e2234.xy * _e2261));
                                    let _e2268 = global.member_22;
                                    let _e2269 = _e2268.xy;
                                    let _e2270 = (_e2269 * 0.5f);
                                    let _e2271 = (_e2258 + _e2270);
                                    let _e2273 = ((_e2258 + _e2261) - _e2270);
                                    let _e2278 = vec4<f32>(_e2271.x, _e2271.y, _e2273.x, _e2273.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2282 = global.member_25[2u];
                                            let _e2283 = i32(_e2282);
                                            if (_e2283 > 0i) {
                                                let _e2290 = (fract((52.982918f * fract(dot(_e2087, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12313_ = vec2<f32>(cos(_e2290), sin(_e2290));
                                                phi_12311_ = 0f;
                                                phi_12310_ = 0f;
                                                phi_12309_ = 0i;
                                                loop {
                                                    let _e2297 = phi_12313_;
                                                    let _e2299 = phi_12311_;
                                                    let _e2301 = phi_12310_;
                                                    let _e2303 = phi_12309_;
                                                    local_43 = _e2301;
                                                    local_44 = _e2299;
                                                    if (_e2303 < _e2283) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2307 = ((f32(_e2303) + 0.5f) * (1f / f32(_e2283)));
                                                        let _e2311 = (1f - (0.5f * _e2307));
                                                        let _e2316 = clamp((_e2266 + ((_e2297 * sqrt(_e2307)) * (_e2269 * _e2264))), _e2278.xy, _e2278.zw);
                                                        let _e2321 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2316.x, _e2316.y, _e2234.z).xy, _e2234.z);
                                                        phi_12313_ = vec2<f32>(((_e2297.x * -0.7373688f) - (_e2297.y * 0.6754903f)), ((_e2297.x * 0.6754903f) + (_e2297.y * -0.7373688f)));
                                                        phi_12311_ = (_e2299 + _e2311);
                                                        phi_12310_ = (_e2301 + (_e2311 * _e2321));
                                                        phi_12309_ = (_e2303 + 1i);
                                                    }
                                                }
                                                let _e2336 = local_43;
                                                let _e2338 = local_44;
                                                phi_12312_ = (_e2336 / _e2338);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2343 = global.member_22[2u];
                                                    let _e2344 = i32(_e2343);
                                                    if (_e2344 <= 0i) {
                                                        let _e2348 = clamp(_e2266, _e2278.xy, _e2278.zw);
                                                        let _e2353 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2348.x, _e2348.y, _e2234.z).xy, _e2234.z);
                                                        phi_12308_ = _e2353;
                                                        break;
                                                    }
                                                    let _e2355 = ((_e2266 / _e2269) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2356 = floor(_e2355);
                                                    let _e2357 = (_e2355 - _e2356);
                                                    let _e2359 = (_e2344 == 1i);
                                                    if _e2359 {
                                                        let _e2360 = (_e2357 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2360);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2360);
                                                        let _e2366 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2357) / _e2366) - vec2<f32>(1f, 1f));
                                                        let _e2370 = local_11[1i];
                                                        local_12[1i] = ((_e2357 / _e2370) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2374 = (_e2357 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2374);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2374);
                                                        let _e2382 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2357 * 2f)) / _e2382) - vec2<f32>(2f, 2f));
                                                        let _e2387 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2357) / _e2387);
                                                        let _e2390 = local_11[2i];
                                                        local_12[2i] = ((_e2357 / _e2390) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2395 = select(3i, 2i, _e2359);
                                                    phi_12301_ = 0f;
                                                    phi_12298_ = 0i;
                                                    loop {
                                                        let _e2397 = phi_12301_;
                                                        let _e2399 = phi_12298_;
                                                        local_45 = _e2397;
                                                        if (_e2399 < _e2395) {
                                                            phi_12307_ = _e2397;
                                                            phi_12304_ = 0i;
                                                            loop {
                                                                let _e2402 = phi_12307_;
                                                                let _e2404 = phi_12304_;
                                                                local_62 = _e2402;
                                                                if (_e2404 < _e2395) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2408 = local_12[_e2404][0u];
                                                                    let _e2411 = local_12[_e2399][1u];
                                                                    let _e2417 = clamp((_e2269 * ((_e2356 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2408, _e2411))), _e2278.xy, _e2278.zw);
                                                                    let _e2420 = local_11[_e2404][0u];
                                                                    let _e2423 = local_11[_e2399][1u];
                                                                    let _e2429 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2417.x, _e2417.y, _e2234.z).xy, _e2234.z);
                                                                    phi_12307_ = (_e2402 + ((_e2420 * _e2423) * _e2429));
                                                                    phi_12304_ = (_e2404 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4189 = local_62;
                                                            phi_12301_ = _e4189;
                                                            phi_12298_ = (_e2399 + 1i);
                                                        }
                                                    }
                                                    let _e2435 = local_45;
                                                    phi_12308_ = (_e2435 * select(0.0069444445f, 0.0625f, _e2359));
                                                    break;
                                                }
                                            }
                                            let _e2438 = phi_12308_;
                                            phi_12312_ = _e2438;
                                            break;
                                        }
                                    }
                                    let _e2440 = phi_12312_;
                                    phi_12314_ = _e2440;
                                    break;
                                }
                                let _e2441 = (_e2156 - _e2196);
                                let _e2444 = global.member_21[3u];
                                if (_e2441 >= u32(_e2444)) {
                                    phi_12314_ = 1f;
                                    break;
                                }
                                let _e2449 = global.member_27[_e2441];
                                let _e2452 = global.member_28[_e2441];
                                let _e2454 = _e2449.xyz;
                                let _e2457 = (_e2449.w * length((_e1242 - _e2454)));
                                let _e2460 = global.member_25[0u];
                                let _e2466 = global.member_25[1u];
                                let _e2470 = (((_e1242 + (_e1249 * (_e2457 * _e2460))) + (_e2170 * (_e2457 * _e2466))) - _e2454);
                                let _e2471 = abs(_e2470);
                                let _e2474 = (_e2471.x >= _e2471.y);
                                phi_7443_ = _e2474;
                                if _e2474 {
                                    phi_7443_ = (_e2471.x >= _e2471.z);
                                }
                                let _e2478 = phi_7443_;
                                if _e2478 {
                                    phi_12280_ = select(1i, 0i, (_e2470.x > 0f));
                                    phi_12278_ = _e2471.x;
                                } else {
                                    let _e2483 = (_e2471.y >= _e2471.z);
                                    if _e2483 {
                                        phi_12281_ = select(3i, 2i, (_e2470.y > 0f));
                                    } else {
                                        phi_12281_ = select(5i, 4i, (_e2470.z > 0f));
                                    }
                                    let _e2491 = phi_12281_;
                                    phi_12280_ = _e2491;
                                    phi_12278_ = select(_e2471.z, _e2471.y, _e2483);
                                }
                                let _e2494 = phi_12280_;
                                let _e2496 = phi_12278_;
                                if (_e2496 <= 0f) {
                                    phi_12314_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2499 = local_13[_e2494];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2502 = local_14[_e2494];
                                let _e2507 = global.member_24[2u];
                                let _e2510 = (vec2<f32>(dot(_e2470, _e2499), dot(_e2470, _e2502)) / vec2((_e2496 * _e2507)));
                                let _e2514 = (_e2452.z + (_e2452.w / _e2496));
                                if (_e2514 > 1f) {
                                    phi_12314_ = 1f;
                                    break;
                                }
                                let _e2529 = global.member_24;
                                let _e2530 = _e2529.xy;
                                let _e2532 = (_e2452.xy + (vec2<f32>(f32((_e2494 - (i32(floor((f32(_e2494) / f32(3i)))) * 3i))), f32((_e2494 / 3i))) * _e2530));
                                let _e2542 = global.member_25[3u];
                                let _e2544 = (_e2532 + (vec2<f32>((0.5f + (0.5f * _e2510.x)), (0.5f - (0.5f * _e2510.y))) * _e2530));
                                let _e2546 = global.member_22;
                                let _e2547 = _e2546.xy;
                                let _e2548 = (_e2547 * 0.5f);
                                let _e2549 = (_e2532 + _e2548);
                                let _e2551 = ((_e2532 + _e2530) - _e2548);
                                let _e2556 = vec4<f32>(_e2549.x, _e2549.y, _e2551.x, _e2551.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2560 = global.member_25[2u];
                                        let _e2561 = i32(_e2560);
                                        if (_e2561 > 0i) {
                                            let _e2568 = (fract((52.982918f * fract(dot(_e2087, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12297_ = vec2<f32>(cos(_e2568), sin(_e2568));
                                            phi_12295_ = 0f;
                                            phi_12294_ = 0f;
                                            phi_12293_ = 0i;
                                            loop {
                                                let _e2575 = phi_12297_;
                                                let _e2577 = phi_12295_;
                                                let _e2579 = phi_12294_;
                                                let _e2581 = phi_12293_;
                                                local_46 = _e2579;
                                                local_47 = _e2577;
                                                if (_e2581 < _e2561) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2585 = ((f32(_e2581) + 0.5f) * (1f / f32(_e2561)));
                                                    let _e2589 = (1f - (0.5f * _e2585));
                                                    let _e2594 = clamp((_e2544 + ((_e2575 * sqrt(_e2585)) * (_e2547 * _e2542))), _e2556.xy, _e2556.zw);
                                                    let _e2599 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2594.x, _e2594.y, _e2514).xy, _e2514);
                                                    phi_12297_ = vec2<f32>(((_e2575.x * -0.7373688f) - (_e2575.y * 0.6754903f)), ((_e2575.x * 0.6754903f) + (_e2575.y * -0.7373688f)));
                                                    phi_12295_ = (_e2577 + _e2589);
                                                    phi_12294_ = (_e2579 + (_e2589 * _e2599));
                                                    phi_12293_ = (_e2581 + 1i);
                                                }
                                            }
                                            let _e2614 = local_46;
                                            let _e2616 = local_47;
                                            phi_12296_ = (_e2614 / _e2616);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2621 = global.member_22[2u];
                                                let _e2622 = i32(_e2621);
                                                if (_e2622 <= 0i) {
                                                    let _e2626 = clamp(_e2544, _e2556.xy, _e2556.zw);
                                                    let _e2631 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2626.x, _e2626.y, _e2514).xy, _e2514);
                                                    phi_12292_ = _e2631;
                                                    break;
                                                }
                                                let _e2633 = ((_e2544 / _e2547) + vec2<f32>(0.5f, 0.5f));
                                                let _e2634 = floor(_e2633);
                                                let _e2635 = (_e2633 - _e2634);
                                                let _e2637 = (_e2622 == 1i);
                                                if _e2637 {
                                                    let _e2638 = (_e2635 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e2638);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e2638);
                                                    let _e2644 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e2635) / _e2644) - vec2<f32>(1f, 1f));
                                                    let _e2648 = local_9[1i];
                                                    local_10[1i] = ((_e2635 / _e2648) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2652 = (_e2635 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e2652);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e2652);
                                                    let _e2660 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2635 * 2f)) / _e2660) - vec2<f32>(2f, 2f));
                                                    let _e2665 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e2635) / _e2665);
                                                    let _e2668 = local_9[2i];
                                                    local_10[2i] = ((_e2635 / _e2668) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2673 = select(3i, 2i, _e2637);
                                                phi_12285_ = 0f;
                                                phi_12282_ = 0i;
                                                loop {
                                                    let _e2675 = phi_12285_;
                                                    let _e2677 = phi_12282_;
                                                    local_48 = _e2675;
                                                    if (_e2677 < _e2673) {
                                                        phi_12291_ = _e2675;
                                                        phi_12288_ = 0i;
                                                        loop {
                                                            let _e2680 = phi_12291_;
                                                            let _e2682 = phi_12288_;
                                                            local_63 = _e2680;
                                                            if (_e2682 < _e2673) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2686 = local_10[_e2682][0u];
                                                                let _e2689 = local_10[_e2677][1u];
                                                                let _e2695 = clamp((_e2547 * ((_e2634 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2686, _e2689))), _e2556.xy, _e2556.zw);
                                                                let _e2698 = local_9[_e2682][0u];
                                                                let _e2701 = local_9[_e2677][1u];
                                                                let _e2707 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2695.x, _e2695.y, _e2514).xy, _e2514);
                                                                phi_12291_ = (_e2680 + ((_e2698 * _e2701) * _e2707));
                                                                phi_12288_ = (_e2682 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4208 = local_63;
                                                        phi_12285_ = _e4208;
                                                        phi_12282_ = (_e2677 + 1i);
                                                    }
                                                }
                                                let _e2713 = local_48;
                                                phi_12292_ = (_e2713 * select(0.0069444445f, 0.0625f, _e2637));
                                                break;
                                            }
                                        }
                                        let _e2716 = phi_12292_;
                                        phi_12296_ = _e2716;
                                        break;
                                    }
                                }
                                let _e2718 = phi_12296_;
                                phi_12314_ = _e2718;
                                break;
                            }
                        }
                        let _e2720 = phi_12314_;
                        phi_12380_ = (_e2191 * _e2720);
                    }
                    let _e2723 = phi_12380_;
                    let _e2724 = dot(_e1234, _e2170);
                    local_61 = (_e2138 + (((_e1884 * max(_e2724, 0f)) * _e2723) + (_e2723 * ((pow(max(dot(_e1234, normalize((_e2170 + _e1244))), 0f), _e1987) * _e1991) * step(0f, _e2724)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4175 = local_61;
                    phi_12113_ = _e4175;
                    phi_12110_ = (_e2140 + bitcast<u32>(1i));
                }
            }
            let _e4219 = local_64;
            phi_12112_ = _e4219;
        }
        let _e2742 = phi_12112_;
        phi_12111_ = _e2742;
    } else {
        if _e266 {
            phi_11593_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e416.x > 0f) {
                let _e2747 = textureSampleGrad(global_28, global_5, _e414, _e412.xy, _e412.zw);
                phi_11593_ = (_e2747 * _e416.x);
            }
            let _e2750 = phi_11593_;
            phi_11607_ = _e2750;
            if (_e416.y > 0f) {
                let _e2755 = textureSampleGrad(global_28, global_5, _e410, _e408.xy, _e408.zw);
                phi_11607_ = (_e2750 + (_e2755 * _e416.y));
            }
            let _e2759 = phi_11607_;
            phi_11608_ = _e2759;
            if (_e416.z > 0f) {
                let _e2764 = textureSampleGrad(global_28, global_5, _e406, _e404.xy, _e404.zw);
                phi_11608_ = (_e2759 + (_e2764 * _e416.z));
            }
            let _e2768 = phi_11608_;
            phi_11609_ = _e2768;
        } else {
            let _e2769 = textureSample(global_28, global_5, _e262);
            phi_11609_ = _e2769;
        }
        let _e2771 = phi_11609_;
        let _e2774 = global_8.member_4[0u];
        let _e2777 = clamp((_e2774 * _e2771.z), 0f, 1f);
        let _e2780 = global_8.member_4[1u];
        let _e2783 = clamp((_e2780 * _e2771.y), 0.045f, 1f);
        phi_11758_ = _e2777;
        phi_11740_ = _e2783;
        if (_e860 > 0f) {
            phi_11758_ = mix(_e2777, _e858.y, _e860);
            phi_11740_ = mix(_e2783, max(_e858.x, 0.045f), _e860);
        }
        let _e2791 = phi_11758_;
        let _e2793 = phi_11740_;
        let _e2794 = (_e2793 * _e2793);
        let _e2796 = (_e1884 * (1f - _e2791));
        let _e2798 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1884, vec3(_e2791));
        let _e2799 = (_e1225 > 0f);
        phi_11805_ = _e1234;
        if _e2799 {
            let _e2800 = dpdx(_e1242);
            let _e2801 = dpdy(_e1242);
            let _e2802 = cross(_e2800, _e2801);
            phi_11806_ = _e1234;
            if (dot(_e2802, _e2802) > 0.00000000000000000001f) {
                phi_11806_ = normalize(((normalize(_e2802) * select(1f, -1f, (dot(_e2802, _e1244) < 0f))) + (_e1234 - _e864)));
            }
            let _e2814 = phi_11806_;
            phi_11805_ = _e2814;
        }
        let _e2816 = phi_11805_;
        let _e2818 = max(dot(_e2816, _e1244), 0.0001f);
        let _e2821 = dot(_e2816, _e1238);
        let _e2822 = clamp(_e2821, 0f, 1f);
        let _e2824 = clamp(dot(_e2816, _e1246), 0f, 1f);
        let _e2826 = clamp(dot(_e1244, _e1246), 0f, 1f);
        phi_11810_ = _e2818;
        phi_11809_ = _e2826;
        if _e2799 {
            phi_11810_ = max(_e2818, 0.5f);
            phi_11809_ = max(_e2826, 0.5f);
        }
        let _e2830 = phi_11810_;
        let _e2832 = phi_11809_;
        let _e2835 = (vec3<f32>(1f, 1f, 1f) - _e2798);
        let _e2837 = (_e2798 + (_e2835 * pow((1f - _e2832), 5f)));
        let _e2838 = (_e2794 * _e2794);
        let _e2840 = (_e2838 - 1f);
        let _e2842 = (((_e2824 * _e2824) * _e2840) + 1f);
        let _e2847 = (1f - _e2838);
        let _e2850 = sqrt((((_e2830 * _e2830) * _e2847) + _e2838));
        let _e2869 = ((((((vec3<f32>(1f, 1f, 1f) - _e2837) * _e2796) * clamp(dot(_e1234, _e1238), 0f, 1f)) + (((_e2837 * ((_e2838 / ((3.1415927f * _e2842) * _e2842)) * (0.5f / max(((_e2822 * _e2850) + (_e2830 * sqrt((((_e2822 * _e2822) * _e2847) + _e2838)))), 0.00001f)))) * 3.1415927f) * _e2822)) * _e1891) * _e1882);
        phi_11937_ = _e2869;
        if _e2799 {
            phi_11937_ = (_e2869 + (((((_e2796 * _e1891) * _e1882) * _e1225) * clamp(-(_e2821), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1244), _e1238), 0f, 1f), 3f)))));
        }
        let _e2885 = phi_11937_;
        let _e2888 = global.member_29[0u];
        if (_e2888 > 0.5f) {
            let _e2894 = textureSample(global_6, global_7, (((vec2<f32>(_e2830, _e2793) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2897 = global.member_29;
            let _e2904 = ((_e2897.z * _e1234.x) - (_e2897.w * _e1234.z));
            let _e2908 = ((_e2897.w * _e1234.x) + (_e2897.z * _e1234.z));
            let _e2912 = (1.092548f * _e2904);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1234.y), (0.488603f * _e2908), (0.488603f * _e2904), (_e2912 * _e1234.y), ((1.092548f * _e1234.y) * _e2908), (0.315392f * (((3f * _e2908) * _e2908) - 1f)), (_e2912 * _e2908), (0.546274f * ((_e2904 * _e2904) - (_e1234.y * _e1234.y))));
            phi_11841_ = vec3<f32>(0f, 0f, 0f);
            phi_11840_ = 0i;
            loop {
                let _e2927 = phi_11841_;
                let _e2929 = phi_11840_;
                local_49 = _e2927;
                if (_e2929 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2933 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e2929, 0i)), 0i);
                    let _e2936 = local_8[_e2929];
                    phi_11841_ = (_e2927 + (_e2933.xyz * _e2936));
                    phi_11840_ = (_e2929 + 1i);
                }
            }
            let _e2941 = local_49;
            let _e2945 = global.member_29[1u];
            let _e2948 = reflect(-(_e1244), _e2816);
            let _e2965 = vec2<f32>(((atan2(((_e2897.z * _e2948.x) - (_e2897.w * _e2948.z)), -(((_e2897.w * _e2948.x) + (_e2897.z * _e2948.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2948.y, -1f, 1f)) * 0.31830987f));
            let _e2966 = (_e2793 * 5f);
            let _e2968 = min(i32(_e2966), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2970 = local_6[_e2968];
            let _e2974 = ((_e2965 * vec2<f32>(_e2970.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2975 = floor(_e2974);
            let _e2976 = (_e2974 - _e2975);
            let _e2978 = i32(_e2975.x);
            let _e2980 = i32(_e2975.y);
            phi_11844_ = _e2978;
            if (_e2978 < 0i) {
                phi_11844_ = (_e2978 + _e2970.z);
            }
            let _e2985 = phi_11844_;
            phi_11845_ = _e2985;
            if (_e2985 >= _e2970.z) {
                phi_11845_ = (_e2985 - _e2970.z);
            }
            let _e2990 = phi_11845_;
            let _e2991 = (_e2990 + 1i);
            let _e2993 = select(_e2991, 0i, (_e2991 == _e2970.z));
            let _e2997 = min((_e2980 + 1i), (_e2970.w - 1i));
            let _e2998 = max(_e2980, 0i);
            let _e2999 = _e2970.xy;
            let _e3002 = textureLoad(global_4, (_e2999 + vec2<i32>(_e2990, _e2998)), 0i);
            let _e3006 = textureLoad(global_4, (_e2999 + vec2<i32>(_e2993, _e2998)), 0i);
            let _e3010 = textureLoad(global_4, (_e2999 + vec2<i32>(_e2990, _e2997)), 0i);
            let _e3014 = textureLoad(global_4, (_e2999 + vec2<i32>(_e2993, _e2997)), 0i);
            let _e3017 = vec3(_e2976.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3025 = local_7[(_e2968 + 1i)];
            let _e3029 = ((_e2965 * vec2<f32>(_e3025.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3030 = floor(_e3029);
            let _e3031 = (_e3029 - _e3030);
            let _e3033 = i32(_e3030.x);
            let _e3035 = i32(_e3030.y);
            phi_11851_ = _e3033;
            if (_e3033 < 0i) {
                phi_11851_ = (_e3033 + _e3025.z);
            }
            let _e3040 = phi_11851_;
            phi_11852_ = _e3040;
            if (_e3040 >= _e3025.z) {
                phi_11852_ = (_e3040 - _e3025.z);
            }
            let _e3045 = phi_11852_;
            let _e3046 = (_e3045 + 1i);
            let _e3048 = select(_e3046, 0i, (_e3046 == _e3025.z));
            let _e3052 = min((_e3035 + 1i), (_e3025.w - 1i));
            let _e3053 = max(_e3035, 0i);
            let _e3054 = _e3025.xy;
            let _e3057 = textureLoad(global_4, (_e3054 + vec2<i32>(_e3045, _e3053)), 0i);
            let _e3061 = textureLoad(global_4, (_e3054 + vec2<i32>(_e3048, _e3053)), 0i);
            let _e3065 = textureLoad(global_4, (_e3054 + vec2<i32>(_e3045, _e3052)), 0i);
            let _e3069 = textureLoad(global_4, (_e3054 + vec2<i32>(_e3048, _e3052)), 0i);
            let _e3072 = vec3(_e3031.x);
            phi_11895_ = (max(_e2941, vec3<f32>(0f, 0f, 0f)) * _e2945);
            phi_11883_ = _e2894.xy;
            phi_11859_ = (mix(mix(mix(_e3002.xyz, _e3006.xyz, _e3017), mix(_e3010.xyz, _e3014.xyz, _e3017), vec3(_e2976.y)), mix(mix(_e3057.xyz, _e3061.xyz, _e3072), mix(_e3065.xyz, _e3069.xyz, _e3072), vec3(_e3031.y)), vec3((_e2966 - f32(_e2968)))) * _e2945);
        } else {
            let _e3084 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2793) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3097 = global.member_9;
            let _e3098 = _e3097.xyz;
            let _e3100 = global.member_8;
            let _e3101 = _e3100.xyz;
            let _e3109 = global.member_8[3u];
            let _e3110 = (mix(_e3098, _e3101, vec3(((_e1234.y * 0.5f) + 0.5f))) * _e3109);
            phi_11895_ = _e3110;
            phi_11883_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3084.x * _e3084.x), exp2((-9.28f * _e2830))) * _e3084.x) + _e3084.y)) + _e3084.zw);
            phi_11859_ = mix((mix(_e3098, _e3101, vec3(((reflect(-(_e1244), _e2816).y * 0.5f) + 0.5f))) * _e3109), _e3110, vec3(_e2793));
        }
        let _e3122 = phi_11895_;
        let _e3124 = phi_11883_;
        let _e3126 = phi_11859_;
        phi_3788_ = _e1892;
        if _e1892 {
            let _e3129 = global.member_33[2u];
            phi_3788_ = (_e3129 > 0.5f);
        }
        let _e3132 = phi_3788_;
        phi_11904_ = _e3126;
        if _e3132 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3135 = global.member_31;
                    let _e3136 = _e3135.xyz;
                    let _e3139 = global.member_33[0u];
                    let _e3144 = global.member_31[3u];
                    let _e3153 = global.member_32[1u];
                    let _e3159 = global.member_32[0u];
                    let _e3162 = (((_e3159 * (1f - smoothstep((_e3139 * 0.5f), _e3139, abs((dot(_e3136, _e1242) - _e3144))))) * smoothstep(0.5f, 0.9f, dot(_e1249, _e3136))) * (1f - smoothstep((_e3153 * 0.5f), _e3153, _e2793)));
                    if (_e3162 <= 0f) {
                        phi_11880_ = _e3126;
                        break;
                    }
                    let _e3169 = global.member_32[3u];
                    let _e3171 = (_e1242 + ((_e1234 - (_e3136 * dot(_e1234, _e3136))) * _e3169));
                    let _e3173 = global.member_30;
                    let _e3178 = (_e3173 * vec4<f32>(_e3171.x, _e3171.y, _e3171.z, 1f));
                    let _e3190 = global.member_32[2u];
                    phi_11879_ = 0f;
                    phi_11878_ = vec3<f32>(0f, 0f, 0f);
                    phi_11877_ = 0i;
                    loop {
                        let _e3193 = phi_11879_;
                        let _e3195 = phi_11878_;
                        let _e3197 = phi_11877_;
                        local_50 = _e3195;
                        local_51 = _e3193;
                        if (_e3197 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3199 = f32(_e3197);
                            let _e3204 = (_e3199 * 2.3999631f);
                            let _e3208 = global.member_33[1u];
                            let _e3213 = ((((vec2<f32>(_e3178.x, -(_e3178.y)) / vec2(_e3178.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3204) * _e3208), sin(_e3204)) * (sqrt(((_e3199 + 0.5f) * 0.083333336f)) * (_e3190 * _e2793))));
                            let _e3215 = min(_e3213, (vec2<f32>(1f, 1f) - _e3213));
                            let _e3219 = smoothstep(0f, 0.04f, min(_e3215.x, _e3215.y));
                            let _e3221 = textureSampleLevel(global_22, global_5, clamp(_e3213, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3222 = _e3221.xyz;
                            phi_11879_ = (_e3193 + (_e3221.w * _e3219));
                            phi_11878_ = (_e3195 + ((_e3222 / (vec3<f32>(1f, 1f, 1f) - min(_e3222, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3219));
                            phi_11877_ = (_e3197 + 1i);
                        }
                    }
                    let _e3233 = local_50;
                    let _e3236 = local_51;
                    phi_11880_ = mix(_e3126, ((_e3233 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3126 * (1f - (_e3236 * 0.083333336f)))), vec3(_e3162));
                    break;
                }
            }
            let _e3244 = phi_11880_;
            phi_11904_ = _e3244;
        }
        let _e3246 = phi_11904_;
        let _e3251 = ((_e2798 * _e3124.x) + vec3(_e3124.y));
        let _e3258 = (_e2885 + (((((vec3<f32>(1f, 1f, 1f) - _e3251) * _e2796) * _e3122) + (_e3251 * _e3246)) * _e1978));
        let _e3261 = global.member_13[3u];
        phi_12114_ = _e3258;
        if (_e3261 > 0.5f) {
            let _e3264 = global.member_11;
            let _e3269 = global.member_11[3u];
            let _e3271 = global_3;
            let _e3272 = _e3271.xy;
            let _e3274 = global.member_12;
            let _e3279 = global.member_13;
            let _e3282 = clamp(floor((_e3272 * _e3274.xy)), vec2<f32>(0f, 0f), (_e3279.xy - vec2<f32>(1f, 1f)));
            let _e3287 = global.member_12[2u];
            let _e3291 = global.member_12[3u];
            let _e3296 = global.member_13[2u];
            let _e3301 = global.member_13[1u];
            let _e3307 = global.member_13[0u];
            let _e3311 = u32(((((clamp(floor(((log2(max((dot(_e3264.xyz, _e1242) + _e3269), 0.000001f)) * _e3287) + _e3291)), 0f, (_e3296 - 1f)) * _e3301) + _e3282.y) * _e3307) + _e3282.x));
            let _e3318 = global_20.member[(_e3311 >> bitcast<u32>(2i))][(_e3311 & 3u)];
            let _e3319 = (_e3318 & 65535u);
            phi_12059_ = _e3258;
            phi_11940_ = _e3319;
            loop {
                let _e3323 = phi_12059_;
                let _e3325 = phi_11940_;
                local_68 = _e3323;
                if (_e3325 < (_e3319 + (_e3318 >> bitcast<u32>(16i)))) {
                    let _e3328 = (_e3325 / 3u);
                    let _e3335 = global_21.member[(_e3328 >> bitcast<u32>(2i))][(_e3328 & 3u)];
                    let _e3341 = ((_e3335 >> bitcast<u32>(((_e3325 - (_e3328 * 3u)) * 10u))) & 1023u);
                    let _e3344 = global_16.member[_e3341];
                    let _e3346 = (_e3344.xyz - _e1242);
                    let _e3347 = dot(_e3346, _e3346);
                    let _e3349 = (_e3347 * _e3344.w);
                    let _e3352 = clamp((1f - (_e3349 * _e3349)), 0f, 1f);
                    let _e3355 = (_e3346 * inverseSqrt(max(_e3347, 0.00000001f)));
                    let _e3358 = global_18.member[_e3341];
                    let _e3361 = global_19.member[_e3341];
                    let _e3369 = clamp(((dot(-(_e3355), _e3361.xyz) * _e3358.w) + _e3361.w), 0f, 1f);
                    let _e3376 = (_e3358.xyz * ((((_e3352 * _e3352) * _e3369) * _e3369) / max(_e3347, 0.0001f)));
                    phi_12057_ = _e3376;
                    if _e1252 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3380 = global.member_21[2u];
                                let _e3381 = u32(_e3380);
                                if (_e3341 < _e3381) {
                                    let _e3385 = global.member_26[_e3341];
                                    let _e3388 = global.member_15[_e3341];
                                    let _e3397 = (_e3385.z * max((_e3388 * vec4<f32>(_e1242.x, _e1242.y, _e1242.z, 1f)).w, 0f));
                                    let _e3400 = global.member_25[0u];
                                    let _e3406 = global.member_25[1u];
                                    let _e3409 = ((_e1242 + (_e1249 * (_e3397 * _e3400))) + (_e3355 * (_e3397 * _e3406)));
                                    let _e3414 = (_e3388 * vec4<f32>(_e3409.x, _e3409.y, _e3409.z, 1f));
                                    if (_e3414.w <= 0f) {
                                        phi_11977_ = 1f;
                                        break;
                                    }
                                    let _e3419 = (_e3414.xyz / vec3(_e3414.w));
                                    let _e3421 = (_e3419.x < 0f);
                                    phi_9385_ = _e3421;
                                    if !(_e3421) {
                                        phi_9385_ = (_e3419.x > 1f);
                                    }
                                    let _e3425 = phi_9385_;
                                    phi_9392_ = _e3425;
                                    if !(_e3425) {
                                        phi_9392_ = (_e3419.y < 0f);
                                    }
                                    let _e3430 = phi_9392_;
                                    phi_9399_ = _e3430;
                                    if !(_e3430) {
                                        phi_9399_ = (_e3419.y > 1f);
                                    }
                                    let _e3435 = phi_9399_;
                                    phi_9406_ = _e3435;
                                    if !(_e3435) {
                                        phi_9406_ = (_e3419.z > 1f);
                                    }
                                    let _e3440 = phi_9406_;
                                    if _e3440 {
                                        phi_11977_ = 1f;
                                        break;
                                    }
                                    let _e3443 = _e3385.xy;
                                    let _e3445 = global.member_23;
                                    let _e3446 = _e3445.zw;
                                    let _e3449 = global.member_25[3u];
                                    let _e3451 = (_e3443 + (_e3419.xy * _e3446));
                                    let _e3453 = global.member_22;
                                    let _e3454 = _e3453.xy;
                                    let _e3455 = (_e3454 * 0.5f);
                                    let _e3456 = (_e3443 + _e3455);
                                    let _e3458 = ((_e3443 + _e3446) - _e3455);
                                    let _e3463 = vec4<f32>(_e3456.x, _e3456.y, _e3458.x, _e3458.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3467 = global.member_25[2u];
                                            let _e3468 = i32(_e3467);
                                            if (_e3468 > 0i) {
                                                let _e3475 = (fract((52.982918f * fract(dot(_e3272, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_11976_ = vec2<f32>(cos(_e3475), sin(_e3475));
                                                phi_11974_ = 0f;
                                                phi_11973_ = 0f;
                                                phi_11972_ = 0i;
                                                loop {
                                                    let _e3482 = phi_11976_;
                                                    let _e3484 = phi_11974_;
                                                    let _e3486 = phi_11973_;
                                                    let _e3488 = phi_11972_;
                                                    local_52 = _e3486;
                                                    local_53 = _e3484;
                                                    if (_e3488 < _e3468) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3492 = ((f32(_e3488) + 0.5f) * (1f / f32(_e3468)));
                                                        let _e3496 = (1f - (0.5f * _e3492));
                                                        let _e3501 = clamp((_e3451 + ((_e3482 * sqrt(_e3492)) * (_e3454 * _e3449))), _e3463.xy, _e3463.zw);
                                                        let _e3506 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3501.x, _e3501.y, _e3419.z).xy, _e3419.z);
                                                        phi_11976_ = vec2<f32>(((_e3482.x * -0.7373688f) - (_e3482.y * 0.6754903f)), ((_e3482.x * 0.6754903f) + (_e3482.y * -0.7373688f)));
                                                        phi_11974_ = (_e3484 + _e3496);
                                                        phi_11973_ = (_e3486 + (_e3496 * _e3506));
                                                        phi_11972_ = (_e3488 + 1i);
                                                    }
                                                }
                                                let _e3521 = local_52;
                                                let _e3523 = local_53;
                                                phi_11975_ = (_e3521 / _e3523);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3528 = global.member_22[2u];
                                                    let _e3529 = i32(_e3528);
                                                    if (_e3529 <= 0i) {
                                                        let _e3533 = clamp(_e3451, _e3463.xy, _e3463.zw);
                                                        let _e3538 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3533.x, _e3533.y, _e3419.z).xy, _e3419.z);
                                                        phi_11971_ = _e3538;
                                                        break;
                                                    }
                                                    let _e3540 = ((_e3451 / _e3454) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3541 = floor(_e3540);
                                                    let _e3542 = (_e3540 - _e3541);
                                                    let _e3544 = (_e3529 == 1i);
                                                    if _e3544 {
                                                        let _e3545 = (_e3542 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e3545);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e3545);
                                                        let _e3551 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e3542) / _e3551) - vec2<f32>(1f, 1f));
                                                        let _e3555 = local_2[1i];
                                                        local_3[1i] = ((_e3542 / _e3555) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3559 = (_e3542 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e3559);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e3559);
                                                        let _e3567 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3542 * 2f)) / _e3567) - vec2<f32>(2f, 2f));
                                                        let _e3572 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e3542) / _e3572);
                                                        let _e3575 = local_2[2i];
                                                        local_3[2i] = ((_e3542 / _e3575) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3580 = select(3i, 2i, _e3544);
                                                    phi_11964_ = 0f;
                                                    phi_11961_ = 0i;
                                                    loop {
                                                        let _e3582 = phi_11964_;
                                                        let _e3584 = phi_11961_;
                                                        local_54 = _e3582;
                                                        if (_e3584 < _e3580) {
                                                            phi_11970_ = _e3582;
                                                            phi_11967_ = 0i;
                                                            loop {
                                                                let _e3587 = phi_11970_;
                                                                let _e3589 = phi_11967_;
                                                                local_66 = _e3587;
                                                                if (_e3589 < _e3580) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3593 = local_3[_e3589][0u];
                                                                    let _e3596 = local_3[_e3584][1u];
                                                                    let _e3602 = clamp((_e3454 * ((_e3541 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3593, _e3596))), _e3463.xy, _e3463.zw);
                                                                    let _e3605 = local_2[_e3589][0u];
                                                                    let _e3608 = local_2[_e3584][1u];
                                                                    let _e3614 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3602.x, _e3602.y, _e3419.z).xy, _e3419.z);
                                                                    phi_11970_ = (_e3587 + ((_e3605 * _e3608) * _e3614));
                                                                    phi_11967_ = (_e3589 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4265 = local_66;
                                                            phi_11964_ = _e4265;
                                                            phi_11961_ = (_e3584 + 1i);
                                                        }
                                                    }
                                                    let _e3620 = local_54;
                                                    phi_11971_ = (_e3620 * select(0.0069444445f, 0.0625f, _e3544));
                                                    break;
                                                }
                                            }
                                            let _e3623 = phi_11971_;
                                            phi_11975_ = _e3623;
                                            break;
                                        }
                                    }
                                    let _e3625 = phi_11975_;
                                    phi_11977_ = _e3625;
                                    break;
                                }
                                let _e3626 = (_e3341 - _e3381);
                                let _e3629 = global.member_21[3u];
                                if (_e3626 >= u32(_e3629)) {
                                    phi_11977_ = 1f;
                                    break;
                                }
                                let _e3634 = global.member_27[_e3626];
                                let _e3637 = global.member_28[_e3626];
                                let _e3639 = _e3634.xyz;
                                let _e3642 = (_e3634.w * length((_e1242 - _e3639)));
                                let _e3645 = global.member_25[0u];
                                let _e3651 = global.member_25[1u];
                                let _e3655 = (((_e1242 + (_e1249 * (_e3642 * _e3645))) + (_e3355 * (_e3642 * _e3651))) - _e3639);
                                let _e3656 = abs(_e3655);
                                let _e3659 = (_e3656.x >= _e3656.y);
                                phi_9478_ = _e3659;
                                if _e3659 {
                                    phi_9478_ = (_e3656.x >= _e3656.z);
                                }
                                let _e3663 = phi_9478_;
                                if _e3663 {
                                    phi_11943_ = select(1i, 0i, (_e3655.x > 0f));
                                    phi_11941_ = _e3656.x;
                                } else {
                                    let _e3668 = (_e3656.y >= _e3656.z);
                                    if _e3668 {
                                        phi_11944_ = select(3i, 2i, (_e3655.y > 0f));
                                    } else {
                                        phi_11944_ = select(5i, 4i, (_e3655.z > 0f));
                                    }
                                    let _e3676 = phi_11944_;
                                    phi_11943_ = _e3676;
                                    phi_11941_ = select(_e3656.z, _e3656.y, _e3668);
                                }
                                let _e3679 = phi_11943_;
                                let _e3681 = phi_11941_;
                                if (_e3681 <= 0f) {
                                    phi_11977_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3684 = local_4[_e3679];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3687 = local_5[_e3679];
                                let _e3692 = global.member_24[2u];
                                let _e3695 = (vec2<f32>(dot(_e3655, _e3684), dot(_e3655, _e3687)) / vec2((_e3681 * _e3692)));
                                let _e3699 = (_e3637.z + (_e3637.w / _e3681));
                                if (_e3699 > 1f) {
                                    phi_11977_ = 1f;
                                    break;
                                }
                                let _e3714 = global.member_24;
                                let _e3715 = _e3714.xy;
                                let _e3717 = (_e3637.xy + (vec2<f32>(f32((_e3679 - (i32(floor((f32(_e3679) / f32(3i)))) * 3i))), f32((_e3679 / 3i))) * _e3715));
                                let _e3727 = global.member_25[3u];
                                let _e3729 = (_e3717 + (vec2<f32>((0.5f + (0.5f * _e3695.x)), (0.5f - (0.5f * _e3695.y))) * _e3715));
                                let _e3731 = global.member_22;
                                let _e3732 = _e3731.xy;
                                let _e3733 = (_e3732 * 0.5f);
                                let _e3734 = (_e3717 + _e3733);
                                let _e3736 = ((_e3717 + _e3715) - _e3733);
                                let _e3741 = vec4<f32>(_e3734.x, _e3734.y, _e3736.x, _e3736.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3745 = global.member_25[2u];
                                        let _e3746 = i32(_e3745);
                                        if (_e3746 > 0i) {
                                            let _e3753 = (fract((52.982918f * fract(dot(_e3272, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11960_ = vec2<f32>(cos(_e3753), sin(_e3753));
                                            phi_11958_ = 0f;
                                            phi_11957_ = 0f;
                                            phi_11956_ = 0i;
                                            loop {
                                                let _e3760 = phi_11960_;
                                                let _e3762 = phi_11958_;
                                                let _e3764 = phi_11957_;
                                                let _e3766 = phi_11956_;
                                                local_55 = _e3764;
                                                local_56 = _e3762;
                                                if (_e3766 < _e3746) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3770 = ((f32(_e3766) + 0.5f) * (1f / f32(_e3746)));
                                                    let _e3774 = (1f - (0.5f * _e3770));
                                                    let _e3779 = clamp((_e3729 + ((_e3760 * sqrt(_e3770)) * (_e3732 * _e3727))), _e3741.xy, _e3741.zw);
                                                    let _e3784 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3779.x, _e3779.y, _e3699).xy, _e3699);
                                                    phi_11960_ = vec2<f32>(((_e3760.x * -0.7373688f) - (_e3760.y * 0.6754903f)), ((_e3760.x * 0.6754903f) + (_e3760.y * -0.7373688f)));
                                                    phi_11958_ = (_e3762 + _e3774);
                                                    phi_11957_ = (_e3764 + (_e3774 * _e3784));
                                                    phi_11956_ = (_e3766 + 1i);
                                                }
                                            }
                                            let _e3799 = local_55;
                                            let _e3801 = local_56;
                                            phi_11959_ = (_e3799 / _e3801);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3806 = global.member_22[2u];
                                                let _e3807 = i32(_e3806);
                                                if (_e3807 <= 0i) {
                                                    let _e3811 = clamp(_e3729, _e3741.xy, _e3741.zw);
                                                    let _e3816 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3811.x, _e3811.y, _e3699).xy, _e3699);
                                                    phi_11955_ = _e3816;
                                                    break;
                                                }
                                                let _e3818 = ((_e3729 / _e3732) + vec2<f32>(0.5f, 0.5f));
                                                let _e3819 = floor(_e3818);
                                                let _e3820 = (_e3818 - _e3819);
                                                let _e3822 = (_e3807 == 1i);
                                                if _e3822 {
                                                    let _e3823 = (_e3820 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e3823);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e3823);
                                                    let _e3829 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e3820) / _e3829) - vec2<f32>(1f, 1f));
                                                    let _e3833 = local[1i];
                                                    local_1[1i] = ((_e3820 / _e3833) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3837 = (_e3820 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e3837);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e3837);
                                                    let _e3845 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3820 * 2f)) / _e3845) - vec2<f32>(2f, 2f));
                                                    let _e3850 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e3820) / _e3850);
                                                    let _e3853 = local[2i];
                                                    local_1[2i] = ((_e3820 / _e3853) + vec2<f32>(2f, 2f));
                                                }
                                                let _e3858 = select(3i, 2i, _e3822);
                                                phi_11948_ = 0f;
                                                phi_11945_ = 0i;
                                                loop {
                                                    let _e3860 = phi_11948_;
                                                    let _e3862 = phi_11945_;
                                                    local_57 = _e3860;
                                                    if (_e3862 < _e3858) {
                                                        phi_11954_ = _e3860;
                                                        phi_11951_ = 0i;
                                                        loop {
                                                            let _e3865 = phi_11954_;
                                                            let _e3867 = phi_11951_;
                                                            local_67 = _e3865;
                                                            if (_e3867 < _e3858) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3871 = local_1[_e3867][0u];
                                                                let _e3874 = local_1[_e3862][1u];
                                                                let _e3880 = clamp((_e3732 * ((_e3819 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3871, _e3874))), _e3741.xy, _e3741.zw);
                                                                let _e3883 = local[_e3867][0u];
                                                                let _e3886 = local[_e3862][1u];
                                                                let _e3892 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3880.x, _e3880.y, _e3699).xy, _e3699);
                                                                phi_11954_ = (_e3865 + ((_e3883 * _e3886) * _e3892));
                                                                phi_11951_ = (_e3867 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4284 = local_67;
                                                        phi_11948_ = _e4284;
                                                        phi_11945_ = (_e3862 + 1i);
                                                    }
                                                }
                                                let _e3898 = local_57;
                                                phi_11955_ = (_e3898 * select(0.0069444445f, 0.0625f, _e3822));
                                                break;
                                            }
                                        }
                                        let _e3901 = phi_11955_;
                                        phi_11959_ = _e3901;
                                        break;
                                    }
                                }
                                let _e3903 = phi_11959_;
                                phi_11977_ = _e3903;
                                break;
                            }
                        }
                        let _e3905 = phi_11977_;
                        phi_12057_ = (_e3376 * _e3905);
                    }
                    let _e3908 = phi_12057_;
                    let _e3910 = normalize((_e3355 + _e1244));
                    let _e3912 = clamp(dot(_e1234, _e3355), 0f, 1f);
                    let _e3914 = clamp(dot(_e1234, _e3910), 0f, 1f);
                    let _e3920 = (_e2798 + (_e2835 * pow((1f - clamp(dot(_e1244, _e3910), 0f, 1f)), 5f)));
                    let _e3923 = (((_e3914 * _e3914) * _e2840) + 1f);
                    local_65 = (_e3323 + (((((vec3<f32>(1f, 1f, 1f) - _e3920) * _e2796) + ((_e3920 * ((_e2838 / ((3.1415927f * _e3923) * _e3923)) * (0.5f / max(((_e3912 * _e2850) + (_e2830 * sqrt((((_e3912 * _e3912) * _e2847) + _e2838)))), 0.00001f)))) * 3.1415927f)) * _e3912) * _e3908));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4251 = local_65;
                    phi_12059_ = _e4251;
                    phi_11940_ = (_e3325 + bitcast<u32>(1i));
                }
            }
            let _e4295 = local_68;
            phi_12114_ = _e4295;
        }
        let _e3948 = phi_12114_;
        phi_12111_ = _e3948;
    }
    let _e3950 = phi_12111_;
    let _e3953 = global_8.member_1[1u];
    let _e3957 = global_8.member_5;
    let _e3959 = textureSample(global_29, global_5, _e262);
    let _e3962 = global_27;
    let _e3968 = -(length(_e1243));
    let _e3971 = global.member_7[3u];
    let _e3977 = global.member_9[3u];
    phi_12160_ = (1f - exp((_e3968 * _e3971)));
    if (_e3977 != 0f) {
        let _e3981 = (_e3977 * (_e1242 - _e1241).y);
        if (abs(_e3981) < 0.0001f) {
            phi_12157_ = (1f - (0.5f * _e3981));
        } else {
            phi_12157_ = ((1f - exp(min(-(_e3981), 60f))) / _e3981);
        }
        let _e3992 = phi_12157_;
        let _e3996 = global.member_6[1u];
        let _e3999 = global.member_6[3u];
        phi_12160_ = (1f - exp(((_e3968 * (_e3971 * exp(min((-(_e3977) * (_e3996 - _e3999)), 30f)))) * _e3992)));
    }
    let _e4010 = phi_12160_;
    let _e4012 = global.member_7;
    let _e4015 = mix((mix(_e3950, _e1884, vec3(_e3953)) + ((_e3957.xyz * _e3959.xyz) * (vec3<f32>(1f, 1f, 1f) + _e3962.yzw))), _e4012.xyz, vec3(_e4010));
    let _e4018 = global.member_33[3u];
    phi_12161_ = _e4015;
    if (_e4018 > 0.5f) {
        phi_12161_ = (_e4015 / (vec3<f32>(1f, 1f, 1f) + _e4015));
    }
    let _e4023 = phi_12161_;
    global_30 = vec4<f32>(_e4023.x, _e4023.y, _e4023.z, _e439);
    let _e4028 = global_32;
    let _e4029 = global_33;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4029.w <= 0f) {
                phi_12277_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_12277_ = (((_e4029.xy / vec2(_e4029.w)) - (_e4028.xy / vec2(_e4028.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4043 = phi_12277_;
    global_31 = _e4043;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @builtin(front_facing) param_10: bool, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    global_12 = param_4;
    global_13 = param_5;
    global_14 = param_6;
    global_17 = param_7;
    global_23 = param_8;
    global_25 = param_9;
    global_26 = param_10;
    global_27 = param_11;
    global_32 = param_12;
    global_33 = param_13;
    function_();
    let _e30 = global_30;
    let _e31 = global_31;
    return FragmentOutput(_e30, _e31);
}

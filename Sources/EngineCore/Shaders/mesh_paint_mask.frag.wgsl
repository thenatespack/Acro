// Generated from mesh_paint_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 60a2315a3b007bd4
// glsl-fnv1a64: 10e7c9d13b14d0cb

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

struct type_36 {
    member: array<u32>,
}

struct type_43 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_49 {
    member: array<vec4<f32>, 1024>,
}

struct type_53 {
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
@group(2) @binding(26) 
var<storage> global_4: type_36;
@group(2) @binding(14) 
var global_5: texture_2d<f32>;
@group(2) @binding(17) 
var global_6: sampler;
@group(2) @binding(15) 
var global_7: texture_2d<f32>;
@group(2) @binding(23) 
var global_8: sampler;
@group(2) @binding(2) 
var<uniform> global_9: type_43;
var<private> global_10: vec3<f32>;
var<private> global_11: vec4<f32>;
var<private> global_12: vec3<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec3<f32>;
@group(2) @binding(11) 
var global_16: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_17: type_49;
var<private> global_18: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_19: type_49;
@group(2) @binding(5) 
var<uniform> global_20: type_49;
@group(2) @binding(6) 
var<uniform> global_21: type_53;
@group(2) @binding(7) 
var<uniform> global_22: type_53;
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
    var phi_11240_: vec2<f32>;
    var phi_11241_: vec2<f32>;
    var phi_11242_: vec2<f32>;
    var phi_11243_: vec2<f32>;
    var phi_11244_: vec2<f32>;
    var phi_11245_: vec2<f32>;
    var phi_11246_: vec2<f32>;
    var phi_11247_: vec2<f32>;
    var phi_11248_: vec2<f32>;
    var phi_11249_: vec4<f32>;
    var phi_11250_: vec4<f32>;
    var phi_11251_: vec4<f32>;
    var phi_11422_: vec4<f32>;
    var phi_11400_: vec2<f32>;
    var phi_11373_: vec4<f32>;
    var phi_11353_: vec2<f32>;
    var phi_11328_: vec4<f32>;
    var phi_11309_: vec2<f32>;
    var phi_11290_: vec3<f32>;
    var phi_11270_: vec3<f32>;
    var phi_11252_: vec4<f32>;
    var phi_11255_: vec3<f32>;
    var phi_11253_: f32;
    var local_22: vec3<f32>;
    var phi_12244_: vec2<f32>;
    var phi_12171_: f32;
    var phi_11591_: vec3<f32>;
    var phi_11258_: vec3<f32>;
    var phi_11285_: vec3<f32>;
    var phi_12055_: vec4<f32>;
    var phi_11267_: vec3<f32>;
    var phi_11259_: vec3<f32>;
    var phi_11340_: vec2<f32>;
    var phi_11341_: vec3<f32>;
    var phi_11391_: vec3<f32>;
    var phi_11384_: vec2<f32>;
    var phi_11385_: vec3<f32>;
    var phi_11440_: vec3<f32>;
    var phi_11433_: vec2<f32>;
    var phi_11434_: vec3<f32>;
    var phi_11441_: vec3<f32>;
    var phi_11261_: vec2<f32>;
    var phi_11262_: vec3<f32>;
    var phi_11447_: vec3<f32>;
    var phi_11446_: vec3<f32>;
    var phi_11445_: vec3<f32>;
    var phi_11442_: f32;
    var phi_3478_: bool;
    var phi_12329_: vec3<f32>;
    var phi_11448_: i32;
    var phi_5989_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_11450_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_6179_: bool;
    var phi_6186_: bool;
    var phi_6193_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_11467_: vec2<f32>;
    var phi_11465_: f32;
    var phi_11464_: f32;
    var phi_11463_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_11455_: f32;
    var phi_11452_: i32;
    var phi_11461_: f32;
    var phi_11458_: i32;
    var local_33: f32;
    var phi_11462_: f32;
    var phi_11466_: f32;
    var phi_11468_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_11479_: f32;
    var phi_6665_: bool;
    var phi_6672_: bool;
    var phi_6679_: bool;
    var local_38: f32;
    var phi_11497_: vec2<f32>;
    var phi_11495_: f32;
    var phi_11494_: f32;
    var phi_11493_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_11485_: f32;
    var phi_11482_: i32;
    var phi_11491_: f32;
    var phi_11488_: i32;
    var local_41: f32;
    var phi_11492_: f32;
    var phi_11496_: f32;
    var phi_11498_: f32;
    var phi_11524_: f32;
    var phi_11521_: vec3<f32>;
    var phi_11523_: f32;
    var phi_11520_: vec3<f32>;
    var phi_11526_: vec3<f32>;
    var phi_11525_: f32;
    var local_42: f32;
    var phi_11556_: f32;
    var phi_11555_: f32;
    var phi_11554_: i32;
    var phi_11566_: f32;
    var phi_11562_: f32;
    var phi_11557_: i32;
    var phi_7162_: bool;
    var phi_7170_: bool;
    var local_43: f32;
    var phi_7207_: bool;
    var phi_13008_: f32;
    var phi_13007_: f32;
    var local_44: f32;
    var local_45: f32;
    var local_46: f32;
    var phi_11571_: f32;
    var phi_12391_: f32;
    var phi_12390_: f32;
    var phi_12310_: vec3<f32>;
    var phi_11897_: vec4<f32>;
    var phi_11999_: vec4<f32>;
    var phi_12000_: vec4<f32>;
    var phi_12001_: vec4<f32>;
    var phi_12002_: f32;
    var phi_12027_: vec4<f32>;
    var phi_12039_: vec4<f32>;
    var phi_12040_: vec4<f32>;
    var phi_12041_: vec4<f32>;
    var phi_12108_: f32;
    var phi_12493_: f32;
    var phi_12672_: vec3<f32>;
    var phi_12671_: i32;
    var local_47: vec3<f32>;
    var phi_12673_: vec3<f32>;
    var phi_12683_: vec3<f32>;
    var phi_12680_: u32;
    var phi_7763_: bool;
    var phi_7770_: bool;
    var phi_7777_: bool;
    var phi_7784_: bool;
    var phi_12891_: vec2<f32>;
    var phi_12889_: f32;
    var phi_12888_: f32;
    var phi_12887_: i32;
    var local_48: f32;
    var local_49: f32;
    var phi_12879_: f32;
    var phi_12876_: i32;
    var phi_12885_: f32;
    var phi_12882_: i32;
    var local_50: f32;
    var phi_12886_: f32;
    var phi_12890_: f32;
    var phi_7856_: bool;
    var phi_12859_: i32;
    var phi_12858_: i32;
    var phi_12856_: f32;
    var phi_12875_: vec2<f32>;
    var phi_12873_: f32;
    var phi_12872_: f32;
    var phi_12871_: i32;
    var local_51: f32;
    var local_52: f32;
    var phi_12863_: f32;
    var phi_12860_: i32;
    var phi_12869_: f32;
    var phi_12866_: i32;
    var local_53: f32;
    var phi_12870_: f32;
    var phi_12874_: f32;
    var phi_12892_: f32;
    var phi_12958_: vec3<f32>;
    var phi_12682_: vec3<f32>;
    var phi_12138_: vec4<f32>;
    var phi_12152_: vec4<f32>;
    var phi_12153_: vec4<f32>;
    var phi_12154_: vec4<f32>;
    var phi_12319_: f32;
    var phi_12301_: f32;
    var phi_12375_: vec3<f32>;
    var phi_12374_: vec3<f32>;
    var phi_12379_: f32;
    var phi_12378_: f32;
    var phi_12507_: vec3<f32>;
    var phi_12411_: vec3<f32>;
    var phi_12410_: i32;
    var local_54: vec3<f32>;
    var phi_12414_: i32;
    var phi_12415_: i32;
    var phi_12421_: i32;
    var phi_12422_: i32;
    var phi_12465_: vec3<f32>;
    var phi_12453_: vec2<f32>;
    var phi_12429_: vec3<f32>;
    var phi_4011_: bool;
    var phi_12449_: f32;
    var phi_12448_: vec3<f32>;
    var phi_12447_: i32;
    var local_55: vec3<f32>;
    var local_56: f32;
    var phi_12450_: vec3<f32>;
    var phi_12474_: vec3<f32>;
    var phi_12629_: vec3<f32>;
    var phi_12510_: u32;
    var phi_9812_: bool;
    var phi_9819_: bool;
    var phi_9826_: bool;
    var phi_9833_: bool;
    var phi_12546_: vec2<f32>;
    var phi_12544_: f32;
    var phi_12543_: f32;
    var phi_12542_: i32;
    var local_57: f32;
    var local_58: f32;
    var phi_12534_: f32;
    var phi_12531_: i32;
    var phi_12540_: f32;
    var phi_12537_: i32;
    var local_59: f32;
    var phi_12541_: f32;
    var phi_12545_: f32;
    var phi_9905_: bool;
    var phi_12514_: i32;
    var phi_12513_: i32;
    var phi_12511_: f32;
    var phi_12530_: vec2<f32>;
    var phi_12528_: f32;
    var phi_12527_: f32;
    var phi_12526_: i32;
    var local_60: f32;
    var local_61: f32;
    var phi_12518_: f32;
    var phi_12515_: i32;
    var phi_12524_: f32;
    var phi_12521_: i32;
    var local_62: f32;
    var phi_12525_: f32;
    var phi_12529_: f32;
    var phi_12547_: f32;
    var phi_12627_: vec3<f32>;
    var phi_12684_: vec3<f32>;
    var phi_12681_: vec3<f32>;
    var phi_12727_: f32;
    var phi_12730_: f32;
    var phi_12731_: vec3<f32>;
    var phi_12855_: vec2<f32>;
    var local_63: vec2<f32>;
    var local_64: f32;
    var local_65: f32;
    var local_66: f32;
    var local_67: f32;
    var local_68: vec3<f32>;
    var local_69: f32;
    var local_70: f32;
    var local_71: vec3<f32>;
    var local_72: vec3<f32>;
    var local_73: f32;
    var local_74: f32;
    var local_75: vec3<f32>;

    let _e259 = global_9.member_2;
    let _e261 = global_24;
    let _e265 = global_9.member_2[2u];
    let _e268 = global_9.member_3;
    let _e273 = global_9.member_3[2u];
    let _e275 = vec2<f32>((dot(_e259.xy, _e261) + _e265), (dot(_e268.xy, _e261) + _e273));
    let _e278 = global_9.member_7[0u];
    let _e279 = (_e278 > 0f);
    if _e279 {
        let _e282 = global_9.member_7[1u];
        let _e283 = global_13;
        let _e284 = global_14;
        let _e285 = global_15;
        let _e288 = global_10;
        let _e291 = normalize((transpose(mat3x3<f32>(_e283, _e284, _e285)) * normalize(_e288)));
        let _e294 = max((abs(_e291) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e295 = (_e294 * _e294);
        let _e303 = (_e295 / vec3(max(((_e295.x + _e295.y) + _e295.z), 0.00000001f)));
        let _e304 = global_12;
        let _e305 = (_e304 * _e278);
        let _e306 = dpdx(_e304);
        let _e307 = (_e306 * _e278);
        let _e308 = dpdy(_e304);
        let _e309 = (_e308 * _e278);
        let _e311 = global_9.member_7;
        let _e312 = _e311.zw;
        let _e315 = ((_e282 > 0.5f) && (_e282 < 1.5f));
        if _e315 {
            phi_11240_ = _e305.yz;
        } else {
            phi_11240_ = vec2<f32>(_e305.z, -(_e305.y));
        }
        let _e322 = phi_11240_;
        let _e323 = (_e322 + _e312);
        let _e324 = (_e282 > 1.5f);
        if _e324 {
            phi_11241_ = _e305.zx;
        } else {
            phi_11241_ = _e305.xz;
        }
        let _e328 = phi_11241_;
        let _e329 = (_e328 + _e312);
        if _e315 {
            phi_11242_ = _e305.yx;
        } else {
            phi_11242_ = vec2<f32>(_e305.x, -(_e305.y));
        }
        let _e336 = phi_11242_;
        let _e337 = (_e336 + _e312);
        if _e315 {
            phi_11243_ = _e307.yz;
        } else {
            phi_11243_ = vec2<f32>(_e307.z, -(_e307.y));
        }
        let _e344 = phi_11243_;
        if _e315 {
            phi_11244_ = _e309.yz;
        } else {
            phi_11244_ = vec2<f32>(_e309.z, -(_e309.y));
        }
        let _e351 = phi_11244_;
        let _e356 = vec4<f32>(_e344.x, _e344.y, _e351.x, _e351.y);
        if _e324 {
            phi_11245_ = _e307.zx;
        } else {
            phi_11245_ = _e307.xz;
        }
        let _e360 = phi_11245_;
        if _e324 {
            phi_11246_ = _e309.zx;
        } else {
            phi_11246_ = _e309.xz;
        }
        let _e364 = phi_11246_;
        let _e369 = vec4<f32>(_e360.x, _e360.y, _e364.x, _e364.y);
        if _e315 {
            phi_11247_ = _e307.yx;
        } else {
            phi_11247_ = vec2<f32>(_e307.x, -(_e307.y));
        }
        let _e376 = phi_11247_;
        if _e315 {
            phi_11248_ = _e309.yx;
        } else {
            phi_11248_ = vec2<f32>(_e309.x, -(_e309.y));
        }
        let _e383 = phi_11248_;
        let _e388 = vec4<f32>(_e376.x, _e376.y, _e383.x, _e383.y);
        phi_11249_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e303.x > 0f) {
            let _e393 = textureSampleGrad(global_25, global_6, _e323, _e356.xy, _e356.zw);
            phi_11249_ = (_e393 * _e303.x);
        }
        let _e396 = phi_11249_;
        phi_11250_ = _e396;
        if (_e303.y > 0f) {
            let _e401 = textureSampleGrad(global_25, global_6, _e329, _e369.xy, _e369.zw);
            phi_11250_ = (_e396 + (_e401 * _e303.y));
        }
        let _e405 = phi_11250_;
        phi_11251_ = _e405;
        if (_e303.z > 0f) {
            let _e410 = textureSampleGrad(global_25, global_6, _e337, _e388.xy, _e388.zw);
            phi_11251_ = (_e405 + (_e410 * _e303.z));
        }
        let _e414 = phi_11251_;
        phi_11422_ = _e388;
        phi_11400_ = _e337;
        phi_11373_ = _e369;
        phi_11353_ = _e329;
        phi_11328_ = _e356;
        phi_11309_ = _e323;
        phi_11290_ = _e303;
        phi_11270_ = _e291;
        phi_11252_ = _e414;
    } else {
        let _e415 = textureSample(global_25, global_6, _e275);
        phi_11422_ = vec4<f32>();
        phi_11400_ = vec2<f32>();
        phi_11373_ = vec4<f32>();
        phi_11353_ = vec2<f32>();
        phi_11328_ = vec4<f32>();
        phi_11309_ = vec2<f32>();
        phi_11290_ = vec3<f32>();
        phi_11270_ = vec3<f32>();
        phi_11252_ = _e415;
    }
    let _e417 = phi_11422_;
    let _e419 = phi_11400_;
    let _e421 = phi_11373_;
    let _e423 = phi_11353_;
    let _e425 = phi_11328_;
    let _e427 = phi_11309_;
    let _e429 = phi_11290_;
    let _e431 = phi_11270_;
    let _e433 = phi_11252_;
    let _e434 = global_26;
    let _e435 = _e434.xyz;
    let _e437 = global_9.member;
    let _e440 = _e433.xyz;
    let _e444 = global_9.member[3u];
    let _e449 = global_9.member_6[0u];
    if ((_e444 * _e433.w) < _e449) {
        discard;
    }
    let _e452 = global_26[3u];
    let _e453 = global_27;
    let _e455 = (((_e435 * _e437.xyz) * _e440) * _e453.xyz);
    let _e457 = global_27[3u];
    let _e461 = global_9.member_1[0u];
    phi_11255_ = _e455;
    if (_e461 > 0.5f) {
        let _e463 = global_18;
        let _e466 = floor((_e463.xz * vec2<f32>(0.5f, 0.5f)));
        let _e470 = abs((_e466.x + _e466.y));
        phi_11255_ = (_e455 * select(0.75f, 1f, ((_e470 - (floor((_e470 / 2f)) * 2f)) < 0.5f)));
    }
    let _e479 = phi_11255_;
    let _e482 = global_9.member_3[3u];
    phi_12244_ = vec2<f32>(0f, 0f);
    phi_12171_ = 0f;
    phi_11591_ = _e479;
    if (_e482 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e487 = global_9.member_2[3u];
                let _e489 = vec4<f32>(_e487, _e482, 0f, 0f).xyy;
                let _e491 = floor((_e489 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e493 = (_e489 - (_e491 * 65536f));
                let _e495 = floor((_e493 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e497 = (_e493 - (_e495 * 256f));
                let _e509 = (_e491.y - 128f);
                let _e516 = (floor((_e509 * 0.03125f)) * 0.33333334f);
                let _e520 = global_10;
                let _e521 = normalize(_e520);
                let _e522 = global_11;
                let _e523 = _e522.xyz;
                let _e524 = dot(_e521, _e523);
                let _e530 = ((_e524 / max(length((_e523 - (_e521 * _e524))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e497.x, _e495.x, _e491.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_63 = (vec2<f32>(_e497.y, _e495.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e530) < -2f) {
                    phi_11253_ = 0f;
                    break;
                }
                let _e533 = global_12;
                let _e534 = (_e533 * (4f * exp2(((_e509 - (floor((_e509 / 32f)) * 32f)) * 0.33333334f))));
                let _e535 = floor(_e534);
                let _e536 = (_e534 - _e535);
                let _e540 = ((_e536 * _e536) * (vec3<f32>(3f, 3f, 3f) - (_e536 * 2f)));
                let _e542 = bitcast<vec3<u32>>(vec3<i32>(_e535));
                let _e551 = ((((_e542.x * 1597334677u) ^ (_e542.y * 3812015801u)) ^ (_e542.z * 2798796415u)) * 1597334677u);
                let _e560 = bitcast<vec3<u32>>(vec3<i32>((_e535 + vec3<f32>(1f, 0f, 0f))));
                let _e569 = ((((_e560.x * 1597334677u) ^ (_e560.y * 3812015801u)) ^ (_e560.z * 2798796415u)) * 1597334677u);
                let _e580 = bitcast<vec3<u32>>(vec3<i32>((_e535 + vec3<f32>(0f, 1f, 0f))));
                let _e589 = ((((_e580.x * 1597334677u) ^ (_e580.y * 3812015801u)) ^ (_e580.z * 2798796415u)) * 1597334677u);
                let _e598 = bitcast<vec3<u32>>(vec3<i32>((_e535 + vec3<f32>(1f, 1f, 0f))));
                let _e607 = ((((_e598.x * 1597334677u) ^ (_e598.y * 3812015801u)) ^ (_e598.z * 2798796415u)) * 1597334677u);
                let _e619 = bitcast<vec3<u32>>(vec3<i32>((_e535 + vec3<f32>(0f, 0f, 1f))));
                let _e628 = ((((_e619.x * 1597334677u) ^ (_e619.y * 3812015801u)) ^ (_e619.z * 2798796415u)) * 1597334677u);
                let _e637 = bitcast<vec3<u32>>(vec3<i32>((_e535 + vec3<f32>(1f, 0f, 1f))));
                let _e646 = ((((_e637.x * 1597334677u) ^ (_e637.y * 3812015801u)) ^ (_e637.z * 2798796415u)) * 1597334677u);
                let _e656 = bitcast<vec3<u32>>(vec3<i32>((_e535 + vec3<f32>(0f, 1f, 1f))));
                let _e665 = ((((_e656.x * 1597334677u) ^ (_e656.y * 3812015801u)) ^ (_e656.z * 2798796415u)) * 1597334677u);
                let _e674 = bitcast<vec3<u32>>(vec3<i32>((_e535 + vec3<f32>(1f, 1f, 1f))));
                let _e683 = ((((_e674.x * 1597334677u) ^ (_e674.y * 3812015801u)) ^ (_e674.z * 2798796415u)) * 1597334677u);
                let _e696 = ((_e534 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e697 = floor(_e696);
                let _e698 = (_e696 - _e697);
                let _e702 = ((_e698 * _e698) * (vec3<f32>(3f, 3f, 3f) - (_e698 * 2f)));
                let _e704 = bitcast<vec3<u32>>(vec3<i32>(_e697));
                let _e713 = ((((_e704.x * 1597334677u) ^ (_e704.y * 3812015801u)) ^ (_e704.z * 2798796415u)) * 1597334677u);
                let _e722 = bitcast<vec3<u32>>(vec3<i32>((_e697 + vec3<f32>(1f, 0f, 0f))));
                let _e731 = ((((_e722.x * 1597334677u) ^ (_e722.y * 3812015801u)) ^ (_e722.z * 2798796415u)) * 1597334677u);
                let _e742 = bitcast<vec3<u32>>(vec3<i32>((_e697 + vec3<f32>(0f, 1f, 0f))));
                let _e751 = ((((_e742.x * 1597334677u) ^ (_e742.y * 3812015801u)) ^ (_e742.z * 2798796415u)) * 1597334677u);
                let _e760 = bitcast<vec3<u32>>(vec3<i32>((_e697 + vec3<f32>(1f, 1f, 0f))));
                let _e769 = ((((_e760.x * 1597334677u) ^ (_e760.y * 3812015801u)) ^ (_e760.z * 2798796415u)) * 1597334677u);
                let _e781 = bitcast<vec3<u32>>(vec3<i32>((_e697 + vec3<f32>(0f, 0f, 1f))));
                let _e790 = ((((_e781.x * 1597334677u) ^ (_e781.y * 3812015801u)) ^ (_e781.z * 2798796415u)) * 1597334677u);
                let _e799 = bitcast<vec3<u32>>(vec3<i32>((_e697 + vec3<f32>(1f, 0f, 1f))));
                let _e808 = ((((_e799.x * 1597334677u) ^ (_e799.y * 3812015801u)) ^ (_e799.z * 2798796415u)) * 1597334677u);
                let _e818 = bitcast<vec3<u32>>(vec3<i32>((_e697 + vec3<f32>(0f, 1f, 1f))));
                let _e827 = ((((_e818.x * 1597334677u) ^ (_e818.y * 3812015801u)) ^ (_e818.z * 2798796415u)) * 1597334677u);
                let _e836 = bitcast<vec3<u32>>(vec3<i32>((_e697 + vec3<f32>(1f, 1f, 1f))));
                let _e845 = ((((_e836.x * 1597334677u) ^ (_e836.y * 3812015801u)) ^ (_e836.z * 2798796415u)) * 1597334677u);
                let _e858 = mix(0.45f, 0.05f, _e516);
                phi_11253_ = smoothstep(-(_e858), _e858, ((_e530 + -24.45f) + ((((mix(mix(mix((f32(((_e551 ^ (_e551 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e569 ^ (_e569 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e540.x), mix((f32(((_e589 ^ (_e589 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e607 ^ (_e607 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e540.x), _e540.y), mix(mix((f32(((_e628 ^ (_e628 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e646 ^ (_e646 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e540.x), mix((f32(((_e665 ^ (_e665 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e683 ^ (_e683 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e540.x), _e540.y), _e540.z) * 0.65f) + (mix(mix(mix((f32(((_e713 ^ (_e713 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e731 ^ (_e731 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e702.x), mix((f32(((_e751 ^ (_e751 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e769 ^ (_e769 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e702.x), _e702.y), mix(mix((f32(((_e790 ^ (_e790 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e808 ^ (_e808 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e702.x), mix((f32(((_e827 ^ (_e827 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e845 ^ (_e845 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e702.x), _e702.y), _e702.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e516))));
                break;
            }
        }
        let _e867 = phi_11253_;
        let _e869 = local_22;
        let _e4243 = local_63;
        phi_12244_ = _e4243;
        phi_12171_ = _e867;
        phi_11591_ = mix(_e479, ((_e435 * _e869) * mix(vec3<f32>(1f, 1f, 1f), (_e440 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e867));
    }
    let _e877 = phi_12244_;
    let _e879 = phi_12171_;
    let _e881 = phi_11591_;
    let _e882 = global_10;
    let _e883 = normalize(_e882);
    let _e886 = global_9.member_6[3u];
    let _e887 = (_e886 < -0.5f);
    phi_12055_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_11267_ = _e431;
    phi_11259_ = _e883;
    if _e887 {
        let _e888 = textureSample(global_23, global_6, _e261);
        let _e889 = global_11;
        let _e890 = _e889.xyz;
        let _e893 = (_e890 - (_e883 * dot(_e883, _e890)));
        phi_11258_ = _e883;
        if (dot(_e893, _e893) > 0.000000000001f) {
            let _e896 = normalize(_e893);
            let _e899 = global_11[3u];
            phi_11258_ = normalize((((_e896 * ((_e888.x * 2f) - 1f)) + ((cross(_e883, _e896) * select(1f, -1f, (_e899 < 0f))) * ((_e888.y * 2f) - 1f))) + (_e883 * ((_e888.z * 2f) - 1f))));
        }
        let _e919 = phi_11258_;
        phi_11285_ = _e431;
        if _e279 {
            let _e920 = global_13;
            let _e921 = global_14;
            let _e922 = global_15;
            phi_11285_ = normalize((transpose(mat3x3<f32>(_e920, _e921, _e922)) * _e919));
        }
        let _e928 = phi_11285_;
        phi_12055_ = _e888;
        phi_11267_ = _e928;
        phi_11259_ = _e919;
    }
    let _e930 = phi_12055_;
    let _e932 = phi_11267_;
    let _e934 = phi_11259_;
    let _e937 = global_9.member_6[1u];
    let _e938 = (_e937 > 0.5f);
    if (_e938 && _e279) {
        let _e942 = global_9.member_7[1u];
        let _e945 = ((_e942 > 0.5f) && (_e942 < 1.5f));
        let _e947 = sign((_e932 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_11391_ = vec3<f32>(0f, 0f, 0f);
        if (_e429.x > 0f) {
            let _e950 = vec3(_e945);
            let _e951 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e950);
            let _e952 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e950);
            let _e954 = vec3<f32>(_e947.x, 0f, 0f);
            let _e957 = textureSampleGrad(global_16, global_6, _e427, _e425.xy, _e425.zw);
            let _e960 = global_9.member_6[2u];
            if (_e960 > 0.5f) {
                if (_e960 > 1.5f) {
                    phi_11340_ = _e957.xw;
                } else {
                    phi_11340_ = _e957.xy;
                }
                let _e966 = phi_11340_;
                let _e968 = ((_e966 * 2f) - vec2<f32>(1f, 1f));
                phi_11341_ = vec3<f32>(_e968.x, _e968.y, sqrt(clamp((1f - dot(_e968, _e968)), 0f, 1f)));
            } else {
                phi_11341_ = ((_e957.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e980 = phi_11341_;
            let _e983 = global_9.member_4[2u];
            let _e985 = (_e980.xy * _e983);
            let _e990 = vec3<f32>(_e985.x, _e980.y, _e980.z);
            let _e1000 = (vec3<f32>(dot(_e932, _e951), dot(_e932, _e952), dot(_e932, _e954)) + vec3<f32>(0f, 0f, 1f));
            let _e1001 = (vec3<f32>(_e990.x, _e985.y, _e990.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1007 = (((_e1000 * dot(_e1000, _e1001)) / vec3(_e1000.z)) - _e1001);
            phi_11391_ = ((((_e951 * _e1007.x) + (_e952 * _e1007.y)) + (_e954 * _e1007.z)) * _e429.x);
        }
        let _e1018 = phi_11391_;
        phi_11440_ = _e1018;
        if (_e429.y > 0f) {
            let _e1022 = vec3((_e942 > 1.5f));
            let _e1023 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1022);
            let _e1024 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1022);
            let _e1026 = vec3<f32>(0f, _e947.y, 0f);
            let _e1029 = textureSampleGrad(global_16, global_6, _e423, _e421.xy, _e421.zw);
            let _e1032 = global_9.member_6[2u];
            if (_e1032 > 0.5f) {
                if (_e1032 > 1.5f) {
                    phi_11384_ = _e1029.xw;
                } else {
                    phi_11384_ = _e1029.xy;
                }
                let _e1038 = phi_11384_;
                let _e1040 = ((_e1038 * 2f) - vec2<f32>(1f, 1f));
                phi_11385_ = vec3<f32>(_e1040.x, _e1040.y, sqrt(clamp((1f - dot(_e1040, _e1040)), 0f, 1f)));
            } else {
                phi_11385_ = ((_e1029.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1052 = phi_11385_;
            let _e1055 = global_9.member_4[2u];
            let _e1057 = (_e1052.xy * _e1055);
            let _e1062 = vec3<f32>(_e1057.x, _e1052.y, _e1052.z);
            let _e1072 = (vec3<f32>(dot(_e932, _e1023), dot(_e932, _e1024), dot(_e932, _e1026)) + vec3<f32>(0f, 0f, 1f));
            let _e1073 = (vec3<f32>(_e1062.x, _e1057.y, _e1062.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1079 = (((_e1072 * dot(_e1072, _e1073)) / vec3(_e1072.z)) - _e1073);
            phi_11440_ = (_e1018 + ((((_e1023 * _e1079.x) + (_e1024 * _e1079.y)) + (_e1026 * _e1079.z)) * _e429.y));
        }
        let _e1091 = phi_11440_;
        phi_11441_ = _e1091;
        if (_e429.z > 0f) {
            let _e1094 = vec3(_e945);
            let _e1095 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1094);
            let _e1096 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1094);
            let _e1098 = vec3<f32>(0f, 0f, _e947.z);
            let _e1101 = textureSampleGrad(global_16, global_6, _e419, _e417.xy, _e417.zw);
            let _e1104 = global_9.member_6[2u];
            if (_e1104 > 0.5f) {
                if (_e1104 > 1.5f) {
                    phi_11433_ = _e1101.xw;
                } else {
                    phi_11433_ = _e1101.xy;
                }
                let _e1110 = phi_11433_;
                let _e1112 = ((_e1110 * 2f) - vec2<f32>(1f, 1f));
                phi_11434_ = vec3<f32>(_e1112.x, _e1112.y, sqrt(clamp((1f - dot(_e1112, _e1112)), 0f, 1f)));
            } else {
                phi_11434_ = ((_e1101.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1124 = phi_11434_;
            let _e1127 = global_9.member_4[2u];
            let _e1129 = (_e1124.xy * _e1127);
            let _e1134 = vec3<f32>(_e1129.x, _e1124.y, _e1124.z);
            let _e1144 = (vec3<f32>(dot(_e932, _e1095), dot(_e932, _e1096), dot(_e932, _e1098)) + vec3<f32>(0f, 0f, 1f));
            let _e1145 = (vec3<f32>(_e1134.x, _e1129.y, _e1134.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1151 = (((_e1144 * dot(_e1144, _e1145)) / vec3(_e1144.z)) - _e1145);
            phi_11441_ = (_e1091 + ((((_e1095 * _e1151.x) + (_e1096 * _e1151.y)) + (_e1098 * _e1151.z)) * _e429.z));
        }
        let _e1163 = phi_11441_;
        let _e1164 = global_13;
        let _e1165 = global_14;
        let _e1166 = global_15;
        let _e1169 = cross(_e1164, _e1165);
        phi_11445_ = normalize(((mat3x3<f32>(cross(_e1165, _e1166), cross(_e1166, _e1164), _e1169) * _e1163) * select(1f, -1f, (dot(_e1169, _e1166) < 0f))));
    } else {
        phi_11446_ = _e934;
        if _e938 {
            let _e1177 = global_11;
            let _e1178 = _e1177.xyz;
            let _e1181 = (_e1178 - (_e934 * dot(_e934, _e1178)));
            phi_11447_ = _e934;
            if (dot(_e1181, _e1181) > 0.000000000001f) {
                let _e1184 = normalize(_e1181);
                let _e1187 = global_11[3u];
                let _e1191 = textureSample(global_16, global_6, _e275);
                let _e1194 = global_9.member_6[2u];
                if (_e1194 > 0.5f) {
                    if (_e1194 > 1.5f) {
                        phi_11261_ = _e1191.xw;
                    } else {
                        phi_11261_ = _e1191.xy;
                    }
                    let _e1200 = phi_11261_;
                    let _e1202 = ((_e1200 * 2f) - vec2<f32>(1f, 1f));
                    phi_11262_ = vec3<f32>(_e1202.x, _e1202.y, sqrt(clamp((1f - dot(_e1202, _e1202)), 0f, 1f)));
                } else {
                    phi_11262_ = ((_e1191.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1214 = phi_11262_;
                let _e1217 = global_9.member_4[2u];
                let _e1219 = (_e1214.xy * _e1217);
                phi_11447_ = normalize((((_e1184 * _e1219.x) + ((cross(_e934, _e1184) * select(1f, -1f, (_e1187 < 0f))) * _e1219.y)) + (_e934 * _e1214.z)));
            }
            let _e1230 = phi_11447_;
            phi_11446_ = _e1230;
        }
        let _e1232 = phi_11446_;
        phi_11445_ = _e1232;
    }
    let _e1234 = phi_11445_;
    let _e1237 = global_9.member_5[3u];
    let _e1238 = (_e1237 > 0.5f);
    if _e1238 {
        let _e1241 = global_9.member_1[2u];
        phi_11442_ = clamp(_e1241, 0f, 1f);
    } else {
        phi_11442_ = 0f;
    }
    let _e1244 = phi_11442_;
    phi_3478_ = _e1238;
    if _e1238 {
        let _e1245 = global_28;
        phi_3478_ = !(_e1245);
    }
    let _e1248 = phi_3478_;
    phi_12329_ = _e1234;
    if (_e1248 && (_e1244 <= 0f)) {
        phi_12329_ = -(_e1234);
    }
    let _e1253 = phi_12329_;
    let _e1255 = global.member_4;
    let _e1257 = normalize(_e1255.xyz);
    let _e1259 = global.member_6;
    let _e1260 = _e1259.xyz;
    let _e1261 = global_18;
    let _e1262 = (_e1260 - _e1261);
    let _e1263 = normalize(_e1262);
    let _e1265 = normalize((_e1257 + _e1263));
    let _e1266 = global_28;
    let _e1268 = (_e883 * select(-1f, 1f, _e1266));
    let _e1270 = global_29[0u];
    let _e1271 = (_e1270 > 0.5f);
    let _e1274 = global.member_5[3u];
    phi_12390_ = 1f;
    phi_12310_ = _e881;
    if ((_e1274 > 0.5f) && _e1271) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1280 = global.member_21[0u];
                let _e1281 = i32(_e1280);
                let _e1283 = global.member_20;
                let _e1288 = global.member_20[3u];
                let _e1289 = (dot(_e1283.xyz, _e1261) + _e1288);
                phi_11448_ = 0i;
                local_42 = _e1289;
                local_43 = _e1289;
                loop {
                    let _e1291 = phi_11448_;
                    local_23 = _e1291;
                    local_24 = _e1291;
                    local_25 = _e1291;
                    local_26 = _e1291;
                    local_27 = _e1291;
                    local_28 = _e1291;
                    local_29 = _e1291;
                    local_34 = _e1291;
                    local_35 = _e1291;
                    local_36 = _e1291;
                    let _e1293 = (_e1291 < (_e1281 - 1i));
                    phi_5989_ = _e1293;
                    if _e1293 {
                        let _e1296 = global.member_16[_e1291];
                        phi_5989_ = (_e1289 > _e1296);
                    }
                    let _e1299 = phi_5989_;
                    if _e1299 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_11448_ = (_e1291 + 1i);
                    }
                }
                let _e1303 = local_23;
                let _e1305 = global.member_16[_e1303];
                if (_e1289 > _e1305) {
                    phi_11526_ = vec3<f32>(1f, 1f, 1f);
                    phi_11525_ = 1f;
                    break;
                }
                let _e1307 = dot(_e1268, _e1257);
                let _e1311 = sqrt(max((1f - (_e1307 * _e1307)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1315 = global.member_25[2u];
                        let _e1316 = (_e1315 <= 0f);
                        local_30 = _e1315;
                        local_37 = _e1316;
                        local_38 = _e1315;
                        if _e1316 {
                            let _e1319 = global.member_22[2u];
                            phi_11450_ = _e1319;
                            break;
                        }
                        let _e1322 = global.member_14[0i];
                        let _e1325 = local_24;
                        let _e1327 = global.member_14[_e1325];
                        let _e1347 = global.member_25[3u];
                        phi_11450_ = max((_e1347 * (length(vec3<f32>(_e1327[0].x, _e1327[1].x, _e1327[2].x)) / length(vec3<f32>(_e1322[0].x, _e1322[1].x, _e1322[2].x)))), min(_e1347, 1f));
                        break;
                    }
                }
                let _e1352 = phi_11450_;
                let _e1355 = local_25;
                let _e1357 = global.member_18[_e1355];
                let _e1362 = (_e1261 + (_e1268 * (_e1357 * (1f + (_e1352 * _e1311)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1366 = local_26;
                        let _e1368 = global.member_14[_e1366];
                        let _e1373 = (_e1368 * vec4<f32>(_e1362.x, _e1362.y, _e1362.z, 1f));
                        let _e1375 = (_e1373.x < 0f);
                        phi_6179_ = _e1375;
                        if !(_e1375) {
                            phi_6179_ = (_e1373.x > 1f);
                        }
                        let _e1379 = phi_6179_;
                        phi_6186_ = _e1379;
                        if !(_e1379) {
                            phi_6186_ = (_e1373.y < 0f);
                        }
                        let _e1384 = phi_6186_;
                        phi_6193_ = _e1384;
                        if !(_e1384) {
                            phi_6193_ = (_e1373.y > 1f);
                        }
                        let _e1389 = phi_6193_;
                        if _e1389 {
                            phi_11468_ = 1f;
                            break;
                        }
                        let _e1391 = local_27;
                        let _e1395 = local_28;
                        let _e1401 = global.member_23;
                        let _e1402 = _e1401.xy;
                        let _e1403 = (vec2<f32>(f32((_e1391 & 1i)), f32((_e1395 >> bitcast<u32>(1i)))) * _e1402);
                        let _e1408 = local_29;
                        let _e1410 = global.member_19[_e1408];
                        let _e1411 = (min(_e1373.z, 1f) - _e1410);
                        let _e1414 = (_e1403 + (_e1373.xy * _e1402));
                        let _e1416 = global.member_22;
                        let _e1417 = _e1416.xy;
                        let _e1418 = (_e1417 * 0.5f);
                        let _e1419 = (_e1403 + _e1418);
                        let _e1421 = ((_e1403 + _e1402) - _e1418);
                        let _e1426 = vec4<f32>(_e1419.x, _e1419.y, _e1421.x, _e1421.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1429 = local_30;
                                let _e1430 = i32(_e1429);
                                if (_e1430 > 0i) {
                                    let _e1433 = global_3;
                                    let _e1437 = global.member_10[3u];
                                    let _e1445 = (fract((52.982918f * fract(dot((_e1433.xy + vec2((5.588238f * _e1437))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_11467_ = vec2<f32>(cos(_e1445), sin(_e1445));
                                    phi_11465_ = 0f;
                                    phi_11464_ = 0f;
                                    phi_11463_ = 0i;
                                    loop {
                                        let _e1452 = phi_11467_;
                                        let _e1454 = phi_11465_;
                                        let _e1456 = phi_11464_;
                                        let _e1458 = phi_11463_;
                                        local_31 = _e1456;
                                        local_32 = _e1454;
                                        if (_e1458 < _e1430) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1462 = ((f32(_e1458) + 0.5f) * (1f / f32(_e1430)));
                                            let _e1466 = (1f - (0.5f * _e1462));
                                            let _e1471 = clamp((_e1414 + ((_e1452 * sqrt(_e1462)) * (_e1417 * _e1352))), _e1426.xy, _e1426.zw);
                                            let _e1476 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1471.x, _e1471.y, _e1411).xy, _e1411);
                                            phi_11467_ = vec2<f32>(((_e1452.x * -0.7373688f) - (_e1452.y * 0.6754903f)), ((_e1452.x * 0.6754903f) + (_e1452.y * -0.7373688f)));
                                            phi_11465_ = (_e1454 + _e1466);
                                            phi_11464_ = (_e1456 + (_e1466 * _e1476));
                                            phi_11463_ = (_e1458 + 1i);
                                        }
                                    }
                                    let _e1491 = local_31;
                                    let _e1493 = local_32;
                                    phi_11466_ = (_e1491 / _e1493);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1498 = global.member_22[2u];
                                        let _e1499 = i32(_e1498);
                                        if (_e1499 <= 0i) {
                                            let _e1503 = clamp(_e1414, _e1426.xy, _e1426.zw);
                                            let _e1508 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1503.x, _e1503.y, _e1411).xy, _e1411);
                                            phi_11462_ = _e1508;
                                            break;
                                        }
                                        let _e1510 = ((_e1414 / _e1417) + vec2<f32>(0.5f, 0.5f));
                                        let _e1511 = floor(_e1510);
                                        let _e1512 = (_e1510 - _e1511);
                                        let _e1514 = (_e1499 == 1i);
                                        if _e1514 {
                                            let _e1515 = (_e1512 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1515);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1515);
                                            let _e1521 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1512) / _e1521) - vec2<f32>(1f, 1f));
                                            let _e1525 = local_18[1i];
                                            local_19[1i] = ((_e1512 / _e1525) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1529 = (_e1512 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1529);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1529);
                                            let _e1537 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1512 * 2f)) / _e1537) - vec2<f32>(2f, 2f));
                                            let _e1542 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1512) / _e1542);
                                            let _e1545 = local_18[2i];
                                            local_19[2i] = ((_e1512 / _e1545) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1550 = select(3i, 2i, _e1514);
                                        phi_11455_ = 0f;
                                        phi_11452_ = 0i;
                                        loop {
                                            let _e1552 = phi_11455_;
                                            let _e1554 = phi_11452_;
                                            local_33 = _e1552;
                                            if (_e1554 < _e1550) {
                                                phi_11461_ = _e1552;
                                                phi_11458_ = 0i;
                                                loop {
                                                    let _e1557 = phi_11461_;
                                                    let _e1559 = phi_11458_;
                                                    local_64 = _e1557;
                                                    if (_e1559 < _e1550) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1563 = local_19[_e1559][0u];
                                                        let _e1566 = local_19[_e1554][1u];
                                                        let _e1572 = clamp((_e1417 * ((_e1511 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1563, _e1566))), _e1426.xy, _e1426.zw);
                                                        let _e1575 = local_18[_e1559][0u];
                                                        let _e1578 = local_18[_e1554][1u];
                                                        let _e1584 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1572.x, _e1572.y, _e1411).xy, _e1411);
                                                        phi_11461_ = (_e1557 + ((_e1575 * _e1578) * _e1584));
                                                        phi_11458_ = (_e1559 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4290 = local_64;
                                                phi_11455_ = _e4290;
                                                phi_11452_ = (_e1554 + 1i);
                                            }
                                        }
                                        let _e1590 = local_33;
                                        phi_11462_ = (_e1590 * select(0.0069444445f, 0.0625f, _e1514));
                                        break;
                                    }
                                }
                                let _e1593 = phi_11462_;
                                phi_11466_ = _e1593;
                                break;
                            }
                        }
                        let _e1595 = phi_11466_;
                        phi_11468_ = _e1595;
                        break;
                    }
                }
                let _e1597 = phi_11468_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1599 = local_34;
                let _e1601 = local_20[_e1599];
                let _e1604 = local_35;
                let _e1606 = global.member_17[_e1604];
                phi_11523_ = _e1597;
                phi_11520_ = _e1601;
                if (_e1289 > _e1606) {
                    let _e1610 = ((_e1289 - _e1606) / (_e1305 - _e1606));
                    let _e1612 = local_36;
                    let _e1613 = (_e1612 + 1i);
                    if (_e1613 < _e1281) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1617 = local_37;
                                if _e1617 {
                                    let _e1620 = global.member_22[2u];
                                    phi_11479_ = _e1620;
                                    break;
                                }
                                let _e1623 = global.member_14[0i];
                                let _e1626 = global.member_14[_e1613];
                                let _e1646 = global.member_25[3u];
                                phi_11479_ = max((_e1646 * (length(vec3<f32>(_e1626[0].x, _e1626[1].x, _e1626[2].x)) / length(vec3<f32>(_e1623[0].x, _e1623[1].x, _e1623[2].x)))), min(_e1646, 1f));
                                break;
                            }
                        }
                        let _e1651 = phi_11479_;
                        let _e1654 = global.member_18[_e1613];
                        let _e1659 = (_e1261 + (_e1268 * (_e1654 * (1f + (_e1651 * _e1311)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1663 = global.member_14[_e1613];
                                let _e1668 = (_e1663 * vec4<f32>(_e1659.x, _e1659.y, _e1659.z, 1f));
                                let _e1670 = (_e1668.x < 0f);
                                phi_6665_ = _e1670;
                                if !(_e1670) {
                                    phi_6665_ = (_e1668.x > 1f);
                                }
                                let _e1674 = phi_6665_;
                                phi_6672_ = _e1674;
                                if !(_e1674) {
                                    phi_6672_ = (_e1668.y < 0f);
                                }
                                let _e1679 = phi_6672_;
                                phi_6679_ = _e1679;
                                if !(_e1679) {
                                    phi_6679_ = (_e1668.y > 1f);
                                }
                                let _e1684 = phi_6679_;
                                if _e1684 {
                                    phi_11498_ = 1f;
                                    break;
                                }
                                let _e1692 = global.member_23;
                                let _e1693 = _e1692.xy;
                                let _e1694 = (vec2<f32>(f32((_e1613 & 1i)), f32((_e1613 >> bitcast<u32>(1i)))) * _e1693);
                                let _e1699 = global.member_19[_e1613];
                                let _e1700 = (min(_e1668.z, 1f) - _e1699);
                                let _e1703 = (_e1694 + (_e1668.xy * _e1693));
                                let _e1705 = global.member_22;
                                let _e1706 = _e1705.xy;
                                let _e1707 = (_e1706 * 0.5f);
                                let _e1708 = (_e1694 + _e1707);
                                let _e1710 = ((_e1694 + _e1693) - _e1707);
                                let _e1715 = vec4<f32>(_e1708.x, _e1708.y, _e1710.x, _e1710.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1718 = local_38;
                                        let _e1719 = i32(_e1718);
                                        if (_e1719 > 0i) {
                                            let _e1722 = global_3;
                                            let _e1726 = global.member_10[3u];
                                            let _e1734 = (fract((52.982918f * fract(dot((_e1722.xy + vec2((5.588238f * _e1726))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11497_ = vec2<f32>(cos(_e1734), sin(_e1734));
                                            phi_11495_ = 0f;
                                            phi_11494_ = 0f;
                                            phi_11493_ = 0i;
                                            loop {
                                                let _e1741 = phi_11497_;
                                                let _e1743 = phi_11495_;
                                                let _e1745 = phi_11494_;
                                                let _e1747 = phi_11493_;
                                                local_39 = _e1745;
                                                local_40 = _e1743;
                                                if (_e1747 < _e1719) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1751 = ((f32(_e1747) + 0.5f) * (1f / f32(_e1719)));
                                                    let _e1755 = (1f - (0.5f * _e1751));
                                                    let _e1760 = clamp((_e1703 + ((_e1741 * sqrt(_e1751)) * (_e1706 * _e1651))), _e1715.xy, _e1715.zw);
                                                    let _e1765 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1760.x, _e1760.y, _e1700).xy, _e1700);
                                                    phi_11497_ = vec2<f32>(((_e1741.x * -0.7373688f) - (_e1741.y * 0.6754903f)), ((_e1741.x * 0.6754903f) + (_e1741.y * -0.7373688f)));
                                                    phi_11495_ = (_e1743 + _e1755);
                                                    phi_11494_ = (_e1745 + (_e1755 * _e1765));
                                                    phi_11493_ = (_e1747 + 1i);
                                                }
                                            }
                                            let _e1780 = local_39;
                                            let _e1782 = local_40;
                                            phi_11496_ = (_e1780 / _e1782);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1787 = global.member_22[2u];
                                                let _e1788 = i32(_e1787);
                                                if (_e1788 <= 0i) {
                                                    let _e1792 = clamp(_e1703, _e1715.xy, _e1715.zw);
                                                    let _e1797 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1792.x, _e1792.y, _e1700).xy, _e1700);
                                                    phi_11492_ = _e1797;
                                                    break;
                                                }
                                                let _e1799 = ((_e1703 / _e1706) + vec2<f32>(0.5f, 0.5f));
                                                let _e1800 = floor(_e1799);
                                                let _e1801 = (_e1799 - _e1800);
                                                let _e1803 = (_e1788 == 1i);
                                                if _e1803 {
                                                    let _e1804 = (_e1801 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1804);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1804);
                                                    let _e1810 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1801) / _e1810) - vec2<f32>(1f, 1f));
                                                    let _e1814 = local_16[1i];
                                                    local_17[1i] = ((_e1801 / _e1814) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1818 = (_e1801 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1818);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1818);
                                                    let _e1826 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1801 * 2f)) / _e1826) - vec2<f32>(2f, 2f));
                                                    let _e1831 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1801) / _e1831);
                                                    let _e1834 = local_16[2i];
                                                    local_17[2i] = ((_e1801 / _e1834) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1839 = select(3i, 2i, _e1803);
                                                phi_11485_ = 0f;
                                                phi_11482_ = 0i;
                                                loop {
                                                    let _e1841 = phi_11485_;
                                                    let _e1843 = phi_11482_;
                                                    local_41 = _e1841;
                                                    if (_e1843 < _e1839) {
                                                        phi_11491_ = _e1841;
                                                        phi_11488_ = 0i;
                                                        loop {
                                                            let _e1846 = phi_11491_;
                                                            let _e1848 = phi_11488_;
                                                            local_65 = _e1846;
                                                            if (_e1848 < _e1839) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1852 = local_17[_e1848][0u];
                                                                let _e1855 = local_17[_e1843][1u];
                                                                let _e1861 = clamp((_e1706 * ((_e1800 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1852, _e1855))), _e1715.xy, _e1715.zw);
                                                                let _e1864 = local_16[_e1848][0u];
                                                                let _e1867 = local_16[_e1843][1u];
                                                                let _e1873 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1861.x, _e1861.y, _e1700).xy, _e1700);
                                                                phi_11491_ = (_e1846 + ((_e1864 * _e1867) * _e1873));
                                                                phi_11488_ = (_e1848 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4315 = local_65;
                                                        phi_11485_ = _e4315;
                                                        phi_11482_ = (_e1843 + 1i);
                                                    }
                                                }
                                                let _e1879 = local_41;
                                                phi_11492_ = (_e1879 * select(0.0069444445f, 0.0625f, _e1803));
                                                break;
                                            }
                                        }
                                        let _e1882 = phi_11492_;
                                        phi_11496_ = _e1882;
                                        break;
                                    }
                                }
                                let _e1884 = phi_11496_;
                                phi_11498_ = _e1884;
                                break;
                            }
                        }
                        let _e1886 = phi_11498_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1889 = local_21[_e1613];
                        phi_11524_ = mix(_e1597, _e1886, _e1610);
                        phi_11521_ = mix(_e1601, _e1889, vec3(_e1610));
                    } else {
                        phi_11524_ = mix(_e1597, 1f, _e1610);
                        phi_11521_ = _e1601;
                    }
                    let _e1894 = phi_11524_;
                    let _e1896 = phi_11521_;
                    phi_11523_ = _e1894;
                    phi_11520_ = _e1896;
                }
                let _e1898 = phi_11523_;
                let _e1900 = phi_11520_;
                let _e1903 = global.member_22[3u];
                phi_11526_ = select(vec3<f32>(1f, 1f, 1f), _e1900, vec3((_e1903 > 0.5f)));
                phi_11525_ = _e1898;
                break;
            }
        }
        let _e1908 = phi_11526_;
        let _e1910 = phi_11525_;
        phi_12391_ = _e1910;
        if (_e1910 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1914 = smoothstep(0f, 0.1f, dot(_e1268, _e1257));
                    let _e1917 = global.member_21[1u];
                    if ((_e1917 < 0.5f) || (_e1914 <= 0f)) {
                        phi_11571_ = 1f;
                        break;
                    }
                    let _e1923 = global.member_24[3u];
                    let _e1924 = i32(_e1923);
                    let _e1925 = global_3;
                    let _e1927 = vec2<i32>(_e1925.xy);
                    let _e1937 = i32(_e1917);
                    let _e1939 = local_42;
                    phi_11556_ = 0f;
                    phi_11555_ = 0f;
                    phi_11554_ = -1i;
                    loop {
                        let _e1943 = phi_11556_;
                        let _e1945 = phi_11555_;
                        let _e1947 = phi_11554_;
                        local_44 = _e1945;
                        local_45 = _e1945;
                        local_46 = _e1943;
                        if (_e1947 <= 1i) {
                            phi_11566_ = _e1945;
                            phi_11562_ = _e1943;
                            phi_11557_ = -1i;
                            loop {
                                let _e1950 = phi_11566_;
                                let _e1952 = phi_11562_;
                                let _e1954 = phi_11557_;
                                local_66 = _e1952;
                                local_67 = _e1950;
                                if (_e1954 <= 1i) {
                                    let _e1957 = ((_e1927 >> bitcast<vec2<u32>>(vec2(_e1924))) + vec2<i32>(_e1954, _e1947));
                                    let _e1959 = (_e1957.x < 0i);
                                    phi_7162_ = _e1959;
                                    if !(_e1959) {
                                        phi_7162_ = (_e1957.y < 0i);
                                    }
                                    let _e1964 = phi_7162_;
                                    phi_7170_ = _e1964;
                                    if !(_e1964) {
                                        phi_7170_ = (_e1957.x >= _e1937);
                                    }
                                    let _e1968 = phi_7170_;
                                    if _e1968 {
                                        phi_13008_ = _e1950;
                                        phi_13007_ = _e1952;
                                        continue;
                                    }
                                    let _e1973 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1927) / vec2(f32((1i << bitcast<u32>(_e1924))))) - vec2<f32>(_e1957)))), vec2<f32>(0f, 0f));
                                    let _e1976 = (_e1973.x * _e1973.y);
                                    let _e1982 = global_4.member[((_e1957.y * _e1937) + _e1957.x)];
                                    let _e1983 = (_e1976 <= 0f);
                                    phi_7207_ = _e1983;
                                    if !(_e1983) {
                                        let _e1988 = local_43;
                                        phi_7207_ = (abs((bitcast<f32>((_e1982 & 4294967040u)) - _e1988)) > ((0.01f * _e1939) + 0.002f));
                                    }
                                    let _e1993 = phi_7207_;
                                    if _e1993 {
                                        phi_13008_ = _e1950;
                                        phi_13007_ = _e1952;
                                        continue;
                                    }
                                    phi_13008_ = (_e1950 + _e1976);
                                    phi_13007_ = (_e1952 + (_e1976 * f32((_e1982 & 255u))));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2000 = phi_13008_;
                                    let _e2002 = phi_13007_;
                                    phi_11566_ = _e2000;
                                    phi_11562_ = _e2002;
                                    phi_11557_ = (_e1954 + 1i);
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4332 = local_66;
                            phi_11556_ = _e4332;
                            let _e4335 = local_67;
                            phi_11555_ = _e4335;
                            phi_11554_ = (_e1947 + 1i);
                        }
                    }
                    let _e2006 = local_44;
                    if (_e2006 <= 0f) {
                        phi_11571_ = 1f;
                        break;
                    }
                    let _e2009 = local_45;
                    let _e2012 = local_46;
                    phi_11571_ = mix(1f, (_e2012 / (255f * _e2009)), _e1914);
                    break;
                }
            }
            let _e2016 = phi_11571_;
            phi_12391_ = (_e1910 * _e2016);
        }
        let _e2019 = phi_12391_;
        phi_12390_ = _e2019;
        phi_12310_ = (_e881 * _e1908);
    }
    let _e2022 = phi_12390_;
    let _e2024 = phi_12310_;
    let _e2026 = global.member_5;
    let _e2030 = global.member_4[3u];
    let _e2031 = (_e2026.xyz * _e2030);
    let _e2032 = (_e886 > 0.5f);
    if _e2032 {
        phi_12002_ = 1f;
    } else {
        let _e2035 = global_9.member_4[3u];
        if _e279 {
            phi_11897_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e429.x > 0f) {
                let _e2040 = textureSampleGrad(global_23, global_6, _e427, _e425.xy, _e425.zw);
                phi_11897_ = (_e2040 * _e429.x);
            }
            let _e2043 = phi_11897_;
            phi_11999_ = _e2043;
            if (_e429.y > 0f) {
                let _e2048 = textureSampleGrad(global_23, global_6, _e423, _e421.xy, _e421.zw);
                phi_11999_ = (_e2043 + (_e2048 * _e429.y));
            }
            let _e2052 = phi_11999_;
            phi_12000_ = _e2052;
            if (_e429.z > 0f) {
                let _e2057 = textureSampleGrad(global_23, global_6, _e419, _e417.xy, _e417.zw);
                phi_12000_ = (_e2052 + (_e2057 * _e429.z));
            }
            let _e2061 = phi_12000_;
            phi_12001_ = _e2061;
        } else {
            let _e2062 = textureSample(global_23, global_6, _e275);
            phi_12001_ = _e2062;
        }
        let _e2064 = phi_12001_;
        phi_12002_ = (1f + (_e2035 * (_e2064.x - 1f)));
    }
    let _e2070 = phi_12002_;
    phi_12108_ = _e2070;
    if _e887 {
        let _e2073 = global_9.member_4[3u];
        if _e279 {
            phi_12027_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e429.x > 0f) {
                let _e2078 = textureSampleGrad(global_30, global_6, _e427, _e425.xy, _e425.zw);
                phi_12027_ = (_e2078 * _e429.x);
            }
            let _e2081 = phi_12027_;
            phi_12039_ = _e2081;
            if (_e429.y > 0f) {
                let _e2086 = textureSampleGrad(global_30, global_6, _e423, _e421.xy, _e421.zw);
                phi_12039_ = (_e2081 + (_e2086 * _e429.y));
            }
            let _e2090 = phi_12039_;
            phi_12040_ = _e2090;
            if (_e429.z > 0f) {
                let _e2095 = textureSampleGrad(global_30, global_6, _e419, _e417.xy, _e417.zw);
                phi_12040_ = (_e2090 + (_e2095 * _e429.z));
            }
            let _e2099 = phi_12040_;
            phi_12041_ = _e2099;
        } else {
            let _e2100 = textureSample(global_30, global_6, _e275);
            phi_12041_ = _e2100;
        }
        let _e2102 = phi_12041_;
        phi_12108_ = ((1f + (_e2073 * (_e2102.x - 1f))) * _e930.w);
    }
    let _e2110 = phi_12108_;
    let _e2112 = global_11[3u];
    let _e2113 = abs(_e2112);
    phi_12493_ = _e2110;
    if (_e2113 > 0f) {
        phi_12493_ = (_e2110 * min(_e2113, 1f));
    }
    let _e2118 = phi_12493_;
    if !(_e1238) {
        let _e2120 = dot(_e1253, _e1257);
        let _e2127 = global_9.member_1[3u];
        let _e2131 = global_9.member_1[2u];
        let _e2138 = global.member_29[0u];
        if (_e2138 > 0.5f) {
            let _e2141 = global.member_29;
            let _e2148 = ((_e2141.z * _e1253.x) - (_e2141.w * _e1253.z));
            let _e2152 = ((_e2141.w * _e1253.x) + (_e2141.z * _e1253.z));
            let _e2156 = (1.092548f * _e2148);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1253.y), (0.488603f * _e2152), (0.488603f * _e2148), (_e2156 * _e1253.y), ((1.092548f * _e1253.y) * _e2152), (0.315392f * (((3f * _e2152) * _e2152) - 1f)), (_e2156 * _e2152), (0.546274f * ((_e2148 * _e2148) - (_e1253.y * _e1253.y))));
            phi_12672_ = vec3<f32>(0f, 0f, 0f);
            phi_12671_ = 0i;
            loop {
                let _e2171 = phi_12672_;
                let _e2173 = phi_12671_;
                local_47 = _e2171;
                if (_e2173 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2177 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2173, 0i)), 0i);
                    let _e2180 = local_15[_e2173];
                    phi_12672_ = (_e2171 + (_e2177.xyz * _e2180));
                    phi_12671_ = (_e2173 + 1i);
                }
            }
            let _e2185 = local_47;
            let _e2189 = global.member_29[1u];
            phi_12673_ = (max(_e2185, vec3<f32>(0f, 0f, 0f)) * _e2189);
        } else {
            let _e2192 = global.member_9;
            let _e2195 = global.member_8;
            let _e2204 = global.member_8[3u];
            phi_12673_ = (mix(_e2192.xyz, _e2195.xyz, vec3(((_e1253.y * 0.5f) + 0.5f))) * _e2204);
        }
        let _e2207 = phi_12673_;
        let _e2213 = ((_e2024 * ((_e2207 * _e2118) + ((_e2031 * max(_e2120, 0f)) * _e2022))) + ((_e2031 * ((pow(max(dot(_e1253, _e1265), 0f), _e2127) * _e2131) * step(0f, _e2120))) * _e2022));
        let _e2216 = global.member_13[3u];
        phi_12682_ = _e2213;
        if (_e2216 > 0.5f) {
            let _e2219 = global.member_11;
            let _e2224 = global.member_11[3u];
            let _e2226 = global_3;
            let _e2227 = _e2226.xy;
            let _e2229 = global.member_12;
            let _e2234 = global.member_13;
            let _e2237 = clamp(floor((_e2227 * _e2229.xy)), vec2<f32>(0f, 0f), (_e2234.xy - vec2<f32>(1f, 1f)));
            let _e2242 = global.member_12[2u];
            let _e2246 = global.member_12[3u];
            let _e2251 = global.member_13[2u];
            let _e2256 = global.member_13[1u];
            let _e2262 = global.member_13[0u];
            let _e2266 = u32(((((clamp(floor(((log2(max((dot(_e2219.xyz, _e1261) + _e2224), 0.000001f)) * _e2242) + _e2246)), 0f, (_e2251 - 1f)) * _e2256) + _e2237.y) * _e2262) + _e2237.x));
            let _e2273 = global_21.member[(_e2266 >> bitcast<u32>(2i))][(_e2266 & 3u)];
            let _e2274 = (_e2273 & 65535u);
            phi_12683_ = _e2213;
            phi_12680_ = _e2274;
            loop {
                let _e2278 = phi_12683_;
                let _e2280 = phi_12680_;
                local_71 = _e2278;
                if (_e2280 < (_e2274 + (_e2273 >> bitcast<u32>(16i)))) {
                    let _e2283 = (_e2280 / 3u);
                    let _e2290 = global_22.member[(_e2283 >> bitcast<u32>(2i))][(_e2283 & 3u)];
                    let _e2296 = ((_e2290 >> bitcast<u32>(((_e2280 - (_e2283 * 3u)) * 10u))) & 1023u);
                    let _e2299 = global_17.member[_e2296];
                    let _e2301 = (_e2299.xyz - _e1261);
                    let _e2302 = dot(_e2301, _e2301);
                    let _e2304 = (_e2302 * _e2299.w);
                    let _e2307 = clamp((1f - (_e2304 * _e2304)), 0f, 1f);
                    let _e2310 = (_e2301 * inverseSqrt(max(_e2302, 0.00000001f)));
                    let _e2313 = global_19.member[_e2296];
                    let _e2316 = global_20.member[_e2296];
                    let _e2324 = clamp(((dot(-(_e2310), _e2316.xyz) * _e2313.w) + _e2316.w), 0f, 1f);
                    let _e2331 = (_e2313.xyz * ((((_e2307 * _e2307) * _e2324) * _e2324) / max(_e2302, 0.0001f)));
                    phi_12958_ = _e2331;
                    if _e1271 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2335 = global.member_21[2u];
                                let _e2336 = u32(_e2335);
                                if (_e2296 < _e2336) {
                                    let _e2340 = global.member_26[_e2296];
                                    let _e2343 = global.member_15[_e2296];
                                    let _e2352 = (_e2340.z * max((_e2343 * vec4<f32>(_e1261.x, _e1261.y, _e1261.z, 1f)).w, 0f));
                                    let _e2355 = global.member_25[0u];
                                    let _e2361 = global.member_25[1u];
                                    let _e2364 = ((_e1261 + (_e1268 * (_e2352 * _e2355))) + (_e2310 * (_e2352 * _e2361)));
                                    let _e2369 = (_e2343 * vec4<f32>(_e2364.x, _e2364.y, _e2364.z, 1f));
                                    if (_e2369.w <= 0f) {
                                        phi_12892_ = 1f;
                                        break;
                                    }
                                    let _e2374 = (_e2369.xyz / vec3(_e2369.w));
                                    let _e2376 = (_e2374.x < 0f);
                                    phi_7763_ = _e2376;
                                    if !(_e2376) {
                                        phi_7763_ = (_e2374.x > 1f);
                                    }
                                    let _e2380 = phi_7763_;
                                    phi_7770_ = _e2380;
                                    if !(_e2380) {
                                        phi_7770_ = (_e2374.y < 0f);
                                    }
                                    let _e2385 = phi_7770_;
                                    phi_7777_ = _e2385;
                                    if !(_e2385) {
                                        phi_7777_ = (_e2374.y > 1f);
                                    }
                                    let _e2390 = phi_7777_;
                                    phi_7784_ = _e2390;
                                    if !(_e2390) {
                                        phi_7784_ = (_e2374.z > 1f);
                                    }
                                    let _e2395 = phi_7784_;
                                    if _e2395 {
                                        phi_12892_ = 1f;
                                        break;
                                    }
                                    let _e2398 = _e2340.xy;
                                    let _e2400 = global.member_23;
                                    let _e2401 = _e2400.zw;
                                    let _e2404 = global.member_25[3u];
                                    let _e2406 = (_e2398 + (_e2374.xy * _e2401));
                                    let _e2408 = global.member_22;
                                    let _e2409 = _e2408.xy;
                                    let _e2410 = (_e2409 * 0.5f);
                                    let _e2411 = (_e2398 + _e2410);
                                    let _e2413 = ((_e2398 + _e2401) - _e2410);
                                    let _e2418 = vec4<f32>(_e2411.x, _e2411.y, _e2413.x, _e2413.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2422 = global.member_25[2u];
                                            let _e2423 = i32(_e2422);
                                            if (_e2423 > 0i) {
                                                let _e2428 = global.member_10[3u];
                                                let _e2436 = (fract((52.982918f * fract(dot((_e2227 + vec2((5.588238f * _e2428))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12891_ = vec2<f32>(cos(_e2436), sin(_e2436));
                                                phi_12889_ = 0f;
                                                phi_12888_ = 0f;
                                                phi_12887_ = 0i;
                                                loop {
                                                    let _e2443 = phi_12891_;
                                                    let _e2445 = phi_12889_;
                                                    let _e2447 = phi_12888_;
                                                    let _e2449 = phi_12887_;
                                                    local_48 = _e2447;
                                                    local_49 = _e2445;
                                                    if (_e2449 < _e2423) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2453 = ((f32(_e2449) + 0.5f) * (1f / f32(_e2423)));
                                                        let _e2457 = (1f - (0.5f * _e2453));
                                                        let _e2462 = clamp((_e2406 + ((_e2443 * sqrt(_e2453)) * (_e2409 * _e2404))), _e2418.xy, _e2418.zw);
                                                        let _e2467 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2462.x, _e2462.y, _e2374.z).xy, _e2374.z);
                                                        phi_12891_ = vec2<f32>(((_e2443.x * -0.7373688f) - (_e2443.y * 0.6754903f)), ((_e2443.x * 0.6754903f) + (_e2443.y * -0.7373688f)));
                                                        phi_12889_ = (_e2445 + _e2457);
                                                        phi_12888_ = (_e2447 + (_e2457 * _e2467));
                                                        phi_12887_ = (_e2449 + 1i);
                                                    }
                                                }
                                                let _e2482 = local_48;
                                                let _e2484 = local_49;
                                                phi_12890_ = (_e2482 / _e2484);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2489 = global.member_22[2u];
                                                    let _e2490 = i32(_e2489);
                                                    if (_e2490 <= 0i) {
                                                        let _e2494 = clamp(_e2406, _e2418.xy, _e2418.zw);
                                                        let _e2499 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2494.x, _e2494.y, _e2374.z).xy, _e2374.z);
                                                        phi_12886_ = _e2499;
                                                        break;
                                                    }
                                                    let _e2501 = ((_e2406 / _e2409) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2502 = floor(_e2501);
                                                    let _e2503 = (_e2501 - _e2502);
                                                    let _e2505 = (_e2490 == 1i);
                                                    if _e2505 {
                                                        let _e2506 = (_e2503 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2506);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2506);
                                                        let _e2512 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2503) / _e2512) - vec2<f32>(1f, 1f));
                                                        let _e2516 = local_11[1i];
                                                        local_12[1i] = ((_e2503 / _e2516) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2520 = (_e2503 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2520);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2520);
                                                        let _e2528 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2503 * 2f)) / _e2528) - vec2<f32>(2f, 2f));
                                                        let _e2533 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2503) / _e2533);
                                                        let _e2536 = local_11[2i];
                                                        local_12[2i] = ((_e2503 / _e2536) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2541 = select(3i, 2i, _e2505);
                                                    phi_12879_ = 0f;
                                                    phi_12876_ = 0i;
                                                    loop {
                                                        let _e2543 = phi_12879_;
                                                        let _e2545 = phi_12876_;
                                                        local_50 = _e2543;
                                                        if (_e2545 < _e2541) {
                                                            phi_12885_ = _e2543;
                                                            phi_12882_ = 0i;
                                                            loop {
                                                                let _e2548 = phi_12885_;
                                                                let _e2550 = phi_12882_;
                                                                local_69 = _e2548;
                                                                if (_e2550 < _e2541) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2554 = local_12[_e2550][0u];
                                                                    let _e2557 = local_12[_e2545][1u];
                                                                    let _e2563 = clamp((_e2409 * ((_e2502 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2554, _e2557))), _e2418.xy, _e2418.zw);
                                                                    let _e2566 = local_11[_e2550][0u];
                                                                    let _e2569 = local_11[_e2545][1u];
                                                                    let _e2575 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2563.x, _e2563.y, _e2374.z).xy, _e2374.z);
                                                                    phi_12885_ = (_e2548 + ((_e2566 * _e2569) * _e2575));
                                                                    phi_12882_ = (_e2550 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4384 = local_69;
                                                            phi_12879_ = _e4384;
                                                            phi_12876_ = (_e2545 + 1i);
                                                        }
                                                    }
                                                    let _e2581 = local_50;
                                                    phi_12886_ = (_e2581 * select(0.0069444445f, 0.0625f, _e2505));
                                                    break;
                                                }
                                            }
                                            let _e2584 = phi_12886_;
                                            phi_12890_ = _e2584;
                                            break;
                                        }
                                    }
                                    let _e2586 = phi_12890_;
                                    phi_12892_ = _e2586;
                                    break;
                                }
                                let _e2587 = (_e2296 - _e2336);
                                let _e2590 = global.member_21[3u];
                                if (_e2587 >= u32(_e2590)) {
                                    phi_12892_ = 1f;
                                    break;
                                }
                                let _e2595 = global.member_27[_e2587];
                                let _e2598 = global.member_28[_e2587];
                                let _e2600 = _e2595.xyz;
                                let _e2603 = (_e2595.w * length((_e1261 - _e2600)));
                                let _e2606 = global.member_25[0u];
                                let _e2612 = global.member_25[1u];
                                let _e2616 = (((_e1261 + (_e1268 * (_e2603 * _e2606))) + (_e2310 * (_e2603 * _e2612))) - _e2600);
                                let _e2617 = abs(_e2616);
                                let _e2620 = (_e2617.x >= _e2617.y);
                                phi_7856_ = _e2620;
                                if _e2620 {
                                    phi_7856_ = (_e2617.x >= _e2617.z);
                                }
                                let _e2624 = phi_7856_;
                                if _e2624 {
                                    phi_12858_ = select(1i, 0i, (_e2616.x > 0f));
                                    phi_12856_ = _e2617.x;
                                } else {
                                    let _e2629 = (_e2617.y >= _e2617.z);
                                    if _e2629 {
                                        phi_12859_ = select(3i, 2i, (_e2616.y > 0f));
                                    } else {
                                        phi_12859_ = select(5i, 4i, (_e2616.z > 0f));
                                    }
                                    let _e2637 = phi_12859_;
                                    phi_12858_ = _e2637;
                                    phi_12856_ = select(_e2617.z, _e2617.y, _e2629);
                                }
                                let _e2640 = phi_12858_;
                                let _e2642 = phi_12856_;
                                if (_e2642 <= 0f) {
                                    phi_12892_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2645 = local_13[_e2640];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2648 = local_14[_e2640];
                                let _e2653 = global.member_24[2u];
                                let _e2656 = (vec2<f32>(dot(_e2616, _e2645), dot(_e2616, _e2648)) / vec2((_e2642 * _e2653)));
                                let _e2660 = (_e2598.z + (_e2598.w / _e2642));
                                if (_e2660 > 1f) {
                                    phi_12892_ = 1f;
                                    break;
                                }
                                let _e2675 = global.member_24;
                                let _e2676 = _e2675.xy;
                                let _e2678 = (_e2598.xy + (vec2<f32>(f32((_e2640 - (i32(floor((f32(_e2640) / f32(3i)))) * 3i))), f32((_e2640 / 3i))) * _e2676));
                                let _e2688 = global.member_25[3u];
                                let _e2690 = (_e2678 + (vec2<f32>((0.5f + (0.5f * _e2656.x)), (0.5f - (0.5f * _e2656.y))) * _e2676));
                                let _e2692 = global.member_22;
                                let _e2693 = _e2692.xy;
                                let _e2694 = (_e2693 * 0.5f);
                                let _e2695 = (_e2678 + _e2694);
                                let _e2697 = ((_e2678 + _e2676) - _e2694);
                                let _e2702 = vec4<f32>(_e2695.x, _e2695.y, _e2697.x, _e2697.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2706 = global.member_25[2u];
                                        let _e2707 = i32(_e2706);
                                        if (_e2707 > 0i) {
                                            let _e2712 = global.member_10[3u];
                                            let _e2720 = (fract((52.982918f * fract(dot((_e2227 + vec2((5.588238f * _e2712))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12875_ = vec2<f32>(cos(_e2720), sin(_e2720));
                                            phi_12873_ = 0f;
                                            phi_12872_ = 0f;
                                            phi_12871_ = 0i;
                                            loop {
                                                let _e2727 = phi_12875_;
                                                let _e2729 = phi_12873_;
                                                let _e2731 = phi_12872_;
                                                let _e2733 = phi_12871_;
                                                local_51 = _e2731;
                                                local_52 = _e2729;
                                                if (_e2733 < _e2707) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2737 = ((f32(_e2733) + 0.5f) * (1f / f32(_e2707)));
                                                    let _e2741 = (1f - (0.5f * _e2737));
                                                    let _e2746 = clamp((_e2690 + ((_e2727 * sqrt(_e2737)) * (_e2693 * _e2688))), _e2702.xy, _e2702.zw);
                                                    let _e2751 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2746.x, _e2746.y, _e2660).xy, _e2660);
                                                    phi_12875_ = vec2<f32>(((_e2727.x * -0.7373688f) - (_e2727.y * 0.6754903f)), ((_e2727.x * 0.6754903f) + (_e2727.y * -0.7373688f)));
                                                    phi_12873_ = (_e2729 + _e2741);
                                                    phi_12872_ = (_e2731 + (_e2741 * _e2751));
                                                    phi_12871_ = (_e2733 + 1i);
                                                }
                                            }
                                            let _e2766 = local_51;
                                            let _e2768 = local_52;
                                            phi_12874_ = (_e2766 / _e2768);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2773 = global.member_22[2u];
                                                let _e2774 = i32(_e2773);
                                                if (_e2774 <= 0i) {
                                                    let _e2778 = clamp(_e2690, _e2702.xy, _e2702.zw);
                                                    let _e2783 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2778.x, _e2778.y, _e2660).xy, _e2660);
                                                    phi_12870_ = _e2783;
                                                    break;
                                                }
                                                let _e2785 = ((_e2690 / _e2693) + vec2<f32>(0.5f, 0.5f));
                                                let _e2786 = floor(_e2785);
                                                let _e2787 = (_e2785 - _e2786);
                                                let _e2789 = (_e2774 == 1i);
                                                if _e2789 {
                                                    let _e2790 = (_e2787 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e2790);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e2790);
                                                    let _e2796 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e2787) / _e2796) - vec2<f32>(1f, 1f));
                                                    let _e2800 = local_9[1i];
                                                    local_10[1i] = ((_e2787 / _e2800) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2804 = (_e2787 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e2804);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e2804);
                                                    let _e2812 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2787 * 2f)) / _e2812) - vec2<f32>(2f, 2f));
                                                    let _e2817 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e2787) / _e2817);
                                                    let _e2820 = local_9[2i];
                                                    local_10[2i] = ((_e2787 / _e2820) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2825 = select(3i, 2i, _e2789);
                                                phi_12863_ = 0f;
                                                phi_12860_ = 0i;
                                                loop {
                                                    let _e2827 = phi_12863_;
                                                    let _e2829 = phi_12860_;
                                                    local_53 = _e2827;
                                                    if (_e2829 < _e2825) {
                                                        phi_12869_ = _e2827;
                                                        phi_12866_ = 0i;
                                                        loop {
                                                            let _e2832 = phi_12869_;
                                                            let _e2834 = phi_12866_;
                                                            local_70 = _e2832;
                                                            if (_e2834 < _e2825) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2838 = local_10[_e2834][0u];
                                                                let _e2841 = local_10[_e2829][1u];
                                                                let _e2847 = clamp((_e2693 * ((_e2786 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2838, _e2841))), _e2702.xy, _e2702.zw);
                                                                let _e2850 = local_9[_e2834][0u];
                                                                let _e2853 = local_9[_e2829][1u];
                                                                let _e2859 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2847.x, _e2847.y, _e2660).xy, _e2660);
                                                                phi_12869_ = (_e2832 + ((_e2850 * _e2853) * _e2859));
                                                                phi_12866_ = (_e2834 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4403 = local_70;
                                                        phi_12863_ = _e4403;
                                                        phi_12860_ = (_e2829 + 1i);
                                                    }
                                                }
                                                let _e2865 = local_53;
                                                phi_12870_ = (_e2865 * select(0.0069444445f, 0.0625f, _e2789));
                                                break;
                                            }
                                        }
                                        let _e2868 = phi_12870_;
                                        phi_12874_ = _e2868;
                                        break;
                                    }
                                }
                                let _e2870 = phi_12874_;
                                phi_12892_ = _e2870;
                                break;
                            }
                        }
                        let _e2872 = phi_12892_;
                        phi_12958_ = (_e2331 * _e2872);
                    }
                    let _e2875 = phi_12958_;
                    let _e2876 = dot(_e1253, _e2310);
                    local_68 = (_e2278 + (((_e2024 * max(_e2876, 0f)) * _e2875) + (_e2875 * ((pow(max(dot(_e1253, normalize((_e2310 + _e1263))), 0f), _e2127) * _e2131) * step(0f, _e2876)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4370 = local_68;
                    phi_12683_ = _e4370;
                    phi_12680_ = (_e2280 + bitcast<u32>(1i));
                }
            }
            let _e4414 = local_71;
            phi_12682_ = _e4414;
        }
        let _e2894 = phi_12682_;
        phi_12681_ = _e2894;
    } else {
        if _e279 {
            phi_12138_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e429.x > 0f) {
                let _e2899 = textureSampleGrad(global_30, global_6, _e427, _e425.xy, _e425.zw);
                phi_12138_ = (_e2899 * _e429.x);
            }
            let _e2902 = phi_12138_;
            phi_12152_ = _e2902;
            if (_e429.y > 0f) {
                let _e2907 = textureSampleGrad(global_30, global_6, _e423, _e421.xy, _e421.zw);
                phi_12152_ = (_e2902 + (_e2907 * _e429.y));
            }
            let _e2911 = phi_12152_;
            phi_12153_ = _e2911;
            if (_e429.z > 0f) {
                let _e2916 = textureSampleGrad(global_30, global_6, _e419, _e417.xy, _e417.zw);
                phi_12153_ = (_e2911 + (_e2916 * _e429.z));
            }
            let _e2920 = phi_12153_;
            phi_12154_ = _e2920;
        } else {
            let _e2921 = textureSample(global_30, global_6, _e275);
            phi_12154_ = _e2921;
        }
        let _e2923 = phi_12154_;
        let _e2926 = global_9.member_4[0u];
        let _e2930 = global_31[1u];
        let _e2932 = clamp(((_e2926 * _e2923.z) * _e2930), 0f, 1f);
        let _e2935 = global_9.member_4[1u];
        let _e2939 = global_31[0u];
        let _e2941 = clamp(((_e2935 * _e2923.y) * _e2939), 0.045f, 1f);
        phi_12319_ = _e2932;
        phi_12301_ = _e2941;
        if (_e879 > 0f) {
            phi_12319_ = mix(_e2932, _e877.y, _e879);
            phi_12301_ = mix(_e2941, max(_e877.x, 0.045f), _e879);
        }
        let _e2949 = phi_12319_;
        let _e2951 = phi_12301_;
        let _e2952 = (_e2951 * _e2951);
        let _e2954 = (_e2024 * (1f - _e2949));
        let _e2956 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2024, vec3(_e2949));
        let _e2957 = (_e1244 > 0f);
        phi_12374_ = _e1253;
        if _e2957 {
            let _e2958 = dpdx(_e1261);
            let _e2959 = dpdy(_e1261);
            let _e2960 = cross(_e2958, _e2959);
            phi_12375_ = _e1253;
            if (dot(_e2960, _e2960) > 0.00000000000000000001f) {
                phi_12375_ = normalize(((normalize(_e2960) * select(1f, -1f, (dot(_e2960, _e1263) < 0f))) + (_e1253 - _e883)));
            }
            let _e2972 = phi_12375_;
            phi_12374_ = _e2972;
        }
        let _e2974 = phi_12374_;
        let _e2976 = max(dot(_e2974, _e1263), 0.0001f);
        let _e2979 = dot(_e2974, _e1257);
        let _e2980 = clamp(_e2979, 0f, 1f);
        let _e2982 = clamp(dot(_e2974, _e1265), 0f, 1f);
        let _e2984 = clamp(dot(_e1263, _e1265), 0f, 1f);
        phi_12379_ = _e2976;
        phi_12378_ = _e2984;
        if _e2957 {
            phi_12379_ = max(_e2976, 0.5f);
            phi_12378_ = max(_e2984, 0.5f);
        }
        let _e2988 = phi_12379_;
        let _e2990 = phi_12378_;
        let _e2993 = (vec3<f32>(1f, 1f, 1f) - _e2956);
        let _e2995 = (_e2956 + (_e2993 * pow((1f - _e2990), 5f)));
        let _e2996 = (_e2952 * _e2952);
        let _e2998 = (_e2996 - 1f);
        let _e3000 = (((_e2982 * _e2982) * _e2998) + 1f);
        let _e3005 = (1f - _e2996);
        let _e3008 = sqrt((((_e2988 * _e2988) * _e3005) + _e2996));
        let _e3027 = ((((((vec3<f32>(1f, 1f, 1f) - _e2995) * _e2954) * clamp(dot(_e1253, _e1257), 0f, 1f)) + (((_e2995 * ((_e2996 / ((3.1415927f * _e3000) * _e3000)) * (0.5f / max(((_e2980 * _e3008) + (_e2988 * sqrt((((_e2980 * _e2980) * _e3005) + _e2996)))), 0.00001f)))) * 3.1415927f) * _e2980)) * _e2031) * _e2022);
        phi_12507_ = _e3027;
        if _e2957 {
            phi_12507_ = (_e3027 + (((((_e2954 * _e2031) * _e2022) * _e1244) * clamp(-(_e2979), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1263), _e1257), 0f, 1f), 3f)))));
        }
        let _e3043 = phi_12507_;
        let _e3046 = global.member_29[0u];
        if (_e3046 > 0.5f) {
            let _e3052 = textureSample(global_7, global_8, (((vec2<f32>(_e2988, _e2951) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3055 = global.member_29;
            let _e3062 = ((_e3055.z * _e1253.x) - (_e3055.w * _e1253.z));
            let _e3066 = ((_e3055.w * _e1253.x) + (_e3055.z * _e1253.z));
            let _e3070 = (1.092548f * _e3062);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1253.y), (0.488603f * _e3066), (0.488603f * _e3062), (_e3070 * _e1253.y), ((1.092548f * _e1253.y) * _e3066), (0.315392f * (((3f * _e3066) * _e3066) - 1f)), (_e3070 * _e3066), (0.546274f * ((_e3062 * _e3062) - (_e1253.y * _e1253.y))));
            phi_12411_ = vec3<f32>(0f, 0f, 0f);
            phi_12410_ = 0i;
            loop {
                let _e3085 = phi_12411_;
                let _e3087 = phi_12410_;
                local_54 = _e3085;
                if (_e3087 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3091 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e3087, 0i)), 0i);
                    let _e3094 = local_8[_e3087];
                    phi_12411_ = (_e3085 + (_e3091.xyz * _e3094));
                    phi_12410_ = (_e3087 + 1i);
                }
            }
            let _e3099 = local_54;
            let _e3103 = global.member_29[1u];
            let _e3106 = reflect(-(_e1263), _e2974);
            let _e3123 = vec2<f32>(((atan2(((_e3055.z * _e3106.x) - (_e3055.w * _e3106.z)), -(((_e3055.w * _e3106.x) + (_e3055.z * _e3106.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3106.y, -1f, 1f)) * 0.31830987f));
            let _e3124 = (_e2951 * 5f);
            let _e3126 = min(i32(_e3124), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3128 = local_6[_e3126];
            let _e3132 = ((_e3123 * vec2<f32>(_e3128.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3133 = floor(_e3132);
            let _e3134 = (_e3132 - _e3133);
            let _e3136 = i32(_e3133.x);
            let _e3138 = i32(_e3133.y);
            phi_12414_ = _e3136;
            if (_e3136 < 0i) {
                phi_12414_ = (_e3136 + _e3128.z);
            }
            let _e3143 = phi_12414_;
            phi_12415_ = _e3143;
            if (_e3143 >= _e3128.z) {
                phi_12415_ = (_e3143 - _e3128.z);
            }
            let _e3148 = phi_12415_;
            let _e3149 = (_e3148 + 1i);
            let _e3151 = select(_e3149, 0i, (_e3149 == _e3128.z));
            let _e3155 = min((_e3138 + 1i), (_e3128.w - 1i));
            let _e3156 = max(_e3138, 0i);
            let _e3157 = _e3128.xy;
            let _e3160 = textureLoad(global_5, (_e3157 + vec2<i32>(_e3148, _e3156)), 0i);
            let _e3164 = textureLoad(global_5, (_e3157 + vec2<i32>(_e3151, _e3156)), 0i);
            let _e3168 = textureLoad(global_5, (_e3157 + vec2<i32>(_e3148, _e3155)), 0i);
            let _e3172 = textureLoad(global_5, (_e3157 + vec2<i32>(_e3151, _e3155)), 0i);
            let _e3175 = vec3(_e3134.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3183 = local_7[(_e3126 + 1i)];
            let _e3187 = ((_e3123 * vec2<f32>(_e3183.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3188 = floor(_e3187);
            let _e3189 = (_e3187 - _e3188);
            let _e3191 = i32(_e3188.x);
            let _e3193 = i32(_e3188.y);
            phi_12421_ = _e3191;
            if (_e3191 < 0i) {
                phi_12421_ = (_e3191 + _e3183.z);
            }
            let _e3198 = phi_12421_;
            phi_12422_ = _e3198;
            if (_e3198 >= _e3183.z) {
                phi_12422_ = (_e3198 - _e3183.z);
            }
            let _e3203 = phi_12422_;
            let _e3204 = (_e3203 + 1i);
            let _e3206 = select(_e3204, 0i, (_e3204 == _e3183.z));
            let _e3210 = min((_e3193 + 1i), (_e3183.w - 1i));
            let _e3211 = max(_e3193, 0i);
            let _e3212 = _e3183.xy;
            let _e3215 = textureLoad(global_5, (_e3212 + vec2<i32>(_e3203, _e3211)), 0i);
            let _e3219 = textureLoad(global_5, (_e3212 + vec2<i32>(_e3206, _e3211)), 0i);
            let _e3223 = textureLoad(global_5, (_e3212 + vec2<i32>(_e3203, _e3210)), 0i);
            let _e3227 = textureLoad(global_5, (_e3212 + vec2<i32>(_e3206, _e3210)), 0i);
            let _e3230 = vec3(_e3189.x);
            phi_12465_ = (max(_e3099, vec3<f32>(0f, 0f, 0f)) * _e3103);
            phi_12453_ = _e3052.xy;
            phi_12429_ = (mix(mix(mix(_e3160.xyz, _e3164.xyz, _e3175), mix(_e3168.xyz, _e3172.xyz, _e3175), vec3(_e3134.y)), mix(mix(_e3215.xyz, _e3219.xyz, _e3230), mix(_e3223.xyz, _e3227.xyz, _e3230), vec3(_e3189.y)), vec3((_e3124 - f32(_e3126)))) * _e3103);
        } else {
            let _e3242 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2951) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3255 = global.member_9;
            let _e3256 = _e3255.xyz;
            let _e3258 = global.member_8;
            let _e3259 = _e3258.xyz;
            let _e3267 = global.member_8[3u];
            let _e3268 = (mix(_e3256, _e3259, vec3(((_e1253.y * 0.5f) + 0.5f))) * _e3267);
            phi_12465_ = _e3268;
            phi_12453_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3242.x * _e3242.x), exp2((-9.28f * _e2988))) * _e3242.x) + _e3242.y)) + _e3242.zw);
            phi_12429_ = mix((mix(_e3256, _e3259, vec3(((reflect(-(_e1263), _e2974).y * 0.5f) + 0.5f))) * _e3267), _e3268, vec3(_e2951));
        }
        let _e3280 = phi_12465_;
        let _e3282 = phi_12453_;
        let _e3284 = phi_12429_;
        phi_4011_ = _e2032;
        if _e2032 {
            let _e3287 = global.member_33[2u];
            phi_4011_ = (_e3287 > 0.5f);
        }
        let _e3290 = phi_4011_;
        phi_12474_ = _e3284;
        if _e3290 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3293 = global.member_31;
                    let _e3294 = _e3293.xyz;
                    let _e3297 = global.member_33[0u];
                    let _e3302 = global.member_31[3u];
                    let _e3311 = global.member_32[1u];
                    let _e3317 = global.member_32[0u];
                    let _e3320 = (((_e3317 * (1f - smoothstep((_e3297 * 0.5f), _e3297, abs((dot(_e3294, _e1261) - _e3302))))) * smoothstep(0.5f, 0.9f, dot(_e1268, _e3294))) * (1f - smoothstep((_e3311 * 0.5f), _e3311, _e2951)));
                    if (_e3320 <= 0f) {
                        phi_12450_ = _e3284;
                        break;
                    }
                    let _e3327 = global.member_32[3u];
                    let _e3329 = (_e1261 + ((_e1253 - (_e3294 * dot(_e1253, _e3294))) * _e3327));
                    let _e3331 = global.member_30;
                    let _e3336 = (_e3331 * vec4<f32>(_e3329.x, _e3329.y, _e3329.z, 1f));
                    let _e3348 = global.member_32[2u];
                    phi_12449_ = 0f;
                    phi_12448_ = vec3<f32>(0f, 0f, 0f);
                    phi_12447_ = 0i;
                    loop {
                        let _e3351 = phi_12449_;
                        let _e3353 = phi_12448_;
                        let _e3355 = phi_12447_;
                        local_55 = _e3353;
                        local_56 = _e3351;
                        if (_e3355 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3357 = f32(_e3355);
                            let _e3362 = (_e3357 * 2.3999631f);
                            let _e3366 = global.member_33[1u];
                            let _e3371 = ((((vec2<f32>(_e3336.x, -(_e3336.y)) / vec2(_e3336.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3362) * _e3366), sin(_e3362)) * (sqrt(((_e3357 + 0.5f) * 0.083333336f)) * (_e3348 * _e2951))));
                            let _e3373 = min(_e3371, (vec2<f32>(1f, 1f) - _e3371));
                            let _e3377 = smoothstep(0f, 0.04f, min(_e3373.x, _e3373.y));
                            let _e3379 = textureSampleLevel(global_23, global_6, clamp(_e3371, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3380 = _e3379.xyz;
                            phi_12449_ = (_e3351 + (_e3379.w * _e3377));
                            phi_12448_ = (_e3353 + ((_e3380 / (vec3<f32>(1f, 1f, 1f) - min(_e3380, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3377));
                            phi_12447_ = (_e3355 + 1i);
                        }
                    }
                    let _e3391 = local_55;
                    let _e3394 = local_56;
                    phi_12450_ = mix(_e3284, ((_e3391 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3284 * (1f - (_e3394 * 0.083333336f)))), vec3(_e3320));
                    break;
                }
            }
            let _e3402 = phi_12450_;
            phi_12474_ = _e3402;
        }
        let _e3404 = phi_12474_;
        let _e3409 = ((_e2956 * _e3282.x) + vec3(_e3282.y));
        let _e3416 = (_e3043 + (((((vec3<f32>(1f, 1f, 1f) - _e3409) * _e2954) * _e3280) + (_e3409 * _e3404)) * _e2118));
        let _e3419 = global.member_13[3u];
        phi_12684_ = _e3416;
        if (_e3419 > 0.5f) {
            let _e3422 = global.member_11;
            let _e3427 = global.member_11[3u];
            let _e3429 = global_3;
            let _e3430 = _e3429.xy;
            let _e3432 = global.member_12;
            let _e3437 = global.member_13;
            let _e3440 = clamp(floor((_e3430 * _e3432.xy)), vec2<f32>(0f, 0f), (_e3437.xy - vec2<f32>(1f, 1f)));
            let _e3445 = global.member_12[2u];
            let _e3449 = global.member_12[3u];
            let _e3454 = global.member_13[2u];
            let _e3459 = global.member_13[1u];
            let _e3465 = global.member_13[0u];
            let _e3469 = u32(((((clamp(floor(((log2(max((dot(_e3422.xyz, _e1261) + _e3427), 0.000001f)) * _e3445) + _e3449)), 0f, (_e3454 - 1f)) * _e3459) + _e3440.y) * _e3465) + _e3440.x));
            let _e3476 = global_21.member[(_e3469 >> bitcast<u32>(2i))][(_e3469 & 3u)];
            let _e3477 = (_e3476 & 65535u);
            phi_12629_ = _e3416;
            phi_12510_ = _e3477;
            loop {
                let _e3481 = phi_12629_;
                let _e3483 = phi_12510_;
                local_75 = _e3481;
                if (_e3483 < (_e3477 + (_e3476 >> bitcast<u32>(16i)))) {
                    let _e3486 = (_e3483 / 3u);
                    let _e3493 = global_22.member[(_e3486 >> bitcast<u32>(2i))][(_e3486 & 3u)];
                    let _e3499 = ((_e3493 >> bitcast<u32>(((_e3483 - (_e3486 * 3u)) * 10u))) & 1023u);
                    let _e3502 = global_17.member[_e3499];
                    let _e3504 = (_e3502.xyz - _e1261);
                    let _e3505 = dot(_e3504, _e3504);
                    let _e3507 = (_e3505 * _e3502.w);
                    let _e3510 = clamp((1f - (_e3507 * _e3507)), 0f, 1f);
                    let _e3513 = (_e3504 * inverseSqrt(max(_e3505, 0.00000001f)));
                    let _e3516 = global_19.member[_e3499];
                    let _e3519 = global_20.member[_e3499];
                    let _e3527 = clamp(((dot(-(_e3513), _e3519.xyz) * _e3516.w) + _e3519.w), 0f, 1f);
                    let _e3534 = (_e3516.xyz * ((((_e3510 * _e3510) * _e3527) * _e3527) / max(_e3505, 0.0001f)));
                    phi_12627_ = _e3534;
                    if _e1271 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3538 = global.member_21[2u];
                                let _e3539 = u32(_e3538);
                                if (_e3499 < _e3539) {
                                    let _e3543 = global.member_26[_e3499];
                                    let _e3546 = global.member_15[_e3499];
                                    let _e3555 = (_e3543.z * max((_e3546 * vec4<f32>(_e1261.x, _e1261.y, _e1261.z, 1f)).w, 0f));
                                    let _e3558 = global.member_25[0u];
                                    let _e3564 = global.member_25[1u];
                                    let _e3567 = ((_e1261 + (_e1268 * (_e3555 * _e3558))) + (_e3513 * (_e3555 * _e3564)));
                                    let _e3572 = (_e3546 * vec4<f32>(_e3567.x, _e3567.y, _e3567.z, 1f));
                                    if (_e3572.w <= 0f) {
                                        phi_12547_ = 1f;
                                        break;
                                    }
                                    let _e3577 = (_e3572.xyz / vec3(_e3572.w));
                                    let _e3579 = (_e3577.x < 0f);
                                    phi_9812_ = _e3579;
                                    if !(_e3579) {
                                        phi_9812_ = (_e3577.x > 1f);
                                    }
                                    let _e3583 = phi_9812_;
                                    phi_9819_ = _e3583;
                                    if !(_e3583) {
                                        phi_9819_ = (_e3577.y < 0f);
                                    }
                                    let _e3588 = phi_9819_;
                                    phi_9826_ = _e3588;
                                    if !(_e3588) {
                                        phi_9826_ = (_e3577.y > 1f);
                                    }
                                    let _e3593 = phi_9826_;
                                    phi_9833_ = _e3593;
                                    if !(_e3593) {
                                        phi_9833_ = (_e3577.z > 1f);
                                    }
                                    let _e3598 = phi_9833_;
                                    if _e3598 {
                                        phi_12547_ = 1f;
                                        break;
                                    }
                                    let _e3601 = _e3543.xy;
                                    let _e3603 = global.member_23;
                                    let _e3604 = _e3603.zw;
                                    let _e3607 = global.member_25[3u];
                                    let _e3609 = (_e3601 + (_e3577.xy * _e3604));
                                    let _e3611 = global.member_22;
                                    let _e3612 = _e3611.xy;
                                    let _e3613 = (_e3612 * 0.5f);
                                    let _e3614 = (_e3601 + _e3613);
                                    let _e3616 = ((_e3601 + _e3604) - _e3613);
                                    let _e3621 = vec4<f32>(_e3614.x, _e3614.y, _e3616.x, _e3616.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3625 = global.member_25[2u];
                                            let _e3626 = i32(_e3625);
                                            if (_e3626 > 0i) {
                                                let _e3631 = global.member_10[3u];
                                                let _e3639 = (fract((52.982918f * fract(dot((_e3430 + vec2((5.588238f * _e3631))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12546_ = vec2<f32>(cos(_e3639), sin(_e3639));
                                                phi_12544_ = 0f;
                                                phi_12543_ = 0f;
                                                phi_12542_ = 0i;
                                                loop {
                                                    let _e3646 = phi_12546_;
                                                    let _e3648 = phi_12544_;
                                                    let _e3650 = phi_12543_;
                                                    let _e3652 = phi_12542_;
                                                    local_57 = _e3650;
                                                    local_58 = _e3648;
                                                    if (_e3652 < _e3626) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3656 = ((f32(_e3652) + 0.5f) * (1f / f32(_e3626)));
                                                        let _e3660 = (1f - (0.5f * _e3656));
                                                        let _e3665 = clamp((_e3609 + ((_e3646 * sqrt(_e3656)) * (_e3612 * _e3607))), _e3621.xy, _e3621.zw);
                                                        let _e3670 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3665.x, _e3665.y, _e3577.z).xy, _e3577.z);
                                                        phi_12546_ = vec2<f32>(((_e3646.x * -0.7373688f) - (_e3646.y * 0.6754903f)), ((_e3646.x * 0.6754903f) + (_e3646.y * -0.7373688f)));
                                                        phi_12544_ = (_e3648 + _e3660);
                                                        phi_12543_ = (_e3650 + (_e3660 * _e3670));
                                                        phi_12542_ = (_e3652 + 1i);
                                                    }
                                                }
                                                let _e3685 = local_57;
                                                let _e3687 = local_58;
                                                phi_12545_ = (_e3685 / _e3687);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3692 = global.member_22[2u];
                                                    let _e3693 = i32(_e3692);
                                                    if (_e3693 <= 0i) {
                                                        let _e3697 = clamp(_e3609, _e3621.xy, _e3621.zw);
                                                        let _e3702 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3697.x, _e3697.y, _e3577.z).xy, _e3577.z);
                                                        phi_12541_ = _e3702;
                                                        break;
                                                    }
                                                    let _e3704 = ((_e3609 / _e3612) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3705 = floor(_e3704);
                                                    let _e3706 = (_e3704 - _e3705);
                                                    let _e3708 = (_e3693 == 1i);
                                                    if _e3708 {
                                                        let _e3709 = (_e3706 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e3709);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e3709);
                                                        let _e3715 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e3706) / _e3715) - vec2<f32>(1f, 1f));
                                                        let _e3719 = local_2[1i];
                                                        local_3[1i] = ((_e3706 / _e3719) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3723 = (_e3706 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e3723);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e3723);
                                                        let _e3731 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3706 * 2f)) / _e3731) - vec2<f32>(2f, 2f));
                                                        let _e3736 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e3706) / _e3736);
                                                        let _e3739 = local_2[2i];
                                                        local_3[2i] = ((_e3706 / _e3739) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3744 = select(3i, 2i, _e3708);
                                                    phi_12534_ = 0f;
                                                    phi_12531_ = 0i;
                                                    loop {
                                                        let _e3746 = phi_12534_;
                                                        let _e3748 = phi_12531_;
                                                        local_59 = _e3746;
                                                        if (_e3748 < _e3744) {
                                                            phi_12540_ = _e3746;
                                                            phi_12537_ = 0i;
                                                            loop {
                                                                let _e3751 = phi_12540_;
                                                                let _e3753 = phi_12537_;
                                                                local_73 = _e3751;
                                                                if (_e3753 < _e3744) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3757 = local_3[_e3753][0u];
                                                                    let _e3760 = local_3[_e3748][1u];
                                                                    let _e3766 = clamp((_e3612 * ((_e3705 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3757, _e3760))), _e3621.xy, _e3621.zw);
                                                                    let _e3769 = local_2[_e3753][0u];
                                                                    let _e3772 = local_2[_e3748][1u];
                                                                    let _e3778 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3766.x, _e3766.y, _e3577.z).xy, _e3577.z);
                                                                    phi_12540_ = (_e3751 + ((_e3769 * _e3772) * _e3778));
                                                                    phi_12537_ = (_e3753 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4460 = local_73;
                                                            phi_12534_ = _e4460;
                                                            phi_12531_ = (_e3748 + 1i);
                                                        }
                                                    }
                                                    let _e3784 = local_59;
                                                    phi_12541_ = (_e3784 * select(0.0069444445f, 0.0625f, _e3708));
                                                    break;
                                                }
                                            }
                                            let _e3787 = phi_12541_;
                                            phi_12545_ = _e3787;
                                            break;
                                        }
                                    }
                                    let _e3789 = phi_12545_;
                                    phi_12547_ = _e3789;
                                    break;
                                }
                                let _e3790 = (_e3499 - _e3539);
                                let _e3793 = global.member_21[3u];
                                if (_e3790 >= u32(_e3793)) {
                                    phi_12547_ = 1f;
                                    break;
                                }
                                let _e3798 = global.member_27[_e3790];
                                let _e3801 = global.member_28[_e3790];
                                let _e3803 = _e3798.xyz;
                                let _e3806 = (_e3798.w * length((_e1261 - _e3803)));
                                let _e3809 = global.member_25[0u];
                                let _e3815 = global.member_25[1u];
                                let _e3819 = (((_e1261 + (_e1268 * (_e3806 * _e3809))) + (_e3513 * (_e3806 * _e3815))) - _e3803);
                                let _e3820 = abs(_e3819);
                                let _e3823 = (_e3820.x >= _e3820.y);
                                phi_9905_ = _e3823;
                                if _e3823 {
                                    phi_9905_ = (_e3820.x >= _e3820.z);
                                }
                                let _e3827 = phi_9905_;
                                if _e3827 {
                                    phi_12513_ = select(1i, 0i, (_e3819.x > 0f));
                                    phi_12511_ = _e3820.x;
                                } else {
                                    let _e3832 = (_e3820.y >= _e3820.z);
                                    if _e3832 {
                                        phi_12514_ = select(3i, 2i, (_e3819.y > 0f));
                                    } else {
                                        phi_12514_ = select(5i, 4i, (_e3819.z > 0f));
                                    }
                                    let _e3840 = phi_12514_;
                                    phi_12513_ = _e3840;
                                    phi_12511_ = select(_e3820.z, _e3820.y, _e3832);
                                }
                                let _e3843 = phi_12513_;
                                let _e3845 = phi_12511_;
                                if (_e3845 <= 0f) {
                                    phi_12547_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3848 = local_4[_e3843];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3851 = local_5[_e3843];
                                let _e3856 = global.member_24[2u];
                                let _e3859 = (vec2<f32>(dot(_e3819, _e3848), dot(_e3819, _e3851)) / vec2((_e3845 * _e3856)));
                                let _e3863 = (_e3801.z + (_e3801.w / _e3845));
                                if (_e3863 > 1f) {
                                    phi_12547_ = 1f;
                                    break;
                                }
                                let _e3878 = global.member_24;
                                let _e3879 = _e3878.xy;
                                let _e3881 = (_e3801.xy + (vec2<f32>(f32((_e3843 - (i32(floor((f32(_e3843) / f32(3i)))) * 3i))), f32((_e3843 / 3i))) * _e3879));
                                let _e3891 = global.member_25[3u];
                                let _e3893 = (_e3881 + (vec2<f32>((0.5f + (0.5f * _e3859.x)), (0.5f - (0.5f * _e3859.y))) * _e3879));
                                let _e3895 = global.member_22;
                                let _e3896 = _e3895.xy;
                                let _e3897 = (_e3896 * 0.5f);
                                let _e3898 = (_e3881 + _e3897);
                                let _e3900 = ((_e3881 + _e3879) - _e3897);
                                let _e3905 = vec4<f32>(_e3898.x, _e3898.y, _e3900.x, _e3900.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3909 = global.member_25[2u];
                                        let _e3910 = i32(_e3909);
                                        if (_e3910 > 0i) {
                                            let _e3915 = global.member_10[3u];
                                            let _e3923 = (fract((52.982918f * fract(dot((_e3430 + vec2((5.588238f * _e3915))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12530_ = vec2<f32>(cos(_e3923), sin(_e3923));
                                            phi_12528_ = 0f;
                                            phi_12527_ = 0f;
                                            phi_12526_ = 0i;
                                            loop {
                                                let _e3930 = phi_12530_;
                                                let _e3932 = phi_12528_;
                                                let _e3934 = phi_12527_;
                                                let _e3936 = phi_12526_;
                                                local_60 = _e3934;
                                                local_61 = _e3932;
                                                if (_e3936 < _e3910) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3940 = ((f32(_e3936) + 0.5f) * (1f / f32(_e3910)));
                                                    let _e3944 = (1f - (0.5f * _e3940));
                                                    let _e3949 = clamp((_e3893 + ((_e3930 * sqrt(_e3940)) * (_e3896 * _e3891))), _e3905.xy, _e3905.zw);
                                                    let _e3954 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3949.x, _e3949.y, _e3863).xy, _e3863);
                                                    phi_12530_ = vec2<f32>(((_e3930.x * -0.7373688f) - (_e3930.y * 0.6754903f)), ((_e3930.x * 0.6754903f) + (_e3930.y * -0.7373688f)));
                                                    phi_12528_ = (_e3932 + _e3944);
                                                    phi_12527_ = (_e3934 + (_e3944 * _e3954));
                                                    phi_12526_ = (_e3936 + 1i);
                                                }
                                            }
                                            let _e3969 = local_60;
                                            let _e3971 = local_61;
                                            phi_12529_ = (_e3969 / _e3971);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3976 = global.member_22[2u];
                                                let _e3977 = i32(_e3976);
                                                if (_e3977 <= 0i) {
                                                    let _e3981 = clamp(_e3893, _e3905.xy, _e3905.zw);
                                                    let _e3986 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3981.x, _e3981.y, _e3863).xy, _e3863);
                                                    phi_12525_ = _e3986;
                                                    break;
                                                }
                                                let _e3988 = ((_e3893 / _e3896) + vec2<f32>(0.5f, 0.5f));
                                                let _e3989 = floor(_e3988);
                                                let _e3990 = (_e3988 - _e3989);
                                                let _e3992 = (_e3977 == 1i);
                                                if _e3992 {
                                                    let _e3993 = (_e3990 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e3993);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e3993);
                                                    let _e3999 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e3990) / _e3999) - vec2<f32>(1f, 1f));
                                                    let _e4003 = local[1i];
                                                    local_1[1i] = ((_e3990 / _e4003) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4007 = (_e3990 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e4007);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e4007);
                                                    let _e4015 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3990 * 2f)) / _e4015) - vec2<f32>(2f, 2f));
                                                    let _e4020 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e3990) / _e4020);
                                                    let _e4023 = local[2i];
                                                    local_1[2i] = ((_e3990 / _e4023) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4028 = select(3i, 2i, _e3992);
                                                phi_12518_ = 0f;
                                                phi_12515_ = 0i;
                                                loop {
                                                    let _e4030 = phi_12518_;
                                                    let _e4032 = phi_12515_;
                                                    local_62 = _e4030;
                                                    if (_e4032 < _e4028) {
                                                        phi_12524_ = _e4030;
                                                        phi_12521_ = 0i;
                                                        loop {
                                                            let _e4035 = phi_12524_;
                                                            let _e4037 = phi_12521_;
                                                            local_74 = _e4035;
                                                            if (_e4037 < _e4028) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4041 = local_1[_e4037][0u];
                                                                let _e4044 = local_1[_e4032][1u];
                                                                let _e4050 = clamp((_e3896 * ((_e3989 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4041, _e4044))), _e3905.xy, _e3905.zw);
                                                                let _e4053 = local[_e4037][0u];
                                                                let _e4056 = local[_e4032][1u];
                                                                let _e4062 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4050.x, _e4050.y, _e3863).xy, _e3863);
                                                                phi_12524_ = (_e4035 + ((_e4053 * _e4056) * _e4062));
                                                                phi_12521_ = (_e4037 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4479 = local_74;
                                                        phi_12518_ = _e4479;
                                                        phi_12515_ = (_e4032 + 1i);
                                                    }
                                                }
                                                let _e4068 = local_62;
                                                phi_12525_ = (_e4068 * select(0.0069444445f, 0.0625f, _e3992));
                                                break;
                                            }
                                        }
                                        let _e4071 = phi_12525_;
                                        phi_12529_ = _e4071;
                                        break;
                                    }
                                }
                                let _e4073 = phi_12529_;
                                phi_12547_ = _e4073;
                                break;
                            }
                        }
                        let _e4075 = phi_12547_;
                        phi_12627_ = (_e3534 * _e4075);
                    }
                    let _e4078 = phi_12627_;
                    let _e4080 = normalize((_e3513 + _e1263));
                    let _e4082 = clamp(dot(_e1253, _e3513), 0f, 1f);
                    let _e4084 = clamp(dot(_e1253, _e4080), 0f, 1f);
                    let _e4090 = (_e2956 + (_e2993 * pow((1f - clamp(dot(_e1263, _e4080), 0f, 1f)), 5f)));
                    let _e4093 = (((_e4084 * _e4084) * _e2998) + 1f);
                    local_72 = (_e3481 + (((((vec3<f32>(1f, 1f, 1f) - _e4090) * _e2954) + ((_e4090 * ((_e2996 / ((3.1415927f * _e4093) * _e4093)) * (0.5f / max(((_e4082 * _e3008) + (_e2988 * sqrt((((_e4082 * _e4082) * _e3005) + _e2996)))), 0.00001f)))) * 3.1415927f)) * _e4082) * _e4078));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4446 = local_72;
                    phi_12629_ = _e4446;
                    phi_12510_ = (_e3483 + bitcast<u32>(1i));
                }
            }
            let _e4490 = local_75;
            phi_12684_ = _e4490;
        }
        let _e4118 = phi_12684_;
        phi_12681_ = _e4118;
    }
    let _e4120 = phi_12681_;
    let _e4123 = global_9.member_1[1u];
    let _e4127 = global_9.member_5;
    let _e4129 = textureSample(global_32, global_6, _e275);
    let _e4132 = global_29;
    let _e4137 = global_31[2u];
    let _e4141 = -(length(_e1262));
    let _e4144 = global.member_7[3u];
    let _e4150 = global.member_9[3u];
    phi_12730_ = (1f - exp((_e4141 * _e4144)));
    if (_e4150 != 0f) {
        let _e4154 = (_e4150 * (_e1261 - _e1260).y);
        if (abs(_e4154) < 0.0001f) {
            phi_12727_ = (1f - (0.5f * _e4154));
        } else {
            phi_12727_ = ((1f - exp(min(-(_e4154), 60f))) / _e4154);
        }
        let _e4165 = phi_12727_;
        let _e4169 = global.member_6[1u];
        let _e4172 = global.member_6[3u];
        phi_12730_ = (1f - exp(((_e4141 * (_e4144 * exp(min((-(_e4150) * (_e4169 - _e4172)), 30f)))) * _e4165)));
    }
    let _e4183 = phi_12730_;
    let _e4185 = global.member_7;
    let _e4188 = mix((mix(_e4120, _e2024, vec3(_e4123)) + (((_e4127.xyz * _e4129.xyz) * (vec3<f32>(1f, 1f, 1f) + _e4132.yzw)) * _e4137)), _e4185.xyz, vec3(_e4183));
    let _e4191 = global.member_33[3u];
    phi_12731_ = _e4188;
    if (_e4191 > 0.5f) {
        phi_12731_ = (_e4188 / (vec3<f32>(1f, 1f, 1f) + _e4188));
    }
    let _e4196 = phi_12731_;
    global_33 = vec4<f32>(_e4196.x, _e4196.y, _e4196.z, (_e452 * _e457));
    let _e4201 = global_35;
    let _e4202 = global_36;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4202.w <= 0f) {
                phi_12855_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_12855_ = (((_e4202.xy / vec2(_e4202.w)) - (_e4201.xy / vec2(_e4201.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4216 = phi_12855_;
    global_34 = _e4216;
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

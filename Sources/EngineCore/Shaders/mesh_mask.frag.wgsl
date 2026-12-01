// Generated from mesh_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: e270a90cd0cff020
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

struct type_38 {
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
@group(2) @binding(14) 
var global_3: texture_2d<f32>;
@group(2) @binding(17) 
var global_4: sampler;
@group(2) @binding(15) 
var global_5: texture_2d<f32>;
@group(2) @binding(23) 
var global_6: sampler;
@group(2) @binding(2) 
var<uniform> global_7: type_38;
var<private> global_8: vec3<f32>;
var<private> global_9: vec4<f32>;
var<private> global_10: vec3<f32>;
var<private> global_11: vec3<f32>;
var<private> global_12: vec3<f32>;
var<private> global_13: vec3<f32>;
@group(2) @binding(11) 
var global_14: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_15: type_45;
var<private> global_16: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_17: type_45;
@group(2) @binding(5) 
var<uniform> global_18: type_45;
var<private> global_19: vec4<f32>;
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
    var phi_9296_: vec2<f32>;
    var phi_9297_: vec2<f32>;
    var phi_9298_: vec2<f32>;
    var phi_9299_: vec2<f32>;
    var phi_9300_: vec2<f32>;
    var phi_9301_: vec2<f32>;
    var phi_9302_: vec2<f32>;
    var phi_9303_: vec2<f32>;
    var phi_9304_: vec2<f32>;
    var phi_9305_: vec4<f32>;
    var phi_9306_: vec4<f32>;
    var phi_9307_: vec4<f32>;
    var phi_9453_: vec4<f32>;
    var phi_9434_: vec2<f32>;
    var phi_9410_: vec4<f32>;
    var phi_9393_: vec2<f32>;
    var phi_9371_: vec4<f32>;
    var phi_9355_: vec2<f32>;
    var phi_9339_: vec3<f32>;
    var phi_9322_: vec3<f32>;
    var phi_9308_: vec4<f32>;
    var phi_9311_: vec3<f32>;
    var phi_9309_: f32;
    var local_22: vec3<f32>;
    var phi_9975_: vec2<f32>;
    var phi_9924_: f32;
    var phi_9565_: vec3<f32>;
    var phi_9381_: vec2<f32>;
    var phi_9382_: vec3<f32>;
    var phi_9426_: vec3<f32>;
    var phi_9419_: vec2<f32>;
    var phi_9420_: vec3<f32>;
    var phi_9469_: vec3<f32>;
    var phi_9462_: vec2<f32>;
    var phi_9463_: vec3<f32>;
    var phi_9470_: vec3<f32>;
    var phi_9314_: vec2<f32>;
    var phi_9315_: vec3<f32>;
    var phi_9476_: vec3<f32>;
    var phi_9475_: vec3<f32>;
    var phi_9474_: vec3<f32>;
    var phi_9471_: f32;
    var phi_2926_: bool;
    var phi_10034_: vec3<f32>;
    var phi_9477_: i32;
    var phi_5367_: bool;
    var local_23: i32;
    var local_24: i32;
    var local_25: i32;
    var phi_5480_: bool;
    var phi_5487_: bool;
    var phi_5494_: bool;
    var local_26: i32;
    var local_27: i32;
    var local_28: i32;
    var phi_9482_: f32;
    var phi_9479_: i32;
    var phi_9488_: f32;
    var phi_9485_: i32;
    var local_29: f32;
    var phi_9489_: f32;
    var phi_9490_: f32;
    var local_30: i32;
    var local_31: i32;
    var local_32: i32;
    var phi_5767_: bool;
    var phi_5774_: bool;
    var phi_5781_: bool;
    var phi_9502_: f32;
    var phi_9499_: i32;
    var phi_9508_: f32;
    var phi_9505_: i32;
    var local_33: f32;
    var phi_9509_: f32;
    var phi_9510_: f32;
    var phi_9531_: f32;
    var phi_9528_: vec3<f32>;
    var phi_9530_: f32;
    var phi_9527_: vec3<f32>;
    var phi_9533_: vec3<f32>;
    var phi_9532_: f32;
    var phi_10076_: f32;
    var phi_10020_: vec3<f32>;
    var phi_9786_: vec4<f32>;
    var phi_9860_: vec4<f32>;
    var phi_9861_: vec4<f32>;
    var phi_9862_: vec4<f32>;
    var phi_9863_: f32;
    var phi_10174_: f32;
    var phi_10323_: vec3<f32>;
    var phi_10322_: i32;
    var local_34: vec3<f32>;
    var phi_10324_: vec3<f32>;
    var phi_10334_: vec3<f32>;
    var phi_10331_: u32;
    var phi_6483_: bool;
    var phi_6490_: bool;
    var phi_6497_: bool;
    var phi_6504_: bool;
    var phi_10495_: f32;
    var phi_10492_: i32;
    var phi_10501_: f32;
    var phi_10498_: i32;
    var local_35: f32;
    var phi_10502_: f32;
    var phi_6574_: bool;
    var phi_10480_: i32;
    var phi_10479_: i32;
    var phi_10477_: f32;
    var phi_10484_: f32;
    var phi_10481_: i32;
    var phi_10490_: f32;
    var phi_10487_: i32;
    var local_36: f32;
    var phi_10491_: f32;
    var phi_10503_: f32;
    var phi_10557_: vec3<f32>;
    var phi_10333_: vec3<f32>;
    var phi_9893_: vec4<f32>;
    var phi_9907_: vec4<f32>;
    var phi_9908_: vec4<f32>;
    var phi_9909_: vec4<f32>;
    var phi_10025_: f32;
    var phi_10012_: f32;
    var phi_10062_: vec3<f32>;
    var phi_10061_: vec3<f32>;
    var phi_10066_: f32;
    var phi_10065_: f32;
    var phi_10188_: vec3<f32>;
    var phi_10092_: vec3<f32>;
    var phi_10091_: i32;
    var local_37: vec3<f32>;
    var phi_10095_: i32;
    var phi_10096_: i32;
    var phi_10102_: i32;
    var phi_10103_: i32;
    var phi_10146_: vec3<f32>;
    var phi_10134_: vec2<f32>;
    var phi_10110_: vec3<f32>;
    var phi_3415_: bool;
    var phi_10130_: f32;
    var phi_10129_: vec3<f32>;
    var phi_10128_: i32;
    var local_38: vec3<f32>;
    var local_39: f32;
    var phi_10131_: vec3<f32>;
    var phi_10155_: vec3<f32>;
    var phi_10288_: vec3<f32>;
    var phi_10191_: u32;
    var phi_8226_: bool;
    var phi_8233_: bool;
    var phi_8240_: bool;
    var phi_8247_: bool;
    var phi_10210_: f32;
    var phi_10207_: i32;
    var phi_10216_: f32;
    var phi_10213_: i32;
    var local_40: f32;
    var phi_10217_: f32;
    var phi_8317_: bool;
    var phi_10195_: i32;
    var phi_10194_: i32;
    var phi_10192_: f32;
    var phi_10199_: f32;
    var phi_10196_: i32;
    var phi_10205_: f32;
    var phi_10202_: i32;
    var local_41: f32;
    var phi_10206_: f32;
    var phi_10218_: f32;
    var phi_10286_: vec3<f32>;
    var phi_10335_: vec3<f32>;
    var phi_10332_: vec3<f32>;
    var phi_10374_: f32;
    var phi_10377_: f32;
    var phi_10378_: vec3<f32>;
    var phi_10476_: vec2<f32>;
    var local_42: vec2<f32>;
    var local_43: f32;
    var local_44: f32;
    var local_45: vec3<f32>;
    var local_46: f32;
    var local_47: f32;
    var local_48: vec3<f32>;
    var local_49: vec3<f32>;
    var local_50: f32;
    var local_51: f32;
    var local_52: vec3<f32>;

    let _e238 = global_7.member_2;
    let _e240 = global_23;
    let _e244 = global_7.member_2[2u];
    let _e247 = global_7.member_3;
    let _e252 = global_7.member_3[2u];
    let _e254 = vec2<f32>((dot(_e238.xy, _e240) + _e244), (dot(_e247.xy, _e240) + _e252));
    let _e257 = global_7.member_7[0u];
    let _e258 = (_e257 > 0f);
    if _e258 {
        let _e261 = global_7.member_7[1u];
        let _e262 = global_11;
        let _e263 = global_12;
        let _e264 = global_13;
        let _e267 = global_8;
        let _e270 = normalize((transpose(mat3x3<f32>(_e262, _e263, _e264)) * normalize(_e267)));
        let _e273 = max((abs(_e270) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e274 = (_e273 * _e273);
        let _e282 = (_e274 / vec3(max(((_e274.x + _e274.y) + _e274.z), 0.00000001f)));
        let _e283 = global_10;
        let _e284 = (_e283 * _e257);
        let _e285 = dpdx(_e283);
        let _e286 = (_e285 * _e257);
        let _e287 = dpdy(_e283);
        let _e288 = (_e287 * _e257);
        let _e290 = global_7.member_7;
        let _e291 = _e290.zw;
        let _e294 = ((_e261 > 0.5f) && (_e261 < 1.5f));
        if _e294 {
            phi_9296_ = _e284.yz;
        } else {
            phi_9296_ = vec2<f32>(_e284.z, -(_e284.y));
        }
        let _e301 = phi_9296_;
        let _e302 = (_e301 + _e291);
        let _e303 = (_e261 > 1.5f);
        if _e303 {
            phi_9297_ = _e284.zx;
        } else {
            phi_9297_ = _e284.xz;
        }
        let _e307 = phi_9297_;
        let _e308 = (_e307 + _e291);
        if _e294 {
            phi_9298_ = _e284.yx;
        } else {
            phi_9298_ = vec2<f32>(_e284.x, -(_e284.y));
        }
        let _e315 = phi_9298_;
        let _e316 = (_e315 + _e291);
        if _e294 {
            phi_9299_ = _e286.yz;
        } else {
            phi_9299_ = vec2<f32>(_e286.z, -(_e286.y));
        }
        let _e323 = phi_9299_;
        if _e294 {
            phi_9300_ = _e288.yz;
        } else {
            phi_9300_ = vec2<f32>(_e288.z, -(_e288.y));
        }
        let _e330 = phi_9300_;
        let _e335 = vec4<f32>(_e323.x, _e323.y, _e330.x, _e330.y);
        if _e303 {
            phi_9301_ = _e286.zx;
        } else {
            phi_9301_ = _e286.xz;
        }
        let _e339 = phi_9301_;
        if _e303 {
            phi_9302_ = _e288.zx;
        } else {
            phi_9302_ = _e288.xz;
        }
        let _e343 = phi_9302_;
        let _e348 = vec4<f32>(_e339.x, _e339.y, _e343.x, _e343.y);
        if _e294 {
            phi_9303_ = _e286.yx;
        } else {
            phi_9303_ = vec2<f32>(_e286.x, -(_e286.y));
        }
        let _e355 = phi_9303_;
        if _e294 {
            phi_9304_ = _e288.yx;
        } else {
            phi_9304_ = vec2<f32>(_e288.x, -(_e288.y));
        }
        let _e362 = phi_9304_;
        let _e367 = vec4<f32>(_e355.x, _e355.y, _e362.x, _e362.y);
        phi_9305_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e282.x > 0f) {
            let _e372 = textureSampleGrad(global_24, global_4, _e302, _e335.xy, _e335.zw);
            phi_9305_ = (_e372 * _e282.x);
        }
        let _e375 = phi_9305_;
        phi_9306_ = _e375;
        if (_e282.y > 0f) {
            let _e380 = textureSampleGrad(global_24, global_4, _e308, _e348.xy, _e348.zw);
            phi_9306_ = (_e375 + (_e380 * _e282.y));
        }
        let _e384 = phi_9306_;
        phi_9307_ = _e384;
        if (_e282.z > 0f) {
            let _e389 = textureSampleGrad(global_24, global_4, _e316, _e367.xy, _e367.zw);
            phi_9307_ = (_e384 + (_e389 * _e282.z));
        }
        let _e393 = phi_9307_;
        phi_9453_ = _e367;
        phi_9434_ = _e316;
        phi_9410_ = _e348;
        phi_9393_ = _e308;
        phi_9371_ = _e335;
        phi_9355_ = _e302;
        phi_9339_ = _e282;
        phi_9322_ = _e270;
        phi_9308_ = _e393;
    } else {
        let _e394 = textureSample(global_24, global_4, _e254);
        phi_9453_ = vec4<f32>();
        phi_9434_ = vec2<f32>();
        phi_9410_ = vec4<f32>();
        phi_9393_ = vec2<f32>();
        phi_9371_ = vec4<f32>();
        phi_9355_ = vec2<f32>();
        phi_9339_ = vec3<f32>();
        phi_9322_ = vec3<f32>();
        phi_9308_ = _e394;
    }
    let _e396 = phi_9453_;
    let _e398 = phi_9434_;
    let _e400 = phi_9410_;
    let _e402 = phi_9393_;
    let _e404 = phi_9371_;
    let _e406 = phi_9355_;
    let _e408 = phi_9339_;
    let _e410 = phi_9322_;
    let _e412 = phi_9308_;
    let _e413 = global_25;
    let _e414 = _e413.xyz;
    let _e416 = global_7.member;
    let _e419 = _e412.xyz;
    let _e420 = ((_e414 * _e416.xyz) * _e419);
    let _e423 = global_7.member[3u];
    let _e428 = global_7.member_6[0u];
    if ((_e423 * _e412.w) < _e428) {
        discard;
    }
    let _e431 = global_25[3u];
    let _e434 = global_7.member_1[0u];
    phi_9311_ = _e420;
    if (_e434 > 0.5f) {
        let _e436 = global_16;
        let _e439 = floor((_e436.xz * vec2<f32>(0.5f, 0.5f)));
        let _e443 = abs((_e439.x + _e439.y));
        phi_9311_ = (_e420 * select(0.75f, 1f, ((_e443 - (floor((_e443 / 2f)) * 2f)) < 0.5f)));
    }
    let _e452 = phi_9311_;
    let _e455 = global_7.member_3[3u];
    phi_9975_ = vec2<f32>(0f, 0f);
    phi_9924_ = 0f;
    phi_9565_ = _e452;
    if (_e455 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e460 = global_7.member_2[3u];
                let _e462 = vec4<f32>(_e460, _e455, 0f, 0f).xyy;
                let _e464 = floor((_e462 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e466 = (_e462 - (_e464 * 65536f));
                let _e468 = floor((_e466 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e470 = (_e466 - (_e468 * 256f));
                let _e482 = (_e464.y - 128f);
                let _e489 = (floor((_e482 * 0.03125f)) * 0.33333334f);
                let _e493 = global_8;
                let _e494 = normalize(_e493);
                let _e495 = global_9;
                let _e496 = _e495.xyz;
                let _e497 = dot(_e494, _e496);
                let _e503 = ((_e497 / max(length((_e496 - (_e494 * _e497))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e470.x, _e468.x, _e464.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_42 = (vec2<f32>(_e470.y, _e468.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e503) < -2f) {
                    phi_9309_ = 0f;
                    break;
                }
                let _e506 = global_10;
                let _e507 = (_e506 * (4f * exp2(((_e482 - (floor((_e482 / 32f)) * 32f)) * 0.33333334f))));
                let _e508 = floor(_e507);
                let _e509 = (_e507 - _e508);
                let _e513 = ((_e509 * _e509) * (vec3<f32>(3f, 3f, 3f) - (_e509 * 2f)));
                let _e515 = bitcast<vec3<u32>>(vec3<i32>(_e508));
                let _e524 = ((((_e515.x * 1597334677u) ^ (_e515.y * 3812015801u)) ^ (_e515.z * 2798796415u)) * 1597334677u);
                let _e533 = bitcast<vec3<u32>>(vec3<i32>((_e508 + vec3<f32>(1f, 0f, 0f))));
                let _e542 = ((((_e533.x * 1597334677u) ^ (_e533.y * 3812015801u)) ^ (_e533.z * 2798796415u)) * 1597334677u);
                let _e553 = bitcast<vec3<u32>>(vec3<i32>((_e508 + vec3<f32>(0f, 1f, 0f))));
                let _e562 = ((((_e553.x * 1597334677u) ^ (_e553.y * 3812015801u)) ^ (_e553.z * 2798796415u)) * 1597334677u);
                let _e571 = bitcast<vec3<u32>>(vec3<i32>((_e508 + vec3<f32>(1f, 1f, 0f))));
                let _e580 = ((((_e571.x * 1597334677u) ^ (_e571.y * 3812015801u)) ^ (_e571.z * 2798796415u)) * 1597334677u);
                let _e592 = bitcast<vec3<u32>>(vec3<i32>((_e508 + vec3<f32>(0f, 0f, 1f))));
                let _e601 = ((((_e592.x * 1597334677u) ^ (_e592.y * 3812015801u)) ^ (_e592.z * 2798796415u)) * 1597334677u);
                let _e610 = bitcast<vec3<u32>>(vec3<i32>((_e508 + vec3<f32>(1f, 0f, 1f))));
                let _e619 = ((((_e610.x * 1597334677u) ^ (_e610.y * 3812015801u)) ^ (_e610.z * 2798796415u)) * 1597334677u);
                let _e629 = bitcast<vec3<u32>>(vec3<i32>((_e508 + vec3<f32>(0f, 1f, 1f))));
                let _e638 = ((((_e629.x * 1597334677u) ^ (_e629.y * 3812015801u)) ^ (_e629.z * 2798796415u)) * 1597334677u);
                let _e647 = bitcast<vec3<u32>>(vec3<i32>((_e508 + vec3<f32>(1f, 1f, 1f))));
                let _e656 = ((((_e647.x * 1597334677u) ^ (_e647.y * 3812015801u)) ^ (_e647.z * 2798796415u)) * 1597334677u);
                let _e669 = ((_e507 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e670 = floor(_e669);
                let _e671 = (_e669 - _e670);
                let _e675 = ((_e671 * _e671) * (vec3<f32>(3f, 3f, 3f) - (_e671 * 2f)));
                let _e677 = bitcast<vec3<u32>>(vec3<i32>(_e670));
                let _e686 = ((((_e677.x * 1597334677u) ^ (_e677.y * 3812015801u)) ^ (_e677.z * 2798796415u)) * 1597334677u);
                let _e695 = bitcast<vec3<u32>>(vec3<i32>((_e670 + vec3<f32>(1f, 0f, 0f))));
                let _e704 = ((((_e695.x * 1597334677u) ^ (_e695.y * 3812015801u)) ^ (_e695.z * 2798796415u)) * 1597334677u);
                let _e715 = bitcast<vec3<u32>>(vec3<i32>((_e670 + vec3<f32>(0f, 1f, 0f))));
                let _e724 = ((((_e715.x * 1597334677u) ^ (_e715.y * 3812015801u)) ^ (_e715.z * 2798796415u)) * 1597334677u);
                let _e733 = bitcast<vec3<u32>>(vec3<i32>((_e670 + vec3<f32>(1f, 1f, 0f))));
                let _e742 = ((((_e733.x * 1597334677u) ^ (_e733.y * 3812015801u)) ^ (_e733.z * 2798796415u)) * 1597334677u);
                let _e754 = bitcast<vec3<u32>>(vec3<i32>((_e670 + vec3<f32>(0f, 0f, 1f))));
                let _e763 = ((((_e754.x * 1597334677u) ^ (_e754.y * 3812015801u)) ^ (_e754.z * 2798796415u)) * 1597334677u);
                let _e772 = bitcast<vec3<u32>>(vec3<i32>((_e670 + vec3<f32>(1f, 0f, 1f))));
                let _e781 = ((((_e772.x * 1597334677u) ^ (_e772.y * 3812015801u)) ^ (_e772.z * 2798796415u)) * 1597334677u);
                let _e791 = bitcast<vec3<u32>>(vec3<i32>((_e670 + vec3<f32>(0f, 1f, 1f))));
                let _e800 = ((((_e791.x * 1597334677u) ^ (_e791.y * 3812015801u)) ^ (_e791.z * 2798796415u)) * 1597334677u);
                let _e809 = bitcast<vec3<u32>>(vec3<i32>((_e670 + vec3<f32>(1f, 1f, 1f))));
                let _e818 = ((((_e809.x * 1597334677u) ^ (_e809.y * 3812015801u)) ^ (_e809.z * 2798796415u)) * 1597334677u);
                let _e831 = mix(0.45f, 0.05f, _e489);
                phi_9309_ = smoothstep(-(_e831), _e831, ((_e503 + -24.45f) + ((((mix(mix(mix((f32(((_e524 ^ (_e524 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e542 ^ (_e542 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e513.x), mix((f32(((_e562 ^ (_e562 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e580 ^ (_e580 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e513.x), _e513.y), mix(mix((f32(((_e601 ^ (_e601 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e619 ^ (_e619 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e513.x), mix((f32(((_e638 ^ (_e638 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e656 ^ (_e656 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e513.x), _e513.y), _e513.z) * 0.65f) + (mix(mix(mix((f32(((_e686 ^ (_e686 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e704 ^ (_e704 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e675.x), mix((f32(((_e724 ^ (_e724 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e742 ^ (_e742 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e675.x), _e675.y), mix(mix((f32(((_e763 ^ (_e763 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e781 ^ (_e781 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e675.x), mix((f32(((_e800 ^ (_e800 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e818 ^ (_e818 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e675.x), _e675.y), _e675.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e489))));
                break;
            }
        }
        let _e840 = phi_9309_;
        let _e842 = local_22;
        let _e3493 = local_42;
        phi_9975_ = _e3493;
        phi_9924_ = _e840;
        phi_9565_ = mix(_e452, ((_e414 * _e842) * mix(vec3<f32>(1f, 1f, 1f), (_e419 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e840));
    }
    let _e850 = phi_9975_;
    let _e852 = phi_9924_;
    let _e854 = phi_9565_;
    let _e855 = global_8;
    let _e856 = normalize(_e855);
    let _e859 = global_7.member_6[1u];
    let _e860 = (_e859 > 0.5f);
    if (_e860 && _e258) {
        let _e864 = global_7.member_7[1u];
        let _e867 = ((_e864 > 0.5f) && (_e864 < 1.5f));
        let _e869 = sign((_e410 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_9426_ = vec3<f32>(0f, 0f, 0f);
        if (_e408.x > 0f) {
            let _e872 = vec3(_e867);
            let _e873 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e872);
            let _e874 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e872);
            let _e876 = vec3<f32>(_e869.x, 0f, 0f);
            let _e879 = textureSampleGrad(global_14, global_4, _e406, _e404.xy, _e404.zw);
            let _e882 = global_7.member_6[2u];
            if (_e882 > 0.5f) {
                if (_e882 > 1.5f) {
                    phi_9381_ = _e879.xw;
                } else {
                    phi_9381_ = _e879.xy;
                }
                let _e888 = phi_9381_;
                let _e890 = ((_e888 * 2f) - vec2<f32>(1f, 1f));
                phi_9382_ = vec3<f32>(_e890.x, _e890.y, sqrt(clamp((1f - dot(_e890, _e890)), 0f, 1f)));
            } else {
                phi_9382_ = ((_e879.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e902 = phi_9382_;
            let _e905 = global_7.member_4[2u];
            let _e907 = (_e902.xy * _e905);
            let _e912 = vec3<f32>(_e907.x, _e902.y, _e902.z);
            let _e922 = (vec3<f32>(dot(_e410, _e873), dot(_e410, _e874), dot(_e410, _e876)) + vec3<f32>(0f, 0f, 1f));
            let _e923 = (vec3<f32>(_e912.x, _e907.y, _e912.z) * vec3<f32>(-1f, -1f, 1f));
            let _e929 = (((_e922 * dot(_e922, _e923)) / vec3(_e922.z)) - _e923);
            phi_9426_ = ((((_e873 * _e929.x) + (_e874 * _e929.y)) + (_e876 * _e929.z)) * _e408.x);
        }
        let _e940 = phi_9426_;
        phi_9469_ = _e940;
        if (_e408.y > 0f) {
            let _e944 = vec3((_e864 > 1.5f));
            let _e945 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e944);
            let _e946 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e944);
            let _e948 = vec3<f32>(0f, _e869.y, 0f);
            let _e951 = textureSampleGrad(global_14, global_4, _e402, _e400.xy, _e400.zw);
            let _e954 = global_7.member_6[2u];
            if (_e954 > 0.5f) {
                if (_e954 > 1.5f) {
                    phi_9419_ = _e951.xw;
                } else {
                    phi_9419_ = _e951.xy;
                }
                let _e960 = phi_9419_;
                let _e962 = ((_e960 * 2f) - vec2<f32>(1f, 1f));
                phi_9420_ = vec3<f32>(_e962.x, _e962.y, sqrt(clamp((1f - dot(_e962, _e962)), 0f, 1f)));
            } else {
                phi_9420_ = ((_e951.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e974 = phi_9420_;
            let _e977 = global_7.member_4[2u];
            let _e979 = (_e974.xy * _e977);
            let _e984 = vec3<f32>(_e979.x, _e974.y, _e974.z);
            let _e994 = (vec3<f32>(dot(_e410, _e945), dot(_e410, _e946), dot(_e410, _e948)) + vec3<f32>(0f, 0f, 1f));
            let _e995 = (vec3<f32>(_e984.x, _e979.y, _e984.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1001 = (((_e994 * dot(_e994, _e995)) / vec3(_e994.z)) - _e995);
            phi_9469_ = (_e940 + ((((_e945 * _e1001.x) + (_e946 * _e1001.y)) + (_e948 * _e1001.z)) * _e408.y));
        }
        let _e1013 = phi_9469_;
        phi_9470_ = _e1013;
        if (_e408.z > 0f) {
            let _e1016 = vec3(_e867);
            let _e1017 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1016);
            let _e1018 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1016);
            let _e1020 = vec3<f32>(0f, 0f, _e869.z);
            let _e1023 = textureSampleGrad(global_14, global_4, _e398, _e396.xy, _e396.zw);
            let _e1026 = global_7.member_6[2u];
            if (_e1026 > 0.5f) {
                if (_e1026 > 1.5f) {
                    phi_9462_ = _e1023.xw;
                } else {
                    phi_9462_ = _e1023.xy;
                }
                let _e1032 = phi_9462_;
                let _e1034 = ((_e1032 * 2f) - vec2<f32>(1f, 1f));
                phi_9463_ = vec3<f32>(_e1034.x, _e1034.y, sqrt(clamp((1f - dot(_e1034, _e1034)), 0f, 1f)));
            } else {
                phi_9463_ = ((_e1023.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1046 = phi_9463_;
            let _e1049 = global_7.member_4[2u];
            let _e1051 = (_e1046.xy * _e1049);
            let _e1056 = vec3<f32>(_e1051.x, _e1046.y, _e1046.z);
            let _e1066 = (vec3<f32>(dot(_e410, _e1017), dot(_e410, _e1018), dot(_e410, _e1020)) + vec3<f32>(0f, 0f, 1f));
            let _e1067 = (vec3<f32>(_e1056.x, _e1051.y, _e1056.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1073 = (((_e1066 * dot(_e1066, _e1067)) / vec3(_e1066.z)) - _e1067);
            phi_9470_ = (_e1013 + ((((_e1017 * _e1073.x) + (_e1018 * _e1073.y)) + (_e1020 * _e1073.z)) * _e408.z));
        }
        let _e1085 = phi_9470_;
        let _e1086 = global_11;
        let _e1087 = global_12;
        let _e1088 = global_13;
        let _e1091 = cross(_e1086, _e1087);
        phi_9474_ = normalize(((mat3x3<f32>(cross(_e1087, _e1088), cross(_e1088, _e1086), _e1091) * _e1085) * select(1f, -1f, (dot(_e1091, _e1088) < 0f))));
    } else {
        phi_9475_ = _e856;
        if _e860 {
            let _e1099 = global_9;
            let _e1100 = _e1099.xyz;
            let _e1103 = (_e1100 - (_e856 * dot(_e856, _e1100)));
            phi_9476_ = _e856;
            if (dot(_e1103, _e1103) > 0.000000000001f) {
                let _e1106 = normalize(_e1103);
                let _e1109 = global_9[3u];
                let _e1113 = textureSample(global_14, global_4, _e254);
                let _e1116 = global_7.member_6[2u];
                if (_e1116 > 0.5f) {
                    if (_e1116 > 1.5f) {
                        phi_9314_ = _e1113.xw;
                    } else {
                        phi_9314_ = _e1113.xy;
                    }
                    let _e1122 = phi_9314_;
                    let _e1124 = ((_e1122 * 2f) - vec2<f32>(1f, 1f));
                    phi_9315_ = vec3<f32>(_e1124.x, _e1124.y, sqrt(clamp((1f - dot(_e1124, _e1124)), 0f, 1f)));
                } else {
                    phi_9315_ = ((_e1113.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1136 = phi_9315_;
                let _e1139 = global_7.member_4[2u];
                let _e1141 = (_e1136.xy * _e1139);
                phi_9476_ = normalize((((_e1106 * _e1141.x) + ((cross(_e856, _e1106) * select(1f, -1f, (_e1109 < 0f))) * _e1141.y)) + (_e856 * _e1136.z)));
            }
            let _e1152 = phi_9476_;
            phi_9475_ = _e1152;
        }
        let _e1154 = phi_9475_;
        phi_9474_ = _e1154;
    }
    let _e1156 = phi_9474_;
    let _e1159 = global_7.member_5[3u];
    let _e1160 = (_e1159 > 0.5f);
    if _e1160 {
        let _e1163 = global_7.member_1[2u];
        phi_9471_ = clamp(_e1163, 0f, 1f);
    } else {
        phi_9471_ = 0f;
    }
    let _e1166 = phi_9471_;
    phi_2926_ = _e1160;
    if _e1160 {
        let _e1167 = global_26;
        phi_2926_ = !(_e1167);
    }
    let _e1170 = phi_2926_;
    phi_10034_ = _e1156;
    if (_e1170 && (_e1166 <= 0f)) {
        phi_10034_ = -(_e1156);
    }
    let _e1175 = phi_10034_;
    let _e1177 = global.member_4;
    let _e1179 = normalize(_e1177.xyz);
    let _e1181 = global.member_6;
    let _e1182 = _e1181.xyz;
    let _e1183 = global_16;
    let _e1184 = (_e1182 - _e1183);
    let _e1185 = normalize(_e1184);
    let _e1187 = normalize((_e1179 + _e1185));
    let _e1188 = global_26;
    let _e1190 = (_e856 * select(-1f, 1f, _e1188));
    let _e1192 = global_27[0u];
    let _e1193 = (_e1192 > 0.5f);
    let _e1196 = global.member_5[3u];
    phi_10076_ = 1f;
    phi_10020_ = _e854;
    if ((_e1196 > 0.5f) && _e1193) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1202 = global.member_21[0u];
                let _e1203 = i32(_e1202);
                let _e1205 = global.member_20;
                let _e1210 = global.member_20[3u];
                let _e1211 = (dot(_e1205.xyz, _e1183) + _e1210);
                phi_9477_ = 0i;
                loop {
                    let _e1213 = phi_9477_;
                    local_23 = _e1213;
                    local_24 = _e1213;
                    local_25 = _e1213;
                    local_26 = _e1213;
                    local_27 = _e1213;
                    local_28 = _e1213;
                    local_30 = _e1213;
                    local_31 = _e1213;
                    local_32 = _e1213;
                    let _e1215 = (_e1213 < (_e1203 - 1i));
                    phi_5367_ = _e1215;
                    if _e1215 {
                        let _e1218 = global.member_16[_e1213];
                        phi_5367_ = (_e1211 > _e1218);
                    }
                    let _e1221 = phi_5367_;
                    if _e1221 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_9477_ = (_e1213 + 1i);
                    }
                }
                let _e1225 = local_23;
                let _e1227 = global.member_16[_e1225];
                if (_e1211 > _e1227) {
                    phi_9533_ = vec3<f32>(1f, 1f, 1f);
                    phi_9532_ = 1f;
                    break;
                }
                let _e1231 = local_24;
                let _e1233 = global.member_18[_e1231];
                let _e1235 = (_e1183 + (_e1190 * _e1233));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1239 = local_25;
                        let _e1241 = global.member_14[_e1239];
                        let _e1246 = (_e1241 * vec4<f32>(_e1235.x, _e1235.y, _e1235.z, 1f));
                        let _e1248 = (_e1246.x < 0f);
                        phi_5480_ = _e1248;
                        if !(_e1248) {
                            phi_5480_ = (_e1246.x > 1f);
                        }
                        let _e1252 = phi_5480_;
                        phi_5487_ = _e1252;
                        if !(_e1252) {
                            phi_5487_ = (_e1246.y < 0f);
                        }
                        let _e1257 = phi_5487_;
                        phi_5494_ = _e1257;
                        if !(_e1257) {
                            phi_5494_ = (_e1246.y > 1f);
                        }
                        let _e1262 = phi_5494_;
                        if _e1262 {
                            phi_9490_ = 1f;
                            break;
                        }
                        let _e1264 = local_26;
                        let _e1268 = local_27;
                        let _e1274 = global.member_23;
                        let _e1275 = _e1274.xy;
                        let _e1276 = (vec2<f32>(f32((_e1264 & 1i)), f32((_e1268 >> bitcast<u32>(1i)))) * _e1275);
                        let _e1281 = local_28;
                        let _e1283 = global.member_19[_e1281];
                        let _e1284 = (min(_e1246.z, 1f) - _e1283);
                        let _e1287 = global.member_22;
                        let _e1288 = _e1287.xy;
                        let _e1289 = (_e1288 * 0.5f);
                        let _e1291 = (_e1276 + (_e1246.xy * _e1275));
                        let _e1292 = (_e1276 + _e1289);
                        let _e1294 = ((_e1276 + _e1275) - _e1289);
                        let _e1299 = vec4<f32>(_e1292.x, _e1292.y, _e1294.x, _e1294.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1303 = global.member_22[2u];
                                let _e1304 = i32(_e1303);
                                if (_e1304 <= 0i) {
                                    let _e1308 = clamp(_e1291, _e1299.xy, _e1299.zw);
                                    let _e1313 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1308.x, _e1308.y, _e1284).xy, _e1284);
                                    phi_9489_ = _e1313;
                                    break;
                                }
                                let _e1315 = ((_e1291 / _e1288) + vec2<f32>(0.5f, 0.5f));
                                let _e1316 = floor(_e1315);
                                let _e1317 = (_e1315 - _e1316);
                                let _e1319 = (_e1304 == 1i);
                                if _e1319 {
                                    let _e1320 = (_e1317 * 2f);
                                    local_18[0i] = (vec2<f32>(3f, 3f) - _e1320);
                                    local_18[1i] = (vec2<f32>(1f, 1f) + _e1320);
                                    let _e1326 = local_18[0i];
                                    local_19[0i] = (((vec2<f32>(2f, 2f) - _e1317) / _e1326) - vec2<f32>(1f, 1f));
                                    let _e1330 = local_18[1i];
                                    local_19[1i] = ((_e1317 / _e1330) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1334 = (_e1317 * 3f);
                                    local_18[0i] = (vec2<f32>(4f, 4f) - _e1334);
                                    local_18[1i] = vec2<f32>(7f, 7f);
                                    local_18[2i] = (vec2<f32>(1f, 1f) + _e1334);
                                    let _e1342 = local_18[0i];
                                    local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1317 * 2f)) / _e1342) - vec2<f32>(2f, 2f));
                                    let _e1347 = local_18[1i];
                                    local_19[1i] = ((vec2<f32>(3f, 3f) + _e1317) / _e1347);
                                    let _e1350 = local_18[2i];
                                    local_19[2i] = ((_e1317 / _e1350) + vec2<f32>(2f, 2f));
                                }
                                let _e1355 = select(3i, 2i, _e1319);
                                phi_9482_ = 0f;
                                phi_9479_ = 0i;
                                loop {
                                    let _e1357 = phi_9482_;
                                    let _e1359 = phi_9479_;
                                    local_29 = _e1357;
                                    if (_e1359 < _e1355) {
                                        phi_9488_ = _e1357;
                                        phi_9485_ = 0i;
                                        loop {
                                            let _e1362 = phi_9488_;
                                            let _e1364 = phi_9485_;
                                            local_43 = _e1362;
                                            if (_e1364 < _e1355) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1368 = local_19[_e1364][0u];
                                                let _e1371 = local_19[_e1359][1u];
                                                let _e1377 = clamp((_e1288 * ((_e1316 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1368, _e1371))), _e1299.xy, _e1299.zw);
                                                let _e1380 = local_18[_e1364][0u];
                                                let _e1383 = local_18[_e1359][1u];
                                                let _e1389 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1377.x, _e1377.y, _e1284).xy, _e1284);
                                                phi_9488_ = (_e1362 + ((_e1380 * _e1383) * _e1389));
                                                phi_9485_ = (_e1364 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e3526 = local_43;
                                        phi_9482_ = _e3526;
                                        phi_9479_ = (_e1359 + 1i);
                                    }
                                }
                                let _e1395 = local_29;
                                phi_9489_ = (_e1395 * select(0.0069444445f, 0.0625f, _e1319));
                                break;
                            }
                        }
                        let _e1398 = phi_9489_;
                        phi_9490_ = _e1398;
                        break;
                    }
                }
                let _e1400 = phi_9490_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1402 = local_30;
                let _e1404 = local_20[_e1402];
                let _e1407 = local_31;
                let _e1409 = global.member_17[_e1407];
                phi_9530_ = _e1400;
                phi_9527_ = _e1404;
                if (_e1211 > _e1409) {
                    let _e1413 = ((_e1211 - _e1409) / (_e1227 - _e1409));
                    let _e1415 = local_32;
                    let _e1416 = (_e1415 + 1i);
                    if (_e1416 < _e1203) {
                        let _e1420 = global.member_18[_e1416];
                        let _e1422 = (_e1183 + (_e1190 * _e1420));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1426 = global.member_14[_e1416];
                                let _e1431 = (_e1426 * vec4<f32>(_e1422.x, _e1422.y, _e1422.z, 1f));
                                let _e1433 = (_e1431.x < 0f);
                                phi_5767_ = _e1433;
                                if !(_e1433) {
                                    phi_5767_ = (_e1431.x > 1f);
                                }
                                let _e1437 = phi_5767_;
                                phi_5774_ = _e1437;
                                if !(_e1437) {
                                    phi_5774_ = (_e1431.y < 0f);
                                }
                                let _e1442 = phi_5774_;
                                phi_5781_ = _e1442;
                                if !(_e1442) {
                                    phi_5781_ = (_e1431.y > 1f);
                                }
                                let _e1447 = phi_5781_;
                                if _e1447 {
                                    phi_9510_ = 1f;
                                    break;
                                }
                                let _e1455 = global.member_23;
                                let _e1456 = _e1455.xy;
                                let _e1457 = (vec2<f32>(f32((_e1416 & 1i)), f32((_e1416 >> bitcast<u32>(1i)))) * _e1456);
                                let _e1462 = global.member_19[_e1416];
                                let _e1463 = (min(_e1431.z, 1f) - _e1462);
                                let _e1466 = global.member_22;
                                let _e1467 = _e1466.xy;
                                let _e1468 = (_e1467 * 0.5f);
                                let _e1470 = (_e1457 + (_e1431.xy * _e1456));
                                let _e1471 = (_e1457 + _e1468);
                                let _e1473 = ((_e1457 + _e1456) - _e1468);
                                let _e1478 = vec4<f32>(_e1471.x, _e1471.y, _e1473.x, _e1473.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1482 = global.member_22[2u];
                                        let _e1483 = i32(_e1482);
                                        if (_e1483 <= 0i) {
                                            let _e1487 = clamp(_e1470, _e1478.xy, _e1478.zw);
                                            let _e1492 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1487.x, _e1487.y, _e1463).xy, _e1463);
                                            phi_9509_ = _e1492;
                                            break;
                                        }
                                        let _e1494 = ((_e1470 / _e1467) + vec2<f32>(0.5f, 0.5f));
                                        let _e1495 = floor(_e1494);
                                        let _e1496 = (_e1494 - _e1495);
                                        let _e1498 = (_e1483 == 1i);
                                        if _e1498 {
                                            let _e1499 = (_e1496 * 2f);
                                            local_16[0i] = (vec2<f32>(3f, 3f) - _e1499);
                                            local_16[1i] = (vec2<f32>(1f, 1f) + _e1499);
                                            let _e1505 = local_16[0i];
                                            local_17[0i] = (((vec2<f32>(2f, 2f) - _e1496) / _e1505) - vec2<f32>(1f, 1f));
                                            let _e1509 = local_16[1i];
                                            local_17[1i] = ((_e1496 / _e1509) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1513 = (_e1496 * 3f);
                                            local_16[0i] = (vec2<f32>(4f, 4f) - _e1513);
                                            local_16[1i] = vec2<f32>(7f, 7f);
                                            local_16[2i] = (vec2<f32>(1f, 1f) + _e1513);
                                            let _e1521 = local_16[0i];
                                            local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1496 * 2f)) / _e1521) - vec2<f32>(2f, 2f));
                                            let _e1526 = local_16[1i];
                                            local_17[1i] = ((vec2<f32>(3f, 3f) + _e1496) / _e1526);
                                            let _e1529 = local_16[2i];
                                            local_17[2i] = ((_e1496 / _e1529) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1534 = select(3i, 2i, _e1498);
                                        phi_9502_ = 0f;
                                        phi_9499_ = 0i;
                                        loop {
                                            let _e1536 = phi_9502_;
                                            let _e1538 = phi_9499_;
                                            local_33 = _e1536;
                                            if (_e1538 < _e1534) {
                                                phi_9508_ = _e1536;
                                                phi_9505_ = 0i;
                                                loop {
                                                    let _e1541 = phi_9508_;
                                                    let _e1543 = phi_9505_;
                                                    local_44 = _e1541;
                                                    if (_e1543 < _e1534) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1547 = local_17[_e1543][0u];
                                                        let _e1550 = local_17[_e1538][1u];
                                                        let _e1556 = clamp((_e1467 * ((_e1495 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1547, _e1550))), _e1478.xy, _e1478.zw);
                                                        let _e1559 = local_16[_e1543][0u];
                                                        let _e1562 = local_16[_e1538][1u];
                                                        let _e1568 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1556.x, _e1556.y, _e1463).xy, _e1463);
                                                        phi_9508_ = (_e1541 + ((_e1559 * _e1562) * _e1568));
                                                        phi_9505_ = (_e1543 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3541 = local_44;
                                                phi_9502_ = _e3541;
                                                phi_9499_ = (_e1538 + 1i);
                                            }
                                        }
                                        let _e1574 = local_33;
                                        phi_9509_ = (_e1574 * select(0.0069444445f, 0.0625f, _e1498));
                                        break;
                                    }
                                }
                                let _e1577 = phi_9509_;
                                phi_9510_ = _e1577;
                                break;
                            }
                        }
                        let _e1579 = phi_9510_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1582 = local_21[_e1416];
                        phi_9531_ = mix(_e1400, _e1579, _e1413);
                        phi_9528_ = mix(_e1404, _e1582, vec3(_e1413));
                    } else {
                        phi_9531_ = mix(_e1400, 1f, _e1413);
                        phi_9528_ = _e1404;
                    }
                    let _e1587 = phi_9531_;
                    let _e1589 = phi_9528_;
                    phi_9530_ = _e1587;
                    phi_9527_ = _e1589;
                }
                let _e1591 = phi_9530_;
                let _e1593 = phi_9527_;
                let _e1596 = global.member_22[3u];
                phi_9533_ = select(vec3<f32>(1f, 1f, 1f), _e1593, vec3((_e1596 > 0.5f)));
                phi_9532_ = _e1591;
                break;
            }
        }
        let _e1601 = phi_9533_;
        let _e1603 = phi_9532_;
        phi_10076_ = _e1603;
        phi_10020_ = (_e854 * _e1601);
    }
    let _e1606 = phi_10076_;
    let _e1608 = phi_10020_;
    let _e1610 = global.member_5;
    let _e1614 = global.member_4[3u];
    let _e1615 = (_e1610.xyz * _e1614);
    let _e1618 = global_7.member_6[3u];
    let _e1619 = (_e1618 > 0.5f);
    if _e1619 {
        phi_9863_ = 1f;
    } else {
        let _e1622 = global_7.member_4[3u];
        if _e258 {
            phi_9786_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e408.x > 0f) {
                let _e1627 = textureSampleGrad(global_22, global_4, _e406, _e404.xy, _e404.zw);
                phi_9786_ = (_e1627 * _e408.x);
            }
            let _e1630 = phi_9786_;
            phi_9860_ = _e1630;
            if (_e408.y > 0f) {
                let _e1635 = textureSampleGrad(global_22, global_4, _e402, _e400.xy, _e400.zw);
                phi_9860_ = (_e1630 + (_e1635 * _e408.y));
            }
            let _e1639 = phi_9860_;
            phi_9861_ = _e1639;
            if (_e408.z > 0f) {
                let _e1644 = textureSampleGrad(global_22, global_4, _e398, _e396.xy, _e396.zw);
                phi_9861_ = (_e1639 + (_e1644 * _e408.z));
            }
            let _e1648 = phi_9861_;
            phi_9862_ = _e1648;
        } else {
            let _e1649 = textureSample(global_22, global_4, _e254);
            phi_9862_ = _e1649;
        }
        let _e1651 = phi_9862_;
        phi_9863_ = (1f + (_e1622 * (_e1651.x - 1f)));
    }
    let _e1657 = phi_9863_;
    let _e1659 = global_9[3u];
    let _e1660 = abs(_e1659);
    phi_10174_ = _e1657;
    if (_e1660 > 0f) {
        phi_10174_ = (_e1657 * min(_e1660, 1f));
    }
    let _e1665 = phi_10174_;
    if !(_e1160) {
        let _e1667 = dot(_e1175, _e1179);
        let _e1674 = global_7.member_1[3u];
        let _e1678 = global_7.member_1[2u];
        let _e1685 = global.member_29[0u];
        if (_e1685 > 0.5f) {
            let _e1688 = global.member_29;
            let _e1695 = ((_e1688.z * _e1175.x) - (_e1688.w * _e1175.z));
            let _e1699 = ((_e1688.w * _e1175.x) + (_e1688.z * _e1175.z));
            let _e1703 = (1.092548f * _e1695);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1175.y), (0.488603f * _e1699), (0.488603f * _e1695), (_e1703 * _e1175.y), ((1.092548f * _e1175.y) * _e1699), (0.315392f * (((3f * _e1699) * _e1699) - 1f)), (_e1703 * _e1699), (0.546274f * ((_e1695 * _e1695) - (_e1175.y * _e1175.y))));
            phi_10323_ = vec3<f32>(0f, 0f, 0f);
            phi_10322_ = 0i;
            loop {
                let _e1718 = phi_10323_;
                let _e1720 = phi_10322_;
                local_34 = _e1718;
                if (_e1720 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1724 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e1720, 0i)), 0i);
                    let _e1727 = local_15[_e1720];
                    phi_10323_ = (_e1718 + (_e1724.xyz * _e1727));
                    phi_10322_ = (_e1720 + 1i);
                }
            }
            let _e1732 = local_34;
            let _e1736 = global.member_29[1u];
            phi_10324_ = (max(_e1732, vec3<f32>(0f, 0f, 0f)) * _e1736);
        } else {
            let _e1739 = global.member_9;
            let _e1742 = global.member_8;
            let _e1751 = global.member_8[3u];
            phi_10324_ = (mix(_e1739.xyz, _e1742.xyz, vec3(((_e1175.y * 0.5f) + 0.5f))) * _e1751);
        }
        let _e1754 = phi_10324_;
        let _e1760 = ((_e1608 * ((_e1754 * _e1665) + ((_e1615 * max(_e1667, 0f)) * _e1606))) + ((_e1615 * ((pow(max(dot(_e1175, _e1187), 0f), _e1674) * _e1678) * step(0f, _e1667))) * _e1606));
        let _e1763 = global.member_13[3u];
        phi_10333_ = _e1760;
        if (_e1763 > 0.5f) {
            let _e1766 = global.member_11;
            let _e1771 = global.member_11[3u];
            let _e1773 = global_19;
            let _e1776 = global.member_12;
            let _e1781 = global.member_13;
            let _e1784 = clamp(floor((_e1773.xy * _e1776.xy)), vec2<f32>(0f, 0f), (_e1781.xy - vec2<f32>(1f, 1f)));
            let _e1789 = global.member_12[2u];
            let _e1793 = global.member_12[3u];
            let _e1798 = global.member_13[2u];
            let _e1803 = global.member_13[1u];
            let _e1809 = global.member_13[0u];
            let _e1813 = u32(((((clamp(floor(((log2(max((dot(_e1766.xyz, _e1183) + _e1771), 0.000001f)) * _e1789) + _e1793)), 0f, (_e1798 - 1f)) * _e1803) + _e1784.y) * _e1809) + _e1784.x));
            let _e1820 = global_20.member[(_e1813 >> bitcast<u32>(2i))][(_e1813 & 3u)];
            let _e1821 = (_e1820 & 65535u);
            phi_10334_ = _e1760;
            phi_10331_ = _e1821;
            loop {
                let _e1825 = phi_10334_;
                let _e1827 = phi_10331_;
                local_48 = _e1825;
                if (_e1827 < (_e1821 + (_e1820 >> bitcast<u32>(16i)))) {
                    let _e1830 = (_e1827 / 3u);
                    let _e1837 = global_21.member[(_e1830 >> bitcast<u32>(2i))][(_e1830 & 3u)];
                    let _e1843 = ((_e1837 >> bitcast<u32>(((_e1827 - (_e1830 * 3u)) * 10u))) & 1023u);
                    let _e1846 = global_15.member[_e1843];
                    let _e1848 = (_e1846.xyz - _e1183);
                    let _e1849 = dot(_e1848, _e1848);
                    let _e1851 = (_e1849 * _e1846.w);
                    let _e1854 = clamp((1f - (_e1851 * _e1851)), 0f, 1f);
                    let _e1857 = (_e1848 * inverseSqrt(max(_e1849, 0.00000001f)));
                    let _e1860 = global_17.member[_e1843];
                    let _e1863 = global_18.member[_e1843];
                    let _e1871 = clamp(((dot(-(_e1857), _e1863.xyz) * _e1860.w) + _e1863.w), 0f, 1f);
                    let _e1878 = (_e1860.xyz * ((((_e1854 * _e1854) * _e1871) * _e1871) / max(_e1849, 0.0001f)));
                    phi_10557_ = _e1878;
                    if _e1193 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1882 = global.member_21[2u];
                                let _e1883 = u32(_e1882);
                                if (_e1843 < _e1883) {
                                    let _e1887 = global.member_26[_e1843];
                                    let _e1890 = global.member_15[_e1843];
                                    let _e1899 = (_e1887.z * max((_e1890 * vec4<f32>(_e1183.x, _e1183.y, _e1183.z, 1f)).w, 0f));
                                    let _e1902 = global.member_25[0u];
                                    let _e1908 = global.member_25[1u];
                                    let _e1911 = ((_e1183 + (_e1190 * (_e1899 * _e1902))) + (_e1857 * (_e1899 * _e1908)));
                                    let _e1916 = (_e1890 * vec4<f32>(_e1911.x, _e1911.y, _e1911.z, 1f));
                                    if (_e1916.w <= 0f) {
                                        phi_10503_ = 1f;
                                        break;
                                    }
                                    let _e1921 = (_e1916.xyz / vec3(_e1916.w));
                                    let _e1923 = (_e1921.x < 0f);
                                    phi_6483_ = _e1923;
                                    if !(_e1923) {
                                        phi_6483_ = (_e1921.x > 1f);
                                    }
                                    let _e1927 = phi_6483_;
                                    phi_6490_ = _e1927;
                                    if !(_e1927) {
                                        phi_6490_ = (_e1921.y < 0f);
                                    }
                                    let _e1932 = phi_6490_;
                                    phi_6497_ = _e1932;
                                    if !(_e1932) {
                                        phi_6497_ = (_e1921.y > 1f);
                                    }
                                    let _e1937 = phi_6497_;
                                    phi_6504_ = _e1937;
                                    if !(_e1937) {
                                        phi_6504_ = (_e1921.z > 1f);
                                    }
                                    let _e1942 = phi_6504_;
                                    if _e1942 {
                                        phi_10503_ = 1f;
                                        break;
                                    }
                                    let _e1945 = _e1887.xy;
                                    let _e1947 = global.member_23;
                                    let _e1948 = _e1947.zw;
                                    let _e1950 = global.member_22;
                                    let _e1951 = _e1950.xy;
                                    let _e1952 = (_e1951 * 0.5f);
                                    let _e1954 = (_e1945 + (_e1921.xy * _e1948));
                                    let _e1955 = (_e1945 + _e1952);
                                    let _e1957 = ((_e1945 + _e1948) - _e1952);
                                    let _e1962 = vec4<f32>(_e1955.x, _e1955.y, _e1957.x, _e1957.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e1966 = global.member_22[2u];
                                            let _e1967 = i32(_e1966);
                                            if (_e1967 <= 0i) {
                                                let _e1971 = clamp(_e1954, _e1962.xy, _e1962.zw);
                                                let _e1976 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1971.x, _e1971.y, _e1921.z).xy, _e1921.z);
                                                phi_10502_ = _e1976;
                                                break;
                                            }
                                            let _e1978 = ((_e1954 / _e1951) + vec2<f32>(0.5f, 0.5f));
                                            let _e1979 = floor(_e1978);
                                            let _e1980 = (_e1978 - _e1979);
                                            let _e1982 = (_e1967 == 1i);
                                            if _e1982 {
                                                let _e1983 = (_e1980 * 2f);
                                                local_11[0i] = (vec2<f32>(3f, 3f) - _e1983);
                                                local_11[1i] = (vec2<f32>(1f, 1f) + _e1983);
                                                let _e1989 = local_11[0i];
                                                local_12[0i] = (((vec2<f32>(2f, 2f) - _e1980) / _e1989) - vec2<f32>(1f, 1f));
                                                let _e1993 = local_11[1i];
                                                local_12[1i] = ((_e1980 / _e1993) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e1997 = (_e1980 * 3f);
                                                local_11[0i] = (vec2<f32>(4f, 4f) - _e1997);
                                                local_11[1i] = vec2<f32>(7f, 7f);
                                                local_11[2i] = (vec2<f32>(1f, 1f) + _e1997);
                                                let _e2005 = local_11[0i];
                                                local_12[0i] = (((vec2<f32>(3f, 3f) - (_e1980 * 2f)) / _e2005) - vec2<f32>(2f, 2f));
                                                let _e2010 = local_11[1i];
                                                local_12[1i] = ((vec2<f32>(3f, 3f) + _e1980) / _e2010);
                                                let _e2013 = local_11[2i];
                                                local_12[2i] = ((_e1980 / _e2013) + vec2<f32>(2f, 2f));
                                            }
                                            let _e2018 = select(3i, 2i, _e1982);
                                            phi_10495_ = 0f;
                                            phi_10492_ = 0i;
                                            loop {
                                                let _e2020 = phi_10495_;
                                                let _e2022 = phi_10492_;
                                                local_35 = _e2020;
                                                if (_e2022 < _e2018) {
                                                    phi_10501_ = _e2020;
                                                    phi_10498_ = 0i;
                                                    loop {
                                                        let _e2025 = phi_10501_;
                                                        let _e2027 = phi_10498_;
                                                        local_46 = _e2025;
                                                        if (_e2027 < _e2018) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e2031 = local_12[_e2027][0u];
                                                            let _e2034 = local_12[_e2022][1u];
                                                            let _e2040 = clamp((_e1951 * ((_e1979 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2031, _e2034))), _e1962.xy, _e1962.zw);
                                                            let _e2043 = local_11[_e2027][0u];
                                                            let _e2046 = local_11[_e2022][1u];
                                                            let _e2052 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2040.x, _e2040.y, _e1921.z).xy, _e1921.z);
                                                            phi_10501_ = (_e2025 + ((_e2043 * _e2046) * _e2052));
                                                            phi_10498_ = (_e2027 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3576 = local_46;
                                                    phi_10495_ = _e3576;
                                                    phi_10492_ = (_e2022 + 1i);
                                                }
                                            }
                                            let _e2058 = local_35;
                                            phi_10502_ = (_e2058 * select(0.0069444445f, 0.0625f, _e1982));
                                            break;
                                        }
                                    }
                                    let _e2061 = phi_10502_;
                                    phi_10503_ = _e2061;
                                    break;
                                }
                                let _e2062 = (_e1843 - _e1883);
                                let _e2065 = global.member_21[3u];
                                if (_e2062 >= u32(_e2065)) {
                                    phi_10503_ = 1f;
                                    break;
                                }
                                let _e2070 = global.member_27[_e2062];
                                let _e2073 = global.member_28[_e2062];
                                let _e2075 = _e2070.xyz;
                                let _e2078 = (_e2070.w * length((_e1183 - _e2075)));
                                let _e2081 = global.member_25[0u];
                                let _e2087 = global.member_25[1u];
                                let _e2091 = (((_e1183 + (_e1190 * (_e2078 * _e2081))) + (_e1857 * (_e2078 * _e2087))) - _e2075);
                                let _e2092 = abs(_e2091);
                                let _e2095 = (_e2092.x >= _e2092.y);
                                phi_6574_ = _e2095;
                                if _e2095 {
                                    phi_6574_ = (_e2092.x >= _e2092.z);
                                }
                                let _e2099 = phi_6574_;
                                if _e2099 {
                                    phi_10479_ = select(1i, 0i, (_e2091.x > 0f));
                                    phi_10477_ = _e2092.x;
                                } else {
                                    let _e2104 = (_e2092.y >= _e2092.z);
                                    if _e2104 {
                                        phi_10480_ = select(3i, 2i, (_e2091.y > 0f));
                                    } else {
                                        phi_10480_ = select(5i, 4i, (_e2091.z > 0f));
                                    }
                                    let _e2112 = phi_10480_;
                                    phi_10479_ = _e2112;
                                    phi_10477_ = select(_e2092.z, _e2092.y, _e2104);
                                }
                                let _e2115 = phi_10479_;
                                let _e2117 = phi_10477_;
                                if (_e2117 <= 0f) {
                                    phi_10503_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2120 = local_13[_e2115];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2123 = local_14[_e2115];
                                let _e2128 = global.member_24[2u];
                                let _e2131 = (vec2<f32>(dot(_e2091, _e2120), dot(_e2091, _e2123)) / vec2((_e2117 * _e2128)));
                                let _e2135 = (_e2073.z + (_e2073.w / _e2117));
                                if (_e2135 > 1f) {
                                    phi_10503_ = 1f;
                                    break;
                                }
                                let _e2150 = global.member_24;
                                let _e2151 = _e2150.xy;
                                let _e2153 = (_e2073.xy + (vec2<f32>(f32((_e2115 - (i32(floor((f32(_e2115) / f32(3i)))) * 3i))), f32((_e2115 / 3i))) * _e2151));
                                let _e2162 = global.member_22;
                                let _e2163 = _e2162.xy;
                                let _e2164 = (_e2163 * 0.5f);
                                let _e2166 = (_e2153 + (vec2<f32>((0.5f + (0.5f * _e2131.x)), (0.5f - (0.5f * _e2131.y))) * _e2151));
                                let _e2167 = (_e2153 + _e2164);
                                let _e2169 = ((_e2153 + _e2151) - _e2164);
                                let _e2174 = vec4<f32>(_e2167.x, _e2167.y, _e2169.x, _e2169.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2178 = global.member_22[2u];
                                        let _e2179 = i32(_e2178);
                                        if (_e2179 <= 0i) {
                                            let _e2183 = clamp(_e2166, _e2174.xy, _e2174.zw);
                                            let _e2188 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2183.x, _e2183.y, _e2135).xy, _e2135);
                                            phi_10491_ = _e2188;
                                            break;
                                        }
                                        let _e2190 = ((_e2166 / _e2163) + vec2<f32>(0.5f, 0.5f));
                                        let _e2191 = floor(_e2190);
                                        let _e2192 = (_e2190 - _e2191);
                                        let _e2194 = (_e2179 == 1i);
                                        if _e2194 {
                                            let _e2195 = (_e2192 * 2f);
                                            local_9[0i] = (vec2<f32>(3f, 3f) - _e2195);
                                            local_9[1i] = (vec2<f32>(1f, 1f) + _e2195);
                                            let _e2201 = local_9[0i];
                                            local_10[0i] = (((vec2<f32>(2f, 2f) - _e2192) / _e2201) - vec2<f32>(1f, 1f));
                                            let _e2205 = local_9[1i];
                                            local_10[1i] = ((_e2192 / _e2205) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2209 = (_e2192 * 3f);
                                            local_9[0i] = (vec2<f32>(4f, 4f) - _e2209);
                                            local_9[1i] = vec2<f32>(7f, 7f);
                                            local_9[2i] = (vec2<f32>(1f, 1f) + _e2209);
                                            let _e2217 = local_9[0i];
                                            local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2192 * 2f)) / _e2217) - vec2<f32>(2f, 2f));
                                            let _e2222 = local_9[1i];
                                            local_10[1i] = ((vec2<f32>(3f, 3f) + _e2192) / _e2222);
                                            let _e2225 = local_9[2i];
                                            local_10[2i] = ((_e2192 / _e2225) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2230 = select(3i, 2i, _e2194);
                                        phi_10484_ = 0f;
                                        phi_10481_ = 0i;
                                        loop {
                                            let _e2232 = phi_10484_;
                                            let _e2234 = phi_10481_;
                                            local_36 = _e2232;
                                            if (_e2234 < _e2230) {
                                                phi_10490_ = _e2232;
                                                phi_10487_ = 0i;
                                                loop {
                                                    let _e2237 = phi_10490_;
                                                    let _e2239 = phi_10487_;
                                                    local_47 = _e2237;
                                                    if (_e2239 < _e2230) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2243 = local_10[_e2239][0u];
                                                        let _e2246 = local_10[_e2234][1u];
                                                        let _e2252 = clamp((_e2163 * ((_e2191 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2243, _e2246))), _e2174.xy, _e2174.zw);
                                                        let _e2255 = local_9[_e2239][0u];
                                                        let _e2258 = local_9[_e2234][1u];
                                                        let _e2264 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2252.x, _e2252.y, _e2135).xy, _e2135);
                                                        phi_10490_ = (_e2237 + ((_e2255 * _e2258) * _e2264));
                                                        phi_10487_ = (_e2239 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3588 = local_47;
                                                phi_10484_ = _e3588;
                                                phi_10481_ = (_e2234 + 1i);
                                            }
                                        }
                                        let _e2270 = local_36;
                                        phi_10491_ = (_e2270 * select(0.0069444445f, 0.0625f, _e2194));
                                        break;
                                    }
                                }
                                let _e2273 = phi_10491_;
                                phi_10503_ = _e2273;
                                break;
                            }
                        }
                        let _e2275 = phi_10503_;
                        phi_10557_ = (_e1878 * _e2275);
                    }
                    let _e2278 = phi_10557_;
                    let _e2279 = dot(_e1175, _e1857);
                    local_45 = (_e1825 + (((_e1608 * max(_e2279, 0f)) * _e2278) + (_e2278 * ((pow(max(dot(_e1175, normalize((_e1857 + _e1185))), 0f), _e1674) * _e1678) * step(0f, _e2279)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3568 = local_45;
                    phi_10334_ = _e3568;
                    phi_10331_ = (_e1827 + bitcast<u32>(1i));
                }
            }
            let _e3598 = local_48;
            phi_10333_ = _e3598;
        }
        let _e2297 = phi_10333_;
        phi_10332_ = _e2297;
    } else {
        if _e258 {
            phi_9893_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e408.x > 0f) {
                let _e2302 = textureSampleGrad(global_28, global_4, _e406, _e404.xy, _e404.zw);
                phi_9893_ = (_e2302 * _e408.x);
            }
            let _e2305 = phi_9893_;
            phi_9907_ = _e2305;
            if (_e408.y > 0f) {
                let _e2310 = textureSampleGrad(global_28, global_4, _e402, _e400.xy, _e400.zw);
                phi_9907_ = (_e2305 + (_e2310 * _e408.y));
            }
            let _e2314 = phi_9907_;
            phi_9908_ = _e2314;
            if (_e408.z > 0f) {
                let _e2319 = textureSampleGrad(global_28, global_4, _e398, _e396.xy, _e396.zw);
                phi_9908_ = (_e2314 + (_e2319 * _e408.z));
            }
            let _e2323 = phi_9908_;
            phi_9909_ = _e2323;
        } else {
            let _e2324 = textureSample(global_28, global_4, _e254);
            phi_9909_ = _e2324;
        }
        let _e2326 = phi_9909_;
        let _e2329 = global_7.member_4[0u];
        let _e2332 = clamp((_e2329 * _e2326.z), 0f, 1f);
        let _e2335 = global_7.member_4[1u];
        let _e2338 = clamp((_e2335 * _e2326.y), 0.045f, 1f);
        phi_10025_ = _e2332;
        phi_10012_ = _e2338;
        if (_e852 > 0f) {
            phi_10025_ = mix(_e2332, _e850.y, _e852);
            phi_10012_ = mix(_e2338, max(_e850.x, 0.045f), _e852);
        }
        let _e2346 = phi_10025_;
        let _e2348 = phi_10012_;
        let _e2349 = (_e2348 * _e2348);
        let _e2351 = (_e1608 * (1f - _e2346));
        let _e2353 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1608, vec3(_e2346));
        let _e2354 = (_e1166 > 0f);
        phi_10061_ = _e1175;
        if _e2354 {
            let _e2355 = dpdx(_e1183);
            let _e2356 = dpdy(_e1183);
            let _e2357 = cross(_e2355, _e2356);
            phi_10062_ = _e1175;
            if (dot(_e2357, _e2357) > 0.00000000000000000001f) {
                phi_10062_ = normalize(((normalize(_e2357) * select(1f, -1f, (dot(_e2357, _e1185) < 0f))) + (_e1175 - _e856)));
            }
            let _e2369 = phi_10062_;
            phi_10061_ = _e2369;
        }
        let _e2371 = phi_10061_;
        let _e2373 = max(dot(_e2371, _e1185), 0.0001f);
        let _e2376 = dot(_e2371, _e1179);
        let _e2377 = clamp(_e2376, 0f, 1f);
        let _e2379 = clamp(dot(_e2371, _e1187), 0f, 1f);
        let _e2381 = clamp(dot(_e1185, _e1187), 0f, 1f);
        phi_10066_ = _e2373;
        phi_10065_ = _e2381;
        if _e2354 {
            phi_10066_ = max(_e2373, 0.5f);
            phi_10065_ = max(_e2381, 0.5f);
        }
        let _e2385 = phi_10066_;
        let _e2387 = phi_10065_;
        let _e2390 = (vec3<f32>(1f, 1f, 1f) - _e2353);
        let _e2392 = (_e2353 + (_e2390 * pow((1f - _e2387), 5f)));
        let _e2393 = (_e2349 * _e2349);
        let _e2395 = (_e2393 - 1f);
        let _e2397 = (((_e2379 * _e2379) * _e2395) + 1f);
        let _e2402 = (1f - _e2393);
        let _e2405 = sqrt((((_e2385 * _e2385) * _e2402) + _e2393));
        let _e2424 = ((((((vec3<f32>(1f, 1f, 1f) - _e2392) * _e2351) * clamp(dot(_e1175, _e1179), 0f, 1f)) + (((_e2392 * ((_e2393 / ((3.1415927f * _e2397) * _e2397)) * (0.5f / max(((_e2377 * _e2405) + (_e2385 * sqrt((((_e2377 * _e2377) * _e2402) + _e2393)))), 0.00001f)))) * 3.1415927f) * _e2377)) * _e1615) * _e1606);
        phi_10188_ = _e2424;
        if _e2354 {
            phi_10188_ = (_e2424 + (((((_e2351 * _e1615) * _e1606) * _e1166) * clamp(-(_e2376), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1185), _e1179), 0f, 1f), 3f)))));
        }
        let _e2440 = phi_10188_;
        let _e2443 = global.member_29[0u];
        if (_e2443 > 0.5f) {
            let _e2449 = textureSample(global_5, global_6, (((vec2<f32>(_e2385, _e2348) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2452 = global.member_29;
            let _e2459 = ((_e2452.z * _e1175.x) - (_e2452.w * _e1175.z));
            let _e2463 = ((_e2452.w * _e1175.x) + (_e2452.z * _e1175.z));
            let _e2467 = (1.092548f * _e2459);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1175.y), (0.488603f * _e2463), (0.488603f * _e2459), (_e2467 * _e1175.y), ((1.092548f * _e1175.y) * _e2463), (0.315392f * (((3f * _e2463) * _e2463) - 1f)), (_e2467 * _e2463), (0.546274f * ((_e2459 * _e2459) - (_e1175.y * _e1175.y))));
            phi_10092_ = vec3<f32>(0f, 0f, 0f);
            phi_10091_ = 0i;
            loop {
                let _e2482 = phi_10092_;
                let _e2484 = phi_10091_;
                local_37 = _e2482;
                if (_e2484 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2488 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e2484, 0i)), 0i);
                    let _e2491 = local_8[_e2484];
                    phi_10092_ = (_e2482 + (_e2488.xyz * _e2491));
                    phi_10091_ = (_e2484 + 1i);
                }
            }
            let _e2496 = local_37;
            let _e2500 = global.member_29[1u];
            let _e2503 = reflect(-(_e1185), _e2371);
            let _e2520 = vec2<f32>(((atan2(((_e2452.z * _e2503.x) - (_e2452.w * _e2503.z)), -(((_e2452.w * _e2503.x) + (_e2452.z * _e2503.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2503.y, -1f, 1f)) * 0.31830987f));
            let _e2521 = (_e2348 * 5f);
            let _e2523 = min(i32(_e2521), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2525 = local_6[_e2523];
            let _e2529 = ((_e2520 * vec2<f32>(_e2525.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2530 = floor(_e2529);
            let _e2531 = (_e2529 - _e2530);
            let _e2533 = i32(_e2530.x);
            let _e2535 = i32(_e2530.y);
            phi_10095_ = _e2533;
            if (_e2533 < 0i) {
                phi_10095_ = (_e2533 + _e2525.z);
            }
            let _e2540 = phi_10095_;
            phi_10096_ = _e2540;
            if (_e2540 >= _e2525.z) {
                phi_10096_ = (_e2540 - _e2525.z);
            }
            let _e2545 = phi_10096_;
            let _e2546 = (_e2545 + 1i);
            let _e2548 = select(_e2546, 0i, (_e2546 == _e2525.z));
            let _e2552 = min((_e2535 + 1i), (_e2525.w - 1i));
            let _e2553 = max(_e2535, 0i);
            let _e2554 = _e2525.xy;
            let _e2557 = textureLoad(global_3, (_e2554 + vec2<i32>(_e2545, _e2553)), 0i);
            let _e2561 = textureLoad(global_3, (_e2554 + vec2<i32>(_e2548, _e2553)), 0i);
            let _e2565 = textureLoad(global_3, (_e2554 + vec2<i32>(_e2545, _e2552)), 0i);
            let _e2569 = textureLoad(global_3, (_e2554 + vec2<i32>(_e2548, _e2552)), 0i);
            let _e2572 = vec3(_e2531.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2580 = local_7[(_e2523 + 1i)];
            let _e2584 = ((_e2520 * vec2<f32>(_e2580.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2585 = floor(_e2584);
            let _e2586 = (_e2584 - _e2585);
            let _e2588 = i32(_e2585.x);
            let _e2590 = i32(_e2585.y);
            phi_10102_ = _e2588;
            if (_e2588 < 0i) {
                phi_10102_ = (_e2588 + _e2580.z);
            }
            let _e2595 = phi_10102_;
            phi_10103_ = _e2595;
            if (_e2595 >= _e2580.z) {
                phi_10103_ = (_e2595 - _e2580.z);
            }
            let _e2600 = phi_10103_;
            let _e2601 = (_e2600 + 1i);
            let _e2603 = select(_e2601, 0i, (_e2601 == _e2580.z));
            let _e2607 = min((_e2590 + 1i), (_e2580.w - 1i));
            let _e2608 = max(_e2590, 0i);
            let _e2609 = _e2580.xy;
            let _e2612 = textureLoad(global_3, (_e2609 + vec2<i32>(_e2600, _e2608)), 0i);
            let _e2616 = textureLoad(global_3, (_e2609 + vec2<i32>(_e2603, _e2608)), 0i);
            let _e2620 = textureLoad(global_3, (_e2609 + vec2<i32>(_e2600, _e2607)), 0i);
            let _e2624 = textureLoad(global_3, (_e2609 + vec2<i32>(_e2603, _e2607)), 0i);
            let _e2627 = vec3(_e2586.x);
            phi_10146_ = (max(_e2496, vec3<f32>(0f, 0f, 0f)) * _e2500);
            phi_10134_ = _e2449.xy;
            phi_10110_ = (mix(mix(mix(_e2557.xyz, _e2561.xyz, _e2572), mix(_e2565.xyz, _e2569.xyz, _e2572), vec3(_e2531.y)), mix(mix(_e2612.xyz, _e2616.xyz, _e2627), mix(_e2620.xyz, _e2624.xyz, _e2627), vec3(_e2586.y)), vec3((_e2521 - f32(_e2523)))) * _e2500);
        } else {
            let _e2639 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2348) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e2652 = global.member_9;
            let _e2653 = _e2652.xyz;
            let _e2655 = global.member_8;
            let _e2656 = _e2655.xyz;
            let _e2664 = global.member_8[3u];
            let _e2665 = (mix(_e2653, _e2656, vec3(((_e1175.y * 0.5f) + 0.5f))) * _e2664);
            phi_10146_ = _e2665;
            phi_10134_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e2639.x * _e2639.x), exp2((-9.28f * _e2385))) * _e2639.x) + _e2639.y)) + _e2639.zw);
            phi_10110_ = mix((mix(_e2653, _e2656, vec3(((reflect(-(_e1185), _e2371).y * 0.5f) + 0.5f))) * _e2664), _e2665, vec3(_e2348));
        }
        let _e2677 = phi_10146_;
        let _e2679 = phi_10134_;
        let _e2681 = phi_10110_;
        phi_3415_ = _e1619;
        if _e1619 {
            let _e2684 = global.member_33[2u];
            phi_3415_ = (_e2684 > 0.5f);
        }
        let _e2687 = phi_3415_;
        phi_10155_ = _e2681;
        if _e2687 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2690 = global.member_31;
                    let _e2691 = _e2690.xyz;
                    let _e2694 = global.member_33[0u];
                    let _e2699 = global.member_31[3u];
                    let _e2708 = global.member_32[1u];
                    let _e2714 = global.member_32[0u];
                    let _e2717 = (((_e2714 * (1f - smoothstep((_e2694 * 0.5f), _e2694, abs((dot(_e2691, _e1183) - _e2699))))) * smoothstep(0.5f, 0.9f, dot(_e1190, _e2691))) * (1f - smoothstep((_e2708 * 0.5f), _e2708, _e2348)));
                    if (_e2717 <= 0f) {
                        phi_10131_ = _e2681;
                        break;
                    }
                    let _e2724 = global.member_32[3u];
                    let _e2726 = (_e1183 + ((_e1175 - (_e2691 * dot(_e1175, _e2691))) * _e2724));
                    let _e2728 = global.member_30;
                    let _e2733 = (_e2728 * vec4<f32>(_e2726.x, _e2726.y, _e2726.z, 1f));
                    let _e2745 = global.member_32[2u];
                    phi_10130_ = 0f;
                    phi_10129_ = vec3<f32>(0f, 0f, 0f);
                    phi_10128_ = 0i;
                    loop {
                        let _e2748 = phi_10130_;
                        let _e2750 = phi_10129_;
                        let _e2752 = phi_10128_;
                        local_38 = _e2750;
                        local_39 = _e2748;
                        if (_e2752 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e2754 = f32(_e2752);
                            let _e2759 = (_e2754 * 2.3999631f);
                            let _e2763 = global.member_33[1u];
                            let _e2768 = ((((vec2<f32>(_e2733.x, -(_e2733.y)) / vec2(_e2733.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e2759) * _e2763), sin(_e2759)) * (sqrt(((_e2754 + 0.5f) * 0.083333336f)) * (_e2745 * _e2348))));
                            let _e2770 = min(_e2768, (vec2<f32>(1f, 1f) - _e2768));
                            let _e2774 = smoothstep(0f, 0.04f, min(_e2770.x, _e2770.y));
                            let _e2776 = textureSampleLevel(global_22, global_4, clamp(_e2768, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e2777 = _e2776.xyz;
                            phi_10130_ = (_e2748 + (_e2776.w * _e2774));
                            phi_10129_ = (_e2750 + ((_e2777 / (vec3<f32>(1f, 1f, 1f) - min(_e2777, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e2774));
                            phi_10128_ = (_e2752 + 1i);
                        }
                    }
                    let _e2788 = local_38;
                    let _e2791 = local_39;
                    phi_10131_ = mix(_e2681, ((_e2788 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e2681 * (1f - (_e2791 * 0.083333336f)))), vec3(_e2717));
                    break;
                }
            }
            let _e2799 = phi_10131_;
            phi_10155_ = _e2799;
        }
        let _e2801 = phi_10155_;
        let _e2806 = ((_e2353 * _e2679.x) + vec3(_e2679.y));
        let _e2813 = (_e2440 + (((((vec3<f32>(1f, 1f, 1f) - _e2806) * _e2351) * _e2677) + (_e2806 * _e2801)) * _e1665));
        let _e2816 = global.member_13[3u];
        phi_10335_ = _e2813;
        if (_e2816 > 0.5f) {
            let _e2819 = global.member_11;
            let _e2824 = global.member_11[3u];
            let _e2826 = global_19;
            let _e2829 = global.member_12;
            let _e2834 = global.member_13;
            let _e2837 = clamp(floor((_e2826.xy * _e2829.xy)), vec2<f32>(0f, 0f), (_e2834.xy - vec2<f32>(1f, 1f)));
            let _e2842 = global.member_12[2u];
            let _e2846 = global.member_12[3u];
            let _e2851 = global.member_13[2u];
            let _e2856 = global.member_13[1u];
            let _e2862 = global.member_13[0u];
            let _e2866 = u32(((((clamp(floor(((log2(max((dot(_e2819.xyz, _e1183) + _e2824), 0.000001f)) * _e2842) + _e2846)), 0f, (_e2851 - 1f)) * _e2856) + _e2837.y) * _e2862) + _e2837.x));
            let _e2873 = global_20.member[(_e2866 >> bitcast<u32>(2i))][(_e2866 & 3u)];
            let _e2874 = (_e2873 & 65535u);
            phi_10288_ = _e2813;
            phi_10191_ = _e2874;
            loop {
                let _e2878 = phi_10288_;
                let _e2880 = phi_10191_;
                local_52 = _e2878;
                if (_e2880 < (_e2874 + (_e2873 >> bitcast<u32>(16i)))) {
                    let _e2883 = (_e2880 / 3u);
                    let _e2890 = global_21.member[(_e2883 >> bitcast<u32>(2i))][(_e2883 & 3u)];
                    let _e2896 = ((_e2890 >> bitcast<u32>(((_e2880 - (_e2883 * 3u)) * 10u))) & 1023u);
                    let _e2899 = global_15.member[_e2896];
                    let _e2901 = (_e2899.xyz - _e1183);
                    let _e2902 = dot(_e2901, _e2901);
                    let _e2904 = (_e2902 * _e2899.w);
                    let _e2907 = clamp((1f - (_e2904 * _e2904)), 0f, 1f);
                    let _e2910 = (_e2901 * inverseSqrt(max(_e2902, 0.00000001f)));
                    let _e2913 = global_17.member[_e2896];
                    let _e2916 = global_18.member[_e2896];
                    let _e2924 = clamp(((dot(-(_e2910), _e2916.xyz) * _e2913.w) + _e2916.w), 0f, 1f);
                    let _e2931 = (_e2913.xyz * ((((_e2907 * _e2907) * _e2924) * _e2924) / max(_e2902, 0.0001f)));
                    phi_10286_ = _e2931;
                    if _e1193 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2935 = global.member_21[2u];
                                let _e2936 = u32(_e2935);
                                if (_e2896 < _e2936) {
                                    let _e2940 = global.member_26[_e2896];
                                    let _e2943 = global.member_15[_e2896];
                                    let _e2952 = (_e2940.z * max((_e2943 * vec4<f32>(_e1183.x, _e1183.y, _e1183.z, 1f)).w, 0f));
                                    let _e2955 = global.member_25[0u];
                                    let _e2961 = global.member_25[1u];
                                    let _e2964 = ((_e1183 + (_e1190 * (_e2952 * _e2955))) + (_e2910 * (_e2952 * _e2961)));
                                    let _e2969 = (_e2943 * vec4<f32>(_e2964.x, _e2964.y, _e2964.z, 1f));
                                    if (_e2969.w <= 0f) {
                                        phi_10218_ = 1f;
                                        break;
                                    }
                                    let _e2974 = (_e2969.xyz / vec3(_e2969.w));
                                    let _e2976 = (_e2974.x < 0f);
                                    phi_8226_ = _e2976;
                                    if !(_e2976) {
                                        phi_8226_ = (_e2974.x > 1f);
                                    }
                                    let _e2980 = phi_8226_;
                                    phi_8233_ = _e2980;
                                    if !(_e2980) {
                                        phi_8233_ = (_e2974.y < 0f);
                                    }
                                    let _e2985 = phi_8233_;
                                    phi_8240_ = _e2985;
                                    if !(_e2985) {
                                        phi_8240_ = (_e2974.y > 1f);
                                    }
                                    let _e2990 = phi_8240_;
                                    phi_8247_ = _e2990;
                                    if !(_e2990) {
                                        phi_8247_ = (_e2974.z > 1f);
                                    }
                                    let _e2995 = phi_8247_;
                                    if _e2995 {
                                        phi_10218_ = 1f;
                                        break;
                                    }
                                    let _e2998 = _e2940.xy;
                                    let _e3000 = global.member_23;
                                    let _e3001 = _e3000.zw;
                                    let _e3003 = global.member_22;
                                    let _e3004 = _e3003.xy;
                                    let _e3005 = (_e3004 * 0.5f);
                                    let _e3007 = (_e2998 + (_e2974.xy * _e3001));
                                    let _e3008 = (_e2998 + _e3005);
                                    let _e3010 = ((_e2998 + _e3001) - _e3005);
                                    let _e3015 = vec4<f32>(_e3008.x, _e3008.y, _e3010.x, _e3010.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3019 = global.member_22[2u];
                                            let _e3020 = i32(_e3019);
                                            if (_e3020 <= 0i) {
                                                let _e3024 = clamp(_e3007, _e3015.xy, _e3015.zw);
                                                let _e3029 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3024.x, _e3024.y, _e2974.z).xy, _e2974.z);
                                                phi_10217_ = _e3029;
                                                break;
                                            }
                                            let _e3031 = ((_e3007 / _e3004) + vec2<f32>(0.5f, 0.5f));
                                            let _e3032 = floor(_e3031);
                                            let _e3033 = (_e3031 - _e3032);
                                            let _e3035 = (_e3020 == 1i);
                                            if _e3035 {
                                                let _e3036 = (_e3033 * 2f);
                                                local_2[0i] = (vec2<f32>(3f, 3f) - _e3036);
                                                local_2[1i] = (vec2<f32>(1f, 1f) + _e3036);
                                                let _e3042 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(2f, 2f) - _e3033) / _e3042) - vec2<f32>(1f, 1f));
                                                let _e3046 = local_2[1i];
                                                local_3[1i] = ((_e3033 / _e3046) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e3050 = (_e3033 * 3f);
                                                local_2[0i] = (vec2<f32>(4f, 4f) - _e3050);
                                                local_2[1i] = vec2<f32>(7f, 7f);
                                                local_2[2i] = (vec2<f32>(1f, 1f) + _e3050);
                                                let _e3058 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3033 * 2f)) / _e3058) - vec2<f32>(2f, 2f));
                                                let _e3063 = local_2[1i];
                                                local_3[1i] = ((vec2<f32>(3f, 3f) + _e3033) / _e3063);
                                                let _e3066 = local_2[2i];
                                                local_3[2i] = ((_e3033 / _e3066) + vec2<f32>(2f, 2f));
                                            }
                                            let _e3071 = select(3i, 2i, _e3035);
                                            phi_10210_ = 0f;
                                            phi_10207_ = 0i;
                                            loop {
                                                let _e3073 = phi_10210_;
                                                let _e3075 = phi_10207_;
                                                local_40 = _e3073;
                                                if (_e3075 < _e3071) {
                                                    phi_10216_ = _e3073;
                                                    phi_10213_ = 0i;
                                                    loop {
                                                        let _e3078 = phi_10216_;
                                                        let _e3080 = phi_10213_;
                                                        local_50 = _e3078;
                                                        if (_e3080 < _e3071) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3084 = local_3[_e3080][0u];
                                                            let _e3087 = local_3[_e3075][1u];
                                                            let _e3093 = clamp((_e3004 * ((_e3032 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3084, _e3087))), _e3015.xy, _e3015.zw);
                                                            let _e3096 = local_2[_e3080][0u];
                                                            let _e3099 = local_2[_e3075][1u];
                                                            let _e3105 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3093.x, _e3093.y, _e2974.z).xy, _e2974.z);
                                                            phi_10216_ = (_e3078 + ((_e3096 * _e3099) * _e3105));
                                                            phi_10213_ = (_e3080 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3638 = local_50;
                                                    phi_10210_ = _e3638;
                                                    phi_10207_ = (_e3075 + 1i);
                                                }
                                            }
                                            let _e3111 = local_40;
                                            phi_10217_ = (_e3111 * select(0.0069444445f, 0.0625f, _e3035));
                                            break;
                                        }
                                    }
                                    let _e3114 = phi_10217_;
                                    phi_10218_ = _e3114;
                                    break;
                                }
                                let _e3115 = (_e2896 - _e2936);
                                let _e3118 = global.member_21[3u];
                                if (_e3115 >= u32(_e3118)) {
                                    phi_10218_ = 1f;
                                    break;
                                }
                                let _e3123 = global.member_27[_e3115];
                                let _e3126 = global.member_28[_e3115];
                                let _e3128 = _e3123.xyz;
                                let _e3131 = (_e3123.w * length((_e1183 - _e3128)));
                                let _e3134 = global.member_25[0u];
                                let _e3140 = global.member_25[1u];
                                let _e3144 = (((_e1183 + (_e1190 * (_e3131 * _e3134))) + (_e2910 * (_e3131 * _e3140))) - _e3128);
                                let _e3145 = abs(_e3144);
                                let _e3148 = (_e3145.x >= _e3145.y);
                                phi_8317_ = _e3148;
                                if _e3148 {
                                    phi_8317_ = (_e3145.x >= _e3145.z);
                                }
                                let _e3152 = phi_8317_;
                                if _e3152 {
                                    phi_10194_ = select(1i, 0i, (_e3144.x > 0f));
                                    phi_10192_ = _e3145.x;
                                } else {
                                    let _e3157 = (_e3145.y >= _e3145.z);
                                    if _e3157 {
                                        phi_10195_ = select(3i, 2i, (_e3144.y > 0f));
                                    } else {
                                        phi_10195_ = select(5i, 4i, (_e3144.z > 0f));
                                    }
                                    let _e3165 = phi_10195_;
                                    phi_10194_ = _e3165;
                                    phi_10192_ = select(_e3145.z, _e3145.y, _e3157);
                                }
                                let _e3168 = phi_10194_;
                                let _e3170 = phi_10192_;
                                if (_e3170 <= 0f) {
                                    phi_10218_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3173 = local_4[_e3168];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3176 = local_5[_e3168];
                                let _e3181 = global.member_24[2u];
                                let _e3184 = (vec2<f32>(dot(_e3144, _e3173), dot(_e3144, _e3176)) / vec2((_e3170 * _e3181)));
                                let _e3188 = (_e3126.z + (_e3126.w / _e3170));
                                if (_e3188 > 1f) {
                                    phi_10218_ = 1f;
                                    break;
                                }
                                let _e3203 = global.member_24;
                                let _e3204 = _e3203.xy;
                                let _e3206 = (_e3126.xy + (vec2<f32>(f32((_e3168 - (i32(floor((f32(_e3168) / f32(3i)))) * 3i))), f32((_e3168 / 3i))) * _e3204));
                                let _e3215 = global.member_22;
                                let _e3216 = _e3215.xy;
                                let _e3217 = (_e3216 * 0.5f);
                                let _e3219 = (_e3206 + (vec2<f32>((0.5f + (0.5f * _e3184.x)), (0.5f - (0.5f * _e3184.y))) * _e3204));
                                let _e3220 = (_e3206 + _e3217);
                                let _e3222 = ((_e3206 + _e3204) - _e3217);
                                let _e3227 = vec4<f32>(_e3220.x, _e3220.y, _e3222.x, _e3222.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3231 = global.member_22[2u];
                                        let _e3232 = i32(_e3231);
                                        if (_e3232 <= 0i) {
                                            let _e3236 = clamp(_e3219, _e3227.xy, _e3227.zw);
                                            let _e3241 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3236.x, _e3236.y, _e3188).xy, _e3188);
                                            phi_10206_ = _e3241;
                                            break;
                                        }
                                        let _e3243 = ((_e3219 / _e3216) + vec2<f32>(0.5f, 0.5f));
                                        let _e3244 = floor(_e3243);
                                        let _e3245 = (_e3243 - _e3244);
                                        let _e3247 = (_e3232 == 1i);
                                        if _e3247 {
                                            let _e3248 = (_e3245 * 2f);
                                            local[0i] = (vec2<f32>(3f, 3f) - _e3248);
                                            local[1i] = (vec2<f32>(1f, 1f) + _e3248);
                                            let _e3254 = local[0i];
                                            local_1[0i] = (((vec2<f32>(2f, 2f) - _e3245) / _e3254) - vec2<f32>(1f, 1f));
                                            let _e3258 = local[1i];
                                            local_1[1i] = ((_e3245 / _e3258) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e3262 = (_e3245 * 3f);
                                            local[0i] = (vec2<f32>(4f, 4f) - _e3262);
                                            local[1i] = vec2<f32>(7f, 7f);
                                            local[2i] = (vec2<f32>(1f, 1f) + _e3262);
                                            let _e3270 = local[0i];
                                            local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3245 * 2f)) / _e3270) - vec2<f32>(2f, 2f));
                                            let _e3275 = local[1i];
                                            local_1[1i] = ((vec2<f32>(3f, 3f) + _e3245) / _e3275);
                                            let _e3278 = local[2i];
                                            local_1[2i] = ((_e3245 / _e3278) + vec2<f32>(2f, 2f));
                                        }
                                        let _e3283 = select(3i, 2i, _e3247);
                                        phi_10199_ = 0f;
                                        phi_10196_ = 0i;
                                        loop {
                                            let _e3285 = phi_10199_;
                                            let _e3287 = phi_10196_;
                                            local_41 = _e3285;
                                            if (_e3287 < _e3283) {
                                                phi_10205_ = _e3285;
                                                phi_10202_ = 0i;
                                                loop {
                                                    let _e3290 = phi_10205_;
                                                    let _e3292 = phi_10202_;
                                                    local_51 = _e3290;
                                                    if (_e3292 < _e3283) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3296 = local_1[_e3292][0u];
                                                        let _e3299 = local_1[_e3287][1u];
                                                        let _e3305 = clamp((_e3216 * ((_e3244 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3296, _e3299))), _e3227.xy, _e3227.zw);
                                                        let _e3308 = local[_e3292][0u];
                                                        let _e3311 = local[_e3287][1u];
                                                        let _e3317 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3305.x, _e3305.y, _e3188).xy, _e3188);
                                                        phi_10205_ = (_e3290 + ((_e3308 * _e3311) * _e3317));
                                                        phi_10202_ = (_e3292 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3650 = local_51;
                                                phi_10199_ = _e3650;
                                                phi_10196_ = (_e3287 + 1i);
                                            }
                                        }
                                        let _e3323 = local_41;
                                        phi_10206_ = (_e3323 * select(0.0069444445f, 0.0625f, _e3247));
                                        break;
                                    }
                                }
                                let _e3326 = phi_10206_;
                                phi_10218_ = _e3326;
                                break;
                            }
                        }
                        let _e3328 = phi_10218_;
                        phi_10286_ = (_e2931 * _e3328);
                    }
                    let _e3331 = phi_10286_;
                    let _e3333 = normalize((_e2910 + _e1185));
                    let _e3335 = clamp(dot(_e1175, _e2910), 0f, 1f);
                    let _e3337 = clamp(dot(_e1175, _e3333), 0f, 1f);
                    let _e3343 = (_e2353 + (_e2390 * pow((1f - clamp(dot(_e1185, _e3333), 0f, 1f)), 5f)));
                    let _e3346 = (((_e3337 * _e3337) * _e2395) + 1f);
                    local_49 = (_e2878 + (((((vec3<f32>(1f, 1f, 1f) - _e3343) * _e2351) + ((_e3343 * ((_e2393 / ((3.1415927f * _e3346) * _e3346)) * (0.5f / max(((_e3335 * _e2405) + (_e2385 * sqrt((((_e3335 * _e3335) * _e2402) + _e2393)))), 0.00001f)))) * 3.1415927f)) * _e3335) * _e3331));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3630 = local_49;
                    phi_10288_ = _e3630;
                    phi_10191_ = (_e2880 + bitcast<u32>(1i));
                }
            }
            let _e3660 = local_52;
            phi_10335_ = _e3660;
        }
        let _e3371 = phi_10335_;
        phi_10332_ = _e3371;
    }
    let _e3373 = phi_10332_;
    let _e3376 = global_7.member_1[1u];
    let _e3380 = global_7.member_5;
    let _e3382 = textureSample(global_29, global_4, _e254);
    let _e3385 = global_27;
    let _e3391 = -(length(_e1184));
    let _e3394 = global.member_7[3u];
    let _e3400 = global.member_9[3u];
    phi_10377_ = (1f - exp((_e3391 * _e3394)));
    if (_e3400 != 0f) {
        let _e3404 = (_e3400 * (_e1183 - _e1182).y);
        if (abs(_e3404) < 0.0001f) {
            phi_10374_ = (1f - (0.5f * _e3404));
        } else {
            phi_10374_ = ((1f - exp(min(-(_e3404), 60f))) / _e3404);
        }
        let _e3415 = phi_10374_;
        let _e3419 = global.member_6[1u];
        let _e3422 = global.member_6[3u];
        phi_10377_ = (1f - exp(((_e3391 * (_e3394 * exp(min((-(_e3400) * (_e3419 - _e3422)), 30f)))) * _e3415)));
    }
    let _e3433 = phi_10377_;
    let _e3435 = global.member_7;
    let _e3438 = mix((mix(_e3373, _e1608, vec3(_e3376)) + ((_e3380.xyz * _e3382.xyz) * (vec3<f32>(1f, 1f, 1f) + _e3385.yzw))), _e3435.xyz, vec3(_e3433));
    let _e3441 = global.member_33[3u];
    phi_10378_ = _e3438;
    if (_e3441 > 0.5f) {
        phi_10378_ = (_e3438 / (vec3<f32>(1f, 1f, 1f) + _e3438));
    }
    let _e3446 = phi_10378_;
    global_30 = vec4<f32>(_e3446.x, _e3446.y, _e3446.z, _e431);
    let _e3451 = global_32;
    let _e3452 = global_33;
    switch bitcast<i32>(0u) {
        default: {
            if (_e3452.w <= 0f) {
                phi_10476_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_10476_ = (((_e3452.xy / vec2(_e3452.w)) - (_e3451.xy / vec2(_e3451.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e3466 = phi_10476_;
    global_31 = _e3466;
    return;
}

@fragment 
fn main(@location(1) param: vec3<f32>, @location(8) param_1: vec4<f32>, @location(4) param_2: vec3<f32>, @location(11) param_3: vec3<f32>, @location(12) param_4: vec3<f32>, @location(13) param_5: vec3<f32>, @location(0) param_6: vec3<f32>, @builtin(position) param_7: vec4<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @builtin(front_facing) param_10: bool, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
    global_8 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    global_12 = param_4;
    global_13 = param_5;
    global_16 = param_6;
    global_19 = param_7;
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

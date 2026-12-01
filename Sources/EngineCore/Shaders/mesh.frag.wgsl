// Generated from mesh.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 886cd93af7277821
// glsl-fnv1a64: 8ca1a5e24f97303a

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
    var phi_9282_: vec2<f32>;
    var phi_9283_: vec2<f32>;
    var phi_9284_: vec2<f32>;
    var phi_9285_: vec2<f32>;
    var phi_9286_: vec2<f32>;
    var phi_9287_: vec2<f32>;
    var phi_9288_: vec2<f32>;
    var phi_9289_: vec2<f32>;
    var phi_9290_: vec2<f32>;
    var phi_9291_: vec4<f32>;
    var phi_9292_: vec4<f32>;
    var phi_9293_: vec4<f32>;
    var phi_9439_: vec4<f32>;
    var phi_9420_: vec2<f32>;
    var phi_9396_: vec4<f32>;
    var phi_9379_: vec2<f32>;
    var phi_9357_: vec4<f32>;
    var phi_9341_: vec2<f32>;
    var phi_9325_: vec3<f32>;
    var phi_9308_: vec3<f32>;
    var phi_9294_: vec4<f32>;
    var phi_9297_: vec3<f32>;
    var phi_9295_: f32;
    var local_22: vec3<f32>;
    var phi_9961_: vec2<f32>;
    var phi_9910_: f32;
    var phi_9551_: vec3<f32>;
    var phi_9367_: vec2<f32>;
    var phi_9368_: vec3<f32>;
    var phi_9412_: vec3<f32>;
    var phi_9405_: vec2<f32>;
    var phi_9406_: vec3<f32>;
    var phi_9455_: vec3<f32>;
    var phi_9448_: vec2<f32>;
    var phi_9449_: vec3<f32>;
    var phi_9456_: vec3<f32>;
    var phi_9300_: vec2<f32>;
    var phi_9301_: vec3<f32>;
    var phi_9462_: vec3<f32>;
    var phi_9461_: vec3<f32>;
    var phi_9460_: vec3<f32>;
    var phi_9457_: f32;
    var phi_2913_: bool;
    var phi_10020_: vec3<f32>;
    var phi_9463_: i32;
    var phi_5354_: bool;
    var local_23: i32;
    var local_24: i32;
    var local_25: i32;
    var phi_5467_: bool;
    var phi_5474_: bool;
    var phi_5481_: bool;
    var local_26: i32;
    var local_27: i32;
    var local_28: i32;
    var phi_9468_: f32;
    var phi_9465_: i32;
    var phi_9474_: f32;
    var phi_9471_: i32;
    var local_29: f32;
    var phi_9475_: f32;
    var phi_9476_: f32;
    var local_30: i32;
    var local_31: i32;
    var local_32: i32;
    var phi_5754_: bool;
    var phi_5761_: bool;
    var phi_5768_: bool;
    var phi_9488_: f32;
    var phi_9485_: i32;
    var phi_9494_: f32;
    var phi_9491_: i32;
    var local_33: f32;
    var phi_9495_: f32;
    var phi_9496_: f32;
    var phi_9517_: f32;
    var phi_9514_: vec3<f32>;
    var phi_9516_: f32;
    var phi_9513_: vec3<f32>;
    var phi_9519_: vec3<f32>;
    var phi_9518_: f32;
    var phi_10062_: f32;
    var phi_10006_: vec3<f32>;
    var phi_9772_: vec4<f32>;
    var phi_9846_: vec4<f32>;
    var phi_9847_: vec4<f32>;
    var phi_9848_: vec4<f32>;
    var phi_9849_: f32;
    var phi_10160_: f32;
    var phi_10309_: vec3<f32>;
    var phi_10308_: i32;
    var local_34: vec3<f32>;
    var phi_10310_: vec3<f32>;
    var phi_10320_: vec3<f32>;
    var phi_10317_: u32;
    var phi_6470_: bool;
    var phi_6477_: bool;
    var phi_6484_: bool;
    var phi_6491_: bool;
    var phi_10384_: f32;
    var phi_10381_: i32;
    var phi_10390_: f32;
    var phi_10387_: i32;
    var local_35: f32;
    var phi_10391_: f32;
    var phi_6561_: bool;
    var phi_10369_: i32;
    var phi_10368_: i32;
    var phi_10366_: f32;
    var phi_10373_: f32;
    var phi_10370_: i32;
    var phi_10379_: f32;
    var phi_10376_: i32;
    var local_36: f32;
    var phi_10380_: f32;
    var phi_10392_: f32;
    var phi_10446_: vec3<f32>;
    var phi_10319_: vec3<f32>;
    var phi_9879_: vec4<f32>;
    var phi_9893_: vec4<f32>;
    var phi_9894_: vec4<f32>;
    var phi_9895_: vec4<f32>;
    var phi_10011_: f32;
    var phi_9998_: f32;
    var phi_10048_: vec3<f32>;
    var phi_10047_: vec3<f32>;
    var phi_10052_: f32;
    var phi_10051_: f32;
    var phi_10174_: vec3<f32>;
    var phi_10078_: vec3<f32>;
    var phi_10077_: i32;
    var local_37: vec3<f32>;
    var phi_10081_: i32;
    var phi_10082_: i32;
    var phi_10088_: i32;
    var phi_10089_: i32;
    var phi_10132_: vec3<f32>;
    var phi_10120_: vec2<f32>;
    var phi_10096_: vec3<f32>;
    var phi_3402_: bool;
    var phi_10116_: f32;
    var phi_10115_: vec3<f32>;
    var phi_10114_: i32;
    var local_38: vec3<f32>;
    var local_39: f32;
    var phi_10117_: vec3<f32>;
    var phi_10141_: vec3<f32>;
    var phi_10274_: vec3<f32>;
    var phi_10177_: u32;
    var phi_8213_: bool;
    var phi_8220_: bool;
    var phi_8227_: bool;
    var phi_8234_: bool;
    var phi_10196_: f32;
    var phi_10193_: i32;
    var phi_10202_: f32;
    var phi_10199_: i32;
    var local_40: f32;
    var phi_10203_: f32;
    var phi_8304_: bool;
    var phi_10181_: i32;
    var phi_10180_: i32;
    var phi_10178_: f32;
    var phi_10185_: f32;
    var phi_10182_: i32;
    var phi_10191_: f32;
    var phi_10188_: i32;
    var local_41: f32;
    var phi_10192_: f32;
    var phi_10204_: f32;
    var phi_10272_: vec3<f32>;
    var phi_10321_: vec3<f32>;
    var phi_10318_: vec3<f32>;
    var phi_10360_: f32;
    var phi_10363_: f32;
    var phi_10364_: vec3<f32>;
    var phi_10365_: vec2<f32>;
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
            phi_9282_ = _e284.yz;
        } else {
            phi_9282_ = vec2<f32>(_e284.z, -(_e284.y));
        }
        let _e301 = phi_9282_;
        let _e302 = (_e301 + _e291);
        let _e303 = (_e261 > 1.5f);
        if _e303 {
            phi_9283_ = _e284.zx;
        } else {
            phi_9283_ = _e284.xz;
        }
        let _e307 = phi_9283_;
        let _e308 = (_e307 + _e291);
        if _e294 {
            phi_9284_ = _e284.yx;
        } else {
            phi_9284_ = vec2<f32>(_e284.x, -(_e284.y));
        }
        let _e315 = phi_9284_;
        let _e316 = (_e315 + _e291);
        if _e294 {
            phi_9285_ = _e286.yz;
        } else {
            phi_9285_ = vec2<f32>(_e286.z, -(_e286.y));
        }
        let _e323 = phi_9285_;
        if _e294 {
            phi_9286_ = _e288.yz;
        } else {
            phi_9286_ = vec2<f32>(_e288.z, -(_e288.y));
        }
        let _e330 = phi_9286_;
        let _e335 = vec4<f32>(_e323.x, _e323.y, _e330.x, _e330.y);
        if _e303 {
            phi_9287_ = _e286.zx;
        } else {
            phi_9287_ = _e286.xz;
        }
        let _e339 = phi_9287_;
        if _e303 {
            phi_9288_ = _e288.zx;
        } else {
            phi_9288_ = _e288.xz;
        }
        let _e343 = phi_9288_;
        let _e348 = vec4<f32>(_e339.x, _e339.y, _e343.x, _e343.y);
        if _e294 {
            phi_9289_ = _e286.yx;
        } else {
            phi_9289_ = vec2<f32>(_e286.x, -(_e286.y));
        }
        let _e355 = phi_9289_;
        if _e294 {
            phi_9290_ = _e288.yx;
        } else {
            phi_9290_ = vec2<f32>(_e288.x, -(_e288.y));
        }
        let _e362 = phi_9290_;
        let _e367 = vec4<f32>(_e355.x, _e355.y, _e362.x, _e362.y);
        phi_9291_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e282.x > 0f) {
            let _e372 = textureSampleGrad(global_24, global_4, _e302, _e335.xy, _e335.zw);
            phi_9291_ = (_e372 * _e282.x);
        }
        let _e375 = phi_9291_;
        phi_9292_ = _e375;
        if (_e282.y > 0f) {
            let _e380 = textureSampleGrad(global_24, global_4, _e308, _e348.xy, _e348.zw);
            phi_9292_ = (_e375 + (_e380 * _e282.y));
        }
        let _e384 = phi_9292_;
        phi_9293_ = _e384;
        if (_e282.z > 0f) {
            let _e389 = textureSampleGrad(global_24, global_4, _e316, _e367.xy, _e367.zw);
            phi_9293_ = (_e384 + (_e389 * _e282.z));
        }
        let _e393 = phi_9293_;
        phi_9439_ = _e367;
        phi_9420_ = _e316;
        phi_9396_ = _e348;
        phi_9379_ = _e308;
        phi_9357_ = _e335;
        phi_9341_ = _e302;
        phi_9325_ = _e282;
        phi_9308_ = _e270;
        phi_9294_ = _e393;
    } else {
        let _e394 = textureSample(global_24, global_4, _e254);
        phi_9439_ = vec4<f32>();
        phi_9420_ = vec2<f32>();
        phi_9396_ = vec4<f32>();
        phi_9379_ = vec2<f32>();
        phi_9357_ = vec4<f32>();
        phi_9341_ = vec2<f32>();
        phi_9325_ = vec3<f32>();
        phi_9308_ = vec3<f32>();
        phi_9294_ = _e394;
    }
    let _e396 = phi_9439_;
    let _e398 = phi_9420_;
    let _e400 = phi_9396_;
    let _e402 = phi_9379_;
    let _e404 = phi_9357_;
    let _e406 = phi_9341_;
    let _e408 = phi_9325_;
    let _e410 = phi_9308_;
    let _e412 = phi_9294_;
    let _e413 = global_25;
    let _e414 = _e413.xyz;
    let _e416 = global_7.member;
    let _e419 = _e412.xyz;
    let _e420 = ((_e414 * _e416.xyz) * _e419);
    let _e422 = global_25[3u];
    let _e425 = global_7.member[3u];
    let _e431 = global_7.member_1[0u];
    phi_9297_ = _e420;
    if (_e431 > 0.5f) {
        let _e433 = global_16;
        let _e436 = floor((_e433.xz * vec2<f32>(0.5f, 0.5f)));
        let _e440 = abs((_e436.x + _e436.y));
        phi_9297_ = (_e420 * select(0.75f, 1f, ((_e440 - (floor((_e440 / 2f)) * 2f)) < 0.5f)));
    }
    let _e449 = phi_9297_;
    let _e452 = global_7.member_3[3u];
    phi_9961_ = vec2<f32>(0f, 0f);
    phi_9910_ = 0f;
    phi_9551_ = _e449;
    if (_e452 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e457 = global_7.member_2[3u];
                let _e459 = vec4<f32>(_e457, _e452, 0f, 0f).xyy;
                let _e461 = floor((_e459 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e463 = (_e459 - (_e461 * 65536f));
                let _e465 = floor((_e463 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e467 = (_e463 - (_e465 * 256f));
                let _e479 = (_e461.y - 128f);
                let _e486 = (floor((_e479 * 0.03125f)) * 0.33333334f);
                let _e490 = global_8;
                let _e491 = normalize(_e490);
                let _e492 = global_9;
                let _e493 = _e492.xyz;
                let _e494 = dot(_e491, _e493);
                let _e500 = ((_e494 / max(length((_e493 - (_e491 * _e494))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e467.x, _e465.x, _e461.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_42 = (vec2<f32>(_e467.y, _e465.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e500) < -2f) {
                    phi_9295_ = 0f;
                    break;
                }
                let _e503 = global_10;
                let _e504 = (_e503 * (4f * exp2(((_e479 - (floor((_e479 / 32f)) * 32f)) * 0.33333334f))));
                let _e505 = floor(_e504);
                let _e506 = (_e504 - _e505);
                let _e510 = ((_e506 * _e506) * (vec3<f32>(3f, 3f, 3f) - (_e506 * 2f)));
                let _e512 = bitcast<vec3<u32>>(vec3<i32>(_e505));
                let _e521 = ((((_e512.x * 1597334677u) ^ (_e512.y * 3812015801u)) ^ (_e512.z * 2798796415u)) * 1597334677u);
                let _e530 = bitcast<vec3<u32>>(vec3<i32>((_e505 + vec3<f32>(1f, 0f, 0f))));
                let _e539 = ((((_e530.x * 1597334677u) ^ (_e530.y * 3812015801u)) ^ (_e530.z * 2798796415u)) * 1597334677u);
                let _e550 = bitcast<vec3<u32>>(vec3<i32>((_e505 + vec3<f32>(0f, 1f, 0f))));
                let _e559 = ((((_e550.x * 1597334677u) ^ (_e550.y * 3812015801u)) ^ (_e550.z * 2798796415u)) * 1597334677u);
                let _e568 = bitcast<vec3<u32>>(vec3<i32>((_e505 + vec3<f32>(1f, 1f, 0f))));
                let _e577 = ((((_e568.x * 1597334677u) ^ (_e568.y * 3812015801u)) ^ (_e568.z * 2798796415u)) * 1597334677u);
                let _e589 = bitcast<vec3<u32>>(vec3<i32>((_e505 + vec3<f32>(0f, 0f, 1f))));
                let _e598 = ((((_e589.x * 1597334677u) ^ (_e589.y * 3812015801u)) ^ (_e589.z * 2798796415u)) * 1597334677u);
                let _e607 = bitcast<vec3<u32>>(vec3<i32>((_e505 + vec3<f32>(1f, 0f, 1f))));
                let _e616 = ((((_e607.x * 1597334677u) ^ (_e607.y * 3812015801u)) ^ (_e607.z * 2798796415u)) * 1597334677u);
                let _e626 = bitcast<vec3<u32>>(vec3<i32>((_e505 + vec3<f32>(0f, 1f, 1f))));
                let _e635 = ((((_e626.x * 1597334677u) ^ (_e626.y * 3812015801u)) ^ (_e626.z * 2798796415u)) * 1597334677u);
                let _e644 = bitcast<vec3<u32>>(vec3<i32>((_e505 + vec3<f32>(1f, 1f, 1f))));
                let _e653 = ((((_e644.x * 1597334677u) ^ (_e644.y * 3812015801u)) ^ (_e644.z * 2798796415u)) * 1597334677u);
                let _e666 = ((_e504 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e667 = floor(_e666);
                let _e668 = (_e666 - _e667);
                let _e672 = ((_e668 * _e668) * (vec3<f32>(3f, 3f, 3f) - (_e668 * 2f)));
                let _e674 = bitcast<vec3<u32>>(vec3<i32>(_e667));
                let _e683 = ((((_e674.x * 1597334677u) ^ (_e674.y * 3812015801u)) ^ (_e674.z * 2798796415u)) * 1597334677u);
                let _e692 = bitcast<vec3<u32>>(vec3<i32>((_e667 + vec3<f32>(1f, 0f, 0f))));
                let _e701 = ((((_e692.x * 1597334677u) ^ (_e692.y * 3812015801u)) ^ (_e692.z * 2798796415u)) * 1597334677u);
                let _e712 = bitcast<vec3<u32>>(vec3<i32>((_e667 + vec3<f32>(0f, 1f, 0f))));
                let _e721 = ((((_e712.x * 1597334677u) ^ (_e712.y * 3812015801u)) ^ (_e712.z * 2798796415u)) * 1597334677u);
                let _e730 = bitcast<vec3<u32>>(vec3<i32>((_e667 + vec3<f32>(1f, 1f, 0f))));
                let _e739 = ((((_e730.x * 1597334677u) ^ (_e730.y * 3812015801u)) ^ (_e730.z * 2798796415u)) * 1597334677u);
                let _e751 = bitcast<vec3<u32>>(vec3<i32>((_e667 + vec3<f32>(0f, 0f, 1f))));
                let _e760 = ((((_e751.x * 1597334677u) ^ (_e751.y * 3812015801u)) ^ (_e751.z * 2798796415u)) * 1597334677u);
                let _e769 = bitcast<vec3<u32>>(vec3<i32>((_e667 + vec3<f32>(1f, 0f, 1f))));
                let _e778 = ((((_e769.x * 1597334677u) ^ (_e769.y * 3812015801u)) ^ (_e769.z * 2798796415u)) * 1597334677u);
                let _e788 = bitcast<vec3<u32>>(vec3<i32>((_e667 + vec3<f32>(0f, 1f, 1f))));
                let _e797 = ((((_e788.x * 1597334677u) ^ (_e788.y * 3812015801u)) ^ (_e788.z * 2798796415u)) * 1597334677u);
                let _e806 = bitcast<vec3<u32>>(vec3<i32>((_e667 + vec3<f32>(1f, 1f, 1f))));
                let _e815 = ((((_e806.x * 1597334677u) ^ (_e806.y * 3812015801u)) ^ (_e806.z * 2798796415u)) * 1597334677u);
                let _e828 = mix(0.45f, 0.05f, _e486);
                phi_9295_ = smoothstep(-(_e828), _e828, ((_e500 + -24.45f) + ((((mix(mix(mix((f32(((_e521 ^ (_e521 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e539 ^ (_e539 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e510.x), mix((f32(((_e559 ^ (_e559 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e577 ^ (_e577 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e510.x), _e510.y), mix(mix((f32(((_e598 ^ (_e598 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e616 ^ (_e616 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e510.x), mix((f32(((_e635 ^ (_e635 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e653 ^ (_e653 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e510.x), _e510.y), _e510.z) * 0.65f) + (mix(mix(mix((f32(((_e683 ^ (_e683 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e701 ^ (_e701 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e672.x), mix((f32(((_e721 ^ (_e721 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e739 ^ (_e739 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e672.x), _e672.y), mix(mix((f32(((_e760 ^ (_e760 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e778 ^ (_e778 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e672.x), mix((f32(((_e797 ^ (_e797 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e815 ^ (_e815 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e672.x), _e672.y), _e672.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e486))));
                break;
            }
        }
        let _e837 = phi_9295_;
        let _e839 = local_22;
        let _e3490 = local_42;
        phi_9961_ = _e3490;
        phi_9910_ = _e837;
        phi_9551_ = mix(_e449, ((_e414 * _e839) * mix(vec3<f32>(1f, 1f, 1f), (_e419 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e837));
    }
    let _e847 = phi_9961_;
    let _e849 = phi_9910_;
    let _e851 = phi_9551_;
    let _e852 = global_8;
    let _e853 = normalize(_e852);
    let _e856 = global_7.member_6[1u];
    let _e857 = (_e856 > 0.5f);
    if (_e857 && _e258) {
        let _e861 = global_7.member_7[1u];
        let _e864 = ((_e861 > 0.5f) && (_e861 < 1.5f));
        let _e866 = sign((_e410 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_9412_ = vec3<f32>(0f, 0f, 0f);
        if (_e408.x > 0f) {
            let _e869 = vec3(_e864);
            let _e870 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e869);
            let _e871 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e869);
            let _e873 = vec3<f32>(_e866.x, 0f, 0f);
            let _e876 = textureSampleGrad(global_14, global_4, _e406, _e404.xy, _e404.zw);
            let _e879 = global_7.member_6[2u];
            if (_e879 > 0.5f) {
                if (_e879 > 1.5f) {
                    phi_9367_ = _e876.xw;
                } else {
                    phi_9367_ = _e876.xy;
                }
                let _e885 = phi_9367_;
                let _e887 = ((_e885 * 2f) - vec2<f32>(1f, 1f));
                phi_9368_ = vec3<f32>(_e887.x, _e887.y, sqrt(clamp((1f - dot(_e887, _e887)), 0f, 1f)));
            } else {
                phi_9368_ = ((_e876.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e899 = phi_9368_;
            let _e902 = global_7.member_4[2u];
            let _e904 = (_e899.xy * _e902);
            let _e909 = vec3<f32>(_e904.x, _e899.y, _e899.z);
            let _e919 = (vec3<f32>(dot(_e410, _e870), dot(_e410, _e871), dot(_e410, _e873)) + vec3<f32>(0f, 0f, 1f));
            let _e920 = (vec3<f32>(_e909.x, _e904.y, _e909.z) * vec3<f32>(-1f, -1f, 1f));
            let _e926 = (((_e919 * dot(_e919, _e920)) / vec3(_e919.z)) - _e920);
            phi_9412_ = ((((_e870 * _e926.x) + (_e871 * _e926.y)) + (_e873 * _e926.z)) * _e408.x);
        }
        let _e937 = phi_9412_;
        phi_9455_ = _e937;
        if (_e408.y > 0f) {
            let _e941 = vec3((_e861 > 1.5f));
            let _e942 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e941);
            let _e943 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e941);
            let _e945 = vec3<f32>(0f, _e866.y, 0f);
            let _e948 = textureSampleGrad(global_14, global_4, _e402, _e400.xy, _e400.zw);
            let _e951 = global_7.member_6[2u];
            if (_e951 > 0.5f) {
                if (_e951 > 1.5f) {
                    phi_9405_ = _e948.xw;
                } else {
                    phi_9405_ = _e948.xy;
                }
                let _e957 = phi_9405_;
                let _e959 = ((_e957 * 2f) - vec2<f32>(1f, 1f));
                phi_9406_ = vec3<f32>(_e959.x, _e959.y, sqrt(clamp((1f - dot(_e959, _e959)), 0f, 1f)));
            } else {
                phi_9406_ = ((_e948.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e971 = phi_9406_;
            let _e974 = global_7.member_4[2u];
            let _e976 = (_e971.xy * _e974);
            let _e981 = vec3<f32>(_e976.x, _e971.y, _e971.z);
            let _e991 = (vec3<f32>(dot(_e410, _e942), dot(_e410, _e943), dot(_e410, _e945)) + vec3<f32>(0f, 0f, 1f));
            let _e992 = (vec3<f32>(_e981.x, _e976.y, _e981.z) * vec3<f32>(-1f, -1f, 1f));
            let _e998 = (((_e991 * dot(_e991, _e992)) / vec3(_e991.z)) - _e992);
            phi_9455_ = (_e937 + ((((_e942 * _e998.x) + (_e943 * _e998.y)) + (_e945 * _e998.z)) * _e408.y));
        }
        let _e1010 = phi_9455_;
        phi_9456_ = _e1010;
        if (_e408.z > 0f) {
            let _e1013 = vec3(_e864);
            let _e1014 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1013);
            let _e1015 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1013);
            let _e1017 = vec3<f32>(0f, 0f, _e866.z);
            let _e1020 = textureSampleGrad(global_14, global_4, _e398, _e396.xy, _e396.zw);
            let _e1023 = global_7.member_6[2u];
            if (_e1023 > 0.5f) {
                if (_e1023 > 1.5f) {
                    phi_9448_ = _e1020.xw;
                } else {
                    phi_9448_ = _e1020.xy;
                }
                let _e1029 = phi_9448_;
                let _e1031 = ((_e1029 * 2f) - vec2<f32>(1f, 1f));
                phi_9449_ = vec3<f32>(_e1031.x, _e1031.y, sqrt(clamp((1f - dot(_e1031, _e1031)), 0f, 1f)));
            } else {
                phi_9449_ = ((_e1020.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1043 = phi_9449_;
            let _e1046 = global_7.member_4[2u];
            let _e1048 = (_e1043.xy * _e1046);
            let _e1053 = vec3<f32>(_e1048.x, _e1043.y, _e1043.z);
            let _e1063 = (vec3<f32>(dot(_e410, _e1014), dot(_e410, _e1015), dot(_e410, _e1017)) + vec3<f32>(0f, 0f, 1f));
            let _e1064 = (vec3<f32>(_e1053.x, _e1048.y, _e1053.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1070 = (((_e1063 * dot(_e1063, _e1064)) / vec3(_e1063.z)) - _e1064);
            phi_9456_ = (_e1010 + ((((_e1014 * _e1070.x) + (_e1015 * _e1070.y)) + (_e1017 * _e1070.z)) * _e408.z));
        }
        let _e1082 = phi_9456_;
        let _e1083 = global_11;
        let _e1084 = global_12;
        let _e1085 = global_13;
        let _e1088 = cross(_e1083, _e1084);
        phi_9460_ = normalize(((mat3x3<f32>(cross(_e1084, _e1085), cross(_e1085, _e1083), _e1088) * _e1082) * select(1f, -1f, (dot(_e1088, _e1085) < 0f))));
    } else {
        phi_9461_ = _e853;
        if _e857 {
            let _e1096 = global_9;
            let _e1097 = _e1096.xyz;
            let _e1100 = (_e1097 - (_e853 * dot(_e853, _e1097)));
            phi_9462_ = _e853;
            if (dot(_e1100, _e1100) > 0.000000000001f) {
                let _e1103 = normalize(_e1100);
                let _e1106 = global_9[3u];
                let _e1110 = textureSample(global_14, global_4, _e254);
                let _e1113 = global_7.member_6[2u];
                if (_e1113 > 0.5f) {
                    if (_e1113 > 1.5f) {
                        phi_9300_ = _e1110.xw;
                    } else {
                        phi_9300_ = _e1110.xy;
                    }
                    let _e1119 = phi_9300_;
                    let _e1121 = ((_e1119 * 2f) - vec2<f32>(1f, 1f));
                    phi_9301_ = vec3<f32>(_e1121.x, _e1121.y, sqrt(clamp((1f - dot(_e1121, _e1121)), 0f, 1f)));
                } else {
                    phi_9301_ = ((_e1110.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1133 = phi_9301_;
                let _e1136 = global_7.member_4[2u];
                let _e1138 = (_e1133.xy * _e1136);
                phi_9462_ = normalize((((_e1103 * _e1138.x) + ((cross(_e853, _e1103) * select(1f, -1f, (_e1106 < 0f))) * _e1138.y)) + (_e853 * _e1133.z)));
            }
            let _e1149 = phi_9462_;
            phi_9461_ = _e1149;
        }
        let _e1151 = phi_9461_;
        phi_9460_ = _e1151;
    }
    let _e1153 = phi_9460_;
    let _e1156 = global_7.member_5[3u];
    let _e1157 = (_e1156 > 0.5f);
    if _e1157 {
        let _e1160 = global_7.member_1[2u];
        phi_9457_ = clamp(_e1160, 0f, 1f);
    } else {
        phi_9457_ = 0f;
    }
    let _e1163 = phi_9457_;
    phi_2913_ = _e1157;
    if _e1157 {
        let _e1164 = global_26;
        phi_2913_ = !(_e1164);
    }
    let _e1167 = phi_2913_;
    phi_10020_ = _e1153;
    if (_e1167 && (_e1163 <= 0f)) {
        phi_10020_ = -(_e1153);
    }
    let _e1172 = phi_10020_;
    let _e1174 = global.member_4;
    let _e1176 = normalize(_e1174.xyz);
    let _e1178 = global.member_6;
    let _e1179 = _e1178.xyz;
    let _e1180 = global_16;
    let _e1181 = (_e1179 - _e1180);
    let _e1182 = normalize(_e1181);
    let _e1184 = normalize((_e1176 + _e1182));
    let _e1185 = global_26;
    let _e1187 = (_e853 * select(-1f, 1f, _e1185));
    let _e1189 = global_27[0u];
    let _e1190 = (_e1189 > 0.5f);
    let _e1193 = global.member_5[3u];
    phi_10062_ = 1f;
    phi_10006_ = _e851;
    if ((_e1193 > 0.5f) && _e1190) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1199 = global.member_21[0u];
                let _e1200 = i32(_e1199);
                let _e1202 = global.member_20;
                let _e1207 = global.member_20[3u];
                let _e1208 = (dot(_e1202.xyz, _e1180) + _e1207);
                phi_9463_ = 0i;
                loop {
                    let _e1210 = phi_9463_;
                    local_23 = _e1210;
                    local_24 = _e1210;
                    local_25 = _e1210;
                    local_26 = _e1210;
                    local_27 = _e1210;
                    local_28 = _e1210;
                    local_30 = _e1210;
                    local_31 = _e1210;
                    local_32 = _e1210;
                    let _e1212 = (_e1210 < (_e1200 - 1i));
                    phi_5354_ = _e1212;
                    if _e1212 {
                        let _e1215 = global.member_16[_e1210];
                        phi_5354_ = (_e1208 > _e1215);
                    }
                    let _e1218 = phi_5354_;
                    if _e1218 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_9463_ = (_e1210 + 1i);
                    }
                }
                let _e1222 = local_23;
                let _e1224 = global.member_16[_e1222];
                if (_e1208 > _e1224) {
                    phi_9519_ = vec3<f32>(1f, 1f, 1f);
                    phi_9518_ = 1f;
                    break;
                }
                let _e1228 = local_24;
                let _e1230 = global.member_18[_e1228];
                let _e1232 = (_e1180 + (_e1187 * _e1230));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1236 = local_25;
                        let _e1238 = global.member_14[_e1236];
                        let _e1243 = (_e1238 * vec4<f32>(_e1232.x, _e1232.y, _e1232.z, 1f));
                        let _e1245 = (_e1243.x < 0f);
                        phi_5467_ = _e1245;
                        if !(_e1245) {
                            phi_5467_ = (_e1243.x > 1f);
                        }
                        let _e1249 = phi_5467_;
                        phi_5474_ = _e1249;
                        if !(_e1249) {
                            phi_5474_ = (_e1243.y < 0f);
                        }
                        let _e1254 = phi_5474_;
                        phi_5481_ = _e1254;
                        if !(_e1254) {
                            phi_5481_ = (_e1243.y > 1f);
                        }
                        let _e1259 = phi_5481_;
                        if _e1259 {
                            phi_9476_ = 1f;
                            break;
                        }
                        let _e1261 = local_26;
                        let _e1265 = local_27;
                        let _e1271 = global.member_23;
                        let _e1272 = _e1271.xy;
                        let _e1273 = (vec2<f32>(f32((_e1261 & 1i)), f32((_e1265 >> bitcast<u32>(1i)))) * _e1272);
                        let _e1278 = local_28;
                        let _e1280 = global.member_19[_e1278];
                        let _e1281 = (min(_e1243.z, 1f) - _e1280);
                        let _e1284 = global.member_22;
                        let _e1285 = _e1284.xy;
                        let _e1286 = (_e1285 * 0.5f);
                        let _e1288 = (_e1273 + (_e1243.xy * _e1272));
                        let _e1289 = (_e1273 + _e1286);
                        let _e1291 = ((_e1273 + _e1272) - _e1286);
                        let _e1296 = vec4<f32>(_e1289.x, _e1289.y, _e1291.x, _e1291.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1300 = global.member_22[2u];
                                let _e1301 = i32(_e1300);
                                if (_e1301 <= 0i) {
                                    let _e1305 = clamp(_e1288, _e1296.xy, _e1296.zw);
                                    let _e1310 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1305.x, _e1305.y, _e1281).xy, _e1281);
                                    phi_9475_ = _e1310;
                                    break;
                                }
                                let _e1312 = ((_e1288 / _e1285) + vec2<f32>(0.5f, 0.5f));
                                let _e1313 = floor(_e1312);
                                let _e1314 = (_e1312 - _e1313);
                                let _e1316 = (_e1301 == 1i);
                                if _e1316 {
                                    let _e1317 = (_e1314 * 2f);
                                    local_18[0i] = (vec2<f32>(3f, 3f) - _e1317);
                                    local_18[1i] = (vec2<f32>(1f, 1f) + _e1317);
                                    let _e1323 = local_18[0i];
                                    local_19[0i] = (((vec2<f32>(2f, 2f) - _e1314) / _e1323) - vec2<f32>(1f, 1f));
                                    let _e1327 = local_18[1i];
                                    local_19[1i] = ((_e1314 / _e1327) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1331 = (_e1314 * 3f);
                                    local_18[0i] = (vec2<f32>(4f, 4f) - _e1331);
                                    local_18[1i] = vec2<f32>(7f, 7f);
                                    local_18[2i] = (vec2<f32>(1f, 1f) + _e1331);
                                    let _e1339 = local_18[0i];
                                    local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1314 * 2f)) / _e1339) - vec2<f32>(2f, 2f));
                                    let _e1344 = local_18[1i];
                                    local_19[1i] = ((vec2<f32>(3f, 3f) + _e1314) / _e1344);
                                    let _e1347 = local_18[2i];
                                    local_19[2i] = ((_e1314 / _e1347) + vec2<f32>(2f, 2f));
                                }
                                let _e1352 = select(3i, 2i, _e1316);
                                phi_9468_ = 0f;
                                phi_9465_ = 0i;
                                loop {
                                    let _e1354 = phi_9468_;
                                    let _e1356 = phi_9465_;
                                    local_29 = _e1354;
                                    if (_e1356 < _e1352) {
                                        phi_9474_ = _e1354;
                                        phi_9471_ = 0i;
                                        loop {
                                            let _e1359 = phi_9474_;
                                            let _e1361 = phi_9471_;
                                            local_43 = _e1359;
                                            if (_e1361 < _e1352) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1365 = local_19[_e1361][0u];
                                                let _e1368 = local_19[_e1356][1u];
                                                let _e1374 = clamp((_e1285 * ((_e1313 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1365, _e1368))), _e1296.xy, _e1296.zw);
                                                let _e1377 = local_18[_e1361][0u];
                                                let _e1380 = local_18[_e1356][1u];
                                                let _e1386 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1374.x, _e1374.y, _e1281).xy, _e1281);
                                                phi_9474_ = (_e1359 + ((_e1377 * _e1380) * _e1386));
                                                phi_9471_ = (_e1361 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e3523 = local_43;
                                        phi_9468_ = _e3523;
                                        phi_9465_ = (_e1356 + 1i);
                                    }
                                }
                                let _e1392 = local_29;
                                phi_9475_ = (_e1392 * select(0.0069444445f, 0.0625f, _e1316));
                                break;
                            }
                        }
                        let _e1395 = phi_9475_;
                        phi_9476_ = _e1395;
                        break;
                    }
                }
                let _e1397 = phi_9476_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1399 = local_30;
                let _e1401 = local_20[_e1399];
                let _e1404 = local_31;
                let _e1406 = global.member_17[_e1404];
                phi_9516_ = _e1397;
                phi_9513_ = _e1401;
                if (_e1208 > _e1406) {
                    let _e1410 = ((_e1208 - _e1406) / (_e1224 - _e1406));
                    let _e1412 = local_32;
                    let _e1413 = (_e1412 + 1i);
                    if (_e1413 < _e1200) {
                        let _e1417 = global.member_18[_e1413];
                        let _e1419 = (_e1180 + (_e1187 * _e1417));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1423 = global.member_14[_e1413];
                                let _e1428 = (_e1423 * vec4<f32>(_e1419.x, _e1419.y, _e1419.z, 1f));
                                let _e1430 = (_e1428.x < 0f);
                                phi_5754_ = _e1430;
                                if !(_e1430) {
                                    phi_5754_ = (_e1428.x > 1f);
                                }
                                let _e1434 = phi_5754_;
                                phi_5761_ = _e1434;
                                if !(_e1434) {
                                    phi_5761_ = (_e1428.y < 0f);
                                }
                                let _e1439 = phi_5761_;
                                phi_5768_ = _e1439;
                                if !(_e1439) {
                                    phi_5768_ = (_e1428.y > 1f);
                                }
                                let _e1444 = phi_5768_;
                                if _e1444 {
                                    phi_9496_ = 1f;
                                    break;
                                }
                                let _e1452 = global.member_23;
                                let _e1453 = _e1452.xy;
                                let _e1454 = (vec2<f32>(f32((_e1413 & 1i)), f32((_e1413 >> bitcast<u32>(1i)))) * _e1453);
                                let _e1459 = global.member_19[_e1413];
                                let _e1460 = (min(_e1428.z, 1f) - _e1459);
                                let _e1463 = global.member_22;
                                let _e1464 = _e1463.xy;
                                let _e1465 = (_e1464 * 0.5f);
                                let _e1467 = (_e1454 + (_e1428.xy * _e1453));
                                let _e1468 = (_e1454 + _e1465);
                                let _e1470 = ((_e1454 + _e1453) - _e1465);
                                let _e1475 = vec4<f32>(_e1468.x, _e1468.y, _e1470.x, _e1470.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1479 = global.member_22[2u];
                                        let _e1480 = i32(_e1479);
                                        if (_e1480 <= 0i) {
                                            let _e1484 = clamp(_e1467, _e1475.xy, _e1475.zw);
                                            let _e1489 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1484.x, _e1484.y, _e1460).xy, _e1460);
                                            phi_9495_ = _e1489;
                                            break;
                                        }
                                        let _e1491 = ((_e1467 / _e1464) + vec2<f32>(0.5f, 0.5f));
                                        let _e1492 = floor(_e1491);
                                        let _e1493 = (_e1491 - _e1492);
                                        let _e1495 = (_e1480 == 1i);
                                        if _e1495 {
                                            let _e1496 = (_e1493 * 2f);
                                            local_16[0i] = (vec2<f32>(3f, 3f) - _e1496);
                                            local_16[1i] = (vec2<f32>(1f, 1f) + _e1496);
                                            let _e1502 = local_16[0i];
                                            local_17[0i] = (((vec2<f32>(2f, 2f) - _e1493) / _e1502) - vec2<f32>(1f, 1f));
                                            let _e1506 = local_16[1i];
                                            local_17[1i] = ((_e1493 / _e1506) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1510 = (_e1493 * 3f);
                                            local_16[0i] = (vec2<f32>(4f, 4f) - _e1510);
                                            local_16[1i] = vec2<f32>(7f, 7f);
                                            local_16[2i] = (vec2<f32>(1f, 1f) + _e1510);
                                            let _e1518 = local_16[0i];
                                            local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1493 * 2f)) / _e1518) - vec2<f32>(2f, 2f));
                                            let _e1523 = local_16[1i];
                                            local_17[1i] = ((vec2<f32>(3f, 3f) + _e1493) / _e1523);
                                            let _e1526 = local_16[2i];
                                            local_17[2i] = ((_e1493 / _e1526) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1531 = select(3i, 2i, _e1495);
                                        phi_9488_ = 0f;
                                        phi_9485_ = 0i;
                                        loop {
                                            let _e1533 = phi_9488_;
                                            let _e1535 = phi_9485_;
                                            local_33 = _e1533;
                                            if (_e1535 < _e1531) {
                                                phi_9494_ = _e1533;
                                                phi_9491_ = 0i;
                                                loop {
                                                    let _e1538 = phi_9494_;
                                                    let _e1540 = phi_9491_;
                                                    local_44 = _e1538;
                                                    if (_e1540 < _e1531) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1544 = local_17[_e1540][0u];
                                                        let _e1547 = local_17[_e1535][1u];
                                                        let _e1553 = clamp((_e1464 * ((_e1492 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1544, _e1547))), _e1475.xy, _e1475.zw);
                                                        let _e1556 = local_16[_e1540][0u];
                                                        let _e1559 = local_16[_e1535][1u];
                                                        let _e1565 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1553.x, _e1553.y, _e1460).xy, _e1460);
                                                        phi_9494_ = (_e1538 + ((_e1556 * _e1559) * _e1565));
                                                        phi_9491_ = (_e1540 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3538 = local_44;
                                                phi_9488_ = _e3538;
                                                phi_9485_ = (_e1535 + 1i);
                                            }
                                        }
                                        let _e1571 = local_33;
                                        phi_9495_ = (_e1571 * select(0.0069444445f, 0.0625f, _e1495));
                                        break;
                                    }
                                }
                                let _e1574 = phi_9495_;
                                phi_9496_ = _e1574;
                                break;
                            }
                        }
                        let _e1576 = phi_9496_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1579 = local_21[_e1413];
                        phi_9517_ = mix(_e1397, _e1576, _e1410);
                        phi_9514_ = mix(_e1401, _e1579, vec3(_e1410));
                    } else {
                        phi_9517_ = mix(_e1397, 1f, _e1410);
                        phi_9514_ = _e1401;
                    }
                    let _e1584 = phi_9517_;
                    let _e1586 = phi_9514_;
                    phi_9516_ = _e1584;
                    phi_9513_ = _e1586;
                }
                let _e1588 = phi_9516_;
                let _e1590 = phi_9513_;
                let _e1593 = global.member_22[3u];
                phi_9519_ = select(vec3<f32>(1f, 1f, 1f), _e1590, vec3((_e1593 > 0.5f)));
                phi_9518_ = _e1588;
                break;
            }
        }
        let _e1598 = phi_9519_;
        let _e1600 = phi_9518_;
        phi_10062_ = _e1600;
        phi_10006_ = (_e851 * _e1598);
    }
    let _e1603 = phi_10062_;
    let _e1605 = phi_10006_;
    let _e1607 = global.member_5;
    let _e1611 = global.member_4[3u];
    let _e1612 = (_e1607.xyz * _e1611);
    let _e1615 = global_7.member_6[3u];
    let _e1616 = (_e1615 > 0.5f);
    if _e1616 {
        phi_9849_ = 1f;
    } else {
        let _e1619 = global_7.member_4[3u];
        if _e258 {
            phi_9772_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e408.x > 0f) {
                let _e1624 = textureSampleGrad(global_22, global_4, _e406, _e404.xy, _e404.zw);
                phi_9772_ = (_e1624 * _e408.x);
            }
            let _e1627 = phi_9772_;
            phi_9846_ = _e1627;
            if (_e408.y > 0f) {
                let _e1632 = textureSampleGrad(global_22, global_4, _e402, _e400.xy, _e400.zw);
                phi_9846_ = (_e1627 + (_e1632 * _e408.y));
            }
            let _e1636 = phi_9846_;
            phi_9847_ = _e1636;
            if (_e408.z > 0f) {
                let _e1641 = textureSampleGrad(global_22, global_4, _e398, _e396.xy, _e396.zw);
                phi_9847_ = (_e1636 + (_e1641 * _e408.z));
            }
            let _e1645 = phi_9847_;
            phi_9848_ = _e1645;
        } else {
            let _e1646 = textureSample(global_22, global_4, _e254);
            phi_9848_ = _e1646;
        }
        let _e1648 = phi_9848_;
        phi_9849_ = (1f + (_e1619 * (_e1648.x - 1f)));
    }
    let _e1654 = phi_9849_;
    let _e1656 = global_9[3u];
    let _e1657 = abs(_e1656);
    phi_10160_ = _e1654;
    if (_e1657 > 0f) {
        phi_10160_ = (_e1654 * min(_e1657, 1f));
    }
    let _e1662 = phi_10160_;
    if !(_e1157) {
        let _e1664 = dot(_e1172, _e1176);
        let _e1671 = global_7.member_1[3u];
        let _e1675 = global_7.member_1[2u];
        let _e1682 = global.member_29[0u];
        if (_e1682 > 0.5f) {
            let _e1685 = global.member_29;
            let _e1692 = ((_e1685.z * _e1172.x) - (_e1685.w * _e1172.z));
            let _e1696 = ((_e1685.w * _e1172.x) + (_e1685.z * _e1172.z));
            let _e1700 = (1.092548f * _e1692);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1172.y), (0.488603f * _e1696), (0.488603f * _e1692), (_e1700 * _e1172.y), ((1.092548f * _e1172.y) * _e1696), (0.315392f * (((3f * _e1696) * _e1696) - 1f)), (_e1700 * _e1696), (0.546274f * ((_e1692 * _e1692) - (_e1172.y * _e1172.y))));
            phi_10309_ = vec3<f32>(0f, 0f, 0f);
            phi_10308_ = 0i;
            loop {
                let _e1715 = phi_10309_;
                let _e1717 = phi_10308_;
                local_34 = _e1715;
                if (_e1717 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1721 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e1717, 0i)), 0i);
                    let _e1724 = local_15[_e1717];
                    phi_10309_ = (_e1715 + (_e1721.xyz * _e1724));
                    phi_10308_ = (_e1717 + 1i);
                }
            }
            let _e1729 = local_34;
            let _e1733 = global.member_29[1u];
            phi_10310_ = (max(_e1729, vec3<f32>(0f, 0f, 0f)) * _e1733);
        } else {
            let _e1736 = global.member_9;
            let _e1739 = global.member_8;
            let _e1748 = global.member_8[3u];
            phi_10310_ = (mix(_e1736.xyz, _e1739.xyz, vec3(((_e1172.y * 0.5f) + 0.5f))) * _e1748);
        }
        let _e1751 = phi_10310_;
        let _e1757 = ((_e1605 * ((_e1751 * _e1662) + ((_e1612 * max(_e1664, 0f)) * _e1603))) + ((_e1612 * ((pow(max(dot(_e1172, _e1184), 0f), _e1671) * _e1675) * step(0f, _e1664))) * _e1603));
        let _e1760 = global.member_13[3u];
        phi_10319_ = _e1757;
        if (_e1760 > 0.5f) {
            let _e1763 = global.member_11;
            let _e1768 = global.member_11[3u];
            let _e1770 = global_19;
            let _e1773 = global.member_12;
            let _e1778 = global.member_13;
            let _e1781 = clamp(floor((_e1770.xy * _e1773.xy)), vec2<f32>(0f, 0f), (_e1778.xy - vec2<f32>(1f, 1f)));
            let _e1786 = global.member_12[2u];
            let _e1790 = global.member_12[3u];
            let _e1795 = global.member_13[2u];
            let _e1800 = global.member_13[1u];
            let _e1806 = global.member_13[0u];
            let _e1810 = u32(((((clamp(floor(((log2(max((dot(_e1763.xyz, _e1180) + _e1768), 0.000001f)) * _e1786) + _e1790)), 0f, (_e1795 - 1f)) * _e1800) + _e1781.y) * _e1806) + _e1781.x));
            let _e1817 = global_20.member[(_e1810 >> bitcast<u32>(2i))][(_e1810 & 3u)];
            let _e1818 = (_e1817 & 65535u);
            phi_10320_ = _e1757;
            phi_10317_ = _e1818;
            loop {
                let _e1822 = phi_10320_;
                let _e1824 = phi_10317_;
                local_48 = _e1822;
                if (_e1824 < (_e1818 + (_e1817 >> bitcast<u32>(16i)))) {
                    let _e1827 = (_e1824 / 3u);
                    let _e1834 = global_21.member[(_e1827 >> bitcast<u32>(2i))][(_e1827 & 3u)];
                    let _e1840 = ((_e1834 >> bitcast<u32>(((_e1824 - (_e1827 * 3u)) * 10u))) & 1023u);
                    let _e1843 = global_15.member[_e1840];
                    let _e1845 = (_e1843.xyz - _e1180);
                    let _e1846 = dot(_e1845, _e1845);
                    let _e1848 = (_e1846 * _e1843.w);
                    let _e1851 = clamp((1f - (_e1848 * _e1848)), 0f, 1f);
                    let _e1854 = (_e1845 * inverseSqrt(max(_e1846, 0.00000001f)));
                    let _e1857 = global_17.member[_e1840];
                    let _e1860 = global_18.member[_e1840];
                    let _e1868 = clamp(((dot(-(_e1854), _e1860.xyz) * _e1857.w) + _e1860.w), 0f, 1f);
                    let _e1875 = (_e1857.xyz * ((((_e1851 * _e1851) * _e1868) * _e1868) / max(_e1846, 0.0001f)));
                    phi_10446_ = _e1875;
                    if _e1190 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1879 = global.member_21[2u];
                                let _e1880 = u32(_e1879);
                                if (_e1840 < _e1880) {
                                    let _e1884 = global.member_26[_e1840];
                                    let _e1887 = global.member_15[_e1840];
                                    let _e1896 = (_e1884.z * max((_e1887 * vec4<f32>(_e1180.x, _e1180.y, _e1180.z, 1f)).w, 0f));
                                    let _e1899 = global.member_25[0u];
                                    let _e1905 = global.member_25[1u];
                                    let _e1908 = ((_e1180 + (_e1187 * (_e1896 * _e1899))) + (_e1854 * (_e1896 * _e1905)));
                                    let _e1913 = (_e1887 * vec4<f32>(_e1908.x, _e1908.y, _e1908.z, 1f));
                                    if (_e1913.w <= 0f) {
                                        phi_10392_ = 1f;
                                        break;
                                    }
                                    let _e1918 = (_e1913.xyz / vec3(_e1913.w));
                                    let _e1920 = (_e1918.x < 0f);
                                    phi_6470_ = _e1920;
                                    if !(_e1920) {
                                        phi_6470_ = (_e1918.x > 1f);
                                    }
                                    let _e1924 = phi_6470_;
                                    phi_6477_ = _e1924;
                                    if !(_e1924) {
                                        phi_6477_ = (_e1918.y < 0f);
                                    }
                                    let _e1929 = phi_6477_;
                                    phi_6484_ = _e1929;
                                    if !(_e1929) {
                                        phi_6484_ = (_e1918.y > 1f);
                                    }
                                    let _e1934 = phi_6484_;
                                    phi_6491_ = _e1934;
                                    if !(_e1934) {
                                        phi_6491_ = (_e1918.z > 1f);
                                    }
                                    let _e1939 = phi_6491_;
                                    if _e1939 {
                                        phi_10392_ = 1f;
                                        break;
                                    }
                                    let _e1942 = _e1884.xy;
                                    let _e1944 = global.member_23;
                                    let _e1945 = _e1944.zw;
                                    let _e1947 = global.member_22;
                                    let _e1948 = _e1947.xy;
                                    let _e1949 = (_e1948 * 0.5f);
                                    let _e1951 = (_e1942 + (_e1918.xy * _e1945));
                                    let _e1952 = (_e1942 + _e1949);
                                    let _e1954 = ((_e1942 + _e1945) - _e1949);
                                    let _e1959 = vec4<f32>(_e1952.x, _e1952.y, _e1954.x, _e1954.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e1963 = global.member_22[2u];
                                            let _e1964 = i32(_e1963);
                                            if (_e1964 <= 0i) {
                                                let _e1968 = clamp(_e1951, _e1959.xy, _e1959.zw);
                                                let _e1973 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1968.x, _e1968.y, _e1918.z).xy, _e1918.z);
                                                phi_10391_ = _e1973;
                                                break;
                                            }
                                            let _e1975 = ((_e1951 / _e1948) + vec2<f32>(0.5f, 0.5f));
                                            let _e1976 = floor(_e1975);
                                            let _e1977 = (_e1975 - _e1976);
                                            let _e1979 = (_e1964 == 1i);
                                            if _e1979 {
                                                let _e1980 = (_e1977 * 2f);
                                                local_11[0i] = (vec2<f32>(3f, 3f) - _e1980);
                                                local_11[1i] = (vec2<f32>(1f, 1f) + _e1980);
                                                let _e1986 = local_11[0i];
                                                local_12[0i] = (((vec2<f32>(2f, 2f) - _e1977) / _e1986) - vec2<f32>(1f, 1f));
                                                let _e1990 = local_11[1i];
                                                local_12[1i] = ((_e1977 / _e1990) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e1994 = (_e1977 * 3f);
                                                local_11[0i] = (vec2<f32>(4f, 4f) - _e1994);
                                                local_11[1i] = vec2<f32>(7f, 7f);
                                                local_11[2i] = (vec2<f32>(1f, 1f) + _e1994);
                                                let _e2002 = local_11[0i];
                                                local_12[0i] = (((vec2<f32>(3f, 3f) - (_e1977 * 2f)) / _e2002) - vec2<f32>(2f, 2f));
                                                let _e2007 = local_11[1i];
                                                local_12[1i] = ((vec2<f32>(3f, 3f) + _e1977) / _e2007);
                                                let _e2010 = local_11[2i];
                                                local_12[2i] = ((_e1977 / _e2010) + vec2<f32>(2f, 2f));
                                            }
                                            let _e2015 = select(3i, 2i, _e1979);
                                            phi_10384_ = 0f;
                                            phi_10381_ = 0i;
                                            loop {
                                                let _e2017 = phi_10384_;
                                                let _e2019 = phi_10381_;
                                                local_35 = _e2017;
                                                if (_e2019 < _e2015) {
                                                    phi_10390_ = _e2017;
                                                    phi_10387_ = 0i;
                                                    loop {
                                                        let _e2022 = phi_10390_;
                                                        let _e2024 = phi_10387_;
                                                        local_46 = _e2022;
                                                        if (_e2024 < _e2015) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e2028 = local_12[_e2024][0u];
                                                            let _e2031 = local_12[_e2019][1u];
                                                            let _e2037 = clamp((_e1948 * ((_e1976 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2028, _e2031))), _e1959.xy, _e1959.zw);
                                                            let _e2040 = local_11[_e2024][0u];
                                                            let _e2043 = local_11[_e2019][1u];
                                                            let _e2049 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2037.x, _e2037.y, _e1918.z).xy, _e1918.z);
                                                            phi_10390_ = (_e2022 + ((_e2040 * _e2043) * _e2049));
                                                            phi_10387_ = (_e2024 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3573 = local_46;
                                                    phi_10384_ = _e3573;
                                                    phi_10381_ = (_e2019 + 1i);
                                                }
                                            }
                                            let _e2055 = local_35;
                                            phi_10391_ = (_e2055 * select(0.0069444445f, 0.0625f, _e1979));
                                            break;
                                        }
                                    }
                                    let _e2058 = phi_10391_;
                                    phi_10392_ = _e2058;
                                    break;
                                }
                                let _e2059 = (_e1840 - _e1880);
                                let _e2062 = global.member_21[3u];
                                if (_e2059 >= u32(_e2062)) {
                                    phi_10392_ = 1f;
                                    break;
                                }
                                let _e2067 = global.member_27[_e2059];
                                let _e2070 = global.member_28[_e2059];
                                let _e2072 = _e2067.xyz;
                                let _e2075 = (_e2067.w * length((_e1180 - _e2072)));
                                let _e2078 = global.member_25[0u];
                                let _e2084 = global.member_25[1u];
                                let _e2088 = (((_e1180 + (_e1187 * (_e2075 * _e2078))) + (_e1854 * (_e2075 * _e2084))) - _e2072);
                                let _e2089 = abs(_e2088);
                                let _e2092 = (_e2089.x >= _e2089.y);
                                phi_6561_ = _e2092;
                                if _e2092 {
                                    phi_6561_ = (_e2089.x >= _e2089.z);
                                }
                                let _e2096 = phi_6561_;
                                if _e2096 {
                                    phi_10368_ = select(1i, 0i, (_e2088.x > 0f));
                                    phi_10366_ = _e2089.x;
                                } else {
                                    let _e2101 = (_e2089.y >= _e2089.z);
                                    if _e2101 {
                                        phi_10369_ = select(3i, 2i, (_e2088.y > 0f));
                                    } else {
                                        phi_10369_ = select(5i, 4i, (_e2088.z > 0f));
                                    }
                                    let _e2109 = phi_10369_;
                                    phi_10368_ = _e2109;
                                    phi_10366_ = select(_e2089.z, _e2089.y, _e2101);
                                }
                                let _e2112 = phi_10368_;
                                let _e2114 = phi_10366_;
                                if (_e2114 <= 0f) {
                                    phi_10392_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2117 = local_13[_e2112];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2120 = local_14[_e2112];
                                let _e2125 = global.member_24[2u];
                                let _e2128 = (vec2<f32>(dot(_e2088, _e2117), dot(_e2088, _e2120)) / vec2((_e2114 * _e2125)));
                                let _e2132 = (_e2070.z + (_e2070.w / _e2114));
                                if (_e2132 > 1f) {
                                    phi_10392_ = 1f;
                                    break;
                                }
                                let _e2147 = global.member_24;
                                let _e2148 = _e2147.xy;
                                let _e2150 = (_e2070.xy + (vec2<f32>(f32((_e2112 - (i32(floor((f32(_e2112) / f32(3i)))) * 3i))), f32((_e2112 / 3i))) * _e2148));
                                let _e2159 = global.member_22;
                                let _e2160 = _e2159.xy;
                                let _e2161 = (_e2160 * 0.5f);
                                let _e2163 = (_e2150 + (vec2<f32>((0.5f + (0.5f * _e2128.x)), (0.5f - (0.5f * _e2128.y))) * _e2148));
                                let _e2164 = (_e2150 + _e2161);
                                let _e2166 = ((_e2150 + _e2148) - _e2161);
                                let _e2171 = vec4<f32>(_e2164.x, _e2164.y, _e2166.x, _e2166.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2175 = global.member_22[2u];
                                        let _e2176 = i32(_e2175);
                                        if (_e2176 <= 0i) {
                                            let _e2180 = clamp(_e2163, _e2171.xy, _e2171.zw);
                                            let _e2185 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2180.x, _e2180.y, _e2132).xy, _e2132);
                                            phi_10380_ = _e2185;
                                            break;
                                        }
                                        let _e2187 = ((_e2163 / _e2160) + vec2<f32>(0.5f, 0.5f));
                                        let _e2188 = floor(_e2187);
                                        let _e2189 = (_e2187 - _e2188);
                                        let _e2191 = (_e2176 == 1i);
                                        if _e2191 {
                                            let _e2192 = (_e2189 * 2f);
                                            local_9[0i] = (vec2<f32>(3f, 3f) - _e2192);
                                            local_9[1i] = (vec2<f32>(1f, 1f) + _e2192);
                                            let _e2198 = local_9[0i];
                                            local_10[0i] = (((vec2<f32>(2f, 2f) - _e2189) / _e2198) - vec2<f32>(1f, 1f));
                                            let _e2202 = local_9[1i];
                                            local_10[1i] = ((_e2189 / _e2202) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2206 = (_e2189 * 3f);
                                            local_9[0i] = (vec2<f32>(4f, 4f) - _e2206);
                                            local_9[1i] = vec2<f32>(7f, 7f);
                                            local_9[2i] = (vec2<f32>(1f, 1f) + _e2206);
                                            let _e2214 = local_9[0i];
                                            local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2189 * 2f)) / _e2214) - vec2<f32>(2f, 2f));
                                            let _e2219 = local_9[1i];
                                            local_10[1i] = ((vec2<f32>(3f, 3f) + _e2189) / _e2219);
                                            let _e2222 = local_9[2i];
                                            local_10[2i] = ((_e2189 / _e2222) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2227 = select(3i, 2i, _e2191);
                                        phi_10373_ = 0f;
                                        phi_10370_ = 0i;
                                        loop {
                                            let _e2229 = phi_10373_;
                                            let _e2231 = phi_10370_;
                                            local_36 = _e2229;
                                            if (_e2231 < _e2227) {
                                                phi_10379_ = _e2229;
                                                phi_10376_ = 0i;
                                                loop {
                                                    let _e2234 = phi_10379_;
                                                    let _e2236 = phi_10376_;
                                                    local_47 = _e2234;
                                                    if (_e2236 < _e2227) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2240 = local_10[_e2236][0u];
                                                        let _e2243 = local_10[_e2231][1u];
                                                        let _e2249 = clamp((_e2160 * ((_e2188 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2240, _e2243))), _e2171.xy, _e2171.zw);
                                                        let _e2252 = local_9[_e2236][0u];
                                                        let _e2255 = local_9[_e2231][1u];
                                                        let _e2261 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2249.x, _e2249.y, _e2132).xy, _e2132);
                                                        phi_10379_ = (_e2234 + ((_e2252 * _e2255) * _e2261));
                                                        phi_10376_ = (_e2236 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3585 = local_47;
                                                phi_10373_ = _e3585;
                                                phi_10370_ = (_e2231 + 1i);
                                            }
                                        }
                                        let _e2267 = local_36;
                                        phi_10380_ = (_e2267 * select(0.0069444445f, 0.0625f, _e2191));
                                        break;
                                    }
                                }
                                let _e2270 = phi_10380_;
                                phi_10392_ = _e2270;
                                break;
                            }
                        }
                        let _e2272 = phi_10392_;
                        phi_10446_ = (_e1875 * _e2272);
                    }
                    let _e2275 = phi_10446_;
                    let _e2276 = dot(_e1172, _e1854);
                    local_45 = (_e1822 + (((_e1605 * max(_e2276, 0f)) * _e2275) + (_e2275 * ((pow(max(dot(_e1172, normalize((_e1854 + _e1182))), 0f), _e1671) * _e1675) * step(0f, _e2276)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3565 = local_45;
                    phi_10320_ = _e3565;
                    phi_10317_ = (_e1824 + bitcast<u32>(1i));
                }
            }
            let _e3595 = local_48;
            phi_10319_ = _e3595;
        }
        let _e2294 = phi_10319_;
        phi_10318_ = _e2294;
    } else {
        if _e258 {
            phi_9879_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e408.x > 0f) {
                let _e2299 = textureSampleGrad(global_28, global_4, _e406, _e404.xy, _e404.zw);
                phi_9879_ = (_e2299 * _e408.x);
            }
            let _e2302 = phi_9879_;
            phi_9893_ = _e2302;
            if (_e408.y > 0f) {
                let _e2307 = textureSampleGrad(global_28, global_4, _e402, _e400.xy, _e400.zw);
                phi_9893_ = (_e2302 + (_e2307 * _e408.y));
            }
            let _e2311 = phi_9893_;
            phi_9894_ = _e2311;
            if (_e408.z > 0f) {
                let _e2316 = textureSampleGrad(global_28, global_4, _e398, _e396.xy, _e396.zw);
                phi_9894_ = (_e2311 + (_e2316 * _e408.z));
            }
            let _e2320 = phi_9894_;
            phi_9895_ = _e2320;
        } else {
            let _e2321 = textureSample(global_28, global_4, _e254);
            phi_9895_ = _e2321;
        }
        let _e2323 = phi_9895_;
        let _e2326 = global_7.member_4[0u];
        let _e2329 = clamp((_e2326 * _e2323.z), 0f, 1f);
        let _e2332 = global_7.member_4[1u];
        let _e2335 = clamp((_e2332 * _e2323.y), 0.045f, 1f);
        phi_10011_ = _e2329;
        phi_9998_ = _e2335;
        if (_e849 > 0f) {
            phi_10011_ = mix(_e2329, _e847.y, _e849);
            phi_9998_ = mix(_e2335, max(_e847.x, 0.045f), _e849);
        }
        let _e2343 = phi_10011_;
        let _e2345 = phi_9998_;
        let _e2346 = (_e2345 * _e2345);
        let _e2348 = (_e1605 * (1f - _e2343));
        let _e2350 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1605, vec3(_e2343));
        let _e2351 = (_e1163 > 0f);
        phi_10047_ = _e1172;
        if _e2351 {
            let _e2352 = dpdx(_e1180);
            let _e2353 = dpdy(_e1180);
            let _e2354 = cross(_e2352, _e2353);
            phi_10048_ = _e1172;
            if (dot(_e2354, _e2354) > 0.00000000000000000001f) {
                phi_10048_ = normalize(((normalize(_e2354) * select(1f, -1f, (dot(_e2354, _e1182) < 0f))) + (_e1172 - _e853)));
            }
            let _e2366 = phi_10048_;
            phi_10047_ = _e2366;
        }
        let _e2368 = phi_10047_;
        let _e2370 = max(dot(_e2368, _e1182), 0.0001f);
        let _e2373 = dot(_e2368, _e1176);
        let _e2374 = clamp(_e2373, 0f, 1f);
        let _e2376 = clamp(dot(_e2368, _e1184), 0f, 1f);
        let _e2378 = clamp(dot(_e1182, _e1184), 0f, 1f);
        phi_10052_ = _e2370;
        phi_10051_ = _e2378;
        if _e2351 {
            phi_10052_ = max(_e2370, 0.5f);
            phi_10051_ = max(_e2378, 0.5f);
        }
        let _e2382 = phi_10052_;
        let _e2384 = phi_10051_;
        let _e2387 = (vec3<f32>(1f, 1f, 1f) - _e2350);
        let _e2389 = (_e2350 + (_e2387 * pow((1f - _e2384), 5f)));
        let _e2390 = (_e2346 * _e2346);
        let _e2392 = (_e2390 - 1f);
        let _e2394 = (((_e2376 * _e2376) * _e2392) + 1f);
        let _e2399 = (1f - _e2390);
        let _e2402 = sqrt((((_e2382 * _e2382) * _e2399) + _e2390));
        let _e2421 = ((((((vec3<f32>(1f, 1f, 1f) - _e2389) * _e2348) * clamp(dot(_e1172, _e1176), 0f, 1f)) + (((_e2389 * ((_e2390 / ((3.1415927f * _e2394) * _e2394)) * (0.5f / max(((_e2374 * _e2402) + (_e2382 * sqrt((((_e2374 * _e2374) * _e2399) + _e2390)))), 0.00001f)))) * 3.1415927f) * _e2374)) * _e1612) * _e1603);
        phi_10174_ = _e2421;
        if _e2351 {
            phi_10174_ = (_e2421 + (((((_e2348 * _e1612) * _e1603) * _e1163) * clamp(-(_e2373), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1182), _e1176), 0f, 1f), 3f)))));
        }
        let _e2437 = phi_10174_;
        let _e2440 = global.member_29[0u];
        if (_e2440 > 0.5f) {
            let _e2446 = textureSample(global_5, global_6, (((vec2<f32>(_e2382, _e2345) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2449 = global.member_29;
            let _e2456 = ((_e2449.z * _e1172.x) - (_e2449.w * _e1172.z));
            let _e2460 = ((_e2449.w * _e1172.x) + (_e2449.z * _e1172.z));
            let _e2464 = (1.092548f * _e2456);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1172.y), (0.488603f * _e2460), (0.488603f * _e2456), (_e2464 * _e1172.y), ((1.092548f * _e1172.y) * _e2460), (0.315392f * (((3f * _e2460) * _e2460) - 1f)), (_e2464 * _e2460), (0.546274f * ((_e2456 * _e2456) - (_e1172.y * _e1172.y))));
            phi_10078_ = vec3<f32>(0f, 0f, 0f);
            phi_10077_ = 0i;
            loop {
                let _e2479 = phi_10078_;
                let _e2481 = phi_10077_;
                local_37 = _e2479;
                if (_e2481 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2485 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e2481, 0i)), 0i);
                    let _e2488 = local_8[_e2481];
                    phi_10078_ = (_e2479 + (_e2485.xyz * _e2488));
                    phi_10077_ = (_e2481 + 1i);
                }
            }
            let _e2493 = local_37;
            let _e2497 = global.member_29[1u];
            let _e2500 = reflect(-(_e1182), _e2368);
            let _e2517 = vec2<f32>(((atan2(((_e2449.z * _e2500.x) - (_e2449.w * _e2500.z)), -(((_e2449.w * _e2500.x) + (_e2449.z * _e2500.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2500.y, -1f, 1f)) * 0.31830987f));
            let _e2518 = (_e2345 * 5f);
            let _e2520 = min(i32(_e2518), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2522 = local_6[_e2520];
            let _e2526 = ((_e2517 * vec2<f32>(_e2522.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2527 = floor(_e2526);
            let _e2528 = (_e2526 - _e2527);
            let _e2530 = i32(_e2527.x);
            let _e2532 = i32(_e2527.y);
            phi_10081_ = _e2530;
            if (_e2530 < 0i) {
                phi_10081_ = (_e2530 + _e2522.z);
            }
            let _e2537 = phi_10081_;
            phi_10082_ = _e2537;
            if (_e2537 >= _e2522.z) {
                phi_10082_ = (_e2537 - _e2522.z);
            }
            let _e2542 = phi_10082_;
            let _e2543 = (_e2542 + 1i);
            let _e2545 = select(_e2543, 0i, (_e2543 == _e2522.z));
            let _e2549 = min((_e2532 + 1i), (_e2522.w - 1i));
            let _e2550 = max(_e2532, 0i);
            let _e2551 = _e2522.xy;
            let _e2554 = textureLoad(global_3, (_e2551 + vec2<i32>(_e2542, _e2550)), 0i);
            let _e2558 = textureLoad(global_3, (_e2551 + vec2<i32>(_e2545, _e2550)), 0i);
            let _e2562 = textureLoad(global_3, (_e2551 + vec2<i32>(_e2542, _e2549)), 0i);
            let _e2566 = textureLoad(global_3, (_e2551 + vec2<i32>(_e2545, _e2549)), 0i);
            let _e2569 = vec3(_e2528.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2577 = local_7[(_e2520 + 1i)];
            let _e2581 = ((_e2517 * vec2<f32>(_e2577.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2582 = floor(_e2581);
            let _e2583 = (_e2581 - _e2582);
            let _e2585 = i32(_e2582.x);
            let _e2587 = i32(_e2582.y);
            phi_10088_ = _e2585;
            if (_e2585 < 0i) {
                phi_10088_ = (_e2585 + _e2577.z);
            }
            let _e2592 = phi_10088_;
            phi_10089_ = _e2592;
            if (_e2592 >= _e2577.z) {
                phi_10089_ = (_e2592 - _e2577.z);
            }
            let _e2597 = phi_10089_;
            let _e2598 = (_e2597 + 1i);
            let _e2600 = select(_e2598, 0i, (_e2598 == _e2577.z));
            let _e2604 = min((_e2587 + 1i), (_e2577.w - 1i));
            let _e2605 = max(_e2587, 0i);
            let _e2606 = _e2577.xy;
            let _e2609 = textureLoad(global_3, (_e2606 + vec2<i32>(_e2597, _e2605)), 0i);
            let _e2613 = textureLoad(global_3, (_e2606 + vec2<i32>(_e2600, _e2605)), 0i);
            let _e2617 = textureLoad(global_3, (_e2606 + vec2<i32>(_e2597, _e2604)), 0i);
            let _e2621 = textureLoad(global_3, (_e2606 + vec2<i32>(_e2600, _e2604)), 0i);
            let _e2624 = vec3(_e2583.x);
            phi_10132_ = (max(_e2493, vec3<f32>(0f, 0f, 0f)) * _e2497);
            phi_10120_ = _e2446.xy;
            phi_10096_ = (mix(mix(mix(_e2554.xyz, _e2558.xyz, _e2569), mix(_e2562.xyz, _e2566.xyz, _e2569), vec3(_e2528.y)), mix(mix(_e2609.xyz, _e2613.xyz, _e2624), mix(_e2617.xyz, _e2621.xyz, _e2624), vec3(_e2583.y)), vec3((_e2518 - f32(_e2520)))) * _e2497);
        } else {
            let _e2636 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2345) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e2649 = global.member_9;
            let _e2650 = _e2649.xyz;
            let _e2652 = global.member_8;
            let _e2653 = _e2652.xyz;
            let _e2661 = global.member_8[3u];
            let _e2662 = (mix(_e2650, _e2653, vec3(((_e1172.y * 0.5f) + 0.5f))) * _e2661);
            phi_10132_ = _e2662;
            phi_10120_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e2636.x * _e2636.x), exp2((-9.28f * _e2382))) * _e2636.x) + _e2636.y)) + _e2636.zw);
            phi_10096_ = mix((mix(_e2650, _e2653, vec3(((reflect(-(_e1182), _e2368).y * 0.5f) + 0.5f))) * _e2661), _e2662, vec3(_e2345));
        }
        let _e2674 = phi_10132_;
        let _e2676 = phi_10120_;
        let _e2678 = phi_10096_;
        phi_3402_ = _e1616;
        if _e1616 {
            let _e2681 = global.member_33[2u];
            phi_3402_ = (_e2681 > 0.5f);
        }
        let _e2684 = phi_3402_;
        phi_10141_ = _e2678;
        if _e2684 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2687 = global.member_31;
                    let _e2688 = _e2687.xyz;
                    let _e2691 = global.member_33[0u];
                    let _e2696 = global.member_31[3u];
                    let _e2705 = global.member_32[1u];
                    let _e2711 = global.member_32[0u];
                    let _e2714 = (((_e2711 * (1f - smoothstep((_e2691 * 0.5f), _e2691, abs((dot(_e2688, _e1180) - _e2696))))) * smoothstep(0.5f, 0.9f, dot(_e1187, _e2688))) * (1f - smoothstep((_e2705 * 0.5f), _e2705, _e2345)));
                    if (_e2714 <= 0f) {
                        phi_10117_ = _e2678;
                        break;
                    }
                    let _e2721 = global.member_32[3u];
                    let _e2723 = (_e1180 + ((_e1172 - (_e2688 * dot(_e1172, _e2688))) * _e2721));
                    let _e2725 = global.member_30;
                    let _e2730 = (_e2725 * vec4<f32>(_e2723.x, _e2723.y, _e2723.z, 1f));
                    let _e2742 = global.member_32[2u];
                    phi_10116_ = 0f;
                    phi_10115_ = vec3<f32>(0f, 0f, 0f);
                    phi_10114_ = 0i;
                    loop {
                        let _e2745 = phi_10116_;
                        let _e2747 = phi_10115_;
                        let _e2749 = phi_10114_;
                        local_38 = _e2747;
                        local_39 = _e2745;
                        if (_e2749 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e2751 = f32(_e2749);
                            let _e2756 = (_e2751 * 2.3999631f);
                            let _e2760 = global.member_33[1u];
                            let _e2765 = ((((vec2<f32>(_e2730.x, -(_e2730.y)) / vec2(_e2730.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e2756) * _e2760), sin(_e2756)) * (sqrt(((_e2751 + 0.5f) * 0.083333336f)) * (_e2742 * _e2345))));
                            let _e2767 = min(_e2765, (vec2<f32>(1f, 1f) - _e2765));
                            let _e2771 = smoothstep(0f, 0.04f, min(_e2767.x, _e2767.y));
                            let _e2773 = textureSampleLevel(global_22, global_4, clamp(_e2765, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e2774 = _e2773.xyz;
                            phi_10116_ = (_e2745 + (_e2773.w * _e2771));
                            phi_10115_ = (_e2747 + ((_e2774 / (vec3<f32>(1f, 1f, 1f) - min(_e2774, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e2771));
                            phi_10114_ = (_e2749 + 1i);
                        }
                    }
                    let _e2785 = local_38;
                    let _e2788 = local_39;
                    phi_10117_ = mix(_e2678, ((_e2785 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e2678 * (1f - (_e2788 * 0.083333336f)))), vec3(_e2714));
                    break;
                }
            }
            let _e2796 = phi_10117_;
            phi_10141_ = _e2796;
        }
        let _e2798 = phi_10141_;
        let _e2803 = ((_e2350 * _e2676.x) + vec3(_e2676.y));
        let _e2810 = (_e2437 + (((((vec3<f32>(1f, 1f, 1f) - _e2803) * _e2348) * _e2674) + (_e2803 * _e2798)) * _e1662));
        let _e2813 = global.member_13[3u];
        phi_10321_ = _e2810;
        if (_e2813 > 0.5f) {
            let _e2816 = global.member_11;
            let _e2821 = global.member_11[3u];
            let _e2823 = global_19;
            let _e2826 = global.member_12;
            let _e2831 = global.member_13;
            let _e2834 = clamp(floor((_e2823.xy * _e2826.xy)), vec2<f32>(0f, 0f), (_e2831.xy - vec2<f32>(1f, 1f)));
            let _e2839 = global.member_12[2u];
            let _e2843 = global.member_12[3u];
            let _e2848 = global.member_13[2u];
            let _e2853 = global.member_13[1u];
            let _e2859 = global.member_13[0u];
            let _e2863 = u32(((((clamp(floor(((log2(max((dot(_e2816.xyz, _e1180) + _e2821), 0.000001f)) * _e2839) + _e2843)), 0f, (_e2848 - 1f)) * _e2853) + _e2834.y) * _e2859) + _e2834.x));
            let _e2870 = global_20.member[(_e2863 >> bitcast<u32>(2i))][(_e2863 & 3u)];
            let _e2871 = (_e2870 & 65535u);
            phi_10274_ = _e2810;
            phi_10177_ = _e2871;
            loop {
                let _e2875 = phi_10274_;
                let _e2877 = phi_10177_;
                local_52 = _e2875;
                if (_e2877 < (_e2871 + (_e2870 >> bitcast<u32>(16i)))) {
                    let _e2880 = (_e2877 / 3u);
                    let _e2887 = global_21.member[(_e2880 >> bitcast<u32>(2i))][(_e2880 & 3u)];
                    let _e2893 = ((_e2887 >> bitcast<u32>(((_e2877 - (_e2880 * 3u)) * 10u))) & 1023u);
                    let _e2896 = global_15.member[_e2893];
                    let _e2898 = (_e2896.xyz - _e1180);
                    let _e2899 = dot(_e2898, _e2898);
                    let _e2901 = (_e2899 * _e2896.w);
                    let _e2904 = clamp((1f - (_e2901 * _e2901)), 0f, 1f);
                    let _e2907 = (_e2898 * inverseSqrt(max(_e2899, 0.00000001f)));
                    let _e2910 = global_17.member[_e2893];
                    let _e2913 = global_18.member[_e2893];
                    let _e2921 = clamp(((dot(-(_e2907), _e2913.xyz) * _e2910.w) + _e2913.w), 0f, 1f);
                    let _e2928 = (_e2910.xyz * ((((_e2904 * _e2904) * _e2921) * _e2921) / max(_e2899, 0.0001f)));
                    phi_10272_ = _e2928;
                    if _e1190 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2932 = global.member_21[2u];
                                let _e2933 = u32(_e2932);
                                if (_e2893 < _e2933) {
                                    let _e2937 = global.member_26[_e2893];
                                    let _e2940 = global.member_15[_e2893];
                                    let _e2949 = (_e2937.z * max((_e2940 * vec4<f32>(_e1180.x, _e1180.y, _e1180.z, 1f)).w, 0f));
                                    let _e2952 = global.member_25[0u];
                                    let _e2958 = global.member_25[1u];
                                    let _e2961 = ((_e1180 + (_e1187 * (_e2949 * _e2952))) + (_e2907 * (_e2949 * _e2958)));
                                    let _e2966 = (_e2940 * vec4<f32>(_e2961.x, _e2961.y, _e2961.z, 1f));
                                    if (_e2966.w <= 0f) {
                                        phi_10204_ = 1f;
                                        break;
                                    }
                                    let _e2971 = (_e2966.xyz / vec3(_e2966.w));
                                    let _e2973 = (_e2971.x < 0f);
                                    phi_8213_ = _e2973;
                                    if !(_e2973) {
                                        phi_8213_ = (_e2971.x > 1f);
                                    }
                                    let _e2977 = phi_8213_;
                                    phi_8220_ = _e2977;
                                    if !(_e2977) {
                                        phi_8220_ = (_e2971.y < 0f);
                                    }
                                    let _e2982 = phi_8220_;
                                    phi_8227_ = _e2982;
                                    if !(_e2982) {
                                        phi_8227_ = (_e2971.y > 1f);
                                    }
                                    let _e2987 = phi_8227_;
                                    phi_8234_ = _e2987;
                                    if !(_e2987) {
                                        phi_8234_ = (_e2971.z > 1f);
                                    }
                                    let _e2992 = phi_8234_;
                                    if _e2992 {
                                        phi_10204_ = 1f;
                                        break;
                                    }
                                    let _e2995 = _e2937.xy;
                                    let _e2997 = global.member_23;
                                    let _e2998 = _e2997.zw;
                                    let _e3000 = global.member_22;
                                    let _e3001 = _e3000.xy;
                                    let _e3002 = (_e3001 * 0.5f);
                                    let _e3004 = (_e2995 + (_e2971.xy * _e2998));
                                    let _e3005 = (_e2995 + _e3002);
                                    let _e3007 = ((_e2995 + _e2998) - _e3002);
                                    let _e3012 = vec4<f32>(_e3005.x, _e3005.y, _e3007.x, _e3007.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3016 = global.member_22[2u];
                                            let _e3017 = i32(_e3016);
                                            if (_e3017 <= 0i) {
                                                let _e3021 = clamp(_e3004, _e3012.xy, _e3012.zw);
                                                let _e3026 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3021.x, _e3021.y, _e2971.z).xy, _e2971.z);
                                                phi_10203_ = _e3026;
                                                break;
                                            }
                                            let _e3028 = ((_e3004 / _e3001) + vec2<f32>(0.5f, 0.5f));
                                            let _e3029 = floor(_e3028);
                                            let _e3030 = (_e3028 - _e3029);
                                            let _e3032 = (_e3017 == 1i);
                                            if _e3032 {
                                                let _e3033 = (_e3030 * 2f);
                                                local_2[0i] = (vec2<f32>(3f, 3f) - _e3033);
                                                local_2[1i] = (vec2<f32>(1f, 1f) + _e3033);
                                                let _e3039 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(2f, 2f) - _e3030) / _e3039) - vec2<f32>(1f, 1f));
                                                let _e3043 = local_2[1i];
                                                local_3[1i] = ((_e3030 / _e3043) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e3047 = (_e3030 * 3f);
                                                local_2[0i] = (vec2<f32>(4f, 4f) - _e3047);
                                                local_2[1i] = vec2<f32>(7f, 7f);
                                                local_2[2i] = (vec2<f32>(1f, 1f) + _e3047);
                                                let _e3055 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3030 * 2f)) / _e3055) - vec2<f32>(2f, 2f));
                                                let _e3060 = local_2[1i];
                                                local_3[1i] = ((vec2<f32>(3f, 3f) + _e3030) / _e3060);
                                                let _e3063 = local_2[2i];
                                                local_3[2i] = ((_e3030 / _e3063) + vec2<f32>(2f, 2f));
                                            }
                                            let _e3068 = select(3i, 2i, _e3032);
                                            phi_10196_ = 0f;
                                            phi_10193_ = 0i;
                                            loop {
                                                let _e3070 = phi_10196_;
                                                let _e3072 = phi_10193_;
                                                local_40 = _e3070;
                                                if (_e3072 < _e3068) {
                                                    phi_10202_ = _e3070;
                                                    phi_10199_ = 0i;
                                                    loop {
                                                        let _e3075 = phi_10202_;
                                                        let _e3077 = phi_10199_;
                                                        local_50 = _e3075;
                                                        if (_e3077 < _e3068) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3081 = local_3[_e3077][0u];
                                                            let _e3084 = local_3[_e3072][1u];
                                                            let _e3090 = clamp((_e3001 * ((_e3029 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3081, _e3084))), _e3012.xy, _e3012.zw);
                                                            let _e3093 = local_2[_e3077][0u];
                                                            let _e3096 = local_2[_e3072][1u];
                                                            let _e3102 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3090.x, _e3090.y, _e2971.z).xy, _e2971.z);
                                                            phi_10202_ = (_e3075 + ((_e3093 * _e3096) * _e3102));
                                                            phi_10199_ = (_e3077 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3635 = local_50;
                                                    phi_10196_ = _e3635;
                                                    phi_10193_ = (_e3072 + 1i);
                                                }
                                            }
                                            let _e3108 = local_40;
                                            phi_10203_ = (_e3108 * select(0.0069444445f, 0.0625f, _e3032));
                                            break;
                                        }
                                    }
                                    let _e3111 = phi_10203_;
                                    phi_10204_ = _e3111;
                                    break;
                                }
                                let _e3112 = (_e2893 - _e2933);
                                let _e3115 = global.member_21[3u];
                                if (_e3112 >= u32(_e3115)) {
                                    phi_10204_ = 1f;
                                    break;
                                }
                                let _e3120 = global.member_27[_e3112];
                                let _e3123 = global.member_28[_e3112];
                                let _e3125 = _e3120.xyz;
                                let _e3128 = (_e3120.w * length((_e1180 - _e3125)));
                                let _e3131 = global.member_25[0u];
                                let _e3137 = global.member_25[1u];
                                let _e3141 = (((_e1180 + (_e1187 * (_e3128 * _e3131))) + (_e2907 * (_e3128 * _e3137))) - _e3125);
                                let _e3142 = abs(_e3141);
                                let _e3145 = (_e3142.x >= _e3142.y);
                                phi_8304_ = _e3145;
                                if _e3145 {
                                    phi_8304_ = (_e3142.x >= _e3142.z);
                                }
                                let _e3149 = phi_8304_;
                                if _e3149 {
                                    phi_10180_ = select(1i, 0i, (_e3141.x > 0f));
                                    phi_10178_ = _e3142.x;
                                } else {
                                    let _e3154 = (_e3142.y >= _e3142.z);
                                    if _e3154 {
                                        phi_10181_ = select(3i, 2i, (_e3141.y > 0f));
                                    } else {
                                        phi_10181_ = select(5i, 4i, (_e3141.z > 0f));
                                    }
                                    let _e3162 = phi_10181_;
                                    phi_10180_ = _e3162;
                                    phi_10178_ = select(_e3142.z, _e3142.y, _e3154);
                                }
                                let _e3165 = phi_10180_;
                                let _e3167 = phi_10178_;
                                if (_e3167 <= 0f) {
                                    phi_10204_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3170 = local_4[_e3165];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3173 = local_5[_e3165];
                                let _e3178 = global.member_24[2u];
                                let _e3181 = (vec2<f32>(dot(_e3141, _e3170), dot(_e3141, _e3173)) / vec2((_e3167 * _e3178)));
                                let _e3185 = (_e3123.z + (_e3123.w / _e3167));
                                if (_e3185 > 1f) {
                                    phi_10204_ = 1f;
                                    break;
                                }
                                let _e3200 = global.member_24;
                                let _e3201 = _e3200.xy;
                                let _e3203 = (_e3123.xy + (vec2<f32>(f32((_e3165 - (i32(floor((f32(_e3165) / f32(3i)))) * 3i))), f32((_e3165 / 3i))) * _e3201));
                                let _e3212 = global.member_22;
                                let _e3213 = _e3212.xy;
                                let _e3214 = (_e3213 * 0.5f);
                                let _e3216 = (_e3203 + (vec2<f32>((0.5f + (0.5f * _e3181.x)), (0.5f - (0.5f * _e3181.y))) * _e3201));
                                let _e3217 = (_e3203 + _e3214);
                                let _e3219 = ((_e3203 + _e3201) - _e3214);
                                let _e3224 = vec4<f32>(_e3217.x, _e3217.y, _e3219.x, _e3219.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3228 = global.member_22[2u];
                                        let _e3229 = i32(_e3228);
                                        if (_e3229 <= 0i) {
                                            let _e3233 = clamp(_e3216, _e3224.xy, _e3224.zw);
                                            let _e3238 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3233.x, _e3233.y, _e3185).xy, _e3185);
                                            phi_10192_ = _e3238;
                                            break;
                                        }
                                        let _e3240 = ((_e3216 / _e3213) + vec2<f32>(0.5f, 0.5f));
                                        let _e3241 = floor(_e3240);
                                        let _e3242 = (_e3240 - _e3241);
                                        let _e3244 = (_e3229 == 1i);
                                        if _e3244 {
                                            let _e3245 = (_e3242 * 2f);
                                            local[0i] = (vec2<f32>(3f, 3f) - _e3245);
                                            local[1i] = (vec2<f32>(1f, 1f) + _e3245);
                                            let _e3251 = local[0i];
                                            local_1[0i] = (((vec2<f32>(2f, 2f) - _e3242) / _e3251) - vec2<f32>(1f, 1f));
                                            let _e3255 = local[1i];
                                            local_1[1i] = ((_e3242 / _e3255) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e3259 = (_e3242 * 3f);
                                            local[0i] = (vec2<f32>(4f, 4f) - _e3259);
                                            local[1i] = vec2<f32>(7f, 7f);
                                            local[2i] = (vec2<f32>(1f, 1f) + _e3259);
                                            let _e3267 = local[0i];
                                            local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3242 * 2f)) / _e3267) - vec2<f32>(2f, 2f));
                                            let _e3272 = local[1i];
                                            local_1[1i] = ((vec2<f32>(3f, 3f) + _e3242) / _e3272);
                                            let _e3275 = local[2i];
                                            local_1[2i] = ((_e3242 / _e3275) + vec2<f32>(2f, 2f));
                                        }
                                        let _e3280 = select(3i, 2i, _e3244);
                                        phi_10185_ = 0f;
                                        phi_10182_ = 0i;
                                        loop {
                                            let _e3282 = phi_10185_;
                                            let _e3284 = phi_10182_;
                                            local_41 = _e3282;
                                            if (_e3284 < _e3280) {
                                                phi_10191_ = _e3282;
                                                phi_10188_ = 0i;
                                                loop {
                                                    let _e3287 = phi_10191_;
                                                    let _e3289 = phi_10188_;
                                                    local_51 = _e3287;
                                                    if (_e3289 < _e3280) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3293 = local_1[_e3289][0u];
                                                        let _e3296 = local_1[_e3284][1u];
                                                        let _e3302 = clamp((_e3213 * ((_e3241 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3293, _e3296))), _e3224.xy, _e3224.zw);
                                                        let _e3305 = local[_e3289][0u];
                                                        let _e3308 = local[_e3284][1u];
                                                        let _e3314 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3302.x, _e3302.y, _e3185).xy, _e3185);
                                                        phi_10191_ = (_e3287 + ((_e3305 * _e3308) * _e3314));
                                                        phi_10188_ = (_e3289 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3647 = local_51;
                                                phi_10185_ = _e3647;
                                                phi_10182_ = (_e3284 + 1i);
                                            }
                                        }
                                        let _e3320 = local_41;
                                        phi_10192_ = (_e3320 * select(0.0069444445f, 0.0625f, _e3244));
                                        break;
                                    }
                                }
                                let _e3323 = phi_10192_;
                                phi_10204_ = _e3323;
                                break;
                            }
                        }
                        let _e3325 = phi_10204_;
                        phi_10272_ = (_e2928 * _e3325);
                    }
                    let _e3328 = phi_10272_;
                    let _e3330 = normalize((_e2907 + _e1182));
                    let _e3332 = clamp(dot(_e1172, _e2907), 0f, 1f);
                    let _e3334 = clamp(dot(_e1172, _e3330), 0f, 1f);
                    let _e3340 = (_e2350 + (_e2387 * pow((1f - clamp(dot(_e1182, _e3330), 0f, 1f)), 5f)));
                    let _e3343 = (((_e3334 * _e3334) * _e2392) + 1f);
                    local_49 = (_e2875 + (((((vec3<f32>(1f, 1f, 1f) - _e3340) * _e2348) + ((_e3340 * ((_e2390 / ((3.1415927f * _e3343) * _e3343)) * (0.5f / max(((_e3332 * _e2402) + (_e2382 * sqrt((((_e3332 * _e3332) * _e2399) + _e2390)))), 0.00001f)))) * 3.1415927f)) * _e3332) * _e3328));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3627 = local_49;
                    phi_10274_ = _e3627;
                    phi_10177_ = (_e2877 + bitcast<u32>(1i));
                }
            }
            let _e3657 = local_52;
            phi_10321_ = _e3657;
        }
        let _e3368 = phi_10321_;
        phi_10318_ = _e3368;
    }
    let _e3370 = phi_10318_;
    let _e3373 = global_7.member_1[1u];
    let _e3377 = global_7.member_5;
    let _e3379 = textureSample(global_29, global_4, _e254);
    let _e3382 = global_27;
    let _e3388 = -(length(_e1181));
    let _e3391 = global.member_7[3u];
    let _e3397 = global.member_9[3u];
    phi_10363_ = (1f - exp((_e3388 * _e3391)));
    if (_e3397 != 0f) {
        let _e3401 = (_e3397 * (_e1180 - _e1179).y);
        if (abs(_e3401) < 0.0001f) {
            phi_10360_ = (1f - (0.5f * _e3401));
        } else {
            phi_10360_ = ((1f - exp(min(-(_e3401), 60f))) / _e3401);
        }
        let _e3412 = phi_10360_;
        let _e3416 = global.member_6[1u];
        let _e3419 = global.member_6[3u];
        phi_10363_ = (1f - exp(((_e3388 * (_e3391 * exp(min((-(_e3397) * (_e3416 - _e3419)), 30f)))) * _e3412)));
    }
    let _e3430 = phi_10363_;
    let _e3432 = global.member_7;
    let _e3435 = mix((mix(_e3370, _e1605, vec3(_e3373)) + ((_e3377.xyz * _e3379.xyz) * (vec3<f32>(1f, 1f, 1f) + _e3382.yzw))), _e3432.xyz, vec3(_e3430));
    let _e3438 = global.member_33[3u];
    phi_10364_ = _e3435;
    if (_e3438 > 0.5f) {
        phi_10364_ = (_e3435 / (vec3<f32>(1f, 1f, 1f) + _e3435));
    }
    let _e3443 = phi_10364_;
    global_30 = vec4<f32>(_e3443.x, _e3443.y, _e3443.z, ((_e422 * _e425) * _e412.w));
    let _e3448 = global_32;
    let _e3449 = global_33;
    switch bitcast<i32>(0u) {
        default: {
            if (_e3449.w <= 0f) {
                phi_10365_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_10365_ = (((_e3449.xy / vec2(_e3449.w)) - (_e3448.xy / vec2(_e3448.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e3463 = phi_10365_;
    global_31 = _e3463;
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

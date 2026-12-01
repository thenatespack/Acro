// Generated from mesh_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: c207ee4acc01d8c4
// glsl-fnv1a64: a46ad71f169736b6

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
var<private> global_26: vec4<f32>;
var<private> global_27: bool;
var<private> global_28: vec4<f32>;
@group(2) @binding(10) 
var global_29: texture_2d<f32>;
var<private> global_30: vec4<f32>;
@group(2) @binding(13) 
var global_31: texture_2d<f32>;
var<private> global_32: vec4<f32>;
var<private> global_33: vec2<f32>;
var<private> global_34: vec4<f32>;
var<private> global_35: vec4<f32>;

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
    var phi_9301_: vec2<f32>;
    var phi_9302_: vec2<f32>;
    var phi_9303_: vec2<f32>;
    var phi_9304_: vec2<f32>;
    var phi_9305_: vec2<f32>;
    var phi_9306_: vec2<f32>;
    var phi_9307_: vec2<f32>;
    var phi_9308_: vec2<f32>;
    var phi_9309_: vec2<f32>;
    var phi_9310_: vec4<f32>;
    var phi_9311_: vec4<f32>;
    var phi_9312_: vec4<f32>;
    var phi_9458_: vec4<f32>;
    var phi_9439_: vec2<f32>;
    var phi_9415_: vec4<f32>;
    var phi_9398_: vec2<f32>;
    var phi_9376_: vec4<f32>;
    var phi_9360_: vec2<f32>;
    var phi_9344_: vec3<f32>;
    var phi_9327_: vec3<f32>;
    var phi_9313_: vec4<f32>;
    var phi_9316_: vec3<f32>;
    var phi_9314_: f32;
    var local_22: vec3<f32>;
    var phi_9980_: vec2<f32>;
    var phi_9929_: f32;
    var phi_9570_: vec3<f32>;
    var phi_9386_: vec2<f32>;
    var phi_9387_: vec3<f32>;
    var phi_9431_: vec3<f32>;
    var phi_9424_: vec2<f32>;
    var phi_9425_: vec3<f32>;
    var phi_9474_: vec3<f32>;
    var phi_9467_: vec2<f32>;
    var phi_9468_: vec3<f32>;
    var phi_9475_: vec3<f32>;
    var phi_9319_: vec2<f32>;
    var phi_9320_: vec3<f32>;
    var phi_9481_: vec3<f32>;
    var phi_9480_: vec3<f32>;
    var phi_9479_: vec3<f32>;
    var phi_9476_: f32;
    var phi_2922_: bool;
    var phi_10039_: vec3<f32>;
    var phi_9482_: i32;
    var phi_5373_: bool;
    var local_23: i32;
    var local_24: i32;
    var local_25: i32;
    var phi_5486_: bool;
    var phi_5493_: bool;
    var phi_5500_: bool;
    var local_26: i32;
    var local_27: i32;
    var local_28: i32;
    var phi_9487_: f32;
    var phi_9484_: i32;
    var phi_9493_: f32;
    var phi_9490_: i32;
    var local_29: f32;
    var phi_9494_: f32;
    var phi_9495_: f32;
    var local_30: i32;
    var local_31: i32;
    var local_32: i32;
    var phi_5773_: bool;
    var phi_5780_: bool;
    var phi_5787_: bool;
    var phi_9507_: f32;
    var phi_9504_: i32;
    var phi_9513_: f32;
    var phi_9510_: i32;
    var local_33: f32;
    var phi_9514_: f32;
    var phi_9515_: f32;
    var phi_9536_: f32;
    var phi_9533_: vec3<f32>;
    var phi_9535_: f32;
    var phi_9532_: vec3<f32>;
    var phi_9538_: vec3<f32>;
    var phi_9537_: f32;
    var phi_10081_: f32;
    var phi_10025_: vec3<f32>;
    var phi_9791_: vec4<f32>;
    var phi_9865_: vec4<f32>;
    var phi_9866_: vec4<f32>;
    var phi_9867_: vec4<f32>;
    var phi_9868_: f32;
    var phi_10179_: f32;
    var phi_10328_: vec3<f32>;
    var phi_10327_: i32;
    var local_34: vec3<f32>;
    var phi_10329_: vec3<f32>;
    var phi_10339_: vec3<f32>;
    var phi_10336_: u32;
    var phi_6489_: bool;
    var phi_6496_: bool;
    var phi_6503_: bool;
    var phi_6510_: bool;
    var phi_10403_: f32;
    var phi_10400_: i32;
    var phi_10409_: f32;
    var phi_10406_: i32;
    var local_35: f32;
    var phi_10410_: f32;
    var phi_6580_: bool;
    var phi_10388_: i32;
    var phi_10387_: i32;
    var phi_10385_: f32;
    var phi_10392_: f32;
    var phi_10389_: i32;
    var phi_10398_: f32;
    var phi_10395_: i32;
    var local_36: f32;
    var phi_10399_: f32;
    var phi_10411_: f32;
    var phi_10465_: vec3<f32>;
    var phi_10338_: vec3<f32>;
    var phi_9898_: vec4<f32>;
    var phi_9912_: vec4<f32>;
    var phi_9913_: vec4<f32>;
    var phi_9914_: vec4<f32>;
    var phi_10030_: f32;
    var phi_10017_: f32;
    var phi_10067_: vec3<f32>;
    var phi_10066_: vec3<f32>;
    var phi_10071_: f32;
    var phi_10070_: f32;
    var phi_10193_: vec3<f32>;
    var phi_10097_: vec3<f32>;
    var phi_10096_: i32;
    var local_37: vec3<f32>;
    var phi_10100_: i32;
    var phi_10101_: i32;
    var phi_10107_: i32;
    var phi_10108_: i32;
    var phi_10151_: vec3<f32>;
    var phi_10139_: vec2<f32>;
    var phi_10115_: vec3<f32>;
    var phi_3418_: bool;
    var phi_10135_: f32;
    var phi_10134_: vec3<f32>;
    var phi_10133_: i32;
    var local_38: vec3<f32>;
    var local_39: f32;
    var phi_10136_: vec3<f32>;
    var phi_10160_: vec3<f32>;
    var phi_10293_: vec3<f32>;
    var phi_10196_: u32;
    var phi_8232_: bool;
    var phi_8239_: bool;
    var phi_8246_: bool;
    var phi_8253_: bool;
    var phi_10215_: f32;
    var phi_10212_: i32;
    var phi_10221_: f32;
    var phi_10218_: i32;
    var local_40: f32;
    var phi_10222_: f32;
    var phi_8323_: bool;
    var phi_10200_: i32;
    var phi_10199_: i32;
    var phi_10197_: f32;
    var phi_10204_: f32;
    var phi_10201_: i32;
    var phi_10210_: f32;
    var phi_10207_: i32;
    var local_41: f32;
    var phi_10211_: f32;
    var phi_10223_: f32;
    var phi_10291_: vec3<f32>;
    var phi_10340_: vec3<f32>;
    var phi_10337_: vec3<f32>;
    var phi_10379_: f32;
    var phi_10382_: f32;
    var phi_10383_: vec3<f32>;
    var phi_10384_: vec2<f32>;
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

    let _e240 = global_7.member_2;
    let _e242 = global_23;
    let _e246 = global_7.member_2[2u];
    let _e249 = global_7.member_3;
    let _e254 = global_7.member_3[2u];
    let _e256 = vec2<f32>((dot(_e240.xy, _e242) + _e246), (dot(_e249.xy, _e242) + _e254));
    let _e259 = global_7.member_7[0u];
    let _e260 = (_e259 > 0f);
    if _e260 {
        let _e263 = global_7.member_7[1u];
        let _e264 = global_11;
        let _e265 = global_12;
        let _e266 = global_13;
        let _e269 = global_8;
        let _e272 = normalize((transpose(mat3x3<f32>(_e264, _e265, _e266)) * normalize(_e269)));
        let _e275 = max((abs(_e272) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e276 = (_e275 * _e275);
        let _e284 = (_e276 / vec3(max(((_e276.x + _e276.y) + _e276.z), 0.00000001f)));
        let _e285 = global_10;
        let _e286 = (_e285 * _e259);
        let _e287 = dpdx(_e285);
        let _e288 = (_e287 * _e259);
        let _e289 = dpdy(_e285);
        let _e290 = (_e289 * _e259);
        let _e292 = global_7.member_7;
        let _e293 = _e292.zw;
        let _e296 = ((_e263 > 0.5f) && (_e263 < 1.5f));
        if _e296 {
            phi_9301_ = _e286.yz;
        } else {
            phi_9301_ = vec2<f32>(_e286.z, -(_e286.y));
        }
        let _e303 = phi_9301_;
        let _e304 = (_e303 + _e293);
        let _e305 = (_e263 > 1.5f);
        if _e305 {
            phi_9302_ = _e286.zx;
        } else {
            phi_9302_ = _e286.xz;
        }
        let _e309 = phi_9302_;
        let _e310 = (_e309 + _e293);
        if _e296 {
            phi_9303_ = _e286.yx;
        } else {
            phi_9303_ = vec2<f32>(_e286.x, -(_e286.y));
        }
        let _e317 = phi_9303_;
        let _e318 = (_e317 + _e293);
        if _e296 {
            phi_9304_ = _e288.yz;
        } else {
            phi_9304_ = vec2<f32>(_e288.z, -(_e288.y));
        }
        let _e325 = phi_9304_;
        if _e296 {
            phi_9305_ = _e290.yz;
        } else {
            phi_9305_ = vec2<f32>(_e290.z, -(_e290.y));
        }
        let _e332 = phi_9305_;
        let _e337 = vec4<f32>(_e325.x, _e325.y, _e332.x, _e332.y);
        if _e305 {
            phi_9306_ = _e288.zx;
        } else {
            phi_9306_ = _e288.xz;
        }
        let _e341 = phi_9306_;
        if _e305 {
            phi_9307_ = _e290.zx;
        } else {
            phi_9307_ = _e290.xz;
        }
        let _e345 = phi_9307_;
        let _e350 = vec4<f32>(_e341.x, _e341.y, _e345.x, _e345.y);
        if _e296 {
            phi_9308_ = _e288.yx;
        } else {
            phi_9308_ = vec2<f32>(_e288.x, -(_e288.y));
        }
        let _e357 = phi_9308_;
        if _e296 {
            phi_9309_ = _e290.yx;
        } else {
            phi_9309_ = vec2<f32>(_e290.x, -(_e290.y));
        }
        let _e364 = phi_9309_;
        let _e369 = vec4<f32>(_e357.x, _e357.y, _e364.x, _e364.y);
        phi_9310_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e284.x > 0f) {
            let _e374 = textureSampleGrad(global_24, global_4, _e304, _e337.xy, _e337.zw);
            phi_9310_ = (_e374 * _e284.x);
        }
        let _e377 = phi_9310_;
        phi_9311_ = _e377;
        if (_e284.y > 0f) {
            let _e382 = textureSampleGrad(global_24, global_4, _e310, _e350.xy, _e350.zw);
            phi_9311_ = (_e377 + (_e382 * _e284.y));
        }
        let _e386 = phi_9311_;
        phi_9312_ = _e386;
        if (_e284.z > 0f) {
            let _e391 = textureSampleGrad(global_24, global_4, _e318, _e369.xy, _e369.zw);
            phi_9312_ = (_e386 + (_e391 * _e284.z));
        }
        let _e395 = phi_9312_;
        phi_9458_ = _e369;
        phi_9439_ = _e318;
        phi_9415_ = _e350;
        phi_9398_ = _e310;
        phi_9376_ = _e337;
        phi_9360_ = _e304;
        phi_9344_ = _e284;
        phi_9327_ = _e272;
        phi_9313_ = _e395;
    } else {
        let _e396 = textureSample(global_24, global_4, _e256);
        phi_9458_ = vec4<f32>();
        phi_9439_ = vec2<f32>();
        phi_9415_ = vec4<f32>();
        phi_9398_ = vec2<f32>();
        phi_9376_ = vec4<f32>();
        phi_9360_ = vec2<f32>();
        phi_9344_ = vec3<f32>();
        phi_9327_ = vec3<f32>();
        phi_9313_ = _e396;
    }
    let _e398 = phi_9458_;
    let _e400 = phi_9439_;
    let _e402 = phi_9415_;
    let _e404 = phi_9398_;
    let _e406 = phi_9376_;
    let _e408 = phi_9360_;
    let _e410 = phi_9344_;
    let _e412 = phi_9327_;
    let _e414 = phi_9313_;
    let _e415 = global_25;
    let _e416 = _e415.xyz;
    let _e418 = global_7.member;
    let _e421 = _e414.xyz;
    let _e424 = global_25[3u];
    let _e427 = global_7.member[3u];
    let _e431 = global_26;
    let _e433 = (((_e416 * _e418.xyz) * _e421) * _e431.xyz);
    let _e435 = global_26[3u];
    let _e439 = global_7.member_1[0u];
    phi_9316_ = _e433;
    if (_e439 > 0.5f) {
        let _e441 = global_16;
        let _e444 = floor((_e441.xz * vec2<f32>(0.5f, 0.5f)));
        let _e448 = abs((_e444.x + _e444.y));
        phi_9316_ = (_e433 * select(0.75f, 1f, ((_e448 - (floor((_e448 / 2f)) * 2f)) < 0.5f)));
    }
    let _e457 = phi_9316_;
    let _e460 = global_7.member_3[3u];
    phi_9980_ = vec2<f32>(0f, 0f);
    phi_9929_ = 0f;
    phi_9570_ = _e457;
    if (_e460 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e465 = global_7.member_2[3u];
                let _e467 = vec4<f32>(_e465, _e460, 0f, 0f).xyy;
                let _e469 = floor((_e467 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e471 = (_e467 - (_e469 * 65536f));
                let _e473 = floor((_e471 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e475 = (_e471 - (_e473 * 256f));
                let _e487 = (_e469.y - 128f);
                let _e494 = (floor((_e487 * 0.03125f)) * 0.33333334f);
                let _e498 = global_8;
                let _e499 = normalize(_e498);
                let _e500 = global_9;
                let _e501 = _e500.xyz;
                let _e502 = dot(_e499, _e501);
                let _e508 = ((_e502 / max(length((_e501 - (_e499 * _e502))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e475.x, _e473.x, _e469.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_42 = (vec2<f32>(_e475.y, _e473.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e508) < -2f) {
                    phi_9314_ = 0f;
                    break;
                }
                let _e511 = global_10;
                let _e512 = (_e511 * (4f * exp2(((_e487 - (floor((_e487 / 32f)) * 32f)) * 0.33333334f))));
                let _e513 = floor(_e512);
                let _e514 = (_e512 - _e513);
                let _e518 = ((_e514 * _e514) * (vec3<f32>(3f, 3f, 3f) - (_e514 * 2f)));
                let _e520 = bitcast<vec3<u32>>(vec3<i32>(_e513));
                let _e529 = ((((_e520.x * 1597334677u) ^ (_e520.y * 3812015801u)) ^ (_e520.z * 2798796415u)) * 1597334677u);
                let _e538 = bitcast<vec3<u32>>(vec3<i32>((_e513 + vec3<f32>(1f, 0f, 0f))));
                let _e547 = ((((_e538.x * 1597334677u) ^ (_e538.y * 3812015801u)) ^ (_e538.z * 2798796415u)) * 1597334677u);
                let _e558 = bitcast<vec3<u32>>(vec3<i32>((_e513 + vec3<f32>(0f, 1f, 0f))));
                let _e567 = ((((_e558.x * 1597334677u) ^ (_e558.y * 3812015801u)) ^ (_e558.z * 2798796415u)) * 1597334677u);
                let _e576 = bitcast<vec3<u32>>(vec3<i32>((_e513 + vec3<f32>(1f, 1f, 0f))));
                let _e585 = ((((_e576.x * 1597334677u) ^ (_e576.y * 3812015801u)) ^ (_e576.z * 2798796415u)) * 1597334677u);
                let _e597 = bitcast<vec3<u32>>(vec3<i32>((_e513 + vec3<f32>(0f, 0f, 1f))));
                let _e606 = ((((_e597.x * 1597334677u) ^ (_e597.y * 3812015801u)) ^ (_e597.z * 2798796415u)) * 1597334677u);
                let _e615 = bitcast<vec3<u32>>(vec3<i32>((_e513 + vec3<f32>(1f, 0f, 1f))));
                let _e624 = ((((_e615.x * 1597334677u) ^ (_e615.y * 3812015801u)) ^ (_e615.z * 2798796415u)) * 1597334677u);
                let _e634 = bitcast<vec3<u32>>(vec3<i32>((_e513 + vec3<f32>(0f, 1f, 1f))));
                let _e643 = ((((_e634.x * 1597334677u) ^ (_e634.y * 3812015801u)) ^ (_e634.z * 2798796415u)) * 1597334677u);
                let _e652 = bitcast<vec3<u32>>(vec3<i32>((_e513 + vec3<f32>(1f, 1f, 1f))));
                let _e661 = ((((_e652.x * 1597334677u) ^ (_e652.y * 3812015801u)) ^ (_e652.z * 2798796415u)) * 1597334677u);
                let _e674 = ((_e512 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e675 = floor(_e674);
                let _e676 = (_e674 - _e675);
                let _e680 = ((_e676 * _e676) * (vec3<f32>(3f, 3f, 3f) - (_e676 * 2f)));
                let _e682 = bitcast<vec3<u32>>(vec3<i32>(_e675));
                let _e691 = ((((_e682.x * 1597334677u) ^ (_e682.y * 3812015801u)) ^ (_e682.z * 2798796415u)) * 1597334677u);
                let _e700 = bitcast<vec3<u32>>(vec3<i32>((_e675 + vec3<f32>(1f, 0f, 0f))));
                let _e709 = ((((_e700.x * 1597334677u) ^ (_e700.y * 3812015801u)) ^ (_e700.z * 2798796415u)) * 1597334677u);
                let _e720 = bitcast<vec3<u32>>(vec3<i32>((_e675 + vec3<f32>(0f, 1f, 0f))));
                let _e729 = ((((_e720.x * 1597334677u) ^ (_e720.y * 3812015801u)) ^ (_e720.z * 2798796415u)) * 1597334677u);
                let _e738 = bitcast<vec3<u32>>(vec3<i32>((_e675 + vec3<f32>(1f, 1f, 0f))));
                let _e747 = ((((_e738.x * 1597334677u) ^ (_e738.y * 3812015801u)) ^ (_e738.z * 2798796415u)) * 1597334677u);
                let _e759 = bitcast<vec3<u32>>(vec3<i32>((_e675 + vec3<f32>(0f, 0f, 1f))));
                let _e768 = ((((_e759.x * 1597334677u) ^ (_e759.y * 3812015801u)) ^ (_e759.z * 2798796415u)) * 1597334677u);
                let _e777 = bitcast<vec3<u32>>(vec3<i32>((_e675 + vec3<f32>(1f, 0f, 1f))));
                let _e786 = ((((_e777.x * 1597334677u) ^ (_e777.y * 3812015801u)) ^ (_e777.z * 2798796415u)) * 1597334677u);
                let _e796 = bitcast<vec3<u32>>(vec3<i32>((_e675 + vec3<f32>(0f, 1f, 1f))));
                let _e805 = ((((_e796.x * 1597334677u) ^ (_e796.y * 3812015801u)) ^ (_e796.z * 2798796415u)) * 1597334677u);
                let _e814 = bitcast<vec3<u32>>(vec3<i32>((_e675 + vec3<f32>(1f, 1f, 1f))));
                let _e823 = ((((_e814.x * 1597334677u) ^ (_e814.y * 3812015801u)) ^ (_e814.z * 2798796415u)) * 1597334677u);
                let _e836 = mix(0.45f, 0.05f, _e494);
                phi_9314_ = smoothstep(-(_e836), _e836, ((_e508 + -24.45f) + ((((mix(mix(mix((f32(((_e529 ^ (_e529 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e547 ^ (_e547 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e518.x), mix((f32(((_e567 ^ (_e567 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e585 ^ (_e585 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e518.x), _e518.y), mix(mix((f32(((_e606 ^ (_e606 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e624 ^ (_e624 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e518.x), mix((f32(((_e643 ^ (_e643 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e661 ^ (_e661 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e518.x), _e518.y), _e518.z) * 0.65f) + (mix(mix(mix((f32(((_e691 ^ (_e691 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e709 ^ (_e709 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e680.x), mix((f32(((_e729 ^ (_e729 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e747 ^ (_e747 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e680.x), _e680.y), mix(mix((f32(((_e768 ^ (_e768 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e786 ^ (_e786 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e680.x), mix((f32(((_e805 ^ (_e805 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e823 ^ (_e823 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e680.x), _e680.y), _e680.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e494))));
                break;
            }
        }
        let _e845 = phi_9314_;
        let _e847 = local_22;
        let _e3507 = local_42;
        phi_9980_ = _e3507;
        phi_9929_ = _e845;
        phi_9570_ = mix(_e457, ((_e416 * _e847) * mix(vec3<f32>(1f, 1f, 1f), (_e421 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e845));
    }
    let _e855 = phi_9980_;
    let _e857 = phi_9929_;
    let _e859 = phi_9570_;
    let _e860 = global_8;
    let _e861 = normalize(_e860);
    let _e864 = global_7.member_6[1u];
    let _e865 = (_e864 > 0.5f);
    if (_e865 && _e260) {
        let _e869 = global_7.member_7[1u];
        let _e872 = ((_e869 > 0.5f) && (_e869 < 1.5f));
        let _e874 = sign((_e412 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_9431_ = vec3<f32>(0f, 0f, 0f);
        if (_e410.x > 0f) {
            let _e877 = vec3(_e872);
            let _e878 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e877);
            let _e879 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e877);
            let _e881 = vec3<f32>(_e874.x, 0f, 0f);
            let _e884 = textureSampleGrad(global_14, global_4, _e408, _e406.xy, _e406.zw);
            let _e887 = global_7.member_6[2u];
            if (_e887 > 0.5f) {
                if (_e887 > 1.5f) {
                    phi_9386_ = _e884.xw;
                } else {
                    phi_9386_ = _e884.xy;
                }
                let _e893 = phi_9386_;
                let _e895 = ((_e893 * 2f) - vec2<f32>(1f, 1f));
                phi_9387_ = vec3<f32>(_e895.x, _e895.y, sqrt(clamp((1f - dot(_e895, _e895)), 0f, 1f)));
            } else {
                phi_9387_ = ((_e884.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e907 = phi_9387_;
            let _e910 = global_7.member_4[2u];
            let _e912 = (_e907.xy * _e910);
            let _e917 = vec3<f32>(_e912.x, _e907.y, _e907.z);
            let _e927 = (vec3<f32>(dot(_e412, _e878), dot(_e412, _e879), dot(_e412, _e881)) + vec3<f32>(0f, 0f, 1f));
            let _e928 = (vec3<f32>(_e917.x, _e912.y, _e917.z) * vec3<f32>(-1f, -1f, 1f));
            let _e934 = (((_e927 * dot(_e927, _e928)) / vec3(_e927.z)) - _e928);
            phi_9431_ = ((((_e878 * _e934.x) + (_e879 * _e934.y)) + (_e881 * _e934.z)) * _e410.x);
        }
        let _e945 = phi_9431_;
        phi_9474_ = _e945;
        if (_e410.y > 0f) {
            let _e949 = vec3((_e869 > 1.5f));
            let _e950 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e949);
            let _e951 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e949);
            let _e953 = vec3<f32>(0f, _e874.y, 0f);
            let _e956 = textureSampleGrad(global_14, global_4, _e404, _e402.xy, _e402.zw);
            let _e959 = global_7.member_6[2u];
            if (_e959 > 0.5f) {
                if (_e959 > 1.5f) {
                    phi_9424_ = _e956.xw;
                } else {
                    phi_9424_ = _e956.xy;
                }
                let _e965 = phi_9424_;
                let _e967 = ((_e965 * 2f) - vec2<f32>(1f, 1f));
                phi_9425_ = vec3<f32>(_e967.x, _e967.y, sqrt(clamp((1f - dot(_e967, _e967)), 0f, 1f)));
            } else {
                phi_9425_ = ((_e956.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e979 = phi_9425_;
            let _e982 = global_7.member_4[2u];
            let _e984 = (_e979.xy * _e982);
            let _e989 = vec3<f32>(_e984.x, _e979.y, _e979.z);
            let _e999 = (vec3<f32>(dot(_e412, _e950), dot(_e412, _e951), dot(_e412, _e953)) + vec3<f32>(0f, 0f, 1f));
            let _e1000 = (vec3<f32>(_e989.x, _e984.y, _e989.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1006 = (((_e999 * dot(_e999, _e1000)) / vec3(_e999.z)) - _e1000);
            phi_9474_ = (_e945 + ((((_e950 * _e1006.x) + (_e951 * _e1006.y)) + (_e953 * _e1006.z)) * _e410.y));
        }
        let _e1018 = phi_9474_;
        phi_9475_ = _e1018;
        if (_e410.z > 0f) {
            let _e1021 = vec3(_e872);
            let _e1022 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1021);
            let _e1023 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1021);
            let _e1025 = vec3<f32>(0f, 0f, _e874.z);
            let _e1028 = textureSampleGrad(global_14, global_4, _e400, _e398.xy, _e398.zw);
            let _e1031 = global_7.member_6[2u];
            if (_e1031 > 0.5f) {
                if (_e1031 > 1.5f) {
                    phi_9467_ = _e1028.xw;
                } else {
                    phi_9467_ = _e1028.xy;
                }
                let _e1037 = phi_9467_;
                let _e1039 = ((_e1037 * 2f) - vec2<f32>(1f, 1f));
                phi_9468_ = vec3<f32>(_e1039.x, _e1039.y, sqrt(clamp((1f - dot(_e1039, _e1039)), 0f, 1f)));
            } else {
                phi_9468_ = ((_e1028.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1051 = phi_9468_;
            let _e1054 = global_7.member_4[2u];
            let _e1056 = (_e1051.xy * _e1054);
            let _e1061 = vec3<f32>(_e1056.x, _e1051.y, _e1051.z);
            let _e1071 = (vec3<f32>(dot(_e412, _e1022), dot(_e412, _e1023), dot(_e412, _e1025)) + vec3<f32>(0f, 0f, 1f));
            let _e1072 = (vec3<f32>(_e1061.x, _e1056.y, _e1061.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1078 = (((_e1071 * dot(_e1071, _e1072)) / vec3(_e1071.z)) - _e1072);
            phi_9475_ = (_e1018 + ((((_e1022 * _e1078.x) + (_e1023 * _e1078.y)) + (_e1025 * _e1078.z)) * _e410.z));
        }
        let _e1090 = phi_9475_;
        let _e1091 = global_11;
        let _e1092 = global_12;
        let _e1093 = global_13;
        let _e1096 = cross(_e1091, _e1092);
        phi_9479_ = normalize(((mat3x3<f32>(cross(_e1092, _e1093), cross(_e1093, _e1091), _e1096) * _e1090) * select(1f, -1f, (dot(_e1096, _e1093) < 0f))));
    } else {
        phi_9480_ = _e861;
        if _e865 {
            let _e1104 = global_9;
            let _e1105 = _e1104.xyz;
            let _e1108 = (_e1105 - (_e861 * dot(_e861, _e1105)));
            phi_9481_ = _e861;
            if (dot(_e1108, _e1108) > 0.000000000001f) {
                let _e1111 = normalize(_e1108);
                let _e1114 = global_9[3u];
                let _e1118 = textureSample(global_14, global_4, _e256);
                let _e1121 = global_7.member_6[2u];
                if (_e1121 > 0.5f) {
                    if (_e1121 > 1.5f) {
                        phi_9319_ = _e1118.xw;
                    } else {
                        phi_9319_ = _e1118.xy;
                    }
                    let _e1127 = phi_9319_;
                    let _e1129 = ((_e1127 * 2f) - vec2<f32>(1f, 1f));
                    phi_9320_ = vec3<f32>(_e1129.x, _e1129.y, sqrt(clamp((1f - dot(_e1129, _e1129)), 0f, 1f)));
                } else {
                    phi_9320_ = ((_e1118.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1141 = phi_9320_;
                let _e1144 = global_7.member_4[2u];
                let _e1146 = (_e1141.xy * _e1144);
                phi_9481_ = normalize((((_e1111 * _e1146.x) + ((cross(_e861, _e1111) * select(1f, -1f, (_e1114 < 0f))) * _e1146.y)) + (_e861 * _e1141.z)));
            }
            let _e1157 = phi_9481_;
            phi_9480_ = _e1157;
        }
        let _e1159 = phi_9480_;
        phi_9479_ = _e1159;
    }
    let _e1161 = phi_9479_;
    let _e1164 = global_7.member_5[3u];
    let _e1165 = (_e1164 > 0.5f);
    if _e1165 {
        let _e1168 = global_7.member_1[2u];
        phi_9476_ = clamp(_e1168, 0f, 1f);
    } else {
        phi_9476_ = 0f;
    }
    let _e1171 = phi_9476_;
    phi_2922_ = _e1165;
    if _e1165 {
        let _e1172 = global_27;
        phi_2922_ = !(_e1172);
    }
    let _e1175 = phi_2922_;
    phi_10039_ = _e1161;
    if (_e1175 && (_e1171 <= 0f)) {
        phi_10039_ = -(_e1161);
    }
    let _e1180 = phi_10039_;
    let _e1182 = global.member_4;
    let _e1184 = normalize(_e1182.xyz);
    let _e1186 = global.member_6;
    let _e1187 = _e1186.xyz;
    let _e1188 = global_16;
    let _e1189 = (_e1187 - _e1188);
    let _e1190 = normalize(_e1189);
    let _e1192 = normalize((_e1184 + _e1190));
    let _e1193 = global_27;
    let _e1195 = (_e861 * select(-1f, 1f, _e1193));
    let _e1197 = global_28[0u];
    let _e1198 = (_e1197 > 0.5f);
    let _e1201 = global.member_5[3u];
    phi_10081_ = 1f;
    phi_10025_ = _e859;
    if ((_e1201 > 0.5f) && _e1198) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1207 = global.member_21[0u];
                let _e1208 = i32(_e1207);
                let _e1210 = global.member_20;
                let _e1215 = global.member_20[3u];
                let _e1216 = (dot(_e1210.xyz, _e1188) + _e1215);
                phi_9482_ = 0i;
                loop {
                    let _e1218 = phi_9482_;
                    local_23 = _e1218;
                    local_24 = _e1218;
                    local_25 = _e1218;
                    local_26 = _e1218;
                    local_27 = _e1218;
                    local_28 = _e1218;
                    local_30 = _e1218;
                    local_31 = _e1218;
                    local_32 = _e1218;
                    let _e1220 = (_e1218 < (_e1208 - 1i));
                    phi_5373_ = _e1220;
                    if _e1220 {
                        let _e1223 = global.member_16[_e1218];
                        phi_5373_ = (_e1216 > _e1223);
                    }
                    let _e1226 = phi_5373_;
                    if _e1226 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_9482_ = (_e1218 + 1i);
                    }
                }
                let _e1230 = local_23;
                let _e1232 = global.member_16[_e1230];
                if (_e1216 > _e1232) {
                    phi_9538_ = vec3<f32>(1f, 1f, 1f);
                    phi_9537_ = 1f;
                    break;
                }
                let _e1236 = local_24;
                let _e1238 = global.member_18[_e1236];
                let _e1240 = (_e1188 + (_e1195 * _e1238));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1244 = local_25;
                        let _e1246 = global.member_14[_e1244];
                        let _e1251 = (_e1246 * vec4<f32>(_e1240.x, _e1240.y, _e1240.z, 1f));
                        let _e1253 = (_e1251.x < 0f);
                        phi_5486_ = _e1253;
                        if !(_e1253) {
                            phi_5486_ = (_e1251.x > 1f);
                        }
                        let _e1257 = phi_5486_;
                        phi_5493_ = _e1257;
                        if !(_e1257) {
                            phi_5493_ = (_e1251.y < 0f);
                        }
                        let _e1262 = phi_5493_;
                        phi_5500_ = _e1262;
                        if !(_e1262) {
                            phi_5500_ = (_e1251.y > 1f);
                        }
                        let _e1267 = phi_5500_;
                        if _e1267 {
                            phi_9495_ = 1f;
                            break;
                        }
                        let _e1269 = local_26;
                        let _e1273 = local_27;
                        let _e1279 = global.member_23;
                        let _e1280 = _e1279.xy;
                        let _e1281 = (vec2<f32>(f32((_e1269 & 1i)), f32((_e1273 >> bitcast<u32>(1i)))) * _e1280);
                        let _e1286 = local_28;
                        let _e1288 = global.member_19[_e1286];
                        let _e1289 = (min(_e1251.z, 1f) - _e1288);
                        let _e1292 = global.member_22;
                        let _e1293 = _e1292.xy;
                        let _e1294 = (_e1293 * 0.5f);
                        let _e1296 = (_e1281 + (_e1251.xy * _e1280));
                        let _e1297 = (_e1281 + _e1294);
                        let _e1299 = ((_e1281 + _e1280) - _e1294);
                        let _e1304 = vec4<f32>(_e1297.x, _e1297.y, _e1299.x, _e1299.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1308 = global.member_22[2u];
                                let _e1309 = i32(_e1308);
                                if (_e1309 <= 0i) {
                                    let _e1313 = clamp(_e1296, _e1304.xy, _e1304.zw);
                                    let _e1318 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1313.x, _e1313.y, _e1289).xy, _e1289);
                                    phi_9494_ = _e1318;
                                    break;
                                }
                                let _e1320 = ((_e1296 / _e1293) + vec2<f32>(0.5f, 0.5f));
                                let _e1321 = floor(_e1320);
                                let _e1322 = (_e1320 - _e1321);
                                let _e1324 = (_e1309 == 1i);
                                if _e1324 {
                                    let _e1325 = (_e1322 * 2f);
                                    local_18[0i] = (vec2<f32>(3f, 3f) - _e1325);
                                    local_18[1i] = (vec2<f32>(1f, 1f) + _e1325);
                                    let _e1331 = local_18[0i];
                                    local_19[0i] = (((vec2<f32>(2f, 2f) - _e1322) / _e1331) - vec2<f32>(1f, 1f));
                                    let _e1335 = local_18[1i];
                                    local_19[1i] = ((_e1322 / _e1335) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1339 = (_e1322 * 3f);
                                    local_18[0i] = (vec2<f32>(4f, 4f) - _e1339);
                                    local_18[1i] = vec2<f32>(7f, 7f);
                                    local_18[2i] = (vec2<f32>(1f, 1f) + _e1339);
                                    let _e1347 = local_18[0i];
                                    local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1322 * 2f)) / _e1347) - vec2<f32>(2f, 2f));
                                    let _e1352 = local_18[1i];
                                    local_19[1i] = ((vec2<f32>(3f, 3f) + _e1322) / _e1352);
                                    let _e1355 = local_18[2i];
                                    local_19[2i] = ((_e1322 / _e1355) + vec2<f32>(2f, 2f));
                                }
                                let _e1360 = select(3i, 2i, _e1324);
                                phi_9487_ = 0f;
                                phi_9484_ = 0i;
                                loop {
                                    let _e1362 = phi_9487_;
                                    let _e1364 = phi_9484_;
                                    local_29 = _e1362;
                                    if (_e1364 < _e1360) {
                                        phi_9493_ = _e1362;
                                        phi_9490_ = 0i;
                                        loop {
                                            let _e1367 = phi_9493_;
                                            let _e1369 = phi_9490_;
                                            local_43 = _e1367;
                                            if (_e1369 < _e1360) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1373 = local_19[_e1369][0u];
                                                let _e1376 = local_19[_e1364][1u];
                                                let _e1382 = clamp((_e1293 * ((_e1321 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1373, _e1376))), _e1304.xy, _e1304.zw);
                                                let _e1385 = local_18[_e1369][0u];
                                                let _e1388 = local_18[_e1364][1u];
                                                let _e1394 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1382.x, _e1382.y, _e1289).xy, _e1289);
                                                phi_9493_ = (_e1367 + ((_e1385 * _e1388) * _e1394));
                                                phi_9490_ = (_e1369 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e3540 = local_43;
                                        phi_9487_ = _e3540;
                                        phi_9484_ = (_e1364 + 1i);
                                    }
                                }
                                let _e1400 = local_29;
                                phi_9494_ = (_e1400 * select(0.0069444445f, 0.0625f, _e1324));
                                break;
                            }
                        }
                        let _e1403 = phi_9494_;
                        phi_9495_ = _e1403;
                        break;
                    }
                }
                let _e1405 = phi_9495_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1407 = local_30;
                let _e1409 = local_20[_e1407];
                let _e1412 = local_31;
                let _e1414 = global.member_17[_e1412];
                phi_9535_ = _e1405;
                phi_9532_ = _e1409;
                if (_e1216 > _e1414) {
                    let _e1418 = ((_e1216 - _e1414) / (_e1232 - _e1414));
                    let _e1420 = local_32;
                    let _e1421 = (_e1420 + 1i);
                    if (_e1421 < _e1208) {
                        let _e1425 = global.member_18[_e1421];
                        let _e1427 = (_e1188 + (_e1195 * _e1425));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1431 = global.member_14[_e1421];
                                let _e1436 = (_e1431 * vec4<f32>(_e1427.x, _e1427.y, _e1427.z, 1f));
                                let _e1438 = (_e1436.x < 0f);
                                phi_5773_ = _e1438;
                                if !(_e1438) {
                                    phi_5773_ = (_e1436.x > 1f);
                                }
                                let _e1442 = phi_5773_;
                                phi_5780_ = _e1442;
                                if !(_e1442) {
                                    phi_5780_ = (_e1436.y < 0f);
                                }
                                let _e1447 = phi_5780_;
                                phi_5787_ = _e1447;
                                if !(_e1447) {
                                    phi_5787_ = (_e1436.y > 1f);
                                }
                                let _e1452 = phi_5787_;
                                if _e1452 {
                                    phi_9515_ = 1f;
                                    break;
                                }
                                let _e1460 = global.member_23;
                                let _e1461 = _e1460.xy;
                                let _e1462 = (vec2<f32>(f32((_e1421 & 1i)), f32((_e1421 >> bitcast<u32>(1i)))) * _e1461);
                                let _e1467 = global.member_19[_e1421];
                                let _e1468 = (min(_e1436.z, 1f) - _e1467);
                                let _e1471 = global.member_22;
                                let _e1472 = _e1471.xy;
                                let _e1473 = (_e1472 * 0.5f);
                                let _e1475 = (_e1462 + (_e1436.xy * _e1461));
                                let _e1476 = (_e1462 + _e1473);
                                let _e1478 = ((_e1462 + _e1461) - _e1473);
                                let _e1483 = vec4<f32>(_e1476.x, _e1476.y, _e1478.x, _e1478.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1487 = global.member_22[2u];
                                        let _e1488 = i32(_e1487);
                                        if (_e1488 <= 0i) {
                                            let _e1492 = clamp(_e1475, _e1483.xy, _e1483.zw);
                                            let _e1497 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1492.x, _e1492.y, _e1468).xy, _e1468);
                                            phi_9514_ = _e1497;
                                            break;
                                        }
                                        let _e1499 = ((_e1475 / _e1472) + vec2<f32>(0.5f, 0.5f));
                                        let _e1500 = floor(_e1499);
                                        let _e1501 = (_e1499 - _e1500);
                                        let _e1503 = (_e1488 == 1i);
                                        if _e1503 {
                                            let _e1504 = (_e1501 * 2f);
                                            local_16[0i] = (vec2<f32>(3f, 3f) - _e1504);
                                            local_16[1i] = (vec2<f32>(1f, 1f) + _e1504);
                                            let _e1510 = local_16[0i];
                                            local_17[0i] = (((vec2<f32>(2f, 2f) - _e1501) / _e1510) - vec2<f32>(1f, 1f));
                                            let _e1514 = local_16[1i];
                                            local_17[1i] = ((_e1501 / _e1514) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1518 = (_e1501 * 3f);
                                            local_16[0i] = (vec2<f32>(4f, 4f) - _e1518);
                                            local_16[1i] = vec2<f32>(7f, 7f);
                                            local_16[2i] = (vec2<f32>(1f, 1f) + _e1518);
                                            let _e1526 = local_16[0i];
                                            local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1501 * 2f)) / _e1526) - vec2<f32>(2f, 2f));
                                            let _e1531 = local_16[1i];
                                            local_17[1i] = ((vec2<f32>(3f, 3f) + _e1501) / _e1531);
                                            let _e1534 = local_16[2i];
                                            local_17[2i] = ((_e1501 / _e1534) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1539 = select(3i, 2i, _e1503);
                                        phi_9507_ = 0f;
                                        phi_9504_ = 0i;
                                        loop {
                                            let _e1541 = phi_9507_;
                                            let _e1543 = phi_9504_;
                                            local_33 = _e1541;
                                            if (_e1543 < _e1539) {
                                                phi_9513_ = _e1541;
                                                phi_9510_ = 0i;
                                                loop {
                                                    let _e1546 = phi_9513_;
                                                    let _e1548 = phi_9510_;
                                                    local_44 = _e1546;
                                                    if (_e1548 < _e1539) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1552 = local_17[_e1548][0u];
                                                        let _e1555 = local_17[_e1543][1u];
                                                        let _e1561 = clamp((_e1472 * ((_e1500 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1552, _e1555))), _e1483.xy, _e1483.zw);
                                                        let _e1564 = local_16[_e1548][0u];
                                                        let _e1567 = local_16[_e1543][1u];
                                                        let _e1573 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1561.x, _e1561.y, _e1468).xy, _e1468);
                                                        phi_9513_ = (_e1546 + ((_e1564 * _e1567) * _e1573));
                                                        phi_9510_ = (_e1548 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3555 = local_44;
                                                phi_9507_ = _e3555;
                                                phi_9504_ = (_e1543 + 1i);
                                            }
                                        }
                                        let _e1579 = local_33;
                                        phi_9514_ = (_e1579 * select(0.0069444445f, 0.0625f, _e1503));
                                        break;
                                    }
                                }
                                let _e1582 = phi_9514_;
                                phi_9515_ = _e1582;
                                break;
                            }
                        }
                        let _e1584 = phi_9515_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1587 = local_21[_e1421];
                        phi_9536_ = mix(_e1405, _e1584, _e1418);
                        phi_9533_ = mix(_e1409, _e1587, vec3(_e1418));
                    } else {
                        phi_9536_ = mix(_e1405, 1f, _e1418);
                        phi_9533_ = _e1409;
                    }
                    let _e1592 = phi_9536_;
                    let _e1594 = phi_9533_;
                    phi_9535_ = _e1592;
                    phi_9532_ = _e1594;
                }
                let _e1596 = phi_9535_;
                let _e1598 = phi_9532_;
                let _e1601 = global.member_22[3u];
                phi_9538_ = select(vec3<f32>(1f, 1f, 1f), _e1598, vec3((_e1601 > 0.5f)));
                phi_9537_ = _e1596;
                break;
            }
        }
        let _e1606 = phi_9538_;
        let _e1608 = phi_9537_;
        phi_10081_ = _e1608;
        phi_10025_ = (_e859 * _e1606);
    }
    let _e1611 = phi_10081_;
    let _e1613 = phi_10025_;
    let _e1615 = global.member_5;
    let _e1619 = global.member_4[3u];
    let _e1620 = (_e1615.xyz * _e1619);
    let _e1623 = global_7.member_6[3u];
    let _e1624 = (_e1623 > 0.5f);
    if _e1624 {
        phi_9868_ = 1f;
    } else {
        let _e1627 = global_7.member_4[3u];
        if _e260 {
            phi_9791_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e410.x > 0f) {
                let _e1632 = textureSampleGrad(global_22, global_4, _e408, _e406.xy, _e406.zw);
                phi_9791_ = (_e1632 * _e410.x);
            }
            let _e1635 = phi_9791_;
            phi_9865_ = _e1635;
            if (_e410.y > 0f) {
                let _e1640 = textureSampleGrad(global_22, global_4, _e404, _e402.xy, _e402.zw);
                phi_9865_ = (_e1635 + (_e1640 * _e410.y));
            }
            let _e1644 = phi_9865_;
            phi_9866_ = _e1644;
            if (_e410.z > 0f) {
                let _e1649 = textureSampleGrad(global_22, global_4, _e400, _e398.xy, _e398.zw);
                phi_9866_ = (_e1644 + (_e1649 * _e410.z));
            }
            let _e1653 = phi_9866_;
            phi_9867_ = _e1653;
        } else {
            let _e1654 = textureSample(global_22, global_4, _e256);
            phi_9867_ = _e1654;
        }
        let _e1656 = phi_9867_;
        phi_9868_ = (1f + (_e1627 * (_e1656.x - 1f)));
    }
    let _e1662 = phi_9868_;
    let _e1664 = global_9[3u];
    let _e1665 = abs(_e1664);
    phi_10179_ = _e1662;
    if (_e1665 > 0f) {
        phi_10179_ = (_e1662 * min(_e1665, 1f));
    }
    let _e1670 = phi_10179_;
    if !(_e1165) {
        let _e1672 = dot(_e1180, _e1184);
        let _e1679 = global_7.member_1[3u];
        let _e1683 = global_7.member_1[2u];
        let _e1690 = global.member_29[0u];
        if (_e1690 > 0.5f) {
            let _e1693 = global.member_29;
            let _e1700 = ((_e1693.z * _e1180.x) - (_e1693.w * _e1180.z));
            let _e1704 = ((_e1693.w * _e1180.x) + (_e1693.z * _e1180.z));
            let _e1708 = (1.092548f * _e1700);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1180.y), (0.488603f * _e1704), (0.488603f * _e1700), (_e1708 * _e1180.y), ((1.092548f * _e1180.y) * _e1704), (0.315392f * (((3f * _e1704) * _e1704) - 1f)), (_e1708 * _e1704), (0.546274f * ((_e1700 * _e1700) - (_e1180.y * _e1180.y))));
            phi_10328_ = vec3<f32>(0f, 0f, 0f);
            phi_10327_ = 0i;
            loop {
                let _e1723 = phi_10328_;
                let _e1725 = phi_10327_;
                local_34 = _e1723;
                if (_e1725 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1729 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e1725, 0i)), 0i);
                    let _e1732 = local_15[_e1725];
                    phi_10328_ = (_e1723 + (_e1729.xyz * _e1732));
                    phi_10327_ = (_e1725 + 1i);
                }
            }
            let _e1737 = local_34;
            let _e1741 = global.member_29[1u];
            phi_10329_ = (max(_e1737, vec3<f32>(0f, 0f, 0f)) * _e1741);
        } else {
            let _e1744 = global.member_9;
            let _e1747 = global.member_8;
            let _e1756 = global.member_8[3u];
            phi_10329_ = (mix(_e1744.xyz, _e1747.xyz, vec3(((_e1180.y * 0.5f) + 0.5f))) * _e1756);
        }
        let _e1759 = phi_10329_;
        let _e1765 = ((_e1613 * ((_e1759 * _e1670) + ((_e1620 * max(_e1672, 0f)) * _e1611))) + ((_e1620 * ((pow(max(dot(_e1180, _e1192), 0f), _e1679) * _e1683) * step(0f, _e1672))) * _e1611));
        let _e1768 = global.member_13[3u];
        phi_10338_ = _e1765;
        if (_e1768 > 0.5f) {
            let _e1771 = global.member_11;
            let _e1776 = global.member_11[3u];
            let _e1778 = global_19;
            let _e1781 = global.member_12;
            let _e1786 = global.member_13;
            let _e1789 = clamp(floor((_e1778.xy * _e1781.xy)), vec2<f32>(0f, 0f), (_e1786.xy - vec2<f32>(1f, 1f)));
            let _e1794 = global.member_12[2u];
            let _e1798 = global.member_12[3u];
            let _e1803 = global.member_13[2u];
            let _e1808 = global.member_13[1u];
            let _e1814 = global.member_13[0u];
            let _e1818 = u32(((((clamp(floor(((log2(max((dot(_e1771.xyz, _e1188) + _e1776), 0.000001f)) * _e1794) + _e1798)), 0f, (_e1803 - 1f)) * _e1808) + _e1789.y) * _e1814) + _e1789.x));
            let _e1825 = global_20.member[(_e1818 >> bitcast<u32>(2i))][(_e1818 & 3u)];
            let _e1826 = (_e1825 & 65535u);
            phi_10339_ = _e1765;
            phi_10336_ = _e1826;
            loop {
                let _e1830 = phi_10339_;
                let _e1832 = phi_10336_;
                local_48 = _e1830;
                if (_e1832 < (_e1826 + (_e1825 >> bitcast<u32>(16i)))) {
                    let _e1835 = (_e1832 / 3u);
                    let _e1842 = global_21.member[(_e1835 >> bitcast<u32>(2i))][(_e1835 & 3u)];
                    let _e1848 = ((_e1842 >> bitcast<u32>(((_e1832 - (_e1835 * 3u)) * 10u))) & 1023u);
                    let _e1851 = global_15.member[_e1848];
                    let _e1853 = (_e1851.xyz - _e1188);
                    let _e1854 = dot(_e1853, _e1853);
                    let _e1856 = (_e1854 * _e1851.w);
                    let _e1859 = clamp((1f - (_e1856 * _e1856)), 0f, 1f);
                    let _e1862 = (_e1853 * inverseSqrt(max(_e1854, 0.00000001f)));
                    let _e1865 = global_17.member[_e1848];
                    let _e1868 = global_18.member[_e1848];
                    let _e1876 = clamp(((dot(-(_e1862), _e1868.xyz) * _e1865.w) + _e1868.w), 0f, 1f);
                    let _e1883 = (_e1865.xyz * ((((_e1859 * _e1859) * _e1876) * _e1876) / max(_e1854, 0.0001f)));
                    phi_10465_ = _e1883;
                    if _e1198 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1887 = global.member_21[2u];
                                let _e1888 = u32(_e1887);
                                if (_e1848 < _e1888) {
                                    let _e1892 = global.member_26[_e1848];
                                    let _e1895 = global.member_15[_e1848];
                                    let _e1904 = (_e1892.z * max((_e1895 * vec4<f32>(_e1188.x, _e1188.y, _e1188.z, 1f)).w, 0f));
                                    let _e1907 = global.member_25[0u];
                                    let _e1913 = global.member_25[1u];
                                    let _e1916 = ((_e1188 + (_e1195 * (_e1904 * _e1907))) + (_e1862 * (_e1904 * _e1913)));
                                    let _e1921 = (_e1895 * vec4<f32>(_e1916.x, _e1916.y, _e1916.z, 1f));
                                    if (_e1921.w <= 0f) {
                                        phi_10411_ = 1f;
                                        break;
                                    }
                                    let _e1926 = (_e1921.xyz / vec3(_e1921.w));
                                    let _e1928 = (_e1926.x < 0f);
                                    phi_6489_ = _e1928;
                                    if !(_e1928) {
                                        phi_6489_ = (_e1926.x > 1f);
                                    }
                                    let _e1932 = phi_6489_;
                                    phi_6496_ = _e1932;
                                    if !(_e1932) {
                                        phi_6496_ = (_e1926.y < 0f);
                                    }
                                    let _e1937 = phi_6496_;
                                    phi_6503_ = _e1937;
                                    if !(_e1937) {
                                        phi_6503_ = (_e1926.y > 1f);
                                    }
                                    let _e1942 = phi_6503_;
                                    phi_6510_ = _e1942;
                                    if !(_e1942) {
                                        phi_6510_ = (_e1926.z > 1f);
                                    }
                                    let _e1947 = phi_6510_;
                                    if _e1947 {
                                        phi_10411_ = 1f;
                                        break;
                                    }
                                    let _e1950 = _e1892.xy;
                                    let _e1952 = global.member_23;
                                    let _e1953 = _e1952.zw;
                                    let _e1955 = global.member_22;
                                    let _e1956 = _e1955.xy;
                                    let _e1957 = (_e1956 * 0.5f);
                                    let _e1959 = (_e1950 + (_e1926.xy * _e1953));
                                    let _e1960 = (_e1950 + _e1957);
                                    let _e1962 = ((_e1950 + _e1953) - _e1957);
                                    let _e1967 = vec4<f32>(_e1960.x, _e1960.y, _e1962.x, _e1962.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e1971 = global.member_22[2u];
                                            let _e1972 = i32(_e1971);
                                            if (_e1972 <= 0i) {
                                                let _e1976 = clamp(_e1959, _e1967.xy, _e1967.zw);
                                                let _e1981 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1976.x, _e1976.y, _e1926.z).xy, _e1926.z);
                                                phi_10410_ = _e1981;
                                                break;
                                            }
                                            let _e1983 = ((_e1959 / _e1956) + vec2<f32>(0.5f, 0.5f));
                                            let _e1984 = floor(_e1983);
                                            let _e1985 = (_e1983 - _e1984);
                                            let _e1987 = (_e1972 == 1i);
                                            if _e1987 {
                                                let _e1988 = (_e1985 * 2f);
                                                local_11[0i] = (vec2<f32>(3f, 3f) - _e1988);
                                                local_11[1i] = (vec2<f32>(1f, 1f) + _e1988);
                                                let _e1994 = local_11[0i];
                                                local_12[0i] = (((vec2<f32>(2f, 2f) - _e1985) / _e1994) - vec2<f32>(1f, 1f));
                                                let _e1998 = local_11[1i];
                                                local_12[1i] = ((_e1985 / _e1998) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e2002 = (_e1985 * 3f);
                                                local_11[0i] = (vec2<f32>(4f, 4f) - _e2002);
                                                local_11[1i] = vec2<f32>(7f, 7f);
                                                local_11[2i] = (vec2<f32>(1f, 1f) + _e2002);
                                                let _e2010 = local_11[0i];
                                                local_12[0i] = (((vec2<f32>(3f, 3f) - (_e1985 * 2f)) / _e2010) - vec2<f32>(2f, 2f));
                                                let _e2015 = local_11[1i];
                                                local_12[1i] = ((vec2<f32>(3f, 3f) + _e1985) / _e2015);
                                                let _e2018 = local_11[2i];
                                                local_12[2i] = ((_e1985 / _e2018) + vec2<f32>(2f, 2f));
                                            }
                                            let _e2023 = select(3i, 2i, _e1987);
                                            phi_10403_ = 0f;
                                            phi_10400_ = 0i;
                                            loop {
                                                let _e2025 = phi_10403_;
                                                let _e2027 = phi_10400_;
                                                local_35 = _e2025;
                                                if (_e2027 < _e2023) {
                                                    phi_10409_ = _e2025;
                                                    phi_10406_ = 0i;
                                                    loop {
                                                        let _e2030 = phi_10409_;
                                                        let _e2032 = phi_10406_;
                                                        local_46 = _e2030;
                                                        if (_e2032 < _e2023) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e2036 = local_12[_e2032][0u];
                                                            let _e2039 = local_12[_e2027][1u];
                                                            let _e2045 = clamp((_e1956 * ((_e1984 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2036, _e2039))), _e1967.xy, _e1967.zw);
                                                            let _e2048 = local_11[_e2032][0u];
                                                            let _e2051 = local_11[_e2027][1u];
                                                            let _e2057 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2045.x, _e2045.y, _e1926.z).xy, _e1926.z);
                                                            phi_10409_ = (_e2030 + ((_e2048 * _e2051) * _e2057));
                                                            phi_10406_ = (_e2032 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3590 = local_46;
                                                    phi_10403_ = _e3590;
                                                    phi_10400_ = (_e2027 + 1i);
                                                }
                                            }
                                            let _e2063 = local_35;
                                            phi_10410_ = (_e2063 * select(0.0069444445f, 0.0625f, _e1987));
                                            break;
                                        }
                                    }
                                    let _e2066 = phi_10410_;
                                    phi_10411_ = _e2066;
                                    break;
                                }
                                let _e2067 = (_e1848 - _e1888);
                                let _e2070 = global.member_21[3u];
                                if (_e2067 >= u32(_e2070)) {
                                    phi_10411_ = 1f;
                                    break;
                                }
                                let _e2075 = global.member_27[_e2067];
                                let _e2078 = global.member_28[_e2067];
                                let _e2080 = _e2075.xyz;
                                let _e2083 = (_e2075.w * length((_e1188 - _e2080)));
                                let _e2086 = global.member_25[0u];
                                let _e2092 = global.member_25[1u];
                                let _e2096 = (((_e1188 + (_e1195 * (_e2083 * _e2086))) + (_e1862 * (_e2083 * _e2092))) - _e2080);
                                let _e2097 = abs(_e2096);
                                let _e2100 = (_e2097.x >= _e2097.y);
                                phi_6580_ = _e2100;
                                if _e2100 {
                                    phi_6580_ = (_e2097.x >= _e2097.z);
                                }
                                let _e2104 = phi_6580_;
                                if _e2104 {
                                    phi_10387_ = select(1i, 0i, (_e2096.x > 0f));
                                    phi_10385_ = _e2097.x;
                                } else {
                                    let _e2109 = (_e2097.y >= _e2097.z);
                                    if _e2109 {
                                        phi_10388_ = select(3i, 2i, (_e2096.y > 0f));
                                    } else {
                                        phi_10388_ = select(5i, 4i, (_e2096.z > 0f));
                                    }
                                    let _e2117 = phi_10388_;
                                    phi_10387_ = _e2117;
                                    phi_10385_ = select(_e2097.z, _e2097.y, _e2109);
                                }
                                let _e2120 = phi_10387_;
                                let _e2122 = phi_10385_;
                                if (_e2122 <= 0f) {
                                    phi_10411_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2125 = local_13[_e2120];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2128 = local_14[_e2120];
                                let _e2133 = global.member_24[2u];
                                let _e2136 = (vec2<f32>(dot(_e2096, _e2125), dot(_e2096, _e2128)) / vec2((_e2122 * _e2133)));
                                let _e2140 = (_e2078.z + (_e2078.w / _e2122));
                                if (_e2140 > 1f) {
                                    phi_10411_ = 1f;
                                    break;
                                }
                                let _e2155 = global.member_24;
                                let _e2156 = _e2155.xy;
                                let _e2158 = (_e2078.xy + (vec2<f32>(f32((_e2120 - (i32(floor((f32(_e2120) / f32(3i)))) * 3i))), f32((_e2120 / 3i))) * _e2156));
                                let _e2167 = global.member_22;
                                let _e2168 = _e2167.xy;
                                let _e2169 = (_e2168 * 0.5f);
                                let _e2171 = (_e2158 + (vec2<f32>((0.5f + (0.5f * _e2136.x)), (0.5f - (0.5f * _e2136.y))) * _e2156));
                                let _e2172 = (_e2158 + _e2169);
                                let _e2174 = ((_e2158 + _e2156) - _e2169);
                                let _e2179 = vec4<f32>(_e2172.x, _e2172.y, _e2174.x, _e2174.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2183 = global.member_22[2u];
                                        let _e2184 = i32(_e2183);
                                        if (_e2184 <= 0i) {
                                            let _e2188 = clamp(_e2171, _e2179.xy, _e2179.zw);
                                            let _e2193 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2188.x, _e2188.y, _e2140).xy, _e2140);
                                            phi_10399_ = _e2193;
                                            break;
                                        }
                                        let _e2195 = ((_e2171 / _e2168) + vec2<f32>(0.5f, 0.5f));
                                        let _e2196 = floor(_e2195);
                                        let _e2197 = (_e2195 - _e2196);
                                        let _e2199 = (_e2184 == 1i);
                                        if _e2199 {
                                            let _e2200 = (_e2197 * 2f);
                                            local_9[0i] = (vec2<f32>(3f, 3f) - _e2200);
                                            local_9[1i] = (vec2<f32>(1f, 1f) + _e2200);
                                            let _e2206 = local_9[0i];
                                            local_10[0i] = (((vec2<f32>(2f, 2f) - _e2197) / _e2206) - vec2<f32>(1f, 1f));
                                            let _e2210 = local_9[1i];
                                            local_10[1i] = ((_e2197 / _e2210) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2214 = (_e2197 * 3f);
                                            local_9[0i] = (vec2<f32>(4f, 4f) - _e2214);
                                            local_9[1i] = vec2<f32>(7f, 7f);
                                            local_9[2i] = (vec2<f32>(1f, 1f) + _e2214);
                                            let _e2222 = local_9[0i];
                                            local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2197 * 2f)) / _e2222) - vec2<f32>(2f, 2f));
                                            let _e2227 = local_9[1i];
                                            local_10[1i] = ((vec2<f32>(3f, 3f) + _e2197) / _e2227);
                                            let _e2230 = local_9[2i];
                                            local_10[2i] = ((_e2197 / _e2230) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2235 = select(3i, 2i, _e2199);
                                        phi_10392_ = 0f;
                                        phi_10389_ = 0i;
                                        loop {
                                            let _e2237 = phi_10392_;
                                            let _e2239 = phi_10389_;
                                            local_36 = _e2237;
                                            if (_e2239 < _e2235) {
                                                phi_10398_ = _e2237;
                                                phi_10395_ = 0i;
                                                loop {
                                                    let _e2242 = phi_10398_;
                                                    let _e2244 = phi_10395_;
                                                    local_47 = _e2242;
                                                    if (_e2244 < _e2235) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2248 = local_10[_e2244][0u];
                                                        let _e2251 = local_10[_e2239][1u];
                                                        let _e2257 = clamp((_e2168 * ((_e2196 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2248, _e2251))), _e2179.xy, _e2179.zw);
                                                        let _e2260 = local_9[_e2244][0u];
                                                        let _e2263 = local_9[_e2239][1u];
                                                        let _e2269 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2257.x, _e2257.y, _e2140).xy, _e2140);
                                                        phi_10398_ = (_e2242 + ((_e2260 * _e2263) * _e2269));
                                                        phi_10395_ = (_e2244 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3602 = local_47;
                                                phi_10392_ = _e3602;
                                                phi_10389_ = (_e2239 + 1i);
                                            }
                                        }
                                        let _e2275 = local_36;
                                        phi_10399_ = (_e2275 * select(0.0069444445f, 0.0625f, _e2199));
                                        break;
                                    }
                                }
                                let _e2278 = phi_10399_;
                                phi_10411_ = _e2278;
                                break;
                            }
                        }
                        let _e2280 = phi_10411_;
                        phi_10465_ = (_e1883 * _e2280);
                    }
                    let _e2283 = phi_10465_;
                    let _e2284 = dot(_e1180, _e1862);
                    local_45 = (_e1830 + (((_e1613 * max(_e2284, 0f)) * _e2283) + (_e2283 * ((pow(max(dot(_e1180, normalize((_e1862 + _e1190))), 0f), _e1679) * _e1683) * step(0f, _e2284)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3582 = local_45;
                    phi_10339_ = _e3582;
                    phi_10336_ = (_e1832 + bitcast<u32>(1i));
                }
            }
            let _e3612 = local_48;
            phi_10338_ = _e3612;
        }
        let _e2302 = phi_10338_;
        phi_10337_ = _e2302;
    } else {
        if _e260 {
            phi_9898_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e410.x > 0f) {
                let _e2307 = textureSampleGrad(global_29, global_4, _e408, _e406.xy, _e406.zw);
                phi_9898_ = (_e2307 * _e410.x);
            }
            let _e2310 = phi_9898_;
            phi_9912_ = _e2310;
            if (_e410.y > 0f) {
                let _e2315 = textureSampleGrad(global_29, global_4, _e404, _e402.xy, _e402.zw);
                phi_9912_ = (_e2310 + (_e2315 * _e410.y));
            }
            let _e2319 = phi_9912_;
            phi_9913_ = _e2319;
            if (_e410.z > 0f) {
                let _e2324 = textureSampleGrad(global_29, global_4, _e400, _e398.xy, _e398.zw);
                phi_9913_ = (_e2319 + (_e2324 * _e410.z));
            }
            let _e2328 = phi_9913_;
            phi_9914_ = _e2328;
        } else {
            let _e2329 = textureSample(global_29, global_4, _e256);
            phi_9914_ = _e2329;
        }
        let _e2331 = phi_9914_;
        let _e2334 = global_7.member_4[0u];
        let _e2338 = global_30[1u];
        let _e2340 = clamp(((_e2334 * _e2331.z) * _e2338), 0f, 1f);
        let _e2343 = global_7.member_4[1u];
        let _e2347 = global_30[0u];
        let _e2349 = clamp(((_e2343 * _e2331.y) * _e2347), 0.045f, 1f);
        phi_10030_ = _e2340;
        phi_10017_ = _e2349;
        if (_e857 > 0f) {
            phi_10030_ = mix(_e2340, _e855.y, _e857);
            phi_10017_ = mix(_e2349, max(_e855.x, 0.045f), _e857);
        }
        let _e2357 = phi_10030_;
        let _e2359 = phi_10017_;
        let _e2360 = (_e2359 * _e2359);
        let _e2362 = (_e1613 * (1f - _e2357));
        let _e2364 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1613, vec3(_e2357));
        let _e2365 = (_e1171 > 0f);
        phi_10066_ = _e1180;
        if _e2365 {
            let _e2366 = dpdx(_e1188);
            let _e2367 = dpdy(_e1188);
            let _e2368 = cross(_e2366, _e2367);
            phi_10067_ = _e1180;
            if (dot(_e2368, _e2368) > 0.00000000000000000001f) {
                phi_10067_ = normalize(((normalize(_e2368) * select(1f, -1f, (dot(_e2368, _e1190) < 0f))) + (_e1180 - _e861)));
            }
            let _e2380 = phi_10067_;
            phi_10066_ = _e2380;
        }
        let _e2382 = phi_10066_;
        let _e2384 = max(dot(_e2382, _e1190), 0.0001f);
        let _e2387 = dot(_e2382, _e1184);
        let _e2388 = clamp(_e2387, 0f, 1f);
        let _e2390 = clamp(dot(_e2382, _e1192), 0f, 1f);
        let _e2392 = clamp(dot(_e1190, _e1192), 0f, 1f);
        phi_10071_ = _e2384;
        phi_10070_ = _e2392;
        if _e2365 {
            phi_10071_ = max(_e2384, 0.5f);
            phi_10070_ = max(_e2392, 0.5f);
        }
        let _e2396 = phi_10071_;
        let _e2398 = phi_10070_;
        let _e2401 = (vec3<f32>(1f, 1f, 1f) - _e2364);
        let _e2403 = (_e2364 + (_e2401 * pow((1f - _e2398), 5f)));
        let _e2404 = (_e2360 * _e2360);
        let _e2406 = (_e2404 - 1f);
        let _e2408 = (((_e2390 * _e2390) * _e2406) + 1f);
        let _e2413 = (1f - _e2404);
        let _e2416 = sqrt((((_e2396 * _e2396) * _e2413) + _e2404));
        let _e2435 = ((((((vec3<f32>(1f, 1f, 1f) - _e2403) * _e2362) * clamp(dot(_e1180, _e1184), 0f, 1f)) + (((_e2403 * ((_e2404 / ((3.1415927f * _e2408) * _e2408)) * (0.5f / max(((_e2388 * _e2416) + (_e2396 * sqrt((((_e2388 * _e2388) * _e2413) + _e2404)))), 0.00001f)))) * 3.1415927f) * _e2388)) * _e1620) * _e1611);
        phi_10193_ = _e2435;
        if _e2365 {
            phi_10193_ = (_e2435 + (((((_e2362 * _e1620) * _e1611) * _e1171) * clamp(-(_e2387), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1190), _e1184), 0f, 1f), 3f)))));
        }
        let _e2451 = phi_10193_;
        let _e2454 = global.member_29[0u];
        if (_e2454 > 0.5f) {
            let _e2460 = textureSample(global_5, global_6, (((vec2<f32>(_e2396, _e2359) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2463 = global.member_29;
            let _e2470 = ((_e2463.z * _e1180.x) - (_e2463.w * _e1180.z));
            let _e2474 = ((_e2463.w * _e1180.x) + (_e2463.z * _e1180.z));
            let _e2478 = (1.092548f * _e2470);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1180.y), (0.488603f * _e2474), (0.488603f * _e2470), (_e2478 * _e1180.y), ((1.092548f * _e1180.y) * _e2474), (0.315392f * (((3f * _e2474) * _e2474) - 1f)), (_e2478 * _e2474), (0.546274f * ((_e2470 * _e2470) - (_e1180.y * _e1180.y))));
            phi_10097_ = vec3<f32>(0f, 0f, 0f);
            phi_10096_ = 0i;
            loop {
                let _e2493 = phi_10097_;
                let _e2495 = phi_10096_;
                local_37 = _e2493;
                if (_e2495 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2499 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e2495, 0i)), 0i);
                    let _e2502 = local_8[_e2495];
                    phi_10097_ = (_e2493 + (_e2499.xyz * _e2502));
                    phi_10096_ = (_e2495 + 1i);
                }
            }
            let _e2507 = local_37;
            let _e2511 = global.member_29[1u];
            let _e2514 = reflect(-(_e1190), _e2382);
            let _e2531 = vec2<f32>(((atan2(((_e2463.z * _e2514.x) - (_e2463.w * _e2514.z)), -(((_e2463.w * _e2514.x) + (_e2463.z * _e2514.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2514.y, -1f, 1f)) * 0.31830987f));
            let _e2532 = (_e2359 * 5f);
            let _e2534 = min(i32(_e2532), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2536 = local_6[_e2534];
            let _e2540 = ((_e2531 * vec2<f32>(_e2536.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2541 = floor(_e2540);
            let _e2542 = (_e2540 - _e2541);
            let _e2544 = i32(_e2541.x);
            let _e2546 = i32(_e2541.y);
            phi_10100_ = _e2544;
            if (_e2544 < 0i) {
                phi_10100_ = (_e2544 + _e2536.z);
            }
            let _e2551 = phi_10100_;
            phi_10101_ = _e2551;
            if (_e2551 >= _e2536.z) {
                phi_10101_ = (_e2551 - _e2536.z);
            }
            let _e2556 = phi_10101_;
            let _e2557 = (_e2556 + 1i);
            let _e2559 = select(_e2557, 0i, (_e2557 == _e2536.z));
            let _e2563 = min((_e2546 + 1i), (_e2536.w - 1i));
            let _e2564 = max(_e2546, 0i);
            let _e2565 = _e2536.xy;
            let _e2568 = textureLoad(global_3, (_e2565 + vec2<i32>(_e2556, _e2564)), 0i);
            let _e2572 = textureLoad(global_3, (_e2565 + vec2<i32>(_e2559, _e2564)), 0i);
            let _e2576 = textureLoad(global_3, (_e2565 + vec2<i32>(_e2556, _e2563)), 0i);
            let _e2580 = textureLoad(global_3, (_e2565 + vec2<i32>(_e2559, _e2563)), 0i);
            let _e2583 = vec3(_e2542.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2591 = local_7[(_e2534 + 1i)];
            let _e2595 = ((_e2531 * vec2<f32>(_e2591.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2596 = floor(_e2595);
            let _e2597 = (_e2595 - _e2596);
            let _e2599 = i32(_e2596.x);
            let _e2601 = i32(_e2596.y);
            phi_10107_ = _e2599;
            if (_e2599 < 0i) {
                phi_10107_ = (_e2599 + _e2591.z);
            }
            let _e2606 = phi_10107_;
            phi_10108_ = _e2606;
            if (_e2606 >= _e2591.z) {
                phi_10108_ = (_e2606 - _e2591.z);
            }
            let _e2611 = phi_10108_;
            let _e2612 = (_e2611 + 1i);
            let _e2614 = select(_e2612, 0i, (_e2612 == _e2591.z));
            let _e2618 = min((_e2601 + 1i), (_e2591.w - 1i));
            let _e2619 = max(_e2601, 0i);
            let _e2620 = _e2591.xy;
            let _e2623 = textureLoad(global_3, (_e2620 + vec2<i32>(_e2611, _e2619)), 0i);
            let _e2627 = textureLoad(global_3, (_e2620 + vec2<i32>(_e2614, _e2619)), 0i);
            let _e2631 = textureLoad(global_3, (_e2620 + vec2<i32>(_e2611, _e2618)), 0i);
            let _e2635 = textureLoad(global_3, (_e2620 + vec2<i32>(_e2614, _e2618)), 0i);
            let _e2638 = vec3(_e2597.x);
            phi_10151_ = (max(_e2507, vec3<f32>(0f, 0f, 0f)) * _e2511);
            phi_10139_ = _e2460.xy;
            phi_10115_ = (mix(mix(mix(_e2568.xyz, _e2572.xyz, _e2583), mix(_e2576.xyz, _e2580.xyz, _e2583), vec3(_e2542.y)), mix(mix(_e2623.xyz, _e2627.xyz, _e2638), mix(_e2631.xyz, _e2635.xyz, _e2638), vec3(_e2597.y)), vec3((_e2532 - f32(_e2534)))) * _e2511);
        } else {
            let _e2650 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2359) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e2663 = global.member_9;
            let _e2664 = _e2663.xyz;
            let _e2666 = global.member_8;
            let _e2667 = _e2666.xyz;
            let _e2675 = global.member_8[3u];
            let _e2676 = (mix(_e2664, _e2667, vec3(((_e1180.y * 0.5f) + 0.5f))) * _e2675);
            phi_10151_ = _e2676;
            phi_10139_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e2650.x * _e2650.x), exp2((-9.28f * _e2396))) * _e2650.x) + _e2650.y)) + _e2650.zw);
            phi_10115_ = mix((mix(_e2664, _e2667, vec3(((reflect(-(_e1190), _e2382).y * 0.5f) + 0.5f))) * _e2675), _e2676, vec3(_e2359));
        }
        let _e2688 = phi_10151_;
        let _e2690 = phi_10139_;
        let _e2692 = phi_10115_;
        phi_3418_ = _e1624;
        if _e1624 {
            let _e2695 = global.member_33[2u];
            phi_3418_ = (_e2695 > 0.5f);
        }
        let _e2698 = phi_3418_;
        phi_10160_ = _e2692;
        if _e2698 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2701 = global.member_31;
                    let _e2702 = _e2701.xyz;
                    let _e2705 = global.member_33[0u];
                    let _e2710 = global.member_31[3u];
                    let _e2719 = global.member_32[1u];
                    let _e2725 = global.member_32[0u];
                    let _e2728 = (((_e2725 * (1f - smoothstep((_e2705 * 0.5f), _e2705, abs((dot(_e2702, _e1188) - _e2710))))) * smoothstep(0.5f, 0.9f, dot(_e1195, _e2702))) * (1f - smoothstep((_e2719 * 0.5f), _e2719, _e2359)));
                    if (_e2728 <= 0f) {
                        phi_10136_ = _e2692;
                        break;
                    }
                    let _e2735 = global.member_32[3u];
                    let _e2737 = (_e1188 + ((_e1180 - (_e2702 * dot(_e1180, _e2702))) * _e2735));
                    let _e2739 = global.member_30;
                    let _e2744 = (_e2739 * vec4<f32>(_e2737.x, _e2737.y, _e2737.z, 1f));
                    let _e2756 = global.member_32[2u];
                    phi_10135_ = 0f;
                    phi_10134_ = vec3<f32>(0f, 0f, 0f);
                    phi_10133_ = 0i;
                    loop {
                        let _e2759 = phi_10135_;
                        let _e2761 = phi_10134_;
                        let _e2763 = phi_10133_;
                        local_38 = _e2761;
                        local_39 = _e2759;
                        if (_e2763 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e2765 = f32(_e2763);
                            let _e2770 = (_e2765 * 2.3999631f);
                            let _e2774 = global.member_33[1u];
                            let _e2779 = ((((vec2<f32>(_e2744.x, -(_e2744.y)) / vec2(_e2744.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e2770) * _e2774), sin(_e2770)) * (sqrt(((_e2765 + 0.5f) * 0.083333336f)) * (_e2756 * _e2359))));
                            let _e2781 = min(_e2779, (vec2<f32>(1f, 1f) - _e2779));
                            let _e2785 = smoothstep(0f, 0.04f, min(_e2781.x, _e2781.y));
                            let _e2787 = textureSampleLevel(global_22, global_4, clamp(_e2779, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e2788 = _e2787.xyz;
                            phi_10135_ = (_e2759 + (_e2787.w * _e2785));
                            phi_10134_ = (_e2761 + ((_e2788 / (vec3<f32>(1f, 1f, 1f) - min(_e2788, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e2785));
                            phi_10133_ = (_e2763 + 1i);
                        }
                    }
                    let _e2799 = local_38;
                    let _e2802 = local_39;
                    phi_10136_ = mix(_e2692, ((_e2799 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e2692 * (1f - (_e2802 * 0.083333336f)))), vec3(_e2728));
                    break;
                }
            }
            let _e2810 = phi_10136_;
            phi_10160_ = _e2810;
        }
        let _e2812 = phi_10160_;
        let _e2817 = ((_e2364 * _e2690.x) + vec3(_e2690.y));
        let _e2824 = (_e2451 + (((((vec3<f32>(1f, 1f, 1f) - _e2817) * _e2362) * _e2688) + (_e2817 * _e2812)) * _e1670));
        let _e2827 = global.member_13[3u];
        phi_10340_ = _e2824;
        if (_e2827 > 0.5f) {
            let _e2830 = global.member_11;
            let _e2835 = global.member_11[3u];
            let _e2837 = global_19;
            let _e2840 = global.member_12;
            let _e2845 = global.member_13;
            let _e2848 = clamp(floor((_e2837.xy * _e2840.xy)), vec2<f32>(0f, 0f), (_e2845.xy - vec2<f32>(1f, 1f)));
            let _e2853 = global.member_12[2u];
            let _e2857 = global.member_12[3u];
            let _e2862 = global.member_13[2u];
            let _e2867 = global.member_13[1u];
            let _e2873 = global.member_13[0u];
            let _e2877 = u32(((((clamp(floor(((log2(max((dot(_e2830.xyz, _e1188) + _e2835), 0.000001f)) * _e2853) + _e2857)), 0f, (_e2862 - 1f)) * _e2867) + _e2848.y) * _e2873) + _e2848.x));
            let _e2884 = global_20.member[(_e2877 >> bitcast<u32>(2i))][(_e2877 & 3u)];
            let _e2885 = (_e2884 & 65535u);
            phi_10293_ = _e2824;
            phi_10196_ = _e2885;
            loop {
                let _e2889 = phi_10293_;
                let _e2891 = phi_10196_;
                local_52 = _e2889;
                if (_e2891 < (_e2885 + (_e2884 >> bitcast<u32>(16i)))) {
                    let _e2894 = (_e2891 / 3u);
                    let _e2901 = global_21.member[(_e2894 >> bitcast<u32>(2i))][(_e2894 & 3u)];
                    let _e2907 = ((_e2901 >> bitcast<u32>(((_e2891 - (_e2894 * 3u)) * 10u))) & 1023u);
                    let _e2910 = global_15.member[_e2907];
                    let _e2912 = (_e2910.xyz - _e1188);
                    let _e2913 = dot(_e2912, _e2912);
                    let _e2915 = (_e2913 * _e2910.w);
                    let _e2918 = clamp((1f - (_e2915 * _e2915)), 0f, 1f);
                    let _e2921 = (_e2912 * inverseSqrt(max(_e2913, 0.00000001f)));
                    let _e2924 = global_17.member[_e2907];
                    let _e2927 = global_18.member[_e2907];
                    let _e2935 = clamp(((dot(-(_e2921), _e2927.xyz) * _e2924.w) + _e2927.w), 0f, 1f);
                    let _e2942 = (_e2924.xyz * ((((_e2918 * _e2918) * _e2935) * _e2935) / max(_e2913, 0.0001f)));
                    phi_10291_ = _e2942;
                    if _e1198 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2946 = global.member_21[2u];
                                let _e2947 = u32(_e2946);
                                if (_e2907 < _e2947) {
                                    let _e2951 = global.member_26[_e2907];
                                    let _e2954 = global.member_15[_e2907];
                                    let _e2963 = (_e2951.z * max((_e2954 * vec4<f32>(_e1188.x, _e1188.y, _e1188.z, 1f)).w, 0f));
                                    let _e2966 = global.member_25[0u];
                                    let _e2972 = global.member_25[1u];
                                    let _e2975 = ((_e1188 + (_e1195 * (_e2963 * _e2966))) + (_e2921 * (_e2963 * _e2972)));
                                    let _e2980 = (_e2954 * vec4<f32>(_e2975.x, _e2975.y, _e2975.z, 1f));
                                    if (_e2980.w <= 0f) {
                                        phi_10223_ = 1f;
                                        break;
                                    }
                                    let _e2985 = (_e2980.xyz / vec3(_e2980.w));
                                    let _e2987 = (_e2985.x < 0f);
                                    phi_8232_ = _e2987;
                                    if !(_e2987) {
                                        phi_8232_ = (_e2985.x > 1f);
                                    }
                                    let _e2991 = phi_8232_;
                                    phi_8239_ = _e2991;
                                    if !(_e2991) {
                                        phi_8239_ = (_e2985.y < 0f);
                                    }
                                    let _e2996 = phi_8239_;
                                    phi_8246_ = _e2996;
                                    if !(_e2996) {
                                        phi_8246_ = (_e2985.y > 1f);
                                    }
                                    let _e3001 = phi_8246_;
                                    phi_8253_ = _e3001;
                                    if !(_e3001) {
                                        phi_8253_ = (_e2985.z > 1f);
                                    }
                                    let _e3006 = phi_8253_;
                                    if _e3006 {
                                        phi_10223_ = 1f;
                                        break;
                                    }
                                    let _e3009 = _e2951.xy;
                                    let _e3011 = global.member_23;
                                    let _e3012 = _e3011.zw;
                                    let _e3014 = global.member_22;
                                    let _e3015 = _e3014.xy;
                                    let _e3016 = (_e3015 * 0.5f);
                                    let _e3018 = (_e3009 + (_e2985.xy * _e3012));
                                    let _e3019 = (_e3009 + _e3016);
                                    let _e3021 = ((_e3009 + _e3012) - _e3016);
                                    let _e3026 = vec4<f32>(_e3019.x, _e3019.y, _e3021.x, _e3021.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3030 = global.member_22[2u];
                                            let _e3031 = i32(_e3030);
                                            if (_e3031 <= 0i) {
                                                let _e3035 = clamp(_e3018, _e3026.xy, _e3026.zw);
                                                let _e3040 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3035.x, _e3035.y, _e2985.z).xy, _e2985.z);
                                                phi_10222_ = _e3040;
                                                break;
                                            }
                                            let _e3042 = ((_e3018 / _e3015) + vec2<f32>(0.5f, 0.5f));
                                            let _e3043 = floor(_e3042);
                                            let _e3044 = (_e3042 - _e3043);
                                            let _e3046 = (_e3031 == 1i);
                                            if _e3046 {
                                                let _e3047 = (_e3044 * 2f);
                                                local_2[0i] = (vec2<f32>(3f, 3f) - _e3047);
                                                local_2[1i] = (vec2<f32>(1f, 1f) + _e3047);
                                                let _e3053 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(2f, 2f) - _e3044) / _e3053) - vec2<f32>(1f, 1f));
                                                let _e3057 = local_2[1i];
                                                local_3[1i] = ((_e3044 / _e3057) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e3061 = (_e3044 * 3f);
                                                local_2[0i] = (vec2<f32>(4f, 4f) - _e3061);
                                                local_2[1i] = vec2<f32>(7f, 7f);
                                                local_2[2i] = (vec2<f32>(1f, 1f) + _e3061);
                                                let _e3069 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3044 * 2f)) / _e3069) - vec2<f32>(2f, 2f));
                                                let _e3074 = local_2[1i];
                                                local_3[1i] = ((vec2<f32>(3f, 3f) + _e3044) / _e3074);
                                                let _e3077 = local_2[2i];
                                                local_3[2i] = ((_e3044 / _e3077) + vec2<f32>(2f, 2f));
                                            }
                                            let _e3082 = select(3i, 2i, _e3046);
                                            phi_10215_ = 0f;
                                            phi_10212_ = 0i;
                                            loop {
                                                let _e3084 = phi_10215_;
                                                let _e3086 = phi_10212_;
                                                local_40 = _e3084;
                                                if (_e3086 < _e3082) {
                                                    phi_10221_ = _e3084;
                                                    phi_10218_ = 0i;
                                                    loop {
                                                        let _e3089 = phi_10221_;
                                                        let _e3091 = phi_10218_;
                                                        local_50 = _e3089;
                                                        if (_e3091 < _e3082) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3095 = local_3[_e3091][0u];
                                                            let _e3098 = local_3[_e3086][1u];
                                                            let _e3104 = clamp((_e3015 * ((_e3043 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3095, _e3098))), _e3026.xy, _e3026.zw);
                                                            let _e3107 = local_2[_e3091][0u];
                                                            let _e3110 = local_2[_e3086][1u];
                                                            let _e3116 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3104.x, _e3104.y, _e2985.z).xy, _e2985.z);
                                                            phi_10221_ = (_e3089 + ((_e3107 * _e3110) * _e3116));
                                                            phi_10218_ = (_e3091 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3652 = local_50;
                                                    phi_10215_ = _e3652;
                                                    phi_10212_ = (_e3086 + 1i);
                                                }
                                            }
                                            let _e3122 = local_40;
                                            phi_10222_ = (_e3122 * select(0.0069444445f, 0.0625f, _e3046));
                                            break;
                                        }
                                    }
                                    let _e3125 = phi_10222_;
                                    phi_10223_ = _e3125;
                                    break;
                                }
                                let _e3126 = (_e2907 - _e2947);
                                let _e3129 = global.member_21[3u];
                                if (_e3126 >= u32(_e3129)) {
                                    phi_10223_ = 1f;
                                    break;
                                }
                                let _e3134 = global.member_27[_e3126];
                                let _e3137 = global.member_28[_e3126];
                                let _e3139 = _e3134.xyz;
                                let _e3142 = (_e3134.w * length((_e1188 - _e3139)));
                                let _e3145 = global.member_25[0u];
                                let _e3151 = global.member_25[1u];
                                let _e3155 = (((_e1188 + (_e1195 * (_e3142 * _e3145))) + (_e2921 * (_e3142 * _e3151))) - _e3139);
                                let _e3156 = abs(_e3155);
                                let _e3159 = (_e3156.x >= _e3156.y);
                                phi_8323_ = _e3159;
                                if _e3159 {
                                    phi_8323_ = (_e3156.x >= _e3156.z);
                                }
                                let _e3163 = phi_8323_;
                                if _e3163 {
                                    phi_10199_ = select(1i, 0i, (_e3155.x > 0f));
                                    phi_10197_ = _e3156.x;
                                } else {
                                    let _e3168 = (_e3156.y >= _e3156.z);
                                    if _e3168 {
                                        phi_10200_ = select(3i, 2i, (_e3155.y > 0f));
                                    } else {
                                        phi_10200_ = select(5i, 4i, (_e3155.z > 0f));
                                    }
                                    let _e3176 = phi_10200_;
                                    phi_10199_ = _e3176;
                                    phi_10197_ = select(_e3156.z, _e3156.y, _e3168);
                                }
                                let _e3179 = phi_10199_;
                                let _e3181 = phi_10197_;
                                if (_e3181 <= 0f) {
                                    phi_10223_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3184 = local_4[_e3179];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3187 = local_5[_e3179];
                                let _e3192 = global.member_24[2u];
                                let _e3195 = (vec2<f32>(dot(_e3155, _e3184), dot(_e3155, _e3187)) / vec2((_e3181 * _e3192)));
                                let _e3199 = (_e3137.z + (_e3137.w / _e3181));
                                if (_e3199 > 1f) {
                                    phi_10223_ = 1f;
                                    break;
                                }
                                let _e3214 = global.member_24;
                                let _e3215 = _e3214.xy;
                                let _e3217 = (_e3137.xy + (vec2<f32>(f32((_e3179 - (i32(floor((f32(_e3179) / f32(3i)))) * 3i))), f32((_e3179 / 3i))) * _e3215));
                                let _e3226 = global.member_22;
                                let _e3227 = _e3226.xy;
                                let _e3228 = (_e3227 * 0.5f);
                                let _e3230 = (_e3217 + (vec2<f32>((0.5f + (0.5f * _e3195.x)), (0.5f - (0.5f * _e3195.y))) * _e3215));
                                let _e3231 = (_e3217 + _e3228);
                                let _e3233 = ((_e3217 + _e3215) - _e3228);
                                let _e3238 = vec4<f32>(_e3231.x, _e3231.y, _e3233.x, _e3233.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3242 = global.member_22[2u];
                                        let _e3243 = i32(_e3242);
                                        if (_e3243 <= 0i) {
                                            let _e3247 = clamp(_e3230, _e3238.xy, _e3238.zw);
                                            let _e3252 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3247.x, _e3247.y, _e3199).xy, _e3199);
                                            phi_10211_ = _e3252;
                                            break;
                                        }
                                        let _e3254 = ((_e3230 / _e3227) + vec2<f32>(0.5f, 0.5f));
                                        let _e3255 = floor(_e3254);
                                        let _e3256 = (_e3254 - _e3255);
                                        let _e3258 = (_e3243 == 1i);
                                        if _e3258 {
                                            let _e3259 = (_e3256 * 2f);
                                            local[0i] = (vec2<f32>(3f, 3f) - _e3259);
                                            local[1i] = (vec2<f32>(1f, 1f) + _e3259);
                                            let _e3265 = local[0i];
                                            local_1[0i] = (((vec2<f32>(2f, 2f) - _e3256) / _e3265) - vec2<f32>(1f, 1f));
                                            let _e3269 = local[1i];
                                            local_1[1i] = ((_e3256 / _e3269) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e3273 = (_e3256 * 3f);
                                            local[0i] = (vec2<f32>(4f, 4f) - _e3273);
                                            local[1i] = vec2<f32>(7f, 7f);
                                            local[2i] = (vec2<f32>(1f, 1f) + _e3273);
                                            let _e3281 = local[0i];
                                            local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3256 * 2f)) / _e3281) - vec2<f32>(2f, 2f));
                                            let _e3286 = local[1i];
                                            local_1[1i] = ((vec2<f32>(3f, 3f) + _e3256) / _e3286);
                                            let _e3289 = local[2i];
                                            local_1[2i] = ((_e3256 / _e3289) + vec2<f32>(2f, 2f));
                                        }
                                        let _e3294 = select(3i, 2i, _e3258);
                                        phi_10204_ = 0f;
                                        phi_10201_ = 0i;
                                        loop {
                                            let _e3296 = phi_10204_;
                                            let _e3298 = phi_10201_;
                                            local_41 = _e3296;
                                            if (_e3298 < _e3294) {
                                                phi_10210_ = _e3296;
                                                phi_10207_ = 0i;
                                                loop {
                                                    let _e3301 = phi_10210_;
                                                    let _e3303 = phi_10207_;
                                                    local_51 = _e3301;
                                                    if (_e3303 < _e3294) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3307 = local_1[_e3303][0u];
                                                        let _e3310 = local_1[_e3298][1u];
                                                        let _e3316 = clamp((_e3227 * ((_e3255 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3307, _e3310))), _e3238.xy, _e3238.zw);
                                                        let _e3319 = local[_e3303][0u];
                                                        let _e3322 = local[_e3298][1u];
                                                        let _e3328 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3316.x, _e3316.y, _e3199).xy, _e3199);
                                                        phi_10210_ = (_e3301 + ((_e3319 * _e3322) * _e3328));
                                                        phi_10207_ = (_e3303 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3664 = local_51;
                                                phi_10204_ = _e3664;
                                                phi_10201_ = (_e3298 + 1i);
                                            }
                                        }
                                        let _e3334 = local_41;
                                        phi_10211_ = (_e3334 * select(0.0069444445f, 0.0625f, _e3258));
                                        break;
                                    }
                                }
                                let _e3337 = phi_10211_;
                                phi_10223_ = _e3337;
                                break;
                            }
                        }
                        let _e3339 = phi_10223_;
                        phi_10291_ = (_e2942 * _e3339);
                    }
                    let _e3342 = phi_10291_;
                    let _e3344 = normalize((_e2921 + _e1190));
                    let _e3346 = clamp(dot(_e1180, _e2921), 0f, 1f);
                    let _e3348 = clamp(dot(_e1180, _e3344), 0f, 1f);
                    let _e3354 = (_e2364 + (_e2401 * pow((1f - clamp(dot(_e1190, _e3344), 0f, 1f)), 5f)));
                    let _e3357 = (((_e3348 * _e3348) * _e2406) + 1f);
                    local_49 = (_e2889 + (((((vec3<f32>(1f, 1f, 1f) - _e3354) * _e2362) + ((_e3354 * ((_e2404 / ((3.1415927f * _e3357) * _e3357)) * (0.5f / max(((_e3346 * _e2416) + (_e2396 * sqrt((((_e3346 * _e3346) * _e2413) + _e2404)))), 0.00001f)))) * 3.1415927f)) * _e3346) * _e3342));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3644 = local_49;
                    phi_10293_ = _e3644;
                    phi_10196_ = (_e2891 + bitcast<u32>(1i));
                }
            }
            let _e3674 = local_52;
            phi_10340_ = _e3674;
        }
        let _e3382 = phi_10340_;
        phi_10337_ = _e3382;
    }
    let _e3384 = phi_10337_;
    let _e3387 = global_7.member_1[1u];
    let _e3391 = global_7.member_5;
    let _e3393 = textureSample(global_31, global_4, _e256);
    let _e3396 = global_28;
    let _e3401 = global_30[2u];
    let _e3405 = -(length(_e1189));
    let _e3408 = global.member_7[3u];
    let _e3414 = global.member_9[3u];
    phi_10382_ = (1f - exp((_e3405 * _e3408)));
    if (_e3414 != 0f) {
        let _e3418 = (_e3414 * (_e1188 - _e1187).y);
        if (abs(_e3418) < 0.0001f) {
            phi_10379_ = (1f - (0.5f * _e3418));
        } else {
            phi_10379_ = ((1f - exp(min(-(_e3418), 60f))) / _e3418);
        }
        let _e3429 = phi_10379_;
        let _e3433 = global.member_6[1u];
        let _e3436 = global.member_6[3u];
        phi_10382_ = (1f - exp(((_e3405 * (_e3408 * exp(min((-(_e3414) * (_e3433 - _e3436)), 30f)))) * _e3429)));
    }
    let _e3447 = phi_10382_;
    let _e3449 = global.member_7;
    let _e3452 = mix((mix(_e3384, _e1613, vec3(_e3387)) + (((_e3391.xyz * _e3393.xyz) * (vec3<f32>(1f, 1f, 1f) + _e3396.yzw)) * _e3401)), _e3449.xyz, vec3(_e3447));
    let _e3455 = global.member_33[3u];
    phi_10383_ = _e3452;
    if (_e3455 > 0.5f) {
        phi_10383_ = (_e3452 / (vec3<f32>(1f, 1f, 1f) + _e3452));
    }
    let _e3460 = phi_10383_;
    global_32 = vec4<f32>(_e3460.x, _e3460.y, _e3460.z, (((_e424 * _e427) * _e414.w) * _e435));
    let _e3465 = global_34;
    let _e3466 = global_35;
    switch bitcast<i32>(0u) {
        default: {
            if (_e3466.w <= 0f) {
                phi_10384_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_10384_ = (((_e3466.xy / vec2(_e3466.w)) - (_e3465.xy / vec2(_e3465.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e3480 = phi_10384_;
    global_33 = _e3480;
    return;
}

@fragment 
fn main(@location(1) param: vec3<f32>, @location(8) param_1: vec4<f32>, @location(4) param_2: vec3<f32>, @location(11) param_3: vec3<f32>, @location(12) param_4: vec3<f32>, @location(13) param_5: vec3<f32>, @location(0) param_6: vec3<f32>, @builtin(position) param_7: vec4<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @location(9) param_10: vec4<f32>, @builtin(front_facing) param_11: bool, @location(5) param_12: vec4<f32>, @location(10) param_13: vec4<f32>, @location(6) param_14: vec4<f32>, @location(7) param_15: vec4<f32>) -> FragmentOutput {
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
    global_28 = param_12;
    global_30 = param_13;
    global_34 = param_14;
    global_35 = param_15;
    function_();
    let _e34 = global_32;
    let _e35 = global_33;
    return FragmentOutput(_e34, _e35);
}

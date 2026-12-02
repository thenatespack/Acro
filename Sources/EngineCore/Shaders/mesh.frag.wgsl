// Generated from mesh.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 22dbb4b83c2d1d6b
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
    var phi_9463_: vec2<f32>;
    var phi_9464_: vec2<f32>;
    var phi_9465_: vec2<f32>;
    var phi_9466_: vec2<f32>;
    var phi_9467_: vec2<f32>;
    var phi_9468_: vec2<f32>;
    var phi_9469_: vec2<f32>;
    var phi_9470_: vec2<f32>;
    var phi_9471_: vec2<f32>;
    var phi_9472_: vec4<f32>;
    var phi_9473_: vec4<f32>;
    var phi_9474_: vec4<f32>;
    var phi_9645_: vec4<f32>;
    var phi_9623_: vec2<f32>;
    var phi_9596_: vec4<f32>;
    var phi_9576_: vec2<f32>;
    var phi_9551_: vec4<f32>;
    var phi_9532_: vec2<f32>;
    var phi_9513_: vec3<f32>;
    var phi_9493_: vec3<f32>;
    var phi_9475_: vec4<f32>;
    var phi_9478_: vec3<f32>;
    var phi_9476_: f32;
    var local_22: vec3<f32>;
    var phi_10274_: vec2<f32>;
    var phi_10215_: f32;
    var phi_9760_: vec3<f32>;
    var phi_9481_: vec3<f32>;
    var phi_9508_: vec3<f32>;
    var phi_10113_: vec4<f32>;
    var phi_9490_: vec3<f32>;
    var phi_9482_: vec3<f32>;
    var phi_9563_: vec2<f32>;
    var phi_9564_: vec3<f32>;
    var phi_9614_: vec3<f32>;
    var phi_9607_: vec2<f32>;
    var phi_9608_: vec3<f32>;
    var phi_9663_: vec3<f32>;
    var phi_9656_: vec2<f32>;
    var phi_9657_: vec3<f32>;
    var phi_9664_: vec3<f32>;
    var phi_9484_: vec2<f32>;
    var phi_9485_: vec3<f32>;
    var phi_9670_: vec3<f32>;
    var phi_9669_: vec3<f32>;
    var phi_9668_: vec3<f32>;
    var phi_9665_: f32;
    var phi_2998_: bool;
    var phi_10345_: vec3<f32>;
    var phi_9671_: i32;
    var phi_5463_: bool;
    var local_23: i32;
    var local_24: i32;
    var local_25: i32;
    var phi_5576_: bool;
    var phi_5583_: bool;
    var phi_5590_: bool;
    var local_26: i32;
    var local_27: i32;
    var local_28: i32;
    var phi_9676_: f32;
    var phi_9673_: i32;
    var phi_9682_: f32;
    var phi_9679_: i32;
    var local_29: f32;
    var phi_9683_: f32;
    var phi_9684_: f32;
    var local_30: i32;
    var local_31: i32;
    var local_32: i32;
    var phi_5863_: bool;
    var phi_5870_: bool;
    var phi_5877_: bool;
    var phi_9696_: f32;
    var phi_9693_: i32;
    var phi_9702_: f32;
    var phi_9699_: i32;
    var local_33: f32;
    var phi_9703_: f32;
    var phi_9704_: f32;
    var phi_9725_: f32;
    var phi_9722_: vec3<f32>;
    var phi_9724_: f32;
    var phi_9721_: vec3<f32>;
    var phi_9727_: vec3<f32>;
    var phi_9726_: f32;
    var phi_10392_: f32;
    var phi_10326_: vec3<f32>;
    var phi_9983_: vec4<f32>;
    var phi_10057_: vec4<f32>;
    var phi_10058_: vec4<f32>;
    var phi_10059_: vec4<f32>;
    var phi_10060_: f32;
    var phi_10085_: vec4<f32>;
    var phi_10097_: vec4<f32>;
    var phi_10098_: vec4<f32>;
    var phi_10099_: vec4<f32>;
    var phi_10152_: f32;
    var phi_10494_: f32;
    var phi_10643_: vec3<f32>;
    var phi_10642_: i32;
    var local_34: vec3<f32>;
    var phi_10644_: vec3<f32>;
    var phi_10654_: vec3<f32>;
    var phi_10651_: u32;
    var phi_6640_: bool;
    var phi_6647_: bool;
    var phi_6654_: bool;
    var phi_6661_: bool;
    var phi_10718_: f32;
    var phi_10715_: i32;
    var phi_10724_: f32;
    var phi_10721_: i32;
    var local_35: f32;
    var phi_10725_: f32;
    var phi_6731_: bool;
    var phi_10703_: i32;
    var phi_10702_: i32;
    var phi_10700_: f32;
    var phi_10707_: f32;
    var phi_10704_: i32;
    var phi_10713_: f32;
    var phi_10710_: i32;
    var local_36: f32;
    var phi_10714_: f32;
    var phi_10726_: f32;
    var phi_10780_: vec3<f32>;
    var phi_10653_: vec3<f32>;
    var phi_10182_: vec4<f32>;
    var phi_10196_: vec4<f32>;
    var phi_10197_: vec4<f32>;
    var phi_10198_: vec4<f32>;
    var phi_10335_: f32;
    var phi_10317_: f32;
    var phi_10377_: vec3<f32>;
    var phi_10376_: vec3<f32>;
    var phi_10381_: f32;
    var phi_10380_: f32;
    var phi_10508_: vec3<f32>;
    var phi_10412_: vec3<f32>;
    var phi_10411_: i32;
    var local_37: vec3<f32>;
    var phi_10415_: i32;
    var phi_10416_: i32;
    var phi_10422_: i32;
    var phi_10423_: i32;
    var phi_10466_: vec3<f32>;
    var phi_10454_: vec2<f32>;
    var phi_10430_: vec3<f32>;
    var phi_3511_: bool;
    var phi_10450_: f32;
    var phi_10449_: vec3<f32>;
    var phi_10448_: i32;
    var local_38: vec3<f32>;
    var local_39: f32;
    var phi_10451_: vec3<f32>;
    var phi_10475_: vec3<f32>;
    var phi_10608_: vec3<f32>;
    var phi_10511_: u32;
    var phi_8383_: bool;
    var phi_8390_: bool;
    var phi_8397_: bool;
    var phi_8404_: bool;
    var phi_10530_: f32;
    var phi_10527_: i32;
    var phi_10536_: f32;
    var phi_10533_: i32;
    var local_40: f32;
    var phi_10537_: f32;
    var phi_8474_: bool;
    var phi_10515_: i32;
    var phi_10514_: i32;
    var phi_10512_: f32;
    var phi_10519_: f32;
    var phi_10516_: i32;
    var phi_10525_: f32;
    var phi_10522_: i32;
    var local_41: f32;
    var phi_10526_: f32;
    var phi_10538_: f32;
    var phi_10606_: vec3<f32>;
    var phi_10655_: vec3<f32>;
    var phi_10652_: vec3<f32>;
    var phi_10694_: f32;
    var phi_10697_: f32;
    var phi_10698_: vec3<f32>;
    var phi_10699_: vec2<f32>;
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

    let _e239 = global_7.member_2;
    let _e241 = global_23;
    let _e245 = global_7.member_2[2u];
    let _e248 = global_7.member_3;
    let _e253 = global_7.member_3[2u];
    let _e255 = vec2<f32>((dot(_e239.xy, _e241) + _e245), (dot(_e248.xy, _e241) + _e253));
    let _e258 = global_7.member_7[0u];
    let _e259 = (_e258 > 0f);
    if _e259 {
        let _e262 = global_7.member_7[1u];
        let _e263 = global_11;
        let _e264 = global_12;
        let _e265 = global_13;
        let _e268 = global_8;
        let _e271 = normalize((transpose(mat3x3<f32>(_e263, _e264, _e265)) * normalize(_e268)));
        let _e274 = max((abs(_e271) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e275 = (_e274 * _e274);
        let _e283 = (_e275 / vec3(max(((_e275.x + _e275.y) + _e275.z), 0.00000001f)));
        let _e284 = global_10;
        let _e285 = (_e284 * _e258);
        let _e286 = dpdx(_e284);
        let _e287 = (_e286 * _e258);
        let _e288 = dpdy(_e284);
        let _e289 = (_e288 * _e258);
        let _e291 = global_7.member_7;
        let _e292 = _e291.zw;
        let _e295 = ((_e262 > 0.5f) && (_e262 < 1.5f));
        if _e295 {
            phi_9463_ = _e285.yz;
        } else {
            phi_9463_ = vec2<f32>(_e285.z, -(_e285.y));
        }
        let _e302 = phi_9463_;
        let _e303 = (_e302 + _e292);
        let _e304 = (_e262 > 1.5f);
        if _e304 {
            phi_9464_ = _e285.zx;
        } else {
            phi_9464_ = _e285.xz;
        }
        let _e308 = phi_9464_;
        let _e309 = (_e308 + _e292);
        if _e295 {
            phi_9465_ = _e285.yx;
        } else {
            phi_9465_ = vec2<f32>(_e285.x, -(_e285.y));
        }
        let _e316 = phi_9465_;
        let _e317 = (_e316 + _e292);
        if _e295 {
            phi_9466_ = _e287.yz;
        } else {
            phi_9466_ = vec2<f32>(_e287.z, -(_e287.y));
        }
        let _e324 = phi_9466_;
        if _e295 {
            phi_9467_ = _e289.yz;
        } else {
            phi_9467_ = vec2<f32>(_e289.z, -(_e289.y));
        }
        let _e331 = phi_9467_;
        let _e336 = vec4<f32>(_e324.x, _e324.y, _e331.x, _e331.y);
        if _e304 {
            phi_9468_ = _e287.zx;
        } else {
            phi_9468_ = _e287.xz;
        }
        let _e340 = phi_9468_;
        if _e304 {
            phi_9469_ = _e289.zx;
        } else {
            phi_9469_ = _e289.xz;
        }
        let _e344 = phi_9469_;
        let _e349 = vec4<f32>(_e340.x, _e340.y, _e344.x, _e344.y);
        if _e295 {
            phi_9470_ = _e287.yx;
        } else {
            phi_9470_ = vec2<f32>(_e287.x, -(_e287.y));
        }
        let _e356 = phi_9470_;
        if _e295 {
            phi_9471_ = _e289.yx;
        } else {
            phi_9471_ = vec2<f32>(_e289.x, -(_e289.y));
        }
        let _e363 = phi_9471_;
        let _e368 = vec4<f32>(_e356.x, _e356.y, _e363.x, _e363.y);
        phi_9472_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e283.x > 0f) {
            let _e373 = textureSampleGrad(global_24, global_4, _e303, _e336.xy, _e336.zw);
            phi_9472_ = (_e373 * _e283.x);
        }
        let _e376 = phi_9472_;
        phi_9473_ = _e376;
        if (_e283.y > 0f) {
            let _e381 = textureSampleGrad(global_24, global_4, _e309, _e349.xy, _e349.zw);
            phi_9473_ = (_e376 + (_e381 * _e283.y));
        }
        let _e385 = phi_9473_;
        phi_9474_ = _e385;
        if (_e283.z > 0f) {
            let _e390 = textureSampleGrad(global_24, global_4, _e317, _e368.xy, _e368.zw);
            phi_9474_ = (_e385 + (_e390 * _e283.z));
        }
        let _e394 = phi_9474_;
        phi_9645_ = _e368;
        phi_9623_ = _e317;
        phi_9596_ = _e349;
        phi_9576_ = _e309;
        phi_9551_ = _e336;
        phi_9532_ = _e303;
        phi_9513_ = _e283;
        phi_9493_ = _e271;
        phi_9475_ = _e394;
    } else {
        let _e395 = textureSample(global_24, global_4, _e255);
        phi_9645_ = vec4<f32>();
        phi_9623_ = vec2<f32>();
        phi_9596_ = vec4<f32>();
        phi_9576_ = vec2<f32>();
        phi_9551_ = vec4<f32>();
        phi_9532_ = vec2<f32>();
        phi_9513_ = vec3<f32>();
        phi_9493_ = vec3<f32>();
        phi_9475_ = _e395;
    }
    let _e397 = phi_9645_;
    let _e399 = phi_9623_;
    let _e401 = phi_9596_;
    let _e403 = phi_9576_;
    let _e405 = phi_9551_;
    let _e407 = phi_9532_;
    let _e409 = phi_9513_;
    let _e411 = phi_9493_;
    let _e413 = phi_9475_;
    let _e414 = global_25;
    let _e415 = _e414.xyz;
    let _e417 = global_7.member;
    let _e420 = _e413.xyz;
    let _e421 = ((_e415 * _e417.xyz) * _e420);
    let _e423 = global_25[3u];
    let _e426 = global_7.member[3u];
    let _e432 = global_7.member_1[0u];
    phi_9478_ = _e421;
    if (_e432 > 0.5f) {
        let _e434 = global_16;
        let _e437 = floor((_e434.xz * vec2<f32>(0.5f, 0.5f)));
        let _e441 = abs((_e437.x + _e437.y));
        phi_9478_ = (_e421 * select(0.75f, 1f, ((_e441 - (floor((_e441 / 2f)) * 2f)) < 0.5f)));
    }
    let _e450 = phi_9478_;
    let _e453 = global_7.member_3[3u];
    phi_10274_ = vec2<f32>(0f, 0f);
    phi_10215_ = 0f;
    phi_9760_ = _e450;
    if (_e453 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e458 = global_7.member_2[3u];
                let _e460 = vec4<f32>(_e458, _e453, 0f, 0f).xyy;
                let _e462 = floor((_e460 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e464 = (_e460 - (_e462 * 65536f));
                let _e466 = floor((_e464 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e468 = (_e464 - (_e466 * 256f));
                let _e480 = (_e462.y - 128f);
                let _e487 = (floor((_e480 * 0.03125f)) * 0.33333334f);
                let _e491 = global_8;
                let _e492 = normalize(_e491);
                let _e493 = global_9;
                let _e494 = _e493.xyz;
                let _e495 = dot(_e492, _e494);
                let _e501 = ((_e495 / max(length((_e494 - (_e492 * _e495))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e468.x, _e466.x, _e462.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_42 = (vec2<f32>(_e468.y, _e466.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e501) < -2f) {
                    phi_9476_ = 0f;
                    break;
                }
                let _e504 = global_10;
                let _e505 = (_e504 * (4f * exp2(((_e480 - (floor((_e480 / 32f)) * 32f)) * 0.33333334f))));
                let _e506 = floor(_e505);
                let _e507 = (_e505 - _e506);
                let _e511 = ((_e507 * _e507) * (vec3<f32>(3f, 3f, 3f) - (_e507 * 2f)));
                let _e513 = bitcast<vec3<u32>>(vec3<i32>(_e506));
                let _e522 = ((((_e513.x * 1597334677u) ^ (_e513.y * 3812015801u)) ^ (_e513.z * 2798796415u)) * 1597334677u);
                let _e531 = bitcast<vec3<u32>>(vec3<i32>((_e506 + vec3<f32>(1f, 0f, 0f))));
                let _e540 = ((((_e531.x * 1597334677u) ^ (_e531.y * 3812015801u)) ^ (_e531.z * 2798796415u)) * 1597334677u);
                let _e551 = bitcast<vec3<u32>>(vec3<i32>((_e506 + vec3<f32>(0f, 1f, 0f))));
                let _e560 = ((((_e551.x * 1597334677u) ^ (_e551.y * 3812015801u)) ^ (_e551.z * 2798796415u)) * 1597334677u);
                let _e569 = bitcast<vec3<u32>>(vec3<i32>((_e506 + vec3<f32>(1f, 1f, 0f))));
                let _e578 = ((((_e569.x * 1597334677u) ^ (_e569.y * 3812015801u)) ^ (_e569.z * 2798796415u)) * 1597334677u);
                let _e590 = bitcast<vec3<u32>>(vec3<i32>((_e506 + vec3<f32>(0f, 0f, 1f))));
                let _e599 = ((((_e590.x * 1597334677u) ^ (_e590.y * 3812015801u)) ^ (_e590.z * 2798796415u)) * 1597334677u);
                let _e608 = bitcast<vec3<u32>>(vec3<i32>((_e506 + vec3<f32>(1f, 0f, 1f))));
                let _e617 = ((((_e608.x * 1597334677u) ^ (_e608.y * 3812015801u)) ^ (_e608.z * 2798796415u)) * 1597334677u);
                let _e627 = bitcast<vec3<u32>>(vec3<i32>((_e506 + vec3<f32>(0f, 1f, 1f))));
                let _e636 = ((((_e627.x * 1597334677u) ^ (_e627.y * 3812015801u)) ^ (_e627.z * 2798796415u)) * 1597334677u);
                let _e645 = bitcast<vec3<u32>>(vec3<i32>((_e506 + vec3<f32>(1f, 1f, 1f))));
                let _e654 = ((((_e645.x * 1597334677u) ^ (_e645.y * 3812015801u)) ^ (_e645.z * 2798796415u)) * 1597334677u);
                let _e667 = ((_e505 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e668 = floor(_e667);
                let _e669 = (_e667 - _e668);
                let _e673 = ((_e669 * _e669) * (vec3<f32>(3f, 3f, 3f) - (_e669 * 2f)));
                let _e675 = bitcast<vec3<u32>>(vec3<i32>(_e668));
                let _e684 = ((((_e675.x * 1597334677u) ^ (_e675.y * 3812015801u)) ^ (_e675.z * 2798796415u)) * 1597334677u);
                let _e693 = bitcast<vec3<u32>>(vec3<i32>((_e668 + vec3<f32>(1f, 0f, 0f))));
                let _e702 = ((((_e693.x * 1597334677u) ^ (_e693.y * 3812015801u)) ^ (_e693.z * 2798796415u)) * 1597334677u);
                let _e713 = bitcast<vec3<u32>>(vec3<i32>((_e668 + vec3<f32>(0f, 1f, 0f))));
                let _e722 = ((((_e713.x * 1597334677u) ^ (_e713.y * 3812015801u)) ^ (_e713.z * 2798796415u)) * 1597334677u);
                let _e731 = bitcast<vec3<u32>>(vec3<i32>((_e668 + vec3<f32>(1f, 1f, 0f))));
                let _e740 = ((((_e731.x * 1597334677u) ^ (_e731.y * 3812015801u)) ^ (_e731.z * 2798796415u)) * 1597334677u);
                let _e752 = bitcast<vec3<u32>>(vec3<i32>((_e668 + vec3<f32>(0f, 0f, 1f))));
                let _e761 = ((((_e752.x * 1597334677u) ^ (_e752.y * 3812015801u)) ^ (_e752.z * 2798796415u)) * 1597334677u);
                let _e770 = bitcast<vec3<u32>>(vec3<i32>((_e668 + vec3<f32>(1f, 0f, 1f))));
                let _e779 = ((((_e770.x * 1597334677u) ^ (_e770.y * 3812015801u)) ^ (_e770.z * 2798796415u)) * 1597334677u);
                let _e789 = bitcast<vec3<u32>>(vec3<i32>((_e668 + vec3<f32>(0f, 1f, 1f))));
                let _e798 = ((((_e789.x * 1597334677u) ^ (_e789.y * 3812015801u)) ^ (_e789.z * 2798796415u)) * 1597334677u);
                let _e807 = bitcast<vec3<u32>>(vec3<i32>((_e668 + vec3<f32>(1f, 1f, 1f))));
                let _e816 = ((((_e807.x * 1597334677u) ^ (_e807.y * 3812015801u)) ^ (_e807.z * 2798796415u)) * 1597334677u);
                let _e829 = mix(0.45f, 0.05f, _e487);
                phi_9476_ = smoothstep(-(_e829), _e829, ((_e501 + -24.45f) + ((((mix(mix(mix((f32(((_e522 ^ (_e522 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e540 ^ (_e540 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e511.x), mix((f32(((_e560 ^ (_e560 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e578 ^ (_e578 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e511.x), _e511.y), mix(mix((f32(((_e599 ^ (_e599 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e617 ^ (_e617 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e511.x), mix((f32(((_e636 ^ (_e636 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e654 ^ (_e654 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e511.x), _e511.y), _e511.z) * 0.65f) + (mix(mix(mix((f32(((_e684 ^ (_e684 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e702 ^ (_e702 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e673.x), mix((f32(((_e722 ^ (_e722 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e740 ^ (_e740 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e673.x), _e673.y), mix(mix((f32(((_e761 ^ (_e761 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e779 ^ (_e779 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e673.x), mix((f32(((_e798 ^ (_e798 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e816 ^ (_e816 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e673.x), _e673.y), _e673.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e487))));
                break;
            }
        }
        let _e838 = phi_9476_;
        let _e840 = local_22;
        let _e3579 = local_42;
        phi_10274_ = _e3579;
        phi_10215_ = _e838;
        phi_9760_ = mix(_e450, ((_e415 * _e840) * mix(vec3<f32>(1f, 1f, 1f), (_e420 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e838));
    }
    let _e848 = phi_10274_;
    let _e850 = phi_10215_;
    let _e852 = phi_9760_;
    let _e853 = global_8;
    let _e854 = normalize(_e853);
    let _e857 = global_7.member_6[3u];
    let _e858 = (_e857 < -0.5f);
    phi_10113_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_9490_ = _e411;
    phi_9482_ = _e854;
    if _e858 {
        let _e859 = textureSample(global_22, global_4, _e241);
        let _e860 = global_9;
        let _e861 = _e860.xyz;
        let _e864 = (_e861 - (_e854 * dot(_e854, _e861)));
        phi_9481_ = _e854;
        if (dot(_e864, _e864) > 0.000000000001f) {
            let _e867 = normalize(_e864);
            let _e870 = global_9[3u];
            phi_9481_ = normalize((((_e867 * ((_e859.x * 2f) - 1f)) + ((cross(_e854, _e867) * select(1f, -1f, (_e870 < 0f))) * ((_e859.y * 2f) - 1f))) + (_e854 * ((_e859.z * 2f) - 1f))));
        }
        let _e890 = phi_9481_;
        phi_9508_ = _e411;
        if _e259 {
            let _e891 = global_11;
            let _e892 = global_12;
            let _e893 = global_13;
            phi_9508_ = normalize((transpose(mat3x3<f32>(_e891, _e892, _e893)) * _e890));
        }
        let _e899 = phi_9508_;
        phi_10113_ = _e859;
        phi_9490_ = _e899;
        phi_9482_ = _e890;
    }
    let _e901 = phi_10113_;
    let _e903 = phi_9490_;
    let _e905 = phi_9482_;
    let _e908 = global_7.member_6[1u];
    let _e909 = (_e908 > 0.5f);
    if (_e909 && _e259) {
        let _e913 = global_7.member_7[1u];
        let _e916 = ((_e913 > 0.5f) && (_e913 < 1.5f));
        let _e918 = sign((_e903 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_9614_ = vec3<f32>(0f, 0f, 0f);
        if (_e409.x > 0f) {
            let _e921 = vec3(_e916);
            let _e922 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e921);
            let _e923 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e921);
            let _e925 = vec3<f32>(_e918.x, 0f, 0f);
            let _e928 = textureSampleGrad(global_14, global_4, _e407, _e405.xy, _e405.zw);
            let _e931 = global_7.member_6[2u];
            if (_e931 > 0.5f) {
                if (_e931 > 1.5f) {
                    phi_9563_ = _e928.xw;
                } else {
                    phi_9563_ = _e928.xy;
                }
                let _e937 = phi_9563_;
                let _e939 = ((_e937 * 2f) - vec2<f32>(1f, 1f));
                phi_9564_ = vec3<f32>(_e939.x, _e939.y, sqrt(clamp((1f - dot(_e939, _e939)), 0f, 1f)));
            } else {
                phi_9564_ = ((_e928.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e951 = phi_9564_;
            let _e954 = global_7.member_4[2u];
            let _e956 = (_e951.xy * _e954);
            let _e961 = vec3<f32>(_e956.x, _e951.y, _e951.z);
            let _e971 = (vec3<f32>(dot(_e903, _e922), dot(_e903, _e923), dot(_e903, _e925)) + vec3<f32>(0f, 0f, 1f));
            let _e972 = (vec3<f32>(_e961.x, _e956.y, _e961.z) * vec3<f32>(-1f, -1f, 1f));
            let _e978 = (((_e971 * dot(_e971, _e972)) / vec3(_e971.z)) - _e972);
            phi_9614_ = ((((_e922 * _e978.x) + (_e923 * _e978.y)) + (_e925 * _e978.z)) * _e409.x);
        }
        let _e989 = phi_9614_;
        phi_9663_ = _e989;
        if (_e409.y > 0f) {
            let _e993 = vec3((_e913 > 1.5f));
            let _e994 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e993);
            let _e995 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e993);
            let _e997 = vec3<f32>(0f, _e918.y, 0f);
            let _e1000 = textureSampleGrad(global_14, global_4, _e403, _e401.xy, _e401.zw);
            let _e1003 = global_7.member_6[2u];
            if (_e1003 > 0.5f) {
                if (_e1003 > 1.5f) {
                    phi_9607_ = _e1000.xw;
                } else {
                    phi_9607_ = _e1000.xy;
                }
                let _e1009 = phi_9607_;
                let _e1011 = ((_e1009 * 2f) - vec2<f32>(1f, 1f));
                phi_9608_ = vec3<f32>(_e1011.x, _e1011.y, sqrt(clamp((1f - dot(_e1011, _e1011)), 0f, 1f)));
            } else {
                phi_9608_ = ((_e1000.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1023 = phi_9608_;
            let _e1026 = global_7.member_4[2u];
            let _e1028 = (_e1023.xy * _e1026);
            let _e1033 = vec3<f32>(_e1028.x, _e1023.y, _e1023.z);
            let _e1043 = (vec3<f32>(dot(_e903, _e994), dot(_e903, _e995), dot(_e903, _e997)) + vec3<f32>(0f, 0f, 1f));
            let _e1044 = (vec3<f32>(_e1033.x, _e1028.y, _e1033.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1050 = (((_e1043 * dot(_e1043, _e1044)) / vec3(_e1043.z)) - _e1044);
            phi_9663_ = (_e989 + ((((_e994 * _e1050.x) + (_e995 * _e1050.y)) + (_e997 * _e1050.z)) * _e409.y));
        }
        let _e1062 = phi_9663_;
        phi_9664_ = _e1062;
        if (_e409.z > 0f) {
            let _e1065 = vec3(_e916);
            let _e1066 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1065);
            let _e1067 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1065);
            let _e1069 = vec3<f32>(0f, 0f, _e918.z);
            let _e1072 = textureSampleGrad(global_14, global_4, _e399, _e397.xy, _e397.zw);
            let _e1075 = global_7.member_6[2u];
            if (_e1075 > 0.5f) {
                if (_e1075 > 1.5f) {
                    phi_9656_ = _e1072.xw;
                } else {
                    phi_9656_ = _e1072.xy;
                }
                let _e1081 = phi_9656_;
                let _e1083 = ((_e1081 * 2f) - vec2<f32>(1f, 1f));
                phi_9657_ = vec3<f32>(_e1083.x, _e1083.y, sqrt(clamp((1f - dot(_e1083, _e1083)), 0f, 1f)));
            } else {
                phi_9657_ = ((_e1072.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1095 = phi_9657_;
            let _e1098 = global_7.member_4[2u];
            let _e1100 = (_e1095.xy * _e1098);
            let _e1105 = vec3<f32>(_e1100.x, _e1095.y, _e1095.z);
            let _e1115 = (vec3<f32>(dot(_e903, _e1066), dot(_e903, _e1067), dot(_e903, _e1069)) + vec3<f32>(0f, 0f, 1f));
            let _e1116 = (vec3<f32>(_e1105.x, _e1100.y, _e1105.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1122 = (((_e1115 * dot(_e1115, _e1116)) / vec3(_e1115.z)) - _e1116);
            phi_9664_ = (_e1062 + ((((_e1066 * _e1122.x) + (_e1067 * _e1122.y)) + (_e1069 * _e1122.z)) * _e409.z));
        }
        let _e1134 = phi_9664_;
        let _e1135 = global_11;
        let _e1136 = global_12;
        let _e1137 = global_13;
        let _e1140 = cross(_e1135, _e1136);
        phi_9668_ = normalize(((mat3x3<f32>(cross(_e1136, _e1137), cross(_e1137, _e1135), _e1140) * _e1134) * select(1f, -1f, (dot(_e1140, _e1137) < 0f))));
    } else {
        phi_9669_ = _e905;
        if _e909 {
            let _e1148 = global_9;
            let _e1149 = _e1148.xyz;
            let _e1152 = (_e1149 - (_e905 * dot(_e905, _e1149)));
            phi_9670_ = _e905;
            if (dot(_e1152, _e1152) > 0.000000000001f) {
                let _e1155 = normalize(_e1152);
                let _e1158 = global_9[3u];
                let _e1162 = textureSample(global_14, global_4, _e255);
                let _e1165 = global_7.member_6[2u];
                if (_e1165 > 0.5f) {
                    if (_e1165 > 1.5f) {
                        phi_9484_ = _e1162.xw;
                    } else {
                        phi_9484_ = _e1162.xy;
                    }
                    let _e1171 = phi_9484_;
                    let _e1173 = ((_e1171 * 2f) - vec2<f32>(1f, 1f));
                    phi_9485_ = vec3<f32>(_e1173.x, _e1173.y, sqrt(clamp((1f - dot(_e1173, _e1173)), 0f, 1f)));
                } else {
                    phi_9485_ = ((_e1162.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1185 = phi_9485_;
                let _e1188 = global_7.member_4[2u];
                let _e1190 = (_e1185.xy * _e1188);
                phi_9670_ = normalize((((_e1155 * _e1190.x) + ((cross(_e905, _e1155) * select(1f, -1f, (_e1158 < 0f))) * _e1190.y)) + (_e905 * _e1185.z)));
            }
            let _e1201 = phi_9670_;
            phi_9669_ = _e1201;
        }
        let _e1203 = phi_9669_;
        phi_9668_ = _e1203;
    }
    let _e1205 = phi_9668_;
    let _e1208 = global_7.member_5[3u];
    let _e1209 = (_e1208 > 0.5f);
    if _e1209 {
        let _e1212 = global_7.member_1[2u];
        phi_9665_ = clamp(_e1212, 0f, 1f);
    } else {
        phi_9665_ = 0f;
    }
    let _e1215 = phi_9665_;
    phi_2998_ = _e1209;
    if _e1209 {
        let _e1216 = global_26;
        phi_2998_ = !(_e1216);
    }
    let _e1219 = phi_2998_;
    phi_10345_ = _e1205;
    if (_e1219 && (_e1215 <= 0f)) {
        phi_10345_ = -(_e1205);
    }
    let _e1224 = phi_10345_;
    let _e1226 = global.member_4;
    let _e1228 = normalize(_e1226.xyz);
    let _e1230 = global.member_6;
    let _e1231 = _e1230.xyz;
    let _e1232 = global_16;
    let _e1233 = (_e1231 - _e1232);
    let _e1234 = normalize(_e1233);
    let _e1236 = normalize((_e1228 + _e1234));
    let _e1237 = global_26;
    let _e1239 = (_e854 * select(-1f, 1f, _e1237));
    let _e1241 = global_27[0u];
    let _e1242 = (_e1241 > 0.5f);
    let _e1245 = global.member_5[3u];
    phi_10392_ = 1f;
    phi_10326_ = _e852;
    if ((_e1245 > 0.5f) && _e1242) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1251 = global.member_21[0u];
                let _e1252 = i32(_e1251);
                let _e1254 = global.member_20;
                let _e1259 = global.member_20[3u];
                let _e1260 = (dot(_e1254.xyz, _e1232) + _e1259);
                phi_9671_ = 0i;
                loop {
                    let _e1262 = phi_9671_;
                    local_23 = _e1262;
                    local_24 = _e1262;
                    local_25 = _e1262;
                    local_26 = _e1262;
                    local_27 = _e1262;
                    local_28 = _e1262;
                    local_30 = _e1262;
                    local_31 = _e1262;
                    local_32 = _e1262;
                    let _e1264 = (_e1262 < (_e1252 - 1i));
                    phi_5463_ = _e1264;
                    if _e1264 {
                        let _e1267 = global.member_16[_e1262];
                        phi_5463_ = (_e1260 > _e1267);
                    }
                    let _e1270 = phi_5463_;
                    if _e1270 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_9671_ = (_e1262 + 1i);
                    }
                }
                let _e1274 = local_23;
                let _e1276 = global.member_16[_e1274];
                if (_e1260 > _e1276) {
                    phi_9727_ = vec3<f32>(1f, 1f, 1f);
                    phi_9726_ = 1f;
                    break;
                }
                let _e1280 = local_24;
                let _e1282 = global.member_18[_e1280];
                let _e1284 = (_e1232 + (_e1239 * _e1282));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1288 = local_25;
                        let _e1290 = global.member_14[_e1288];
                        let _e1295 = (_e1290 * vec4<f32>(_e1284.x, _e1284.y, _e1284.z, 1f));
                        let _e1297 = (_e1295.x < 0f);
                        phi_5576_ = _e1297;
                        if !(_e1297) {
                            phi_5576_ = (_e1295.x > 1f);
                        }
                        let _e1301 = phi_5576_;
                        phi_5583_ = _e1301;
                        if !(_e1301) {
                            phi_5583_ = (_e1295.y < 0f);
                        }
                        let _e1306 = phi_5583_;
                        phi_5590_ = _e1306;
                        if !(_e1306) {
                            phi_5590_ = (_e1295.y > 1f);
                        }
                        let _e1311 = phi_5590_;
                        if _e1311 {
                            phi_9684_ = 1f;
                            break;
                        }
                        let _e1313 = local_26;
                        let _e1317 = local_27;
                        let _e1323 = global.member_23;
                        let _e1324 = _e1323.xy;
                        let _e1325 = (vec2<f32>(f32((_e1313 & 1i)), f32((_e1317 >> bitcast<u32>(1i)))) * _e1324);
                        let _e1330 = local_28;
                        let _e1332 = global.member_19[_e1330];
                        let _e1333 = (min(_e1295.z, 1f) - _e1332);
                        let _e1336 = global.member_22;
                        let _e1337 = _e1336.xy;
                        let _e1338 = (_e1337 * 0.5f);
                        let _e1340 = (_e1325 + (_e1295.xy * _e1324));
                        let _e1341 = (_e1325 + _e1338);
                        let _e1343 = ((_e1325 + _e1324) - _e1338);
                        let _e1348 = vec4<f32>(_e1341.x, _e1341.y, _e1343.x, _e1343.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1352 = global.member_22[2u];
                                let _e1353 = i32(_e1352);
                                if (_e1353 <= 0i) {
                                    let _e1357 = clamp(_e1340, _e1348.xy, _e1348.zw);
                                    let _e1362 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1357.x, _e1357.y, _e1333).xy, _e1333);
                                    phi_9683_ = _e1362;
                                    break;
                                }
                                let _e1364 = ((_e1340 / _e1337) + vec2<f32>(0.5f, 0.5f));
                                let _e1365 = floor(_e1364);
                                let _e1366 = (_e1364 - _e1365);
                                let _e1368 = (_e1353 == 1i);
                                if _e1368 {
                                    let _e1369 = (_e1366 * 2f);
                                    local_18[0i] = (vec2<f32>(3f, 3f) - _e1369);
                                    local_18[1i] = (vec2<f32>(1f, 1f) + _e1369);
                                    let _e1375 = local_18[0i];
                                    local_19[0i] = (((vec2<f32>(2f, 2f) - _e1366) / _e1375) - vec2<f32>(1f, 1f));
                                    let _e1379 = local_18[1i];
                                    local_19[1i] = ((_e1366 / _e1379) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1383 = (_e1366 * 3f);
                                    local_18[0i] = (vec2<f32>(4f, 4f) - _e1383);
                                    local_18[1i] = vec2<f32>(7f, 7f);
                                    local_18[2i] = (vec2<f32>(1f, 1f) + _e1383);
                                    let _e1391 = local_18[0i];
                                    local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1366 * 2f)) / _e1391) - vec2<f32>(2f, 2f));
                                    let _e1396 = local_18[1i];
                                    local_19[1i] = ((vec2<f32>(3f, 3f) + _e1366) / _e1396);
                                    let _e1399 = local_18[2i];
                                    local_19[2i] = ((_e1366 / _e1399) + vec2<f32>(2f, 2f));
                                }
                                let _e1404 = select(3i, 2i, _e1368);
                                phi_9676_ = 0f;
                                phi_9673_ = 0i;
                                loop {
                                    let _e1406 = phi_9676_;
                                    let _e1408 = phi_9673_;
                                    local_29 = _e1406;
                                    if (_e1408 < _e1404) {
                                        phi_9682_ = _e1406;
                                        phi_9679_ = 0i;
                                        loop {
                                            let _e1411 = phi_9682_;
                                            let _e1413 = phi_9679_;
                                            local_43 = _e1411;
                                            if (_e1413 < _e1404) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1417 = local_19[_e1413][0u];
                                                let _e1420 = local_19[_e1408][1u];
                                                let _e1426 = clamp((_e1337 * ((_e1365 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1417, _e1420))), _e1348.xy, _e1348.zw);
                                                let _e1429 = local_18[_e1413][0u];
                                                let _e1432 = local_18[_e1408][1u];
                                                let _e1438 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1426.x, _e1426.y, _e1333).xy, _e1333);
                                                phi_9682_ = (_e1411 + ((_e1429 * _e1432) * _e1438));
                                                phi_9679_ = (_e1413 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e3617 = local_43;
                                        phi_9676_ = _e3617;
                                        phi_9673_ = (_e1408 + 1i);
                                    }
                                }
                                let _e1444 = local_29;
                                phi_9683_ = (_e1444 * select(0.0069444445f, 0.0625f, _e1368));
                                break;
                            }
                        }
                        let _e1447 = phi_9683_;
                        phi_9684_ = _e1447;
                        break;
                    }
                }
                let _e1449 = phi_9684_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1451 = local_30;
                let _e1453 = local_20[_e1451];
                let _e1456 = local_31;
                let _e1458 = global.member_17[_e1456];
                phi_9724_ = _e1449;
                phi_9721_ = _e1453;
                if (_e1260 > _e1458) {
                    let _e1462 = ((_e1260 - _e1458) / (_e1276 - _e1458));
                    let _e1464 = local_32;
                    let _e1465 = (_e1464 + 1i);
                    if (_e1465 < _e1252) {
                        let _e1469 = global.member_18[_e1465];
                        let _e1471 = (_e1232 + (_e1239 * _e1469));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1475 = global.member_14[_e1465];
                                let _e1480 = (_e1475 * vec4<f32>(_e1471.x, _e1471.y, _e1471.z, 1f));
                                let _e1482 = (_e1480.x < 0f);
                                phi_5863_ = _e1482;
                                if !(_e1482) {
                                    phi_5863_ = (_e1480.x > 1f);
                                }
                                let _e1486 = phi_5863_;
                                phi_5870_ = _e1486;
                                if !(_e1486) {
                                    phi_5870_ = (_e1480.y < 0f);
                                }
                                let _e1491 = phi_5870_;
                                phi_5877_ = _e1491;
                                if !(_e1491) {
                                    phi_5877_ = (_e1480.y > 1f);
                                }
                                let _e1496 = phi_5877_;
                                if _e1496 {
                                    phi_9704_ = 1f;
                                    break;
                                }
                                let _e1504 = global.member_23;
                                let _e1505 = _e1504.xy;
                                let _e1506 = (vec2<f32>(f32((_e1465 & 1i)), f32((_e1465 >> bitcast<u32>(1i)))) * _e1505);
                                let _e1511 = global.member_19[_e1465];
                                let _e1512 = (min(_e1480.z, 1f) - _e1511);
                                let _e1515 = global.member_22;
                                let _e1516 = _e1515.xy;
                                let _e1517 = (_e1516 * 0.5f);
                                let _e1519 = (_e1506 + (_e1480.xy * _e1505));
                                let _e1520 = (_e1506 + _e1517);
                                let _e1522 = ((_e1506 + _e1505) - _e1517);
                                let _e1527 = vec4<f32>(_e1520.x, _e1520.y, _e1522.x, _e1522.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1531 = global.member_22[2u];
                                        let _e1532 = i32(_e1531);
                                        if (_e1532 <= 0i) {
                                            let _e1536 = clamp(_e1519, _e1527.xy, _e1527.zw);
                                            let _e1541 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1536.x, _e1536.y, _e1512).xy, _e1512);
                                            phi_9703_ = _e1541;
                                            break;
                                        }
                                        let _e1543 = ((_e1519 / _e1516) + vec2<f32>(0.5f, 0.5f));
                                        let _e1544 = floor(_e1543);
                                        let _e1545 = (_e1543 - _e1544);
                                        let _e1547 = (_e1532 == 1i);
                                        if _e1547 {
                                            let _e1548 = (_e1545 * 2f);
                                            local_16[0i] = (vec2<f32>(3f, 3f) - _e1548);
                                            local_16[1i] = (vec2<f32>(1f, 1f) + _e1548);
                                            let _e1554 = local_16[0i];
                                            local_17[0i] = (((vec2<f32>(2f, 2f) - _e1545) / _e1554) - vec2<f32>(1f, 1f));
                                            let _e1558 = local_16[1i];
                                            local_17[1i] = ((_e1545 / _e1558) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1562 = (_e1545 * 3f);
                                            local_16[0i] = (vec2<f32>(4f, 4f) - _e1562);
                                            local_16[1i] = vec2<f32>(7f, 7f);
                                            local_16[2i] = (vec2<f32>(1f, 1f) + _e1562);
                                            let _e1570 = local_16[0i];
                                            local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1545 * 2f)) / _e1570) - vec2<f32>(2f, 2f));
                                            let _e1575 = local_16[1i];
                                            local_17[1i] = ((vec2<f32>(3f, 3f) + _e1545) / _e1575);
                                            let _e1578 = local_16[2i];
                                            local_17[2i] = ((_e1545 / _e1578) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1583 = select(3i, 2i, _e1547);
                                        phi_9696_ = 0f;
                                        phi_9693_ = 0i;
                                        loop {
                                            let _e1585 = phi_9696_;
                                            let _e1587 = phi_9693_;
                                            local_33 = _e1585;
                                            if (_e1587 < _e1583) {
                                                phi_9702_ = _e1585;
                                                phi_9699_ = 0i;
                                                loop {
                                                    let _e1590 = phi_9702_;
                                                    let _e1592 = phi_9699_;
                                                    local_44 = _e1590;
                                                    if (_e1592 < _e1583) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1596 = local_17[_e1592][0u];
                                                        let _e1599 = local_17[_e1587][1u];
                                                        let _e1605 = clamp((_e1516 * ((_e1544 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1596, _e1599))), _e1527.xy, _e1527.zw);
                                                        let _e1608 = local_16[_e1592][0u];
                                                        let _e1611 = local_16[_e1587][1u];
                                                        let _e1617 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1605.x, _e1605.y, _e1512).xy, _e1512);
                                                        phi_9702_ = (_e1590 + ((_e1608 * _e1611) * _e1617));
                                                        phi_9699_ = (_e1592 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3632 = local_44;
                                                phi_9696_ = _e3632;
                                                phi_9693_ = (_e1587 + 1i);
                                            }
                                        }
                                        let _e1623 = local_33;
                                        phi_9703_ = (_e1623 * select(0.0069444445f, 0.0625f, _e1547));
                                        break;
                                    }
                                }
                                let _e1626 = phi_9703_;
                                phi_9704_ = _e1626;
                                break;
                            }
                        }
                        let _e1628 = phi_9704_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1631 = local_21[_e1465];
                        phi_9725_ = mix(_e1449, _e1628, _e1462);
                        phi_9722_ = mix(_e1453, _e1631, vec3(_e1462));
                    } else {
                        phi_9725_ = mix(_e1449, 1f, _e1462);
                        phi_9722_ = _e1453;
                    }
                    let _e1636 = phi_9725_;
                    let _e1638 = phi_9722_;
                    phi_9724_ = _e1636;
                    phi_9721_ = _e1638;
                }
                let _e1640 = phi_9724_;
                let _e1642 = phi_9721_;
                let _e1645 = global.member_22[3u];
                phi_9727_ = select(vec3<f32>(1f, 1f, 1f), _e1642, vec3((_e1645 > 0.5f)));
                phi_9726_ = _e1640;
                break;
            }
        }
        let _e1650 = phi_9727_;
        let _e1652 = phi_9726_;
        phi_10392_ = _e1652;
        phi_10326_ = (_e852 * _e1650);
    }
    let _e1655 = phi_10392_;
    let _e1657 = phi_10326_;
    let _e1659 = global.member_5;
    let _e1663 = global.member_4[3u];
    let _e1664 = (_e1659.xyz * _e1663);
    let _e1665 = (_e857 > 0.5f);
    if _e1665 {
        phi_10060_ = 1f;
    } else {
        let _e1668 = global_7.member_4[3u];
        if _e259 {
            phi_9983_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e409.x > 0f) {
                let _e1673 = textureSampleGrad(global_22, global_4, _e407, _e405.xy, _e405.zw);
                phi_9983_ = (_e1673 * _e409.x);
            }
            let _e1676 = phi_9983_;
            phi_10057_ = _e1676;
            if (_e409.y > 0f) {
                let _e1681 = textureSampleGrad(global_22, global_4, _e403, _e401.xy, _e401.zw);
                phi_10057_ = (_e1676 + (_e1681 * _e409.y));
            }
            let _e1685 = phi_10057_;
            phi_10058_ = _e1685;
            if (_e409.z > 0f) {
                let _e1690 = textureSampleGrad(global_22, global_4, _e399, _e397.xy, _e397.zw);
                phi_10058_ = (_e1685 + (_e1690 * _e409.z));
            }
            let _e1694 = phi_10058_;
            phi_10059_ = _e1694;
        } else {
            let _e1695 = textureSample(global_22, global_4, _e255);
            phi_10059_ = _e1695;
        }
        let _e1697 = phi_10059_;
        phi_10060_ = (1f + (_e1668 * (_e1697.x - 1f)));
    }
    let _e1703 = phi_10060_;
    phi_10152_ = _e1703;
    if _e858 {
        let _e1706 = global_7.member_4[3u];
        if _e259 {
            phi_10085_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e409.x > 0f) {
                let _e1711 = textureSampleGrad(global_28, global_4, _e407, _e405.xy, _e405.zw);
                phi_10085_ = (_e1711 * _e409.x);
            }
            let _e1714 = phi_10085_;
            phi_10097_ = _e1714;
            if (_e409.y > 0f) {
                let _e1719 = textureSampleGrad(global_28, global_4, _e403, _e401.xy, _e401.zw);
                phi_10097_ = (_e1714 + (_e1719 * _e409.y));
            }
            let _e1723 = phi_10097_;
            phi_10098_ = _e1723;
            if (_e409.z > 0f) {
                let _e1728 = textureSampleGrad(global_28, global_4, _e399, _e397.xy, _e397.zw);
                phi_10098_ = (_e1723 + (_e1728 * _e409.z));
            }
            let _e1732 = phi_10098_;
            phi_10099_ = _e1732;
        } else {
            let _e1733 = textureSample(global_28, global_4, _e255);
            phi_10099_ = _e1733;
        }
        let _e1735 = phi_10099_;
        phi_10152_ = ((1f + (_e1706 * (_e1735.x - 1f))) * _e901.w);
    }
    let _e1743 = phi_10152_;
    let _e1745 = global_9[3u];
    let _e1746 = abs(_e1745);
    phi_10494_ = _e1743;
    if (_e1746 > 0f) {
        phi_10494_ = (_e1743 * min(_e1746, 1f));
    }
    let _e1751 = phi_10494_;
    if !(_e1209) {
        let _e1753 = dot(_e1224, _e1228);
        let _e1760 = global_7.member_1[3u];
        let _e1764 = global_7.member_1[2u];
        let _e1771 = global.member_29[0u];
        if (_e1771 > 0.5f) {
            let _e1774 = global.member_29;
            let _e1781 = ((_e1774.z * _e1224.x) - (_e1774.w * _e1224.z));
            let _e1785 = ((_e1774.w * _e1224.x) + (_e1774.z * _e1224.z));
            let _e1789 = (1.092548f * _e1781);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1224.y), (0.488603f * _e1785), (0.488603f * _e1781), (_e1789 * _e1224.y), ((1.092548f * _e1224.y) * _e1785), (0.315392f * (((3f * _e1785) * _e1785) - 1f)), (_e1789 * _e1785), (0.546274f * ((_e1781 * _e1781) - (_e1224.y * _e1224.y))));
            phi_10643_ = vec3<f32>(0f, 0f, 0f);
            phi_10642_ = 0i;
            loop {
                let _e1804 = phi_10643_;
                let _e1806 = phi_10642_;
                local_34 = _e1804;
                if (_e1806 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1810 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e1806, 0i)), 0i);
                    let _e1813 = local_15[_e1806];
                    phi_10643_ = (_e1804 + (_e1810.xyz * _e1813));
                    phi_10642_ = (_e1806 + 1i);
                }
            }
            let _e1818 = local_34;
            let _e1822 = global.member_29[1u];
            phi_10644_ = (max(_e1818, vec3<f32>(0f, 0f, 0f)) * _e1822);
        } else {
            let _e1825 = global.member_9;
            let _e1828 = global.member_8;
            let _e1837 = global.member_8[3u];
            phi_10644_ = (mix(_e1825.xyz, _e1828.xyz, vec3(((_e1224.y * 0.5f) + 0.5f))) * _e1837);
        }
        let _e1840 = phi_10644_;
        let _e1846 = ((_e1657 * ((_e1840 * _e1751) + ((_e1664 * max(_e1753, 0f)) * _e1655))) + ((_e1664 * ((pow(max(dot(_e1224, _e1236), 0f), _e1760) * _e1764) * step(0f, _e1753))) * _e1655));
        let _e1849 = global.member_13[3u];
        phi_10653_ = _e1846;
        if (_e1849 > 0.5f) {
            let _e1852 = global.member_11;
            let _e1857 = global.member_11[3u];
            let _e1859 = global_19;
            let _e1862 = global.member_12;
            let _e1867 = global.member_13;
            let _e1870 = clamp(floor((_e1859.xy * _e1862.xy)), vec2<f32>(0f, 0f), (_e1867.xy - vec2<f32>(1f, 1f)));
            let _e1875 = global.member_12[2u];
            let _e1879 = global.member_12[3u];
            let _e1884 = global.member_13[2u];
            let _e1889 = global.member_13[1u];
            let _e1895 = global.member_13[0u];
            let _e1899 = u32(((((clamp(floor(((log2(max((dot(_e1852.xyz, _e1232) + _e1857), 0.000001f)) * _e1875) + _e1879)), 0f, (_e1884 - 1f)) * _e1889) + _e1870.y) * _e1895) + _e1870.x));
            let _e1906 = global_20.member[(_e1899 >> bitcast<u32>(2i))][(_e1899 & 3u)];
            let _e1907 = (_e1906 & 65535u);
            phi_10654_ = _e1846;
            phi_10651_ = _e1907;
            loop {
                let _e1911 = phi_10654_;
                let _e1913 = phi_10651_;
                local_48 = _e1911;
                if (_e1913 < (_e1907 + (_e1906 >> bitcast<u32>(16i)))) {
                    let _e1916 = (_e1913 / 3u);
                    let _e1923 = global_21.member[(_e1916 >> bitcast<u32>(2i))][(_e1916 & 3u)];
                    let _e1929 = ((_e1923 >> bitcast<u32>(((_e1913 - (_e1916 * 3u)) * 10u))) & 1023u);
                    let _e1932 = global_15.member[_e1929];
                    let _e1934 = (_e1932.xyz - _e1232);
                    let _e1935 = dot(_e1934, _e1934);
                    let _e1937 = (_e1935 * _e1932.w);
                    let _e1940 = clamp((1f - (_e1937 * _e1937)), 0f, 1f);
                    let _e1943 = (_e1934 * inverseSqrt(max(_e1935, 0.00000001f)));
                    let _e1946 = global_17.member[_e1929];
                    let _e1949 = global_18.member[_e1929];
                    let _e1957 = clamp(((dot(-(_e1943), _e1949.xyz) * _e1946.w) + _e1949.w), 0f, 1f);
                    let _e1964 = (_e1946.xyz * ((((_e1940 * _e1940) * _e1957) * _e1957) / max(_e1935, 0.0001f)));
                    phi_10780_ = _e1964;
                    if _e1242 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1968 = global.member_21[2u];
                                let _e1969 = u32(_e1968);
                                if (_e1929 < _e1969) {
                                    let _e1973 = global.member_26[_e1929];
                                    let _e1976 = global.member_15[_e1929];
                                    let _e1985 = (_e1973.z * max((_e1976 * vec4<f32>(_e1232.x, _e1232.y, _e1232.z, 1f)).w, 0f));
                                    let _e1988 = global.member_25[0u];
                                    let _e1994 = global.member_25[1u];
                                    let _e1997 = ((_e1232 + (_e1239 * (_e1985 * _e1988))) + (_e1943 * (_e1985 * _e1994)));
                                    let _e2002 = (_e1976 * vec4<f32>(_e1997.x, _e1997.y, _e1997.z, 1f));
                                    if (_e2002.w <= 0f) {
                                        phi_10726_ = 1f;
                                        break;
                                    }
                                    let _e2007 = (_e2002.xyz / vec3(_e2002.w));
                                    let _e2009 = (_e2007.x < 0f);
                                    phi_6640_ = _e2009;
                                    if !(_e2009) {
                                        phi_6640_ = (_e2007.x > 1f);
                                    }
                                    let _e2013 = phi_6640_;
                                    phi_6647_ = _e2013;
                                    if !(_e2013) {
                                        phi_6647_ = (_e2007.y < 0f);
                                    }
                                    let _e2018 = phi_6647_;
                                    phi_6654_ = _e2018;
                                    if !(_e2018) {
                                        phi_6654_ = (_e2007.y > 1f);
                                    }
                                    let _e2023 = phi_6654_;
                                    phi_6661_ = _e2023;
                                    if !(_e2023) {
                                        phi_6661_ = (_e2007.z > 1f);
                                    }
                                    let _e2028 = phi_6661_;
                                    if _e2028 {
                                        phi_10726_ = 1f;
                                        break;
                                    }
                                    let _e2031 = _e1973.xy;
                                    let _e2033 = global.member_23;
                                    let _e2034 = _e2033.zw;
                                    let _e2036 = global.member_22;
                                    let _e2037 = _e2036.xy;
                                    let _e2038 = (_e2037 * 0.5f);
                                    let _e2040 = (_e2031 + (_e2007.xy * _e2034));
                                    let _e2041 = (_e2031 + _e2038);
                                    let _e2043 = ((_e2031 + _e2034) - _e2038);
                                    let _e2048 = vec4<f32>(_e2041.x, _e2041.y, _e2043.x, _e2043.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2052 = global.member_22[2u];
                                            let _e2053 = i32(_e2052);
                                            if (_e2053 <= 0i) {
                                                let _e2057 = clamp(_e2040, _e2048.xy, _e2048.zw);
                                                let _e2062 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2057.x, _e2057.y, _e2007.z).xy, _e2007.z);
                                                phi_10725_ = _e2062;
                                                break;
                                            }
                                            let _e2064 = ((_e2040 / _e2037) + vec2<f32>(0.5f, 0.5f));
                                            let _e2065 = floor(_e2064);
                                            let _e2066 = (_e2064 - _e2065);
                                            let _e2068 = (_e2053 == 1i);
                                            if _e2068 {
                                                let _e2069 = (_e2066 * 2f);
                                                local_11[0i] = (vec2<f32>(3f, 3f) - _e2069);
                                                local_11[1i] = (vec2<f32>(1f, 1f) + _e2069);
                                                let _e2075 = local_11[0i];
                                                local_12[0i] = (((vec2<f32>(2f, 2f) - _e2066) / _e2075) - vec2<f32>(1f, 1f));
                                                let _e2079 = local_11[1i];
                                                local_12[1i] = ((_e2066 / _e2079) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e2083 = (_e2066 * 3f);
                                                local_11[0i] = (vec2<f32>(4f, 4f) - _e2083);
                                                local_11[1i] = vec2<f32>(7f, 7f);
                                                local_11[2i] = (vec2<f32>(1f, 1f) + _e2083);
                                                let _e2091 = local_11[0i];
                                                local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2066 * 2f)) / _e2091) - vec2<f32>(2f, 2f));
                                                let _e2096 = local_11[1i];
                                                local_12[1i] = ((vec2<f32>(3f, 3f) + _e2066) / _e2096);
                                                let _e2099 = local_11[2i];
                                                local_12[2i] = ((_e2066 / _e2099) + vec2<f32>(2f, 2f));
                                            }
                                            let _e2104 = select(3i, 2i, _e2068);
                                            phi_10718_ = 0f;
                                            phi_10715_ = 0i;
                                            loop {
                                                let _e2106 = phi_10718_;
                                                let _e2108 = phi_10715_;
                                                local_35 = _e2106;
                                                if (_e2108 < _e2104) {
                                                    phi_10724_ = _e2106;
                                                    phi_10721_ = 0i;
                                                    loop {
                                                        let _e2111 = phi_10724_;
                                                        let _e2113 = phi_10721_;
                                                        local_46 = _e2111;
                                                        if (_e2113 < _e2104) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e2117 = local_12[_e2113][0u];
                                                            let _e2120 = local_12[_e2108][1u];
                                                            let _e2126 = clamp((_e2037 * ((_e2065 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2117, _e2120))), _e2048.xy, _e2048.zw);
                                                            let _e2129 = local_11[_e2113][0u];
                                                            let _e2132 = local_11[_e2108][1u];
                                                            let _e2138 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2126.x, _e2126.y, _e2007.z).xy, _e2007.z);
                                                            phi_10724_ = (_e2111 + ((_e2129 * _e2132) * _e2138));
                                                            phi_10721_ = (_e2113 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3672 = local_46;
                                                    phi_10718_ = _e3672;
                                                    phi_10715_ = (_e2108 + 1i);
                                                }
                                            }
                                            let _e2144 = local_35;
                                            phi_10725_ = (_e2144 * select(0.0069444445f, 0.0625f, _e2068));
                                            break;
                                        }
                                    }
                                    let _e2147 = phi_10725_;
                                    phi_10726_ = _e2147;
                                    break;
                                }
                                let _e2148 = (_e1929 - _e1969);
                                let _e2151 = global.member_21[3u];
                                if (_e2148 >= u32(_e2151)) {
                                    phi_10726_ = 1f;
                                    break;
                                }
                                let _e2156 = global.member_27[_e2148];
                                let _e2159 = global.member_28[_e2148];
                                let _e2161 = _e2156.xyz;
                                let _e2164 = (_e2156.w * length((_e1232 - _e2161)));
                                let _e2167 = global.member_25[0u];
                                let _e2173 = global.member_25[1u];
                                let _e2177 = (((_e1232 + (_e1239 * (_e2164 * _e2167))) + (_e1943 * (_e2164 * _e2173))) - _e2161);
                                let _e2178 = abs(_e2177);
                                let _e2181 = (_e2178.x >= _e2178.y);
                                phi_6731_ = _e2181;
                                if _e2181 {
                                    phi_6731_ = (_e2178.x >= _e2178.z);
                                }
                                let _e2185 = phi_6731_;
                                if _e2185 {
                                    phi_10702_ = select(1i, 0i, (_e2177.x > 0f));
                                    phi_10700_ = _e2178.x;
                                } else {
                                    let _e2190 = (_e2178.y >= _e2178.z);
                                    if _e2190 {
                                        phi_10703_ = select(3i, 2i, (_e2177.y > 0f));
                                    } else {
                                        phi_10703_ = select(5i, 4i, (_e2177.z > 0f));
                                    }
                                    let _e2198 = phi_10703_;
                                    phi_10702_ = _e2198;
                                    phi_10700_ = select(_e2178.z, _e2178.y, _e2190);
                                }
                                let _e2201 = phi_10702_;
                                let _e2203 = phi_10700_;
                                if (_e2203 <= 0f) {
                                    phi_10726_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2206 = local_13[_e2201];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2209 = local_14[_e2201];
                                let _e2214 = global.member_24[2u];
                                let _e2217 = (vec2<f32>(dot(_e2177, _e2206), dot(_e2177, _e2209)) / vec2((_e2203 * _e2214)));
                                let _e2221 = (_e2159.z + (_e2159.w / _e2203));
                                if (_e2221 > 1f) {
                                    phi_10726_ = 1f;
                                    break;
                                }
                                let _e2236 = global.member_24;
                                let _e2237 = _e2236.xy;
                                let _e2239 = (_e2159.xy + (vec2<f32>(f32((_e2201 - (i32(floor((f32(_e2201) / f32(3i)))) * 3i))), f32((_e2201 / 3i))) * _e2237));
                                let _e2248 = global.member_22;
                                let _e2249 = _e2248.xy;
                                let _e2250 = (_e2249 * 0.5f);
                                let _e2252 = (_e2239 + (vec2<f32>((0.5f + (0.5f * _e2217.x)), (0.5f - (0.5f * _e2217.y))) * _e2237));
                                let _e2253 = (_e2239 + _e2250);
                                let _e2255 = ((_e2239 + _e2237) - _e2250);
                                let _e2260 = vec4<f32>(_e2253.x, _e2253.y, _e2255.x, _e2255.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2264 = global.member_22[2u];
                                        let _e2265 = i32(_e2264);
                                        if (_e2265 <= 0i) {
                                            let _e2269 = clamp(_e2252, _e2260.xy, _e2260.zw);
                                            let _e2274 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2269.x, _e2269.y, _e2221).xy, _e2221);
                                            phi_10714_ = _e2274;
                                            break;
                                        }
                                        let _e2276 = ((_e2252 / _e2249) + vec2<f32>(0.5f, 0.5f));
                                        let _e2277 = floor(_e2276);
                                        let _e2278 = (_e2276 - _e2277);
                                        let _e2280 = (_e2265 == 1i);
                                        if _e2280 {
                                            let _e2281 = (_e2278 * 2f);
                                            local_9[0i] = (vec2<f32>(3f, 3f) - _e2281);
                                            local_9[1i] = (vec2<f32>(1f, 1f) + _e2281);
                                            let _e2287 = local_9[0i];
                                            local_10[0i] = (((vec2<f32>(2f, 2f) - _e2278) / _e2287) - vec2<f32>(1f, 1f));
                                            let _e2291 = local_9[1i];
                                            local_10[1i] = ((_e2278 / _e2291) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2295 = (_e2278 * 3f);
                                            local_9[0i] = (vec2<f32>(4f, 4f) - _e2295);
                                            local_9[1i] = vec2<f32>(7f, 7f);
                                            local_9[2i] = (vec2<f32>(1f, 1f) + _e2295);
                                            let _e2303 = local_9[0i];
                                            local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2278 * 2f)) / _e2303) - vec2<f32>(2f, 2f));
                                            let _e2308 = local_9[1i];
                                            local_10[1i] = ((vec2<f32>(3f, 3f) + _e2278) / _e2308);
                                            let _e2311 = local_9[2i];
                                            local_10[2i] = ((_e2278 / _e2311) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2316 = select(3i, 2i, _e2280);
                                        phi_10707_ = 0f;
                                        phi_10704_ = 0i;
                                        loop {
                                            let _e2318 = phi_10707_;
                                            let _e2320 = phi_10704_;
                                            local_36 = _e2318;
                                            if (_e2320 < _e2316) {
                                                phi_10713_ = _e2318;
                                                phi_10710_ = 0i;
                                                loop {
                                                    let _e2323 = phi_10713_;
                                                    let _e2325 = phi_10710_;
                                                    local_47 = _e2323;
                                                    if (_e2325 < _e2316) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2329 = local_10[_e2325][0u];
                                                        let _e2332 = local_10[_e2320][1u];
                                                        let _e2338 = clamp((_e2249 * ((_e2277 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2329, _e2332))), _e2260.xy, _e2260.zw);
                                                        let _e2341 = local_9[_e2325][0u];
                                                        let _e2344 = local_9[_e2320][1u];
                                                        let _e2350 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2338.x, _e2338.y, _e2221).xy, _e2221);
                                                        phi_10713_ = (_e2323 + ((_e2341 * _e2344) * _e2350));
                                                        phi_10710_ = (_e2325 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3684 = local_47;
                                                phi_10707_ = _e3684;
                                                phi_10704_ = (_e2320 + 1i);
                                            }
                                        }
                                        let _e2356 = local_36;
                                        phi_10714_ = (_e2356 * select(0.0069444445f, 0.0625f, _e2280));
                                        break;
                                    }
                                }
                                let _e2359 = phi_10714_;
                                phi_10726_ = _e2359;
                                break;
                            }
                        }
                        let _e2361 = phi_10726_;
                        phi_10780_ = (_e1964 * _e2361);
                    }
                    let _e2364 = phi_10780_;
                    let _e2365 = dot(_e1224, _e1943);
                    local_45 = (_e1911 + (((_e1657 * max(_e2365, 0f)) * _e2364) + (_e2364 * ((pow(max(dot(_e1224, normalize((_e1943 + _e1234))), 0f), _e1760) * _e1764) * step(0f, _e2365)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3664 = local_45;
                    phi_10654_ = _e3664;
                    phi_10651_ = (_e1913 + bitcast<u32>(1i));
                }
            }
            let _e3694 = local_48;
            phi_10653_ = _e3694;
        }
        let _e2383 = phi_10653_;
        phi_10652_ = _e2383;
    } else {
        if _e259 {
            phi_10182_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e409.x > 0f) {
                let _e2388 = textureSampleGrad(global_28, global_4, _e407, _e405.xy, _e405.zw);
                phi_10182_ = (_e2388 * _e409.x);
            }
            let _e2391 = phi_10182_;
            phi_10196_ = _e2391;
            if (_e409.y > 0f) {
                let _e2396 = textureSampleGrad(global_28, global_4, _e403, _e401.xy, _e401.zw);
                phi_10196_ = (_e2391 + (_e2396 * _e409.y));
            }
            let _e2400 = phi_10196_;
            phi_10197_ = _e2400;
            if (_e409.z > 0f) {
                let _e2405 = textureSampleGrad(global_28, global_4, _e399, _e397.xy, _e397.zw);
                phi_10197_ = (_e2400 + (_e2405 * _e409.z));
            }
            let _e2409 = phi_10197_;
            phi_10198_ = _e2409;
        } else {
            let _e2410 = textureSample(global_28, global_4, _e255);
            phi_10198_ = _e2410;
        }
        let _e2412 = phi_10198_;
        let _e2415 = global_7.member_4[0u];
        let _e2418 = clamp((_e2415 * _e2412.z), 0f, 1f);
        let _e2421 = global_7.member_4[1u];
        let _e2424 = clamp((_e2421 * _e2412.y), 0.045f, 1f);
        phi_10335_ = _e2418;
        phi_10317_ = _e2424;
        if (_e850 > 0f) {
            phi_10335_ = mix(_e2418, _e848.y, _e850);
            phi_10317_ = mix(_e2424, max(_e848.x, 0.045f), _e850);
        }
        let _e2432 = phi_10335_;
        let _e2434 = phi_10317_;
        let _e2435 = (_e2434 * _e2434);
        let _e2437 = (_e1657 * (1f - _e2432));
        let _e2439 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1657, vec3(_e2432));
        let _e2440 = (_e1215 > 0f);
        phi_10376_ = _e1224;
        if _e2440 {
            let _e2441 = dpdx(_e1232);
            let _e2442 = dpdy(_e1232);
            let _e2443 = cross(_e2441, _e2442);
            phi_10377_ = _e1224;
            if (dot(_e2443, _e2443) > 0.00000000000000000001f) {
                phi_10377_ = normalize(((normalize(_e2443) * select(1f, -1f, (dot(_e2443, _e1234) < 0f))) + (_e1224 - _e854)));
            }
            let _e2455 = phi_10377_;
            phi_10376_ = _e2455;
        }
        let _e2457 = phi_10376_;
        let _e2459 = max(dot(_e2457, _e1234), 0.0001f);
        let _e2462 = dot(_e2457, _e1228);
        let _e2463 = clamp(_e2462, 0f, 1f);
        let _e2465 = clamp(dot(_e2457, _e1236), 0f, 1f);
        let _e2467 = clamp(dot(_e1234, _e1236), 0f, 1f);
        phi_10381_ = _e2459;
        phi_10380_ = _e2467;
        if _e2440 {
            phi_10381_ = max(_e2459, 0.5f);
            phi_10380_ = max(_e2467, 0.5f);
        }
        let _e2471 = phi_10381_;
        let _e2473 = phi_10380_;
        let _e2476 = (vec3<f32>(1f, 1f, 1f) - _e2439);
        let _e2478 = (_e2439 + (_e2476 * pow((1f - _e2473), 5f)));
        let _e2479 = (_e2435 * _e2435);
        let _e2481 = (_e2479 - 1f);
        let _e2483 = (((_e2465 * _e2465) * _e2481) + 1f);
        let _e2488 = (1f - _e2479);
        let _e2491 = sqrt((((_e2471 * _e2471) * _e2488) + _e2479));
        let _e2510 = ((((((vec3<f32>(1f, 1f, 1f) - _e2478) * _e2437) * clamp(dot(_e1224, _e1228), 0f, 1f)) + (((_e2478 * ((_e2479 / ((3.1415927f * _e2483) * _e2483)) * (0.5f / max(((_e2463 * _e2491) + (_e2471 * sqrt((((_e2463 * _e2463) * _e2488) + _e2479)))), 0.00001f)))) * 3.1415927f) * _e2463)) * _e1664) * _e1655);
        phi_10508_ = _e2510;
        if _e2440 {
            phi_10508_ = (_e2510 + (((((_e2437 * _e1664) * _e1655) * _e1215) * clamp(-(_e2462), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1234), _e1228), 0f, 1f), 3f)))));
        }
        let _e2526 = phi_10508_;
        let _e2529 = global.member_29[0u];
        if (_e2529 > 0.5f) {
            let _e2535 = textureSample(global_5, global_6, (((vec2<f32>(_e2471, _e2434) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2538 = global.member_29;
            let _e2545 = ((_e2538.z * _e1224.x) - (_e2538.w * _e1224.z));
            let _e2549 = ((_e2538.w * _e1224.x) + (_e2538.z * _e1224.z));
            let _e2553 = (1.092548f * _e2545);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1224.y), (0.488603f * _e2549), (0.488603f * _e2545), (_e2553 * _e1224.y), ((1.092548f * _e1224.y) * _e2549), (0.315392f * (((3f * _e2549) * _e2549) - 1f)), (_e2553 * _e2549), (0.546274f * ((_e2545 * _e2545) - (_e1224.y * _e1224.y))));
            phi_10412_ = vec3<f32>(0f, 0f, 0f);
            phi_10411_ = 0i;
            loop {
                let _e2568 = phi_10412_;
                let _e2570 = phi_10411_;
                local_37 = _e2568;
                if (_e2570 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2574 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e2570, 0i)), 0i);
                    let _e2577 = local_8[_e2570];
                    phi_10412_ = (_e2568 + (_e2574.xyz * _e2577));
                    phi_10411_ = (_e2570 + 1i);
                }
            }
            let _e2582 = local_37;
            let _e2586 = global.member_29[1u];
            let _e2589 = reflect(-(_e1234), _e2457);
            let _e2606 = vec2<f32>(((atan2(((_e2538.z * _e2589.x) - (_e2538.w * _e2589.z)), -(((_e2538.w * _e2589.x) + (_e2538.z * _e2589.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2589.y, -1f, 1f)) * 0.31830987f));
            let _e2607 = (_e2434 * 5f);
            let _e2609 = min(i32(_e2607), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2611 = local_6[_e2609];
            let _e2615 = ((_e2606 * vec2<f32>(_e2611.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2616 = floor(_e2615);
            let _e2617 = (_e2615 - _e2616);
            let _e2619 = i32(_e2616.x);
            let _e2621 = i32(_e2616.y);
            phi_10415_ = _e2619;
            if (_e2619 < 0i) {
                phi_10415_ = (_e2619 + _e2611.z);
            }
            let _e2626 = phi_10415_;
            phi_10416_ = _e2626;
            if (_e2626 >= _e2611.z) {
                phi_10416_ = (_e2626 - _e2611.z);
            }
            let _e2631 = phi_10416_;
            let _e2632 = (_e2631 + 1i);
            let _e2634 = select(_e2632, 0i, (_e2632 == _e2611.z));
            let _e2638 = min((_e2621 + 1i), (_e2611.w - 1i));
            let _e2639 = max(_e2621, 0i);
            let _e2640 = _e2611.xy;
            let _e2643 = textureLoad(global_3, (_e2640 + vec2<i32>(_e2631, _e2639)), 0i);
            let _e2647 = textureLoad(global_3, (_e2640 + vec2<i32>(_e2634, _e2639)), 0i);
            let _e2651 = textureLoad(global_3, (_e2640 + vec2<i32>(_e2631, _e2638)), 0i);
            let _e2655 = textureLoad(global_3, (_e2640 + vec2<i32>(_e2634, _e2638)), 0i);
            let _e2658 = vec3(_e2617.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2666 = local_7[(_e2609 + 1i)];
            let _e2670 = ((_e2606 * vec2<f32>(_e2666.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2671 = floor(_e2670);
            let _e2672 = (_e2670 - _e2671);
            let _e2674 = i32(_e2671.x);
            let _e2676 = i32(_e2671.y);
            phi_10422_ = _e2674;
            if (_e2674 < 0i) {
                phi_10422_ = (_e2674 + _e2666.z);
            }
            let _e2681 = phi_10422_;
            phi_10423_ = _e2681;
            if (_e2681 >= _e2666.z) {
                phi_10423_ = (_e2681 - _e2666.z);
            }
            let _e2686 = phi_10423_;
            let _e2687 = (_e2686 + 1i);
            let _e2689 = select(_e2687, 0i, (_e2687 == _e2666.z));
            let _e2693 = min((_e2676 + 1i), (_e2666.w - 1i));
            let _e2694 = max(_e2676, 0i);
            let _e2695 = _e2666.xy;
            let _e2698 = textureLoad(global_3, (_e2695 + vec2<i32>(_e2686, _e2694)), 0i);
            let _e2702 = textureLoad(global_3, (_e2695 + vec2<i32>(_e2689, _e2694)), 0i);
            let _e2706 = textureLoad(global_3, (_e2695 + vec2<i32>(_e2686, _e2693)), 0i);
            let _e2710 = textureLoad(global_3, (_e2695 + vec2<i32>(_e2689, _e2693)), 0i);
            let _e2713 = vec3(_e2672.x);
            phi_10466_ = (max(_e2582, vec3<f32>(0f, 0f, 0f)) * _e2586);
            phi_10454_ = _e2535.xy;
            phi_10430_ = (mix(mix(mix(_e2643.xyz, _e2647.xyz, _e2658), mix(_e2651.xyz, _e2655.xyz, _e2658), vec3(_e2617.y)), mix(mix(_e2698.xyz, _e2702.xyz, _e2713), mix(_e2706.xyz, _e2710.xyz, _e2713), vec3(_e2672.y)), vec3((_e2607 - f32(_e2609)))) * _e2586);
        } else {
            let _e2725 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2434) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e2738 = global.member_9;
            let _e2739 = _e2738.xyz;
            let _e2741 = global.member_8;
            let _e2742 = _e2741.xyz;
            let _e2750 = global.member_8[3u];
            let _e2751 = (mix(_e2739, _e2742, vec3(((_e1224.y * 0.5f) + 0.5f))) * _e2750);
            phi_10466_ = _e2751;
            phi_10454_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e2725.x * _e2725.x), exp2((-9.28f * _e2471))) * _e2725.x) + _e2725.y)) + _e2725.zw);
            phi_10430_ = mix((mix(_e2739, _e2742, vec3(((reflect(-(_e1234), _e2457).y * 0.5f) + 0.5f))) * _e2750), _e2751, vec3(_e2434));
        }
        let _e2763 = phi_10466_;
        let _e2765 = phi_10454_;
        let _e2767 = phi_10430_;
        phi_3511_ = _e1665;
        if _e1665 {
            let _e2770 = global.member_33[2u];
            phi_3511_ = (_e2770 > 0.5f);
        }
        let _e2773 = phi_3511_;
        phi_10475_ = _e2767;
        if _e2773 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2776 = global.member_31;
                    let _e2777 = _e2776.xyz;
                    let _e2780 = global.member_33[0u];
                    let _e2785 = global.member_31[3u];
                    let _e2794 = global.member_32[1u];
                    let _e2800 = global.member_32[0u];
                    let _e2803 = (((_e2800 * (1f - smoothstep((_e2780 * 0.5f), _e2780, abs((dot(_e2777, _e1232) - _e2785))))) * smoothstep(0.5f, 0.9f, dot(_e1239, _e2777))) * (1f - smoothstep((_e2794 * 0.5f), _e2794, _e2434)));
                    if (_e2803 <= 0f) {
                        phi_10451_ = _e2767;
                        break;
                    }
                    let _e2810 = global.member_32[3u];
                    let _e2812 = (_e1232 + ((_e1224 - (_e2777 * dot(_e1224, _e2777))) * _e2810));
                    let _e2814 = global.member_30;
                    let _e2819 = (_e2814 * vec4<f32>(_e2812.x, _e2812.y, _e2812.z, 1f));
                    let _e2831 = global.member_32[2u];
                    phi_10450_ = 0f;
                    phi_10449_ = vec3<f32>(0f, 0f, 0f);
                    phi_10448_ = 0i;
                    loop {
                        let _e2834 = phi_10450_;
                        let _e2836 = phi_10449_;
                        let _e2838 = phi_10448_;
                        local_38 = _e2836;
                        local_39 = _e2834;
                        if (_e2838 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e2840 = f32(_e2838);
                            let _e2845 = (_e2840 * 2.3999631f);
                            let _e2849 = global.member_33[1u];
                            let _e2854 = ((((vec2<f32>(_e2819.x, -(_e2819.y)) / vec2(_e2819.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e2845) * _e2849), sin(_e2845)) * (sqrt(((_e2840 + 0.5f) * 0.083333336f)) * (_e2831 * _e2434))));
                            let _e2856 = min(_e2854, (vec2<f32>(1f, 1f) - _e2854));
                            let _e2860 = smoothstep(0f, 0.04f, min(_e2856.x, _e2856.y));
                            let _e2862 = textureSampleLevel(global_22, global_4, clamp(_e2854, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e2863 = _e2862.xyz;
                            phi_10450_ = (_e2834 + (_e2862.w * _e2860));
                            phi_10449_ = (_e2836 + ((_e2863 / (vec3<f32>(1f, 1f, 1f) - min(_e2863, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e2860));
                            phi_10448_ = (_e2838 + 1i);
                        }
                    }
                    let _e2874 = local_38;
                    let _e2877 = local_39;
                    phi_10451_ = mix(_e2767, ((_e2874 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e2767 * (1f - (_e2877 * 0.083333336f)))), vec3(_e2803));
                    break;
                }
            }
            let _e2885 = phi_10451_;
            phi_10475_ = _e2885;
        }
        let _e2887 = phi_10475_;
        let _e2892 = ((_e2439 * _e2765.x) + vec3(_e2765.y));
        let _e2899 = (_e2526 + (((((vec3<f32>(1f, 1f, 1f) - _e2892) * _e2437) * _e2763) + (_e2892 * _e2887)) * _e1751));
        let _e2902 = global.member_13[3u];
        phi_10655_ = _e2899;
        if (_e2902 > 0.5f) {
            let _e2905 = global.member_11;
            let _e2910 = global.member_11[3u];
            let _e2912 = global_19;
            let _e2915 = global.member_12;
            let _e2920 = global.member_13;
            let _e2923 = clamp(floor((_e2912.xy * _e2915.xy)), vec2<f32>(0f, 0f), (_e2920.xy - vec2<f32>(1f, 1f)));
            let _e2928 = global.member_12[2u];
            let _e2932 = global.member_12[3u];
            let _e2937 = global.member_13[2u];
            let _e2942 = global.member_13[1u];
            let _e2948 = global.member_13[0u];
            let _e2952 = u32(((((clamp(floor(((log2(max((dot(_e2905.xyz, _e1232) + _e2910), 0.000001f)) * _e2928) + _e2932)), 0f, (_e2937 - 1f)) * _e2942) + _e2923.y) * _e2948) + _e2923.x));
            let _e2959 = global_20.member[(_e2952 >> bitcast<u32>(2i))][(_e2952 & 3u)];
            let _e2960 = (_e2959 & 65535u);
            phi_10608_ = _e2899;
            phi_10511_ = _e2960;
            loop {
                let _e2964 = phi_10608_;
                let _e2966 = phi_10511_;
                local_52 = _e2964;
                if (_e2966 < (_e2960 + (_e2959 >> bitcast<u32>(16i)))) {
                    let _e2969 = (_e2966 / 3u);
                    let _e2976 = global_21.member[(_e2969 >> bitcast<u32>(2i))][(_e2969 & 3u)];
                    let _e2982 = ((_e2976 >> bitcast<u32>(((_e2966 - (_e2969 * 3u)) * 10u))) & 1023u);
                    let _e2985 = global_15.member[_e2982];
                    let _e2987 = (_e2985.xyz - _e1232);
                    let _e2988 = dot(_e2987, _e2987);
                    let _e2990 = (_e2988 * _e2985.w);
                    let _e2993 = clamp((1f - (_e2990 * _e2990)), 0f, 1f);
                    let _e2996 = (_e2987 * inverseSqrt(max(_e2988, 0.00000001f)));
                    let _e2999 = global_17.member[_e2982];
                    let _e3002 = global_18.member[_e2982];
                    let _e3010 = clamp(((dot(-(_e2996), _e3002.xyz) * _e2999.w) + _e3002.w), 0f, 1f);
                    let _e3017 = (_e2999.xyz * ((((_e2993 * _e2993) * _e3010) * _e3010) / max(_e2988, 0.0001f)));
                    phi_10606_ = _e3017;
                    if _e1242 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3021 = global.member_21[2u];
                                let _e3022 = u32(_e3021);
                                if (_e2982 < _e3022) {
                                    let _e3026 = global.member_26[_e2982];
                                    let _e3029 = global.member_15[_e2982];
                                    let _e3038 = (_e3026.z * max((_e3029 * vec4<f32>(_e1232.x, _e1232.y, _e1232.z, 1f)).w, 0f));
                                    let _e3041 = global.member_25[0u];
                                    let _e3047 = global.member_25[1u];
                                    let _e3050 = ((_e1232 + (_e1239 * (_e3038 * _e3041))) + (_e2996 * (_e3038 * _e3047)));
                                    let _e3055 = (_e3029 * vec4<f32>(_e3050.x, _e3050.y, _e3050.z, 1f));
                                    if (_e3055.w <= 0f) {
                                        phi_10538_ = 1f;
                                        break;
                                    }
                                    let _e3060 = (_e3055.xyz / vec3(_e3055.w));
                                    let _e3062 = (_e3060.x < 0f);
                                    phi_8383_ = _e3062;
                                    if !(_e3062) {
                                        phi_8383_ = (_e3060.x > 1f);
                                    }
                                    let _e3066 = phi_8383_;
                                    phi_8390_ = _e3066;
                                    if !(_e3066) {
                                        phi_8390_ = (_e3060.y < 0f);
                                    }
                                    let _e3071 = phi_8390_;
                                    phi_8397_ = _e3071;
                                    if !(_e3071) {
                                        phi_8397_ = (_e3060.y > 1f);
                                    }
                                    let _e3076 = phi_8397_;
                                    phi_8404_ = _e3076;
                                    if !(_e3076) {
                                        phi_8404_ = (_e3060.z > 1f);
                                    }
                                    let _e3081 = phi_8404_;
                                    if _e3081 {
                                        phi_10538_ = 1f;
                                        break;
                                    }
                                    let _e3084 = _e3026.xy;
                                    let _e3086 = global.member_23;
                                    let _e3087 = _e3086.zw;
                                    let _e3089 = global.member_22;
                                    let _e3090 = _e3089.xy;
                                    let _e3091 = (_e3090 * 0.5f);
                                    let _e3093 = (_e3084 + (_e3060.xy * _e3087));
                                    let _e3094 = (_e3084 + _e3091);
                                    let _e3096 = ((_e3084 + _e3087) - _e3091);
                                    let _e3101 = vec4<f32>(_e3094.x, _e3094.y, _e3096.x, _e3096.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3105 = global.member_22[2u];
                                            let _e3106 = i32(_e3105);
                                            if (_e3106 <= 0i) {
                                                let _e3110 = clamp(_e3093, _e3101.xy, _e3101.zw);
                                                let _e3115 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3110.x, _e3110.y, _e3060.z).xy, _e3060.z);
                                                phi_10537_ = _e3115;
                                                break;
                                            }
                                            let _e3117 = ((_e3093 / _e3090) + vec2<f32>(0.5f, 0.5f));
                                            let _e3118 = floor(_e3117);
                                            let _e3119 = (_e3117 - _e3118);
                                            let _e3121 = (_e3106 == 1i);
                                            if _e3121 {
                                                let _e3122 = (_e3119 * 2f);
                                                local_2[0i] = (vec2<f32>(3f, 3f) - _e3122);
                                                local_2[1i] = (vec2<f32>(1f, 1f) + _e3122);
                                                let _e3128 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(2f, 2f) - _e3119) / _e3128) - vec2<f32>(1f, 1f));
                                                let _e3132 = local_2[1i];
                                                local_3[1i] = ((_e3119 / _e3132) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e3136 = (_e3119 * 3f);
                                                local_2[0i] = (vec2<f32>(4f, 4f) - _e3136);
                                                local_2[1i] = vec2<f32>(7f, 7f);
                                                local_2[2i] = (vec2<f32>(1f, 1f) + _e3136);
                                                let _e3144 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3119 * 2f)) / _e3144) - vec2<f32>(2f, 2f));
                                                let _e3149 = local_2[1i];
                                                local_3[1i] = ((vec2<f32>(3f, 3f) + _e3119) / _e3149);
                                                let _e3152 = local_2[2i];
                                                local_3[2i] = ((_e3119 / _e3152) + vec2<f32>(2f, 2f));
                                            }
                                            let _e3157 = select(3i, 2i, _e3121);
                                            phi_10530_ = 0f;
                                            phi_10527_ = 0i;
                                            loop {
                                                let _e3159 = phi_10530_;
                                                let _e3161 = phi_10527_;
                                                local_40 = _e3159;
                                                if (_e3161 < _e3157) {
                                                    phi_10536_ = _e3159;
                                                    phi_10533_ = 0i;
                                                    loop {
                                                        let _e3164 = phi_10536_;
                                                        let _e3166 = phi_10533_;
                                                        local_50 = _e3164;
                                                        if (_e3166 < _e3157) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3170 = local_3[_e3166][0u];
                                                            let _e3173 = local_3[_e3161][1u];
                                                            let _e3179 = clamp((_e3090 * ((_e3118 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3170, _e3173))), _e3101.xy, _e3101.zw);
                                                            let _e3182 = local_2[_e3166][0u];
                                                            let _e3185 = local_2[_e3161][1u];
                                                            let _e3191 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3179.x, _e3179.y, _e3060.z).xy, _e3060.z);
                                                            phi_10536_ = (_e3164 + ((_e3182 * _e3185) * _e3191));
                                                            phi_10533_ = (_e3166 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3734 = local_50;
                                                    phi_10530_ = _e3734;
                                                    phi_10527_ = (_e3161 + 1i);
                                                }
                                            }
                                            let _e3197 = local_40;
                                            phi_10537_ = (_e3197 * select(0.0069444445f, 0.0625f, _e3121));
                                            break;
                                        }
                                    }
                                    let _e3200 = phi_10537_;
                                    phi_10538_ = _e3200;
                                    break;
                                }
                                let _e3201 = (_e2982 - _e3022);
                                let _e3204 = global.member_21[3u];
                                if (_e3201 >= u32(_e3204)) {
                                    phi_10538_ = 1f;
                                    break;
                                }
                                let _e3209 = global.member_27[_e3201];
                                let _e3212 = global.member_28[_e3201];
                                let _e3214 = _e3209.xyz;
                                let _e3217 = (_e3209.w * length((_e1232 - _e3214)));
                                let _e3220 = global.member_25[0u];
                                let _e3226 = global.member_25[1u];
                                let _e3230 = (((_e1232 + (_e1239 * (_e3217 * _e3220))) + (_e2996 * (_e3217 * _e3226))) - _e3214);
                                let _e3231 = abs(_e3230);
                                let _e3234 = (_e3231.x >= _e3231.y);
                                phi_8474_ = _e3234;
                                if _e3234 {
                                    phi_8474_ = (_e3231.x >= _e3231.z);
                                }
                                let _e3238 = phi_8474_;
                                if _e3238 {
                                    phi_10514_ = select(1i, 0i, (_e3230.x > 0f));
                                    phi_10512_ = _e3231.x;
                                } else {
                                    let _e3243 = (_e3231.y >= _e3231.z);
                                    if _e3243 {
                                        phi_10515_ = select(3i, 2i, (_e3230.y > 0f));
                                    } else {
                                        phi_10515_ = select(5i, 4i, (_e3230.z > 0f));
                                    }
                                    let _e3251 = phi_10515_;
                                    phi_10514_ = _e3251;
                                    phi_10512_ = select(_e3231.z, _e3231.y, _e3243);
                                }
                                let _e3254 = phi_10514_;
                                let _e3256 = phi_10512_;
                                if (_e3256 <= 0f) {
                                    phi_10538_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3259 = local_4[_e3254];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3262 = local_5[_e3254];
                                let _e3267 = global.member_24[2u];
                                let _e3270 = (vec2<f32>(dot(_e3230, _e3259), dot(_e3230, _e3262)) / vec2((_e3256 * _e3267)));
                                let _e3274 = (_e3212.z + (_e3212.w / _e3256));
                                if (_e3274 > 1f) {
                                    phi_10538_ = 1f;
                                    break;
                                }
                                let _e3289 = global.member_24;
                                let _e3290 = _e3289.xy;
                                let _e3292 = (_e3212.xy + (vec2<f32>(f32((_e3254 - (i32(floor((f32(_e3254) / f32(3i)))) * 3i))), f32((_e3254 / 3i))) * _e3290));
                                let _e3301 = global.member_22;
                                let _e3302 = _e3301.xy;
                                let _e3303 = (_e3302 * 0.5f);
                                let _e3305 = (_e3292 + (vec2<f32>((0.5f + (0.5f * _e3270.x)), (0.5f - (0.5f * _e3270.y))) * _e3290));
                                let _e3306 = (_e3292 + _e3303);
                                let _e3308 = ((_e3292 + _e3290) - _e3303);
                                let _e3313 = vec4<f32>(_e3306.x, _e3306.y, _e3308.x, _e3308.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3317 = global.member_22[2u];
                                        let _e3318 = i32(_e3317);
                                        if (_e3318 <= 0i) {
                                            let _e3322 = clamp(_e3305, _e3313.xy, _e3313.zw);
                                            let _e3327 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3322.x, _e3322.y, _e3274).xy, _e3274);
                                            phi_10526_ = _e3327;
                                            break;
                                        }
                                        let _e3329 = ((_e3305 / _e3302) + vec2<f32>(0.5f, 0.5f));
                                        let _e3330 = floor(_e3329);
                                        let _e3331 = (_e3329 - _e3330);
                                        let _e3333 = (_e3318 == 1i);
                                        if _e3333 {
                                            let _e3334 = (_e3331 * 2f);
                                            local[0i] = (vec2<f32>(3f, 3f) - _e3334);
                                            local[1i] = (vec2<f32>(1f, 1f) + _e3334);
                                            let _e3340 = local[0i];
                                            local_1[0i] = (((vec2<f32>(2f, 2f) - _e3331) / _e3340) - vec2<f32>(1f, 1f));
                                            let _e3344 = local[1i];
                                            local_1[1i] = ((_e3331 / _e3344) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e3348 = (_e3331 * 3f);
                                            local[0i] = (vec2<f32>(4f, 4f) - _e3348);
                                            local[1i] = vec2<f32>(7f, 7f);
                                            local[2i] = (vec2<f32>(1f, 1f) + _e3348);
                                            let _e3356 = local[0i];
                                            local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3331 * 2f)) / _e3356) - vec2<f32>(2f, 2f));
                                            let _e3361 = local[1i];
                                            local_1[1i] = ((vec2<f32>(3f, 3f) + _e3331) / _e3361);
                                            let _e3364 = local[2i];
                                            local_1[2i] = ((_e3331 / _e3364) + vec2<f32>(2f, 2f));
                                        }
                                        let _e3369 = select(3i, 2i, _e3333);
                                        phi_10519_ = 0f;
                                        phi_10516_ = 0i;
                                        loop {
                                            let _e3371 = phi_10519_;
                                            let _e3373 = phi_10516_;
                                            local_41 = _e3371;
                                            if (_e3373 < _e3369) {
                                                phi_10525_ = _e3371;
                                                phi_10522_ = 0i;
                                                loop {
                                                    let _e3376 = phi_10525_;
                                                    let _e3378 = phi_10522_;
                                                    local_51 = _e3376;
                                                    if (_e3378 < _e3369) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3382 = local_1[_e3378][0u];
                                                        let _e3385 = local_1[_e3373][1u];
                                                        let _e3391 = clamp((_e3302 * ((_e3330 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3382, _e3385))), _e3313.xy, _e3313.zw);
                                                        let _e3394 = local[_e3378][0u];
                                                        let _e3397 = local[_e3373][1u];
                                                        let _e3403 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3391.x, _e3391.y, _e3274).xy, _e3274);
                                                        phi_10525_ = (_e3376 + ((_e3394 * _e3397) * _e3403));
                                                        phi_10522_ = (_e3378 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3746 = local_51;
                                                phi_10519_ = _e3746;
                                                phi_10516_ = (_e3373 + 1i);
                                            }
                                        }
                                        let _e3409 = local_41;
                                        phi_10526_ = (_e3409 * select(0.0069444445f, 0.0625f, _e3333));
                                        break;
                                    }
                                }
                                let _e3412 = phi_10526_;
                                phi_10538_ = _e3412;
                                break;
                            }
                        }
                        let _e3414 = phi_10538_;
                        phi_10606_ = (_e3017 * _e3414);
                    }
                    let _e3417 = phi_10606_;
                    let _e3419 = normalize((_e2996 + _e1234));
                    let _e3421 = clamp(dot(_e1224, _e2996), 0f, 1f);
                    let _e3423 = clamp(dot(_e1224, _e3419), 0f, 1f);
                    let _e3429 = (_e2439 + (_e2476 * pow((1f - clamp(dot(_e1234, _e3419), 0f, 1f)), 5f)));
                    let _e3432 = (((_e3423 * _e3423) * _e2481) + 1f);
                    local_49 = (_e2964 + (((((vec3<f32>(1f, 1f, 1f) - _e3429) * _e2437) + ((_e3429 * ((_e2479 / ((3.1415927f * _e3432) * _e3432)) * (0.5f / max(((_e3421 * _e2491) + (_e2471 * sqrt((((_e3421 * _e3421) * _e2488) + _e2479)))), 0.00001f)))) * 3.1415927f)) * _e3421) * _e3417));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3726 = local_49;
                    phi_10608_ = _e3726;
                    phi_10511_ = (_e2966 + bitcast<u32>(1i));
                }
            }
            let _e3756 = local_52;
            phi_10655_ = _e3756;
        }
        let _e3457 = phi_10655_;
        phi_10652_ = _e3457;
    }
    let _e3459 = phi_10652_;
    let _e3462 = global_7.member_1[1u];
    let _e3466 = global_7.member_5;
    let _e3468 = textureSample(global_29, global_4, _e255);
    let _e3471 = global_27;
    let _e3477 = -(length(_e1233));
    let _e3480 = global.member_7[3u];
    let _e3486 = global.member_9[3u];
    phi_10697_ = (1f - exp((_e3477 * _e3480)));
    if (_e3486 != 0f) {
        let _e3490 = (_e3486 * (_e1232 - _e1231).y);
        if (abs(_e3490) < 0.0001f) {
            phi_10694_ = (1f - (0.5f * _e3490));
        } else {
            phi_10694_ = ((1f - exp(min(-(_e3490), 60f))) / _e3490);
        }
        let _e3501 = phi_10694_;
        let _e3505 = global.member_6[1u];
        let _e3508 = global.member_6[3u];
        phi_10697_ = (1f - exp(((_e3477 * (_e3480 * exp(min((-(_e3486) * (_e3505 - _e3508)), 30f)))) * _e3501)));
    }
    let _e3519 = phi_10697_;
    let _e3521 = global.member_7;
    let _e3524 = mix((mix(_e3459, _e1657, vec3(_e3462)) + ((_e3466.xyz * _e3468.xyz) * (vec3<f32>(1f, 1f, 1f) + _e3471.yzw))), _e3521.xyz, vec3(_e3519));
    let _e3527 = global.member_33[3u];
    phi_10698_ = _e3524;
    if (_e3527 > 0.5f) {
        phi_10698_ = (_e3524 / (vec3<f32>(1f, 1f, 1f) + _e3524));
    }
    let _e3532 = phi_10698_;
    global_30 = vec4<f32>(_e3532.x, _e3532.y, _e3532.z, ((_e423 * _e426) * _e413.w));
    let _e3537 = global_32;
    let _e3538 = global_33;
    switch bitcast<i32>(0u) {
        default: {
            if (_e3538.w <= 0f) {
                phi_10699_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_10699_ = (((_e3538.xy / vec2(_e3538.w)) - (_e3537.xy / vec2(_e3537.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e3552 = phi_10699_;
    global_31 = _e3552;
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

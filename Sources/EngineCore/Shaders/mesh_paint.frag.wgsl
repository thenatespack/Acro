// Generated from mesh_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: cde349f57b7ec41c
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
    var phi_9482_: vec2<f32>;
    var phi_9483_: vec2<f32>;
    var phi_9484_: vec2<f32>;
    var phi_9485_: vec2<f32>;
    var phi_9486_: vec2<f32>;
    var phi_9487_: vec2<f32>;
    var phi_9488_: vec2<f32>;
    var phi_9489_: vec2<f32>;
    var phi_9490_: vec2<f32>;
    var phi_9491_: vec4<f32>;
    var phi_9492_: vec4<f32>;
    var phi_9493_: vec4<f32>;
    var phi_9664_: vec4<f32>;
    var phi_9642_: vec2<f32>;
    var phi_9615_: vec4<f32>;
    var phi_9595_: vec2<f32>;
    var phi_9570_: vec4<f32>;
    var phi_9551_: vec2<f32>;
    var phi_9532_: vec3<f32>;
    var phi_9512_: vec3<f32>;
    var phi_9494_: vec4<f32>;
    var phi_9497_: vec3<f32>;
    var phi_9495_: f32;
    var local_22: vec3<f32>;
    var phi_10293_: vec2<f32>;
    var phi_10234_: f32;
    var phi_9779_: vec3<f32>;
    var phi_9500_: vec3<f32>;
    var phi_9527_: vec3<f32>;
    var phi_10132_: vec4<f32>;
    var phi_9509_: vec3<f32>;
    var phi_9501_: vec3<f32>;
    var phi_9582_: vec2<f32>;
    var phi_9583_: vec3<f32>;
    var phi_9633_: vec3<f32>;
    var phi_9626_: vec2<f32>;
    var phi_9627_: vec3<f32>;
    var phi_9682_: vec3<f32>;
    var phi_9675_: vec2<f32>;
    var phi_9676_: vec3<f32>;
    var phi_9683_: vec3<f32>;
    var phi_9503_: vec2<f32>;
    var phi_9504_: vec3<f32>;
    var phi_9689_: vec3<f32>;
    var phi_9688_: vec3<f32>;
    var phi_9687_: vec3<f32>;
    var phi_9684_: f32;
    var phi_3007_: bool;
    var phi_10364_: vec3<f32>;
    var phi_9690_: i32;
    var phi_5482_: bool;
    var local_23: i32;
    var local_24: i32;
    var local_25: i32;
    var phi_5595_: bool;
    var phi_5602_: bool;
    var phi_5609_: bool;
    var local_26: i32;
    var local_27: i32;
    var local_28: i32;
    var phi_9695_: f32;
    var phi_9692_: i32;
    var phi_9701_: f32;
    var phi_9698_: i32;
    var local_29: f32;
    var phi_9702_: f32;
    var phi_9703_: f32;
    var local_30: i32;
    var local_31: i32;
    var local_32: i32;
    var phi_5882_: bool;
    var phi_5889_: bool;
    var phi_5896_: bool;
    var phi_9715_: f32;
    var phi_9712_: i32;
    var phi_9721_: f32;
    var phi_9718_: i32;
    var local_33: f32;
    var phi_9722_: f32;
    var phi_9723_: f32;
    var phi_9744_: f32;
    var phi_9741_: vec3<f32>;
    var phi_9743_: f32;
    var phi_9740_: vec3<f32>;
    var phi_9746_: vec3<f32>;
    var phi_9745_: f32;
    var phi_10411_: f32;
    var phi_10345_: vec3<f32>;
    var phi_10002_: vec4<f32>;
    var phi_10076_: vec4<f32>;
    var phi_10077_: vec4<f32>;
    var phi_10078_: vec4<f32>;
    var phi_10079_: f32;
    var phi_10104_: vec4<f32>;
    var phi_10116_: vec4<f32>;
    var phi_10117_: vec4<f32>;
    var phi_10118_: vec4<f32>;
    var phi_10171_: f32;
    var phi_10513_: f32;
    var phi_10662_: vec3<f32>;
    var phi_10661_: i32;
    var local_34: vec3<f32>;
    var phi_10663_: vec3<f32>;
    var phi_10673_: vec3<f32>;
    var phi_10670_: u32;
    var phi_6659_: bool;
    var phi_6666_: bool;
    var phi_6673_: bool;
    var phi_6680_: bool;
    var phi_10737_: f32;
    var phi_10734_: i32;
    var phi_10743_: f32;
    var phi_10740_: i32;
    var local_35: f32;
    var phi_10744_: f32;
    var phi_6750_: bool;
    var phi_10722_: i32;
    var phi_10721_: i32;
    var phi_10719_: f32;
    var phi_10726_: f32;
    var phi_10723_: i32;
    var phi_10732_: f32;
    var phi_10729_: i32;
    var local_36: f32;
    var phi_10733_: f32;
    var phi_10745_: f32;
    var phi_10799_: vec3<f32>;
    var phi_10672_: vec3<f32>;
    var phi_10201_: vec4<f32>;
    var phi_10215_: vec4<f32>;
    var phi_10216_: vec4<f32>;
    var phi_10217_: vec4<f32>;
    var phi_10354_: f32;
    var phi_10336_: f32;
    var phi_10396_: vec3<f32>;
    var phi_10395_: vec3<f32>;
    var phi_10400_: f32;
    var phi_10399_: f32;
    var phi_10527_: vec3<f32>;
    var phi_10431_: vec3<f32>;
    var phi_10430_: i32;
    var local_37: vec3<f32>;
    var phi_10434_: i32;
    var phi_10435_: i32;
    var phi_10441_: i32;
    var phi_10442_: i32;
    var phi_10485_: vec3<f32>;
    var phi_10473_: vec2<f32>;
    var phi_10449_: vec3<f32>;
    var phi_3527_: bool;
    var phi_10469_: f32;
    var phi_10468_: vec3<f32>;
    var phi_10467_: i32;
    var local_38: vec3<f32>;
    var local_39: f32;
    var phi_10470_: vec3<f32>;
    var phi_10494_: vec3<f32>;
    var phi_10627_: vec3<f32>;
    var phi_10530_: u32;
    var phi_8402_: bool;
    var phi_8409_: bool;
    var phi_8416_: bool;
    var phi_8423_: bool;
    var phi_10549_: f32;
    var phi_10546_: i32;
    var phi_10555_: f32;
    var phi_10552_: i32;
    var local_40: f32;
    var phi_10556_: f32;
    var phi_8493_: bool;
    var phi_10534_: i32;
    var phi_10533_: i32;
    var phi_10531_: f32;
    var phi_10538_: f32;
    var phi_10535_: i32;
    var phi_10544_: f32;
    var phi_10541_: i32;
    var local_41: f32;
    var phi_10545_: f32;
    var phi_10557_: f32;
    var phi_10625_: vec3<f32>;
    var phi_10674_: vec3<f32>;
    var phi_10671_: vec3<f32>;
    var phi_10713_: f32;
    var phi_10716_: f32;
    var phi_10717_: vec3<f32>;
    var phi_10718_: vec2<f32>;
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

    let _e241 = global_7.member_2;
    let _e243 = global_23;
    let _e247 = global_7.member_2[2u];
    let _e250 = global_7.member_3;
    let _e255 = global_7.member_3[2u];
    let _e257 = vec2<f32>((dot(_e241.xy, _e243) + _e247), (dot(_e250.xy, _e243) + _e255));
    let _e260 = global_7.member_7[0u];
    let _e261 = (_e260 > 0f);
    if _e261 {
        let _e264 = global_7.member_7[1u];
        let _e265 = global_11;
        let _e266 = global_12;
        let _e267 = global_13;
        let _e270 = global_8;
        let _e273 = normalize((transpose(mat3x3<f32>(_e265, _e266, _e267)) * normalize(_e270)));
        let _e276 = max((abs(_e273) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e277 = (_e276 * _e276);
        let _e285 = (_e277 / vec3(max(((_e277.x + _e277.y) + _e277.z), 0.00000001f)));
        let _e286 = global_10;
        let _e287 = (_e286 * _e260);
        let _e288 = dpdx(_e286);
        let _e289 = (_e288 * _e260);
        let _e290 = dpdy(_e286);
        let _e291 = (_e290 * _e260);
        let _e293 = global_7.member_7;
        let _e294 = _e293.zw;
        let _e297 = ((_e264 > 0.5f) && (_e264 < 1.5f));
        if _e297 {
            phi_9482_ = _e287.yz;
        } else {
            phi_9482_ = vec2<f32>(_e287.z, -(_e287.y));
        }
        let _e304 = phi_9482_;
        let _e305 = (_e304 + _e294);
        let _e306 = (_e264 > 1.5f);
        if _e306 {
            phi_9483_ = _e287.zx;
        } else {
            phi_9483_ = _e287.xz;
        }
        let _e310 = phi_9483_;
        let _e311 = (_e310 + _e294);
        if _e297 {
            phi_9484_ = _e287.yx;
        } else {
            phi_9484_ = vec2<f32>(_e287.x, -(_e287.y));
        }
        let _e318 = phi_9484_;
        let _e319 = (_e318 + _e294);
        if _e297 {
            phi_9485_ = _e289.yz;
        } else {
            phi_9485_ = vec2<f32>(_e289.z, -(_e289.y));
        }
        let _e326 = phi_9485_;
        if _e297 {
            phi_9486_ = _e291.yz;
        } else {
            phi_9486_ = vec2<f32>(_e291.z, -(_e291.y));
        }
        let _e333 = phi_9486_;
        let _e338 = vec4<f32>(_e326.x, _e326.y, _e333.x, _e333.y);
        if _e306 {
            phi_9487_ = _e289.zx;
        } else {
            phi_9487_ = _e289.xz;
        }
        let _e342 = phi_9487_;
        if _e306 {
            phi_9488_ = _e291.zx;
        } else {
            phi_9488_ = _e291.xz;
        }
        let _e346 = phi_9488_;
        let _e351 = vec4<f32>(_e342.x, _e342.y, _e346.x, _e346.y);
        if _e297 {
            phi_9489_ = _e289.yx;
        } else {
            phi_9489_ = vec2<f32>(_e289.x, -(_e289.y));
        }
        let _e358 = phi_9489_;
        if _e297 {
            phi_9490_ = _e291.yx;
        } else {
            phi_9490_ = vec2<f32>(_e291.x, -(_e291.y));
        }
        let _e365 = phi_9490_;
        let _e370 = vec4<f32>(_e358.x, _e358.y, _e365.x, _e365.y);
        phi_9491_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e285.x > 0f) {
            let _e375 = textureSampleGrad(global_24, global_4, _e305, _e338.xy, _e338.zw);
            phi_9491_ = (_e375 * _e285.x);
        }
        let _e378 = phi_9491_;
        phi_9492_ = _e378;
        if (_e285.y > 0f) {
            let _e383 = textureSampleGrad(global_24, global_4, _e311, _e351.xy, _e351.zw);
            phi_9492_ = (_e378 + (_e383 * _e285.y));
        }
        let _e387 = phi_9492_;
        phi_9493_ = _e387;
        if (_e285.z > 0f) {
            let _e392 = textureSampleGrad(global_24, global_4, _e319, _e370.xy, _e370.zw);
            phi_9493_ = (_e387 + (_e392 * _e285.z));
        }
        let _e396 = phi_9493_;
        phi_9664_ = _e370;
        phi_9642_ = _e319;
        phi_9615_ = _e351;
        phi_9595_ = _e311;
        phi_9570_ = _e338;
        phi_9551_ = _e305;
        phi_9532_ = _e285;
        phi_9512_ = _e273;
        phi_9494_ = _e396;
    } else {
        let _e397 = textureSample(global_24, global_4, _e257);
        phi_9664_ = vec4<f32>();
        phi_9642_ = vec2<f32>();
        phi_9615_ = vec4<f32>();
        phi_9595_ = vec2<f32>();
        phi_9570_ = vec4<f32>();
        phi_9551_ = vec2<f32>();
        phi_9532_ = vec3<f32>();
        phi_9512_ = vec3<f32>();
        phi_9494_ = _e397;
    }
    let _e399 = phi_9664_;
    let _e401 = phi_9642_;
    let _e403 = phi_9615_;
    let _e405 = phi_9595_;
    let _e407 = phi_9570_;
    let _e409 = phi_9551_;
    let _e411 = phi_9532_;
    let _e413 = phi_9512_;
    let _e415 = phi_9494_;
    let _e416 = global_25;
    let _e417 = _e416.xyz;
    let _e419 = global_7.member;
    let _e422 = _e415.xyz;
    let _e425 = global_25[3u];
    let _e428 = global_7.member[3u];
    let _e432 = global_26;
    let _e434 = (((_e417 * _e419.xyz) * _e422) * _e432.xyz);
    let _e436 = global_26[3u];
    let _e440 = global_7.member_1[0u];
    phi_9497_ = _e434;
    if (_e440 > 0.5f) {
        let _e442 = global_16;
        let _e445 = floor((_e442.xz * vec2<f32>(0.5f, 0.5f)));
        let _e449 = abs((_e445.x + _e445.y));
        phi_9497_ = (_e434 * select(0.75f, 1f, ((_e449 - (floor((_e449 / 2f)) * 2f)) < 0.5f)));
    }
    let _e458 = phi_9497_;
    let _e461 = global_7.member_3[3u];
    phi_10293_ = vec2<f32>(0f, 0f);
    phi_10234_ = 0f;
    phi_9779_ = _e458;
    if (_e461 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e466 = global_7.member_2[3u];
                let _e468 = vec4<f32>(_e466, _e461, 0f, 0f).xyy;
                let _e470 = floor((_e468 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e472 = (_e468 - (_e470 * 65536f));
                let _e474 = floor((_e472 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e476 = (_e472 - (_e474 * 256f));
                let _e488 = (_e470.y - 128f);
                let _e495 = (floor((_e488 * 0.03125f)) * 0.33333334f);
                let _e499 = global_8;
                let _e500 = normalize(_e499);
                let _e501 = global_9;
                let _e502 = _e501.xyz;
                let _e503 = dot(_e500, _e502);
                let _e509 = ((_e503 / max(length((_e502 - (_e500 * _e503))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e476.x, _e474.x, _e470.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_42 = (vec2<f32>(_e476.y, _e474.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e509) < -2f) {
                    phi_9495_ = 0f;
                    break;
                }
                let _e512 = global_10;
                let _e513 = (_e512 * (4f * exp2(((_e488 - (floor((_e488 / 32f)) * 32f)) * 0.33333334f))));
                let _e514 = floor(_e513);
                let _e515 = (_e513 - _e514);
                let _e519 = ((_e515 * _e515) * (vec3<f32>(3f, 3f, 3f) - (_e515 * 2f)));
                let _e521 = bitcast<vec3<u32>>(vec3<i32>(_e514));
                let _e530 = ((((_e521.x * 1597334677u) ^ (_e521.y * 3812015801u)) ^ (_e521.z * 2798796415u)) * 1597334677u);
                let _e539 = bitcast<vec3<u32>>(vec3<i32>((_e514 + vec3<f32>(1f, 0f, 0f))));
                let _e548 = ((((_e539.x * 1597334677u) ^ (_e539.y * 3812015801u)) ^ (_e539.z * 2798796415u)) * 1597334677u);
                let _e559 = bitcast<vec3<u32>>(vec3<i32>((_e514 + vec3<f32>(0f, 1f, 0f))));
                let _e568 = ((((_e559.x * 1597334677u) ^ (_e559.y * 3812015801u)) ^ (_e559.z * 2798796415u)) * 1597334677u);
                let _e577 = bitcast<vec3<u32>>(vec3<i32>((_e514 + vec3<f32>(1f, 1f, 0f))));
                let _e586 = ((((_e577.x * 1597334677u) ^ (_e577.y * 3812015801u)) ^ (_e577.z * 2798796415u)) * 1597334677u);
                let _e598 = bitcast<vec3<u32>>(vec3<i32>((_e514 + vec3<f32>(0f, 0f, 1f))));
                let _e607 = ((((_e598.x * 1597334677u) ^ (_e598.y * 3812015801u)) ^ (_e598.z * 2798796415u)) * 1597334677u);
                let _e616 = bitcast<vec3<u32>>(vec3<i32>((_e514 + vec3<f32>(1f, 0f, 1f))));
                let _e625 = ((((_e616.x * 1597334677u) ^ (_e616.y * 3812015801u)) ^ (_e616.z * 2798796415u)) * 1597334677u);
                let _e635 = bitcast<vec3<u32>>(vec3<i32>((_e514 + vec3<f32>(0f, 1f, 1f))));
                let _e644 = ((((_e635.x * 1597334677u) ^ (_e635.y * 3812015801u)) ^ (_e635.z * 2798796415u)) * 1597334677u);
                let _e653 = bitcast<vec3<u32>>(vec3<i32>((_e514 + vec3<f32>(1f, 1f, 1f))));
                let _e662 = ((((_e653.x * 1597334677u) ^ (_e653.y * 3812015801u)) ^ (_e653.z * 2798796415u)) * 1597334677u);
                let _e675 = ((_e513 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e676 = floor(_e675);
                let _e677 = (_e675 - _e676);
                let _e681 = ((_e677 * _e677) * (vec3<f32>(3f, 3f, 3f) - (_e677 * 2f)));
                let _e683 = bitcast<vec3<u32>>(vec3<i32>(_e676));
                let _e692 = ((((_e683.x * 1597334677u) ^ (_e683.y * 3812015801u)) ^ (_e683.z * 2798796415u)) * 1597334677u);
                let _e701 = bitcast<vec3<u32>>(vec3<i32>((_e676 + vec3<f32>(1f, 0f, 0f))));
                let _e710 = ((((_e701.x * 1597334677u) ^ (_e701.y * 3812015801u)) ^ (_e701.z * 2798796415u)) * 1597334677u);
                let _e721 = bitcast<vec3<u32>>(vec3<i32>((_e676 + vec3<f32>(0f, 1f, 0f))));
                let _e730 = ((((_e721.x * 1597334677u) ^ (_e721.y * 3812015801u)) ^ (_e721.z * 2798796415u)) * 1597334677u);
                let _e739 = bitcast<vec3<u32>>(vec3<i32>((_e676 + vec3<f32>(1f, 1f, 0f))));
                let _e748 = ((((_e739.x * 1597334677u) ^ (_e739.y * 3812015801u)) ^ (_e739.z * 2798796415u)) * 1597334677u);
                let _e760 = bitcast<vec3<u32>>(vec3<i32>((_e676 + vec3<f32>(0f, 0f, 1f))));
                let _e769 = ((((_e760.x * 1597334677u) ^ (_e760.y * 3812015801u)) ^ (_e760.z * 2798796415u)) * 1597334677u);
                let _e778 = bitcast<vec3<u32>>(vec3<i32>((_e676 + vec3<f32>(1f, 0f, 1f))));
                let _e787 = ((((_e778.x * 1597334677u) ^ (_e778.y * 3812015801u)) ^ (_e778.z * 2798796415u)) * 1597334677u);
                let _e797 = bitcast<vec3<u32>>(vec3<i32>((_e676 + vec3<f32>(0f, 1f, 1f))));
                let _e806 = ((((_e797.x * 1597334677u) ^ (_e797.y * 3812015801u)) ^ (_e797.z * 2798796415u)) * 1597334677u);
                let _e815 = bitcast<vec3<u32>>(vec3<i32>((_e676 + vec3<f32>(1f, 1f, 1f))));
                let _e824 = ((((_e815.x * 1597334677u) ^ (_e815.y * 3812015801u)) ^ (_e815.z * 2798796415u)) * 1597334677u);
                let _e837 = mix(0.45f, 0.05f, _e495);
                phi_9495_ = smoothstep(-(_e837), _e837, ((_e509 + -24.45f) + ((((mix(mix(mix((f32(((_e530 ^ (_e530 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e548 ^ (_e548 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e519.x), mix((f32(((_e568 ^ (_e568 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e586 ^ (_e586 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e519.x), _e519.y), mix(mix((f32(((_e607 ^ (_e607 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e625 ^ (_e625 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e519.x), mix((f32(((_e644 ^ (_e644 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e662 ^ (_e662 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e519.x), _e519.y), _e519.z) * 0.65f) + (mix(mix(mix((f32(((_e692 ^ (_e692 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e710 ^ (_e710 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e681.x), mix((f32(((_e730 ^ (_e730 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e748 ^ (_e748 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e681.x), _e681.y), mix(mix((f32(((_e769 ^ (_e769 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e787 ^ (_e787 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e681.x), mix((f32(((_e806 ^ (_e806 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e824 ^ (_e824 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e681.x), _e681.y), _e681.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e495))));
                break;
            }
        }
        let _e846 = phi_9495_;
        let _e848 = local_22;
        let _e3596 = local_42;
        phi_10293_ = _e3596;
        phi_10234_ = _e846;
        phi_9779_ = mix(_e458, ((_e417 * _e848) * mix(vec3<f32>(1f, 1f, 1f), (_e422 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e846));
    }
    let _e856 = phi_10293_;
    let _e858 = phi_10234_;
    let _e860 = phi_9779_;
    let _e861 = global_8;
    let _e862 = normalize(_e861);
    let _e865 = global_7.member_6[3u];
    let _e866 = (_e865 < -0.5f);
    phi_10132_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_9509_ = _e413;
    phi_9501_ = _e862;
    if _e866 {
        let _e867 = textureSample(global_22, global_4, _e243);
        let _e868 = global_9;
        let _e869 = _e868.xyz;
        let _e872 = (_e869 - (_e862 * dot(_e862, _e869)));
        phi_9500_ = _e862;
        if (dot(_e872, _e872) > 0.000000000001f) {
            let _e875 = normalize(_e872);
            let _e878 = global_9[3u];
            phi_9500_ = normalize((((_e875 * ((_e867.x * 2f) - 1f)) + ((cross(_e862, _e875) * select(1f, -1f, (_e878 < 0f))) * ((_e867.y * 2f) - 1f))) + (_e862 * ((_e867.z * 2f) - 1f))));
        }
        let _e898 = phi_9500_;
        phi_9527_ = _e413;
        if _e261 {
            let _e899 = global_11;
            let _e900 = global_12;
            let _e901 = global_13;
            phi_9527_ = normalize((transpose(mat3x3<f32>(_e899, _e900, _e901)) * _e898));
        }
        let _e907 = phi_9527_;
        phi_10132_ = _e867;
        phi_9509_ = _e907;
        phi_9501_ = _e898;
    }
    let _e909 = phi_10132_;
    let _e911 = phi_9509_;
    let _e913 = phi_9501_;
    let _e916 = global_7.member_6[1u];
    let _e917 = (_e916 > 0.5f);
    if (_e917 && _e261) {
        let _e921 = global_7.member_7[1u];
        let _e924 = ((_e921 > 0.5f) && (_e921 < 1.5f));
        let _e926 = sign((_e911 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_9633_ = vec3<f32>(0f, 0f, 0f);
        if (_e411.x > 0f) {
            let _e929 = vec3(_e924);
            let _e930 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e929);
            let _e931 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e929);
            let _e933 = vec3<f32>(_e926.x, 0f, 0f);
            let _e936 = textureSampleGrad(global_14, global_4, _e409, _e407.xy, _e407.zw);
            let _e939 = global_7.member_6[2u];
            if (_e939 > 0.5f) {
                if (_e939 > 1.5f) {
                    phi_9582_ = _e936.xw;
                } else {
                    phi_9582_ = _e936.xy;
                }
                let _e945 = phi_9582_;
                let _e947 = ((_e945 * 2f) - vec2<f32>(1f, 1f));
                phi_9583_ = vec3<f32>(_e947.x, _e947.y, sqrt(clamp((1f - dot(_e947, _e947)), 0f, 1f)));
            } else {
                phi_9583_ = ((_e936.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e959 = phi_9583_;
            let _e962 = global_7.member_4[2u];
            let _e964 = (_e959.xy * _e962);
            let _e969 = vec3<f32>(_e964.x, _e959.y, _e959.z);
            let _e979 = (vec3<f32>(dot(_e911, _e930), dot(_e911, _e931), dot(_e911, _e933)) + vec3<f32>(0f, 0f, 1f));
            let _e980 = (vec3<f32>(_e969.x, _e964.y, _e969.z) * vec3<f32>(-1f, -1f, 1f));
            let _e986 = (((_e979 * dot(_e979, _e980)) / vec3(_e979.z)) - _e980);
            phi_9633_ = ((((_e930 * _e986.x) + (_e931 * _e986.y)) + (_e933 * _e986.z)) * _e411.x);
        }
        let _e997 = phi_9633_;
        phi_9682_ = _e997;
        if (_e411.y > 0f) {
            let _e1001 = vec3((_e921 > 1.5f));
            let _e1002 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1001);
            let _e1003 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1001);
            let _e1005 = vec3<f32>(0f, _e926.y, 0f);
            let _e1008 = textureSampleGrad(global_14, global_4, _e405, _e403.xy, _e403.zw);
            let _e1011 = global_7.member_6[2u];
            if (_e1011 > 0.5f) {
                if (_e1011 > 1.5f) {
                    phi_9626_ = _e1008.xw;
                } else {
                    phi_9626_ = _e1008.xy;
                }
                let _e1017 = phi_9626_;
                let _e1019 = ((_e1017 * 2f) - vec2<f32>(1f, 1f));
                phi_9627_ = vec3<f32>(_e1019.x, _e1019.y, sqrt(clamp((1f - dot(_e1019, _e1019)), 0f, 1f)));
            } else {
                phi_9627_ = ((_e1008.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1031 = phi_9627_;
            let _e1034 = global_7.member_4[2u];
            let _e1036 = (_e1031.xy * _e1034);
            let _e1041 = vec3<f32>(_e1036.x, _e1031.y, _e1031.z);
            let _e1051 = (vec3<f32>(dot(_e911, _e1002), dot(_e911, _e1003), dot(_e911, _e1005)) + vec3<f32>(0f, 0f, 1f));
            let _e1052 = (vec3<f32>(_e1041.x, _e1036.y, _e1041.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1058 = (((_e1051 * dot(_e1051, _e1052)) / vec3(_e1051.z)) - _e1052);
            phi_9682_ = (_e997 + ((((_e1002 * _e1058.x) + (_e1003 * _e1058.y)) + (_e1005 * _e1058.z)) * _e411.y));
        }
        let _e1070 = phi_9682_;
        phi_9683_ = _e1070;
        if (_e411.z > 0f) {
            let _e1073 = vec3(_e924);
            let _e1074 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1073);
            let _e1075 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1073);
            let _e1077 = vec3<f32>(0f, 0f, _e926.z);
            let _e1080 = textureSampleGrad(global_14, global_4, _e401, _e399.xy, _e399.zw);
            let _e1083 = global_7.member_6[2u];
            if (_e1083 > 0.5f) {
                if (_e1083 > 1.5f) {
                    phi_9675_ = _e1080.xw;
                } else {
                    phi_9675_ = _e1080.xy;
                }
                let _e1089 = phi_9675_;
                let _e1091 = ((_e1089 * 2f) - vec2<f32>(1f, 1f));
                phi_9676_ = vec3<f32>(_e1091.x, _e1091.y, sqrt(clamp((1f - dot(_e1091, _e1091)), 0f, 1f)));
            } else {
                phi_9676_ = ((_e1080.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1103 = phi_9676_;
            let _e1106 = global_7.member_4[2u];
            let _e1108 = (_e1103.xy * _e1106);
            let _e1113 = vec3<f32>(_e1108.x, _e1103.y, _e1103.z);
            let _e1123 = (vec3<f32>(dot(_e911, _e1074), dot(_e911, _e1075), dot(_e911, _e1077)) + vec3<f32>(0f, 0f, 1f));
            let _e1124 = (vec3<f32>(_e1113.x, _e1108.y, _e1113.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1130 = (((_e1123 * dot(_e1123, _e1124)) / vec3(_e1123.z)) - _e1124);
            phi_9683_ = (_e1070 + ((((_e1074 * _e1130.x) + (_e1075 * _e1130.y)) + (_e1077 * _e1130.z)) * _e411.z));
        }
        let _e1142 = phi_9683_;
        let _e1143 = global_11;
        let _e1144 = global_12;
        let _e1145 = global_13;
        let _e1148 = cross(_e1143, _e1144);
        phi_9687_ = normalize(((mat3x3<f32>(cross(_e1144, _e1145), cross(_e1145, _e1143), _e1148) * _e1142) * select(1f, -1f, (dot(_e1148, _e1145) < 0f))));
    } else {
        phi_9688_ = _e913;
        if _e917 {
            let _e1156 = global_9;
            let _e1157 = _e1156.xyz;
            let _e1160 = (_e1157 - (_e913 * dot(_e913, _e1157)));
            phi_9689_ = _e913;
            if (dot(_e1160, _e1160) > 0.000000000001f) {
                let _e1163 = normalize(_e1160);
                let _e1166 = global_9[3u];
                let _e1170 = textureSample(global_14, global_4, _e257);
                let _e1173 = global_7.member_6[2u];
                if (_e1173 > 0.5f) {
                    if (_e1173 > 1.5f) {
                        phi_9503_ = _e1170.xw;
                    } else {
                        phi_9503_ = _e1170.xy;
                    }
                    let _e1179 = phi_9503_;
                    let _e1181 = ((_e1179 * 2f) - vec2<f32>(1f, 1f));
                    phi_9504_ = vec3<f32>(_e1181.x, _e1181.y, sqrt(clamp((1f - dot(_e1181, _e1181)), 0f, 1f)));
                } else {
                    phi_9504_ = ((_e1170.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1193 = phi_9504_;
                let _e1196 = global_7.member_4[2u];
                let _e1198 = (_e1193.xy * _e1196);
                phi_9689_ = normalize((((_e1163 * _e1198.x) + ((cross(_e913, _e1163) * select(1f, -1f, (_e1166 < 0f))) * _e1198.y)) + (_e913 * _e1193.z)));
            }
            let _e1209 = phi_9689_;
            phi_9688_ = _e1209;
        }
        let _e1211 = phi_9688_;
        phi_9687_ = _e1211;
    }
    let _e1213 = phi_9687_;
    let _e1216 = global_7.member_5[3u];
    let _e1217 = (_e1216 > 0.5f);
    if _e1217 {
        let _e1220 = global_7.member_1[2u];
        phi_9684_ = clamp(_e1220, 0f, 1f);
    } else {
        phi_9684_ = 0f;
    }
    let _e1223 = phi_9684_;
    phi_3007_ = _e1217;
    if _e1217 {
        let _e1224 = global_27;
        phi_3007_ = !(_e1224);
    }
    let _e1227 = phi_3007_;
    phi_10364_ = _e1213;
    if (_e1227 && (_e1223 <= 0f)) {
        phi_10364_ = -(_e1213);
    }
    let _e1232 = phi_10364_;
    let _e1234 = global.member_4;
    let _e1236 = normalize(_e1234.xyz);
    let _e1238 = global.member_6;
    let _e1239 = _e1238.xyz;
    let _e1240 = global_16;
    let _e1241 = (_e1239 - _e1240);
    let _e1242 = normalize(_e1241);
    let _e1244 = normalize((_e1236 + _e1242));
    let _e1245 = global_27;
    let _e1247 = (_e862 * select(-1f, 1f, _e1245));
    let _e1249 = global_28[0u];
    let _e1250 = (_e1249 > 0.5f);
    let _e1253 = global.member_5[3u];
    phi_10411_ = 1f;
    phi_10345_ = _e860;
    if ((_e1253 > 0.5f) && _e1250) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1259 = global.member_21[0u];
                let _e1260 = i32(_e1259);
                let _e1262 = global.member_20;
                let _e1267 = global.member_20[3u];
                let _e1268 = (dot(_e1262.xyz, _e1240) + _e1267);
                phi_9690_ = 0i;
                loop {
                    let _e1270 = phi_9690_;
                    local_23 = _e1270;
                    local_24 = _e1270;
                    local_25 = _e1270;
                    local_26 = _e1270;
                    local_27 = _e1270;
                    local_28 = _e1270;
                    local_30 = _e1270;
                    local_31 = _e1270;
                    local_32 = _e1270;
                    let _e1272 = (_e1270 < (_e1260 - 1i));
                    phi_5482_ = _e1272;
                    if _e1272 {
                        let _e1275 = global.member_16[_e1270];
                        phi_5482_ = (_e1268 > _e1275);
                    }
                    let _e1278 = phi_5482_;
                    if _e1278 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_9690_ = (_e1270 + 1i);
                    }
                }
                let _e1282 = local_23;
                let _e1284 = global.member_16[_e1282];
                if (_e1268 > _e1284) {
                    phi_9746_ = vec3<f32>(1f, 1f, 1f);
                    phi_9745_ = 1f;
                    break;
                }
                let _e1288 = local_24;
                let _e1290 = global.member_18[_e1288];
                let _e1292 = (_e1240 + (_e1247 * _e1290));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1296 = local_25;
                        let _e1298 = global.member_14[_e1296];
                        let _e1303 = (_e1298 * vec4<f32>(_e1292.x, _e1292.y, _e1292.z, 1f));
                        let _e1305 = (_e1303.x < 0f);
                        phi_5595_ = _e1305;
                        if !(_e1305) {
                            phi_5595_ = (_e1303.x > 1f);
                        }
                        let _e1309 = phi_5595_;
                        phi_5602_ = _e1309;
                        if !(_e1309) {
                            phi_5602_ = (_e1303.y < 0f);
                        }
                        let _e1314 = phi_5602_;
                        phi_5609_ = _e1314;
                        if !(_e1314) {
                            phi_5609_ = (_e1303.y > 1f);
                        }
                        let _e1319 = phi_5609_;
                        if _e1319 {
                            phi_9703_ = 1f;
                            break;
                        }
                        let _e1321 = local_26;
                        let _e1325 = local_27;
                        let _e1331 = global.member_23;
                        let _e1332 = _e1331.xy;
                        let _e1333 = (vec2<f32>(f32((_e1321 & 1i)), f32((_e1325 >> bitcast<u32>(1i)))) * _e1332);
                        let _e1338 = local_28;
                        let _e1340 = global.member_19[_e1338];
                        let _e1341 = (min(_e1303.z, 1f) - _e1340);
                        let _e1344 = global.member_22;
                        let _e1345 = _e1344.xy;
                        let _e1346 = (_e1345 * 0.5f);
                        let _e1348 = (_e1333 + (_e1303.xy * _e1332));
                        let _e1349 = (_e1333 + _e1346);
                        let _e1351 = ((_e1333 + _e1332) - _e1346);
                        let _e1356 = vec4<f32>(_e1349.x, _e1349.y, _e1351.x, _e1351.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1360 = global.member_22[2u];
                                let _e1361 = i32(_e1360);
                                if (_e1361 <= 0i) {
                                    let _e1365 = clamp(_e1348, _e1356.xy, _e1356.zw);
                                    let _e1370 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1365.x, _e1365.y, _e1341).xy, _e1341);
                                    phi_9702_ = _e1370;
                                    break;
                                }
                                let _e1372 = ((_e1348 / _e1345) + vec2<f32>(0.5f, 0.5f));
                                let _e1373 = floor(_e1372);
                                let _e1374 = (_e1372 - _e1373);
                                let _e1376 = (_e1361 == 1i);
                                if _e1376 {
                                    let _e1377 = (_e1374 * 2f);
                                    local_18[0i] = (vec2<f32>(3f, 3f) - _e1377);
                                    local_18[1i] = (vec2<f32>(1f, 1f) + _e1377);
                                    let _e1383 = local_18[0i];
                                    local_19[0i] = (((vec2<f32>(2f, 2f) - _e1374) / _e1383) - vec2<f32>(1f, 1f));
                                    let _e1387 = local_18[1i];
                                    local_19[1i] = ((_e1374 / _e1387) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1391 = (_e1374 * 3f);
                                    local_18[0i] = (vec2<f32>(4f, 4f) - _e1391);
                                    local_18[1i] = vec2<f32>(7f, 7f);
                                    local_18[2i] = (vec2<f32>(1f, 1f) + _e1391);
                                    let _e1399 = local_18[0i];
                                    local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1374 * 2f)) / _e1399) - vec2<f32>(2f, 2f));
                                    let _e1404 = local_18[1i];
                                    local_19[1i] = ((vec2<f32>(3f, 3f) + _e1374) / _e1404);
                                    let _e1407 = local_18[2i];
                                    local_19[2i] = ((_e1374 / _e1407) + vec2<f32>(2f, 2f));
                                }
                                let _e1412 = select(3i, 2i, _e1376);
                                phi_9695_ = 0f;
                                phi_9692_ = 0i;
                                loop {
                                    let _e1414 = phi_9695_;
                                    let _e1416 = phi_9692_;
                                    local_29 = _e1414;
                                    if (_e1416 < _e1412) {
                                        phi_9701_ = _e1414;
                                        phi_9698_ = 0i;
                                        loop {
                                            let _e1419 = phi_9701_;
                                            let _e1421 = phi_9698_;
                                            local_43 = _e1419;
                                            if (_e1421 < _e1412) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1425 = local_19[_e1421][0u];
                                                let _e1428 = local_19[_e1416][1u];
                                                let _e1434 = clamp((_e1345 * ((_e1373 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1425, _e1428))), _e1356.xy, _e1356.zw);
                                                let _e1437 = local_18[_e1421][0u];
                                                let _e1440 = local_18[_e1416][1u];
                                                let _e1446 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1434.x, _e1434.y, _e1341).xy, _e1341);
                                                phi_9701_ = (_e1419 + ((_e1437 * _e1440) * _e1446));
                                                phi_9698_ = (_e1421 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e3634 = local_43;
                                        phi_9695_ = _e3634;
                                        phi_9692_ = (_e1416 + 1i);
                                    }
                                }
                                let _e1452 = local_29;
                                phi_9702_ = (_e1452 * select(0.0069444445f, 0.0625f, _e1376));
                                break;
                            }
                        }
                        let _e1455 = phi_9702_;
                        phi_9703_ = _e1455;
                        break;
                    }
                }
                let _e1457 = phi_9703_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1459 = local_30;
                let _e1461 = local_20[_e1459];
                let _e1464 = local_31;
                let _e1466 = global.member_17[_e1464];
                phi_9743_ = _e1457;
                phi_9740_ = _e1461;
                if (_e1268 > _e1466) {
                    let _e1470 = ((_e1268 - _e1466) / (_e1284 - _e1466));
                    let _e1472 = local_32;
                    let _e1473 = (_e1472 + 1i);
                    if (_e1473 < _e1260) {
                        let _e1477 = global.member_18[_e1473];
                        let _e1479 = (_e1240 + (_e1247 * _e1477));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1483 = global.member_14[_e1473];
                                let _e1488 = (_e1483 * vec4<f32>(_e1479.x, _e1479.y, _e1479.z, 1f));
                                let _e1490 = (_e1488.x < 0f);
                                phi_5882_ = _e1490;
                                if !(_e1490) {
                                    phi_5882_ = (_e1488.x > 1f);
                                }
                                let _e1494 = phi_5882_;
                                phi_5889_ = _e1494;
                                if !(_e1494) {
                                    phi_5889_ = (_e1488.y < 0f);
                                }
                                let _e1499 = phi_5889_;
                                phi_5896_ = _e1499;
                                if !(_e1499) {
                                    phi_5896_ = (_e1488.y > 1f);
                                }
                                let _e1504 = phi_5896_;
                                if _e1504 {
                                    phi_9723_ = 1f;
                                    break;
                                }
                                let _e1512 = global.member_23;
                                let _e1513 = _e1512.xy;
                                let _e1514 = (vec2<f32>(f32((_e1473 & 1i)), f32((_e1473 >> bitcast<u32>(1i)))) * _e1513);
                                let _e1519 = global.member_19[_e1473];
                                let _e1520 = (min(_e1488.z, 1f) - _e1519);
                                let _e1523 = global.member_22;
                                let _e1524 = _e1523.xy;
                                let _e1525 = (_e1524 * 0.5f);
                                let _e1527 = (_e1514 + (_e1488.xy * _e1513));
                                let _e1528 = (_e1514 + _e1525);
                                let _e1530 = ((_e1514 + _e1513) - _e1525);
                                let _e1535 = vec4<f32>(_e1528.x, _e1528.y, _e1530.x, _e1530.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1539 = global.member_22[2u];
                                        let _e1540 = i32(_e1539);
                                        if (_e1540 <= 0i) {
                                            let _e1544 = clamp(_e1527, _e1535.xy, _e1535.zw);
                                            let _e1549 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1544.x, _e1544.y, _e1520).xy, _e1520);
                                            phi_9722_ = _e1549;
                                            break;
                                        }
                                        let _e1551 = ((_e1527 / _e1524) + vec2<f32>(0.5f, 0.5f));
                                        let _e1552 = floor(_e1551);
                                        let _e1553 = (_e1551 - _e1552);
                                        let _e1555 = (_e1540 == 1i);
                                        if _e1555 {
                                            let _e1556 = (_e1553 * 2f);
                                            local_16[0i] = (vec2<f32>(3f, 3f) - _e1556);
                                            local_16[1i] = (vec2<f32>(1f, 1f) + _e1556);
                                            let _e1562 = local_16[0i];
                                            local_17[0i] = (((vec2<f32>(2f, 2f) - _e1553) / _e1562) - vec2<f32>(1f, 1f));
                                            let _e1566 = local_16[1i];
                                            local_17[1i] = ((_e1553 / _e1566) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1570 = (_e1553 * 3f);
                                            local_16[0i] = (vec2<f32>(4f, 4f) - _e1570);
                                            local_16[1i] = vec2<f32>(7f, 7f);
                                            local_16[2i] = (vec2<f32>(1f, 1f) + _e1570);
                                            let _e1578 = local_16[0i];
                                            local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1553 * 2f)) / _e1578) - vec2<f32>(2f, 2f));
                                            let _e1583 = local_16[1i];
                                            local_17[1i] = ((vec2<f32>(3f, 3f) + _e1553) / _e1583);
                                            let _e1586 = local_16[2i];
                                            local_17[2i] = ((_e1553 / _e1586) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1591 = select(3i, 2i, _e1555);
                                        phi_9715_ = 0f;
                                        phi_9712_ = 0i;
                                        loop {
                                            let _e1593 = phi_9715_;
                                            let _e1595 = phi_9712_;
                                            local_33 = _e1593;
                                            if (_e1595 < _e1591) {
                                                phi_9721_ = _e1593;
                                                phi_9718_ = 0i;
                                                loop {
                                                    let _e1598 = phi_9721_;
                                                    let _e1600 = phi_9718_;
                                                    local_44 = _e1598;
                                                    if (_e1600 < _e1591) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1604 = local_17[_e1600][0u];
                                                        let _e1607 = local_17[_e1595][1u];
                                                        let _e1613 = clamp((_e1524 * ((_e1552 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1604, _e1607))), _e1535.xy, _e1535.zw);
                                                        let _e1616 = local_16[_e1600][0u];
                                                        let _e1619 = local_16[_e1595][1u];
                                                        let _e1625 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1613.x, _e1613.y, _e1520).xy, _e1520);
                                                        phi_9721_ = (_e1598 + ((_e1616 * _e1619) * _e1625));
                                                        phi_9718_ = (_e1600 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3649 = local_44;
                                                phi_9715_ = _e3649;
                                                phi_9712_ = (_e1595 + 1i);
                                            }
                                        }
                                        let _e1631 = local_33;
                                        phi_9722_ = (_e1631 * select(0.0069444445f, 0.0625f, _e1555));
                                        break;
                                    }
                                }
                                let _e1634 = phi_9722_;
                                phi_9723_ = _e1634;
                                break;
                            }
                        }
                        let _e1636 = phi_9723_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1639 = local_21[_e1473];
                        phi_9744_ = mix(_e1457, _e1636, _e1470);
                        phi_9741_ = mix(_e1461, _e1639, vec3(_e1470));
                    } else {
                        phi_9744_ = mix(_e1457, 1f, _e1470);
                        phi_9741_ = _e1461;
                    }
                    let _e1644 = phi_9744_;
                    let _e1646 = phi_9741_;
                    phi_9743_ = _e1644;
                    phi_9740_ = _e1646;
                }
                let _e1648 = phi_9743_;
                let _e1650 = phi_9740_;
                let _e1653 = global.member_22[3u];
                phi_9746_ = select(vec3<f32>(1f, 1f, 1f), _e1650, vec3((_e1653 > 0.5f)));
                phi_9745_ = _e1648;
                break;
            }
        }
        let _e1658 = phi_9746_;
        let _e1660 = phi_9745_;
        phi_10411_ = _e1660;
        phi_10345_ = (_e860 * _e1658);
    }
    let _e1663 = phi_10411_;
    let _e1665 = phi_10345_;
    let _e1667 = global.member_5;
    let _e1671 = global.member_4[3u];
    let _e1672 = (_e1667.xyz * _e1671);
    let _e1673 = (_e865 > 0.5f);
    if _e1673 {
        phi_10079_ = 1f;
    } else {
        let _e1676 = global_7.member_4[3u];
        if _e261 {
            phi_10002_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e411.x > 0f) {
                let _e1681 = textureSampleGrad(global_22, global_4, _e409, _e407.xy, _e407.zw);
                phi_10002_ = (_e1681 * _e411.x);
            }
            let _e1684 = phi_10002_;
            phi_10076_ = _e1684;
            if (_e411.y > 0f) {
                let _e1689 = textureSampleGrad(global_22, global_4, _e405, _e403.xy, _e403.zw);
                phi_10076_ = (_e1684 + (_e1689 * _e411.y));
            }
            let _e1693 = phi_10076_;
            phi_10077_ = _e1693;
            if (_e411.z > 0f) {
                let _e1698 = textureSampleGrad(global_22, global_4, _e401, _e399.xy, _e399.zw);
                phi_10077_ = (_e1693 + (_e1698 * _e411.z));
            }
            let _e1702 = phi_10077_;
            phi_10078_ = _e1702;
        } else {
            let _e1703 = textureSample(global_22, global_4, _e257);
            phi_10078_ = _e1703;
        }
        let _e1705 = phi_10078_;
        phi_10079_ = (1f + (_e1676 * (_e1705.x - 1f)));
    }
    let _e1711 = phi_10079_;
    phi_10171_ = _e1711;
    if _e866 {
        let _e1714 = global_7.member_4[3u];
        if _e261 {
            phi_10104_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e411.x > 0f) {
                let _e1719 = textureSampleGrad(global_29, global_4, _e409, _e407.xy, _e407.zw);
                phi_10104_ = (_e1719 * _e411.x);
            }
            let _e1722 = phi_10104_;
            phi_10116_ = _e1722;
            if (_e411.y > 0f) {
                let _e1727 = textureSampleGrad(global_29, global_4, _e405, _e403.xy, _e403.zw);
                phi_10116_ = (_e1722 + (_e1727 * _e411.y));
            }
            let _e1731 = phi_10116_;
            phi_10117_ = _e1731;
            if (_e411.z > 0f) {
                let _e1736 = textureSampleGrad(global_29, global_4, _e401, _e399.xy, _e399.zw);
                phi_10117_ = (_e1731 + (_e1736 * _e411.z));
            }
            let _e1740 = phi_10117_;
            phi_10118_ = _e1740;
        } else {
            let _e1741 = textureSample(global_29, global_4, _e257);
            phi_10118_ = _e1741;
        }
        let _e1743 = phi_10118_;
        phi_10171_ = ((1f + (_e1714 * (_e1743.x - 1f))) * _e909.w);
    }
    let _e1751 = phi_10171_;
    let _e1753 = global_9[3u];
    let _e1754 = abs(_e1753);
    phi_10513_ = _e1751;
    if (_e1754 > 0f) {
        phi_10513_ = (_e1751 * min(_e1754, 1f));
    }
    let _e1759 = phi_10513_;
    if !(_e1217) {
        let _e1761 = dot(_e1232, _e1236);
        let _e1768 = global_7.member_1[3u];
        let _e1772 = global_7.member_1[2u];
        let _e1779 = global.member_29[0u];
        if (_e1779 > 0.5f) {
            let _e1782 = global.member_29;
            let _e1789 = ((_e1782.z * _e1232.x) - (_e1782.w * _e1232.z));
            let _e1793 = ((_e1782.w * _e1232.x) + (_e1782.z * _e1232.z));
            let _e1797 = (1.092548f * _e1789);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1232.y), (0.488603f * _e1793), (0.488603f * _e1789), (_e1797 * _e1232.y), ((1.092548f * _e1232.y) * _e1793), (0.315392f * (((3f * _e1793) * _e1793) - 1f)), (_e1797 * _e1793), (0.546274f * ((_e1789 * _e1789) - (_e1232.y * _e1232.y))));
            phi_10662_ = vec3<f32>(0f, 0f, 0f);
            phi_10661_ = 0i;
            loop {
                let _e1812 = phi_10662_;
                let _e1814 = phi_10661_;
                local_34 = _e1812;
                if (_e1814 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1818 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e1814, 0i)), 0i);
                    let _e1821 = local_15[_e1814];
                    phi_10662_ = (_e1812 + (_e1818.xyz * _e1821));
                    phi_10661_ = (_e1814 + 1i);
                }
            }
            let _e1826 = local_34;
            let _e1830 = global.member_29[1u];
            phi_10663_ = (max(_e1826, vec3<f32>(0f, 0f, 0f)) * _e1830);
        } else {
            let _e1833 = global.member_9;
            let _e1836 = global.member_8;
            let _e1845 = global.member_8[3u];
            phi_10663_ = (mix(_e1833.xyz, _e1836.xyz, vec3(((_e1232.y * 0.5f) + 0.5f))) * _e1845);
        }
        let _e1848 = phi_10663_;
        let _e1854 = ((_e1665 * ((_e1848 * _e1759) + ((_e1672 * max(_e1761, 0f)) * _e1663))) + ((_e1672 * ((pow(max(dot(_e1232, _e1244), 0f), _e1768) * _e1772) * step(0f, _e1761))) * _e1663));
        let _e1857 = global.member_13[3u];
        phi_10672_ = _e1854;
        if (_e1857 > 0.5f) {
            let _e1860 = global.member_11;
            let _e1865 = global.member_11[3u];
            let _e1867 = global_19;
            let _e1870 = global.member_12;
            let _e1875 = global.member_13;
            let _e1878 = clamp(floor((_e1867.xy * _e1870.xy)), vec2<f32>(0f, 0f), (_e1875.xy - vec2<f32>(1f, 1f)));
            let _e1883 = global.member_12[2u];
            let _e1887 = global.member_12[3u];
            let _e1892 = global.member_13[2u];
            let _e1897 = global.member_13[1u];
            let _e1903 = global.member_13[0u];
            let _e1907 = u32(((((clamp(floor(((log2(max((dot(_e1860.xyz, _e1240) + _e1865), 0.000001f)) * _e1883) + _e1887)), 0f, (_e1892 - 1f)) * _e1897) + _e1878.y) * _e1903) + _e1878.x));
            let _e1914 = global_20.member[(_e1907 >> bitcast<u32>(2i))][(_e1907 & 3u)];
            let _e1915 = (_e1914 & 65535u);
            phi_10673_ = _e1854;
            phi_10670_ = _e1915;
            loop {
                let _e1919 = phi_10673_;
                let _e1921 = phi_10670_;
                local_48 = _e1919;
                if (_e1921 < (_e1915 + (_e1914 >> bitcast<u32>(16i)))) {
                    let _e1924 = (_e1921 / 3u);
                    let _e1931 = global_21.member[(_e1924 >> bitcast<u32>(2i))][(_e1924 & 3u)];
                    let _e1937 = ((_e1931 >> bitcast<u32>(((_e1921 - (_e1924 * 3u)) * 10u))) & 1023u);
                    let _e1940 = global_15.member[_e1937];
                    let _e1942 = (_e1940.xyz - _e1240);
                    let _e1943 = dot(_e1942, _e1942);
                    let _e1945 = (_e1943 * _e1940.w);
                    let _e1948 = clamp((1f - (_e1945 * _e1945)), 0f, 1f);
                    let _e1951 = (_e1942 * inverseSqrt(max(_e1943, 0.00000001f)));
                    let _e1954 = global_17.member[_e1937];
                    let _e1957 = global_18.member[_e1937];
                    let _e1965 = clamp(((dot(-(_e1951), _e1957.xyz) * _e1954.w) + _e1957.w), 0f, 1f);
                    let _e1972 = (_e1954.xyz * ((((_e1948 * _e1948) * _e1965) * _e1965) / max(_e1943, 0.0001f)));
                    phi_10799_ = _e1972;
                    if _e1250 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1976 = global.member_21[2u];
                                let _e1977 = u32(_e1976);
                                if (_e1937 < _e1977) {
                                    let _e1981 = global.member_26[_e1937];
                                    let _e1984 = global.member_15[_e1937];
                                    let _e1993 = (_e1981.z * max((_e1984 * vec4<f32>(_e1240.x, _e1240.y, _e1240.z, 1f)).w, 0f));
                                    let _e1996 = global.member_25[0u];
                                    let _e2002 = global.member_25[1u];
                                    let _e2005 = ((_e1240 + (_e1247 * (_e1993 * _e1996))) + (_e1951 * (_e1993 * _e2002)));
                                    let _e2010 = (_e1984 * vec4<f32>(_e2005.x, _e2005.y, _e2005.z, 1f));
                                    if (_e2010.w <= 0f) {
                                        phi_10745_ = 1f;
                                        break;
                                    }
                                    let _e2015 = (_e2010.xyz / vec3(_e2010.w));
                                    let _e2017 = (_e2015.x < 0f);
                                    phi_6659_ = _e2017;
                                    if !(_e2017) {
                                        phi_6659_ = (_e2015.x > 1f);
                                    }
                                    let _e2021 = phi_6659_;
                                    phi_6666_ = _e2021;
                                    if !(_e2021) {
                                        phi_6666_ = (_e2015.y < 0f);
                                    }
                                    let _e2026 = phi_6666_;
                                    phi_6673_ = _e2026;
                                    if !(_e2026) {
                                        phi_6673_ = (_e2015.y > 1f);
                                    }
                                    let _e2031 = phi_6673_;
                                    phi_6680_ = _e2031;
                                    if !(_e2031) {
                                        phi_6680_ = (_e2015.z > 1f);
                                    }
                                    let _e2036 = phi_6680_;
                                    if _e2036 {
                                        phi_10745_ = 1f;
                                        break;
                                    }
                                    let _e2039 = _e1981.xy;
                                    let _e2041 = global.member_23;
                                    let _e2042 = _e2041.zw;
                                    let _e2044 = global.member_22;
                                    let _e2045 = _e2044.xy;
                                    let _e2046 = (_e2045 * 0.5f);
                                    let _e2048 = (_e2039 + (_e2015.xy * _e2042));
                                    let _e2049 = (_e2039 + _e2046);
                                    let _e2051 = ((_e2039 + _e2042) - _e2046);
                                    let _e2056 = vec4<f32>(_e2049.x, _e2049.y, _e2051.x, _e2051.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2060 = global.member_22[2u];
                                            let _e2061 = i32(_e2060);
                                            if (_e2061 <= 0i) {
                                                let _e2065 = clamp(_e2048, _e2056.xy, _e2056.zw);
                                                let _e2070 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2065.x, _e2065.y, _e2015.z).xy, _e2015.z);
                                                phi_10744_ = _e2070;
                                                break;
                                            }
                                            let _e2072 = ((_e2048 / _e2045) + vec2<f32>(0.5f, 0.5f));
                                            let _e2073 = floor(_e2072);
                                            let _e2074 = (_e2072 - _e2073);
                                            let _e2076 = (_e2061 == 1i);
                                            if _e2076 {
                                                let _e2077 = (_e2074 * 2f);
                                                local_11[0i] = (vec2<f32>(3f, 3f) - _e2077);
                                                local_11[1i] = (vec2<f32>(1f, 1f) + _e2077);
                                                let _e2083 = local_11[0i];
                                                local_12[0i] = (((vec2<f32>(2f, 2f) - _e2074) / _e2083) - vec2<f32>(1f, 1f));
                                                let _e2087 = local_11[1i];
                                                local_12[1i] = ((_e2074 / _e2087) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e2091 = (_e2074 * 3f);
                                                local_11[0i] = (vec2<f32>(4f, 4f) - _e2091);
                                                local_11[1i] = vec2<f32>(7f, 7f);
                                                local_11[2i] = (vec2<f32>(1f, 1f) + _e2091);
                                                let _e2099 = local_11[0i];
                                                local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2074 * 2f)) / _e2099) - vec2<f32>(2f, 2f));
                                                let _e2104 = local_11[1i];
                                                local_12[1i] = ((vec2<f32>(3f, 3f) + _e2074) / _e2104);
                                                let _e2107 = local_11[2i];
                                                local_12[2i] = ((_e2074 / _e2107) + vec2<f32>(2f, 2f));
                                            }
                                            let _e2112 = select(3i, 2i, _e2076);
                                            phi_10737_ = 0f;
                                            phi_10734_ = 0i;
                                            loop {
                                                let _e2114 = phi_10737_;
                                                let _e2116 = phi_10734_;
                                                local_35 = _e2114;
                                                if (_e2116 < _e2112) {
                                                    phi_10743_ = _e2114;
                                                    phi_10740_ = 0i;
                                                    loop {
                                                        let _e2119 = phi_10743_;
                                                        let _e2121 = phi_10740_;
                                                        local_46 = _e2119;
                                                        if (_e2121 < _e2112) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e2125 = local_12[_e2121][0u];
                                                            let _e2128 = local_12[_e2116][1u];
                                                            let _e2134 = clamp((_e2045 * ((_e2073 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2125, _e2128))), _e2056.xy, _e2056.zw);
                                                            let _e2137 = local_11[_e2121][0u];
                                                            let _e2140 = local_11[_e2116][1u];
                                                            let _e2146 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2134.x, _e2134.y, _e2015.z).xy, _e2015.z);
                                                            phi_10743_ = (_e2119 + ((_e2137 * _e2140) * _e2146));
                                                            phi_10740_ = (_e2121 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3689 = local_46;
                                                    phi_10737_ = _e3689;
                                                    phi_10734_ = (_e2116 + 1i);
                                                }
                                            }
                                            let _e2152 = local_35;
                                            phi_10744_ = (_e2152 * select(0.0069444445f, 0.0625f, _e2076));
                                            break;
                                        }
                                    }
                                    let _e2155 = phi_10744_;
                                    phi_10745_ = _e2155;
                                    break;
                                }
                                let _e2156 = (_e1937 - _e1977);
                                let _e2159 = global.member_21[3u];
                                if (_e2156 >= u32(_e2159)) {
                                    phi_10745_ = 1f;
                                    break;
                                }
                                let _e2164 = global.member_27[_e2156];
                                let _e2167 = global.member_28[_e2156];
                                let _e2169 = _e2164.xyz;
                                let _e2172 = (_e2164.w * length((_e1240 - _e2169)));
                                let _e2175 = global.member_25[0u];
                                let _e2181 = global.member_25[1u];
                                let _e2185 = (((_e1240 + (_e1247 * (_e2172 * _e2175))) + (_e1951 * (_e2172 * _e2181))) - _e2169);
                                let _e2186 = abs(_e2185);
                                let _e2189 = (_e2186.x >= _e2186.y);
                                phi_6750_ = _e2189;
                                if _e2189 {
                                    phi_6750_ = (_e2186.x >= _e2186.z);
                                }
                                let _e2193 = phi_6750_;
                                if _e2193 {
                                    phi_10721_ = select(1i, 0i, (_e2185.x > 0f));
                                    phi_10719_ = _e2186.x;
                                } else {
                                    let _e2198 = (_e2186.y >= _e2186.z);
                                    if _e2198 {
                                        phi_10722_ = select(3i, 2i, (_e2185.y > 0f));
                                    } else {
                                        phi_10722_ = select(5i, 4i, (_e2185.z > 0f));
                                    }
                                    let _e2206 = phi_10722_;
                                    phi_10721_ = _e2206;
                                    phi_10719_ = select(_e2186.z, _e2186.y, _e2198);
                                }
                                let _e2209 = phi_10721_;
                                let _e2211 = phi_10719_;
                                if (_e2211 <= 0f) {
                                    phi_10745_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2214 = local_13[_e2209];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2217 = local_14[_e2209];
                                let _e2222 = global.member_24[2u];
                                let _e2225 = (vec2<f32>(dot(_e2185, _e2214), dot(_e2185, _e2217)) / vec2((_e2211 * _e2222)));
                                let _e2229 = (_e2167.z + (_e2167.w / _e2211));
                                if (_e2229 > 1f) {
                                    phi_10745_ = 1f;
                                    break;
                                }
                                let _e2244 = global.member_24;
                                let _e2245 = _e2244.xy;
                                let _e2247 = (_e2167.xy + (vec2<f32>(f32((_e2209 - (i32(floor((f32(_e2209) / f32(3i)))) * 3i))), f32((_e2209 / 3i))) * _e2245));
                                let _e2256 = global.member_22;
                                let _e2257 = _e2256.xy;
                                let _e2258 = (_e2257 * 0.5f);
                                let _e2260 = (_e2247 + (vec2<f32>((0.5f + (0.5f * _e2225.x)), (0.5f - (0.5f * _e2225.y))) * _e2245));
                                let _e2261 = (_e2247 + _e2258);
                                let _e2263 = ((_e2247 + _e2245) - _e2258);
                                let _e2268 = vec4<f32>(_e2261.x, _e2261.y, _e2263.x, _e2263.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2272 = global.member_22[2u];
                                        let _e2273 = i32(_e2272);
                                        if (_e2273 <= 0i) {
                                            let _e2277 = clamp(_e2260, _e2268.xy, _e2268.zw);
                                            let _e2282 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2277.x, _e2277.y, _e2229).xy, _e2229);
                                            phi_10733_ = _e2282;
                                            break;
                                        }
                                        let _e2284 = ((_e2260 / _e2257) + vec2<f32>(0.5f, 0.5f));
                                        let _e2285 = floor(_e2284);
                                        let _e2286 = (_e2284 - _e2285);
                                        let _e2288 = (_e2273 == 1i);
                                        if _e2288 {
                                            let _e2289 = (_e2286 * 2f);
                                            local_9[0i] = (vec2<f32>(3f, 3f) - _e2289);
                                            local_9[1i] = (vec2<f32>(1f, 1f) + _e2289);
                                            let _e2295 = local_9[0i];
                                            local_10[0i] = (((vec2<f32>(2f, 2f) - _e2286) / _e2295) - vec2<f32>(1f, 1f));
                                            let _e2299 = local_9[1i];
                                            local_10[1i] = ((_e2286 / _e2299) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2303 = (_e2286 * 3f);
                                            local_9[0i] = (vec2<f32>(4f, 4f) - _e2303);
                                            local_9[1i] = vec2<f32>(7f, 7f);
                                            local_9[2i] = (vec2<f32>(1f, 1f) + _e2303);
                                            let _e2311 = local_9[0i];
                                            local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2286 * 2f)) / _e2311) - vec2<f32>(2f, 2f));
                                            let _e2316 = local_9[1i];
                                            local_10[1i] = ((vec2<f32>(3f, 3f) + _e2286) / _e2316);
                                            let _e2319 = local_9[2i];
                                            local_10[2i] = ((_e2286 / _e2319) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2324 = select(3i, 2i, _e2288);
                                        phi_10726_ = 0f;
                                        phi_10723_ = 0i;
                                        loop {
                                            let _e2326 = phi_10726_;
                                            let _e2328 = phi_10723_;
                                            local_36 = _e2326;
                                            if (_e2328 < _e2324) {
                                                phi_10732_ = _e2326;
                                                phi_10729_ = 0i;
                                                loop {
                                                    let _e2331 = phi_10732_;
                                                    let _e2333 = phi_10729_;
                                                    local_47 = _e2331;
                                                    if (_e2333 < _e2324) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2337 = local_10[_e2333][0u];
                                                        let _e2340 = local_10[_e2328][1u];
                                                        let _e2346 = clamp((_e2257 * ((_e2285 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2337, _e2340))), _e2268.xy, _e2268.zw);
                                                        let _e2349 = local_9[_e2333][0u];
                                                        let _e2352 = local_9[_e2328][1u];
                                                        let _e2358 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2346.x, _e2346.y, _e2229).xy, _e2229);
                                                        phi_10732_ = (_e2331 + ((_e2349 * _e2352) * _e2358));
                                                        phi_10729_ = (_e2333 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3701 = local_47;
                                                phi_10726_ = _e3701;
                                                phi_10723_ = (_e2328 + 1i);
                                            }
                                        }
                                        let _e2364 = local_36;
                                        phi_10733_ = (_e2364 * select(0.0069444445f, 0.0625f, _e2288));
                                        break;
                                    }
                                }
                                let _e2367 = phi_10733_;
                                phi_10745_ = _e2367;
                                break;
                            }
                        }
                        let _e2369 = phi_10745_;
                        phi_10799_ = (_e1972 * _e2369);
                    }
                    let _e2372 = phi_10799_;
                    let _e2373 = dot(_e1232, _e1951);
                    local_45 = (_e1919 + (((_e1665 * max(_e2373, 0f)) * _e2372) + (_e2372 * ((pow(max(dot(_e1232, normalize((_e1951 + _e1242))), 0f), _e1768) * _e1772) * step(0f, _e2373)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3681 = local_45;
                    phi_10673_ = _e3681;
                    phi_10670_ = (_e1921 + bitcast<u32>(1i));
                }
            }
            let _e3711 = local_48;
            phi_10672_ = _e3711;
        }
        let _e2391 = phi_10672_;
        phi_10671_ = _e2391;
    } else {
        if _e261 {
            phi_10201_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e411.x > 0f) {
                let _e2396 = textureSampleGrad(global_29, global_4, _e409, _e407.xy, _e407.zw);
                phi_10201_ = (_e2396 * _e411.x);
            }
            let _e2399 = phi_10201_;
            phi_10215_ = _e2399;
            if (_e411.y > 0f) {
                let _e2404 = textureSampleGrad(global_29, global_4, _e405, _e403.xy, _e403.zw);
                phi_10215_ = (_e2399 + (_e2404 * _e411.y));
            }
            let _e2408 = phi_10215_;
            phi_10216_ = _e2408;
            if (_e411.z > 0f) {
                let _e2413 = textureSampleGrad(global_29, global_4, _e401, _e399.xy, _e399.zw);
                phi_10216_ = (_e2408 + (_e2413 * _e411.z));
            }
            let _e2417 = phi_10216_;
            phi_10217_ = _e2417;
        } else {
            let _e2418 = textureSample(global_29, global_4, _e257);
            phi_10217_ = _e2418;
        }
        let _e2420 = phi_10217_;
        let _e2423 = global_7.member_4[0u];
        let _e2427 = global_30[1u];
        let _e2429 = clamp(((_e2423 * _e2420.z) * _e2427), 0f, 1f);
        let _e2432 = global_7.member_4[1u];
        let _e2436 = global_30[0u];
        let _e2438 = clamp(((_e2432 * _e2420.y) * _e2436), 0.045f, 1f);
        phi_10354_ = _e2429;
        phi_10336_ = _e2438;
        if (_e858 > 0f) {
            phi_10354_ = mix(_e2429, _e856.y, _e858);
            phi_10336_ = mix(_e2438, max(_e856.x, 0.045f), _e858);
        }
        let _e2446 = phi_10354_;
        let _e2448 = phi_10336_;
        let _e2449 = (_e2448 * _e2448);
        let _e2451 = (_e1665 * (1f - _e2446));
        let _e2453 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1665, vec3(_e2446));
        let _e2454 = (_e1223 > 0f);
        phi_10395_ = _e1232;
        if _e2454 {
            let _e2455 = dpdx(_e1240);
            let _e2456 = dpdy(_e1240);
            let _e2457 = cross(_e2455, _e2456);
            phi_10396_ = _e1232;
            if (dot(_e2457, _e2457) > 0.00000000000000000001f) {
                phi_10396_ = normalize(((normalize(_e2457) * select(1f, -1f, (dot(_e2457, _e1242) < 0f))) + (_e1232 - _e862)));
            }
            let _e2469 = phi_10396_;
            phi_10395_ = _e2469;
        }
        let _e2471 = phi_10395_;
        let _e2473 = max(dot(_e2471, _e1242), 0.0001f);
        let _e2476 = dot(_e2471, _e1236);
        let _e2477 = clamp(_e2476, 0f, 1f);
        let _e2479 = clamp(dot(_e2471, _e1244), 0f, 1f);
        let _e2481 = clamp(dot(_e1242, _e1244), 0f, 1f);
        phi_10400_ = _e2473;
        phi_10399_ = _e2481;
        if _e2454 {
            phi_10400_ = max(_e2473, 0.5f);
            phi_10399_ = max(_e2481, 0.5f);
        }
        let _e2485 = phi_10400_;
        let _e2487 = phi_10399_;
        let _e2490 = (vec3<f32>(1f, 1f, 1f) - _e2453);
        let _e2492 = (_e2453 + (_e2490 * pow((1f - _e2487), 5f)));
        let _e2493 = (_e2449 * _e2449);
        let _e2495 = (_e2493 - 1f);
        let _e2497 = (((_e2479 * _e2479) * _e2495) + 1f);
        let _e2502 = (1f - _e2493);
        let _e2505 = sqrt((((_e2485 * _e2485) * _e2502) + _e2493));
        let _e2524 = ((((((vec3<f32>(1f, 1f, 1f) - _e2492) * _e2451) * clamp(dot(_e1232, _e1236), 0f, 1f)) + (((_e2492 * ((_e2493 / ((3.1415927f * _e2497) * _e2497)) * (0.5f / max(((_e2477 * _e2505) + (_e2485 * sqrt((((_e2477 * _e2477) * _e2502) + _e2493)))), 0.00001f)))) * 3.1415927f) * _e2477)) * _e1672) * _e1663);
        phi_10527_ = _e2524;
        if _e2454 {
            phi_10527_ = (_e2524 + (((((_e2451 * _e1672) * _e1663) * _e1223) * clamp(-(_e2476), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1242), _e1236), 0f, 1f), 3f)))));
        }
        let _e2540 = phi_10527_;
        let _e2543 = global.member_29[0u];
        if (_e2543 > 0.5f) {
            let _e2549 = textureSample(global_5, global_6, (((vec2<f32>(_e2485, _e2448) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2552 = global.member_29;
            let _e2559 = ((_e2552.z * _e1232.x) - (_e2552.w * _e1232.z));
            let _e2563 = ((_e2552.w * _e1232.x) + (_e2552.z * _e1232.z));
            let _e2567 = (1.092548f * _e2559);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1232.y), (0.488603f * _e2563), (0.488603f * _e2559), (_e2567 * _e1232.y), ((1.092548f * _e1232.y) * _e2563), (0.315392f * (((3f * _e2563) * _e2563) - 1f)), (_e2567 * _e2563), (0.546274f * ((_e2559 * _e2559) - (_e1232.y * _e1232.y))));
            phi_10431_ = vec3<f32>(0f, 0f, 0f);
            phi_10430_ = 0i;
            loop {
                let _e2582 = phi_10431_;
                let _e2584 = phi_10430_;
                local_37 = _e2582;
                if (_e2584 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2588 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e2584, 0i)), 0i);
                    let _e2591 = local_8[_e2584];
                    phi_10431_ = (_e2582 + (_e2588.xyz * _e2591));
                    phi_10430_ = (_e2584 + 1i);
                }
            }
            let _e2596 = local_37;
            let _e2600 = global.member_29[1u];
            let _e2603 = reflect(-(_e1242), _e2471);
            let _e2620 = vec2<f32>(((atan2(((_e2552.z * _e2603.x) - (_e2552.w * _e2603.z)), -(((_e2552.w * _e2603.x) + (_e2552.z * _e2603.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2603.y, -1f, 1f)) * 0.31830987f));
            let _e2621 = (_e2448 * 5f);
            let _e2623 = min(i32(_e2621), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2625 = local_6[_e2623];
            let _e2629 = ((_e2620 * vec2<f32>(_e2625.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2630 = floor(_e2629);
            let _e2631 = (_e2629 - _e2630);
            let _e2633 = i32(_e2630.x);
            let _e2635 = i32(_e2630.y);
            phi_10434_ = _e2633;
            if (_e2633 < 0i) {
                phi_10434_ = (_e2633 + _e2625.z);
            }
            let _e2640 = phi_10434_;
            phi_10435_ = _e2640;
            if (_e2640 >= _e2625.z) {
                phi_10435_ = (_e2640 - _e2625.z);
            }
            let _e2645 = phi_10435_;
            let _e2646 = (_e2645 + 1i);
            let _e2648 = select(_e2646, 0i, (_e2646 == _e2625.z));
            let _e2652 = min((_e2635 + 1i), (_e2625.w - 1i));
            let _e2653 = max(_e2635, 0i);
            let _e2654 = _e2625.xy;
            let _e2657 = textureLoad(global_3, (_e2654 + vec2<i32>(_e2645, _e2653)), 0i);
            let _e2661 = textureLoad(global_3, (_e2654 + vec2<i32>(_e2648, _e2653)), 0i);
            let _e2665 = textureLoad(global_3, (_e2654 + vec2<i32>(_e2645, _e2652)), 0i);
            let _e2669 = textureLoad(global_3, (_e2654 + vec2<i32>(_e2648, _e2652)), 0i);
            let _e2672 = vec3(_e2631.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2680 = local_7[(_e2623 + 1i)];
            let _e2684 = ((_e2620 * vec2<f32>(_e2680.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2685 = floor(_e2684);
            let _e2686 = (_e2684 - _e2685);
            let _e2688 = i32(_e2685.x);
            let _e2690 = i32(_e2685.y);
            phi_10441_ = _e2688;
            if (_e2688 < 0i) {
                phi_10441_ = (_e2688 + _e2680.z);
            }
            let _e2695 = phi_10441_;
            phi_10442_ = _e2695;
            if (_e2695 >= _e2680.z) {
                phi_10442_ = (_e2695 - _e2680.z);
            }
            let _e2700 = phi_10442_;
            let _e2701 = (_e2700 + 1i);
            let _e2703 = select(_e2701, 0i, (_e2701 == _e2680.z));
            let _e2707 = min((_e2690 + 1i), (_e2680.w - 1i));
            let _e2708 = max(_e2690, 0i);
            let _e2709 = _e2680.xy;
            let _e2712 = textureLoad(global_3, (_e2709 + vec2<i32>(_e2700, _e2708)), 0i);
            let _e2716 = textureLoad(global_3, (_e2709 + vec2<i32>(_e2703, _e2708)), 0i);
            let _e2720 = textureLoad(global_3, (_e2709 + vec2<i32>(_e2700, _e2707)), 0i);
            let _e2724 = textureLoad(global_3, (_e2709 + vec2<i32>(_e2703, _e2707)), 0i);
            let _e2727 = vec3(_e2686.x);
            phi_10485_ = (max(_e2596, vec3<f32>(0f, 0f, 0f)) * _e2600);
            phi_10473_ = _e2549.xy;
            phi_10449_ = (mix(mix(mix(_e2657.xyz, _e2661.xyz, _e2672), mix(_e2665.xyz, _e2669.xyz, _e2672), vec3(_e2631.y)), mix(mix(_e2712.xyz, _e2716.xyz, _e2727), mix(_e2720.xyz, _e2724.xyz, _e2727), vec3(_e2686.y)), vec3((_e2621 - f32(_e2623)))) * _e2600);
        } else {
            let _e2739 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2448) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e2752 = global.member_9;
            let _e2753 = _e2752.xyz;
            let _e2755 = global.member_8;
            let _e2756 = _e2755.xyz;
            let _e2764 = global.member_8[3u];
            let _e2765 = (mix(_e2753, _e2756, vec3(((_e1232.y * 0.5f) + 0.5f))) * _e2764);
            phi_10485_ = _e2765;
            phi_10473_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e2739.x * _e2739.x), exp2((-9.28f * _e2485))) * _e2739.x) + _e2739.y)) + _e2739.zw);
            phi_10449_ = mix((mix(_e2753, _e2756, vec3(((reflect(-(_e1242), _e2471).y * 0.5f) + 0.5f))) * _e2764), _e2765, vec3(_e2448));
        }
        let _e2777 = phi_10485_;
        let _e2779 = phi_10473_;
        let _e2781 = phi_10449_;
        phi_3527_ = _e1673;
        if _e1673 {
            let _e2784 = global.member_33[2u];
            phi_3527_ = (_e2784 > 0.5f);
        }
        let _e2787 = phi_3527_;
        phi_10494_ = _e2781;
        if _e2787 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2790 = global.member_31;
                    let _e2791 = _e2790.xyz;
                    let _e2794 = global.member_33[0u];
                    let _e2799 = global.member_31[3u];
                    let _e2808 = global.member_32[1u];
                    let _e2814 = global.member_32[0u];
                    let _e2817 = (((_e2814 * (1f - smoothstep((_e2794 * 0.5f), _e2794, abs((dot(_e2791, _e1240) - _e2799))))) * smoothstep(0.5f, 0.9f, dot(_e1247, _e2791))) * (1f - smoothstep((_e2808 * 0.5f), _e2808, _e2448)));
                    if (_e2817 <= 0f) {
                        phi_10470_ = _e2781;
                        break;
                    }
                    let _e2824 = global.member_32[3u];
                    let _e2826 = (_e1240 + ((_e1232 - (_e2791 * dot(_e1232, _e2791))) * _e2824));
                    let _e2828 = global.member_30;
                    let _e2833 = (_e2828 * vec4<f32>(_e2826.x, _e2826.y, _e2826.z, 1f));
                    let _e2845 = global.member_32[2u];
                    phi_10469_ = 0f;
                    phi_10468_ = vec3<f32>(0f, 0f, 0f);
                    phi_10467_ = 0i;
                    loop {
                        let _e2848 = phi_10469_;
                        let _e2850 = phi_10468_;
                        let _e2852 = phi_10467_;
                        local_38 = _e2850;
                        local_39 = _e2848;
                        if (_e2852 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e2854 = f32(_e2852);
                            let _e2859 = (_e2854 * 2.3999631f);
                            let _e2863 = global.member_33[1u];
                            let _e2868 = ((((vec2<f32>(_e2833.x, -(_e2833.y)) / vec2(_e2833.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e2859) * _e2863), sin(_e2859)) * (sqrt(((_e2854 + 0.5f) * 0.083333336f)) * (_e2845 * _e2448))));
                            let _e2870 = min(_e2868, (vec2<f32>(1f, 1f) - _e2868));
                            let _e2874 = smoothstep(0f, 0.04f, min(_e2870.x, _e2870.y));
                            let _e2876 = textureSampleLevel(global_22, global_4, clamp(_e2868, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e2877 = _e2876.xyz;
                            phi_10469_ = (_e2848 + (_e2876.w * _e2874));
                            phi_10468_ = (_e2850 + ((_e2877 / (vec3<f32>(1f, 1f, 1f) - min(_e2877, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e2874));
                            phi_10467_ = (_e2852 + 1i);
                        }
                    }
                    let _e2888 = local_38;
                    let _e2891 = local_39;
                    phi_10470_ = mix(_e2781, ((_e2888 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e2781 * (1f - (_e2891 * 0.083333336f)))), vec3(_e2817));
                    break;
                }
            }
            let _e2899 = phi_10470_;
            phi_10494_ = _e2899;
        }
        let _e2901 = phi_10494_;
        let _e2906 = ((_e2453 * _e2779.x) + vec3(_e2779.y));
        let _e2913 = (_e2540 + (((((vec3<f32>(1f, 1f, 1f) - _e2906) * _e2451) * _e2777) + (_e2906 * _e2901)) * _e1759));
        let _e2916 = global.member_13[3u];
        phi_10674_ = _e2913;
        if (_e2916 > 0.5f) {
            let _e2919 = global.member_11;
            let _e2924 = global.member_11[3u];
            let _e2926 = global_19;
            let _e2929 = global.member_12;
            let _e2934 = global.member_13;
            let _e2937 = clamp(floor((_e2926.xy * _e2929.xy)), vec2<f32>(0f, 0f), (_e2934.xy - vec2<f32>(1f, 1f)));
            let _e2942 = global.member_12[2u];
            let _e2946 = global.member_12[3u];
            let _e2951 = global.member_13[2u];
            let _e2956 = global.member_13[1u];
            let _e2962 = global.member_13[0u];
            let _e2966 = u32(((((clamp(floor(((log2(max((dot(_e2919.xyz, _e1240) + _e2924), 0.000001f)) * _e2942) + _e2946)), 0f, (_e2951 - 1f)) * _e2956) + _e2937.y) * _e2962) + _e2937.x));
            let _e2973 = global_20.member[(_e2966 >> bitcast<u32>(2i))][(_e2966 & 3u)];
            let _e2974 = (_e2973 & 65535u);
            phi_10627_ = _e2913;
            phi_10530_ = _e2974;
            loop {
                let _e2978 = phi_10627_;
                let _e2980 = phi_10530_;
                local_52 = _e2978;
                if (_e2980 < (_e2974 + (_e2973 >> bitcast<u32>(16i)))) {
                    let _e2983 = (_e2980 / 3u);
                    let _e2990 = global_21.member[(_e2983 >> bitcast<u32>(2i))][(_e2983 & 3u)];
                    let _e2996 = ((_e2990 >> bitcast<u32>(((_e2980 - (_e2983 * 3u)) * 10u))) & 1023u);
                    let _e2999 = global_15.member[_e2996];
                    let _e3001 = (_e2999.xyz - _e1240);
                    let _e3002 = dot(_e3001, _e3001);
                    let _e3004 = (_e3002 * _e2999.w);
                    let _e3007 = clamp((1f - (_e3004 * _e3004)), 0f, 1f);
                    let _e3010 = (_e3001 * inverseSqrt(max(_e3002, 0.00000001f)));
                    let _e3013 = global_17.member[_e2996];
                    let _e3016 = global_18.member[_e2996];
                    let _e3024 = clamp(((dot(-(_e3010), _e3016.xyz) * _e3013.w) + _e3016.w), 0f, 1f);
                    let _e3031 = (_e3013.xyz * ((((_e3007 * _e3007) * _e3024) * _e3024) / max(_e3002, 0.0001f)));
                    phi_10625_ = _e3031;
                    if _e1250 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3035 = global.member_21[2u];
                                let _e3036 = u32(_e3035);
                                if (_e2996 < _e3036) {
                                    let _e3040 = global.member_26[_e2996];
                                    let _e3043 = global.member_15[_e2996];
                                    let _e3052 = (_e3040.z * max((_e3043 * vec4<f32>(_e1240.x, _e1240.y, _e1240.z, 1f)).w, 0f));
                                    let _e3055 = global.member_25[0u];
                                    let _e3061 = global.member_25[1u];
                                    let _e3064 = ((_e1240 + (_e1247 * (_e3052 * _e3055))) + (_e3010 * (_e3052 * _e3061)));
                                    let _e3069 = (_e3043 * vec4<f32>(_e3064.x, _e3064.y, _e3064.z, 1f));
                                    if (_e3069.w <= 0f) {
                                        phi_10557_ = 1f;
                                        break;
                                    }
                                    let _e3074 = (_e3069.xyz / vec3(_e3069.w));
                                    let _e3076 = (_e3074.x < 0f);
                                    phi_8402_ = _e3076;
                                    if !(_e3076) {
                                        phi_8402_ = (_e3074.x > 1f);
                                    }
                                    let _e3080 = phi_8402_;
                                    phi_8409_ = _e3080;
                                    if !(_e3080) {
                                        phi_8409_ = (_e3074.y < 0f);
                                    }
                                    let _e3085 = phi_8409_;
                                    phi_8416_ = _e3085;
                                    if !(_e3085) {
                                        phi_8416_ = (_e3074.y > 1f);
                                    }
                                    let _e3090 = phi_8416_;
                                    phi_8423_ = _e3090;
                                    if !(_e3090) {
                                        phi_8423_ = (_e3074.z > 1f);
                                    }
                                    let _e3095 = phi_8423_;
                                    if _e3095 {
                                        phi_10557_ = 1f;
                                        break;
                                    }
                                    let _e3098 = _e3040.xy;
                                    let _e3100 = global.member_23;
                                    let _e3101 = _e3100.zw;
                                    let _e3103 = global.member_22;
                                    let _e3104 = _e3103.xy;
                                    let _e3105 = (_e3104 * 0.5f);
                                    let _e3107 = (_e3098 + (_e3074.xy * _e3101));
                                    let _e3108 = (_e3098 + _e3105);
                                    let _e3110 = ((_e3098 + _e3101) - _e3105);
                                    let _e3115 = vec4<f32>(_e3108.x, _e3108.y, _e3110.x, _e3110.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3119 = global.member_22[2u];
                                            let _e3120 = i32(_e3119);
                                            if (_e3120 <= 0i) {
                                                let _e3124 = clamp(_e3107, _e3115.xy, _e3115.zw);
                                                let _e3129 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3124.x, _e3124.y, _e3074.z).xy, _e3074.z);
                                                phi_10556_ = _e3129;
                                                break;
                                            }
                                            let _e3131 = ((_e3107 / _e3104) + vec2<f32>(0.5f, 0.5f));
                                            let _e3132 = floor(_e3131);
                                            let _e3133 = (_e3131 - _e3132);
                                            let _e3135 = (_e3120 == 1i);
                                            if _e3135 {
                                                let _e3136 = (_e3133 * 2f);
                                                local_2[0i] = (vec2<f32>(3f, 3f) - _e3136);
                                                local_2[1i] = (vec2<f32>(1f, 1f) + _e3136);
                                                let _e3142 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(2f, 2f) - _e3133) / _e3142) - vec2<f32>(1f, 1f));
                                                let _e3146 = local_2[1i];
                                                local_3[1i] = ((_e3133 / _e3146) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e3150 = (_e3133 * 3f);
                                                local_2[0i] = (vec2<f32>(4f, 4f) - _e3150);
                                                local_2[1i] = vec2<f32>(7f, 7f);
                                                local_2[2i] = (vec2<f32>(1f, 1f) + _e3150);
                                                let _e3158 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3133 * 2f)) / _e3158) - vec2<f32>(2f, 2f));
                                                let _e3163 = local_2[1i];
                                                local_3[1i] = ((vec2<f32>(3f, 3f) + _e3133) / _e3163);
                                                let _e3166 = local_2[2i];
                                                local_3[2i] = ((_e3133 / _e3166) + vec2<f32>(2f, 2f));
                                            }
                                            let _e3171 = select(3i, 2i, _e3135);
                                            phi_10549_ = 0f;
                                            phi_10546_ = 0i;
                                            loop {
                                                let _e3173 = phi_10549_;
                                                let _e3175 = phi_10546_;
                                                local_40 = _e3173;
                                                if (_e3175 < _e3171) {
                                                    phi_10555_ = _e3173;
                                                    phi_10552_ = 0i;
                                                    loop {
                                                        let _e3178 = phi_10555_;
                                                        let _e3180 = phi_10552_;
                                                        local_50 = _e3178;
                                                        if (_e3180 < _e3171) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3184 = local_3[_e3180][0u];
                                                            let _e3187 = local_3[_e3175][1u];
                                                            let _e3193 = clamp((_e3104 * ((_e3132 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3184, _e3187))), _e3115.xy, _e3115.zw);
                                                            let _e3196 = local_2[_e3180][0u];
                                                            let _e3199 = local_2[_e3175][1u];
                                                            let _e3205 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3193.x, _e3193.y, _e3074.z).xy, _e3074.z);
                                                            phi_10555_ = (_e3178 + ((_e3196 * _e3199) * _e3205));
                                                            phi_10552_ = (_e3180 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3751 = local_50;
                                                    phi_10549_ = _e3751;
                                                    phi_10546_ = (_e3175 + 1i);
                                                }
                                            }
                                            let _e3211 = local_40;
                                            phi_10556_ = (_e3211 * select(0.0069444445f, 0.0625f, _e3135));
                                            break;
                                        }
                                    }
                                    let _e3214 = phi_10556_;
                                    phi_10557_ = _e3214;
                                    break;
                                }
                                let _e3215 = (_e2996 - _e3036);
                                let _e3218 = global.member_21[3u];
                                if (_e3215 >= u32(_e3218)) {
                                    phi_10557_ = 1f;
                                    break;
                                }
                                let _e3223 = global.member_27[_e3215];
                                let _e3226 = global.member_28[_e3215];
                                let _e3228 = _e3223.xyz;
                                let _e3231 = (_e3223.w * length((_e1240 - _e3228)));
                                let _e3234 = global.member_25[0u];
                                let _e3240 = global.member_25[1u];
                                let _e3244 = (((_e1240 + (_e1247 * (_e3231 * _e3234))) + (_e3010 * (_e3231 * _e3240))) - _e3228);
                                let _e3245 = abs(_e3244);
                                let _e3248 = (_e3245.x >= _e3245.y);
                                phi_8493_ = _e3248;
                                if _e3248 {
                                    phi_8493_ = (_e3245.x >= _e3245.z);
                                }
                                let _e3252 = phi_8493_;
                                if _e3252 {
                                    phi_10533_ = select(1i, 0i, (_e3244.x > 0f));
                                    phi_10531_ = _e3245.x;
                                } else {
                                    let _e3257 = (_e3245.y >= _e3245.z);
                                    if _e3257 {
                                        phi_10534_ = select(3i, 2i, (_e3244.y > 0f));
                                    } else {
                                        phi_10534_ = select(5i, 4i, (_e3244.z > 0f));
                                    }
                                    let _e3265 = phi_10534_;
                                    phi_10533_ = _e3265;
                                    phi_10531_ = select(_e3245.z, _e3245.y, _e3257);
                                }
                                let _e3268 = phi_10533_;
                                let _e3270 = phi_10531_;
                                if (_e3270 <= 0f) {
                                    phi_10557_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3273 = local_4[_e3268];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3276 = local_5[_e3268];
                                let _e3281 = global.member_24[2u];
                                let _e3284 = (vec2<f32>(dot(_e3244, _e3273), dot(_e3244, _e3276)) / vec2((_e3270 * _e3281)));
                                let _e3288 = (_e3226.z + (_e3226.w / _e3270));
                                if (_e3288 > 1f) {
                                    phi_10557_ = 1f;
                                    break;
                                }
                                let _e3303 = global.member_24;
                                let _e3304 = _e3303.xy;
                                let _e3306 = (_e3226.xy + (vec2<f32>(f32((_e3268 - (i32(floor((f32(_e3268) / f32(3i)))) * 3i))), f32((_e3268 / 3i))) * _e3304));
                                let _e3315 = global.member_22;
                                let _e3316 = _e3315.xy;
                                let _e3317 = (_e3316 * 0.5f);
                                let _e3319 = (_e3306 + (vec2<f32>((0.5f + (0.5f * _e3284.x)), (0.5f - (0.5f * _e3284.y))) * _e3304));
                                let _e3320 = (_e3306 + _e3317);
                                let _e3322 = ((_e3306 + _e3304) - _e3317);
                                let _e3327 = vec4<f32>(_e3320.x, _e3320.y, _e3322.x, _e3322.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3331 = global.member_22[2u];
                                        let _e3332 = i32(_e3331);
                                        if (_e3332 <= 0i) {
                                            let _e3336 = clamp(_e3319, _e3327.xy, _e3327.zw);
                                            let _e3341 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3336.x, _e3336.y, _e3288).xy, _e3288);
                                            phi_10545_ = _e3341;
                                            break;
                                        }
                                        let _e3343 = ((_e3319 / _e3316) + vec2<f32>(0.5f, 0.5f));
                                        let _e3344 = floor(_e3343);
                                        let _e3345 = (_e3343 - _e3344);
                                        let _e3347 = (_e3332 == 1i);
                                        if _e3347 {
                                            let _e3348 = (_e3345 * 2f);
                                            local[0i] = (vec2<f32>(3f, 3f) - _e3348);
                                            local[1i] = (vec2<f32>(1f, 1f) + _e3348);
                                            let _e3354 = local[0i];
                                            local_1[0i] = (((vec2<f32>(2f, 2f) - _e3345) / _e3354) - vec2<f32>(1f, 1f));
                                            let _e3358 = local[1i];
                                            local_1[1i] = ((_e3345 / _e3358) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e3362 = (_e3345 * 3f);
                                            local[0i] = (vec2<f32>(4f, 4f) - _e3362);
                                            local[1i] = vec2<f32>(7f, 7f);
                                            local[2i] = (vec2<f32>(1f, 1f) + _e3362);
                                            let _e3370 = local[0i];
                                            local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3345 * 2f)) / _e3370) - vec2<f32>(2f, 2f));
                                            let _e3375 = local[1i];
                                            local_1[1i] = ((vec2<f32>(3f, 3f) + _e3345) / _e3375);
                                            let _e3378 = local[2i];
                                            local_1[2i] = ((_e3345 / _e3378) + vec2<f32>(2f, 2f));
                                        }
                                        let _e3383 = select(3i, 2i, _e3347);
                                        phi_10538_ = 0f;
                                        phi_10535_ = 0i;
                                        loop {
                                            let _e3385 = phi_10538_;
                                            let _e3387 = phi_10535_;
                                            local_41 = _e3385;
                                            if (_e3387 < _e3383) {
                                                phi_10544_ = _e3385;
                                                phi_10541_ = 0i;
                                                loop {
                                                    let _e3390 = phi_10544_;
                                                    let _e3392 = phi_10541_;
                                                    local_51 = _e3390;
                                                    if (_e3392 < _e3383) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3396 = local_1[_e3392][0u];
                                                        let _e3399 = local_1[_e3387][1u];
                                                        let _e3405 = clamp((_e3316 * ((_e3344 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3396, _e3399))), _e3327.xy, _e3327.zw);
                                                        let _e3408 = local[_e3392][0u];
                                                        let _e3411 = local[_e3387][1u];
                                                        let _e3417 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3405.x, _e3405.y, _e3288).xy, _e3288);
                                                        phi_10544_ = (_e3390 + ((_e3408 * _e3411) * _e3417));
                                                        phi_10541_ = (_e3392 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3763 = local_51;
                                                phi_10538_ = _e3763;
                                                phi_10535_ = (_e3387 + 1i);
                                            }
                                        }
                                        let _e3423 = local_41;
                                        phi_10545_ = (_e3423 * select(0.0069444445f, 0.0625f, _e3347));
                                        break;
                                    }
                                }
                                let _e3426 = phi_10545_;
                                phi_10557_ = _e3426;
                                break;
                            }
                        }
                        let _e3428 = phi_10557_;
                        phi_10625_ = (_e3031 * _e3428);
                    }
                    let _e3431 = phi_10625_;
                    let _e3433 = normalize((_e3010 + _e1242));
                    let _e3435 = clamp(dot(_e1232, _e3010), 0f, 1f);
                    let _e3437 = clamp(dot(_e1232, _e3433), 0f, 1f);
                    let _e3443 = (_e2453 + (_e2490 * pow((1f - clamp(dot(_e1242, _e3433), 0f, 1f)), 5f)));
                    let _e3446 = (((_e3437 * _e3437) * _e2495) + 1f);
                    local_49 = (_e2978 + (((((vec3<f32>(1f, 1f, 1f) - _e3443) * _e2451) + ((_e3443 * ((_e2493 / ((3.1415927f * _e3446) * _e3446)) * (0.5f / max(((_e3435 * _e2505) + (_e2485 * sqrt((((_e3435 * _e3435) * _e2502) + _e2493)))), 0.00001f)))) * 3.1415927f)) * _e3435) * _e3431));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3743 = local_49;
                    phi_10627_ = _e3743;
                    phi_10530_ = (_e2980 + bitcast<u32>(1i));
                }
            }
            let _e3773 = local_52;
            phi_10674_ = _e3773;
        }
        let _e3471 = phi_10674_;
        phi_10671_ = _e3471;
    }
    let _e3473 = phi_10671_;
    let _e3476 = global_7.member_1[1u];
    let _e3480 = global_7.member_5;
    let _e3482 = textureSample(global_31, global_4, _e257);
    let _e3485 = global_28;
    let _e3490 = global_30[2u];
    let _e3494 = -(length(_e1241));
    let _e3497 = global.member_7[3u];
    let _e3503 = global.member_9[3u];
    phi_10716_ = (1f - exp((_e3494 * _e3497)));
    if (_e3503 != 0f) {
        let _e3507 = (_e3503 * (_e1240 - _e1239).y);
        if (abs(_e3507) < 0.0001f) {
            phi_10713_ = (1f - (0.5f * _e3507));
        } else {
            phi_10713_ = ((1f - exp(min(-(_e3507), 60f))) / _e3507);
        }
        let _e3518 = phi_10713_;
        let _e3522 = global.member_6[1u];
        let _e3525 = global.member_6[3u];
        phi_10716_ = (1f - exp(((_e3494 * (_e3497 * exp(min((-(_e3503) * (_e3522 - _e3525)), 30f)))) * _e3518)));
    }
    let _e3536 = phi_10716_;
    let _e3538 = global.member_7;
    let _e3541 = mix((mix(_e3473, _e1665, vec3(_e3476)) + (((_e3480.xyz * _e3482.xyz) * (vec3<f32>(1f, 1f, 1f) + _e3485.yzw)) * _e3490)), _e3538.xyz, vec3(_e3536));
    let _e3544 = global.member_33[3u];
    phi_10717_ = _e3541;
    if (_e3544 > 0.5f) {
        phi_10717_ = (_e3541 / (vec3<f32>(1f, 1f, 1f) + _e3541));
    }
    let _e3549 = phi_10717_;
    global_32 = vec4<f32>(_e3549.x, _e3549.y, _e3549.z, (((_e425 * _e428) * _e415.w) * _e436));
    let _e3554 = global_34;
    let _e3555 = global_35;
    switch bitcast<i32>(0u) {
        default: {
            if (_e3555.w <= 0f) {
                phi_10718_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_10718_ = (((_e3555.xy / vec2(_e3555.w)) - (_e3554.xy / vec2(_e3554.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e3569 = phi_10718_;
    global_33 = _e3569;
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

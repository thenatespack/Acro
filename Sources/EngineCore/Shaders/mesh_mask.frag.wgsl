// Generated from mesh_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: d3df088526cb9307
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
    var phi_9477_: vec2<f32>;
    var phi_9478_: vec2<f32>;
    var phi_9479_: vec2<f32>;
    var phi_9480_: vec2<f32>;
    var phi_9481_: vec2<f32>;
    var phi_9482_: vec2<f32>;
    var phi_9483_: vec2<f32>;
    var phi_9484_: vec2<f32>;
    var phi_9485_: vec2<f32>;
    var phi_9486_: vec4<f32>;
    var phi_9487_: vec4<f32>;
    var phi_9488_: vec4<f32>;
    var phi_9659_: vec4<f32>;
    var phi_9637_: vec2<f32>;
    var phi_9610_: vec4<f32>;
    var phi_9590_: vec2<f32>;
    var phi_9565_: vec4<f32>;
    var phi_9546_: vec2<f32>;
    var phi_9527_: vec3<f32>;
    var phi_9507_: vec3<f32>;
    var phi_9489_: vec4<f32>;
    var phi_9492_: vec3<f32>;
    var phi_9490_: f32;
    var local_22: vec3<f32>;
    var phi_10288_: vec2<f32>;
    var phi_10229_: f32;
    var phi_9774_: vec3<f32>;
    var phi_9495_: vec3<f32>;
    var phi_9522_: vec3<f32>;
    var phi_10127_: vec4<f32>;
    var phi_9504_: vec3<f32>;
    var phi_9496_: vec3<f32>;
    var phi_9577_: vec2<f32>;
    var phi_9578_: vec3<f32>;
    var phi_9628_: vec3<f32>;
    var phi_9621_: vec2<f32>;
    var phi_9622_: vec3<f32>;
    var phi_9677_: vec3<f32>;
    var phi_9670_: vec2<f32>;
    var phi_9671_: vec3<f32>;
    var phi_9678_: vec3<f32>;
    var phi_9498_: vec2<f32>;
    var phi_9499_: vec3<f32>;
    var phi_9684_: vec3<f32>;
    var phi_9683_: vec3<f32>;
    var phi_9682_: vec3<f32>;
    var phi_9679_: f32;
    var phi_3011_: bool;
    var phi_10359_: vec3<f32>;
    var phi_9685_: i32;
    var phi_5476_: bool;
    var local_23: i32;
    var local_24: i32;
    var local_25: i32;
    var phi_5589_: bool;
    var phi_5596_: bool;
    var phi_5603_: bool;
    var local_26: i32;
    var local_27: i32;
    var local_28: i32;
    var phi_9690_: f32;
    var phi_9687_: i32;
    var phi_9696_: f32;
    var phi_9693_: i32;
    var local_29: f32;
    var phi_9697_: f32;
    var phi_9698_: f32;
    var local_30: i32;
    var local_31: i32;
    var local_32: i32;
    var phi_5876_: bool;
    var phi_5883_: bool;
    var phi_5890_: bool;
    var phi_9710_: f32;
    var phi_9707_: i32;
    var phi_9716_: f32;
    var phi_9713_: i32;
    var local_33: f32;
    var phi_9717_: f32;
    var phi_9718_: f32;
    var phi_9739_: f32;
    var phi_9736_: vec3<f32>;
    var phi_9738_: f32;
    var phi_9735_: vec3<f32>;
    var phi_9741_: vec3<f32>;
    var phi_9740_: f32;
    var phi_10406_: f32;
    var phi_10340_: vec3<f32>;
    var phi_9997_: vec4<f32>;
    var phi_10071_: vec4<f32>;
    var phi_10072_: vec4<f32>;
    var phi_10073_: vec4<f32>;
    var phi_10074_: f32;
    var phi_10099_: vec4<f32>;
    var phi_10111_: vec4<f32>;
    var phi_10112_: vec4<f32>;
    var phi_10113_: vec4<f32>;
    var phi_10166_: f32;
    var phi_10508_: f32;
    var phi_10657_: vec3<f32>;
    var phi_10656_: i32;
    var local_34: vec3<f32>;
    var phi_10658_: vec3<f32>;
    var phi_10668_: vec3<f32>;
    var phi_10665_: u32;
    var phi_6653_: bool;
    var phi_6660_: bool;
    var phi_6667_: bool;
    var phi_6674_: bool;
    var phi_10837_: f32;
    var phi_10834_: i32;
    var phi_10843_: f32;
    var phi_10840_: i32;
    var local_35: f32;
    var phi_10844_: f32;
    var phi_6744_: bool;
    var phi_10822_: i32;
    var phi_10821_: i32;
    var phi_10819_: f32;
    var phi_10826_: f32;
    var phi_10823_: i32;
    var phi_10832_: f32;
    var phi_10829_: i32;
    var local_36: f32;
    var phi_10833_: f32;
    var phi_10845_: f32;
    var phi_10899_: vec3<f32>;
    var phi_10667_: vec3<f32>;
    var phi_10196_: vec4<f32>;
    var phi_10210_: vec4<f32>;
    var phi_10211_: vec4<f32>;
    var phi_10212_: vec4<f32>;
    var phi_10349_: f32;
    var phi_10331_: f32;
    var phi_10391_: vec3<f32>;
    var phi_10390_: vec3<f32>;
    var phi_10395_: f32;
    var phi_10394_: f32;
    var phi_10522_: vec3<f32>;
    var phi_10426_: vec3<f32>;
    var phi_10425_: i32;
    var local_37: vec3<f32>;
    var phi_10429_: i32;
    var phi_10430_: i32;
    var phi_10436_: i32;
    var phi_10437_: i32;
    var phi_10480_: vec3<f32>;
    var phi_10468_: vec2<f32>;
    var phi_10444_: vec3<f32>;
    var phi_3524_: bool;
    var phi_10464_: f32;
    var phi_10463_: vec3<f32>;
    var phi_10462_: i32;
    var local_38: vec3<f32>;
    var local_39: f32;
    var phi_10465_: vec3<f32>;
    var phi_10489_: vec3<f32>;
    var phi_10622_: vec3<f32>;
    var phi_10525_: u32;
    var phi_8396_: bool;
    var phi_8403_: bool;
    var phi_8410_: bool;
    var phi_8417_: bool;
    var phi_10544_: f32;
    var phi_10541_: i32;
    var phi_10550_: f32;
    var phi_10547_: i32;
    var local_40: f32;
    var phi_10551_: f32;
    var phi_8487_: bool;
    var phi_10529_: i32;
    var phi_10528_: i32;
    var phi_10526_: f32;
    var phi_10533_: f32;
    var phi_10530_: i32;
    var phi_10539_: f32;
    var phi_10536_: i32;
    var local_41: f32;
    var phi_10540_: f32;
    var phi_10552_: f32;
    var phi_10620_: vec3<f32>;
    var phi_10669_: vec3<f32>;
    var phi_10666_: vec3<f32>;
    var phi_10708_: f32;
    var phi_10711_: f32;
    var phi_10712_: vec3<f32>;
    var phi_10818_: vec2<f32>;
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
            phi_9477_ = _e285.yz;
        } else {
            phi_9477_ = vec2<f32>(_e285.z, -(_e285.y));
        }
        let _e302 = phi_9477_;
        let _e303 = (_e302 + _e292);
        let _e304 = (_e262 > 1.5f);
        if _e304 {
            phi_9478_ = _e285.zx;
        } else {
            phi_9478_ = _e285.xz;
        }
        let _e308 = phi_9478_;
        let _e309 = (_e308 + _e292);
        if _e295 {
            phi_9479_ = _e285.yx;
        } else {
            phi_9479_ = vec2<f32>(_e285.x, -(_e285.y));
        }
        let _e316 = phi_9479_;
        let _e317 = (_e316 + _e292);
        if _e295 {
            phi_9480_ = _e287.yz;
        } else {
            phi_9480_ = vec2<f32>(_e287.z, -(_e287.y));
        }
        let _e324 = phi_9480_;
        if _e295 {
            phi_9481_ = _e289.yz;
        } else {
            phi_9481_ = vec2<f32>(_e289.z, -(_e289.y));
        }
        let _e331 = phi_9481_;
        let _e336 = vec4<f32>(_e324.x, _e324.y, _e331.x, _e331.y);
        if _e304 {
            phi_9482_ = _e287.zx;
        } else {
            phi_9482_ = _e287.xz;
        }
        let _e340 = phi_9482_;
        if _e304 {
            phi_9483_ = _e289.zx;
        } else {
            phi_9483_ = _e289.xz;
        }
        let _e344 = phi_9483_;
        let _e349 = vec4<f32>(_e340.x, _e340.y, _e344.x, _e344.y);
        if _e295 {
            phi_9484_ = _e287.yx;
        } else {
            phi_9484_ = vec2<f32>(_e287.x, -(_e287.y));
        }
        let _e356 = phi_9484_;
        if _e295 {
            phi_9485_ = _e289.yx;
        } else {
            phi_9485_ = vec2<f32>(_e289.x, -(_e289.y));
        }
        let _e363 = phi_9485_;
        let _e368 = vec4<f32>(_e356.x, _e356.y, _e363.x, _e363.y);
        phi_9486_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e283.x > 0f) {
            let _e373 = textureSampleGrad(global_24, global_4, _e303, _e336.xy, _e336.zw);
            phi_9486_ = (_e373 * _e283.x);
        }
        let _e376 = phi_9486_;
        phi_9487_ = _e376;
        if (_e283.y > 0f) {
            let _e381 = textureSampleGrad(global_24, global_4, _e309, _e349.xy, _e349.zw);
            phi_9487_ = (_e376 + (_e381 * _e283.y));
        }
        let _e385 = phi_9487_;
        phi_9488_ = _e385;
        if (_e283.z > 0f) {
            let _e390 = textureSampleGrad(global_24, global_4, _e317, _e368.xy, _e368.zw);
            phi_9488_ = (_e385 + (_e390 * _e283.z));
        }
        let _e394 = phi_9488_;
        phi_9659_ = _e368;
        phi_9637_ = _e317;
        phi_9610_ = _e349;
        phi_9590_ = _e309;
        phi_9565_ = _e336;
        phi_9546_ = _e303;
        phi_9527_ = _e283;
        phi_9507_ = _e271;
        phi_9489_ = _e394;
    } else {
        let _e395 = textureSample(global_24, global_4, _e255);
        phi_9659_ = vec4<f32>();
        phi_9637_ = vec2<f32>();
        phi_9610_ = vec4<f32>();
        phi_9590_ = vec2<f32>();
        phi_9565_ = vec4<f32>();
        phi_9546_ = vec2<f32>();
        phi_9527_ = vec3<f32>();
        phi_9507_ = vec3<f32>();
        phi_9489_ = _e395;
    }
    let _e397 = phi_9659_;
    let _e399 = phi_9637_;
    let _e401 = phi_9610_;
    let _e403 = phi_9590_;
    let _e405 = phi_9565_;
    let _e407 = phi_9546_;
    let _e409 = phi_9527_;
    let _e411 = phi_9507_;
    let _e413 = phi_9489_;
    let _e414 = global_25;
    let _e415 = _e414.xyz;
    let _e417 = global_7.member;
    let _e420 = _e413.xyz;
    let _e421 = ((_e415 * _e417.xyz) * _e420);
    let _e424 = global_7.member[3u];
    let _e429 = global_7.member_6[0u];
    if ((_e424 * _e413.w) < _e429) {
        discard;
    }
    let _e432 = global_25[3u];
    let _e435 = global_7.member_1[0u];
    phi_9492_ = _e421;
    if (_e435 > 0.5f) {
        let _e437 = global_16;
        let _e440 = floor((_e437.xz * vec2<f32>(0.5f, 0.5f)));
        let _e444 = abs((_e440.x + _e440.y));
        phi_9492_ = (_e421 * select(0.75f, 1f, ((_e444 - (floor((_e444 / 2f)) * 2f)) < 0.5f)));
    }
    let _e453 = phi_9492_;
    let _e456 = global_7.member_3[3u];
    phi_10288_ = vec2<f32>(0f, 0f);
    phi_10229_ = 0f;
    phi_9774_ = _e453;
    if (_e456 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e461 = global_7.member_2[3u];
                let _e463 = vec4<f32>(_e461, _e456, 0f, 0f).xyy;
                let _e465 = floor((_e463 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e467 = (_e463 - (_e465 * 65536f));
                let _e469 = floor((_e467 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e471 = (_e467 - (_e469 * 256f));
                let _e483 = (_e465.y - 128f);
                let _e490 = (floor((_e483 * 0.03125f)) * 0.33333334f);
                let _e494 = global_8;
                let _e495 = normalize(_e494);
                let _e496 = global_9;
                let _e497 = _e496.xyz;
                let _e498 = dot(_e495, _e497);
                let _e504 = ((_e498 / max(length((_e497 - (_e495 * _e498))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e471.x, _e469.x, _e465.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_42 = (vec2<f32>(_e471.y, _e469.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e504) < -2f) {
                    phi_9490_ = 0f;
                    break;
                }
                let _e507 = global_10;
                let _e508 = (_e507 * (4f * exp2(((_e483 - (floor((_e483 / 32f)) * 32f)) * 0.33333334f))));
                let _e509 = floor(_e508);
                let _e510 = (_e508 - _e509);
                let _e514 = ((_e510 * _e510) * (vec3<f32>(3f, 3f, 3f) - (_e510 * 2f)));
                let _e516 = bitcast<vec3<u32>>(vec3<i32>(_e509));
                let _e525 = ((((_e516.x * 1597334677u) ^ (_e516.y * 3812015801u)) ^ (_e516.z * 2798796415u)) * 1597334677u);
                let _e534 = bitcast<vec3<u32>>(vec3<i32>((_e509 + vec3<f32>(1f, 0f, 0f))));
                let _e543 = ((((_e534.x * 1597334677u) ^ (_e534.y * 3812015801u)) ^ (_e534.z * 2798796415u)) * 1597334677u);
                let _e554 = bitcast<vec3<u32>>(vec3<i32>((_e509 + vec3<f32>(0f, 1f, 0f))));
                let _e563 = ((((_e554.x * 1597334677u) ^ (_e554.y * 3812015801u)) ^ (_e554.z * 2798796415u)) * 1597334677u);
                let _e572 = bitcast<vec3<u32>>(vec3<i32>((_e509 + vec3<f32>(1f, 1f, 0f))));
                let _e581 = ((((_e572.x * 1597334677u) ^ (_e572.y * 3812015801u)) ^ (_e572.z * 2798796415u)) * 1597334677u);
                let _e593 = bitcast<vec3<u32>>(vec3<i32>((_e509 + vec3<f32>(0f, 0f, 1f))));
                let _e602 = ((((_e593.x * 1597334677u) ^ (_e593.y * 3812015801u)) ^ (_e593.z * 2798796415u)) * 1597334677u);
                let _e611 = bitcast<vec3<u32>>(vec3<i32>((_e509 + vec3<f32>(1f, 0f, 1f))));
                let _e620 = ((((_e611.x * 1597334677u) ^ (_e611.y * 3812015801u)) ^ (_e611.z * 2798796415u)) * 1597334677u);
                let _e630 = bitcast<vec3<u32>>(vec3<i32>((_e509 + vec3<f32>(0f, 1f, 1f))));
                let _e639 = ((((_e630.x * 1597334677u) ^ (_e630.y * 3812015801u)) ^ (_e630.z * 2798796415u)) * 1597334677u);
                let _e648 = bitcast<vec3<u32>>(vec3<i32>((_e509 + vec3<f32>(1f, 1f, 1f))));
                let _e657 = ((((_e648.x * 1597334677u) ^ (_e648.y * 3812015801u)) ^ (_e648.z * 2798796415u)) * 1597334677u);
                let _e670 = ((_e508 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e671 = floor(_e670);
                let _e672 = (_e670 - _e671);
                let _e676 = ((_e672 * _e672) * (vec3<f32>(3f, 3f, 3f) - (_e672 * 2f)));
                let _e678 = bitcast<vec3<u32>>(vec3<i32>(_e671));
                let _e687 = ((((_e678.x * 1597334677u) ^ (_e678.y * 3812015801u)) ^ (_e678.z * 2798796415u)) * 1597334677u);
                let _e696 = bitcast<vec3<u32>>(vec3<i32>((_e671 + vec3<f32>(1f, 0f, 0f))));
                let _e705 = ((((_e696.x * 1597334677u) ^ (_e696.y * 3812015801u)) ^ (_e696.z * 2798796415u)) * 1597334677u);
                let _e716 = bitcast<vec3<u32>>(vec3<i32>((_e671 + vec3<f32>(0f, 1f, 0f))));
                let _e725 = ((((_e716.x * 1597334677u) ^ (_e716.y * 3812015801u)) ^ (_e716.z * 2798796415u)) * 1597334677u);
                let _e734 = bitcast<vec3<u32>>(vec3<i32>((_e671 + vec3<f32>(1f, 1f, 0f))));
                let _e743 = ((((_e734.x * 1597334677u) ^ (_e734.y * 3812015801u)) ^ (_e734.z * 2798796415u)) * 1597334677u);
                let _e755 = bitcast<vec3<u32>>(vec3<i32>((_e671 + vec3<f32>(0f, 0f, 1f))));
                let _e764 = ((((_e755.x * 1597334677u) ^ (_e755.y * 3812015801u)) ^ (_e755.z * 2798796415u)) * 1597334677u);
                let _e773 = bitcast<vec3<u32>>(vec3<i32>((_e671 + vec3<f32>(1f, 0f, 1f))));
                let _e782 = ((((_e773.x * 1597334677u) ^ (_e773.y * 3812015801u)) ^ (_e773.z * 2798796415u)) * 1597334677u);
                let _e792 = bitcast<vec3<u32>>(vec3<i32>((_e671 + vec3<f32>(0f, 1f, 1f))));
                let _e801 = ((((_e792.x * 1597334677u) ^ (_e792.y * 3812015801u)) ^ (_e792.z * 2798796415u)) * 1597334677u);
                let _e810 = bitcast<vec3<u32>>(vec3<i32>((_e671 + vec3<f32>(1f, 1f, 1f))));
                let _e819 = ((((_e810.x * 1597334677u) ^ (_e810.y * 3812015801u)) ^ (_e810.z * 2798796415u)) * 1597334677u);
                let _e832 = mix(0.45f, 0.05f, _e490);
                phi_9490_ = smoothstep(-(_e832), _e832, ((_e504 + -24.45f) + ((((mix(mix(mix((f32(((_e525 ^ (_e525 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e543 ^ (_e543 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e514.x), mix((f32(((_e563 ^ (_e563 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e581 ^ (_e581 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e514.x), _e514.y), mix(mix((f32(((_e602 ^ (_e602 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e620 ^ (_e620 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e514.x), mix((f32(((_e639 ^ (_e639 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e657 ^ (_e657 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e514.x), _e514.y), _e514.z) * 0.65f) + (mix(mix(mix((f32(((_e687 ^ (_e687 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e705 ^ (_e705 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e676.x), mix((f32(((_e725 ^ (_e725 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e743 ^ (_e743 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e676.x), _e676.y), mix(mix((f32(((_e764 ^ (_e764 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e782 ^ (_e782 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e676.x), mix((f32(((_e801 ^ (_e801 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e819 ^ (_e819 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e676.x), _e676.y), _e676.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e490))));
                break;
            }
        }
        let _e841 = phi_9490_;
        let _e843 = local_22;
        let _e3582 = local_42;
        phi_10288_ = _e3582;
        phi_10229_ = _e841;
        phi_9774_ = mix(_e453, ((_e415 * _e843) * mix(vec3<f32>(1f, 1f, 1f), (_e420 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e841));
    }
    let _e851 = phi_10288_;
    let _e853 = phi_10229_;
    let _e855 = phi_9774_;
    let _e856 = global_8;
    let _e857 = normalize(_e856);
    let _e860 = global_7.member_6[3u];
    let _e861 = (_e860 < -0.5f);
    phi_10127_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_9504_ = _e411;
    phi_9496_ = _e857;
    if _e861 {
        let _e862 = textureSample(global_22, global_4, _e241);
        let _e863 = global_9;
        let _e864 = _e863.xyz;
        let _e867 = (_e864 - (_e857 * dot(_e857, _e864)));
        phi_9495_ = _e857;
        if (dot(_e867, _e867) > 0.000000000001f) {
            let _e870 = normalize(_e867);
            let _e873 = global_9[3u];
            phi_9495_ = normalize((((_e870 * ((_e862.x * 2f) - 1f)) + ((cross(_e857, _e870) * select(1f, -1f, (_e873 < 0f))) * ((_e862.y * 2f) - 1f))) + (_e857 * ((_e862.z * 2f) - 1f))));
        }
        let _e893 = phi_9495_;
        phi_9522_ = _e411;
        if _e259 {
            let _e894 = global_11;
            let _e895 = global_12;
            let _e896 = global_13;
            phi_9522_ = normalize((transpose(mat3x3<f32>(_e894, _e895, _e896)) * _e893));
        }
        let _e902 = phi_9522_;
        phi_10127_ = _e862;
        phi_9504_ = _e902;
        phi_9496_ = _e893;
    }
    let _e904 = phi_10127_;
    let _e906 = phi_9504_;
    let _e908 = phi_9496_;
    let _e911 = global_7.member_6[1u];
    let _e912 = (_e911 > 0.5f);
    if (_e912 && _e259) {
        let _e916 = global_7.member_7[1u];
        let _e919 = ((_e916 > 0.5f) && (_e916 < 1.5f));
        let _e921 = sign((_e906 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_9628_ = vec3<f32>(0f, 0f, 0f);
        if (_e409.x > 0f) {
            let _e924 = vec3(_e919);
            let _e925 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e924);
            let _e926 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e924);
            let _e928 = vec3<f32>(_e921.x, 0f, 0f);
            let _e931 = textureSampleGrad(global_14, global_4, _e407, _e405.xy, _e405.zw);
            let _e934 = global_7.member_6[2u];
            if (_e934 > 0.5f) {
                if (_e934 > 1.5f) {
                    phi_9577_ = _e931.xw;
                } else {
                    phi_9577_ = _e931.xy;
                }
                let _e940 = phi_9577_;
                let _e942 = ((_e940 * 2f) - vec2<f32>(1f, 1f));
                phi_9578_ = vec3<f32>(_e942.x, _e942.y, sqrt(clamp((1f - dot(_e942, _e942)), 0f, 1f)));
            } else {
                phi_9578_ = ((_e931.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e954 = phi_9578_;
            let _e957 = global_7.member_4[2u];
            let _e959 = (_e954.xy * _e957);
            let _e964 = vec3<f32>(_e959.x, _e954.y, _e954.z);
            let _e974 = (vec3<f32>(dot(_e906, _e925), dot(_e906, _e926), dot(_e906, _e928)) + vec3<f32>(0f, 0f, 1f));
            let _e975 = (vec3<f32>(_e964.x, _e959.y, _e964.z) * vec3<f32>(-1f, -1f, 1f));
            let _e981 = (((_e974 * dot(_e974, _e975)) / vec3(_e974.z)) - _e975);
            phi_9628_ = ((((_e925 * _e981.x) + (_e926 * _e981.y)) + (_e928 * _e981.z)) * _e409.x);
        }
        let _e992 = phi_9628_;
        phi_9677_ = _e992;
        if (_e409.y > 0f) {
            let _e996 = vec3((_e916 > 1.5f));
            let _e997 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e996);
            let _e998 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e996);
            let _e1000 = vec3<f32>(0f, _e921.y, 0f);
            let _e1003 = textureSampleGrad(global_14, global_4, _e403, _e401.xy, _e401.zw);
            let _e1006 = global_7.member_6[2u];
            if (_e1006 > 0.5f) {
                if (_e1006 > 1.5f) {
                    phi_9621_ = _e1003.xw;
                } else {
                    phi_9621_ = _e1003.xy;
                }
                let _e1012 = phi_9621_;
                let _e1014 = ((_e1012 * 2f) - vec2<f32>(1f, 1f));
                phi_9622_ = vec3<f32>(_e1014.x, _e1014.y, sqrt(clamp((1f - dot(_e1014, _e1014)), 0f, 1f)));
            } else {
                phi_9622_ = ((_e1003.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1026 = phi_9622_;
            let _e1029 = global_7.member_4[2u];
            let _e1031 = (_e1026.xy * _e1029);
            let _e1036 = vec3<f32>(_e1031.x, _e1026.y, _e1026.z);
            let _e1046 = (vec3<f32>(dot(_e906, _e997), dot(_e906, _e998), dot(_e906, _e1000)) + vec3<f32>(0f, 0f, 1f));
            let _e1047 = (vec3<f32>(_e1036.x, _e1031.y, _e1036.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1053 = (((_e1046 * dot(_e1046, _e1047)) / vec3(_e1046.z)) - _e1047);
            phi_9677_ = (_e992 + ((((_e997 * _e1053.x) + (_e998 * _e1053.y)) + (_e1000 * _e1053.z)) * _e409.y));
        }
        let _e1065 = phi_9677_;
        phi_9678_ = _e1065;
        if (_e409.z > 0f) {
            let _e1068 = vec3(_e919);
            let _e1069 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1068);
            let _e1070 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1068);
            let _e1072 = vec3<f32>(0f, 0f, _e921.z);
            let _e1075 = textureSampleGrad(global_14, global_4, _e399, _e397.xy, _e397.zw);
            let _e1078 = global_7.member_6[2u];
            if (_e1078 > 0.5f) {
                if (_e1078 > 1.5f) {
                    phi_9670_ = _e1075.xw;
                } else {
                    phi_9670_ = _e1075.xy;
                }
                let _e1084 = phi_9670_;
                let _e1086 = ((_e1084 * 2f) - vec2<f32>(1f, 1f));
                phi_9671_ = vec3<f32>(_e1086.x, _e1086.y, sqrt(clamp((1f - dot(_e1086, _e1086)), 0f, 1f)));
            } else {
                phi_9671_ = ((_e1075.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1098 = phi_9671_;
            let _e1101 = global_7.member_4[2u];
            let _e1103 = (_e1098.xy * _e1101);
            let _e1108 = vec3<f32>(_e1103.x, _e1098.y, _e1098.z);
            let _e1118 = (vec3<f32>(dot(_e906, _e1069), dot(_e906, _e1070), dot(_e906, _e1072)) + vec3<f32>(0f, 0f, 1f));
            let _e1119 = (vec3<f32>(_e1108.x, _e1103.y, _e1108.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1125 = (((_e1118 * dot(_e1118, _e1119)) / vec3(_e1118.z)) - _e1119);
            phi_9678_ = (_e1065 + ((((_e1069 * _e1125.x) + (_e1070 * _e1125.y)) + (_e1072 * _e1125.z)) * _e409.z));
        }
        let _e1137 = phi_9678_;
        let _e1138 = global_11;
        let _e1139 = global_12;
        let _e1140 = global_13;
        let _e1143 = cross(_e1138, _e1139);
        phi_9682_ = normalize(((mat3x3<f32>(cross(_e1139, _e1140), cross(_e1140, _e1138), _e1143) * _e1137) * select(1f, -1f, (dot(_e1143, _e1140) < 0f))));
    } else {
        phi_9683_ = _e908;
        if _e912 {
            let _e1151 = global_9;
            let _e1152 = _e1151.xyz;
            let _e1155 = (_e1152 - (_e908 * dot(_e908, _e1152)));
            phi_9684_ = _e908;
            if (dot(_e1155, _e1155) > 0.000000000001f) {
                let _e1158 = normalize(_e1155);
                let _e1161 = global_9[3u];
                let _e1165 = textureSample(global_14, global_4, _e255);
                let _e1168 = global_7.member_6[2u];
                if (_e1168 > 0.5f) {
                    if (_e1168 > 1.5f) {
                        phi_9498_ = _e1165.xw;
                    } else {
                        phi_9498_ = _e1165.xy;
                    }
                    let _e1174 = phi_9498_;
                    let _e1176 = ((_e1174 * 2f) - vec2<f32>(1f, 1f));
                    phi_9499_ = vec3<f32>(_e1176.x, _e1176.y, sqrt(clamp((1f - dot(_e1176, _e1176)), 0f, 1f)));
                } else {
                    phi_9499_ = ((_e1165.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1188 = phi_9499_;
                let _e1191 = global_7.member_4[2u];
                let _e1193 = (_e1188.xy * _e1191);
                phi_9684_ = normalize((((_e1158 * _e1193.x) + ((cross(_e908, _e1158) * select(1f, -1f, (_e1161 < 0f))) * _e1193.y)) + (_e908 * _e1188.z)));
            }
            let _e1204 = phi_9684_;
            phi_9683_ = _e1204;
        }
        let _e1206 = phi_9683_;
        phi_9682_ = _e1206;
    }
    let _e1208 = phi_9682_;
    let _e1211 = global_7.member_5[3u];
    let _e1212 = (_e1211 > 0.5f);
    if _e1212 {
        let _e1215 = global_7.member_1[2u];
        phi_9679_ = clamp(_e1215, 0f, 1f);
    } else {
        phi_9679_ = 0f;
    }
    let _e1218 = phi_9679_;
    phi_3011_ = _e1212;
    if _e1212 {
        let _e1219 = global_26;
        phi_3011_ = !(_e1219);
    }
    let _e1222 = phi_3011_;
    phi_10359_ = _e1208;
    if (_e1222 && (_e1218 <= 0f)) {
        phi_10359_ = -(_e1208);
    }
    let _e1227 = phi_10359_;
    let _e1229 = global.member_4;
    let _e1231 = normalize(_e1229.xyz);
    let _e1233 = global.member_6;
    let _e1234 = _e1233.xyz;
    let _e1235 = global_16;
    let _e1236 = (_e1234 - _e1235);
    let _e1237 = normalize(_e1236);
    let _e1239 = normalize((_e1231 + _e1237));
    let _e1240 = global_26;
    let _e1242 = (_e857 * select(-1f, 1f, _e1240));
    let _e1244 = global_27[0u];
    let _e1245 = (_e1244 > 0.5f);
    let _e1248 = global.member_5[3u];
    phi_10406_ = 1f;
    phi_10340_ = _e855;
    if ((_e1248 > 0.5f) && _e1245) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1254 = global.member_21[0u];
                let _e1255 = i32(_e1254);
                let _e1257 = global.member_20;
                let _e1262 = global.member_20[3u];
                let _e1263 = (dot(_e1257.xyz, _e1235) + _e1262);
                phi_9685_ = 0i;
                loop {
                    let _e1265 = phi_9685_;
                    local_23 = _e1265;
                    local_24 = _e1265;
                    local_25 = _e1265;
                    local_26 = _e1265;
                    local_27 = _e1265;
                    local_28 = _e1265;
                    local_30 = _e1265;
                    local_31 = _e1265;
                    local_32 = _e1265;
                    let _e1267 = (_e1265 < (_e1255 - 1i));
                    phi_5476_ = _e1267;
                    if _e1267 {
                        let _e1270 = global.member_16[_e1265];
                        phi_5476_ = (_e1263 > _e1270);
                    }
                    let _e1273 = phi_5476_;
                    if _e1273 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_9685_ = (_e1265 + 1i);
                    }
                }
                let _e1277 = local_23;
                let _e1279 = global.member_16[_e1277];
                if (_e1263 > _e1279) {
                    phi_9741_ = vec3<f32>(1f, 1f, 1f);
                    phi_9740_ = 1f;
                    break;
                }
                let _e1283 = local_24;
                let _e1285 = global.member_18[_e1283];
                let _e1287 = (_e1235 + (_e1242 * _e1285));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1291 = local_25;
                        let _e1293 = global.member_14[_e1291];
                        let _e1298 = (_e1293 * vec4<f32>(_e1287.x, _e1287.y, _e1287.z, 1f));
                        let _e1300 = (_e1298.x < 0f);
                        phi_5589_ = _e1300;
                        if !(_e1300) {
                            phi_5589_ = (_e1298.x > 1f);
                        }
                        let _e1304 = phi_5589_;
                        phi_5596_ = _e1304;
                        if !(_e1304) {
                            phi_5596_ = (_e1298.y < 0f);
                        }
                        let _e1309 = phi_5596_;
                        phi_5603_ = _e1309;
                        if !(_e1309) {
                            phi_5603_ = (_e1298.y > 1f);
                        }
                        let _e1314 = phi_5603_;
                        if _e1314 {
                            phi_9698_ = 1f;
                            break;
                        }
                        let _e1316 = local_26;
                        let _e1320 = local_27;
                        let _e1326 = global.member_23;
                        let _e1327 = _e1326.xy;
                        let _e1328 = (vec2<f32>(f32((_e1316 & 1i)), f32((_e1320 >> bitcast<u32>(1i)))) * _e1327);
                        let _e1333 = local_28;
                        let _e1335 = global.member_19[_e1333];
                        let _e1336 = (min(_e1298.z, 1f) - _e1335);
                        let _e1339 = global.member_22;
                        let _e1340 = _e1339.xy;
                        let _e1341 = (_e1340 * 0.5f);
                        let _e1343 = (_e1328 + (_e1298.xy * _e1327));
                        let _e1344 = (_e1328 + _e1341);
                        let _e1346 = ((_e1328 + _e1327) - _e1341);
                        let _e1351 = vec4<f32>(_e1344.x, _e1344.y, _e1346.x, _e1346.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1355 = global.member_22[2u];
                                let _e1356 = i32(_e1355);
                                if (_e1356 <= 0i) {
                                    let _e1360 = clamp(_e1343, _e1351.xy, _e1351.zw);
                                    let _e1365 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1360.x, _e1360.y, _e1336).xy, _e1336);
                                    phi_9697_ = _e1365;
                                    break;
                                }
                                let _e1367 = ((_e1343 / _e1340) + vec2<f32>(0.5f, 0.5f));
                                let _e1368 = floor(_e1367);
                                let _e1369 = (_e1367 - _e1368);
                                let _e1371 = (_e1356 == 1i);
                                if _e1371 {
                                    let _e1372 = (_e1369 * 2f);
                                    local_18[0i] = (vec2<f32>(3f, 3f) - _e1372);
                                    local_18[1i] = (vec2<f32>(1f, 1f) + _e1372);
                                    let _e1378 = local_18[0i];
                                    local_19[0i] = (((vec2<f32>(2f, 2f) - _e1369) / _e1378) - vec2<f32>(1f, 1f));
                                    let _e1382 = local_18[1i];
                                    local_19[1i] = ((_e1369 / _e1382) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1386 = (_e1369 * 3f);
                                    local_18[0i] = (vec2<f32>(4f, 4f) - _e1386);
                                    local_18[1i] = vec2<f32>(7f, 7f);
                                    local_18[2i] = (vec2<f32>(1f, 1f) + _e1386);
                                    let _e1394 = local_18[0i];
                                    local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1369 * 2f)) / _e1394) - vec2<f32>(2f, 2f));
                                    let _e1399 = local_18[1i];
                                    local_19[1i] = ((vec2<f32>(3f, 3f) + _e1369) / _e1399);
                                    let _e1402 = local_18[2i];
                                    local_19[2i] = ((_e1369 / _e1402) + vec2<f32>(2f, 2f));
                                }
                                let _e1407 = select(3i, 2i, _e1371);
                                phi_9690_ = 0f;
                                phi_9687_ = 0i;
                                loop {
                                    let _e1409 = phi_9690_;
                                    let _e1411 = phi_9687_;
                                    local_29 = _e1409;
                                    if (_e1411 < _e1407) {
                                        phi_9696_ = _e1409;
                                        phi_9693_ = 0i;
                                        loop {
                                            let _e1414 = phi_9696_;
                                            let _e1416 = phi_9693_;
                                            local_43 = _e1414;
                                            if (_e1416 < _e1407) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1420 = local_19[_e1416][0u];
                                                let _e1423 = local_19[_e1411][1u];
                                                let _e1429 = clamp((_e1340 * ((_e1368 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1420, _e1423))), _e1351.xy, _e1351.zw);
                                                let _e1432 = local_18[_e1416][0u];
                                                let _e1435 = local_18[_e1411][1u];
                                                let _e1441 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1429.x, _e1429.y, _e1336).xy, _e1336);
                                                phi_9696_ = (_e1414 + ((_e1432 * _e1435) * _e1441));
                                                phi_9693_ = (_e1416 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e3620 = local_43;
                                        phi_9690_ = _e3620;
                                        phi_9687_ = (_e1411 + 1i);
                                    }
                                }
                                let _e1447 = local_29;
                                phi_9697_ = (_e1447 * select(0.0069444445f, 0.0625f, _e1371));
                                break;
                            }
                        }
                        let _e1450 = phi_9697_;
                        phi_9698_ = _e1450;
                        break;
                    }
                }
                let _e1452 = phi_9698_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1454 = local_30;
                let _e1456 = local_20[_e1454];
                let _e1459 = local_31;
                let _e1461 = global.member_17[_e1459];
                phi_9738_ = _e1452;
                phi_9735_ = _e1456;
                if (_e1263 > _e1461) {
                    let _e1465 = ((_e1263 - _e1461) / (_e1279 - _e1461));
                    let _e1467 = local_32;
                    let _e1468 = (_e1467 + 1i);
                    if (_e1468 < _e1255) {
                        let _e1472 = global.member_18[_e1468];
                        let _e1474 = (_e1235 + (_e1242 * _e1472));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1478 = global.member_14[_e1468];
                                let _e1483 = (_e1478 * vec4<f32>(_e1474.x, _e1474.y, _e1474.z, 1f));
                                let _e1485 = (_e1483.x < 0f);
                                phi_5876_ = _e1485;
                                if !(_e1485) {
                                    phi_5876_ = (_e1483.x > 1f);
                                }
                                let _e1489 = phi_5876_;
                                phi_5883_ = _e1489;
                                if !(_e1489) {
                                    phi_5883_ = (_e1483.y < 0f);
                                }
                                let _e1494 = phi_5883_;
                                phi_5890_ = _e1494;
                                if !(_e1494) {
                                    phi_5890_ = (_e1483.y > 1f);
                                }
                                let _e1499 = phi_5890_;
                                if _e1499 {
                                    phi_9718_ = 1f;
                                    break;
                                }
                                let _e1507 = global.member_23;
                                let _e1508 = _e1507.xy;
                                let _e1509 = (vec2<f32>(f32((_e1468 & 1i)), f32((_e1468 >> bitcast<u32>(1i)))) * _e1508);
                                let _e1514 = global.member_19[_e1468];
                                let _e1515 = (min(_e1483.z, 1f) - _e1514);
                                let _e1518 = global.member_22;
                                let _e1519 = _e1518.xy;
                                let _e1520 = (_e1519 * 0.5f);
                                let _e1522 = (_e1509 + (_e1483.xy * _e1508));
                                let _e1523 = (_e1509 + _e1520);
                                let _e1525 = ((_e1509 + _e1508) - _e1520);
                                let _e1530 = vec4<f32>(_e1523.x, _e1523.y, _e1525.x, _e1525.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1534 = global.member_22[2u];
                                        let _e1535 = i32(_e1534);
                                        if (_e1535 <= 0i) {
                                            let _e1539 = clamp(_e1522, _e1530.xy, _e1530.zw);
                                            let _e1544 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1539.x, _e1539.y, _e1515).xy, _e1515);
                                            phi_9717_ = _e1544;
                                            break;
                                        }
                                        let _e1546 = ((_e1522 / _e1519) + vec2<f32>(0.5f, 0.5f));
                                        let _e1547 = floor(_e1546);
                                        let _e1548 = (_e1546 - _e1547);
                                        let _e1550 = (_e1535 == 1i);
                                        if _e1550 {
                                            let _e1551 = (_e1548 * 2f);
                                            local_16[0i] = (vec2<f32>(3f, 3f) - _e1551);
                                            local_16[1i] = (vec2<f32>(1f, 1f) + _e1551);
                                            let _e1557 = local_16[0i];
                                            local_17[0i] = (((vec2<f32>(2f, 2f) - _e1548) / _e1557) - vec2<f32>(1f, 1f));
                                            let _e1561 = local_16[1i];
                                            local_17[1i] = ((_e1548 / _e1561) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1565 = (_e1548 * 3f);
                                            local_16[0i] = (vec2<f32>(4f, 4f) - _e1565);
                                            local_16[1i] = vec2<f32>(7f, 7f);
                                            local_16[2i] = (vec2<f32>(1f, 1f) + _e1565);
                                            let _e1573 = local_16[0i];
                                            local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1548 * 2f)) / _e1573) - vec2<f32>(2f, 2f));
                                            let _e1578 = local_16[1i];
                                            local_17[1i] = ((vec2<f32>(3f, 3f) + _e1548) / _e1578);
                                            let _e1581 = local_16[2i];
                                            local_17[2i] = ((_e1548 / _e1581) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1586 = select(3i, 2i, _e1550);
                                        phi_9710_ = 0f;
                                        phi_9707_ = 0i;
                                        loop {
                                            let _e1588 = phi_9710_;
                                            let _e1590 = phi_9707_;
                                            local_33 = _e1588;
                                            if (_e1590 < _e1586) {
                                                phi_9716_ = _e1588;
                                                phi_9713_ = 0i;
                                                loop {
                                                    let _e1593 = phi_9716_;
                                                    let _e1595 = phi_9713_;
                                                    local_44 = _e1593;
                                                    if (_e1595 < _e1586) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1599 = local_17[_e1595][0u];
                                                        let _e1602 = local_17[_e1590][1u];
                                                        let _e1608 = clamp((_e1519 * ((_e1547 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1599, _e1602))), _e1530.xy, _e1530.zw);
                                                        let _e1611 = local_16[_e1595][0u];
                                                        let _e1614 = local_16[_e1590][1u];
                                                        let _e1620 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1608.x, _e1608.y, _e1515).xy, _e1515);
                                                        phi_9716_ = (_e1593 + ((_e1611 * _e1614) * _e1620));
                                                        phi_9713_ = (_e1595 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3635 = local_44;
                                                phi_9710_ = _e3635;
                                                phi_9707_ = (_e1590 + 1i);
                                            }
                                        }
                                        let _e1626 = local_33;
                                        phi_9717_ = (_e1626 * select(0.0069444445f, 0.0625f, _e1550));
                                        break;
                                    }
                                }
                                let _e1629 = phi_9717_;
                                phi_9718_ = _e1629;
                                break;
                            }
                        }
                        let _e1631 = phi_9718_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1634 = local_21[_e1468];
                        phi_9739_ = mix(_e1452, _e1631, _e1465);
                        phi_9736_ = mix(_e1456, _e1634, vec3(_e1465));
                    } else {
                        phi_9739_ = mix(_e1452, 1f, _e1465);
                        phi_9736_ = _e1456;
                    }
                    let _e1639 = phi_9739_;
                    let _e1641 = phi_9736_;
                    phi_9738_ = _e1639;
                    phi_9735_ = _e1641;
                }
                let _e1643 = phi_9738_;
                let _e1645 = phi_9735_;
                let _e1648 = global.member_22[3u];
                phi_9741_ = select(vec3<f32>(1f, 1f, 1f), _e1645, vec3((_e1648 > 0.5f)));
                phi_9740_ = _e1643;
                break;
            }
        }
        let _e1653 = phi_9741_;
        let _e1655 = phi_9740_;
        phi_10406_ = _e1655;
        phi_10340_ = (_e855 * _e1653);
    }
    let _e1658 = phi_10406_;
    let _e1660 = phi_10340_;
    let _e1662 = global.member_5;
    let _e1666 = global.member_4[3u];
    let _e1667 = (_e1662.xyz * _e1666);
    let _e1668 = (_e860 > 0.5f);
    if _e1668 {
        phi_10074_ = 1f;
    } else {
        let _e1671 = global_7.member_4[3u];
        if _e259 {
            phi_9997_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e409.x > 0f) {
                let _e1676 = textureSampleGrad(global_22, global_4, _e407, _e405.xy, _e405.zw);
                phi_9997_ = (_e1676 * _e409.x);
            }
            let _e1679 = phi_9997_;
            phi_10071_ = _e1679;
            if (_e409.y > 0f) {
                let _e1684 = textureSampleGrad(global_22, global_4, _e403, _e401.xy, _e401.zw);
                phi_10071_ = (_e1679 + (_e1684 * _e409.y));
            }
            let _e1688 = phi_10071_;
            phi_10072_ = _e1688;
            if (_e409.z > 0f) {
                let _e1693 = textureSampleGrad(global_22, global_4, _e399, _e397.xy, _e397.zw);
                phi_10072_ = (_e1688 + (_e1693 * _e409.z));
            }
            let _e1697 = phi_10072_;
            phi_10073_ = _e1697;
        } else {
            let _e1698 = textureSample(global_22, global_4, _e255);
            phi_10073_ = _e1698;
        }
        let _e1700 = phi_10073_;
        phi_10074_ = (1f + (_e1671 * (_e1700.x - 1f)));
    }
    let _e1706 = phi_10074_;
    phi_10166_ = _e1706;
    if _e861 {
        let _e1709 = global_7.member_4[3u];
        if _e259 {
            phi_10099_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e409.x > 0f) {
                let _e1714 = textureSampleGrad(global_28, global_4, _e407, _e405.xy, _e405.zw);
                phi_10099_ = (_e1714 * _e409.x);
            }
            let _e1717 = phi_10099_;
            phi_10111_ = _e1717;
            if (_e409.y > 0f) {
                let _e1722 = textureSampleGrad(global_28, global_4, _e403, _e401.xy, _e401.zw);
                phi_10111_ = (_e1717 + (_e1722 * _e409.y));
            }
            let _e1726 = phi_10111_;
            phi_10112_ = _e1726;
            if (_e409.z > 0f) {
                let _e1731 = textureSampleGrad(global_28, global_4, _e399, _e397.xy, _e397.zw);
                phi_10112_ = (_e1726 + (_e1731 * _e409.z));
            }
            let _e1735 = phi_10112_;
            phi_10113_ = _e1735;
        } else {
            let _e1736 = textureSample(global_28, global_4, _e255);
            phi_10113_ = _e1736;
        }
        let _e1738 = phi_10113_;
        phi_10166_ = ((1f + (_e1709 * (_e1738.x - 1f))) * _e904.w);
    }
    let _e1746 = phi_10166_;
    let _e1748 = global_9[3u];
    let _e1749 = abs(_e1748);
    phi_10508_ = _e1746;
    if (_e1749 > 0f) {
        phi_10508_ = (_e1746 * min(_e1749, 1f));
    }
    let _e1754 = phi_10508_;
    if !(_e1212) {
        let _e1756 = dot(_e1227, _e1231);
        let _e1763 = global_7.member_1[3u];
        let _e1767 = global_7.member_1[2u];
        let _e1774 = global.member_29[0u];
        if (_e1774 > 0.5f) {
            let _e1777 = global.member_29;
            let _e1784 = ((_e1777.z * _e1227.x) - (_e1777.w * _e1227.z));
            let _e1788 = ((_e1777.w * _e1227.x) + (_e1777.z * _e1227.z));
            let _e1792 = (1.092548f * _e1784);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1227.y), (0.488603f * _e1788), (0.488603f * _e1784), (_e1792 * _e1227.y), ((1.092548f * _e1227.y) * _e1788), (0.315392f * (((3f * _e1788) * _e1788) - 1f)), (_e1792 * _e1788), (0.546274f * ((_e1784 * _e1784) - (_e1227.y * _e1227.y))));
            phi_10657_ = vec3<f32>(0f, 0f, 0f);
            phi_10656_ = 0i;
            loop {
                let _e1807 = phi_10657_;
                let _e1809 = phi_10656_;
                local_34 = _e1807;
                if (_e1809 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1813 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e1809, 0i)), 0i);
                    let _e1816 = local_15[_e1809];
                    phi_10657_ = (_e1807 + (_e1813.xyz * _e1816));
                    phi_10656_ = (_e1809 + 1i);
                }
            }
            let _e1821 = local_34;
            let _e1825 = global.member_29[1u];
            phi_10658_ = (max(_e1821, vec3<f32>(0f, 0f, 0f)) * _e1825);
        } else {
            let _e1828 = global.member_9;
            let _e1831 = global.member_8;
            let _e1840 = global.member_8[3u];
            phi_10658_ = (mix(_e1828.xyz, _e1831.xyz, vec3(((_e1227.y * 0.5f) + 0.5f))) * _e1840);
        }
        let _e1843 = phi_10658_;
        let _e1849 = ((_e1660 * ((_e1843 * _e1754) + ((_e1667 * max(_e1756, 0f)) * _e1658))) + ((_e1667 * ((pow(max(dot(_e1227, _e1239), 0f), _e1763) * _e1767) * step(0f, _e1756))) * _e1658));
        let _e1852 = global.member_13[3u];
        phi_10667_ = _e1849;
        if (_e1852 > 0.5f) {
            let _e1855 = global.member_11;
            let _e1860 = global.member_11[3u];
            let _e1862 = global_19;
            let _e1865 = global.member_12;
            let _e1870 = global.member_13;
            let _e1873 = clamp(floor((_e1862.xy * _e1865.xy)), vec2<f32>(0f, 0f), (_e1870.xy - vec2<f32>(1f, 1f)));
            let _e1878 = global.member_12[2u];
            let _e1882 = global.member_12[3u];
            let _e1887 = global.member_13[2u];
            let _e1892 = global.member_13[1u];
            let _e1898 = global.member_13[0u];
            let _e1902 = u32(((((clamp(floor(((log2(max((dot(_e1855.xyz, _e1235) + _e1860), 0.000001f)) * _e1878) + _e1882)), 0f, (_e1887 - 1f)) * _e1892) + _e1873.y) * _e1898) + _e1873.x));
            let _e1909 = global_20.member[(_e1902 >> bitcast<u32>(2i))][(_e1902 & 3u)];
            let _e1910 = (_e1909 & 65535u);
            phi_10668_ = _e1849;
            phi_10665_ = _e1910;
            loop {
                let _e1914 = phi_10668_;
                let _e1916 = phi_10665_;
                local_48 = _e1914;
                if (_e1916 < (_e1910 + (_e1909 >> bitcast<u32>(16i)))) {
                    let _e1919 = (_e1916 / 3u);
                    let _e1926 = global_21.member[(_e1919 >> bitcast<u32>(2i))][(_e1919 & 3u)];
                    let _e1932 = ((_e1926 >> bitcast<u32>(((_e1916 - (_e1919 * 3u)) * 10u))) & 1023u);
                    let _e1935 = global_15.member[_e1932];
                    let _e1937 = (_e1935.xyz - _e1235);
                    let _e1938 = dot(_e1937, _e1937);
                    let _e1940 = (_e1938 * _e1935.w);
                    let _e1943 = clamp((1f - (_e1940 * _e1940)), 0f, 1f);
                    let _e1946 = (_e1937 * inverseSqrt(max(_e1938, 0.00000001f)));
                    let _e1949 = global_17.member[_e1932];
                    let _e1952 = global_18.member[_e1932];
                    let _e1960 = clamp(((dot(-(_e1946), _e1952.xyz) * _e1949.w) + _e1952.w), 0f, 1f);
                    let _e1967 = (_e1949.xyz * ((((_e1943 * _e1943) * _e1960) * _e1960) / max(_e1938, 0.0001f)));
                    phi_10899_ = _e1967;
                    if _e1245 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1971 = global.member_21[2u];
                                let _e1972 = u32(_e1971);
                                if (_e1932 < _e1972) {
                                    let _e1976 = global.member_26[_e1932];
                                    let _e1979 = global.member_15[_e1932];
                                    let _e1988 = (_e1976.z * max((_e1979 * vec4<f32>(_e1235.x, _e1235.y, _e1235.z, 1f)).w, 0f));
                                    let _e1991 = global.member_25[0u];
                                    let _e1997 = global.member_25[1u];
                                    let _e2000 = ((_e1235 + (_e1242 * (_e1988 * _e1991))) + (_e1946 * (_e1988 * _e1997)));
                                    let _e2005 = (_e1979 * vec4<f32>(_e2000.x, _e2000.y, _e2000.z, 1f));
                                    if (_e2005.w <= 0f) {
                                        phi_10845_ = 1f;
                                        break;
                                    }
                                    let _e2010 = (_e2005.xyz / vec3(_e2005.w));
                                    let _e2012 = (_e2010.x < 0f);
                                    phi_6653_ = _e2012;
                                    if !(_e2012) {
                                        phi_6653_ = (_e2010.x > 1f);
                                    }
                                    let _e2016 = phi_6653_;
                                    phi_6660_ = _e2016;
                                    if !(_e2016) {
                                        phi_6660_ = (_e2010.y < 0f);
                                    }
                                    let _e2021 = phi_6660_;
                                    phi_6667_ = _e2021;
                                    if !(_e2021) {
                                        phi_6667_ = (_e2010.y > 1f);
                                    }
                                    let _e2026 = phi_6667_;
                                    phi_6674_ = _e2026;
                                    if !(_e2026) {
                                        phi_6674_ = (_e2010.z > 1f);
                                    }
                                    let _e2031 = phi_6674_;
                                    if _e2031 {
                                        phi_10845_ = 1f;
                                        break;
                                    }
                                    let _e2034 = _e1976.xy;
                                    let _e2036 = global.member_23;
                                    let _e2037 = _e2036.zw;
                                    let _e2039 = global.member_22;
                                    let _e2040 = _e2039.xy;
                                    let _e2041 = (_e2040 * 0.5f);
                                    let _e2043 = (_e2034 + (_e2010.xy * _e2037));
                                    let _e2044 = (_e2034 + _e2041);
                                    let _e2046 = ((_e2034 + _e2037) - _e2041);
                                    let _e2051 = vec4<f32>(_e2044.x, _e2044.y, _e2046.x, _e2046.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2055 = global.member_22[2u];
                                            let _e2056 = i32(_e2055);
                                            if (_e2056 <= 0i) {
                                                let _e2060 = clamp(_e2043, _e2051.xy, _e2051.zw);
                                                let _e2065 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2060.x, _e2060.y, _e2010.z).xy, _e2010.z);
                                                phi_10844_ = _e2065;
                                                break;
                                            }
                                            let _e2067 = ((_e2043 / _e2040) + vec2<f32>(0.5f, 0.5f));
                                            let _e2068 = floor(_e2067);
                                            let _e2069 = (_e2067 - _e2068);
                                            let _e2071 = (_e2056 == 1i);
                                            if _e2071 {
                                                let _e2072 = (_e2069 * 2f);
                                                local_11[0i] = (vec2<f32>(3f, 3f) - _e2072);
                                                local_11[1i] = (vec2<f32>(1f, 1f) + _e2072);
                                                let _e2078 = local_11[0i];
                                                local_12[0i] = (((vec2<f32>(2f, 2f) - _e2069) / _e2078) - vec2<f32>(1f, 1f));
                                                let _e2082 = local_11[1i];
                                                local_12[1i] = ((_e2069 / _e2082) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e2086 = (_e2069 * 3f);
                                                local_11[0i] = (vec2<f32>(4f, 4f) - _e2086);
                                                local_11[1i] = vec2<f32>(7f, 7f);
                                                local_11[2i] = (vec2<f32>(1f, 1f) + _e2086);
                                                let _e2094 = local_11[0i];
                                                local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2069 * 2f)) / _e2094) - vec2<f32>(2f, 2f));
                                                let _e2099 = local_11[1i];
                                                local_12[1i] = ((vec2<f32>(3f, 3f) + _e2069) / _e2099);
                                                let _e2102 = local_11[2i];
                                                local_12[2i] = ((_e2069 / _e2102) + vec2<f32>(2f, 2f));
                                            }
                                            let _e2107 = select(3i, 2i, _e2071);
                                            phi_10837_ = 0f;
                                            phi_10834_ = 0i;
                                            loop {
                                                let _e2109 = phi_10837_;
                                                let _e2111 = phi_10834_;
                                                local_35 = _e2109;
                                                if (_e2111 < _e2107) {
                                                    phi_10843_ = _e2109;
                                                    phi_10840_ = 0i;
                                                    loop {
                                                        let _e2114 = phi_10843_;
                                                        let _e2116 = phi_10840_;
                                                        local_46 = _e2114;
                                                        if (_e2116 < _e2107) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e2120 = local_12[_e2116][0u];
                                                            let _e2123 = local_12[_e2111][1u];
                                                            let _e2129 = clamp((_e2040 * ((_e2068 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2120, _e2123))), _e2051.xy, _e2051.zw);
                                                            let _e2132 = local_11[_e2116][0u];
                                                            let _e2135 = local_11[_e2111][1u];
                                                            let _e2141 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2129.x, _e2129.y, _e2010.z).xy, _e2010.z);
                                                            phi_10843_ = (_e2114 + ((_e2132 * _e2135) * _e2141));
                                                            phi_10840_ = (_e2116 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3675 = local_46;
                                                    phi_10837_ = _e3675;
                                                    phi_10834_ = (_e2111 + 1i);
                                                }
                                            }
                                            let _e2147 = local_35;
                                            phi_10844_ = (_e2147 * select(0.0069444445f, 0.0625f, _e2071));
                                            break;
                                        }
                                    }
                                    let _e2150 = phi_10844_;
                                    phi_10845_ = _e2150;
                                    break;
                                }
                                let _e2151 = (_e1932 - _e1972);
                                let _e2154 = global.member_21[3u];
                                if (_e2151 >= u32(_e2154)) {
                                    phi_10845_ = 1f;
                                    break;
                                }
                                let _e2159 = global.member_27[_e2151];
                                let _e2162 = global.member_28[_e2151];
                                let _e2164 = _e2159.xyz;
                                let _e2167 = (_e2159.w * length((_e1235 - _e2164)));
                                let _e2170 = global.member_25[0u];
                                let _e2176 = global.member_25[1u];
                                let _e2180 = (((_e1235 + (_e1242 * (_e2167 * _e2170))) + (_e1946 * (_e2167 * _e2176))) - _e2164);
                                let _e2181 = abs(_e2180);
                                let _e2184 = (_e2181.x >= _e2181.y);
                                phi_6744_ = _e2184;
                                if _e2184 {
                                    phi_6744_ = (_e2181.x >= _e2181.z);
                                }
                                let _e2188 = phi_6744_;
                                if _e2188 {
                                    phi_10821_ = select(1i, 0i, (_e2180.x > 0f));
                                    phi_10819_ = _e2181.x;
                                } else {
                                    let _e2193 = (_e2181.y >= _e2181.z);
                                    if _e2193 {
                                        phi_10822_ = select(3i, 2i, (_e2180.y > 0f));
                                    } else {
                                        phi_10822_ = select(5i, 4i, (_e2180.z > 0f));
                                    }
                                    let _e2201 = phi_10822_;
                                    phi_10821_ = _e2201;
                                    phi_10819_ = select(_e2181.z, _e2181.y, _e2193);
                                }
                                let _e2204 = phi_10821_;
                                let _e2206 = phi_10819_;
                                if (_e2206 <= 0f) {
                                    phi_10845_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2209 = local_13[_e2204];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2212 = local_14[_e2204];
                                let _e2217 = global.member_24[2u];
                                let _e2220 = (vec2<f32>(dot(_e2180, _e2209), dot(_e2180, _e2212)) / vec2((_e2206 * _e2217)));
                                let _e2224 = (_e2162.z + (_e2162.w / _e2206));
                                if (_e2224 > 1f) {
                                    phi_10845_ = 1f;
                                    break;
                                }
                                let _e2239 = global.member_24;
                                let _e2240 = _e2239.xy;
                                let _e2242 = (_e2162.xy + (vec2<f32>(f32((_e2204 - (i32(floor((f32(_e2204) / f32(3i)))) * 3i))), f32((_e2204 / 3i))) * _e2240));
                                let _e2251 = global.member_22;
                                let _e2252 = _e2251.xy;
                                let _e2253 = (_e2252 * 0.5f);
                                let _e2255 = (_e2242 + (vec2<f32>((0.5f + (0.5f * _e2220.x)), (0.5f - (0.5f * _e2220.y))) * _e2240));
                                let _e2256 = (_e2242 + _e2253);
                                let _e2258 = ((_e2242 + _e2240) - _e2253);
                                let _e2263 = vec4<f32>(_e2256.x, _e2256.y, _e2258.x, _e2258.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2267 = global.member_22[2u];
                                        let _e2268 = i32(_e2267);
                                        if (_e2268 <= 0i) {
                                            let _e2272 = clamp(_e2255, _e2263.xy, _e2263.zw);
                                            let _e2277 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2272.x, _e2272.y, _e2224).xy, _e2224);
                                            phi_10833_ = _e2277;
                                            break;
                                        }
                                        let _e2279 = ((_e2255 / _e2252) + vec2<f32>(0.5f, 0.5f));
                                        let _e2280 = floor(_e2279);
                                        let _e2281 = (_e2279 - _e2280);
                                        let _e2283 = (_e2268 == 1i);
                                        if _e2283 {
                                            let _e2284 = (_e2281 * 2f);
                                            local_9[0i] = (vec2<f32>(3f, 3f) - _e2284);
                                            local_9[1i] = (vec2<f32>(1f, 1f) + _e2284);
                                            let _e2290 = local_9[0i];
                                            local_10[0i] = (((vec2<f32>(2f, 2f) - _e2281) / _e2290) - vec2<f32>(1f, 1f));
                                            let _e2294 = local_9[1i];
                                            local_10[1i] = ((_e2281 / _e2294) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2298 = (_e2281 * 3f);
                                            local_9[0i] = (vec2<f32>(4f, 4f) - _e2298);
                                            local_9[1i] = vec2<f32>(7f, 7f);
                                            local_9[2i] = (vec2<f32>(1f, 1f) + _e2298);
                                            let _e2306 = local_9[0i];
                                            local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2281 * 2f)) / _e2306) - vec2<f32>(2f, 2f));
                                            let _e2311 = local_9[1i];
                                            local_10[1i] = ((vec2<f32>(3f, 3f) + _e2281) / _e2311);
                                            let _e2314 = local_9[2i];
                                            local_10[2i] = ((_e2281 / _e2314) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2319 = select(3i, 2i, _e2283);
                                        phi_10826_ = 0f;
                                        phi_10823_ = 0i;
                                        loop {
                                            let _e2321 = phi_10826_;
                                            let _e2323 = phi_10823_;
                                            local_36 = _e2321;
                                            if (_e2323 < _e2319) {
                                                phi_10832_ = _e2321;
                                                phi_10829_ = 0i;
                                                loop {
                                                    let _e2326 = phi_10832_;
                                                    let _e2328 = phi_10829_;
                                                    local_47 = _e2326;
                                                    if (_e2328 < _e2319) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2332 = local_10[_e2328][0u];
                                                        let _e2335 = local_10[_e2323][1u];
                                                        let _e2341 = clamp((_e2252 * ((_e2280 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2332, _e2335))), _e2263.xy, _e2263.zw);
                                                        let _e2344 = local_9[_e2328][0u];
                                                        let _e2347 = local_9[_e2323][1u];
                                                        let _e2353 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2341.x, _e2341.y, _e2224).xy, _e2224);
                                                        phi_10832_ = (_e2326 + ((_e2344 * _e2347) * _e2353));
                                                        phi_10829_ = (_e2328 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3687 = local_47;
                                                phi_10826_ = _e3687;
                                                phi_10823_ = (_e2323 + 1i);
                                            }
                                        }
                                        let _e2359 = local_36;
                                        phi_10833_ = (_e2359 * select(0.0069444445f, 0.0625f, _e2283));
                                        break;
                                    }
                                }
                                let _e2362 = phi_10833_;
                                phi_10845_ = _e2362;
                                break;
                            }
                        }
                        let _e2364 = phi_10845_;
                        phi_10899_ = (_e1967 * _e2364);
                    }
                    let _e2367 = phi_10899_;
                    let _e2368 = dot(_e1227, _e1946);
                    local_45 = (_e1914 + (((_e1660 * max(_e2368, 0f)) * _e2367) + (_e2367 * ((pow(max(dot(_e1227, normalize((_e1946 + _e1237))), 0f), _e1763) * _e1767) * step(0f, _e2368)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3667 = local_45;
                    phi_10668_ = _e3667;
                    phi_10665_ = (_e1916 + bitcast<u32>(1i));
                }
            }
            let _e3697 = local_48;
            phi_10667_ = _e3697;
        }
        let _e2386 = phi_10667_;
        phi_10666_ = _e2386;
    } else {
        if _e259 {
            phi_10196_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e409.x > 0f) {
                let _e2391 = textureSampleGrad(global_28, global_4, _e407, _e405.xy, _e405.zw);
                phi_10196_ = (_e2391 * _e409.x);
            }
            let _e2394 = phi_10196_;
            phi_10210_ = _e2394;
            if (_e409.y > 0f) {
                let _e2399 = textureSampleGrad(global_28, global_4, _e403, _e401.xy, _e401.zw);
                phi_10210_ = (_e2394 + (_e2399 * _e409.y));
            }
            let _e2403 = phi_10210_;
            phi_10211_ = _e2403;
            if (_e409.z > 0f) {
                let _e2408 = textureSampleGrad(global_28, global_4, _e399, _e397.xy, _e397.zw);
                phi_10211_ = (_e2403 + (_e2408 * _e409.z));
            }
            let _e2412 = phi_10211_;
            phi_10212_ = _e2412;
        } else {
            let _e2413 = textureSample(global_28, global_4, _e255);
            phi_10212_ = _e2413;
        }
        let _e2415 = phi_10212_;
        let _e2418 = global_7.member_4[0u];
        let _e2421 = clamp((_e2418 * _e2415.z), 0f, 1f);
        let _e2424 = global_7.member_4[1u];
        let _e2427 = clamp((_e2424 * _e2415.y), 0.045f, 1f);
        phi_10349_ = _e2421;
        phi_10331_ = _e2427;
        if (_e853 > 0f) {
            phi_10349_ = mix(_e2421, _e851.y, _e853);
            phi_10331_ = mix(_e2427, max(_e851.x, 0.045f), _e853);
        }
        let _e2435 = phi_10349_;
        let _e2437 = phi_10331_;
        let _e2438 = (_e2437 * _e2437);
        let _e2440 = (_e1660 * (1f - _e2435));
        let _e2442 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1660, vec3(_e2435));
        let _e2443 = (_e1218 > 0f);
        phi_10390_ = _e1227;
        if _e2443 {
            let _e2444 = dpdx(_e1235);
            let _e2445 = dpdy(_e1235);
            let _e2446 = cross(_e2444, _e2445);
            phi_10391_ = _e1227;
            if (dot(_e2446, _e2446) > 0.00000000000000000001f) {
                phi_10391_ = normalize(((normalize(_e2446) * select(1f, -1f, (dot(_e2446, _e1237) < 0f))) + (_e1227 - _e857)));
            }
            let _e2458 = phi_10391_;
            phi_10390_ = _e2458;
        }
        let _e2460 = phi_10390_;
        let _e2462 = max(dot(_e2460, _e1237), 0.0001f);
        let _e2465 = dot(_e2460, _e1231);
        let _e2466 = clamp(_e2465, 0f, 1f);
        let _e2468 = clamp(dot(_e2460, _e1239), 0f, 1f);
        let _e2470 = clamp(dot(_e1237, _e1239), 0f, 1f);
        phi_10395_ = _e2462;
        phi_10394_ = _e2470;
        if _e2443 {
            phi_10395_ = max(_e2462, 0.5f);
            phi_10394_ = max(_e2470, 0.5f);
        }
        let _e2474 = phi_10395_;
        let _e2476 = phi_10394_;
        let _e2479 = (vec3<f32>(1f, 1f, 1f) - _e2442);
        let _e2481 = (_e2442 + (_e2479 * pow((1f - _e2476), 5f)));
        let _e2482 = (_e2438 * _e2438);
        let _e2484 = (_e2482 - 1f);
        let _e2486 = (((_e2468 * _e2468) * _e2484) + 1f);
        let _e2491 = (1f - _e2482);
        let _e2494 = sqrt((((_e2474 * _e2474) * _e2491) + _e2482));
        let _e2513 = ((((((vec3<f32>(1f, 1f, 1f) - _e2481) * _e2440) * clamp(dot(_e1227, _e1231), 0f, 1f)) + (((_e2481 * ((_e2482 / ((3.1415927f * _e2486) * _e2486)) * (0.5f / max(((_e2466 * _e2494) + (_e2474 * sqrt((((_e2466 * _e2466) * _e2491) + _e2482)))), 0.00001f)))) * 3.1415927f) * _e2466)) * _e1667) * _e1658);
        phi_10522_ = _e2513;
        if _e2443 {
            phi_10522_ = (_e2513 + (((((_e2440 * _e1667) * _e1658) * _e1218) * clamp(-(_e2465), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1237), _e1231), 0f, 1f), 3f)))));
        }
        let _e2529 = phi_10522_;
        let _e2532 = global.member_29[0u];
        if (_e2532 > 0.5f) {
            let _e2538 = textureSample(global_5, global_6, (((vec2<f32>(_e2474, _e2437) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2541 = global.member_29;
            let _e2548 = ((_e2541.z * _e1227.x) - (_e2541.w * _e1227.z));
            let _e2552 = ((_e2541.w * _e1227.x) + (_e2541.z * _e1227.z));
            let _e2556 = (1.092548f * _e2548);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1227.y), (0.488603f * _e2552), (0.488603f * _e2548), (_e2556 * _e1227.y), ((1.092548f * _e1227.y) * _e2552), (0.315392f * (((3f * _e2552) * _e2552) - 1f)), (_e2556 * _e2552), (0.546274f * ((_e2548 * _e2548) - (_e1227.y * _e1227.y))));
            phi_10426_ = vec3<f32>(0f, 0f, 0f);
            phi_10425_ = 0i;
            loop {
                let _e2571 = phi_10426_;
                let _e2573 = phi_10425_;
                local_37 = _e2571;
                if (_e2573 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2577 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e2573, 0i)), 0i);
                    let _e2580 = local_8[_e2573];
                    phi_10426_ = (_e2571 + (_e2577.xyz * _e2580));
                    phi_10425_ = (_e2573 + 1i);
                }
            }
            let _e2585 = local_37;
            let _e2589 = global.member_29[1u];
            let _e2592 = reflect(-(_e1237), _e2460);
            let _e2609 = vec2<f32>(((atan2(((_e2541.z * _e2592.x) - (_e2541.w * _e2592.z)), -(((_e2541.w * _e2592.x) + (_e2541.z * _e2592.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2592.y, -1f, 1f)) * 0.31830987f));
            let _e2610 = (_e2437 * 5f);
            let _e2612 = min(i32(_e2610), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2614 = local_6[_e2612];
            let _e2618 = ((_e2609 * vec2<f32>(_e2614.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2619 = floor(_e2618);
            let _e2620 = (_e2618 - _e2619);
            let _e2622 = i32(_e2619.x);
            let _e2624 = i32(_e2619.y);
            phi_10429_ = _e2622;
            if (_e2622 < 0i) {
                phi_10429_ = (_e2622 + _e2614.z);
            }
            let _e2629 = phi_10429_;
            phi_10430_ = _e2629;
            if (_e2629 >= _e2614.z) {
                phi_10430_ = (_e2629 - _e2614.z);
            }
            let _e2634 = phi_10430_;
            let _e2635 = (_e2634 + 1i);
            let _e2637 = select(_e2635, 0i, (_e2635 == _e2614.z));
            let _e2641 = min((_e2624 + 1i), (_e2614.w - 1i));
            let _e2642 = max(_e2624, 0i);
            let _e2643 = _e2614.xy;
            let _e2646 = textureLoad(global_3, (_e2643 + vec2<i32>(_e2634, _e2642)), 0i);
            let _e2650 = textureLoad(global_3, (_e2643 + vec2<i32>(_e2637, _e2642)), 0i);
            let _e2654 = textureLoad(global_3, (_e2643 + vec2<i32>(_e2634, _e2641)), 0i);
            let _e2658 = textureLoad(global_3, (_e2643 + vec2<i32>(_e2637, _e2641)), 0i);
            let _e2661 = vec3(_e2620.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2669 = local_7[(_e2612 + 1i)];
            let _e2673 = ((_e2609 * vec2<f32>(_e2669.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2674 = floor(_e2673);
            let _e2675 = (_e2673 - _e2674);
            let _e2677 = i32(_e2674.x);
            let _e2679 = i32(_e2674.y);
            phi_10436_ = _e2677;
            if (_e2677 < 0i) {
                phi_10436_ = (_e2677 + _e2669.z);
            }
            let _e2684 = phi_10436_;
            phi_10437_ = _e2684;
            if (_e2684 >= _e2669.z) {
                phi_10437_ = (_e2684 - _e2669.z);
            }
            let _e2689 = phi_10437_;
            let _e2690 = (_e2689 + 1i);
            let _e2692 = select(_e2690, 0i, (_e2690 == _e2669.z));
            let _e2696 = min((_e2679 + 1i), (_e2669.w - 1i));
            let _e2697 = max(_e2679, 0i);
            let _e2698 = _e2669.xy;
            let _e2701 = textureLoad(global_3, (_e2698 + vec2<i32>(_e2689, _e2697)), 0i);
            let _e2705 = textureLoad(global_3, (_e2698 + vec2<i32>(_e2692, _e2697)), 0i);
            let _e2709 = textureLoad(global_3, (_e2698 + vec2<i32>(_e2689, _e2696)), 0i);
            let _e2713 = textureLoad(global_3, (_e2698 + vec2<i32>(_e2692, _e2696)), 0i);
            let _e2716 = vec3(_e2675.x);
            phi_10480_ = (max(_e2585, vec3<f32>(0f, 0f, 0f)) * _e2589);
            phi_10468_ = _e2538.xy;
            phi_10444_ = (mix(mix(mix(_e2646.xyz, _e2650.xyz, _e2661), mix(_e2654.xyz, _e2658.xyz, _e2661), vec3(_e2620.y)), mix(mix(_e2701.xyz, _e2705.xyz, _e2716), mix(_e2709.xyz, _e2713.xyz, _e2716), vec3(_e2675.y)), vec3((_e2610 - f32(_e2612)))) * _e2589);
        } else {
            let _e2728 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2437) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e2741 = global.member_9;
            let _e2742 = _e2741.xyz;
            let _e2744 = global.member_8;
            let _e2745 = _e2744.xyz;
            let _e2753 = global.member_8[3u];
            let _e2754 = (mix(_e2742, _e2745, vec3(((_e1227.y * 0.5f) + 0.5f))) * _e2753);
            phi_10480_ = _e2754;
            phi_10468_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e2728.x * _e2728.x), exp2((-9.28f * _e2474))) * _e2728.x) + _e2728.y)) + _e2728.zw);
            phi_10444_ = mix((mix(_e2742, _e2745, vec3(((reflect(-(_e1237), _e2460).y * 0.5f) + 0.5f))) * _e2753), _e2754, vec3(_e2437));
        }
        let _e2766 = phi_10480_;
        let _e2768 = phi_10468_;
        let _e2770 = phi_10444_;
        phi_3524_ = _e1668;
        if _e1668 {
            let _e2773 = global.member_33[2u];
            phi_3524_ = (_e2773 > 0.5f);
        }
        let _e2776 = phi_3524_;
        phi_10489_ = _e2770;
        if _e2776 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2779 = global.member_31;
                    let _e2780 = _e2779.xyz;
                    let _e2783 = global.member_33[0u];
                    let _e2788 = global.member_31[3u];
                    let _e2797 = global.member_32[1u];
                    let _e2803 = global.member_32[0u];
                    let _e2806 = (((_e2803 * (1f - smoothstep((_e2783 * 0.5f), _e2783, abs((dot(_e2780, _e1235) - _e2788))))) * smoothstep(0.5f, 0.9f, dot(_e1242, _e2780))) * (1f - smoothstep((_e2797 * 0.5f), _e2797, _e2437)));
                    if (_e2806 <= 0f) {
                        phi_10465_ = _e2770;
                        break;
                    }
                    let _e2813 = global.member_32[3u];
                    let _e2815 = (_e1235 + ((_e1227 - (_e2780 * dot(_e1227, _e2780))) * _e2813));
                    let _e2817 = global.member_30;
                    let _e2822 = (_e2817 * vec4<f32>(_e2815.x, _e2815.y, _e2815.z, 1f));
                    let _e2834 = global.member_32[2u];
                    phi_10464_ = 0f;
                    phi_10463_ = vec3<f32>(0f, 0f, 0f);
                    phi_10462_ = 0i;
                    loop {
                        let _e2837 = phi_10464_;
                        let _e2839 = phi_10463_;
                        let _e2841 = phi_10462_;
                        local_38 = _e2839;
                        local_39 = _e2837;
                        if (_e2841 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e2843 = f32(_e2841);
                            let _e2848 = (_e2843 * 2.3999631f);
                            let _e2852 = global.member_33[1u];
                            let _e2857 = ((((vec2<f32>(_e2822.x, -(_e2822.y)) / vec2(_e2822.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e2848) * _e2852), sin(_e2848)) * (sqrt(((_e2843 + 0.5f) * 0.083333336f)) * (_e2834 * _e2437))));
                            let _e2859 = min(_e2857, (vec2<f32>(1f, 1f) - _e2857));
                            let _e2863 = smoothstep(0f, 0.04f, min(_e2859.x, _e2859.y));
                            let _e2865 = textureSampleLevel(global_22, global_4, clamp(_e2857, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e2866 = _e2865.xyz;
                            phi_10464_ = (_e2837 + (_e2865.w * _e2863));
                            phi_10463_ = (_e2839 + ((_e2866 / (vec3<f32>(1f, 1f, 1f) - min(_e2866, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e2863));
                            phi_10462_ = (_e2841 + 1i);
                        }
                    }
                    let _e2877 = local_38;
                    let _e2880 = local_39;
                    phi_10465_ = mix(_e2770, ((_e2877 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e2770 * (1f - (_e2880 * 0.083333336f)))), vec3(_e2806));
                    break;
                }
            }
            let _e2888 = phi_10465_;
            phi_10489_ = _e2888;
        }
        let _e2890 = phi_10489_;
        let _e2895 = ((_e2442 * _e2768.x) + vec3(_e2768.y));
        let _e2902 = (_e2529 + (((((vec3<f32>(1f, 1f, 1f) - _e2895) * _e2440) * _e2766) + (_e2895 * _e2890)) * _e1754));
        let _e2905 = global.member_13[3u];
        phi_10669_ = _e2902;
        if (_e2905 > 0.5f) {
            let _e2908 = global.member_11;
            let _e2913 = global.member_11[3u];
            let _e2915 = global_19;
            let _e2918 = global.member_12;
            let _e2923 = global.member_13;
            let _e2926 = clamp(floor((_e2915.xy * _e2918.xy)), vec2<f32>(0f, 0f), (_e2923.xy - vec2<f32>(1f, 1f)));
            let _e2931 = global.member_12[2u];
            let _e2935 = global.member_12[3u];
            let _e2940 = global.member_13[2u];
            let _e2945 = global.member_13[1u];
            let _e2951 = global.member_13[0u];
            let _e2955 = u32(((((clamp(floor(((log2(max((dot(_e2908.xyz, _e1235) + _e2913), 0.000001f)) * _e2931) + _e2935)), 0f, (_e2940 - 1f)) * _e2945) + _e2926.y) * _e2951) + _e2926.x));
            let _e2962 = global_20.member[(_e2955 >> bitcast<u32>(2i))][(_e2955 & 3u)];
            let _e2963 = (_e2962 & 65535u);
            phi_10622_ = _e2902;
            phi_10525_ = _e2963;
            loop {
                let _e2967 = phi_10622_;
                let _e2969 = phi_10525_;
                local_52 = _e2967;
                if (_e2969 < (_e2963 + (_e2962 >> bitcast<u32>(16i)))) {
                    let _e2972 = (_e2969 / 3u);
                    let _e2979 = global_21.member[(_e2972 >> bitcast<u32>(2i))][(_e2972 & 3u)];
                    let _e2985 = ((_e2979 >> bitcast<u32>(((_e2969 - (_e2972 * 3u)) * 10u))) & 1023u);
                    let _e2988 = global_15.member[_e2985];
                    let _e2990 = (_e2988.xyz - _e1235);
                    let _e2991 = dot(_e2990, _e2990);
                    let _e2993 = (_e2991 * _e2988.w);
                    let _e2996 = clamp((1f - (_e2993 * _e2993)), 0f, 1f);
                    let _e2999 = (_e2990 * inverseSqrt(max(_e2991, 0.00000001f)));
                    let _e3002 = global_17.member[_e2985];
                    let _e3005 = global_18.member[_e2985];
                    let _e3013 = clamp(((dot(-(_e2999), _e3005.xyz) * _e3002.w) + _e3005.w), 0f, 1f);
                    let _e3020 = (_e3002.xyz * ((((_e2996 * _e2996) * _e3013) * _e3013) / max(_e2991, 0.0001f)));
                    phi_10620_ = _e3020;
                    if _e1245 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3024 = global.member_21[2u];
                                let _e3025 = u32(_e3024);
                                if (_e2985 < _e3025) {
                                    let _e3029 = global.member_26[_e2985];
                                    let _e3032 = global.member_15[_e2985];
                                    let _e3041 = (_e3029.z * max((_e3032 * vec4<f32>(_e1235.x, _e1235.y, _e1235.z, 1f)).w, 0f));
                                    let _e3044 = global.member_25[0u];
                                    let _e3050 = global.member_25[1u];
                                    let _e3053 = ((_e1235 + (_e1242 * (_e3041 * _e3044))) + (_e2999 * (_e3041 * _e3050)));
                                    let _e3058 = (_e3032 * vec4<f32>(_e3053.x, _e3053.y, _e3053.z, 1f));
                                    if (_e3058.w <= 0f) {
                                        phi_10552_ = 1f;
                                        break;
                                    }
                                    let _e3063 = (_e3058.xyz / vec3(_e3058.w));
                                    let _e3065 = (_e3063.x < 0f);
                                    phi_8396_ = _e3065;
                                    if !(_e3065) {
                                        phi_8396_ = (_e3063.x > 1f);
                                    }
                                    let _e3069 = phi_8396_;
                                    phi_8403_ = _e3069;
                                    if !(_e3069) {
                                        phi_8403_ = (_e3063.y < 0f);
                                    }
                                    let _e3074 = phi_8403_;
                                    phi_8410_ = _e3074;
                                    if !(_e3074) {
                                        phi_8410_ = (_e3063.y > 1f);
                                    }
                                    let _e3079 = phi_8410_;
                                    phi_8417_ = _e3079;
                                    if !(_e3079) {
                                        phi_8417_ = (_e3063.z > 1f);
                                    }
                                    let _e3084 = phi_8417_;
                                    if _e3084 {
                                        phi_10552_ = 1f;
                                        break;
                                    }
                                    let _e3087 = _e3029.xy;
                                    let _e3089 = global.member_23;
                                    let _e3090 = _e3089.zw;
                                    let _e3092 = global.member_22;
                                    let _e3093 = _e3092.xy;
                                    let _e3094 = (_e3093 * 0.5f);
                                    let _e3096 = (_e3087 + (_e3063.xy * _e3090));
                                    let _e3097 = (_e3087 + _e3094);
                                    let _e3099 = ((_e3087 + _e3090) - _e3094);
                                    let _e3104 = vec4<f32>(_e3097.x, _e3097.y, _e3099.x, _e3099.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3108 = global.member_22[2u];
                                            let _e3109 = i32(_e3108);
                                            if (_e3109 <= 0i) {
                                                let _e3113 = clamp(_e3096, _e3104.xy, _e3104.zw);
                                                let _e3118 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3113.x, _e3113.y, _e3063.z).xy, _e3063.z);
                                                phi_10551_ = _e3118;
                                                break;
                                            }
                                            let _e3120 = ((_e3096 / _e3093) + vec2<f32>(0.5f, 0.5f));
                                            let _e3121 = floor(_e3120);
                                            let _e3122 = (_e3120 - _e3121);
                                            let _e3124 = (_e3109 == 1i);
                                            if _e3124 {
                                                let _e3125 = (_e3122 * 2f);
                                                local_2[0i] = (vec2<f32>(3f, 3f) - _e3125);
                                                local_2[1i] = (vec2<f32>(1f, 1f) + _e3125);
                                                let _e3131 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(2f, 2f) - _e3122) / _e3131) - vec2<f32>(1f, 1f));
                                                let _e3135 = local_2[1i];
                                                local_3[1i] = ((_e3122 / _e3135) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e3139 = (_e3122 * 3f);
                                                local_2[0i] = (vec2<f32>(4f, 4f) - _e3139);
                                                local_2[1i] = vec2<f32>(7f, 7f);
                                                local_2[2i] = (vec2<f32>(1f, 1f) + _e3139);
                                                let _e3147 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3122 * 2f)) / _e3147) - vec2<f32>(2f, 2f));
                                                let _e3152 = local_2[1i];
                                                local_3[1i] = ((vec2<f32>(3f, 3f) + _e3122) / _e3152);
                                                let _e3155 = local_2[2i];
                                                local_3[2i] = ((_e3122 / _e3155) + vec2<f32>(2f, 2f));
                                            }
                                            let _e3160 = select(3i, 2i, _e3124);
                                            phi_10544_ = 0f;
                                            phi_10541_ = 0i;
                                            loop {
                                                let _e3162 = phi_10544_;
                                                let _e3164 = phi_10541_;
                                                local_40 = _e3162;
                                                if (_e3164 < _e3160) {
                                                    phi_10550_ = _e3162;
                                                    phi_10547_ = 0i;
                                                    loop {
                                                        let _e3167 = phi_10550_;
                                                        let _e3169 = phi_10547_;
                                                        local_50 = _e3167;
                                                        if (_e3169 < _e3160) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3173 = local_3[_e3169][0u];
                                                            let _e3176 = local_3[_e3164][1u];
                                                            let _e3182 = clamp((_e3093 * ((_e3121 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3173, _e3176))), _e3104.xy, _e3104.zw);
                                                            let _e3185 = local_2[_e3169][0u];
                                                            let _e3188 = local_2[_e3164][1u];
                                                            let _e3194 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3182.x, _e3182.y, _e3063.z).xy, _e3063.z);
                                                            phi_10550_ = (_e3167 + ((_e3185 * _e3188) * _e3194));
                                                            phi_10547_ = (_e3169 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3737 = local_50;
                                                    phi_10544_ = _e3737;
                                                    phi_10541_ = (_e3164 + 1i);
                                                }
                                            }
                                            let _e3200 = local_40;
                                            phi_10551_ = (_e3200 * select(0.0069444445f, 0.0625f, _e3124));
                                            break;
                                        }
                                    }
                                    let _e3203 = phi_10551_;
                                    phi_10552_ = _e3203;
                                    break;
                                }
                                let _e3204 = (_e2985 - _e3025);
                                let _e3207 = global.member_21[3u];
                                if (_e3204 >= u32(_e3207)) {
                                    phi_10552_ = 1f;
                                    break;
                                }
                                let _e3212 = global.member_27[_e3204];
                                let _e3215 = global.member_28[_e3204];
                                let _e3217 = _e3212.xyz;
                                let _e3220 = (_e3212.w * length((_e1235 - _e3217)));
                                let _e3223 = global.member_25[0u];
                                let _e3229 = global.member_25[1u];
                                let _e3233 = (((_e1235 + (_e1242 * (_e3220 * _e3223))) + (_e2999 * (_e3220 * _e3229))) - _e3217);
                                let _e3234 = abs(_e3233);
                                let _e3237 = (_e3234.x >= _e3234.y);
                                phi_8487_ = _e3237;
                                if _e3237 {
                                    phi_8487_ = (_e3234.x >= _e3234.z);
                                }
                                let _e3241 = phi_8487_;
                                if _e3241 {
                                    phi_10528_ = select(1i, 0i, (_e3233.x > 0f));
                                    phi_10526_ = _e3234.x;
                                } else {
                                    let _e3246 = (_e3234.y >= _e3234.z);
                                    if _e3246 {
                                        phi_10529_ = select(3i, 2i, (_e3233.y > 0f));
                                    } else {
                                        phi_10529_ = select(5i, 4i, (_e3233.z > 0f));
                                    }
                                    let _e3254 = phi_10529_;
                                    phi_10528_ = _e3254;
                                    phi_10526_ = select(_e3234.z, _e3234.y, _e3246);
                                }
                                let _e3257 = phi_10528_;
                                let _e3259 = phi_10526_;
                                if (_e3259 <= 0f) {
                                    phi_10552_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3262 = local_4[_e3257];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3265 = local_5[_e3257];
                                let _e3270 = global.member_24[2u];
                                let _e3273 = (vec2<f32>(dot(_e3233, _e3262), dot(_e3233, _e3265)) / vec2((_e3259 * _e3270)));
                                let _e3277 = (_e3215.z + (_e3215.w / _e3259));
                                if (_e3277 > 1f) {
                                    phi_10552_ = 1f;
                                    break;
                                }
                                let _e3292 = global.member_24;
                                let _e3293 = _e3292.xy;
                                let _e3295 = (_e3215.xy + (vec2<f32>(f32((_e3257 - (i32(floor((f32(_e3257) / f32(3i)))) * 3i))), f32((_e3257 / 3i))) * _e3293));
                                let _e3304 = global.member_22;
                                let _e3305 = _e3304.xy;
                                let _e3306 = (_e3305 * 0.5f);
                                let _e3308 = (_e3295 + (vec2<f32>((0.5f + (0.5f * _e3273.x)), (0.5f - (0.5f * _e3273.y))) * _e3293));
                                let _e3309 = (_e3295 + _e3306);
                                let _e3311 = ((_e3295 + _e3293) - _e3306);
                                let _e3316 = vec4<f32>(_e3309.x, _e3309.y, _e3311.x, _e3311.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3320 = global.member_22[2u];
                                        let _e3321 = i32(_e3320);
                                        if (_e3321 <= 0i) {
                                            let _e3325 = clamp(_e3308, _e3316.xy, _e3316.zw);
                                            let _e3330 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3325.x, _e3325.y, _e3277).xy, _e3277);
                                            phi_10540_ = _e3330;
                                            break;
                                        }
                                        let _e3332 = ((_e3308 / _e3305) + vec2<f32>(0.5f, 0.5f));
                                        let _e3333 = floor(_e3332);
                                        let _e3334 = (_e3332 - _e3333);
                                        let _e3336 = (_e3321 == 1i);
                                        if _e3336 {
                                            let _e3337 = (_e3334 * 2f);
                                            local[0i] = (vec2<f32>(3f, 3f) - _e3337);
                                            local[1i] = (vec2<f32>(1f, 1f) + _e3337);
                                            let _e3343 = local[0i];
                                            local_1[0i] = (((vec2<f32>(2f, 2f) - _e3334) / _e3343) - vec2<f32>(1f, 1f));
                                            let _e3347 = local[1i];
                                            local_1[1i] = ((_e3334 / _e3347) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e3351 = (_e3334 * 3f);
                                            local[0i] = (vec2<f32>(4f, 4f) - _e3351);
                                            local[1i] = vec2<f32>(7f, 7f);
                                            local[2i] = (vec2<f32>(1f, 1f) + _e3351);
                                            let _e3359 = local[0i];
                                            local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3334 * 2f)) / _e3359) - vec2<f32>(2f, 2f));
                                            let _e3364 = local[1i];
                                            local_1[1i] = ((vec2<f32>(3f, 3f) + _e3334) / _e3364);
                                            let _e3367 = local[2i];
                                            local_1[2i] = ((_e3334 / _e3367) + vec2<f32>(2f, 2f));
                                        }
                                        let _e3372 = select(3i, 2i, _e3336);
                                        phi_10533_ = 0f;
                                        phi_10530_ = 0i;
                                        loop {
                                            let _e3374 = phi_10533_;
                                            let _e3376 = phi_10530_;
                                            local_41 = _e3374;
                                            if (_e3376 < _e3372) {
                                                phi_10539_ = _e3374;
                                                phi_10536_ = 0i;
                                                loop {
                                                    let _e3379 = phi_10539_;
                                                    let _e3381 = phi_10536_;
                                                    local_51 = _e3379;
                                                    if (_e3381 < _e3372) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3385 = local_1[_e3381][0u];
                                                        let _e3388 = local_1[_e3376][1u];
                                                        let _e3394 = clamp((_e3305 * ((_e3333 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3385, _e3388))), _e3316.xy, _e3316.zw);
                                                        let _e3397 = local[_e3381][0u];
                                                        let _e3400 = local[_e3376][1u];
                                                        let _e3406 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3394.x, _e3394.y, _e3277).xy, _e3277);
                                                        phi_10539_ = (_e3379 + ((_e3397 * _e3400) * _e3406));
                                                        phi_10536_ = (_e3381 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3749 = local_51;
                                                phi_10533_ = _e3749;
                                                phi_10530_ = (_e3376 + 1i);
                                            }
                                        }
                                        let _e3412 = local_41;
                                        phi_10540_ = (_e3412 * select(0.0069444445f, 0.0625f, _e3336));
                                        break;
                                    }
                                }
                                let _e3415 = phi_10540_;
                                phi_10552_ = _e3415;
                                break;
                            }
                        }
                        let _e3417 = phi_10552_;
                        phi_10620_ = (_e3020 * _e3417);
                    }
                    let _e3420 = phi_10620_;
                    let _e3422 = normalize((_e2999 + _e1237));
                    let _e3424 = clamp(dot(_e1227, _e2999), 0f, 1f);
                    let _e3426 = clamp(dot(_e1227, _e3422), 0f, 1f);
                    let _e3432 = (_e2442 + (_e2479 * pow((1f - clamp(dot(_e1237, _e3422), 0f, 1f)), 5f)));
                    let _e3435 = (((_e3426 * _e3426) * _e2484) + 1f);
                    local_49 = (_e2967 + (((((vec3<f32>(1f, 1f, 1f) - _e3432) * _e2440) + ((_e3432 * ((_e2482 / ((3.1415927f * _e3435) * _e3435)) * (0.5f / max(((_e3424 * _e2494) + (_e2474 * sqrt((((_e3424 * _e3424) * _e2491) + _e2482)))), 0.00001f)))) * 3.1415927f)) * _e3424) * _e3420));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3729 = local_49;
                    phi_10622_ = _e3729;
                    phi_10525_ = (_e2969 + bitcast<u32>(1i));
                }
            }
            let _e3759 = local_52;
            phi_10669_ = _e3759;
        }
        let _e3460 = phi_10669_;
        phi_10666_ = _e3460;
    }
    let _e3462 = phi_10666_;
    let _e3465 = global_7.member_1[1u];
    let _e3469 = global_7.member_5;
    let _e3471 = textureSample(global_29, global_4, _e255);
    let _e3474 = global_27;
    let _e3480 = -(length(_e1236));
    let _e3483 = global.member_7[3u];
    let _e3489 = global.member_9[3u];
    phi_10711_ = (1f - exp((_e3480 * _e3483)));
    if (_e3489 != 0f) {
        let _e3493 = (_e3489 * (_e1235 - _e1234).y);
        if (abs(_e3493) < 0.0001f) {
            phi_10708_ = (1f - (0.5f * _e3493));
        } else {
            phi_10708_ = ((1f - exp(min(-(_e3493), 60f))) / _e3493);
        }
        let _e3504 = phi_10708_;
        let _e3508 = global.member_6[1u];
        let _e3511 = global.member_6[3u];
        phi_10711_ = (1f - exp(((_e3480 * (_e3483 * exp(min((-(_e3489) * (_e3508 - _e3511)), 30f)))) * _e3504)));
    }
    let _e3522 = phi_10711_;
    let _e3524 = global.member_7;
    let _e3527 = mix((mix(_e3462, _e1660, vec3(_e3465)) + ((_e3469.xyz * _e3471.xyz) * (vec3<f32>(1f, 1f, 1f) + _e3474.yzw))), _e3524.xyz, vec3(_e3522));
    let _e3530 = global.member_33[3u];
    phi_10712_ = _e3527;
    if (_e3530 > 0.5f) {
        phi_10712_ = (_e3527 / (vec3<f32>(1f, 1f, 1f) + _e3527));
    }
    let _e3535 = phi_10712_;
    global_30 = vec4<f32>(_e3535.x, _e3535.y, _e3535.z, _e432);
    let _e3540 = global_32;
    let _e3541 = global_33;
    switch bitcast<i32>(0u) {
        default: {
            if (_e3541.w <= 0f) {
                phi_10818_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_10818_ = (((_e3541.xy / vec2(_e3541.w)) - (_e3540.xy / vec2(_e3540.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e3555 = phi_10818_;
    global_31 = _e3555;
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

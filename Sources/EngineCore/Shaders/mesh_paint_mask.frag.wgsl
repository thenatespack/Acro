// Generated from mesh_paint_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: f17117044c5042ac
// glsl-fnv1a64: 72efd934e73050e1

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
    var phi_9496_: vec2<f32>;
    var phi_9497_: vec2<f32>;
    var phi_9498_: vec2<f32>;
    var phi_9499_: vec2<f32>;
    var phi_9500_: vec2<f32>;
    var phi_9501_: vec2<f32>;
    var phi_9502_: vec2<f32>;
    var phi_9503_: vec2<f32>;
    var phi_9504_: vec2<f32>;
    var phi_9505_: vec4<f32>;
    var phi_9506_: vec4<f32>;
    var phi_9507_: vec4<f32>;
    var phi_9678_: vec4<f32>;
    var phi_9656_: vec2<f32>;
    var phi_9629_: vec4<f32>;
    var phi_9609_: vec2<f32>;
    var phi_9584_: vec4<f32>;
    var phi_9565_: vec2<f32>;
    var phi_9546_: vec3<f32>;
    var phi_9526_: vec3<f32>;
    var phi_9508_: vec4<f32>;
    var phi_9511_: vec3<f32>;
    var phi_9509_: f32;
    var local_22: vec3<f32>;
    var phi_10307_: vec2<f32>;
    var phi_10248_: f32;
    var phi_9793_: vec3<f32>;
    var phi_9514_: vec3<f32>;
    var phi_9541_: vec3<f32>;
    var phi_10146_: vec4<f32>;
    var phi_9523_: vec3<f32>;
    var phi_9515_: vec3<f32>;
    var phi_9596_: vec2<f32>;
    var phi_9597_: vec3<f32>;
    var phi_9647_: vec3<f32>;
    var phi_9640_: vec2<f32>;
    var phi_9641_: vec3<f32>;
    var phi_9696_: vec3<f32>;
    var phi_9689_: vec2<f32>;
    var phi_9690_: vec3<f32>;
    var phi_9697_: vec3<f32>;
    var phi_9517_: vec2<f32>;
    var phi_9518_: vec3<f32>;
    var phi_9703_: vec3<f32>;
    var phi_9702_: vec3<f32>;
    var phi_9701_: vec3<f32>;
    var phi_9698_: f32;
    var phi_3020_: bool;
    var phi_10378_: vec3<f32>;
    var phi_9704_: i32;
    var phi_5495_: bool;
    var local_23: i32;
    var local_24: i32;
    var local_25: i32;
    var phi_5608_: bool;
    var phi_5615_: bool;
    var phi_5622_: bool;
    var local_26: i32;
    var local_27: i32;
    var local_28: i32;
    var phi_9709_: f32;
    var phi_9706_: i32;
    var phi_9715_: f32;
    var phi_9712_: i32;
    var local_29: f32;
    var phi_9716_: f32;
    var phi_9717_: f32;
    var local_30: i32;
    var local_31: i32;
    var local_32: i32;
    var phi_5895_: bool;
    var phi_5902_: bool;
    var phi_5909_: bool;
    var phi_9729_: f32;
    var phi_9726_: i32;
    var phi_9735_: f32;
    var phi_9732_: i32;
    var local_33: f32;
    var phi_9736_: f32;
    var phi_9737_: f32;
    var phi_9758_: f32;
    var phi_9755_: vec3<f32>;
    var phi_9757_: f32;
    var phi_9754_: vec3<f32>;
    var phi_9760_: vec3<f32>;
    var phi_9759_: f32;
    var phi_10425_: f32;
    var phi_10359_: vec3<f32>;
    var phi_10016_: vec4<f32>;
    var phi_10090_: vec4<f32>;
    var phi_10091_: vec4<f32>;
    var phi_10092_: vec4<f32>;
    var phi_10093_: f32;
    var phi_10118_: vec4<f32>;
    var phi_10130_: vec4<f32>;
    var phi_10131_: vec4<f32>;
    var phi_10132_: vec4<f32>;
    var phi_10185_: f32;
    var phi_10527_: f32;
    var phi_10676_: vec3<f32>;
    var phi_10675_: i32;
    var local_34: vec3<f32>;
    var phi_10677_: vec3<f32>;
    var phi_10687_: vec3<f32>;
    var phi_10684_: u32;
    var phi_6672_: bool;
    var phi_6679_: bool;
    var phi_6686_: bool;
    var phi_6693_: bool;
    var phi_10856_: f32;
    var phi_10853_: i32;
    var phi_10862_: f32;
    var phi_10859_: i32;
    var local_35: f32;
    var phi_10863_: f32;
    var phi_6763_: bool;
    var phi_10841_: i32;
    var phi_10840_: i32;
    var phi_10838_: f32;
    var phi_10845_: f32;
    var phi_10842_: i32;
    var phi_10851_: f32;
    var phi_10848_: i32;
    var local_36: f32;
    var phi_10852_: f32;
    var phi_10864_: f32;
    var phi_10918_: vec3<f32>;
    var phi_10686_: vec3<f32>;
    var phi_10215_: vec4<f32>;
    var phi_10229_: vec4<f32>;
    var phi_10230_: vec4<f32>;
    var phi_10231_: vec4<f32>;
    var phi_10368_: f32;
    var phi_10350_: f32;
    var phi_10410_: vec3<f32>;
    var phi_10409_: vec3<f32>;
    var phi_10414_: f32;
    var phi_10413_: f32;
    var phi_10541_: vec3<f32>;
    var phi_10445_: vec3<f32>;
    var phi_10444_: i32;
    var local_37: vec3<f32>;
    var phi_10448_: i32;
    var phi_10449_: i32;
    var phi_10455_: i32;
    var phi_10456_: i32;
    var phi_10499_: vec3<f32>;
    var phi_10487_: vec2<f32>;
    var phi_10463_: vec3<f32>;
    var phi_3540_: bool;
    var phi_10483_: f32;
    var phi_10482_: vec3<f32>;
    var phi_10481_: i32;
    var local_38: vec3<f32>;
    var local_39: f32;
    var phi_10484_: vec3<f32>;
    var phi_10508_: vec3<f32>;
    var phi_10641_: vec3<f32>;
    var phi_10544_: u32;
    var phi_8415_: bool;
    var phi_8422_: bool;
    var phi_8429_: bool;
    var phi_8436_: bool;
    var phi_10563_: f32;
    var phi_10560_: i32;
    var phi_10569_: f32;
    var phi_10566_: i32;
    var local_40: f32;
    var phi_10570_: f32;
    var phi_8506_: bool;
    var phi_10548_: i32;
    var phi_10547_: i32;
    var phi_10545_: f32;
    var phi_10552_: f32;
    var phi_10549_: i32;
    var phi_10558_: f32;
    var phi_10555_: i32;
    var local_41: f32;
    var phi_10559_: f32;
    var phi_10571_: f32;
    var phi_10639_: vec3<f32>;
    var phi_10688_: vec3<f32>;
    var phi_10685_: vec3<f32>;
    var phi_10727_: f32;
    var phi_10730_: f32;
    var phi_10731_: vec3<f32>;
    var phi_10837_: vec2<f32>;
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
            phi_9496_ = _e287.yz;
        } else {
            phi_9496_ = vec2<f32>(_e287.z, -(_e287.y));
        }
        let _e304 = phi_9496_;
        let _e305 = (_e304 + _e294);
        let _e306 = (_e264 > 1.5f);
        if _e306 {
            phi_9497_ = _e287.zx;
        } else {
            phi_9497_ = _e287.xz;
        }
        let _e310 = phi_9497_;
        let _e311 = (_e310 + _e294);
        if _e297 {
            phi_9498_ = _e287.yx;
        } else {
            phi_9498_ = vec2<f32>(_e287.x, -(_e287.y));
        }
        let _e318 = phi_9498_;
        let _e319 = (_e318 + _e294);
        if _e297 {
            phi_9499_ = _e289.yz;
        } else {
            phi_9499_ = vec2<f32>(_e289.z, -(_e289.y));
        }
        let _e326 = phi_9499_;
        if _e297 {
            phi_9500_ = _e291.yz;
        } else {
            phi_9500_ = vec2<f32>(_e291.z, -(_e291.y));
        }
        let _e333 = phi_9500_;
        let _e338 = vec4<f32>(_e326.x, _e326.y, _e333.x, _e333.y);
        if _e306 {
            phi_9501_ = _e289.zx;
        } else {
            phi_9501_ = _e289.xz;
        }
        let _e342 = phi_9501_;
        if _e306 {
            phi_9502_ = _e291.zx;
        } else {
            phi_9502_ = _e291.xz;
        }
        let _e346 = phi_9502_;
        let _e351 = vec4<f32>(_e342.x, _e342.y, _e346.x, _e346.y);
        if _e297 {
            phi_9503_ = _e289.yx;
        } else {
            phi_9503_ = vec2<f32>(_e289.x, -(_e289.y));
        }
        let _e358 = phi_9503_;
        if _e297 {
            phi_9504_ = _e291.yx;
        } else {
            phi_9504_ = vec2<f32>(_e291.x, -(_e291.y));
        }
        let _e365 = phi_9504_;
        let _e370 = vec4<f32>(_e358.x, _e358.y, _e365.x, _e365.y);
        phi_9505_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e285.x > 0f) {
            let _e375 = textureSampleGrad(global_24, global_4, _e305, _e338.xy, _e338.zw);
            phi_9505_ = (_e375 * _e285.x);
        }
        let _e378 = phi_9505_;
        phi_9506_ = _e378;
        if (_e285.y > 0f) {
            let _e383 = textureSampleGrad(global_24, global_4, _e311, _e351.xy, _e351.zw);
            phi_9506_ = (_e378 + (_e383 * _e285.y));
        }
        let _e387 = phi_9506_;
        phi_9507_ = _e387;
        if (_e285.z > 0f) {
            let _e392 = textureSampleGrad(global_24, global_4, _e319, _e370.xy, _e370.zw);
            phi_9507_ = (_e387 + (_e392 * _e285.z));
        }
        let _e396 = phi_9507_;
        phi_9678_ = _e370;
        phi_9656_ = _e319;
        phi_9629_ = _e351;
        phi_9609_ = _e311;
        phi_9584_ = _e338;
        phi_9565_ = _e305;
        phi_9546_ = _e285;
        phi_9526_ = _e273;
        phi_9508_ = _e396;
    } else {
        let _e397 = textureSample(global_24, global_4, _e257);
        phi_9678_ = vec4<f32>();
        phi_9656_ = vec2<f32>();
        phi_9629_ = vec4<f32>();
        phi_9609_ = vec2<f32>();
        phi_9584_ = vec4<f32>();
        phi_9565_ = vec2<f32>();
        phi_9546_ = vec3<f32>();
        phi_9526_ = vec3<f32>();
        phi_9508_ = _e397;
    }
    let _e399 = phi_9678_;
    let _e401 = phi_9656_;
    let _e403 = phi_9629_;
    let _e405 = phi_9609_;
    let _e407 = phi_9584_;
    let _e409 = phi_9565_;
    let _e411 = phi_9546_;
    let _e413 = phi_9526_;
    let _e415 = phi_9508_;
    let _e416 = global_25;
    let _e417 = _e416.xyz;
    let _e419 = global_7.member;
    let _e422 = _e415.xyz;
    let _e426 = global_7.member[3u];
    let _e431 = global_7.member_6[0u];
    if ((_e426 * _e415.w) < _e431) {
        discard;
    }
    let _e434 = global_25[3u];
    let _e435 = global_26;
    let _e437 = (((_e417 * _e419.xyz) * _e422) * _e435.xyz);
    let _e439 = global_26[3u];
    let _e443 = global_7.member_1[0u];
    phi_9511_ = _e437;
    if (_e443 > 0.5f) {
        let _e445 = global_16;
        let _e448 = floor((_e445.xz * vec2<f32>(0.5f, 0.5f)));
        let _e452 = abs((_e448.x + _e448.y));
        phi_9511_ = (_e437 * select(0.75f, 1f, ((_e452 - (floor((_e452 / 2f)) * 2f)) < 0.5f)));
    }
    let _e461 = phi_9511_;
    let _e464 = global_7.member_3[3u];
    phi_10307_ = vec2<f32>(0f, 0f);
    phi_10248_ = 0f;
    phi_9793_ = _e461;
    if (_e464 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e469 = global_7.member_2[3u];
                let _e471 = vec4<f32>(_e469, _e464, 0f, 0f).xyy;
                let _e473 = floor((_e471 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e475 = (_e471 - (_e473 * 65536f));
                let _e477 = floor((_e475 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e479 = (_e475 - (_e477 * 256f));
                let _e491 = (_e473.y - 128f);
                let _e498 = (floor((_e491 * 0.03125f)) * 0.33333334f);
                let _e502 = global_8;
                let _e503 = normalize(_e502);
                let _e504 = global_9;
                let _e505 = _e504.xyz;
                let _e506 = dot(_e503, _e505);
                let _e512 = ((_e506 / max(length((_e505 - (_e503 * _e506))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e479.x, _e477.x, _e473.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_42 = (vec2<f32>(_e479.y, _e477.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e512) < -2f) {
                    phi_9509_ = 0f;
                    break;
                }
                let _e515 = global_10;
                let _e516 = (_e515 * (4f * exp2(((_e491 - (floor((_e491 / 32f)) * 32f)) * 0.33333334f))));
                let _e517 = floor(_e516);
                let _e518 = (_e516 - _e517);
                let _e522 = ((_e518 * _e518) * (vec3<f32>(3f, 3f, 3f) - (_e518 * 2f)));
                let _e524 = bitcast<vec3<u32>>(vec3<i32>(_e517));
                let _e533 = ((((_e524.x * 1597334677u) ^ (_e524.y * 3812015801u)) ^ (_e524.z * 2798796415u)) * 1597334677u);
                let _e542 = bitcast<vec3<u32>>(vec3<i32>((_e517 + vec3<f32>(1f, 0f, 0f))));
                let _e551 = ((((_e542.x * 1597334677u) ^ (_e542.y * 3812015801u)) ^ (_e542.z * 2798796415u)) * 1597334677u);
                let _e562 = bitcast<vec3<u32>>(vec3<i32>((_e517 + vec3<f32>(0f, 1f, 0f))));
                let _e571 = ((((_e562.x * 1597334677u) ^ (_e562.y * 3812015801u)) ^ (_e562.z * 2798796415u)) * 1597334677u);
                let _e580 = bitcast<vec3<u32>>(vec3<i32>((_e517 + vec3<f32>(1f, 1f, 0f))));
                let _e589 = ((((_e580.x * 1597334677u) ^ (_e580.y * 3812015801u)) ^ (_e580.z * 2798796415u)) * 1597334677u);
                let _e601 = bitcast<vec3<u32>>(vec3<i32>((_e517 + vec3<f32>(0f, 0f, 1f))));
                let _e610 = ((((_e601.x * 1597334677u) ^ (_e601.y * 3812015801u)) ^ (_e601.z * 2798796415u)) * 1597334677u);
                let _e619 = bitcast<vec3<u32>>(vec3<i32>((_e517 + vec3<f32>(1f, 0f, 1f))));
                let _e628 = ((((_e619.x * 1597334677u) ^ (_e619.y * 3812015801u)) ^ (_e619.z * 2798796415u)) * 1597334677u);
                let _e638 = bitcast<vec3<u32>>(vec3<i32>((_e517 + vec3<f32>(0f, 1f, 1f))));
                let _e647 = ((((_e638.x * 1597334677u) ^ (_e638.y * 3812015801u)) ^ (_e638.z * 2798796415u)) * 1597334677u);
                let _e656 = bitcast<vec3<u32>>(vec3<i32>((_e517 + vec3<f32>(1f, 1f, 1f))));
                let _e665 = ((((_e656.x * 1597334677u) ^ (_e656.y * 3812015801u)) ^ (_e656.z * 2798796415u)) * 1597334677u);
                let _e678 = ((_e516 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e679 = floor(_e678);
                let _e680 = (_e678 - _e679);
                let _e684 = ((_e680 * _e680) * (vec3<f32>(3f, 3f, 3f) - (_e680 * 2f)));
                let _e686 = bitcast<vec3<u32>>(vec3<i32>(_e679));
                let _e695 = ((((_e686.x * 1597334677u) ^ (_e686.y * 3812015801u)) ^ (_e686.z * 2798796415u)) * 1597334677u);
                let _e704 = bitcast<vec3<u32>>(vec3<i32>((_e679 + vec3<f32>(1f, 0f, 0f))));
                let _e713 = ((((_e704.x * 1597334677u) ^ (_e704.y * 3812015801u)) ^ (_e704.z * 2798796415u)) * 1597334677u);
                let _e724 = bitcast<vec3<u32>>(vec3<i32>((_e679 + vec3<f32>(0f, 1f, 0f))));
                let _e733 = ((((_e724.x * 1597334677u) ^ (_e724.y * 3812015801u)) ^ (_e724.z * 2798796415u)) * 1597334677u);
                let _e742 = bitcast<vec3<u32>>(vec3<i32>((_e679 + vec3<f32>(1f, 1f, 0f))));
                let _e751 = ((((_e742.x * 1597334677u) ^ (_e742.y * 3812015801u)) ^ (_e742.z * 2798796415u)) * 1597334677u);
                let _e763 = bitcast<vec3<u32>>(vec3<i32>((_e679 + vec3<f32>(0f, 0f, 1f))));
                let _e772 = ((((_e763.x * 1597334677u) ^ (_e763.y * 3812015801u)) ^ (_e763.z * 2798796415u)) * 1597334677u);
                let _e781 = bitcast<vec3<u32>>(vec3<i32>((_e679 + vec3<f32>(1f, 0f, 1f))));
                let _e790 = ((((_e781.x * 1597334677u) ^ (_e781.y * 3812015801u)) ^ (_e781.z * 2798796415u)) * 1597334677u);
                let _e800 = bitcast<vec3<u32>>(vec3<i32>((_e679 + vec3<f32>(0f, 1f, 1f))));
                let _e809 = ((((_e800.x * 1597334677u) ^ (_e800.y * 3812015801u)) ^ (_e800.z * 2798796415u)) * 1597334677u);
                let _e818 = bitcast<vec3<u32>>(vec3<i32>((_e679 + vec3<f32>(1f, 1f, 1f))));
                let _e827 = ((((_e818.x * 1597334677u) ^ (_e818.y * 3812015801u)) ^ (_e818.z * 2798796415u)) * 1597334677u);
                let _e840 = mix(0.45f, 0.05f, _e498);
                phi_9509_ = smoothstep(-(_e840), _e840, ((_e512 + -24.45f) + ((((mix(mix(mix((f32(((_e533 ^ (_e533 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e551 ^ (_e551 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e522.x), mix((f32(((_e571 ^ (_e571 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e589 ^ (_e589 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e522.x), _e522.y), mix(mix((f32(((_e610 ^ (_e610 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e628 ^ (_e628 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e522.x), mix((f32(((_e647 ^ (_e647 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e665 ^ (_e665 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e522.x), _e522.y), _e522.z) * 0.65f) + (mix(mix(mix((f32(((_e695 ^ (_e695 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e713 ^ (_e713 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e684.x), mix((f32(((_e733 ^ (_e733 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e751 ^ (_e751 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e684.x), _e684.y), mix(mix((f32(((_e772 ^ (_e772 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e790 ^ (_e790 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e684.x), mix((f32(((_e809 ^ (_e809 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e827 ^ (_e827 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e684.x), _e684.y), _e684.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e498))));
                break;
            }
        }
        let _e849 = phi_9509_;
        let _e851 = local_22;
        let _e3599 = local_42;
        phi_10307_ = _e3599;
        phi_10248_ = _e849;
        phi_9793_ = mix(_e461, ((_e417 * _e851) * mix(vec3<f32>(1f, 1f, 1f), (_e422 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e849));
    }
    let _e859 = phi_10307_;
    let _e861 = phi_10248_;
    let _e863 = phi_9793_;
    let _e864 = global_8;
    let _e865 = normalize(_e864);
    let _e868 = global_7.member_6[3u];
    let _e869 = (_e868 < -0.5f);
    phi_10146_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_9523_ = _e413;
    phi_9515_ = _e865;
    if _e869 {
        let _e870 = textureSample(global_22, global_4, _e243);
        let _e871 = global_9;
        let _e872 = _e871.xyz;
        let _e875 = (_e872 - (_e865 * dot(_e865, _e872)));
        phi_9514_ = _e865;
        if (dot(_e875, _e875) > 0.000000000001f) {
            let _e878 = normalize(_e875);
            let _e881 = global_9[3u];
            phi_9514_ = normalize((((_e878 * ((_e870.x * 2f) - 1f)) + ((cross(_e865, _e878) * select(1f, -1f, (_e881 < 0f))) * ((_e870.y * 2f) - 1f))) + (_e865 * ((_e870.z * 2f) - 1f))));
        }
        let _e901 = phi_9514_;
        phi_9541_ = _e413;
        if _e261 {
            let _e902 = global_11;
            let _e903 = global_12;
            let _e904 = global_13;
            phi_9541_ = normalize((transpose(mat3x3<f32>(_e902, _e903, _e904)) * _e901));
        }
        let _e910 = phi_9541_;
        phi_10146_ = _e870;
        phi_9523_ = _e910;
        phi_9515_ = _e901;
    }
    let _e912 = phi_10146_;
    let _e914 = phi_9523_;
    let _e916 = phi_9515_;
    let _e919 = global_7.member_6[1u];
    let _e920 = (_e919 > 0.5f);
    if (_e920 && _e261) {
        let _e924 = global_7.member_7[1u];
        let _e927 = ((_e924 > 0.5f) && (_e924 < 1.5f));
        let _e929 = sign((_e914 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_9647_ = vec3<f32>(0f, 0f, 0f);
        if (_e411.x > 0f) {
            let _e932 = vec3(_e927);
            let _e933 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e932);
            let _e934 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e932);
            let _e936 = vec3<f32>(_e929.x, 0f, 0f);
            let _e939 = textureSampleGrad(global_14, global_4, _e409, _e407.xy, _e407.zw);
            let _e942 = global_7.member_6[2u];
            if (_e942 > 0.5f) {
                if (_e942 > 1.5f) {
                    phi_9596_ = _e939.xw;
                } else {
                    phi_9596_ = _e939.xy;
                }
                let _e948 = phi_9596_;
                let _e950 = ((_e948 * 2f) - vec2<f32>(1f, 1f));
                phi_9597_ = vec3<f32>(_e950.x, _e950.y, sqrt(clamp((1f - dot(_e950, _e950)), 0f, 1f)));
            } else {
                phi_9597_ = ((_e939.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e962 = phi_9597_;
            let _e965 = global_7.member_4[2u];
            let _e967 = (_e962.xy * _e965);
            let _e972 = vec3<f32>(_e967.x, _e962.y, _e962.z);
            let _e982 = (vec3<f32>(dot(_e914, _e933), dot(_e914, _e934), dot(_e914, _e936)) + vec3<f32>(0f, 0f, 1f));
            let _e983 = (vec3<f32>(_e972.x, _e967.y, _e972.z) * vec3<f32>(-1f, -1f, 1f));
            let _e989 = (((_e982 * dot(_e982, _e983)) / vec3(_e982.z)) - _e983);
            phi_9647_ = ((((_e933 * _e989.x) + (_e934 * _e989.y)) + (_e936 * _e989.z)) * _e411.x);
        }
        let _e1000 = phi_9647_;
        phi_9696_ = _e1000;
        if (_e411.y > 0f) {
            let _e1004 = vec3((_e924 > 1.5f));
            let _e1005 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1004);
            let _e1006 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1004);
            let _e1008 = vec3<f32>(0f, _e929.y, 0f);
            let _e1011 = textureSampleGrad(global_14, global_4, _e405, _e403.xy, _e403.zw);
            let _e1014 = global_7.member_6[2u];
            if (_e1014 > 0.5f) {
                if (_e1014 > 1.5f) {
                    phi_9640_ = _e1011.xw;
                } else {
                    phi_9640_ = _e1011.xy;
                }
                let _e1020 = phi_9640_;
                let _e1022 = ((_e1020 * 2f) - vec2<f32>(1f, 1f));
                phi_9641_ = vec3<f32>(_e1022.x, _e1022.y, sqrt(clamp((1f - dot(_e1022, _e1022)), 0f, 1f)));
            } else {
                phi_9641_ = ((_e1011.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1034 = phi_9641_;
            let _e1037 = global_7.member_4[2u];
            let _e1039 = (_e1034.xy * _e1037);
            let _e1044 = vec3<f32>(_e1039.x, _e1034.y, _e1034.z);
            let _e1054 = (vec3<f32>(dot(_e914, _e1005), dot(_e914, _e1006), dot(_e914, _e1008)) + vec3<f32>(0f, 0f, 1f));
            let _e1055 = (vec3<f32>(_e1044.x, _e1039.y, _e1044.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1061 = (((_e1054 * dot(_e1054, _e1055)) / vec3(_e1054.z)) - _e1055);
            phi_9696_ = (_e1000 + ((((_e1005 * _e1061.x) + (_e1006 * _e1061.y)) + (_e1008 * _e1061.z)) * _e411.y));
        }
        let _e1073 = phi_9696_;
        phi_9697_ = _e1073;
        if (_e411.z > 0f) {
            let _e1076 = vec3(_e927);
            let _e1077 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1076);
            let _e1078 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1076);
            let _e1080 = vec3<f32>(0f, 0f, _e929.z);
            let _e1083 = textureSampleGrad(global_14, global_4, _e401, _e399.xy, _e399.zw);
            let _e1086 = global_7.member_6[2u];
            if (_e1086 > 0.5f) {
                if (_e1086 > 1.5f) {
                    phi_9689_ = _e1083.xw;
                } else {
                    phi_9689_ = _e1083.xy;
                }
                let _e1092 = phi_9689_;
                let _e1094 = ((_e1092 * 2f) - vec2<f32>(1f, 1f));
                phi_9690_ = vec3<f32>(_e1094.x, _e1094.y, sqrt(clamp((1f - dot(_e1094, _e1094)), 0f, 1f)));
            } else {
                phi_9690_ = ((_e1083.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1106 = phi_9690_;
            let _e1109 = global_7.member_4[2u];
            let _e1111 = (_e1106.xy * _e1109);
            let _e1116 = vec3<f32>(_e1111.x, _e1106.y, _e1106.z);
            let _e1126 = (vec3<f32>(dot(_e914, _e1077), dot(_e914, _e1078), dot(_e914, _e1080)) + vec3<f32>(0f, 0f, 1f));
            let _e1127 = (vec3<f32>(_e1116.x, _e1111.y, _e1116.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1133 = (((_e1126 * dot(_e1126, _e1127)) / vec3(_e1126.z)) - _e1127);
            phi_9697_ = (_e1073 + ((((_e1077 * _e1133.x) + (_e1078 * _e1133.y)) + (_e1080 * _e1133.z)) * _e411.z));
        }
        let _e1145 = phi_9697_;
        let _e1146 = global_11;
        let _e1147 = global_12;
        let _e1148 = global_13;
        let _e1151 = cross(_e1146, _e1147);
        phi_9701_ = normalize(((mat3x3<f32>(cross(_e1147, _e1148), cross(_e1148, _e1146), _e1151) * _e1145) * select(1f, -1f, (dot(_e1151, _e1148) < 0f))));
    } else {
        phi_9702_ = _e916;
        if _e920 {
            let _e1159 = global_9;
            let _e1160 = _e1159.xyz;
            let _e1163 = (_e1160 - (_e916 * dot(_e916, _e1160)));
            phi_9703_ = _e916;
            if (dot(_e1163, _e1163) > 0.000000000001f) {
                let _e1166 = normalize(_e1163);
                let _e1169 = global_9[3u];
                let _e1173 = textureSample(global_14, global_4, _e257);
                let _e1176 = global_7.member_6[2u];
                if (_e1176 > 0.5f) {
                    if (_e1176 > 1.5f) {
                        phi_9517_ = _e1173.xw;
                    } else {
                        phi_9517_ = _e1173.xy;
                    }
                    let _e1182 = phi_9517_;
                    let _e1184 = ((_e1182 * 2f) - vec2<f32>(1f, 1f));
                    phi_9518_ = vec3<f32>(_e1184.x, _e1184.y, sqrt(clamp((1f - dot(_e1184, _e1184)), 0f, 1f)));
                } else {
                    phi_9518_ = ((_e1173.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1196 = phi_9518_;
                let _e1199 = global_7.member_4[2u];
                let _e1201 = (_e1196.xy * _e1199);
                phi_9703_ = normalize((((_e1166 * _e1201.x) + ((cross(_e916, _e1166) * select(1f, -1f, (_e1169 < 0f))) * _e1201.y)) + (_e916 * _e1196.z)));
            }
            let _e1212 = phi_9703_;
            phi_9702_ = _e1212;
        }
        let _e1214 = phi_9702_;
        phi_9701_ = _e1214;
    }
    let _e1216 = phi_9701_;
    let _e1219 = global_7.member_5[3u];
    let _e1220 = (_e1219 > 0.5f);
    if _e1220 {
        let _e1223 = global_7.member_1[2u];
        phi_9698_ = clamp(_e1223, 0f, 1f);
    } else {
        phi_9698_ = 0f;
    }
    let _e1226 = phi_9698_;
    phi_3020_ = _e1220;
    if _e1220 {
        let _e1227 = global_27;
        phi_3020_ = !(_e1227);
    }
    let _e1230 = phi_3020_;
    phi_10378_ = _e1216;
    if (_e1230 && (_e1226 <= 0f)) {
        phi_10378_ = -(_e1216);
    }
    let _e1235 = phi_10378_;
    let _e1237 = global.member_4;
    let _e1239 = normalize(_e1237.xyz);
    let _e1241 = global.member_6;
    let _e1242 = _e1241.xyz;
    let _e1243 = global_16;
    let _e1244 = (_e1242 - _e1243);
    let _e1245 = normalize(_e1244);
    let _e1247 = normalize((_e1239 + _e1245));
    let _e1248 = global_27;
    let _e1250 = (_e865 * select(-1f, 1f, _e1248));
    let _e1252 = global_28[0u];
    let _e1253 = (_e1252 > 0.5f);
    let _e1256 = global.member_5[3u];
    phi_10425_ = 1f;
    phi_10359_ = _e863;
    if ((_e1256 > 0.5f) && _e1253) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1262 = global.member_21[0u];
                let _e1263 = i32(_e1262);
                let _e1265 = global.member_20;
                let _e1270 = global.member_20[3u];
                let _e1271 = (dot(_e1265.xyz, _e1243) + _e1270);
                phi_9704_ = 0i;
                loop {
                    let _e1273 = phi_9704_;
                    local_23 = _e1273;
                    local_24 = _e1273;
                    local_25 = _e1273;
                    local_26 = _e1273;
                    local_27 = _e1273;
                    local_28 = _e1273;
                    local_30 = _e1273;
                    local_31 = _e1273;
                    local_32 = _e1273;
                    let _e1275 = (_e1273 < (_e1263 - 1i));
                    phi_5495_ = _e1275;
                    if _e1275 {
                        let _e1278 = global.member_16[_e1273];
                        phi_5495_ = (_e1271 > _e1278);
                    }
                    let _e1281 = phi_5495_;
                    if _e1281 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_9704_ = (_e1273 + 1i);
                    }
                }
                let _e1285 = local_23;
                let _e1287 = global.member_16[_e1285];
                if (_e1271 > _e1287) {
                    phi_9760_ = vec3<f32>(1f, 1f, 1f);
                    phi_9759_ = 1f;
                    break;
                }
                let _e1291 = local_24;
                let _e1293 = global.member_18[_e1291];
                let _e1295 = (_e1243 + (_e1250 * _e1293));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1299 = local_25;
                        let _e1301 = global.member_14[_e1299];
                        let _e1306 = (_e1301 * vec4<f32>(_e1295.x, _e1295.y, _e1295.z, 1f));
                        let _e1308 = (_e1306.x < 0f);
                        phi_5608_ = _e1308;
                        if !(_e1308) {
                            phi_5608_ = (_e1306.x > 1f);
                        }
                        let _e1312 = phi_5608_;
                        phi_5615_ = _e1312;
                        if !(_e1312) {
                            phi_5615_ = (_e1306.y < 0f);
                        }
                        let _e1317 = phi_5615_;
                        phi_5622_ = _e1317;
                        if !(_e1317) {
                            phi_5622_ = (_e1306.y > 1f);
                        }
                        let _e1322 = phi_5622_;
                        if _e1322 {
                            phi_9717_ = 1f;
                            break;
                        }
                        let _e1324 = local_26;
                        let _e1328 = local_27;
                        let _e1334 = global.member_23;
                        let _e1335 = _e1334.xy;
                        let _e1336 = (vec2<f32>(f32((_e1324 & 1i)), f32((_e1328 >> bitcast<u32>(1i)))) * _e1335);
                        let _e1341 = local_28;
                        let _e1343 = global.member_19[_e1341];
                        let _e1344 = (min(_e1306.z, 1f) - _e1343);
                        let _e1347 = global.member_22;
                        let _e1348 = _e1347.xy;
                        let _e1349 = (_e1348 * 0.5f);
                        let _e1351 = (_e1336 + (_e1306.xy * _e1335));
                        let _e1352 = (_e1336 + _e1349);
                        let _e1354 = ((_e1336 + _e1335) - _e1349);
                        let _e1359 = vec4<f32>(_e1352.x, _e1352.y, _e1354.x, _e1354.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1363 = global.member_22[2u];
                                let _e1364 = i32(_e1363);
                                if (_e1364 <= 0i) {
                                    let _e1368 = clamp(_e1351, _e1359.xy, _e1359.zw);
                                    let _e1373 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1368.x, _e1368.y, _e1344).xy, _e1344);
                                    phi_9716_ = _e1373;
                                    break;
                                }
                                let _e1375 = ((_e1351 / _e1348) + vec2<f32>(0.5f, 0.5f));
                                let _e1376 = floor(_e1375);
                                let _e1377 = (_e1375 - _e1376);
                                let _e1379 = (_e1364 == 1i);
                                if _e1379 {
                                    let _e1380 = (_e1377 * 2f);
                                    local_18[0i] = (vec2<f32>(3f, 3f) - _e1380);
                                    local_18[1i] = (vec2<f32>(1f, 1f) + _e1380);
                                    let _e1386 = local_18[0i];
                                    local_19[0i] = (((vec2<f32>(2f, 2f) - _e1377) / _e1386) - vec2<f32>(1f, 1f));
                                    let _e1390 = local_18[1i];
                                    local_19[1i] = ((_e1377 / _e1390) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1394 = (_e1377 * 3f);
                                    local_18[0i] = (vec2<f32>(4f, 4f) - _e1394);
                                    local_18[1i] = vec2<f32>(7f, 7f);
                                    local_18[2i] = (vec2<f32>(1f, 1f) + _e1394);
                                    let _e1402 = local_18[0i];
                                    local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1377 * 2f)) / _e1402) - vec2<f32>(2f, 2f));
                                    let _e1407 = local_18[1i];
                                    local_19[1i] = ((vec2<f32>(3f, 3f) + _e1377) / _e1407);
                                    let _e1410 = local_18[2i];
                                    local_19[2i] = ((_e1377 / _e1410) + vec2<f32>(2f, 2f));
                                }
                                let _e1415 = select(3i, 2i, _e1379);
                                phi_9709_ = 0f;
                                phi_9706_ = 0i;
                                loop {
                                    let _e1417 = phi_9709_;
                                    let _e1419 = phi_9706_;
                                    local_29 = _e1417;
                                    if (_e1419 < _e1415) {
                                        phi_9715_ = _e1417;
                                        phi_9712_ = 0i;
                                        loop {
                                            let _e1422 = phi_9715_;
                                            let _e1424 = phi_9712_;
                                            local_43 = _e1422;
                                            if (_e1424 < _e1415) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1428 = local_19[_e1424][0u];
                                                let _e1431 = local_19[_e1419][1u];
                                                let _e1437 = clamp((_e1348 * ((_e1376 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1428, _e1431))), _e1359.xy, _e1359.zw);
                                                let _e1440 = local_18[_e1424][0u];
                                                let _e1443 = local_18[_e1419][1u];
                                                let _e1449 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1437.x, _e1437.y, _e1344).xy, _e1344);
                                                phi_9715_ = (_e1422 + ((_e1440 * _e1443) * _e1449));
                                                phi_9712_ = (_e1424 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e3637 = local_43;
                                        phi_9709_ = _e3637;
                                        phi_9706_ = (_e1419 + 1i);
                                    }
                                }
                                let _e1455 = local_29;
                                phi_9716_ = (_e1455 * select(0.0069444445f, 0.0625f, _e1379));
                                break;
                            }
                        }
                        let _e1458 = phi_9716_;
                        phi_9717_ = _e1458;
                        break;
                    }
                }
                let _e1460 = phi_9717_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1462 = local_30;
                let _e1464 = local_20[_e1462];
                let _e1467 = local_31;
                let _e1469 = global.member_17[_e1467];
                phi_9757_ = _e1460;
                phi_9754_ = _e1464;
                if (_e1271 > _e1469) {
                    let _e1473 = ((_e1271 - _e1469) / (_e1287 - _e1469));
                    let _e1475 = local_32;
                    let _e1476 = (_e1475 + 1i);
                    if (_e1476 < _e1263) {
                        let _e1480 = global.member_18[_e1476];
                        let _e1482 = (_e1243 + (_e1250 * _e1480));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1486 = global.member_14[_e1476];
                                let _e1491 = (_e1486 * vec4<f32>(_e1482.x, _e1482.y, _e1482.z, 1f));
                                let _e1493 = (_e1491.x < 0f);
                                phi_5895_ = _e1493;
                                if !(_e1493) {
                                    phi_5895_ = (_e1491.x > 1f);
                                }
                                let _e1497 = phi_5895_;
                                phi_5902_ = _e1497;
                                if !(_e1497) {
                                    phi_5902_ = (_e1491.y < 0f);
                                }
                                let _e1502 = phi_5902_;
                                phi_5909_ = _e1502;
                                if !(_e1502) {
                                    phi_5909_ = (_e1491.y > 1f);
                                }
                                let _e1507 = phi_5909_;
                                if _e1507 {
                                    phi_9737_ = 1f;
                                    break;
                                }
                                let _e1515 = global.member_23;
                                let _e1516 = _e1515.xy;
                                let _e1517 = (vec2<f32>(f32((_e1476 & 1i)), f32((_e1476 >> bitcast<u32>(1i)))) * _e1516);
                                let _e1522 = global.member_19[_e1476];
                                let _e1523 = (min(_e1491.z, 1f) - _e1522);
                                let _e1526 = global.member_22;
                                let _e1527 = _e1526.xy;
                                let _e1528 = (_e1527 * 0.5f);
                                let _e1530 = (_e1517 + (_e1491.xy * _e1516));
                                let _e1531 = (_e1517 + _e1528);
                                let _e1533 = ((_e1517 + _e1516) - _e1528);
                                let _e1538 = vec4<f32>(_e1531.x, _e1531.y, _e1533.x, _e1533.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1542 = global.member_22[2u];
                                        let _e1543 = i32(_e1542);
                                        if (_e1543 <= 0i) {
                                            let _e1547 = clamp(_e1530, _e1538.xy, _e1538.zw);
                                            let _e1552 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1547.x, _e1547.y, _e1523).xy, _e1523);
                                            phi_9736_ = _e1552;
                                            break;
                                        }
                                        let _e1554 = ((_e1530 / _e1527) + vec2<f32>(0.5f, 0.5f));
                                        let _e1555 = floor(_e1554);
                                        let _e1556 = (_e1554 - _e1555);
                                        let _e1558 = (_e1543 == 1i);
                                        if _e1558 {
                                            let _e1559 = (_e1556 * 2f);
                                            local_16[0i] = (vec2<f32>(3f, 3f) - _e1559);
                                            local_16[1i] = (vec2<f32>(1f, 1f) + _e1559);
                                            let _e1565 = local_16[0i];
                                            local_17[0i] = (((vec2<f32>(2f, 2f) - _e1556) / _e1565) - vec2<f32>(1f, 1f));
                                            let _e1569 = local_16[1i];
                                            local_17[1i] = ((_e1556 / _e1569) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1573 = (_e1556 * 3f);
                                            local_16[0i] = (vec2<f32>(4f, 4f) - _e1573);
                                            local_16[1i] = vec2<f32>(7f, 7f);
                                            local_16[2i] = (vec2<f32>(1f, 1f) + _e1573);
                                            let _e1581 = local_16[0i];
                                            local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1556 * 2f)) / _e1581) - vec2<f32>(2f, 2f));
                                            let _e1586 = local_16[1i];
                                            local_17[1i] = ((vec2<f32>(3f, 3f) + _e1556) / _e1586);
                                            let _e1589 = local_16[2i];
                                            local_17[2i] = ((_e1556 / _e1589) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1594 = select(3i, 2i, _e1558);
                                        phi_9729_ = 0f;
                                        phi_9726_ = 0i;
                                        loop {
                                            let _e1596 = phi_9729_;
                                            let _e1598 = phi_9726_;
                                            local_33 = _e1596;
                                            if (_e1598 < _e1594) {
                                                phi_9735_ = _e1596;
                                                phi_9732_ = 0i;
                                                loop {
                                                    let _e1601 = phi_9735_;
                                                    let _e1603 = phi_9732_;
                                                    local_44 = _e1601;
                                                    if (_e1603 < _e1594) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1607 = local_17[_e1603][0u];
                                                        let _e1610 = local_17[_e1598][1u];
                                                        let _e1616 = clamp((_e1527 * ((_e1555 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1607, _e1610))), _e1538.xy, _e1538.zw);
                                                        let _e1619 = local_16[_e1603][0u];
                                                        let _e1622 = local_16[_e1598][1u];
                                                        let _e1628 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1616.x, _e1616.y, _e1523).xy, _e1523);
                                                        phi_9735_ = (_e1601 + ((_e1619 * _e1622) * _e1628));
                                                        phi_9732_ = (_e1603 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3652 = local_44;
                                                phi_9729_ = _e3652;
                                                phi_9726_ = (_e1598 + 1i);
                                            }
                                        }
                                        let _e1634 = local_33;
                                        phi_9736_ = (_e1634 * select(0.0069444445f, 0.0625f, _e1558));
                                        break;
                                    }
                                }
                                let _e1637 = phi_9736_;
                                phi_9737_ = _e1637;
                                break;
                            }
                        }
                        let _e1639 = phi_9737_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1642 = local_21[_e1476];
                        phi_9758_ = mix(_e1460, _e1639, _e1473);
                        phi_9755_ = mix(_e1464, _e1642, vec3(_e1473));
                    } else {
                        phi_9758_ = mix(_e1460, 1f, _e1473);
                        phi_9755_ = _e1464;
                    }
                    let _e1647 = phi_9758_;
                    let _e1649 = phi_9755_;
                    phi_9757_ = _e1647;
                    phi_9754_ = _e1649;
                }
                let _e1651 = phi_9757_;
                let _e1653 = phi_9754_;
                let _e1656 = global.member_22[3u];
                phi_9760_ = select(vec3<f32>(1f, 1f, 1f), _e1653, vec3((_e1656 > 0.5f)));
                phi_9759_ = _e1651;
                break;
            }
        }
        let _e1661 = phi_9760_;
        let _e1663 = phi_9759_;
        phi_10425_ = _e1663;
        phi_10359_ = (_e863 * _e1661);
    }
    let _e1666 = phi_10425_;
    let _e1668 = phi_10359_;
    let _e1670 = global.member_5;
    let _e1674 = global.member_4[3u];
    let _e1675 = (_e1670.xyz * _e1674);
    let _e1676 = (_e868 > 0.5f);
    if _e1676 {
        phi_10093_ = 1f;
    } else {
        let _e1679 = global_7.member_4[3u];
        if _e261 {
            phi_10016_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e411.x > 0f) {
                let _e1684 = textureSampleGrad(global_22, global_4, _e409, _e407.xy, _e407.zw);
                phi_10016_ = (_e1684 * _e411.x);
            }
            let _e1687 = phi_10016_;
            phi_10090_ = _e1687;
            if (_e411.y > 0f) {
                let _e1692 = textureSampleGrad(global_22, global_4, _e405, _e403.xy, _e403.zw);
                phi_10090_ = (_e1687 + (_e1692 * _e411.y));
            }
            let _e1696 = phi_10090_;
            phi_10091_ = _e1696;
            if (_e411.z > 0f) {
                let _e1701 = textureSampleGrad(global_22, global_4, _e401, _e399.xy, _e399.zw);
                phi_10091_ = (_e1696 + (_e1701 * _e411.z));
            }
            let _e1705 = phi_10091_;
            phi_10092_ = _e1705;
        } else {
            let _e1706 = textureSample(global_22, global_4, _e257);
            phi_10092_ = _e1706;
        }
        let _e1708 = phi_10092_;
        phi_10093_ = (1f + (_e1679 * (_e1708.x - 1f)));
    }
    let _e1714 = phi_10093_;
    phi_10185_ = _e1714;
    if _e869 {
        let _e1717 = global_7.member_4[3u];
        if _e261 {
            phi_10118_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e411.x > 0f) {
                let _e1722 = textureSampleGrad(global_29, global_4, _e409, _e407.xy, _e407.zw);
                phi_10118_ = (_e1722 * _e411.x);
            }
            let _e1725 = phi_10118_;
            phi_10130_ = _e1725;
            if (_e411.y > 0f) {
                let _e1730 = textureSampleGrad(global_29, global_4, _e405, _e403.xy, _e403.zw);
                phi_10130_ = (_e1725 + (_e1730 * _e411.y));
            }
            let _e1734 = phi_10130_;
            phi_10131_ = _e1734;
            if (_e411.z > 0f) {
                let _e1739 = textureSampleGrad(global_29, global_4, _e401, _e399.xy, _e399.zw);
                phi_10131_ = (_e1734 + (_e1739 * _e411.z));
            }
            let _e1743 = phi_10131_;
            phi_10132_ = _e1743;
        } else {
            let _e1744 = textureSample(global_29, global_4, _e257);
            phi_10132_ = _e1744;
        }
        let _e1746 = phi_10132_;
        phi_10185_ = ((1f + (_e1717 * (_e1746.x - 1f))) * _e912.w);
    }
    let _e1754 = phi_10185_;
    let _e1756 = global_9[3u];
    let _e1757 = abs(_e1756);
    phi_10527_ = _e1754;
    if (_e1757 > 0f) {
        phi_10527_ = (_e1754 * min(_e1757, 1f));
    }
    let _e1762 = phi_10527_;
    if !(_e1220) {
        let _e1764 = dot(_e1235, _e1239);
        let _e1771 = global_7.member_1[3u];
        let _e1775 = global_7.member_1[2u];
        let _e1782 = global.member_29[0u];
        if (_e1782 > 0.5f) {
            let _e1785 = global.member_29;
            let _e1792 = ((_e1785.z * _e1235.x) - (_e1785.w * _e1235.z));
            let _e1796 = ((_e1785.w * _e1235.x) + (_e1785.z * _e1235.z));
            let _e1800 = (1.092548f * _e1792);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1235.y), (0.488603f * _e1796), (0.488603f * _e1792), (_e1800 * _e1235.y), ((1.092548f * _e1235.y) * _e1796), (0.315392f * (((3f * _e1796) * _e1796) - 1f)), (_e1800 * _e1796), (0.546274f * ((_e1792 * _e1792) - (_e1235.y * _e1235.y))));
            phi_10676_ = vec3<f32>(0f, 0f, 0f);
            phi_10675_ = 0i;
            loop {
                let _e1815 = phi_10676_;
                let _e1817 = phi_10675_;
                local_34 = _e1815;
                if (_e1817 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1821 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e1817, 0i)), 0i);
                    let _e1824 = local_15[_e1817];
                    phi_10676_ = (_e1815 + (_e1821.xyz * _e1824));
                    phi_10675_ = (_e1817 + 1i);
                }
            }
            let _e1829 = local_34;
            let _e1833 = global.member_29[1u];
            phi_10677_ = (max(_e1829, vec3<f32>(0f, 0f, 0f)) * _e1833);
        } else {
            let _e1836 = global.member_9;
            let _e1839 = global.member_8;
            let _e1848 = global.member_8[3u];
            phi_10677_ = (mix(_e1836.xyz, _e1839.xyz, vec3(((_e1235.y * 0.5f) + 0.5f))) * _e1848);
        }
        let _e1851 = phi_10677_;
        let _e1857 = ((_e1668 * ((_e1851 * _e1762) + ((_e1675 * max(_e1764, 0f)) * _e1666))) + ((_e1675 * ((pow(max(dot(_e1235, _e1247), 0f), _e1771) * _e1775) * step(0f, _e1764))) * _e1666));
        let _e1860 = global.member_13[3u];
        phi_10686_ = _e1857;
        if (_e1860 > 0.5f) {
            let _e1863 = global.member_11;
            let _e1868 = global.member_11[3u];
            let _e1870 = global_19;
            let _e1873 = global.member_12;
            let _e1878 = global.member_13;
            let _e1881 = clamp(floor((_e1870.xy * _e1873.xy)), vec2<f32>(0f, 0f), (_e1878.xy - vec2<f32>(1f, 1f)));
            let _e1886 = global.member_12[2u];
            let _e1890 = global.member_12[3u];
            let _e1895 = global.member_13[2u];
            let _e1900 = global.member_13[1u];
            let _e1906 = global.member_13[0u];
            let _e1910 = u32(((((clamp(floor(((log2(max((dot(_e1863.xyz, _e1243) + _e1868), 0.000001f)) * _e1886) + _e1890)), 0f, (_e1895 - 1f)) * _e1900) + _e1881.y) * _e1906) + _e1881.x));
            let _e1917 = global_20.member[(_e1910 >> bitcast<u32>(2i))][(_e1910 & 3u)];
            let _e1918 = (_e1917 & 65535u);
            phi_10687_ = _e1857;
            phi_10684_ = _e1918;
            loop {
                let _e1922 = phi_10687_;
                let _e1924 = phi_10684_;
                local_48 = _e1922;
                if (_e1924 < (_e1918 + (_e1917 >> bitcast<u32>(16i)))) {
                    let _e1927 = (_e1924 / 3u);
                    let _e1934 = global_21.member[(_e1927 >> bitcast<u32>(2i))][(_e1927 & 3u)];
                    let _e1940 = ((_e1934 >> bitcast<u32>(((_e1924 - (_e1927 * 3u)) * 10u))) & 1023u);
                    let _e1943 = global_15.member[_e1940];
                    let _e1945 = (_e1943.xyz - _e1243);
                    let _e1946 = dot(_e1945, _e1945);
                    let _e1948 = (_e1946 * _e1943.w);
                    let _e1951 = clamp((1f - (_e1948 * _e1948)), 0f, 1f);
                    let _e1954 = (_e1945 * inverseSqrt(max(_e1946, 0.00000001f)));
                    let _e1957 = global_17.member[_e1940];
                    let _e1960 = global_18.member[_e1940];
                    let _e1968 = clamp(((dot(-(_e1954), _e1960.xyz) * _e1957.w) + _e1960.w), 0f, 1f);
                    let _e1975 = (_e1957.xyz * ((((_e1951 * _e1951) * _e1968) * _e1968) / max(_e1946, 0.0001f)));
                    phi_10918_ = _e1975;
                    if _e1253 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1979 = global.member_21[2u];
                                let _e1980 = u32(_e1979);
                                if (_e1940 < _e1980) {
                                    let _e1984 = global.member_26[_e1940];
                                    let _e1987 = global.member_15[_e1940];
                                    let _e1996 = (_e1984.z * max((_e1987 * vec4<f32>(_e1243.x, _e1243.y, _e1243.z, 1f)).w, 0f));
                                    let _e1999 = global.member_25[0u];
                                    let _e2005 = global.member_25[1u];
                                    let _e2008 = ((_e1243 + (_e1250 * (_e1996 * _e1999))) + (_e1954 * (_e1996 * _e2005)));
                                    let _e2013 = (_e1987 * vec4<f32>(_e2008.x, _e2008.y, _e2008.z, 1f));
                                    if (_e2013.w <= 0f) {
                                        phi_10864_ = 1f;
                                        break;
                                    }
                                    let _e2018 = (_e2013.xyz / vec3(_e2013.w));
                                    let _e2020 = (_e2018.x < 0f);
                                    phi_6672_ = _e2020;
                                    if !(_e2020) {
                                        phi_6672_ = (_e2018.x > 1f);
                                    }
                                    let _e2024 = phi_6672_;
                                    phi_6679_ = _e2024;
                                    if !(_e2024) {
                                        phi_6679_ = (_e2018.y < 0f);
                                    }
                                    let _e2029 = phi_6679_;
                                    phi_6686_ = _e2029;
                                    if !(_e2029) {
                                        phi_6686_ = (_e2018.y > 1f);
                                    }
                                    let _e2034 = phi_6686_;
                                    phi_6693_ = _e2034;
                                    if !(_e2034) {
                                        phi_6693_ = (_e2018.z > 1f);
                                    }
                                    let _e2039 = phi_6693_;
                                    if _e2039 {
                                        phi_10864_ = 1f;
                                        break;
                                    }
                                    let _e2042 = _e1984.xy;
                                    let _e2044 = global.member_23;
                                    let _e2045 = _e2044.zw;
                                    let _e2047 = global.member_22;
                                    let _e2048 = _e2047.xy;
                                    let _e2049 = (_e2048 * 0.5f);
                                    let _e2051 = (_e2042 + (_e2018.xy * _e2045));
                                    let _e2052 = (_e2042 + _e2049);
                                    let _e2054 = ((_e2042 + _e2045) - _e2049);
                                    let _e2059 = vec4<f32>(_e2052.x, _e2052.y, _e2054.x, _e2054.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2063 = global.member_22[2u];
                                            let _e2064 = i32(_e2063);
                                            if (_e2064 <= 0i) {
                                                let _e2068 = clamp(_e2051, _e2059.xy, _e2059.zw);
                                                let _e2073 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2068.x, _e2068.y, _e2018.z).xy, _e2018.z);
                                                phi_10863_ = _e2073;
                                                break;
                                            }
                                            let _e2075 = ((_e2051 / _e2048) + vec2<f32>(0.5f, 0.5f));
                                            let _e2076 = floor(_e2075);
                                            let _e2077 = (_e2075 - _e2076);
                                            let _e2079 = (_e2064 == 1i);
                                            if _e2079 {
                                                let _e2080 = (_e2077 * 2f);
                                                local_11[0i] = (vec2<f32>(3f, 3f) - _e2080);
                                                local_11[1i] = (vec2<f32>(1f, 1f) + _e2080);
                                                let _e2086 = local_11[0i];
                                                local_12[0i] = (((vec2<f32>(2f, 2f) - _e2077) / _e2086) - vec2<f32>(1f, 1f));
                                                let _e2090 = local_11[1i];
                                                local_12[1i] = ((_e2077 / _e2090) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e2094 = (_e2077 * 3f);
                                                local_11[0i] = (vec2<f32>(4f, 4f) - _e2094);
                                                local_11[1i] = vec2<f32>(7f, 7f);
                                                local_11[2i] = (vec2<f32>(1f, 1f) + _e2094);
                                                let _e2102 = local_11[0i];
                                                local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2077 * 2f)) / _e2102) - vec2<f32>(2f, 2f));
                                                let _e2107 = local_11[1i];
                                                local_12[1i] = ((vec2<f32>(3f, 3f) + _e2077) / _e2107);
                                                let _e2110 = local_11[2i];
                                                local_12[2i] = ((_e2077 / _e2110) + vec2<f32>(2f, 2f));
                                            }
                                            let _e2115 = select(3i, 2i, _e2079);
                                            phi_10856_ = 0f;
                                            phi_10853_ = 0i;
                                            loop {
                                                let _e2117 = phi_10856_;
                                                let _e2119 = phi_10853_;
                                                local_35 = _e2117;
                                                if (_e2119 < _e2115) {
                                                    phi_10862_ = _e2117;
                                                    phi_10859_ = 0i;
                                                    loop {
                                                        let _e2122 = phi_10862_;
                                                        let _e2124 = phi_10859_;
                                                        local_46 = _e2122;
                                                        if (_e2124 < _e2115) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e2128 = local_12[_e2124][0u];
                                                            let _e2131 = local_12[_e2119][1u];
                                                            let _e2137 = clamp((_e2048 * ((_e2076 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2128, _e2131))), _e2059.xy, _e2059.zw);
                                                            let _e2140 = local_11[_e2124][0u];
                                                            let _e2143 = local_11[_e2119][1u];
                                                            let _e2149 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2137.x, _e2137.y, _e2018.z).xy, _e2018.z);
                                                            phi_10862_ = (_e2122 + ((_e2140 * _e2143) * _e2149));
                                                            phi_10859_ = (_e2124 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3692 = local_46;
                                                    phi_10856_ = _e3692;
                                                    phi_10853_ = (_e2119 + 1i);
                                                }
                                            }
                                            let _e2155 = local_35;
                                            phi_10863_ = (_e2155 * select(0.0069444445f, 0.0625f, _e2079));
                                            break;
                                        }
                                    }
                                    let _e2158 = phi_10863_;
                                    phi_10864_ = _e2158;
                                    break;
                                }
                                let _e2159 = (_e1940 - _e1980);
                                let _e2162 = global.member_21[3u];
                                if (_e2159 >= u32(_e2162)) {
                                    phi_10864_ = 1f;
                                    break;
                                }
                                let _e2167 = global.member_27[_e2159];
                                let _e2170 = global.member_28[_e2159];
                                let _e2172 = _e2167.xyz;
                                let _e2175 = (_e2167.w * length((_e1243 - _e2172)));
                                let _e2178 = global.member_25[0u];
                                let _e2184 = global.member_25[1u];
                                let _e2188 = (((_e1243 + (_e1250 * (_e2175 * _e2178))) + (_e1954 * (_e2175 * _e2184))) - _e2172);
                                let _e2189 = abs(_e2188);
                                let _e2192 = (_e2189.x >= _e2189.y);
                                phi_6763_ = _e2192;
                                if _e2192 {
                                    phi_6763_ = (_e2189.x >= _e2189.z);
                                }
                                let _e2196 = phi_6763_;
                                if _e2196 {
                                    phi_10840_ = select(1i, 0i, (_e2188.x > 0f));
                                    phi_10838_ = _e2189.x;
                                } else {
                                    let _e2201 = (_e2189.y >= _e2189.z);
                                    if _e2201 {
                                        phi_10841_ = select(3i, 2i, (_e2188.y > 0f));
                                    } else {
                                        phi_10841_ = select(5i, 4i, (_e2188.z > 0f));
                                    }
                                    let _e2209 = phi_10841_;
                                    phi_10840_ = _e2209;
                                    phi_10838_ = select(_e2189.z, _e2189.y, _e2201);
                                }
                                let _e2212 = phi_10840_;
                                let _e2214 = phi_10838_;
                                if (_e2214 <= 0f) {
                                    phi_10864_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2217 = local_13[_e2212];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2220 = local_14[_e2212];
                                let _e2225 = global.member_24[2u];
                                let _e2228 = (vec2<f32>(dot(_e2188, _e2217), dot(_e2188, _e2220)) / vec2((_e2214 * _e2225)));
                                let _e2232 = (_e2170.z + (_e2170.w / _e2214));
                                if (_e2232 > 1f) {
                                    phi_10864_ = 1f;
                                    break;
                                }
                                let _e2247 = global.member_24;
                                let _e2248 = _e2247.xy;
                                let _e2250 = (_e2170.xy + (vec2<f32>(f32((_e2212 - (i32(floor((f32(_e2212) / f32(3i)))) * 3i))), f32((_e2212 / 3i))) * _e2248));
                                let _e2259 = global.member_22;
                                let _e2260 = _e2259.xy;
                                let _e2261 = (_e2260 * 0.5f);
                                let _e2263 = (_e2250 + (vec2<f32>((0.5f + (0.5f * _e2228.x)), (0.5f - (0.5f * _e2228.y))) * _e2248));
                                let _e2264 = (_e2250 + _e2261);
                                let _e2266 = ((_e2250 + _e2248) - _e2261);
                                let _e2271 = vec4<f32>(_e2264.x, _e2264.y, _e2266.x, _e2266.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2275 = global.member_22[2u];
                                        let _e2276 = i32(_e2275);
                                        if (_e2276 <= 0i) {
                                            let _e2280 = clamp(_e2263, _e2271.xy, _e2271.zw);
                                            let _e2285 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2280.x, _e2280.y, _e2232).xy, _e2232);
                                            phi_10852_ = _e2285;
                                            break;
                                        }
                                        let _e2287 = ((_e2263 / _e2260) + vec2<f32>(0.5f, 0.5f));
                                        let _e2288 = floor(_e2287);
                                        let _e2289 = (_e2287 - _e2288);
                                        let _e2291 = (_e2276 == 1i);
                                        if _e2291 {
                                            let _e2292 = (_e2289 * 2f);
                                            local_9[0i] = (vec2<f32>(3f, 3f) - _e2292);
                                            local_9[1i] = (vec2<f32>(1f, 1f) + _e2292);
                                            let _e2298 = local_9[0i];
                                            local_10[0i] = (((vec2<f32>(2f, 2f) - _e2289) / _e2298) - vec2<f32>(1f, 1f));
                                            let _e2302 = local_9[1i];
                                            local_10[1i] = ((_e2289 / _e2302) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2306 = (_e2289 * 3f);
                                            local_9[0i] = (vec2<f32>(4f, 4f) - _e2306);
                                            local_9[1i] = vec2<f32>(7f, 7f);
                                            local_9[2i] = (vec2<f32>(1f, 1f) + _e2306);
                                            let _e2314 = local_9[0i];
                                            local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2289 * 2f)) / _e2314) - vec2<f32>(2f, 2f));
                                            let _e2319 = local_9[1i];
                                            local_10[1i] = ((vec2<f32>(3f, 3f) + _e2289) / _e2319);
                                            let _e2322 = local_9[2i];
                                            local_10[2i] = ((_e2289 / _e2322) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2327 = select(3i, 2i, _e2291);
                                        phi_10845_ = 0f;
                                        phi_10842_ = 0i;
                                        loop {
                                            let _e2329 = phi_10845_;
                                            let _e2331 = phi_10842_;
                                            local_36 = _e2329;
                                            if (_e2331 < _e2327) {
                                                phi_10851_ = _e2329;
                                                phi_10848_ = 0i;
                                                loop {
                                                    let _e2334 = phi_10851_;
                                                    let _e2336 = phi_10848_;
                                                    local_47 = _e2334;
                                                    if (_e2336 < _e2327) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2340 = local_10[_e2336][0u];
                                                        let _e2343 = local_10[_e2331][1u];
                                                        let _e2349 = clamp((_e2260 * ((_e2288 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2340, _e2343))), _e2271.xy, _e2271.zw);
                                                        let _e2352 = local_9[_e2336][0u];
                                                        let _e2355 = local_9[_e2331][1u];
                                                        let _e2361 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2349.x, _e2349.y, _e2232).xy, _e2232);
                                                        phi_10851_ = (_e2334 + ((_e2352 * _e2355) * _e2361));
                                                        phi_10848_ = (_e2336 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3704 = local_47;
                                                phi_10845_ = _e3704;
                                                phi_10842_ = (_e2331 + 1i);
                                            }
                                        }
                                        let _e2367 = local_36;
                                        phi_10852_ = (_e2367 * select(0.0069444445f, 0.0625f, _e2291));
                                        break;
                                    }
                                }
                                let _e2370 = phi_10852_;
                                phi_10864_ = _e2370;
                                break;
                            }
                        }
                        let _e2372 = phi_10864_;
                        phi_10918_ = (_e1975 * _e2372);
                    }
                    let _e2375 = phi_10918_;
                    let _e2376 = dot(_e1235, _e1954);
                    local_45 = (_e1922 + (((_e1668 * max(_e2376, 0f)) * _e2375) + (_e2375 * ((pow(max(dot(_e1235, normalize((_e1954 + _e1245))), 0f), _e1771) * _e1775) * step(0f, _e2376)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3684 = local_45;
                    phi_10687_ = _e3684;
                    phi_10684_ = (_e1924 + bitcast<u32>(1i));
                }
            }
            let _e3714 = local_48;
            phi_10686_ = _e3714;
        }
        let _e2394 = phi_10686_;
        phi_10685_ = _e2394;
    } else {
        if _e261 {
            phi_10215_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e411.x > 0f) {
                let _e2399 = textureSampleGrad(global_29, global_4, _e409, _e407.xy, _e407.zw);
                phi_10215_ = (_e2399 * _e411.x);
            }
            let _e2402 = phi_10215_;
            phi_10229_ = _e2402;
            if (_e411.y > 0f) {
                let _e2407 = textureSampleGrad(global_29, global_4, _e405, _e403.xy, _e403.zw);
                phi_10229_ = (_e2402 + (_e2407 * _e411.y));
            }
            let _e2411 = phi_10229_;
            phi_10230_ = _e2411;
            if (_e411.z > 0f) {
                let _e2416 = textureSampleGrad(global_29, global_4, _e401, _e399.xy, _e399.zw);
                phi_10230_ = (_e2411 + (_e2416 * _e411.z));
            }
            let _e2420 = phi_10230_;
            phi_10231_ = _e2420;
        } else {
            let _e2421 = textureSample(global_29, global_4, _e257);
            phi_10231_ = _e2421;
        }
        let _e2423 = phi_10231_;
        let _e2426 = global_7.member_4[0u];
        let _e2430 = global_30[1u];
        let _e2432 = clamp(((_e2426 * _e2423.z) * _e2430), 0f, 1f);
        let _e2435 = global_7.member_4[1u];
        let _e2439 = global_30[0u];
        let _e2441 = clamp(((_e2435 * _e2423.y) * _e2439), 0.045f, 1f);
        phi_10368_ = _e2432;
        phi_10350_ = _e2441;
        if (_e861 > 0f) {
            phi_10368_ = mix(_e2432, _e859.y, _e861);
            phi_10350_ = mix(_e2441, max(_e859.x, 0.045f), _e861);
        }
        let _e2449 = phi_10368_;
        let _e2451 = phi_10350_;
        let _e2452 = (_e2451 * _e2451);
        let _e2454 = (_e1668 * (1f - _e2449));
        let _e2456 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1668, vec3(_e2449));
        let _e2457 = (_e1226 > 0f);
        phi_10409_ = _e1235;
        if _e2457 {
            let _e2458 = dpdx(_e1243);
            let _e2459 = dpdy(_e1243);
            let _e2460 = cross(_e2458, _e2459);
            phi_10410_ = _e1235;
            if (dot(_e2460, _e2460) > 0.00000000000000000001f) {
                phi_10410_ = normalize(((normalize(_e2460) * select(1f, -1f, (dot(_e2460, _e1245) < 0f))) + (_e1235 - _e865)));
            }
            let _e2472 = phi_10410_;
            phi_10409_ = _e2472;
        }
        let _e2474 = phi_10409_;
        let _e2476 = max(dot(_e2474, _e1245), 0.0001f);
        let _e2479 = dot(_e2474, _e1239);
        let _e2480 = clamp(_e2479, 0f, 1f);
        let _e2482 = clamp(dot(_e2474, _e1247), 0f, 1f);
        let _e2484 = clamp(dot(_e1245, _e1247), 0f, 1f);
        phi_10414_ = _e2476;
        phi_10413_ = _e2484;
        if _e2457 {
            phi_10414_ = max(_e2476, 0.5f);
            phi_10413_ = max(_e2484, 0.5f);
        }
        let _e2488 = phi_10414_;
        let _e2490 = phi_10413_;
        let _e2493 = (vec3<f32>(1f, 1f, 1f) - _e2456);
        let _e2495 = (_e2456 + (_e2493 * pow((1f - _e2490), 5f)));
        let _e2496 = (_e2452 * _e2452);
        let _e2498 = (_e2496 - 1f);
        let _e2500 = (((_e2482 * _e2482) * _e2498) + 1f);
        let _e2505 = (1f - _e2496);
        let _e2508 = sqrt((((_e2488 * _e2488) * _e2505) + _e2496));
        let _e2527 = ((((((vec3<f32>(1f, 1f, 1f) - _e2495) * _e2454) * clamp(dot(_e1235, _e1239), 0f, 1f)) + (((_e2495 * ((_e2496 / ((3.1415927f * _e2500) * _e2500)) * (0.5f / max(((_e2480 * _e2508) + (_e2488 * sqrt((((_e2480 * _e2480) * _e2505) + _e2496)))), 0.00001f)))) * 3.1415927f) * _e2480)) * _e1675) * _e1666);
        phi_10541_ = _e2527;
        if _e2457 {
            phi_10541_ = (_e2527 + (((((_e2454 * _e1675) * _e1666) * _e1226) * clamp(-(_e2479), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1245), _e1239), 0f, 1f), 3f)))));
        }
        let _e2543 = phi_10541_;
        let _e2546 = global.member_29[0u];
        if (_e2546 > 0.5f) {
            let _e2552 = textureSample(global_5, global_6, (((vec2<f32>(_e2488, _e2451) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2555 = global.member_29;
            let _e2562 = ((_e2555.z * _e1235.x) - (_e2555.w * _e1235.z));
            let _e2566 = ((_e2555.w * _e1235.x) + (_e2555.z * _e1235.z));
            let _e2570 = (1.092548f * _e2562);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1235.y), (0.488603f * _e2566), (0.488603f * _e2562), (_e2570 * _e1235.y), ((1.092548f * _e1235.y) * _e2566), (0.315392f * (((3f * _e2566) * _e2566) - 1f)), (_e2570 * _e2566), (0.546274f * ((_e2562 * _e2562) - (_e1235.y * _e1235.y))));
            phi_10445_ = vec3<f32>(0f, 0f, 0f);
            phi_10444_ = 0i;
            loop {
                let _e2585 = phi_10445_;
                let _e2587 = phi_10444_;
                local_37 = _e2585;
                if (_e2587 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2591 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e2587, 0i)), 0i);
                    let _e2594 = local_8[_e2587];
                    phi_10445_ = (_e2585 + (_e2591.xyz * _e2594));
                    phi_10444_ = (_e2587 + 1i);
                }
            }
            let _e2599 = local_37;
            let _e2603 = global.member_29[1u];
            let _e2606 = reflect(-(_e1245), _e2474);
            let _e2623 = vec2<f32>(((atan2(((_e2555.z * _e2606.x) - (_e2555.w * _e2606.z)), -(((_e2555.w * _e2606.x) + (_e2555.z * _e2606.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2606.y, -1f, 1f)) * 0.31830987f));
            let _e2624 = (_e2451 * 5f);
            let _e2626 = min(i32(_e2624), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2628 = local_6[_e2626];
            let _e2632 = ((_e2623 * vec2<f32>(_e2628.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2633 = floor(_e2632);
            let _e2634 = (_e2632 - _e2633);
            let _e2636 = i32(_e2633.x);
            let _e2638 = i32(_e2633.y);
            phi_10448_ = _e2636;
            if (_e2636 < 0i) {
                phi_10448_ = (_e2636 + _e2628.z);
            }
            let _e2643 = phi_10448_;
            phi_10449_ = _e2643;
            if (_e2643 >= _e2628.z) {
                phi_10449_ = (_e2643 - _e2628.z);
            }
            let _e2648 = phi_10449_;
            let _e2649 = (_e2648 + 1i);
            let _e2651 = select(_e2649, 0i, (_e2649 == _e2628.z));
            let _e2655 = min((_e2638 + 1i), (_e2628.w - 1i));
            let _e2656 = max(_e2638, 0i);
            let _e2657 = _e2628.xy;
            let _e2660 = textureLoad(global_3, (_e2657 + vec2<i32>(_e2648, _e2656)), 0i);
            let _e2664 = textureLoad(global_3, (_e2657 + vec2<i32>(_e2651, _e2656)), 0i);
            let _e2668 = textureLoad(global_3, (_e2657 + vec2<i32>(_e2648, _e2655)), 0i);
            let _e2672 = textureLoad(global_3, (_e2657 + vec2<i32>(_e2651, _e2655)), 0i);
            let _e2675 = vec3(_e2634.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2683 = local_7[(_e2626 + 1i)];
            let _e2687 = ((_e2623 * vec2<f32>(_e2683.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2688 = floor(_e2687);
            let _e2689 = (_e2687 - _e2688);
            let _e2691 = i32(_e2688.x);
            let _e2693 = i32(_e2688.y);
            phi_10455_ = _e2691;
            if (_e2691 < 0i) {
                phi_10455_ = (_e2691 + _e2683.z);
            }
            let _e2698 = phi_10455_;
            phi_10456_ = _e2698;
            if (_e2698 >= _e2683.z) {
                phi_10456_ = (_e2698 - _e2683.z);
            }
            let _e2703 = phi_10456_;
            let _e2704 = (_e2703 + 1i);
            let _e2706 = select(_e2704, 0i, (_e2704 == _e2683.z));
            let _e2710 = min((_e2693 + 1i), (_e2683.w - 1i));
            let _e2711 = max(_e2693, 0i);
            let _e2712 = _e2683.xy;
            let _e2715 = textureLoad(global_3, (_e2712 + vec2<i32>(_e2703, _e2711)), 0i);
            let _e2719 = textureLoad(global_3, (_e2712 + vec2<i32>(_e2706, _e2711)), 0i);
            let _e2723 = textureLoad(global_3, (_e2712 + vec2<i32>(_e2703, _e2710)), 0i);
            let _e2727 = textureLoad(global_3, (_e2712 + vec2<i32>(_e2706, _e2710)), 0i);
            let _e2730 = vec3(_e2689.x);
            phi_10499_ = (max(_e2599, vec3<f32>(0f, 0f, 0f)) * _e2603);
            phi_10487_ = _e2552.xy;
            phi_10463_ = (mix(mix(mix(_e2660.xyz, _e2664.xyz, _e2675), mix(_e2668.xyz, _e2672.xyz, _e2675), vec3(_e2634.y)), mix(mix(_e2715.xyz, _e2719.xyz, _e2730), mix(_e2723.xyz, _e2727.xyz, _e2730), vec3(_e2689.y)), vec3((_e2624 - f32(_e2626)))) * _e2603);
        } else {
            let _e2742 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2451) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e2755 = global.member_9;
            let _e2756 = _e2755.xyz;
            let _e2758 = global.member_8;
            let _e2759 = _e2758.xyz;
            let _e2767 = global.member_8[3u];
            let _e2768 = (mix(_e2756, _e2759, vec3(((_e1235.y * 0.5f) + 0.5f))) * _e2767);
            phi_10499_ = _e2768;
            phi_10487_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e2742.x * _e2742.x), exp2((-9.28f * _e2488))) * _e2742.x) + _e2742.y)) + _e2742.zw);
            phi_10463_ = mix((mix(_e2756, _e2759, vec3(((reflect(-(_e1245), _e2474).y * 0.5f) + 0.5f))) * _e2767), _e2768, vec3(_e2451));
        }
        let _e2780 = phi_10499_;
        let _e2782 = phi_10487_;
        let _e2784 = phi_10463_;
        phi_3540_ = _e1676;
        if _e1676 {
            let _e2787 = global.member_33[2u];
            phi_3540_ = (_e2787 > 0.5f);
        }
        let _e2790 = phi_3540_;
        phi_10508_ = _e2784;
        if _e2790 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2793 = global.member_31;
                    let _e2794 = _e2793.xyz;
                    let _e2797 = global.member_33[0u];
                    let _e2802 = global.member_31[3u];
                    let _e2811 = global.member_32[1u];
                    let _e2817 = global.member_32[0u];
                    let _e2820 = (((_e2817 * (1f - smoothstep((_e2797 * 0.5f), _e2797, abs((dot(_e2794, _e1243) - _e2802))))) * smoothstep(0.5f, 0.9f, dot(_e1250, _e2794))) * (1f - smoothstep((_e2811 * 0.5f), _e2811, _e2451)));
                    if (_e2820 <= 0f) {
                        phi_10484_ = _e2784;
                        break;
                    }
                    let _e2827 = global.member_32[3u];
                    let _e2829 = (_e1243 + ((_e1235 - (_e2794 * dot(_e1235, _e2794))) * _e2827));
                    let _e2831 = global.member_30;
                    let _e2836 = (_e2831 * vec4<f32>(_e2829.x, _e2829.y, _e2829.z, 1f));
                    let _e2848 = global.member_32[2u];
                    phi_10483_ = 0f;
                    phi_10482_ = vec3<f32>(0f, 0f, 0f);
                    phi_10481_ = 0i;
                    loop {
                        let _e2851 = phi_10483_;
                        let _e2853 = phi_10482_;
                        let _e2855 = phi_10481_;
                        local_38 = _e2853;
                        local_39 = _e2851;
                        if (_e2855 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e2857 = f32(_e2855);
                            let _e2862 = (_e2857 * 2.3999631f);
                            let _e2866 = global.member_33[1u];
                            let _e2871 = ((((vec2<f32>(_e2836.x, -(_e2836.y)) / vec2(_e2836.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e2862) * _e2866), sin(_e2862)) * (sqrt(((_e2857 + 0.5f) * 0.083333336f)) * (_e2848 * _e2451))));
                            let _e2873 = min(_e2871, (vec2<f32>(1f, 1f) - _e2871));
                            let _e2877 = smoothstep(0f, 0.04f, min(_e2873.x, _e2873.y));
                            let _e2879 = textureSampleLevel(global_22, global_4, clamp(_e2871, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e2880 = _e2879.xyz;
                            phi_10483_ = (_e2851 + (_e2879.w * _e2877));
                            phi_10482_ = (_e2853 + ((_e2880 / (vec3<f32>(1f, 1f, 1f) - min(_e2880, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e2877));
                            phi_10481_ = (_e2855 + 1i);
                        }
                    }
                    let _e2891 = local_38;
                    let _e2894 = local_39;
                    phi_10484_ = mix(_e2784, ((_e2891 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e2784 * (1f - (_e2894 * 0.083333336f)))), vec3(_e2820));
                    break;
                }
            }
            let _e2902 = phi_10484_;
            phi_10508_ = _e2902;
        }
        let _e2904 = phi_10508_;
        let _e2909 = ((_e2456 * _e2782.x) + vec3(_e2782.y));
        let _e2916 = (_e2543 + (((((vec3<f32>(1f, 1f, 1f) - _e2909) * _e2454) * _e2780) + (_e2909 * _e2904)) * _e1762));
        let _e2919 = global.member_13[3u];
        phi_10688_ = _e2916;
        if (_e2919 > 0.5f) {
            let _e2922 = global.member_11;
            let _e2927 = global.member_11[3u];
            let _e2929 = global_19;
            let _e2932 = global.member_12;
            let _e2937 = global.member_13;
            let _e2940 = clamp(floor((_e2929.xy * _e2932.xy)), vec2<f32>(0f, 0f), (_e2937.xy - vec2<f32>(1f, 1f)));
            let _e2945 = global.member_12[2u];
            let _e2949 = global.member_12[3u];
            let _e2954 = global.member_13[2u];
            let _e2959 = global.member_13[1u];
            let _e2965 = global.member_13[0u];
            let _e2969 = u32(((((clamp(floor(((log2(max((dot(_e2922.xyz, _e1243) + _e2927), 0.000001f)) * _e2945) + _e2949)), 0f, (_e2954 - 1f)) * _e2959) + _e2940.y) * _e2965) + _e2940.x));
            let _e2976 = global_20.member[(_e2969 >> bitcast<u32>(2i))][(_e2969 & 3u)];
            let _e2977 = (_e2976 & 65535u);
            phi_10641_ = _e2916;
            phi_10544_ = _e2977;
            loop {
                let _e2981 = phi_10641_;
                let _e2983 = phi_10544_;
                local_52 = _e2981;
                if (_e2983 < (_e2977 + (_e2976 >> bitcast<u32>(16i)))) {
                    let _e2986 = (_e2983 / 3u);
                    let _e2993 = global_21.member[(_e2986 >> bitcast<u32>(2i))][(_e2986 & 3u)];
                    let _e2999 = ((_e2993 >> bitcast<u32>(((_e2983 - (_e2986 * 3u)) * 10u))) & 1023u);
                    let _e3002 = global_15.member[_e2999];
                    let _e3004 = (_e3002.xyz - _e1243);
                    let _e3005 = dot(_e3004, _e3004);
                    let _e3007 = (_e3005 * _e3002.w);
                    let _e3010 = clamp((1f - (_e3007 * _e3007)), 0f, 1f);
                    let _e3013 = (_e3004 * inverseSqrt(max(_e3005, 0.00000001f)));
                    let _e3016 = global_17.member[_e2999];
                    let _e3019 = global_18.member[_e2999];
                    let _e3027 = clamp(((dot(-(_e3013), _e3019.xyz) * _e3016.w) + _e3019.w), 0f, 1f);
                    let _e3034 = (_e3016.xyz * ((((_e3010 * _e3010) * _e3027) * _e3027) / max(_e3005, 0.0001f)));
                    phi_10639_ = _e3034;
                    if _e1253 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3038 = global.member_21[2u];
                                let _e3039 = u32(_e3038);
                                if (_e2999 < _e3039) {
                                    let _e3043 = global.member_26[_e2999];
                                    let _e3046 = global.member_15[_e2999];
                                    let _e3055 = (_e3043.z * max((_e3046 * vec4<f32>(_e1243.x, _e1243.y, _e1243.z, 1f)).w, 0f));
                                    let _e3058 = global.member_25[0u];
                                    let _e3064 = global.member_25[1u];
                                    let _e3067 = ((_e1243 + (_e1250 * (_e3055 * _e3058))) + (_e3013 * (_e3055 * _e3064)));
                                    let _e3072 = (_e3046 * vec4<f32>(_e3067.x, _e3067.y, _e3067.z, 1f));
                                    if (_e3072.w <= 0f) {
                                        phi_10571_ = 1f;
                                        break;
                                    }
                                    let _e3077 = (_e3072.xyz / vec3(_e3072.w));
                                    let _e3079 = (_e3077.x < 0f);
                                    phi_8415_ = _e3079;
                                    if !(_e3079) {
                                        phi_8415_ = (_e3077.x > 1f);
                                    }
                                    let _e3083 = phi_8415_;
                                    phi_8422_ = _e3083;
                                    if !(_e3083) {
                                        phi_8422_ = (_e3077.y < 0f);
                                    }
                                    let _e3088 = phi_8422_;
                                    phi_8429_ = _e3088;
                                    if !(_e3088) {
                                        phi_8429_ = (_e3077.y > 1f);
                                    }
                                    let _e3093 = phi_8429_;
                                    phi_8436_ = _e3093;
                                    if !(_e3093) {
                                        phi_8436_ = (_e3077.z > 1f);
                                    }
                                    let _e3098 = phi_8436_;
                                    if _e3098 {
                                        phi_10571_ = 1f;
                                        break;
                                    }
                                    let _e3101 = _e3043.xy;
                                    let _e3103 = global.member_23;
                                    let _e3104 = _e3103.zw;
                                    let _e3106 = global.member_22;
                                    let _e3107 = _e3106.xy;
                                    let _e3108 = (_e3107 * 0.5f);
                                    let _e3110 = (_e3101 + (_e3077.xy * _e3104));
                                    let _e3111 = (_e3101 + _e3108);
                                    let _e3113 = ((_e3101 + _e3104) - _e3108);
                                    let _e3118 = vec4<f32>(_e3111.x, _e3111.y, _e3113.x, _e3113.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3122 = global.member_22[2u];
                                            let _e3123 = i32(_e3122);
                                            if (_e3123 <= 0i) {
                                                let _e3127 = clamp(_e3110, _e3118.xy, _e3118.zw);
                                                let _e3132 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3127.x, _e3127.y, _e3077.z).xy, _e3077.z);
                                                phi_10570_ = _e3132;
                                                break;
                                            }
                                            let _e3134 = ((_e3110 / _e3107) + vec2<f32>(0.5f, 0.5f));
                                            let _e3135 = floor(_e3134);
                                            let _e3136 = (_e3134 - _e3135);
                                            let _e3138 = (_e3123 == 1i);
                                            if _e3138 {
                                                let _e3139 = (_e3136 * 2f);
                                                local_2[0i] = (vec2<f32>(3f, 3f) - _e3139);
                                                local_2[1i] = (vec2<f32>(1f, 1f) + _e3139);
                                                let _e3145 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(2f, 2f) - _e3136) / _e3145) - vec2<f32>(1f, 1f));
                                                let _e3149 = local_2[1i];
                                                local_3[1i] = ((_e3136 / _e3149) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e3153 = (_e3136 * 3f);
                                                local_2[0i] = (vec2<f32>(4f, 4f) - _e3153);
                                                local_2[1i] = vec2<f32>(7f, 7f);
                                                local_2[2i] = (vec2<f32>(1f, 1f) + _e3153);
                                                let _e3161 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3136 * 2f)) / _e3161) - vec2<f32>(2f, 2f));
                                                let _e3166 = local_2[1i];
                                                local_3[1i] = ((vec2<f32>(3f, 3f) + _e3136) / _e3166);
                                                let _e3169 = local_2[2i];
                                                local_3[2i] = ((_e3136 / _e3169) + vec2<f32>(2f, 2f));
                                            }
                                            let _e3174 = select(3i, 2i, _e3138);
                                            phi_10563_ = 0f;
                                            phi_10560_ = 0i;
                                            loop {
                                                let _e3176 = phi_10563_;
                                                let _e3178 = phi_10560_;
                                                local_40 = _e3176;
                                                if (_e3178 < _e3174) {
                                                    phi_10569_ = _e3176;
                                                    phi_10566_ = 0i;
                                                    loop {
                                                        let _e3181 = phi_10569_;
                                                        let _e3183 = phi_10566_;
                                                        local_50 = _e3181;
                                                        if (_e3183 < _e3174) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3187 = local_3[_e3183][0u];
                                                            let _e3190 = local_3[_e3178][1u];
                                                            let _e3196 = clamp((_e3107 * ((_e3135 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3187, _e3190))), _e3118.xy, _e3118.zw);
                                                            let _e3199 = local_2[_e3183][0u];
                                                            let _e3202 = local_2[_e3178][1u];
                                                            let _e3208 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3196.x, _e3196.y, _e3077.z).xy, _e3077.z);
                                                            phi_10569_ = (_e3181 + ((_e3199 * _e3202) * _e3208));
                                                            phi_10566_ = (_e3183 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3754 = local_50;
                                                    phi_10563_ = _e3754;
                                                    phi_10560_ = (_e3178 + 1i);
                                                }
                                            }
                                            let _e3214 = local_40;
                                            phi_10570_ = (_e3214 * select(0.0069444445f, 0.0625f, _e3138));
                                            break;
                                        }
                                    }
                                    let _e3217 = phi_10570_;
                                    phi_10571_ = _e3217;
                                    break;
                                }
                                let _e3218 = (_e2999 - _e3039);
                                let _e3221 = global.member_21[3u];
                                if (_e3218 >= u32(_e3221)) {
                                    phi_10571_ = 1f;
                                    break;
                                }
                                let _e3226 = global.member_27[_e3218];
                                let _e3229 = global.member_28[_e3218];
                                let _e3231 = _e3226.xyz;
                                let _e3234 = (_e3226.w * length((_e1243 - _e3231)));
                                let _e3237 = global.member_25[0u];
                                let _e3243 = global.member_25[1u];
                                let _e3247 = (((_e1243 + (_e1250 * (_e3234 * _e3237))) + (_e3013 * (_e3234 * _e3243))) - _e3231);
                                let _e3248 = abs(_e3247);
                                let _e3251 = (_e3248.x >= _e3248.y);
                                phi_8506_ = _e3251;
                                if _e3251 {
                                    phi_8506_ = (_e3248.x >= _e3248.z);
                                }
                                let _e3255 = phi_8506_;
                                if _e3255 {
                                    phi_10547_ = select(1i, 0i, (_e3247.x > 0f));
                                    phi_10545_ = _e3248.x;
                                } else {
                                    let _e3260 = (_e3248.y >= _e3248.z);
                                    if _e3260 {
                                        phi_10548_ = select(3i, 2i, (_e3247.y > 0f));
                                    } else {
                                        phi_10548_ = select(5i, 4i, (_e3247.z > 0f));
                                    }
                                    let _e3268 = phi_10548_;
                                    phi_10547_ = _e3268;
                                    phi_10545_ = select(_e3248.z, _e3248.y, _e3260);
                                }
                                let _e3271 = phi_10547_;
                                let _e3273 = phi_10545_;
                                if (_e3273 <= 0f) {
                                    phi_10571_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3276 = local_4[_e3271];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3279 = local_5[_e3271];
                                let _e3284 = global.member_24[2u];
                                let _e3287 = (vec2<f32>(dot(_e3247, _e3276), dot(_e3247, _e3279)) / vec2((_e3273 * _e3284)));
                                let _e3291 = (_e3229.z + (_e3229.w / _e3273));
                                if (_e3291 > 1f) {
                                    phi_10571_ = 1f;
                                    break;
                                }
                                let _e3306 = global.member_24;
                                let _e3307 = _e3306.xy;
                                let _e3309 = (_e3229.xy + (vec2<f32>(f32((_e3271 - (i32(floor((f32(_e3271) / f32(3i)))) * 3i))), f32((_e3271 / 3i))) * _e3307));
                                let _e3318 = global.member_22;
                                let _e3319 = _e3318.xy;
                                let _e3320 = (_e3319 * 0.5f);
                                let _e3322 = (_e3309 + (vec2<f32>((0.5f + (0.5f * _e3287.x)), (0.5f - (0.5f * _e3287.y))) * _e3307));
                                let _e3323 = (_e3309 + _e3320);
                                let _e3325 = ((_e3309 + _e3307) - _e3320);
                                let _e3330 = vec4<f32>(_e3323.x, _e3323.y, _e3325.x, _e3325.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3334 = global.member_22[2u];
                                        let _e3335 = i32(_e3334);
                                        if (_e3335 <= 0i) {
                                            let _e3339 = clamp(_e3322, _e3330.xy, _e3330.zw);
                                            let _e3344 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3339.x, _e3339.y, _e3291).xy, _e3291);
                                            phi_10559_ = _e3344;
                                            break;
                                        }
                                        let _e3346 = ((_e3322 / _e3319) + vec2<f32>(0.5f, 0.5f));
                                        let _e3347 = floor(_e3346);
                                        let _e3348 = (_e3346 - _e3347);
                                        let _e3350 = (_e3335 == 1i);
                                        if _e3350 {
                                            let _e3351 = (_e3348 * 2f);
                                            local[0i] = (vec2<f32>(3f, 3f) - _e3351);
                                            local[1i] = (vec2<f32>(1f, 1f) + _e3351);
                                            let _e3357 = local[0i];
                                            local_1[0i] = (((vec2<f32>(2f, 2f) - _e3348) / _e3357) - vec2<f32>(1f, 1f));
                                            let _e3361 = local[1i];
                                            local_1[1i] = ((_e3348 / _e3361) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e3365 = (_e3348 * 3f);
                                            local[0i] = (vec2<f32>(4f, 4f) - _e3365);
                                            local[1i] = vec2<f32>(7f, 7f);
                                            local[2i] = (vec2<f32>(1f, 1f) + _e3365);
                                            let _e3373 = local[0i];
                                            local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3348 * 2f)) / _e3373) - vec2<f32>(2f, 2f));
                                            let _e3378 = local[1i];
                                            local_1[1i] = ((vec2<f32>(3f, 3f) + _e3348) / _e3378);
                                            let _e3381 = local[2i];
                                            local_1[2i] = ((_e3348 / _e3381) + vec2<f32>(2f, 2f));
                                        }
                                        let _e3386 = select(3i, 2i, _e3350);
                                        phi_10552_ = 0f;
                                        phi_10549_ = 0i;
                                        loop {
                                            let _e3388 = phi_10552_;
                                            let _e3390 = phi_10549_;
                                            local_41 = _e3388;
                                            if (_e3390 < _e3386) {
                                                phi_10558_ = _e3388;
                                                phi_10555_ = 0i;
                                                loop {
                                                    let _e3393 = phi_10558_;
                                                    let _e3395 = phi_10555_;
                                                    local_51 = _e3393;
                                                    if (_e3395 < _e3386) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3399 = local_1[_e3395][0u];
                                                        let _e3402 = local_1[_e3390][1u];
                                                        let _e3408 = clamp((_e3319 * ((_e3347 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3399, _e3402))), _e3330.xy, _e3330.zw);
                                                        let _e3411 = local[_e3395][0u];
                                                        let _e3414 = local[_e3390][1u];
                                                        let _e3420 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3408.x, _e3408.y, _e3291).xy, _e3291);
                                                        phi_10558_ = (_e3393 + ((_e3411 * _e3414) * _e3420));
                                                        phi_10555_ = (_e3395 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3766 = local_51;
                                                phi_10552_ = _e3766;
                                                phi_10549_ = (_e3390 + 1i);
                                            }
                                        }
                                        let _e3426 = local_41;
                                        phi_10559_ = (_e3426 * select(0.0069444445f, 0.0625f, _e3350));
                                        break;
                                    }
                                }
                                let _e3429 = phi_10559_;
                                phi_10571_ = _e3429;
                                break;
                            }
                        }
                        let _e3431 = phi_10571_;
                        phi_10639_ = (_e3034 * _e3431);
                    }
                    let _e3434 = phi_10639_;
                    let _e3436 = normalize((_e3013 + _e1245));
                    let _e3438 = clamp(dot(_e1235, _e3013), 0f, 1f);
                    let _e3440 = clamp(dot(_e1235, _e3436), 0f, 1f);
                    let _e3446 = (_e2456 + (_e2493 * pow((1f - clamp(dot(_e1245, _e3436), 0f, 1f)), 5f)));
                    let _e3449 = (((_e3440 * _e3440) * _e2498) + 1f);
                    local_49 = (_e2981 + (((((vec3<f32>(1f, 1f, 1f) - _e3446) * _e2454) + ((_e3446 * ((_e2496 / ((3.1415927f * _e3449) * _e3449)) * (0.5f / max(((_e3438 * _e2508) + (_e2488 * sqrt((((_e3438 * _e3438) * _e2505) + _e2496)))), 0.00001f)))) * 3.1415927f)) * _e3438) * _e3434));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3746 = local_49;
                    phi_10641_ = _e3746;
                    phi_10544_ = (_e2983 + bitcast<u32>(1i));
                }
            }
            let _e3776 = local_52;
            phi_10688_ = _e3776;
        }
        let _e3474 = phi_10688_;
        phi_10685_ = _e3474;
    }
    let _e3476 = phi_10685_;
    let _e3479 = global_7.member_1[1u];
    let _e3483 = global_7.member_5;
    let _e3485 = textureSample(global_31, global_4, _e257);
    let _e3488 = global_28;
    let _e3493 = global_30[2u];
    let _e3497 = -(length(_e1244));
    let _e3500 = global.member_7[3u];
    let _e3506 = global.member_9[3u];
    phi_10730_ = (1f - exp((_e3497 * _e3500)));
    if (_e3506 != 0f) {
        let _e3510 = (_e3506 * (_e1243 - _e1242).y);
        if (abs(_e3510) < 0.0001f) {
            phi_10727_ = (1f - (0.5f * _e3510));
        } else {
            phi_10727_ = ((1f - exp(min(-(_e3510), 60f))) / _e3510);
        }
        let _e3521 = phi_10727_;
        let _e3525 = global.member_6[1u];
        let _e3528 = global.member_6[3u];
        phi_10730_ = (1f - exp(((_e3497 * (_e3500 * exp(min((-(_e3506) * (_e3525 - _e3528)), 30f)))) * _e3521)));
    }
    let _e3539 = phi_10730_;
    let _e3541 = global.member_7;
    let _e3544 = mix((mix(_e3476, _e1668, vec3(_e3479)) + (((_e3483.xyz * _e3485.xyz) * (vec3<f32>(1f, 1f, 1f) + _e3488.yzw)) * _e3493)), _e3541.xyz, vec3(_e3539));
    let _e3547 = global.member_33[3u];
    phi_10731_ = _e3544;
    if (_e3547 > 0.5f) {
        phi_10731_ = (_e3544 / (vec3<f32>(1f, 1f, 1f) + _e3544));
    }
    let _e3552 = phi_10731_;
    global_32 = vec4<f32>(_e3552.x, _e3552.y, _e3552.z, (_e434 * _e439));
    let _e3557 = global_34;
    let _e3558 = global_35;
    switch bitcast<i32>(0u) {
        default: {
            if (_e3558.w <= 0f) {
                phi_10837_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_10837_ = (((_e3558.xy / vec2(_e3558.w)) - (_e3557.xy / vec2(_e3557.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e3572 = phi_10837_;
    global_33 = _e3572;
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

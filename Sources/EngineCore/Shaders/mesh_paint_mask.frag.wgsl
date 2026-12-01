// Generated from mesh_paint_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 8cba06b291fdb384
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
    var phi_9315_: vec2<f32>;
    var phi_9316_: vec2<f32>;
    var phi_9317_: vec2<f32>;
    var phi_9318_: vec2<f32>;
    var phi_9319_: vec2<f32>;
    var phi_9320_: vec2<f32>;
    var phi_9321_: vec2<f32>;
    var phi_9322_: vec2<f32>;
    var phi_9323_: vec2<f32>;
    var phi_9324_: vec4<f32>;
    var phi_9325_: vec4<f32>;
    var phi_9326_: vec4<f32>;
    var phi_9472_: vec4<f32>;
    var phi_9453_: vec2<f32>;
    var phi_9429_: vec4<f32>;
    var phi_9412_: vec2<f32>;
    var phi_9390_: vec4<f32>;
    var phi_9374_: vec2<f32>;
    var phi_9358_: vec3<f32>;
    var phi_9341_: vec3<f32>;
    var phi_9327_: vec4<f32>;
    var phi_9330_: vec3<f32>;
    var phi_9328_: f32;
    var local_22: vec3<f32>;
    var phi_9994_: vec2<f32>;
    var phi_9943_: f32;
    var phi_9584_: vec3<f32>;
    var phi_9400_: vec2<f32>;
    var phi_9401_: vec3<f32>;
    var phi_9445_: vec3<f32>;
    var phi_9438_: vec2<f32>;
    var phi_9439_: vec3<f32>;
    var phi_9488_: vec3<f32>;
    var phi_9481_: vec2<f32>;
    var phi_9482_: vec3<f32>;
    var phi_9489_: vec3<f32>;
    var phi_9333_: vec2<f32>;
    var phi_9334_: vec3<f32>;
    var phi_9495_: vec3<f32>;
    var phi_9494_: vec3<f32>;
    var phi_9493_: vec3<f32>;
    var phi_9490_: f32;
    var phi_2935_: bool;
    var phi_10053_: vec3<f32>;
    var phi_9496_: i32;
    var phi_5386_: bool;
    var local_23: i32;
    var local_24: i32;
    var local_25: i32;
    var phi_5499_: bool;
    var phi_5506_: bool;
    var phi_5513_: bool;
    var local_26: i32;
    var local_27: i32;
    var local_28: i32;
    var phi_9501_: f32;
    var phi_9498_: i32;
    var phi_9507_: f32;
    var phi_9504_: i32;
    var local_29: f32;
    var phi_9508_: f32;
    var phi_9509_: f32;
    var local_30: i32;
    var local_31: i32;
    var local_32: i32;
    var phi_5786_: bool;
    var phi_5793_: bool;
    var phi_5800_: bool;
    var phi_9521_: f32;
    var phi_9518_: i32;
    var phi_9527_: f32;
    var phi_9524_: i32;
    var local_33: f32;
    var phi_9528_: f32;
    var phi_9529_: f32;
    var phi_9550_: f32;
    var phi_9547_: vec3<f32>;
    var phi_9549_: f32;
    var phi_9546_: vec3<f32>;
    var phi_9552_: vec3<f32>;
    var phi_9551_: f32;
    var phi_10095_: f32;
    var phi_10039_: vec3<f32>;
    var phi_9805_: vec4<f32>;
    var phi_9879_: vec4<f32>;
    var phi_9880_: vec4<f32>;
    var phi_9881_: vec4<f32>;
    var phi_9882_: f32;
    var phi_10193_: f32;
    var phi_10342_: vec3<f32>;
    var phi_10341_: i32;
    var local_34: vec3<f32>;
    var phi_10343_: vec3<f32>;
    var phi_10353_: vec3<f32>;
    var phi_10350_: u32;
    var phi_6502_: bool;
    var phi_6509_: bool;
    var phi_6516_: bool;
    var phi_6523_: bool;
    var phi_10514_: f32;
    var phi_10511_: i32;
    var phi_10520_: f32;
    var phi_10517_: i32;
    var local_35: f32;
    var phi_10521_: f32;
    var phi_6593_: bool;
    var phi_10499_: i32;
    var phi_10498_: i32;
    var phi_10496_: f32;
    var phi_10503_: f32;
    var phi_10500_: i32;
    var phi_10509_: f32;
    var phi_10506_: i32;
    var local_36: f32;
    var phi_10510_: f32;
    var phi_10522_: f32;
    var phi_10576_: vec3<f32>;
    var phi_10352_: vec3<f32>;
    var phi_9912_: vec4<f32>;
    var phi_9926_: vec4<f32>;
    var phi_9927_: vec4<f32>;
    var phi_9928_: vec4<f32>;
    var phi_10044_: f32;
    var phi_10031_: f32;
    var phi_10081_: vec3<f32>;
    var phi_10080_: vec3<f32>;
    var phi_10085_: f32;
    var phi_10084_: f32;
    var phi_10207_: vec3<f32>;
    var phi_10111_: vec3<f32>;
    var phi_10110_: i32;
    var local_37: vec3<f32>;
    var phi_10114_: i32;
    var phi_10115_: i32;
    var phi_10121_: i32;
    var phi_10122_: i32;
    var phi_10165_: vec3<f32>;
    var phi_10153_: vec2<f32>;
    var phi_10129_: vec3<f32>;
    var phi_3431_: bool;
    var phi_10149_: f32;
    var phi_10148_: vec3<f32>;
    var phi_10147_: i32;
    var local_38: vec3<f32>;
    var local_39: f32;
    var phi_10150_: vec3<f32>;
    var phi_10174_: vec3<f32>;
    var phi_10307_: vec3<f32>;
    var phi_10210_: u32;
    var phi_8245_: bool;
    var phi_8252_: bool;
    var phi_8259_: bool;
    var phi_8266_: bool;
    var phi_10229_: f32;
    var phi_10226_: i32;
    var phi_10235_: f32;
    var phi_10232_: i32;
    var local_40: f32;
    var phi_10236_: f32;
    var phi_8336_: bool;
    var phi_10214_: i32;
    var phi_10213_: i32;
    var phi_10211_: f32;
    var phi_10218_: f32;
    var phi_10215_: i32;
    var phi_10224_: f32;
    var phi_10221_: i32;
    var local_41: f32;
    var phi_10225_: f32;
    var phi_10237_: f32;
    var phi_10305_: vec3<f32>;
    var phi_10354_: vec3<f32>;
    var phi_10351_: vec3<f32>;
    var phi_10393_: f32;
    var phi_10396_: f32;
    var phi_10397_: vec3<f32>;
    var phi_10495_: vec2<f32>;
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
            phi_9315_ = _e286.yz;
        } else {
            phi_9315_ = vec2<f32>(_e286.z, -(_e286.y));
        }
        let _e303 = phi_9315_;
        let _e304 = (_e303 + _e293);
        let _e305 = (_e263 > 1.5f);
        if _e305 {
            phi_9316_ = _e286.zx;
        } else {
            phi_9316_ = _e286.xz;
        }
        let _e309 = phi_9316_;
        let _e310 = (_e309 + _e293);
        if _e296 {
            phi_9317_ = _e286.yx;
        } else {
            phi_9317_ = vec2<f32>(_e286.x, -(_e286.y));
        }
        let _e317 = phi_9317_;
        let _e318 = (_e317 + _e293);
        if _e296 {
            phi_9318_ = _e288.yz;
        } else {
            phi_9318_ = vec2<f32>(_e288.z, -(_e288.y));
        }
        let _e325 = phi_9318_;
        if _e296 {
            phi_9319_ = _e290.yz;
        } else {
            phi_9319_ = vec2<f32>(_e290.z, -(_e290.y));
        }
        let _e332 = phi_9319_;
        let _e337 = vec4<f32>(_e325.x, _e325.y, _e332.x, _e332.y);
        if _e305 {
            phi_9320_ = _e288.zx;
        } else {
            phi_9320_ = _e288.xz;
        }
        let _e341 = phi_9320_;
        if _e305 {
            phi_9321_ = _e290.zx;
        } else {
            phi_9321_ = _e290.xz;
        }
        let _e345 = phi_9321_;
        let _e350 = vec4<f32>(_e341.x, _e341.y, _e345.x, _e345.y);
        if _e296 {
            phi_9322_ = _e288.yx;
        } else {
            phi_9322_ = vec2<f32>(_e288.x, -(_e288.y));
        }
        let _e357 = phi_9322_;
        if _e296 {
            phi_9323_ = _e290.yx;
        } else {
            phi_9323_ = vec2<f32>(_e290.x, -(_e290.y));
        }
        let _e364 = phi_9323_;
        let _e369 = vec4<f32>(_e357.x, _e357.y, _e364.x, _e364.y);
        phi_9324_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e284.x > 0f) {
            let _e374 = textureSampleGrad(global_24, global_4, _e304, _e337.xy, _e337.zw);
            phi_9324_ = (_e374 * _e284.x);
        }
        let _e377 = phi_9324_;
        phi_9325_ = _e377;
        if (_e284.y > 0f) {
            let _e382 = textureSampleGrad(global_24, global_4, _e310, _e350.xy, _e350.zw);
            phi_9325_ = (_e377 + (_e382 * _e284.y));
        }
        let _e386 = phi_9325_;
        phi_9326_ = _e386;
        if (_e284.z > 0f) {
            let _e391 = textureSampleGrad(global_24, global_4, _e318, _e369.xy, _e369.zw);
            phi_9326_ = (_e386 + (_e391 * _e284.z));
        }
        let _e395 = phi_9326_;
        phi_9472_ = _e369;
        phi_9453_ = _e318;
        phi_9429_ = _e350;
        phi_9412_ = _e310;
        phi_9390_ = _e337;
        phi_9374_ = _e304;
        phi_9358_ = _e284;
        phi_9341_ = _e272;
        phi_9327_ = _e395;
    } else {
        let _e396 = textureSample(global_24, global_4, _e256);
        phi_9472_ = vec4<f32>();
        phi_9453_ = vec2<f32>();
        phi_9429_ = vec4<f32>();
        phi_9412_ = vec2<f32>();
        phi_9390_ = vec4<f32>();
        phi_9374_ = vec2<f32>();
        phi_9358_ = vec3<f32>();
        phi_9341_ = vec3<f32>();
        phi_9327_ = _e396;
    }
    let _e398 = phi_9472_;
    let _e400 = phi_9453_;
    let _e402 = phi_9429_;
    let _e404 = phi_9412_;
    let _e406 = phi_9390_;
    let _e408 = phi_9374_;
    let _e410 = phi_9358_;
    let _e412 = phi_9341_;
    let _e414 = phi_9327_;
    let _e415 = global_25;
    let _e416 = _e415.xyz;
    let _e418 = global_7.member;
    let _e421 = _e414.xyz;
    let _e425 = global_7.member[3u];
    let _e430 = global_7.member_6[0u];
    if ((_e425 * _e414.w) < _e430) {
        discard;
    }
    let _e433 = global_25[3u];
    let _e434 = global_26;
    let _e436 = (((_e416 * _e418.xyz) * _e421) * _e434.xyz);
    let _e438 = global_26[3u];
    let _e442 = global_7.member_1[0u];
    phi_9330_ = _e436;
    if (_e442 > 0.5f) {
        let _e444 = global_16;
        let _e447 = floor((_e444.xz * vec2<f32>(0.5f, 0.5f)));
        let _e451 = abs((_e447.x + _e447.y));
        phi_9330_ = (_e436 * select(0.75f, 1f, ((_e451 - (floor((_e451 / 2f)) * 2f)) < 0.5f)));
    }
    let _e460 = phi_9330_;
    let _e463 = global_7.member_3[3u];
    phi_9994_ = vec2<f32>(0f, 0f);
    phi_9943_ = 0f;
    phi_9584_ = _e460;
    if (_e463 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e468 = global_7.member_2[3u];
                let _e470 = vec4<f32>(_e468, _e463, 0f, 0f).xyy;
                let _e472 = floor((_e470 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e474 = (_e470 - (_e472 * 65536f));
                let _e476 = floor((_e474 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e478 = (_e474 - (_e476 * 256f));
                let _e490 = (_e472.y - 128f);
                let _e497 = (floor((_e490 * 0.03125f)) * 0.33333334f);
                let _e501 = global_8;
                let _e502 = normalize(_e501);
                let _e503 = global_9;
                let _e504 = _e503.xyz;
                let _e505 = dot(_e502, _e504);
                let _e511 = ((_e505 / max(length((_e504 - (_e502 * _e505))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e478.x, _e476.x, _e472.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_42 = (vec2<f32>(_e478.y, _e476.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e511) < -2f) {
                    phi_9328_ = 0f;
                    break;
                }
                let _e514 = global_10;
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
                phi_9328_ = smoothstep(-(_e839), _e839, ((_e511 + -24.45f) + ((((mix(mix(mix((f32(((_e532 ^ (_e532 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e550 ^ (_e550 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e521.x), mix((f32(((_e570 ^ (_e570 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e588 ^ (_e588 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e521.x), _e521.y), mix(mix((f32(((_e609 ^ (_e609 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e627 ^ (_e627 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e521.x), mix((f32(((_e646 ^ (_e646 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e664 ^ (_e664 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e521.x), _e521.y), _e521.z) * 0.65f) + (mix(mix(mix((f32(((_e694 ^ (_e694 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e712 ^ (_e712 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e683.x), mix((f32(((_e732 ^ (_e732 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e750 ^ (_e750 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e683.x), _e683.y), mix(mix((f32(((_e771 ^ (_e771 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e789 ^ (_e789 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e683.x), mix((f32(((_e808 ^ (_e808 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e826 ^ (_e826 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e683.x), _e683.y), _e683.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e497))));
                break;
            }
        }
        let _e848 = phi_9328_;
        let _e850 = local_22;
        let _e3510 = local_42;
        phi_9994_ = _e3510;
        phi_9943_ = _e848;
        phi_9584_ = mix(_e460, ((_e416 * _e850) * mix(vec3<f32>(1f, 1f, 1f), (_e421 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e848));
    }
    let _e858 = phi_9994_;
    let _e860 = phi_9943_;
    let _e862 = phi_9584_;
    let _e863 = global_8;
    let _e864 = normalize(_e863);
    let _e867 = global_7.member_6[1u];
    let _e868 = (_e867 > 0.5f);
    if (_e868 && _e260) {
        let _e872 = global_7.member_7[1u];
        let _e875 = ((_e872 > 0.5f) && (_e872 < 1.5f));
        let _e877 = sign((_e412 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_9445_ = vec3<f32>(0f, 0f, 0f);
        if (_e410.x > 0f) {
            let _e880 = vec3(_e875);
            let _e881 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e880);
            let _e882 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e880);
            let _e884 = vec3<f32>(_e877.x, 0f, 0f);
            let _e887 = textureSampleGrad(global_14, global_4, _e408, _e406.xy, _e406.zw);
            let _e890 = global_7.member_6[2u];
            if (_e890 > 0.5f) {
                if (_e890 > 1.5f) {
                    phi_9400_ = _e887.xw;
                } else {
                    phi_9400_ = _e887.xy;
                }
                let _e896 = phi_9400_;
                let _e898 = ((_e896 * 2f) - vec2<f32>(1f, 1f));
                phi_9401_ = vec3<f32>(_e898.x, _e898.y, sqrt(clamp((1f - dot(_e898, _e898)), 0f, 1f)));
            } else {
                phi_9401_ = ((_e887.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e910 = phi_9401_;
            let _e913 = global_7.member_4[2u];
            let _e915 = (_e910.xy * _e913);
            let _e920 = vec3<f32>(_e915.x, _e910.y, _e910.z);
            let _e930 = (vec3<f32>(dot(_e412, _e881), dot(_e412, _e882), dot(_e412, _e884)) + vec3<f32>(0f, 0f, 1f));
            let _e931 = (vec3<f32>(_e920.x, _e915.y, _e920.z) * vec3<f32>(-1f, -1f, 1f));
            let _e937 = (((_e930 * dot(_e930, _e931)) / vec3(_e930.z)) - _e931);
            phi_9445_ = ((((_e881 * _e937.x) + (_e882 * _e937.y)) + (_e884 * _e937.z)) * _e410.x);
        }
        let _e948 = phi_9445_;
        phi_9488_ = _e948;
        if (_e410.y > 0f) {
            let _e952 = vec3((_e872 > 1.5f));
            let _e953 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e952);
            let _e954 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e952);
            let _e956 = vec3<f32>(0f, _e877.y, 0f);
            let _e959 = textureSampleGrad(global_14, global_4, _e404, _e402.xy, _e402.zw);
            let _e962 = global_7.member_6[2u];
            if (_e962 > 0.5f) {
                if (_e962 > 1.5f) {
                    phi_9438_ = _e959.xw;
                } else {
                    phi_9438_ = _e959.xy;
                }
                let _e968 = phi_9438_;
                let _e970 = ((_e968 * 2f) - vec2<f32>(1f, 1f));
                phi_9439_ = vec3<f32>(_e970.x, _e970.y, sqrt(clamp((1f - dot(_e970, _e970)), 0f, 1f)));
            } else {
                phi_9439_ = ((_e959.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e982 = phi_9439_;
            let _e985 = global_7.member_4[2u];
            let _e987 = (_e982.xy * _e985);
            let _e992 = vec3<f32>(_e987.x, _e982.y, _e982.z);
            let _e1002 = (vec3<f32>(dot(_e412, _e953), dot(_e412, _e954), dot(_e412, _e956)) + vec3<f32>(0f, 0f, 1f));
            let _e1003 = (vec3<f32>(_e992.x, _e987.y, _e992.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1009 = (((_e1002 * dot(_e1002, _e1003)) / vec3(_e1002.z)) - _e1003);
            phi_9488_ = (_e948 + ((((_e953 * _e1009.x) + (_e954 * _e1009.y)) + (_e956 * _e1009.z)) * _e410.y));
        }
        let _e1021 = phi_9488_;
        phi_9489_ = _e1021;
        if (_e410.z > 0f) {
            let _e1024 = vec3(_e875);
            let _e1025 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1024);
            let _e1026 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1024);
            let _e1028 = vec3<f32>(0f, 0f, _e877.z);
            let _e1031 = textureSampleGrad(global_14, global_4, _e400, _e398.xy, _e398.zw);
            let _e1034 = global_7.member_6[2u];
            if (_e1034 > 0.5f) {
                if (_e1034 > 1.5f) {
                    phi_9481_ = _e1031.xw;
                } else {
                    phi_9481_ = _e1031.xy;
                }
                let _e1040 = phi_9481_;
                let _e1042 = ((_e1040 * 2f) - vec2<f32>(1f, 1f));
                phi_9482_ = vec3<f32>(_e1042.x, _e1042.y, sqrt(clamp((1f - dot(_e1042, _e1042)), 0f, 1f)));
            } else {
                phi_9482_ = ((_e1031.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1054 = phi_9482_;
            let _e1057 = global_7.member_4[2u];
            let _e1059 = (_e1054.xy * _e1057);
            let _e1064 = vec3<f32>(_e1059.x, _e1054.y, _e1054.z);
            let _e1074 = (vec3<f32>(dot(_e412, _e1025), dot(_e412, _e1026), dot(_e412, _e1028)) + vec3<f32>(0f, 0f, 1f));
            let _e1075 = (vec3<f32>(_e1064.x, _e1059.y, _e1064.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1081 = (((_e1074 * dot(_e1074, _e1075)) / vec3(_e1074.z)) - _e1075);
            phi_9489_ = (_e1021 + ((((_e1025 * _e1081.x) + (_e1026 * _e1081.y)) + (_e1028 * _e1081.z)) * _e410.z));
        }
        let _e1093 = phi_9489_;
        let _e1094 = global_11;
        let _e1095 = global_12;
        let _e1096 = global_13;
        let _e1099 = cross(_e1094, _e1095);
        phi_9493_ = normalize(((mat3x3<f32>(cross(_e1095, _e1096), cross(_e1096, _e1094), _e1099) * _e1093) * select(1f, -1f, (dot(_e1099, _e1096) < 0f))));
    } else {
        phi_9494_ = _e864;
        if _e868 {
            let _e1107 = global_9;
            let _e1108 = _e1107.xyz;
            let _e1111 = (_e1108 - (_e864 * dot(_e864, _e1108)));
            phi_9495_ = _e864;
            if (dot(_e1111, _e1111) > 0.000000000001f) {
                let _e1114 = normalize(_e1111);
                let _e1117 = global_9[3u];
                let _e1121 = textureSample(global_14, global_4, _e256);
                let _e1124 = global_7.member_6[2u];
                if (_e1124 > 0.5f) {
                    if (_e1124 > 1.5f) {
                        phi_9333_ = _e1121.xw;
                    } else {
                        phi_9333_ = _e1121.xy;
                    }
                    let _e1130 = phi_9333_;
                    let _e1132 = ((_e1130 * 2f) - vec2<f32>(1f, 1f));
                    phi_9334_ = vec3<f32>(_e1132.x, _e1132.y, sqrt(clamp((1f - dot(_e1132, _e1132)), 0f, 1f)));
                } else {
                    phi_9334_ = ((_e1121.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1144 = phi_9334_;
                let _e1147 = global_7.member_4[2u];
                let _e1149 = (_e1144.xy * _e1147);
                phi_9495_ = normalize((((_e1114 * _e1149.x) + ((cross(_e864, _e1114) * select(1f, -1f, (_e1117 < 0f))) * _e1149.y)) + (_e864 * _e1144.z)));
            }
            let _e1160 = phi_9495_;
            phi_9494_ = _e1160;
        }
        let _e1162 = phi_9494_;
        phi_9493_ = _e1162;
    }
    let _e1164 = phi_9493_;
    let _e1167 = global_7.member_5[3u];
    let _e1168 = (_e1167 > 0.5f);
    if _e1168 {
        let _e1171 = global_7.member_1[2u];
        phi_9490_ = clamp(_e1171, 0f, 1f);
    } else {
        phi_9490_ = 0f;
    }
    let _e1174 = phi_9490_;
    phi_2935_ = _e1168;
    if _e1168 {
        let _e1175 = global_27;
        phi_2935_ = !(_e1175);
    }
    let _e1178 = phi_2935_;
    phi_10053_ = _e1164;
    if (_e1178 && (_e1174 <= 0f)) {
        phi_10053_ = -(_e1164);
    }
    let _e1183 = phi_10053_;
    let _e1185 = global.member_4;
    let _e1187 = normalize(_e1185.xyz);
    let _e1189 = global.member_6;
    let _e1190 = _e1189.xyz;
    let _e1191 = global_16;
    let _e1192 = (_e1190 - _e1191);
    let _e1193 = normalize(_e1192);
    let _e1195 = normalize((_e1187 + _e1193));
    let _e1196 = global_27;
    let _e1198 = (_e864 * select(-1f, 1f, _e1196));
    let _e1200 = global_28[0u];
    let _e1201 = (_e1200 > 0.5f);
    let _e1204 = global.member_5[3u];
    phi_10095_ = 1f;
    phi_10039_ = _e862;
    if ((_e1204 > 0.5f) && _e1201) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1210 = global.member_21[0u];
                let _e1211 = i32(_e1210);
                let _e1213 = global.member_20;
                let _e1218 = global.member_20[3u];
                let _e1219 = (dot(_e1213.xyz, _e1191) + _e1218);
                phi_9496_ = 0i;
                loop {
                    let _e1221 = phi_9496_;
                    local_23 = _e1221;
                    local_24 = _e1221;
                    local_25 = _e1221;
                    local_26 = _e1221;
                    local_27 = _e1221;
                    local_28 = _e1221;
                    local_30 = _e1221;
                    local_31 = _e1221;
                    local_32 = _e1221;
                    let _e1223 = (_e1221 < (_e1211 - 1i));
                    phi_5386_ = _e1223;
                    if _e1223 {
                        let _e1226 = global.member_16[_e1221];
                        phi_5386_ = (_e1219 > _e1226);
                    }
                    let _e1229 = phi_5386_;
                    if _e1229 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_9496_ = (_e1221 + 1i);
                    }
                }
                let _e1233 = local_23;
                let _e1235 = global.member_16[_e1233];
                if (_e1219 > _e1235) {
                    phi_9552_ = vec3<f32>(1f, 1f, 1f);
                    phi_9551_ = 1f;
                    break;
                }
                let _e1239 = local_24;
                let _e1241 = global.member_18[_e1239];
                let _e1243 = (_e1191 + (_e1198 * _e1241));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1247 = local_25;
                        let _e1249 = global.member_14[_e1247];
                        let _e1254 = (_e1249 * vec4<f32>(_e1243.x, _e1243.y, _e1243.z, 1f));
                        let _e1256 = (_e1254.x < 0f);
                        phi_5499_ = _e1256;
                        if !(_e1256) {
                            phi_5499_ = (_e1254.x > 1f);
                        }
                        let _e1260 = phi_5499_;
                        phi_5506_ = _e1260;
                        if !(_e1260) {
                            phi_5506_ = (_e1254.y < 0f);
                        }
                        let _e1265 = phi_5506_;
                        phi_5513_ = _e1265;
                        if !(_e1265) {
                            phi_5513_ = (_e1254.y > 1f);
                        }
                        let _e1270 = phi_5513_;
                        if _e1270 {
                            phi_9509_ = 1f;
                            break;
                        }
                        let _e1272 = local_26;
                        let _e1276 = local_27;
                        let _e1282 = global.member_23;
                        let _e1283 = _e1282.xy;
                        let _e1284 = (vec2<f32>(f32((_e1272 & 1i)), f32((_e1276 >> bitcast<u32>(1i)))) * _e1283);
                        let _e1289 = local_28;
                        let _e1291 = global.member_19[_e1289];
                        let _e1292 = (min(_e1254.z, 1f) - _e1291);
                        let _e1295 = global.member_22;
                        let _e1296 = _e1295.xy;
                        let _e1297 = (_e1296 * 0.5f);
                        let _e1299 = (_e1284 + (_e1254.xy * _e1283));
                        let _e1300 = (_e1284 + _e1297);
                        let _e1302 = ((_e1284 + _e1283) - _e1297);
                        let _e1307 = vec4<f32>(_e1300.x, _e1300.y, _e1302.x, _e1302.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1311 = global.member_22[2u];
                                let _e1312 = i32(_e1311);
                                if (_e1312 <= 0i) {
                                    let _e1316 = clamp(_e1299, _e1307.xy, _e1307.zw);
                                    let _e1321 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1316.x, _e1316.y, _e1292).xy, _e1292);
                                    phi_9508_ = _e1321;
                                    break;
                                }
                                let _e1323 = ((_e1299 / _e1296) + vec2<f32>(0.5f, 0.5f));
                                let _e1324 = floor(_e1323);
                                let _e1325 = (_e1323 - _e1324);
                                let _e1327 = (_e1312 == 1i);
                                if _e1327 {
                                    let _e1328 = (_e1325 * 2f);
                                    local_18[0i] = (vec2<f32>(3f, 3f) - _e1328);
                                    local_18[1i] = (vec2<f32>(1f, 1f) + _e1328);
                                    let _e1334 = local_18[0i];
                                    local_19[0i] = (((vec2<f32>(2f, 2f) - _e1325) / _e1334) - vec2<f32>(1f, 1f));
                                    let _e1338 = local_18[1i];
                                    local_19[1i] = ((_e1325 / _e1338) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1342 = (_e1325 * 3f);
                                    local_18[0i] = (vec2<f32>(4f, 4f) - _e1342);
                                    local_18[1i] = vec2<f32>(7f, 7f);
                                    local_18[2i] = (vec2<f32>(1f, 1f) + _e1342);
                                    let _e1350 = local_18[0i];
                                    local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1325 * 2f)) / _e1350) - vec2<f32>(2f, 2f));
                                    let _e1355 = local_18[1i];
                                    local_19[1i] = ((vec2<f32>(3f, 3f) + _e1325) / _e1355);
                                    let _e1358 = local_18[2i];
                                    local_19[2i] = ((_e1325 / _e1358) + vec2<f32>(2f, 2f));
                                }
                                let _e1363 = select(3i, 2i, _e1327);
                                phi_9501_ = 0f;
                                phi_9498_ = 0i;
                                loop {
                                    let _e1365 = phi_9501_;
                                    let _e1367 = phi_9498_;
                                    local_29 = _e1365;
                                    if (_e1367 < _e1363) {
                                        phi_9507_ = _e1365;
                                        phi_9504_ = 0i;
                                        loop {
                                            let _e1370 = phi_9507_;
                                            let _e1372 = phi_9504_;
                                            local_43 = _e1370;
                                            if (_e1372 < _e1363) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1376 = local_19[_e1372][0u];
                                                let _e1379 = local_19[_e1367][1u];
                                                let _e1385 = clamp((_e1296 * ((_e1324 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1376, _e1379))), _e1307.xy, _e1307.zw);
                                                let _e1388 = local_18[_e1372][0u];
                                                let _e1391 = local_18[_e1367][1u];
                                                let _e1397 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1385.x, _e1385.y, _e1292).xy, _e1292);
                                                phi_9507_ = (_e1370 + ((_e1388 * _e1391) * _e1397));
                                                phi_9504_ = (_e1372 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e3543 = local_43;
                                        phi_9501_ = _e3543;
                                        phi_9498_ = (_e1367 + 1i);
                                    }
                                }
                                let _e1403 = local_29;
                                phi_9508_ = (_e1403 * select(0.0069444445f, 0.0625f, _e1327));
                                break;
                            }
                        }
                        let _e1406 = phi_9508_;
                        phi_9509_ = _e1406;
                        break;
                    }
                }
                let _e1408 = phi_9509_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1410 = local_30;
                let _e1412 = local_20[_e1410];
                let _e1415 = local_31;
                let _e1417 = global.member_17[_e1415];
                phi_9549_ = _e1408;
                phi_9546_ = _e1412;
                if (_e1219 > _e1417) {
                    let _e1421 = ((_e1219 - _e1417) / (_e1235 - _e1417));
                    let _e1423 = local_32;
                    let _e1424 = (_e1423 + 1i);
                    if (_e1424 < _e1211) {
                        let _e1428 = global.member_18[_e1424];
                        let _e1430 = (_e1191 + (_e1198 * _e1428));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1434 = global.member_14[_e1424];
                                let _e1439 = (_e1434 * vec4<f32>(_e1430.x, _e1430.y, _e1430.z, 1f));
                                let _e1441 = (_e1439.x < 0f);
                                phi_5786_ = _e1441;
                                if !(_e1441) {
                                    phi_5786_ = (_e1439.x > 1f);
                                }
                                let _e1445 = phi_5786_;
                                phi_5793_ = _e1445;
                                if !(_e1445) {
                                    phi_5793_ = (_e1439.y < 0f);
                                }
                                let _e1450 = phi_5793_;
                                phi_5800_ = _e1450;
                                if !(_e1450) {
                                    phi_5800_ = (_e1439.y > 1f);
                                }
                                let _e1455 = phi_5800_;
                                if _e1455 {
                                    phi_9529_ = 1f;
                                    break;
                                }
                                let _e1463 = global.member_23;
                                let _e1464 = _e1463.xy;
                                let _e1465 = (vec2<f32>(f32((_e1424 & 1i)), f32((_e1424 >> bitcast<u32>(1i)))) * _e1464);
                                let _e1470 = global.member_19[_e1424];
                                let _e1471 = (min(_e1439.z, 1f) - _e1470);
                                let _e1474 = global.member_22;
                                let _e1475 = _e1474.xy;
                                let _e1476 = (_e1475 * 0.5f);
                                let _e1478 = (_e1465 + (_e1439.xy * _e1464));
                                let _e1479 = (_e1465 + _e1476);
                                let _e1481 = ((_e1465 + _e1464) - _e1476);
                                let _e1486 = vec4<f32>(_e1479.x, _e1479.y, _e1481.x, _e1481.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1490 = global.member_22[2u];
                                        let _e1491 = i32(_e1490);
                                        if (_e1491 <= 0i) {
                                            let _e1495 = clamp(_e1478, _e1486.xy, _e1486.zw);
                                            let _e1500 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1495.x, _e1495.y, _e1471).xy, _e1471);
                                            phi_9528_ = _e1500;
                                            break;
                                        }
                                        let _e1502 = ((_e1478 / _e1475) + vec2<f32>(0.5f, 0.5f));
                                        let _e1503 = floor(_e1502);
                                        let _e1504 = (_e1502 - _e1503);
                                        let _e1506 = (_e1491 == 1i);
                                        if _e1506 {
                                            let _e1507 = (_e1504 * 2f);
                                            local_16[0i] = (vec2<f32>(3f, 3f) - _e1507);
                                            local_16[1i] = (vec2<f32>(1f, 1f) + _e1507);
                                            let _e1513 = local_16[0i];
                                            local_17[0i] = (((vec2<f32>(2f, 2f) - _e1504) / _e1513) - vec2<f32>(1f, 1f));
                                            let _e1517 = local_16[1i];
                                            local_17[1i] = ((_e1504 / _e1517) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1521 = (_e1504 * 3f);
                                            local_16[0i] = (vec2<f32>(4f, 4f) - _e1521);
                                            local_16[1i] = vec2<f32>(7f, 7f);
                                            local_16[2i] = (vec2<f32>(1f, 1f) + _e1521);
                                            let _e1529 = local_16[0i];
                                            local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1504 * 2f)) / _e1529) - vec2<f32>(2f, 2f));
                                            let _e1534 = local_16[1i];
                                            local_17[1i] = ((vec2<f32>(3f, 3f) + _e1504) / _e1534);
                                            let _e1537 = local_16[2i];
                                            local_17[2i] = ((_e1504 / _e1537) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1542 = select(3i, 2i, _e1506);
                                        phi_9521_ = 0f;
                                        phi_9518_ = 0i;
                                        loop {
                                            let _e1544 = phi_9521_;
                                            let _e1546 = phi_9518_;
                                            local_33 = _e1544;
                                            if (_e1546 < _e1542) {
                                                phi_9527_ = _e1544;
                                                phi_9524_ = 0i;
                                                loop {
                                                    let _e1549 = phi_9527_;
                                                    let _e1551 = phi_9524_;
                                                    local_44 = _e1549;
                                                    if (_e1551 < _e1542) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1555 = local_17[_e1551][0u];
                                                        let _e1558 = local_17[_e1546][1u];
                                                        let _e1564 = clamp((_e1475 * ((_e1503 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1555, _e1558))), _e1486.xy, _e1486.zw);
                                                        let _e1567 = local_16[_e1551][0u];
                                                        let _e1570 = local_16[_e1546][1u];
                                                        let _e1576 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1564.x, _e1564.y, _e1471).xy, _e1471);
                                                        phi_9527_ = (_e1549 + ((_e1567 * _e1570) * _e1576));
                                                        phi_9524_ = (_e1551 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3558 = local_44;
                                                phi_9521_ = _e3558;
                                                phi_9518_ = (_e1546 + 1i);
                                            }
                                        }
                                        let _e1582 = local_33;
                                        phi_9528_ = (_e1582 * select(0.0069444445f, 0.0625f, _e1506));
                                        break;
                                    }
                                }
                                let _e1585 = phi_9528_;
                                phi_9529_ = _e1585;
                                break;
                            }
                        }
                        let _e1587 = phi_9529_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1590 = local_21[_e1424];
                        phi_9550_ = mix(_e1408, _e1587, _e1421);
                        phi_9547_ = mix(_e1412, _e1590, vec3(_e1421));
                    } else {
                        phi_9550_ = mix(_e1408, 1f, _e1421);
                        phi_9547_ = _e1412;
                    }
                    let _e1595 = phi_9550_;
                    let _e1597 = phi_9547_;
                    phi_9549_ = _e1595;
                    phi_9546_ = _e1597;
                }
                let _e1599 = phi_9549_;
                let _e1601 = phi_9546_;
                let _e1604 = global.member_22[3u];
                phi_9552_ = select(vec3<f32>(1f, 1f, 1f), _e1601, vec3((_e1604 > 0.5f)));
                phi_9551_ = _e1599;
                break;
            }
        }
        let _e1609 = phi_9552_;
        let _e1611 = phi_9551_;
        phi_10095_ = _e1611;
        phi_10039_ = (_e862 * _e1609);
    }
    let _e1614 = phi_10095_;
    let _e1616 = phi_10039_;
    let _e1618 = global.member_5;
    let _e1622 = global.member_4[3u];
    let _e1623 = (_e1618.xyz * _e1622);
    let _e1626 = global_7.member_6[3u];
    let _e1627 = (_e1626 > 0.5f);
    if _e1627 {
        phi_9882_ = 1f;
    } else {
        let _e1630 = global_7.member_4[3u];
        if _e260 {
            phi_9805_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e410.x > 0f) {
                let _e1635 = textureSampleGrad(global_22, global_4, _e408, _e406.xy, _e406.zw);
                phi_9805_ = (_e1635 * _e410.x);
            }
            let _e1638 = phi_9805_;
            phi_9879_ = _e1638;
            if (_e410.y > 0f) {
                let _e1643 = textureSampleGrad(global_22, global_4, _e404, _e402.xy, _e402.zw);
                phi_9879_ = (_e1638 + (_e1643 * _e410.y));
            }
            let _e1647 = phi_9879_;
            phi_9880_ = _e1647;
            if (_e410.z > 0f) {
                let _e1652 = textureSampleGrad(global_22, global_4, _e400, _e398.xy, _e398.zw);
                phi_9880_ = (_e1647 + (_e1652 * _e410.z));
            }
            let _e1656 = phi_9880_;
            phi_9881_ = _e1656;
        } else {
            let _e1657 = textureSample(global_22, global_4, _e256);
            phi_9881_ = _e1657;
        }
        let _e1659 = phi_9881_;
        phi_9882_ = (1f + (_e1630 * (_e1659.x - 1f)));
    }
    let _e1665 = phi_9882_;
    let _e1667 = global_9[3u];
    let _e1668 = abs(_e1667);
    phi_10193_ = _e1665;
    if (_e1668 > 0f) {
        phi_10193_ = (_e1665 * min(_e1668, 1f));
    }
    let _e1673 = phi_10193_;
    if !(_e1168) {
        let _e1675 = dot(_e1183, _e1187);
        let _e1682 = global_7.member_1[3u];
        let _e1686 = global_7.member_1[2u];
        let _e1693 = global.member_29[0u];
        if (_e1693 > 0.5f) {
            let _e1696 = global.member_29;
            let _e1703 = ((_e1696.z * _e1183.x) - (_e1696.w * _e1183.z));
            let _e1707 = ((_e1696.w * _e1183.x) + (_e1696.z * _e1183.z));
            let _e1711 = (1.092548f * _e1703);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1183.y), (0.488603f * _e1707), (0.488603f * _e1703), (_e1711 * _e1183.y), ((1.092548f * _e1183.y) * _e1707), (0.315392f * (((3f * _e1707) * _e1707) - 1f)), (_e1711 * _e1707), (0.546274f * ((_e1703 * _e1703) - (_e1183.y * _e1183.y))));
            phi_10342_ = vec3<f32>(0f, 0f, 0f);
            phi_10341_ = 0i;
            loop {
                let _e1726 = phi_10342_;
                let _e1728 = phi_10341_;
                local_34 = _e1726;
                if (_e1728 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1732 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e1728, 0i)), 0i);
                    let _e1735 = local_15[_e1728];
                    phi_10342_ = (_e1726 + (_e1732.xyz * _e1735));
                    phi_10341_ = (_e1728 + 1i);
                }
            }
            let _e1740 = local_34;
            let _e1744 = global.member_29[1u];
            phi_10343_ = (max(_e1740, vec3<f32>(0f, 0f, 0f)) * _e1744);
        } else {
            let _e1747 = global.member_9;
            let _e1750 = global.member_8;
            let _e1759 = global.member_8[3u];
            phi_10343_ = (mix(_e1747.xyz, _e1750.xyz, vec3(((_e1183.y * 0.5f) + 0.5f))) * _e1759);
        }
        let _e1762 = phi_10343_;
        let _e1768 = ((_e1616 * ((_e1762 * _e1673) + ((_e1623 * max(_e1675, 0f)) * _e1614))) + ((_e1623 * ((pow(max(dot(_e1183, _e1195), 0f), _e1682) * _e1686) * step(0f, _e1675))) * _e1614));
        let _e1771 = global.member_13[3u];
        phi_10352_ = _e1768;
        if (_e1771 > 0.5f) {
            let _e1774 = global.member_11;
            let _e1779 = global.member_11[3u];
            let _e1781 = global_19;
            let _e1784 = global.member_12;
            let _e1789 = global.member_13;
            let _e1792 = clamp(floor((_e1781.xy * _e1784.xy)), vec2<f32>(0f, 0f), (_e1789.xy - vec2<f32>(1f, 1f)));
            let _e1797 = global.member_12[2u];
            let _e1801 = global.member_12[3u];
            let _e1806 = global.member_13[2u];
            let _e1811 = global.member_13[1u];
            let _e1817 = global.member_13[0u];
            let _e1821 = u32(((((clamp(floor(((log2(max((dot(_e1774.xyz, _e1191) + _e1779), 0.000001f)) * _e1797) + _e1801)), 0f, (_e1806 - 1f)) * _e1811) + _e1792.y) * _e1817) + _e1792.x));
            let _e1828 = global_20.member[(_e1821 >> bitcast<u32>(2i))][(_e1821 & 3u)];
            let _e1829 = (_e1828 & 65535u);
            phi_10353_ = _e1768;
            phi_10350_ = _e1829;
            loop {
                let _e1833 = phi_10353_;
                let _e1835 = phi_10350_;
                local_48 = _e1833;
                if (_e1835 < (_e1829 + (_e1828 >> bitcast<u32>(16i)))) {
                    let _e1838 = (_e1835 / 3u);
                    let _e1845 = global_21.member[(_e1838 >> bitcast<u32>(2i))][(_e1838 & 3u)];
                    let _e1851 = ((_e1845 >> bitcast<u32>(((_e1835 - (_e1838 * 3u)) * 10u))) & 1023u);
                    let _e1854 = global_15.member[_e1851];
                    let _e1856 = (_e1854.xyz - _e1191);
                    let _e1857 = dot(_e1856, _e1856);
                    let _e1859 = (_e1857 * _e1854.w);
                    let _e1862 = clamp((1f - (_e1859 * _e1859)), 0f, 1f);
                    let _e1865 = (_e1856 * inverseSqrt(max(_e1857, 0.00000001f)));
                    let _e1868 = global_17.member[_e1851];
                    let _e1871 = global_18.member[_e1851];
                    let _e1879 = clamp(((dot(-(_e1865), _e1871.xyz) * _e1868.w) + _e1871.w), 0f, 1f);
                    let _e1886 = (_e1868.xyz * ((((_e1862 * _e1862) * _e1879) * _e1879) / max(_e1857, 0.0001f)));
                    phi_10576_ = _e1886;
                    if _e1201 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1890 = global.member_21[2u];
                                let _e1891 = u32(_e1890);
                                if (_e1851 < _e1891) {
                                    let _e1895 = global.member_26[_e1851];
                                    let _e1898 = global.member_15[_e1851];
                                    let _e1907 = (_e1895.z * max((_e1898 * vec4<f32>(_e1191.x, _e1191.y, _e1191.z, 1f)).w, 0f));
                                    let _e1910 = global.member_25[0u];
                                    let _e1916 = global.member_25[1u];
                                    let _e1919 = ((_e1191 + (_e1198 * (_e1907 * _e1910))) + (_e1865 * (_e1907 * _e1916)));
                                    let _e1924 = (_e1898 * vec4<f32>(_e1919.x, _e1919.y, _e1919.z, 1f));
                                    if (_e1924.w <= 0f) {
                                        phi_10522_ = 1f;
                                        break;
                                    }
                                    let _e1929 = (_e1924.xyz / vec3(_e1924.w));
                                    let _e1931 = (_e1929.x < 0f);
                                    phi_6502_ = _e1931;
                                    if !(_e1931) {
                                        phi_6502_ = (_e1929.x > 1f);
                                    }
                                    let _e1935 = phi_6502_;
                                    phi_6509_ = _e1935;
                                    if !(_e1935) {
                                        phi_6509_ = (_e1929.y < 0f);
                                    }
                                    let _e1940 = phi_6509_;
                                    phi_6516_ = _e1940;
                                    if !(_e1940) {
                                        phi_6516_ = (_e1929.y > 1f);
                                    }
                                    let _e1945 = phi_6516_;
                                    phi_6523_ = _e1945;
                                    if !(_e1945) {
                                        phi_6523_ = (_e1929.z > 1f);
                                    }
                                    let _e1950 = phi_6523_;
                                    if _e1950 {
                                        phi_10522_ = 1f;
                                        break;
                                    }
                                    let _e1953 = _e1895.xy;
                                    let _e1955 = global.member_23;
                                    let _e1956 = _e1955.zw;
                                    let _e1958 = global.member_22;
                                    let _e1959 = _e1958.xy;
                                    let _e1960 = (_e1959 * 0.5f);
                                    let _e1962 = (_e1953 + (_e1929.xy * _e1956));
                                    let _e1963 = (_e1953 + _e1960);
                                    let _e1965 = ((_e1953 + _e1956) - _e1960);
                                    let _e1970 = vec4<f32>(_e1963.x, _e1963.y, _e1965.x, _e1965.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e1974 = global.member_22[2u];
                                            let _e1975 = i32(_e1974);
                                            if (_e1975 <= 0i) {
                                                let _e1979 = clamp(_e1962, _e1970.xy, _e1970.zw);
                                                let _e1984 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1979.x, _e1979.y, _e1929.z).xy, _e1929.z);
                                                phi_10521_ = _e1984;
                                                break;
                                            }
                                            let _e1986 = ((_e1962 / _e1959) + vec2<f32>(0.5f, 0.5f));
                                            let _e1987 = floor(_e1986);
                                            let _e1988 = (_e1986 - _e1987);
                                            let _e1990 = (_e1975 == 1i);
                                            if _e1990 {
                                                let _e1991 = (_e1988 * 2f);
                                                local_11[0i] = (vec2<f32>(3f, 3f) - _e1991);
                                                local_11[1i] = (vec2<f32>(1f, 1f) + _e1991);
                                                let _e1997 = local_11[0i];
                                                local_12[0i] = (((vec2<f32>(2f, 2f) - _e1988) / _e1997) - vec2<f32>(1f, 1f));
                                                let _e2001 = local_11[1i];
                                                local_12[1i] = ((_e1988 / _e2001) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e2005 = (_e1988 * 3f);
                                                local_11[0i] = (vec2<f32>(4f, 4f) - _e2005);
                                                local_11[1i] = vec2<f32>(7f, 7f);
                                                local_11[2i] = (vec2<f32>(1f, 1f) + _e2005);
                                                let _e2013 = local_11[0i];
                                                local_12[0i] = (((vec2<f32>(3f, 3f) - (_e1988 * 2f)) / _e2013) - vec2<f32>(2f, 2f));
                                                let _e2018 = local_11[1i];
                                                local_12[1i] = ((vec2<f32>(3f, 3f) + _e1988) / _e2018);
                                                let _e2021 = local_11[2i];
                                                local_12[2i] = ((_e1988 / _e2021) + vec2<f32>(2f, 2f));
                                            }
                                            let _e2026 = select(3i, 2i, _e1990);
                                            phi_10514_ = 0f;
                                            phi_10511_ = 0i;
                                            loop {
                                                let _e2028 = phi_10514_;
                                                let _e2030 = phi_10511_;
                                                local_35 = _e2028;
                                                if (_e2030 < _e2026) {
                                                    phi_10520_ = _e2028;
                                                    phi_10517_ = 0i;
                                                    loop {
                                                        let _e2033 = phi_10520_;
                                                        let _e2035 = phi_10517_;
                                                        local_46 = _e2033;
                                                        if (_e2035 < _e2026) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e2039 = local_12[_e2035][0u];
                                                            let _e2042 = local_12[_e2030][1u];
                                                            let _e2048 = clamp((_e1959 * ((_e1987 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2039, _e2042))), _e1970.xy, _e1970.zw);
                                                            let _e2051 = local_11[_e2035][0u];
                                                            let _e2054 = local_11[_e2030][1u];
                                                            let _e2060 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2048.x, _e2048.y, _e1929.z).xy, _e1929.z);
                                                            phi_10520_ = (_e2033 + ((_e2051 * _e2054) * _e2060));
                                                            phi_10517_ = (_e2035 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3593 = local_46;
                                                    phi_10514_ = _e3593;
                                                    phi_10511_ = (_e2030 + 1i);
                                                }
                                            }
                                            let _e2066 = local_35;
                                            phi_10521_ = (_e2066 * select(0.0069444445f, 0.0625f, _e1990));
                                            break;
                                        }
                                    }
                                    let _e2069 = phi_10521_;
                                    phi_10522_ = _e2069;
                                    break;
                                }
                                let _e2070 = (_e1851 - _e1891);
                                let _e2073 = global.member_21[3u];
                                if (_e2070 >= u32(_e2073)) {
                                    phi_10522_ = 1f;
                                    break;
                                }
                                let _e2078 = global.member_27[_e2070];
                                let _e2081 = global.member_28[_e2070];
                                let _e2083 = _e2078.xyz;
                                let _e2086 = (_e2078.w * length((_e1191 - _e2083)));
                                let _e2089 = global.member_25[0u];
                                let _e2095 = global.member_25[1u];
                                let _e2099 = (((_e1191 + (_e1198 * (_e2086 * _e2089))) + (_e1865 * (_e2086 * _e2095))) - _e2083);
                                let _e2100 = abs(_e2099);
                                let _e2103 = (_e2100.x >= _e2100.y);
                                phi_6593_ = _e2103;
                                if _e2103 {
                                    phi_6593_ = (_e2100.x >= _e2100.z);
                                }
                                let _e2107 = phi_6593_;
                                if _e2107 {
                                    phi_10498_ = select(1i, 0i, (_e2099.x > 0f));
                                    phi_10496_ = _e2100.x;
                                } else {
                                    let _e2112 = (_e2100.y >= _e2100.z);
                                    if _e2112 {
                                        phi_10499_ = select(3i, 2i, (_e2099.y > 0f));
                                    } else {
                                        phi_10499_ = select(5i, 4i, (_e2099.z > 0f));
                                    }
                                    let _e2120 = phi_10499_;
                                    phi_10498_ = _e2120;
                                    phi_10496_ = select(_e2100.z, _e2100.y, _e2112);
                                }
                                let _e2123 = phi_10498_;
                                let _e2125 = phi_10496_;
                                if (_e2125 <= 0f) {
                                    phi_10522_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2128 = local_13[_e2123];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2131 = local_14[_e2123];
                                let _e2136 = global.member_24[2u];
                                let _e2139 = (vec2<f32>(dot(_e2099, _e2128), dot(_e2099, _e2131)) / vec2((_e2125 * _e2136)));
                                let _e2143 = (_e2081.z + (_e2081.w / _e2125));
                                if (_e2143 > 1f) {
                                    phi_10522_ = 1f;
                                    break;
                                }
                                let _e2158 = global.member_24;
                                let _e2159 = _e2158.xy;
                                let _e2161 = (_e2081.xy + (vec2<f32>(f32((_e2123 - (i32(floor((f32(_e2123) / f32(3i)))) * 3i))), f32((_e2123 / 3i))) * _e2159));
                                let _e2170 = global.member_22;
                                let _e2171 = _e2170.xy;
                                let _e2172 = (_e2171 * 0.5f);
                                let _e2174 = (_e2161 + (vec2<f32>((0.5f + (0.5f * _e2139.x)), (0.5f - (0.5f * _e2139.y))) * _e2159));
                                let _e2175 = (_e2161 + _e2172);
                                let _e2177 = ((_e2161 + _e2159) - _e2172);
                                let _e2182 = vec4<f32>(_e2175.x, _e2175.y, _e2177.x, _e2177.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2186 = global.member_22[2u];
                                        let _e2187 = i32(_e2186);
                                        if (_e2187 <= 0i) {
                                            let _e2191 = clamp(_e2174, _e2182.xy, _e2182.zw);
                                            let _e2196 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2191.x, _e2191.y, _e2143).xy, _e2143);
                                            phi_10510_ = _e2196;
                                            break;
                                        }
                                        let _e2198 = ((_e2174 / _e2171) + vec2<f32>(0.5f, 0.5f));
                                        let _e2199 = floor(_e2198);
                                        let _e2200 = (_e2198 - _e2199);
                                        let _e2202 = (_e2187 == 1i);
                                        if _e2202 {
                                            let _e2203 = (_e2200 * 2f);
                                            local_9[0i] = (vec2<f32>(3f, 3f) - _e2203);
                                            local_9[1i] = (vec2<f32>(1f, 1f) + _e2203);
                                            let _e2209 = local_9[0i];
                                            local_10[0i] = (((vec2<f32>(2f, 2f) - _e2200) / _e2209) - vec2<f32>(1f, 1f));
                                            let _e2213 = local_9[1i];
                                            local_10[1i] = ((_e2200 / _e2213) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2217 = (_e2200 * 3f);
                                            local_9[0i] = (vec2<f32>(4f, 4f) - _e2217);
                                            local_9[1i] = vec2<f32>(7f, 7f);
                                            local_9[2i] = (vec2<f32>(1f, 1f) + _e2217);
                                            let _e2225 = local_9[0i];
                                            local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2200 * 2f)) / _e2225) - vec2<f32>(2f, 2f));
                                            let _e2230 = local_9[1i];
                                            local_10[1i] = ((vec2<f32>(3f, 3f) + _e2200) / _e2230);
                                            let _e2233 = local_9[2i];
                                            local_10[2i] = ((_e2200 / _e2233) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2238 = select(3i, 2i, _e2202);
                                        phi_10503_ = 0f;
                                        phi_10500_ = 0i;
                                        loop {
                                            let _e2240 = phi_10503_;
                                            let _e2242 = phi_10500_;
                                            local_36 = _e2240;
                                            if (_e2242 < _e2238) {
                                                phi_10509_ = _e2240;
                                                phi_10506_ = 0i;
                                                loop {
                                                    let _e2245 = phi_10509_;
                                                    let _e2247 = phi_10506_;
                                                    local_47 = _e2245;
                                                    if (_e2247 < _e2238) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2251 = local_10[_e2247][0u];
                                                        let _e2254 = local_10[_e2242][1u];
                                                        let _e2260 = clamp((_e2171 * ((_e2199 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2251, _e2254))), _e2182.xy, _e2182.zw);
                                                        let _e2263 = local_9[_e2247][0u];
                                                        let _e2266 = local_9[_e2242][1u];
                                                        let _e2272 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2260.x, _e2260.y, _e2143).xy, _e2143);
                                                        phi_10509_ = (_e2245 + ((_e2263 * _e2266) * _e2272));
                                                        phi_10506_ = (_e2247 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3605 = local_47;
                                                phi_10503_ = _e3605;
                                                phi_10500_ = (_e2242 + 1i);
                                            }
                                        }
                                        let _e2278 = local_36;
                                        phi_10510_ = (_e2278 * select(0.0069444445f, 0.0625f, _e2202));
                                        break;
                                    }
                                }
                                let _e2281 = phi_10510_;
                                phi_10522_ = _e2281;
                                break;
                            }
                        }
                        let _e2283 = phi_10522_;
                        phi_10576_ = (_e1886 * _e2283);
                    }
                    let _e2286 = phi_10576_;
                    let _e2287 = dot(_e1183, _e1865);
                    local_45 = (_e1833 + (((_e1616 * max(_e2287, 0f)) * _e2286) + (_e2286 * ((pow(max(dot(_e1183, normalize((_e1865 + _e1193))), 0f), _e1682) * _e1686) * step(0f, _e2287)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3585 = local_45;
                    phi_10353_ = _e3585;
                    phi_10350_ = (_e1835 + bitcast<u32>(1i));
                }
            }
            let _e3615 = local_48;
            phi_10352_ = _e3615;
        }
        let _e2305 = phi_10352_;
        phi_10351_ = _e2305;
    } else {
        if _e260 {
            phi_9912_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e410.x > 0f) {
                let _e2310 = textureSampleGrad(global_29, global_4, _e408, _e406.xy, _e406.zw);
                phi_9912_ = (_e2310 * _e410.x);
            }
            let _e2313 = phi_9912_;
            phi_9926_ = _e2313;
            if (_e410.y > 0f) {
                let _e2318 = textureSampleGrad(global_29, global_4, _e404, _e402.xy, _e402.zw);
                phi_9926_ = (_e2313 + (_e2318 * _e410.y));
            }
            let _e2322 = phi_9926_;
            phi_9927_ = _e2322;
            if (_e410.z > 0f) {
                let _e2327 = textureSampleGrad(global_29, global_4, _e400, _e398.xy, _e398.zw);
                phi_9927_ = (_e2322 + (_e2327 * _e410.z));
            }
            let _e2331 = phi_9927_;
            phi_9928_ = _e2331;
        } else {
            let _e2332 = textureSample(global_29, global_4, _e256);
            phi_9928_ = _e2332;
        }
        let _e2334 = phi_9928_;
        let _e2337 = global_7.member_4[0u];
        let _e2341 = global_30[1u];
        let _e2343 = clamp(((_e2337 * _e2334.z) * _e2341), 0f, 1f);
        let _e2346 = global_7.member_4[1u];
        let _e2350 = global_30[0u];
        let _e2352 = clamp(((_e2346 * _e2334.y) * _e2350), 0.045f, 1f);
        phi_10044_ = _e2343;
        phi_10031_ = _e2352;
        if (_e860 > 0f) {
            phi_10044_ = mix(_e2343, _e858.y, _e860);
            phi_10031_ = mix(_e2352, max(_e858.x, 0.045f), _e860);
        }
        let _e2360 = phi_10044_;
        let _e2362 = phi_10031_;
        let _e2363 = (_e2362 * _e2362);
        let _e2365 = (_e1616 * (1f - _e2360));
        let _e2367 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1616, vec3(_e2360));
        let _e2368 = (_e1174 > 0f);
        phi_10080_ = _e1183;
        if _e2368 {
            let _e2369 = dpdx(_e1191);
            let _e2370 = dpdy(_e1191);
            let _e2371 = cross(_e2369, _e2370);
            phi_10081_ = _e1183;
            if (dot(_e2371, _e2371) > 0.00000000000000000001f) {
                phi_10081_ = normalize(((normalize(_e2371) * select(1f, -1f, (dot(_e2371, _e1193) < 0f))) + (_e1183 - _e864)));
            }
            let _e2383 = phi_10081_;
            phi_10080_ = _e2383;
        }
        let _e2385 = phi_10080_;
        let _e2387 = max(dot(_e2385, _e1193), 0.0001f);
        let _e2390 = dot(_e2385, _e1187);
        let _e2391 = clamp(_e2390, 0f, 1f);
        let _e2393 = clamp(dot(_e2385, _e1195), 0f, 1f);
        let _e2395 = clamp(dot(_e1193, _e1195), 0f, 1f);
        phi_10085_ = _e2387;
        phi_10084_ = _e2395;
        if _e2368 {
            phi_10085_ = max(_e2387, 0.5f);
            phi_10084_ = max(_e2395, 0.5f);
        }
        let _e2399 = phi_10085_;
        let _e2401 = phi_10084_;
        let _e2404 = (vec3<f32>(1f, 1f, 1f) - _e2367);
        let _e2406 = (_e2367 + (_e2404 * pow((1f - _e2401), 5f)));
        let _e2407 = (_e2363 * _e2363);
        let _e2409 = (_e2407 - 1f);
        let _e2411 = (((_e2393 * _e2393) * _e2409) + 1f);
        let _e2416 = (1f - _e2407);
        let _e2419 = sqrt((((_e2399 * _e2399) * _e2416) + _e2407));
        let _e2438 = ((((((vec3<f32>(1f, 1f, 1f) - _e2406) * _e2365) * clamp(dot(_e1183, _e1187), 0f, 1f)) + (((_e2406 * ((_e2407 / ((3.1415927f * _e2411) * _e2411)) * (0.5f / max(((_e2391 * _e2419) + (_e2399 * sqrt((((_e2391 * _e2391) * _e2416) + _e2407)))), 0.00001f)))) * 3.1415927f) * _e2391)) * _e1623) * _e1614);
        phi_10207_ = _e2438;
        if _e2368 {
            phi_10207_ = (_e2438 + (((((_e2365 * _e1623) * _e1614) * _e1174) * clamp(-(_e2390), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1193), _e1187), 0f, 1f), 3f)))));
        }
        let _e2454 = phi_10207_;
        let _e2457 = global.member_29[0u];
        if (_e2457 > 0.5f) {
            let _e2463 = textureSample(global_5, global_6, (((vec2<f32>(_e2399, _e2362) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2466 = global.member_29;
            let _e2473 = ((_e2466.z * _e1183.x) - (_e2466.w * _e1183.z));
            let _e2477 = ((_e2466.w * _e1183.x) + (_e2466.z * _e1183.z));
            let _e2481 = (1.092548f * _e2473);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1183.y), (0.488603f * _e2477), (0.488603f * _e2473), (_e2481 * _e1183.y), ((1.092548f * _e1183.y) * _e2477), (0.315392f * (((3f * _e2477) * _e2477) - 1f)), (_e2481 * _e2477), (0.546274f * ((_e2473 * _e2473) - (_e1183.y * _e1183.y))));
            phi_10111_ = vec3<f32>(0f, 0f, 0f);
            phi_10110_ = 0i;
            loop {
                let _e2496 = phi_10111_;
                let _e2498 = phi_10110_;
                local_37 = _e2496;
                if (_e2498 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2502 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e2498, 0i)), 0i);
                    let _e2505 = local_8[_e2498];
                    phi_10111_ = (_e2496 + (_e2502.xyz * _e2505));
                    phi_10110_ = (_e2498 + 1i);
                }
            }
            let _e2510 = local_37;
            let _e2514 = global.member_29[1u];
            let _e2517 = reflect(-(_e1193), _e2385);
            let _e2534 = vec2<f32>(((atan2(((_e2466.z * _e2517.x) - (_e2466.w * _e2517.z)), -(((_e2466.w * _e2517.x) + (_e2466.z * _e2517.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2517.y, -1f, 1f)) * 0.31830987f));
            let _e2535 = (_e2362 * 5f);
            let _e2537 = min(i32(_e2535), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2539 = local_6[_e2537];
            let _e2543 = ((_e2534 * vec2<f32>(_e2539.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2544 = floor(_e2543);
            let _e2545 = (_e2543 - _e2544);
            let _e2547 = i32(_e2544.x);
            let _e2549 = i32(_e2544.y);
            phi_10114_ = _e2547;
            if (_e2547 < 0i) {
                phi_10114_ = (_e2547 + _e2539.z);
            }
            let _e2554 = phi_10114_;
            phi_10115_ = _e2554;
            if (_e2554 >= _e2539.z) {
                phi_10115_ = (_e2554 - _e2539.z);
            }
            let _e2559 = phi_10115_;
            let _e2560 = (_e2559 + 1i);
            let _e2562 = select(_e2560, 0i, (_e2560 == _e2539.z));
            let _e2566 = min((_e2549 + 1i), (_e2539.w - 1i));
            let _e2567 = max(_e2549, 0i);
            let _e2568 = _e2539.xy;
            let _e2571 = textureLoad(global_3, (_e2568 + vec2<i32>(_e2559, _e2567)), 0i);
            let _e2575 = textureLoad(global_3, (_e2568 + vec2<i32>(_e2562, _e2567)), 0i);
            let _e2579 = textureLoad(global_3, (_e2568 + vec2<i32>(_e2559, _e2566)), 0i);
            let _e2583 = textureLoad(global_3, (_e2568 + vec2<i32>(_e2562, _e2566)), 0i);
            let _e2586 = vec3(_e2545.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2594 = local_7[(_e2537 + 1i)];
            let _e2598 = ((_e2534 * vec2<f32>(_e2594.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2599 = floor(_e2598);
            let _e2600 = (_e2598 - _e2599);
            let _e2602 = i32(_e2599.x);
            let _e2604 = i32(_e2599.y);
            phi_10121_ = _e2602;
            if (_e2602 < 0i) {
                phi_10121_ = (_e2602 + _e2594.z);
            }
            let _e2609 = phi_10121_;
            phi_10122_ = _e2609;
            if (_e2609 >= _e2594.z) {
                phi_10122_ = (_e2609 - _e2594.z);
            }
            let _e2614 = phi_10122_;
            let _e2615 = (_e2614 + 1i);
            let _e2617 = select(_e2615, 0i, (_e2615 == _e2594.z));
            let _e2621 = min((_e2604 + 1i), (_e2594.w - 1i));
            let _e2622 = max(_e2604, 0i);
            let _e2623 = _e2594.xy;
            let _e2626 = textureLoad(global_3, (_e2623 + vec2<i32>(_e2614, _e2622)), 0i);
            let _e2630 = textureLoad(global_3, (_e2623 + vec2<i32>(_e2617, _e2622)), 0i);
            let _e2634 = textureLoad(global_3, (_e2623 + vec2<i32>(_e2614, _e2621)), 0i);
            let _e2638 = textureLoad(global_3, (_e2623 + vec2<i32>(_e2617, _e2621)), 0i);
            let _e2641 = vec3(_e2600.x);
            phi_10165_ = (max(_e2510, vec3<f32>(0f, 0f, 0f)) * _e2514);
            phi_10153_ = _e2463.xy;
            phi_10129_ = (mix(mix(mix(_e2571.xyz, _e2575.xyz, _e2586), mix(_e2579.xyz, _e2583.xyz, _e2586), vec3(_e2545.y)), mix(mix(_e2626.xyz, _e2630.xyz, _e2641), mix(_e2634.xyz, _e2638.xyz, _e2641), vec3(_e2600.y)), vec3((_e2535 - f32(_e2537)))) * _e2514);
        } else {
            let _e2653 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2362) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e2666 = global.member_9;
            let _e2667 = _e2666.xyz;
            let _e2669 = global.member_8;
            let _e2670 = _e2669.xyz;
            let _e2678 = global.member_8[3u];
            let _e2679 = (mix(_e2667, _e2670, vec3(((_e1183.y * 0.5f) + 0.5f))) * _e2678);
            phi_10165_ = _e2679;
            phi_10153_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e2653.x * _e2653.x), exp2((-9.28f * _e2399))) * _e2653.x) + _e2653.y)) + _e2653.zw);
            phi_10129_ = mix((mix(_e2667, _e2670, vec3(((reflect(-(_e1193), _e2385).y * 0.5f) + 0.5f))) * _e2678), _e2679, vec3(_e2362));
        }
        let _e2691 = phi_10165_;
        let _e2693 = phi_10153_;
        let _e2695 = phi_10129_;
        phi_3431_ = _e1627;
        if _e1627 {
            let _e2698 = global.member_33[2u];
            phi_3431_ = (_e2698 > 0.5f);
        }
        let _e2701 = phi_3431_;
        phi_10174_ = _e2695;
        if _e2701 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2704 = global.member_31;
                    let _e2705 = _e2704.xyz;
                    let _e2708 = global.member_33[0u];
                    let _e2713 = global.member_31[3u];
                    let _e2722 = global.member_32[1u];
                    let _e2728 = global.member_32[0u];
                    let _e2731 = (((_e2728 * (1f - smoothstep((_e2708 * 0.5f), _e2708, abs((dot(_e2705, _e1191) - _e2713))))) * smoothstep(0.5f, 0.9f, dot(_e1198, _e2705))) * (1f - smoothstep((_e2722 * 0.5f), _e2722, _e2362)));
                    if (_e2731 <= 0f) {
                        phi_10150_ = _e2695;
                        break;
                    }
                    let _e2738 = global.member_32[3u];
                    let _e2740 = (_e1191 + ((_e1183 - (_e2705 * dot(_e1183, _e2705))) * _e2738));
                    let _e2742 = global.member_30;
                    let _e2747 = (_e2742 * vec4<f32>(_e2740.x, _e2740.y, _e2740.z, 1f));
                    let _e2759 = global.member_32[2u];
                    phi_10149_ = 0f;
                    phi_10148_ = vec3<f32>(0f, 0f, 0f);
                    phi_10147_ = 0i;
                    loop {
                        let _e2762 = phi_10149_;
                        let _e2764 = phi_10148_;
                        let _e2766 = phi_10147_;
                        local_38 = _e2764;
                        local_39 = _e2762;
                        if (_e2766 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e2768 = f32(_e2766);
                            let _e2773 = (_e2768 * 2.3999631f);
                            let _e2777 = global.member_33[1u];
                            let _e2782 = ((((vec2<f32>(_e2747.x, -(_e2747.y)) / vec2(_e2747.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e2773) * _e2777), sin(_e2773)) * (sqrt(((_e2768 + 0.5f) * 0.083333336f)) * (_e2759 * _e2362))));
                            let _e2784 = min(_e2782, (vec2<f32>(1f, 1f) - _e2782));
                            let _e2788 = smoothstep(0f, 0.04f, min(_e2784.x, _e2784.y));
                            let _e2790 = textureSampleLevel(global_22, global_4, clamp(_e2782, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e2791 = _e2790.xyz;
                            phi_10149_ = (_e2762 + (_e2790.w * _e2788));
                            phi_10148_ = (_e2764 + ((_e2791 / (vec3<f32>(1f, 1f, 1f) - min(_e2791, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e2788));
                            phi_10147_ = (_e2766 + 1i);
                        }
                    }
                    let _e2802 = local_38;
                    let _e2805 = local_39;
                    phi_10150_ = mix(_e2695, ((_e2802 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e2695 * (1f - (_e2805 * 0.083333336f)))), vec3(_e2731));
                    break;
                }
            }
            let _e2813 = phi_10150_;
            phi_10174_ = _e2813;
        }
        let _e2815 = phi_10174_;
        let _e2820 = ((_e2367 * _e2693.x) + vec3(_e2693.y));
        let _e2827 = (_e2454 + (((((vec3<f32>(1f, 1f, 1f) - _e2820) * _e2365) * _e2691) + (_e2820 * _e2815)) * _e1673));
        let _e2830 = global.member_13[3u];
        phi_10354_ = _e2827;
        if (_e2830 > 0.5f) {
            let _e2833 = global.member_11;
            let _e2838 = global.member_11[3u];
            let _e2840 = global_19;
            let _e2843 = global.member_12;
            let _e2848 = global.member_13;
            let _e2851 = clamp(floor((_e2840.xy * _e2843.xy)), vec2<f32>(0f, 0f), (_e2848.xy - vec2<f32>(1f, 1f)));
            let _e2856 = global.member_12[2u];
            let _e2860 = global.member_12[3u];
            let _e2865 = global.member_13[2u];
            let _e2870 = global.member_13[1u];
            let _e2876 = global.member_13[0u];
            let _e2880 = u32(((((clamp(floor(((log2(max((dot(_e2833.xyz, _e1191) + _e2838), 0.000001f)) * _e2856) + _e2860)), 0f, (_e2865 - 1f)) * _e2870) + _e2851.y) * _e2876) + _e2851.x));
            let _e2887 = global_20.member[(_e2880 >> bitcast<u32>(2i))][(_e2880 & 3u)];
            let _e2888 = (_e2887 & 65535u);
            phi_10307_ = _e2827;
            phi_10210_ = _e2888;
            loop {
                let _e2892 = phi_10307_;
                let _e2894 = phi_10210_;
                local_52 = _e2892;
                if (_e2894 < (_e2888 + (_e2887 >> bitcast<u32>(16i)))) {
                    let _e2897 = (_e2894 / 3u);
                    let _e2904 = global_21.member[(_e2897 >> bitcast<u32>(2i))][(_e2897 & 3u)];
                    let _e2910 = ((_e2904 >> bitcast<u32>(((_e2894 - (_e2897 * 3u)) * 10u))) & 1023u);
                    let _e2913 = global_15.member[_e2910];
                    let _e2915 = (_e2913.xyz - _e1191);
                    let _e2916 = dot(_e2915, _e2915);
                    let _e2918 = (_e2916 * _e2913.w);
                    let _e2921 = clamp((1f - (_e2918 * _e2918)), 0f, 1f);
                    let _e2924 = (_e2915 * inverseSqrt(max(_e2916, 0.00000001f)));
                    let _e2927 = global_17.member[_e2910];
                    let _e2930 = global_18.member[_e2910];
                    let _e2938 = clamp(((dot(-(_e2924), _e2930.xyz) * _e2927.w) + _e2930.w), 0f, 1f);
                    let _e2945 = (_e2927.xyz * ((((_e2921 * _e2921) * _e2938) * _e2938) / max(_e2916, 0.0001f)));
                    phi_10305_ = _e2945;
                    if _e1201 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2949 = global.member_21[2u];
                                let _e2950 = u32(_e2949);
                                if (_e2910 < _e2950) {
                                    let _e2954 = global.member_26[_e2910];
                                    let _e2957 = global.member_15[_e2910];
                                    let _e2966 = (_e2954.z * max((_e2957 * vec4<f32>(_e1191.x, _e1191.y, _e1191.z, 1f)).w, 0f));
                                    let _e2969 = global.member_25[0u];
                                    let _e2975 = global.member_25[1u];
                                    let _e2978 = ((_e1191 + (_e1198 * (_e2966 * _e2969))) + (_e2924 * (_e2966 * _e2975)));
                                    let _e2983 = (_e2957 * vec4<f32>(_e2978.x, _e2978.y, _e2978.z, 1f));
                                    if (_e2983.w <= 0f) {
                                        phi_10237_ = 1f;
                                        break;
                                    }
                                    let _e2988 = (_e2983.xyz / vec3(_e2983.w));
                                    let _e2990 = (_e2988.x < 0f);
                                    phi_8245_ = _e2990;
                                    if !(_e2990) {
                                        phi_8245_ = (_e2988.x > 1f);
                                    }
                                    let _e2994 = phi_8245_;
                                    phi_8252_ = _e2994;
                                    if !(_e2994) {
                                        phi_8252_ = (_e2988.y < 0f);
                                    }
                                    let _e2999 = phi_8252_;
                                    phi_8259_ = _e2999;
                                    if !(_e2999) {
                                        phi_8259_ = (_e2988.y > 1f);
                                    }
                                    let _e3004 = phi_8259_;
                                    phi_8266_ = _e3004;
                                    if !(_e3004) {
                                        phi_8266_ = (_e2988.z > 1f);
                                    }
                                    let _e3009 = phi_8266_;
                                    if _e3009 {
                                        phi_10237_ = 1f;
                                        break;
                                    }
                                    let _e3012 = _e2954.xy;
                                    let _e3014 = global.member_23;
                                    let _e3015 = _e3014.zw;
                                    let _e3017 = global.member_22;
                                    let _e3018 = _e3017.xy;
                                    let _e3019 = (_e3018 * 0.5f);
                                    let _e3021 = (_e3012 + (_e2988.xy * _e3015));
                                    let _e3022 = (_e3012 + _e3019);
                                    let _e3024 = ((_e3012 + _e3015) - _e3019);
                                    let _e3029 = vec4<f32>(_e3022.x, _e3022.y, _e3024.x, _e3024.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3033 = global.member_22[2u];
                                            let _e3034 = i32(_e3033);
                                            if (_e3034 <= 0i) {
                                                let _e3038 = clamp(_e3021, _e3029.xy, _e3029.zw);
                                                let _e3043 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3038.x, _e3038.y, _e2988.z).xy, _e2988.z);
                                                phi_10236_ = _e3043;
                                                break;
                                            }
                                            let _e3045 = ((_e3021 / _e3018) + vec2<f32>(0.5f, 0.5f));
                                            let _e3046 = floor(_e3045);
                                            let _e3047 = (_e3045 - _e3046);
                                            let _e3049 = (_e3034 == 1i);
                                            if _e3049 {
                                                let _e3050 = (_e3047 * 2f);
                                                local_2[0i] = (vec2<f32>(3f, 3f) - _e3050);
                                                local_2[1i] = (vec2<f32>(1f, 1f) + _e3050);
                                                let _e3056 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(2f, 2f) - _e3047) / _e3056) - vec2<f32>(1f, 1f));
                                                let _e3060 = local_2[1i];
                                                local_3[1i] = ((_e3047 / _e3060) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e3064 = (_e3047 * 3f);
                                                local_2[0i] = (vec2<f32>(4f, 4f) - _e3064);
                                                local_2[1i] = vec2<f32>(7f, 7f);
                                                local_2[2i] = (vec2<f32>(1f, 1f) + _e3064);
                                                let _e3072 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3047 * 2f)) / _e3072) - vec2<f32>(2f, 2f));
                                                let _e3077 = local_2[1i];
                                                local_3[1i] = ((vec2<f32>(3f, 3f) + _e3047) / _e3077);
                                                let _e3080 = local_2[2i];
                                                local_3[2i] = ((_e3047 / _e3080) + vec2<f32>(2f, 2f));
                                            }
                                            let _e3085 = select(3i, 2i, _e3049);
                                            phi_10229_ = 0f;
                                            phi_10226_ = 0i;
                                            loop {
                                                let _e3087 = phi_10229_;
                                                let _e3089 = phi_10226_;
                                                local_40 = _e3087;
                                                if (_e3089 < _e3085) {
                                                    phi_10235_ = _e3087;
                                                    phi_10232_ = 0i;
                                                    loop {
                                                        let _e3092 = phi_10235_;
                                                        let _e3094 = phi_10232_;
                                                        local_50 = _e3092;
                                                        if (_e3094 < _e3085) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3098 = local_3[_e3094][0u];
                                                            let _e3101 = local_3[_e3089][1u];
                                                            let _e3107 = clamp((_e3018 * ((_e3046 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3098, _e3101))), _e3029.xy, _e3029.zw);
                                                            let _e3110 = local_2[_e3094][0u];
                                                            let _e3113 = local_2[_e3089][1u];
                                                            let _e3119 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3107.x, _e3107.y, _e2988.z).xy, _e2988.z);
                                                            phi_10235_ = (_e3092 + ((_e3110 * _e3113) * _e3119));
                                                            phi_10232_ = (_e3094 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3655 = local_50;
                                                    phi_10229_ = _e3655;
                                                    phi_10226_ = (_e3089 + 1i);
                                                }
                                            }
                                            let _e3125 = local_40;
                                            phi_10236_ = (_e3125 * select(0.0069444445f, 0.0625f, _e3049));
                                            break;
                                        }
                                    }
                                    let _e3128 = phi_10236_;
                                    phi_10237_ = _e3128;
                                    break;
                                }
                                let _e3129 = (_e2910 - _e2950);
                                let _e3132 = global.member_21[3u];
                                if (_e3129 >= u32(_e3132)) {
                                    phi_10237_ = 1f;
                                    break;
                                }
                                let _e3137 = global.member_27[_e3129];
                                let _e3140 = global.member_28[_e3129];
                                let _e3142 = _e3137.xyz;
                                let _e3145 = (_e3137.w * length((_e1191 - _e3142)));
                                let _e3148 = global.member_25[0u];
                                let _e3154 = global.member_25[1u];
                                let _e3158 = (((_e1191 + (_e1198 * (_e3145 * _e3148))) + (_e2924 * (_e3145 * _e3154))) - _e3142);
                                let _e3159 = abs(_e3158);
                                let _e3162 = (_e3159.x >= _e3159.y);
                                phi_8336_ = _e3162;
                                if _e3162 {
                                    phi_8336_ = (_e3159.x >= _e3159.z);
                                }
                                let _e3166 = phi_8336_;
                                if _e3166 {
                                    phi_10213_ = select(1i, 0i, (_e3158.x > 0f));
                                    phi_10211_ = _e3159.x;
                                } else {
                                    let _e3171 = (_e3159.y >= _e3159.z);
                                    if _e3171 {
                                        phi_10214_ = select(3i, 2i, (_e3158.y > 0f));
                                    } else {
                                        phi_10214_ = select(5i, 4i, (_e3158.z > 0f));
                                    }
                                    let _e3179 = phi_10214_;
                                    phi_10213_ = _e3179;
                                    phi_10211_ = select(_e3159.z, _e3159.y, _e3171);
                                }
                                let _e3182 = phi_10213_;
                                let _e3184 = phi_10211_;
                                if (_e3184 <= 0f) {
                                    phi_10237_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3187 = local_4[_e3182];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3190 = local_5[_e3182];
                                let _e3195 = global.member_24[2u];
                                let _e3198 = (vec2<f32>(dot(_e3158, _e3187), dot(_e3158, _e3190)) / vec2((_e3184 * _e3195)));
                                let _e3202 = (_e3140.z + (_e3140.w / _e3184));
                                if (_e3202 > 1f) {
                                    phi_10237_ = 1f;
                                    break;
                                }
                                let _e3217 = global.member_24;
                                let _e3218 = _e3217.xy;
                                let _e3220 = (_e3140.xy + (vec2<f32>(f32((_e3182 - (i32(floor((f32(_e3182) / f32(3i)))) * 3i))), f32((_e3182 / 3i))) * _e3218));
                                let _e3229 = global.member_22;
                                let _e3230 = _e3229.xy;
                                let _e3231 = (_e3230 * 0.5f);
                                let _e3233 = (_e3220 + (vec2<f32>((0.5f + (0.5f * _e3198.x)), (0.5f - (0.5f * _e3198.y))) * _e3218));
                                let _e3234 = (_e3220 + _e3231);
                                let _e3236 = ((_e3220 + _e3218) - _e3231);
                                let _e3241 = vec4<f32>(_e3234.x, _e3234.y, _e3236.x, _e3236.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3245 = global.member_22[2u];
                                        let _e3246 = i32(_e3245);
                                        if (_e3246 <= 0i) {
                                            let _e3250 = clamp(_e3233, _e3241.xy, _e3241.zw);
                                            let _e3255 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3250.x, _e3250.y, _e3202).xy, _e3202);
                                            phi_10225_ = _e3255;
                                            break;
                                        }
                                        let _e3257 = ((_e3233 / _e3230) + vec2<f32>(0.5f, 0.5f));
                                        let _e3258 = floor(_e3257);
                                        let _e3259 = (_e3257 - _e3258);
                                        let _e3261 = (_e3246 == 1i);
                                        if _e3261 {
                                            let _e3262 = (_e3259 * 2f);
                                            local[0i] = (vec2<f32>(3f, 3f) - _e3262);
                                            local[1i] = (vec2<f32>(1f, 1f) + _e3262);
                                            let _e3268 = local[0i];
                                            local_1[0i] = (((vec2<f32>(2f, 2f) - _e3259) / _e3268) - vec2<f32>(1f, 1f));
                                            let _e3272 = local[1i];
                                            local_1[1i] = ((_e3259 / _e3272) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e3276 = (_e3259 * 3f);
                                            local[0i] = (vec2<f32>(4f, 4f) - _e3276);
                                            local[1i] = vec2<f32>(7f, 7f);
                                            local[2i] = (vec2<f32>(1f, 1f) + _e3276);
                                            let _e3284 = local[0i];
                                            local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3259 * 2f)) / _e3284) - vec2<f32>(2f, 2f));
                                            let _e3289 = local[1i];
                                            local_1[1i] = ((vec2<f32>(3f, 3f) + _e3259) / _e3289);
                                            let _e3292 = local[2i];
                                            local_1[2i] = ((_e3259 / _e3292) + vec2<f32>(2f, 2f));
                                        }
                                        let _e3297 = select(3i, 2i, _e3261);
                                        phi_10218_ = 0f;
                                        phi_10215_ = 0i;
                                        loop {
                                            let _e3299 = phi_10218_;
                                            let _e3301 = phi_10215_;
                                            local_41 = _e3299;
                                            if (_e3301 < _e3297) {
                                                phi_10224_ = _e3299;
                                                phi_10221_ = 0i;
                                                loop {
                                                    let _e3304 = phi_10224_;
                                                    let _e3306 = phi_10221_;
                                                    local_51 = _e3304;
                                                    if (_e3306 < _e3297) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3310 = local_1[_e3306][0u];
                                                        let _e3313 = local_1[_e3301][1u];
                                                        let _e3319 = clamp((_e3230 * ((_e3258 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3310, _e3313))), _e3241.xy, _e3241.zw);
                                                        let _e3322 = local[_e3306][0u];
                                                        let _e3325 = local[_e3301][1u];
                                                        let _e3331 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3319.x, _e3319.y, _e3202).xy, _e3202);
                                                        phi_10224_ = (_e3304 + ((_e3322 * _e3325) * _e3331));
                                                        phi_10221_ = (_e3306 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3667 = local_51;
                                                phi_10218_ = _e3667;
                                                phi_10215_ = (_e3301 + 1i);
                                            }
                                        }
                                        let _e3337 = local_41;
                                        phi_10225_ = (_e3337 * select(0.0069444445f, 0.0625f, _e3261));
                                        break;
                                    }
                                }
                                let _e3340 = phi_10225_;
                                phi_10237_ = _e3340;
                                break;
                            }
                        }
                        let _e3342 = phi_10237_;
                        phi_10305_ = (_e2945 * _e3342);
                    }
                    let _e3345 = phi_10305_;
                    let _e3347 = normalize((_e2924 + _e1193));
                    let _e3349 = clamp(dot(_e1183, _e2924), 0f, 1f);
                    let _e3351 = clamp(dot(_e1183, _e3347), 0f, 1f);
                    let _e3357 = (_e2367 + (_e2404 * pow((1f - clamp(dot(_e1193, _e3347), 0f, 1f)), 5f)));
                    let _e3360 = (((_e3351 * _e3351) * _e2409) + 1f);
                    local_49 = (_e2892 + (((((vec3<f32>(1f, 1f, 1f) - _e3357) * _e2365) + ((_e3357 * ((_e2407 / ((3.1415927f * _e3360) * _e3360)) * (0.5f / max(((_e3349 * _e2419) + (_e2399 * sqrt((((_e3349 * _e3349) * _e2416) + _e2407)))), 0.00001f)))) * 3.1415927f)) * _e3349) * _e3345));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3647 = local_49;
                    phi_10307_ = _e3647;
                    phi_10210_ = (_e2894 + bitcast<u32>(1i));
                }
            }
            let _e3677 = local_52;
            phi_10354_ = _e3677;
        }
        let _e3385 = phi_10354_;
        phi_10351_ = _e3385;
    }
    let _e3387 = phi_10351_;
    let _e3390 = global_7.member_1[1u];
    let _e3394 = global_7.member_5;
    let _e3396 = textureSample(global_31, global_4, _e256);
    let _e3399 = global_28;
    let _e3404 = global_30[2u];
    let _e3408 = -(length(_e1192));
    let _e3411 = global.member_7[3u];
    let _e3417 = global.member_9[3u];
    phi_10396_ = (1f - exp((_e3408 * _e3411)));
    if (_e3417 != 0f) {
        let _e3421 = (_e3417 * (_e1191 - _e1190).y);
        if (abs(_e3421) < 0.0001f) {
            phi_10393_ = (1f - (0.5f * _e3421));
        } else {
            phi_10393_ = ((1f - exp(min(-(_e3421), 60f))) / _e3421);
        }
        let _e3432 = phi_10393_;
        let _e3436 = global.member_6[1u];
        let _e3439 = global.member_6[3u];
        phi_10396_ = (1f - exp(((_e3408 * (_e3411 * exp(min((-(_e3417) * (_e3436 - _e3439)), 30f)))) * _e3432)));
    }
    let _e3450 = phi_10396_;
    let _e3452 = global.member_7;
    let _e3455 = mix((mix(_e3387, _e1616, vec3(_e3390)) + (((_e3394.xyz * _e3396.xyz) * (vec3<f32>(1f, 1f, 1f) + _e3399.yzw)) * _e3404)), _e3452.xyz, vec3(_e3450));
    let _e3458 = global.member_33[3u];
    phi_10397_ = _e3455;
    if (_e3458 > 0.5f) {
        phi_10397_ = (_e3455 / (vec3<f32>(1f, 1f, 1f) + _e3455));
    }
    let _e3463 = phi_10397_;
    global_32 = vec4<f32>(_e3463.x, _e3463.y, _e3463.z, (_e433 * _e438));
    let _e3468 = global_34;
    let _e3469 = global_35;
    switch bitcast<i32>(0u) {
        default: {
            if (_e3469.w <= 0f) {
                phi_10495_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_10495_ = (((_e3469.xy / vec2(_e3469.w)) - (_e3468.xy / vec2(_e3468.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e3483 = phi_10495_;
    global_33 = _e3483;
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

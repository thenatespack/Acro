// Generated from mesh_terrain.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: ae0a9e5b49cc268b
// glsl-fnv1a64: 1ae9cada3c0054df

diagnostic(off, derivative_uniformity);

struct type_17 {
    member: array<vec4<f32>>,
}

struct type_27 {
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

struct type_42 {
    member: array<u32>,
}

struct type_48 {
    member: array<vec4<f32>, 1024>,
}

struct type_53 {
    member: array<vec4<u32>, 1024>,
}

struct type_57 {
    member: vec4<f32>,
}

struct type_60 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @location(1) member_1: vec2<f32>,
}

@group(2) @binding(24) 
var<storage> global: type_17;
@group(2) @binding(10) 
var global_1: texture_2d<f32>;
@group(2) @binding(17) 
var global_2: sampler;
@group(2) @binding(13) 
var global_3: texture_2d<f32>;
@group(2) @binding(9) 
var global_4: texture_2d<f32>;
@group(2) @binding(11) 
var global_5: texture_2d<f32>;
@group(0) @binding(0) 
var<uniform> global_6: type_27;
@group(1) @binding(1) 
var global_7: sampler_comparison;
@group(1) @binding(0) 
var global_8: texture_depth_2d;
var<private> global_9: vec4<f32>;
@group(2) @binding(26) 
var<storage> global_10: type_42;
@group(2) @binding(14) 
var global_11: texture_2d<f32>;
@group(2) @binding(15) 
var global_12: texture_2d<f32>;
@group(2) @binding(23) 
var global_13: sampler;
@group(2) @binding(3) 
var<uniform> global_14: type_48;
var<private> global_15: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_16: type_48;
@group(2) @binding(5) 
var<uniform> global_17: type_48;
@group(2) @binding(6) 
var<uniform> global_18: type_53;
@group(2) @binding(7) 
var<uniform> global_19: type_53;
@group(2) @binding(12) 
var global_20: texture_2d<f32>;
var<private> global_21: vec2<f32>;
var<private> global_22: vec3<f32>;
var<private> global_23: vec4<f32>;
@group(3) @binding(0) 
var<uniform> global_24: type_57;
var<private> global_25: vec4<f32>;
@group(2) @binding(2) 
var<uniform> global_26: type_60;
var<private> global_27: bool;
var<private> global_28: vec4<f32>;
var<private> global_29: vec4<f32>;
var<private> global_30: vec2<f32>;
var<private> global_31: vec4<f32>;
var<private> global_32: vec4<f32>;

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
    var local_22: vec4<f32>;
    var local_23: vec4<f32>;
    var phi_8738_: vec4<f32>;
    var phi_8750_: f32;
    var phi_8747_: vec3<f32>;
    var phi_8743_: vec3<f32>;
    var phi_8739_: i32;
    var phi_8740_: f32;
    var phi_8744_: vec3<f32>;
    var phi_9546_: f32;
    var phi_9545_: vec3<f32>;
    var phi_9543_: vec3<f32>;
    var local_24: f32;
    var local_25: f32;
    var phi_8754_: f32;
    var local_26: vec3<f32>;
    var local_27: vec3<f32>;
    var phi_8760_: vec3<f32>;
    var phi_2665_: bool;
    var phi_8766_: vec3<f32>;
    var phi_8763_: f32;
    var phi_2722_: bool;
    var phi_8944_: vec3<f32>;
    var phi_8767_: i32;
    var phi_3814_: bool;
    var local_28: i32;
    var local_29: i32;
    var phi_8769_: f32;
    var local_30: i32;
    var local_31: i32;
    var phi_4004_: bool;
    var phi_4011_: bool;
    var phi_4018_: bool;
    var local_32: i32;
    var local_33: i32;
    var local_34: i32;
    var local_35: f32;
    var phi_8786_: vec2<f32>;
    var phi_8784_: f32;
    var phi_8783_: f32;
    var phi_8782_: i32;
    var local_36: f32;
    var local_37: f32;
    var phi_8774_: f32;
    var phi_8771_: i32;
    var phi_8780_: f32;
    var phi_8777_: i32;
    var local_38: f32;
    var phi_8781_: f32;
    var phi_8785_: f32;
    var phi_8787_: f32;
    var local_39: i32;
    var local_40: i32;
    var local_41: i32;
    var local_42: bool;
    var phi_8798_: f32;
    var phi_4490_: bool;
    var phi_4497_: bool;
    var phi_4504_: bool;
    var local_43: f32;
    var phi_8816_: vec2<f32>;
    var phi_8814_: f32;
    var phi_8813_: f32;
    var phi_8812_: i32;
    var local_44: f32;
    var local_45: f32;
    var phi_8804_: f32;
    var phi_8801_: i32;
    var phi_8810_: f32;
    var phi_8807_: i32;
    var local_46: f32;
    var phi_8811_: f32;
    var phi_8815_: f32;
    var phi_8817_: f32;
    var phi_8843_: f32;
    var phi_8840_: vec3<f32>;
    var phi_8842_: f32;
    var phi_8839_: vec3<f32>;
    var phi_8845_: vec3<f32>;
    var phi_8844_: f32;
    var local_47: f32;
    var phi_8875_: f32;
    var phi_8874_: f32;
    var phi_8873_: i32;
    var phi_8885_: f32;
    var phi_8881_: f32;
    var phi_8876_: i32;
    var phi_4987_: bool;
    var phi_4995_: bool;
    var local_48: f32;
    var phi_5032_: bool;
    var phi_9554_: f32;
    var phi_9553_: f32;
    var local_49: f32;
    var local_50: f32;
    var local_51: f32;
    var phi_8890_: f32;
    var phi_8991_: f32;
    var phi_8990_: f32;
    var phi_8941_: vec3<f32>;
    var phi_9067_: f32;
    var phi_9246_: vec3<f32>;
    var phi_9245_: i32;
    var local_52: vec3<f32>;
    var phi_9247_: vec3<f32>;
    var phi_9257_: vec3<f32>;
    var phi_9254_: u32;
    var phi_5466_: bool;
    var phi_5473_: bool;
    var phi_5480_: bool;
    var phi_5487_: bool;
    var phi_9433_: vec2<f32>;
    var phi_9431_: f32;
    var phi_9430_: f32;
    var phi_9429_: i32;
    var local_53: f32;
    var local_54: f32;
    var phi_9421_: f32;
    var phi_9418_: i32;
    var phi_9427_: f32;
    var phi_9424_: i32;
    var local_55: f32;
    var phi_9428_: f32;
    var phi_9432_: f32;
    var phi_5559_: bool;
    var phi_9401_: i32;
    var phi_9400_: i32;
    var phi_9398_: f32;
    var phi_9417_: vec2<f32>;
    var phi_9415_: f32;
    var phi_9414_: f32;
    var phi_9413_: i32;
    var local_56: f32;
    var local_57: f32;
    var phi_9405_: f32;
    var phi_9402_: i32;
    var phi_9411_: f32;
    var phi_9408_: i32;
    var local_58: f32;
    var phi_9412_: f32;
    var phi_9416_: f32;
    var phi_9434_: f32;
    var phi_9500_: vec3<f32>;
    var phi_9256_: vec3<f32>;
    var phi_8982_: vec3<f32>;
    var phi_8981_: vec3<f32>;
    var phi_8986_: f32;
    var phi_8985_: f32;
    var phi_9081_: vec3<f32>;
    var phi_8999_: vec3<f32>;
    var phi_8998_: i32;
    var local_59: vec3<f32>;
    var phi_9001_: i32;
    var phi_9002_: i32;
    var phi_9008_: i32;
    var phi_9009_: i32;
    var phi_9044_: vec3<f32>;
    var phi_9032_: vec2<f32>;
    var phi_9016_: vec3<f32>;
    var phi_3165_: bool;
    var phi_9028_: f32;
    var phi_9027_: vec3<f32>;
    var phi_9026_: i32;
    var local_60: vec3<f32>;
    var local_61: f32;
    var phi_9029_: vec3<f32>;
    var phi_9053_: vec3<f32>;
    var phi_9203_: vec3<f32>;
    var phi_9084_: u32;
    var phi_7454_: bool;
    var phi_7461_: bool;
    var phi_7468_: bool;
    var phi_7475_: bool;
    var phi_9120_: vec2<f32>;
    var phi_9118_: f32;
    var phi_9117_: f32;
    var phi_9116_: i32;
    var local_62: f32;
    var local_63: f32;
    var phi_9108_: f32;
    var phi_9105_: i32;
    var phi_9114_: f32;
    var phi_9111_: i32;
    var local_64: f32;
    var phi_9115_: f32;
    var phi_9119_: f32;
    var phi_7547_: bool;
    var phi_9088_: i32;
    var phi_9087_: i32;
    var phi_9085_: f32;
    var phi_9104_: vec2<f32>;
    var phi_9102_: f32;
    var phi_9101_: f32;
    var phi_9100_: i32;
    var local_65: f32;
    var local_66: f32;
    var phi_9092_: f32;
    var phi_9089_: i32;
    var phi_9098_: f32;
    var phi_9095_: i32;
    var local_67: f32;
    var phi_9099_: f32;
    var phi_9103_: f32;
    var phi_9121_: f32;
    var phi_9201_: vec3<f32>;
    var phi_9258_: vec3<f32>;
    var phi_9255_: vec3<f32>;
    var phi_9301_: f32;
    var phi_9304_: f32;
    var phi_9305_: vec3<f32>;
    var phi_9397_: vec2<f32>;
    var local_68: f32;
    var local_69: f32;
    var local_70: f32;
    var local_71: f32;
    var local_72: vec3<f32>;
    var local_73: f32;
    var local_74: f32;
    var local_75: vec3<f32>;
    var local_76: vec3<f32>;
    var local_77: f32;
    var local_78: f32;
    var local_79: vec3<f32>;

    let _e217 = global_21;
    let _e220 = global.member[0i];
    let _e223 = global.member[1i];
    let _e226 = global.member[2i];
    let _e229 = i32((_e220.x + 0.5f));
    let _e237 = ((_e217 * _e220.z) + vec2(_e220.w));
    let _e238 = textureSampleLevel(global_1, global_2, _e237, 0f);
    local_22 = _e238;
    if (_e229 > 4i) {
        let _e240 = textureSampleLevel(global_3, global_2, _e237, 0f);
        phi_8738_ = _e240;
    } else {
        phi_8738_ = vec4<f32>(0f, 0f, 0f, 0f);
    }
    let _e242 = phi_8738_;
    local_23 = _e242;
    let _e245 = ((_e217 - vec2<f32>(0.5f, 0.5f)) * _e223.xy);
    let _e246 = dpdx(_e245);
    let _e247 = dpdy(_e245);
    phi_8750_ = 0f;
    phi_8747_ = vec3<f32>(0f, 0f, 0f);
    phi_8743_ = vec3<f32>(0f, 0f, 0f);
    phi_8739_ = 0i;
    loop {
        let _e249 = phi_8750_;
        let _e251 = phi_8747_;
        let _e253 = phi_8743_;
        let _e255 = phi_8739_;
        local_24 = _e249;
        local_25 = _e249;
        local_26 = _e253;
        local_27 = _e251;
        if (_e255 < 8i) {
            if (_e255 >= _e229) {
                break;
            }
            if (_e255 < 4i) {
                let _e260 = local_22[_e255];
                phi_8740_ = _e260;
            } else {
                let _e263 = local_23[(_e255 - 4i)];
                phi_8740_ = _e263;
            }
            let _e265 = phi_8740_;
            if (_e265 < 0.001953125f) {
                phi_9546_ = _e249;
                phi_9545_ = _e251;
                phi_9543_ = _e253;
                continue;
            }
            let _e279 = global.member[(3i + (_e255 / 4i))][(_e255 - (i32(floor((f32(_e255) / f32(4i)))) * 4i))];
            let _e281 = (_e246 * _e279);
            let _e282 = (_e247 * _e279);
            let _e295 = clamp((0.5f * log2(max(((max(dot(_e281, _e281), dot(_e282, _e282)) * _e226.w) * _e226.w), 0.00000001f))), 0f, max((log2(_e226.w) - 2f), 0f));
            let _e297 = f32(_e255);
            let _e308 = ((0.5f * exp2(ceil(_e295))) / _e226.w);
            let _e316 = ((vec2<f32>((_e297 - (floor((_e297 / _e226.y)) * _e226.y)), floor((_e297 / _e226.y))) + clamp(fract((_e245 * _e279)), vec2(_e308), vec2((1f - _e308)))) / _e226.yz);
            let _e317 = textureSampleLevel(global_4, global_2, _e316, _e295);
            phi_8744_ = vec3<f32>(0f, 0f, 1f);
            if (((i32((_e220.y + 0.5f)) >> bitcast<u32>(_e255)) & 1i) != 0i) {
                let _e325 = textureSampleLevel(global_5, global_2, _e316, _e295);
                let _e328 = ((_e325.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                let _e331 = (_e328.xy * _e223.z);
                let _e336 = vec3<f32>(_e331.x, _e328.y, _e328.z);
                phi_8744_ = vec3<f32>(_e336.x, _e331.y, _e336.z);
            }
            let _e343 = phi_8744_;
            phi_9546_ = (_e249 + _e265);
            phi_9545_ = (_e251 + (_e343 * _e265));
            phi_9543_ = (_e253 + (_e317.xyz * _e265));
            continue;
        } else {
            break;
        }
        continuing {
            let _e348 = phi_9546_;
            let _e350 = phi_9545_;
            let _e352 = phi_9543_;
            phi_8750_ = _e348;
            phi_8747_ = _e350;
            phi_8743_ = _e352;
            phi_8739_ = (_e255 + 1i);
        }
    }
    let _e355 = local_24;
    let _e356 = (_e355 > 0f);
    if _e356 {
        let _e358 = local_25;
        phi_8754_ = (1f / _e358);
    } else {
        phi_8754_ = 0f;
    }
    let _e361 = phi_8754_;
    let _e363 = local_26;
    if _e356 {
        let _e366 = local_27;
        phi_8760_ = (_e366 * _e361);
    } else {
        phi_8760_ = vec3<f32>(0f, 0f, 1f);
    }
    let _e369 = phi_8760_;
    let _e372 = global_23;
    let _e375 = (_e372.xyz * max((_e363 * _e361), vec3<f32>(0f, 0f, 0f)));
    let _e377 = global_23[3u];
    let _e380 = global_24.member[1u];
    if (_e380 > 0.5f) {
        let _e384 = global_24.member[2u];
        if (1f < _e384) {
            discard;
        }
    }
    let _e386 = global_22;
    let _e387 = normalize(_e386);
    let _e388 = global_25;
    let _e389 = _e388.xyz;
    let _e392 = (_e389 - (_e387 * dot(_e387, _e389)));
    let _e394 = (dot(_e392, _e392) > 0.000000000001f);
    phi_2665_ = _e394;
    if _e394 {
        phi_2665_ = (dot(_e369, _e369) > 0.000000000001f);
    }
    let _e398 = phi_2665_;
    phi_8766_ = _e387;
    if _e398 {
        let _e399 = normalize(_e392);
        let _e402 = global_25[3u];
        let _e406 = normalize(_e369);
        phi_8766_ = normalize((((_e399 * _e406.x) + ((cross(_e387, _e399) * select(1f, -1f, (_e402 < 0f))) * _e406.y)) + (_e387 * _e406.z)));
    }
    let _e417 = phi_8766_;
    let _e420 = global_26.member_5[3u];
    let _e421 = (_e420 > 0.5f);
    if _e421 {
        let _e424 = global_26.member_1[2u];
        phi_8763_ = clamp(_e424, 0f, 1f);
    } else {
        phi_8763_ = 0f;
    }
    let _e427 = phi_8763_;
    phi_2722_ = _e421;
    if _e421 {
        let _e428 = global_27;
        phi_2722_ = !(_e428);
    }
    let _e431 = phi_2722_;
    phi_8944_ = _e417;
    if (_e431 && (_e427 <= 0f)) {
        phi_8944_ = -(_e417);
    }
    let _e436 = phi_8944_;
    let _e438 = global_6.member_4;
    let _e440 = normalize(_e438.xyz);
    let _e442 = global_6.member_6;
    let _e443 = _e442.xyz;
    let _e444 = global_15;
    let _e445 = (_e443 - _e444);
    let _e446 = normalize(_e445);
    let _e448 = normalize((_e440 + _e446));
    let _e449 = global_27;
    let _e451 = (_e387 * select(-1f, 1f, _e449));
    let _e453 = global_28[0u];
    let _e454 = (_e453 > 0.5f);
    let _e457 = global_6.member_5[3u];
    phi_8990_ = 1f;
    phi_8941_ = _e375;
    if ((_e457 > 0.5f) && _e454) {
        switch bitcast<i32>(0u) {
            default: {
                let _e463 = global_6.member_21[0u];
                let _e464 = i32(_e463);
                let _e466 = global_6.member_20;
                let _e471 = global_6.member_20[3u];
                let _e472 = (dot(_e466.xyz, _e444) + _e471);
                phi_8767_ = 0i;
                local_47 = _e472;
                local_48 = _e472;
                loop {
                    let _e474 = phi_8767_;
                    local_28 = _e474;
                    local_29 = _e474;
                    local_30 = _e474;
                    local_31 = _e474;
                    local_32 = _e474;
                    local_33 = _e474;
                    local_34 = _e474;
                    local_39 = _e474;
                    local_40 = _e474;
                    local_41 = _e474;
                    let _e476 = (_e474 < (_e464 - 1i));
                    phi_3814_ = _e476;
                    if _e476 {
                        let _e479 = global_6.member_16[_e474];
                        phi_3814_ = (_e472 > _e479);
                    }
                    let _e482 = phi_3814_;
                    if _e482 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_8767_ = (_e474 + 1i);
                    }
                }
                let _e486 = local_28;
                let _e488 = global_6.member_16[_e486];
                if (_e472 > _e488) {
                    phi_8845_ = vec3<f32>(1f, 1f, 1f);
                    phi_8844_ = 1f;
                    break;
                }
                let _e490 = dot(_e451, _e440);
                let _e494 = sqrt(max((1f - (_e490 * _e490)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e498 = global_6.member_25[2u];
                        let _e499 = (_e498 <= 0f);
                        local_35 = _e498;
                        local_42 = _e499;
                        local_43 = _e498;
                        if _e499 {
                            let _e502 = global_6.member_22[2u];
                            phi_8769_ = _e502;
                            break;
                        }
                        let _e505 = global_6.member_14[0i];
                        let _e508 = local_29;
                        let _e510 = global_6.member_14[_e508];
                        let _e530 = global_6.member_25[3u];
                        phi_8769_ = max((_e530 * (length(vec3<f32>(_e510[0].x, _e510[1].x, _e510[2].x)) / length(vec3<f32>(_e505[0].x, _e505[1].x, _e505[2].x)))), min(_e530, 1f));
                        break;
                    }
                }
                let _e535 = phi_8769_;
                let _e538 = local_30;
                let _e540 = global_6.member_18[_e538];
                let _e545 = (_e444 + (_e451 * (_e540 * (1f + (_e535 * _e494)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e549 = local_31;
                        let _e551 = global_6.member_14[_e549];
                        let _e556 = (_e551 * vec4<f32>(_e545.x, _e545.y, _e545.z, 1f));
                        let _e558 = (_e556.x < 0f);
                        phi_4004_ = _e558;
                        if !(_e558) {
                            phi_4004_ = (_e556.x > 1f);
                        }
                        let _e562 = phi_4004_;
                        phi_4011_ = _e562;
                        if !(_e562) {
                            phi_4011_ = (_e556.y < 0f);
                        }
                        let _e567 = phi_4011_;
                        phi_4018_ = _e567;
                        if !(_e567) {
                            phi_4018_ = (_e556.y > 1f);
                        }
                        let _e572 = phi_4018_;
                        if _e572 {
                            phi_8787_ = 1f;
                            break;
                        }
                        let _e574 = local_32;
                        let _e578 = local_33;
                        let _e584 = global_6.member_23;
                        let _e585 = _e584.xy;
                        let _e586 = (vec2<f32>(f32((_e574 & 1i)), f32((_e578 >> bitcast<u32>(1i)))) * _e585);
                        let _e591 = local_34;
                        let _e593 = global_6.member_19[_e591];
                        let _e594 = (min(_e556.z, 1f) - _e593);
                        let _e597 = (_e586 + (_e556.xy * _e585));
                        let _e599 = global_6.member_22;
                        let _e600 = _e599.xy;
                        let _e601 = (_e600 * 0.5f);
                        let _e602 = (_e586 + _e601);
                        let _e604 = ((_e586 + _e585) - _e601);
                        let _e609 = vec4<f32>(_e602.x, _e602.y, _e604.x, _e604.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e612 = local_35;
                                let _e613 = i32(_e612);
                                if (_e613 > 0i) {
                                    let _e616 = global_9;
                                    let _e620 = global_6.member_10[3u];
                                    let _e628 = (fract((52.982918f * fract(dot((_e616.xy + vec2((5.588238f * _e620))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_8786_ = vec2<f32>(cos(_e628), sin(_e628));
                                    phi_8784_ = 0f;
                                    phi_8783_ = 0f;
                                    phi_8782_ = 0i;
                                    loop {
                                        let _e635 = phi_8786_;
                                        let _e637 = phi_8784_;
                                        let _e639 = phi_8783_;
                                        let _e641 = phi_8782_;
                                        local_36 = _e639;
                                        local_37 = _e637;
                                        if (_e641 < _e613) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e645 = ((f32(_e641) + 0.5f) * (1f / f32(_e613)));
                                            let _e649 = (1f - (0.5f * _e645));
                                            let _e654 = clamp((_e597 + ((_e635 * sqrt(_e645)) * (_e600 * _e535))), _e609.xy, _e609.zw);
                                            let _e659 = textureSampleCompare(global_8, global_7, vec3<f32>(_e654.x, _e654.y, _e594).xy, _e594);
                                            phi_8786_ = vec2<f32>(((_e635.x * -0.7373688f) - (_e635.y * 0.6754903f)), ((_e635.x * 0.6754903f) + (_e635.y * -0.7373688f)));
                                            phi_8784_ = (_e637 + _e649);
                                            phi_8783_ = (_e639 + (_e649 * _e659));
                                            phi_8782_ = (_e641 + 1i);
                                        }
                                    }
                                    let _e674 = local_36;
                                    let _e676 = local_37;
                                    phi_8785_ = (_e674 / _e676);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e681 = global_6.member_22[2u];
                                        let _e682 = i32(_e681);
                                        if (_e682 <= 0i) {
                                            let _e686 = clamp(_e597, _e609.xy, _e609.zw);
                                            let _e691 = textureSampleCompare(global_8, global_7, vec3<f32>(_e686.x, _e686.y, _e594).xy, _e594);
                                            phi_8781_ = _e691;
                                            break;
                                        }
                                        let _e693 = ((_e597 / _e600) + vec2<f32>(0.5f, 0.5f));
                                        let _e694 = floor(_e693);
                                        let _e695 = (_e693 - _e694);
                                        let _e697 = (_e682 == 1i);
                                        if _e697 {
                                            let _e698 = (_e695 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e698);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e698);
                                            let _e704 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e695) / _e704) - vec2<f32>(1f, 1f));
                                            let _e708 = local_18[1i];
                                            local_19[1i] = ((_e695 / _e708) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e712 = (_e695 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e712);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e712);
                                            let _e720 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e695 * 2f)) / _e720) - vec2<f32>(2f, 2f));
                                            let _e725 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e695) / _e725);
                                            let _e728 = local_18[2i];
                                            local_19[2i] = ((_e695 / _e728) + vec2<f32>(2f, 2f));
                                        }
                                        let _e733 = select(3i, 2i, _e697);
                                        phi_8774_ = 0f;
                                        phi_8771_ = 0i;
                                        loop {
                                            let _e735 = phi_8774_;
                                            let _e737 = phi_8771_;
                                            local_38 = _e735;
                                            if (_e737 < _e733) {
                                                phi_8780_ = _e735;
                                                phi_8777_ = 0i;
                                                loop {
                                                    let _e740 = phi_8780_;
                                                    let _e742 = phi_8777_;
                                                    local_68 = _e740;
                                                    if (_e742 < _e733) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e746 = local_19[_e742][0u];
                                                        let _e749 = local_19[_e737][1u];
                                                        let _e755 = clamp((_e600 * ((_e694 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e746, _e749))), _e609.xy, _e609.zw);
                                                        let _e758 = local_18[_e742][0u];
                                                        let _e761 = local_18[_e737][1u];
                                                        let _e767 = textureSampleCompare(global_8, global_7, vec3<f32>(_e755.x, _e755.y, _e594).xy, _e594);
                                                        phi_8780_ = (_e740 + ((_e758 * _e761) * _e767));
                                                        phi_8777_ = (_e742 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3298 = local_68;
                                                phi_8774_ = _e3298;
                                                phi_8771_ = (_e737 + 1i);
                                            }
                                        }
                                        let _e773 = local_38;
                                        phi_8781_ = (_e773 * select(0.0069444445f, 0.0625f, _e697));
                                        break;
                                    }
                                }
                                let _e776 = phi_8781_;
                                phi_8785_ = _e776;
                                break;
                            }
                        }
                        let _e778 = phi_8785_;
                        phi_8787_ = _e778;
                        break;
                    }
                }
                let _e780 = phi_8787_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e782 = local_39;
                let _e784 = local_20[_e782];
                let _e787 = local_40;
                let _e789 = global_6.member_17[_e787];
                phi_8842_ = _e780;
                phi_8839_ = _e784;
                if (_e472 > _e789) {
                    let _e793 = ((_e472 - _e789) / (_e488 - _e789));
                    let _e795 = local_41;
                    let _e796 = (_e795 + 1i);
                    if (_e796 < _e464) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e800 = local_42;
                                if _e800 {
                                    let _e803 = global_6.member_22[2u];
                                    phi_8798_ = _e803;
                                    break;
                                }
                                let _e806 = global_6.member_14[0i];
                                let _e809 = global_6.member_14[_e796];
                                let _e829 = global_6.member_25[3u];
                                phi_8798_ = max((_e829 * (length(vec3<f32>(_e809[0].x, _e809[1].x, _e809[2].x)) / length(vec3<f32>(_e806[0].x, _e806[1].x, _e806[2].x)))), min(_e829, 1f));
                                break;
                            }
                        }
                        let _e834 = phi_8798_;
                        let _e837 = global_6.member_18[_e796];
                        let _e842 = (_e444 + (_e451 * (_e837 * (1f + (_e834 * _e494)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e846 = global_6.member_14[_e796];
                                let _e851 = (_e846 * vec4<f32>(_e842.x, _e842.y, _e842.z, 1f));
                                let _e853 = (_e851.x < 0f);
                                phi_4490_ = _e853;
                                if !(_e853) {
                                    phi_4490_ = (_e851.x > 1f);
                                }
                                let _e857 = phi_4490_;
                                phi_4497_ = _e857;
                                if !(_e857) {
                                    phi_4497_ = (_e851.y < 0f);
                                }
                                let _e862 = phi_4497_;
                                phi_4504_ = _e862;
                                if !(_e862) {
                                    phi_4504_ = (_e851.y > 1f);
                                }
                                let _e867 = phi_4504_;
                                if _e867 {
                                    phi_8817_ = 1f;
                                    break;
                                }
                                let _e875 = global_6.member_23;
                                let _e876 = _e875.xy;
                                let _e877 = (vec2<f32>(f32((_e796 & 1i)), f32((_e796 >> bitcast<u32>(1i)))) * _e876);
                                let _e882 = global_6.member_19[_e796];
                                let _e883 = (min(_e851.z, 1f) - _e882);
                                let _e886 = (_e877 + (_e851.xy * _e876));
                                let _e888 = global_6.member_22;
                                let _e889 = _e888.xy;
                                let _e890 = (_e889 * 0.5f);
                                let _e891 = (_e877 + _e890);
                                let _e893 = ((_e877 + _e876) - _e890);
                                let _e898 = vec4<f32>(_e891.x, _e891.y, _e893.x, _e893.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e901 = local_43;
                                        let _e902 = i32(_e901);
                                        if (_e902 > 0i) {
                                            let _e905 = global_9;
                                            let _e909 = global_6.member_10[3u];
                                            let _e917 = (fract((52.982918f * fract(dot((_e905.xy + vec2((5.588238f * _e909))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_8816_ = vec2<f32>(cos(_e917), sin(_e917));
                                            phi_8814_ = 0f;
                                            phi_8813_ = 0f;
                                            phi_8812_ = 0i;
                                            loop {
                                                let _e924 = phi_8816_;
                                                let _e926 = phi_8814_;
                                                let _e928 = phi_8813_;
                                                let _e930 = phi_8812_;
                                                local_44 = _e928;
                                                local_45 = _e926;
                                                if (_e930 < _e902) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e934 = ((f32(_e930) + 0.5f) * (1f / f32(_e902)));
                                                    let _e938 = (1f - (0.5f * _e934));
                                                    let _e943 = clamp((_e886 + ((_e924 * sqrt(_e934)) * (_e889 * _e834))), _e898.xy, _e898.zw);
                                                    let _e948 = textureSampleCompare(global_8, global_7, vec3<f32>(_e943.x, _e943.y, _e883).xy, _e883);
                                                    phi_8816_ = vec2<f32>(((_e924.x * -0.7373688f) - (_e924.y * 0.6754903f)), ((_e924.x * 0.6754903f) + (_e924.y * -0.7373688f)));
                                                    phi_8814_ = (_e926 + _e938);
                                                    phi_8813_ = (_e928 + (_e938 * _e948));
                                                    phi_8812_ = (_e930 + 1i);
                                                }
                                            }
                                            let _e963 = local_44;
                                            let _e965 = local_45;
                                            phi_8815_ = (_e963 / _e965);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e970 = global_6.member_22[2u];
                                                let _e971 = i32(_e970);
                                                if (_e971 <= 0i) {
                                                    let _e975 = clamp(_e886, _e898.xy, _e898.zw);
                                                    let _e980 = textureSampleCompare(global_8, global_7, vec3<f32>(_e975.x, _e975.y, _e883).xy, _e883);
                                                    phi_8811_ = _e980;
                                                    break;
                                                }
                                                let _e982 = ((_e886 / _e889) + vec2<f32>(0.5f, 0.5f));
                                                let _e983 = floor(_e982);
                                                let _e984 = (_e982 - _e983);
                                                let _e986 = (_e971 == 1i);
                                                if _e986 {
                                                    let _e987 = (_e984 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e987);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e987);
                                                    let _e993 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e984) / _e993) - vec2<f32>(1f, 1f));
                                                    let _e997 = local_16[1i];
                                                    local_17[1i] = ((_e984 / _e997) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1001 = (_e984 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1001);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1001);
                                                    let _e1009 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e984 * 2f)) / _e1009) - vec2<f32>(2f, 2f));
                                                    let _e1014 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e984) / _e1014);
                                                    let _e1017 = local_16[2i];
                                                    local_17[2i] = ((_e984 / _e1017) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1022 = select(3i, 2i, _e986);
                                                phi_8804_ = 0f;
                                                phi_8801_ = 0i;
                                                loop {
                                                    let _e1024 = phi_8804_;
                                                    let _e1026 = phi_8801_;
                                                    local_46 = _e1024;
                                                    if (_e1026 < _e1022) {
                                                        phi_8810_ = _e1024;
                                                        phi_8807_ = 0i;
                                                        loop {
                                                            let _e1029 = phi_8810_;
                                                            let _e1031 = phi_8807_;
                                                            local_69 = _e1029;
                                                            if (_e1031 < _e1022) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1035 = local_17[_e1031][0u];
                                                                let _e1038 = local_17[_e1026][1u];
                                                                let _e1044 = clamp((_e889 * ((_e983 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1035, _e1038))), _e898.xy, _e898.zw);
                                                                let _e1047 = local_16[_e1031][0u];
                                                                let _e1050 = local_16[_e1026][1u];
                                                                let _e1056 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1044.x, _e1044.y, _e883).xy, _e883);
                                                                phi_8810_ = (_e1029 + ((_e1047 * _e1050) * _e1056));
                                                                phi_8807_ = (_e1031 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3323 = local_69;
                                                        phi_8804_ = _e3323;
                                                        phi_8801_ = (_e1026 + 1i);
                                                    }
                                                }
                                                let _e1062 = local_46;
                                                phi_8811_ = (_e1062 * select(0.0069444445f, 0.0625f, _e986));
                                                break;
                                            }
                                        }
                                        let _e1065 = phi_8811_;
                                        phi_8815_ = _e1065;
                                        break;
                                    }
                                }
                                let _e1067 = phi_8815_;
                                phi_8817_ = _e1067;
                                break;
                            }
                        }
                        let _e1069 = phi_8817_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1072 = local_21[_e796];
                        phi_8843_ = mix(_e780, _e1069, _e793);
                        phi_8840_ = mix(_e784, _e1072, vec3(_e793));
                    } else {
                        phi_8843_ = mix(_e780, 1f, _e793);
                        phi_8840_ = _e784;
                    }
                    let _e1077 = phi_8843_;
                    let _e1079 = phi_8840_;
                    phi_8842_ = _e1077;
                    phi_8839_ = _e1079;
                }
                let _e1081 = phi_8842_;
                let _e1083 = phi_8839_;
                let _e1086 = global_6.member_22[3u];
                phi_8845_ = select(vec3<f32>(1f, 1f, 1f), _e1083, vec3((_e1086 > 0.5f)));
                phi_8844_ = _e1081;
                break;
            }
        }
        let _e1091 = phi_8845_;
        let _e1093 = phi_8844_;
        phi_8991_ = _e1093;
        if (_e1093 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1097 = smoothstep(0f, 0.1f, dot(_e451, _e440));
                    let _e1100 = global_6.member_21[1u];
                    if ((_e1100 < 0.5f) || (_e1097 <= 0f)) {
                        phi_8890_ = 1f;
                        break;
                    }
                    let _e1106 = global_6.member_24[3u];
                    let _e1107 = i32(_e1106);
                    let _e1108 = global_9;
                    let _e1110 = vec2<i32>(_e1108.xy);
                    let _e1120 = i32(_e1100);
                    let _e1122 = local_47;
                    phi_8875_ = 0f;
                    phi_8874_ = 0f;
                    phi_8873_ = -1i;
                    loop {
                        let _e1126 = phi_8875_;
                        let _e1128 = phi_8874_;
                        let _e1130 = phi_8873_;
                        local_49 = _e1128;
                        local_50 = _e1128;
                        local_51 = _e1126;
                        if (_e1130 <= 1i) {
                            phi_8885_ = _e1128;
                            phi_8881_ = _e1126;
                            phi_8876_ = -1i;
                            loop {
                                let _e1133 = phi_8885_;
                                let _e1135 = phi_8881_;
                                let _e1137 = phi_8876_;
                                local_70 = _e1135;
                                local_71 = _e1133;
                                if (_e1137 <= 1i) {
                                    let _e1140 = ((_e1110 >> bitcast<vec2<u32>>(vec2(_e1107))) + vec2<i32>(_e1137, _e1130));
                                    let _e1142 = (_e1140.x < 0i);
                                    phi_4987_ = _e1142;
                                    if !(_e1142) {
                                        phi_4987_ = (_e1140.y < 0i);
                                    }
                                    let _e1147 = phi_4987_;
                                    phi_4995_ = _e1147;
                                    if !(_e1147) {
                                        phi_4995_ = (_e1140.x >= _e1120);
                                    }
                                    let _e1151 = phi_4995_;
                                    if _e1151 {
                                        phi_9554_ = _e1133;
                                        phi_9553_ = _e1135;
                                        continue;
                                    }
                                    let _e1156 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1110) / vec2(f32((1i << bitcast<u32>(_e1107))))) - vec2<f32>(_e1140)))), vec2<f32>(0f, 0f));
                                    let _e1159 = (_e1156.x * _e1156.y);
                                    let _e1165 = global_10.member[((_e1140.y * _e1120) + _e1140.x)];
                                    let _e1166 = (_e1159 <= 0f);
                                    phi_5032_ = _e1166;
                                    if !(_e1166) {
                                        let _e1171 = local_48;
                                        phi_5032_ = (abs((bitcast<f32>((_e1165 & 4294967040u)) - _e1171)) > ((0.01f * _e1122) + 0.002f));
                                    }
                                    let _e1176 = phi_5032_;
                                    if _e1176 {
                                        phi_9554_ = _e1133;
                                        phi_9553_ = _e1135;
                                        continue;
                                    }
                                    phi_9554_ = (_e1133 + _e1159);
                                    phi_9553_ = (_e1135 + (_e1159 * f32((_e1165 & 255u))));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e1183 = phi_9554_;
                                    let _e1185 = phi_9553_;
                                    phi_8885_ = _e1183;
                                    phi_8881_ = _e1185;
                                    phi_8876_ = (_e1137 + 1i);
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3340 = local_70;
                            phi_8875_ = _e3340;
                            let _e3343 = local_71;
                            phi_8874_ = _e3343;
                            phi_8873_ = (_e1130 + 1i);
                        }
                    }
                    let _e1189 = local_49;
                    if (_e1189 <= 0f) {
                        phi_8890_ = 1f;
                        break;
                    }
                    let _e1192 = local_50;
                    let _e1195 = local_51;
                    phi_8890_ = mix(1f, (_e1195 / (255f * _e1192)), _e1097);
                    break;
                }
            }
            let _e1199 = phi_8890_;
            phi_8991_ = (_e1093 * _e1199);
        }
        let _e1202 = phi_8991_;
        phi_8990_ = _e1202;
        phi_8941_ = (_e375 * _e1091);
    }
    let _e1205 = phi_8990_;
    let _e1207 = phi_8941_;
    let _e1209 = global_6.member_5;
    let _e1213 = global_6.member_4[3u];
    let _e1214 = (_e1209.xyz * _e1213);
    let _e1216 = global_25[3u];
    let _e1217 = abs(_e1216);
    phi_9067_ = 1f;
    if (_e1217 > 0f) {
        phi_9067_ = min(_e1217, 1f);
    }
    let _e1221 = phi_9067_;
    if !(_e421) {
        let _e1223 = dot(_e436, _e440);
        let _e1230 = global_26.member_1[3u];
        let _e1234 = global_26.member_1[2u];
        let _e1241 = global_6.member_29[0u];
        if (_e1241 > 0.5f) {
            let _e1244 = global_6.member_29;
            let _e1251 = ((_e1244.z * _e436.x) - (_e1244.w * _e436.z));
            let _e1255 = ((_e1244.w * _e436.x) + (_e1244.z * _e436.z));
            let _e1259 = (1.092548f * _e1251);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e436.y), (0.488603f * _e1255), (0.488603f * _e1251), (_e1259 * _e436.y), ((1.092548f * _e436.y) * _e1255), (0.315392f * (((3f * _e1255) * _e1255) - 1f)), (_e1259 * _e1255), (0.546274f * ((_e1251 * _e1251) - (_e436.y * _e436.y))));
            phi_9246_ = vec3<f32>(0f, 0f, 0f);
            phi_9245_ = 0i;
            loop {
                let _e1274 = phi_9246_;
                let _e1276 = phi_9245_;
                local_52 = _e1274;
                if (_e1276 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1280 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e1276, 0i)), 0i);
                    let _e1283 = local_15[_e1276];
                    phi_9246_ = (_e1274 + (_e1280.xyz * _e1283));
                    phi_9245_ = (_e1276 + 1i);
                }
            }
            let _e1288 = local_52;
            let _e1292 = global_6.member_29[1u];
            phi_9247_ = (max(_e1288, vec3<f32>(0f, 0f, 0f)) * _e1292);
        } else {
            let _e1295 = global_6.member_9;
            let _e1298 = global_6.member_8;
            let _e1307 = global_6.member_8[3u];
            phi_9247_ = (mix(_e1295.xyz, _e1298.xyz, vec3(((_e436.y * 0.5f) + 0.5f))) * _e1307);
        }
        let _e1310 = phi_9247_;
        let _e1316 = ((_e1207 * ((_e1310 * _e1221) + ((_e1214 * max(_e1223, 0f)) * _e1205))) + ((_e1214 * ((pow(max(dot(_e436, _e448), 0f), _e1230) * _e1234) * step(0f, _e1223))) * _e1205));
        let _e1319 = global_6.member_13[3u];
        phi_9256_ = _e1316;
        if (_e1319 > 0.5f) {
            let _e1322 = global_6.member_11;
            let _e1327 = global_6.member_11[3u];
            let _e1329 = global_9;
            let _e1330 = _e1329.xy;
            let _e1332 = global_6.member_12;
            let _e1337 = global_6.member_13;
            let _e1340 = clamp(floor((_e1330 * _e1332.xy)), vec2<f32>(0f, 0f), (_e1337.xy - vec2<f32>(1f, 1f)));
            let _e1345 = global_6.member_12[2u];
            let _e1349 = global_6.member_12[3u];
            let _e1354 = global_6.member_13[2u];
            let _e1359 = global_6.member_13[1u];
            let _e1365 = global_6.member_13[0u];
            let _e1369 = u32(((((clamp(floor(((log2(max((dot(_e1322.xyz, _e444) + _e1327), 0.000001f)) * _e1345) + _e1349)), 0f, (_e1354 - 1f)) * _e1359) + _e1340.y) * _e1365) + _e1340.x));
            let _e1376 = global_18.member[(_e1369 >> bitcast<u32>(2i))][(_e1369 & 3u)];
            let _e1377 = (_e1376 & 65535u);
            phi_9257_ = _e1316;
            phi_9254_ = _e1377;
            loop {
                let _e1381 = phi_9257_;
                let _e1383 = phi_9254_;
                local_75 = _e1381;
                if (_e1383 < (_e1377 + (_e1376 >> bitcast<u32>(16i)))) {
                    let _e1386 = (_e1383 / 3u);
                    let _e1393 = global_19.member[(_e1386 >> bitcast<u32>(2i))][(_e1386 & 3u)];
                    let _e1399 = ((_e1393 >> bitcast<u32>(((_e1383 - (_e1386 * 3u)) * 10u))) & 1023u);
                    let _e1402 = global_14.member[_e1399];
                    let _e1404 = (_e1402.xyz - _e444);
                    let _e1405 = dot(_e1404, _e1404);
                    let _e1407 = (_e1405 * _e1402.w);
                    let _e1410 = clamp((1f - (_e1407 * _e1407)), 0f, 1f);
                    let _e1413 = (_e1404 * inverseSqrt(max(_e1405, 0.00000001f)));
                    let _e1416 = global_16.member[_e1399];
                    let _e1419 = global_17.member[_e1399];
                    let _e1427 = clamp(((dot(-(_e1413), _e1419.xyz) * _e1416.w) + _e1419.w), 0f, 1f);
                    let _e1434 = (_e1416.xyz * ((((_e1410 * _e1410) * _e1427) * _e1427) / max(_e1405, 0.0001f)));
                    phi_9500_ = _e1434;
                    if _e454 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1438 = global_6.member_21[2u];
                                let _e1439 = u32(_e1438);
                                if (_e1399 < _e1439) {
                                    let _e1443 = global_6.member_26[_e1399];
                                    let _e1446 = global_6.member_15[_e1399];
                                    let _e1455 = (_e1443.z * max((_e1446 * vec4<f32>(_e444.x, _e444.y, _e444.z, 1f)).w, 0f));
                                    let _e1458 = global_6.member_25[0u];
                                    let _e1464 = global_6.member_25[1u];
                                    let _e1467 = ((_e444 + (_e451 * (_e1455 * _e1458))) + (_e1413 * (_e1455 * _e1464)));
                                    let _e1472 = (_e1446 * vec4<f32>(_e1467.x, _e1467.y, _e1467.z, 1f));
                                    if (_e1472.w <= 0f) {
                                        phi_9434_ = 1f;
                                        break;
                                    }
                                    let _e1477 = (_e1472.xyz / vec3(_e1472.w));
                                    let _e1479 = (_e1477.x < 0f);
                                    phi_5466_ = _e1479;
                                    if !(_e1479) {
                                        phi_5466_ = (_e1477.x > 1f);
                                    }
                                    let _e1483 = phi_5466_;
                                    phi_5473_ = _e1483;
                                    if !(_e1483) {
                                        phi_5473_ = (_e1477.y < 0f);
                                    }
                                    let _e1488 = phi_5473_;
                                    phi_5480_ = _e1488;
                                    if !(_e1488) {
                                        phi_5480_ = (_e1477.y > 1f);
                                    }
                                    let _e1493 = phi_5480_;
                                    phi_5487_ = _e1493;
                                    if !(_e1493) {
                                        phi_5487_ = (_e1477.z > 1f);
                                    }
                                    let _e1498 = phi_5487_;
                                    if _e1498 {
                                        phi_9434_ = 1f;
                                        break;
                                    }
                                    let _e1501 = _e1443.xy;
                                    let _e1503 = global_6.member_23;
                                    let _e1504 = _e1503.zw;
                                    let _e1507 = global_6.member_25[3u];
                                    let _e1509 = (_e1501 + (_e1477.xy * _e1504));
                                    let _e1511 = global_6.member_22;
                                    let _e1512 = _e1511.xy;
                                    let _e1513 = (_e1512 * 0.5f);
                                    let _e1514 = (_e1501 + _e1513);
                                    let _e1516 = ((_e1501 + _e1504) - _e1513);
                                    let _e1521 = vec4<f32>(_e1514.x, _e1514.y, _e1516.x, _e1516.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e1525 = global_6.member_25[2u];
                                            let _e1526 = i32(_e1525);
                                            if (_e1526 > 0i) {
                                                let _e1531 = global_6.member_10[3u];
                                                let _e1539 = (fract((52.982918f * fract(dot((_e1330 + vec2((5.588238f * _e1531))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_9433_ = vec2<f32>(cos(_e1539), sin(_e1539));
                                                phi_9431_ = 0f;
                                                phi_9430_ = 0f;
                                                phi_9429_ = 0i;
                                                loop {
                                                    let _e1546 = phi_9433_;
                                                    let _e1548 = phi_9431_;
                                                    let _e1550 = phi_9430_;
                                                    let _e1552 = phi_9429_;
                                                    local_53 = _e1550;
                                                    local_54 = _e1548;
                                                    if (_e1552 < _e1526) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1556 = ((f32(_e1552) + 0.5f) * (1f / f32(_e1526)));
                                                        let _e1560 = (1f - (0.5f * _e1556));
                                                        let _e1565 = clamp((_e1509 + ((_e1546 * sqrt(_e1556)) * (_e1512 * _e1507))), _e1521.xy, _e1521.zw);
                                                        let _e1570 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1565.x, _e1565.y, _e1477.z).xy, _e1477.z);
                                                        phi_9433_ = vec2<f32>(((_e1546.x * -0.7373688f) - (_e1546.y * 0.6754903f)), ((_e1546.x * 0.6754903f) + (_e1546.y * -0.7373688f)));
                                                        phi_9431_ = (_e1548 + _e1560);
                                                        phi_9430_ = (_e1550 + (_e1560 * _e1570));
                                                        phi_9429_ = (_e1552 + 1i);
                                                    }
                                                }
                                                let _e1585 = local_53;
                                                let _e1587 = local_54;
                                                phi_9432_ = (_e1585 / _e1587);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e1592 = global_6.member_22[2u];
                                                    let _e1593 = i32(_e1592);
                                                    if (_e1593 <= 0i) {
                                                        let _e1597 = clamp(_e1509, _e1521.xy, _e1521.zw);
                                                        let _e1602 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1597.x, _e1597.y, _e1477.z).xy, _e1477.z);
                                                        phi_9428_ = _e1602;
                                                        break;
                                                    }
                                                    let _e1604 = ((_e1509 / _e1512) + vec2<f32>(0.5f, 0.5f));
                                                    let _e1605 = floor(_e1604);
                                                    let _e1606 = (_e1604 - _e1605);
                                                    let _e1608 = (_e1593 == 1i);
                                                    if _e1608 {
                                                        let _e1609 = (_e1606 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e1609);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e1609);
                                                        let _e1615 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e1606) / _e1615) - vec2<f32>(1f, 1f));
                                                        let _e1619 = local_11[1i];
                                                        local_12[1i] = ((_e1606 / _e1619) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e1623 = (_e1606 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e1623);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e1623);
                                                        let _e1631 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e1606 * 2f)) / _e1631) - vec2<f32>(2f, 2f));
                                                        let _e1636 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e1606) / _e1636);
                                                        let _e1639 = local_11[2i];
                                                        local_12[2i] = ((_e1606 / _e1639) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e1644 = select(3i, 2i, _e1608);
                                                    phi_9421_ = 0f;
                                                    phi_9418_ = 0i;
                                                    loop {
                                                        let _e1646 = phi_9421_;
                                                        let _e1648 = phi_9418_;
                                                        local_55 = _e1646;
                                                        if (_e1648 < _e1644) {
                                                            phi_9427_ = _e1646;
                                                            phi_9424_ = 0i;
                                                            loop {
                                                                let _e1651 = phi_9427_;
                                                                let _e1653 = phi_9424_;
                                                                local_73 = _e1651;
                                                                if (_e1653 < _e1644) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e1657 = local_12[_e1653][0u];
                                                                    let _e1660 = local_12[_e1648][1u];
                                                                    let _e1666 = clamp((_e1512 * ((_e1605 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1657, _e1660))), _e1521.xy, _e1521.zw);
                                                                    let _e1669 = local_11[_e1653][0u];
                                                                    let _e1672 = local_11[_e1648][1u];
                                                                    let _e1678 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1666.x, _e1666.y, _e1477.z).xy, _e1477.z);
                                                                    phi_9427_ = (_e1651 + ((_e1669 * _e1672) * _e1678));
                                                                    phi_9424_ = (_e1653 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3382 = local_73;
                                                            phi_9421_ = _e3382;
                                                            phi_9418_ = (_e1648 + 1i);
                                                        }
                                                    }
                                                    let _e1684 = local_55;
                                                    phi_9428_ = (_e1684 * select(0.0069444445f, 0.0625f, _e1608));
                                                    break;
                                                }
                                            }
                                            let _e1687 = phi_9428_;
                                            phi_9432_ = _e1687;
                                            break;
                                        }
                                    }
                                    let _e1689 = phi_9432_;
                                    phi_9434_ = _e1689;
                                    break;
                                }
                                let _e1690 = (_e1399 - _e1439);
                                let _e1693 = global_6.member_21[3u];
                                if (_e1690 >= u32(_e1693)) {
                                    phi_9434_ = 1f;
                                    break;
                                }
                                let _e1698 = global_6.member_27[_e1690];
                                let _e1701 = global_6.member_28[_e1690];
                                let _e1703 = _e1698.xyz;
                                let _e1706 = (_e1698.w * length((_e444 - _e1703)));
                                let _e1709 = global_6.member_25[0u];
                                let _e1715 = global_6.member_25[1u];
                                let _e1719 = (((_e444 + (_e451 * (_e1706 * _e1709))) + (_e1413 * (_e1706 * _e1715))) - _e1703);
                                let _e1720 = abs(_e1719);
                                let _e1723 = (_e1720.x >= _e1720.y);
                                phi_5559_ = _e1723;
                                if _e1723 {
                                    phi_5559_ = (_e1720.x >= _e1720.z);
                                }
                                let _e1727 = phi_5559_;
                                if _e1727 {
                                    phi_9400_ = select(1i, 0i, (_e1719.x > 0f));
                                    phi_9398_ = _e1720.x;
                                } else {
                                    let _e1732 = (_e1720.y >= _e1720.z);
                                    if _e1732 {
                                        phi_9401_ = select(3i, 2i, (_e1719.y > 0f));
                                    } else {
                                        phi_9401_ = select(5i, 4i, (_e1719.z > 0f));
                                    }
                                    let _e1740 = phi_9401_;
                                    phi_9400_ = _e1740;
                                    phi_9398_ = select(_e1720.z, _e1720.y, _e1732);
                                }
                                let _e1743 = phi_9400_;
                                let _e1745 = phi_9398_;
                                if (_e1745 <= 0f) {
                                    phi_9434_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e1748 = local_13[_e1743];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e1751 = local_14[_e1743];
                                let _e1756 = global_6.member_24[2u];
                                let _e1759 = (vec2<f32>(dot(_e1719, _e1748), dot(_e1719, _e1751)) / vec2((_e1745 * _e1756)));
                                let _e1763 = (_e1701.z + (_e1701.w / _e1745));
                                if (_e1763 > 1f) {
                                    phi_9434_ = 1f;
                                    break;
                                }
                                let _e1778 = global_6.member_24;
                                let _e1779 = _e1778.xy;
                                let _e1781 = (_e1701.xy + (vec2<f32>(f32((_e1743 - (i32(floor((f32(_e1743) / f32(3i)))) * 3i))), f32((_e1743 / 3i))) * _e1779));
                                let _e1791 = global_6.member_25[3u];
                                let _e1793 = (_e1781 + (vec2<f32>((0.5f + (0.5f * _e1759.x)), (0.5f - (0.5f * _e1759.y))) * _e1779));
                                let _e1795 = global_6.member_22;
                                let _e1796 = _e1795.xy;
                                let _e1797 = (_e1796 * 0.5f);
                                let _e1798 = (_e1781 + _e1797);
                                let _e1800 = ((_e1781 + _e1779) - _e1797);
                                let _e1805 = vec4<f32>(_e1798.x, _e1798.y, _e1800.x, _e1800.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1809 = global_6.member_25[2u];
                                        let _e1810 = i32(_e1809);
                                        if (_e1810 > 0i) {
                                            let _e1815 = global_6.member_10[3u];
                                            let _e1823 = (fract((52.982918f * fract(dot((_e1330 + vec2((5.588238f * _e1815))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_9417_ = vec2<f32>(cos(_e1823), sin(_e1823));
                                            phi_9415_ = 0f;
                                            phi_9414_ = 0f;
                                            phi_9413_ = 0i;
                                            loop {
                                                let _e1830 = phi_9417_;
                                                let _e1832 = phi_9415_;
                                                let _e1834 = phi_9414_;
                                                let _e1836 = phi_9413_;
                                                local_56 = _e1834;
                                                local_57 = _e1832;
                                                if (_e1836 < _e1810) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1840 = ((f32(_e1836) + 0.5f) * (1f / f32(_e1810)));
                                                    let _e1844 = (1f - (0.5f * _e1840));
                                                    let _e1849 = clamp((_e1793 + ((_e1830 * sqrt(_e1840)) * (_e1796 * _e1791))), _e1805.xy, _e1805.zw);
                                                    let _e1854 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1849.x, _e1849.y, _e1763).xy, _e1763);
                                                    phi_9417_ = vec2<f32>(((_e1830.x * -0.7373688f) - (_e1830.y * 0.6754903f)), ((_e1830.x * 0.6754903f) + (_e1830.y * -0.7373688f)));
                                                    phi_9415_ = (_e1832 + _e1844);
                                                    phi_9414_ = (_e1834 + (_e1844 * _e1854));
                                                    phi_9413_ = (_e1836 + 1i);
                                                }
                                            }
                                            let _e1869 = local_56;
                                            let _e1871 = local_57;
                                            phi_9416_ = (_e1869 / _e1871);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1876 = global_6.member_22[2u];
                                                let _e1877 = i32(_e1876);
                                                if (_e1877 <= 0i) {
                                                    let _e1881 = clamp(_e1793, _e1805.xy, _e1805.zw);
                                                    let _e1886 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1881.x, _e1881.y, _e1763).xy, _e1763);
                                                    phi_9412_ = _e1886;
                                                    break;
                                                }
                                                let _e1888 = ((_e1793 / _e1796) + vec2<f32>(0.5f, 0.5f));
                                                let _e1889 = floor(_e1888);
                                                let _e1890 = (_e1888 - _e1889);
                                                let _e1892 = (_e1877 == 1i);
                                                if _e1892 {
                                                    let _e1893 = (_e1890 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e1893);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e1893);
                                                    let _e1899 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e1890) / _e1899) - vec2<f32>(1f, 1f));
                                                    let _e1903 = local_9[1i];
                                                    local_10[1i] = ((_e1890 / _e1903) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1907 = (_e1890 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e1907);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e1907);
                                                    let _e1915 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e1890 * 2f)) / _e1915) - vec2<f32>(2f, 2f));
                                                    let _e1920 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e1890) / _e1920);
                                                    let _e1923 = local_9[2i];
                                                    local_10[2i] = ((_e1890 / _e1923) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1928 = select(3i, 2i, _e1892);
                                                phi_9405_ = 0f;
                                                phi_9402_ = 0i;
                                                loop {
                                                    let _e1930 = phi_9405_;
                                                    let _e1932 = phi_9402_;
                                                    local_58 = _e1930;
                                                    if (_e1932 < _e1928) {
                                                        phi_9411_ = _e1930;
                                                        phi_9408_ = 0i;
                                                        loop {
                                                            let _e1935 = phi_9411_;
                                                            let _e1937 = phi_9408_;
                                                            local_74 = _e1935;
                                                            if (_e1937 < _e1928) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1941 = local_10[_e1937][0u];
                                                                let _e1944 = local_10[_e1932][1u];
                                                                let _e1950 = clamp((_e1796 * ((_e1889 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1941, _e1944))), _e1805.xy, _e1805.zw);
                                                                let _e1953 = local_9[_e1937][0u];
                                                                let _e1956 = local_9[_e1932][1u];
                                                                let _e1962 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1950.x, _e1950.y, _e1763).xy, _e1763);
                                                                phi_9411_ = (_e1935 + ((_e1953 * _e1956) * _e1962));
                                                                phi_9408_ = (_e1937 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3401 = local_74;
                                                        phi_9405_ = _e3401;
                                                        phi_9402_ = (_e1932 + 1i);
                                                    }
                                                }
                                                let _e1968 = local_58;
                                                phi_9412_ = (_e1968 * select(0.0069444445f, 0.0625f, _e1892));
                                                break;
                                            }
                                        }
                                        let _e1971 = phi_9412_;
                                        phi_9416_ = _e1971;
                                        break;
                                    }
                                }
                                let _e1973 = phi_9416_;
                                phi_9434_ = _e1973;
                                break;
                            }
                        }
                        let _e1975 = phi_9434_;
                        phi_9500_ = (_e1434 * _e1975);
                    }
                    let _e1978 = phi_9500_;
                    let _e1979 = dot(_e436, _e1413);
                    local_72 = (_e1381 + (((_e1207 * max(_e1979, 0f)) * _e1978) + (_e1978 * ((pow(max(dot(_e436, normalize((_e1413 + _e446))), 0f), _e1230) * _e1234) * step(0f, _e1979)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3368 = local_72;
                    phi_9257_ = _e3368;
                    phi_9254_ = (_e1383 + bitcast<u32>(1i));
                }
            }
            let _e3412 = local_75;
            phi_9256_ = _e3412;
        }
        let _e1997 = phi_9256_;
        phi_9255_ = _e1997;
    } else {
        let _e1998 = clamp(_e226.x, 0f, 1f);
        let _e1999 = clamp(_e223.w, 0.045f, 1f);
        let _e2000 = (_e1999 * _e1999);
        let _e2002 = (_e1207 * (1f - _e1998));
        let _e2004 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1207, vec3(_e1998));
        let _e2005 = (_e427 > 0f);
        phi_8981_ = _e436;
        if _e2005 {
            let _e2006 = dpdx(_e444);
            let _e2007 = dpdy(_e444);
            let _e2008 = cross(_e2006, _e2007);
            phi_8982_ = _e436;
            if (dot(_e2008, _e2008) > 0.00000000000000000001f) {
                phi_8982_ = normalize(((normalize(_e2008) * select(1f, -1f, (dot(_e2008, _e446) < 0f))) + (_e436 - _e387)));
            }
            let _e2020 = phi_8982_;
            phi_8981_ = _e2020;
        }
        let _e2022 = phi_8981_;
        let _e2024 = max(dot(_e2022, _e446), 0.0001f);
        let _e2027 = dot(_e2022, _e440);
        let _e2028 = clamp(_e2027, 0f, 1f);
        let _e2030 = clamp(dot(_e2022, _e448), 0f, 1f);
        let _e2032 = clamp(dot(_e446, _e448), 0f, 1f);
        phi_8986_ = _e2024;
        phi_8985_ = _e2032;
        if _e2005 {
            phi_8986_ = max(_e2024, 0.5f);
            phi_8985_ = max(_e2032, 0.5f);
        }
        let _e2036 = phi_8986_;
        let _e2038 = phi_8985_;
        let _e2041 = (vec3<f32>(1f, 1f, 1f) - _e2004);
        let _e2043 = (_e2004 + (_e2041 * pow((1f - _e2038), 5f)));
        let _e2044 = (_e2000 * _e2000);
        let _e2046 = (_e2044 - 1f);
        let _e2048 = (((_e2030 * _e2030) * _e2046) + 1f);
        let _e2053 = (1f - _e2044);
        let _e2056 = sqrt((((_e2036 * _e2036) * _e2053) + _e2044));
        let _e2075 = ((((((vec3<f32>(1f, 1f, 1f) - _e2043) * _e2002) * clamp(dot(_e436, _e440), 0f, 1f)) + (((_e2043 * ((_e2044 / ((3.1415927f * _e2048) * _e2048)) * (0.5f / max(((_e2028 * _e2056) + (_e2036 * sqrt((((_e2028 * _e2028) * _e2053) + _e2044)))), 0.00001f)))) * 3.1415927f) * _e2028)) * _e1214) * _e1205);
        phi_9081_ = _e2075;
        if _e2005 {
            phi_9081_ = (_e2075 + (((((_e2002 * _e1214) * _e1205) * _e427) * clamp(-(_e2027), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e446), _e440), 0f, 1f), 3f)))));
        }
        let _e2091 = phi_9081_;
        let _e2094 = global_6.member_29[0u];
        if (_e2094 > 0.5f) {
            let _e2100 = textureSample(global_12, global_13, (((vec2<f32>(_e2036, _e1999) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2103 = global_6.member_29;
            let _e2110 = ((_e2103.z * _e436.x) - (_e2103.w * _e436.z));
            let _e2114 = ((_e2103.w * _e436.x) + (_e2103.z * _e436.z));
            let _e2118 = (1.092548f * _e2110);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e436.y), (0.488603f * _e2114), (0.488603f * _e2110), (_e2118 * _e436.y), ((1.092548f * _e436.y) * _e2114), (0.315392f * (((3f * _e2114) * _e2114) - 1f)), (_e2118 * _e2114), (0.546274f * ((_e2110 * _e2110) - (_e436.y * _e436.y))));
            phi_8999_ = vec3<f32>(0f, 0f, 0f);
            phi_8998_ = 0i;
            loop {
                let _e2133 = phi_8999_;
                let _e2135 = phi_8998_;
                local_59 = _e2133;
                if (_e2135 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2139 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e2135, 0i)), 0i);
                    let _e2142 = local_8[_e2135];
                    phi_8999_ = (_e2133 + (_e2139.xyz * _e2142));
                    phi_8998_ = (_e2135 + 1i);
                }
            }
            let _e2147 = local_59;
            let _e2151 = global_6.member_29[1u];
            let _e2154 = reflect(-(_e446), _e2022);
            let _e2171 = vec2<f32>(((atan2(((_e2103.z * _e2154.x) - (_e2103.w * _e2154.z)), -(((_e2103.w * _e2154.x) + (_e2103.z * _e2154.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2154.y, -1f, 1f)) * 0.31830987f));
            let _e2172 = (_e1999 * 5f);
            let _e2174 = min(i32(_e2172), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2176 = local_6[_e2174];
            let _e2180 = ((_e2171 * vec2<f32>(_e2176.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2181 = floor(_e2180);
            let _e2182 = (_e2180 - _e2181);
            let _e2184 = i32(_e2181.x);
            let _e2186 = i32(_e2181.y);
            phi_9001_ = _e2184;
            if (_e2184 < 0i) {
                phi_9001_ = (_e2184 + _e2176.z);
            }
            let _e2191 = phi_9001_;
            phi_9002_ = _e2191;
            if (_e2191 >= _e2176.z) {
                phi_9002_ = (_e2191 - _e2176.z);
            }
            let _e2196 = phi_9002_;
            let _e2197 = (_e2196 + 1i);
            let _e2199 = select(_e2197, 0i, (_e2197 == _e2176.z));
            let _e2203 = min((_e2186 + 1i), (_e2176.w - 1i));
            let _e2204 = max(_e2186, 0i);
            let _e2205 = _e2176.xy;
            let _e2208 = textureLoad(global_11, (_e2205 + vec2<i32>(_e2196, _e2204)), 0i);
            let _e2212 = textureLoad(global_11, (_e2205 + vec2<i32>(_e2199, _e2204)), 0i);
            let _e2216 = textureLoad(global_11, (_e2205 + vec2<i32>(_e2196, _e2203)), 0i);
            let _e2220 = textureLoad(global_11, (_e2205 + vec2<i32>(_e2199, _e2203)), 0i);
            let _e2223 = vec3(_e2182.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2231 = local_7[(_e2174 + 1i)];
            let _e2235 = ((_e2171 * vec2<f32>(_e2231.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2236 = floor(_e2235);
            let _e2237 = (_e2235 - _e2236);
            let _e2239 = i32(_e2236.x);
            let _e2241 = i32(_e2236.y);
            phi_9008_ = _e2239;
            if (_e2239 < 0i) {
                phi_9008_ = (_e2239 + _e2231.z);
            }
            let _e2246 = phi_9008_;
            phi_9009_ = _e2246;
            if (_e2246 >= _e2231.z) {
                phi_9009_ = (_e2246 - _e2231.z);
            }
            let _e2251 = phi_9009_;
            let _e2252 = (_e2251 + 1i);
            let _e2254 = select(_e2252, 0i, (_e2252 == _e2231.z));
            let _e2258 = min((_e2241 + 1i), (_e2231.w - 1i));
            let _e2259 = max(_e2241, 0i);
            let _e2260 = _e2231.xy;
            let _e2263 = textureLoad(global_11, (_e2260 + vec2<i32>(_e2251, _e2259)), 0i);
            let _e2267 = textureLoad(global_11, (_e2260 + vec2<i32>(_e2254, _e2259)), 0i);
            let _e2271 = textureLoad(global_11, (_e2260 + vec2<i32>(_e2251, _e2258)), 0i);
            let _e2275 = textureLoad(global_11, (_e2260 + vec2<i32>(_e2254, _e2258)), 0i);
            let _e2278 = vec3(_e2237.x);
            phi_9044_ = (max(_e2147, vec3<f32>(0f, 0f, 0f)) * _e2151);
            phi_9032_ = _e2100.xy;
            phi_9016_ = (mix(mix(mix(_e2208.xyz, _e2212.xyz, _e2223), mix(_e2216.xyz, _e2220.xyz, _e2223), vec3(_e2182.y)), mix(mix(_e2263.xyz, _e2267.xyz, _e2278), mix(_e2271.xyz, _e2275.xyz, _e2278), vec3(_e2237.y)), vec3((_e2172 - f32(_e2174)))) * _e2151);
        } else {
            let _e2290 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e1999) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e2303 = global_6.member_9;
            let _e2304 = _e2303.xyz;
            let _e2306 = global_6.member_8;
            let _e2307 = _e2306.xyz;
            let _e2315 = global_6.member_8[3u];
            let _e2316 = (mix(_e2304, _e2307, vec3(((_e436.y * 0.5f) + 0.5f))) * _e2315);
            phi_9044_ = _e2316;
            phi_9032_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e2290.x * _e2290.x), exp2((-9.28f * _e2036))) * _e2290.x) + _e2290.y)) + _e2290.zw);
            phi_9016_ = mix((mix(_e2304, _e2307, vec3(((reflect(-(_e446), _e2022).y * 0.5f) + 0.5f))) * _e2315), _e2316, vec3(_e1999));
        }
        let _e2328 = phi_9044_;
        let _e2330 = phi_9032_;
        let _e2332 = phi_9016_;
        let _e2335 = global_26.member_6[3u];
        let _e2336 = (_e2335 > 0.5f);
        phi_3165_ = _e2336;
        if _e2336 {
            let _e2339 = global_6.member_33[2u];
            phi_3165_ = (_e2339 > 0.5f);
        }
        let _e2342 = phi_3165_;
        phi_9053_ = _e2332;
        if _e2342 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2345 = global_6.member_31;
                    let _e2346 = _e2345.xyz;
                    let _e2349 = global_6.member_33[0u];
                    let _e2354 = global_6.member_31[3u];
                    let _e2363 = global_6.member_32[1u];
                    let _e2369 = global_6.member_32[0u];
                    let _e2372 = (((_e2369 * (1f - smoothstep((_e2349 * 0.5f), _e2349, abs((dot(_e2346, _e444) - _e2354))))) * smoothstep(0.5f, 0.9f, dot(_e451, _e2346))) * (1f - smoothstep((_e2363 * 0.5f), _e2363, _e1999)));
                    if (_e2372 <= 0f) {
                        phi_9029_ = _e2332;
                        break;
                    }
                    let _e2379 = global_6.member_32[3u];
                    let _e2381 = (_e444 + ((_e436 - (_e2346 * dot(_e436, _e2346))) * _e2379));
                    let _e2383 = global_6.member_30;
                    let _e2388 = (_e2383 * vec4<f32>(_e2381.x, _e2381.y, _e2381.z, 1f));
                    let _e2400 = global_6.member_32[2u];
                    phi_9028_ = 0f;
                    phi_9027_ = vec3<f32>(0f, 0f, 0f);
                    phi_9026_ = 0i;
                    loop {
                        let _e2403 = phi_9028_;
                        let _e2405 = phi_9027_;
                        let _e2407 = phi_9026_;
                        local_60 = _e2405;
                        local_61 = _e2403;
                        if (_e2407 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e2409 = f32(_e2407);
                            let _e2414 = (_e2409 * 2.3999631f);
                            let _e2418 = global_6.member_33[1u];
                            let _e2423 = ((((vec2<f32>(_e2388.x, -(_e2388.y)) / vec2(_e2388.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e2414) * _e2418), sin(_e2414)) * (sqrt(((_e2409 + 0.5f) * 0.083333336f)) * (_e2400 * _e1999))));
                            let _e2425 = min(_e2423, (vec2<f32>(1f, 1f) - _e2423));
                            let _e2429 = smoothstep(0f, 0.04f, min(_e2425.x, _e2425.y));
                            let _e2431 = textureSampleLevel(global_20, global_2, clamp(_e2423, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e2432 = _e2431.xyz;
                            phi_9028_ = (_e2403 + (_e2431.w * _e2429));
                            phi_9027_ = (_e2405 + ((_e2432 / (vec3<f32>(1f, 1f, 1f) - min(_e2432, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e2429));
                            phi_9026_ = (_e2407 + 1i);
                        }
                    }
                    let _e2443 = local_60;
                    let _e2446 = local_61;
                    phi_9029_ = mix(_e2332, ((_e2443 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e2332 * (1f - (_e2446 * 0.083333336f)))), vec3(_e2372));
                    break;
                }
            }
            let _e2454 = phi_9029_;
            phi_9053_ = _e2454;
        }
        let _e2456 = phi_9053_;
        let _e2461 = ((_e2004 * _e2330.x) + vec3(_e2330.y));
        let _e2468 = (_e2091 + (((((vec3<f32>(1f, 1f, 1f) - _e2461) * _e2002) * _e2328) + (_e2461 * _e2456)) * _e1221));
        let _e2471 = global_6.member_13[3u];
        phi_9258_ = _e2468;
        if (_e2471 > 0.5f) {
            let _e2474 = global_6.member_11;
            let _e2479 = global_6.member_11[3u];
            let _e2481 = global_9;
            let _e2482 = _e2481.xy;
            let _e2484 = global_6.member_12;
            let _e2489 = global_6.member_13;
            let _e2492 = clamp(floor((_e2482 * _e2484.xy)), vec2<f32>(0f, 0f), (_e2489.xy - vec2<f32>(1f, 1f)));
            let _e2497 = global_6.member_12[2u];
            let _e2501 = global_6.member_12[3u];
            let _e2506 = global_6.member_13[2u];
            let _e2511 = global_6.member_13[1u];
            let _e2517 = global_6.member_13[0u];
            let _e2521 = u32(((((clamp(floor(((log2(max((dot(_e2474.xyz, _e444) + _e2479), 0.000001f)) * _e2497) + _e2501)), 0f, (_e2506 - 1f)) * _e2511) + _e2492.y) * _e2517) + _e2492.x));
            let _e2528 = global_18.member[(_e2521 >> bitcast<u32>(2i))][(_e2521 & 3u)];
            let _e2529 = (_e2528 & 65535u);
            phi_9203_ = _e2468;
            phi_9084_ = _e2529;
            loop {
                let _e2533 = phi_9203_;
                let _e2535 = phi_9084_;
                local_79 = _e2533;
                if (_e2535 < (_e2529 + (_e2528 >> bitcast<u32>(16i)))) {
                    let _e2538 = (_e2535 / 3u);
                    let _e2545 = global_19.member[(_e2538 >> bitcast<u32>(2i))][(_e2538 & 3u)];
                    let _e2551 = ((_e2545 >> bitcast<u32>(((_e2535 - (_e2538 * 3u)) * 10u))) & 1023u);
                    let _e2554 = global_14.member[_e2551];
                    let _e2556 = (_e2554.xyz - _e444);
                    let _e2557 = dot(_e2556, _e2556);
                    let _e2559 = (_e2557 * _e2554.w);
                    let _e2562 = clamp((1f - (_e2559 * _e2559)), 0f, 1f);
                    let _e2565 = (_e2556 * inverseSqrt(max(_e2557, 0.00000001f)));
                    let _e2568 = global_16.member[_e2551];
                    let _e2571 = global_17.member[_e2551];
                    let _e2579 = clamp(((dot(-(_e2565), _e2571.xyz) * _e2568.w) + _e2571.w), 0f, 1f);
                    let _e2586 = (_e2568.xyz * ((((_e2562 * _e2562) * _e2579) * _e2579) / max(_e2557, 0.0001f)));
                    phi_9201_ = _e2586;
                    if _e454 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2590 = global_6.member_21[2u];
                                let _e2591 = u32(_e2590);
                                if (_e2551 < _e2591) {
                                    let _e2595 = global_6.member_26[_e2551];
                                    let _e2598 = global_6.member_15[_e2551];
                                    let _e2607 = (_e2595.z * max((_e2598 * vec4<f32>(_e444.x, _e444.y, _e444.z, 1f)).w, 0f));
                                    let _e2610 = global_6.member_25[0u];
                                    let _e2616 = global_6.member_25[1u];
                                    let _e2619 = ((_e444 + (_e451 * (_e2607 * _e2610))) + (_e2565 * (_e2607 * _e2616)));
                                    let _e2624 = (_e2598 * vec4<f32>(_e2619.x, _e2619.y, _e2619.z, 1f));
                                    if (_e2624.w <= 0f) {
                                        phi_9121_ = 1f;
                                        break;
                                    }
                                    let _e2629 = (_e2624.xyz / vec3(_e2624.w));
                                    let _e2631 = (_e2629.x < 0f);
                                    phi_7454_ = _e2631;
                                    if !(_e2631) {
                                        phi_7454_ = (_e2629.x > 1f);
                                    }
                                    let _e2635 = phi_7454_;
                                    phi_7461_ = _e2635;
                                    if !(_e2635) {
                                        phi_7461_ = (_e2629.y < 0f);
                                    }
                                    let _e2640 = phi_7461_;
                                    phi_7468_ = _e2640;
                                    if !(_e2640) {
                                        phi_7468_ = (_e2629.y > 1f);
                                    }
                                    let _e2645 = phi_7468_;
                                    phi_7475_ = _e2645;
                                    if !(_e2645) {
                                        phi_7475_ = (_e2629.z > 1f);
                                    }
                                    let _e2650 = phi_7475_;
                                    if _e2650 {
                                        phi_9121_ = 1f;
                                        break;
                                    }
                                    let _e2653 = _e2595.xy;
                                    let _e2655 = global_6.member_23;
                                    let _e2656 = _e2655.zw;
                                    let _e2659 = global_6.member_25[3u];
                                    let _e2661 = (_e2653 + (_e2629.xy * _e2656));
                                    let _e2663 = global_6.member_22;
                                    let _e2664 = _e2663.xy;
                                    let _e2665 = (_e2664 * 0.5f);
                                    let _e2666 = (_e2653 + _e2665);
                                    let _e2668 = ((_e2653 + _e2656) - _e2665);
                                    let _e2673 = vec4<f32>(_e2666.x, _e2666.y, _e2668.x, _e2668.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2677 = global_6.member_25[2u];
                                            let _e2678 = i32(_e2677);
                                            if (_e2678 > 0i) {
                                                let _e2683 = global_6.member_10[3u];
                                                let _e2691 = (fract((52.982918f * fract(dot((_e2482 + vec2((5.588238f * _e2683))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_9120_ = vec2<f32>(cos(_e2691), sin(_e2691));
                                                phi_9118_ = 0f;
                                                phi_9117_ = 0f;
                                                phi_9116_ = 0i;
                                                loop {
                                                    let _e2698 = phi_9120_;
                                                    let _e2700 = phi_9118_;
                                                    let _e2702 = phi_9117_;
                                                    let _e2704 = phi_9116_;
                                                    local_62 = _e2702;
                                                    local_63 = _e2700;
                                                    if (_e2704 < _e2678) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2708 = ((f32(_e2704) + 0.5f) * (1f / f32(_e2678)));
                                                        let _e2712 = (1f - (0.5f * _e2708));
                                                        let _e2717 = clamp((_e2661 + ((_e2698 * sqrt(_e2708)) * (_e2664 * _e2659))), _e2673.xy, _e2673.zw);
                                                        let _e2722 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2717.x, _e2717.y, _e2629.z).xy, _e2629.z);
                                                        phi_9120_ = vec2<f32>(((_e2698.x * -0.7373688f) - (_e2698.y * 0.6754903f)), ((_e2698.x * 0.6754903f) + (_e2698.y * -0.7373688f)));
                                                        phi_9118_ = (_e2700 + _e2712);
                                                        phi_9117_ = (_e2702 + (_e2712 * _e2722));
                                                        phi_9116_ = (_e2704 + 1i);
                                                    }
                                                }
                                                let _e2737 = local_62;
                                                let _e2739 = local_63;
                                                phi_9119_ = (_e2737 / _e2739);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2744 = global_6.member_22[2u];
                                                    let _e2745 = i32(_e2744);
                                                    if (_e2745 <= 0i) {
                                                        let _e2749 = clamp(_e2661, _e2673.xy, _e2673.zw);
                                                        let _e2754 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2749.x, _e2749.y, _e2629.z).xy, _e2629.z);
                                                        phi_9115_ = _e2754;
                                                        break;
                                                    }
                                                    let _e2756 = ((_e2661 / _e2664) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2757 = floor(_e2756);
                                                    let _e2758 = (_e2756 - _e2757);
                                                    let _e2760 = (_e2745 == 1i);
                                                    if _e2760 {
                                                        let _e2761 = (_e2758 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e2761);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e2761);
                                                        let _e2767 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e2758) / _e2767) - vec2<f32>(1f, 1f));
                                                        let _e2771 = local_2[1i];
                                                        local_3[1i] = ((_e2758 / _e2771) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2775 = (_e2758 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e2775);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e2775);
                                                        let _e2783 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e2758 * 2f)) / _e2783) - vec2<f32>(2f, 2f));
                                                        let _e2788 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e2758) / _e2788);
                                                        let _e2791 = local_2[2i];
                                                        local_3[2i] = ((_e2758 / _e2791) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2796 = select(3i, 2i, _e2760);
                                                    phi_9108_ = 0f;
                                                    phi_9105_ = 0i;
                                                    loop {
                                                        let _e2798 = phi_9108_;
                                                        let _e2800 = phi_9105_;
                                                        local_64 = _e2798;
                                                        if (_e2800 < _e2796) {
                                                            phi_9114_ = _e2798;
                                                            phi_9111_ = 0i;
                                                            loop {
                                                                let _e2803 = phi_9114_;
                                                                let _e2805 = phi_9111_;
                                                                local_77 = _e2803;
                                                                if (_e2805 < _e2796) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2809 = local_3[_e2805][0u];
                                                                    let _e2812 = local_3[_e2800][1u];
                                                                    let _e2818 = clamp((_e2664 * ((_e2757 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2809, _e2812))), _e2673.xy, _e2673.zw);
                                                                    let _e2821 = local_2[_e2805][0u];
                                                                    let _e2824 = local_2[_e2800][1u];
                                                                    let _e2830 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2818.x, _e2818.y, _e2629.z).xy, _e2629.z);
                                                                    phi_9114_ = (_e2803 + ((_e2821 * _e2824) * _e2830));
                                                                    phi_9111_ = (_e2805 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3452 = local_77;
                                                            phi_9108_ = _e3452;
                                                            phi_9105_ = (_e2800 + 1i);
                                                        }
                                                    }
                                                    let _e2836 = local_64;
                                                    phi_9115_ = (_e2836 * select(0.0069444445f, 0.0625f, _e2760));
                                                    break;
                                                }
                                            }
                                            let _e2839 = phi_9115_;
                                            phi_9119_ = _e2839;
                                            break;
                                        }
                                    }
                                    let _e2841 = phi_9119_;
                                    phi_9121_ = _e2841;
                                    break;
                                }
                                let _e2842 = (_e2551 - _e2591);
                                let _e2845 = global_6.member_21[3u];
                                if (_e2842 >= u32(_e2845)) {
                                    phi_9121_ = 1f;
                                    break;
                                }
                                let _e2850 = global_6.member_27[_e2842];
                                let _e2853 = global_6.member_28[_e2842];
                                let _e2855 = _e2850.xyz;
                                let _e2858 = (_e2850.w * length((_e444 - _e2855)));
                                let _e2861 = global_6.member_25[0u];
                                let _e2867 = global_6.member_25[1u];
                                let _e2871 = (((_e444 + (_e451 * (_e2858 * _e2861))) + (_e2565 * (_e2858 * _e2867))) - _e2855);
                                let _e2872 = abs(_e2871);
                                let _e2875 = (_e2872.x >= _e2872.y);
                                phi_7547_ = _e2875;
                                if _e2875 {
                                    phi_7547_ = (_e2872.x >= _e2872.z);
                                }
                                let _e2879 = phi_7547_;
                                if _e2879 {
                                    phi_9087_ = select(1i, 0i, (_e2871.x > 0f));
                                    phi_9085_ = _e2872.x;
                                } else {
                                    let _e2884 = (_e2872.y >= _e2872.z);
                                    if _e2884 {
                                        phi_9088_ = select(3i, 2i, (_e2871.y > 0f));
                                    } else {
                                        phi_9088_ = select(5i, 4i, (_e2871.z > 0f));
                                    }
                                    let _e2892 = phi_9088_;
                                    phi_9087_ = _e2892;
                                    phi_9085_ = select(_e2872.z, _e2872.y, _e2884);
                                }
                                let _e2895 = phi_9087_;
                                let _e2897 = phi_9085_;
                                if (_e2897 <= 0f) {
                                    phi_9121_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2900 = local_4[_e2895];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2903 = local_5[_e2895];
                                let _e2908 = global_6.member_24[2u];
                                let _e2911 = (vec2<f32>(dot(_e2871, _e2900), dot(_e2871, _e2903)) / vec2((_e2897 * _e2908)));
                                let _e2915 = (_e2853.z + (_e2853.w / _e2897));
                                if (_e2915 > 1f) {
                                    phi_9121_ = 1f;
                                    break;
                                }
                                let _e2930 = global_6.member_24;
                                let _e2931 = _e2930.xy;
                                let _e2933 = (_e2853.xy + (vec2<f32>(f32((_e2895 - (i32(floor((f32(_e2895) / f32(3i)))) * 3i))), f32((_e2895 / 3i))) * _e2931));
                                let _e2943 = global_6.member_25[3u];
                                let _e2945 = (_e2933 + (vec2<f32>((0.5f + (0.5f * _e2911.x)), (0.5f - (0.5f * _e2911.y))) * _e2931));
                                let _e2947 = global_6.member_22;
                                let _e2948 = _e2947.xy;
                                let _e2949 = (_e2948 * 0.5f);
                                let _e2950 = (_e2933 + _e2949);
                                let _e2952 = ((_e2933 + _e2931) - _e2949);
                                let _e2957 = vec4<f32>(_e2950.x, _e2950.y, _e2952.x, _e2952.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2961 = global_6.member_25[2u];
                                        let _e2962 = i32(_e2961);
                                        if (_e2962 > 0i) {
                                            let _e2967 = global_6.member_10[3u];
                                            let _e2975 = (fract((52.982918f * fract(dot((_e2482 + vec2((5.588238f * _e2967))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_9104_ = vec2<f32>(cos(_e2975), sin(_e2975));
                                            phi_9102_ = 0f;
                                            phi_9101_ = 0f;
                                            phi_9100_ = 0i;
                                            loop {
                                                let _e2982 = phi_9104_;
                                                let _e2984 = phi_9102_;
                                                let _e2986 = phi_9101_;
                                                let _e2988 = phi_9100_;
                                                local_65 = _e2986;
                                                local_66 = _e2984;
                                                if (_e2988 < _e2962) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2992 = ((f32(_e2988) + 0.5f) * (1f / f32(_e2962)));
                                                    let _e2996 = (1f - (0.5f * _e2992));
                                                    let _e3001 = clamp((_e2945 + ((_e2982 * sqrt(_e2992)) * (_e2948 * _e2943))), _e2957.xy, _e2957.zw);
                                                    let _e3006 = textureSampleCompare(global_8, global_7, vec3<f32>(_e3001.x, _e3001.y, _e2915).xy, _e2915);
                                                    phi_9104_ = vec2<f32>(((_e2982.x * -0.7373688f) - (_e2982.y * 0.6754903f)), ((_e2982.x * 0.6754903f) + (_e2982.y * -0.7373688f)));
                                                    phi_9102_ = (_e2984 + _e2996);
                                                    phi_9101_ = (_e2986 + (_e2996 * _e3006));
                                                    phi_9100_ = (_e2988 + 1i);
                                                }
                                            }
                                            let _e3021 = local_65;
                                            let _e3023 = local_66;
                                            phi_9103_ = (_e3021 / _e3023);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3028 = global_6.member_22[2u];
                                                let _e3029 = i32(_e3028);
                                                if (_e3029 <= 0i) {
                                                    let _e3033 = clamp(_e2945, _e2957.xy, _e2957.zw);
                                                    let _e3038 = textureSampleCompare(global_8, global_7, vec3<f32>(_e3033.x, _e3033.y, _e2915).xy, _e2915);
                                                    phi_9099_ = _e3038;
                                                    break;
                                                }
                                                let _e3040 = ((_e2945 / _e2948) + vec2<f32>(0.5f, 0.5f));
                                                let _e3041 = floor(_e3040);
                                                let _e3042 = (_e3040 - _e3041);
                                                let _e3044 = (_e3029 == 1i);
                                                if _e3044 {
                                                    let _e3045 = (_e3042 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e3045);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e3045);
                                                    let _e3051 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e3042) / _e3051) - vec2<f32>(1f, 1f));
                                                    let _e3055 = local[1i];
                                                    local_1[1i] = ((_e3042 / _e3055) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3059 = (_e3042 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e3059);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e3059);
                                                    let _e3067 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3042 * 2f)) / _e3067) - vec2<f32>(2f, 2f));
                                                    let _e3072 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e3042) / _e3072);
                                                    let _e3075 = local[2i];
                                                    local_1[2i] = ((_e3042 / _e3075) + vec2<f32>(2f, 2f));
                                                }
                                                let _e3080 = select(3i, 2i, _e3044);
                                                phi_9092_ = 0f;
                                                phi_9089_ = 0i;
                                                loop {
                                                    let _e3082 = phi_9092_;
                                                    let _e3084 = phi_9089_;
                                                    local_67 = _e3082;
                                                    if (_e3084 < _e3080) {
                                                        phi_9098_ = _e3082;
                                                        phi_9095_ = 0i;
                                                        loop {
                                                            let _e3087 = phi_9098_;
                                                            let _e3089 = phi_9095_;
                                                            local_78 = _e3087;
                                                            if (_e3089 < _e3080) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3093 = local_1[_e3089][0u];
                                                                let _e3096 = local_1[_e3084][1u];
                                                                let _e3102 = clamp((_e2948 * ((_e3041 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3093, _e3096))), _e2957.xy, _e2957.zw);
                                                                let _e3105 = local[_e3089][0u];
                                                                let _e3108 = local[_e3084][1u];
                                                                let _e3114 = textureSampleCompare(global_8, global_7, vec3<f32>(_e3102.x, _e3102.y, _e2915).xy, _e2915);
                                                                phi_9098_ = (_e3087 + ((_e3105 * _e3108) * _e3114));
                                                                phi_9095_ = (_e3089 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3471 = local_78;
                                                        phi_9092_ = _e3471;
                                                        phi_9089_ = (_e3084 + 1i);
                                                    }
                                                }
                                                let _e3120 = local_67;
                                                phi_9099_ = (_e3120 * select(0.0069444445f, 0.0625f, _e3044));
                                                break;
                                            }
                                        }
                                        let _e3123 = phi_9099_;
                                        phi_9103_ = _e3123;
                                        break;
                                    }
                                }
                                let _e3125 = phi_9103_;
                                phi_9121_ = _e3125;
                                break;
                            }
                        }
                        let _e3127 = phi_9121_;
                        phi_9201_ = (_e2586 * _e3127);
                    }
                    let _e3130 = phi_9201_;
                    let _e3132 = normalize((_e2565 + _e446));
                    let _e3134 = clamp(dot(_e436, _e2565), 0f, 1f);
                    let _e3136 = clamp(dot(_e436, _e3132), 0f, 1f);
                    let _e3142 = (_e2004 + (_e2041 * pow((1f - clamp(dot(_e446, _e3132), 0f, 1f)), 5f)));
                    let _e3145 = (((_e3136 * _e3136) * _e2046) + 1f);
                    local_76 = (_e2533 + (((((vec3<f32>(1f, 1f, 1f) - _e3142) * _e2002) + ((_e3142 * ((_e2044 / ((3.1415927f * _e3145) * _e3145)) * (0.5f / max(((_e3134 * _e2056) + (_e2036 * sqrt((((_e3134 * _e3134) * _e2053) + _e2044)))), 0.00001f)))) * 3.1415927f)) * _e3134) * _e3130));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3438 = local_76;
                    phi_9203_ = _e3438;
                    phi_9084_ = (_e2535 + bitcast<u32>(1i));
                }
            }
            let _e3482 = local_79;
            phi_9258_ = _e3482;
        }
        let _e3170 = phi_9258_;
        phi_9255_ = _e3170;
    }
    let _e3172 = phi_9255_;
    let _e3175 = global_26.member_1[1u];
    let _e3179 = -(length(_e445));
    let _e3182 = global_6.member_7[3u];
    let _e3188 = global_6.member_9[3u];
    phi_9304_ = (1f - exp((_e3179 * _e3182)));
    if (_e3188 != 0f) {
        let _e3192 = (_e3188 * (_e444 - _e443).y);
        if (abs(_e3192) < 0.0001f) {
            phi_9301_ = (1f - (0.5f * _e3192));
        } else {
            phi_9301_ = ((1f - exp(min(-(_e3192), 60f))) / _e3192);
        }
        let _e3203 = phi_9301_;
        let _e3207 = global_6.member_6[1u];
        let _e3210 = global_6.member_6[3u];
        phi_9304_ = (1f - exp(((_e3179 * (_e3182 * exp(min((-(_e3188) * (_e3207 - _e3210)), 30f)))) * _e3203)));
    }
    let _e3221 = phi_9304_;
    let _e3223 = global_6.member_7;
    let _e3226 = mix(mix(_e3172, _e1207, vec3(_e3175)), _e3223.xyz, vec3(_e3221));
    let _e3229 = global_6.member_33[3u];
    phi_9305_ = _e3226;
    if (_e3229 > 0.5f) {
        phi_9305_ = (_e3226 / (vec3<f32>(1f, 1f, 1f) + _e3226));
    }
    let _e3234 = phi_9305_;
    global_29 = vec4<f32>(_e3234.x, _e3234.y, _e3234.z, _e377);
    let _e3239 = global_31;
    let _e3240 = global_32;
    switch bitcast<i32>(0u) {
        default: {
            if (_e3240.w <= 0f) {
                phi_9397_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_9397_ = (((_e3240.xy / vec2(_e3240.w)) - (_e3239.xy / vec2(_e3239.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e3254 = phi_9397_;
    global_30 = _e3254;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(0) param_1: vec3<f32>, @location(2) param_2: vec2<f32>, @location(1) param_3: vec3<f32>, @location(3) param_4: vec4<f32>, @location(8) param_5: vec4<f32>, @builtin(front_facing) param_6: bool, @location(5) param_7: vec4<f32>, @location(6) param_8: vec4<f32>, @location(7) param_9: vec4<f32>) -> FragmentOutput {
    global_9 = param;
    global_15 = param_1;
    global_21 = param_2;
    global_22 = param_3;
    global_23 = param_4;
    global_25 = param_5;
    global_27 = param_6;
    global_28 = param_7;
    global_31 = param_8;
    global_32 = param_9;
    function_();
    let _e22 = global_29;
    let _e23 = global_30;
    return FragmentOutput(_e22, _e23);
}

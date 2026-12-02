// Generated from mesh_terrain.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 29df79cfcb933ff9
// glsl-fnv1a64: a99dffffb0ba0ac6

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

struct type_44 {
    member: array<vec4<f32>, 1024>,
}

struct type_49 {
    member: array<vec4<u32>, 1024>,
}

struct type_53 {
    member: vec4<f32>,
}

struct type_56 {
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
@group(2) @binding(14) 
var global_10: texture_2d<f32>;
@group(2) @binding(15) 
var global_11: texture_2d<f32>;
@group(2) @binding(23) 
var global_12: sampler;
@group(2) @binding(3) 
var<uniform> global_13: type_44;
var<private> global_14: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_15: type_44;
@group(2) @binding(5) 
var<uniform> global_16: type_44;
@group(2) @binding(6) 
var<uniform> global_17: type_49;
@group(2) @binding(7) 
var<uniform> global_18: type_49;
@group(2) @binding(12) 
var global_19: texture_2d<f32>;
var<private> global_20: vec2<f32>;
var<private> global_21: vec3<f32>;
var<private> global_22: vec4<f32>;
@group(3) @binding(0) 
var<uniform> global_23: type_53;
var<private> global_24: vec4<f32>;
@group(2) @binding(2) 
var<uniform> global_25: type_56;
var<private> global_26: bool;
var<private> global_27: vec4<f32>;
var<private> global_28: vec4<f32>;
var<private> global_29: vec2<f32>;
var<private> global_30: vec4<f32>;
var<private> global_31: vec4<f32>;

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
    var phi_8307_: vec4<f32>;
    var phi_8319_: f32;
    var phi_8316_: vec3<f32>;
    var phi_8312_: vec3<f32>;
    var phi_8308_: i32;
    var phi_8309_: f32;
    var phi_8313_: vec3<f32>;
    var phi_9065_: f32;
    var phi_9064_: vec3<f32>;
    var phi_9062_: vec3<f32>;
    var local_24: f32;
    var local_25: f32;
    var phi_8323_: f32;
    var local_26: vec3<f32>;
    var local_27: vec3<f32>;
    var phi_8329_: vec3<f32>;
    var phi_2469_: bool;
    var phi_8335_: vec3<f32>;
    var phi_8332_: f32;
    var phi_2526_: bool;
    var phi_8480_: vec3<f32>;
    var phi_8336_: i32;
    var phi_3600_: bool;
    var local_28: i32;
    var local_29: i32;
    var phi_8338_: f32;
    var local_30: i32;
    var local_31: i32;
    var phi_3790_: bool;
    var phi_3797_: bool;
    var phi_3804_: bool;
    var local_32: i32;
    var local_33: i32;
    var local_34: i32;
    var local_35: f32;
    var phi_8355_: vec2<f32>;
    var phi_8353_: f32;
    var phi_8352_: f32;
    var phi_8351_: i32;
    var local_36: f32;
    var local_37: f32;
    var phi_8343_: f32;
    var phi_8340_: i32;
    var phi_8349_: f32;
    var phi_8346_: i32;
    var local_38: f32;
    var phi_8350_: f32;
    var phi_8354_: f32;
    var phi_8356_: f32;
    var local_39: i32;
    var local_40: i32;
    var local_41: i32;
    var local_42: bool;
    var phi_8367_: f32;
    var phi_4269_: bool;
    var phi_4276_: bool;
    var phi_4283_: bool;
    var local_43: f32;
    var phi_8385_: vec2<f32>;
    var phi_8383_: f32;
    var phi_8382_: f32;
    var phi_8381_: i32;
    var local_44: f32;
    var local_45: f32;
    var phi_8373_: f32;
    var phi_8370_: i32;
    var phi_8379_: f32;
    var phi_8376_: i32;
    var local_46: f32;
    var phi_8380_: f32;
    var phi_8384_: f32;
    var phi_8386_: f32;
    var phi_8412_: f32;
    var phi_8409_: vec3<f32>;
    var phi_8411_: f32;
    var phi_8408_: vec3<f32>;
    var phi_8414_: vec3<f32>;
    var phi_8413_: f32;
    var phi_8518_: f32;
    var phi_8477_: vec3<f32>;
    var phi_8594_: f32;
    var phi_8773_: vec3<f32>;
    var phi_8772_: i32;
    var local_47: vec3<f32>;
    var phi_8774_: vec3<f32>;
    var phi_8784_: vec3<f32>;
    var phi_8781_: u32;
    var phi_5070_: bool;
    var phi_5077_: bool;
    var phi_5084_: bool;
    var phi_5091_: bool;
    var phi_8952_: vec2<f32>;
    var phi_8950_: f32;
    var phi_8949_: f32;
    var phi_8948_: i32;
    var local_48: f32;
    var local_49: f32;
    var phi_8940_: f32;
    var phi_8937_: i32;
    var phi_8946_: f32;
    var phi_8943_: i32;
    var local_50: f32;
    var phi_8947_: f32;
    var phi_8951_: f32;
    var phi_5163_: bool;
    var phi_8920_: i32;
    var phi_8919_: i32;
    var phi_8917_: f32;
    var phi_8936_: vec2<f32>;
    var phi_8934_: f32;
    var phi_8933_: f32;
    var phi_8932_: i32;
    var local_51: f32;
    var local_52: f32;
    var phi_8924_: f32;
    var phi_8921_: i32;
    var phi_8930_: f32;
    var phi_8927_: i32;
    var local_53: f32;
    var phi_8931_: f32;
    var phi_8935_: f32;
    var phi_8953_: f32;
    var phi_9019_: vec3<f32>;
    var phi_8783_: vec3<f32>;
    var phi_8510_: vec3<f32>;
    var phi_8509_: vec3<f32>;
    var phi_8514_: f32;
    var phi_8513_: f32;
    var phi_8608_: vec3<f32>;
    var phi_8526_: vec3<f32>;
    var phi_8525_: i32;
    var local_54: vec3<f32>;
    var phi_8528_: i32;
    var phi_8529_: i32;
    var phi_8535_: i32;
    var phi_8536_: i32;
    var phi_8571_: vec3<f32>;
    var phi_8559_: vec2<f32>;
    var phi_8543_: vec3<f32>;
    var phi_2956_: bool;
    var phi_8555_: f32;
    var phi_8554_: vec3<f32>;
    var phi_8553_: i32;
    var local_55: vec3<f32>;
    var local_56: f32;
    var phi_8556_: vec3<f32>;
    var phi_8580_: vec3<f32>;
    var phi_8730_: vec3<f32>;
    var phi_8611_: u32;
    var phi_7044_: bool;
    var phi_7051_: bool;
    var phi_7058_: bool;
    var phi_7065_: bool;
    var phi_8647_: vec2<f32>;
    var phi_8645_: f32;
    var phi_8644_: f32;
    var phi_8643_: i32;
    var local_57: f32;
    var local_58: f32;
    var phi_8635_: f32;
    var phi_8632_: i32;
    var phi_8641_: f32;
    var phi_8638_: i32;
    var local_59: f32;
    var phi_8642_: f32;
    var phi_8646_: f32;
    var phi_7137_: bool;
    var phi_8615_: i32;
    var phi_8614_: i32;
    var phi_8612_: f32;
    var phi_8631_: vec2<f32>;
    var phi_8629_: f32;
    var phi_8628_: f32;
    var phi_8627_: i32;
    var local_60: f32;
    var local_61: f32;
    var phi_8619_: f32;
    var phi_8616_: i32;
    var phi_8625_: f32;
    var phi_8622_: i32;
    var local_62: f32;
    var phi_8626_: f32;
    var phi_8630_: f32;
    var phi_8648_: f32;
    var phi_8728_: vec3<f32>;
    var phi_8785_: vec3<f32>;
    var phi_8782_: vec3<f32>;
    var phi_8828_: f32;
    var phi_8831_: f32;
    var phi_8832_: vec3<f32>;
    var phi_8916_: vec2<f32>;
    var local_63: f32;
    var local_64: f32;
    var local_65: vec3<f32>;
    var local_66: f32;
    var local_67: f32;
    var local_68: vec3<f32>;
    var local_69: vec3<f32>;
    var local_70: f32;
    var local_71: f32;
    var local_72: vec3<f32>;

    let _e205 = global_20;
    let _e208 = global.member[0i];
    let _e211 = global.member[1i];
    let _e214 = global.member[2i];
    let _e217 = i32((_e208.x + 0.5f));
    let _e225 = ((_e205 * _e208.z) + vec2(_e208.w));
    let _e226 = textureSampleLevel(global_1, global_2, _e225, 0f);
    local_22 = _e226;
    if (_e217 > 4i) {
        let _e228 = textureSampleLevel(global_3, global_2, _e225, 0f);
        phi_8307_ = _e228;
    } else {
        phi_8307_ = vec4<f32>(0f, 0f, 0f, 0f);
    }
    let _e230 = phi_8307_;
    local_23 = _e230;
    let _e233 = ((_e205 - vec2<f32>(0.5f, 0.5f)) * _e211.xy);
    let _e234 = dpdx(_e233);
    let _e235 = dpdy(_e233);
    phi_8319_ = 0f;
    phi_8316_ = vec3<f32>(0f, 0f, 0f);
    phi_8312_ = vec3<f32>(0f, 0f, 0f);
    phi_8308_ = 0i;
    loop {
        let _e237 = phi_8319_;
        let _e239 = phi_8316_;
        let _e241 = phi_8312_;
        let _e243 = phi_8308_;
        local_24 = _e237;
        local_25 = _e237;
        local_26 = _e241;
        local_27 = _e239;
        if (_e243 < 8i) {
            if (_e243 >= _e217) {
                break;
            }
            if (_e243 < 4i) {
                let _e248 = local_22[_e243];
                phi_8309_ = _e248;
            } else {
                let _e251 = local_23[(_e243 - 4i)];
                phi_8309_ = _e251;
            }
            let _e253 = phi_8309_;
            if (_e253 < 0.001953125f) {
                phi_9065_ = _e237;
                phi_9064_ = _e239;
                phi_9062_ = _e241;
                continue;
            }
            let _e267 = global.member[(3i + (_e243 / 4i))][(_e243 - (i32(floor((f32(_e243) / f32(4i)))) * 4i))];
            let _e269 = (_e234 * _e267);
            let _e270 = (_e235 * _e267);
            let _e283 = clamp((0.5f * log2(max(((max(dot(_e269, _e269), dot(_e270, _e270)) * _e214.w) * _e214.w), 0.00000001f))), 0f, max((log2(_e214.w) - 2f), 0f));
            let _e285 = f32(_e243);
            let _e296 = ((0.5f * exp2(ceil(_e283))) / _e214.w);
            let _e304 = ((vec2<f32>((_e285 - (floor((_e285 / _e214.y)) * _e214.y)), floor((_e285 / _e214.y))) + clamp(fract((_e233 * _e267)), vec2(_e296), vec2((1f - _e296)))) / _e214.yz);
            let _e305 = textureSampleLevel(global_4, global_2, _e304, _e283);
            phi_8313_ = vec3<f32>(0f, 0f, 1f);
            if (((i32((_e208.y + 0.5f)) >> bitcast<u32>(_e243)) & 1i) != 0i) {
                let _e313 = textureSampleLevel(global_5, global_2, _e304, _e283);
                let _e316 = ((_e313.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                let _e319 = (_e316.xy * _e211.z);
                let _e324 = vec3<f32>(_e319.x, _e316.y, _e316.z);
                phi_8313_ = vec3<f32>(_e324.x, _e319.y, _e324.z);
            }
            let _e331 = phi_8313_;
            phi_9065_ = (_e237 + _e253);
            phi_9064_ = (_e239 + (_e331 * _e253));
            phi_9062_ = (_e241 + (_e305.xyz * _e253));
            continue;
        } else {
            break;
        }
        continuing {
            let _e336 = phi_9065_;
            let _e338 = phi_9064_;
            let _e340 = phi_9062_;
            phi_8319_ = _e336;
            phi_8316_ = _e338;
            phi_8312_ = _e340;
            phi_8308_ = (_e243 + 1i);
        }
    }
    let _e343 = local_24;
    let _e344 = (_e343 > 0f);
    if _e344 {
        let _e346 = local_25;
        phi_8323_ = (1f / _e346);
    } else {
        phi_8323_ = 0f;
    }
    let _e349 = phi_8323_;
    let _e351 = local_26;
    if _e344 {
        let _e354 = local_27;
        phi_8329_ = (_e354 * _e349);
    } else {
        phi_8329_ = vec3<f32>(0f, 0f, 1f);
    }
    let _e357 = phi_8329_;
    let _e360 = global_22;
    let _e363 = (_e360.xyz * max((_e351 * _e349), vec3<f32>(0f, 0f, 0f)));
    let _e365 = global_22[3u];
    let _e368 = global_23.member[1u];
    if (_e368 > 0.5f) {
        let _e372 = global_23.member[2u];
        if (1f < _e372) {
            discard;
        }
    }
    let _e374 = global_21;
    let _e375 = normalize(_e374);
    let _e376 = global_24;
    let _e377 = _e376.xyz;
    let _e380 = (_e377 - (_e375 * dot(_e375, _e377)));
    let _e382 = (dot(_e380, _e380) > 0.000000000001f);
    phi_2469_ = _e382;
    if _e382 {
        phi_2469_ = (dot(_e357, _e357) > 0.000000000001f);
    }
    let _e386 = phi_2469_;
    phi_8335_ = _e375;
    if _e386 {
        let _e387 = normalize(_e380);
        let _e390 = global_24[3u];
        let _e394 = normalize(_e357);
        phi_8335_ = normalize((((_e387 * _e394.x) + ((cross(_e375, _e387) * select(1f, -1f, (_e390 < 0f))) * _e394.y)) + (_e375 * _e394.z)));
    }
    let _e405 = phi_8335_;
    let _e408 = global_25.member_5[3u];
    let _e409 = (_e408 > 0.5f);
    if _e409 {
        let _e412 = global_25.member_1[2u];
        phi_8332_ = clamp(_e412, 0f, 1f);
    } else {
        phi_8332_ = 0f;
    }
    let _e415 = phi_8332_;
    phi_2526_ = _e409;
    if _e409 {
        let _e416 = global_26;
        phi_2526_ = !(_e416);
    }
    let _e419 = phi_2526_;
    phi_8480_ = _e405;
    if (_e419 && (_e415 <= 0f)) {
        phi_8480_ = -(_e405);
    }
    let _e424 = phi_8480_;
    let _e426 = global_6.member_4;
    let _e428 = normalize(_e426.xyz);
    let _e430 = global_6.member_6;
    let _e431 = _e430.xyz;
    let _e432 = global_14;
    let _e433 = (_e431 - _e432);
    let _e434 = normalize(_e433);
    let _e436 = normalize((_e428 + _e434));
    let _e437 = global_26;
    let _e439 = (_e375 * select(-1f, 1f, _e437));
    let _e441 = global_27[0u];
    let _e442 = (_e441 > 0.5f);
    let _e445 = global_6.member_5[3u];
    phi_8518_ = 1f;
    phi_8477_ = _e363;
    if ((_e445 > 0.5f) && _e442) {
        switch bitcast<i32>(0u) {
            default: {
                let _e451 = global_6.member_21[0u];
                let _e452 = i32(_e451);
                let _e454 = global_6.member_20;
                let _e459 = global_6.member_20[3u];
                let _e460 = (dot(_e454.xyz, _e432) + _e459);
                phi_8336_ = 0i;
                loop {
                    let _e462 = phi_8336_;
                    local_28 = _e462;
                    local_29 = _e462;
                    local_30 = _e462;
                    local_31 = _e462;
                    local_32 = _e462;
                    local_33 = _e462;
                    local_34 = _e462;
                    local_39 = _e462;
                    local_40 = _e462;
                    local_41 = _e462;
                    let _e464 = (_e462 < (_e452 - 1i));
                    phi_3600_ = _e464;
                    if _e464 {
                        let _e467 = global_6.member_16[_e462];
                        phi_3600_ = (_e460 > _e467);
                    }
                    let _e470 = phi_3600_;
                    if _e470 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_8336_ = (_e462 + 1i);
                    }
                }
                let _e474 = local_28;
                let _e476 = global_6.member_16[_e474];
                if (_e460 > _e476) {
                    phi_8414_ = vec3<f32>(1f, 1f, 1f);
                    phi_8413_ = 1f;
                    break;
                }
                let _e478 = dot(_e439, _e428);
                let _e482 = sqrt(max((1f - (_e478 * _e478)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e486 = global_6.member_25[2u];
                        let _e487 = (_e486 <= 0f);
                        local_35 = _e486;
                        local_42 = _e487;
                        local_43 = _e486;
                        if _e487 {
                            let _e490 = global_6.member_22[2u];
                            phi_8338_ = _e490;
                            break;
                        }
                        let _e493 = global_6.member_14[0i];
                        let _e496 = local_29;
                        let _e498 = global_6.member_14[_e496];
                        let _e518 = global_6.member_25[3u];
                        phi_8338_ = max((_e518 * (length(vec3<f32>(_e498[0].x, _e498[1].x, _e498[2].x)) / length(vec3<f32>(_e493[0].x, _e493[1].x, _e493[2].x)))), min(_e518, 1f));
                        break;
                    }
                }
                let _e523 = phi_8338_;
                let _e526 = local_30;
                let _e528 = global_6.member_18[_e526];
                let _e533 = (_e432 + (_e439 * (_e528 * (1f + (_e523 * _e482)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e537 = local_31;
                        let _e539 = global_6.member_14[_e537];
                        let _e544 = (_e539 * vec4<f32>(_e533.x, _e533.y, _e533.z, 1f));
                        let _e546 = (_e544.x < 0f);
                        phi_3790_ = _e546;
                        if !(_e546) {
                            phi_3790_ = (_e544.x > 1f);
                        }
                        let _e550 = phi_3790_;
                        phi_3797_ = _e550;
                        if !(_e550) {
                            phi_3797_ = (_e544.y < 0f);
                        }
                        let _e555 = phi_3797_;
                        phi_3804_ = _e555;
                        if !(_e555) {
                            phi_3804_ = (_e544.y > 1f);
                        }
                        let _e560 = phi_3804_;
                        if _e560 {
                            phi_8356_ = 1f;
                            break;
                        }
                        let _e562 = local_32;
                        let _e566 = local_33;
                        let _e572 = global_6.member_23;
                        let _e573 = _e572.xy;
                        let _e574 = (vec2<f32>(f32((_e562 & 1i)), f32((_e566 >> bitcast<u32>(1i)))) * _e573);
                        let _e579 = local_34;
                        let _e581 = global_6.member_19[_e579];
                        let _e582 = (min(_e544.z, 1f) - _e581);
                        let _e585 = (_e574 + (_e544.xy * _e573));
                        let _e587 = global_6.member_22;
                        let _e588 = _e587.xy;
                        let _e589 = (_e588 * 0.5f);
                        let _e590 = (_e574 + _e589);
                        let _e592 = ((_e574 + _e573) - _e589);
                        let _e597 = vec4<f32>(_e590.x, _e590.y, _e592.x, _e592.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e600 = local_35;
                                let _e601 = i32(_e600);
                                if (_e601 > 0i) {
                                    let _e604 = global_9;
                                    let _e610 = (fract((52.982918f * fract(dot(_e604.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_8355_ = vec2<f32>(cos(_e610), sin(_e610));
                                    phi_8353_ = 0f;
                                    phi_8352_ = 0f;
                                    phi_8351_ = 0i;
                                    loop {
                                        let _e617 = phi_8355_;
                                        let _e619 = phi_8353_;
                                        let _e621 = phi_8352_;
                                        let _e623 = phi_8351_;
                                        local_36 = _e621;
                                        local_37 = _e619;
                                        if (_e623 < _e601) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e627 = ((f32(_e623) + 0.5f) * (1f / f32(_e601)));
                                            let _e631 = (1f - (0.5f * _e627));
                                            let _e636 = clamp((_e585 + ((_e617 * sqrt(_e627)) * (_e588 * _e523))), _e597.xy, _e597.zw);
                                            let _e641 = textureSampleCompare(global_8, global_7, vec3<f32>(_e636.x, _e636.y, _e582).xy, _e582);
                                            phi_8355_ = vec2<f32>(((_e617.x * -0.7373688f) - (_e617.y * 0.6754903f)), ((_e617.x * 0.6754903f) + (_e617.y * -0.7373688f)));
                                            phi_8353_ = (_e619 + _e631);
                                            phi_8352_ = (_e621 + (_e631 * _e641));
                                            phi_8351_ = (_e623 + 1i);
                                        }
                                    }
                                    let _e656 = local_36;
                                    let _e658 = local_37;
                                    phi_8354_ = (_e656 / _e658);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e663 = global_6.member_22[2u];
                                        let _e664 = i32(_e663);
                                        if (_e664 <= 0i) {
                                            let _e668 = clamp(_e585, _e597.xy, _e597.zw);
                                            let _e673 = textureSampleCompare(global_8, global_7, vec3<f32>(_e668.x, _e668.y, _e582).xy, _e582);
                                            phi_8350_ = _e673;
                                            break;
                                        }
                                        let _e675 = ((_e585 / _e588) + vec2<f32>(0.5f, 0.5f));
                                        let _e676 = floor(_e675);
                                        let _e677 = (_e675 - _e676);
                                        let _e679 = (_e664 == 1i);
                                        if _e679 {
                                            let _e680 = (_e677 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e680);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e680);
                                            let _e686 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e677) / _e686) - vec2<f32>(1f, 1f));
                                            let _e690 = local_18[1i];
                                            local_19[1i] = ((_e677 / _e690) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e694 = (_e677 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e694);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e694);
                                            let _e702 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e677 * 2f)) / _e702) - vec2<f32>(2f, 2f));
                                            let _e707 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e677) / _e707);
                                            let _e710 = local_18[2i];
                                            local_19[2i] = ((_e677 / _e710) + vec2<f32>(2f, 2f));
                                        }
                                        let _e715 = select(3i, 2i, _e679);
                                        phi_8343_ = 0f;
                                        phi_8340_ = 0i;
                                        loop {
                                            let _e717 = phi_8343_;
                                            let _e719 = phi_8340_;
                                            local_38 = _e717;
                                            if (_e719 < _e715) {
                                                phi_8349_ = _e717;
                                                phi_8346_ = 0i;
                                                loop {
                                                    let _e722 = phi_8349_;
                                                    let _e724 = phi_8346_;
                                                    local_63 = _e722;
                                                    if (_e724 < _e715) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e728 = local_19[_e724][0u];
                                                        let _e731 = local_19[_e719][1u];
                                                        let _e737 = clamp((_e588 * ((_e676 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e728, _e731))), _e597.xy, _e597.zw);
                                                        let _e740 = local_18[_e724][0u];
                                                        let _e743 = local_18[_e719][1u];
                                                        let _e749 = textureSampleCompare(global_8, global_7, vec3<f32>(_e737.x, _e737.y, _e582).xy, _e582);
                                                        phi_8349_ = (_e722 + ((_e740 * _e743) * _e749));
                                                        phi_8346_ = (_e724 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3141 = local_63;
                                                phi_8343_ = _e3141;
                                                phi_8340_ = (_e719 + 1i);
                                            }
                                        }
                                        let _e755 = local_38;
                                        phi_8350_ = (_e755 * select(0.0069444445f, 0.0625f, _e679));
                                        break;
                                    }
                                }
                                let _e758 = phi_8350_;
                                phi_8354_ = _e758;
                                break;
                            }
                        }
                        let _e760 = phi_8354_;
                        phi_8356_ = _e760;
                        break;
                    }
                }
                let _e762 = phi_8356_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e764 = local_39;
                let _e766 = local_20[_e764];
                let _e769 = local_40;
                let _e771 = global_6.member_17[_e769];
                phi_8411_ = _e762;
                phi_8408_ = _e766;
                if (_e460 > _e771) {
                    let _e775 = ((_e460 - _e771) / (_e476 - _e771));
                    let _e777 = local_41;
                    let _e778 = (_e777 + 1i);
                    if (_e778 < _e452) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e782 = local_42;
                                if _e782 {
                                    let _e785 = global_6.member_22[2u];
                                    phi_8367_ = _e785;
                                    break;
                                }
                                let _e788 = global_6.member_14[0i];
                                let _e791 = global_6.member_14[_e778];
                                let _e811 = global_6.member_25[3u];
                                phi_8367_ = max((_e811 * (length(vec3<f32>(_e791[0].x, _e791[1].x, _e791[2].x)) / length(vec3<f32>(_e788[0].x, _e788[1].x, _e788[2].x)))), min(_e811, 1f));
                                break;
                            }
                        }
                        let _e816 = phi_8367_;
                        let _e819 = global_6.member_18[_e778];
                        let _e824 = (_e432 + (_e439 * (_e819 * (1f + (_e816 * _e482)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e828 = global_6.member_14[_e778];
                                let _e833 = (_e828 * vec4<f32>(_e824.x, _e824.y, _e824.z, 1f));
                                let _e835 = (_e833.x < 0f);
                                phi_4269_ = _e835;
                                if !(_e835) {
                                    phi_4269_ = (_e833.x > 1f);
                                }
                                let _e839 = phi_4269_;
                                phi_4276_ = _e839;
                                if !(_e839) {
                                    phi_4276_ = (_e833.y < 0f);
                                }
                                let _e844 = phi_4276_;
                                phi_4283_ = _e844;
                                if !(_e844) {
                                    phi_4283_ = (_e833.y > 1f);
                                }
                                let _e849 = phi_4283_;
                                if _e849 {
                                    phi_8386_ = 1f;
                                    break;
                                }
                                let _e857 = global_6.member_23;
                                let _e858 = _e857.xy;
                                let _e859 = (vec2<f32>(f32((_e778 & 1i)), f32((_e778 >> bitcast<u32>(1i)))) * _e858);
                                let _e864 = global_6.member_19[_e778];
                                let _e865 = (min(_e833.z, 1f) - _e864);
                                let _e868 = (_e859 + (_e833.xy * _e858));
                                let _e870 = global_6.member_22;
                                let _e871 = _e870.xy;
                                let _e872 = (_e871 * 0.5f);
                                let _e873 = (_e859 + _e872);
                                let _e875 = ((_e859 + _e858) - _e872);
                                let _e880 = vec4<f32>(_e873.x, _e873.y, _e875.x, _e875.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e883 = local_43;
                                        let _e884 = i32(_e883);
                                        if (_e884 > 0i) {
                                            let _e887 = global_9;
                                            let _e893 = (fract((52.982918f * fract(dot(_e887.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_8385_ = vec2<f32>(cos(_e893), sin(_e893));
                                            phi_8383_ = 0f;
                                            phi_8382_ = 0f;
                                            phi_8381_ = 0i;
                                            loop {
                                                let _e900 = phi_8385_;
                                                let _e902 = phi_8383_;
                                                let _e904 = phi_8382_;
                                                let _e906 = phi_8381_;
                                                local_44 = _e904;
                                                local_45 = _e902;
                                                if (_e906 < _e884) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e910 = ((f32(_e906) + 0.5f) * (1f / f32(_e884)));
                                                    let _e914 = (1f - (0.5f * _e910));
                                                    let _e919 = clamp((_e868 + ((_e900 * sqrt(_e910)) * (_e871 * _e816))), _e880.xy, _e880.zw);
                                                    let _e924 = textureSampleCompare(global_8, global_7, vec3<f32>(_e919.x, _e919.y, _e865).xy, _e865);
                                                    phi_8385_ = vec2<f32>(((_e900.x * -0.7373688f) - (_e900.y * 0.6754903f)), ((_e900.x * 0.6754903f) + (_e900.y * -0.7373688f)));
                                                    phi_8383_ = (_e902 + _e914);
                                                    phi_8382_ = (_e904 + (_e914 * _e924));
                                                    phi_8381_ = (_e906 + 1i);
                                                }
                                            }
                                            let _e939 = local_44;
                                            let _e941 = local_45;
                                            phi_8384_ = (_e939 / _e941);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e946 = global_6.member_22[2u];
                                                let _e947 = i32(_e946);
                                                if (_e947 <= 0i) {
                                                    let _e951 = clamp(_e868, _e880.xy, _e880.zw);
                                                    let _e956 = textureSampleCompare(global_8, global_7, vec3<f32>(_e951.x, _e951.y, _e865).xy, _e865);
                                                    phi_8380_ = _e956;
                                                    break;
                                                }
                                                let _e958 = ((_e868 / _e871) + vec2<f32>(0.5f, 0.5f));
                                                let _e959 = floor(_e958);
                                                let _e960 = (_e958 - _e959);
                                                let _e962 = (_e947 == 1i);
                                                if _e962 {
                                                    let _e963 = (_e960 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e963);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e963);
                                                    let _e969 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e960) / _e969) - vec2<f32>(1f, 1f));
                                                    let _e973 = local_16[1i];
                                                    local_17[1i] = ((_e960 / _e973) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e977 = (_e960 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e977);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e977);
                                                    let _e985 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e960 * 2f)) / _e985) - vec2<f32>(2f, 2f));
                                                    let _e990 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e960) / _e990);
                                                    let _e993 = local_16[2i];
                                                    local_17[2i] = ((_e960 / _e993) + vec2<f32>(2f, 2f));
                                                }
                                                let _e998 = select(3i, 2i, _e962);
                                                phi_8373_ = 0f;
                                                phi_8370_ = 0i;
                                                loop {
                                                    let _e1000 = phi_8373_;
                                                    let _e1002 = phi_8370_;
                                                    local_46 = _e1000;
                                                    if (_e1002 < _e998) {
                                                        phi_8379_ = _e1000;
                                                        phi_8376_ = 0i;
                                                        loop {
                                                            let _e1005 = phi_8379_;
                                                            let _e1007 = phi_8376_;
                                                            local_64 = _e1005;
                                                            if (_e1007 < _e998) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1011 = local_17[_e1007][0u];
                                                                let _e1014 = local_17[_e1002][1u];
                                                                let _e1020 = clamp((_e871 * ((_e959 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1011, _e1014))), _e880.xy, _e880.zw);
                                                                let _e1023 = local_16[_e1007][0u];
                                                                let _e1026 = local_16[_e1002][1u];
                                                                let _e1032 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1020.x, _e1020.y, _e865).xy, _e865);
                                                                phi_8379_ = (_e1005 + ((_e1023 * _e1026) * _e1032));
                                                                phi_8376_ = (_e1007 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3166 = local_64;
                                                        phi_8373_ = _e3166;
                                                        phi_8370_ = (_e1002 + 1i);
                                                    }
                                                }
                                                let _e1038 = local_46;
                                                phi_8380_ = (_e1038 * select(0.0069444445f, 0.0625f, _e962));
                                                break;
                                            }
                                        }
                                        let _e1041 = phi_8380_;
                                        phi_8384_ = _e1041;
                                        break;
                                    }
                                }
                                let _e1043 = phi_8384_;
                                phi_8386_ = _e1043;
                                break;
                            }
                        }
                        let _e1045 = phi_8386_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1048 = local_21[_e778];
                        phi_8412_ = mix(_e762, _e1045, _e775);
                        phi_8409_ = mix(_e766, _e1048, vec3(_e775));
                    } else {
                        phi_8412_ = mix(_e762, 1f, _e775);
                        phi_8409_ = _e766;
                    }
                    let _e1053 = phi_8412_;
                    let _e1055 = phi_8409_;
                    phi_8411_ = _e1053;
                    phi_8408_ = _e1055;
                }
                let _e1057 = phi_8411_;
                let _e1059 = phi_8408_;
                let _e1062 = global_6.member_22[3u];
                phi_8414_ = select(vec3<f32>(1f, 1f, 1f), _e1059, vec3((_e1062 > 0.5f)));
                phi_8413_ = _e1057;
                break;
            }
        }
        let _e1067 = phi_8414_;
        let _e1069 = phi_8413_;
        phi_8518_ = _e1069;
        phi_8477_ = (_e363 * _e1067);
    }
    let _e1072 = phi_8518_;
    let _e1074 = phi_8477_;
    let _e1076 = global_6.member_5;
    let _e1080 = global_6.member_4[3u];
    let _e1081 = (_e1076.xyz * _e1080);
    let _e1083 = global_24[3u];
    let _e1084 = abs(_e1083);
    phi_8594_ = 1f;
    if (_e1084 > 0f) {
        phi_8594_ = min(_e1084, 1f);
    }
    let _e1088 = phi_8594_;
    if !(_e409) {
        let _e1090 = dot(_e424, _e428);
        let _e1097 = global_25.member_1[3u];
        let _e1101 = global_25.member_1[2u];
        let _e1108 = global_6.member_29[0u];
        if (_e1108 > 0.5f) {
            let _e1111 = global_6.member_29;
            let _e1118 = ((_e1111.z * _e424.x) - (_e1111.w * _e424.z));
            let _e1122 = ((_e1111.w * _e424.x) + (_e1111.z * _e424.z));
            let _e1126 = (1.092548f * _e1118);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e424.y), (0.488603f * _e1122), (0.488603f * _e1118), (_e1126 * _e424.y), ((1.092548f * _e424.y) * _e1122), (0.315392f * (((3f * _e1122) * _e1122) - 1f)), (_e1126 * _e1122), (0.546274f * ((_e1118 * _e1118) - (_e424.y * _e424.y))));
            phi_8773_ = vec3<f32>(0f, 0f, 0f);
            phi_8772_ = 0i;
            loop {
                let _e1141 = phi_8773_;
                let _e1143 = phi_8772_;
                local_47 = _e1141;
                if (_e1143 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1147 = textureLoad(global_10, (vec2<i32>(496i, 256i) + vec2<i32>(_e1143, 0i)), 0i);
                    let _e1150 = local_15[_e1143];
                    phi_8773_ = (_e1141 + (_e1147.xyz * _e1150));
                    phi_8772_ = (_e1143 + 1i);
                }
            }
            let _e1155 = local_47;
            let _e1159 = global_6.member_29[1u];
            phi_8774_ = (max(_e1155, vec3<f32>(0f, 0f, 0f)) * _e1159);
        } else {
            let _e1162 = global_6.member_9;
            let _e1165 = global_6.member_8;
            let _e1174 = global_6.member_8[3u];
            phi_8774_ = (mix(_e1162.xyz, _e1165.xyz, vec3(((_e424.y * 0.5f) + 0.5f))) * _e1174);
        }
        let _e1177 = phi_8774_;
        let _e1183 = ((_e1074 * ((_e1177 * _e1088) + ((_e1081 * max(_e1090, 0f)) * _e1072))) + ((_e1081 * ((pow(max(dot(_e424, _e436), 0f), _e1097) * _e1101) * step(0f, _e1090))) * _e1072));
        let _e1186 = global_6.member_13[3u];
        phi_8783_ = _e1183;
        if (_e1186 > 0.5f) {
            let _e1189 = global_6.member_11;
            let _e1194 = global_6.member_11[3u];
            let _e1196 = global_9;
            let _e1197 = _e1196.xy;
            let _e1199 = global_6.member_12;
            let _e1204 = global_6.member_13;
            let _e1207 = clamp(floor((_e1197 * _e1199.xy)), vec2<f32>(0f, 0f), (_e1204.xy - vec2<f32>(1f, 1f)));
            let _e1212 = global_6.member_12[2u];
            let _e1216 = global_6.member_12[3u];
            let _e1221 = global_6.member_13[2u];
            let _e1226 = global_6.member_13[1u];
            let _e1232 = global_6.member_13[0u];
            let _e1236 = u32(((((clamp(floor(((log2(max((dot(_e1189.xyz, _e432) + _e1194), 0.000001f)) * _e1212) + _e1216)), 0f, (_e1221 - 1f)) * _e1226) + _e1207.y) * _e1232) + _e1207.x));
            let _e1243 = global_17.member[(_e1236 >> bitcast<u32>(2i))][(_e1236 & 3u)];
            let _e1244 = (_e1243 & 65535u);
            phi_8784_ = _e1183;
            phi_8781_ = _e1244;
            loop {
                let _e1248 = phi_8784_;
                let _e1250 = phi_8781_;
                local_68 = _e1248;
                if (_e1250 < (_e1244 + (_e1243 >> bitcast<u32>(16i)))) {
                    let _e1253 = (_e1250 / 3u);
                    let _e1260 = global_18.member[(_e1253 >> bitcast<u32>(2i))][(_e1253 & 3u)];
                    let _e1266 = ((_e1260 >> bitcast<u32>(((_e1250 - (_e1253 * 3u)) * 10u))) & 1023u);
                    let _e1269 = global_13.member[_e1266];
                    let _e1271 = (_e1269.xyz - _e432);
                    let _e1272 = dot(_e1271, _e1271);
                    let _e1274 = (_e1272 * _e1269.w);
                    let _e1277 = clamp((1f - (_e1274 * _e1274)), 0f, 1f);
                    let _e1280 = (_e1271 * inverseSqrt(max(_e1272, 0.00000001f)));
                    let _e1283 = global_15.member[_e1266];
                    let _e1286 = global_16.member[_e1266];
                    let _e1294 = clamp(((dot(-(_e1280), _e1286.xyz) * _e1283.w) + _e1286.w), 0f, 1f);
                    let _e1301 = (_e1283.xyz * ((((_e1277 * _e1277) * _e1294) * _e1294) / max(_e1272, 0.0001f)));
                    phi_9019_ = _e1301;
                    if _e442 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1305 = global_6.member_21[2u];
                                let _e1306 = u32(_e1305);
                                if (_e1266 < _e1306) {
                                    let _e1310 = global_6.member_26[_e1266];
                                    let _e1313 = global_6.member_15[_e1266];
                                    let _e1322 = (_e1310.z * max((_e1313 * vec4<f32>(_e432.x, _e432.y, _e432.z, 1f)).w, 0f));
                                    let _e1325 = global_6.member_25[0u];
                                    let _e1331 = global_6.member_25[1u];
                                    let _e1334 = ((_e432 + (_e439 * (_e1322 * _e1325))) + (_e1280 * (_e1322 * _e1331)));
                                    let _e1339 = (_e1313 * vec4<f32>(_e1334.x, _e1334.y, _e1334.z, 1f));
                                    if (_e1339.w <= 0f) {
                                        phi_8953_ = 1f;
                                        break;
                                    }
                                    let _e1344 = (_e1339.xyz / vec3(_e1339.w));
                                    let _e1346 = (_e1344.x < 0f);
                                    phi_5070_ = _e1346;
                                    if !(_e1346) {
                                        phi_5070_ = (_e1344.x > 1f);
                                    }
                                    let _e1350 = phi_5070_;
                                    phi_5077_ = _e1350;
                                    if !(_e1350) {
                                        phi_5077_ = (_e1344.y < 0f);
                                    }
                                    let _e1355 = phi_5077_;
                                    phi_5084_ = _e1355;
                                    if !(_e1355) {
                                        phi_5084_ = (_e1344.y > 1f);
                                    }
                                    let _e1360 = phi_5084_;
                                    phi_5091_ = _e1360;
                                    if !(_e1360) {
                                        phi_5091_ = (_e1344.z > 1f);
                                    }
                                    let _e1365 = phi_5091_;
                                    if _e1365 {
                                        phi_8953_ = 1f;
                                        break;
                                    }
                                    let _e1368 = _e1310.xy;
                                    let _e1370 = global_6.member_23;
                                    let _e1371 = _e1370.zw;
                                    let _e1374 = global_6.member_25[3u];
                                    let _e1376 = (_e1368 + (_e1344.xy * _e1371));
                                    let _e1378 = global_6.member_22;
                                    let _e1379 = _e1378.xy;
                                    let _e1380 = (_e1379 * 0.5f);
                                    let _e1381 = (_e1368 + _e1380);
                                    let _e1383 = ((_e1368 + _e1371) - _e1380);
                                    let _e1388 = vec4<f32>(_e1381.x, _e1381.y, _e1383.x, _e1383.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e1392 = global_6.member_25[2u];
                                            let _e1393 = i32(_e1392);
                                            if (_e1393 > 0i) {
                                                let _e1400 = (fract((52.982918f * fract(dot(_e1197, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_8952_ = vec2<f32>(cos(_e1400), sin(_e1400));
                                                phi_8950_ = 0f;
                                                phi_8949_ = 0f;
                                                phi_8948_ = 0i;
                                                loop {
                                                    let _e1407 = phi_8952_;
                                                    let _e1409 = phi_8950_;
                                                    let _e1411 = phi_8949_;
                                                    let _e1413 = phi_8948_;
                                                    local_48 = _e1411;
                                                    local_49 = _e1409;
                                                    if (_e1413 < _e1393) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1417 = ((f32(_e1413) + 0.5f) * (1f / f32(_e1393)));
                                                        let _e1421 = (1f - (0.5f * _e1417));
                                                        let _e1426 = clamp((_e1376 + ((_e1407 * sqrt(_e1417)) * (_e1379 * _e1374))), _e1388.xy, _e1388.zw);
                                                        let _e1431 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1426.x, _e1426.y, _e1344.z).xy, _e1344.z);
                                                        phi_8952_ = vec2<f32>(((_e1407.x * -0.7373688f) - (_e1407.y * 0.6754903f)), ((_e1407.x * 0.6754903f) + (_e1407.y * -0.7373688f)));
                                                        phi_8950_ = (_e1409 + _e1421);
                                                        phi_8949_ = (_e1411 + (_e1421 * _e1431));
                                                        phi_8948_ = (_e1413 + 1i);
                                                    }
                                                }
                                                let _e1446 = local_48;
                                                let _e1448 = local_49;
                                                phi_8951_ = (_e1446 / _e1448);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e1453 = global_6.member_22[2u];
                                                    let _e1454 = i32(_e1453);
                                                    if (_e1454 <= 0i) {
                                                        let _e1458 = clamp(_e1376, _e1388.xy, _e1388.zw);
                                                        let _e1463 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1458.x, _e1458.y, _e1344.z).xy, _e1344.z);
                                                        phi_8947_ = _e1463;
                                                        break;
                                                    }
                                                    let _e1465 = ((_e1376 / _e1379) + vec2<f32>(0.5f, 0.5f));
                                                    let _e1466 = floor(_e1465);
                                                    let _e1467 = (_e1465 - _e1466);
                                                    let _e1469 = (_e1454 == 1i);
                                                    if _e1469 {
                                                        let _e1470 = (_e1467 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e1470);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e1470);
                                                        let _e1476 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e1467) / _e1476) - vec2<f32>(1f, 1f));
                                                        let _e1480 = local_11[1i];
                                                        local_12[1i] = ((_e1467 / _e1480) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e1484 = (_e1467 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e1484);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e1484);
                                                        let _e1492 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e1467 * 2f)) / _e1492) - vec2<f32>(2f, 2f));
                                                        let _e1497 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e1467) / _e1497);
                                                        let _e1500 = local_11[2i];
                                                        local_12[2i] = ((_e1467 / _e1500) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e1505 = select(3i, 2i, _e1469);
                                                    phi_8940_ = 0f;
                                                    phi_8937_ = 0i;
                                                    loop {
                                                        let _e1507 = phi_8940_;
                                                        let _e1509 = phi_8937_;
                                                        local_50 = _e1507;
                                                        if (_e1509 < _e1505) {
                                                            phi_8946_ = _e1507;
                                                            phi_8943_ = 0i;
                                                            loop {
                                                                let _e1512 = phi_8946_;
                                                                let _e1514 = phi_8943_;
                                                                local_66 = _e1512;
                                                                if (_e1514 < _e1505) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e1518 = local_12[_e1514][0u];
                                                                    let _e1521 = local_12[_e1509][1u];
                                                                    let _e1527 = clamp((_e1379 * ((_e1466 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1518, _e1521))), _e1388.xy, _e1388.zw);
                                                                    let _e1530 = local_11[_e1514][0u];
                                                                    let _e1533 = local_11[_e1509][1u];
                                                                    let _e1539 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1527.x, _e1527.y, _e1344.z).xy, _e1344.z);
                                                                    phi_8946_ = (_e1512 + ((_e1530 * _e1533) * _e1539));
                                                                    phi_8943_ = (_e1514 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3203 = local_66;
                                                            phi_8940_ = _e3203;
                                                            phi_8937_ = (_e1509 + 1i);
                                                        }
                                                    }
                                                    let _e1545 = local_50;
                                                    phi_8947_ = (_e1545 * select(0.0069444445f, 0.0625f, _e1469));
                                                    break;
                                                }
                                            }
                                            let _e1548 = phi_8947_;
                                            phi_8951_ = _e1548;
                                            break;
                                        }
                                    }
                                    let _e1550 = phi_8951_;
                                    phi_8953_ = _e1550;
                                    break;
                                }
                                let _e1551 = (_e1266 - _e1306);
                                let _e1554 = global_6.member_21[3u];
                                if (_e1551 >= u32(_e1554)) {
                                    phi_8953_ = 1f;
                                    break;
                                }
                                let _e1559 = global_6.member_27[_e1551];
                                let _e1562 = global_6.member_28[_e1551];
                                let _e1564 = _e1559.xyz;
                                let _e1567 = (_e1559.w * length((_e432 - _e1564)));
                                let _e1570 = global_6.member_25[0u];
                                let _e1576 = global_6.member_25[1u];
                                let _e1580 = (((_e432 + (_e439 * (_e1567 * _e1570))) + (_e1280 * (_e1567 * _e1576))) - _e1564);
                                let _e1581 = abs(_e1580);
                                let _e1584 = (_e1581.x >= _e1581.y);
                                phi_5163_ = _e1584;
                                if _e1584 {
                                    phi_5163_ = (_e1581.x >= _e1581.z);
                                }
                                let _e1588 = phi_5163_;
                                if _e1588 {
                                    phi_8919_ = select(1i, 0i, (_e1580.x > 0f));
                                    phi_8917_ = _e1581.x;
                                } else {
                                    let _e1593 = (_e1581.y >= _e1581.z);
                                    if _e1593 {
                                        phi_8920_ = select(3i, 2i, (_e1580.y > 0f));
                                    } else {
                                        phi_8920_ = select(5i, 4i, (_e1580.z > 0f));
                                    }
                                    let _e1601 = phi_8920_;
                                    phi_8919_ = _e1601;
                                    phi_8917_ = select(_e1581.z, _e1581.y, _e1593);
                                }
                                let _e1604 = phi_8919_;
                                let _e1606 = phi_8917_;
                                if (_e1606 <= 0f) {
                                    phi_8953_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e1609 = local_13[_e1604];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e1612 = local_14[_e1604];
                                let _e1617 = global_6.member_24[2u];
                                let _e1620 = (vec2<f32>(dot(_e1580, _e1609), dot(_e1580, _e1612)) / vec2((_e1606 * _e1617)));
                                let _e1624 = (_e1562.z + (_e1562.w / _e1606));
                                if (_e1624 > 1f) {
                                    phi_8953_ = 1f;
                                    break;
                                }
                                let _e1639 = global_6.member_24;
                                let _e1640 = _e1639.xy;
                                let _e1642 = (_e1562.xy + (vec2<f32>(f32((_e1604 - (i32(floor((f32(_e1604) / f32(3i)))) * 3i))), f32((_e1604 / 3i))) * _e1640));
                                let _e1652 = global_6.member_25[3u];
                                let _e1654 = (_e1642 + (vec2<f32>((0.5f + (0.5f * _e1620.x)), (0.5f - (0.5f * _e1620.y))) * _e1640));
                                let _e1656 = global_6.member_22;
                                let _e1657 = _e1656.xy;
                                let _e1658 = (_e1657 * 0.5f);
                                let _e1659 = (_e1642 + _e1658);
                                let _e1661 = ((_e1642 + _e1640) - _e1658);
                                let _e1666 = vec4<f32>(_e1659.x, _e1659.y, _e1661.x, _e1661.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1670 = global_6.member_25[2u];
                                        let _e1671 = i32(_e1670);
                                        if (_e1671 > 0i) {
                                            let _e1678 = (fract((52.982918f * fract(dot(_e1197, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_8936_ = vec2<f32>(cos(_e1678), sin(_e1678));
                                            phi_8934_ = 0f;
                                            phi_8933_ = 0f;
                                            phi_8932_ = 0i;
                                            loop {
                                                let _e1685 = phi_8936_;
                                                let _e1687 = phi_8934_;
                                                let _e1689 = phi_8933_;
                                                let _e1691 = phi_8932_;
                                                local_51 = _e1689;
                                                local_52 = _e1687;
                                                if (_e1691 < _e1671) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1695 = ((f32(_e1691) + 0.5f) * (1f / f32(_e1671)));
                                                    let _e1699 = (1f - (0.5f * _e1695));
                                                    let _e1704 = clamp((_e1654 + ((_e1685 * sqrt(_e1695)) * (_e1657 * _e1652))), _e1666.xy, _e1666.zw);
                                                    let _e1709 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1704.x, _e1704.y, _e1624).xy, _e1624);
                                                    phi_8936_ = vec2<f32>(((_e1685.x * -0.7373688f) - (_e1685.y * 0.6754903f)), ((_e1685.x * 0.6754903f) + (_e1685.y * -0.7373688f)));
                                                    phi_8934_ = (_e1687 + _e1699);
                                                    phi_8933_ = (_e1689 + (_e1699 * _e1709));
                                                    phi_8932_ = (_e1691 + 1i);
                                                }
                                            }
                                            let _e1724 = local_51;
                                            let _e1726 = local_52;
                                            phi_8935_ = (_e1724 / _e1726);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1731 = global_6.member_22[2u];
                                                let _e1732 = i32(_e1731);
                                                if (_e1732 <= 0i) {
                                                    let _e1736 = clamp(_e1654, _e1666.xy, _e1666.zw);
                                                    let _e1741 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1736.x, _e1736.y, _e1624).xy, _e1624);
                                                    phi_8931_ = _e1741;
                                                    break;
                                                }
                                                let _e1743 = ((_e1654 / _e1657) + vec2<f32>(0.5f, 0.5f));
                                                let _e1744 = floor(_e1743);
                                                let _e1745 = (_e1743 - _e1744);
                                                let _e1747 = (_e1732 == 1i);
                                                if _e1747 {
                                                    let _e1748 = (_e1745 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e1748);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e1748);
                                                    let _e1754 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e1745) / _e1754) - vec2<f32>(1f, 1f));
                                                    let _e1758 = local_9[1i];
                                                    local_10[1i] = ((_e1745 / _e1758) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1762 = (_e1745 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e1762);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e1762);
                                                    let _e1770 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e1745 * 2f)) / _e1770) - vec2<f32>(2f, 2f));
                                                    let _e1775 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e1745) / _e1775);
                                                    let _e1778 = local_9[2i];
                                                    local_10[2i] = ((_e1745 / _e1778) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1783 = select(3i, 2i, _e1747);
                                                phi_8924_ = 0f;
                                                phi_8921_ = 0i;
                                                loop {
                                                    let _e1785 = phi_8924_;
                                                    let _e1787 = phi_8921_;
                                                    local_53 = _e1785;
                                                    if (_e1787 < _e1783) {
                                                        phi_8930_ = _e1785;
                                                        phi_8927_ = 0i;
                                                        loop {
                                                            let _e1790 = phi_8930_;
                                                            let _e1792 = phi_8927_;
                                                            local_67 = _e1790;
                                                            if (_e1792 < _e1783) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1796 = local_10[_e1792][0u];
                                                                let _e1799 = local_10[_e1787][1u];
                                                                let _e1805 = clamp((_e1657 * ((_e1744 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1796, _e1799))), _e1666.xy, _e1666.zw);
                                                                let _e1808 = local_9[_e1792][0u];
                                                                let _e1811 = local_9[_e1787][1u];
                                                                let _e1817 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1805.x, _e1805.y, _e1624).xy, _e1624);
                                                                phi_8930_ = (_e1790 + ((_e1808 * _e1811) * _e1817));
                                                                phi_8927_ = (_e1792 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3222 = local_67;
                                                        phi_8924_ = _e3222;
                                                        phi_8921_ = (_e1787 + 1i);
                                                    }
                                                }
                                                let _e1823 = local_53;
                                                phi_8931_ = (_e1823 * select(0.0069444445f, 0.0625f, _e1747));
                                                break;
                                            }
                                        }
                                        let _e1826 = phi_8931_;
                                        phi_8935_ = _e1826;
                                        break;
                                    }
                                }
                                let _e1828 = phi_8935_;
                                phi_8953_ = _e1828;
                                break;
                            }
                        }
                        let _e1830 = phi_8953_;
                        phi_9019_ = (_e1301 * _e1830);
                    }
                    let _e1833 = phi_9019_;
                    let _e1834 = dot(_e424, _e1280);
                    local_65 = (_e1248 + (((_e1074 * max(_e1834, 0f)) * _e1833) + (_e1833 * ((pow(max(dot(_e424, normalize((_e1280 + _e434))), 0f), _e1097) * _e1101) * step(0f, _e1834)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3189 = local_65;
                    phi_8784_ = _e3189;
                    phi_8781_ = (_e1250 + bitcast<u32>(1i));
                }
            }
            let _e3233 = local_68;
            phi_8783_ = _e3233;
        }
        let _e1852 = phi_8783_;
        phi_8782_ = _e1852;
    } else {
        let _e1853 = clamp(_e214.x, 0f, 1f);
        let _e1854 = clamp(_e211.w, 0.045f, 1f);
        let _e1855 = (_e1854 * _e1854);
        let _e1857 = (_e1074 * (1f - _e1853));
        let _e1859 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1074, vec3(_e1853));
        let _e1860 = (_e415 > 0f);
        phi_8509_ = _e424;
        if _e1860 {
            let _e1861 = dpdx(_e432);
            let _e1862 = dpdy(_e432);
            let _e1863 = cross(_e1861, _e1862);
            phi_8510_ = _e424;
            if (dot(_e1863, _e1863) > 0.00000000000000000001f) {
                phi_8510_ = normalize(((normalize(_e1863) * select(1f, -1f, (dot(_e1863, _e434) < 0f))) + (_e424 - _e375)));
            }
            let _e1875 = phi_8510_;
            phi_8509_ = _e1875;
        }
        let _e1877 = phi_8509_;
        let _e1879 = max(dot(_e1877, _e434), 0.0001f);
        let _e1882 = dot(_e1877, _e428);
        let _e1883 = clamp(_e1882, 0f, 1f);
        let _e1885 = clamp(dot(_e1877, _e436), 0f, 1f);
        let _e1887 = clamp(dot(_e434, _e436), 0f, 1f);
        phi_8514_ = _e1879;
        phi_8513_ = _e1887;
        if _e1860 {
            phi_8514_ = max(_e1879, 0.5f);
            phi_8513_ = max(_e1887, 0.5f);
        }
        let _e1891 = phi_8514_;
        let _e1893 = phi_8513_;
        let _e1896 = (vec3<f32>(1f, 1f, 1f) - _e1859);
        let _e1898 = (_e1859 + (_e1896 * pow((1f - _e1893), 5f)));
        let _e1899 = (_e1855 * _e1855);
        let _e1901 = (_e1899 - 1f);
        let _e1903 = (((_e1885 * _e1885) * _e1901) + 1f);
        let _e1908 = (1f - _e1899);
        let _e1911 = sqrt((((_e1891 * _e1891) * _e1908) + _e1899));
        let _e1930 = ((((((vec3<f32>(1f, 1f, 1f) - _e1898) * _e1857) * clamp(dot(_e424, _e428), 0f, 1f)) + (((_e1898 * ((_e1899 / ((3.1415927f * _e1903) * _e1903)) * (0.5f / max(((_e1883 * _e1911) + (_e1891 * sqrt((((_e1883 * _e1883) * _e1908) + _e1899)))), 0.00001f)))) * 3.1415927f) * _e1883)) * _e1081) * _e1072);
        phi_8608_ = _e1930;
        if _e1860 {
            phi_8608_ = (_e1930 + (((((_e1857 * _e1081) * _e1072) * _e415) * clamp(-(_e1882), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e434), _e428), 0f, 1f), 3f)))));
        }
        let _e1946 = phi_8608_;
        let _e1949 = global_6.member_29[0u];
        if (_e1949 > 0.5f) {
            let _e1955 = textureSample(global_11, global_12, (((vec2<f32>(_e1891, _e1854) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e1958 = global_6.member_29;
            let _e1965 = ((_e1958.z * _e424.x) - (_e1958.w * _e424.z));
            let _e1969 = ((_e1958.w * _e424.x) + (_e1958.z * _e424.z));
            let _e1973 = (1.092548f * _e1965);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e424.y), (0.488603f * _e1969), (0.488603f * _e1965), (_e1973 * _e424.y), ((1.092548f * _e424.y) * _e1969), (0.315392f * (((3f * _e1969) * _e1969) - 1f)), (_e1973 * _e1969), (0.546274f * ((_e1965 * _e1965) - (_e424.y * _e424.y))));
            phi_8526_ = vec3<f32>(0f, 0f, 0f);
            phi_8525_ = 0i;
            loop {
                let _e1988 = phi_8526_;
                let _e1990 = phi_8525_;
                local_54 = _e1988;
                if (_e1990 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1994 = textureLoad(global_10, (vec2<i32>(496i, 256i) + vec2<i32>(_e1990, 0i)), 0i);
                    let _e1997 = local_8[_e1990];
                    phi_8526_ = (_e1988 + (_e1994.xyz * _e1997));
                    phi_8525_ = (_e1990 + 1i);
                }
            }
            let _e2002 = local_54;
            let _e2006 = global_6.member_29[1u];
            let _e2009 = reflect(-(_e434), _e1877);
            let _e2026 = vec2<f32>(((atan2(((_e1958.z * _e2009.x) - (_e1958.w * _e2009.z)), -(((_e1958.w * _e2009.x) + (_e1958.z * _e2009.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2009.y, -1f, 1f)) * 0.31830987f));
            let _e2027 = (_e1854 * 5f);
            let _e2029 = min(i32(_e2027), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2031 = local_6[_e2029];
            let _e2035 = ((_e2026 * vec2<f32>(_e2031.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2036 = floor(_e2035);
            let _e2037 = (_e2035 - _e2036);
            let _e2039 = i32(_e2036.x);
            let _e2041 = i32(_e2036.y);
            phi_8528_ = _e2039;
            if (_e2039 < 0i) {
                phi_8528_ = (_e2039 + _e2031.z);
            }
            let _e2046 = phi_8528_;
            phi_8529_ = _e2046;
            if (_e2046 >= _e2031.z) {
                phi_8529_ = (_e2046 - _e2031.z);
            }
            let _e2051 = phi_8529_;
            let _e2052 = (_e2051 + 1i);
            let _e2054 = select(_e2052, 0i, (_e2052 == _e2031.z));
            let _e2058 = min((_e2041 + 1i), (_e2031.w - 1i));
            let _e2059 = max(_e2041, 0i);
            let _e2060 = _e2031.xy;
            let _e2063 = textureLoad(global_10, (_e2060 + vec2<i32>(_e2051, _e2059)), 0i);
            let _e2067 = textureLoad(global_10, (_e2060 + vec2<i32>(_e2054, _e2059)), 0i);
            let _e2071 = textureLoad(global_10, (_e2060 + vec2<i32>(_e2051, _e2058)), 0i);
            let _e2075 = textureLoad(global_10, (_e2060 + vec2<i32>(_e2054, _e2058)), 0i);
            let _e2078 = vec3(_e2037.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2086 = local_7[(_e2029 + 1i)];
            let _e2090 = ((_e2026 * vec2<f32>(_e2086.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2091 = floor(_e2090);
            let _e2092 = (_e2090 - _e2091);
            let _e2094 = i32(_e2091.x);
            let _e2096 = i32(_e2091.y);
            phi_8535_ = _e2094;
            if (_e2094 < 0i) {
                phi_8535_ = (_e2094 + _e2086.z);
            }
            let _e2101 = phi_8535_;
            phi_8536_ = _e2101;
            if (_e2101 >= _e2086.z) {
                phi_8536_ = (_e2101 - _e2086.z);
            }
            let _e2106 = phi_8536_;
            let _e2107 = (_e2106 + 1i);
            let _e2109 = select(_e2107, 0i, (_e2107 == _e2086.z));
            let _e2113 = min((_e2096 + 1i), (_e2086.w - 1i));
            let _e2114 = max(_e2096, 0i);
            let _e2115 = _e2086.xy;
            let _e2118 = textureLoad(global_10, (_e2115 + vec2<i32>(_e2106, _e2114)), 0i);
            let _e2122 = textureLoad(global_10, (_e2115 + vec2<i32>(_e2109, _e2114)), 0i);
            let _e2126 = textureLoad(global_10, (_e2115 + vec2<i32>(_e2106, _e2113)), 0i);
            let _e2130 = textureLoad(global_10, (_e2115 + vec2<i32>(_e2109, _e2113)), 0i);
            let _e2133 = vec3(_e2092.x);
            phi_8571_ = (max(_e2002, vec3<f32>(0f, 0f, 0f)) * _e2006);
            phi_8559_ = _e1955.xy;
            phi_8543_ = (mix(mix(mix(_e2063.xyz, _e2067.xyz, _e2078), mix(_e2071.xyz, _e2075.xyz, _e2078), vec3(_e2037.y)), mix(mix(_e2118.xyz, _e2122.xyz, _e2133), mix(_e2126.xyz, _e2130.xyz, _e2133), vec3(_e2092.y)), vec3((_e2027 - f32(_e2029)))) * _e2006);
        } else {
            let _e2145 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e1854) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e2158 = global_6.member_9;
            let _e2159 = _e2158.xyz;
            let _e2161 = global_6.member_8;
            let _e2162 = _e2161.xyz;
            let _e2170 = global_6.member_8[3u];
            let _e2171 = (mix(_e2159, _e2162, vec3(((_e424.y * 0.5f) + 0.5f))) * _e2170);
            phi_8571_ = _e2171;
            phi_8559_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e2145.x * _e2145.x), exp2((-9.28f * _e1891))) * _e2145.x) + _e2145.y)) + _e2145.zw);
            phi_8543_ = mix((mix(_e2159, _e2162, vec3(((reflect(-(_e434), _e1877).y * 0.5f) + 0.5f))) * _e2170), _e2171, vec3(_e1854));
        }
        let _e2183 = phi_8571_;
        let _e2185 = phi_8559_;
        let _e2187 = phi_8543_;
        let _e2190 = global_25.member_6[3u];
        let _e2191 = (_e2190 > 0.5f);
        phi_2956_ = _e2191;
        if _e2191 {
            let _e2194 = global_6.member_33[2u];
            phi_2956_ = (_e2194 > 0.5f);
        }
        let _e2197 = phi_2956_;
        phi_8580_ = _e2187;
        if _e2197 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2200 = global_6.member_31;
                    let _e2201 = _e2200.xyz;
                    let _e2204 = global_6.member_33[0u];
                    let _e2209 = global_6.member_31[3u];
                    let _e2218 = global_6.member_32[1u];
                    let _e2224 = global_6.member_32[0u];
                    let _e2227 = (((_e2224 * (1f - smoothstep((_e2204 * 0.5f), _e2204, abs((dot(_e2201, _e432) - _e2209))))) * smoothstep(0.5f, 0.9f, dot(_e439, _e2201))) * (1f - smoothstep((_e2218 * 0.5f), _e2218, _e1854)));
                    if (_e2227 <= 0f) {
                        phi_8556_ = _e2187;
                        break;
                    }
                    let _e2234 = global_6.member_32[3u];
                    let _e2236 = (_e432 + ((_e424 - (_e2201 * dot(_e424, _e2201))) * _e2234));
                    let _e2238 = global_6.member_30;
                    let _e2243 = (_e2238 * vec4<f32>(_e2236.x, _e2236.y, _e2236.z, 1f));
                    let _e2255 = global_6.member_32[2u];
                    phi_8555_ = 0f;
                    phi_8554_ = vec3<f32>(0f, 0f, 0f);
                    phi_8553_ = 0i;
                    loop {
                        let _e2258 = phi_8555_;
                        let _e2260 = phi_8554_;
                        let _e2262 = phi_8553_;
                        local_55 = _e2260;
                        local_56 = _e2258;
                        if (_e2262 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e2264 = f32(_e2262);
                            let _e2269 = (_e2264 * 2.3999631f);
                            let _e2273 = global_6.member_33[1u];
                            let _e2278 = ((((vec2<f32>(_e2243.x, -(_e2243.y)) / vec2(_e2243.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e2269) * _e2273), sin(_e2269)) * (sqrt(((_e2264 + 0.5f) * 0.083333336f)) * (_e2255 * _e1854))));
                            let _e2280 = min(_e2278, (vec2<f32>(1f, 1f) - _e2278));
                            let _e2284 = smoothstep(0f, 0.04f, min(_e2280.x, _e2280.y));
                            let _e2286 = textureSampleLevel(global_19, global_2, clamp(_e2278, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e2287 = _e2286.xyz;
                            phi_8555_ = (_e2258 + (_e2286.w * _e2284));
                            phi_8554_ = (_e2260 + ((_e2287 / (vec3<f32>(1f, 1f, 1f) - min(_e2287, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e2284));
                            phi_8553_ = (_e2262 + 1i);
                        }
                    }
                    let _e2298 = local_55;
                    let _e2301 = local_56;
                    phi_8556_ = mix(_e2187, ((_e2298 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e2187 * (1f - (_e2301 * 0.083333336f)))), vec3(_e2227));
                    break;
                }
            }
            let _e2309 = phi_8556_;
            phi_8580_ = _e2309;
        }
        let _e2311 = phi_8580_;
        let _e2316 = ((_e1859 * _e2185.x) + vec3(_e2185.y));
        let _e2323 = (_e1946 + (((((vec3<f32>(1f, 1f, 1f) - _e2316) * _e1857) * _e2183) + (_e2316 * _e2311)) * _e1088));
        let _e2326 = global_6.member_13[3u];
        phi_8785_ = _e2323;
        if (_e2326 > 0.5f) {
            let _e2329 = global_6.member_11;
            let _e2334 = global_6.member_11[3u];
            let _e2336 = global_9;
            let _e2337 = _e2336.xy;
            let _e2339 = global_6.member_12;
            let _e2344 = global_6.member_13;
            let _e2347 = clamp(floor((_e2337 * _e2339.xy)), vec2<f32>(0f, 0f), (_e2344.xy - vec2<f32>(1f, 1f)));
            let _e2352 = global_6.member_12[2u];
            let _e2356 = global_6.member_12[3u];
            let _e2361 = global_6.member_13[2u];
            let _e2366 = global_6.member_13[1u];
            let _e2372 = global_6.member_13[0u];
            let _e2376 = u32(((((clamp(floor(((log2(max((dot(_e2329.xyz, _e432) + _e2334), 0.000001f)) * _e2352) + _e2356)), 0f, (_e2361 - 1f)) * _e2366) + _e2347.y) * _e2372) + _e2347.x));
            let _e2383 = global_17.member[(_e2376 >> bitcast<u32>(2i))][(_e2376 & 3u)];
            let _e2384 = (_e2383 & 65535u);
            phi_8730_ = _e2323;
            phi_8611_ = _e2384;
            loop {
                let _e2388 = phi_8730_;
                let _e2390 = phi_8611_;
                local_72 = _e2388;
                if (_e2390 < (_e2384 + (_e2383 >> bitcast<u32>(16i)))) {
                    let _e2393 = (_e2390 / 3u);
                    let _e2400 = global_18.member[(_e2393 >> bitcast<u32>(2i))][(_e2393 & 3u)];
                    let _e2406 = ((_e2400 >> bitcast<u32>(((_e2390 - (_e2393 * 3u)) * 10u))) & 1023u);
                    let _e2409 = global_13.member[_e2406];
                    let _e2411 = (_e2409.xyz - _e432);
                    let _e2412 = dot(_e2411, _e2411);
                    let _e2414 = (_e2412 * _e2409.w);
                    let _e2417 = clamp((1f - (_e2414 * _e2414)), 0f, 1f);
                    let _e2420 = (_e2411 * inverseSqrt(max(_e2412, 0.00000001f)));
                    let _e2423 = global_15.member[_e2406];
                    let _e2426 = global_16.member[_e2406];
                    let _e2434 = clamp(((dot(-(_e2420), _e2426.xyz) * _e2423.w) + _e2426.w), 0f, 1f);
                    let _e2441 = (_e2423.xyz * ((((_e2417 * _e2417) * _e2434) * _e2434) / max(_e2412, 0.0001f)));
                    phi_8728_ = _e2441;
                    if _e442 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2445 = global_6.member_21[2u];
                                let _e2446 = u32(_e2445);
                                if (_e2406 < _e2446) {
                                    let _e2450 = global_6.member_26[_e2406];
                                    let _e2453 = global_6.member_15[_e2406];
                                    let _e2462 = (_e2450.z * max((_e2453 * vec4<f32>(_e432.x, _e432.y, _e432.z, 1f)).w, 0f));
                                    let _e2465 = global_6.member_25[0u];
                                    let _e2471 = global_6.member_25[1u];
                                    let _e2474 = ((_e432 + (_e439 * (_e2462 * _e2465))) + (_e2420 * (_e2462 * _e2471)));
                                    let _e2479 = (_e2453 * vec4<f32>(_e2474.x, _e2474.y, _e2474.z, 1f));
                                    if (_e2479.w <= 0f) {
                                        phi_8648_ = 1f;
                                        break;
                                    }
                                    let _e2484 = (_e2479.xyz / vec3(_e2479.w));
                                    let _e2486 = (_e2484.x < 0f);
                                    phi_7044_ = _e2486;
                                    if !(_e2486) {
                                        phi_7044_ = (_e2484.x > 1f);
                                    }
                                    let _e2490 = phi_7044_;
                                    phi_7051_ = _e2490;
                                    if !(_e2490) {
                                        phi_7051_ = (_e2484.y < 0f);
                                    }
                                    let _e2495 = phi_7051_;
                                    phi_7058_ = _e2495;
                                    if !(_e2495) {
                                        phi_7058_ = (_e2484.y > 1f);
                                    }
                                    let _e2500 = phi_7058_;
                                    phi_7065_ = _e2500;
                                    if !(_e2500) {
                                        phi_7065_ = (_e2484.z > 1f);
                                    }
                                    let _e2505 = phi_7065_;
                                    if _e2505 {
                                        phi_8648_ = 1f;
                                        break;
                                    }
                                    let _e2508 = _e2450.xy;
                                    let _e2510 = global_6.member_23;
                                    let _e2511 = _e2510.zw;
                                    let _e2514 = global_6.member_25[3u];
                                    let _e2516 = (_e2508 + (_e2484.xy * _e2511));
                                    let _e2518 = global_6.member_22;
                                    let _e2519 = _e2518.xy;
                                    let _e2520 = (_e2519 * 0.5f);
                                    let _e2521 = (_e2508 + _e2520);
                                    let _e2523 = ((_e2508 + _e2511) - _e2520);
                                    let _e2528 = vec4<f32>(_e2521.x, _e2521.y, _e2523.x, _e2523.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2532 = global_6.member_25[2u];
                                            let _e2533 = i32(_e2532);
                                            if (_e2533 > 0i) {
                                                let _e2540 = (fract((52.982918f * fract(dot(_e2337, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_8647_ = vec2<f32>(cos(_e2540), sin(_e2540));
                                                phi_8645_ = 0f;
                                                phi_8644_ = 0f;
                                                phi_8643_ = 0i;
                                                loop {
                                                    let _e2547 = phi_8647_;
                                                    let _e2549 = phi_8645_;
                                                    let _e2551 = phi_8644_;
                                                    let _e2553 = phi_8643_;
                                                    local_57 = _e2551;
                                                    local_58 = _e2549;
                                                    if (_e2553 < _e2533) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2557 = ((f32(_e2553) + 0.5f) * (1f / f32(_e2533)));
                                                        let _e2561 = (1f - (0.5f * _e2557));
                                                        let _e2566 = clamp((_e2516 + ((_e2547 * sqrt(_e2557)) * (_e2519 * _e2514))), _e2528.xy, _e2528.zw);
                                                        let _e2571 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2566.x, _e2566.y, _e2484.z).xy, _e2484.z);
                                                        phi_8647_ = vec2<f32>(((_e2547.x * -0.7373688f) - (_e2547.y * 0.6754903f)), ((_e2547.x * 0.6754903f) + (_e2547.y * -0.7373688f)));
                                                        phi_8645_ = (_e2549 + _e2561);
                                                        phi_8644_ = (_e2551 + (_e2561 * _e2571));
                                                        phi_8643_ = (_e2553 + 1i);
                                                    }
                                                }
                                                let _e2586 = local_57;
                                                let _e2588 = local_58;
                                                phi_8646_ = (_e2586 / _e2588);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2593 = global_6.member_22[2u];
                                                    let _e2594 = i32(_e2593);
                                                    if (_e2594 <= 0i) {
                                                        let _e2598 = clamp(_e2516, _e2528.xy, _e2528.zw);
                                                        let _e2603 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2598.x, _e2598.y, _e2484.z).xy, _e2484.z);
                                                        phi_8642_ = _e2603;
                                                        break;
                                                    }
                                                    let _e2605 = ((_e2516 / _e2519) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2606 = floor(_e2605);
                                                    let _e2607 = (_e2605 - _e2606);
                                                    let _e2609 = (_e2594 == 1i);
                                                    if _e2609 {
                                                        let _e2610 = (_e2607 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e2610);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e2610);
                                                        let _e2616 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e2607) / _e2616) - vec2<f32>(1f, 1f));
                                                        let _e2620 = local_2[1i];
                                                        local_3[1i] = ((_e2607 / _e2620) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2624 = (_e2607 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e2624);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e2624);
                                                        let _e2632 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e2607 * 2f)) / _e2632) - vec2<f32>(2f, 2f));
                                                        let _e2637 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e2607) / _e2637);
                                                        let _e2640 = local_2[2i];
                                                        local_3[2i] = ((_e2607 / _e2640) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2645 = select(3i, 2i, _e2609);
                                                    phi_8635_ = 0f;
                                                    phi_8632_ = 0i;
                                                    loop {
                                                        let _e2647 = phi_8635_;
                                                        let _e2649 = phi_8632_;
                                                        local_59 = _e2647;
                                                        if (_e2649 < _e2645) {
                                                            phi_8641_ = _e2647;
                                                            phi_8638_ = 0i;
                                                            loop {
                                                                let _e2652 = phi_8641_;
                                                                let _e2654 = phi_8638_;
                                                                local_70 = _e2652;
                                                                if (_e2654 < _e2645) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2658 = local_3[_e2654][0u];
                                                                    let _e2661 = local_3[_e2649][1u];
                                                                    let _e2667 = clamp((_e2519 * ((_e2606 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2658, _e2661))), _e2528.xy, _e2528.zw);
                                                                    let _e2670 = local_2[_e2654][0u];
                                                                    let _e2673 = local_2[_e2649][1u];
                                                                    let _e2679 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2667.x, _e2667.y, _e2484.z).xy, _e2484.z);
                                                                    phi_8641_ = (_e2652 + ((_e2670 * _e2673) * _e2679));
                                                                    phi_8638_ = (_e2654 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3273 = local_70;
                                                            phi_8635_ = _e3273;
                                                            phi_8632_ = (_e2649 + 1i);
                                                        }
                                                    }
                                                    let _e2685 = local_59;
                                                    phi_8642_ = (_e2685 * select(0.0069444445f, 0.0625f, _e2609));
                                                    break;
                                                }
                                            }
                                            let _e2688 = phi_8642_;
                                            phi_8646_ = _e2688;
                                            break;
                                        }
                                    }
                                    let _e2690 = phi_8646_;
                                    phi_8648_ = _e2690;
                                    break;
                                }
                                let _e2691 = (_e2406 - _e2446);
                                let _e2694 = global_6.member_21[3u];
                                if (_e2691 >= u32(_e2694)) {
                                    phi_8648_ = 1f;
                                    break;
                                }
                                let _e2699 = global_6.member_27[_e2691];
                                let _e2702 = global_6.member_28[_e2691];
                                let _e2704 = _e2699.xyz;
                                let _e2707 = (_e2699.w * length((_e432 - _e2704)));
                                let _e2710 = global_6.member_25[0u];
                                let _e2716 = global_6.member_25[1u];
                                let _e2720 = (((_e432 + (_e439 * (_e2707 * _e2710))) + (_e2420 * (_e2707 * _e2716))) - _e2704);
                                let _e2721 = abs(_e2720);
                                let _e2724 = (_e2721.x >= _e2721.y);
                                phi_7137_ = _e2724;
                                if _e2724 {
                                    phi_7137_ = (_e2721.x >= _e2721.z);
                                }
                                let _e2728 = phi_7137_;
                                if _e2728 {
                                    phi_8614_ = select(1i, 0i, (_e2720.x > 0f));
                                    phi_8612_ = _e2721.x;
                                } else {
                                    let _e2733 = (_e2721.y >= _e2721.z);
                                    if _e2733 {
                                        phi_8615_ = select(3i, 2i, (_e2720.y > 0f));
                                    } else {
                                        phi_8615_ = select(5i, 4i, (_e2720.z > 0f));
                                    }
                                    let _e2741 = phi_8615_;
                                    phi_8614_ = _e2741;
                                    phi_8612_ = select(_e2721.z, _e2721.y, _e2733);
                                }
                                let _e2744 = phi_8614_;
                                let _e2746 = phi_8612_;
                                if (_e2746 <= 0f) {
                                    phi_8648_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2749 = local_4[_e2744];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2752 = local_5[_e2744];
                                let _e2757 = global_6.member_24[2u];
                                let _e2760 = (vec2<f32>(dot(_e2720, _e2749), dot(_e2720, _e2752)) / vec2((_e2746 * _e2757)));
                                let _e2764 = (_e2702.z + (_e2702.w / _e2746));
                                if (_e2764 > 1f) {
                                    phi_8648_ = 1f;
                                    break;
                                }
                                let _e2779 = global_6.member_24;
                                let _e2780 = _e2779.xy;
                                let _e2782 = (_e2702.xy + (vec2<f32>(f32((_e2744 - (i32(floor((f32(_e2744) / f32(3i)))) * 3i))), f32((_e2744 / 3i))) * _e2780));
                                let _e2792 = global_6.member_25[3u];
                                let _e2794 = (_e2782 + (vec2<f32>((0.5f + (0.5f * _e2760.x)), (0.5f - (0.5f * _e2760.y))) * _e2780));
                                let _e2796 = global_6.member_22;
                                let _e2797 = _e2796.xy;
                                let _e2798 = (_e2797 * 0.5f);
                                let _e2799 = (_e2782 + _e2798);
                                let _e2801 = ((_e2782 + _e2780) - _e2798);
                                let _e2806 = vec4<f32>(_e2799.x, _e2799.y, _e2801.x, _e2801.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2810 = global_6.member_25[2u];
                                        let _e2811 = i32(_e2810);
                                        if (_e2811 > 0i) {
                                            let _e2818 = (fract((52.982918f * fract(dot(_e2337, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_8631_ = vec2<f32>(cos(_e2818), sin(_e2818));
                                            phi_8629_ = 0f;
                                            phi_8628_ = 0f;
                                            phi_8627_ = 0i;
                                            loop {
                                                let _e2825 = phi_8631_;
                                                let _e2827 = phi_8629_;
                                                let _e2829 = phi_8628_;
                                                let _e2831 = phi_8627_;
                                                local_60 = _e2829;
                                                local_61 = _e2827;
                                                if (_e2831 < _e2811) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2835 = ((f32(_e2831) + 0.5f) * (1f / f32(_e2811)));
                                                    let _e2839 = (1f - (0.5f * _e2835));
                                                    let _e2844 = clamp((_e2794 + ((_e2825 * sqrt(_e2835)) * (_e2797 * _e2792))), _e2806.xy, _e2806.zw);
                                                    let _e2849 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2844.x, _e2844.y, _e2764).xy, _e2764);
                                                    phi_8631_ = vec2<f32>(((_e2825.x * -0.7373688f) - (_e2825.y * 0.6754903f)), ((_e2825.x * 0.6754903f) + (_e2825.y * -0.7373688f)));
                                                    phi_8629_ = (_e2827 + _e2839);
                                                    phi_8628_ = (_e2829 + (_e2839 * _e2849));
                                                    phi_8627_ = (_e2831 + 1i);
                                                }
                                            }
                                            let _e2864 = local_60;
                                            let _e2866 = local_61;
                                            phi_8630_ = (_e2864 / _e2866);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2871 = global_6.member_22[2u];
                                                let _e2872 = i32(_e2871);
                                                if (_e2872 <= 0i) {
                                                    let _e2876 = clamp(_e2794, _e2806.xy, _e2806.zw);
                                                    let _e2881 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2876.x, _e2876.y, _e2764).xy, _e2764);
                                                    phi_8626_ = _e2881;
                                                    break;
                                                }
                                                let _e2883 = ((_e2794 / _e2797) + vec2<f32>(0.5f, 0.5f));
                                                let _e2884 = floor(_e2883);
                                                let _e2885 = (_e2883 - _e2884);
                                                let _e2887 = (_e2872 == 1i);
                                                if _e2887 {
                                                    let _e2888 = (_e2885 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e2888);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e2888);
                                                    let _e2894 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e2885) / _e2894) - vec2<f32>(1f, 1f));
                                                    let _e2898 = local[1i];
                                                    local_1[1i] = ((_e2885 / _e2898) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2902 = (_e2885 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e2902);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e2902);
                                                    let _e2910 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e2885 * 2f)) / _e2910) - vec2<f32>(2f, 2f));
                                                    let _e2915 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e2885) / _e2915);
                                                    let _e2918 = local[2i];
                                                    local_1[2i] = ((_e2885 / _e2918) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2923 = select(3i, 2i, _e2887);
                                                phi_8619_ = 0f;
                                                phi_8616_ = 0i;
                                                loop {
                                                    let _e2925 = phi_8619_;
                                                    let _e2927 = phi_8616_;
                                                    local_62 = _e2925;
                                                    if (_e2927 < _e2923) {
                                                        phi_8625_ = _e2925;
                                                        phi_8622_ = 0i;
                                                        loop {
                                                            let _e2930 = phi_8625_;
                                                            let _e2932 = phi_8622_;
                                                            local_71 = _e2930;
                                                            if (_e2932 < _e2923) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2936 = local_1[_e2932][0u];
                                                                let _e2939 = local_1[_e2927][1u];
                                                                let _e2945 = clamp((_e2797 * ((_e2884 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2936, _e2939))), _e2806.xy, _e2806.zw);
                                                                let _e2948 = local[_e2932][0u];
                                                                let _e2951 = local[_e2927][1u];
                                                                let _e2957 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2945.x, _e2945.y, _e2764).xy, _e2764);
                                                                phi_8625_ = (_e2930 + ((_e2948 * _e2951) * _e2957));
                                                                phi_8622_ = (_e2932 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3292 = local_71;
                                                        phi_8619_ = _e3292;
                                                        phi_8616_ = (_e2927 + 1i);
                                                    }
                                                }
                                                let _e2963 = local_62;
                                                phi_8626_ = (_e2963 * select(0.0069444445f, 0.0625f, _e2887));
                                                break;
                                            }
                                        }
                                        let _e2966 = phi_8626_;
                                        phi_8630_ = _e2966;
                                        break;
                                    }
                                }
                                let _e2968 = phi_8630_;
                                phi_8648_ = _e2968;
                                break;
                            }
                        }
                        let _e2970 = phi_8648_;
                        phi_8728_ = (_e2441 * _e2970);
                    }
                    let _e2973 = phi_8728_;
                    let _e2975 = normalize((_e2420 + _e434));
                    let _e2977 = clamp(dot(_e424, _e2420), 0f, 1f);
                    let _e2979 = clamp(dot(_e424, _e2975), 0f, 1f);
                    let _e2985 = (_e1859 + (_e1896 * pow((1f - clamp(dot(_e434, _e2975), 0f, 1f)), 5f)));
                    let _e2988 = (((_e2979 * _e2979) * _e1901) + 1f);
                    local_69 = (_e2388 + (((((vec3<f32>(1f, 1f, 1f) - _e2985) * _e1857) + ((_e2985 * ((_e1899 / ((3.1415927f * _e2988) * _e2988)) * (0.5f / max(((_e2977 * _e1911) + (_e1891 * sqrt((((_e2977 * _e2977) * _e1908) + _e1899)))), 0.00001f)))) * 3.1415927f)) * _e2977) * _e2973));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3259 = local_69;
                    phi_8730_ = _e3259;
                    phi_8611_ = (_e2390 + bitcast<u32>(1i));
                }
            }
            let _e3303 = local_72;
            phi_8785_ = _e3303;
        }
        let _e3013 = phi_8785_;
        phi_8782_ = _e3013;
    }
    let _e3015 = phi_8782_;
    let _e3018 = global_25.member_1[1u];
    let _e3022 = -(length(_e433));
    let _e3025 = global_6.member_7[3u];
    let _e3031 = global_6.member_9[3u];
    phi_8831_ = (1f - exp((_e3022 * _e3025)));
    if (_e3031 != 0f) {
        let _e3035 = (_e3031 * (_e432 - _e431).y);
        if (abs(_e3035) < 0.0001f) {
            phi_8828_ = (1f - (0.5f * _e3035));
        } else {
            phi_8828_ = ((1f - exp(min(-(_e3035), 60f))) / _e3035);
        }
        let _e3046 = phi_8828_;
        let _e3050 = global_6.member_6[1u];
        let _e3053 = global_6.member_6[3u];
        phi_8831_ = (1f - exp(((_e3022 * (_e3025 * exp(min((-(_e3031) * (_e3050 - _e3053)), 30f)))) * _e3046)));
    }
    let _e3064 = phi_8831_;
    let _e3066 = global_6.member_7;
    let _e3069 = mix(mix(_e3015, _e1074, vec3(_e3018)), _e3066.xyz, vec3(_e3064));
    let _e3072 = global_6.member_33[3u];
    phi_8832_ = _e3069;
    if (_e3072 > 0.5f) {
        phi_8832_ = (_e3069 / (vec3<f32>(1f, 1f, 1f) + _e3069));
    }
    let _e3077 = phi_8832_;
    global_28 = vec4<f32>(_e3077.x, _e3077.y, _e3077.z, _e365);
    let _e3082 = global_30;
    let _e3083 = global_31;
    switch bitcast<i32>(0u) {
        default: {
            if (_e3083.w <= 0f) {
                phi_8916_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_8916_ = (((_e3083.xy / vec2(_e3083.w)) - (_e3082.xy / vec2(_e3082.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e3097 = phi_8916_;
    global_29 = _e3097;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(0) param_1: vec3<f32>, @location(2) param_2: vec2<f32>, @location(1) param_3: vec3<f32>, @location(3) param_4: vec4<f32>, @location(8) param_5: vec4<f32>, @builtin(front_facing) param_6: bool, @location(5) param_7: vec4<f32>, @location(6) param_8: vec4<f32>, @location(7) param_9: vec4<f32>) -> FragmentOutput {
    global_9 = param;
    global_14 = param_1;
    global_20 = param_2;
    global_21 = param_3;
    global_22 = param_4;
    global_24 = param_5;
    global_26 = param_6;
    global_27 = param_7;
    global_30 = param_8;
    global_31 = param_9;
    function_();
    let _e22 = global_28;
    let _e23 = global_29;
    return FragmentOutput(_e22, _e23);
}

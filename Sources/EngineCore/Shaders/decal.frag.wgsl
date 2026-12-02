// Generated from decal.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 6fc0838726857110
// glsl-fnv1a64: 0c25c26eb52d7739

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
}

struct type_35 {
    member: mat4x4<f32>,
    member_1: mat4x4<f32>,
    member_2: mat4x4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
}

struct type_40 {
    member: array<vec4<u32>, 1024>,
}

struct type_44 {
    member: array<vec4<f32>, 1024>,
}

@group(0) @binding(0) 
var<uniform> global: type_21;
@group(1) @binding(1) 
var global_1: sampler_comparison;
@group(1) @binding(0) 
var global_2: texture_depth_2d;
var<private> global_3: vec4<f32>;
@group(2) @binding(14) 
var global_4: texture_2d<f32>;
@group(2) @binding(17) 
var global_5: sampler;
@group(2) @binding(15) 
var global_6: texture_2d<f32>;
@group(2) @binding(23) 
var global_7: sampler;
@group(2) @binding(10) 
var global_8: texture_2d<f32>;
@group(2) @binding(2) 
var<uniform> global_9: type_35;
@group(2) @binding(9) 
var global_10: texture_2d<f32>;
@group(2) @binding(6) 
var<uniform> global_11: type_40;
@group(2) @binding(7) 
var<uniform> global_12: type_40;
@group(2) @binding(3) 
var<uniform> global_13: type_44;
@group(2) @binding(4) 
var<uniform> global_14: type_44;
@group(2) @binding(5) 
var<uniform> global_15: type_44;
var<private> global_16: vec4<f32>;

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
    var phi_5738_: vec3<f32>;
    var phi_5743_: vec3<f32>;
    var phi_5741_: vec4<f32>;
    var phi_5744_: f32;
    var phi_5748_: i32;
    var phi_2784_: bool;
    var local_13: i32;
    var local_14: i32;
    var phi_5750_: f32;
    var local_15: i32;
    var local_16: i32;
    var phi_2974_: bool;
    var phi_2981_: bool;
    var phi_2988_: bool;
    var local_17: i32;
    var local_18: i32;
    var local_19: i32;
    var local_20: f32;
    var phi_5767_: vec2<f32>;
    var phi_5765_: f32;
    var phi_5764_: f32;
    var phi_5763_: i32;
    var local_21: f32;
    var local_22: f32;
    var phi_5755_: f32;
    var phi_5752_: i32;
    var phi_5761_: f32;
    var phi_5758_: i32;
    var local_23: f32;
    var phi_5762_: f32;
    var phi_5766_: f32;
    var phi_5768_: f32;
    var local_24: i32;
    var local_25: i32;
    var local_26: bool;
    var phi_5779_: f32;
    var phi_3453_: bool;
    var phi_3460_: bool;
    var phi_3467_: bool;
    var local_27: f32;
    var phi_5797_: vec2<f32>;
    var phi_5795_: f32;
    var phi_5794_: f32;
    var phi_5793_: i32;
    var local_28: f32;
    var local_29: f32;
    var phi_5785_: f32;
    var phi_5782_: i32;
    var phi_5791_: f32;
    var phi_5788_: i32;
    var local_30: f32;
    var phi_5792_: f32;
    var phi_5796_: f32;
    var phi_5798_: f32;
    var phi_5800_: f32;
    var phi_5799_: f32;
    var phi_5801_: f32;
    var phi_5858_: f32;
    var phi_5860_: vec3<f32>;
    var phi_5859_: i32;
    var local_31: vec3<f32>;
    var phi_5863_: i32;
    var phi_5864_: i32;
    var phi_5870_: i32;
    var phi_5871_: i32;
    var phi_5892_: vec3<f32>;
    var phi_5885_: vec3<f32>;
    var phi_5877_: vec2<f32>;
    var phi_5903_: vec3<f32>;
    var phi_5901_: u32;
    var phi_4590_: bool;
    var phi_4597_: bool;
    var phi_4604_: bool;
    var phi_4611_: bool;
    var phi_5985_: vec2<f32>;
    var phi_5983_: f32;
    var phi_5982_: f32;
    var phi_5981_: i32;
    var local_32: f32;
    var local_33: f32;
    var phi_5973_: f32;
    var phi_5970_: i32;
    var phi_5979_: f32;
    var phi_5976_: i32;
    var local_34: f32;
    var phi_5980_: f32;
    var phi_5984_: f32;
    var phi_4683_: bool;
    var phi_5953_: i32;
    var phi_5952_: i32;
    var phi_5950_: f32;
    var phi_5969_: vec2<f32>;
    var phi_5967_: f32;
    var phi_5966_: f32;
    var phi_5965_: i32;
    var local_35: f32;
    var local_36: f32;
    var phi_5957_: f32;
    var phi_5954_: i32;
    var phi_5963_: f32;
    var phi_5960_: i32;
    var local_37: f32;
    var phi_5964_: f32;
    var phi_5968_: f32;
    var phi_5986_: f32;
    var phi_5902_: vec3<f32>;
    var local_38: f32;
    var local_39: f32;
    var local_40: vec3<f32>;
    var local_41: f32;
    var local_42: f32;
    var local_43: vec3<f32>;

    let _e161 = textureDimensions(global_8, 0i);
    let _e162 = vec2<i32>(_e161);
    let _e163 = global_3;
    let _e164 = _e163.xy;
    let _e165 = vec2<i32>(_e164);
    let _e166 = (_e162 - vec2<i32>(1i, 1i));
    let _e167 = clamp(_e165, vec2<i32>(0i, 0i), _e166);
    let _e168 = textureLoad(global_8, _e167, 0i);
    let _e174 = f32(_e162.x);
    let _e182 = f32(_e162.y);
    let _e187 = global_9.member_2;
    let _e189 = (_e187 * vec4<f32>(((((f32(_e167.x) + 0.5f) / _e174) * 2f) - 1f), (1f - (((f32(_e167.y) + 0.5f) / _e182) * 2f)), _e168.x, 1f));
    let _e193 = (_e189.xyz / vec3(_e189.w));
    let _e195 = global_9.member_1;
    let _e199 = vec4<f32>(_e193.x, _e193.y, _e193.z, 1f);
    let _e200 = (_e195 * _e199);
    if any((abs(_e200.xyz) > vec3<f32>(0.5f, 0.5f, 0.5f))) {
        discard;
    }
    let _e206 = clamp((_e165 + vec2<i32>(1i, 0i)), vec2<i32>(0i, 0i), _e166);
    let _e207 = textureLoad(global_8, _e206, 0i);
    let _e222 = (_e187 * vec4<f32>(((((f32(_e206.x) + 0.5f) / _e174) * 2f) - 1f), (1f - (((f32(_e206.y) + 0.5f) / _e182) * 2f)), _e207.x, 1f));
    let _e228 = clamp((_e165 - vec2<i32>(1i, 0i)), vec2<i32>(0i, 0i), _e166);
    let _e229 = textureLoad(global_8, _e228, 0i);
    let _e244 = (_e187 * vec4<f32>(((((f32(_e228.x) + 0.5f) / _e174) * 2f) - 1f), (1f - (((f32(_e228.y) + 0.5f) / _e182) * 2f)), _e229.x, 1f));
    let _e250 = clamp((_e165 + vec2<i32>(0i, 1i)), vec2<i32>(0i, 0i), _e166);
    let _e251 = textureLoad(global_8, _e250, 0i);
    let _e266 = (_e187 * vec4<f32>(((((f32(_e250.x) + 0.5f) / _e174) * 2f) - 1f), (1f - (((f32(_e250.y) + 0.5f) / _e182) * 2f)), _e251.x, 1f));
    let _e272 = clamp((_e165 - vec2<i32>(0i, 1i)), vec2<i32>(0i, 0i), _e166);
    let _e273 = textureLoad(global_8, _e272, 0i);
    let _e288 = (_e187 * vec4<f32>(((((f32(_e272.x) + 0.5f) / _e174) * 2f) - 1f), (1f - (((f32(_e272.y) + 0.5f) / _e182) * 2f)), _e273.x, 1f));
    let _e293 = ((_e222.xyz / vec3(_e222.w)) - _e193);
    let _e294 = (_e193 - (_e244.xyz / vec3(_e244.w)));
    let _e295 = ((_e266.xyz / vec3(_e266.w)) - _e193);
    let _e296 = (_e193 - (_e288.xyz / vec3(_e288.w)));
    let _e301 = select(_e294, _e293, vec3((dot(_e293, _e293) < dot(_e294, _e294))));
    let _e306 = select(_e296, _e295, vec3((dot(_e295, _e295) < dot(_e296, _e296))));
    let _e308 = global.member_6;
    let _e310 = (_e308.xyz - _e193);
    let _e311 = cross(_e301, _e306);
    if (dot(_e311, _e311) > 0.00000000000000000001f) {
        phi_5738_ = normalize(_e311);
    } else {
        phi_5738_ = normalize(_e310);
    }
    let _e317 = phi_5738_;
    phi_5743_ = _e317;
    if (dot(_e317, _e310) < 0f) {
        phi_5743_ = -(_e317);
    }
    let _e322 = phi_5743_;
    let _e323 = normalize(_e310);
    let _e329 = (_e193 + _e301);
    let _e336 = _e200.xy;
    let _e339 = (_e193 + _e306);
    let _e350 = global_9.member_4[3u];
    if (_e350 > 0.5f) {
        let _e352 = textureSampleGrad(global_10, global_5, vec2<f32>((_e200.x + 0.5f), (0.5f - _e200.y)), (((_e195 * vec4<f32>(_e329.x, _e329.y, _e329.z, 1f)).xy - _e336) * vec2<f32>(1f, -1f)), (((_e195 * vec4<f32>(_e339.x, _e339.y, _e339.z, 1f)).xy - _e336) * vec2<f32>(1f, -1f)));
        phi_5741_ = _e352;
    } else {
        phi_5741_ = vec4<f32>(1f, 1f, 1f, 1f);
    }
    let _e354 = phi_5741_;
    let _e356 = global_9.member_3;
    let _e359 = (_e356.xyz * _e354.xyz);
    let _e362 = global_9.member_3[3u];
    let _e364 = (_e362 * _e354.w);
    let _e367 = global_9.member_4[2u];
    phi_5744_ = _e364;
    if (_e367 > 0f) {
        let _e370 = global_9.member_5;
        phi_5744_ = (_e364 * clamp((dot(_e322, -(_e370.xyz)) / _e367), 0f, 1f));
    }
    let _e378 = phi_5744_;
    if (_e378 <= 0f) {
        discard;
    }
    let _e382 = global_9.member_4[1u];
    let _e383 = (_e382 * _e382);
    let _e385 = global.member_4;
    let _e387 = normalize(_e385.xyz);
    let _e389 = normalize((_e387 + _e323));
    let _e392 = global.member_5[3u];
    phi_5858_ = 1f;
    if (_e392 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e397 = global.member_21[0u];
                let _e398 = i32(_e397);
                let _e400 = global.member_20;
                let _e405 = global.member_20[3u];
                let _e406 = (dot(_e400.xyz, _e193) + _e405);
                phi_5748_ = 0i;
                loop {
                    let _e408 = phi_5748_;
                    local_13 = _e408;
                    local_14 = _e408;
                    local_15 = _e408;
                    local_16 = _e408;
                    local_17 = _e408;
                    local_18 = _e408;
                    local_19 = _e408;
                    local_24 = _e408;
                    local_25 = _e408;
                    let _e410 = (_e408 < (_e398 - 1i));
                    phi_2784_ = _e410;
                    if _e410 {
                        let _e413 = global.member_16[_e408];
                        phi_2784_ = (_e406 > _e413);
                    }
                    let _e416 = phi_2784_;
                    if _e416 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_5748_ = (_e408 + 1i);
                    }
                }
                let _e420 = local_13;
                let _e422 = global.member_16[_e420];
                if (_e406 > _e422) {
                    phi_5801_ = 1f;
                    break;
                }
                let _e424 = dot(_e322, _e387);
                let _e428 = sqrt(max((1f - (_e424 * _e424)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e432 = global.member_25[2u];
                        let _e433 = (_e432 <= 0f);
                        local_20 = _e432;
                        local_26 = _e433;
                        local_27 = _e432;
                        if _e433 {
                            let _e436 = global.member_22[2u];
                            phi_5750_ = _e436;
                            break;
                        }
                        let _e439 = global.member_14[0i];
                        let _e442 = local_14;
                        let _e444 = global.member_14[_e442];
                        let _e464 = global.member_25[3u];
                        phi_5750_ = max((_e464 * (length(vec3<f32>(_e444[0].x, _e444[1].x, _e444[2].x)) / length(vec3<f32>(_e439[0].x, _e439[1].x, _e439[2].x)))), min(_e464, 1f));
                        break;
                    }
                }
                let _e469 = phi_5750_;
                let _e472 = local_15;
                let _e474 = global.member_18[_e472];
                let _e479 = (_e193 + (_e322 * (_e474 * (1f + (_e469 * _e428)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e483 = local_16;
                        let _e485 = global.member_14[_e483];
                        let _e490 = (_e485 * vec4<f32>(_e479.x, _e479.y, _e479.z, 1f));
                        let _e492 = (_e490.x < 0f);
                        phi_2974_ = _e492;
                        if !(_e492) {
                            phi_2974_ = (_e490.x > 1f);
                        }
                        let _e496 = phi_2974_;
                        phi_2981_ = _e496;
                        if !(_e496) {
                            phi_2981_ = (_e490.y < 0f);
                        }
                        let _e501 = phi_2981_;
                        phi_2988_ = _e501;
                        if !(_e501) {
                            phi_2988_ = (_e490.y > 1f);
                        }
                        let _e506 = phi_2988_;
                        if _e506 {
                            phi_5768_ = 1f;
                            break;
                        }
                        let _e508 = local_17;
                        let _e512 = local_18;
                        let _e518 = global.member_23;
                        let _e519 = _e518.xy;
                        let _e520 = (vec2<f32>(f32((_e508 & 1i)), f32((_e512 >> bitcast<u32>(1i)))) * _e519);
                        let _e525 = local_19;
                        let _e527 = global.member_19[_e525];
                        let _e528 = (min(_e490.z, 1f) - _e527);
                        let _e531 = (_e520 + (_e490.xy * _e519));
                        let _e533 = global.member_22;
                        let _e534 = _e533.xy;
                        let _e535 = (_e534 * 0.5f);
                        let _e536 = (_e520 + _e535);
                        let _e538 = ((_e520 + _e519) - _e535);
                        let _e543 = vec4<f32>(_e536.x, _e536.y, _e538.x, _e538.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e546 = local_20;
                                let _e547 = i32(_e546);
                                if (_e547 > 0i) {
                                    let _e554 = (fract((52.982918f * fract(dot(_e164, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_5767_ = vec2<f32>(cos(_e554), sin(_e554));
                                    phi_5765_ = 0f;
                                    phi_5764_ = 0f;
                                    phi_5763_ = 0i;
                                    loop {
                                        let _e561 = phi_5767_;
                                        let _e563 = phi_5765_;
                                        let _e565 = phi_5764_;
                                        let _e567 = phi_5763_;
                                        local_21 = _e565;
                                        local_22 = _e563;
                                        if (_e567 < _e547) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e571 = ((f32(_e567) + 0.5f) * (1f / f32(_e547)));
                                            let _e575 = (1f - (0.5f * _e571));
                                            let _e580 = clamp((_e531 + ((_e561 * sqrt(_e571)) * (_e534 * _e469))), _e543.xy, _e543.zw);
                                            let _e585 = textureSampleCompare(global_2, global_1, vec3<f32>(_e580.x, _e580.y, _e528).xy, _e528);
                                            phi_5767_ = vec2<f32>(((_e561.x * -0.7373688f) - (_e561.y * 0.6754903f)), ((_e561.x * 0.6754903f) + (_e561.y * -0.7373688f)));
                                            phi_5765_ = (_e563 + _e575);
                                            phi_5764_ = (_e565 + (_e575 * _e585));
                                            phi_5763_ = (_e567 + 1i);
                                        }
                                    }
                                    let _e600 = local_21;
                                    let _e602 = local_22;
                                    phi_5766_ = (_e600 / _e602);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e607 = global.member_22[2u];
                                        let _e608 = i32(_e607);
                                        if (_e608 <= 0i) {
                                            let _e612 = clamp(_e531, _e543.xy, _e543.zw);
                                            let _e617 = textureSampleCompare(global_2, global_1, vec3<f32>(_e612.x, _e612.y, _e528).xy, _e528);
                                            phi_5762_ = _e617;
                                            break;
                                        }
                                        let _e619 = ((_e531 / _e534) + vec2<f32>(0.5f, 0.5f));
                                        let _e620 = floor(_e619);
                                        let _e621 = (_e619 - _e620);
                                        let _e623 = (_e608 == 1i);
                                        if _e623 {
                                            let _e624 = (_e621 * 2f);
                                            local_11[0i] = (vec2<f32>(3f, 3f) - _e624);
                                            local_11[1i] = (vec2<f32>(1f, 1f) + _e624);
                                            let _e630 = local_11[0i];
                                            local_12[0i] = (((vec2<f32>(2f, 2f) - _e621) / _e630) - vec2<f32>(1f, 1f));
                                            let _e634 = local_11[1i];
                                            local_12[1i] = ((_e621 / _e634) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e638 = (_e621 * 3f);
                                            local_11[0i] = (vec2<f32>(4f, 4f) - _e638);
                                            local_11[1i] = vec2<f32>(7f, 7f);
                                            local_11[2i] = (vec2<f32>(1f, 1f) + _e638);
                                            let _e646 = local_11[0i];
                                            local_12[0i] = (((vec2<f32>(3f, 3f) - (_e621 * 2f)) / _e646) - vec2<f32>(2f, 2f));
                                            let _e651 = local_11[1i];
                                            local_12[1i] = ((vec2<f32>(3f, 3f) + _e621) / _e651);
                                            let _e654 = local_11[2i];
                                            local_12[2i] = ((_e621 / _e654) + vec2<f32>(2f, 2f));
                                        }
                                        let _e659 = select(3i, 2i, _e623);
                                        phi_5755_ = 0f;
                                        phi_5752_ = 0i;
                                        loop {
                                            let _e661 = phi_5755_;
                                            let _e663 = phi_5752_;
                                            local_23 = _e661;
                                            if (_e663 < _e659) {
                                                phi_5761_ = _e661;
                                                phi_5758_ = 0i;
                                                loop {
                                                    let _e666 = phi_5761_;
                                                    let _e668 = phi_5758_;
                                                    local_38 = _e666;
                                                    if (_e668 < _e659) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e672 = local_12[_e668][0u];
                                                        let _e675 = local_12[_e663][1u];
                                                        let _e681 = clamp((_e534 * ((_e620 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e672, _e675))), _e543.xy, _e543.zw);
                                                        let _e684 = local_11[_e668][0u];
                                                        let _e687 = local_11[_e663][1u];
                                                        let _e693 = textureSampleCompare(global_2, global_1, vec3<f32>(_e681.x, _e681.y, _e528).xy, _e528);
                                                        phi_5761_ = (_e666 + ((_e684 * _e687) * _e693));
                                                        phi_5758_ = (_e668 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e2026 = local_38;
                                                phi_5755_ = _e2026;
                                                phi_5752_ = (_e663 + 1i);
                                            }
                                        }
                                        let _e699 = local_23;
                                        phi_5762_ = (_e699 * select(0.0069444445f, 0.0625f, _e623));
                                        break;
                                    }
                                }
                                let _e702 = phi_5762_;
                                phi_5766_ = _e702;
                                break;
                            }
                        }
                        let _e704 = phi_5766_;
                        phi_5768_ = _e704;
                        break;
                    }
                }
                let _e706 = phi_5768_;
                let _e709 = local_24;
                let _e711 = global.member_17[_e709];
                phi_5799_ = _e706;
                if (_e406 > _e711) {
                    let _e715 = ((_e406 - _e711) / (_e422 - _e711));
                    let _e717 = local_25;
                    let _e718 = (_e717 + 1i);
                    if (_e718 < _e398) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e722 = local_26;
                                if _e722 {
                                    let _e725 = global.member_22[2u];
                                    phi_5779_ = _e725;
                                    break;
                                }
                                let _e728 = global.member_14[0i];
                                let _e731 = global.member_14[_e718];
                                let _e751 = global.member_25[3u];
                                phi_5779_ = max((_e751 * (length(vec3<f32>(_e731[0].x, _e731[1].x, _e731[2].x)) / length(vec3<f32>(_e728[0].x, _e728[1].x, _e728[2].x)))), min(_e751, 1f));
                                break;
                            }
                        }
                        let _e756 = phi_5779_;
                        let _e759 = global.member_18[_e718];
                        let _e764 = (_e193 + (_e322 * (_e759 * (1f + (_e756 * _e428)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e768 = global.member_14[_e718];
                                let _e773 = (_e768 * vec4<f32>(_e764.x, _e764.y, _e764.z, 1f));
                                let _e775 = (_e773.x < 0f);
                                phi_3453_ = _e775;
                                if !(_e775) {
                                    phi_3453_ = (_e773.x > 1f);
                                }
                                let _e779 = phi_3453_;
                                phi_3460_ = _e779;
                                if !(_e779) {
                                    phi_3460_ = (_e773.y < 0f);
                                }
                                let _e784 = phi_3460_;
                                phi_3467_ = _e784;
                                if !(_e784) {
                                    phi_3467_ = (_e773.y > 1f);
                                }
                                let _e789 = phi_3467_;
                                if _e789 {
                                    phi_5798_ = 1f;
                                    break;
                                }
                                let _e797 = global.member_23;
                                let _e798 = _e797.xy;
                                let _e799 = (vec2<f32>(f32((_e718 & 1i)), f32((_e718 >> bitcast<u32>(1i)))) * _e798);
                                let _e804 = global.member_19[_e718];
                                let _e805 = (min(_e773.z, 1f) - _e804);
                                let _e808 = (_e799 + (_e773.xy * _e798));
                                let _e810 = global.member_22;
                                let _e811 = _e810.xy;
                                let _e812 = (_e811 * 0.5f);
                                let _e813 = (_e799 + _e812);
                                let _e815 = ((_e799 + _e798) - _e812);
                                let _e820 = vec4<f32>(_e813.x, _e813.y, _e815.x, _e815.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e823 = local_27;
                                        let _e824 = i32(_e823);
                                        if (_e824 > 0i) {
                                            let _e831 = (fract((52.982918f * fract(dot(_e164, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_5797_ = vec2<f32>(cos(_e831), sin(_e831));
                                            phi_5795_ = 0f;
                                            phi_5794_ = 0f;
                                            phi_5793_ = 0i;
                                            loop {
                                                let _e838 = phi_5797_;
                                                let _e840 = phi_5795_;
                                                let _e842 = phi_5794_;
                                                let _e844 = phi_5793_;
                                                local_28 = _e842;
                                                local_29 = _e840;
                                                if (_e844 < _e824) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e848 = ((f32(_e844) + 0.5f) * (1f / f32(_e824)));
                                                    let _e852 = (1f - (0.5f * _e848));
                                                    let _e857 = clamp((_e808 + ((_e838 * sqrt(_e848)) * (_e811 * _e756))), _e820.xy, _e820.zw);
                                                    let _e862 = textureSampleCompare(global_2, global_1, vec3<f32>(_e857.x, _e857.y, _e805).xy, _e805);
                                                    phi_5797_ = vec2<f32>(((_e838.x * -0.7373688f) - (_e838.y * 0.6754903f)), ((_e838.x * 0.6754903f) + (_e838.y * -0.7373688f)));
                                                    phi_5795_ = (_e840 + _e852);
                                                    phi_5794_ = (_e842 + (_e852 * _e862));
                                                    phi_5793_ = (_e844 + 1i);
                                                }
                                            }
                                            let _e877 = local_28;
                                            let _e879 = local_29;
                                            phi_5796_ = (_e877 / _e879);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e884 = global.member_22[2u];
                                                let _e885 = i32(_e884);
                                                if (_e885 <= 0i) {
                                                    let _e889 = clamp(_e808, _e820.xy, _e820.zw);
                                                    let _e894 = textureSampleCompare(global_2, global_1, vec3<f32>(_e889.x, _e889.y, _e805).xy, _e805);
                                                    phi_5792_ = _e894;
                                                    break;
                                                }
                                                let _e896 = ((_e808 / _e811) + vec2<f32>(0.5f, 0.5f));
                                                let _e897 = floor(_e896);
                                                let _e898 = (_e896 - _e897);
                                                let _e900 = (_e885 == 1i);
                                                if _e900 {
                                                    let _e901 = (_e898 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e901);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e901);
                                                    let _e907 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e898) / _e907) - vec2<f32>(1f, 1f));
                                                    let _e911 = local_9[1i];
                                                    local_10[1i] = ((_e898 / _e911) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e915 = (_e898 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e915);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e915);
                                                    let _e923 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e898 * 2f)) / _e923) - vec2<f32>(2f, 2f));
                                                    let _e928 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e898) / _e928);
                                                    let _e931 = local_9[2i];
                                                    local_10[2i] = ((_e898 / _e931) + vec2<f32>(2f, 2f));
                                                }
                                                let _e936 = select(3i, 2i, _e900);
                                                phi_5785_ = 0f;
                                                phi_5782_ = 0i;
                                                loop {
                                                    let _e938 = phi_5785_;
                                                    let _e940 = phi_5782_;
                                                    local_30 = _e938;
                                                    if (_e940 < _e936) {
                                                        phi_5791_ = _e938;
                                                        phi_5788_ = 0i;
                                                        loop {
                                                            let _e943 = phi_5791_;
                                                            let _e945 = phi_5788_;
                                                            local_39 = _e943;
                                                            if (_e945 < _e936) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e949 = local_10[_e945][0u];
                                                                let _e952 = local_10[_e940][1u];
                                                                let _e958 = clamp((_e811 * ((_e897 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e949, _e952))), _e820.xy, _e820.zw);
                                                                let _e961 = local_9[_e945][0u];
                                                                let _e964 = local_9[_e940][1u];
                                                                let _e970 = textureSampleCompare(global_2, global_1, vec3<f32>(_e958.x, _e958.y, _e805).xy, _e805);
                                                                phi_5791_ = (_e943 + ((_e961 * _e964) * _e970));
                                                                phi_5788_ = (_e945 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2050 = local_39;
                                                        phi_5785_ = _e2050;
                                                        phi_5782_ = (_e940 + 1i);
                                                    }
                                                }
                                                let _e976 = local_30;
                                                phi_5792_ = (_e976 * select(0.0069444445f, 0.0625f, _e900));
                                                break;
                                            }
                                        }
                                        let _e979 = phi_5792_;
                                        phi_5796_ = _e979;
                                        break;
                                    }
                                }
                                let _e981 = phi_5796_;
                                phi_5798_ = _e981;
                                break;
                            }
                        }
                        let _e983 = phi_5798_;
                        phi_5800_ = mix(_e706, _e983, _e715);
                    } else {
                        phi_5800_ = mix(_e706, 1f, _e715);
                    }
                    let _e987 = phi_5800_;
                    phi_5799_ = _e987;
                }
                let _e989 = phi_5799_;
                phi_5801_ = _e989;
                break;
            }
        }
        let _e991 = phi_5801_;
        phi_5858_ = _e991;
    }
    let _e993 = phi_5858_;
    let _e995 = global.member_5;
    let _e999 = global.member_4[3u];
    let _e1002 = max(dot(_e322, _e323), 0.0001f);
    let _e1004 = clamp(dot(_e322, _e387), 0f, 1f);
    let _e1006 = clamp(dot(_e322, _e389), 0f, 1f);
    let _e1011 = (vec3<f32>(0.96f, 0.96f, 0.96f) * pow((1f - clamp(dot(_e323, _e389), 0f, 1f)), 5f));
    let _e1013 = (_e383 * _e383);
    let _e1015 = (_e1013 - 1f);
    let _e1017 = (((_e1006 * _e1006) * _e1015) + 1f);
    let _e1022 = (1f - _e1013);
    let _e1025 = sqrt((((_e1002 * _e1002) * _e1022) + _e1013));
    let _e1046 = global.member_29[0u];
    if (_e1046 > 0.5f) {
        let _e1052 = textureSample(global_6, global_7, (((vec2<f32>(_e1002, _e382) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
        let _e1055 = global.member_29;
        let _e1062 = ((_e1055.z * _e322.x) - (_e1055.w * _e322.z));
        let _e1066 = ((_e1055.w * _e322.x) + (_e1055.z * _e322.z));
        let _e1070 = (1.092548f * _e1062);
        local_8 = array<f32, 9>(0.282095f, (0.488603f * _e322.y), (0.488603f * _e1066), (0.488603f * _e1062), (_e1070 * _e322.y), ((1.092548f * _e322.y) * _e1066), (0.315392f * (((3f * _e1066) * _e1066) - 1f)), (_e1070 * _e1066), (0.546274f * ((_e1062 * _e1062) - (_e322.y * _e322.y))));
        phi_5860_ = vec3<f32>(0f, 0f, 0f);
        phi_5859_ = 0i;
        loop {
            let _e1085 = phi_5860_;
            let _e1087 = phi_5859_;
            local_31 = _e1085;
            if (_e1087 < 9i) {
                continue;
            } else {
                break;
            }
            continuing {
                let _e1091 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1087, 0i)), 0i);
                let _e1094 = local_8[_e1087];
                phi_5860_ = (_e1085 + (_e1091.xyz * _e1094));
                phi_5859_ = (_e1087 + 1i);
            }
        }
        let _e1099 = local_31;
        let _e1103 = global.member_29[1u];
        let _e1106 = reflect(-(_e323), _e322);
        let _e1123 = vec2<f32>(((atan2(((_e1055.z * _e1106.x) - (_e1055.w * _e1106.z)), -(((_e1055.w * _e1106.x) + (_e1055.z * _e1106.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e1106.y, -1f, 1f)) * 0.31830987f));
        let _e1124 = (_e382 * 5f);
        let _e1126 = min(i32(_e1124), 4i);
        local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
        let _e1128 = local_6[_e1126];
        let _e1132 = ((_e1123 * vec2<f32>(_e1128.zw)) - vec2<f32>(0.5f, 0.5f));
        let _e1133 = floor(_e1132);
        let _e1134 = (_e1132 - _e1133);
        let _e1136 = i32(_e1133.x);
        let _e1138 = i32(_e1133.y);
        phi_5863_ = _e1136;
        if (_e1136 < 0i) {
            phi_5863_ = (_e1136 + _e1128.z);
        }
        let _e1143 = phi_5863_;
        phi_5864_ = _e1143;
        if (_e1143 >= _e1128.z) {
            phi_5864_ = (_e1143 - _e1128.z);
        }
        let _e1148 = phi_5864_;
        let _e1149 = (_e1148 + 1i);
        let _e1151 = select(_e1149, 0i, (_e1149 == _e1128.z));
        let _e1155 = min((_e1138 + 1i), (_e1128.w - 1i));
        let _e1156 = max(_e1138, 0i);
        let _e1157 = _e1128.xy;
        let _e1160 = textureLoad(global_4, (_e1157 + vec2<i32>(_e1148, _e1156)), 0i);
        let _e1164 = textureLoad(global_4, (_e1157 + vec2<i32>(_e1151, _e1156)), 0i);
        let _e1168 = textureLoad(global_4, (_e1157 + vec2<i32>(_e1148, _e1155)), 0i);
        let _e1172 = textureLoad(global_4, (_e1157 + vec2<i32>(_e1151, _e1155)), 0i);
        let _e1175 = vec3(_e1134.x);
        local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
        let _e1183 = local_7[(_e1126 + 1i)];
        let _e1187 = ((_e1123 * vec2<f32>(_e1183.zw)) - vec2<f32>(0.5f, 0.5f));
        let _e1188 = floor(_e1187);
        let _e1189 = (_e1187 - _e1188);
        let _e1191 = i32(_e1188.x);
        let _e1193 = i32(_e1188.y);
        phi_5870_ = _e1191;
        if (_e1191 < 0i) {
            phi_5870_ = (_e1191 + _e1183.z);
        }
        let _e1198 = phi_5870_;
        phi_5871_ = _e1198;
        if (_e1198 >= _e1183.z) {
            phi_5871_ = (_e1198 - _e1183.z);
        }
        let _e1203 = phi_5871_;
        let _e1204 = (_e1203 + 1i);
        let _e1206 = select(_e1204, 0i, (_e1204 == _e1183.z));
        let _e1210 = min((_e1193 + 1i), (_e1183.w - 1i));
        let _e1211 = max(_e1193, 0i);
        let _e1212 = _e1183.xy;
        let _e1215 = textureLoad(global_4, (_e1212 + vec2<i32>(_e1203, _e1211)), 0i);
        let _e1219 = textureLoad(global_4, (_e1212 + vec2<i32>(_e1206, _e1211)), 0i);
        let _e1223 = textureLoad(global_4, (_e1212 + vec2<i32>(_e1203, _e1210)), 0i);
        let _e1227 = textureLoad(global_4, (_e1212 + vec2<i32>(_e1206, _e1210)), 0i);
        let _e1230 = vec3(_e1189.x);
        phi_5892_ = (mix(mix(mix(_e1160.xyz, _e1164.xyz, _e1175), mix(_e1168.xyz, _e1172.xyz, _e1175), vec3(_e1134.y)), mix(mix(_e1215.xyz, _e1219.xyz, _e1230), mix(_e1223.xyz, _e1227.xyz, _e1230), vec3(_e1189.y)), vec3((_e1124 - f32(_e1126)))) * _e1103);
        phi_5885_ = (max(_e1099, vec3<f32>(0f, 0f, 0f)) * _e1103);
        phi_5877_ = _e1052.xy;
    } else {
        let _e1242 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e382) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
        let _e1255 = global.member_9;
        let _e1256 = _e1255.xyz;
        let _e1258 = global.member_8;
        let _e1259 = _e1258.xyz;
        let _e1267 = global.member_8[3u];
        let _e1268 = (mix(_e1256, _e1259, vec3(((_e322.y * 0.5f) + 0.5f))) * _e1267);
        phi_5892_ = mix((mix(_e1256, _e1259, vec3(((reflect(-(_e323), _e322).y * 0.5f) + 0.5f))) * _e1267), _e1268, vec3(_e382));
        phi_5885_ = _e1268;
        phi_5877_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e1242.x * _e1242.x), exp2((-9.28f * _e1002))) * _e1242.x) + _e1242.y)) + _e1242.zw);
    }
    let _e1280 = phi_5892_;
    let _e1282 = phi_5885_;
    let _e1284 = phi_5877_;
    let _e1289 = ((vec3<f32>(0.04f, 0.04f, 0.04f) * _e1284.x) + vec3(_e1284.y));
    let _e1295 = (((((((vec3<f32>(0.96f, 0.96f, 0.96f) - _e1011) * _e359) + (((vec3<f32>(0.04f, 0.04f, 0.04f) + _e1011) * ((_e1013 / ((3.1415927f * _e1017) * _e1017)) * (0.5f / max(((_e1004 * _e1025) + (_e1002 * sqrt((((_e1004 * _e1004) * _e1022) + _e1013)))), 0.00001f)))) * 3.1415927f)) * _e1004) * (_e995.xyz * _e999)) * _e993) + ((((vec3<f32>(1f, 1f, 1f) - _e1289) * _e359) * _e1282) + (_e1289 * _e1280)));
    let _e1298 = global.member_13[3u];
    phi_5902_ = _e1295;
    if (_e1298 > 0.5f) {
        let _e1301 = global.member_11;
        let _e1306 = global.member_11[3u];
        let _e1309 = global.member_12;
        let _e1314 = global.member_13;
        let _e1317 = clamp(floor((_e164 * _e1309.xy)), vec2<f32>(0f, 0f), (_e1314.xy - vec2<f32>(1f, 1f)));
        let _e1322 = global.member_12[2u];
        let _e1326 = global.member_12[3u];
        let _e1331 = global.member_13[2u];
        let _e1336 = global.member_13[1u];
        let _e1342 = global.member_13[0u];
        let _e1346 = u32(((((clamp(floor(((log2(max((dot(_e1301.xyz, _e193) + _e1306), 0.000001f)) * _e1322) + _e1326)), 0f, (_e1331 - 1f)) * _e1336) + _e1317.y) * _e1342) + _e1317.x));
        let _e1353 = global_11.member[(_e1346 >> bitcast<u32>(2i))][(_e1346 & 3u)];
        let _e1354 = (_e1353 & 65535u);
        phi_5903_ = _e1295;
        phi_5901_ = _e1354;
        loop {
            let _e1358 = phi_5903_;
            let _e1360 = phi_5901_;
            local_43 = _e1358;
            if (_e1360 < (_e1354 + (_e1353 >> bitcast<u32>(16i)))) {
                let _e1363 = (_e1360 / 3u);
                let _e1370 = global_12.member[(_e1363 >> bitcast<u32>(2i))][(_e1363 & 3u)];
                let _e1376 = ((_e1370 >> bitcast<u32>(((_e1360 - (_e1363 * 3u)) * 10u))) & 1023u);
                let _e1379 = global_13.member[_e1376];
                let _e1381 = (_e1379.xyz - _e193);
                let _e1382 = dot(_e1381, _e1381);
                let _e1384 = (_e1382 * _e1379.w);
                let _e1387 = clamp((1f - (_e1384 * _e1384)), 0f, 1f);
                let _e1390 = (_e1381 * inverseSqrt(max(_e1382, 0.00000001f)));
                let _e1393 = global_14.member[_e1376];
                let _e1396 = global_15.member[_e1376];
                let _e1404 = clamp(((dot(-(_e1390), _e1396.xyz) * _e1393.w) + _e1396.w), 0f, 1f);
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1415 = global.member_21[2u];
                        let _e1416 = u32(_e1415);
                        if (_e1376 < _e1416) {
                            let _e1420 = global.member_26[_e1376];
                            let _e1423 = global.member_15[_e1376];
                            let _e1428 = (_e1420.z * max((_e1423 * _e199).w, 0f));
                            let _e1431 = global.member_25[0u];
                            let _e1437 = global.member_25[1u];
                            let _e1440 = ((_e193 + (_e322 * (_e1428 * _e1431))) + (_e1390 * (_e1428 * _e1437)));
                            let _e1445 = (_e1423 * vec4<f32>(_e1440.x, _e1440.y, _e1440.z, 1f));
                            if (_e1445.w <= 0f) {
                                phi_5986_ = 1f;
                                break;
                            }
                            let _e1450 = (_e1445.xyz / vec3(_e1445.w));
                            let _e1452 = (_e1450.x < 0f);
                            phi_4590_ = _e1452;
                            if !(_e1452) {
                                phi_4590_ = (_e1450.x > 1f);
                            }
                            let _e1456 = phi_4590_;
                            phi_4597_ = _e1456;
                            if !(_e1456) {
                                phi_4597_ = (_e1450.y < 0f);
                            }
                            let _e1461 = phi_4597_;
                            phi_4604_ = _e1461;
                            if !(_e1461) {
                                phi_4604_ = (_e1450.y > 1f);
                            }
                            let _e1466 = phi_4604_;
                            phi_4611_ = _e1466;
                            if !(_e1466) {
                                phi_4611_ = (_e1450.z > 1f);
                            }
                            let _e1471 = phi_4611_;
                            if _e1471 {
                                phi_5986_ = 1f;
                                break;
                            }
                            let _e1474 = _e1420.xy;
                            let _e1476 = global.member_23;
                            let _e1477 = _e1476.zw;
                            let _e1480 = global.member_25[3u];
                            let _e1482 = (_e1474 + (_e1450.xy * _e1477));
                            let _e1484 = global.member_22;
                            let _e1485 = _e1484.xy;
                            let _e1486 = (_e1485 * 0.5f);
                            let _e1487 = (_e1474 + _e1486);
                            let _e1489 = ((_e1474 + _e1477) - _e1486);
                            let _e1494 = vec4<f32>(_e1487.x, _e1487.y, _e1489.x, _e1489.y);
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e1498 = global.member_25[2u];
                                    let _e1499 = i32(_e1498);
                                    if (_e1499 > 0i) {
                                        let _e1506 = (fract((52.982918f * fract(dot(_e164, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                        phi_5985_ = vec2<f32>(cos(_e1506), sin(_e1506));
                                        phi_5983_ = 0f;
                                        phi_5982_ = 0f;
                                        phi_5981_ = 0i;
                                        loop {
                                            let _e1513 = phi_5985_;
                                            let _e1515 = phi_5983_;
                                            let _e1517 = phi_5982_;
                                            let _e1519 = phi_5981_;
                                            local_32 = _e1517;
                                            local_33 = _e1515;
                                            if (_e1519 < _e1499) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1523 = ((f32(_e1519) + 0.5f) * (1f / f32(_e1499)));
                                                let _e1527 = (1f - (0.5f * _e1523));
                                                let _e1532 = clamp((_e1482 + ((_e1513 * sqrt(_e1523)) * (_e1485 * _e1480))), _e1494.xy, _e1494.zw);
                                                let _e1537 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1532.x, _e1532.y, _e1450.z).xy, _e1450.z);
                                                phi_5985_ = vec2<f32>(((_e1513.x * -0.7373688f) - (_e1513.y * 0.6754903f)), ((_e1513.x * 0.6754903f) + (_e1513.y * -0.7373688f)));
                                                phi_5983_ = (_e1515 + _e1527);
                                                phi_5982_ = (_e1517 + (_e1527 * _e1537));
                                                phi_5981_ = (_e1519 + 1i);
                                            }
                                        }
                                        let _e1552 = local_32;
                                        let _e1554 = local_33;
                                        phi_5984_ = (_e1552 / _e1554);
                                        break;
                                    }
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e1559 = global.member_22[2u];
                                            let _e1560 = i32(_e1559);
                                            if (_e1560 <= 0i) {
                                                let _e1564 = clamp(_e1482, _e1494.xy, _e1494.zw);
                                                let _e1569 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1564.x, _e1564.y, _e1450.z).xy, _e1450.z);
                                                phi_5980_ = _e1569;
                                                break;
                                            }
                                            let _e1571 = ((_e1482 / _e1485) + vec2<f32>(0.5f, 0.5f));
                                            let _e1572 = floor(_e1571);
                                            let _e1573 = (_e1571 - _e1572);
                                            let _e1575 = (_e1560 == 1i);
                                            if _e1575 {
                                                let _e1576 = (_e1573 * 2f);
                                                local_2[0i] = (vec2<f32>(3f, 3f) - _e1576);
                                                local_2[1i] = (vec2<f32>(1f, 1f) + _e1576);
                                                let _e1582 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(2f, 2f) - _e1573) / _e1582) - vec2<f32>(1f, 1f));
                                                let _e1586 = local_2[1i];
                                                local_3[1i] = ((_e1573 / _e1586) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e1590 = (_e1573 * 3f);
                                                local_2[0i] = (vec2<f32>(4f, 4f) - _e1590);
                                                local_2[1i] = vec2<f32>(7f, 7f);
                                                local_2[2i] = (vec2<f32>(1f, 1f) + _e1590);
                                                let _e1598 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(3f, 3f) - (_e1573 * 2f)) / _e1598) - vec2<f32>(2f, 2f));
                                                let _e1603 = local_2[1i];
                                                local_3[1i] = ((vec2<f32>(3f, 3f) + _e1573) / _e1603);
                                                let _e1606 = local_2[2i];
                                                local_3[2i] = ((_e1573 / _e1606) + vec2<f32>(2f, 2f));
                                            }
                                            let _e1611 = select(3i, 2i, _e1575);
                                            phi_5973_ = 0f;
                                            phi_5970_ = 0i;
                                            loop {
                                                let _e1613 = phi_5973_;
                                                let _e1615 = phi_5970_;
                                                local_34 = _e1613;
                                                if (_e1615 < _e1611) {
                                                    phi_5979_ = _e1613;
                                                    phi_5976_ = 0i;
                                                    loop {
                                                        let _e1618 = phi_5979_;
                                                        let _e1620 = phi_5976_;
                                                        local_41 = _e1618;
                                                        if (_e1620 < _e1611) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e1624 = local_3[_e1620][0u];
                                                            let _e1627 = local_3[_e1615][1u];
                                                            let _e1633 = clamp((_e1485 * ((_e1572 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1624, _e1627))), _e1494.xy, _e1494.zw);
                                                            let _e1636 = local_2[_e1620][0u];
                                                            let _e1639 = local_2[_e1615][1u];
                                                            let _e1645 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1633.x, _e1633.y, _e1450.z).xy, _e1450.z);
                                                            phi_5979_ = (_e1618 + ((_e1636 * _e1639) * _e1645));
                                                            phi_5976_ = (_e1620 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2088 = local_41;
                                                    phi_5973_ = _e2088;
                                                    phi_5970_ = (_e1615 + 1i);
                                                }
                                            }
                                            let _e1651 = local_34;
                                            phi_5980_ = (_e1651 * select(0.0069444445f, 0.0625f, _e1575));
                                            break;
                                        }
                                    }
                                    let _e1654 = phi_5980_;
                                    phi_5984_ = _e1654;
                                    break;
                                }
                            }
                            let _e1656 = phi_5984_;
                            phi_5986_ = _e1656;
                            break;
                        }
                        let _e1657 = (_e1376 - _e1416);
                        let _e1660 = global.member_21[3u];
                        if (_e1657 >= u32(_e1660)) {
                            phi_5986_ = 1f;
                            break;
                        }
                        let _e1665 = global.member_27[_e1657];
                        let _e1668 = global.member_28[_e1657];
                        let _e1670 = _e1665.xyz;
                        let _e1673 = (_e1665.w * length((_e193 - _e1670)));
                        let _e1676 = global.member_25[0u];
                        let _e1682 = global.member_25[1u];
                        let _e1686 = (((_e193 + (_e322 * (_e1673 * _e1676))) + (_e1390 * (_e1673 * _e1682))) - _e1670);
                        let _e1687 = abs(_e1686);
                        let _e1690 = (_e1687.x >= _e1687.y);
                        phi_4683_ = _e1690;
                        if _e1690 {
                            phi_4683_ = (_e1687.x >= _e1687.z);
                        }
                        let _e1694 = phi_4683_;
                        if _e1694 {
                            phi_5952_ = select(1i, 0i, (_e1686.x > 0f));
                            phi_5950_ = _e1687.x;
                        } else {
                            let _e1699 = (_e1687.y >= _e1687.z);
                            if _e1699 {
                                phi_5953_ = select(3i, 2i, (_e1686.y > 0f));
                            } else {
                                phi_5953_ = select(5i, 4i, (_e1686.z > 0f));
                            }
                            let _e1707 = phi_5953_;
                            phi_5952_ = _e1707;
                            phi_5950_ = select(_e1687.z, _e1687.y, _e1699);
                        }
                        let _e1710 = phi_5952_;
                        let _e1712 = phi_5950_;
                        if (_e1712 <= 0f) {
                            phi_5986_ = 1f;
                            break;
                        }
                        local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                        let _e1715 = local_4[_e1710];
                        local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                        let _e1718 = local_5[_e1710];
                        let _e1723 = global.member_24[2u];
                        let _e1726 = (vec2<f32>(dot(_e1686, _e1715), dot(_e1686, _e1718)) / vec2((_e1712 * _e1723)));
                        let _e1730 = (_e1668.z + (_e1668.w / _e1712));
                        if (_e1730 > 1f) {
                            phi_5986_ = 1f;
                            break;
                        }
                        let _e1745 = global.member_24;
                        let _e1746 = _e1745.xy;
                        let _e1748 = (_e1668.xy + (vec2<f32>(f32((_e1710 - (i32(floor((f32(_e1710) / f32(3i)))) * 3i))), f32((_e1710 / 3i))) * _e1746));
                        let _e1758 = global.member_25[3u];
                        let _e1760 = (_e1748 + (vec2<f32>((0.5f + (0.5f * _e1726.x)), (0.5f - (0.5f * _e1726.y))) * _e1746));
                        let _e1762 = global.member_22;
                        let _e1763 = _e1762.xy;
                        let _e1764 = (_e1763 * 0.5f);
                        let _e1765 = (_e1748 + _e1764);
                        let _e1767 = ((_e1748 + _e1746) - _e1764);
                        let _e1772 = vec4<f32>(_e1765.x, _e1765.y, _e1767.x, _e1767.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1776 = global.member_25[2u];
                                let _e1777 = i32(_e1776);
                                if (_e1777 > 0i) {
                                    let _e1784 = (fract((52.982918f * fract(dot(_e164, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_5969_ = vec2<f32>(cos(_e1784), sin(_e1784));
                                    phi_5967_ = 0f;
                                    phi_5966_ = 0f;
                                    phi_5965_ = 0i;
                                    loop {
                                        let _e1791 = phi_5969_;
                                        let _e1793 = phi_5967_;
                                        let _e1795 = phi_5966_;
                                        let _e1797 = phi_5965_;
                                        local_35 = _e1795;
                                        local_36 = _e1793;
                                        if (_e1797 < _e1777) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1801 = ((f32(_e1797) + 0.5f) * (1f / f32(_e1777)));
                                            let _e1805 = (1f - (0.5f * _e1801));
                                            let _e1810 = clamp((_e1760 + ((_e1791 * sqrt(_e1801)) * (_e1763 * _e1758))), _e1772.xy, _e1772.zw);
                                            let _e1815 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1810.x, _e1810.y, _e1730).xy, _e1730);
                                            phi_5969_ = vec2<f32>(((_e1791.x * -0.7373688f) - (_e1791.y * 0.6754903f)), ((_e1791.x * 0.6754903f) + (_e1791.y * -0.7373688f)));
                                            phi_5967_ = (_e1793 + _e1805);
                                            phi_5966_ = (_e1795 + (_e1805 * _e1815));
                                            phi_5965_ = (_e1797 + 1i);
                                        }
                                    }
                                    let _e1830 = local_35;
                                    let _e1832 = local_36;
                                    phi_5968_ = (_e1830 / _e1832);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1837 = global.member_22[2u];
                                        let _e1838 = i32(_e1837);
                                        if (_e1838 <= 0i) {
                                            let _e1842 = clamp(_e1760, _e1772.xy, _e1772.zw);
                                            let _e1847 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1842.x, _e1842.y, _e1730).xy, _e1730);
                                            phi_5964_ = _e1847;
                                            break;
                                        }
                                        let _e1849 = ((_e1760 / _e1763) + vec2<f32>(0.5f, 0.5f));
                                        let _e1850 = floor(_e1849);
                                        let _e1851 = (_e1849 - _e1850);
                                        let _e1853 = (_e1838 == 1i);
                                        if _e1853 {
                                            let _e1854 = (_e1851 * 2f);
                                            local[0i] = (vec2<f32>(3f, 3f) - _e1854);
                                            local[1i] = (vec2<f32>(1f, 1f) + _e1854);
                                            let _e1860 = local[0i];
                                            local_1[0i] = (((vec2<f32>(2f, 2f) - _e1851) / _e1860) - vec2<f32>(1f, 1f));
                                            let _e1864 = local[1i];
                                            local_1[1i] = ((_e1851 / _e1864) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1868 = (_e1851 * 3f);
                                            local[0i] = (vec2<f32>(4f, 4f) - _e1868);
                                            local[1i] = vec2<f32>(7f, 7f);
                                            local[2i] = (vec2<f32>(1f, 1f) + _e1868);
                                            let _e1876 = local[0i];
                                            local_1[0i] = (((vec2<f32>(3f, 3f) - (_e1851 * 2f)) / _e1876) - vec2<f32>(2f, 2f));
                                            let _e1881 = local[1i];
                                            local_1[1i] = ((vec2<f32>(3f, 3f) + _e1851) / _e1881);
                                            let _e1884 = local[2i];
                                            local_1[2i] = ((_e1851 / _e1884) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1889 = select(3i, 2i, _e1853);
                                        phi_5957_ = 0f;
                                        phi_5954_ = 0i;
                                        loop {
                                            let _e1891 = phi_5957_;
                                            let _e1893 = phi_5954_;
                                            local_37 = _e1891;
                                            if (_e1893 < _e1889) {
                                                phi_5963_ = _e1891;
                                                phi_5960_ = 0i;
                                                loop {
                                                    let _e1896 = phi_5963_;
                                                    let _e1898 = phi_5960_;
                                                    local_42 = _e1896;
                                                    if (_e1898 < _e1889) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1902 = local_1[_e1898][0u];
                                                        let _e1905 = local_1[_e1893][1u];
                                                        let _e1911 = clamp((_e1763 * ((_e1850 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1902, _e1905))), _e1772.xy, _e1772.zw);
                                                        let _e1914 = local[_e1898][0u];
                                                        let _e1917 = local[_e1893][1u];
                                                        let _e1923 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1911.x, _e1911.y, _e1730).xy, _e1730);
                                                        phi_5963_ = (_e1896 + ((_e1914 * _e1917) * _e1923));
                                                        phi_5960_ = (_e1898 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e2107 = local_42;
                                                phi_5957_ = _e2107;
                                                phi_5954_ = (_e1893 + 1i);
                                            }
                                        }
                                        let _e1929 = local_37;
                                        phi_5964_ = (_e1929 * select(0.0069444445f, 0.0625f, _e1853));
                                        break;
                                    }
                                }
                                let _e1932 = phi_5964_;
                                phi_5968_ = _e1932;
                                break;
                            }
                        }
                        let _e1934 = phi_5968_;
                        phi_5986_ = _e1934;
                        break;
                    }
                }
                let _e1936 = phi_5986_;
                let _e1939 = normalize((_e1390 + _e323));
                let _e1941 = clamp(dot(_e322, _e1390), 0f, 1f);
                let _e1943 = clamp(dot(_e322, _e1939), 0f, 1f);
                let _e1948 = (vec3<f32>(0.96f, 0.96f, 0.96f) * pow((1f - clamp(dot(_e323, _e1939), 0f, 1f)), 5f));
                let _e1952 = (((_e1943 * _e1943) * _e1015) + 1f);
                local_40 = (_e1358 + (((((vec3<f32>(0.96f, 0.96f, 0.96f) - _e1948) * _e359) + (((vec3<f32>(0.04f, 0.04f, 0.04f) + _e1948) * ((_e1013 / ((3.1415927f * _e1952) * _e1952)) * (0.5f / max(((_e1941 * _e1025) + (_e1002 * sqrt((((_e1941 * _e1941) * _e1022) + _e1013)))), 0.00001f)))) * 3.1415927f)) * _e1941) * ((_e1393.xyz * ((((_e1387 * _e1387) * _e1404) * _e1404) / max(_e1382, 0.0001f))) * _e1936)));
                continue;
            } else {
                break;
            }
            continuing {
                let _e2074 = local_40;
                phi_5903_ = _e2074;
                phi_5901_ = (_e1360 + bitcast<u32>(1i));
            }
        }
        let _e2117 = local_43;
        phi_5902_ = _e2117;
    }
    let _e1977 = phi_5902_;
    let _e1980 = global_9.member_4[0u];
    let _e1987 = global.member_7[3u];
    let _e1992 = global.member_7;
    let _e1995 = mix((_e1977 + (_e359 * _e1980)), _e1992.xyz, vec3((1f - exp((-(length(_e310)) * _e1987)))));
    global_16 = vec4<f32>(_e1995.x, _e1995.y, _e1995.z, _e378);
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>) -> @location(0) vec4<f32> {
    global_3 = param;
    function_();
    let _e3 = global_16;
    return _e3;
}

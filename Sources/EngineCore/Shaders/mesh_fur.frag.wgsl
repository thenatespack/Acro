// Generated from mesh_fur.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: d722449cbfa63fff
// glsl-fnv1a64: be42f480620b7c36

diagnostic(off, derivative_uniformity);

struct type_17 {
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
}

struct type_32 {
    member: array<vec4<f32>, 1024>,
}

struct type_37 {
    member: array<vec4<u32>, 1024>,
}

struct type_42 {
    member: array<vec4<f32>, 8>,
    member_1: array<vec4<f32>, 8>,
}

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @location(1) member_1: vec2<f32>,
}

@group(0) @binding(0) 
var<uniform> global: type_17;
@group(1) @binding(0) 
var global_1: texture_depth_2d;
var<private> global_2: vec4<f32>;
@group(2) @binding(14) 
var global_3: texture_2d<f32>;
@group(1) @binding(1) 
var global_4: sampler_comparison;
@group(2) @binding(17) 
var global_5: sampler;
@group(2) @binding(3) 
var<uniform> global_6: type_32;
var<private> global_7: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_8: type_32;
@group(2) @binding(5) 
var<uniform> global_9: type_32;
@group(2) @binding(6) 
var<uniform> global_10: type_37;
@group(2) @binding(7) 
var<uniform> global_11: type_37;
@group(2) @binding(2) 
var<uniform> global_12: type_42;
var<private> global_13: vec4<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec2<f32>;
@group(2) @binding(10) 
var global_16: texture_2d<f32>;
var<private> global_17: vec3<f32>;
var<private> global_18: vec4<f32>;
var<private> global_19: vec3<f32>;
var<private> global_20: bool;
var<private> global_21: vec3<f32>;
var<private> global_22: vec4<f32>;
var<private> global_23: vec4<f32>;
var<private> global_24: vec2<f32>;
var<private> global_25: vec4<f32>;
var<private> global_26: vec4<f32>;

fn function_() {
    var local: array<vec2<f32>, 3>;
    var local_1: array<vec2<f32>, 3>;
    var local_2: array<vec2<f32>, 3>;
    var local_3: array<vec2<f32>, 3>;
    var local_4: array<vec3<f32>, 6>;
    var local_5: array<vec3<f32>, 6>;
    var local_6: array<f32, 9>;
    var local_7: array<vec3<f32>, 4>;
    var local_8: array<vec3<f32>, 4>;
    var phi_2844_: bool;
    var phi_3668_: bool;
    var phi_8077_: f32;
    var phi_8076_: f32;
    var phi_8115_: f32;
    var phi_8112_: f32;
    var phi_8116_: f32;
    var phi_8114_: f32;
    var phi_8113_: f32;
    var phi_8110_: f32;
    var phi_8107_: f32;
    var phi_8111_: f32;
    var phi_8109_: f32;
    var phi_8108_: f32;
    var phi_8139_: f32;
    var phi_8080_: vec3<f32>;
    var phi_8074_: f32;
    var phi_8078_: f32;
    var phi_8154_: f32;
    var phi_8101_: f32;
    var phi_8095_: f32;
    var phi_8082_: vec3<f32>;
    var phi_8084_: vec3<f32>;
    var phi_8088_: vec3<f32>;
    var phi_8089_: vec3<f32>;
    var phi_8124_: f32;
    var phi_8090_: f32;
    var phi_8129_: f32;
    var phi_8121_: f32;
    var phi_8106_: f32;
    var phi_8146_: f32;
    var phi_8130_: f32;
    var phi_8128_: f32;
    var phi_8118_: f32;
    var phi_8117_: f32;
    var local_9: bool;
    var phi_8162_: f32;
    var phi_2953_: bool;
    var phi_8163_: f32;
    var phi_8164_: vec2<f32>;
    var phi_8167_: f32;
    var phi_8166_: f32;
    var phi_8168_: f32;
    var phi_8169_: f32;
    var phi_8250_: f32;
    var phi_3202_: bool;
    var phi_8173_: vec3<f32>;
    var phi_8174_: i32;
    var phi_5424_: bool;
    var local_10: i32;
    var local_11: i32;
    var local_12: i32;
    var phi_5545_: bool;
    var phi_5552_: bool;
    var phi_5559_: bool;
    var local_13: i32;
    var local_14: i32;
    var local_15: i32;
    var phi_8176_: f32;
    var local_16: i32;
    var local_17: i32;
    var local_18: i32;
    var phi_5709_: bool;
    var phi_5716_: bool;
    var phi_5723_: bool;
    var phi_8181_: f32;
    var phi_8194_: f32;
    var phi_8191_: vec3<f32>;
    var phi_8193_: f32;
    var phi_8190_: vec3<f32>;
    var phi_8196_: vec3<f32>;
    var phi_8195_: f32;
    var phi_8243_: f32;
    var phi_8242_: vec3<f32>;
    var phi_8244_: f32;
    var phi_8267_: vec3<f32>;
    var phi_8266_: i32;
    var local_19: vec3<f32>;
    var phi_8268_: vec3<f32>;
    var phi_8280_: vec3<f32>;
    var phi_8276_: u32;
    var phi_6590_: bool;
    var phi_6597_: bool;
    var phi_6604_: bool;
    var phi_6611_: bool;
    var phi_8351_: vec2<f32>;
    var phi_8349_: f32;
    var phi_8348_: f32;
    var phi_8347_: i32;
    var local_20: f32;
    var local_21: f32;
    var phi_8339_: f32;
    var phi_8336_: i32;
    var phi_8345_: f32;
    var phi_8342_: i32;
    var local_22: f32;
    var phi_8346_: f32;
    var phi_8350_: f32;
    var phi_6683_: bool;
    var phi_8319_: i32;
    var phi_8318_: i32;
    var phi_8316_: f32;
    var phi_8335_: vec2<f32>;
    var phi_8333_: f32;
    var phi_8332_: f32;
    var phi_8331_: i32;
    var local_23: f32;
    var local_24: f32;
    var phi_8323_: f32;
    var phi_8320_: i32;
    var phi_8329_: f32;
    var phi_8326_: i32;
    var local_25: f32;
    var phi_8330_: f32;
    var phi_8334_: f32;
    var phi_8352_: f32;
    var phi_8353_: f32;
    var phi_8397_: f32;
    var phi_8279_: vec3<f32>;
    var phi_8277_: f32;
    var phi_8282_: f32;
    var phi_8283_: vec3<f32>;
    var phi_8312_: vec2<f32>;
    var local_26: vec3<f32>;
    var local_27: f32;
    var local_28: f32;
    var local_29: vec3<f32>;

    let _e231 = global_13[0u];
    let _e233 = global_13[2u];
    let _e234 = (_e233 > 0.5f);
    phi_2844_ = _e234;
    if _e234 {
        phi_2844_ = (_e233 < 1.5f);
    }
    let _e237 = phi_2844_;
    let _e238 = (_e233 > 1.5f);
    let _e240 = global_13[3u];
    let _e241 = (_e240 > 0.5f);
    let _e244 = global_12.member_1[0i];
    let _e247 = global_12.member_1[2i];
    let _e249 = global.member_6;
    let _e250 = _e249.xyz;
    let _e251 = global_7;
    let _e252 = (_e250 - _e251);
    let _e253 = normalize(_e252);
    let _e254 = dpdx(_e251);
    let _e255 = dpdy(_e251);
    let _e256 = cross(_e254, _e255);
    switch bitcast<i32>(0u) {
        default: {
            phi_3668_ = _e234;
            if _e234 {
                phi_3668_ = (_e233 < 1.5f);
            }
            let _e260 = phi_3668_;
            let _e263 = global_12.member_1[1i];
            let _e264 = global_14;
            let _e265 = dpdx(_e264);
            let _e266 = dpdy(_e264);
            let _e268 = global_15[0u];
            let _e269 = dpdx(_e268);
            let _e270 = dpdy(_e268);
            let _e271 = vec2<f32>(_e269, _e270);
            let _e275 = global_12.member_1[6i][2u];
            let _e277 = !(_e238);
            phi_8076_ = 1f;
            local_9 = _e277;
            if ((_e275 > 0.5f) && _e277) {
                let _e279 = global_15;
                let _e280 = textureSample(global_16, global_5, _e279);
                let _e285 = global_12.member_1[6i][3u];
                phi_8077_ = _e280.x;
                if (_e285 > 0.5f) {
                    phi_8077_ = (1f - _e280.x);
                }
                let _e289 = phi_8077_;
                phi_8076_ = _e289;
            }
            let _e291 = phi_8076_;
            if _e241 {
                if (_e291 < 0.02f) {
                    phi_8146_ = 0f;
                    phi_8130_ = 0f;
                    phi_8128_ = 0.5f;
                    phi_8118_ = 0f;
                    phi_8117_ = 0f;
                    break;
                }
                let _e300 = bitcast<vec3<u32>>((vec3<i32>(floor((_e264 / vec3(max(_e244.y, 0.00001f))))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e308 = (((_e300.x * 1597334677u) ^ (_e300.y * 3812015801u)) ^ (_e300.z * 2798796415u));
                let _e312 = ((_e308 ^ (_e308 >> bitcast<u32>(15i))) * 2246822519u);
                let _e316 = ((_e312 ^ (_e312 >> bitcast<u32>(13i))) * 3266489917u);
                let _e320 = ((_e316 ^ (_e316 >> bitcast<u32>(16i))) * 668265263u);
                phi_8146_ = 0f;
                phi_8130_ = 0f;
                phi_8128_ = (vec3<f32>(f32(), f32(), f32(((_e320 ^ (_e320 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).z;
                phi_8118_ = 0f;
                phi_8117_ = 1f;
                break;
            }
            if _e260 {
                let _e332 = global_12.member_1[4i][3u];
                let _e333 = max(_e332, 1f);
                let _e334 = (_e268 * _e333);
                let _e336 = (length(_e271) * _e333);
                let _e338 = global_13[1u];
                let _e342 = smoothstep(0.45f, 1.3f, _e336);
                let _e354 = ((min(mix(_e244.z, _e244.w, _e231), 1f) * clamp(((1f - _e231) / max(_e247.y, 0.02f)), 0f, 1f)) * (1f - smoothstep(0.75f, 1f, _e231)));
                phi_8116_ = 0.5f;
                phi_8114_ = _e231;
                phi_8113_ = _e354;
                if (_e342 < 0.999f) {
                    let _e360 = bitcast<vec3<u32>>((vec3<i32>(vec3<f32>(floor(_e334), floor((_e338 * 65535f)), 7f)) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                    let _e368 = (((_e360.x * 1597334677u) ^ (_e360.y * 3812015801u)) ^ (_e360.z * 2798796415u));
                    let _e372 = ((_e368 ^ (_e368 >> bitcast<u32>(15i))) * 2246822519u);
                    let _e375 = (_e372 ^ (_e372 >> bitcast<u32>(13i)));
                    let _e376 = (_e375 * 3266489917u);
                    let _e379 = (_e376 ^ (_e376 >> bitcast<u32>(16i)));
                    let _e380 = (_e379 * 668265263u);
                    let _e391 = (vec3<f32>(f32((_e375 & 65535u)), f32((_e379 & 65535u)), f32(((_e380 ^ (_e380 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f));
                    let _e401 = (1f - (_e247.y * _e391.y));
                    phi_8115_ = _e231;
                    phi_8112_ = 0f;
                    if (_e231 <= _e401) {
                        let _e404 = (_e231 / max(_e401, 0.001f));
                        let _e406 = (mix(_e244.z, _e244.w, _e404) * 0.5f);
                        let _e408 = (0.5f * max(_e336, 0.0001f));
                        let _e409 = max(_e406, _e408);
                        phi_8115_ = mix(_e404, _e231, _e342);
                        phi_8112_ = (((1f - smoothstep((_e409 - _e408), (_e409 + _e408), abs(((fract(_e334) - 0.5f) + ((_e391.x - 0.5f) * 0.3f))))) * (_e406 / _e409)) * (1f - smoothstep(0.75f, 1f, _e404)));
                    }
                    let _e421 = phi_8115_;
                    let _e423 = phi_8112_;
                    phi_8116_ = mix(_e391.z, 0.5f, _e342);
                    phi_8114_ = _e421;
                    phi_8113_ = mix(_e423, _e354, _e342);
                }
                let _e428 = phi_8116_;
                let _e430 = phi_8114_;
                let _e432 = phi_8113_;
                phi_8146_ = 0f;
                phi_8130_ = 0f;
                phi_8128_ = _e428;
                phi_8118_ = _e430;
                phi_8117_ = _e432;
                break;
            }
            if _e238 {
                let _e433 = length(_e271);
                let _e435 = max(_e247.y, 0.3f);
                let _e436 = smoothstep(0.45f, 1.3f, _e433);
                let _e448 = ((min(mix(_e244.z, _e244.w, _e231), 1f) * clamp(((1f - _e231) / max(_e435, 0.02f)), 0f, 1f)) * (1f - smoothstep(0.75f, 1f, _e231)));
                phi_8111_ = 0.5f;
                phi_8109_ = _e231;
                phi_8108_ = _e448;
                if (_e436 < 0.999f) {
                    let _e454 = bitcast<vec3<u32>>((vec3<i32>(vec3<f32>(floor(_e268), 3f, 7f)) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                    let _e462 = (((_e454.x * 1597334677u) ^ (_e454.y * 3812015801u)) ^ (_e454.z * 2798796415u));
                    let _e466 = ((_e462 ^ (_e462 >> bitcast<u32>(15i))) * 2246822519u);
                    let _e469 = (_e466 ^ (_e466 >> bitcast<u32>(13i)));
                    let _e470 = (_e469 * 3266489917u);
                    let _e473 = (_e470 ^ (_e470 >> bitcast<u32>(16i)));
                    let _e474 = (_e473 * 668265263u);
                    let _e485 = (vec3<f32>(f32((_e469 & 65535u)), f32((_e473 & 65535u)), f32(((_e474 ^ (_e474 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f));
                    let _e495 = (1f - (_e435 * _e485.y));
                    phi_8110_ = _e231;
                    phi_8107_ = 0f;
                    if (_e231 <= _e495) {
                        let _e498 = (_e231 / max(_e495, 0.001f));
                        let _e500 = (mix(_e244.z, _e244.w, _e498) * 0.5f);
                        let _e502 = (0.5f * max(_e433, 0.0001f));
                        let _e503 = max(_e500, _e502);
                        phi_8110_ = mix(_e498, _e231, _e436);
                        phi_8107_ = (((1f - smoothstep((_e503 - _e502), (_e503 + _e502), abs(((fract(_e268) - 0.5f) + ((_e485.x - 0.5f) * 0.3f))))) * (_e500 / _e503)) * (1f - smoothstep(0.75f, 1f, _e498)));
                    }
                    let _e515 = phi_8110_;
                    let _e517 = phi_8107_;
                    phi_8111_ = mix(_e485.z, 0.5f, _e436);
                    phi_8109_ = _e515;
                    phi_8108_ = mix(_e517, _e448, _e436);
                }
                let _e522 = phi_8111_;
                let _e524 = phi_8109_;
                let _e526 = phi_8108_;
                phi_8146_ = 0f;
                phi_8130_ = 0f;
                phi_8128_ = _e522;
                phi_8118_ = _e524;
                phi_8117_ = (((_e526 * 0.6f) * smoothstep(0f, 0.35f, _e231)) * (1f - smoothstep(0.3f, 0.9f, _e433)));
                break;
            }
            let _e534 = max(_e244.y, 0.00001f);
            let _e535 = global_17;
            let _e536 = normalize(_e535);
            phi_8139_ = 0f;
            phi_8080_ = _e264;
            phi_8074_ = 1f;
            if (_e263.x > 0f) {
                let _e539 = (_e534 * 4f);
                let _e542 = floor((_e264 / vec3(_e539)));
                let _e547 = bitcast<vec3<u32>>((vec3<i32>((_e542 + vec3<f32>(31f, 17f, 5f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e555 = (((_e547.x * 1597334677u) ^ (_e547.y * 3812015801u)) ^ (_e547.z * 2798796415u));
                let _e559 = ((_e555 ^ (_e555 >> bitcast<u32>(15i))) * 2246822519u);
                let _e562 = (_e559 ^ (_e559 >> bitcast<u32>(13i)));
                let _e563 = (_e562 * 3266489917u);
                let _e566 = (_e563 ^ (_e563 >> bitcast<u32>(16i)));
                let _e567 = (_e566 * 668265263u);
                let _e582 = (((_e542 + vec3<f32>(0.5f, 0.5f, 0.5f)) + (((vec3<f32>(f32((_e562 & 65535u)), f32((_e566 & 65535u)), f32(((_e567 ^ (_e567 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)) - vec3<f32>(0.5f, 0.5f, 0.5f)) * 0.6f)) * _e539);
                let _e586 = (_e582 - (_e536 * dot((_e582 - _e264), _e536)));
                let _e587 = (_e264 - _e586);
                let _e596 = (1f / (1f - min(((_e263.x * _e231) * 0.85f), 0.9f)));
                phi_8139_ = (_e263.x * smoothstep(0.15f, 0.6f, (length(_e587) / _e539)));
                phi_8080_ = (_e586 + (_e587 * _e596));
                phi_8074_ = _e596;
            }
            let _e600 = phi_8139_;
            let _e602 = phi_8080_;
            let _e604 = phi_8074_;
            let _e608 = ((_e265 - (_e536 * dot(_e265, _e536))) * _e604);
            let _e612 = ((_e266 - (_e536 * dot(_e266, _e536))) * _e604);
            let _e617 = (sqrt(max(dot(_e608, _e608), dot(_e612, _e612))) / _e534);
            let _e618 = smoothstep(0.6f, 1.6f, _e617);
            let _e619 = min(_e291, 1f);
            let _e622 = mix(_e244.z, _e244.w, _e231);
            phi_8154_ = 0f;
            phi_8101_ = 0.5f;
            phi_8095_ = 0f;
            if ((_e618 > 0.001f) && (_e619 > 0.01f)) {
                let _e628 = smoothstep(2f, 5f, _e617);
                if (_e618 >= 1f) {
                    phi_8078_ = (1f + step(1f, _e628));
                } else {
                    phi_8078_ = 0f;
                }
                let _e633 = phi_8078_;
                let _e636 = (_e264 / vec3((_e534 * 3f)));
                let _e637 = floor(_e636);
                let _e638 = (_e636 - _e637);
                let _e642 = ((_e638 * _e638) * (vec3<f32>(3f, 3f, 3f) - (_e638 * 2f)));
                let _e645 = bitcast<vec3<u32>>((vec3<i32>(_e637) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e653 = (((_e645.x * 1597334677u) ^ (_e645.y * 3812015801u)) ^ (_e645.z * 2798796415u));
                let _e657 = ((_e653 ^ (_e653 >> bitcast<u32>(15i))) * 2246822519u);
                let _e660 = (_e657 ^ (_e657 >> bitcast<u32>(13i)));
                let _e661 = (_e660 * 3266489917u);
                let _e675 = bitcast<vec3<u32>>((vec3<i32>((_e637 + vec3<f32>(1f, 0f, 0f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e683 = (((_e675.x * 1597334677u) ^ (_e675.y * 3812015801u)) ^ (_e675.z * 2798796415u));
                let _e687 = ((_e683 ^ (_e683 >> bitcast<u32>(15i))) * 2246822519u);
                let _e690 = (_e687 ^ (_e687 >> bitcast<u32>(13i)));
                let _e691 = (_e690 * 3266489917u);
                let _e703 = vec2(_e642.x);
                let _e708 = bitcast<vec3<u32>>((vec3<i32>((_e637 + vec3<f32>(0f, 1f, 0f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e716 = (((_e708.x * 1597334677u) ^ (_e708.y * 3812015801u)) ^ (_e708.z * 2798796415u));
                let _e720 = ((_e716 ^ (_e716 >> bitcast<u32>(15i))) * 2246822519u);
                let _e723 = (_e720 ^ (_e720 >> bitcast<u32>(13i)));
                let _e724 = (_e723 * 3266489917u);
                let _e738 = bitcast<vec3<u32>>((vec3<i32>((_e637 + vec3<f32>(1f, 1f, 0f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e746 = (((_e738.x * 1597334677u) ^ (_e738.y * 3812015801u)) ^ (_e738.z * 2798796415u));
                let _e750 = ((_e746 ^ (_e746 >> bitcast<u32>(15i))) * 2246822519u);
                let _e753 = (_e750 ^ (_e750 >> bitcast<u32>(13i)));
                let _e754 = (_e753 * 3266489917u);
                let _e767 = vec2(_e642.y);
                let _e772 = bitcast<vec3<u32>>((vec3<i32>((_e637 + vec3<f32>(0f, 0f, 1f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e780 = (((_e772.x * 1597334677u) ^ (_e772.y * 3812015801u)) ^ (_e772.z * 2798796415u));
                let _e784 = ((_e780 ^ (_e780 >> bitcast<u32>(15i))) * 2246822519u);
                let _e787 = (_e784 ^ (_e784 >> bitcast<u32>(13i)));
                let _e788 = (_e787 * 3266489917u);
                let _e802 = bitcast<vec3<u32>>((vec3<i32>((_e637 + vec3<f32>(1f, 0f, 1f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e810 = (((_e802.x * 1597334677u) ^ (_e802.y * 3812015801u)) ^ (_e802.z * 2798796415u));
                let _e814 = ((_e810 ^ (_e810 >> bitcast<u32>(15i))) * 2246822519u);
                let _e817 = (_e814 ^ (_e814 >> bitcast<u32>(13i)));
                let _e818 = (_e817 * 3266489917u);
                let _e833 = bitcast<vec3<u32>>((vec3<i32>((_e637 + vec3<f32>(0f, 1f, 1f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e841 = (((_e833.x * 1597334677u) ^ (_e833.y * 3812015801u)) ^ (_e833.z * 2798796415u));
                let _e845 = ((_e841 ^ (_e841 >> bitcast<u32>(15i))) * 2246822519u);
                let _e848 = (_e845 ^ (_e845 >> bitcast<u32>(13i)));
                let _e849 = (_e848 * 3266489917u);
                let _e863 = bitcast<vec3<u32>>((vec3<i32>((_e637 + vec3<f32>(1f, 1f, 1f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e871 = (((_e863.x * 1597334677u) ^ (_e863.y * 3812015801u)) ^ (_e863.z * 2798796415u));
                let _e875 = ((_e871 ^ (_e871 >> bitcast<u32>(15i))) * 2246822519u);
                let _e878 = (_e875 ^ (_e875 >> bitcast<u32>(13i)));
                let _e879 = (_e878 * 3266489917u);
                let _e894 = mix(mix(mix((vec3<f32>(f32((_e660 & 65535u)), f32(((_e661 ^ (_e661 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, (vec3<f32>(f32((_e690 & 65535u)), f32(((_e691 ^ (_e691 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, _e703), mix((vec3<f32>(f32((_e723 & 65535u)), f32(((_e724 ^ (_e724 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, (vec3<f32>(f32((_e753 & 65535u)), f32(((_e754 ^ (_e754 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, _e703), _e767), mix(mix((vec3<f32>(f32((_e787 & 65535u)), f32(((_e788 ^ (_e788 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, (vec3<f32>(f32((_e817 & 65535u)), f32(((_e818 ^ (_e818 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, _e703), mix((vec3<f32>(f32((_e848 & 65535u)), f32(((_e849 ^ (_e849 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, (vec3<f32>(f32((_e878 & 65535u)), f32(((_e879 ^ (_e879 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, _e703), _e767), vec2(_e642.z));
                let _e901 = (_e231 / _e619);
                phi_8154_ = _e633;
                phi_8101_ = mix(_e894.y, 0.5f, _e628);
                phi_8095_ = ((0.7853982f * (_e622 * _e622)) * mix(clamp(((((1f - (_e247.y * _e894.x)) - _e901) / max((_e247.y * 0.35f), 0.04f)) + 0.5f), 0f, 1f), clamp(((1f - _e901) / max(_e247.y, 0.02f)), 0f, 1f), _e628));
            }
            let _e915 = phi_8154_;
            let _e917 = phi_8101_;
            let _e919 = phi_8095_;
            phi_8129_ = _e917;
            phi_8121_ = _e231;
            phi_8106_ = _e919;
            if (_e618 < 0.999f) {
                let _e923 = floor((_e602 / vec3(_e534)));
                let _e926 = bitcast<vec3<u32>>((vec3<i32>(_e923) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e934 = (((_e926.x * 1597334677u) ^ (_e926.y * 3812015801u)) ^ (_e926.z * 2798796415u));
                let _e938 = ((_e934 ^ (_e934 >> bitcast<u32>(15i))) * 2246822519u);
                let _e941 = (_e938 ^ (_e938 >> bitcast<u32>(13i)));
                let _e942 = (_e941 * 3266489917u);
                let _e945 = (_e942 ^ (_e942 >> bitcast<u32>(16i)));
                let _e946 = (_e945 * 668265263u);
                let _e957 = (vec3<f32>(f32((_e941 & 65535u)), f32((_e945 & 65535u)), f32(((_e946 ^ (_e946 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f));
                let _e962 = (((_e923 + vec3<f32>(0.5f, 0.5f, 0.5f)) + ((_e957 - vec3<f32>(0.5f, 0.5f, 0.5f)) * 0.5f)) * _e534);
                if (abs(_e536.y) < 0.9f) {
                    phi_8082_ = cross(_e536, vec3<f32>(0f, 1f, 0f));
                } else {
                    phi_8082_ = cross(_e536, vec3<f32>(1f, 0f, 0f));
                }
                let _e969 = phi_8082_;
                let _e970 = normalize(_e969);
                phi_8084_ = _e962;
                if (_e263.y > 0f) {
                    let _e977 = ((_e231 * 12.566f) + (_e957.x * 6.283f));
                    phi_8084_ = (_e962 + (((_e970 * cos(_e977)) + (cross(_e536, _e970) * sin(_e977))) * ((_e263.y * 0.3f) * _e534)));
                }
                let _e988 = phi_8084_;
                phi_8088_ = _e988;
                if (_e263.z > 0f) {
                    let _e991 = (_e231 * 4f);
                    let _e993 = (floor(_e991) * 7f);
                    let _e998 = bitcast<vec3<u32>>((vec3<i32>((_e923 + vec3<f32>(_e993, 3f, 11f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                    let _e1006 = (((_e998.x * 1597334677u) ^ (_e998.y * 3812015801u)) ^ (_e998.z * 2798796415u));
                    let _e1010 = ((_e1006 ^ (_e1006 >> bitcast<u32>(15i))) * 2246822519u);
                    let _e1013 = (_e1010 ^ (_e1010 >> bitcast<u32>(13i)));
                    let _e1014 = (_e1013 * 3266489917u);
                    let _e1017 = (_e1014 ^ (_e1014 >> bitcast<u32>(16i)));
                    let _e1018 = (_e1017 * 668265263u);
                    let _e1035 = bitcast<vec3<u32>>((vec3<i32>((_e923 + vec3<f32>((_e993 + 7f), 3f, 11f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                    let _e1043 = (((_e1035.x * 1597334677u) ^ (_e1035.y * 3812015801u)) ^ (_e1035.z * 2798796415u));
                    let _e1047 = ((_e1043 ^ (_e1043 >> bitcast<u32>(15i))) * 2246822519u);
                    let _e1050 = (_e1047 ^ (_e1047 >> bitcast<u32>(13i)));
                    let _e1051 = (_e1050 * 3266489917u);
                    let _e1054 = (_e1051 ^ (_e1051 >> bitcast<u32>(16i)));
                    let _e1055 = (_e1054 * 668265263u);
                    phi_8088_ = (_e988 + ((mix((vec3<f32>(f32((_e1013 & 65535u)), f32((_e1017 & 65535u)), f32(((_e1018 ^ (_e1018 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)), (vec3<f32>(f32((_e1050 & 65535u)), f32((_e1054 & 65535u)), f32(((_e1055 ^ (_e1055 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)), vec3(smoothstep(0f, 1f, fract(_e991)))) - vec3<f32>(0.5f, 0.5f, 0.5f)) * (((_e263.z * 0.4f) * _e534) * _e231)));
                }
                let _e1078 = phi_8088_;
                let _e1079 = (_e602 - _e1078);
                let _e1082 = (_e1079 - (_e536 * dot(_e1079, _e536)));
                let _e1087 = ((1f - (_e247.y * _e957.y)) * _e619);
                phi_8124_ = _e231;
                phi_8090_ = 0f;
                if (_e231 <= _e1087) {
                    let _e1090 = (_e231 / max(_e1087, 0.001f));
                    let _e1093 = ((mix(_e244.z, _e244.w, _e1090) * 0.5f) * _e534);
                    let _e1094 = length(_e1082);
                    if (_e1094 > 0.000000001f) {
                        phi_8089_ = (_e1082 / vec3(_e1094));
                    } else {
                        phi_8089_ = _e970;
                    }
                    let _e1099 = phi_8089_;
                    let _e1100 = dot(_e608, _e1099);
                    let _e1102 = dot(_e612, _e1099);
                    let _e1108 = (0.5f * max(sqrt(((_e1100 * _e1100) + (_e1102 * _e1102))), (_e534 * 0.001f)));
                    let _e1109 = max(_e1093, _e1108);
                    let _e1110 = (_e1093 / _e1109);
                    phi_8124_ = mix(_e1090, _e231, _e618);
                    phi_8090_ = (((1f - smoothstep((_e1109 - _e1108), (_e1109 + _e1108), _e1094)) * _e1110) * _e1110);
                }
                let _e1119 = phi_8124_;
                let _e1121 = phi_8090_;
                phi_8129_ = mix(_e957.z, _e917, _e618);
                phi_8121_ = _e1119;
                phi_8106_ = mix(_e1121, _e919, _e618);
            }
            let _e1126 = phi_8129_;
            let _e1128 = phi_8121_;
            let _e1130 = phi_8106_;
            phi_8146_ = _e915;
            phi_8130_ = _e600;
            phi_8128_ = _e1126;
            phi_8118_ = _e1128;
            phi_8117_ = _e1130;
            break;
        }
    }
    let _e1132 = phi_8146_;
    let _e1134 = phi_8130_;
    let _e1136 = phi_8128_;
    let _e1138 = phi_8118_;
    let _e1140 = phi_8117_;
    let _e1142 = global_18[3u];
    let _e1143 = floor(_e1142);
    let _e1144 = (_e1142 - _e1143);
    let _e1145 = !(_e237);
    let _e1147 = local_9;
    let _e1150 = ((_e1145 && _e1147) && !(_e241));
    phi_8162_ = _e1140;
    if (_e1150 && (_e1144 > 0.005f)) {
        phi_8162_ = (1f - pow((1f - min(_e1140, 0.999f)), (1f + ((_e1144 - 0.01f) * 8.163265f))));
    }
    let _e1161 = phi_8162_;
    let _e1165 = ((_e1150 && (_e1132 > 0.5f)) && (_e1143 >= 8f));
    phi_2953_ = _e1165;
    if _e1165 {
        let _e1166 = global_19;
        phi_2953_ = (abs(dot(normalize(_e1166), _e253)) > 0.45f);
    }
    let _e1172 = phi_2953_;
    phi_8163_ = _e1161;
    if _e1172 {
        let _e1176 = select(2f, 4f, ((_e1132 > 1.5f) && (_e1143 >= 16f)));
        let _e1179 = floor(((_e231 * _e1143) + 0.5f));
        if ((_e1179 - (floor((_e1179 / _e1176)) * _e1176)) > 0.5f) {
            discard;
        }
        phi_8163_ = (1f - pow((1f - min(_e1161, 0.999f)), _e1176));
    }
    let _e1190 = phi_8163_;
    if _e237 {
        let _e1191 = global_19;
        let _e1201 = global_12.member_1[7i][0u];
        let _e1202 = clamp(_e1201, 1f, 8f);
        let _e1203 = global_2;
        if (_e1202 < 1.5f) {
            let _e1209 = global_12.member_1[7i][1u];
            phi_8164_ = (vec2<f32>(5.588238f, 3.1416f) * _e1209);
        } else {
            phi_8164_ = vec2<f32>(0f, 0f);
        }
        let _e1212 = phi_8164_;
        let _e1222 = global_13[1u];
        if (floor((((_e1190 * mix(0.35f, 1f, smoothstep(0.03f, 0.3f, abs(dot(normalize(_e1191), _e253))))) * _e1202) + fract(((fract((52.982918f * fract(dot((_e1203.xy + _e1212), vec2<f32>(0.06711056f, 0.00583715f))))) + (_e1136 * 0.618034f)) + (_e1222 * 0.414214f))))) < 0.5f) {
            discard;
        }
        phi_8166_ = 1f;
    } else {
        phi_8167_ = _e1190;
        if _e238 {
            let _e1229 = global_19;
            phi_8167_ = (_e1190 * (smoothstep(0.72f, 0.95f, (1f - abs(dot(normalize(_e1229), _e253)))) * smoothstep(0.08f, 0.35f, abs(dot((_e256 * inverseSqrt(max(dot(_e256, _e256), 0.00000000000000000001f))), _e253)))));
        }
        let _e1245 = phi_8167_;
        phi_8166_ = _e1245;
    }
    let _e1247 = phi_8166_;
    if (_e1247 < 0.004f) {
        discard;
    }
    let _e1251 = global_12.member_1[3i];
    let _e1255 = global_12.member_1[4i];
    let _e1257 = (_e1136 - 0.5f);
    let _e1267 = global_18;
    let _e1269 = ((mix(_e1251.xyz, _e1255.xyz, vec3(pow(_e1138, 0.8f))) * max((1f + ((_e1257 * 2f) * _e247.z)), 0f)) * _e1267.xyz);
    if _e237 {
        phi_8168_ = 3f;
    } else {
        phi_8168_ = (((_e244.x * (_e244.z + _e244.w)) * 0.5f) / max(_e244.y, 0.00001f));
    }
    let _e1280 = phi_8168_;
    let _e1286 = (1f - exp(((_e1280 * (1f - (0.6f * _e1134))) * -0.2f)));
    if _e241 {
        phi_8169_ = 1f;
    } else {
        phi_8169_ = (1f - select(_e231, _e1138, _e237));
    }
    let _e1291 = phi_8169_;
    let _e1300 = max(mix(exp(((_e1286 * -2.5f) * _e1291)), 1f, (0.3f * sqrt(clamp(dot(_e1269, vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f, 1f)))), 0.12f);
    phi_8250_ = _e1300;
    if _e237 {
        phi_8250_ = (_e1300 * mix(0.85f, 1f, _e1136));
    }
    let _e1304 = phi_8250_;
    let _e1305 = global_19;
    let _e1306 = normalize(_e1305);
    phi_3202_ = _e237;
    if _e237 {
        let _e1307 = global_20;
        phi_3202_ = !(_e1307);
    }
    let _e1310 = phi_3202_;
    phi_8173_ = _e1306;
    if _e1310 {
        phi_8173_ = -(_e1306);
    }
    let _e1313 = phi_8173_;
    let _e1314 = global_21;
    let _e1315 = normalize(_e1314);
    let _e1317 = global.member_4;
    let _e1319 = normalize(_e1317.xyz);
    let _e1321 = global_22[0u];
    let _e1322 = (_e1321 > 0.5f);
    let _e1327 = clamp(((_e244.x * 2f) / max((5f * _e1286), 1f)), 0.004f, 0.06f);
    let _e1330 = global.member_5[3u];
    phi_8243_ = 1f;
    phi_8242_ = _e1269;
    if ((_e1330 > 0.5f) && _e1322) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1336 = global.member_21[0u];
                let _e1337 = i32(_e1336);
                let _e1339 = global.member_20;
                let _e1344 = global.member_20[3u];
                let _e1345 = (dot(_e1339.xyz, _e251) + _e1344);
                phi_8174_ = 0i;
                loop {
                    let _e1347 = phi_8174_;
                    local_10 = _e1347;
                    local_11 = _e1347;
                    local_12 = _e1347;
                    local_13 = _e1347;
                    local_14 = _e1347;
                    local_15 = _e1347;
                    local_16 = _e1347;
                    local_17 = _e1347;
                    local_18 = _e1347;
                    let _e1349 = (_e1347 < (_e1337 - 1i));
                    phi_5424_ = _e1349;
                    if _e1349 {
                        let _e1352 = global.member_16[_e1347];
                        phi_5424_ = (_e1345 > _e1352);
                    }
                    let _e1355 = phi_5424_;
                    if _e1355 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_8174_ = (_e1347 + 1i);
                    }
                }
                let _e1359 = local_10;
                let _e1361 = global.member_16[_e1359];
                if (_e1345 > _e1361) {
                    phi_8196_ = vec3<f32>(1f, 1f, 1f);
                    phi_8195_ = 1f;
                    break;
                }
                let _e1365 = local_11;
                let _e1367 = global.member_18[_e1365];
                let _e1369 = (_e251 + (_e1313 * _e1367));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1373 = local_12;
                        let _e1375 = global.member_14[_e1373];
                        let _e1380 = (_e1375 * vec4<f32>(_e1369.x, _e1369.y, _e1369.z, 1f));
                        let _e1382 = (_e1380.x < 0f);
                        phi_5545_ = _e1382;
                        if !(_e1382) {
                            phi_5545_ = (_e1380.x > 1f);
                        }
                        let _e1386 = phi_5545_;
                        phi_5552_ = _e1386;
                        if !(_e1386) {
                            phi_5552_ = (_e1380.y < 0f);
                        }
                        let _e1391 = phi_5552_;
                        phi_5559_ = _e1391;
                        if !(_e1391) {
                            phi_5559_ = (_e1380.y > 1f);
                        }
                        let _e1396 = phi_5559_;
                        if _e1396 {
                            phi_8176_ = 1f;
                            break;
                        }
                        let _e1398 = local_13;
                        let _e1402 = local_14;
                        let _e1408 = global.member_23;
                        let _e1409 = _e1408.xy;
                        let _e1410 = (vec2<f32>(f32((_e1398 & 1i)), f32((_e1402 >> bitcast<u32>(1i)))) * _e1409);
                        let _e1415 = local_15;
                        let _e1417 = global.member_19[_e1415];
                        let _e1418 = (min(_e1380.z, 1f) - _e1417);
                        let _e1427 = (_e1327 * length(vec3<f32>(_e1375[0].z, _e1375[1].z, _e1375[2].z)));
                        let _e1429 = global.member_22;
                        let _e1430 = _e1429.xy;
                        let _e1431 = (_e1430 * 0.5f);
                        let _e1432 = (_e1410 + _e1431);
                        let _e1434 = ((_e1410 + _e1409) - _e1431);
                        let _e1437 = (_e1410 + (_e1380.xy * _e1409));
                        let _e1440 = clamp((_e1437 + (_e1430 * vec2<f32>(0f, 0.85f))), _e1432, _e1434);
                        let _e1442 = (_e1418 - (_e1427 * 0.18f));
                        let _e1447 = textureSampleCompare(global_1, global_4, vec3<f32>(_e1440.x, _e1440.y, _e1442).xy, _e1442);
                        let _e1450 = clamp((_e1437 + (_e1430 * vec2<f32>(-0.74f, -0.43f))), _e1432, _e1434);
                        let _e1452 = (_e1418 - (_e1427 * 0.69f));
                        let _e1457 = textureSampleCompare(global_1, global_4, vec3<f32>(_e1450.x, _e1450.y, _e1452).xy, _e1452);
                        let _e1461 = clamp((_e1437 + (_e1430 * vec2<f32>(0.74f, -0.43f))), _e1432, _e1434);
                        let _e1463 = (_e1418 - (_e1427 * 1.79f));
                        let _e1468 = textureSampleCompare(global_1, global_4, vec3<f32>(_e1461.x, _e1461.y, _e1463).xy, _e1463);
                        phi_8176_ = (((_e1447 + _e1457) + _e1468) * 0.33333334f);
                        break;
                    }
                }
                let _e1472 = phi_8176_;
                local_7 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1474 = local_16;
                let _e1476 = local_7[_e1474];
                let _e1479 = local_17;
                let _e1481 = global.member_17[_e1479];
                phi_8193_ = _e1472;
                phi_8190_ = _e1476;
                if (_e1345 > _e1481) {
                    let _e1485 = ((_e1345 - _e1481) / (_e1361 - _e1481));
                    let _e1487 = local_18;
                    let _e1488 = (_e1487 + 1i);
                    if (_e1488 < _e1337) {
                        let _e1492 = global.member_18[_e1488];
                        let _e1494 = (_e251 + (_e1313 * _e1492));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1498 = global.member_14[_e1488];
                                let _e1503 = (_e1498 * vec4<f32>(_e1494.x, _e1494.y, _e1494.z, 1f));
                                let _e1505 = (_e1503.x < 0f);
                                phi_5709_ = _e1505;
                                if !(_e1505) {
                                    phi_5709_ = (_e1503.x > 1f);
                                }
                                let _e1509 = phi_5709_;
                                phi_5716_ = _e1509;
                                if !(_e1509) {
                                    phi_5716_ = (_e1503.y < 0f);
                                }
                                let _e1514 = phi_5716_;
                                phi_5723_ = _e1514;
                                if !(_e1514) {
                                    phi_5723_ = (_e1503.y > 1f);
                                }
                                let _e1519 = phi_5723_;
                                if _e1519 {
                                    phi_8181_ = 1f;
                                    break;
                                }
                                let _e1527 = global.member_23;
                                let _e1528 = _e1527.xy;
                                let _e1529 = (vec2<f32>(f32((_e1488 & 1i)), f32((_e1488 >> bitcast<u32>(1i)))) * _e1528);
                                let _e1534 = global.member_19[_e1488];
                                let _e1535 = (min(_e1503.z, 1f) - _e1534);
                                let _e1544 = (_e1327 * length(vec3<f32>(_e1498[0].z, _e1498[1].z, _e1498[2].z)));
                                let _e1546 = global.member_22;
                                let _e1547 = _e1546.xy;
                                let _e1548 = (_e1547 * 0.5f);
                                let _e1549 = (_e1529 + _e1548);
                                let _e1551 = ((_e1529 + _e1528) - _e1548);
                                let _e1554 = (_e1529 + (_e1503.xy * _e1528));
                                let _e1557 = clamp((_e1554 + (_e1547 * vec2<f32>(0f, 0.85f))), _e1549, _e1551);
                                let _e1559 = (_e1535 - (_e1544 * 0.18f));
                                let _e1564 = textureSampleCompare(global_1, global_4, vec3<f32>(_e1557.x, _e1557.y, _e1559).xy, _e1559);
                                let _e1567 = clamp((_e1554 + (_e1547 * vec2<f32>(-0.74f, -0.43f))), _e1549, _e1551);
                                let _e1569 = (_e1535 - (_e1544 * 0.69f));
                                let _e1574 = textureSampleCompare(global_1, global_4, vec3<f32>(_e1567.x, _e1567.y, _e1569).xy, _e1569);
                                let _e1578 = clamp((_e1554 + (_e1547 * vec2<f32>(0.74f, -0.43f))), _e1549, _e1551);
                                let _e1580 = (_e1535 - (_e1544 * 1.79f));
                                let _e1585 = textureSampleCompare(global_1, global_4, vec3<f32>(_e1578.x, _e1578.y, _e1580).xy, _e1580);
                                phi_8181_ = (((_e1564 + _e1574) + _e1585) * 0.33333334f);
                                break;
                            }
                        }
                        let _e1589 = phi_8181_;
                        local_8 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1592 = local_8[_e1488];
                        phi_8194_ = mix(_e1472, _e1589, _e1485);
                        phi_8191_ = mix(_e1476, _e1592, vec3(_e1485));
                    } else {
                        phi_8194_ = mix(_e1472, 1f, _e1485);
                        phi_8191_ = _e1476;
                    }
                    let _e1597 = phi_8194_;
                    let _e1599 = phi_8191_;
                    phi_8193_ = _e1597;
                    phi_8190_ = _e1599;
                }
                let _e1601 = phi_8193_;
                let _e1603 = phi_8190_;
                let _e1606 = global.member_22[3u];
                phi_8196_ = select(vec3<f32>(1f, 1f, 1f), _e1603, vec3((_e1606 > 0.5f)));
                phi_8195_ = _e1601;
                break;
            }
        }
        let _e1611 = phi_8196_;
        let _e1613 = phi_8195_;
        phi_8243_ = _e1613;
        phi_8242_ = (_e1269 * _e1611);
    }
    let _e1616 = phi_8243_;
    let _e1618 = phi_8242_;
    let _e1620 = (0.06f + (_e1257 * 0.08f));
    let _e1621 = select(0.45f, 0.38f, _e237);
    let _e1624 = global.member_5;
    let _e1628 = global.member_4[3u];
    let _e1631 = clamp(dot(_e1315, _e1319), -1f, 1f);
    let _e1633 = clamp(dot(_e1315, _e253), -1f, 1f);
    let _e1634 = asin(_e1633);
    let _e1640 = max(cos((0.5f * abs((_e1634 - asin(_e1631))))), 0.05f);
    let _e1642 = (_e1319 - (_e1315 * _e1631));
    let _e1644 = (_e253 - (_e1315 * _e1633));
    let _e1647 = dot(_e1644, _e1644);
    let _e1651 = (dot(_e1642, _e1644) * inverseSqrt(max((dot(_e1642, _e1642) * _e1647), 0.000001f)));
    let _e1655 = sqrt(clamp((0.5f + (0.5f * _e1651)), 0f, 1f));
    let _e1656 = (_e1621 * _e1621);
    let _e1657 = (_e1631 + _e1633);
    let _e1658 = (2f * _e1620);
    let _e1659 = (_e1657 + _e1658);
    let _e1662 = (_e1656 * _e1656);
    let _e1663 = (1.9999615f * _e1662);
    let _e1666 = (_e1656 * 3.5448735f);
    let _e1676 = (1f - clamp(sqrt(clamp((0.5f + (0.5f * dot(_e1319, _e253))), 0f, 1f)), 0f, 1f));
    let _e1677 = (_e1676 * _e1676);
    let _e1686 = ((_e1656 * 0.5f) + 0.08f);
    let _e1687 = (_e1657 - _e1620);
    let _e1690 = (_e1686 * _e1686);
    let _e1693 = (2.5066283f * _e1686);
    let _e1699 = (_e1655 * (1f + (0.6451613f * (0.6f - (0.8f * _e1651)))));
    let _e1700 = (_e1699 * _e1699);
    let _e1706 = (1f - clamp((_e1640 * sqrt(clamp((1f - _e1700), 0f, 1f))), 0f, 1f));
    let _e1707 = (_e1706 * _e1706);
    let _e1711 = max(_e1618, vec3<f32>(0.0001f, 0.0001f, 0.0001f));
    let _e1723 = (0.95348f - (((0.95348f * _e1707) * _e1707) * _e1706));
    let _e1728 = (4f * _e1620);
    let _e1729 = (_e1657 - _e1728);
    let _e1732 = (7.999846f * _e1662);
    let _e1735 = (_e1656 * 7.089747f);
    let _e1739 = (1f - clamp((_e1640 * 0.5f), 0f, 1f));
    let _e1740 = (_e1739 * _e1739);
    let _e1743 = (((0.95348f * _e1740) * _e1740) * _e1739);
    let _e1752 = (0.95348f - _e1743);
    if _e1145 {
        let _e1762 = clamp(((dot(_e1313, _e1319) * 0.6f) + 0.4f), 0f, 1f);
        phi_8244_ = (_e1762 * _e1762);
    } else {
        phi_8244_ = mix(clamp(((dot((_e1644 * inverseSqrt(max(_e1647, 0.000001f))), _e1319) + 1f) * 0.5f), 0f, 1f), (1f - abs(_e1631)), 0.33f);
    }
    let _e1775 = phi_8244_;
    let _e1779 = (_e1711 / vec3(max(dot(_e1618, vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0.0001f)));
    let _e1784 = pow(_e1711, vec3<f32>(0.92f, 0.92f, 0.92f));
    let _e1787 = (_e247.w * 3.1415927f);
    let _e1792 = mix(0.5f, 1f, _e1304);
    let _e1796 = global.member_29[0u];
    if (_e1796 > 0.5f) {
        let _e1799 = global.member_29;
        let _e1806 = ((_e1799.z * _e1313.x) - (_e1799.w * _e1313.z));
        let _e1810 = ((_e1799.w * _e1313.x) + (_e1799.z * _e1313.z));
        let _e1814 = (1.092548f * _e1806);
        local_6 = array<f32, 9>(0.282095f, (0.488603f * _e1313.y), (0.488603f * _e1810), (0.488603f * _e1806), (_e1814 * _e1313.y), ((1.092548f * _e1313.y) * _e1810), (0.315392f * (((3f * _e1810) * _e1810) - 1f)), (_e1814 * _e1810), (0.546274f * ((_e1806 * _e1806) - (_e1313.y * _e1313.y))));
        phi_8267_ = vec3<f32>(0f, 0f, 0f);
        phi_8266_ = 0i;
        loop {
            let _e1829 = phi_8267_;
            let _e1831 = phi_8266_;
            local_19 = _e1829;
            if (_e1831 < 9i) {
                continue;
            } else {
                break;
            }
            continuing {
                let _e1835 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e1831, 0i)), 0i);
                let _e1838 = local_6[_e1831];
                phi_8267_ = (_e1829 + (_e1835.xyz * _e1838));
                phi_8266_ = (_e1831 + 1i);
            }
        }
        let _e1843 = local_19;
        let _e1847 = global.member_29[1u];
        phi_8268_ = (max(_e1843, vec3<f32>(0f, 0f, 0f)) * _e1847);
    } else {
        let _e1850 = global.member_9;
        let _e1853 = global.member_8;
        let _e1862 = global.member_8[3u];
        phi_8268_ = (mix(_e1850.xyz, _e1853.xyz, vec3(((_e1313.y * 0.5f) + 0.5f))) * _e1862);
    }
    let _e1865 = phi_8268_;
    let _e1868 = (((((((_e1784 * pow(_e1779, vec3(((1f - _e1616) * 0.35f)))) * _e1775) + (((vec3((((((exp((((-0.5f * _e1659) * _e1659) / _e1663)) / _e1666) * 0.25f) * _e1655) * (0.04652f + (((0.95348f * _e1677) * _e1677) * _e1676))) * 3f)) + (pow(_e1711, vec3((sqrt(clamp((1f - (_e1700 * 0.41623306f)), 0f, 1f)) / _e1640))) * ((((exp((((-0.5f * _e1687) * _e1687) / _e1690)) / _e1693) * exp(((-3.65f * _e1651) - 3.98f))) * _e1723) * _e1723))) + ((pow(_e1711, vec3((0.8f / _e1640))) * (((((exp((((-0.5f * _e1729) * _e1729) / _e1732)) / _e1735) * exp(((17f * _e1651) - 16.78f))) * _e1752) * _e1752) * (0.04652f + _e1743))) * 4f)) * _e1787)) * (_e1624.xyz * _e1628)) * _e1616) * _e1792) + ((_e1618 * _e1865) * _e1304));
    let _e1871 = global.member_13[3u];
    phi_8279_ = _e1868;
    if (_e1871 > 0.5f) {
        let _e1874 = global.member_11;
        let _e1879 = global.member_11[3u];
        let _e1881 = global_2;
        let _e1882 = _e1881.xy;
        let _e1884 = global.member_12;
        let _e1889 = global.member_13;
        let _e1892 = clamp(floor((_e1882 * _e1884.xy)), vec2<f32>(0f, 0f), (_e1889.xy - vec2<f32>(1f, 1f)));
        let _e1897 = global.member_12[2u];
        let _e1901 = global.member_12[3u];
        let _e1906 = global.member_13[2u];
        let _e1911 = global.member_13[1u];
        let _e1917 = global.member_13[0u];
        let _e1921 = u32(((((clamp(floor(((log2(max((dot(_e1874.xyz, _e251) + _e1879), 0.000001f)) * _e1897) + _e1901)), 0f, (_e1906 - 1f)) * _e1911) + _e1892.y) * _e1917) + _e1892.x));
        let _e1928 = global_10.member[(_e1921 >> bitcast<u32>(2i))][(_e1921 & 3u)];
        let _e1929 = (_e1928 & 65535u);
        phi_8280_ = _e1868;
        phi_8276_ = _e1929;
        loop {
            let _e1933 = phi_8280_;
            let _e1935 = phi_8276_;
            local_29 = _e1933;
            if (_e1935 < (_e1929 + (_e1928 >> bitcast<u32>(16i)))) {
                let _e1938 = (_e1935 / 3u);
                let _e1945 = global_11.member[(_e1938 >> bitcast<u32>(2i))][(_e1938 & 3u)];
                let _e1951 = ((_e1945 >> bitcast<u32>(((_e1935 - (_e1938 * 3u)) * 10u))) & 1023u);
                let _e1954 = global_6.member[_e1951];
                let _e1956 = (_e1954.xyz - _e251);
                let _e1957 = dot(_e1956, _e1956);
                let _e1959 = (_e1957 * _e1954.w);
                let _e1962 = clamp((1f - (_e1959 * _e1959)), 0f, 1f);
                let _e1965 = (_e1956 * inverseSqrt(max(_e1957, 0.00000001f)));
                let _e1968 = global_8.member[_e1951];
                let _e1971 = global_9.member[_e1951];
                let _e1979 = clamp(((dot(-(_e1965), _e1971.xyz) * _e1968.w) + _e1971.w), 0f, 1f);
                if _e1322 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e1990 = global.member_21[2u];
                            let _e1991 = u32(_e1990);
                            if (_e1951 < _e1991) {
                                let _e1995 = global.member_26[_e1951];
                                let _e1998 = global.member_15[_e1951];
                                let _e2007 = (_e1995.z * max((_e1998 * vec4<f32>(_e251.x, _e251.y, _e251.z, 1f)).w, 0f));
                                let _e2010 = global.member_25[0u];
                                let _e2016 = global.member_25[1u];
                                let _e2019 = ((_e251 + (_e1313 * (_e2007 * _e2010))) + (_e1965 * (_e2007 * _e2016)));
                                let _e2024 = (_e1998 * vec4<f32>(_e2019.x, _e2019.y, _e2019.z, 1f));
                                if (_e2024.w <= 0f) {
                                    phi_8352_ = 1f;
                                    break;
                                }
                                let _e2029 = (_e2024.xyz / vec3(_e2024.w));
                                let _e2031 = (_e2029.x < 0f);
                                phi_6590_ = _e2031;
                                if !(_e2031) {
                                    phi_6590_ = (_e2029.x > 1f);
                                }
                                let _e2035 = phi_6590_;
                                phi_6597_ = _e2035;
                                if !(_e2035) {
                                    phi_6597_ = (_e2029.y < 0f);
                                }
                                let _e2040 = phi_6597_;
                                phi_6604_ = _e2040;
                                if !(_e2040) {
                                    phi_6604_ = (_e2029.y > 1f);
                                }
                                let _e2045 = phi_6604_;
                                phi_6611_ = _e2045;
                                if !(_e2045) {
                                    phi_6611_ = (_e2029.z > 1f);
                                }
                                let _e2050 = phi_6611_;
                                if _e2050 {
                                    phi_8352_ = 1f;
                                    break;
                                }
                                let _e2053 = _e1995.xy;
                                let _e2055 = global.member_23;
                                let _e2056 = _e2055.zw;
                                let _e2059 = global.member_25[3u];
                                let _e2061 = (_e2053 + (_e2029.xy * _e2056));
                                let _e2063 = global.member_22;
                                let _e2064 = _e2063.xy;
                                let _e2065 = (_e2064 * 0.5f);
                                let _e2066 = (_e2053 + _e2065);
                                let _e2068 = ((_e2053 + _e2056) - _e2065);
                                let _e2073 = vec4<f32>(_e2066.x, _e2066.y, _e2068.x, _e2068.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2077 = global.member_25[2u];
                                        let _e2078 = i32(_e2077);
                                        if (_e2078 > 0i) {
                                            let _e2085 = (fract((52.982918f * fract(dot(_e1882, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_8351_ = vec2<f32>(cos(_e2085), sin(_e2085));
                                            phi_8349_ = 0f;
                                            phi_8348_ = 0f;
                                            phi_8347_ = 0i;
                                            loop {
                                                let _e2092 = phi_8351_;
                                                let _e2094 = phi_8349_;
                                                let _e2096 = phi_8348_;
                                                let _e2098 = phi_8347_;
                                                local_20 = _e2096;
                                                local_21 = _e2094;
                                                if (_e2098 < _e2078) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2102 = ((f32(_e2098) + 0.5f) * (1f / f32(_e2078)));
                                                    let _e2106 = (1f - (0.5f * _e2102));
                                                    let _e2111 = clamp((_e2061 + ((_e2092 * sqrt(_e2102)) * (_e2064 * _e2059))), _e2073.xy, _e2073.zw);
                                                    let _e2116 = textureSampleCompare(global_1, global_4, vec3<f32>(_e2111.x, _e2111.y, _e2029.z).xy, _e2029.z);
                                                    phi_8351_ = vec2<f32>(((_e2092.x * -0.7373688f) - (_e2092.y * 0.6754903f)), ((_e2092.x * 0.6754903f) + (_e2092.y * -0.7373688f)));
                                                    phi_8349_ = (_e2094 + _e2106);
                                                    phi_8348_ = (_e2096 + (_e2106 * _e2116));
                                                    phi_8347_ = (_e2098 + 1i);
                                                }
                                            }
                                            let _e2131 = local_20;
                                            let _e2133 = local_21;
                                            phi_8350_ = (_e2131 / _e2133);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2138 = global.member_22[2u];
                                                let _e2139 = i32(_e2138);
                                                if (_e2139 <= 0i) {
                                                    let _e2143 = clamp(_e2061, _e2073.xy, _e2073.zw);
                                                    let _e2148 = textureSampleCompare(global_1, global_4, vec3<f32>(_e2143.x, _e2143.y, _e2029.z).xy, _e2029.z);
                                                    phi_8346_ = _e2148;
                                                    break;
                                                }
                                                let _e2150 = ((_e2061 / _e2064) + vec2<f32>(0.5f, 0.5f));
                                                let _e2151 = floor(_e2150);
                                                let _e2152 = (_e2150 - _e2151);
                                                let _e2154 = (_e2139 == 1i);
                                                if _e2154 {
                                                    let _e2155 = (_e2152 * 2f);
                                                    local_2[0i] = (vec2<f32>(3f, 3f) - _e2155);
                                                    local_2[1i] = (vec2<f32>(1f, 1f) + _e2155);
                                                    let _e2161 = local_2[0i];
                                                    local_3[0i] = (((vec2<f32>(2f, 2f) - _e2152) / _e2161) - vec2<f32>(1f, 1f));
                                                    let _e2165 = local_2[1i];
                                                    local_3[1i] = ((_e2152 / _e2165) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2169 = (_e2152 * 3f);
                                                    local_2[0i] = (vec2<f32>(4f, 4f) - _e2169);
                                                    local_2[1i] = vec2<f32>(7f, 7f);
                                                    local_2[2i] = (vec2<f32>(1f, 1f) + _e2169);
                                                    let _e2177 = local_2[0i];
                                                    local_3[0i] = (((vec2<f32>(3f, 3f) - (_e2152 * 2f)) / _e2177) - vec2<f32>(2f, 2f));
                                                    let _e2182 = local_2[1i];
                                                    local_3[1i] = ((vec2<f32>(3f, 3f) + _e2152) / _e2182);
                                                    let _e2185 = local_2[2i];
                                                    local_3[2i] = ((_e2152 / _e2185) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2190 = select(3i, 2i, _e2154);
                                                phi_8339_ = 0f;
                                                phi_8336_ = 0i;
                                                loop {
                                                    let _e2192 = phi_8339_;
                                                    let _e2194 = phi_8336_;
                                                    local_22 = _e2192;
                                                    if (_e2194 < _e2190) {
                                                        phi_8345_ = _e2192;
                                                        phi_8342_ = 0i;
                                                        loop {
                                                            let _e2197 = phi_8345_;
                                                            let _e2199 = phi_8342_;
                                                            local_27 = _e2197;
                                                            if (_e2199 < _e2190) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2203 = local_3[_e2199][0u];
                                                                let _e2206 = local_3[_e2194][1u];
                                                                let _e2212 = clamp((_e2064 * ((_e2151 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2203, _e2206))), _e2073.xy, _e2073.zw);
                                                                let _e2215 = local_2[_e2199][0u];
                                                                let _e2218 = local_2[_e2194][1u];
                                                                let _e2224 = textureSampleCompare(global_1, global_4, vec3<f32>(_e2212.x, _e2212.y, _e2029.z).xy, _e2029.z);
                                                                phi_8345_ = (_e2197 + ((_e2215 * _e2218) * _e2224));
                                                                phi_8342_ = (_e2199 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2833 = local_27;
                                                        phi_8339_ = _e2833;
                                                        phi_8336_ = (_e2194 + 1i);
                                                    }
                                                }
                                                let _e2230 = local_22;
                                                phi_8346_ = (_e2230 * select(0.0069444445f, 0.0625f, _e2154));
                                                break;
                                            }
                                        }
                                        let _e2233 = phi_8346_;
                                        phi_8350_ = _e2233;
                                        break;
                                    }
                                }
                                let _e2235 = phi_8350_;
                                phi_8352_ = _e2235;
                                break;
                            }
                            let _e2236 = (_e1951 - _e1991);
                            let _e2239 = global.member_21[3u];
                            if (_e2236 >= u32(_e2239)) {
                                phi_8352_ = 1f;
                                break;
                            }
                            let _e2244 = global.member_27[_e2236];
                            let _e2247 = global.member_28[_e2236];
                            let _e2249 = _e2244.xyz;
                            let _e2252 = (_e2244.w * length((_e251 - _e2249)));
                            let _e2255 = global.member_25[0u];
                            let _e2261 = global.member_25[1u];
                            let _e2265 = (((_e251 + (_e1313 * (_e2252 * _e2255))) + (_e1965 * (_e2252 * _e2261))) - _e2249);
                            let _e2266 = abs(_e2265);
                            let _e2269 = (_e2266.x >= _e2266.y);
                            phi_6683_ = _e2269;
                            if _e2269 {
                                phi_6683_ = (_e2266.x >= _e2266.z);
                            }
                            let _e2273 = phi_6683_;
                            if _e2273 {
                                phi_8318_ = select(1i, 0i, (_e2265.x > 0f));
                                phi_8316_ = _e2266.x;
                            } else {
                                let _e2278 = (_e2266.y >= _e2266.z);
                                if _e2278 {
                                    phi_8319_ = select(3i, 2i, (_e2265.y > 0f));
                                } else {
                                    phi_8319_ = select(5i, 4i, (_e2265.z > 0f));
                                }
                                let _e2286 = phi_8319_;
                                phi_8318_ = _e2286;
                                phi_8316_ = select(_e2266.z, _e2266.y, _e2278);
                            }
                            let _e2289 = phi_8318_;
                            let _e2291 = phi_8316_;
                            if (_e2291 <= 0f) {
                                phi_8352_ = 1f;
                                break;
                            }
                            local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                            let _e2294 = local_4[_e2289];
                            local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                            let _e2297 = local_5[_e2289];
                            let _e2302 = global.member_24[2u];
                            let _e2305 = (vec2<f32>(dot(_e2265, _e2294), dot(_e2265, _e2297)) / vec2((_e2291 * _e2302)));
                            let _e2309 = (_e2247.z + (_e2247.w / _e2291));
                            if (_e2309 > 1f) {
                                phi_8352_ = 1f;
                                break;
                            }
                            let _e2324 = global.member_24;
                            let _e2325 = _e2324.xy;
                            let _e2327 = (_e2247.xy + (vec2<f32>(f32((_e2289 - (i32(floor((f32(_e2289) / f32(3i)))) * 3i))), f32((_e2289 / 3i))) * _e2325));
                            let _e2337 = global.member_25[3u];
                            let _e2339 = (_e2327 + (vec2<f32>((0.5f + (0.5f * _e2305.x)), (0.5f - (0.5f * _e2305.y))) * _e2325));
                            let _e2341 = global.member_22;
                            let _e2342 = _e2341.xy;
                            let _e2343 = (_e2342 * 0.5f);
                            let _e2344 = (_e2327 + _e2343);
                            let _e2346 = ((_e2327 + _e2325) - _e2343);
                            let _e2351 = vec4<f32>(_e2344.x, _e2344.y, _e2346.x, _e2346.y);
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e2355 = global.member_25[2u];
                                    let _e2356 = i32(_e2355);
                                    if (_e2356 > 0i) {
                                        let _e2363 = (fract((52.982918f * fract(dot(_e1882, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                        phi_8335_ = vec2<f32>(cos(_e2363), sin(_e2363));
                                        phi_8333_ = 0f;
                                        phi_8332_ = 0f;
                                        phi_8331_ = 0i;
                                        loop {
                                            let _e2370 = phi_8335_;
                                            let _e2372 = phi_8333_;
                                            let _e2374 = phi_8332_;
                                            let _e2376 = phi_8331_;
                                            local_23 = _e2374;
                                            local_24 = _e2372;
                                            if (_e2376 < _e2356) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e2380 = ((f32(_e2376) + 0.5f) * (1f / f32(_e2356)));
                                                let _e2384 = (1f - (0.5f * _e2380));
                                                let _e2389 = clamp((_e2339 + ((_e2370 * sqrt(_e2380)) * (_e2342 * _e2337))), _e2351.xy, _e2351.zw);
                                                let _e2394 = textureSampleCompare(global_1, global_4, vec3<f32>(_e2389.x, _e2389.y, _e2309).xy, _e2309);
                                                phi_8335_ = vec2<f32>(((_e2370.x * -0.7373688f) - (_e2370.y * 0.6754903f)), ((_e2370.x * 0.6754903f) + (_e2370.y * -0.7373688f)));
                                                phi_8333_ = (_e2372 + _e2384);
                                                phi_8332_ = (_e2374 + (_e2384 * _e2394));
                                                phi_8331_ = (_e2376 + 1i);
                                            }
                                        }
                                        let _e2409 = local_23;
                                        let _e2411 = local_24;
                                        phi_8334_ = (_e2409 / _e2411);
                                        break;
                                    }
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2416 = global.member_22[2u];
                                            let _e2417 = i32(_e2416);
                                            if (_e2417 <= 0i) {
                                                let _e2421 = clamp(_e2339, _e2351.xy, _e2351.zw);
                                                let _e2426 = textureSampleCompare(global_1, global_4, vec3<f32>(_e2421.x, _e2421.y, _e2309).xy, _e2309);
                                                phi_8330_ = _e2426;
                                                break;
                                            }
                                            let _e2428 = ((_e2339 / _e2342) + vec2<f32>(0.5f, 0.5f));
                                            let _e2429 = floor(_e2428);
                                            let _e2430 = (_e2428 - _e2429);
                                            let _e2432 = (_e2417 == 1i);
                                            if _e2432 {
                                                let _e2433 = (_e2430 * 2f);
                                                local[0i] = (vec2<f32>(3f, 3f) - _e2433);
                                                local[1i] = (vec2<f32>(1f, 1f) + _e2433);
                                                let _e2439 = local[0i];
                                                local_1[0i] = (((vec2<f32>(2f, 2f) - _e2430) / _e2439) - vec2<f32>(1f, 1f));
                                                let _e2443 = local[1i];
                                                local_1[1i] = ((_e2430 / _e2443) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e2447 = (_e2430 * 3f);
                                                local[0i] = (vec2<f32>(4f, 4f) - _e2447);
                                                local[1i] = vec2<f32>(7f, 7f);
                                                local[2i] = (vec2<f32>(1f, 1f) + _e2447);
                                                let _e2455 = local[0i];
                                                local_1[0i] = (((vec2<f32>(3f, 3f) - (_e2430 * 2f)) / _e2455) - vec2<f32>(2f, 2f));
                                                let _e2460 = local[1i];
                                                local_1[1i] = ((vec2<f32>(3f, 3f) + _e2430) / _e2460);
                                                let _e2463 = local[2i];
                                                local_1[2i] = ((_e2430 / _e2463) + vec2<f32>(2f, 2f));
                                            }
                                            let _e2468 = select(3i, 2i, _e2432);
                                            phi_8323_ = 0f;
                                            phi_8320_ = 0i;
                                            loop {
                                                let _e2470 = phi_8323_;
                                                let _e2472 = phi_8320_;
                                                local_25 = _e2470;
                                                if (_e2472 < _e2468) {
                                                    phi_8329_ = _e2470;
                                                    phi_8326_ = 0i;
                                                    loop {
                                                        let _e2475 = phi_8329_;
                                                        let _e2477 = phi_8326_;
                                                        local_28 = _e2475;
                                                        if (_e2477 < _e2468) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e2481 = local_1[_e2477][0u];
                                                            let _e2484 = local_1[_e2472][1u];
                                                            let _e2490 = clamp((_e2342 * ((_e2429 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2481, _e2484))), _e2351.xy, _e2351.zw);
                                                            let _e2493 = local[_e2477][0u];
                                                            let _e2496 = local[_e2472][1u];
                                                            let _e2502 = textureSampleCompare(global_1, global_4, vec3<f32>(_e2490.x, _e2490.y, _e2309).xy, _e2309);
                                                            phi_8329_ = (_e2475 + ((_e2493 * _e2496) * _e2502));
                                                            phi_8326_ = (_e2477 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2852 = local_28;
                                                    phi_8323_ = _e2852;
                                                    phi_8320_ = (_e2472 + 1i);
                                                }
                                            }
                                            let _e2508 = local_25;
                                            phi_8330_ = (_e2508 * select(0.0069444445f, 0.0625f, _e2432));
                                            break;
                                        }
                                    }
                                    let _e2511 = phi_8330_;
                                    phi_8334_ = _e2511;
                                    break;
                                }
                            }
                            let _e2513 = phi_8334_;
                            phi_8352_ = _e2513;
                            break;
                        }
                    }
                    let _e2515 = phi_8352_;
                    phi_8353_ = _e2515;
                } else {
                    phi_8353_ = 1f;
                }
                let _e2517 = phi_8353_;
                let _e2519 = clamp(dot(_e1315, _e1965), -1f, 1f);
                let _e2525 = max(cos((0.5f * abs((_e1634 - asin(_e2519))))), 0.05f);
                let _e2527 = (_e1965 - (_e1315 * _e2519));
                let _e2533 = (dot(_e2527, _e1644) * inverseSqrt(max((dot(_e2527, _e2527) * _e1647), 0.000001f)));
                let _e2537 = sqrt(clamp((0.5f + (0.5f * _e2533)), 0f, 1f));
                let _e2538 = (_e2519 + _e1633);
                let _e2539 = (_e2538 + _e1658);
                let _e2553 = (1f - clamp(sqrt(clamp((0.5f + (0.5f * dot(_e1965, _e253))), 0f, 1f)), 0f, 1f));
                let _e2554 = (_e2553 * _e2553);
                let _e2562 = (_e2538 - _e1620);
                let _e2572 = (_e2537 * (1f + (0.6451613f * (0.6f - (0.8f * _e2533)))));
                let _e2573 = (_e2572 * _e2572);
                let _e2579 = (1f - clamp((_e2525 * sqrt(clamp((1f - _e2573), 0f, 1f))), 0f, 1f));
                let _e2580 = (_e2579 * _e2579);
                let _e2595 = (0.95348f - (((0.95348f * _e2580) * _e2580) * _e2579));
                let _e2600 = (_e2538 - _e1728);
                let _e2608 = (1f - clamp((_e2525 * 0.5f), 0f, 1f));
                let _e2609 = (_e2608 * _e2608);
                let _e2612 = (((0.95348f * _e2609) * _e2609) * _e2608);
                let _e2621 = (0.95348f - _e2612);
                if _e1145 {
                    let _e2631 = clamp(((dot(_e1313, _e1965) * 0.6f) + 0.4f), 0f, 1f);
                    phi_8397_ = (_e2631 * _e2631);
                } else {
                    phi_8397_ = mix(clamp(((dot((_e1644 * inverseSqrt(max(_e1647, 0.000001f))), _e1965) + 1f) * 0.5f), 0f, 1f), (1f - abs(_e2519)), 0.33f);
                }
                let _e2644 = phi_8397_;
                local_26 = (_e1933 + ((((((_e1784 * pow(_e1779, vec3(((1f - _e2517) * 0.35f)))) * _e2644) + (((vec3((((((exp((((-0.5f * _e2539) * _e2539) / _e1663)) / _e1666) * 0.25f) * _e2537) * (0.04652f + (((0.95348f * _e2554) * _e2554) * _e2553))) * 3f)) + (pow(_e1711, vec3((sqrt(clamp((1f - (_e2573 * 0.41623306f)), 0f, 1f)) / _e2525))) * ((((exp((((-0.5f * _e2562) * _e2562) / _e1690)) / _e1693) * exp(((-3.65f * _e2533) - 3.98f))) * _e2595) * _e2595))) + ((pow(_e1711, vec3((0.8f / _e2525))) * (((((exp((((-0.5f * _e2600) * _e2600) / _e1732)) / _e1735) * exp(((17f * _e2533) - 16.78f))) * _e2621) * _e2621) * (0.04652f + _e2612))) * 4f)) * _e1787)) * (_e1968.xyz * ((((_e1962 * _e1962) * _e1979) * _e1979) / max(_e1957, 0.0001f)))) * _e2517) * _e1792));
                continue;
            } else {
                break;
            }
            continuing {
                let _e2819 = local_26;
                phi_8280_ = _e2819;
                phi_8276_ = (_e1935 + bitcast<u32>(1i));
            }
        }
        let _e2864 = local_29;
        phi_8279_ = _e2864;
    }
    let _e2660 = phi_8279_;
    let _e2662 = -(length(_e252));
    let _e2665 = global.member_7[3u];
    let _e2671 = global.member_9[3u];
    phi_8282_ = (1f - exp((_e2662 * _e2665)));
    if (_e2671 != 0f) {
        let _e2675 = (_e2671 * (_e251 - _e250).y);
        if (abs(_e2675) < 0.0001f) {
            phi_8277_ = (1f - (0.5f * _e2675));
        } else {
            phi_8277_ = ((1f - exp(min(-(_e2675), 60f))) / _e2675);
        }
        let _e2686 = phi_8277_;
        let _e2690 = global.member_6[1u];
        let _e2693 = global.member_6[3u];
        phi_8282_ = (1f - exp(((_e2662 * (_e2665 * exp(min((-(_e2671) * (_e2690 - _e2693)), 30f)))) * _e2686)));
    }
    let _e2704 = phi_8282_;
    let _e2706 = global.member_7;
    let _e2709 = mix(_e2660, _e2706.xyz, vec3(_e2704));
    let _e2712 = global.member_33[3u];
    phi_8283_ = _e2709;
    if (_e2712 > 0.5f) {
        phi_8283_ = (_e2709 / (vec3<f32>(1f, 1f, 1f) + _e2709));
    }
    let _e2717 = phi_8283_;
    global_23 = vec4<f32>(_e2717.x, _e2717.y, _e2717.z, _e1247);
    let _e2722 = global_25;
    let _e2723 = global_26;
    switch bitcast<i32>(0u) {
        default: {
            if (_e2723.w <= 0f) {
                phi_8312_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_8312_ = (((_e2723.xy / vec2(_e2723.w)) - (_e2722.xy / vec2(_e2722.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e2737 = phi_8312_;
    global_24 = _e2737;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(0) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(2) param_4: vec2<f32>, @location(10) param_5: vec3<f32>, @location(3) param_6: vec4<f32>, @location(1) param_7: vec3<f32>, @builtin(front_facing) param_8: bool, @location(9) param_9: vec3<f32>, @location(5) param_10: vec4<f32>, @location(6) param_11: vec4<f32>, @location(7) param_12: vec4<f32>) -> FragmentOutput {
    global_2 = param;
    global_7 = param_1;
    global_13 = param_2;
    global_14 = param_3;
    global_15 = param_4;
    global_17 = param_5;
    global_18 = param_6;
    global_19 = param_7;
    global_20 = param_8;
    global_21 = param_9;
    global_22 = param_10;
    global_25 = param_11;
    global_26 = param_12;
    function_();
    let _e28 = global_23;
    let _e29 = global_24;
    return FragmentOutput(_e28, _e29);
}

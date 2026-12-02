// Generated from contact_shadows.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 2f3a96d4899f5ec5
// glsl-fnv1a64: daaa420ea733d838

diagnostic(off, derivative_uniformity);

struct type_6 {
    member: mat4x4<f32>,
    member_1: mat4x4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_18 {
    member: array<u32>,
}

@group(2) @binding(2) 
var<uniform> global: type_6;
@group(2) @binding(9) 
var global_1: texture_2d<f32>;
@group(2) @binding(17) 
var global_2: sampler;
var<private> global_3: vec3<u32>;
@group(2) @binding(24) 
var<storage, read_write> global_4: type_18;

fn function_() {
    var phi_165_: bool;
    var phi_834_: bool;
    var phi_836_: f32;
    var phi_866_: f32;
    var phi_858_: vec4<f32>;
    var phi_838_: i32;
    var phi_463_: bool;
    var phi_472_: bool;
    var phi_481_: bool;
    var phi_839_: bool;
    var phi_544_: bool;
    var phi_579_: bool;
    var phi_875_: f32;
    var phi_873_: vec4<f32>;
    var phi_874_: f32;
    var phi_872_: vec4<f32>;
    var local: vec4<f32>;
    var local_1: f32;
    var phi_869_: f32;

    switch bitcast<i32>(0u) {
        default: {
            let _e48 = global_3;
            let _e50 = bitcast<vec2<i32>>(_e48.xy);
            let _e52 = global.member_7;
            let _e54 = vec2<i32>(_e52.xy);
            let _e57 = (_e50.x >= _e54.x);
            phi_165_ = _e57;
            if !(_e57) {
                phi_165_ = (_e50.y >= _e54.y);
            }
            let _e63 = phi_165_;
            if _e63 {
                break;
            }
            let _e67 = bitcast<u32>(((_e50.y * _e54.x) + _e50.x));
            let _e70 = global.member_7[2u];
            let _e76 = global.member_5;
            let _e77 = _e76.xy;
            let _e79 = (vec2<i32>(_e77) - vec2<i32>(1i, 1i));
            let _e80 = min((_e50 << bitcast<vec2<u32>>(vec2(i32(_e70)))), _e79);
            let _e82 = textureLoad(global_1, clamp(_e80, vec2<i32>(0i, 0i), _e79), 0i);
            let _e86 = global.member_4[2u];
            let _e87 = (_e86 > 0.5f);
            if _e87 {
                phi_834_ = (_e82.x <= 0f);
            } else {
                phi_834_ = (_e82.x >= 1f);
            }
            let _e91 = phi_834_;
            if _e91 {
                global_4.member[_e67] = 2139095039u;
                break;
            }
            let _e95 = global.member_1;
            let _e101 = global.member_5[2u];
            let _e110 = global.member_5[3u];
            let _e115 = (_e95 * vec4<f32>(((((f32(_e80.x) + 0.5f) * _e101) * 2f) - 1f), (1f - (((f32(_e80.y) + 0.5f) * _e110) * 2f)), _e82.x, 1f));
            let _e119 = (_e115.xyz / vec3(_e115.w));
            let _e121 = global.member_2;
            let _e122 = _e121.xyz;
            let _e126 = global.member_2[3u];
            let _e127 = (dot(_e122, _e119) + _e126);
            let _e133 = global.member_3[3u];
            let _e135 = global.member_3;
            let _e138 = (_e119 + (_e135.xyz * _e133));
            let _e142 = global.member;
            let _e147 = (_e142 * vec4<f32>(_e119.x, _e119.y, _e119.z, 1f));
            let _e152 = (_e142 * vec4<f32>(_e138.x, _e138.y, _e138.z, 1f));
            phi_836_ = 1f;
            if (_e152.w < 0.001f) {
                phi_836_ = ((_e147.w - 0.001f) / max((_e147.w - _e152.w), 0.000001f));
            }
            let _e161 = phi_836_;
            let _e163 = mix(_e147, _e152, vec4(_e161));
            let _e175 = (vec2<f32>((((_e147.x / _e147.w) * 0.5f) + 0.5f), (0.5f - ((_e147.y / _e147.w) * 0.5f))) * _e77);
            let _e193 = ((vec2<f32>((((_e163.x / _e163.w) * 0.5f) + 0.5f), (0.5f - ((_e163.y / _e163.w) * 0.5f))) * _e77) - _e175);
            let _e194 = length(_e193);
            phi_869_ = 1f;
            if ((_e194 >= 1f) && (_e161 > 0f)) {
                let _e207 = global.member_4[0u];
                let _e208 = i32(_e207);
                let _e212 = global.member_4[1u];
                let _e222 = global.member_4[3u];
                phi_866_ = 0f;
                phi_858_ = vec4<f32>(0f, 0f, 0f, 0f);
                phi_838_ = 0i;
                loop {
                    let _e226 = phi_866_;
                    let _e228 = phi_858_;
                    let _e230 = phi_838_;
                    local = _e228;
                    local_1 = _e226;
                    if (_e230 < _e208) {
                        let _e235 = ((f32(_e230) + fract((52.982918f * fract(dot((vec2<f32>(_e50) + vec2((5.588238f * _e212))), vec2<f32>(0.06711056f, 0.00583715f)))))) / f32(_e208));
                        if ((_e235 * _e194) < 1f) {
                            phi_874_ = _e226;
                            phi_872_ = _e228;
                            continue;
                        }
                        let _e239 = (_e175 + (_e193 * _e235));
                        let _e241 = (_e239.x < 0f);
                        phi_463_ = _e241;
                        if !(_e241) {
                            phi_463_ = (_e239.y < 0f);
                        }
                        let _e246 = phi_463_;
                        phi_472_ = _e246;
                        if !(_e246) {
                            let _e250 = global.member_5[0u];
                            phi_472_ = (_e239.x >= _e250);
                        }
                        let _e253 = phi_472_;
                        phi_481_ = _e253;
                        if !(_e253) {
                            let _e258 = global.member_5[1u];
                            phi_481_ = (_e239.y >= _e258);
                        }
                        let _e261 = phi_481_;
                        if _e261 {
                            break;
                        }
                        let _e262 = vec2<i32>(_e239);
                        let _e264 = textureLoad(global_1, clamp(_e262, vec2<i32>(0i, 0i), _e79), 0i);
                        if _e87 {
                            phi_839_ = (_e264.x <= 0f);
                        } else {
                            phi_839_ = (_e264.x >= 1f);
                        }
                        let _e269 = phi_839_;
                        if _e269 {
                            phi_874_ = _e226;
                            phi_872_ = _e228;
                            continue;
                        }
                        let _e271 = mix(vec2<f32>((_e127 / _e147.w), (1f / _e147.w)), vec2<f32>((mix(_e127, (dot(_e122, _e138) + _e126), _e161) / _e163.w), (1f / _e163.w)), vec2(_e235));
                        let _e274 = (_e271.x / _e271.y);
                        let _e277 = global.member_6[2u];
                        let _e281 = global.member_6[3u];
                        let _e282 = ((_e277 * _e264.x) + _e281);
                        let _e285 = global.member_6[0u];
                        let _e289 = global.member_6[1u];
                        let _e295 = abs((((_e285 * _e264.x) + _e289) / select(_e282, 0.000000000001f, (abs(_e282) < 0.000000000001f))));
                        let _e296 = (_e274 - _e295);
                        let _e297 = (0.0007f * _e274);
                        let _e298 = (_e296 <= _e297);
                        phi_544_ = _e298;
                        if !(_e298) {
                            phi_544_ = (_e296 >= ((_e297 + _e222) + (0.02f * _e295)));
                        }
                        let _e305 = phi_544_;
                        if _e305 {
                            phi_874_ = _e226;
                            phi_872_ = _e228;
                            continue;
                        }
                        let _e308 = textureLoad(global_1, clamp((_e262 + select(vec2<i32>(1i, 0i), vec2<i32>(0i, 1i), vec2((abs(_e193.x) > abs(_e193.y))))), vec2<i32>(0i, 0i), _e79), 0i);
                        let _e311 = ((_e277 * _e308.x) + _e281);
                        let _e320 = abs((abs((((_e285 * _e308.x) + _e289) / select(_e311, 0.000000000001f, (abs(_e311) < 0.000000000001f)))) - _e295));
                        let _e324 = (_e297 + select(_e320, 0f, (_e320 > (0.02f * _e295))));
                        let _e325 = (_e296 <= _e324);
                        phi_579_ = _e325;
                        if !(_e325) {
                            phi_579_ = (_e296 >= (_e324 + _e222));
                        }
                        let _e330 = phi_579_;
                        if _e330 {
                            phi_874_ = _e226;
                            phi_872_ = _e228;
                            continue;
                        }
                        let _e338 = (clamp(((_e296 - _e324) / ((0.001f * _e274) + 0.0001f)), 0f, 1f) * (1f - smoothstep(0.75f, 1f, _e235)));
                        if (_e230 < max((_e208 / 6i), 1i)) {
                            phi_875_ = max(_e226, _e338);
                            phi_873_ = _e228;
                        } else {
                            phi_875_ = _e226;
                            phi_873_ = max(_e228, (select(vec4<f32>(0f, 0f, 0f, 0f), vec4<f32>(1f, 1f, 1f, 1f), (vec4((_e230 & 3i)) == vec4<i32>(0i, 1i, 2i, 3i))) * _e338));
                        }
                        let _e348 = phi_875_;
                        let _e350 = phi_873_;
                        phi_874_ = _e348;
                        phi_872_ = _e350;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e352 = phi_874_;
                        let _e354 = phi_872_;
                        phi_866_ = _e352;
                        phi_858_ = _e354;
                        phi_838_ = (_e230 + 1i);
                    }
                }
                let _e357 = local;
                let _e360 = local_1;
                phi_869_ = (1f - max(_e360, dot(_e357, vec4<f32>(0.25f, 0.25f, 0.25f, 0.25f))));
            }
            let _e364 = phi_869_;
            global_4.member[_e67] = ((bitcast<u32>(max(_e127, 0f)) & 4294967040u) | u32(((clamp(_e364, 0f, 1f) * 255f) + 0.5f)));
            break;
        }
    }
    return;
}

@compute @workgroup_size(8, 8, 1) 
fn main(@builtin(global_invocation_id) param: vec3<u32>) {
    global_3 = param;
    function_();
}

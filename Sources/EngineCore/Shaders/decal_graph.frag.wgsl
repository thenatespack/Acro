// Generated from decal_graph.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 5854e8b8ace7412d
// glsl-fnv1a64: 8aa7d4326f83b219

diagnostic(off, derivative_uniformity);

struct Frame {
    viewProj: mat4x4<f32>,
    lightViewProj: mat4x4<f32>,
    currentViewProj: mat4x4<f32>,
    previousViewProj: mat4x4<f32>,
    lightDir: vec4<f32>,
    lightColor: vec4<f32>,
    cameraPos: vec4<f32>,
    fogColor: vec4<f32>,
    skyColor: vec4<f32>,
    groundColor: vec4<f32>,
    shadowParams: vec4<f32>,
    viewDepth: vec4<f32>,
    clusterScale: vec4<f32>,
    clusterGrid: vec4<f32>,
    cascadeMatrices: array<mat4x4<f32>, 4>,
    spotShadowMatrices: array<mat4x4<f32>, 8>,
    cascadeSplits: vec4<f32>,
    cascadeBlendStarts: vec4<f32>,
    cascadeNormalOffsets: vec4<f32>,
    cascadeBiases: vec4<f32>,
    shadowDepthRow: vec4<f32>,
    shadowInfo: vec4<f32>,
    shadowAtlas: vec4<f32>,
    shadowTiles: vec4<f32>,
    shadowFaces: vec4<f32>,
    shadowLocal: vec4<f32>,
    spotShadowParams: array<vec4<f32>, 8>,
    pointShadowPositions: array<vec4<f32>, 4>,
    pointShadowParams: array<vec4<f32>, 4>,
    environment: vec4<f32>,
}

struct MaterialGraphValues {
    values: array<vec4<f32>>,
}

struct DecalData {
    model: mat4x4<f32>,
    inverseModel: mat4x4<f32>,
    inverseViewProj: mat4x4<f32>,
    color: vec4<f32>,
    params: vec4<f32>,
    axis: vec4<f32>,
}

struct MaterialGraphPush {
    params: vec4<f32>,
    eye: vec4<f32>,
}

struct LightCells {
    data: array<vec4<u32>, 1024>,
}

struct LightIndices {
    data: array<vec4<u32>, 1024>,
}

struct LightPositions {
    data: array<vec4<f32>, 1024>,
}

struct LightColors {
    data: array<vec4<f32>, 1024>,
}

struct LightDirections {
    data: array<vec4<f32>, 1024>,
}

@group(0) @binding(0) 
var<uniform> frame: Frame;
@group(1) @binding(1) 
var shadowMap_sampler: sampler_comparison;
@group(1) @binding(0) 
var shadowMap_image: texture_depth_2d;
var<private> gl_FragCoord_1: vec4<f32>;
@group(2) @binding(9) 
var baseColorMap: texture_2d<f32>;
@group(2) @binding(17) 
var materialSampler: sampler;
var<private> gUV: vec2<f32>;
@group(2) @binding(10) 
var metallicRoughnessMap: texture_2d<f32>;
@group(2) @binding(11) 
var normalMap: texture_2d<f32>;
@group(2) @binding(12) 
var occlusionMap: texture_2d<f32>;
@group(2) @binding(13) 
var emissiveMap: texture_2d<f32>;
@group(2) @binding(24) 
var<storage> graphValues: MaterialGraphValues;
var<private> gBaseColor: vec3<f32>;
var<private> gVertexColor: vec4<f32>;
var<private> gPosition: vec3<f32>;
var<private> gNormal: vec3<f32>;
var<private> gView: vec3<f32>;
var<private> gTime: f32;
var<private> gOpacity: f32;
var<private> gNormalTS: vec3<f32>;
var<private> gMetallic: f32;
var<private> gRoughness: f32;
var<private> gEmissive: vec3<f32>;
var<private> gOcclusion: f32;
@group(2) @binding(14) 
var environmentAtlas: texture_2d<f32>;
@group(2) @binding(15) 
var sceneDepth: texture_2d<f32>;
@group(2) @binding(2) 
var<uniform> decal: DecalData;
@group(3) @binding(0) 
var<uniform> graphPush: MaterialGraphPush;
@group(2) @binding(6) 
var<uniform> lightCells: LightCells;
@group(2) @binding(7) 
var<uniform> lightIndices: LightIndices;
@group(2) @binding(3) 
var<uniform> lightPositions: LightPositions;
@group(2) @binding(4) 
var<uniform> lightColors: LightColors;
@group(2) @binding(5) 
var<uniform> lightDirections: LightDirections;
var<private> outColor: vec4<f32>;

fn shadowPCF_u0028_vf2_u003b_f1_u003b_vf4_u003b(uv: ptr<function, vec2<f32>>, ref_: ptr<function, f32>, bounds: ptr<function, vec4<f32>>) -> f32 {
    var texel: vec2<f32>;
    var radius: i32;
    var p: vec2<f32>;
    var base: vec2<f32>;
    var st: vec2<f32>;
    var w: array<vec2<f32>, 3>;
    var o: array<vec2<f32>, 3>;
    var n: i32;
    var norm: f32;
    var sum: f32;
    var j: i32;
    var i: i32;
    var tap: vec2<f32>;

    let _e181 = frame.shadowAtlas;
    texel = _e181.xy;
    let _e185 = frame.shadowAtlas[2u];
    radius = i32(_e185);
    let _e187 = radius;
    if (_e187 <= 0i) {
        let _e189 = (*uv);
        let _e190 = (*bounds);
        let _e192 = (*bounds);
        let _e194 = clamp(_e189, _e190.xy, _e192.zw);
        let _e195 = (*ref_);
        let _e198 = vec3<f32>(_e194.x, _e194.y, _e195);
        let _e201 = textureSampleCompare(shadowMap_image, shadowMap_sampler, _e198.xy, _e198.z);
        return _e201;
    }
    let _e202 = (*uv);
    let _e203 = texel;
    p = (_e202 / _e203);
    let _e205 = p;
    base = floor((_e205 + vec2(0.5f)));
    let _e209 = p;
    let _e212 = base;
    st = ((_e209 + vec2(0.5f)) - _e212);
    let _e214 = base;
    let _e217 = texel;
    base = ((_e214 - vec2(0.5f)) * _e217);
    let _e219 = radius;
    if (_e219 == 1i) {
        let _e221 = st;
        w[0i] = (vec2(3f) - (_e221 * 2f));
        let _e226 = st;
        w[1i] = (vec2(1f) + (_e226 * 2f));
        let _e231 = st;
        let _e235 = w[0i];
        o[0i] = (((vec2(2f) - _e231) / _e235) - vec2(1f));
        let _e240 = st;
        let _e242 = w[1i];
        o[1i] = ((_e240 / _e242) + vec2(1f));
        n = 2i;
        norm = 0.0625f;
    } else {
        let _e247 = st;
        w[0i] = (vec2(4f) - (_e247 * 3f));
        w[1i] = vec2<f32>(7f, 7f);
        let _e253 = st;
        w[2i] = (vec2(1f) + (_e253 * 3f));
        let _e258 = st;
        let _e263 = w[0i];
        o[0i] = (((vec2(3f) - (_e258 * 2f)) / _e263) - vec2(2f));
        let _e268 = st;
        let _e272 = w[1i];
        o[1i] = ((vec2(3f) + _e268) / _e272);
        let _e275 = st;
        let _e277 = w[2i];
        o[2i] = ((_e275 / _e277) + vec2(2f));
        n = 3i;
        norm = 0.0069444445f;
    }
    sum = 0f;
    j = 0i;
    loop {
        let _e282 = j;
        let _e283 = n;
        if (_e282 < _e283) {
            i = 0i;
            loop {
                let _e285 = i;
                let _e286 = n;
                if (_e285 < _e286) {
                    let _e288 = base;
                    let _e289 = i;
                    let _e292 = o[_e289][0u];
                    let _e293 = j;
                    let _e296 = o[_e293][1u];
                    let _e298 = texel;
                    let _e301 = (*bounds);
                    let _e303 = (*bounds);
                    tap = clamp((_e288 + (vec2<f32>(_e292, _e296) * _e298)), _e301.xy, _e303.zw);
                    let _e306 = i;
                    let _e309 = w[_e306][0u];
                    let _e310 = j;
                    let _e313 = w[_e310][1u];
                    let _e315 = tap;
                    let _e316 = (*ref_);
                    let _e319 = vec3<f32>(_e315.x, _e315.y, _e316);
                    let _e322 = textureSampleCompare(shadowMap_image, shadowMap_sampler, _e319.xy, _e319.z);
                    let _e324 = sum;
                    sum = (_e324 + ((_e309 * _e313) * _e322));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e326 = i;
                    i = (_e326 + 1i);
                }
            }
            continue;
        } else {
            break;
        }
        continuing {
            let _e328 = j;
            j = (_e328 + 1i);
        }
    }
    let _e330 = sum;
    let _e331 = norm;
    return (_e330 * _e331);
}

fn shadowNoise_u0028_() -> f32 {
    let _e164 = gl_FragCoord_1;
    return fract((52.982918f * fract(dot(_e164.xy, vec2<f32>(0.06711056f, 0.00583715f)))));
}

fn shadowDisk_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b_i1_u003b(uv_1: ptr<function, vec2<f32>>, ref_1: ptr<function, f32>, bounds_1: ptr<function, vec4<f32>>, radius_1: ptr<function, f32>, taps: ptr<function, i32>) -> f32 {
    var scale: vec2<f32>;
    var angle: f32;
    var rot: vec2<f32>;
    var inv: f32;
    var sum_1: f32;
    var total: f32;
    var i_1: i32;
    var r2_: f32;
    var o_1: vec2<f32>;
    var w_1: f32;
    var tap_1: vec2<f32>;

    let _e181 = frame.shadowAtlas;
    let _e183 = (*radius_1);
    scale = (_e181.xy * _e183);
    let _e185 = shadowNoise_u0028_();
    angle = (_e185 * 6.2831855f);
    let _e187 = angle;
    let _e189 = angle;
    rot = vec2<f32>(cos(_e187), sin(_e189));
    let _e192 = (*taps);
    inv = (1f / f32(_e192));
    sum_1 = 0f;
    total = 0f;
    i_1 = 0i;
    loop {
        let _e195 = i_1;
        let _e196 = (*taps);
        if (_e195 < _e196) {
            let _e198 = i_1;
            let _e201 = inv;
            r2_ = ((f32(_e198) + 0.5f) * _e201);
            let _e203 = rot;
            let _e204 = r2_;
            o_1 = (_e203 * sqrt(_e204));
            let _e207 = r2_;
            w_1 = (1f - (0.5f * _e207));
            let _e210 = (*uv_1);
            let _e211 = o_1;
            let _e212 = scale;
            let _e215 = (*bounds_1);
            let _e217 = (*bounds_1);
            tap_1 = clamp((_e210 + (_e211 * _e212)), _e215.xy, _e217.zw);
            let _e220 = w_1;
            let _e221 = tap_1;
            let _e222 = (*ref_1);
            let _e225 = vec3<f32>(_e221.x, _e221.y, _e222);
            let _e228 = textureSampleCompare(shadowMap_image, shadowMap_sampler, _e225.xy, _e225.z);
            let _e230 = sum_1;
            sum_1 = (_e230 + (_e220 * _e228));
            let _e232 = w_1;
            let _e233 = total;
            total = (_e233 + _e232);
            let _e236 = rot[0u];
            let _e239 = rot[1u];
            let _e243 = rot[0u];
            let _e246 = rot[1u];
            rot = vec2<f32>(((_e236 * -0.7373688f) - (_e239 * 0.6754903f)), ((_e243 * 0.6754903f) + (_e246 * -0.7373688f)));
            continue;
        } else {
            break;
        }
        continuing {
            let _e250 = i_1;
            i_1 = (_e250 + 1i);
        }
    }
    let _e252 = sum_1;
    let _e253 = total;
    return (_e252 / _e253);
}

fn shadowFilter_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b(uv_2: ptr<function, vec2<f32>>, ref_2: ptr<function, f32>, bounds_2: ptr<function, vec4<f32>>, radius_2: ptr<function, f32>) -> f32 {
    var taps_1: i32;
    var param: vec2<f32>;
    var param_1: f32;
    var param_2: vec4<f32>;
    var param_3: f32;
    var param_4: i32;
    var param_5: vec2<f32>;
    var param_6: f32;
    var param_7: vec4<f32>;

    let _e179 = frame.shadowLocal[2u];
    taps_1 = i32(_e179);
    let _e181 = taps_1;
    if (_e181 > 0i) {
        let _e183 = (*uv_2);
        param = _e183;
        let _e184 = (*ref_2);
        param_1 = _e184;
        let _e185 = (*bounds_2);
        param_2 = _e185;
        let _e186 = (*radius_2);
        param_3 = _e186;
        let _e187 = taps_1;
        param_4 = _e187;
        let _e188 = shadowDisk_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b_i1_u003b((&param), (&param_1), (&param_2), (&param_3), (&param_4));
        return _e188;
    }
    let _e189 = (*uv_2);
    param_5 = _e189;
    let _e190 = (*ref_2);
    param_6 = _e190;
    let _e191 = (*bounds_2);
    param_7 = _e191;
    let _e192 = shadowPCF_u0028_vf2_u003b_f1_u003b_vf4_u003b((&param_5), (&param_6), (&param_7));
    return _e192;
}

fn tileBounds_u0028_vf2_u003b_vf2_u003b(origin: ptr<function, vec2<f32>>, size: ptr<function, vec2<f32>>) -> vec4<f32> {
    var halfTexel: vec2<f32>;

    let _e168 = frame.shadowAtlas;
    halfTexel = (_e168.xy * 0.5f);
    let _e171 = (*origin);
    let _e172 = halfTexel;
    let _e173 = (_e171 + _e172);
    let _e174 = (*origin);
    let _e175 = (*size);
    let _e177 = halfTexel;
    let _e178 = ((_e174 + _e175) - _e177);
    return vec4<f32>(_e173.x, _e173.y, _e178.x, _e178.y);
}

fn tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b(local: ptr<function, vec2<f32>>, ref_3: ptr<function, f32>, origin_1: ptr<function, vec2<f32>>, size_1: ptr<function, vec2<f32>>, radius_3: ptr<function, f32>) -> f32 {
    var param_8: vec2<f32>;
    var param_9: vec2<f32>;
    var param_10: vec2<f32>;
    var param_11: f32;
    var param_12: vec4<f32>;
    var param_13: f32;

    let _e175 = (*origin_1);
    let _e176 = (*local);
    let _e177 = (*size_1);
    let _e180 = (*origin_1);
    param_8 = _e180;
    let _e181 = (*size_1);
    param_9 = _e181;
    let _e182 = tileBounds_u0028_vf2_u003b_vf2_u003b((&param_8), (&param_9));
    param_10 = (_e175 + (_e176 * _e177));
    let _e183 = (*ref_3);
    param_11 = _e183;
    param_12 = _e182;
    let _e184 = (*radius_3);
    param_13 = _e184;
    let _e185 = shadowFilter_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b((&param_10), (&param_11), (&param_12), (&param_13));
    return _e185;
}

fn localShadow_u0028_u1_u003b_vf3_u003b_vf3_u003b_vf3_u003b(index: ptr<function, u32>, p_1: ptr<function, vec3<f32>>, ng: ptr<function, vec3<f32>>, l: ptr<function, vec3<f32>>) -> f32 {
    var spots: u32;
    var params: vec4<f32>;
    var clip0_: vec4<f32>;
    var texel_1: f32;
    var q: vec3<f32>;
    var clip: vec4<f32>;
    var local_1: vec3<f32>;
    var param_14: vec2<f32>;
    var param_15: f32;
    var param_16: vec2<f32>;
    var param_17: vec2<f32>;
    var param_18: f32;
    var point: u32;
    var position: vec4<f32>;
    var params_1: vec4<f32>;
    var texel_2: f32;
    var d: vec3<f32>;
    var a: vec3<f32>;
    var face: i32;
    var m: f32;
    var st_1: vec2<f32>;
    var indexable: array<vec3<f32>, 6>;
    var indexable_1: array<vec3<f32>, 6>;
    var ref_4: f32;
    var origin_2: vec2<f32>;
    var param_19: vec2<f32>;
    var param_20: f32;
    var param_21: vec2<f32>;
    var param_22: vec2<f32>;
    var param_23: f32;
    var phi_924_: bool;
    var phi_931_: bool;
    var phi_938_: bool;
    var phi_945_: bool;
    var phi_1032_: bool;

    let _e200 = frame.shadowInfo[2u];
    spots = u32(_e200);
    let _e202 = (*index);
    let _e203 = spots;
    if (_e202 < _e203) {
        let _e205 = (*index);
        let _e208 = frame.spotShadowParams[_e205];
        params = _e208;
        let _e209 = (*index);
        let _e212 = frame.spotShadowMatrices[_e209];
        let _e213 = (*p_1);
        clip0_ = (_e212 * vec4<f32>(_e213.x, _e213.y, _e213.z, 1f));
        let _e220 = params[2u];
        let _e222 = clip0_[3u];
        texel_1 = (_e220 * max(_e222, 0f));
        let _e225 = (*p_1);
        let _e226 = (*ng);
        let _e227 = texel_1;
        let _e230 = frame.shadowLocal[0u];
        let _e234 = (*l);
        let _e235 = texel_1;
        let _e238 = frame.shadowLocal[1u];
        q = ((_e225 + (_e226 * (_e227 * _e230))) + (_e234 * (_e235 * _e238)));
        let _e242 = (*index);
        let _e245 = frame.spotShadowMatrices[_e242];
        let _e246 = q;
        clip = (_e245 * vec4<f32>(_e246.x, _e246.y, _e246.z, 1f));
        let _e253 = clip[3u];
        if (_e253 <= 0f) {
            return 1f;
        }
        let _e255 = clip;
        let _e258 = clip[3u];
        local_1 = (_e255.xyz / vec3(_e258));
        let _e262 = local_1[0u];
        let _e263 = (_e262 < 0f);
        phi_924_ = _e263;
        if !(_e263) {
            let _e266 = local_1[0u];
            phi_924_ = (_e266 > 1f);
        }
        let _e269 = phi_924_;
        phi_931_ = _e269;
        if !(_e269) {
            let _e272 = local_1[1u];
            phi_931_ = (_e272 < 0f);
        }
        let _e275 = phi_931_;
        phi_938_ = _e275;
        if !(_e275) {
            let _e278 = local_1[1u];
            phi_938_ = (_e278 > 1f);
        }
        let _e281 = phi_938_;
        phi_945_ = _e281;
        if !(_e281) {
            let _e284 = local_1[2u];
            phi_945_ = (_e284 > 1f);
        }
        let _e287 = phi_945_;
        if _e287 {
            return 1f;
        }
        let _e288 = local_1;
        param_14 = _e288.xy;
        let _e291 = local_1[2u];
        param_15 = _e291;
        let _e292 = params;
        param_16 = _e292.xy;
        let _e295 = frame.shadowTiles;
        param_17 = _e295.zw;
        let _e299 = frame.shadowLocal[3u];
        param_18 = _e299;
        let _e300 = tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b((&param_14), (&param_15), (&param_16), (&param_17), (&param_18));
        return _e300;
    }
    let _e301 = (*index);
    let _e302 = spots;
    point = (_e301 - _e302);
    let _e304 = point;
    let _e307 = frame.shadowInfo[3u];
    if (_e304 >= u32(_e307)) {
        return 1f;
    }
    let _e310 = point;
    let _e313 = frame.pointShadowPositions[_e310];
    position = _e313;
    let _e314 = point;
    let _e317 = frame.pointShadowParams[_e314];
    params_1 = _e317;
    let _e319 = position[3u];
    let _e320 = (*p_1);
    let _e321 = position;
    texel_2 = (_e319 * length((_e320 - _e321.xyz)));
    let _e326 = (*p_1);
    let _e327 = (*ng);
    let _e328 = texel_2;
    let _e331 = frame.shadowLocal[0u];
    let _e335 = (*l);
    let _e336 = texel_2;
    let _e339 = frame.shadowLocal[1u];
    let _e343 = position;
    d = (((_e326 + (_e327 * (_e328 * _e331))) + (_e335 * (_e336 * _e339))) - _e343.xyz);
    let _e346 = d;
    a = abs(_e346);
    let _e349 = a[0u];
    let _e351 = a[1u];
    let _e352 = (_e349 >= _e351);
    phi_1032_ = _e352;
    if _e352 {
        let _e354 = a[0u];
        let _e356 = a[2u];
        phi_1032_ = (_e354 >= _e356);
    }
    let _e359 = phi_1032_;
    if _e359 {
        let _e361 = d[0u];
        face = select(1i, 0i, (_e361 > 0f));
        let _e365 = a[0u];
        m = _e365;
    } else {
        let _e367 = a[1u];
        let _e369 = a[2u];
        if (_e367 >= _e369) {
            let _e372 = d[1u];
            face = select(3i, 2i, (_e372 > 0f));
            let _e376 = a[1u];
            m = _e376;
        } else {
            let _e378 = d[2u];
            face = select(5i, 4i, (_e378 > 0f));
            let _e382 = a[2u];
            m = _e382;
        }
    }
    let _e383 = m;
    if (_e383 <= 0f) {
        return 1f;
    }
    let _e385 = d;
    let _e386 = face;
    indexable = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
    let _e388 = indexable[_e386];
    let _e390 = d;
    let _e391 = face;
    indexable_1 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
    let _e393 = indexable_1[_e391];
    let _e396 = m;
    let _e399 = frame.shadowFaces[2u];
    st_1 = (vec2<f32>(dot(_e385, _e388), dot(_e390, _e393)) / vec2((_e396 * _e399)));
    let _e404 = params_1[2u];
    let _e406 = params_1[3u];
    let _e407 = m;
    ref_4 = (_e404 + (_e406 / _e407));
    let _e410 = ref_4;
    if (_e410 > 1f) {
        return 1f;
    }
    let _e412 = params_1;
    let _e414 = face;
    let _e423 = face;
    let _e428 = frame.shadowFaces;
    origin_2 = (_e412.xy + (vec2<f32>(f32((_e414 - (i32(floor((f32(_e414) / f32(3i)))) * 3i))), f32((_e423 / 3i))) * _e428.xy));
    let _e433 = st_1[0u];
    let _e437 = st_1[1u];
    param_19 = vec2<f32>((0.5f + (0.5f * _e433)), (0.5f - (0.5f * _e437)));
    let _e441 = ref_4;
    param_20 = _e441;
    let _e442 = origin_2;
    param_21 = _e442;
    let _e444 = frame.shadowFaces;
    param_22 = _e444.xy;
    let _e448 = frame.shadowLocal[3u];
    param_23 = _e448;
    let _e449 = tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b((&param_19), (&param_20), (&param_21), (&param_22), (&param_23));
    return _e449;
}

fn hemisphere_u0028_vf3_u003b(d_1: ptr<function, vec3<f32>>) -> vec3<f32> {
    let _e166 = frame.groundColor;
    let _e169 = frame.skyColor;
    let _e172 = (*d_1)[1u];
    let _e179 = frame.skyColor[3u];
    return (mix(_e166.xyz, _e169.xyz, vec3(((_e172 * 0.5f) + 0.5f))) * _e179);
}

fn sampleEquirect_u0028_t21_u003b_p1_u003b_vi4_u003b_vf2_u003b(image: texture_2d<f32>, s: sampler, region: ptr<function, vec4<i32>>, uv_3: ptr<function, vec2<f32>>) -> vec3<f32> {
    var p_2: vec2<f32>;
    var f: vec2<f32>;
    var t: vec2<f32>;
    var x0_: i32;
    var y0_: i32;
    var x1_: i32;
    var local_2: i32;
    var y1_: i32;
    var a_1: vec3<f32>;
    var b: vec3<f32>;
    var c: vec3<f32>;
    var d_2: vec3<f32>;

    let _e180 = (*uv_3);
    let _e181 = (*region);
    p_2 = ((_e180 * vec2<f32>(_e181.zw)) - vec2(0.5f));
    let _e187 = p_2;
    f = floor(_e187);
    let _e189 = p_2;
    let _e190 = f;
    t = (_e189 - _e190);
    let _e193 = f[0u];
    x0_ = i32(_e193);
    let _e196 = f[1u];
    y0_ = i32(_e196);
    let _e198 = x0_;
    if (_e198 < 0i) {
        let _e201 = (*region)[2u];
        let _e202 = x0_;
        x0_ = (_e202 + _e201);
    }
    let _e204 = x0_;
    let _e206 = (*region)[2u];
    if (_e204 >= _e206) {
        let _e209 = (*region)[2u];
        let _e210 = x0_;
        x0_ = (_e210 - _e209);
    }
    let _e212 = x0_;
    let _e215 = (*region)[2u];
    if ((_e212 + 1i) == _e215) {
        local_2 = 0i;
    } else {
        let _e217 = x0_;
        local_2 = (_e217 + 1i);
    }
    let _e219 = local_2;
    x1_ = _e219;
    let _e220 = y0_;
    let _e223 = (*region)[3u];
    y1_ = min((_e220 + 1i), (_e223 - 1i));
    let _e226 = y0_;
    y0_ = max(_e226, 0i);
    let _e228 = (*region);
    let _e230 = x0_;
    let _e231 = y0_;
    let _e234 = textureLoad(image, (_e228.xy + vec2<i32>(_e230, _e231)), 0i);
    a_1 = _e234.xyz;
    let _e236 = (*region);
    let _e238 = x1_;
    let _e239 = y0_;
    let _e242 = textureLoad(image, (_e236.xy + vec2<i32>(_e238, _e239)), 0i);
    b = _e242.xyz;
    let _e244 = (*region);
    let _e246 = x0_;
    let _e247 = y1_;
    let _e250 = textureLoad(image, (_e244.xy + vec2<i32>(_e246, _e247)), 0i);
    c = _e250.xyz;
    let _e252 = (*region);
    let _e254 = x1_;
    let _e255 = y1_;
    let _e258 = textureLoad(image, (_e252.xy + vec2<i32>(_e254, _e255)), 0i);
    d_2 = _e258.xyz;
    let _e260 = a_1;
    let _e261 = b;
    let _e263 = t[0u];
    let _e266 = c;
    let _e267 = d_2;
    let _e269 = t[0u];
    let _e273 = t[1u];
    return mix(mix(_e260, _e261, vec3(_e263)), mix(_e266, _e267, vec3(_e269)), vec3(_e273));
}

fn equirectUV_u0028_vf3_u003b(d_3: ptr<function, vec3<f32>>) -> vec2<f32> {
    let _e166 = (*d_3)[0u];
    let _e168 = (*d_3)[2u];
    let _e174 = (*d_3)[1u];
    return vec2<f32>(((atan2(_e166, -(_e168)) * 0.15915494f) + 0.5f), (acos(clamp(_e174, -1f, 1f)) * 0.31830987f));
}

fn environmentDirection_u0028_vf3_u003b_vf2_u003b(d_4: ptr<function, vec3<f32>>, cs: ptr<function, vec2<f32>>) -> vec3<f32> {
    let _e167 = (*cs)[0u];
    let _e169 = (*d_4)[0u];
    let _e172 = (*cs)[1u];
    let _e174 = (*d_4)[2u];
    let _e178 = (*d_4)[1u];
    let _e180 = (*cs)[1u];
    let _e182 = (*d_4)[0u];
    let _e185 = (*cs)[0u];
    let _e187 = (*d_4)[2u];
    return vec3<f32>(((_e167 * _e169) - (_e172 * _e174)), _e178, ((_e180 * _e182) + (_e185 * _e187)));
}

fn environmentRadiance_u0028_vf3_u003b_f1_u003b(d_5: ptr<function, vec3<f32>>, roughness: ptr<function, f32>) -> vec3<f32> {
    var uv_4: vec2<f32>;
    var param_24: vec3<f32>;
    var param_25: vec2<f32>;
    var param_26: vec3<f32>;
    var level: f32;
    var i_2: i32;
    var a_2: vec3<f32>;
    var param_27: vec4<i32>;
    var indexable_2: array<vec4<i32>, 6>;
    var param_28: vec2<f32>;
    var b_1: vec3<f32>;
    var param_29: vec4<i32>;
    var indexable_3: array<vec4<i32>, 6>;
    var param_30: vec2<f32>;

    let _e180 = (*d_5);
    param_24 = _e180;
    let _e182 = frame.environment;
    param_25 = _e182.zw;
    let _e184 = environmentDirection_u0028_vf3_u003b_vf2_u003b((&param_24), (&param_25));
    param_26 = _e184;
    let _e185 = equirectUV_u0028_vf3_u003b((&param_26));
    uv_4 = _e185;
    let _e186 = (*roughness);
    level = (_e186 * 5f);
    let _e188 = level;
    i_2 = min(i32(_e188), 4i);
    let _e191 = i_2;
    indexable_2 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
    let _e193 = indexable_2[_e191];
    param_27 = _e193;
    let _e194 = uv_4;
    param_28 = _e194;
    let _e195 = sampleEquirect_u0028_t21_u003b_p1_u003b_vi4_u003b_vf2_u003b(environmentAtlas, materialSampler, (&param_27), (&param_28));
    a_2 = _e195;
    let _e196 = i_2;
    indexable_3 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
    let _e199 = indexable_3[(_e196 + 1i)];
    param_29 = _e199;
    let _e200 = uv_4;
    param_30 = _e200;
    let _e201 = sampleEquirect_u0028_t21_u003b_p1_u003b_vi4_u003b_vf2_u003b(environmentAtlas, materialSampler, (&param_29), (&param_30));
    b_1 = _e201;
    let _e202 = a_2;
    let _e203 = b_1;
    let _e204 = level;
    let _e205 = i_2;
    let _e212 = frame.environment[1u];
    return (mix(_e202, _e203, vec3((_e204 - f32(_e205)))) * _e212);
}

fn shBasis_u0028_vf3_u003b_f1_u005b_9_u005d_u003b(d_6: ptr<function, vec3<f32>>, y: ptr<function, array<f32, 9>>) {
    (*y)[0i] = 0.282095f;
    let _e168 = (*d_6)[1u];
    (*y)[1i] = (0.488603f * _e168);
    let _e172 = (*d_6)[2u];
    (*y)[2i] = (0.488603f * _e172);
    let _e176 = (*d_6)[0u];
    (*y)[3i] = (0.488603f * _e176);
    let _e180 = (*d_6)[0u];
    let _e183 = (*d_6)[1u];
    (*y)[4i] = ((1.092548f * _e180) * _e183);
    let _e187 = (*d_6)[1u];
    let _e190 = (*d_6)[2u];
    (*y)[5i] = ((1.092548f * _e187) * _e190);
    let _e194 = (*d_6)[2u];
    let _e197 = (*d_6)[2u];
    (*y)[6i] = (0.315392f * (((3f * _e194) * _e197) - 1f));
    let _e203 = (*d_6)[0u];
    let _e206 = (*d_6)[2u];
    (*y)[7i] = ((1.092548f * _e203) * _e206);
    let _e210 = (*d_6)[0u];
    let _e212 = (*d_6)[0u];
    let _e215 = (*d_6)[1u];
    let _e217 = (*d_6)[1u];
    (*y)[8i] = (0.546274f * ((_e210 * _e212) - (_e215 * _e217)));
    return;
}

fn environmentIrradiance_u0028_vf3_u003b(n_1: ptr<function, vec3<f32>>) -> vec3<f32> {
    var param_31: vec3<f32>;
    var param_32: vec2<f32>;
    var y_1: array<f32, 9>;
    var param_33: vec3<f32>;
    var param_34: array<f32, 9>;
    var sum_2: vec3<f32>;
    var i_3: i32;

    let _e172 = (*n_1);
    param_31 = _e172;
    let _e174 = frame.environment;
    param_32 = _e174.zw;
    let _e176 = environmentDirection_u0028_vf3_u003b_vf2_u003b((&param_31), (&param_32));
    param_33 = _e176;
    shBasis_u0028_vf3_u003b_f1_u005b_9_u005d_u003b((&param_33), (&param_34));
    let _e177 = param_34;
    y_1 = _e177;
    sum_2 = vec3<f32>(0f, 0f, 0f);
    i_3 = 0i;
    loop {
        let _e178 = i_3;
        if (_e178 < 9i) {
            let _e180 = i_3;
            let _e183 = textureLoad(environmentAtlas, (vec2<i32>(496i, 256i) + vec2<i32>(_e180, 0i)), 0i);
            let _e185 = i_3;
            let _e187 = y_1[_e185];
            let _e189 = sum_2;
            sum_2 = (_e189 + (_e183.xyz * _e187));
            continue;
        } else {
            break;
        }
        continuing {
            let _e191 = i_3;
            i_3 = (_e191 + 1i);
        }
    }
    let _e193 = sum_2;
    let _e197 = frame.environment[1u];
    return (max(_e193, vec3<f32>(0f, 0f, 0f)) * _e197);
}

fn environmentBRDF_u0028_f1_u003b_f1_u003b(NoV: ptr<function, f32>, roughness_1: ptr<function, f32>) -> vec2<f32> {
    var r: vec4<f32>;
    var a004_: f32;

    let _e168 = (*roughness_1);
    r = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e168) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
    let _e172 = r[0u];
    let _e174 = r[0u];
    let _e176 = (*NoV);
    let _e181 = r[0u];
    let _e184 = r[1u];
    a004_ = ((min((_e172 * _e174), exp2((-9.28f * _e176))) * _e181) + _e184);
    let _e186 = a004_;
    let _e188 = r;
    return ((vec2<f32>(-1.04f, 1.04f) * _e186) + _e188.zw);
}

fn visibilitySmithGGXCorrelated_u0028_f1_u003b_f1_u003b_f1_u003b(NoV_1: ptr<function, f32>, NoL: ptr<function, f32>, a_3: ptr<function, f32>) -> f32 {
    var a2_: f32;
    var ggxV: f32;
    var ggxL: f32;

    let _e170 = (*a_3);
    let _e171 = (*a_3);
    a2_ = (_e170 * _e171);
    let _e173 = (*NoL);
    let _e174 = (*NoV_1);
    let _e175 = (*NoV_1);
    let _e177 = a2_;
    let _e180 = a2_;
    ggxV = (_e173 * sqrt((((_e174 * _e175) * (1f - _e177)) + _e180)));
    let _e184 = (*NoV_1);
    let _e185 = (*NoL);
    let _e186 = (*NoL);
    let _e188 = a2_;
    let _e191 = a2_;
    ggxL = (_e184 * sqrt((((_e185 * _e186) * (1f - _e188)) + _e191)));
    let _e195 = ggxV;
    let _e196 = ggxL;
    return (0.5f / max((_e195 + _e196), 0.00001f));
}

fn distributionGGX_u0028_f1_u003b_f1_u003b(NoH: ptr<function, f32>, a_4: ptr<function, f32>) -> f32 {
    var a2_1: f32;
    var d_7: f32;

    let _e168 = (*a_4);
    let _e169 = (*a_4);
    a2_1 = (_e168 * _e169);
    let _e171 = (*NoH);
    let _e172 = (*NoH);
    let _e174 = a2_1;
    d_7 = (((_e171 * _e172) * (_e174 - 1f)) + 1f);
    let _e178 = a2_1;
    let _e179 = d_7;
    let _e181 = d_7;
    return (_e178 / ((3.1415927f * _e179) * _e181));
}

fn fresnelSchlick_u0028_vf3_u003b_f1_u003b(f0_: ptr<function, vec3<f32>>, VoH: ptr<function, f32>) -> vec3<f32> {
    var f_1: f32;

    let _e167 = (*VoH);
    f_1 = pow((1f - _e167), 5f);
    let _e170 = (*f0_);
    let _e171 = (*f0_);
    let _e173 = f_1;
    return (_e170 + ((vec3<f32>(1f, 1f, 1f) - _e171) * _e173));
}

fn cascadeShadowSoft_u0028_i1_u003b_vf3_u003b_f1_u003b(c_1: ptr<function, i32>, p_3: ptr<function, vec3<f32>>, radius_4: ptr<function, f32>) -> f32 {
    var local_3: vec3<f32>;
    var origin_3: vec2<f32>;
    var param_35: vec2<f32>;
    var param_36: f32;
    var param_37: vec2<f32>;
    var param_38: vec2<f32>;
    var param_39: f32;
    var phi_615_: bool;
    var phi_622_: bool;
    var phi_629_: bool;

    let _e174 = (*c_1);
    let _e177 = frame.cascadeMatrices[_e174];
    let _e178 = (*p_3);
    local_3 = (_e177 * vec4<f32>(_e178.x, _e178.y, _e178.z, 1f)).xyz;
    let _e186 = local_3[0u];
    let _e187 = (_e186 < 0f);
    phi_615_ = _e187;
    if !(_e187) {
        let _e190 = local_3[0u];
        phi_615_ = (_e190 > 1f);
    }
    let _e193 = phi_615_;
    phi_622_ = _e193;
    if !(_e193) {
        let _e196 = local_3[1u];
        phi_622_ = (_e196 < 0f);
    }
    let _e199 = phi_622_;
    phi_629_ = _e199;
    if !(_e199) {
        let _e202 = local_3[1u];
        phi_629_ = (_e202 > 1f);
    }
    let _e205 = phi_629_;
    if _e205 {
        return 1f;
    }
    let _e206 = (*c_1);
    let _e209 = (*c_1);
    let _e215 = frame.shadowTiles;
    origin_3 = (vec2<f32>(f32((_e206 & 1i)), f32((_e209 >> bitcast<u32>(1i)))) * _e215.xy);
    let _e219 = local_3[2u];
    let _e221 = (*c_1);
    let _e224 = frame.cascadeBiases[_e221];
    let _e226 = local_3;
    param_35 = _e226.xy;
    param_36 = (min(_e219, 1f) - _e224);
    let _e228 = origin_3;
    param_37 = _e228;
    let _e230 = frame.shadowTiles;
    param_38 = _e230.xy;
    let _e232 = (*radius_4);
    param_39 = _e232;
    let _e233 = tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b((&param_35), (&param_36), (&param_37), (&param_38), (&param_39));
    return _e233;
}

fn cascadeFilterRadius_u0028_i1_u003b(c_2: ptr<function, i32>) -> f32 {
    var m0_: mat4x4<f32>;
    var m_1: mat4x4<f32>;
    var ratio: f32;

    let _e170 = frame.shadowLocal[2u];
    if (_e170 <= 0f) {
        let _e174 = frame.shadowAtlas[2u];
        return _e174;
    }
    let _e177 = frame.cascadeMatrices[0i];
    m0_ = _e177;
    let _e178 = (*c_2);
    let _e181 = frame.cascadeMatrices[_e178];
    m_1 = _e181;
    let _e184 = m_1[0][0u];
    let _e187 = m_1[1][0u];
    let _e190 = m_1[2][0u];
    let _e195 = m0_[0][0u];
    let _e198 = m0_[1][0u];
    let _e201 = m0_[2][0u];
    ratio = (length(vec3<f32>(_e184, _e187, _e190)) / length(vec3<f32>(_e195, _e198, _e201)));
    let _e207 = frame.shadowLocal[3u];
    let _e208 = ratio;
    let _e212 = frame.shadowLocal[3u];
    return max((_e207 * _e208), min(_e212, 1f));
}

fn directionalShadow_u0028_vf3_u003b_vf3_u003b_vf3_u003b(p_4: ptr<function, vec3<f32>>, ng_1: ptr<function, vec3<f32>>, tint: ptr<function, vec3<f32>>) -> f32 {
    var count: i32;
    var depth: f32;
    var c_3: i32;
    var nl: f32;
    var grazing: f32;
    var r_1: f32;
    var param_40: i32;
    var s_1: f32;
    var param_41: i32;
    var param_42: vec3<f32>;
    var param_43: f32;
    var t_1: vec3<f32>;
    var indexable_4: array<vec3<f32>, 4>;
    var start: f32;
    var f_2: f32;
    var r1_: f32;
    var param_44: i32;
    var param_45: i32;
    var param_46: vec3<f32>;
    var param_47: f32;
    var indexable_5: array<vec3<f32>, 4>;
    var phi_703_: bool;

    (*tint) = vec3<f32>(1f, 1f, 1f);
    let _e190 = frame.shadowInfo[0u];
    count = i32(_e190);
    let _e193 = frame.shadowDepthRow;
    let _e195 = (*p_4);
    let _e199 = frame.shadowDepthRow[3u];
    depth = (dot(_e193.xyz, _e195) + _e199);
    c_3 = 0i;
    loop {
        let _e201 = c_3;
        let _e202 = count;
        let _e204 = (_e201 < (_e202 - 1i));
        phi_703_ = _e204;
        if _e204 {
            let _e205 = depth;
            let _e206 = c_3;
            let _e209 = frame.cascadeSplits[_e206];
            phi_703_ = (_e205 > _e209);
        }
        let _e212 = phi_703_;
        if _e212 {
            let _e213 = c_3;
            c_3 = (_e213 + 1i);
            continue;
        } else {
            break;
        }
    }
    let _e215 = depth;
    let _e216 = c_3;
    let _e219 = frame.cascadeSplits[_e216];
    if (_e215 > _e219) {
        return 1f;
    }
    let _e221 = (*ng_1);
    let _e223 = frame.lightDir;
    nl = dot(_e221, normalize(_e223.xyz));
    let _e227 = nl;
    let _e228 = nl;
    grazing = sqrt(max((1f - (_e227 * _e228)), 0f));
    let _e233 = c_3;
    param_40 = _e233;
    let _e234 = cascadeFilterRadius_u0028_i1_u003b((&param_40));
    r_1 = _e234;
    let _e235 = (*p_4);
    let _e236 = (*ng_1);
    let _e237 = c_3;
    let _e240 = frame.cascadeNormalOffsets[_e237];
    let _e241 = r_1;
    let _e242 = grazing;
    let _e248 = c_3;
    param_41 = _e248;
    param_42 = (_e235 + (_e236 * (_e240 * (1f + (_e241 * _e242)))));
    let _e249 = r_1;
    param_43 = _e249;
    let _e250 = cascadeShadowSoft_u0028_i1_u003b_vf3_u003b_f1_u003b((&param_41), (&param_42), (&param_43));
    s_1 = _e250;
    let _e251 = c_3;
    indexable_4 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
    let _e253 = indexable_4[_e251];
    t_1 = _e253;
    let _e254 = c_3;
    let _e257 = frame.cascadeBlendStarts[_e254];
    start = _e257;
    let _e258 = depth;
    let _e259 = start;
    if (_e258 > _e259) {
        let _e261 = depth;
        let _e262 = start;
        let _e264 = c_3;
        let _e267 = frame.cascadeSplits[_e264];
        let _e268 = start;
        f_2 = ((_e261 - _e262) / (_e267 - _e268));
        let _e271 = c_3;
        let _e273 = count;
        if ((_e271 + 1i) < _e273) {
            let _e275 = c_3;
            param_44 = (_e275 + 1i);
            let _e277 = cascadeFilterRadius_u0028_i1_u003b((&param_44));
            r1_ = _e277;
            let _e278 = s_1;
            let _e279 = c_3;
            let _e281 = (*p_4);
            let _e282 = (*ng_1);
            let _e283 = c_3;
            let _e287 = frame.cascadeNormalOffsets[(_e283 + 1i)];
            let _e288 = r1_;
            let _e289 = grazing;
            param_45 = (_e279 + 1i);
            param_46 = (_e281 + (_e282 * (_e287 * (1f + (_e288 * _e289)))));
            let _e295 = r1_;
            param_47 = _e295;
            let _e296 = cascadeShadowSoft_u0028_i1_u003b_vf3_u003b_f1_u003b((&param_45), (&param_46), (&param_47));
            let _e297 = f_2;
            s_1 = mix(_e278, _e296, _e297);
            let _e299 = t_1;
            let _e300 = c_3;
            indexable_5 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
            let _e303 = indexable_5[(_e300 + 1i)];
            let _e304 = f_2;
            t_1 = mix(_e299, _e303, vec3(_e304));
        } else {
            let _e307 = s_1;
            let _e308 = f_2;
            s_1 = mix(_e307, 1f, _e308);
        }
    }
    let _e312 = frame.shadowAtlas[3u];
    if (_e312 > 0.5f) {
        let _e314 = t_1;
        (*tint) = _e314;
    }
    let _e315 = s_1;
    return _e315;
}

fn graphSurface_u0028_() {
    var a_5: vec4<f32>;
    var b_2: vec4<f32>;
    var c_4: vec4<f32>;
    var d_8: vec4<f32>;
    var e: vec4<f32>;
    var v: vec4<f32>;

    let _e170 = gUV;
    let _e171 = textureSample(baseColorMap, materialSampler, _e170);
    a_5 = _e171;
    let _e172 = gUV;
    let _e173 = textureSample(metallicRoughnessMap, materialSampler, _e172);
    b_2 = _e173;
    let _e174 = gUV;
    let _e175 = textureSample(normalMap, materialSampler, _e174);
    c_4 = _e175;
    let _e176 = gUV;
    let _e177 = textureSample(occlusionMap, materialSampler, _e176);
    d_8 = _e177;
    let _e178 = gUV;
    let _e179 = textureSample(emissiveMap, materialSampler, _e178);
    e = _e179;
    let _e182 = graphValues.values[0i];
    v = _e182;
    let _e183 = a_5;
    let _e185 = gVertexColor;
    let _e188 = v;
    let _e191 = gPosition;
    let _e192 = gNormal;
    let _e194 = gView;
    let _e196 = gTime;
    gBaseColor = (((_e183.xyz * _e185.xyz) * _e188.xyz) + (((_e191 + _e192) + _e194) * _e196));
    let _e200 = a_5[3u];
    let _e202 = v[3u];
    gOpacity = (_e200 * _e202);
    let _e204 = c_4;
    gNormalTS = ((_e204.xyz * 2f) - vec3(1f));
    let _e210 = b_2[2u];
    gMetallic = _e210;
    let _e212 = b_2[1u];
    gRoughness = _e212;
    let _e213 = e;
    gEmissive = _e213.xyz;
    let _e216 = d_8[0u];
    gOcclusion = _e216;
    return;
}

fn decalSpace_u0028_vf3_u003b(p_5: ptr<function, vec3<f32>>) -> vec3<f32> {
    let _e166 = decal.inverseModel;
    let _e167 = (*p_5);
    return (_e166 * vec4<f32>(_e167.x, _e167.y, _e167.z, 1f)).xyz;
}

fn depthPoint_u0028_vi2_u003b_vi2_u003b(t_2: ptr<function, vec2<i32>>, size_2: ptr<function, vec2<i32>>) -> vec3<f32> {
    var z: f32;
    var ndc: vec2<f32>;
    var world: vec4<f32>;

    let _e169 = (*t_2);
    let _e170 = (*size_2);
    (*t_2) = clamp(_e169, vec2<i32>(0i, 0i), (_e170 - vec2(1i)));
    let _e174 = (*t_2);
    let _e175 = textureLoad(sceneDepth, _e174, 0i);
    z = _e175.x;
    let _e178 = (*t_2)[0u];
    let _e182 = (*size_2)[0u];
    let _e188 = (*t_2)[1u];
    let _e192 = (*size_2)[1u];
    ndc = vec2<f32>(((((f32(_e178) + 0.5f) / f32(_e182)) * 2f) - 1f), (1f - (((f32(_e188) + 0.5f) / f32(_e192)) * 2f)));
    let _e199 = decal.inverseViewProj;
    let _e200 = ndc;
    let _e201 = z;
    world = (_e199 * vec4<f32>(_e200.x, _e200.y, _e201, 1f));
    let _e206 = world;
    let _e209 = world[3u];
    return (_e206.xyz / vec3(_e209));
}

fn main_1() {
    var size_3: vec2<i32>;
    var texel_3: vec2<i32>;
    var p_6: vec3<f32>;
    var param_48: vec2<i32>;
    var param_49: vec2<i32>;
    var q_1: vec3<f32>;
    var param_50: vec3<f32>;
    var px: vec3<f32>;
    var param_51: vec2<i32>;
    var param_52: vec2<i32>;
    var mx: vec3<f32>;
    var param_53: vec2<i32>;
    var param_54: vec2<i32>;
    var py: vec3<f32>;
    var param_55: vec2<i32>;
    var param_56: vec2<i32>;
    var my: vec3<f32>;
    var param_57: vec2<i32>;
    var param_58: vec2<i32>;
    var ax: vec3<f32>;
    var bx: vec3<f32>;
    var ay: vec3<f32>;
    var by: vec3<f32>;
    var tx: vec3<f32>;
    var ty: vec3<f32>;
    var v_1: vec3<f32>;
    var n_2: vec3<f32>;
    var local_4: vec3<f32>;
    var uv_5: vec2<f32>;
    var duvdx: vec2<f32>;
    var param_59: vec3<f32>;
    var duvdy: vec2<f32>;
    var param_60: vec3<f32>;
    var albedo: vec3<f32>;
    var alpha: f32;
    var metallic: f32;
    var gt: vec3<f32>;
    var gb: vec3<f32>;
    var m_2: vec3<f32>;
    var roughness_2: f32;
    var a_6: f32;
    var f0_1: vec3<f32>;
    var diffuse: vec3<f32>;
    var l_1: vec3<f32>;
    var h: vec3<f32>;
    var shadow: f32;
    var cascadeTint: vec3<f32>;
    var param_61: vec3<f32>;
    var param_62: vec3<f32>;
    var param_63: vec3<f32>;
    var light: vec3<f32>;
    var NoV_2: f32;
    var NoL_1: f32;
    var NoH_1: f32;
    var VoH_1: f32;
    var F: vec3<f32>;
    var param_64: vec3<f32>;
    var param_65: f32;
    var specular: vec3<f32>;
    var param_66: f32;
    var param_67: f32;
    var param_68: f32;
    var param_69: f32;
    var param_70: f32;
    var color: vec3<f32>;
    var dfg: vec2<f32>;
    var param_71: f32;
    var param_72: f32;
    var irradiance: vec3<f32>;
    var param_73: vec3<f32>;
    var reflected: vec3<f32>;
    var param_74: vec3<f32>;
    var param_75: f32;
    var param_76: f32;
    var param_77: f32;
    var param_78: vec3<f32>;
    var param_79: vec3<f32>;
    var specularAmbient: vec3<f32>;
    var ao: f32;
    var depth_1: f32;
    var tile: vec2<f32>;
    var slice: f32;
    var cluster: u32;
    var cell: u32;
    var first: u32;
    var count_1: u32;
    var i_4: u32;
    var word: u32;
    var li: u32;
    var position_1: vec4<f32>;
    var toLight: vec3<f32>;
    var d2_: f32;
    var x: f32;
    var window: f32;
    var pl: vec3<f32>;
    var lc: vec4<f32>;
    var direction: vec4<f32>;
    var cone: f32;
    var radiance: vec3<f32>;
    var param_80: u32;
    var param_81: vec3<f32>;
    var param_82: vec3<f32>;
    var param_83: vec3<f32>;
    var ph: vec3<f32>;
    var pNoL: f32;
    var pNoH: f32;
    var pF: vec3<f32>;
    var param_84: vec3<f32>;
    var param_85: f32;
    var pSpecular: vec3<f32>;
    var param_86: f32;
    var param_87: f32;
    var param_88: f32;
    var param_89: f32;
    var param_90: f32;
    var dist: f32;
    var fog: f32;
    var phi_2030_: bool;
    var phi_2037_: bool;

    let _e281 = textureDimensions(sceneDepth, 0i);
    size_3 = vec2<i32>(_e281);
    let _e283 = gl_FragCoord_1;
    texel_3 = vec2<i32>(_e283.xy);
    let _e286 = texel_3;
    param_48 = _e286;
    let _e287 = size_3;
    param_49 = _e287;
    let _e288 = depthPoint_u0028_vi2_u003b_vi2_u003b((&param_48), (&param_49));
    p_6 = _e288;
    let _e289 = p_6;
    param_50 = _e289;
    let _e290 = decalSpace_u0028_vf3_u003b((&param_50));
    q_1 = _e290;
    let _e291 = q_1;
    if any((abs(_e291) > vec3<f32>(0.5f, 0.5f, 0.5f))) {
        discard;
    }
    let _e295 = texel_3;
    param_51 = (_e295 + vec2<i32>(1i, 0i));
    let _e297 = size_3;
    param_52 = _e297;
    let _e298 = depthPoint_u0028_vi2_u003b_vi2_u003b((&param_51), (&param_52));
    px = _e298;
    let _e299 = texel_3;
    param_53 = (_e299 - vec2<i32>(1i, 0i));
    let _e301 = size_3;
    param_54 = _e301;
    let _e302 = depthPoint_u0028_vi2_u003b_vi2_u003b((&param_53), (&param_54));
    mx = _e302;
    let _e303 = texel_3;
    param_55 = (_e303 + vec2<i32>(0i, 1i));
    let _e305 = size_3;
    param_56 = _e305;
    let _e306 = depthPoint_u0028_vi2_u003b_vi2_u003b((&param_55), (&param_56));
    py = _e306;
    let _e307 = texel_3;
    param_57 = (_e307 - vec2<i32>(0i, 1i));
    let _e309 = size_3;
    param_58 = _e309;
    let _e310 = depthPoint_u0028_vi2_u003b_vi2_u003b((&param_57), (&param_58));
    my = _e310;
    let _e311 = px;
    let _e312 = p_6;
    ax = (_e311 - _e312);
    let _e314 = p_6;
    let _e315 = mx;
    bx = (_e314 - _e315);
    let _e317 = py;
    let _e318 = p_6;
    ay = (_e317 - _e318);
    let _e320 = p_6;
    let _e321 = my;
    by = (_e320 - _e321);
    let _e323 = ax;
    let _e324 = ax;
    let _e326 = bx;
    let _e327 = bx;
    let _e330 = ax;
    let _e331 = bx;
    tx = select(_e331, _e330, vec3((dot(_e323, _e324) < dot(_e326, _e327))));
    let _e334 = ay;
    let _e335 = ay;
    let _e337 = by;
    let _e338 = by;
    let _e341 = ay;
    let _e342 = by;
    ty = select(_e342, _e341, vec3((dot(_e334, _e335) < dot(_e337, _e338))));
    let _e346 = frame.cameraPos;
    let _e348 = p_6;
    v_1 = (_e346.xyz - _e348);
    let _e350 = tx;
    let _e351 = ty;
    n_2 = cross(_e350, _e351);
    let _e353 = n_2;
    let _e354 = n_2;
    if (dot(_e353, _e354) > 0.00000000000000000001f) {
        let _e357 = n_2;
        local_4 = normalize(_e357);
    } else {
        let _e359 = v_1;
        local_4 = normalize(_e359);
    }
    let _e361 = local_4;
    n_2 = _e361;
    let _e362 = n_2;
    let _e363 = v_1;
    if (dot(_e362, _e363) < 0f) {
        let _e366 = n_2;
        n_2 = -(_e366);
    }
    let _e368 = v_1;
    v_1 = normalize(_e368);
    let _e371 = q_1[0u];
    let _e374 = q_1[1u];
    uv_5 = vec2<f32>((_e371 + 0.5f), (0.5f - _e374));
    let _e377 = p_6;
    let _e378 = tx;
    param_59 = (_e377 + _e378);
    let _e380 = decalSpace_u0028_vf3_u003b((&param_59));
    let _e382 = q_1;
    duvdx = ((_e380.xy - _e382.xy) * vec2<f32>(1f, -1f));
    let _e386 = p_6;
    let _e387 = ty;
    param_60 = (_e386 + _e387);
    let _e389 = decalSpace_u0028_vf3_u003b((&param_60));
    let _e391 = q_1;
    duvdy = ((_e389.xy - _e391.xy) * vec2<f32>(1f, -1f));
    let _e395 = uv_5;
    gUV = _e395;
    let _e396 = p_6;
    gPosition = _e396;
    let _e397 = n_2;
    gNormal = _e397;
    let _e398 = v_1;
    gView = _e398;
    let _e400 = decal.color;
    gVertexColor = _e400;
    let _e403 = graphPush.params[0u];
    gTime = _e403;
    graphSurface_u0028_();
    let _e405 = decal.color;
    let _e407 = gBaseColor;
    albedo = (_e405.xyz * max(_e407, vec3<f32>(0f, 0f, 0f)));
    let _e412 = decal.color[3u];
    let _e413 = gOpacity;
    alpha = (_e412 * clamp(_e413, 0f, 1f));
    let _e416 = gMetallic;
    metallic = clamp(_e416, 0f, 1f);
    let _e420 = decal.model[0];
    let _e422 = n_2;
    let _e423 = n_2;
    let _e426 = decal.model[0];
    gt = (_e420.xyz - (_e422 * dot(_e423, _e426.xyz)));
    let _e433 = decal.model[1];
    let _e435 = n_2;
    let _e436 = n_2;
    let _e439 = decal.model[1];
    gb = (_e433.xyz - (_e435 * dot(_e436, _e439.xyz)));
    let _e444 = gt;
    let _e445 = gt;
    let _e447 = (dot(_e444, _e445) > 0.000000000001f);
    phi_2030_ = _e447;
    if _e447 {
        let _e448 = gb;
        let _e449 = gb;
        phi_2030_ = (dot(_e448, _e449) > 0.000000000001f);
    }
    let _e453 = phi_2030_;
    phi_2037_ = _e453;
    if _e453 {
        let _e454 = gNormalTS;
        let _e455 = gNormalTS;
        phi_2037_ = (dot(_e454, _e455) > 0.000000000001f);
    }
    let _e459 = phi_2037_;
    if _e459 {
        let _e460 = gNormalTS;
        m_2 = normalize(_e460);
        let _e462 = gt;
        let _e465 = m_2[0u];
        let _e467 = gb;
        let _e470 = m_2[1u];
        let _e473 = n_2;
        let _e475 = m_2[2u];
        n_2 = normalize((((normalize(_e462) * _e465) + (normalize(_e467) * _e470)) + (_e473 * _e475)));
        let _e479 = n_2;
        let _e480 = v_1;
        if (dot(_e479, _e480) < 0f) {
            let _e483 = n_2;
            let _e484 = v_1;
            let _e485 = n_2;
            let _e486 = v_1;
            n_2 = normalize((_e483 - (_e484 * (dot(_e485, _e486) - 0.001f))));
        }
    }
    let _e494 = decal.params[2u];
    if (_e494 > 0f) {
        let _e496 = n_2;
        let _e498 = decal.axis;
        let _e504 = decal.params[2u];
        let _e507 = alpha;
        alpha = (_e507 * clamp((dot(_e496, -(_e498.xyz)) / _e504), 0f, 1f));
    }
    let _e509 = alpha;
    if (_e509 <= 0f) {
        discard;
    }
    let _e511 = gRoughness;
    roughness_2 = clamp(_e511, 0.045f, 1f);
    let _e513 = roughness_2;
    let _e514 = roughness_2;
    a_6 = (_e513 * _e514);
    let _e516 = albedo;
    let _e517 = metallic;
    f0_1 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e516, vec3(_e517));
    let _e520 = albedo;
    let _e521 = metallic;
    diffuse = (_e520 * (1f - _e521));
    let _e525 = frame.lightDir;
    l_1 = normalize(_e525.xyz);
    let _e528 = l_1;
    let _e529 = v_1;
    h = normalize((_e528 + _e529));
    shadow = 1f;
    let _e534 = frame.lightColor[3u];
    if (_e534 > 0.5f) {
        let _e536 = p_6;
        param_61 = _e536;
        let _e537 = n_2;
        param_62 = _e537;
        let _e538 = directionalShadow_u0028_vf3_u003b_vf3_u003b_vf3_u003b((&param_61), (&param_62), (&param_63));
        let _e539 = param_63;
        cascadeTint = _e539;
        shadow = _e538;
    }
    let _e541 = frame.lightColor;
    let _e545 = frame.lightDir[3u];
    light = (_e541.xyz * _e545);
    let _e547 = n_2;
    let _e548 = v_1;
    NoV_2 = max(dot(_e547, _e548), 0.0001f);
    let _e551 = n_2;
    let _e552 = l_1;
    NoL_1 = clamp(dot(_e551, _e552), 0f, 1f);
    let _e555 = n_2;
    let _e556 = h;
    NoH_1 = clamp(dot(_e555, _e556), 0f, 1f);
    let _e559 = v_1;
    let _e560 = h;
    VoH_1 = clamp(dot(_e559, _e560), 0f, 1f);
    let _e563 = f0_1;
    param_64 = _e563;
    let _e564 = VoH_1;
    param_65 = _e564;
    let _e565 = fresnelSchlick_u0028_vf3_u003b_f1_u003b((&param_64), (&param_65));
    F = _e565;
    let _e566 = NoH_1;
    param_66 = _e566;
    let _e567 = a_6;
    param_67 = _e567;
    let _e568 = distributionGGX_u0028_f1_u003b_f1_u003b((&param_66), (&param_67));
    let _e569 = NoV_2;
    param_68 = _e569;
    let _e570 = NoL_1;
    param_69 = _e570;
    let _e571 = a_6;
    param_70 = _e571;
    let _e572 = visibilitySmithGGXCorrelated_u0028_f1_u003b_f1_u003b_f1_u003b((&param_68), (&param_69), (&param_70));
    let _e574 = F;
    specular = ((_e574 * (_e568 * _e572)) * 3.1415927f);
    let _e577 = F;
    let _e579 = diffuse;
    let _e581 = specular;
    let _e583 = NoL_1;
    let _e585 = light;
    let _e587 = shadow;
    color = ((((((vec3<f32>(1f, 1f, 1f) - _e577) * _e579) + _e581) * _e583) * _e585) * _e587);
    let _e591 = frame.environment[0u];
    if (_e591 > 0.5f) {
        let _e593 = NoV_2;
        param_71 = _e593;
        let _e594 = roughness_2;
        param_72 = _e594;
        let _e595 = environmentBRDF_u0028_f1_u003b_f1_u003b((&param_71), (&param_72));
        dfg = _e595;
        let _e596 = n_2;
        param_73 = _e596;
        let _e597 = environmentIrradiance_u0028_vf3_u003b((&param_73));
        irradiance = _e597;
        let _e598 = v_1;
        let _e600 = n_2;
        param_74 = reflect(-(_e598), _e600);
        let _e602 = roughness_2;
        param_75 = _e602;
        let _e603 = environmentRadiance_u0028_vf3_u003b_f1_u003b((&param_74), (&param_75));
        reflected = _e603;
    } else {
        let _e604 = NoV_2;
        param_76 = _e604;
        let _e605 = roughness_2;
        param_77 = _e605;
        let _e606 = environmentBRDF_u0028_f1_u003b_f1_u003b((&param_76), (&param_77));
        dfg = _e606;
        let _e607 = n_2;
        param_78 = _e607;
        let _e608 = hemisphere_u0028_vf3_u003b((&param_78));
        irradiance = _e608;
        let _e609 = v_1;
        let _e611 = n_2;
        param_79 = reflect(-(_e609), _e611);
        let _e613 = hemisphere_u0028_vf3_u003b((&param_79));
        let _e614 = irradiance;
        let _e615 = roughness_2;
        reflected = mix(_e613, _e614, vec3(_e615));
    }
    let _e618 = f0_1;
    let _e620 = dfg[0u];
    let _e623 = dfg[1u];
    specularAmbient = ((_e618 * _e620) + vec3(_e623));
    let _e626 = gOcclusion;
    ao = clamp(_e626, 0f, 1f);
    let _e628 = specularAmbient;
    let _e630 = diffuse;
    let _e632 = irradiance;
    let _e634 = specularAmbient;
    let _e635 = reflected;
    let _e638 = ao;
    let _e640 = color;
    color = (_e640 + (((((vec3<f32>(1f, 1f, 1f) - _e628) * _e630) * _e632) + (_e634 * _e635)) * _e638));
    let _e644 = frame.clusterGrid[3u];
    if (_e644 > 0.5f) {
        let _e647 = frame.viewDepth;
        let _e649 = p_6;
        let _e653 = frame.viewDepth[3u];
        depth_1 = (dot(_e647.xyz, _e649) + _e653);
        let _e655 = gl_FragCoord_1;
        let _e658 = frame.clusterScale;
        let _e663 = frame.clusterGrid;
        tile = clamp(floor((_e655.xy * _e658.xy)), vec2<f32>(0f, 0f), (_e663.xy - vec2(1f)));
        let _e668 = depth_1;
        let _e673 = frame.clusterScale[2u];
        let _e677 = frame.clusterScale[3u];
        let _e682 = frame.clusterGrid[2u];
        slice = clamp(floor(((log2(max(_e668, 0.000001f)) * _e673) + _e677)), 0f, (_e682 - 1f));
        let _e685 = slice;
        let _e688 = frame.clusterGrid[1u];
        let _e691 = tile[1u];
        let _e695 = frame.clusterGrid[0u];
        let _e698 = tile[0u];
        cluster = u32(((((_e685 * _e688) + _e691) * _e695) + _e698));
        let _e701 = cluster;
        let _e704 = cluster;
        let _e709 = lightCells.data[(_e701 >> bitcast<u32>(2i))][(_e704 & 3u)];
        cell = _e709;
        let _e710 = cell;
        first = (_e710 & 65535u);
        let _e712 = cell;
        count_1 = (_e712 >> bitcast<u32>(16i));
        let _e715 = first;
        i_4 = _e715;
        loop {
            let _e716 = i_4;
            let _e717 = first;
            let _e718 = count_1;
            if (_e716 < (_e717 + _e718)) {
                let _e721 = i_4;
                word = (_e721 / 3u);
                let _e723 = word;
                let _e726 = word;
                let _e731 = lightIndices.data[(_e723 >> bitcast<u32>(2i))][(_e726 & 3u)];
                let _e732 = i_4;
                let _e733 = word;
                li = ((_e731 >> bitcast<u32>(((_e732 - (_e733 * 3u)) * 10u))) & 1023u);
                let _e740 = li;
                let _e743 = lightPositions.data[_e740];
                position_1 = _e743;
                let _e744 = position_1;
                let _e746 = p_6;
                toLight = (_e744.xyz - _e746);
                let _e748 = toLight;
                let _e749 = toLight;
                d2_ = dot(_e748, _e749);
                let _e751 = d2_;
                let _e753 = position_1[3u];
                x = (_e751 * _e753);
                let _e755 = x;
                let _e756 = x;
                window = clamp((1f - (_e755 * _e756)), 0f, 1f);
                let _e760 = toLight;
                let _e761 = d2_;
                pl = (_e760 * inverseSqrt(max(_e761, 0.00000001f)));
                let _e765 = li;
                let _e768 = lightColors.data[_e765];
                lc = _e768;
                let _e769 = li;
                let _e772 = lightDirections.data[_e769];
                direction = _e772;
                let _e773 = pl;
                let _e775 = direction;
                let _e779 = lc[3u];
                let _e782 = direction[3u];
                cone = clamp(((dot(-(_e773), _e775.xyz) * _e779) + _e782), 0f, 1f);
                let _e785 = lc;
                let _e787 = window;
                let _e788 = window;
                let _e790 = cone;
                let _e792 = cone;
                let _e794 = d2_;
                radiance = (_e785.xyz * ((((_e787 * _e788) * _e790) * _e792) / max(_e794, 0.0001f)));
                let _e798 = li;
                param_80 = _e798;
                let _e799 = p_6;
                param_81 = _e799;
                let _e800 = n_2;
                param_82 = _e800;
                let _e801 = pl;
                param_83 = _e801;
                let _e802 = localShadow_u0028_u1_u003b_vf3_u003b_vf3_u003b_vf3_u003b((&param_80), (&param_81), (&param_82), (&param_83));
                let _e803 = radiance;
                radiance = (_e803 * _e802);
                let _e805 = pl;
                let _e806 = v_1;
                ph = normalize((_e805 + _e806));
                let _e809 = n_2;
                let _e810 = pl;
                pNoL = clamp(dot(_e809, _e810), 0f, 1f);
                let _e813 = n_2;
                let _e814 = ph;
                pNoH = clamp(dot(_e813, _e814), 0f, 1f);
                let _e817 = v_1;
                let _e818 = ph;
                let _e821 = f0_1;
                param_84 = _e821;
                param_85 = clamp(dot(_e817, _e818), 0f, 1f);
                let _e822 = fresnelSchlick_u0028_vf3_u003b_f1_u003b((&param_84), (&param_85));
                pF = _e822;
                let _e823 = pNoH;
                param_86 = _e823;
                let _e824 = a_6;
                param_87 = _e824;
                let _e825 = distributionGGX_u0028_f1_u003b_f1_u003b((&param_86), (&param_87));
                let _e826 = NoV_2;
                param_88 = _e826;
                let _e827 = pNoL;
                param_89 = _e827;
                let _e828 = a_6;
                param_90 = _e828;
                let _e829 = visibilitySmithGGXCorrelated_u0028_f1_u003b_f1_u003b_f1_u003b((&param_88), (&param_89), (&param_90));
                let _e831 = pF;
                pSpecular = ((_e831 * (_e825 * _e829)) * 3.1415927f);
                let _e834 = pF;
                let _e836 = diffuse;
                let _e838 = pSpecular;
                let _e840 = pNoL;
                let _e842 = radiance;
                let _e844 = color;
                color = (_e844 + (((((vec3<f32>(1f, 1f, 1f) - _e834) * _e836) + _e838) * _e840) * _e842));
                continue;
            } else {
                break;
            }
            continuing {
                let _e846 = i_4;
                i_4 = (_e846 + bitcast<u32>(1i));
            }
        }
    }
    let _e849 = albedo;
    let _e852 = decal.params[0u];
    let _e854 = gEmissive;
    let _e857 = color;
    color = (_e857 + ((_e849 * _e852) + max(_e854, vec3<f32>(0f, 0f, 0f))));
    let _e860 = frame.cameraPos;
    let _e862 = p_6;
    dist = length((_e860.xyz - _e862));
    let _e865 = dist;
    let _e869 = frame.fogColor[3u];
    fog = (1f - exp((-(_e865) * _e869)));
    let _e873 = color;
    let _e875 = frame.fogColor;
    let _e877 = fog;
    let _e879 = mix(_e873, _e875.xyz, vec3(_e877));
    let _e880 = alpha;
    outColor = vec4<f32>(_e879.x, _e879.y, _e879.z, _e880);
    return;
}

@fragment 
fn main(@builtin(position) gl_FragCoord: vec4<f32>) -> @location(0) vec4<f32> {
    gl_FragCoord_1 = gl_FragCoord;
    main_1();
    let _e3 = outColor;
    return _e3;
}

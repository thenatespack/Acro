// Generated from mesh_graph.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: e3a7d3c269842196
// glsl-fnv1a64: c60a0588c23b5f97

diagnostic(off, derivative_uniformity);

struct MaterialGraphValues {
    values: array<vec4<f32>>,
}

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
    reflectionViewProj: mat4x4<f32>,
    reflectionPlane: vec4<f32>,
    reflectionParams: vec4<f32>,
    reflectionExtra: vec4<f32>,
    probes: vec4<f32>,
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

struct LightCells {
    data: array<vec4<u32>, 1024>,
}

struct LightIndices {
    data: array<vec4<u32>, 1024>,
}

struct MaterialGraphPush {
    params: vec4<f32>,
}

struct MaterialData {
    baseColor: vec4<f32>,
    params: vec4<f32>,
    uvRow0_: vec4<f32>,
    uvRow1_: vec4<f32>,
    surface: vec4<f32>,
    emissive: vec4<f32>,
    flags: vec4<f32>,
    triplanar: vec4<f32>,
}

struct ProbeData {
    words: array<vec4<u32>>,
}

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @location(1) member_1: vec2<f32>,
}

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
@group(0) @binding(0) 
var<uniform> frame: Frame;
@group(1) @binding(1) 
var shadowMap_sampler: sampler_comparison;
@group(1) @binding(0) 
var shadowMap_image: texture_depth_2d;
var<private> gl_FragCoord_1: vec4<f32>;
@group(2) @binding(14) 
var environmentAtlas: texture_2d<f32>;
@group(2) @binding(15) 
var brdfTable: texture_2d<f32>;
@group(2) @binding(23) 
var brdfSampler: sampler;
@group(2) @binding(3) 
var<uniform> lightPositions: LightPositions;
var<private> vWorldPos_1: vec3<f32>;
@group(2) @binding(4) 
var<uniform> lightColors: LightColors;
@group(2) @binding(5) 
var<uniform> lightDirections: LightDirections;
@group(2) @binding(6) 
var<uniform> lightCells: LightCells;
@group(2) @binding(7) 
var<uniform> lightIndices: LightIndices;
var<private> vUV_1: vec2<f32>;
var<private> vNormal_1: vec3<f32>;
var<private> vColor_1: vec4<f32>;
@group(3) @binding(0) 
var<uniform> graphPush: MaterialGraphPush;
var<private> vTangent_1: vec4<f32>;
@group(2) @binding(2) 
var<uniform> material: MaterialData;
var<private> gl_FrontFacing_1: bool;
var<private> vParams_1: vec4<f32>;
var<private> outColor: vec4<f32>;
var<private> outMotion: vec2<f32>;
var<private> vCurrentClip_1: vec4<f32>;
var<private> vPreviousClip_1: vec4<f32>;
@group(2) @binding(25) 
var<storage> probeData: ProbeData;

fn motionVector_u0028_vf4_u003b_vf4_u003b(current: ptr<function, vec4<f32>>, previous: ptr<function, vec4<f32>>) -> vec2<f32> {
    let _e200 = (*previous)[3u];
    if (_e200 <= 0f) {
        return vec2<f32>(0f, 0f);
    }
    let _e202 = (*previous);
    let _e205 = (*previous)[3u];
    let _e208 = (*current);
    let _e211 = (*current)[3u];
    return (((_e202.xy / vec2(_e205)) - (_e208.xy / vec2(_e211))) * vec2<f32>(0.5f, -0.5f));
}

fn planarReflected_u0028_vf3_u003b_vf3_u003b_vf3_u003b_f1_u003b(fallback: ptr<function, vec3<f32>>, n: ptr<function, vec3<f32>>, ng: ptr<function, vec3<f32>>, roughness: ptr<function, f32>) -> vec3<f32> {
    var pn: vec3<f32>;
    var tolerance: f32;
    var onPlane: f32;
    var facing: f32;
    var glossy: f32;
    var weight: f32;
    var p: vec3<f32>;
    var clip: vec4<f32>;
    var uv: vec2<f32>;
    var radius: f32;
    var sum: vec3<f32>;
    var coverage: f32;
    var i: i32;
    var r: f32;
    var a: f32;
    var tap: vec2<f32>;
    var inside: vec2<f32>;
    var edge: f32;
    var t: vec4<f32>;
    var planar: vec3<f32>;

    let _e222 = frame.reflectionPlane;
    pn = _e222.xyz;
    let _e226 = frame.reflectionExtra[0u];
    tolerance = _e226;
    let _e227 = tolerance;
    let _e229 = tolerance;
    let _e230 = pn;
    let _e231 = vWorldPos_1;
    let _e235 = frame.reflectionPlane[3u];
    onPlane = (1f - smoothstep((_e227 * 0.5f), _e229, abs((dot(_e230, _e231) - _e235))));
    let _e240 = (*ng);
    let _e241 = pn;
    facing = smoothstep(0.5f, 0.9f, dot(_e240, _e241));
    let _e246 = frame.reflectionParams[1u];
    let _e250 = frame.reflectionParams[1u];
    let _e251 = (*roughness);
    glossy = (1f - smoothstep((_e246 * 0.5f), _e250, _e251));
    let _e256 = frame.reflectionParams[0u];
    let _e257 = onPlane;
    let _e259 = facing;
    let _e261 = glossy;
    weight = (((_e256 * _e257) * _e259) * _e261);
    let _e263 = weight;
    if (_e263 <= 0f) {
        let _e265 = (*fallback);
        return _e265;
    }
    let _e266 = vWorldPos_1;
    let _e267 = (*n);
    let _e268 = pn;
    let _e269 = (*n);
    let _e270 = pn;
    let _e276 = frame.reflectionParams[3u];
    p = (_e266 + ((_e267 - (_e268 * dot(_e269, _e270))) * _e276));
    let _e280 = frame.reflectionViewProj;
    let _e281 = p;
    clip = (_e280 * vec4<f32>(_e281.x, _e281.y, _e281.z, 1f));
    let _e288 = clip[0u];
    let _e290 = clip[1u];
    let _e294 = clip[3u];
    uv = (((vec2<f32>(_e288, -(_e290)) / vec2(_e294)) * 0.5f) + vec2(0.5f));
    let _e302 = frame.reflectionParams[2u];
    let _e303 = (*roughness);
    radius = (_e302 * _e303);
    sum = vec3<f32>(0f, 0f, 0f);
    coverage = 0f;
    i = 0i;
    loop {
        let _e305 = i;
        if (_e305 < 12i) {
            let _e307 = i;
            let _e312 = radius;
            r = (sqrt(((f32(_e307) + 0.5f) / 12f)) * _e312);
            let _e314 = i;
            a = (f32(_e314) * 2.3999631f);
            let _e317 = uv;
            let _e318 = a;
            let _e322 = frame.reflectionExtra[1u];
            let _e324 = a;
            let _e327 = r;
            tap = (_e317 + (vec2<f32>((cos(_e318) * _e322), sin(_e324)) * _e327));
            let _e330 = tap;
            let _e331 = tap;
            inside = min(_e330, (vec2(1f) - _e331));
            let _e336 = inside[0u];
            let _e338 = inside[1u];
            edge = smoothstep(0f, 0.04f, min(_e336, _e338));
            let _e341 = tap;
            let _e345 = textureSampleLevel(occlusionMap, materialSampler, clamp(_e341, vec2(0f), vec2(1f)), 0f);
            t = _e345;
            let _e346 = t;
            let _e348 = t;
            let _e354 = edge;
            let _e356 = sum;
            sum = (_e356 + ((_e346.xyz / (vec3(1f) - min(_e348.xyz, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e354));
            let _e359 = t[3u];
            let _e360 = edge;
            let _e362 = coverage;
            coverage = (_e362 + (_e359 * _e360));
            continue;
        } else {
            break;
        }
        continuing {
            let _e364 = i;
            i = (_e364 + 1i);
        }
    }
    let _e366 = sum;
    let _e369 = (*fallback);
    let _e370 = coverage;
    planar = ((_e366 / vec3(12f)) + (_e369 * (1f - (_e370 / 12f))));
    let _e375 = (*fallback);
    let _e376 = planar;
    let _e377 = weight;
    return mix(_e375, _e376, vec3(_e377));
}

fn environmentBRDF_u0028_f1_u003b_f1_u003b(NoV: ptr<function, f32>, roughness_1: ptr<function, f32>) -> vec2<f32> {
    var r_1: vec4<f32>;
    var a004_: f32;

    let _e201 = (*roughness_1);
    r_1 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e201) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
    let _e205 = r_1[0u];
    let _e207 = r_1[0u];
    let _e209 = (*NoV);
    let _e214 = r_1[0u];
    let _e217 = r_1[1u];
    a004_ = ((min((_e205 * _e207), exp2((-9.28f * _e209))) * _e214) + _e217);
    let _e219 = a004_;
    let _e221 = r_1;
    return ((vec2<f32>(-1.04f, 1.04f) * _e219) + _e221.zw);
}

fn sampleEquirect_u0028_t21_u003b_p1_u003b_vi4_u003b_vf2_u003b(image: texture_2d<f32>, s: sampler, region: ptr<function, vec4<i32>>, uv_1: ptr<function, vec2<f32>>) -> vec3<f32> {
    var p_1: vec2<f32>;
    var f: vec2<f32>;
    var t_1: vec2<f32>;
    var x0_: i32;
    var y0_: i32;
    var x1_: i32;
    var local: i32;
    var y1_: i32;
    var a_1: vec3<f32>;
    var b: vec3<f32>;
    var c: vec3<f32>;
    var d: vec3<f32>;

    let _e213 = (*uv_1);
    let _e214 = (*region);
    p_1 = ((_e213 * vec2<f32>(_e214.zw)) - vec2(0.5f));
    let _e220 = p_1;
    f = floor(_e220);
    let _e222 = p_1;
    let _e223 = f;
    t_1 = (_e222 - _e223);
    let _e226 = f[0u];
    x0_ = i32(_e226);
    let _e229 = f[1u];
    y0_ = i32(_e229);
    let _e231 = x0_;
    if (_e231 < 0i) {
        let _e234 = (*region)[2u];
        let _e235 = x0_;
        x0_ = (_e235 + _e234);
    }
    let _e237 = x0_;
    let _e239 = (*region)[2u];
    if (_e237 >= _e239) {
        let _e242 = (*region)[2u];
        let _e243 = x0_;
        x0_ = (_e243 - _e242);
    }
    let _e245 = x0_;
    let _e248 = (*region)[2u];
    if ((_e245 + 1i) == _e248) {
        local = 0i;
    } else {
        let _e250 = x0_;
        local = (_e250 + 1i);
    }
    let _e252 = local;
    x1_ = _e252;
    let _e253 = y0_;
    let _e256 = (*region)[3u];
    y1_ = min((_e253 + 1i), (_e256 - 1i));
    let _e259 = y0_;
    y0_ = max(_e259, 0i);
    let _e261 = (*region);
    let _e263 = x0_;
    let _e264 = y0_;
    let _e267 = textureLoad(image, (_e261.xy + vec2<i32>(_e263, _e264)), 0i);
    a_1 = _e267.xyz;
    let _e269 = (*region);
    let _e271 = x1_;
    let _e272 = y0_;
    let _e275 = textureLoad(image, (_e269.xy + vec2<i32>(_e271, _e272)), 0i);
    b = _e275.xyz;
    let _e277 = (*region);
    let _e279 = x0_;
    let _e280 = y1_;
    let _e283 = textureLoad(image, (_e277.xy + vec2<i32>(_e279, _e280)), 0i);
    c = _e283.xyz;
    let _e285 = (*region);
    let _e287 = x1_;
    let _e288 = y1_;
    let _e291 = textureLoad(image, (_e285.xy + vec2<i32>(_e287, _e288)), 0i);
    d = _e291.xyz;
    let _e293 = a_1;
    let _e294 = b;
    let _e296 = t_1[0u];
    let _e299 = c;
    let _e300 = d;
    let _e302 = t_1[0u];
    let _e306 = t_1[1u];
    return mix(mix(_e293, _e294, vec3(_e296)), mix(_e299, _e300, vec3(_e302)), vec3(_e306));
}

fn equirectUV_u0028_vf3_u003b(d_1: ptr<function, vec3<f32>>) -> vec2<f32> {
    let _e199 = (*d_1)[0u];
    let _e201 = (*d_1)[2u];
    let _e207 = (*d_1)[1u];
    return vec2<f32>(((atan2(_e199, -(_e201)) * 0.15915494f) + 0.5f), (acos(clamp(_e207, -1f, 1f)) * 0.31830987f));
}

fn environmentDirection_u0028_vf3_u003b_vf2_u003b(d_2: ptr<function, vec3<f32>>, cs: ptr<function, vec2<f32>>) -> vec3<f32> {
    let _e200 = (*cs)[0u];
    let _e202 = (*d_2)[0u];
    let _e205 = (*cs)[1u];
    let _e207 = (*d_2)[2u];
    let _e211 = (*d_2)[1u];
    let _e213 = (*cs)[1u];
    let _e215 = (*d_2)[0u];
    let _e218 = (*cs)[0u];
    let _e220 = (*d_2)[2u];
    return vec3<f32>(((_e200 * _e202) - (_e205 * _e207)), _e211, ((_e213 * _e215) + (_e218 * _e220)));
}

fn environmentRadiance_u0028_vf3_u003b_f1_u003b(d_3: ptr<function, vec3<f32>>, roughness_2: ptr<function, f32>) -> vec3<f32> {
    var uv_2: vec2<f32>;
    var param: vec3<f32>;
    var param_1: vec2<f32>;
    var param_2: vec3<f32>;
    var level: f32;
    var i_1: i32;
    var a_2: vec3<f32>;
    var param_3: vec4<i32>;
    var indexable: array<vec4<i32>, 6>;
    var param_4: vec2<f32>;
    var b_1: vec3<f32>;
    var param_5: vec4<i32>;
    var indexable_1: array<vec4<i32>, 6>;
    var param_6: vec2<f32>;

    let _e213 = (*d_3);
    param = _e213;
    let _e215 = frame.environment;
    param_1 = _e215.zw;
    let _e217 = environmentDirection_u0028_vf3_u003b_vf2_u003b((&param), (&param_1));
    param_2 = _e217;
    let _e218 = equirectUV_u0028_vf3_u003b((&param_2));
    uv_2 = _e218;
    let _e219 = (*roughness_2);
    level = (_e219 * 5f);
    let _e221 = level;
    i_1 = min(i32(_e221), 4i);
    let _e224 = i_1;
    indexable = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
    let _e226 = indexable[_e224];
    param_3 = _e226;
    let _e227 = uv_2;
    param_4 = _e227;
    let _e228 = sampleEquirect_u0028_t21_u003b_p1_u003b_vi4_u003b_vf2_u003b(environmentAtlas, materialSampler, (&param_3), (&param_4));
    a_2 = _e228;
    let _e229 = i_1;
    indexable_1 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
    let _e232 = indexable_1[(_e229 + 1i)];
    param_5 = _e232;
    let _e233 = uv_2;
    param_6 = _e233;
    let _e234 = sampleEquirect_u0028_t21_u003b_p1_u003b_vi4_u003b_vf2_u003b(environmentAtlas, materialSampler, (&param_5), (&param_6));
    b_1 = _e234;
    let _e235 = a_2;
    let _e236 = b_1;
    let _e237 = level;
    let _e238 = i_1;
    let _e245 = frame.environment[1u];
    return (mix(_e235, _e236, vec3((_e237 - f32(_e238)))) * _e245);
}

fn environmentBRDFTable_u0028_f1_u003b_f1_u003b(NoV_1: ptr<function, f32>, roughness_3: ptr<function, f32>) -> vec2<f32> {
    var uv_3: vec2<f32>;

    let _e200 = (*NoV_1);
    let _e201 = (*roughness_3);
    uv_3 = (((vec2<f32>(_e200, _e201) * 31f) + vec2(0.5f)) / vec2(32f));
    let _e208 = uv_3;
    let _e209 = textureSample(brdfTable, brdfSampler, _e208);
    return _e209.xy;
}

fn visibilitySmithGGXCorrelated_u0028_f1_u003b_f1_u003b_f1_u003b(NoV_2: ptr<function, f32>, NoL: ptr<function, f32>, a_3: ptr<function, f32>) -> f32 {
    var a2_: f32;
    var ggxV: f32;
    var ggxL: f32;

    let _e203 = (*a_3);
    let _e204 = (*a_3);
    a2_ = (_e203 * _e204);
    let _e206 = (*NoL);
    let _e207 = (*NoV_2);
    let _e208 = (*NoV_2);
    let _e210 = a2_;
    let _e213 = a2_;
    ggxV = (_e206 * sqrt((((_e207 * _e208) * (1f - _e210)) + _e213)));
    let _e217 = (*NoV_2);
    let _e218 = (*NoL);
    let _e219 = (*NoL);
    let _e221 = a2_;
    let _e224 = a2_;
    ggxL = (_e217 * sqrt((((_e218 * _e219) * (1f - _e221)) + _e224)));
    let _e228 = ggxV;
    let _e229 = ggxL;
    return (0.5f / max((_e228 + _e229), 0.00001f));
}

fn distributionGGX_u0028_f1_u003b_f1_u003b(NoH: ptr<function, f32>, a_4: ptr<function, f32>) -> f32 {
    var a2_1: f32;
    var d_4: f32;

    let _e201 = (*a_4);
    let _e202 = (*a_4);
    a2_1 = (_e201 * _e202);
    let _e204 = (*NoH);
    let _e205 = (*NoH);
    let _e207 = a2_1;
    d_4 = (((_e204 * _e205) * (_e207 - 1f)) + 1f);
    let _e211 = a2_1;
    let _e212 = d_4;
    let _e214 = d_4;
    return (_e211 / ((3.1415927f * _e212) * _e214));
}

fn fresnelSchlick_u0028_vf3_u003b_f1_u003b(f0_: ptr<function, vec3<f32>>, VoH: ptr<function, f32>) -> vec3<f32> {
    var f_1: f32;

    let _e200 = (*VoH);
    f_1 = pow((1f - _e200), 5f);
    let _e203 = (*f0_);
    let _e204 = (*f0_);
    let _e206 = f_1;
    return (_e203 + ((vec3<f32>(1f, 1f, 1f) - _e204) * _e206));
}

fn shadowPCF_u0028_vf2_u003b_f1_u003b_vf4_u003b(uv_4: ptr<function, vec2<f32>>, ref_: ptr<function, f32>, bounds: ptr<function, vec4<f32>>) -> f32 {
    var texel: vec2<f32>;
    var radius_1: i32;
    var p_2: vec2<f32>;
    var base: vec2<f32>;
    var st: vec2<f32>;
    var w: array<vec2<f32>, 3>;
    var o: array<vec2<f32>, 3>;
    var n_1: i32;
    var norm: f32;
    var sum_1: f32;
    var j: i32;
    var i_2: i32;
    var tap_1: vec2<f32>;

    let _e214 = frame.shadowAtlas;
    texel = _e214.xy;
    let _e218 = frame.shadowAtlas[2u];
    radius_1 = i32(_e218);
    let _e220 = radius_1;
    if (_e220 <= 0i) {
        let _e222 = (*uv_4);
        let _e223 = (*bounds);
        let _e225 = (*bounds);
        let _e227 = clamp(_e222, _e223.xy, _e225.zw);
        let _e228 = (*ref_);
        let _e231 = vec3<f32>(_e227.x, _e227.y, _e228);
        let _e234 = textureSampleCompare(shadowMap_image, shadowMap_sampler, _e231.xy, _e231.z);
        return _e234;
    }
    let _e235 = (*uv_4);
    let _e236 = texel;
    p_2 = (_e235 / _e236);
    let _e238 = p_2;
    base = floor((_e238 + vec2(0.5f)));
    let _e242 = p_2;
    let _e245 = base;
    st = ((_e242 + vec2(0.5f)) - _e245);
    let _e247 = base;
    let _e250 = texel;
    base = ((_e247 - vec2(0.5f)) * _e250);
    let _e252 = radius_1;
    if (_e252 == 1i) {
        let _e254 = st;
        w[0i] = (vec2(3f) - (_e254 * 2f));
        let _e259 = st;
        w[1i] = (vec2(1f) + (_e259 * 2f));
        let _e264 = st;
        let _e268 = w[0i];
        o[0i] = (((vec2(2f) - _e264) / _e268) - vec2(1f));
        let _e273 = st;
        let _e275 = w[1i];
        o[1i] = ((_e273 / _e275) + vec2(1f));
        n_1 = 2i;
        norm = 0.0625f;
    } else {
        let _e280 = st;
        w[0i] = (vec2(4f) - (_e280 * 3f));
        w[1i] = vec2<f32>(7f, 7f);
        let _e286 = st;
        w[2i] = (vec2(1f) + (_e286 * 3f));
        let _e291 = st;
        let _e296 = w[0i];
        o[0i] = (((vec2(3f) - (_e291 * 2f)) / _e296) - vec2(2f));
        let _e301 = st;
        let _e305 = w[1i];
        o[1i] = ((vec2(3f) + _e301) / _e305);
        let _e308 = st;
        let _e310 = w[2i];
        o[2i] = ((_e308 / _e310) + vec2(2f));
        n_1 = 3i;
        norm = 0.0069444445f;
    }
    sum_1 = 0f;
    j = 0i;
    loop {
        let _e315 = j;
        let _e316 = n_1;
        if (_e315 < _e316) {
            i_2 = 0i;
            loop {
                let _e318 = i_2;
                let _e319 = n_1;
                if (_e318 < _e319) {
                    let _e321 = base;
                    let _e322 = i_2;
                    let _e325 = o[_e322][0u];
                    let _e326 = j;
                    let _e329 = o[_e326][1u];
                    let _e331 = texel;
                    let _e334 = (*bounds);
                    let _e336 = (*bounds);
                    tap_1 = clamp((_e321 + (vec2<f32>(_e325, _e329) * _e331)), _e334.xy, _e336.zw);
                    let _e339 = i_2;
                    let _e342 = w[_e339][0u];
                    let _e343 = j;
                    let _e346 = w[_e343][1u];
                    let _e348 = tap_1;
                    let _e349 = (*ref_);
                    let _e352 = vec3<f32>(_e348.x, _e348.y, _e349);
                    let _e355 = textureSampleCompare(shadowMap_image, shadowMap_sampler, _e352.xy, _e352.z);
                    let _e357 = sum_1;
                    sum_1 = (_e357 + ((_e342 * _e346) * _e355));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e359 = i_2;
                    i_2 = (_e359 + 1i);
                }
            }
            continue;
        } else {
            break;
        }
        continuing {
            let _e361 = j;
            j = (_e361 + 1i);
        }
    }
    let _e363 = sum_1;
    let _e364 = norm;
    return (_e363 * _e364);
}

fn shadowNoise_u0028_() -> f32 {
    let _e197 = gl_FragCoord_1;
    return fract((52.982918f * fract(dot(_e197.xy, vec2<f32>(0.06711056f, 0.00583715f)))));
}

fn shadowDisk_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b_i1_u003b(uv_5: ptr<function, vec2<f32>>, ref_1: ptr<function, f32>, bounds_1: ptr<function, vec4<f32>>, radius_2: ptr<function, f32>, taps: ptr<function, i32>) -> f32 {
    var scale: vec2<f32>;
    var angle: f32;
    var rot: vec2<f32>;
    var inv: f32;
    var sum_2: f32;
    var total: f32;
    var i_3: i32;
    var r2_: f32;
    var o_1: vec2<f32>;
    var w_1: f32;
    var tap_2: vec2<f32>;

    let _e214 = frame.shadowAtlas;
    let _e216 = (*radius_2);
    scale = (_e214.xy * _e216);
    let _e218 = shadowNoise_u0028_();
    angle = (_e218 * 6.2831855f);
    let _e220 = angle;
    let _e222 = angle;
    rot = vec2<f32>(cos(_e220), sin(_e222));
    let _e225 = (*taps);
    inv = (1f / f32(_e225));
    sum_2 = 0f;
    total = 0f;
    i_3 = 0i;
    loop {
        let _e228 = i_3;
        let _e229 = (*taps);
        if (_e228 < _e229) {
            let _e231 = i_3;
            let _e234 = inv;
            r2_ = ((f32(_e231) + 0.5f) * _e234);
            let _e236 = rot;
            let _e237 = r2_;
            o_1 = (_e236 * sqrt(_e237));
            let _e240 = r2_;
            w_1 = (1f - (0.5f * _e240));
            let _e243 = (*uv_5);
            let _e244 = o_1;
            let _e245 = scale;
            let _e248 = (*bounds_1);
            let _e250 = (*bounds_1);
            tap_2 = clamp((_e243 + (_e244 * _e245)), _e248.xy, _e250.zw);
            let _e253 = w_1;
            let _e254 = tap_2;
            let _e255 = (*ref_1);
            let _e258 = vec3<f32>(_e254.x, _e254.y, _e255);
            let _e261 = textureSampleCompare(shadowMap_image, shadowMap_sampler, _e258.xy, _e258.z);
            let _e263 = sum_2;
            sum_2 = (_e263 + (_e253 * _e261));
            let _e265 = w_1;
            let _e266 = total;
            total = (_e266 + _e265);
            let _e269 = rot[0u];
            let _e272 = rot[1u];
            let _e276 = rot[0u];
            let _e279 = rot[1u];
            rot = vec2<f32>(((_e269 * -0.7373688f) - (_e272 * 0.6754903f)), ((_e276 * 0.6754903f) + (_e279 * -0.7373688f)));
            continue;
        } else {
            break;
        }
        continuing {
            let _e283 = i_3;
            i_3 = (_e283 + 1i);
        }
    }
    let _e285 = sum_2;
    let _e286 = total;
    return (_e285 / _e286);
}

fn shadowFilter_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b(uv_6: ptr<function, vec2<f32>>, ref_2: ptr<function, f32>, bounds_2: ptr<function, vec4<f32>>, radius_3: ptr<function, f32>) -> f32 {
    var taps_1: i32;
    var param_7: vec2<f32>;
    var param_8: f32;
    var param_9: vec4<f32>;
    var param_10: f32;
    var param_11: i32;
    var param_12: vec2<f32>;
    var param_13: f32;
    var param_14: vec4<f32>;

    let _e212 = frame.shadowLocal[2u];
    taps_1 = i32(_e212);
    let _e214 = taps_1;
    if (_e214 > 0i) {
        let _e216 = (*uv_6);
        param_7 = _e216;
        let _e217 = (*ref_2);
        param_8 = _e217;
        let _e218 = (*bounds_2);
        param_9 = _e218;
        let _e219 = (*radius_3);
        param_10 = _e219;
        let _e220 = taps_1;
        param_11 = _e220;
        let _e221 = shadowDisk_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b_i1_u003b((&param_7), (&param_8), (&param_9), (&param_10), (&param_11));
        return _e221;
    }
    let _e222 = (*uv_6);
    param_12 = _e222;
    let _e223 = (*ref_2);
    param_13 = _e223;
    let _e224 = (*bounds_2);
    param_14 = _e224;
    let _e225 = shadowPCF_u0028_vf2_u003b_f1_u003b_vf4_u003b((&param_12), (&param_13), (&param_14));
    return _e225;
}

fn tileBounds_u0028_vf2_u003b_vf2_u003b(origin: ptr<function, vec2<f32>>, size: ptr<function, vec2<f32>>) -> vec4<f32> {
    var halfTexel: vec2<f32>;

    let _e201 = frame.shadowAtlas;
    halfTexel = (_e201.xy * 0.5f);
    let _e204 = (*origin);
    let _e205 = halfTexel;
    let _e206 = (_e204 + _e205);
    let _e207 = (*origin);
    let _e208 = (*size);
    let _e210 = halfTexel;
    let _e211 = ((_e207 + _e208) - _e210);
    return vec4<f32>(_e206.x, _e206.y, _e211.x, _e211.y);
}

fn tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b(local_1: ptr<function, vec2<f32>>, ref_3: ptr<function, f32>, origin_1: ptr<function, vec2<f32>>, size_1: ptr<function, vec2<f32>>, radius_4: ptr<function, f32>) -> f32 {
    var param_15: vec2<f32>;
    var param_16: vec2<f32>;
    var param_17: vec2<f32>;
    var param_18: f32;
    var param_19: vec4<f32>;
    var param_20: f32;

    let _e208 = (*origin_1);
    let _e209 = (*local_1);
    let _e210 = (*size_1);
    let _e213 = (*origin_1);
    param_15 = _e213;
    let _e214 = (*size_1);
    param_16 = _e214;
    let _e215 = tileBounds_u0028_vf2_u003b_vf2_u003b((&param_15), (&param_16));
    param_17 = (_e208 + (_e209 * _e210));
    let _e216 = (*ref_3);
    param_18 = _e216;
    param_19 = _e215;
    let _e217 = (*radius_4);
    param_20 = _e217;
    let _e218 = shadowFilter_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b((&param_17), (&param_18), (&param_19), (&param_20));
    return _e218;
}

fn localShadow_u0028_u1_u003b_vf3_u003b_vf3_u003b_vf3_u003b(index: ptr<function, u32>, p_3: ptr<function, vec3<f32>>, ng_1: ptr<function, vec3<f32>>, l: ptr<function, vec3<f32>>) -> f32 {
    var spots: u32;
    var params: vec4<f32>;
    var clip0_: vec4<f32>;
    var texel_1: f32;
    var q: vec3<f32>;
    var clip_1: vec4<f32>;
    var local_2: vec3<f32>;
    var param_21: vec2<f32>;
    var param_22: f32;
    var param_23: vec2<f32>;
    var param_24: vec2<f32>;
    var param_25: f32;
    var point: u32;
    var position: vec4<f32>;
    var params_1: vec4<f32>;
    var texel_2: f32;
    var d_5: vec3<f32>;
    var a_5: vec3<f32>;
    var face: i32;
    var m: f32;
    var st_1: vec2<f32>;
    var indexable_2: array<vec3<f32>, 6>;
    var indexable_3: array<vec3<f32>, 6>;
    var ref_4: f32;
    var origin_2: vec2<f32>;
    var param_26: vec2<f32>;
    var param_27: f32;
    var param_28: vec2<f32>;
    var param_29: vec2<f32>;
    var param_30: f32;
    var phi_1064_: bool;
    var phi_1071_: bool;
    var phi_1078_: bool;
    var phi_1085_: bool;
    var phi_1172_: bool;

    let _e233 = frame.shadowInfo[2u];
    spots = u32(_e233);
    let _e235 = (*index);
    let _e236 = spots;
    if (_e235 < _e236) {
        let _e238 = (*index);
        let _e241 = frame.spotShadowParams[_e238];
        params = _e241;
        let _e242 = (*index);
        let _e245 = frame.spotShadowMatrices[_e242];
        let _e246 = (*p_3);
        clip0_ = (_e245 * vec4<f32>(_e246.x, _e246.y, _e246.z, 1f));
        let _e253 = params[2u];
        let _e255 = clip0_[3u];
        texel_1 = (_e253 * max(_e255, 0f));
        let _e258 = (*p_3);
        let _e259 = (*ng_1);
        let _e260 = texel_1;
        let _e263 = frame.shadowLocal[0u];
        let _e267 = (*l);
        let _e268 = texel_1;
        let _e271 = frame.shadowLocal[1u];
        q = ((_e258 + (_e259 * (_e260 * _e263))) + (_e267 * (_e268 * _e271)));
        let _e275 = (*index);
        let _e278 = frame.spotShadowMatrices[_e275];
        let _e279 = q;
        clip_1 = (_e278 * vec4<f32>(_e279.x, _e279.y, _e279.z, 1f));
        let _e286 = clip_1[3u];
        if (_e286 <= 0f) {
            return 1f;
        }
        let _e288 = clip_1;
        let _e291 = clip_1[3u];
        local_2 = (_e288.xyz / vec3(_e291));
        let _e295 = local_2[0u];
        let _e296 = (_e295 < 0f);
        phi_1064_ = _e296;
        if !(_e296) {
            let _e299 = local_2[0u];
            phi_1064_ = (_e299 > 1f);
        }
        let _e302 = phi_1064_;
        phi_1071_ = _e302;
        if !(_e302) {
            let _e305 = local_2[1u];
            phi_1071_ = (_e305 < 0f);
        }
        let _e308 = phi_1071_;
        phi_1078_ = _e308;
        if !(_e308) {
            let _e311 = local_2[1u];
            phi_1078_ = (_e311 > 1f);
        }
        let _e314 = phi_1078_;
        phi_1085_ = _e314;
        if !(_e314) {
            let _e317 = local_2[2u];
            phi_1085_ = (_e317 > 1f);
        }
        let _e320 = phi_1085_;
        if _e320 {
            return 1f;
        }
        let _e321 = local_2;
        param_21 = _e321.xy;
        let _e324 = local_2[2u];
        param_22 = _e324;
        let _e325 = params;
        param_23 = _e325.xy;
        let _e328 = frame.shadowTiles;
        param_24 = _e328.zw;
        let _e332 = frame.shadowLocal[3u];
        param_25 = _e332;
        let _e333 = tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b((&param_21), (&param_22), (&param_23), (&param_24), (&param_25));
        return _e333;
    }
    let _e334 = (*index);
    let _e335 = spots;
    point = (_e334 - _e335);
    let _e337 = point;
    let _e340 = frame.shadowInfo[3u];
    if (_e337 >= u32(_e340)) {
        return 1f;
    }
    let _e343 = point;
    let _e346 = frame.pointShadowPositions[_e343];
    position = _e346;
    let _e347 = point;
    let _e350 = frame.pointShadowParams[_e347];
    params_1 = _e350;
    let _e352 = position[3u];
    let _e353 = (*p_3);
    let _e354 = position;
    texel_2 = (_e352 * length((_e353 - _e354.xyz)));
    let _e359 = (*p_3);
    let _e360 = (*ng_1);
    let _e361 = texel_2;
    let _e364 = frame.shadowLocal[0u];
    let _e368 = (*l);
    let _e369 = texel_2;
    let _e372 = frame.shadowLocal[1u];
    let _e376 = position;
    d_5 = (((_e359 + (_e360 * (_e361 * _e364))) + (_e368 * (_e369 * _e372))) - _e376.xyz);
    let _e379 = d_5;
    a_5 = abs(_e379);
    let _e382 = a_5[0u];
    let _e384 = a_5[1u];
    let _e385 = (_e382 >= _e384);
    phi_1172_ = _e385;
    if _e385 {
        let _e387 = a_5[0u];
        let _e389 = a_5[2u];
        phi_1172_ = (_e387 >= _e389);
    }
    let _e392 = phi_1172_;
    if _e392 {
        let _e394 = d_5[0u];
        face = select(1i, 0i, (_e394 > 0f));
        let _e398 = a_5[0u];
        m = _e398;
    } else {
        let _e400 = a_5[1u];
        let _e402 = a_5[2u];
        if (_e400 >= _e402) {
            let _e405 = d_5[1u];
            face = select(3i, 2i, (_e405 > 0f));
            let _e409 = a_5[1u];
            m = _e409;
        } else {
            let _e411 = d_5[2u];
            face = select(5i, 4i, (_e411 > 0f));
            let _e415 = a_5[2u];
            m = _e415;
        }
    }
    let _e416 = m;
    if (_e416 <= 0f) {
        return 1f;
    }
    let _e418 = d_5;
    let _e419 = face;
    indexable_2 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
    let _e421 = indexable_2[_e419];
    let _e423 = d_5;
    let _e424 = face;
    indexable_3 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
    let _e426 = indexable_3[_e424];
    let _e429 = m;
    let _e432 = frame.shadowFaces[2u];
    st_1 = (vec2<f32>(dot(_e418, _e421), dot(_e423, _e426)) / vec2((_e429 * _e432)));
    let _e437 = params_1[2u];
    let _e439 = params_1[3u];
    let _e440 = m;
    ref_4 = (_e437 + (_e439 / _e440));
    let _e443 = ref_4;
    if (_e443 > 1f) {
        return 1f;
    }
    let _e445 = params_1;
    let _e447 = face;
    let _e456 = face;
    let _e461 = frame.shadowFaces;
    origin_2 = (_e445.xy + (vec2<f32>(f32((_e447 - (i32(floor((f32(_e447) / f32(3i)))) * 3i))), f32((_e456 / 3i))) * _e461.xy));
    let _e466 = st_1[0u];
    let _e470 = st_1[1u];
    param_26 = vec2<f32>((0.5f + (0.5f * _e466)), (0.5f - (0.5f * _e470)));
    let _e474 = ref_4;
    param_27 = _e474;
    let _e475 = origin_2;
    param_28 = _e475;
    let _e477 = frame.shadowFaces;
    param_29 = _e477.xy;
    let _e481 = frame.shadowLocal[3u];
    param_30 = _e481;
    let _e482 = tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b((&param_26), (&param_27), (&param_28), (&param_29), (&param_30));
    return _e482;
}

fn punctualRadiance_u0028_u1_u003b_vf3_u003b(i_4: ptr<function, u32>, l_1: ptr<function, vec3<f32>>) -> vec3<f32> {
    var position_1: vec4<f32>;
    var toLight: vec3<f32>;
    var d2_: f32;
    var x: f32;
    var window: f32;
    var color: vec4<f32>;
    var direction: vec4<f32>;
    var cone: f32;

    let _e207 = (*i_4);
    let _e210 = lightPositions.data[_e207];
    position_1 = _e210;
    let _e211 = position_1;
    let _e213 = vWorldPos_1;
    toLight = (_e211.xyz - _e213);
    let _e215 = toLight;
    let _e216 = toLight;
    d2_ = dot(_e215, _e216);
    let _e218 = d2_;
    let _e220 = position_1[3u];
    x = (_e218 * _e220);
    let _e222 = x;
    let _e223 = x;
    window = clamp((1f - (_e222 * _e223)), 0f, 1f);
    let _e227 = toLight;
    let _e228 = d2_;
    (*l_1) = (_e227 * inverseSqrt(max(_e228, 0.00000001f)));
    let _e232 = (*i_4);
    let _e235 = lightColors.data[_e232];
    color = _e235;
    let _e236 = (*i_4);
    let _e239 = lightDirections.data[_e236];
    direction = _e239;
    let _e240 = (*l_1);
    let _e242 = direction;
    let _e246 = color[3u];
    let _e249 = direction[3u];
    cone = clamp(((dot(-(_e240), _e242.xyz) * _e246) + _e249), 0f, 1f);
    let _e252 = color;
    let _e254 = window;
    let _e255 = window;
    let _e257 = cone;
    let _e259 = cone;
    let _e261 = d2_;
    return (_e252.xyz * ((((_e254 * _e255) * _e257) * _e259) / max(_e261, 0.0001f)));
}

fn lightIndex_u0028_u1_u003b(i_5: ptr<function, u32>) -> u32 {
    var word: u32;

    let _e199 = (*i_5);
    word = (_e199 / 3u);
    let _e201 = word;
    let _e204 = word;
    let _e209 = lightIndices.data[(_e201 >> bitcast<u32>(2i))][(_e204 & 3u)];
    let _e210 = (*i_5);
    let _e211 = word;
    return ((_e209 >> bitcast<u32>(((_e210 - (_e211 * 3u)) * 10u))) & 1023u);
}

fn clusterLights_u0028_() -> vec2<u32> {
    var depth: f32;
    var tile: vec2<f32>;
    var slice: f32;
    var cluster: u32;
    var cell: u32;

    let _e203 = frame.viewDepth;
    let _e205 = vWorldPos_1;
    let _e209 = frame.viewDepth[3u];
    depth = (dot(_e203.xyz, _e205) + _e209);
    let _e211 = gl_FragCoord_1;
    let _e214 = frame.clusterScale;
    let _e219 = frame.clusterGrid;
    tile = clamp(floor((_e211.xy * _e214.xy)), vec2<f32>(0f, 0f), (_e219.xy - vec2(1f)));
    let _e224 = depth;
    let _e229 = frame.clusterScale[2u];
    let _e233 = frame.clusterScale[3u];
    let _e238 = frame.clusterGrid[2u];
    slice = clamp(floor(((log2(max(_e224, 0.000001f)) * _e229) + _e233)), 0f, (_e238 - 1f));
    let _e241 = slice;
    let _e244 = frame.clusterGrid[1u];
    let _e247 = tile[1u];
    let _e251 = frame.clusterGrid[0u];
    let _e254 = tile[0u];
    cluster = u32(((((_e241 * _e244) + _e247) * _e251) + _e254));
    let _e257 = cluster;
    let _e260 = cluster;
    let _e265 = lightCells.data[(_e257 >> bitcast<u32>(2i))][(_e260 & 3u)];
    cell = _e265;
    let _e266 = cell;
    let _e268 = cell;
    return vec2<u32>((_e266 & 65535u), (_e268 >> bitcast<u32>(16i)));
}

fn hemisphere_u0028_vf3_u003b(d_6: ptr<function, vec3<f32>>) -> vec3<f32> {
    let _e199 = frame.groundColor;
    let _e202 = frame.skyColor;
    let _e205 = (*d_6)[1u];
    let _e212 = frame.skyColor[3u];
    return (mix(_e199.xyz, _e202.xyz, vec3(((_e205 * 0.5f) + 0.5f))) * _e212);
}

fn shBasis_u0028_vf3_u003b_f1_u005b_9_u005d_u003b(d_7: ptr<function, vec3<f32>>, y: ptr<function, array<f32, 9>>) {
    (*y)[0i] = 0.282095f;
    let _e201 = (*d_7)[1u];
    (*y)[1i] = (0.488603f * _e201);
    let _e205 = (*d_7)[2u];
    (*y)[2i] = (0.488603f * _e205);
    let _e209 = (*d_7)[0u];
    (*y)[3i] = (0.488603f * _e209);
    let _e213 = (*d_7)[0u];
    let _e216 = (*d_7)[1u];
    (*y)[4i] = ((1.092548f * _e213) * _e216);
    let _e220 = (*d_7)[1u];
    let _e223 = (*d_7)[2u];
    (*y)[5i] = ((1.092548f * _e220) * _e223);
    let _e227 = (*d_7)[2u];
    let _e230 = (*d_7)[2u];
    (*y)[6i] = (0.315392f * (((3f * _e227) * _e230) - 1f));
    let _e236 = (*d_7)[0u];
    let _e239 = (*d_7)[2u];
    (*y)[7i] = ((1.092548f * _e236) * _e239);
    let _e243 = (*d_7)[0u];
    let _e245 = (*d_7)[0u];
    let _e248 = (*d_7)[1u];
    let _e250 = (*d_7)[1u];
    (*y)[8i] = (0.546274f * ((_e243 * _e245) - (_e248 * _e250)));
    return;
}

fn environmentIrradiance_u0028_vf3_u003b(n_2: ptr<function, vec3<f32>>) -> vec3<f32> {
    var param_31: vec3<f32>;
    var param_32: vec2<f32>;
    var y_1: array<f32, 9>;
    var param_33: vec3<f32>;
    var param_34: array<f32, 9>;
    var sum_3: vec3<f32>;
    var i_6: i32;

    let _e205 = (*n_2);
    param_31 = _e205;
    let _e207 = frame.environment;
    param_32 = _e207.zw;
    let _e209 = environmentDirection_u0028_vf3_u003b_vf2_u003b((&param_31), (&param_32));
    param_33 = _e209;
    shBasis_u0028_vf3_u003b_f1_u005b_9_u005d_u003b((&param_33), (&param_34));
    let _e210 = param_34;
    y_1 = _e210;
    sum_3 = vec3<f32>(0f, 0f, 0f);
    i_6 = 0i;
    loop {
        let _e211 = i_6;
        if (_e211 < 9i) {
            let _e213 = i_6;
            let _e216 = textureLoad(environmentAtlas, (vec2<i32>(496i, 256i) + vec2<i32>(_e213, 0i)), 0i);
            let _e218 = i_6;
            let _e220 = y_1[_e218];
            let _e222 = sum_3;
            sum_3 = (_e222 + (_e216.xyz * _e220));
            continue;
        } else {
            break;
        }
        continuing {
            let _e224 = i_6;
            i_6 = (_e224 + 1i);
        }
    }
    let _e226 = sum_3;
    let _e230 = frame.environment[1u];
    return (max(_e226, vec3<f32>(0f, 0f, 0f)) * _e230);
}

fn cascadeShadowSoft_u0028_i1_u003b_vf3_u003b_f1_u003b(c_1: ptr<function, i32>, p_4: ptr<function, vec3<f32>>, radius_5: ptr<function, f32>) -> f32 {
    var local_3: vec3<f32>;
    var origin_3: vec2<f32>;
    var param_35: vec2<f32>;
    var param_36: f32;
    var param_37: vec2<f32>;
    var param_38: vec2<f32>;
    var param_39: f32;
    var phi_755_: bool;
    var phi_762_: bool;
    var phi_769_: bool;

    let _e207 = (*c_1);
    let _e210 = frame.cascadeMatrices[_e207];
    let _e211 = (*p_4);
    local_3 = (_e210 * vec4<f32>(_e211.x, _e211.y, _e211.z, 1f)).xyz;
    let _e219 = local_3[0u];
    let _e220 = (_e219 < 0f);
    phi_755_ = _e220;
    if !(_e220) {
        let _e223 = local_3[0u];
        phi_755_ = (_e223 > 1f);
    }
    let _e226 = phi_755_;
    phi_762_ = _e226;
    if !(_e226) {
        let _e229 = local_3[1u];
        phi_762_ = (_e229 < 0f);
    }
    let _e232 = phi_762_;
    phi_769_ = _e232;
    if !(_e232) {
        let _e235 = local_3[1u];
        phi_769_ = (_e235 > 1f);
    }
    let _e238 = phi_769_;
    if _e238 {
        return 1f;
    }
    let _e239 = (*c_1);
    let _e242 = (*c_1);
    let _e248 = frame.shadowTiles;
    origin_3 = (vec2<f32>(f32((_e239 & 1i)), f32((_e242 >> bitcast<u32>(1i)))) * _e248.xy);
    let _e252 = local_3[2u];
    let _e254 = (*c_1);
    let _e257 = frame.cascadeBiases[_e254];
    let _e259 = local_3;
    param_35 = _e259.xy;
    param_36 = (min(_e252, 1f) - _e257);
    let _e261 = origin_3;
    param_37 = _e261;
    let _e263 = frame.shadowTiles;
    param_38 = _e263.xy;
    let _e265 = (*radius_5);
    param_39 = _e265;
    let _e266 = tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b((&param_35), (&param_36), (&param_37), (&param_38), (&param_39));
    return _e266;
}

fn cascadeFilterRadius_u0028_i1_u003b(c_2: ptr<function, i32>) -> f32 {
    var m0_: mat4x4<f32>;
    var m_1: mat4x4<f32>;
    var ratio: f32;

    let _e203 = frame.shadowLocal[2u];
    if (_e203 <= 0f) {
        let _e207 = frame.shadowAtlas[2u];
        return _e207;
    }
    let _e210 = frame.cascadeMatrices[0i];
    m0_ = _e210;
    let _e211 = (*c_2);
    let _e214 = frame.cascadeMatrices[_e211];
    m_1 = _e214;
    let _e217 = m_1[0][0u];
    let _e220 = m_1[1][0u];
    let _e223 = m_1[2][0u];
    let _e228 = m0_[0][0u];
    let _e231 = m0_[1][0u];
    let _e234 = m0_[2][0u];
    ratio = (length(vec3<f32>(_e217, _e220, _e223)) / length(vec3<f32>(_e228, _e231, _e234)));
    let _e240 = frame.shadowLocal[3u];
    let _e241 = ratio;
    let _e245 = frame.shadowLocal[3u];
    return max((_e240 * _e241), min(_e245, 1f));
}

fn directionalShadow_u0028_vf3_u003b_vf3_u003b_vf3_u003b(p_5: ptr<function, vec3<f32>>, ng_2: ptr<function, vec3<f32>>, tint: ptr<function, vec3<f32>>) -> f32 {
    var count: i32;
    var depth_1: f32;
    var c_3: i32;
    var nl: f32;
    var grazing: f32;
    var r_2: f32;
    var param_40: i32;
    var s_1: f32;
    var param_41: i32;
    var param_42: vec3<f32>;
    var param_43: f32;
    var t_2: vec3<f32>;
    var indexable_4: array<vec3<f32>, 4>;
    var start: f32;
    var f_2: f32;
    var r1_: f32;
    var param_44: i32;
    var param_45: i32;
    var param_46: vec3<f32>;
    var param_47: f32;
    var indexable_5: array<vec3<f32>, 4>;
    var phi_843_: bool;

    (*tint) = vec3<f32>(1f, 1f, 1f);
    let _e223 = frame.shadowInfo[0u];
    count = i32(_e223);
    let _e226 = frame.shadowDepthRow;
    let _e228 = (*p_5);
    let _e232 = frame.shadowDepthRow[3u];
    depth_1 = (dot(_e226.xyz, _e228) + _e232);
    c_3 = 0i;
    loop {
        let _e234 = c_3;
        let _e235 = count;
        let _e237 = (_e234 < (_e235 - 1i));
        phi_843_ = _e237;
        if _e237 {
            let _e238 = depth_1;
            let _e239 = c_3;
            let _e242 = frame.cascadeSplits[_e239];
            phi_843_ = (_e238 > _e242);
        }
        let _e245 = phi_843_;
        if _e245 {
            let _e246 = c_3;
            c_3 = (_e246 + 1i);
            continue;
        } else {
            break;
        }
    }
    let _e248 = depth_1;
    let _e249 = c_3;
    let _e252 = frame.cascadeSplits[_e249];
    if (_e248 > _e252) {
        return 1f;
    }
    let _e254 = (*ng_2);
    let _e256 = frame.lightDir;
    nl = dot(_e254, normalize(_e256.xyz));
    let _e260 = nl;
    let _e261 = nl;
    grazing = sqrt(max((1f - (_e260 * _e261)), 0f));
    let _e266 = c_3;
    param_40 = _e266;
    let _e267 = cascadeFilterRadius_u0028_i1_u003b((&param_40));
    r_2 = _e267;
    let _e268 = (*p_5);
    let _e269 = (*ng_2);
    let _e270 = c_3;
    let _e273 = frame.cascadeNormalOffsets[_e270];
    let _e274 = r_2;
    let _e275 = grazing;
    let _e281 = c_3;
    param_41 = _e281;
    param_42 = (_e268 + (_e269 * (_e273 * (1f + (_e274 * _e275)))));
    let _e282 = r_2;
    param_43 = _e282;
    let _e283 = cascadeShadowSoft_u0028_i1_u003b_vf3_u003b_f1_u003b((&param_41), (&param_42), (&param_43));
    s_1 = _e283;
    let _e284 = c_3;
    indexable_4 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
    let _e286 = indexable_4[_e284];
    t_2 = _e286;
    let _e287 = c_3;
    let _e290 = frame.cascadeBlendStarts[_e287];
    start = _e290;
    let _e291 = depth_1;
    let _e292 = start;
    if (_e291 > _e292) {
        let _e294 = depth_1;
        let _e295 = start;
        let _e297 = c_3;
        let _e300 = frame.cascadeSplits[_e297];
        let _e301 = start;
        f_2 = ((_e294 - _e295) / (_e300 - _e301));
        let _e304 = c_3;
        let _e306 = count;
        if ((_e304 + 1i) < _e306) {
            let _e308 = c_3;
            param_44 = (_e308 + 1i);
            let _e310 = cascadeFilterRadius_u0028_i1_u003b((&param_44));
            r1_ = _e310;
            let _e311 = s_1;
            let _e312 = c_3;
            let _e314 = (*p_5);
            let _e315 = (*ng_2);
            let _e316 = c_3;
            let _e320 = frame.cascadeNormalOffsets[(_e316 + 1i)];
            let _e321 = r1_;
            let _e322 = grazing;
            param_45 = (_e312 + 1i);
            param_46 = (_e314 + (_e315 * (_e320 * (1f + (_e321 * _e322)))));
            let _e328 = r1_;
            param_47 = _e328;
            let _e329 = cascadeShadowSoft_u0028_i1_u003b_vf3_u003b_f1_u003b((&param_45), (&param_46), (&param_47));
            let _e330 = f_2;
            s_1 = mix(_e311, _e329, _e330);
            let _e332 = t_2;
            let _e333 = c_3;
            indexable_5 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
            let _e336 = indexable_5[(_e333 + 1i)];
            let _e337 = f_2;
            t_2 = mix(_e332, _e336, vec3(_e337));
        } else {
            let _e340 = s_1;
            let _e341 = f_2;
            s_1 = mix(_e340, 1f, _e341);
        }
    }
    let _e345 = frame.shadowAtlas[3u];
    if (_e345 > 0.5f) {
        let _e347 = t_2;
        (*tint) = _e347;
    }
    let _e348 = s_1;
    return _e348;
}

fn graphSurface_u0028_() {
    var a_6: vec4<f32>;
    var b_2: vec4<f32>;
    var c_4: vec4<f32>;
    var d_8: vec4<f32>;
    var e: vec4<f32>;
    var v: vec4<f32>;

    let _e203 = gUV;
    let _e204 = textureSample(baseColorMap, materialSampler, _e203);
    a_6 = _e204;
    let _e205 = gUV;
    let _e206 = textureSample(metallicRoughnessMap, materialSampler, _e205);
    b_2 = _e206;
    let _e207 = gUV;
    let _e208 = textureSample(normalMap, materialSampler, _e207);
    c_4 = _e208;
    let _e209 = gUV;
    let _e210 = textureSample(occlusionMap, materialSampler, _e209);
    d_8 = _e210;
    let _e211 = gUV;
    let _e212 = textureSample(emissiveMap, materialSampler, _e211);
    e = _e212;
    let _e215 = graphValues.values[0i];
    v = _e215;
    let _e216 = a_6;
    let _e218 = gVertexColor;
    let _e221 = v;
    let _e224 = gPosition;
    let _e225 = gNormal;
    let _e227 = gView;
    let _e229 = gTime;
    gBaseColor = (((_e216.xyz * _e218.xyz) * _e221.xyz) + (((_e224 + _e225) + _e227) * _e229));
    let _e233 = a_6[3u];
    let _e235 = v[3u];
    gOpacity = (_e233 * _e235);
    let _e237 = c_4;
    gNormalTS = ((_e237.xyz * 2f) - vec3(1f));
    let _e243 = b_2[2u];
    gMetallic = _e243;
    let _e245 = b_2[1u];
    gRoughness = _e245;
    let _e246 = e;
    gEmissive = _e246.xyz;
    let _e249 = d_8[0u];
    gOcclusion = _e249;
    return;
}

fn main_1() {
    var albedo: vec3<f32>;
    var opacity: f32;
    var n_3: vec3<f32>;
    var gt: vec3<f32>;
    var gb: vec3<f32>;
    var m_2: vec3<f32>;
    var pbr: bool;
    var translucency: f32;
    var local_4: f32;
    var l_2: vec3<f32>;
    var v_1: vec3<f32>;
    var h: vec3<f32>;
    var ng_3: vec3<f32>;
    var receivesShadows: bool;
    var shadow: f32;
    var cascadeTint: vec3<f32>;
    var param_48: vec3<f32>;
    var param_49: vec3<f32>;
    var param_50: vec3<f32>;
    var light: vec3<f32>;
    var ao: f32;
    var vertexAO: f32;
    var ndotl: f32;
    var diffuse: vec3<f32>;
    var specular: vec3<f32>;
    var ambient: vec3<f32>;
    var local_5: vec3<f32>;
    var param_51: vec3<f32>;
    var param_52: vec3<f32>;
    var color_1: vec3<f32>;
    var cell_1: vec2<u32>;
    var i_7: u32;
    var li: u32;
    var param_53: u32;
    var radiance: vec3<f32>;
    var pl: vec3<f32>;
    var param_54: u32;
    var param_55: vec3<f32>;
    var param_56: u32;
    var param_57: vec3<f32>;
    var param_58: vec3<f32>;
    var param_59: vec3<f32>;
    var pndotl: f32;
    var ph: vec3<f32>;
    var metallic: f32;
    var roughness_4: f32;
    var a_7: f32;
    var diffuseColor: vec3<f32>;
    var f0_1: vec3<f32>;
    var sn: vec3<f32>;
    var face_1: vec3<f32>;
    var NoV_3: f32;
    var NoL_1: f32;
    var sNoL: f32;
    var NoH_1: f32;
    var VoH_1: f32;
    var F: vec3<f32>;
    var param_60: vec3<f32>;
    var param_61: f32;
    var specular_1: vec3<f32>;
    var param_62: f32;
    var param_63: f32;
    var param_64: f32;
    var param_65: f32;
    var param_66: f32;
    var direct: vec3<f32>;
    var through: f32;
    var toward: f32;
    var dfg: vec2<f32>;
    var param_67: f32;
    var param_68: f32;
    var irradiance: vec3<f32>;
    var param_69: vec3<f32>;
    var reflected: vec3<f32>;
    var param_70: vec3<f32>;
    var param_71: f32;
    var param_72: f32;
    var param_73: f32;
    var param_74: vec3<f32>;
    var param_75: vec3<f32>;
    var param_76: vec3<f32>;
    var param_77: vec3<f32>;
    var param_78: vec3<f32>;
    var param_79: f32;
    var specularAmbient: vec3<f32>;
    var ambient_1: vec3<f32>;
    var cell_2: vec2<u32>;
    var i_8: u32;
    var li_1: u32;
    var param_80: u32;
    var radiance_1: vec3<f32>;
    var pl_1: vec3<f32>;
    var param_81: u32;
    var param_82: vec3<f32>;
    var param_83: u32;
    var param_84: vec3<f32>;
    var param_85: vec3<f32>;
    var param_86: vec3<f32>;
    var ph_1: vec3<f32>;
    var pNoL: f32;
    var pNoH: f32;
    var pF: vec3<f32>;
    var param_87: vec3<f32>;
    var param_88: f32;
    var pSpecular: vec3<f32>;
    var param_89: f32;
    var param_90: f32;
    var param_91: f32;
    var param_92: f32;
    var param_93: f32;
    var dist: f32;
    var fog: f32;
    var k: f32;
    var toEye: vec3<f32>;
    var x_1: f32;
    var span: f32;
    var local_6: f32;
    var atEye: f32;
    var rgb: vec3<f32>;
    var param_94: vec4<f32>;
    var param_95: vec4<f32>;
    var phi_2251_: bool;
    var phi_2308_: bool;
    var phi_2738_: bool;

    let _e318 = vUV_1;
    gUV = _e318;
    let _e319 = vWorldPos_1;
    gPosition = _e319;
    let _e320 = vNormal_1;
    gNormal = normalize(_e320);
    let _e323 = frame.cameraPos;
    let _e325 = vWorldPos_1;
    gView = normalize((_e323.xyz - _e325));
    let _e328 = vColor_1;
    gVertexColor = _e328;
    let _e331 = graphPush.params[0u];
    gTime = _e331;
    graphSurface_u0028_();
    let _e332 = vColor_1;
    let _e334 = gBaseColor;
    albedo = (_e332.xyz * max(_e334, vec3<f32>(0f, 0f, 0f)));
    let _e338 = vColor_1[3u];
    let _e339 = gOpacity;
    opacity = (_e338 * clamp(_e339, 0f, 1f));
    let _e344 = graphPush.params[1u];
    if (_e344 > 0.5f) {
        let _e346 = gOpacity;
        let _e349 = graphPush.params[2u];
        if (_e346 < _e349) {
            discard;
        }
        let _e352 = vColor_1[3u];
        opacity = _e352;
    }
    let _e353 = vNormal_1;
    n_3 = normalize(_e353);
    let _e355 = vTangent_1;
    let _e357 = n_3;
    let _e358 = n_3;
    let _e359 = vTangent_1;
    gt = (_e355.xyz - (_e357 * dot(_e358, _e359.xyz)));
    let _e364 = gt;
    let _e365 = gt;
    let _e367 = (dot(_e364, _e365) > 0.000000000001f);
    phi_2251_ = _e367;
    if _e367 {
        let _e368 = gNormalTS;
        let _e369 = gNormalTS;
        phi_2251_ = (dot(_e368, _e369) > 0.000000000001f);
    }
    let _e373 = phi_2251_;
    if _e373 {
        let _e374 = gt;
        gt = normalize(_e374);
        let _e376 = n_3;
        let _e377 = gt;
        let _e380 = vTangent_1[3u];
        gb = (cross(_e376, _e377) * select(1f, -1f, (_e380 < 0f)));
        let _e384 = gNormalTS;
        m_2 = normalize(_e384);
        let _e386 = gt;
        let _e388 = m_2[0u];
        let _e390 = gb;
        let _e392 = m_2[1u];
        let _e395 = n_3;
        let _e397 = m_2[2u];
        n_3 = normalize((((_e386 * _e388) + (_e390 * _e392)) + (_e395 * _e397)));
    }
    let _e403 = material.emissive[3u];
    pbr = (_e403 > 0.5f);
    let _e405 = pbr;
    if _e405 {
        let _e408 = material.params[2u];
        local_4 = clamp(_e408, 0f, 1f);
    } else {
        local_4 = 0f;
    }
    let _e410 = local_4;
    translucency = _e410;
    let _e411 = pbr;
    phi_2308_ = _e411;
    if _e411 {
        let _e412 = gl_FrontFacing_1;
        phi_2308_ = !(_e412);
    }
    let _e415 = phi_2308_;
    let _e416 = translucency;
    if (_e415 && (_e416 <= 0f)) {
        let _e419 = n_3;
        n_3 = -(_e419);
    }
    let _e422 = frame.lightDir;
    l_2 = normalize(_e422.xyz);
    let _e426 = frame.cameraPos;
    let _e428 = vWorldPos_1;
    v_1 = normalize((_e426.xyz - _e428));
    let _e431 = l_2;
    let _e432 = v_1;
    h = normalize((_e431 + _e432));
    let _e435 = vNormal_1;
    let _e437 = gl_FrontFacing_1;
    ng_3 = (normalize(_e435) * select(-1f, 1f, _e437));
    let _e441 = vParams_1[0u];
    receivesShadows = (_e441 > 0.5f);
    shadow = 1f;
    let _e445 = frame.lightColor[3u];
    let _e447 = receivesShadows;
    if ((_e445 > 0.5f) && _e447) {
        let _e449 = vWorldPos_1;
        param_48 = _e449;
        let _e450 = ng_3;
        param_49 = _e450;
        let _e451 = directionalShadow_u0028_vf3_u003b_vf3_u003b_vf3_u003b((&param_48), (&param_49), (&param_50));
        let _e452 = param_50;
        cascadeTint = _e452;
        shadow = _e451;
        let _e453 = cascadeTint;
        let _e454 = albedo;
        albedo = (_e454 * _e453);
    }
    let _e457 = frame.lightColor;
    let _e461 = frame.lightDir[3u];
    light = (_e457.xyz * _e461);
    let _e463 = gOcclusion;
    ao = clamp(_e463, 0f, 1f);
    let _e466 = vTangent_1[3u];
    vertexAO = abs(_e466);
    let _e468 = vertexAO;
    if (_e468 > 0f) {
        let _e470 = vertexAO;
        let _e472 = ao;
        ao = (_e472 * min(_e470, 1f));
    }
    let _e474 = pbr;
    if !(_e474) {
        let _e476 = n_3;
        let _e477 = l_2;
        ndotl = dot(_e476, _e477);
        let _e479 = ndotl;
        let _e481 = light;
        diffuse = (_e481 * max(_e479, 0f));
        let _e483 = n_3;
        let _e484 = h;
        let _e489 = material.params[3u];
        let _e493 = material.params[2u];
        let _e495 = ndotl;
        let _e498 = light;
        specular = (_e498 * ((pow(max(dot(_e483, _e484), 0f), _e489) * _e493) * step(0f, _e495)));
        let _e502 = frame.environment[0u];
        if (_e502 > 0.5f) {
            let _e504 = n_3;
            param_51 = _e504;
            let _e505 = environmentIrradiance_u0028_vf3_u003b((&param_51));
            local_5 = _e505;
        } else {
            let _e506 = n_3;
            param_52 = _e506;
            let _e507 = hemisphere_u0028_vf3_u003b((&param_52));
            local_5 = _e507;
        }
        let _e508 = local_5;
        let _e509 = ao;
        ambient = (_e508 * _e509);
        let _e511 = albedo;
        let _e512 = ambient;
        let _e513 = diffuse;
        let _e514 = shadow;
        let _e518 = specular;
        let _e519 = shadow;
        color_1 = ((_e511 * (_e512 + (_e513 * _e514))) + (_e518 * _e519));
        let _e524 = frame.clusterGrid[3u];
        if (_e524 > 0.5f) {
            let _e526 = clusterLights_u0028_();
            cell_1 = _e526;
            let _e528 = cell_1[0u];
            i_7 = _e528;
            loop {
                let _e529 = i_7;
                let _e531 = cell_1[0u];
                let _e533 = cell_1[1u];
                if (_e529 < (_e531 + _e533)) {
                    let _e536 = i_7;
                    param_53 = _e536;
                    let _e537 = lightIndex_u0028_u1_u003b((&param_53));
                    li = _e537;
                    let _e538 = li;
                    param_54 = _e538;
                    let _e539 = punctualRadiance_u0028_u1_u003b_vf3_u003b((&param_54), (&param_55));
                    let _e540 = param_55;
                    pl = _e540;
                    radiance = _e539;
                    let _e541 = receivesShadows;
                    if _e541 {
                        let _e542 = li;
                        param_56 = _e542;
                        let _e543 = vWorldPos_1;
                        param_57 = _e543;
                        let _e544 = ng_3;
                        param_58 = _e544;
                        let _e545 = pl;
                        param_59 = _e545;
                        let _e546 = localShadow_u0028_u1_u003b_vf3_u003b_vf3_u003b_vf3_u003b((&param_56), (&param_57), (&param_58), (&param_59));
                        let _e547 = radiance;
                        radiance = (_e547 * _e546);
                    }
                    let _e549 = n_3;
                    let _e550 = pl;
                    pndotl = dot(_e549, _e550);
                    let _e552 = pl;
                    let _e553 = v_1;
                    ph = normalize((_e552 + _e553));
                    let _e556 = albedo;
                    let _e557 = pndotl;
                    let _e560 = radiance;
                    let _e562 = n_3;
                    let _e563 = ph;
                    let _e568 = material.params[3u];
                    let _e572 = material.params[2u];
                    let _e574 = pndotl;
                    let _e577 = radiance;
                    let _e580 = color_1;
                    color_1 = (_e580 + (((_e556 * max(_e557, 0f)) * _e560) + (_e577 * ((pow(max(dot(_e562, _e563), 0f), _e568) * _e572) * step(0f, _e574)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e582 = i_7;
                    i_7 = (_e582 + bitcast<u32>(1i));
                }
            }
        }
    } else {
        let _e585 = gMetallic;
        metallic = clamp(_e585, 0f, 1f);
        let _e587 = gRoughness;
        roughness_4 = clamp(_e587, 0.045f, 1f);
        let _e589 = roughness_4;
        let _e590 = roughness_4;
        a_7 = (_e589 * _e590);
        let _e592 = albedo;
        let _e593 = metallic;
        diffuseColor = (_e592 * (1f - _e593));
        let _e596 = albedo;
        let _e597 = metallic;
        f0_1 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e596, vec3(_e597));
        let _e600 = n_3;
        sn = _e600;
        let _e601 = translucency;
        if (_e601 > 0f) {
            let _e603 = vWorldPos_1;
            let _e604 = dpdx(_e603);
            let _e605 = vWorldPos_1;
            let _e606 = dpdy(_e605);
            face_1 = cross(_e604, _e606);
            let _e608 = face_1;
            let _e609 = face_1;
            if (dot(_e608, _e609) > 0.00000000000000000001f) {
                let _e612 = face_1;
                let _e614 = face_1;
                let _e615 = v_1;
                let _e620 = n_3;
                let _e621 = vNormal_1;
                sn = normalize(((normalize(_e612) * select(1f, -1f, (dot(_e614, _e615) < 0f))) + (_e620 - normalize(_e621))));
            }
        }
        let _e626 = sn;
        let _e627 = v_1;
        NoV_3 = max(dot(_e626, _e627), 0.0001f);
        let _e630 = n_3;
        let _e631 = l_2;
        NoL_1 = clamp(dot(_e630, _e631), 0f, 1f);
        let _e634 = sn;
        let _e635 = l_2;
        sNoL = clamp(dot(_e634, _e635), 0f, 1f);
        let _e638 = sn;
        let _e639 = h;
        NoH_1 = clamp(dot(_e638, _e639), 0f, 1f);
        let _e642 = v_1;
        let _e643 = h;
        VoH_1 = clamp(dot(_e642, _e643), 0f, 1f);
        let _e646 = translucency;
        if (_e646 > 0f) {
            let _e648 = NoV_3;
            NoV_3 = max(_e648, 0.5f);
            let _e650 = VoH_1;
            VoH_1 = max(_e650, 0.5f);
        }
        let _e652 = f0_1;
        param_60 = _e652;
        let _e653 = VoH_1;
        param_61 = _e653;
        let _e654 = fresnelSchlick_u0028_vf3_u003b_f1_u003b((&param_60), (&param_61));
        F = _e654;
        let _e655 = NoH_1;
        param_62 = _e655;
        let _e656 = a_7;
        param_63 = _e656;
        let _e657 = distributionGGX_u0028_f1_u003b_f1_u003b((&param_62), (&param_63));
        let _e658 = NoV_3;
        param_64 = _e658;
        let _e659 = sNoL;
        param_65 = _e659;
        let _e660 = a_7;
        param_66 = _e660;
        let _e661 = visibilitySmithGGXCorrelated_u0028_f1_u003b_f1_u003b_f1_u003b((&param_64), (&param_65), (&param_66));
        let _e663 = F;
        specular_1 = ((_e663 * (_e657 * _e661)) * 3.1415927f);
        let _e666 = F;
        let _e668 = diffuseColor;
        let _e670 = NoL_1;
        let _e672 = specular_1;
        let _e673 = sNoL;
        let _e676 = light;
        let _e678 = shadow;
        direct = ((((((vec3<f32>(1f, 1f, 1f) - _e666) * _e668) * _e670) + (_e672 * _e673)) * _e676) * _e678);
        let _e680 = translucency;
        if (_e680 > 0f) {
            let _e682 = sn;
            let _e683 = l_2;
            through = clamp(-(dot(_e682, _e683)), 0f, 1f);
            let _e687 = v_1;
            let _e689 = l_2;
            toward = pow(clamp(dot(-(_e687), _e689), 0f, 1f), 3f);
            let _e693 = diffuseColor;
            let _e694 = light;
            let _e696 = shadow;
            let _e698 = translucency;
            let _e700 = through;
            let _e702 = toward;
            let _e706 = direct;
            direct = (_e706 + (((((_e693 * _e694) * _e696) * _e698) * _e700) * (0.35f + (0.65f * _e702))));
        }
        let _e710 = frame.environment[0u];
        if (_e710 > 0.5f) {
            let _e712 = NoV_3;
            param_67 = _e712;
            let _e713 = roughness_4;
            param_68 = _e713;
            let _e714 = environmentBRDFTable_u0028_f1_u003b_f1_u003b((&param_67), (&param_68));
            dfg = _e714;
            let _e715 = n_3;
            param_69 = _e715;
            let _e716 = environmentIrradiance_u0028_vf3_u003b((&param_69));
            irradiance = _e716;
            let _e717 = v_1;
            let _e719 = sn;
            param_70 = reflect(-(_e717), _e719);
            let _e721 = roughness_4;
            param_71 = _e721;
            let _e722 = environmentRadiance_u0028_vf3_u003b_f1_u003b((&param_70), (&param_71));
            reflected = _e722;
        } else {
            let _e723 = NoV_3;
            param_72 = _e723;
            let _e724 = roughness_4;
            param_73 = _e724;
            let _e725 = environmentBRDF_u0028_f1_u003b_f1_u003b((&param_72), (&param_73));
            dfg = _e725;
            let _e726 = n_3;
            param_74 = _e726;
            let _e727 = hemisphere_u0028_vf3_u003b((&param_74));
            irradiance = _e727;
            let _e728 = v_1;
            let _e730 = sn;
            param_75 = reflect(-(_e728), _e730);
            let _e732 = hemisphere_u0028_vf3_u003b((&param_75));
            let _e733 = irradiance;
            let _e734 = roughness_4;
            reflected = mix(_e732, _e733, vec3(_e734));
        }
        let _e739 = material.flags[3u];
        let _e740 = (_e739 > 0.5f);
        phi_2738_ = _e740;
        if _e740 {
            let _e743 = frame.reflectionExtra[2u];
            phi_2738_ = (_e743 > 0.5f);
        }
        let _e746 = phi_2738_;
        if _e746 {
            let _e747 = reflected;
            param_76 = _e747;
            let _e748 = n_3;
            param_77 = _e748;
            let _e749 = ng_3;
            param_78 = _e749;
            let _e750 = roughness_4;
            param_79 = _e750;
            let _e751 = planarReflected_u0028_vf3_u003b_vf3_u003b_vf3_u003b_f1_u003b((&param_76), (&param_77), (&param_78), (&param_79));
            reflected = _e751;
        }
        let _e752 = f0_1;
        let _e754 = dfg[0u];
        let _e757 = dfg[1u];
        specularAmbient = ((_e752 * _e754) + vec3(_e757));
        let _e760 = specularAmbient;
        let _e762 = diffuseColor;
        let _e764 = irradiance;
        let _e766 = specularAmbient;
        let _e767 = reflected;
        let _e770 = ao;
        ambient_1 = (((((vec3<f32>(1f, 1f, 1f) - _e760) * _e762) * _e764) + (_e766 * _e767)) * _e770);
        let _e772 = direct;
        let _e773 = ambient_1;
        color_1 = (_e772 + _e773);
        let _e777 = frame.clusterGrid[3u];
        if (_e777 > 0.5f) {
            let _e779 = clusterLights_u0028_();
            cell_2 = _e779;
            let _e781 = cell_2[0u];
            i_8 = _e781;
            loop {
                let _e782 = i_8;
                let _e784 = cell_2[0u];
                let _e786 = cell_2[1u];
                if (_e782 < (_e784 + _e786)) {
                    let _e789 = i_8;
                    param_80 = _e789;
                    let _e790 = lightIndex_u0028_u1_u003b((&param_80));
                    li_1 = _e790;
                    let _e791 = li_1;
                    param_81 = _e791;
                    let _e792 = punctualRadiance_u0028_u1_u003b_vf3_u003b((&param_81), (&param_82));
                    let _e793 = param_82;
                    pl_1 = _e793;
                    radiance_1 = _e792;
                    let _e794 = receivesShadows;
                    if _e794 {
                        let _e795 = li_1;
                        param_83 = _e795;
                        let _e796 = vWorldPos_1;
                        param_84 = _e796;
                        let _e797 = ng_3;
                        param_85 = _e797;
                        let _e798 = pl_1;
                        param_86 = _e798;
                        let _e799 = localShadow_u0028_u1_u003b_vf3_u003b_vf3_u003b_vf3_u003b((&param_83), (&param_84), (&param_85), (&param_86));
                        let _e800 = radiance_1;
                        radiance_1 = (_e800 * _e799);
                    }
                    let _e802 = pl_1;
                    let _e803 = v_1;
                    ph_1 = normalize((_e802 + _e803));
                    let _e806 = n_3;
                    let _e807 = pl_1;
                    pNoL = clamp(dot(_e806, _e807), 0f, 1f);
                    let _e810 = n_3;
                    let _e811 = ph_1;
                    pNoH = clamp(dot(_e810, _e811), 0f, 1f);
                    let _e814 = v_1;
                    let _e815 = ph_1;
                    let _e818 = f0_1;
                    param_87 = _e818;
                    param_88 = clamp(dot(_e814, _e815), 0f, 1f);
                    let _e819 = fresnelSchlick_u0028_vf3_u003b_f1_u003b((&param_87), (&param_88));
                    pF = _e819;
                    let _e820 = pNoH;
                    param_89 = _e820;
                    let _e821 = a_7;
                    param_90 = _e821;
                    let _e822 = distributionGGX_u0028_f1_u003b_f1_u003b((&param_89), (&param_90));
                    let _e823 = NoV_3;
                    param_91 = _e823;
                    let _e824 = pNoL;
                    param_92 = _e824;
                    let _e825 = a_7;
                    param_93 = _e825;
                    let _e826 = visibilitySmithGGXCorrelated_u0028_f1_u003b_f1_u003b_f1_u003b((&param_91), (&param_92), (&param_93));
                    let _e828 = pF;
                    pSpecular = ((_e828 * (_e822 * _e826)) * 3.1415927f);
                    let _e831 = pF;
                    let _e833 = diffuseColor;
                    let _e835 = pSpecular;
                    let _e837 = pNoL;
                    let _e839 = radiance_1;
                    let _e841 = color_1;
                    color_1 = (_e841 + (((((vec3<f32>(1f, 1f, 1f) - _e831) * _e833) + _e835) * _e837) * _e839));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e843 = i_8;
                    i_8 = (_e843 + bitcast<u32>(1i));
                }
            }
        }
    }
    let _e846 = color_1;
    let _e847 = albedo;
    let _e850 = material.params[1u];
    color_1 = mix(_e846, _e847, vec3(_e850));
    let _e853 = gEmissive;
    let _e855 = vParams_1;
    let _e859 = color_1;
    color_1 = (_e859 + (max(_e853, vec3<f32>(0f, 0f, 0f)) * (vec3<f32>(1f, 1f, 1f) + _e855.yzw)));
    let _e862 = frame.cameraPos;
    let _e864 = vWorldPos_1;
    dist = length((_e862.xyz - _e864));
    let _e867 = dist;
    let _e871 = frame.fogColor[3u];
    fog = (1f - exp((-(_e867) * _e871)));
    let _e877 = frame.groundColor[3u];
    if (_e877 != 0f) {
        let _e881 = frame.groundColor[3u];
        k = _e881;
        let _e882 = vWorldPos_1;
        let _e884 = frame.cameraPos;
        toEye = (_e882 - _e884.xyz);
        let _e887 = k;
        let _e889 = toEye[1u];
        x_1 = (_e887 * _e889);
        let _e891 = x_1;
        if (abs(_e891) < 0.0001f) {
            let _e894 = x_1;
            local_6 = (1f - (0.5f * _e894));
        } else {
            let _e897 = x_1;
            let _e902 = x_1;
            local_6 = ((1f - exp(min(-(_e897), 60f))) / _e902);
        }
        let _e904 = local_6;
        span = _e904;
        let _e907 = frame.fogColor[3u];
        let _e908 = k;
        let _e912 = frame.cameraPos[1u];
        let _e915 = frame.cameraPos[3u];
        atEye = (_e907 * exp(min((-(_e908) * (_e912 - _e915)), 30f)));
        let _e921 = dist;
        let _e923 = atEye;
        let _e925 = span;
        fog = (1f - exp(((-(_e921) * _e923) * _e925)));
    }
    let _e929 = color_1;
    let _e931 = frame.fogColor;
    let _e933 = fog;
    rgb = mix(_e929, _e931.xyz, vec3(_e933));
    let _e938 = frame.reflectionExtra[3u];
    if (_e938 > 0.5f) {
        let _e940 = rgb;
        let _e943 = rgb;
        rgb = (_e943 / (vec3(1f) + _e940));
    }
    let _e945 = rgb;
    let _e946 = opacity;
    outColor = vec4<f32>(_e945.x, _e945.y, _e945.z, _e946);
    let _e951 = vCurrentClip_1;
    param_94 = _e951;
    let _e952 = vPreviousClip_1;
    param_95 = _e952;
    let _e953 = motionVector_u0028_vf4_u003b_vf4_u003b((&param_94), (&param_95));
    outMotion = _e953;
    return;
}

@fragment 
fn main(@builtin(position) gl_FragCoord: vec4<f32>, @location(0) vWorldPos: vec3<f32>, @location(2) vUV: vec2<f32>, @location(1) vNormal: vec3<f32>, @location(3) vColor: vec4<f32>, @location(8) vTangent: vec4<f32>, @builtin(front_facing) gl_FrontFacing: bool, @location(5) vParams: vec4<f32>, @location(6) vCurrentClip: vec4<f32>, @location(7) vPreviousClip: vec4<f32>) -> FragmentOutput {
    gl_FragCoord_1 = gl_FragCoord;
    vWorldPos_1 = vWorldPos;
    vUV_1 = vUV;
    vNormal_1 = vNormal;
    vColor_1 = vColor;
    vTangent_1 = vTangent;
    gl_FrontFacing_1 = gl_FrontFacing;
    vParams_1 = vParams;
    vCurrentClip_1 = vCurrentClip;
    vPreviousClip_1 = vPreviousClip;
    main_1();
    let _e22 = outColor;
    let _e23 = outMotion;
    return FragmentOutput(_e22, _e23);
}

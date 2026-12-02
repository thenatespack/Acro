// Generated from mesh_graph.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 391e72f2546834c4
// glsl-fnv1a64: cdc6289118c22086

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

struct ContactShadowMask {
    words: array<u32>,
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
@group(2) @binding(26) 
var<storage> contactMask: ContactShadowMask;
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
    let _e212 = (*previous)[3u];
    if (_e212 <= 0f) {
        return vec2<f32>(0f, 0f);
    }
    let _e214 = (*previous);
    let _e217 = (*previous)[3u];
    let _e220 = (*current);
    let _e223 = (*current)[3u];
    return (((_e214.xy / vec2(_e217)) - (_e220.xy / vec2(_e223))) * vec2<f32>(0.5f, -0.5f));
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

    let _e234 = frame.reflectionPlane;
    pn = _e234.xyz;
    let _e238 = frame.reflectionExtra[0u];
    tolerance = _e238;
    let _e239 = tolerance;
    let _e241 = tolerance;
    let _e242 = pn;
    let _e243 = vWorldPos_1;
    let _e247 = frame.reflectionPlane[3u];
    onPlane = (1f - smoothstep((_e239 * 0.5f), _e241, abs((dot(_e242, _e243) - _e247))));
    let _e252 = (*ng);
    let _e253 = pn;
    facing = smoothstep(0.5f, 0.9f, dot(_e252, _e253));
    let _e258 = frame.reflectionParams[1u];
    let _e262 = frame.reflectionParams[1u];
    let _e263 = (*roughness);
    glossy = (1f - smoothstep((_e258 * 0.5f), _e262, _e263));
    let _e268 = frame.reflectionParams[0u];
    let _e269 = onPlane;
    let _e271 = facing;
    let _e273 = glossy;
    weight = (((_e268 * _e269) * _e271) * _e273);
    let _e275 = weight;
    if (_e275 <= 0f) {
        let _e277 = (*fallback);
        return _e277;
    }
    let _e278 = vWorldPos_1;
    let _e279 = (*n);
    let _e280 = pn;
    let _e281 = (*n);
    let _e282 = pn;
    let _e288 = frame.reflectionParams[3u];
    p = (_e278 + ((_e279 - (_e280 * dot(_e281, _e282))) * _e288));
    let _e292 = frame.reflectionViewProj;
    let _e293 = p;
    clip = (_e292 * vec4<f32>(_e293.x, _e293.y, _e293.z, 1f));
    let _e300 = clip[0u];
    let _e302 = clip[1u];
    let _e306 = clip[3u];
    uv = (((vec2<f32>(_e300, -(_e302)) / vec2(_e306)) * 0.5f) + vec2(0.5f));
    let _e314 = frame.reflectionParams[2u];
    let _e315 = (*roughness);
    radius = (_e314 * _e315);
    sum = vec3<f32>(0f, 0f, 0f);
    coverage = 0f;
    i = 0i;
    loop {
        let _e317 = i;
        if (_e317 < 12i) {
            let _e319 = i;
            let _e324 = radius;
            r = (sqrt(((f32(_e319) + 0.5f) / 12f)) * _e324);
            let _e326 = i;
            a = (f32(_e326) * 2.3999631f);
            let _e329 = uv;
            let _e330 = a;
            let _e334 = frame.reflectionExtra[1u];
            let _e336 = a;
            let _e339 = r;
            tap = (_e329 + (vec2<f32>((cos(_e330) * _e334), sin(_e336)) * _e339));
            let _e342 = tap;
            let _e343 = tap;
            inside = min(_e342, (vec2(1f) - _e343));
            let _e348 = inside[0u];
            let _e350 = inside[1u];
            edge = smoothstep(0f, 0.04f, min(_e348, _e350));
            let _e353 = tap;
            let _e357 = textureSampleLevel(occlusionMap, materialSampler, clamp(_e353, vec2(0f), vec2(1f)), 0f);
            t = _e357;
            let _e358 = t;
            let _e360 = t;
            let _e366 = edge;
            let _e368 = sum;
            sum = (_e368 + ((_e358.xyz / (vec3(1f) - min(_e360.xyz, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e366));
            let _e371 = t[3u];
            let _e372 = edge;
            let _e374 = coverage;
            coverage = (_e374 + (_e371 * _e372));
            continue;
        } else {
            break;
        }
        continuing {
            let _e376 = i;
            i = (_e376 + 1i);
        }
    }
    let _e378 = sum;
    let _e381 = (*fallback);
    let _e382 = coverage;
    planar = ((_e378 / vec3(12f)) + (_e381 * (1f - (_e382 / 12f))));
    let _e387 = (*fallback);
    let _e388 = planar;
    let _e389 = weight;
    return mix(_e387, _e388, vec3(_e389));
}

fn environmentBRDF_u0028_f1_u003b_f1_u003b(NoV: ptr<function, f32>, roughness_1: ptr<function, f32>) -> vec2<f32> {
    var r_1: vec4<f32>;
    var a004_: f32;

    let _e213 = (*roughness_1);
    r_1 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e213) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
    let _e217 = r_1[0u];
    let _e219 = r_1[0u];
    let _e221 = (*NoV);
    let _e226 = r_1[0u];
    let _e229 = r_1[1u];
    a004_ = ((min((_e217 * _e219), exp2((-9.28f * _e221))) * _e226) + _e229);
    let _e231 = a004_;
    let _e233 = r_1;
    return ((vec2<f32>(-1.04f, 1.04f) * _e231) + _e233.zw);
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

    let _e225 = (*uv_1);
    let _e226 = (*region);
    p_1 = ((_e225 * vec2<f32>(_e226.zw)) - vec2(0.5f));
    let _e232 = p_1;
    f = floor(_e232);
    let _e234 = p_1;
    let _e235 = f;
    t_1 = (_e234 - _e235);
    let _e238 = f[0u];
    x0_ = i32(_e238);
    let _e241 = f[1u];
    y0_ = i32(_e241);
    let _e243 = x0_;
    if (_e243 < 0i) {
        let _e246 = (*region)[2u];
        let _e247 = x0_;
        x0_ = (_e247 + _e246);
    }
    let _e249 = x0_;
    let _e251 = (*region)[2u];
    if (_e249 >= _e251) {
        let _e254 = (*region)[2u];
        let _e255 = x0_;
        x0_ = (_e255 - _e254);
    }
    let _e257 = x0_;
    let _e260 = (*region)[2u];
    if ((_e257 + 1i) == _e260) {
        local = 0i;
    } else {
        let _e262 = x0_;
        local = (_e262 + 1i);
    }
    let _e264 = local;
    x1_ = _e264;
    let _e265 = y0_;
    let _e268 = (*region)[3u];
    y1_ = min((_e265 + 1i), (_e268 - 1i));
    let _e271 = y0_;
    y0_ = max(_e271, 0i);
    let _e273 = (*region);
    let _e275 = x0_;
    let _e276 = y0_;
    let _e279 = textureLoad(image, (_e273.xy + vec2<i32>(_e275, _e276)), 0i);
    a_1 = _e279.xyz;
    let _e281 = (*region);
    let _e283 = x1_;
    let _e284 = y0_;
    let _e287 = textureLoad(image, (_e281.xy + vec2<i32>(_e283, _e284)), 0i);
    b = _e287.xyz;
    let _e289 = (*region);
    let _e291 = x0_;
    let _e292 = y1_;
    let _e295 = textureLoad(image, (_e289.xy + vec2<i32>(_e291, _e292)), 0i);
    c = _e295.xyz;
    let _e297 = (*region);
    let _e299 = x1_;
    let _e300 = y1_;
    let _e303 = textureLoad(image, (_e297.xy + vec2<i32>(_e299, _e300)), 0i);
    d = _e303.xyz;
    let _e305 = a_1;
    let _e306 = b;
    let _e308 = t_1[0u];
    let _e311 = c;
    let _e312 = d;
    let _e314 = t_1[0u];
    let _e318 = t_1[1u];
    return mix(mix(_e305, _e306, vec3(_e308)), mix(_e311, _e312, vec3(_e314)), vec3(_e318));
}

fn equirectUV_u0028_vf3_u003b(d_1: ptr<function, vec3<f32>>) -> vec2<f32> {
    let _e211 = (*d_1)[0u];
    let _e213 = (*d_1)[2u];
    let _e219 = (*d_1)[1u];
    return vec2<f32>(((atan2(_e211, -(_e213)) * 0.15915494f) + 0.5f), (acos(clamp(_e219, -1f, 1f)) * 0.31830987f));
}

fn environmentDirection_u0028_vf3_u003b_vf2_u003b(d_2: ptr<function, vec3<f32>>, cs: ptr<function, vec2<f32>>) -> vec3<f32> {
    let _e212 = (*cs)[0u];
    let _e214 = (*d_2)[0u];
    let _e217 = (*cs)[1u];
    let _e219 = (*d_2)[2u];
    let _e223 = (*d_2)[1u];
    let _e225 = (*cs)[1u];
    let _e227 = (*d_2)[0u];
    let _e230 = (*cs)[0u];
    let _e232 = (*d_2)[2u];
    return vec3<f32>(((_e212 * _e214) - (_e217 * _e219)), _e223, ((_e225 * _e227) + (_e230 * _e232)));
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

    let _e225 = (*d_3);
    param = _e225;
    let _e227 = frame.environment;
    param_1 = _e227.zw;
    let _e229 = environmentDirection_u0028_vf3_u003b_vf2_u003b((&param), (&param_1));
    param_2 = _e229;
    let _e230 = equirectUV_u0028_vf3_u003b((&param_2));
    uv_2 = _e230;
    let _e231 = (*roughness_2);
    level = (_e231 * 5f);
    let _e233 = level;
    i_1 = min(i32(_e233), 4i);
    let _e236 = i_1;
    indexable = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
    let _e238 = indexable[_e236];
    param_3 = _e238;
    let _e239 = uv_2;
    param_4 = _e239;
    let _e240 = sampleEquirect_u0028_t21_u003b_p1_u003b_vi4_u003b_vf2_u003b(environmentAtlas, materialSampler, (&param_3), (&param_4));
    a_2 = _e240;
    let _e241 = i_1;
    indexable_1 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
    let _e244 = indexable_1[(_e241 + 1i)];
    param_5 = _e244;
    let _e245 = uv_2;
    param_6 = _e245;
    let _e246 = sampleEquirect_u0028_t21_u003b_p1_u003b_vi4_u003b_vf2_u003b(environmentAtlas, materialSampler, (&param_5), (&param_6));
    b_1 = _e246;
    let _e247 = a_2;
    let _e248 = b_1;
    let _e249 = level;
    let _e250 = i_1;
    let _e257 = frame.environment[1u];
    return (mix(_e247, _e248, vec3((_e249 - f32(_e250)))) * _e257);
}

fn environmentBRDFTable_u0028_f1_u003b_f1_u003b(NoV_1: ptr<function, f32>, roughness_3: ptr<function, f32>) -> vec2<f32> {
    var uv_3: vec2<f32>;

    let _e212 = (*NoV_1);
    let _e213 = (*roughness_3);
    uv_3 = (((vec2<f32>(_e212, _e213) * 31f) + vec2(0.5f)) / vec2(32f));
    let _e220 = uv_3;
    let _e221 = textureSample(brdfTable, brdfSampler, _e220);
    return _e221.xy;
}

fn visibilitySmithGGXCorrelated_u0028_f1_u003b_f1_u003b_f1_u003b(NoV_2: ptr<function, f32>, NoL: ptr<function, f32>, a_3: ptr<function, f32>) -> f32 {
    var a2_: f32;
    var ggxV: f32;
    var ggxL: f32;

    let _e215 = (*a_3);
    let _e216 = (*a_3);
    a2_ = (_e215 * _e216);
    let _e218 = (*NoL);
    let _e219 = (*NoV_2);
    let _e220 = (*NoV_2);
    let _e222 = a2_;
    let _e225 = a2_;
    ggxV = (_e218 * sqrt((((_e219 * _e220) * (1f - _e222)) + _e225)));
    let _e229 = (*NoV_2);
    let _e230 = (*NoL);
    let _e231 = (*NoL);
    let _e233 = a2_;
    let _e236 = a2_;
    ggxL = (_e229 * sqrt((((_e230 * _e231) * (1f - _e233)) + _e236)));
    let _e240 = ggxV;
    let _e241 = ggxL;
    return (0.5f / max((_e240 + _e241), 0.00001f));
}

fn distributionGGX_u0028_f1_u003b_f1_u003b(NoH: ptr<function, f32>, a_4: ptr<function, f32>) -> f32 {
    var a2_1: f32;
    var d_4: f32;

    let _e213 = (*a_4);
    let _e214 = (*a_4);
    a2_1 = (_e213 * _e214);
    let _e216 = (*NoH);
    let _e217 = (*NoH);
    let _e219 = a2_1;
    d_4 = (((_e216 * _e217) * (_e219 - 1f)) + 1f);
    let _e223 = a2_1;
    let _e224 = d_4;
    let _e226 = d_4;
    return (_e223 / ((3.1415927f * _e224) * _e226));
}

fn fresnelSchlick_u0028_vf3_u003b_f1_u003b(f0_: ptr<function, vec3<f32>>, VoH: ptr<function, f32>) -> vec3<f32> {
    var f_1: f32;

    let _e212 = (*VoH);
    f_1 = pow((1f - _e212), 5f);
    let _e215 = (*f0_);
    let _e216 = (*f0_);
    let _e218 = f_1;
    return (_e215 + ((vec3<f32>(1f, 1f, 1f) - _e216) * _e218));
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

    let _e226 = frame.shadowAtlas;
    texel = _e226.xy;
    let _e230 = frame.shadowAtlas[2u];
    radius_1 = i32(_e230);
    let _e232 = radius_1;
    if (_e232 <= 0i) {
        let _e234 = (*uv_4);
        let _e235 = (*bounds);
        let _e237 = (*bounds);
        let _e239 = clamp(_e234, _e235.xy, _e237.zw);
        let _e240 = (*ref_);
        let _e243 = vec3<f32>(_e239.x, _e239.y, _e240);
        let _e246 = textureSampleCompare(shadowMap_image, shadowMap_sampler, _e243.xy, _e243.z);
        return _e246;
    }
    let _e247 = (*uv_4);
    let _e248 = texel;
    p_2 = (_e247 / _e248);
    let _e250 = p_2;
    base = floor((_e250 + vec2(0.5f)));
    let _e254 = p_2;
    let _e257 = base;
    st = ((_e254 + vec2(0.5f)) - _e257);
    let _e259 = base;
    let _e262 = texel;
    base = ((_e259 - vec2(0.5f)) * _e262);
    let _e264 = radius_1;
    if (_e264 == 1i) {
        let _e266 = st;
        w[0i] = (vec2(3f) - (_e266 * 2f));
        let _e271 = st;
        w[1i] = (vec2(1f) + (_e271 * 2f));
        let _e276 = st;
        let _e280 = w[0i];
        o[0i] = (((vec2(2f) - _e276) / _e280) - vec2(1f));
        let _e285 = st;
        let _e287 = w[1i];
        o[1i] = ((_e285 / _e287) + vec2(1f));
        n_1 = 2i;
        norm = 0.0625f;
    } else {
        let _e292 = st;
        w[0i] = (vec2(4f) - (_e292 * 3f));
        w[1i] = vec2<f32>(7f, 7f);
        let _e298 = st;
        w[2i] = (vec2(1f) + (_e298 * 3f));
        let _e303 = st;
        let _e308 = w[0i];
        o[0i] = (((vec2(3f) - (_e303 * 2f)) / _e308) - vec2(2f));
        let _e313 = st;
        let _e317 = w[1i];
        o[1i] = ((vec2(3f) + _e313) / _e317);
        let _e320 = st;
        let _e322 = w[2i];
        o[2i] = ((_e320 / _e322) + vec2(2f));
        n_1 = 3i;
        norm = 0.0069444445f;
    }
    sum_1 = 0f;
    j = 0i;
    loop {
        let _e327 = j;
        let _e328 = n_1;
        if (_e327 < _e328) {
            i_2 = 0i;
            loop {
                let _e330 = i_2;
                let _e331 = n_1;
                if (_e330 < _e331) {
                    let _e333 = base;
                    let _e334 = i_2;
                    let _e337 = o[_e334][0u];
                    let _e338 = j;
                    let _e341 = o[_e338][1u];
                    let _e343 = texel;
                    let _e346 = (*bounds);
                    let _e348 = (*bounds);
                    tap_1 = clamp((_e333 + (vec2<f32>(_e337, _e341) * _e343)), _e346.xy, _e348.zw);
                    let _e351 = i_2;
                    let _e354 = w[_e351][0u];
                    let _e355 = j;
                    let _e358 = w[_e355][1u];
                    let _e360 = tap_1;
                    let _e361 = (*ref_);
                    let _e364 = vec3<f32>(_e360.x, _e360.y, _e361);
                    let _e367 = textureSampleCompare(shadowMap_image, shadowMap_sampler, _e364.xy, _e364.z);
                    let _e369 = sum_1;
                    sum_1 = (_e369 + ((_e354 * _e358) * _e367));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e371 = i_2;
                    i_2 = (_e371 + 1i);
                }
            }
            continue;
        } else {
            break;
        }
        continuing {
            let _e373 = j;
            j = (_e373 + 1i);
        }
    }
    let _e375 = sum_1;
    let _e376 = norm;
    return (_e375 * _e376);
}

fn shadowNoise_u0028_() -> f32 {
    var p_3: vec2<f32>;

    let _e210 = gl_FragCoord_1;
    let _e214 = frame.shadowParams[3u];
    p_3 = (_e210.xy + vec2((5.588238f * _e214)));
    let _e218 = p_3;
    return fract((52.982918f * fract(dot(_e218, vec2<f32>(0.06711056f, 0.00583715f)))));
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

    let _e226 = frame.shadowAtlas;
    let _e228 = (*radius_2);
    scale = (_e226.xy * _e228);
    let _e230 = shadowNoise_u0028_();
    angle = (_e230 * 6.2831855f);
    let _e232 = angle;
    let _e234 = angle;
    rot = vec2<f32>(cos(_e232), sin(_e234));
    let _e237 = (*taps);
    inv = (1f / f32(_e237));
    sum_2 = 0f;
    total = 0f;
    i_3 = 0i;
    loop {
        let _e240 = i_3;
        let _e241 = (*taps);
        if (_e240 < _e241) {
            let _e243 = i_3;
            let _e246 = inv;
            r2_ = ((f32(_e243) + 0.5f) * _e246);
            let _e248 = rot;
            let _e249 = r2_;
            o_1 = (_e248 * sqrt(_e249));
            let _e252 = r2_;
            w_1 = (1f - (0.5f * _e252));
            let _e255 = (*uv_5);
            let _e256 = o_1;
            let _e257 = scale;
            let _e260 = (*bounds_1);
            let _e262 = (*bounds_1);
            tap_2 = clamp((_e255 + (_e256 * _e257)), _e260.xy, _e262.zw);
            let _e265 = w_1;
            let _e266 = tap_2;
            let _e267 = (*ref_1);
            let _e270 = vec3<f32>(_e266.x, _e266.y, _e267);
            let _e273 = textureSampleCompare(shadowMap_image, shadowMap_sampler, _e270.xy, _e270.z);
            let _e275 = sum_2;
            sum_2 = (_e275 + (_e265 * _e273));
            let _e277 = w_1;
            let _e278 = total;
            total = (_e278 + _e277);
            let _e281 = rot[0u];
            let _e284 = rot[1u];
            let _e288 = rot[0u];
            let _e291 = rot[1u];
            rot = vec2<f32>(((_e281 * -0.7373688f) - (_e284 * 0.6754903f)), ((_e288 * 0.6754903f) + (_e291 * -0.7373688f)));
            continue;
        } else {
            break;
        }
        continuing {
            let _e295 = i_3;
            i_3 = (_e295 + 1i);
        }
    }
    let _e297 = sum_2;
    let _e298 = total;
    return (_e297 / _e298);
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

    let _e224 = frame.shadowLocal[2u];
    taps_1 = i32(_e224);
    let _e226 = taps_1;
    if (_e226 > 0i) {
        let _e228 = (*uv_6);
        param_7 = _e228;
        let _e229 = (*ref_2);
        param_8 = _e229;
        let _e230 = (*bounds_2);
        param_9 = _e230;
        let _e231 = (*radius_3);
        param_10 = _e231;
        let _e232 = taps_1;
        param_11 = _e232;
        let _e233 = shadowDisk_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b_i1_u003b((&param_7), (&param_8), (&param_9), (&param_10), (&param_11));
        return _e233;
    }
    let _e234 = (*uv_6);
    param_12 = _e234;
    let _e235 = (*ref_2);
    param_13 = _e235;
    let _e236 = (*bounds_2);
    param_14 = _e236;
    let _e237 = shadowPCF_u0028_vf2_u003b_f1_u003b_vf4_u003b((&param_12), (&param_13), (&param_14));
    return _e237;
}

fn tileBounds_u0028_vf2_u003b_vf2_u003b(origin: ptr<function, vec2<f32>>, size: ptr<function, vec2<f32>>) -> vec4<f32> {
    var halfTexel: vec2<f32>;

    let _e213 = frame.shadowAtlas;
    halfTexel = (_e213.xy * 0.5f);
    let _e216 = (*origin);
    let _e217 = halfTexel;
    let _e218 = (_e216 + _e217);
    let _e219 = (*origin);
    let _e220 = (*size);
    let _e222 = halfTexel;
    let _e223 = ((_e219 + _e220) - _e222);
    return vec4<f32>(_e218.x, _e218.y, _e223.x, _e223.y);
}

fn tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b(local_1: ptr<function, vec2<f32>>, ref_3: ptr<function, f32>, origin_1: ptr<function, vec2<f32>>, size_1: ptr<function, vec2<f32>>, radius_4: ptr<function, f32>) -> f32 {
    var param_15: vec2<f32>;
    var param_16: vec2<f32>;
    var param_17: vec2<f32>;
    var param_18: f32;
    var param_19: vec4<f32>;
    var param_20: f32;

    let _e220 = (*origin_1);
    let _e221 = (*local_1);
    let _e222 = (*size_1);
    let _e225 = (*origin_1);
    param_15 = _e225;
    let _e226 = (*size_1);
    param_16 = _e226;
    let _e227 = tileBounds_u0028_vf2_u003b_vf2_u003b((&param_15), (&param_16));
    param_17 = (_e220 + (_e221 * _e222));
    let _e228 = (*ref_3);
    param_18 = _e228;
    param_19 = _e227;
    let _e229 = (*radius_4);
    param_20 = _e229;
    let _e230 = shadowFilter_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b((&param_17), (&param_18), (&param_19), (&param_20));
    return _e230;
}

fn localShadow_u0028_u1_u003b_vf3_u003b_vf3_u003b_vf3_u003b(index: ptr<function, u32>, p_4: ptr<function, vec3<f32>>, ng_1: ptr<function, vec3<f32>>, l: ptr<function, vec3<f32>>) -> f32 {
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
    var phi_1078_: bool;
    var phi_1085_: bool;
    var phi_1092_: bool;
    var phi_1099_: bool;
    var phi_1186_: bool;

    let _e245 = frame.shadowInfo[2u];
    spots = u32(_e245);
    let _e247 = (*index);
    let _e248 = spots;
    if (_e247 < _e248) {
        let _e250 = (*index);
        let _e253 = frame.spotShadowParams[_e250];
        params = _e253;
        let _e254 = (*index);
        let _e257 = frame.spotShadowMatrices[_e254];
        let _e258 = (*p_4);
        clip0_ = (_e257 * vec4<f32>(_e258.x, _e258.y, _e258.z, 1f));
        let _e265 = params[2u];
        let _e267 = clip0_[3u];
        texel_1 = (_e265 * max(_e267, 0f));
        let _e270 = (*p_4);
        let _e271 = (*ng_1);
        let _e272 = texel_1;
        let _e275 = frame.shadowLocal[0u];
        let _e279 = (*l);
        let _e280 = texel_1;
        let _e283 = frame.shadowLocal[1u];
        q = ((_e270 + (_e271 * (_e272 * _e275))) + (_e279 * (_e280 * _e283)));
        let _e287 = (*index);
        let _e290 = frame.spotShadowMatrices[_e287];
        let _e291 = q;
        clip_1 = (_e290 * vec4<f32>(_e291.x, _e291.y, _e291.z, 1f));
        let _e298 = clip_1[3u];
        if (_e298 <= 0f) {
            return 1f;
        }
        let _e300 = clip_1;
        let _e303 = clip_1[3u];
        local_2 = (_e300.xyz / vec3(_e303));
        let _e307 = local_2[0u];
        let _e308 = (_e307 < 0f);
        phi_1078_ = _e308;
        if !(_e308) {
            let _e311 = local_2[0u];
            phi_1078_ = (_e311 > 1f);
        }
        let _e314 = phi_1078_;
        phi_1085_ = _e314;
        if !(_e314) {
            let _e317 = local_2[1u];
            phi_1085_ = (_e317 < 0f);
        }
        let _e320 = phi_1085_;
        phi_1092_ = _e320;
        if !(_e320) {
            let _e323 = local_2[1u];
            phi_1092_ = (_e323 > 1f);
        }
        let _e326 = phi_1092_;
        phi_1099_ = _e326;
        if !(_e326) {
            let _e329 = local_2[2u];
            phi_1099_ = (_e329 > 1f);
        }
        let _e332 = phi_1099_;
        if _e332 {
            return 1f;
        }
        let _e333 = local_2;
        param_21 = _e333.xy;
        let _e336 = local_2[2u];
        param_22 = _e336;
        let _e337 = params;
        param_23 = _e337.xy;
        let _e340 = frame.shadowTiles;
        param_24 = _e340.zw;
        let _e344 = frame.shadowLocal[3u];
        param_25 = _e344;
        let _e345 = tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b((&param_21), (&param_22), (&param_23), (&param_24), (&param_25));
        return _e345;
    }
    let _e346 = (*index);
    let _e347 = spots;
    point = (_e346 - _e347);
    let _e349 = point;
    let _e352 = frame.shadowInfo[3u];
    if (_e349 >= u32(_e352)) {
        return 1f;
    }
    let _e355 = point;
    let _e358 = frame.pointShadowPositions[_e355];
    position = _e358;
    let _e359 = point;
    let _e362 = frame.pointShadowParams[_e359];
    params_1 = _e362;
    let _e364 = position[3u];
    let _e365 = (*p_4);
    let _e366 = position;
    texel_2 = (_e364 * length((_e365 - _e366.xyz)));
    let _e371 = (*p_4);
    let _e372 = (*ng_1);
    let _e373 = texel_2;
    let _e376 = frame.shadowLocal[0u];
    let _e380 = (*l);
    let _e381 = texel_2;
    let _e384 = frame.shadowLocal[1u];
    let _e388 = position;
    d_5 = (((_e371 + (_e372 * (_e373 * _e376))) + (_e380 * (_e381 * _e384))) - _e388.xyz);
    let _e391 = d_5;
    a_5 = abs(_e391);
    let _e394 = a_5[0u];
    let _e396 = a_5[1u];
    let _e397 = (_e394 >= _e396);
    phi_1186_ = _e397;
    if _e397 {
        let _e399 = a_5[0u];
        let _e401 = a_5[2u];
        phi_1186_ = (_e399 >= _e401);
    }
    let _e404 = phi_1186_;
    if _e404 {
        let _e406 = d_5[0u];
        face = select(1i, 0i, (_e406 > 0f));
        let _e410 = a_5[0u];
        m = _e410;
    } else {
        let _e412 = a_5[1u];
        let _e414 = a_5[2u];
        if (_e412 >= _e414) {
            let _e417 = d_5[1u];
            face = select(3i, 2i, (_e417 > 0f));
            let _e421 = a_5[1u];
            m = _e421;
        } else {
            let _e423 = d_5[2u];
            face = select(5i, 4i, (_e423 > 0f));
            let _e427 = a_5[2u];
            m = _e427;
        }
    }
    let _e428 = m;
    if (_e428 <= 0f) {
        return 1f;
    }
    let _e430 = d_5;
    let _e431 = face;
    indexable_2 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
    let _e433 = indexable_2[_e431];
    let _e435 = d_5;
    let _e436 = face;
    indexable_3 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
    let _e438 = indexable_3[_e436];
    let _e441 = m;
    let _e444 = frame.shadowFaces[2u];
    st_1 = (vec2<f32>(dot(_e430, _e433), dot(_e435, _e438)) / vec2((_e441 * _e444)));
    let _e449 = params_1[2u];
    let _e451 = params_1[3u];
    let _e452 = m;
    ref_4 = (_e449 + (_e451 / _e452));
    let _e455 = ref_4;
    if (_e455 > 1f) {
        return 1f;
    }
    let _e457 = params_1;
    let _e459 = face;
    let _e468 = face;
    let _e473 = frame.shadowFaces;
    origin_2 = (_e457.xy + (vec2<f32>(f32((_e459 - (i32(floor((f32(_e459) / f32(3i)))) * 3i))), f32((_e468 / 3i))) * _e473.xy));
    let _e478 = st_1[0u];
    let _e482 = st_1[1u];
    param_26 = vec2<f32>((0.5f + (0.5f * _e478)), (0.5f - (0.5f * _e482)));
    let _e486 = ref_4;
    param_27 = _e486;
    let _e487 = origin_2;
    param_28 = _e487;
    let _e489 = frame.shadowFaces;
    param_29 = _e489.xy;
    let _e493 = frame.shadowLocal[3u];
    param_30 = _e493;
    let _e494 = tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b((&param_26), (&param_27), (&param_28), (&param_29), (&param_30));
    return _e494;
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

    let _e219 = (*i_4);
    let _e222 = lightPositions.data[_e219];
    position_1 = _e222;
    let _e223 = position_1;
    let _e225 = vWorldPos_1;
    toLight = (_e223.xyz - _e225);
    let _e227 = toLight;
    let _e228 = toLight;
    d2_ = dot(_e227, _e228);
    let _e230 = d2_;
    let _e232 = position_1[3u];
    x = (_e230 * _e232);
    let _e234 = x;
    let _e235 = x;
    window = clamp((1f - (_e234 * _e235)), 0f, 1f);
    let _e239 = toLight;
    let _e240 = d2_;
    (*l_1) = (_e239 * inverseSqrt(max(_e240, 0.00000001f)));
    let _e244 = (*i_4);
    let _e247 = lightColors.data[_e244];
    color = _e247;
    let _e248 = (*i_4);
    let _e251 = lightDirections.data[_e248];
    direction = _e251;
    let _e252 = (*l_1);
    let _e254 = direction;
    let _e258 = color[3u];
    let _e261 = direction[3u];
    cone = clamp(((dot(-(_e252), _e254.xyz) * _e258) + _e261), 0f, 1f);
    let _e264 = color;
    let _e266 = window;
    let _e267 = window;
    let _e269 = cone;
    let _e271 = cone;
    let _e273 = d2_;
    return (_e264.xyz * ((((_e266 * _e267) * _e269) * _e271) / max(_e273, 0.0001f)));
}

fn lightIndex_u0028_u1_u003b(i_5: ptr<function, u32>) -> u32 {
    var word: u32;

    let _e211 = (*i_5);
    word = (_e211 / 3u);
    let _e213 = word;
    let _e216 = word;
    let _e221 = lightIndices.data[(_e213 >> bitcast<u32>(2i))][(_e216 & 3u)];
    let _e222 = (*i_5);
    let _e223 = word;
    return ((_e221 >> bitcast<u32>(((_e222 - (_e223 * 3u)) * 10u))) & 1023u);
}

fn clusterLights_u0028_() -> vec2<u32> {
    var depth: f32;
    var tile: vec2<f32>;
    var slice: f32;
    var cluster: u32;
    var cell: u32;

    let _e215 = frame.viewDepth;
    let _e217 = vWorldPos_1;
    let _e221 = frame.viewDepth[3u];
    depth = (dot(_e215.xyz, _e217) + _e221);
    let _e223 = gl_FragCoord_1;
    let _e226 = frame.clusterScale;
    let _e231 = frame.clusterGrid;
    tile = clamp(floor((_e223.xy * _e226.xy)), vec2<f32>(0f, 0f), (_e231.xy - vec2(1f)));
    let _e236 = depth;
    let _e241 = frame.clusterScale[2u];
    let _e245 = frame.clusterScale[3u];
    let _e250 = frame.clusterGrid[2u];
    slice = clamp(floor(((log2(max(_e236, 0.000001f)) * _e241) + _e245)), 0f, (_e250 - 1f));
    let _e253 = slice;
    let _e256 = frame.clusterGrid[1u];
    let _e259 = tile[1u];
    let _e263 = frame.clusterGrid[0u];
    let _e266 = tile[0u];
    cluster = u32(((((_e253 * _e256) + _e259) * _e263) + _e266));
    let _e269 = cluster;
    let _e272 = cluster;
    let _e277 = lightCells.data[(_e269 >> bitcast<u32>(2i))][(_e272 & 3u)];
    cell = _e277;
    let _e278 = cell;
    let _e280 = cell;
    return vec2<u32>((_e278 & 65535u), (_e280 >> bitcast<u32>(16i)));
}

fn hemisphere_u0028_vf3_u003b(d_6: ptr<function, vec3<f32>>) -> vec3<f32> {
    let _e211 = frame.groundColor;
    let _e214 = frame.skyColor;
    let _e217 = (*d_6)[1u];
    let _e224 = frame.skyColor[3u];
    return (mix(_e211.xyz, _e214.xyz, vec3(((_e217 * 0.5f) + 0.5f))) * _e224);
}

fn shBasis_u0028_vf3_u003b_f1_u005b_9_u005d_u003b(d_7: ptr<function, vec3<f32>>, y: ptr<function, array<f32, 9>>) {
    (*y)[0i] = 0.282095f;
    let _e213 = (*d_7)[1u];
    (*y)[1i] = (0.488603f * _e213);
    let _e217 = (*d_7)[2u];
    (*y)[2i] = (0.488603f * _e217);
    let _e221 = (*d_7)[0u];
    (*y)[3i] = (0.488603f * _e221);
    let _e225 = (*d_7)[0u];
    let _e228 = (*d_7)[1u];
    (*y)[4i] = ((1.092548f * _e225) * _e228);
    let _e232 = (*d_7)[1u];
    let _e235 = (*d_7)[2u];
    (*y)[5i] = ((1.092548f * _e232) * _e235);
    let _e239 = (*d_7)[2u];
    let _e242 = (*d_7)[2u];
    (*y)[6i] = (0.315392f * (((3f * _e239) * _e242) - 1f));
    let _e248 = (*d_7)[0u];
    let _e251 = (*d_7)[2u];
    (*y)[7i] = ((1.092548f * _e248) * _e251);
    let _e255 = (*d_7)[0u];
    let _e257 = (*d_7)[0u];
    let _e260 = (*d_7)[1u];
    let _e262 = (*d_7)[1u];
    (*y)[8i] = (0.546274f * ((_e255 * _e257) - (_e260 * _e262)));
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

    let _e217 = (*n_2);
    param_31 = _e217;
    let _e219 = frame.environment;
    param_32 = _e219.zw;
    let _e221 = environmentDirection_u0028_vf3_u003b_vf2_u003b((&param_31), (&param_32));
    param_33 = _e221;
    shBasis_u0028_vf3_u003b_f1_u005b_9_u005d_u003b((&param_33), (&param_34));
    let _e222 = param_34;
    y_1 = _e222;
    sum_3 = vec3<f32>(0f, 0f, 0f);
    i_6 = 0i;
    loop {
        let _e223 = i_6;
        if (_e223 < 9i) {
            let _e225 = i_6;
            let _e228 = textureLoad(environmentAtlas, (vec2<i32>(496i, 256i) + vec2<i32>(_e225, 0i)), 0i);
            let _e230 = i_6;
            let _e232 = y_1[_e230];
            let _e234 = sum_3;
            sum_3 = (_e234 + (_e228.xyz * _e232));
            continue;
        } else {
            break;
        }
        continuing {
            let _e236 = i_6;
            i_6 = (_e236 + 1i);
        }
    }
    let _e238 = sum_3;
    let _e242 = frame.environment[1u];
    return (max(_e238, vec3<f32>(0f, 0f, 0f)) * _e242);
}

fn contactShadow_u0028_vf3_u003b_vf3_u003b_vf3_u003b(p_5: ptr<function, vec3<f32>>, ng_2: ptr<function, vec3<f32>>, l_2: ptr<function, vec3<f32>>) -> f32 {
    var facing_1: f32;
    var shift: i32;
    var pixel: vec2<i32>;
    var at: vec2<f32>;
    var base_1: vec2<i32>;
    var width: i32;
    var depth_1: f32;
    var tolerance_1: f32;
    var sum_4: f32;
    var total_1: f32;
    var y_2: i32;
    var x_1: i32;
    var q_1: vec2<i32>;
    var d_8: vec2<f32>;
    var weight_1: f32;
    var word_1: u32;
    var visibility: f32;
    var phi_1399_: bool;
    var phi_1407_: bool;
    var phi_1456_: bool;

    let _e229 = (*ng_2);
    let _e230 = (*l_2);
    facing_1 = smoothstep(0f, 0.1f, dot(_e229, _e230));
    let _e235 = frame.shadowInfo[1u];
    let _e237 = facing_1;
    if ((_e235 < 0.5f) || (_e237 <= 0f)) {
        return 1f;
    }
    let _e242 = frame.shadowFaces[3u];
    shift = i32(_e242);
    let _e244 = gl_FragCoord_1;
    pixel = vec2<i32>(_e244.xy);
    let _e247 = pixel;
    let _e249 = shift;
    at = (vec2<f32>(_e247) / vec2(f32((1i << bitcast<u32>(_e249)))));
    let _e255 = pixel;
    let _e256 = shift;
    base_1 = (_e255 >> bitcast<vec2<u32>>(vec2(_e256)));
    let _e262 = frame.shadowInfo[1u];
    width = i32(_e262);
    let _e265 = frame.shadowDepthRow;
    let _e267 = (*p_5);
    let _e271 = frame.shadowDepthRow[3u];
    depth_1 = (dot(_e265.xyz, _e267) + _e271);
    let _e273 = depth_1;
    tolerance_1 = ((0.01f * _e273) + 0.002f);
    sum_4 = 0f;
    total_1 = 0f;
    y_2 = -1i;
    loop {
        let _e276 = y_2;
        if (_e276 <= 1i) {
            x_1 = -1i;
            loop {
                let _e278 = x_1;
                if (_e278 <= 1i) {
                    let _e280 = base_1;
                    let _e281 = x_1;
                    let _e282 = y_2;
                    q_1 = (_e280 + vec2<i32>(_e281, _e282));
                    let _e286 = q_1[0u];
                    let _e287 = (_e286 < 0i);
                    phi_1399_ = _e287;
                    if !(_e287) {
                        let _e290 = q_1[1u];
                        phi_1399_ = (_e290 < 0i);
                    }
                    let _e293 = phi_1399_;
                    phi_1407_ = _e293;
                    if !(_e293) {
                        let _e296 = q_1[0u];
                        let _e297 = width;
                        phi_1407_ = (_e296 >= _e297);
                    }
                    let _e300 = phi_1407_;
                    if _e300 {
                        continue;
                    }
                    let _e301 = at;
                    let _e302 = q_1;
                    d_8 = max((vec2<f32>(1.5f, 1.5f) - abs((_e301 - vec2<f32>(_e302)))), vec2<f32>(0f, 0f));
                    let _e309 = d_8[0u];
                    let _e311 = d_8[1u];
                    weight_1 = (_e309 * _e311);
                    let _e314 = q_1[1u];
                    let _e315 = width;
                    let _e318 = q_1[0u];
                    let _e322 = contactMask.words[((_e314 * _e315) + _e318)];
                    word_1 = _e322;
                    let _e323 = weight_1;
                    let _e324 = (_e323 <= 0f);
                    phi_1456_ = _e324;
                    if !(_e324) {
                        let _e326 = word_1;
                        let _e329 = depth_1;
                        let _e332 = tolerance_1;
                        phi_1456_ = (abs((bitcast<f32>((_e326 & 4294967040u)) - _e329)) > _e332);
                    }
                    let _e335 = phi_1456_;
                    if _e335 {
                        continue;
                    }
                    let _e336 = weight_1;
                    let _e337 = word_1;
                    let _e341 = sum_4;
                    sum_4 = (_e341 + (_e336 * f32((_e337 & 255u))));
                    let _e343 = weight_1;
                    let _e344 = total_1;
                    total_1 = (_e344 + _e343);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e346 = x_1;
                    x_1 = (_e346 + 1i);
                }
            }
            continue;
        } else {
            break;
        }
        continuing {
            let _e348 = y_2;
            y_2 = (_e348 + 1i);
        }
    }
    let _e350 = total_1;
    if (_e350 <= 0f) {
        return 1f;
    }
    let _e352 = sum_4;
    let _e353 = total_1;
    visibility = (_e352 / (255f * _e353));
    let _e356 = visibility;
    let _e357 = facing_1;
    return mix(1f, _e356, _e357);
}

fn cascadeShadowSoft_u0028_i1_u003b_vf3_u003b_f1_u003b(c_1: ptr<function, i32>, p_6: ptr<function, vec3<f32>>, radius_5: ptr<function, f32>) -> f32 {
    var local_3: vec3<f32>;
    var origin_3: vec2<f32>;
    var param_35: vec2<f32>;
    var param_36: f32;
    var param_37: vec2<f32>;
    var param_38: vec2<f32>;
    var param_39: f32;
    var phi_769_: bool;
    var phi_776_: bool;
    var phi_783_: bool;

    let _e219 = (*c_1);
    let _e222 = frame.cascadeMatrices[_e219];
    let _e223 = (*p_6);
    local_3 = (_e222 * vec4<f32>(_e223.x, _e223.y, _e223.z, 1f)).xyz;
    let _e231 = local_3[0u];
    let _e232 = (_e231 < 0f);
    phi_769_ = _e232;
    if !(_e232) {
        let _e235 = local_3[0u];
        phi_769_ = (_e235 > 1f);
    }
    let _e238 = phi_769_;
    phi_776_ = _e238;
    if !(_e238) {
        let _e241 = local_3[1u];
        phi_776_ = (_e241 < 0f);
    }
    let _e244 = phi_776_;
    phi_783_ = _e244;
    if !(_e244) {
        let _e247 = local_3[1u];
        phi_783_ = (_e247 > 1f);
    }
    let _e250 = phi_783_;
    if _e250 {
        return 1f;
    }
    let _e251 = (*c_1);
    let _e254 = (*c_1);
    let _e260 = frame.shadowTiles;
    origin_3 = (vec2<f32>(f32((_e251 & 1i)), f32((_e254 >> bitcast<u32>(1i)))) * _e260.xy);
    let _e264 = local_3[2u];
    let _e266 = (*c_1);
    let _e269 = frame.cascadeBiases[_e266];
    let _e271 = local_3;
    param_35 = _e271.xy;
    param_36 = (min(_e264, 1f) - _e269);
    let _e273 = origin_3;
    param_37 = _e273;
    let _e275 = frame.shadowTiles;
    param_38 = _e275.xy;
    let _e277 = (*radius_5);
    param_39 = _e277;
    let _e278 = tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b((&param_35), (&param_36), (&param_37), (&param_38), (&param_39));
    return _e278;
}

fn cascadeFilterRadius_u0028_i1_u003b(c_2: ptr<function, i32>) -> f32 {
    var m0_: mat4x4<f32>;
    var m_1: mat4x4<f32>;
    var ratio: f32;

    let _e215 = frame.shadowLocal[2u];
    if (_e215 <= 0f) {
        let _e219 = frame.shadowAtlas[2u];
        return _e219;
    }
    let _e222 = frame.cascadeMatrices[0i];
    m0_ = _e222;
    let _e223 = (*c_2);
    let _e226 = frame.cascadeMatrices[_e223];
    m_1 = _e226;
    let _e229 = m_1[0][0u];
    let _e232 = m_1[1][0u];
    let _e235 = m_1[2][0u];
    let _e240 = m0_[0][0u];
    let _e243 = m0_[1][0u];
    let _e246 = m0_[2][0u];
    ratio = (length(vec3<f32>(_e229, _e232, _e235)) / length(vec3<f32>(_e240, _e243, _e246)));
    let _e252 = frame.shadowLocal[3u];
    let _e253 = ratio;
    let _e257 = frame.shadowLocal[3u];
    return max((_e252 * _e253), min(_e257, 1f));
}

fn directionalShadow_u0028_vf3_u003b_vf3_u003b_vf3_u003b(p_7: ptr<function, vec3<f32>>, ng_3: ptr<function, vec3<f32>>, tint: ptr<function, vec3<f32>>) -> f32 {
    var count: i32;
    var depth_2: f32;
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
    var phi_857_: bool;

    (*tint) = vec3<f32>(1f, 1f, 1f);
    let _e235 = frame.shadowInfo[0u];
    count = i32(_e235);
    let _e238 = frame.shadowDepthRow;
    let _e240 = (*p_7);
    let _e244 = frame.shadowDepthRow[3u];
    depth_2 = (dot(_e238.xyz, _e240) + _e244);
    c_3 = 0i;
    loop {
        let _e246 = c_3;
        let _e247 = count;
        let _e249 = (_e246 < (_e247 - 1i));
        phi_857_ = _e249;
        if _e249 {
            let _e250 = depth_2;
            let _e251 = c_3;
            let _e254 = frame.cascadeSplits[_e251];
            phi_857_ = (_e250 > _e254);
        }
        let _e257 = phi_857_;
        if _e257 {
            let _e258 = c_3;
            c_3 = (_e258 + 1i);
            continue;
        } else {
            break;
        }
    }
    let _e260 = depth_2;
    let _e261 = c_3;
    let _e264 = frame.cascadeSplits[_e261];
    if (_e260 > _e264) {
        return 1f;
    }
    let _e266 = (*ng_3);
    let _e268 = frame.lightDir;
    nl = dot(_e266, normalize(_e268.xyz));
    let _e272 = nl;
    let _e273 = nl;
    grazing = sqrt(max((1f - (_e272 * _e273)), 0f));
    let _e278 = c_3;
    param_40 = _e278;
    let _e279 = cascadeFilterRadius_u0028_i1_u003b((&param_40));
    r_2 = _e279;
    let _e280 = (*p_7);
    let _e281 = (*ng_3);
    let _e282 = c_3;
    let _e285 = frame.cascadeNormalOffsets[_e282];
    let _e286 = r_2;
    let _e287 = grazing;
    let _e293 = c_3;
    param_41 = _e293;
    param_42 = (_e280 + (_e281 * (_e285 * (1f + (_e286 * _e287)))));
    let _e294 = r_2;
    param_43 = _e294;
    let _e295 = cascadeShadowSoft_u0028_i1_u003b_vf3_u003b_f1_u003b((&param_41), (&param_42), (&param_43));
    s_1 = _e295;
    let _e296 = c_3;
    indexable_4 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
    let _e298 = indexable_4[_e296];
    t_2 = _e298;
    let _e299 = c_3;
    let _e302 = frame.cascadeBlendStarts[_e299];
    start = _e302;
    let _e303 = depth_2;
    let _e304 = start;
    if (_e303 > _e304) {
        let _e306 = depth_2;
        let _e307 = start;
        let _e309 = c_3;
        let _e312 = frame.cascadeSplits[_e309];
        let _e313 = start;
        f_2 = ((_e306 - _e307) / (_e312 - _e313));
        let _e316 = c_3;
        let _e318 = count;
        if ((_e316 + 1i) < _e318) {
            let _e320 = c_3;
            param_44 = (_e320 + 1i);
            let _e322 = cascadeFilterRadius_u0028_i1_u003b((&param_44));
            r1_ = _e322;
            let _e323 = s_1;
            let _e324 = c_3;
            let _e326 = (*p_7);
            let _e327 = (*ng_3);
            let _e328 = c_3;
            let _e332 = frame.cascadeNormalOffsets[(_e328 + 1i)];
            let _e333 = r1_;
            let _e334 = grazing;
            param_45 = (_e324 + 1i);
            param_46 = (_e326 + (_e327 * (_e332 * (1f + (_e333 * _e334)))));
            let _e340 = r1_;
            param_47 = _e340;
            let _e341 = cascadeShadowSoft_u0028_i1_u003b_vf3_u003b_f1_u003b((&param_45), (&param_46), (&param_47));
            let _e342 = f_2;
            s_1 = mix(_e323, _e341, _e342);
            let _e344 = t_2;
            let _e345 = c_3;
            indexable_5 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
            let _e348 = indexable_5[(_e345 + 1i)];
            let _e349 = f_2;
            t_2 = mix(_e344, _e348, vec3(_e349));
        } else {
            let _e352 = s_1;
            let _e353 = f_2;
            s_1 = mix(_e352, 1f, _e353);
        }
    }
    let _e357 = frame.shadowAtlas[3u];
    if (_e357 > 0.5f) {
        let _e359 = t_2;
        (*tint) = _e359;
    }
    let _e360 = s_1;
    return _e360;
}

fn graphSurface_u0028_() {
    var a_6: vec4<f32>;
    var b_2: vec4<f32>;
    var c_4: vec4<f32>;
    var d_9: vec4<f32>;
    var e: vec4<f32>;
    var v: vec4<f32>;

    let _e215 = gUV;
    let _e216 = textureSample(baseColorMap, materialSampler, _e215);
    a_6 = _e216;
    let _e217 = gUV;
    let _e218 = textureSample(metallicRoughnessMap, materialSampler, _e217);
    b_2 = _e218;
    let _e219 = gUV;
    let _e220 = textureSample(normalMap, materialSampler, _e219);
    c_4 = _e220;
    let _e221 = gUV;
    let _e222 = textureSample(occlusionMap, materialSampler, _e221);
    d_9 = _e222;
    let _e223 = gUV;
    let _e224 = textureSample(emissiveMap, materialSampler, _e223);
    e = _e224;
    let _e227 = graphValues.values[0i];
    v = _e227;
    let _e228 = a_6;
    let _e230 = gVertexColor;
    let _e233 = v;
    let _e236 = gPosition;
    let _e237 = gNormal;
    let _e239 = gView;
    let _e241 = gTime;
    gBaseColor = (((_e228.xyz * _e230.xyz) * _e233.xyz) + (((_e236 + _e237) + _e239) * _e241));
    let _e245 = a_6[3u];
    let _e247 = v[3u];
    gOpacity = (_e245 * _e247);
    let _e249 = c_4;
    gNormalTS = ((_e249.xyz * 2f) - vec3(1f));
    let _e255 = b_2[2u];
    gMetallic = _e255;
    let _e257 = b_2[1u];
    gRoughness = _e257;
    let _e258 = e;
    gEmissive = _e258.xyz;
    let _e261 = d_9[0u];
    gOcclusion = _e261;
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
    var l_3: vec3<f32>;
    var v_1: vec3<f32>;
    var h: vec3<f32>;
    var ng_4: vec3<f32>;
    var receivesShadows: bool;
    var shadow: f32;
    var cascadeTint: vec3<f32>;
    var param_48: vec3<f32>;
    var param_49: vec3<f32>;
    var param_50: vec3<f32>;
    var param_51: vec3<f32>;
    var param_52: vec3<f32>;
    var param_53: vec3<f32>;
    var light: vec3<f32>;
    var ao: f32;
    var vertexAO: f32;
    var ndotl: f32;
    var diffuse: vec3<f32>;
    var specular: vec3<f32>;
    var ambient: vec3<f32>;
    var local_5: vec3<f32>;
    var param_54: vec3<f32>;
    var param_55: vec3<f32>;
    var color_1: vec3<f32>;
    var cell_1: vec2<u32>;
    var i_7: u32;
    var li: u32;
    var param_56: u32;
    var radiance: vec3<f32>;
    var pl: vec3<f32>;
    var param_57: u32;
    var param_58: vec3<f32>;
    var param_59: u32;
    var param_60: vec3<f32>;
    var param_61: vec3<f32>;
    var param_62: vec3<f32>;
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
    var param_63: vec3<f32>;
    var param_64: f32;
    var specular_1: vec3<f32>;
    var param_65: f32;
    var param_66: f32;
    var param_67: f32;
    var param_68: f32;
    var param_69: f32;
    var direct: vec3<f32>;
    var through: f32;
    var toward: f32;
    var dfg: vec2<f32>;
    var param_70: f32;
    var param_71: f32;
    var irradiance: vec3<f32>;
    var param_72: vec3<f32>;
    var reflected: vec3<f32>;
    var param_73: vec3<f32>;
    var param_74: f32;
    var param_75: f32;
    var param_76: f32;
    var param_77: vec3<f32>;
    var param_78: vec3<f32>;
    var param_79: vec3<f32>;
    var param_80: vec3<f32>;
    var param_81: vec3<f32>;
    var param_82: f32;
    var specularAmbient: vec3<f32>;
    var ambient_1: vec3<f32>;
    var cell_2: vec2<u32>;
    var i_8: u32;
    var li_1: u32;
    var param_83: u32;
    var radiance_1: vec3<f32>;
    var pl_1: vec3<f32>;
    var param_84: u32;
    var param_85: vec3<f32>;
    var param_86: u32;
    var param_87: vec3<f32>;
    var param_88: vec3<f32>;
    var param_89: vec3<f32>;
    var ph_1: vec3<f32>;
    var pNoL: f32;
    var pNoH: f32;
    var pF: vec3<f32>;
    var param_90: vec3<f32>;
    var param_91: f32;
    var pSpecular: vec3<f32>;
    var param_92: f32;
    var param_93: f32;
    var param_94: f32;
    var param_95: f32;
    var param_96: f32;
    var dist: f32;
    var fog: f32;
    var k: f32;
    var toEye: vec3<f32>;
    var x_2: f32;
    var span: f32;
    var local_6: f32;
    var atEye: f32;
    var rgb: vec3<f32>;
    var param_97: vec4<f32>;
    var param_98: vec4<f32>;
    var phi_2447_: bool;
    var phi_2504_: bool;
    var phi_2947_: bool;

    let _e333 = vUV_1;
    gUV = _e333;
    let _e334 = vWorldPos_1;
    gPosition = _e334;
    let _e335 = vNormal_1;
    gNormal = normalize(_e335);
    let _e338 = frame.cameraPos;
    let _e340 = vWorldPos_1;
    gView = normalize((_e338.xyz - _e340));
    let _e343 = vColor_1;
    gVertexColor = _e343;
    let _e346 = graphPush.params[0u];
    gTime = _e346;
    graphSurface_u0028_();
    let _e347 = vColor_1;
    let _e349 = gBaseColor;
    albedo = (_e347.xyz * max(_e349, vec3<f32>(0f, 0f, 0f)));
    let _e353 = vColor_1[3u];
    let _e354 = gOpacity;
    opacity = (_e353 * clamp(_e354, 0f, 1f));
    let _e359 = graphPush.params[1u];
    if (_e359 > 0.5f) {
        let _e361 = gOpacity;
        let _e364 = graphPush.params[2u];
        if (_e361 < _e364) {
            discard;
        }
        let _e367 = vColor_1[3u];
        opacity = _e367;
    }
    let _e368 = vNormal_1;
    n_3 = normalize(_e368);
    let _e370 = vTangent_1;
    let _e372 = n_3;
    let _e373 = n_3;
    let _e374 = vTangent_1;
    gt = (_e370.xyz - (_e372 * dot(_e373, _e374.xyz)));
    let _e379 = gt;
    let _e380 = gt;
    let _e382 = (dot(_e379, _e380) > 0.000000000001f);
    phi_2447_ = _e382;
    if _e382 {
        let _e383 = gNormalTS;
        let _e384 = gNormalTS;
        phi_2447_ = (dot(_e383, _e384) > 0.000000000001f);
    }
    let _e388 = phi_2447_;
    if _e388 {
        let _e389 = gt;
        gt = normalize(_e389);
        let _e391 = n_3;
        let _e392 = gt;
        let _e395 = vTangent_1[3u];
        gb = (cross(_e391, _e392) * select(1f, -1f, (_e395 < 0f)));
        let _e399 = gNormalTS;
        m_2 = normalize(_e399);
        let _e401 = gt;
        let _e403 = m_2[0u];
        let _e405 = gb;
        let _e407 = m_2[1u];
        let _e410 = n_3;
        let _e412 = m_2[2u];
        n_3 = normalize((((_e401 * _e403) + (_e405 * _e407)) + (_e410 * _e412)));
    }
    let _e418 = material.emissive[3u];
    pbr = (_e418 > 0.5f);
    let _e420 = pbr;
    if _e420 {
        let _e423 = material.params[2u];
        local_4 = clamp(_e423, 0f, 1f);
    } else {
        local_4 = 0f;
    }
    let _e425 = local_4;
    translucency = _e425;
    let _e426 = pbr;
    phi_2504_ = _e426;
    if _e426 {
        let _e427 = gl_FrontFacing_1;
        phi_2504_ = !(_e427);
    }
    let _e430 = phi_2504_;
    let _e431 = translucency;
    if (_e430 && (_e431 <= 0f)) {
        let _e434 = n_3;
        n_3 = -(_e434);
    }
    let _e437 = frame.lightDir;
    l_3 = normalize(_e437.xyz);
    let _e441 = frame.cameraPos;
    let _e443 = vWorldPos_1;
    v_1 = normalize((_e441.xyz - _e443));
    let _e446 = l_3;
    let _e447 = v_1;
    h = normalize((_e446 + _e447));
    let _e450 = vNormal_1;
    let _e452 = gl_FrontFacing_1;
    ng_4 = (normalize(_e450) * select(-1f, 1f, _e452));
    let _e456 = vParams_1[0u];
    receivesShadows = (_e456 > 0.5f);
    shadow = 1f;
    let _e460 = frame.lightColor[3u];
    let _e462 = receivesShadows;
    if ((_e460 > 0.5f) && _e462) {
        let _e464 = vWorldPos_1;
        param_48 = _e464;
        let _e465 = ng_4;
        param_49 = _e465;
        let _e466 = directionalShadow_u0028_vf3_u003b_vf3_u003b_vf3_u003b((&param_48), (&param_49), (&param_50));
        let _e467 = param_50;
        cascadeTint = _e467;
        shadow = _e466;
        let _e468 = shadow;
        if (_e468 > 0f) {
            let _e470 = vWorldPos_1;
            param_51 = _e470;
            let _e471 = ng_4;
            param_52 = _e471;
            let _e472 = l_3;
            param_53 = _e472;
            let _e473 = contactShadow_u0028_vf3_u003b_vf3_u003b_vf3_u003b((&param_51), (&param_52), (&param_53));
            let _e474 = shadow;
            shadow = (_e474 * _e473);
        }
        let _e476 = cascadeTint;
        let _e477 = albedo;
        albedo = (_e477 * _e476);
    }
    let _e480 = frame.lightColor;
    let _e484 = frame.lightDir[3u];
    light = (_e480.xyz * _e484);
    let _e486 = gOcclusion;
    ao = clamp(_e486, 0f, 1f);
    let _e489 = vTangent_1[3u];
    vertexAO = abs(_e489);
    let _e491 = vertexAO;
    if (_e491 > 0f) {
        let _e493 = vertexAO;
        let _e495 = ao;
        ao = (_e495 * min(_e493, 1f));
    }
    let _e497 = pbr;
    if !(_e497) {
        let _e499 = n_3;
        let _e500 = l_3;
        ndotl = dot(_e499, _e500);
        let _e502 = ndotl;
        let _e504 = light;
        diffuse = (_e504 * max(_e502, 0f));
        let _e506 = n_3;
        let _e507 = h;
        let _e512 = material.params[3u];
        let _e516 = material.params[2u];
        let _e518 = ndotl;
        let _e521 = light;
        specular = (_e521 * ((pow(max(dot(_e506, _e507), 0f), _e512) * _e516) * step(0f, _e518)));
        let _e525 = frame.environment[0u];
        if (_e525 > 0.5f) {
            let _e527 = n_3;
            param_54 = _e527;
            let _e528 = environmentIrradiance_u0028_vf3_u003b((&param_54));
            local_5 = _e528;
        } else {
            let _e529 = n_3;
            param_55 = _e529;
            let _e530 = hemisphere_u0028_vf3_u003b((&param_55));
            local_5 = _e530;
        }
        let _e531 = local_5;
        let _e532 = ao;
        ambient = (_e531 * _e532);
        let _e534 = albedo;
        let _e535 = ambient;
        let _e536 = diffuse;
        let _e537 = shadow;
        let _e541 = specular;
        let _e542 = shadow;
        color_1 = ((_e534 * (_e535 + (_e536 * _e537))) + (_e541 * _e542));
        let _e547 = frame.clusterGrid[3u];
        if (_e547 > 0.5f) {
            let _e549 = clusterLights_u0028_();
            cell_1 = _e549;
            let _e551 = cell_1[0u];
            i_7 = _e551;
            loop {
                let _e552 = i_7;
                let _e554 = cell_1[0u];
                let _e556 = cell_1[1u];
                if (_e552 < (_e554 + _e556)) {
                    let _e559 = i_7;
                    param_56 = _e559;
                    let _e560 = lightIndex_u0028_u1_u003b((&param_56));
                    li = _e560;
                    let _e561 = li;
                    param_57 = _e561;
                    let _e562 = punctualRadiance_u0028_u1_u003b_vf3_u003b((&param_57), (&param_58));
                    let _e563 = param_58;
                    pl = _e563;
                    radiance = _e562;
                    let _e564 = receivesShadows;
                    if _e564 {
                        let _e565 = li;
                        param_59 = _e565;
                        let _e566 = vWorldPos_1;
                        param_60 = _e566;
                        let _e567 = ng_4;
                        param_61 = _e567;
                        let _e568 = pl;
                        param_62 = _e568;
                        let _e569 = localShadow_u0028_u1_u003b_vf3_u003b_vf3_u003b_vf3_u003b((&param_59), (&param_60), (&param_61), (&param_62));
                        let _e570 = radiance;
                        radiance = (_e570 * _e569);
                    }
                    let _e572 = n_3;
                    let _e573 = pl;
                    pndotl = dot(_e572, _e573);
                    let _e575 = pl;
                    let _e576 = v_1;
                    ph = normalize((_e575 + _e576));
                    let _e579 = albedo;
                    let _e580 = pndotl;
                    let _e583 = radiance;
                    let _e585 = n_3;
                    let _e586 = ph;
                    let _e591 = material.params[3u];
                    let _e595 = material.params[2u];
                    let _e597 = pndotl;
                    let _e600 = radiance;
                    let _e603 = color_1;
                    color_1 = (_e603 + (((_e579 * max(_e580, 0f)) * _e583) + (_e600 * ((pow(max(dot(_e585, _e586), 0f), _e591) * _e595) * step(0f, _e597)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e605 = i_7;
                    i_7 = (_e605 + bitcast<u32>(1i));
                }
            }
        }
    } else {
        let _e608 = gMetallic;
        metallic = clamp(_e608, 0f, 1f);
        let _e610 = gRoughness;
        roughness_4 = clamp(_e610, 0.045f, 1f);
        let _e612 = roughness_4;
        let _e613 = roughness_4;
        a_7 = (_e612 * _e613);
        let _e615 = albedo;
        let _e616 = metallic;
        diffuseColor = (_e615 * (1f - _e616));
        let _e619 = albedo;
        let _e620 = metallic;
        f0_1 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e619, vec3(_e620));
        let _e623 = n_3;
        sn = _e623;
        let _e624 = translucency;
        if (_e624 > 0f) {
            let _e626 = vWorldPos_1;
            let _e627 = dpdx(_e626);
            let _e628 = vWorldPos_1;
            let _e629 = dpdy(_e628);
            face_1 = cross(_e627, _e629);
            let _e631 = face_1;
            let _e632 = face_1;
            if (dot(_e631, _e632) > 0.00000000000000000001f) {
                let _e635 = face_1;
                let _e637 = face_1;
                let _e638 = v_1;
                let _e643 = n_3;
                let _e644 = vNormal_1;
                sn = normalize(((normalize(_e635) * select(1f, -1f, (dot(_e637, _e638) < 0f))) + (_e643 - normalize(_e644))));
            }
        }
        let _e649 = sn;
        let _e650 = v_1;
        NoV_3 = max(dot(_e649, _e650), 0.0001f);
        let _e653 = n_3;
        let _e654 = l_3;
        NoL_1 = clamp(dot(_e653, _e654), 0f, 1f);
        let _e657 = sn;
        let _e658 = l_3;
        sNoL = clamp(dot(_e657, _e658), 0f, 1f);
        let _e661 = sn;
        let _e662 = h;
        NoH_1 = clamp(dot(_e661, _e662), 0f, 1f);
        let _e665 = v_1;
        let _e666 = h;
        VoH_1 = clamp(dot(_e665, _e666), 0f, 1f);
        let _e669 = translucency;
        if (_e669 > 0f) {
            let _e671 = NoV_3;
            NoV_3 = max(_e671, 0.5f);
            let _e673 = VoH_1;
            VoH_1 = max(_e673, 0.5f);
        }
        let _e675 = f0_1;
        param_63 = _e675;
        let _e676 = VoH_1;
        param_64 = _e676;
        let _e677 = fresnelSchlick_u0028_vf3_u003b_f1_u003b((&param_63), (&param_64));
        F = _e677;
        let _e678 = NoH_1;
        param_65 = _e678;
        let _e679 = a_7;
        param_66 = _e679;
        let _e680 = distributionGGX_u0028_f1_u003b_f1_u003b((&param_65), (&param_66));
        let _e681 = NoV_3;
        param_67 = _e681;
        let _e682 = sNoL;
        param_68 = _e682;
        let _e683 = a_7;
        param_69 = _e683;
        let _e684 = visibilitySmithGGXCorrelated_u0028_f1_u003b_f1_u003b_f1_u003b((&param_67), (&param_68), (&param_69));
        let _e686 = F;
        specular_1 = ((_e686 * (_e680 * _e684)) * 3.1415927f);
        let _e689 = F;
        let _e691 = diffuseColor;
        let _e693 = NoL_1;
        let _e695 = specular_1;
        let _e696 = sNoL;
        let _e699 = light;
        let _e701 = shadow;
        direct = ((((((vec3<f32>(1f, 1f, 1f) - _e689) * _e691) * _e693) + (_e695 * _e696)) * _e699) * _e701);
        let _e703 = translucency;
        if (_e703 > 0f) {
            let _e705 = sn;
            let _e706 = l_3;
            through = clamp(-(dot(_e705, _e706)), 0f, 1f);
            let _e710 = v_1;
            let _e712 = l_3;
            toward = pow(clamp(dot(-(_e710), _e712), 0f, 1f), 3f);
            let _e716 = diffuseColor;
            let _e717 = light;
            let _e719 = shadow;
            let _e721 = translucency;
            let _e723 = through;
            let _e725 = toward;
            let _e729 = direct;
            direct = (_e729 + (((((_e716 * _e717) * _e719) * _e721) * _e723) * (0.35f + (0.65f * _e725))));
        }
        let _e733 = frame.environment[0u];
        if (_e733 > 0.5f) {
            let _e735 = NoV_3;
            param_70 = _e735;
            let _e736 = roughness_4;
            param_71 = _e736;
            let _e737 = environmentBRDFTable_u0028_f1_u003b_f1_u003b((&param_70), (&param_71));
            dfg = _e737;
            let _e738 = n_3;
            param_72 = _e738;
            let _e739 = environmentIrradiance_u0028_vf3_u003b((&param_72));
            irradiance = _e739;
            let _e740 = v_1;
            let _e742 = sn;
            param_73 = reflect(-(_e740), _e742);
            let _e744 = roughness_4;
            param_74 = _e744;
            let _e745 = environmentRadiance_u0028_vf3_u003b_f1_u003b((&param_73), (&param_74));
            reflected = _e745;
        } else {
            let _e746 = NoV_3;
            param_75 = _e746;
            let _e747 = roughness_4;
            param_76 = _e747;
            let _e748 = environmentBRDF_u0028_f1_u003b_f1_u003b((&param_75), (&param_76));
            dfg = _e748;
            let _e749 = n_3;
            param_77 = _e749;
            let _e750 = hemisphere_u0028_vf3_u003b((&param_77));
            irradiance = _e750;
            let _e751 = v_1;
            let _e753 = sn;
            param_78 = reflect(-(_e751), _e753);
            let _e755 = hemisphere_u0028_vf3_u003b((&param_78));
            let _e756 = irradiance;
            let _e757 = roughness_4;
            reflected = mix(_e755, _e756, vec3(_e757));
        }
        let _e762 = material.flags[3u];
        let _e763 = (_e762 > 0.5f);
        phi_2947_ = _e763;
        if _e763 {
            let _e766 = frame.reflectionExtra[2u];
            phi_2947_ = (_e766 > 0.5f);
        }
        let _e769 = phi_2947_;
        if _e769 {
            let _e770 = reflected;
            param_79 = _e770;
            let _e771 = n_3;
            param_80 = _e771;
            let _e772 = ng_4;
            param_81 = _e772;
            let _e773 = roughness_4;
            param_82 = _e773;
            let _e774 = planarReflected_u0028_vf3_u003b_vf3_u003b_vf3_u003b_f1_u003b((&param_79), (&param_80), (&param_81), (&param_82));
            reflected = _e774;
        }
        let _e775 = f0_1;
        let _e777 = dfg[0u];
        let _e780 = dfg[1u];
        specularAmbient = ((_e775 * _e777) + vec3(_e780));
        let _e783 = specularAmbient;
        let _e785 = diffuseColor;
        let _e787 = irradiance;
        let _e789 = specularAmbient;
        let _e790 = reflected;
        let _e793 = ao;
        ambient_1 = (((((vec3<f32>(1f, 1f, 1f) - _e783) * _e785) * _e787) + (_e789 * _e790)) * _e793);
        let _e795 = direct;
        let _e796 = ambient_1;
        color_1 = (_e795 + _e796);
        let _e800 = frame.clusterGrid[3u];
        if (_e800 > 0.5f) {
            let _e802 = clusterLights_u0028_();
            cell_2 = _e802;
            let _e804 = cell_2[0u];
            i_8 = _e804;
            loop {
                let _e805 = i_8;
                let _e807 = cell_2[0u];
                let _e809 = cell_2[1u];
                if (_e805 < (_e807 + _e809)) {
                    let _e812 = i_8;
                    param_83 = _e812;
                    let _e813 = lightIndex_u0028_u1_u003b((&param_83));
                    li_1 = _e813;
                    let _e814 = li_1;
                    param_84 = _e814;
                    let _e815 = punctualRadiance_u0028_u1_u003b_vf3_u003b((&param_84), (&param_85));
                    let _e816 = param_85;
                    pl_1 = _e816;
                    radiance_1 = _e815;
                    let _e817 = receivesShadows;
                    if _e817 {
                        let _e818 = li_1;
                        param_86 = _e818;
                        let _e819 = vWorldPos_1;
                        param_87 = _e819;
                        let _e820 = ng_4;
                        param_88 = _e820;
                        let _e821 = pl_1;
                        param_89 = _e821;
                        let _e822 = localShadow_u0028_u1_u003b_vf3_u003b_vf3_u003b_vf3_u003b((&param_86), (&param_87), (&param_88), (&param_89));
                        let _e823 = radiance_1;
                        radiance_1 = (_e823 * _e822);
                    }
                    let _e825 = pl_1;
                    let _e826 = v_1;
                    ph_1 = normalize((_e825 + _e826));
                    let _e829 = n_3;
                    let _e830 = pl_1;
                    pNoL = clamp(dot(_e829, _e830), 0f, 1f);
                    let _e833 = n_3;
                    let _e834 = ph_1;
                    pNoH = clamp(dot(_e833, _e834), 0f, 1f);
                    let _e837 = v_1;
                    let _e838 = ph_1;
                    let _e841 = f0_1;
                    param_90 = _e841;
                    param_91 = clamp(dot(_e837, _e838), 0f, 1f);
                    let _e842 = fresnelSchlick_u0028_vf3_u003b_f1_u003b((&param_90), (&param_91));
                    pF = _e842;
                    let _e843 = pNoH;
                    param_92 = _e843;
                    let _e844 = a_7;
                    param_93 = _e844;
                    let _e845 = distributionGGX_u0028_f1_u003b_f1_u003b((&param_92), (&param_93));
                    let _e846 = NoV_3;
                    param_94 = _e846;
                    let _e847 = pNoL;
                    param_95 = _e847;
                    let _e848 = a_7;
                    param_96 = _e848;
                    let _e849 = visibilitySmithGGXCorrelated_u0028_f1_u003b_f1_u003b_f1_u003b((&param_94), (&param_95), (&param_96));
                    let _e851 = pF;
                    pSpecular = ((_e851 * (_e845 * _e849)) * 3.1415927f);
                    let _e854 = pF;
                    let _e856 = diffuseColor;
                    let _e858 = pSpecular;
                    let _e860 = pNoL;
                    let _e862 = radiance_1;
                    let _e864 = color_1;
                    color_1 = (_e864 + (((((vec3<f32>(1f, 1f, 1f) - _e854) * _e856) + _e858) * _e860) * _e862));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e866 = i_8;
                    i_8 = (_e866 + bitcast<u32>(1i));
                }
            }
        }
    }
    let _e869 = color_1;
    let _e870 = albedo;
    let _e873 = material.params[1u];
    color_1 = mix(_e869, _e870, vec3(_e873));
    let _e876 = gEmissive;
    let _e878 = vParams_1;
    let _e882 = color_1;
    color_1 = (_e882 + (max(_e876, vec3<f32>(0f, 0f, 0f)) * (vec3<f32>(1f, 1f, 1f) + _e878.yzw)));
    let _e885 = frame.cameraPos;
    let _e887 = vWorldPos_1;
    dist = length((_e885.xyz - _e887));
    let _e890 = dist;
    let _e894 = frame.fogColor[3u];
    fog = (1f - exp((-(_e890) * _e894)));
    let _e900 = frame.groundColor[3u];
    if (_e900 != 0f) {
        let _e904 = frame.groundColor[3u];
        k = _e904;
        let _e905 = vWorldPos_1;
        let _e907 = frame.cameraPos;
        toEye = (_e905 - _e907.xyz);
        let _e910 = k;
        let _e912 = toEye[1u];
        x_2 = (_e910 * _e912);
        let _e914 = x_2;
        if (abs(_e914) < 0.0001f) {
            let _e917 = x_2;
            local_6 = (1f - (0.5f * _e917));
        } else {
            let _e920 = x_2;
            let _e925 = x_2;
            local_6 = ((1f - exp(min(-(_e920), 60f))) / _e925);
        }
        let _e927 = local_6;
        span = _e927;
        let _e930 = frame.fogColor[3u];
        let _e931 = k;
        let _e935 = frame.cameraPos[1u];
        let _e938 = frame.cameraPos[3u];
        atEye = (_e930 * exp(min((-(_e931) * (_e935 - _e938)), 30f)));
        let _e944 = dist;
        let _e946 = atEye;
        let _e948 = span;
        fog = (1f - exp(((-(_e944) * _e946) * _e948)));
    }
    let _e952 = color_1;
    let _e954 = frame.fogColor;
    let _e956 = fog;
    rgb = mix(_e952, _e954.xyz, vec3(_e956));
    let _e961 = frame.reflectionExtra[3u];
    if (_e961 > 0.5f) {
        let _e963 = rgb;
        let _e966 = rgb;
        rgb = (_e966 / (vec3(1f) + _e963));
    }
    let _e968 = rgb;
    let _e969 = opacity;
    outColor = vec4<f32>(_e968.x, _e968.y, _e968.z, _e969);
    let _e974 = vCurrentClip_1;
    param_97 = _e974;
    let _e975 = vPreviousClip_1;
    param_98 = _e975;
    let _e976 = motionVector_u0028_vf4_u003b_vf4_u003b((&param_97), (&param_98));
    outMotion = _e976;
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

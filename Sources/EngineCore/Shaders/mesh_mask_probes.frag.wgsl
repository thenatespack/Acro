// Generated from mesh_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: c80142ad1b6c313d
// glsl-fnv1a64: 5c6be677d8a5c6fa

diagnostic(off, derivative_uniformity);

struct type_24 {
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

struct type_39 {
    member: array<vec4<u32>>,
}

struct type_48 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_55 {
    member: array<vec4<f32>, 1024>,
}

struct type_58 {
    member: array<vec4<u32>, 1024>,
}

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @location(1) member_1: vec2<f32>,
}

@group(0) @binding(0) 
var<uniform> global: type_24;
@group(1) @binding(1) 
var global_1: sampler_comparison;
@group(1) @binding(0) 
var global_2: texture_depth_2d;
@group(2) @binding(25) 
var<storage> global_3: type_39;
@group(2) @binding(14) 
var global_4: texture_2d<f32>;
@group(2) @binding(17) 
var global_5: sampler;
@group(2) @binding(15) 
var global_6: texture_2d<f32>;
@group(2) @binding(23) 
var global_7: sampler;
@group(2) @binding(2) 
var<uniform> global_8: type_48;
var<private> global_9: vec3<f32>;
var<private> global_10: vec4<f32>;
var<private> global_11: vec3<f32>;
var<private> global_12: vec3<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
@group(2) @binding(11) 
var global_15: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_16: type_55;
var<private> global_17: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_18: type_55;
@group(2) @binding(5) 
var<uniform> global_19: type_55;
var<private> global_20: vec4<f32>;
@group(2) @binding(6) 
var<uniform> global_21: type_58;
@group(2) @binding(7) 
var<uniform> global_22: type_58;
@group(2) @binding(12) 
var global_23: texture_2d<f32>;
var<private> global_24: vec2<f32>;
@group(2) @binding(9) 
var global_25: texture_2d<f32>;
var<private> global_26: vec4<f32>;
var<private> global_27: bool;
var<private> global_28: vec4<f32>;
@group(2) @binding(10) 
var global_29: texture_2d<f32>;
@group(2) @binding(13) 
var global_30: texture_2d<f32>;
var<private> global_31: vec4<f32>;
var<private> global_32: vec2<f32>;
var<private> global_33: vec4<f32>;
var<private> global_34: vec4<f32>;

fn function_() {
    var local: array<f32, 9>;
    var local_1: array<vec2<f32>, 3>;
    var local_2: array<vec2<f32>, 3>;
    var local_3: array<vec2<f32>, 3>;
    var local_4: array<vec2<f32>, 3>;
    var local_5: array<vec3<f32>, 6>;
    var local_6: array<vec3<f32>, 6>;
    var local_7: array<vec3<i32>, 6>;
    var local_8: array<vec3<i32>, 6>;
    var local_9: array<vec4<i32>, 6>;
    var local_10: array<vec4<i32>, 6>;
    var local_11: array<vec4<i32>, 6>;
    var local_12: array<vec4<i32>, 6>;
    var local_13: array<f32, 9>;
    var local_14: array<vec2<f32>, 3>;
    var local_15: array<vec2<f32>, 3>;
    var local_16: array<vec2<f32>, 3>;
    var local_17: array<vec2<f32>, 3>;
    var local_18: array<vec3<f32>, 6>;
    var local_19: array<vec3<f32>, 6>;
    var local_20: array<f32, 9>;
    var local_21: array<f32, 9>;
    var local_22: array<vec2<f32>, 3>;
    var local_23: array<vec2<f32>, 3>;
    var local_24: array<vec2<f32>, 3>;
    var local_25: array<vec2<f32>, 3>;
    var local_26: array<vec3<f32>, 4>;
    var local_27: array<vec3<f32>, 4>;
    var phi_22443_: vec2<f32>;
    var phi_22444_: vec2<f32>;
    var phi_22445_: vec2<f32>;
    var phi_22446_: vec2<f32>;
    var phi_22447_: vec2<f32>;
    var phi_22448_: vec2<f32>;
    var phi_22449_: vec2<f32>;
    var phi_22450_: vec2<f32>;
    var phi_22451_: vec2<f32>;
    var phi_22452_: vec4<f32>;
    var phi_22453_: vec4<f32>;
    var phi_22454_: vec4<f32>;
    var phi_22600_: vec4<f32>;
    var phi_22581_: vec2<f32>;
    var phi_22557_: vec4<f32>;
    var phi_22540_: vec2<f32>;
    var phi_22518_: vec4<f32>;
    var phi_22502_: vec2<f32>;
    var phi_22486_: vec3<f32>;
    var phi_22469_: vec3<f32>;
    var phi_22455_: vec4<f32>;
    var phi_22458_: vec3<f32>;
    var phi_22456_: f32;
    var local_28: vec3<f32>;
    var phi_23122_: vec2<f32>;
    var phi_23071_: f32;
    var phi_22712_: vec3<f32>;
    var phi_22528_: vec2<f32>;
    var phi_22529_: vec3<f32>;
    var phi_22573_: vec3<f32>;
    var phi_22566_: vec2<f32>;
    var phi_22567_: vec3<f32>;
    var phi_22616_: vec3<f32>;
    var phi_22609_: vec2<f32>;
    var phi_22610_: vec3<f32>;
    var phi_22617_: vec3<f32>;
    var phi_22461_: vec2<f32>;
    var phi_22462_: vec3<f32>;
    var phi_22623_: vec3<f32>;
    var phi_22622_: vec3<f32>;
    var phi_22621_: vec3<f32>;
    var phi_22618_: f32;
    var phi_4218_: bool;
    var phi_23181_: vec3<f32>;
    var phi_22624_: i32;
    var phi_6831_: bool;
    var local_29: i32;
    var local_30: i32;
    var local_31: i32;
    var phi_6944_: bool;
    var phi_6951_: bool;
    var phi_6958_: bool;
    var local_32: i32;
    var local_33: i32;
    var local_34: i32;
    var phi_22629_: f32;
    var phi_22626_: i32;
    var phi_22635_: f32;
    var phi_22632_: i32;
    var local_35: f32;
    var phi_22636_: f32;
    var phi_22637_: f32;
    var local_36: i32;
    var local_37: i32;
    var local_38: i32;
    var phi_7231_: bool;
    var phi_7238_: bool;
    var phi_7245_: bool;
    var phi_22649_: f32;
    var phi_22646_: i32;
    var phi_22655_: f32;
    var phi_22652_: i32;
    var local_39: f32;
    var phi_22656_: f32;
    var phi_22657_: f32;
    var phi_22678_: f32;
    var phi_22675_: vec3<f32>;
    var phi_22677_: f32;
    var phi_22674_: vec3<f32>;
    var phi_22680_: vec3<f32>;
    var phi_22679_: f32;
    var phi_23223_: f32;
    var phi_23167_: vec3<f32>;
    var phi_22933_: vec4<f32>;
    var phi_23007_: vec4<f32>;
    var phi_23008_: vec4<f32>;
    var phi_23009_: vec4<f32>;
    var phi_23010_: f32;
    var phi_23321_: f32;
    var phi_23848_: vec3<f32>;
    var phi_23847_: i32;
    var local_40: vec3<f32>;
    var phi_23849_: vec3<f32>;
    var phi_23859_: vec3<f32>;
    var phi_23858_: i32;
    var local_41: vec3<f32>;
    var phi_23860_: vec3<f32>;
    var phi_23866_: vec3<f32>;
    var phi_23865_: i32;
    var phi_24271_: f32;
    var phi_24309_: vec3<f32>;
    var phi_24308_: vec3<f32>;
    var local_42: vec3<f32>;
    var phi_23876_: vec3<f32>;
    var phi_23877_: vec3<f32>;
    var phi_23873_: u32;
    var phi_10857_: bool;
    var phi_10864_: bool;
    var phi_10871_: bool;
    var phi_10878_: bool;
    var phi_24177_: f32;
    var phi_24174_: i32;
    var phi_24183_: f32;
    var phi_24180_: i32;
    var local_43: f32;
    var phi_24184_: f32;
    var phi_10948_: bool;
    var phi_24162_: i32;
    var phi_24161_: i32;
    var phi_24159_: f32;
    var phi_24166_: f32;
    var phi_24163_: i32;
    var phi_24172_: f32;
    var phi_24169_: i32;
    var local_44: f32;
    var phi_24173_: f32;
    var phi_24185_: f32;
    var phi_24236_: vec3<f32>;
    var phi_23875_: vec3<f32>;
    var phi_23040_: vec4<f32>;
    var phi_23054_: vec4<f32>;
    var phi_23055_: vec4<f32>;
    var phi_23056_: vec4<f32>;
    var phi_23172_: f32;
    var phi_23159_: f32;
    var phi_23209_: vec3<f32>;
    var phi_23208_: vec3<f32>;
    var phi_23213_: f32;
    var phi_23212_: f32;
    var phi_23335_: vec3<f32>;
    var phi_23239_: vec3<f32>;
    var phi_23238_: i32;
    var local_45: vec3<f32>;
    var phi_23242_: i32;
    var phi_23243_: i32;
    var phi_23249_: i32;
    var phi_23250_: i32;
    var phi_23293_: vec3<f32>;
    var phi_23281_: vec2<f32>;
    var phi_23257_: vec3<f32>;
    var phi_4743_: bool;
    var phi_23277_: f32;
    var phi_23276_: vec3<f32>;
    var phi_23275_: i32;
    var local_46: vec3<f32>;
    var local_47: f32;
    var phi_23278_: vec3<f32>;
    var phi_23302_: vec3<f32>;
    var phi_23342_: vec3<f32>;
    var phi_23341_: i32;
    var phi_23842_: f32;
    var phi_24279_: vec3<f32>;
    var phi_24278_: vec3<f32>;
    var phi_23343_: vec3<f32>;
    var phi_23366_: i32;
    var phi_23367_: i32;
    var phi_23373_: i32;
    var phi_23374_: i32;
    var phi_23380_: vec3<f32>;
    var phi_23462_: vec3<f32>;
    var phi_23396_: f32;
    var phi_23395_: i32;
    var phi_23397_: f32;
    var phi_23398_: vec3<f32>;
    var phi_23399_: vec3<f32>;
    var phi_23400_: i32;
    var phi_23401_: i32;
    var phi_23407_: vec2<u32>;
    var phi_23409_: vec2<u32>;
    var phi_23412_: vec2<u32>;
    var phi_23413_: vec2<u32>;
    var phi_23414_: i32;
    var phi_23415_: i32;
    var phi_23421_: vec2<u32>;
    var phi_23423_: vec2<u32>;
    var phi_23426_: vec2<u32>;
    var phi_23427_: vec2<u32>;
    var phi_24293_: vec3<f32>;
    var phi_24292_: f32;
    var local_48: f32;
    var local_49: vec3<f32>;
    var phi_4861_: bool;
    var phi_23537_: f32;
    var phi_23536_: vec3<f32>;
    var phi_23535_: i32;
    var local_50: vec3<f32>;
    var local_51: f32;
    var phi_23538_: vec3<f32>;
    var phi_23572_: vec3<f32>;
    var phi_23571_: vec3<f32>;
    var phi_23808_: vec3<f32>;
    var phi_23807_: vec3<f32>;
    var phi_23673_: u32;
    var phi_16895_: bool;
    var phi_16902_: bool;
    var phi_16909_: bool;
    var phi_16916_: bool;
    var phi_23692_: f32;
    var phi_23689_: i32;
    var phi_23698_: f32;
    var phi_23695_: i32;
    var local_52: f32;
    var phi_23699_: f32;
    var phi_16986_: bool;
    var phi_23677_: i32;
    var phi_23676_: i32;
    var phi_23674_: f32;
    var phi_23681_: f32;
    var phi_23678_: i32;
    var phi_23687_: f32;
    var phi_23684_: i32;
    var local_53: f32;
    var phi_23688_: f32;
    var phi_23700_: f32;
    var phi_23805_: vec3<f32>;
    var phi_23878_: vec3<f32>;
    var phi_23874_: vec3<f32>;
    var phi_23957_: f32;
    var phi_23960_: f32;
    var phi_23970_: vec3<f32>;
    var phi_23969_: i32;
    var local_54: vec3<f32>;
    var phi_23971_: vec3<f32>;
    var phi_23975_: vec3<f32>;
    var phi_23974_: i32;
    var phi_24154_: f32;
    var phi_24323_: vec3<f32>;
    var phi_24322_: vec3<f32>;
    var phi_23976_: vec3<f32>;
    var phi_24007_: vec3<f32>;
    var phi_24008_: vec3<f32>;
    var phi_24153_: vec2<f32>;
    var local_55: vec2<f32>;
    var local_56: f32;
    var local_57: f32;
    var local_58: vec3<f32>;
    var local_59: f32;
    var local_60: f32;
    var local_61: vec3<f32>;
    var local_62: vec3<f32>;
    var local_63: vec3<f32>;
    var local_64: f32;
    var local_65: f32;
    var local_66: vec3<f32>;
    var local_67: vec3<f32>;

    let _e273 = global_8.member_2;
    let _e275 = global_24;
    let _e279 = global_8.member_2[2u];
    let _e282 = global_8.member_3;
    let _e287 = global_8.member_3[2u];
    let _e289 = vec2<f32>((dot(_e273.xy, _e275) + _e279), (dot(_e282.xy, _e275) + _e287));
    let _e292 = global_8.member_7[0u];
    let _e293 = (_e292 > 0f);
    if _e293 {
        let _e296 = global_8.member_7[1u];
        let _e297 = global_12;
        let _e298 = global_13;
        let _e299 = global_14;
        let _e302 = global_9;
        let _e305 = normalize((transpose(mat3x3<f32>(_e297, _e298, _e299)) * normalize(_e302)));
        let _e308 = max((abs(_e305) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e309 = (_e308 * _e308);
        let _e317 = (_e309 / vec3(max(((_e309.x + _e309.y) + _e309.z), 0.00000001f)));
        let _e318 = global_11;
        let _e319 = (_e318 * _e292);
        let _e320 = dpdx(_e318);
        let _e321 = (_e320 * _e292);
        let _e322 = dpdy(_e318);
        let _e323 = (_e322 * _e292);
        let _e325 = global_8.member_7;
        let _e326 = _e325.zw;
        let _e329 = ((_e296 > 0.5f) && (_e296 < 1.5f));
        if _e329 {
            phi_22443_ = _e319.yz;
        } else {
            phi_22443_ = vec2<f32>(_e319.z, -(_e319.y));
        }
        let _e336 = phi_22443_;
        let _e337 = (_e336 + _e326);
        let _e338 = (_e296 > 1.5f);
        if _e338 {
            phi_22444_ = _e319.zx;
        } else {
            phi_22444_ = _e319.xz;
        }
        let _e342 = phi_22444_;
        let _e343 = (_e342 + _e326);
        if _e329 {
            phi_22445_ = _e319.yx;
        } else {
            phi_22445_ = vec2<f32>(_e319.x, -(_e319.y));
        }
        let _e350 = phi_22445_;
        let _e351 = (_e350 + _e326);
        if _e329 {
            phi_22446_ = _e321.yz;
        } else {
            phi_22446_ = vec2<f32>(_e321.z, -(_e321.y));
        }
        let _e358 = phi_22446_;
        if _e329 {
            phi_22447_ = _e323.yz;
        } else {
            phi_22447_ = vec2<f32>(_e323.z, -(_e323.y));
        }
        let _e365 = phi_22447_;
        let _e370 = vec4<f32>(_e358.x, _e358.y, _e365.x, _e365.y);
        if _e338 {
            phi_22448_ = _e321.zx;
        } else {
            phi_22448_ = _e321.xz;
        }
        let _e374 = phi_22448_;
        if _e338 {
            phi_22449_ = _e323.zx;
        } else {
            phi_22449_ = _e323.xz;
        }
        let _e378 = phi_22449_;
        let _e383 = vec4<f32>(_e374.x, _e374.y, _e378.x, _e378.y);
        if _e329 {
            phi_22450_ = _e321.yx;
        } else {
            phi_22450_ = vec2<f32>(_e321.x, -(_e321.y));
        }
        let _e390 = phi_22450_;
        if _e329 {
            phi_22451_ = _e323.yx;
        } else {
            phi_22451_ = vec2<f32>(_e323.x, -(_e323.y));
        }
        let _e397 = phi_22451_;
        let _e402 = vec4<f32>(_e390.x, _e390.y, _e397.x, _e397.y);
        phi_22452_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e317.x > 0f) {
            let _e407 = textureSampleGrad(global_25, global_5, _e337, _e370.xy, _e370.zw);
            phi_22452_ = (_e407 * _e317.x);
        }
        let _e410 = phi_22452_;
        phi_22453_ = _e410;
        if (_e317.y > 0f) {
            let _e415 = textureSampleGrad(global_25, global_5, _e343, _e383.xy, _e383.zw);
            phi_22453_ = (_e410 + (_e415 * _e317.y));
        }
        let _e419 = phi_22453_;
        phi_22454_ = _e419;
        if (_e317.z > 0f) {
            let _e424 = textureSampleGrad(global_25, global_5, _e351, _e402.xy, _e402.zw);
            phi_22454_ = (_e419 + (_e424 * _e317.z));
        }
        let _e428 = phi_22454_;
        phi_22600_ = _e402;
        phi_22581_ = _e351;
        phi_22557_ = _e383;
        phi_22540_ = _e343;
        phi_22518_ = _e370;
        phi_22502_ = _e337;
        phi_22486_ = _e317;
        phi_22469_ = _e305;
        phi_22455_ = _e428;
    } else {
        let _e429 = textureSample(global_25, global_5, _e289);
        phi_22600_ = vec4<f32>();
        phi_22581_ = vec2<f32>();
        phi_22557_ = vec4<f32>();
        phi_22540_ = vec2<f32>();
        phi_22518_ = vec4<f32>();
        phi_22502_ = vec2<f32>();
        phi_22486_ = vec3<f32>();
        phi_22469_ = vec3<f32>();
        phi_22455_ = _e429;
    }
    let _e431 = phi_22600_;
    let _e433 = phi_22581_;
    let _e435 = phi_22557_;
    let _e437 = phi_22540_;
    let _e439 = phi_22518_;
    let _e441 = phi_22502_;
    let _e443 = phi_22486_;
    let _e445 = phi_22469_;
    let _e447 = phi_22455_;
    let _e448 = global_26;
    let _e449 = _e448.xyz;
    let _e451 = global_8.member;
    let _e454 = _e447.xyz;
    let _e455 = ((_e449 * _e451.xyz) * _e454);
    let _e458 = global_8.member[3u];
    let _e463 = global_8.member_6[0u];
    if ((_e458 * _e447.w) < _e463) {
        discard;
    }
    let _e466 = global_26[3u];
    let _e469 = global_8.member_1[0u];
    phi_22458_ = _e455;
    if (_e469 > 0.5f) {
        let _e471 = global_17;
        let _e474 = floor((_e471.xz * vec2<f32>(0.5f, 0.5f)));
        let _e478 = abs((_e474.x + _e474.y));
        phi_22458_ = (_e455 * select(0.75f, 1f, ((_e478 - (floor((_e478 / 2f)) * 2f)) < 0.5f)));
    }
    let _e487 = phi_22458_;
    let _e490 = global_8.member_3[3u];
    phi_23122_ = vec2<f32>(0f, 0f);
    phi_23071_ = 0f;
    phi_22712_ = _e487;
    if (_e490 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e495 = global_8.member_2[3u];
                let _e497 = vec4<f32>(_e495, _e490, 0f, 0f).xyy;
                let _e499 = floor((_e497 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e501 = (_e497 - (_e499 * 65536f));
                let _e503 = floor((_e501 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e505 = (_e501 - (_e503 * 256f));
                let _e517 = (_e499.y - 128f);
                let _e524 = (floor((_e517 * 0.03125f)) * 0.33333334f);
                let _e528 = global_9;
                let _e529 = normalize(_e528);
                let _e530 = global_10;
                let _e531 = _e530.xyz;
                let _e532 = dot(_e529, _e531);
                let _e538 = ((_e532 / max(length((_e531 - (_e529 * _e532))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e505.x, _e503.x, _e499.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_55 = (vec2<f32>(_e505.y, _e503.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e538) < -2f) {
                    phi_22456_ = 0f;
                    break;
                }
                let _e541 = global_11;
                let _e542 = (_e541 * (4f * exp2(((_e517 - (floor((_e517 / 32f)) * 32f)) * 0.33333334f))));
                let _e543 = floor(_e542);
                let _e544 = (_e542 - _e543);
                let _e548 = ((_e544 * _e544) * (vec3<f32>(3f, 3f, 3f) - (_e544 * 2f)));
                let _e550 = bitcast<vec3<u32>>(vec3<i32>(_e543));
                let _e559 = ((((_e550.x * 1597334677u) ^ (_e550.y * 3812015801u)) ^ (_e550.z * 2798796415u)) * 1597334677u);
                let _e568 = bitcast<vec3<u32>>(vec3<i32>((_e543 + vec3<f32>(1f, 0f, 0f))));
                let _e577 = ((((_e568.x * 1597334677u) ^ (_e568.y * 3812015801u)) ^ (_e568.z * 2798796415u)) * 1597334677u);
                let _e588 = bitcast<vec3<u32>>(vec3<i32>((_e543 + vec3<f32>(0f, 1f, 0f))));
                let _e597 = ((((_e588.x * 1597334677u) ^ (_e588.y * 3812015801u)) ^ (_e588.z * 2798796415u)) * 1597334677u);
                let _e606 = bitcast<vec3<u32>>(vec3<i32>((_e543 + vec3<f32>(1f, 1f, 0f))));
                let _e615 = ((((_e606.x * 1597334677u) ^ (_e606.y * 3812015801u)) ^ (_e606.z * 2798796415u)) * 1597334677u);
                let _e627 = bitcast<vec3<u32>>(vec3<i32>((_e543 + vec3<f32>(0f, 0f, 1f))));
                let _e636 = ((((_e627.x * 1597334677u) ^ (_e627.y * 3812015801u)) ^ (_e627.z * 2798796415u)) * 1597334677u);
                let _e645 = bitcast<vec3<u32>>(vec3<i32>((_e543 + vec3<f32>(1f, 0f, 1f))));
                let _e654 = ((((_e645.x * 1597334677u) ^ (_e645.y * 3812015801u)) ^ (_e645.z * 2798796415u)) * 1597334677u);
                let _e664 = bitcast<vec3<u32>>(vec3<i32>((_e543 + vec3<f32>(0f, 1f, 1f))));
                let _e673 = ((((_e664.x * 1597334677u) ^ (_e664.y * 3812015801u)) ^ (_e664.z * 2798796415u)) * 1597334677u);
                let _e682 = bitcast<vec3<u32>>(vec3<i32>((_e543 + vec3<f32>(1f, 1f, 1f))));
                let _e691 = ((((_e682.x * 1597334677u) ^ (_e682.y * 3812015801u)) ^ (_e682.z * 2798796415u)) * 1597334677u);
                let _e704 = ((_e542 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e705 = floor(_e704);
                let _e706 = (_e704 - _e705);
                let _e710 = ((_e706 * _e706) * (vec3<f32>(3f, 3f, 3f) - (_e706 * 2f)));
                let _e712 = bitcast<vec3<u32>>(vec3<i32>(_e705));
                let _e721 = ((((_e712.x * 1597334677u) ^ (_e712.y * 3812015801u)) ^ (_e712.z * 2798796415u)) * 1597334677u);
                let _e730 = bitcast<vec3<u32>>(vec3<i32>((_e705 + vec3<f32>(1f, 0f, 0f))));
                let _e739 = ((((_e730.x * 1597334677u) ^ (_e730.y * 3812015801u)) ^ (_e730.z * 2798796415u)) * 1597334677u);
                let _e750 = bitcast<vec3<u32>>(vec3<i32>((_e705 + vec3<f32>(0f, 1f, 0f))));
                let _e759 = ((((_e750.x * 1597334677u) ^ (_e750.y * 3812015801u)) ^ (_e750.z * 2798796415u)) * 1597334677u);
                let _e768 = bitcast<vec3<u32>>(vec3<i32>((_e705 + vec3<f32>(1f, 1f, 0f))));
                let _e777 = ((((_e768.x * 1597334677u) ^ (_e768.y * 3812015801u)) ^ (_e768.z * 2798796415u)) * 1597334677u);
                let _e789 = bitcast<vec3<u32>>(vec3<i32>((_e705 + vec3<f32>(0f, 0f, 1f))));
                let _e798 = ((((_e789.x * 1597334677u) ^ (_e789.y * 3812015801u)) ^ (_e789.z * 2798796415u)) * 1597334677u);
                let _e807 = bitcast<vec3<u32>>(vec3<i32>((_e705 + vec3<f32>(1f, 0f, 1f))));
                let _e816 = ((((_e807.x * 1597334677u) ^ (_e807.y * 3812015801u)) ^ (_e807.z * 2798796415u)) * 1597334677u);
                let _e826 = bitcast<vec3<u32>>(vec3<i32>((_e705 + vec3<f32>(0f, 1f, 1f))));
                let _e835 = ((((_e826.x * 1597334677u) ^ (_e826.y * 3812015801u)) ^ (_e826.z * 2798796415u)) * 1597334677u);
                let _e844 = bitcast<vec3<u32>>(vec3<i32>((_e705 + vec3<f32>(1f, 1f, 1f))));
                let _e853 = ((((_e844.x * 1597334677u) ^ (_e844.y * 3812015801u)) ^ (_e844.z * 2798796415u)) * 1597334677u);
                let _e866 = mix(0.45f, 0.05f, _e524);
                phi_22456_ = smoothstep(-(_e866), _e866, ((_e538 + -24.45f) + ((((mix(mix(mix((f32(((_e559 ^ (_e559 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e577 ^ (_e577 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e548.x), mix((f32(((_e597 ^ (_e597 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e615 ^ (_e615 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e548.x), _e548.y), mix(mix((f32(((_e636 ^ (_e636 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e654 ^ (_e654 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e548.x), mix((f32(((_e673 ^ (_e673 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e691 ^ (_e691 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e548.x), _e548.y), _e548.z) * 0.65f) + (mix(mix(mix((f32(((_e721 ^ (_e721 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e739 ^ (_e739 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e710.x), mix((f32(((_e759 ^ (_e759 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e777 ^ (_e777 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e710.x), _e710.y), mix(mix((f32(((_e798 ^ (_e798 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e816 ^ (_e816 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e710.x), mix((f32(((_e835 ^ (_e835 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e853 ^ (_e853 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e710.x), _e710.y), _e710.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e524))));
                break;
            }
        }
        let _e875 = phi_22456_;
        let _e877 = local_28;
        let _e8227 = local_55;
        phi_23122_ = _e8227;
        phi_23071_ = _e875;
        phi_22712_ = mix(_e487, ((_e449 * _e877) * mix(vec3<f32>(1f, 1f, 1f), (_e454 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e875));
    }
    let _e885 = phi_23122_;
    let _e887 = phi_23071_;
    let _e889 = phi_22712_;
    let _e890 = global_9;
    let _e891 = normalize(_e890);
    let _e894 = global_8.member_6[1u];
    let _e895 = (_e894 > 0.5f);
    if (_e895 && _e293) {
        let _e899 = global_8.member_7[1u];
        let _e902 = ((_e899 > 0.5f) && (_e899 < 1.5f));
        let _e904 = sign((_e445 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_22573_ = vec3<f32>(0f, 0f, 0f);
        if (_e443.x > 0f) {
            let _e907 = vec3(_e902);
            let _e908 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e907);
            let _e909 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e907);
            let _e911 = vec3<f32>(_e904.x, 0f, 0f);
            let _e914 = textureSampleGrad(global_15, global_5, _e441, _e439.xy, _e439.zw);
            let _e917 = global_8.member_6[2u];
            if (_e917 > 0.5f) {
                if (_e917 > 1.5f) {
                    phi_22528_ = _e914.xw;
                } else {
                    phi_22528_ = _e914.xy;
                }
                let _e923 = phi_22528_;
                let _e925 = ((_e923 * 2f) - vec2<f32>(1f, 1f));
                phi_22529_ = vec3<f32>(_e925.x, _e925.y, sqrt(clamp((1f - dot(_e925, _e925)), 0f, 1f)));
            } else {
                phi_22529_ = ((_e914.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e937 = phi_22529_;
            let _e940 = global_8.member_4[2u];
            let _e942 = (_e937.xy * _e940);
            let _e947 = vec3<f32>(_e942.x, _e937.y, _e937.z);
            let _e957 = (vec3<f32>(dot(_e445, _e908), dot(_e445, _e909), dot(_e445, _e911)) + vec3<f32>(0f, 0f, 1f));
            let _e958 = (vec3<f32>(_e947.x, _e942.y, _e947.z) * vec3<f32>(-1f, -1f, 1f));
            let _e964 = (((_e957 * dot(_e957, _e958)) / vec3(_e957.z)) - _e958);
            phi_22573_ = ((((_e908 * _e964.x) + (_e909 * _e964.y)) + (_e911 * _e964.z)) * _e443.x);
        }
        let _e975 = phi_22573_;
        phi_22616_ = _e975;
        if (_e443.y > 0f) {
            let _e979 = vec3((_e899 > 1.5f));
            let _e980 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e979);
            let _e981 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e979);
            let _e983 = vec3<f32>(0f, _e904.y, 0f);
            let _e986 = textureSampleGrad(global_15, global_5, _e437, _e435.xy, _e435.zw);
            let _e989 = global_8.member_6[2u];
            if (_e989 > 0.5f) {
                if (_e989 > 1.5f) {
                    phi_22566_ = _e986.xw;
                } else {
                    phi_22566_ = _e986.xy;
                }
                let _e995 = phi_22566_;
                let _e997 = ((_e995 * 2f) - vec2<f32>(1f, 1f));
                phi_22567_ = vec3<f32>(_e997.x, _e997.y, sqrt(clamp((1f - dot(_e997, _e997)), 0f, 1f)));
            } else {
                phi_22567_ = ((_e986.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1009 = phi_22567_;
            let _e1012 = global_8.member_4[2u];
            let _e1014 = (_e1009.xy * _e1012);
            let _e1019 = vec3<f32>(_e1014.x, _e1009.y, _e1009.z);
            let _e1029 = (vec3<f32>(dot(_e445, _e980), dot(_e445, _e981), dot(_e445, _e983)) + vec3<f32>(0f, 0f, 1f));
            let _e1030 = (vec3<f32>(_e1019.x, _e1014.y, _e1019.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1036 = (((_e1029 * dot(_e1029, _e1030)) / vec3(_e1029.z)) - _e1030);
            phi_22616_ = (_e975 + ((((_e980 * _e1036.x) + (_e981 * _e1036.y)) + (_e983 * _e1036.z)) * _e443.y));
        }
        let _e1048 = phi_22616_;
        phi_22617_ = _e1048;
        if (_e443.z > 0f) {
            let _e1051 = vec3(_e902);
            let _e1052 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1051);
            let _e1053 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1051);
            let _e1055 = vec3<f32>(0f, 0f, _e904.z);
            let _e1058 = textureSampleGrad(global_15, global_5, _e433, _e431.xy, _e431.zw);
            let _e1061 = global_8.member_6[2u];
            if (_e1061 > 0.5f) {
                if (_e1061 > 1.5f) {
                    phi_22609_ = _e1058.xw;
                } else {
                    phi_22609_ = _e1058.xy;
                }
                let _e1067 = phi_22609_;
                let _e1069 = ((_e1067 * 2f) - vec2<f32>(1f, 1f));
                phi_22610_ = vec3<f32>(_e1069.x, _e1069.y, sqrt(clamp((1f - dot(_e1069, _e1069)), 0f, 1f)));
            } else {
                phi_22610_ = ((_e1058.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1081 = phi_22610_;
            let _e1084 = global_8.member_4[2u];
            let _e1086 = (_e1081.xy * _e1084);
            let _e1091 = vec3<f32>(_e1086.x, _e1081.y, _e1081.z);
            let _e1101 = (vec3<f32>(dot(_e445, _e1052), dot(_e445, _e1053), dot(_e445, _e1055)) + vec3<f32>(0f, 0f, 1f));
            let _e1102 = (vec3<f32>(_e1091.x, _e1086.y, _e1091.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1108 = (((_e1101 * dot(_e1101, _e1102)) / vec3(_e1101.z)) - _e1102);
            phi_22617_ = (_e1048 + ((((_e1052 * _e1108.x) + (_e1053 * _e1108.y)) + (_e1055 * _e1108.z)) * _e443.z));
        }
        let _e1120 = phi_22617_;
        let _e1121 = global_12;
        let _e1122 = global_13;
        let _e1123 = global_14;
        let _e1126 = cross(_e1121, _e1122);
        phi_22621_ = normalize(((mat3x3<f32>(cross(_e1122, _e1123), cross(_e1123, _e1121), _e1126) * _e1120) * select(1f, -1f, (dot(_e1126, _e1123) < 0f))));
    } else {
        phi_22622_ = _e891;
        if _e895 {
            let _e1134 = global_10;
            let _e1135 = _e1134.xyz;
            let _e1138 = (_e1135 - (_e891 * dot(_e891, _e1135)));
            phi_22623_ = _e891;
            if (dot(_e1138, _e1138) > 0.000000000001f) {
                let _e1141 = normalize(_e1138);
                let _e1144 = global_10[3u];
                let _e1148 = textureSample(global_15, global_5, _e289);
                let _e1151 = global_8.member_6[2u];
                if (_e1151 > 0.5f) {
                    if (_e1151 > 1.5f) {
                        phi_22461_ = _e1148.xw;
                    } else {
                        phi_22461_ = _e1148.xy;
                    }
                    let _e1157 = phi_22461_;
                    let _e1159 = ((_e1157 * 2f) - vec2<f32>(1f, 1f));
                    phi_22462_ = vec3<f32>(_e1159.x, _e1159.y, sqrt(clamp((1f - dot(_e1159, _e1159)), 0f, 1f)));
                } else {
                    phi_22462_ = ((_e1148.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1171 = phi_22462_;
                let _e1174 = global_8.member_4[2u];
                let _e1176 = (_e1171.xy * _e1174);
                phi_22623_ = normalize((((_e1141 * _e1176.x) + ((cross(_e891, _e1141) * select(1f, -1f, (_e1144 < 0f))) * _e1176.y)) + (_e891 * _e1171.z)));
            }
            let _e1187 = phi_22623_;
            phi_22622_ = _e1187;
        }
        let _e1189 = phi_22622_;
        phi_22621_ = _e1189;
    }
    let _e1191 = phi_22621_;
    let _e1194 = global_8.member_5[3u];
    let _e1195 = (_e1194 > 0.5f);
    if _e1195 {
        let _e1198 = global_8.member_1[2u];
        phi_22618_ = clamp(_e1198, 0f, 1f);
    } else {
        phi_22618_ = 0f;
    }
    let _e1201 = phi_22618_;
    phi_4218_ = _e1195;
    if _e1195 {
        let _e1202 = global_27;
        phi_4218_ = !(_e1202);
    }
    let _e1205 = phi_4218_;
    phi_23181_ = _e1191;
    if (_e1205 && (_e1201 <= 0f)) {
        phi_23181_ = -(_e1191);
    }
    let _e1210 = phi_23181_;
    let _e1212 = global.member_4;
    let _e1214 = normalize(_e1212.xyz);
    let _e1216 = global.member_6;
    let _e1217 = _e1216.xyz;
    let _e1218 = global_17;
    let _e1219 = (_e1217 - _e1218);
    let _e1220 = normalize(_e1219);
    let _e1222 = normalize((_e1214 + _e1220));
    let _e1223 = global_27;
    let _e1225 = (_e891 * select(-1f, 1f, _e1223));
    let _e1227 = global_28[0u];
    let _e1228 = (_e1227 > 0.5f);
    let _e1231 = global.member_5[3u];
    phi_23223_ = 1f;
    phi_23167_ = _e889;
    if ((_e1231 > 0.5f) && _e1228) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1237 = global.member_21[0u];
                let _e1238 = i32(_e1237);
                let _e1240 = global.member_20;
                let _e1245 = global.member_20[3u];
                let _e1246 = (dot(_e1240.xyz, _e1218) + _e1245);
                phi_22624_ = 0i;
                loop {
                    let _e1248 = phi_22624_;
                    local_29 = _e1248;
                    local_30 = _e1248;
                    local_31 = _e1248;
                    local_32 = _e1248;
                    local_33 = _e1248;
                    local_34 = _e1248;
                    local_36 = _e1248;
                    local_37 = _e1248;
                    local_38 = _e1248;
                    let _e1250 = (_e1248 < (_e1238 - 1i));
                    phi_6831_ = _e1250;
                    if _e1250 {
                        let _e1253 = global.member_16[_e1248];
                        phi_6831_ = (_e1246 > _e1253);
                    }
                    let _e1256 = phi_6831_;
                    if _e1256 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_22624_ = (_e1248 + 1i);
                    }
                }
                let _e1260 = local_29;
                let _e1262 = global.member_16[_e1260];
                if (_e1246 > _e1262) {
                    phi_22680_ = vec3<f32>(1f, 1f, 1f);
                    phi_22679_ = 1f;
                    break;
                }
                let _e1266 = local_30;
                let _e1268 = global.member_18[_e1266];
                let _e1270 = (_e1218 + (_e1225 * _e1268));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1274 = local_31;
                        let _e1276 = global.member_14[_e1274];
                        let _e1281 = (_e1276 * vec4<f32>(_e1270.x, _e1270.y, _e1270.z, 1f));
                        let _e1283 = (_e1281.x < 0f);
                        phi_6944_ = _e1283;
                        if !(_e1283) {
                            phi_6944_ = (_e1281.x > 1f);
                        }
                        let _e1287 = phi_6944_;
                        phi_6951_ = _e1287;
                        if !(_e1287) {
                            phi_6951_ = (_e1281.y < 0f);
                        }
                        let _e1292 = phi_6951_;
                        phi_6958_ = _e1292;
                        if !(_e1292) {
                            phi_6958_ = (_e1281.y > 1f);
                        }
                        let _e1297 = phi_6958_;
                        if _e1297 {
                            phi_22637_ = 1f;
                            break;
                        }
                        let _e1299 = local_32;
                        let _e1303 = local_33;
                        let _e1309 = global.member_23;
                        let _e1310 = _e1309.xy;
                        let _e1311 = (vec2<f32>(f32((_e1299 & 1i)), f32((_e1303 >> bitcast<u32>(1i)))) * _e1310);
                        let _e1316 = local_34;
                        let _e1318 = global.member_19[_e1316];
                        let _e1319 = (min(_e1281.z, 1f) - _e1318);
                        let _e1322 = global.member_22;
                        let _e1323 = _e1322.xy;
                        let _e1324 = (_e1323 * 0.5f);
                        let _e1326 = (_e1311 + (_e1281.xy * _e1310));
                        let _e1327 = (_e1311 + _e1324);
                        let _e1329 = ((_e1311 + _e1310) - _e1324);
                        let _e1334 = vec4<f32>(_e1327.x, _e1327.y, _e1329.x, _e1329.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1338 = global.member_22[2u];
                                let _e1339 = i32(_e1338);
                                if (_e1339 <= 0i) {
                                    let _e1343 = clamp(_e1326, _e1334.xy, _e1334.zw);
                                    let _e1348 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1343.x, _e1343.y, _e1319).xy, _e1319);
                                    phi_22636_ = _e1348;
                                    break;
                                }
                                let _e1350 = ((_e1326 / _e1323) + vec2<f32>(0.5f, 0.5f));
                                let _e1351 = floor(_e1350);
                                let _e1352 = (_e1350 - _e1351);
                                let _e1354 = (_e1339 == 1i);
                                if _e1354 {
                                    let _e1355 = (_e1352 * 2f);
                                    local_24[0i] = (vec2<f32>(3f, 3f) - _e1355);
                                    local_24[1i] = (vec2<f32>(1f, 1f) + _e1355);
                                    let _e1361 = local_24[0i];
                                    local_25[0i] = (((vec2<f32>(2f, 2f) - _e1352) / _e1361) - vec2<f32>(1f, 1f));
                                    let _e1365 = local_24[1i];
                                    local_25[1i] = ((_e1352 / _e1365) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1369 = (_e1352 * 3f);
                                    local_24[0i] = (vec2<f32>(4f, 4f) - _e1369);
                                    local_24[1i] = vec2<f32>(7f, 7f);
                                    local_24[2i] = (vec2<f32>(1f, 1f) + _e1369);
                                    let _e1377 = local_24[0i];
                                    local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1352 * 2f)) / _e1377) - vec2<f32>(2f, 2f));
                                    let _e1382 = local_24[1i];
                                    local_25[1i] = ((vec2<f32>(3f, 3f) + _e1352) / _e1382);
                                    let _e1385 = local_24[2i];
                                    local_25[2i] = ((_e1352 / _e1385) + vec2<f32>(2f, 2f));
                                }
                                let _e1390 = select(3i, 2i, _e1354);
                                phi_22629_ = 0f;
                                phi_22626_ = 0i;
                                loop {
                                    let _e1392 = phi_22629_;
                                    let _e1394 = phi_22626_;
                                    local_35 = _e1392;
                                    if (_e1394 < _e1390) {
                                        phi_22635_ = _e1392;
                                        phi_22632_ = 0i;
                                        loop {
                                            let _e1397 = phi_22635_;
                                            let _e1399 = phi_22632_;
                                            local_56 = _e1397;
                                            if (_e1399 < _e1390) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1403 = local_25[_e1399][0u];
                                                let _e1406 = local_25[_e1394][1u];
                                                let _e1412 = clamp((_e1323 * ((_e1351 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1403, _e1406))), _e1334.xy, _e1334.zw);
                                                let _e1415 = local_24[_e1399][0u];
                                                let _e1418 = local_24[_e1394][1u];
                                                let _e1424 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1412.x, _e1412.y, _e1319).xy, _e1319);
                                                phi_22635_ = (_e1397 + ((_e1415 * _e1418) * _e1424));
                                                phi_22632_ = (_e1399 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e8260 = local_56;
                                        phi_22629_ = _e8260;
                                        phi_22626_ = (_e1394 + 1i);
                                    }
                                }
                                let _e1430 = local_35;
                                phi_22636_ = (_e1430 * select(0.0069444445f, 0.0625f, _e1354));
                                break;
                            }
                        }
                        let _e1433 = phi_22636_;
                        phi_22637_ = _e1433;
                        break;
                    }
                }
                let _e1435 = phi_22637_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1437 = local_36;
                let _e1439 = local_26[_e1437];
                let _e1442 = local_37;
                let _e1444 = global.member_17[_e1442];
                phi_22677_ = _e1435;
                phi_22674_ = _e1439;
                if (_e1246 > _e1444) {
                    let _e1448 = ((_e1246 - _e1444) / (_e1262 - _e1444));
                    let _e1450 = local_38;
                    let _e1451 = (_e1450 + 1i);
                    if (_e1451 < _e1238) {
                        let _e1455 = global.member_18[_e1451];
                        let _e1457 = (_e1218 + (_e1225 * _e1455));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1461 = global.member_14[_e1451];
                                let _e1466 = (_e1461 * vec4<f32>(_e1457.x, _e1457.y, _e1457.z, 1f));
                                let _e1468 = (_e1466.x < 0f);
                                phi_7231_ = _e1468;
                                if !(_e1468) {
                                    phi_7231_ = (_e1466.x > 1f);
                                }
                                let _e1472 = phi_7231_;
                                phi_7238_ = _e1472;
                                if !(_e1472) {
                                    phi_7238_ = (_e1466.y < 0f);
                                }
                                let _e1477 = phi_7238_;
                                phi_7245_ = _e1477;
                                if !(_e1477) {
                                    phi_7245_ = (_e1466.y > 1f);
                                }
                                let _e1482 = phi_7245_;
                                if _e1482 {
                                    phi_22657_ = 1f;
                                    break;
                                }
                                let _e1490 = global.member_23;
                                let _e1491 = _e1490.xy;
                                let _e1492 = (vec2<f32>(f32((_e1451 & 1i)), f32((_e1451 >> bitcast<u32>(1i)))) * _e1491);
                                let _e1497 = global.member_19[_e1451];
                                let _e1498 = (min(_e1466.z, 1f) - _e1497);
                                let _e1501 = global.member_22;
                                let _e1502 = _e1501.xy;
                                let _e1503 = (_e1502 * 0.5f);
                                let _e1505 = (_e1492 + (_e1466.xy * _e1491));
                                let _e1506 = (_e1492 + _e1503);
                                let _e1508 = ((_e1492 + _e1491) - _e1503);
                                let _e1513 = vec4<f32>(_e1506.x, _e1506.y, _e1508.x, _e1508.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1517 = global.member_22[2u];
                                        let _e1518 = i32(_e1517);
                                        if (_e1518 <= 0i) {
                                            let _e1522 = clamp(_e1505, _e1513.xy, _e1513.zw);
                                            let _e1527 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1522.x, _e1522.y, _e1498).xy, _e1498);
                                            phi_22656_ = _e1527;
                                            break;
                                        }
                                        let _e1529 = ((_e1505 / _e1502) + vec2<f32>(0.5f, 0.5f));
                                        let _e1530 = floor(_e1529);
                                        let _e1531 = (_e1529 - _e1530);
                                        let _e1533 = (_e1518 == 1i);
                                        if _e1533 {
                                            let _e1534 = (_e1531 * 2f);
                                            local_22[0i] = (vec2<f32>(3f, 3f) - _e1534);
                                            local_22[1i] = (vec2<f32>(1f, 1f) + _e1534);
                                            let _e1540 = local_22[0i];
                                            local_23[0i] = (((vec2<f32>(2f, 2f) - _e1531) / _e1540) - vec2<f32>(1f, 1f));
                                            let _e1544 = local_22[1i];
                                            local_23[1i] = ((_e1531 / _e1544) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1548 = (_e1531 * 3f);
                                            local_22[0i] = (vec2<f32>(4f, 4f) - _e1548);
                                            local_22[1i] = vec2<f32>(7f, 7f);
                                            local_22[2i] = (vec2<f32>(1f, 1f) + _e1548);
                                            let _e1556 = local_22[0i];
                                            local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1531 * 2f)) / _e1556) - vec2<f32>(2f, 2f));
                                            let _e1561 = local_22[1i];
                                            local_23[1i] = ((vec2<f32>(3f, 3f) + _e1531) / _e1561);
                                            let _e1564 = local_22[2i];
                                            local_23[2i] = ((_e1531 / _e1564) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1569 = select(3i, 2i, _e1533);
                                        phi_22649_ = 0f;
                                        phi_22646_ = 0i;
                                        loop {
                                            let _e1571 = phi_22649_;
                                            let _e1573 = phi_22646_;
                                            local_39 = _e1571;
                                            if (_e1573 < _e1569) {
                                                phi_22655_ = _e1571;
                                                phi_22652_ = 0i;
                                                loop {
                                                    let _e1576 = phi_22655_;
                                                    let _e1578 = phi_22652_;
                                                    local_57 = _e1576;
                                                    if (_e1578 < _e1569) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1582 = local_23[_e1578][0u];
                                                        let _e1585 = local_23[_e1573][1u];
                                                        let _e1591 = clamp((_e1502 * ((_e1530 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1582, _e1585))), _e1513.xy, _e1513.zw);
                                                        let _e1594 = local_22[_e1578][0u];
                                                        let _e1597 = local_22[_e1573][1u];
                                                        let _e1603 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1591.x, _e1591.y, _e1498).xy, _e1498);
                                                        phi_22655_ = (_e1576 + ((_e1594 * _e1597) * _e1603));
                                                        phi_22652_ = (_e1578 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8275 = local_57;
                                                phi_22649_ = _e8275;
                                                phi_22646_ = (_e1573 + 1i);
                                            }
                                        }
                                        let _e1609 = local_39;
                                        phi_22656_ = (_e1609 * select(0.0069444445f, 0.0625f, _e1533));
                                        break;
                                    }
                                }
                                let _e1612 = phi_22656_;
                                phi_22657_ = _e1612;
                                break;
                            }
                        }
                        let _e1614 = phi_22657_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1617 = local_27[_e1451];
                        phi_22678_ = mix(_e1435, _e1614, _e1448);
                        phi_22675_ = mix(_e1439, _e1617, vec3(_e1448));
                    } else {
                        phi_22678_ = mix(_e1435, 1f, _e1448);
                        phi_22675_ = _e1439;
                    }
                    let _e1622 = phi_22678_;
                    let _e1624 = phi_22675_;
                    phi_22677_ = _e1622;
                    phi_22674_ = _e1624;
                }
                let _e1626 = phi_22677_;
                let _e1628 = phi_22674_;
                let _e1631 = global.member_22[3u];
                phi_22680_ = select(vec3<f32>(1f, 1f, 1f), _e1628, vec3((_e1631 > 0.5f)));
                phi_22679_ = _e1626;
                break;
            }
        }
        let _e1636 = phi_22680_;
        let _e1638 = phi_22679_;
        phi_23223_ = _e1638;
        phi_23167_ = (_e889 * _e1636);
    }
    let _e1641 = phi_23223_;
    let _e1643 = phi_23167_;
    let _e1645 = global.member_5;
    let _e1649 = global.member_4[3u];
    let _e1650 = (_e1645.xyz * _e1649);
    let _e1653 = global_8.member_6[3u];
    let _e1654 = (_e1653 > 0.5f);
    if _e1654 {
        phi_23010_ = 1f;
    } else {
        let _e1657 = global_8.member_4[3u];
        if _e293 {
            phi_22933_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e443.x > 0f) {
                let _e1662 = textureSampleGrad(global_23, global_5, _e441, _e439.xy, _e439.zw);
                phi_22933_ = (_e1662 * _e443.x);
            }
            let _e1665 = phi_22933_;
            phi_23007_ = _e1665;
            if (_e443.y > 0f) {
                let _e1670 = textureSampleGrad(global_23, global_5, _e437, _e435.xy, _e435.zw);
                phi_23007_ = (_e1665 + (_e1670 * _e443.y));
            }
            let _e1674 = phi_23007_;
            phi_23008_ = _e1674;
            if (_e443.z > 0f) {
                let _e1679 = textureSampleGrad(global_23, global_5, _e433, _e431.xy, _e431.zw);
                phi_23008_ = (_e1674 + (_e1679 * _e443.z));
            }
            let _e1683 = phi_23008_;
            phi_23009_ = _e1683;
        } else {
            let _e1684 = textureSample(global_23, global_5, _e289);
            phi_23009_ = _e1684;
        }
        let _e1686 = phi_23009_;
        phi_23010_ = (1f + (_e1657 * (_e1686.x - 1f)));
    }
    let _e1692 = phi_23010_;
    let _e1694 = global_10[3u];
    let _e1695 = abs(_e1694);
    phi_23321_ = _e1692;
    if (_e1695 > 0f) {
        phi_23321_ = (_e1692 * min(_e1695, 1f));
    }
    let _e1700 = phi_23321_;
    if !(_e1195) {
        let _e1702 = dot(_e1210, _e1214);
        let _e1709 = global_8.member_1[3u];
        let _e1713 = global_8.member_1[2u];
        let _e1720 = global.member_29[0u];
        let _e1721 = (_e1720 > 0.5f);
        if _e1721 {
            let _e1723 = global.member_29;
            let _e1730 = ((_e1723.z * _e1210.x) - (_e1723.w * _e1210.z));
            let _e1734 = ((_e1723.w * _e1210.x) + (_e1723.z * _e1210.z));
            let _e1738 = (1.092548f * _e1730);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1210.y), (0.488603f * _e1734), (0.488603f * _e1730), (_e1738 * _e1210.y), ((1.092548f * _e1210.y) * _e1734), (0.315392f * (((3f * _e1734) * _e1734) - 1f)), (_e1738 * _e1734), (0.546274f * ((_e1730 * _e1730) - (_e1210.y * _e1210.y))));
            phi_23848_ = vec3<f32>(0f, 0f, 0f);
            phi_23847_ = 0i;
            loop {
                let _e1753 = phi_23848_;
                let _e1755 = phi_23847_;
                local_40 = _e1753;
                if (_e1755 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1759 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1755, 0i)), 0i);
                    let _e1762 = local_21[_e1755];
                    phi_23848_ = (_e1753 + (_e1759.xyz * _e1762));
                    phi_23847_ = (_e1755 + 1i);
                }
            }
            let _e1767 = local_40;
            let _e1771 = global.member_29[1u];
            phi_23849_ = (max(_e1767, vec3<f32>(0f, 0f, 0f)) * _e1771);
        } else {
            let _e1774 = global.member_9;
            let _e1777 = global.member_8;
            let _e1786 = global.member_8[3u];
            phi_23849_ = (mix(_e1774.xyz, _e1777.xyz, vec3(((_e1210.y * 0.5f) + 0.5f))) * _e1786);
        }
        let _e1789 = phi_23849_;
        let _e1795 = ((_e1643 * ((_e1789 * _e1700) + ((_e1650 * max(_e1702, 0f)) * _e1641))) + ((_e1650 * ((pow(max(dot(_e1210, _e1222), 0f), _e1709) * _e1713) * step(0f, _e1702))) * _e1641));
        let _e1798 = global.member_34[1u];
        phi_23876_ = _e1795;
        if (_e1798 > 0.5f) {
            if _e1721 {
                let _e1801 = global.member_29;
                let _e1808 = ((_e1801.z * _e1210.x) - (_e1801.w * _e1210.z));
                let _e1812 = ((_e1801.w * _e1210.x) + (_e1801.z * _e1210.z));
                let _e1816 = (1.092548f * _e1808);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1210.y), (0.488603f * _e1812), (0.488603f * _e1808), (_e1816 * _e1210.y), ((1.092548f * _e1210.y) * _e1812), (0.315392f * (((3f * _e1812) * _e1812) - 1f)), (_e1816 * _e1812), (0.546274f * ((_e1808 * _e1808) - (_e1210.y * _e1210.y))));
                phi_23859_ = vec3<f32>(0f, 0f, 0f);
                phi_23858_ = 0i;
                loop {
                    let _e1831 = phi_23859_;
                    let _e1833 = phi_23858_;
                    local_41 = _e1831;
                    if (_e1833 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1837 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1833, 0i)), 0i);
                        let _e1840 = local_20[_e1833];
                        phi_23859_ = (_e1831 + (_e1837.xyz * _e1840));
                        phi_23858_ = (_e1833 + 1i);
                    }
                }
                let _e1845 = local_41;
                let _e1849 = global.member_29[1u];
                phi_23860_ = (max(_e1845, vec3<f32>(0f, 0f, 0f)) * _e1849);
            } else {
                let _e1852 = global.member_9;
                let _e1855 = global.member_8;
                let _e1864 = global.member_8[3u];
                phi_23860_ = (mix(_e1852.xyz, _e1855.xyz, vec3(((_e1210.y * 0.5f) + 0.5f))) * _e1864);
            }
            let _e1867 = phi_23860_;
            let _e1871 = global.member_34[0u];
            phi_23866_ = _e1867;
            phi_23865_ = 0i;
            loop {
                let _e1874 = phi_23866_;
                let _e1876 = phi_23865_;
                local_42 = _e1874;
                if (_e1876 < i32(_e1798)) {
                    let _e1879 = (8i * (i32(_e1871) + _e1876));
                    let _e1883 = global_3.member[(_e1879 + 3i)];
                    let _e1884 = bitcast<vec4<f32>>(_e1883);
                    let _e1887 = global_3.member[_e1879];
                    let _e1888 = bitcast<vec4<f32>>(_e1887);
                    let _e1892 = global_3.member[(_e1879 + 1i)];
                    let _e1893 = bitcast<vec4<f32>>(_e1892);
                    let _e1897 = global_3.member[(_e1879 + 2i)];
                    let _e1898 = bitcast<vec4<f32>>(_e1897);
                    let _e1899 = _e1888.xyz;
                    let _e1903 = _e1893.xyz;
                    let _e1907 = _e1898.xyz;
                    let _e1911 = vec3<f32>((dot(_e1899, _e1218) + _e1888.w), (dot(_e1903, _e1218) + _e1893.w), (dot(_e1907, _e1218) + _e1898.w));
                    let _e1912 = _e1884.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e1916 = (_e1912 - abs(_e1911));
                            let _e1921 = min(_e1916.x, min(_e1916.y, _e1916.z));
                            if (_e1921 <= 0f) {
                                phi_24271_ = 0f;
                                break;
                            }
                            if (_e1884.w <= 0f) {
                                phi_24271_ = 1f;
                                break;
                            }
                            let _e1925 = min((_e1921 / _e1884.w), 1f);
                            phi_24271_ = ((_e1925 * _e1925) * (3f - (2f * _e1925)));
                            break;
                        }
                    }
                    let _e1931 = phi_24271_;
                    if (_e1931 <= 0f) {
                        phi_24308_ = _e1874;
                        continue;
                    }
                    let _e1936 = global_3.member[(_e1879 + 4i)];
                    let _e1938 = bitcast<vec4<f32>>(_e1936).xyz;
                    let _e1942 = global_3.member[(_e1879 + 5i)];
                    let _e1943 = bitcast<vec4<f32>>(_e1942);
                    let _e1948 = global_3.member[(_e1879 + 6i)][0u];
                    let _e1949 = bitcast<i32>(_e1948);
                    let _e1950 = dot(_e1899, _e1210);
                    let _e1951 = dot(_e1903, _e1210);
                    let _e1952 = dot(_e1907, _e1210);
                    let _e1953 = vec3<f32>(_e1950, _e1951, _e1952);
                    let _e1959 = ((_e1218 + (_e1210 * _e1943.x)) + (_e1220 * _e1943.y));
                    let _e1974 = clamp(((((vec3<f32>((dot(_e1899, _e1959) + _e1888.w), (dot(_e1903, _e1959) + _e1893.w), (dot(_e1907, _e1959) + _e1898.w)) + _e1912) / max((_e1912 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e1938) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e1938 - vec3<f32>(1f, 1f, 1f)));
                    let _e1975 = vec3<i32>(_e1938);
                    let _e1979 = min(vec3<i32>(_e1974), max((_e1975 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e1981 = (_e1974 - vec3<f32>(_e1979));
                    let _e1982 = (0.488603f * _e1951);
                    let _e1983 = (0.488603f * _e1952);
                    let _e1984 = (0.488603f * _e1950);
                    let _e1985 = (1.092548f * _e1950);
                    let _e1986 = (_e1985 * _e1951);
                    let _e1988 = ((1.092548f * _e1951) * _e1952);
                    let _e1992 = (0.315392f * (((3f * _e1952) * _e1952) - 1f));
                    let _e1993 = (_e1985 * _e1952);
                    let _e1997 = (0.546274f * ((_e1950 * _e1950) - (_e1951 * _e1951)));
                    let _e1998 = (_e1975 - vec3<i32>(1i, 1i, 1i));
                    let _e1999 = min(_e1979, _e1998);
                    let _e2010 = (_e1949 + ((_e1999.x + (_e1975.x * (_e1999.y + (_e1975.y * _e1999.z)))) * 4i));
                    let _e2011 = (vec3<f32>(1f, 1f, 1f) - _e1981);
                    let _e2018 = ((((((vec3<f32>(_e1999) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1938) * _e1912) * 2f) - _e1912) - _e1911);
                    let _e2024 = (dot((_e2018 * inverseSqrt(max(dot(_e2018, _e2018), 0.0000000001f))), _e1953) + 1f);
                    let _e2027 = (_e2011.x * _e2011.y);
                    let _e2034 = (_e2010 + 3i);
                    let _e2038 = global_3.member[_e2034][1u];
                    let _e2043 = (((_e2027 * _e2011.z) * ((0.25f * (_e2024 * _e2024)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2038).y > 0.5f)));
                    let _e2046 = global_3.member[_e2010];
                    let _e2050 = global_3.member[(_e2010 + 1i)];
                    let _e2054 = global_3.member[(_e2010 + 2i)];
                    let _e2057 = global_3.member[_e2034];
                    let _e2059 = unpack2x16float(_e2046.x);
                    let _e2061 = unpack2x16float(_e2046.y);
                    let _e2063 = unpack2x16float(_e2046.z);
                    let _e2065 = unpack2x16float(_e2046.w);
                    let _e2067 = unpack2x16float(_e2050.x);
                    let _e2069 = unpack2x16float(_e2050.y);
                    let _e2071 = unpack2x16float(_e2050.z);
                    let _e2073 = unpack2x16float(_e2050.w);
                    let _e2075 = unpack2x16float(_e2054.x);
                    let _e2077 = unpack2x16float(_e2054.y);
                    let _e2079 = unpack2x16float(_e2054.z);
                    let _e2081 = unpack2x16float(_e2054.w);
                    let _e2083 = unpack2x16float(_e2057.x);
                    let _e2139 = ((((((((((vec3<f32>(_e2059.x, _e2059.y, _e2061.x) * 0.282095f) + (vec3<f32>(_e2061.y, _e2063.x, _e2063.y) * _e1982)) + (vec3<f32>(_e2065.x, _e2065.y, _e2067.x) * _e1983)) + (vec3<f32>(_e2067.y, _e2069.x, _e2069.y) * _e1984)) + (vec3<f32>(_e2071.x, _e2071.y, _e2073.x) * _e1986)) + (vec3<f32>(_e2073.y, _e2075.x, _e2075.y) * _e1988)) + (vec3<f32>(_e2077.x, _e2077.y, _e2079.x) * _e1992)) + (vec3<f32>(_e2079.y, _e2081.x, _e2081.y) * _e1993)) + (vec3<f32>(_e2083.x, _e2083.y, unpack2x16float(_e2057.y).x) * _e1997)) * _e2043);
                    let _e2145 = min((_e1979 + vec3<i32>(1i, 0i, 0i)), _e1998);
                    let _e2154 = (_e1949 + ((_e2145.x + (_e1975.x * (_e2145.y + (_e1975.y * _e2145.z)))) * 4i));
                    let _e2161 = ((((((vec3<f32>(_e2145) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1938) * _e1912) * 2f) - _e1912) - _e1911);
                    let _e2167 = (dot((_e2161 * inverseSqrt(max(dot(_e2161, _e2161), 0.0000000001f))), _e1953) + 1f);
                    let _e2169 = (_e1981.x * _e2011.y);
                    let _e2175 = (_e2154 + 3i);
                    let _e2179 = global_3.member[_e2175][1u];
                    let _e2184 = (((_e2169 * _e2011.z) * ((0.25f * (_e2167 * _e2167)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2179).y > 0.5f)));
                    let _e2187 = global_3.member[_e2154];
                    let _e2191 = global_3.member[(_e2154 + 1i)];
                    let _e2195 = global_3.member[(_e2154 + 2i)];
                    let _e2198 = global_3.member[_e2175];
                    let _e2200 = unpack2x16float(_e2187.x);
                    let _e2202 = unpack2x16float(_e2187.y);
                    let _e2204 = unpack2x16float(_e2187.z);
                    let _e2206 = unpack2x16float(_e2187.w);
                    let _e2208 = unpack2x16float(_e2191.x);
                    let _e2210 = unpack2x16float(_e2191.y);
                    let _e2212 = unpack2x16float(_e2191.z);
                    let _e2214 = unpack2x16float(_e2191.w);
                    let _e2216 = unpack2x16float(_e2195.x);
                    let _e2218 = unpack2x16float(_e2195.y);
                    let _e2220 = unpack2x16float(_e2195.z);
                    let _e2222 = unpack2x16float(_e2195.w);
                    let _e2224 = unpack2x16float(_e2198.x);
                    let _e2280 = ((((((((((vec3<f32>(_e2200.x, _e2200.y, _e2202.x) * 0.282095f) + (vec3<f32>(_e2202.y, _e2204.x, _e2204.y) * _e1982)) + (vec3<f32>(_e2206.x, _e2206.y, _e2208.x) * _e1983)) + (vec3<f32>(_e2208.y, _e2210.x, _e2210.y) * _e1984)) + (vec3<f32>(_e2212.x, _e2212.y, _e2214.x) * _e1986)) + (vec3<f32>(_e2214.y, _e2216.x, _e2216.y) * _e1988)) + (vec3<f32>(_e2218.x, _e2218.y, _e2220.x) * _e1992)) + (vec3<f32>(_e2220.y, _e2222.x, _e2222.y) * _e1993)) + (vec3<f32>(_e2224.x, _e2224.y, unpack2x16float(_e2198.y).x) * _e1997)) * _e2184);
                    let _e2287 = min((_e1979 + vec3<i32>(0i, 1i, 0i)), _e1998);
                    let _e2296 = (_e1949 + ((_e2287.x + (_e1975.x * (_e2287.y + (_e1975.y * _e2287.z)))) * 4i));
                    let _e2303 = ((((((vec3<f32>(_e2287) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1938) * _e1912) * 2f) - _e1912) - _e1911);
                    let _e2309 = (dot((_e2303 * inverseSqrt(max(dot(_e2303, _e2303), 0.0000000001f))), _e1953) + 1f);
                    let _e2311 = (_e2011.x * _e1981.y);
                    let _e2317 = (_e2296 + 3i);
                    let _e2321 = global_3.member[_e2317][1u];
                    let _e2326 = (((_e2311 * _e2011.z) * ((0.25f * (_e2309 * _e2309)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2321).y > 0.5f)));
                    let _e2329 = global_3.member[_e2296];
                    let _e2333 = global_3.member[(_e2296 + 1i)];
                    let _e2337 = global_3.member[(_e2296 + 2i)];
                    let _e2340 = global_3.member[_e2317];
                    let _e2342 = unpack2x16float(_e2329.x);
                    let _e2344 = unpack2x16float(_e2329.y);
                    let _e2346 = unpack2x16float(_e2329.z);
                    let _e2348 = unpack2x16float(_e2329.w);
                    let _e2350 = unpack2x16float(_e2333.x);
                    let _e2352 = unpack2x16float(_e2333.y);
                    let _e2354 = unpack2x16float(_e2333.z);
                    let _e2356 = unpack2x16float(_e2333.w);
                    let _e2358 = unpack2x16float(_e2337.x);
                    let _e2360 = unpack2x16float(_e2337.y);
                    let _e2362 = unpack2x16float(_e2337.z);
                    let _e2364 = unpack2x16float(_e2337.w);
                    let _e2366 = unpack2x16float(_e2340.x);
                    let _e2422 = ((((((((((vec3<f32>(_e2342.x, _e2342.y, _e2344.x) * 0.282095f) + (vec3<f32>(_e2344.y, _e2346.x, _e2346.y) * _e1982)) + (vec3<f32>(_e2348.x, _e2348.y, _e2350.x) * _e1983)) + (vec3<f32>(_e2350.y, _e2352.x, _e2352.y) * _e1984)) + (vec3<f32>(_e2354.x, _e2354.y, _e2356.x) * _e1986)) + (vec3<f32>(_e2356.y, _e2358.x, _e2358.y) * _e1988)) + (vec3<f32>(_e2360.x, _e2360.y, _e2362.x) * _e1992)) + (vec3<f32>(_e2362.y, _e2364.x, _e2364.y) * _e1993)) + (vec3<f32>(_e2366.x, _e2366.y, unpack2x16float(_e2340.y).x) * _e1997)) * _e2326);
                    let _e2429 = min((_e1979 + vec3<i32>(1i, 1i, 0i)), _e1998);
                    let _e2438 = (_e1949 + ((_e2429.x + (_e1975.x * (_e2429.y + (_e1975.y * _e2429.z)))) * 4i));
                    let _e2445 = ((((((vec3<f32>(_e2429) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1938) * _e1912) * 2f) - _e1912) - _e1911);
                    let _e2451 = (dot((_e2445 * inverseSqrt(max(dot(_e2445, _e2445), 0.0000000001f))), _e1953) + 1f);
                    let _e2452 = (_e1981.x * _e1981.y);
                    let _e2458 = (_e2438 + 3i);
                    let _e2462 = global_3.member[_e2458][1u];
                    let _e2467 = (((_e2452 * _e2011.z) * ((0.25f * (_e2451 * _e2451)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2462).y > 0.5f)));
                    let _e2470 = global_3.member[_e2438];
                    let _e2474 = global_3.member[(_e2438 + 1i)];
                    let _e2478 = global_3.member[(_e2438 + 2i)];
                    let _e2481 = global_3.member[_e2458];
                    let _e2483 = unpack2x16float(_e2470.x);
                    let _e2485 = unpack2x16float(_e2470.y);
                    let _e2487 = unpack2x16float(_e2470.z);
                    let _e2489 = unpack2x16float(_e2470.w);
                    let _e2491 = unpack2x16float(_e2474.x);
                    let _e2493 = unpack2x16float(_e2474.y);
                    let _e2495 = unpack2x16float(_e2474.z);
                    let _e2497 = unpack2x16float(_e2474.w);
                    let _e2499 = unpack2x16float(_e2478.x);
                    let _e2501 = unpack2x16float(_e2478.y);
                    let _e2503 = unpack2x16float(_e2478.z);
                    let _e2505 = unpack2x16float(_e2478.w);
                    let _e2507 = unpack2x16float(_e2481.x);
                    let _e2563 = ((((((((((vec3<f32>(_e2483.x, _e2483.y, _e2485.x) * 0.282095f) + (vec3<f32>(_e2485.y, _e2487.x, _e2487.y) * _e1982)) + (vec3<f32>(_e2489.x, _e2489.y, _e2491.x) * _e1983)) + (vec3<f32>(_e2491.y, _e2493.x, _e2493.y) * _e1984)) + (vec3<f32>(_e2495.x, _e2495.y, _e2497.x) * _e1986)) + (vec3<f32>(_e2497.y, _e2499.x, _e2499.y) * _e1988)) + (vec3<f32>(_e2501.x, _e2501.y, _e2503.x) * _e1992)) + (vec3<f32>(_e2503.y, _e2505.x, _e2505.y) * _e1993)) + (vec3<f32>(_e2507.x, _e2507.y, unpack2x16float(_e2481.y).x) * _e1997)) * _e2467);
                    let _e2570 = min((_e1979 + vec3<i32>(0i, 0i, 1i)), _e1998);
                    let _e2579 = (_e1949 + ((_e2570.x + (_e1975.x * (_e2570.y + (_e1975.y * _e2570.z)))) * 4i));
                    let _e2586 = ((((((vec3<f32>(_e2570) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1938) * _e1912) * 2f) - _e1912) - _e1911);
                    let _e2592 = (dot((_e2586 * inverseSqrt(max(dot(_e2586, _e2586), 0.0000000001f))), _e1953) + 1f);
                    let _e2599 = (_e2579 + 3i);
                    let _e2603 = global_3.member[_e2599][1u];
                    let _e2608 = (((_e2027 * _e1981.z) * ((0.25f * (_e2592 * _e2592)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2603).y > 0.5f)));
                    let _e2611 = global_3.member[_e2579];
                    let _e2615 = global_3.member[(_e2579 + 1i)];
                    let _e2619 = global_3.member[(_e2579 + 2i)];
                    let _e2622 = global_3.member[_e2599];
                    let _e2624 = unpack2x16float(_e2611.x);
                    let _e2626 = unpack2x16float(_e2611.y);
                    let _e2628 = unpack2x16float(_e2611.z);
                    let _e2630 = unpack2x16float(_e2611.w);
                    let _e2632 = unpack2x16float(_e2615.x);
                    let _e2634 = unpack2x16float(_e2615.y);
                    let _e2636 = unpack2x16float(_e2615.z);
                    let _e2638 = unpack2x16float(_e2615.w);
                    let _e2640 = unpack2x16float(_e2619.x);
                    let _e2642 = unpack2x16float(_e2619.y);
                    let _e2644 = unpack2x16float(_e2619.z);
                    let _e2646 = unpack2x16float(_e2619.w);
                    let _e2648 = unpack2x16float(_e2622.x);
                    let _e2704 = ((((((((((vec3<f32>(_e2624.x, _e2624.y, _e2626.x) * 0.282095f) + (vec3<f32>(_e2626.y, _e2628.x, _e2628.y) * _e1982)) + (vec3<f32>(_e2630.x, _e2630.y, _e2632.x) * _e1983)) + (vec3<f32>(_e2632.y, _e2634.x, _e2634.y) * _e1984)) + (vec3<f32>(_e2636.x, _e2636.y, _e2638.x) * _e1986)) + (vec3<f32>(_e2638.y, _e2640.x, _e2640.y) * _e1988)) + (vec3<f32>(_e2642.x, _e2642.y, _e2644.x) * _e1992)) + (vec3<f32>(_e2644.y, _e2646.x, _e2646.y) * _e1993)) + (vec3<f32>(_e2648.x, _e2648.y, unpack2x16float(_e2622.y).x) * _e1997)) * _e2608);
                    let _e2711 = min((_e1979 + vec3<i32>(1i, 0i, 1i)), _e1998);
                    let _e2720 = (_e1949 + ((_e2711.x + (_e1975.x * (_e2711.y + (_e1975.y * _e2711.z)))) * 4i));
                    let _e2727 = ((((((vec3<f32>(_e2711) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1938) * _e1912) * 2f) - _e1912) - _e1911);
                    let _e2733 = (dot((_e2727 * inverseSqrt(max(dot(_e2727, _e2727), 0.0000000001f))), _e1953) + 1f);
                    let _e2739 = (_e2720 + 3i);
                    let _e2743 = global_3.member[_e2739][1u];
                    let _e2748 = (((_e2169 * _e1981.z) * ((0.25f * (_e2733 * _e2733)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2743).y > 0.5f)));
                    let _e2751 = global_3.member[_e2720];
                    let _e2755 = global_3.member[(_e2720 + 1i)];
                    let _e2759 = global_3.member[(_e2720 + 2i)];
                    let _e2762 = global_3.member[_e2739];
                    let _e2764 = unpack2x16float(_e2751.x);
                    let _e2766 = unpack2x16float(_e2751.y);
                    let _e2768 = unpack2x16float(_e2751.z);
                    let _e2770 = unpack2x16float(_e2751.w);
                    let _e2772 = unpack2x16float(_e2755.x);
                    let _e2774 = unpack2x16float(_e2755.y);
                    let _e2776 = unpack2x16float(_e2755.z);
                    let _e2778 = unpack2x16float(_e2755.w);
                    let _e2780 = unpack2x16float(_e2759.x);
                    let _e2782 = unpack2x16float(_e2759.y);
                    let _e2784 = unpack2x16float(_e2759.z);
                    let _e2786 = unpack2x16float(_e2759.w);
                    let _e2788 = unpack2x16float(_e2762.x);
                    let _e2844 = ((((((((((vec3<f32>(_e2764.x, _e2764.y, _e2766.x) * 0.282095f) + (vec3<f32>(_e2766.y, _e2768.x, _e2768.y) * _e1982)) + (vec3<f32>(_e2770.x, _e2770.y, _e2772.x) * _e1983)) + (vec3<f32>(_e2772.y, _e2774.x, _e2774.y) * _e1984)) + (vec3<f32>(_e2776.x, _e2776.y, _e2778.x) * _e1986)) + (vec3<f32>(_e2778.y, _e2780.x, _e2780.y) * _e1988)) + (vec3<f32>(_e2782.x, _e2782.y, _e2784.x) * _e1992)) + (vec3<f32>(_e2784.y, _e2786.x, _e2786.y) * _e1993)) + (vec3<f32>(_e2788.x, _e2788.y, unpack2x16float(_e2762.y).x) * _e1997)) * _e2748);
                    let _e2851 = min((_e1979 + vec3<i32>(0i, 1i, 1i)), _e1998);
                    let _e2860 = (_e1949 + ((_e2851.x + (_e1975.x * (_e2851.y + (_e1975.y * _e2851.z)))) * 4i));
                    let _e2867 = ((((((vec3<f32>(_e2851) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1938) * _e1912) * 2f) - _e1912) - _e1911);
                    let _e2873 = (dot((_e2867 * inverseSqrt(max(dot(_e2867, _e2867), 0.0000000001f))), _e1953) + 1f);
                    let _e2879 = (_e2860 + 3i);
                    let _e2883 = global_3.member[_e2879][1u];
                    let _e2888 = (((_e2311 * _e1981.z) * ((0.25f * (_e2873 * _e2873)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2883).y > 0.5f)));
                    let _e2891 = global_3.member[_e2860];
                    let _e2895 = global_3.member[(_e2860 + 1i)];
                    let _e2899 = global_3.member[(_e2860 + 2i)];
                    let _e2902 = global_3.member[_e2879];
                    let _e2904 = unpack2x16float(_e2891.x);
                    let _e2906 = unpack2x16float(_e2891.y);
                    let _e2908 = unpack2x16float(_e2891.z);
                    let _e2910 = unpack2x16float(_e2891.w);
                    let _e2912 = unpack2x16float(_e2895.x);
                    let _e2914 = unpack2x16float(_e2895.y);
                    let _e2916 = unpack2x16float(_e2895.z);
                    let _e2918 = unpack2x16float(_e2895.w);
                    let _e2920 = unpack2x16float(_e2899.x);
                    let _e2922 = unpack2x16float(_e2899.y);
                    let _e2924 = unpack2x16float(_e2899.z);
                    let _e2926 = unpack2x16float(_e2899.w);
                    let _e2928 = unpack2x16float(_e2902.x);
                    let _e2984 = ((((((((((vec3<f32>(_e2904.x, _e2904.y, _e2906.x) * 0.282095f) + (vec3<f32>(_e2906.y, _e2908.x, _e2908.y) * _e1982)) + (vec3<f32>(_e2910.x, _e2910.y, _e2912.x) * _e1983)) + (vec3<f32>(_e2912.y, _e2914.x, _e2914.y) * _e1984)) + (vec3<f32>(_e2916.x, _e2916.y, _e2918.x) * _e1986)) + (vec3<f32>(_e2918.y, _e2920.x, _e2920.y) * _e1988)) + (vec3<f32>(_e2922.x, _e2922.y, _e2924.x) * _e1992)) + (vec3<f32>(_e2924.y, _e2926.x, _e2926.y) * _e1993)) + (vec3<f32>(_e2928.x, _e2928.y, unpack2x16float(_e2902.y).x) * _e1997)) * _e2888);
                    let _e2991 = min((_e1979 + vec3<i32>(1i, 1i, 1i)), _e1998);
                    let _e3000 = (_e1949 + ((_e2991.x + (_e1975.x * (_e2991.y + (_e1975.y * _e2991.z)))) * 4i));
                    let _e3007 = ((((((vec3<f32>(_e2991) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1938) * _e1912) * 2f) - _e1912) - _e1911);
                    let _e3013 = (dot((_e3007 * inverseSqrt(max(dot(_e3007, _e3007), 0.0000000001f))), _e1953) + 1f);
                    let _e3019 = (_e3000 + 3i);
                    let _e3023 = global_3.member[_e3019][1u];
                    let _e3028 = (((_e2452 * _e1981.z) * ((0.25f * (_e3013 * _e3013)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3023).y > 0.5f)));
                    let _e3031 = global_3.member[_e3000];
                    let _e3035 = global_3.member[(_e3000 + 1i)];
                    let _e3039 = global_3.member[(_e3000 + 2i)];
                    let _e3042 = global_3.member[_e3019];
                    let _e3044 = unpack2x16float(_e3031.x);
                    let _e3046 = unpack2x16float(_e3031.y);
                    let _e3048 = unpack2x16float(_e3031.z);
                    let _e3050 = unpack2x16float(_e3031.w);
                    let _e3052 = unpack2x16float(_e3035.x);
                    let _e3054 = unpack2x16float(_e3035.y);
                    let _e3056 = unpack2x16float(_e3035.z);
                    let _e3058 = unpack2x16float(_e3035.w);
                    let _e3060 = unpack2x16float(_e3039.x);
                    let _e3062 = unpack2x16float(_e3039.y);
                    let _e3064 = unpack2x16float(_e3039.z);
                    let _e3066 = unpack2x16float(_e3039.w);
                    let _e3068 = unpack2x16float(_e3042.x);
                    let _e3124 = ((((((((((vec3<f32>(_e3044.x, _e3044.y, _e3046.x) * 0.282095f) + (vec3<f32>(_e3046.y, _e3048.x, _e3048.y) * _e1982)) + (vec3<f32>(_e3050.x, _e3050.y, _e3052.x) * _e1983)) + (vec3<f32>(_e3052.y, _e3054.x, _e3054.y) * _e1984)) + (vec3<f32>(_e3056.x, _e3056.y, _e3058.x) * _e1986)) + (vec3<f32>(_e3058.y, _e3060.x, _e3060.y) * _e1988)) + (vec3<f32>(_e3062.x, _e3062.y, _e3064.x) * _e1992)) + (vec3<f32>(_e3064.y, _e3066.x, _e3066.y) * _e1993)) + (vec3<f32>(_e3068.x, _e3068.y, unpack2x16float(_e3042.y).x) * _e1997)) * _e3028);
                    let _e3129 = (((((((vec4<f32>(_e2139.x, _e2139.y, _e2139.z, _e2043) + vec4<f32>(_e2280.x, _e2280.y, _e2280.z, _e2184)) + vec4<f32>(_e2422.x, _e2422.y, _e2422.z, _e2326)) + vec4<f32>(_e2563.x, _e2563.y, _e2563.z, _e2467)) + vec4<f32>(_e2704.x, _e2704.y, _e2704.z, _e2608)) + vec4<f32>(_e2844.x, _e2844.y, _e2844.z, _e2748)) + vec4<f32>(_e2984.x, _e2984.y, _e2984.z, _e2888)) + vec4<f32>(_e3124.x, _e3124.y, _e3124.z, _e3028));
                    phi_24309_ = _e1874;
                    if (_e3129.w > 0.00001f) {
                        phi_24309_ = mix(_e1874, ((max(_e3129.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3129.w)) * _e1943.z), vec3(_e1931));
                    }
                    let _e3141 = phi_24309_;
                    phi_24308_ = _e3141;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3143 = phi_24308_;
                    phi_23866_ = _e3143;
                    phi_23865_ = (_e1876 + 1i);
                }
            }
            let _e3146 = local_42;
            phi_23876_ = (_e1795 + ((_e1643 * (_e3146 - _e1867)) * _e1700));
        }
        let _e3152 = phi_23876_;
        let _e3155 = global.member_13[3u];
        phi_23875_ = _e3152;
        if (_e3155 > 0.5f) {
            let _e3158 = global.member_11;
            let _e3163 = global.member_11[3u];
            let _e3165 = global_20;
            let _e3168 = global.member_12;
            let _e3173 = global.member_13;
            let _e3176 = clamp(floor((_e3165.xy * _e3168.xy)), vec2<f32>(0f, 0f), (_e3173.xy - vec2<f32>(1f, 1f)));
            let _e3181 = global.member_12[2u];
            let _e3185 = global.member_12[3u];
            let _e3190 = global.member_13[2u];
            let _e3195 = global.member_13[1u];
            let _e3201 = global.member_13[0u];
            let _e3205 = u32(((((clamp(floor(((log2(max((dot(_e3158.xyz, _e1218) + _e3163), 0.000001f)) * _e3181) + _e3185)), 0f, (_e3190 - 1f)) * _e3195) + _e3176.y) * _e3201) + _e3176.x));
            let _e3212 = global_21.member[(_e3205 >> bitcast<u32>(2i))][(_e3205 & 3u)];
            let _e3213 = (_e3212 & 65535u);
            phi_23877_ = _e3152;
            phi_23873_ = _e3213;
            loop {
                let _e3217 = phi_23877_;
                let _e3219 = phi_23873_;
                local_61 = _e3217;
                if (_e3219 < (_e3213 + (_e3212 >> bitcast<u32>(16i)))) {
                    let _e3222 = (_e3219 / 3u);
                    let _e3229 = global_22.member[(_e3222 >> bitcast<u32>(2i))][(_e3222 & 3u)];
                    let _e3235 = ((_e3229 >> bitcast<u32>(((_e3219 - (_e3222 * 3u)) * 10u))) & 1023u);
                    let _e3238 = global_16.member[_e3235];
                    let _e3240 = (_e3238.xyz - _e1218);
                    let _e3241 = dot(_e3240, _e3240);
                    let _e3243 = (_e3241 * _e3238.w);
                    let _e3246 = clamp((1f - (_e3243 * _e3243)), 0f, 1f);
                    let _e3249 = (_e3240 * inverseSqrt(max(_e3241, 0.00000001f)));
                    let _e3252 = global_18.member[_e3235];
                    let _e3255 = global_19.member[_e3235];
                    let _e3263 = clamp(((dot(-(_e3249), _e3255.xyz) * _e3252.w) + _e3255.w), 0f, 1f);
                    let _e3270 = (_e3252.xyz * ((((_e3246 * _e3246) * _e3263) * _e3263) / max(_e3241, 0.0001f)));
                    phi_24236_ = _e3270;
                    if _e1228 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3274 = global.member_21[2u];
                                let _e3275 = u32(_e3274);
                                if (_e3235 < _e3275) {
                                    let _e3279 = global.member_26[_e3235];
                                    let _e3282 = global.member_15[_e3235];
                                    let _e3291 = (_e3279.z * max((_e3282 * vec4<f32>(_e1218.x, _e1218.y, _e1218.z, 1f)).w, 0f));
                                    let _e3294 = global.member_25[0u];
                                    let _e3300 = global.member_25[1u];
                                    let _e3303 = ((_e1218 + (_e1225 * (_e3291 * _e3294))) + (_e3249 * (_e3291 * _e3300)));
                                    let _e3308 = (_e3282 * vec4<f32>(_e3303.x, _e3303.y, _e3303.z, 1f));
                                    if (_e3308.w <= 0f) {
                                        phi_24185_ = 1f;
                                        break;
                                    }
                                    let _e3313 = (_e3308.xyz / vec3(_e3308.w));
                                    let _e3315 = (_e3313.x < 0f);
                                    phi_10857_ = _e3315;
                                    if !(_e3315) {
                                        phi_10857_ = (_e3313.x > 1f);
                                    }
                                    let _e3319 = phi_10857_;
                                    phi_10864_ = _e3319;
                                    if !(_e3319) {
                                        phi_10864_ = (_e3313.y < 0f);
                                    }
                                    let _e3324 = phi_10864_;
                                    phi_10871_ = _e3324;
                                    if !(_e3324) {
                                        phi_10871_ = (_e3313.y > 1f);
                                    }
                                    let _e3329 = phi_10871_;
                                    phi_10878_ = _e3329;
                                    if !(_e3329) {
                                        phi_10878_ = (_e3313.z > 1f);
                                    }
                                    let _e3334 = phi_10878_;
                                    if _e3334 {
                                        phi_24185_ = 1f;
                                        break;
                                    }
                                    let _e3337 = _e3279.xy;
                                    let _e3339 = global.member_23;
                                    let _e3340 = _e3339.zw;
                                    let _e3342 = global.member_22;
                                    let _e3343 = _e3342.xy;
                                    let _e3344 = (_e3343 * 0.5f);
                                    let _e3346 = (_e3337 + (_e3313.xy * _e3340));
                                    let _e3347 = (_e3337 + _e3344);
                                    let _e3349 = ((_e3337 + _e3340) - _e3344);
                                    let _e3354 = vec4<f32>(_e3347.x, _e3347.y, _e3349.x, _e3349.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3358 = global.member_22[2u];
                                            let _e3359 = i32(_e3358);
                                            if (_e3359 <= 0i) {
                                                let _e3363 = clamp(_e3346, _e3354.xy, _e3354.zw);
                                                let _e3368 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3363.x, _e3363.y, _e3313.z).xy, _e3313.z);
                                                phi_24184_ = _e3368;
                                                break;
                                            }
                                            let _e3370 = ((_e3346 / _e3343) + vec2<f32>(0.5f, 0.5f));
                                            let _e3371 = floor(_e3370);
                                            let _e3372 = (_e3370 - _e3371);
                                            let _e3374 = (_e3359 == 1i);
                                            if _e3374 {
                                                let _e3375 = (_e3372 * 2f);
                                                local_16[0i] = (vec2<f32>(3f, 3f) - _e3375);
                                                local_16[1i] = (vec2<f32>(1f, 1f) + _e3375);
                                                let _e3381 = local_16[0i];
                                                local_17[0i] = (((vec2<f32>(2f, 2f) - _e3372) / _e3381) - vec2<f32>(1f, 1f));
                                                let _e3385 = local_16[1i];
                                                local_17[1i] = ((_e3372 / _e3385) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e3389 = (_e3372 * 3f);
                                                local_16[0i] = (vec2<f32>(4f, 4f) - _e3389);
                                                local_16[1i] = vec2<f32>(7f, 7f);
                                                local_16[2i] = (vec2<f32>(1f, 1f) + _e3389);
                                                let _e3397 = local_16[0i];
                                                local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3372 * 2f)) / _e3397) - vec2<f32>(2f, 2f));
                                                let _e3402 = local_16[1i];
                                                local_17[1i] = ((vec2<f32>(3f, 3f) + _e3372) / _e3402);
                                                let _e3405 = local_16[2i];
                                                local_17[2i] = ((_e3372 / _e3405) + vec2<f32>(2f, 2f));
                                            }
                                            let _e3410 = select(3i, 2i, _e3374);
                                            phi_24177_ = 0f;
                                            phi_24174_ = 0i;
                                            loop {
                                                let _e3412 = phi_24177_;
                                                let _e3414 = phi_24174_;
                                                local_43 = _e3412;
                                                if (_e3414 < _e3410) {
                                                    phi_24183_ = _e3412;
                                                    phi_24180_ = 0i;
                                                    loop {
                                                        let _e3417 = phi_24183_;
                                                        let _e3419 = phi_24180_;
                                                        local_59 = _e3417;
                                                        if (_e3419 < _e3410) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3423 = local_17[_e3419][0u];
                                                            let _e3426 = local_17[_e3414][1u];
                                                            let _e3432 = clamp((_e3343 * ((_e3371 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3423, _e3426))), _e3354.xy, _e3354.zw);
                                                            let _e3435 = local_16[_e3419][0u];
                                                            let _e3438 = local_16[_e3414][1u];
                                                            let _e3444 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3432.x, _e3432.y, _e3313.z).xy, _e3313.z);
                                                            phi_24183_ = (_e3417 + ((_e3435 * _e3438) * _e3444));
                                                            phi_24180_ = (_e3419 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8321 = local_59;
                                                    phi_24177_ = _e8321;
                                                    phi_24174_ = (_e3414 + 1i);
                                                }
                                            }
                                            let _e3450 = local_43;
                                            phi_24184_ = (_e3450 * select(0.0069444445f, 0.0625f, _e3374));
                                            break;
                                        }
                                    }
                                    let _e3453 = phi_24184_;
                                    phi_24185_ = _e3453;
                                    break;
                                }
                                let _e3454 = (_e3235 - _e3275);
                                let _e3457 = global.member_21[3u];
                                if (_e3454 >= u32(_e3457)) {
                                    phi_24185_ = 1f;
                                    break;
                                }
                                let _e3462 = global.member_27[_e3454];
                                let _e3465 = global.member_28[_e3454];
                                let _e3467 = _e3462.xyz;
                                let _e3470 = (_e3462.w * length((_e1218 - _e3467)));
                                let _e3473 = global.member_25[0u];
                                let _e3479 = global.member_25[1u];
                                let _e3483 = (((_e1218 + (_e1225 * (_e3470 * _e3473))) + (_e3249 * (_e3470 * _e3479))) - _e3467);
                                let _e3484 = abs(_e3483);
                                let _e3487 = (_e3484.x >= _e3484.y);
                                phi_10948_ = _e3487;
                                if _e3487 {
                                    phi_10948_ = (_e3484.x >= _e3484.z);
                                }
                                let _e3491 = phi_10948_;
                                if _e3491 {
                                    phi_24161_ = select(1i, 0i, (_e3483.x > 0f));
                                    phi_24159_ = _e3484.x;
                                } else {
                                    let _e3496 = (_e3484.y >= _e3484.z);
                                    if _e3496 {
                                        phi_24162_ = select(3i, 2i, (_e3483.y > 0f));
                                    } else {
                                        phi_24162_ = select(5i, 4i, (_e3483.z > 0f));
                                    }
                                    let _e3504 = phi_24162_;
                                    phi_24161_ = _e3504;
                                    phi_24159_ = select(_e3484.z, _e3484.y, _e3496);
                                }
                                let _e3507 = phi_24161_;
                                let _e3509 = phi_24159_;
                                if (_e3509 <= 0f) {
                                    phi_24185_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3512 = local_18[_e3507];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3515 = local_19[_e3507];
                                let _e3520 = global.member_24[2u];
                                let _e3523 = (vec2<f32>(dot(_e3483, _e3512), dot(_e3483, _e3515)) / vec2((_e3509 * _e3520)));
                                let _e3527 = (_e3465.z + (_e3465.w / _e3509));
                                if (_e3527 > 1f) {
                                    phi_24185_ = 1f;
                                    break;
                                }
                                let _e3542 = global.member_24;
                                let _e3543 = _e3542.xy;
                                let _e3545 = (_e3465.xy + (vec2<f32>(f32((_e3507 - (i32(floor((f32(_e3507) / f32(3i)))) * 3i))), f32((_e3507 / 3i))) * _e3543));
                                let _e3554 = global.member_22;
                                let _e3555 = _e3554.xy;
                                let _e3556 = (_e3555 * 0.5f);
                                let _e3558 = (_e3545 + (vec2<f32>((0.5f + (0.5f * _e3523.x)), (0.5f - (0.5f * _e3523.y))) * _e3543));
                                let _e3559 = (_e3545 + _e3556);
                                let _e3561 = ((_e3545 + _e3543) - _e3556);
                                let _e3566 = vec4<f32>(_e3559.x, _e3559.y, _e3561.x, _e3561.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3570 = global.member_22[2u];
                                        let _e3571 = i32(_e3570);
                                        if (_e3571 <= 0i) {
                                            let _e3575 = clamp(_e3558, _e3566.xy, _e3566.zw);
                                            let _e3580 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3575.x, _e3575.y, _e3527).xy, _e3527);
                                            phi_24173_ = _e3580;
                                            break;
                                        }
                                        let _e3582 = ((_e3558 / _e3555) + vec2<f32>(0.5f, 0.5f));
                                        let _e3583 = floor(_e3582);
                                        let _e3584 = (_e3582 - _e3583);
                                        let _e3586 = (_e3571 == 1i);
                                        if _e3586 {
                                            let _e3587 = (_e3584 * 2f);
                                            local_14[0i] = (vec2<f32>(3f, 3f) - _e3587);
                                            local_14[1i] = (vec2<f32>(1f, 1f) + _e3587);
                                            let _e3593 = local_14[0i];
                                            local_15[0i] = (((vec2<f32>(2f, 2f) - _e3584) / _e3593) - vec2<f32>(1f, 1f));
                                            let _e3597 = local_14[1i];
                                            local_15[1i] = ((_e3584 / _e3597) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e3601 = (_e3584 * 3f);
                                            local_14[0i] = (vec2<f32>(4f, 4f) - _e3601);
                                            local_14[1i] = vec2<f32>(7f, 7f);
                                            local_14[2i] = (vec2<f32>(1f, 1f) + _e3601);
                                            let _e3609 = local_14[0i];
                                            local_15[0i] = (((vec2<f32>(3f, 3f) - (_e3584 * 2f)) / _e3609) - vec2<f32>(2f, 2f));
                                            let _e3614 = local_14[1i];
                                            local_15[1i] = ((vec2<f32>(3f, 3f) + _e3584) / _e3614);
                                            let _e3617 = local_14[2i];
                                            local_15[2i] = ((_e3584 / _e3617) + vec2<f32>(2f, 2f));
                                        }
                                        let _e3622 = select(3i, 2i, _e3586);
                                        phi_24166_ = 0f;
                                        phi_24163_ = 0i;
                                        loop {
                                            let _e3624 = phi_24166_;
                                            let _e3626 = phi_24163_;
                                            local_44 = _e3624;
                                            if (_e3626 < _e3622) {
                                                phi_24172_ = _e3624;
                                                phi_24169_ = 0i;
                                                loop {
                                                    let _e3629 = phi_24172_;
                                                    let _e3631 = phi_24169_;
                                                    local_60 = _e3629;
                                                    if (_e3631 < _e3622) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3635 = local_15[_e3631][0u];
                                                        let _e3638 = local_15[_e3626][1u];
                                                        let _e3644 = clamp((_e3555 * ((_e3583 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3635, _e3638))), _e3566.xy, _e3566.zw);
                                                        let _e3647 = local_14[_e3631][0u];
                                                        let _e3650 = local_14[_e3626][1u];
                                                        let _e3656 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3644.x, _e3644.y, _e3527).xy, _e3527);
                                                        phi_24172_ = (_e3629 + ((_e3647 * _e3650) * _e3656));
                                                        phi_24169_ = (_e3631 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8333 = local_60;
                                                phi_24166_ = _e8333;
                                                phi_24163_ = (_e3626 + 1i);
                                            }
                                        }
                                        let _e3662 = local_44;
                                        phi_24173_ = (_e3662 * select(0.0069444445f, 0.0625f, _e3586));
                                        break;
                                    }
                                }
                                let _e3665 = phi_24173_;
                                phi_24185_ = _e3665;
                                break;
                            }
                        }
                        let _e3667 = phi_24185_;
                        phi_24236_ = (_e3270 * _e3667);
                    }
                    let _e3670 = phi_24236_;
                    let _e3671 = dot(_e1210, _e3249);
                    local_58 = (_e3217 + (((_e1643 * max(_e3671, 0f)) * _e3670) + (_e3670 * ((pow(max(dot(_e1210, normalize((_e3249 + _e1220))), 0f), _e1709) * _e1713) * step(0f, _e3671)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8313 = local_58;
                    phi_23877_ = _e8313;
                    phi_23873_ = (_e3219 + bitcast<u32>(1i));
                }
            }
            let _e8343 = local_61;
            phi_23875_ = _e8343;
        }
        let _e3689 = phi_23875_;
        phi_23874_ = _e3689;
    } else {
        if _e293 {
            phi_23040_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e443.x > 0f) {
                let _e3694 = textureSampleGrad(global_29, global_5, _e441, _e439.xy, _e439.zw);
                phi_23040_ = (_e3694 * _e443.x);
            }
            let _e3697 = phi_23040_;
            phi_23054_ = _e3697;
            if (_e443.y > 0f) {
                let _e3702 = textureSampleGrad(global_29, global_5, _e437, _e435.xy, _e435.zw);
                phi_23054_ = (_e3697 + (_e3702 * _e443.y));
            }
            let _e3706 = phi_23054_;
            phi_23055_ = _e3706;
            if (_e443.z > 0f) {
                let _e3711 = textureSampleGrad(global_29, global_5, _e433, _e431.xy, _e431.zw);
                phi_23055_ = (_e3706 + (_e3711 * _e443.z));
            }
            let _e3715 = phi_23055_;
            phi_23056_ = _e3715;
        } else {
            let _e3716 = textureSample(global_29, global_5, _e289);
            phi_23056_ = _e3716;
        }
        let _e3718 = phi_23056_;
        let _e3721 = global_8.member_4[0u];
        let _e3724 = clamp((_e3721 * _e3718.z), 0f, 1f);
        let _e3727 = global_8.member_4[1u];
        let _e3730 = clamp((_e3727 * _e3718.y), 0.045f, 1f);
        phi_23172_ = _e3724;
        phi_23159_ = _e3730;
        if (_e887 > 0f) {
            phi_23172_ = mix(_e3724, _e885.y, _e887);
            phi_23159_ = mix(_e3730, max(_e885.x, 0.045f), _e887);
        }
        let _e3738 = phi_23172_;
        let _e3740 = phi_23159_;
        let _e3741 = (_e3740 * _e3740);
        let _e3743 = (_e1643 * (1f - _e3738));
        let _e3745 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1643, vec3(_e3738));
        let _e3746 = (_e1201 > 0f);
        phi_23208_ = _e1210;
        if _e3746 {
            let _e3747 = dpdx(_e1218);
            let _e3748 = dpdy(_e1218);
            let _e3749 = cross(_e3747, _e3748);
            phi_23209_ = _e1210;
            if (dot(_e3749, _e3749) > 0.00000000000000000001f) {
                phi_23209_ = normalize(((normalize(_e3749) * select(1f, -1f, (dot(_e3749, _e1220) < 0f))) + (_e1210 - _e891)));
            }
            let _e3761 = phi_23209_;
            phi_23208_ = _e3761;
        }
        let _e3763 = phi_23208_;
        let _e3765 = max(dot(_e3763, _e1220), 0.0001f);
        let _e3768 = dot(_e3763, _e1214);
        let _e3769 = clamp(_e3768, 0f, 1f);
        let _e3771 = clamp(dot(_e3763, _e1222), 0f, 1f);
        let _e3773 = clamp(dot(_e1220, _e1222), 0f, 1f);
        phi_23213_ = _e3765;
        phi_23212_ = _e3773;
        if _e3746 {
            phi_23213_ = max(_e3765, 0.5f);
            phi_23212_ = max(_e3773, 0.5f);
        }
        let _e3777 = phi_23213_;
        let _e3779 = phi_23212_;
        let _e3782 = (vec3<f32>(1f, 1f, 1f) - _e3745);
        let _e3784 = (_e3745 + (_e3782 * pow((1f - _e3779), 5f)));
        let _e3785 = (_e3741 * _e3741);
        let _e3787 = (_e3785 - 1f);
        let _e3789 = (((_e3771 * _e3771) * _e3787) + 1f);
        let _e3794 = (1f - _e3785);
        let _e3797 = sqrt((((_e3777 * _e3777) * _e3794) + _e3785));
        let _e3816 = ((((((vec3<f32>(1f, 1f, 1f) - _e3784) * _e3743) * clamp(dot(_e1210, _e1214), 0f, 1f)) + (((_e3784 * ((_e3785 / ((3.1415927f * _e3789) * _e3789)) * (0.5f / max(((_e3769 * _e3797) + (_e3777 * sqrt((((_e3769 * _e3769) * _e3794) + _e3785)))), 0.00001f)))) * 3.1415927f) * _e3769)) * _e1650) * _e1641);
        phi_23335_ = _e3816;
        if _e3746 {
            phi_23335_ = (_e3816 + (((((_e3743 * _e1650) * _e1641) * _e1201) * clamp(-(_e3768), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1220), _e1214), 0f, 1f), 3f)))));
        }
        let _e3832 = phi_23335_;
        let _e3835 = global.member_29[0u];
        let _e3836 = (_e3835 > 0.5f);
        if _e3836 {
            let _e3841 = textureSample(global_6, global_7, (((vec2<f32>(_e3777, _e3740) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3844 = global.member_29;
            let _e3851 = ((_e3844.z * _e1210.x) - (_e3844.w * _e1210.z));
            let _e3855 = ((_e3844.w * _e1210.x) + (_e3844.z * _e1210.z));
            let _e3859 = (1.092548f * _e3851);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1210.y), (0.488603f * _e3855), (0.488603f * _e3851), (_e3859 * _e1210.y), ((1.092548f * _e1210.y) * _e3855), (0.315392f * (((3f * _e3855) * _e3855) - 1f)), (_e3859 * _e3855), (0.546274f * ((_e3851 * _e3851) - (_e1210.y * _e1210.y))));
            phi_23239_ = vec3<f32>(0f, 0f, 0f);
            phi_23238_ = 0i;
            loop {
                let _e3874 = phi_23239_;
                let _e3876 = phi_23238_;
                local_45 = _e3874;
                if (_e3876 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3880 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e3876, 0i)), 0i);
                    let _e3883 = local_13[_e3876];
                    phi_23239_ = (_e3874 + (_e3880.xyz * _e3883));
                    phi_23238_ = (_e3876 + 1i);
                }
            }
            let _e3888 = local_45;
            let _e3892 = global.member_29[1u];
            let _e3895 = reflect(-(_e1220), _e3763);
            let _e3912 = vec2<f32>(((atan2(((_e3844.z * _e3895.x) - (_e3844.w * _e3895.z)), -(((_e3844.w * _e3895.x) + (_e3844.z * _e3895.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3895.y, -1f, 1f)) * 0.31830987f));
            let _e3913 = (_e3740 * 5f);
            let _e3915 = min(i32(_e3913), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3917 = local_11[_e3915];
            let _e3921 = ((_e3912 * vec2<f32>(_e3917.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3922 = floor(_e3921);
            let _e3923 = (_e3921 - _e3922);
            let _e3925 = i32(_e3922.x);
            let _e3927 = i32(_e3922.y);
            phi_23242_ = _e3925;
            if (_e3925 < 0i) {
                phi_23242_ = (_e3925 + _e3917.z);
            }
            let _e3932 = phi_23242_;
            phi_23243_ = _e3932;
            if (_e3932 >= _e3917.z) {
                phi_23243_ = (_e3932 - _e3917.z);
            }
            let _e3937 = phi_23243_;
            let _e3938 = (_e3937 + 1i);
            let _e3940 = select(_e3938, 0i, (_e3938 == _e3917.z));
            let _e3944 = min((_e3927 + 1i), (_e3917.w - 1i));
            let _e3945 = max(_e3927, 0i);
            let _e3946 = _e3917.xy;
            let _e3949 = textureLoad(global_4, (_e3946 + vec2<i32>(_e3937, _e3945)), 0i);
            let _e3953 = textureLoad(global_4, (_e3946 + vec2<i32>(_e3940, _e3945)), 0i);
            let _e3957 = textureLoad(global_4, (_e3946 + vec2<i32>(_e3937, _e3944)), 0i);
            let _e3961 = textureLoad(global_4, (_e3946 + vec2<i32>(_e3940, _e3944)), 0i);
            let _e3964 = vec3(_e3923.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3972 = local_12[(_e3915 + 1i)];
            let _e3976 = ((_e3912 * vec2<f32>(_e3972.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3977 = floor(_e3976);
            let _e3978 = (_e3976 - _e3977);
            let _e3980 = i32(_e3977.x);
            let _e3982 = i32(_e3977.y);
            phi_23249_ = _e3980;
            if (_e3980 < 0i) {
                phi_23249_ = (_e3980 + _e3972.z);
            }
            let _e3987 = phi_23249_;
            phi_23250_ = _e3987;
            if (_e3987 >= _e3972.z) {
                phi_23250_ = (_e3987 - _e3972.z);
            }
            let _e3992 = phi_23250_;
            let _e3993 = (_e3992 + 1i);
            let _e3995 = select(_e3993, 0i, (_e3993 == _e3972.z));
            let _e3999 = min((_e3982 + 1i), (_e3972.w - 1i));
            let _e4000 = max(_e3982, 0i);
            let _e4001 = _e3972.xy;
            let _e4004 = textureLoad(global_4, (_e4001 + vec2<i32>(_e3992, _e4000)), 0i);
            let _e4008 = textureLoad(global_4, (_e4001 + vec2<i32>(_e3995, _e4000)), 0i);
            let _e4012 = textureLoad(global_4, (_e4001 + vec2<i32>(_e3992, _e3999)), 0i);
            let _e4016 = textureLoad(global_4, (_e4001 + vec2<i32>(_e3995, _e3999)), 0i);
            let _e4019 = vec3(_e3978.x);
            phi_23293_ = (max(_e3888, vec3<f32>(0f, 0f, 0f)) * _e3892);
            phi_23281_ = _e3841.xy;
            phi_23257_ = (mix(mix(mix(_e3949.xyz, _e3953.xyz, _e3964), mix(_e3957.xyz, _e3961.xyz, _e3964), vec3(_e3923.y)), mix(mix(_e4004.xyz, _e4008.xyz, _e4019), mix(_e4012.xyz, _e4016.xyz, _e4019), vec3(_e3978.y)), vec3((_e3913 - f32(_e3915)))) * _e3892);
        } else {
            let _e4031 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e3740) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4044 = global.member_9;
            let _e4045 = _e4044.xyz;
            let _e4047 = global.member_8;
            let _e4048 = _e4047.xyz;
            let _e4056 = global.member_8[3u];
            let _e4057 = (mix(_e4045, _e4048, vec3(((_e1210.y * 0.5f) + 0.5f))) * _e4056);
            phi_23293_ = _e4057;
            phi_23281_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4031.x * _e4031.x), exp2((-9.28f * _e3777))) * _e4031.x) + _e4031.y)) + _e4031.zw);
            phi_23257_ = mix((mix(_e4045, _e4048, vec3(((reflect(-(_e1220), _e3763).y * 0.5f) + 0.5f))) * _e4056), _e4057, vec3(_e3740));
        }
        let _e4069 = phi_23293_;
        let _e4071 = phi_23281_;
        let _e4073 = phi_23257_;
        phi_4743_ = _e1654;
        if _e1654 {
            let _e4076 = global.member_33[2u];
            phi_4743_ = (_e4076 > 0.5f);
        }
        let _e4079 = phi_4743_;
        phi_23302_ = _e4073;
        if _e4079 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4082 = global.member_31;
                    let _e4083 = _e4082.xyz;
                    let _e4086 = global.member_33[0u];
                    let _e4091 = global.member_31[3u];
                    let _e4100 = global.member_32[1u];
                    let _e4106 = global.member_32[0u];
                    let _e4109 = (((_e4106 * (1f - smoothstep((_e4086 * 0.5f), _e4086, abs((dot(_e4083, _e1218) - _e4091))))) * smoothstep(0.5f, 0.9f, dot(_e1225, _e4083))) * (1f - smoothstep((_e4100 * 0.5f), _e4100, _e3740)));
                    if (_e4109 <= 0f) {
                        phi_23278_ = _e4073;
                        break;
                    }
                    let _e4116 = global.member_32[3u];
                    let _e4118 = (_e1218 + ((_e1210 - (_e4083 * dot(_e1210, _e4083))) * _e4116));
                    let _e4120 = global.member_30;
                    let _e4125 = (_e4120 * vec4<f32>(_e4118.x, _e4118.y, _e4118.z, 1f));
                    let _e4137 = global.member_32[2u];
                    phi_23277_ = 0f;
                    phi_23276_ = vec3<f32>(0f, 0f, 0f);
                    phi_23275_ = 0i;
                    loop {
                        let _e4140 = phi_23277_;
                        let _e4142 = phi_23276_;
                        let _e4144 = phi_23275_;
                        local_46 = _e4142;
                        local_47 = _e4140;
                        if (_e4144 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4146 = f32(_e4144);
                            let _e4151 = (_e4146 * 2.3999631f);
                            let _e4155 = global.member_33[1u];
                            let _e4160 = ((((vec2<f32>(_e4125.x, -(_e4125.y)) / vec2(_e4125.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4151) * _e4155), sin(_e4151)) * (sqrt(((_e4146 + 0.5f) * 0.083333336f)) * (_e4137 * _e3740))));
                            let _e4162 = min(_e4160, (vec2<f32>(1f, 1f) - _e4160));
                            let _e4166 = smoothstep(0f, 0.04f, min(_e4162.x, _e4162.y));
                            let _e4168 = textureSampleLevel(global_23, global_5, clamp(_e4160, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4169 = _e4168.xyz;
                            phi_23277_ = (_e4140 + (_e4168.w * _e4166));
                            phi_23276_ = (_e4142 + ((_e4169 / (vec3<f32>(1f, 1f, 1f) - min(_e4169, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4166));
                            phi_23275_ = (_e4144 + 1i);
                        }
                    }
                    let _e4180 = local_46;
                    let _e4183 = local_47;
                    phi_23278_ = mix(_e4073, ((_e4180 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4073 * (1f - (_e4183 * 0.083333336f)))), vec3(_e4109));
                    break;
                }
            }
            let _e4191 = phi_23278_;
            phi_23302_ = _e4191;
        }
        let _e4193 = phi_23302_;
        let _e4198 = ((_e3745 * _e4071.x) + vec3(_e4071.y));
        let _e4200 = ((vec3<f32>(1f, 1f, 1f) - _e4198) * _e3743);
        let _e4205 = (_e3832 + (((_e4200 * _e4069) + (_e4198 * _e4193)) * _e1700));
        let _e4208 = global.member_34[0u];
        let _e4211 = global.member_34[1u];
        phi_23808_ = _e4205;
        if ((_e4208 + _e4211) > 0.5f) {
            if (_e4211 > 0.5f) {
                phi_23342_ = _e4069;
                phi_23341_ = 0i;
                loop {
                    let _e4218 = phi_23342_;
                    let _e4220 = phi_23341_;
                    local_62 = _e4218;
                    if (_e4220 < i32(_e4211)) {
                        let _e4223 = (8i * (i32(_e4208) + _e4220));
                        let _e4227 = global_3.member[(_e4223 + 3i)];
                        let _e4228 = bitcast<vec4<f32>>(_e4227);
                        let _e4231 = global_3.member[_e4223];
                        let _e4232 = bitcast<vec4<f32>>(_e4231);
                        let _e4236 = global_3.member[(_e4223 + 1i)];
                        let _e4237 = bitcast<vec4<f32>>(_e4236);
                        let _e4241 = global_3.member[(_e4223 + 2i)];
                        let _e4242 = bitcast<vec4<f32>>(_e4241);
                        let _e4243 = _e4232.xyz;
                        let _e4247 = _e4237.xyz;
                        let _e4251 = _e4242.xyz;
                        let _e4255 = vec3<f32>((dot(_e4243, _e1218) + _e4232.w), (dot(_e4247, _e1218) + _e4237.w), (dot(_e4251, _e1218) + _e4242.w));
                        let _e4256 = _e4228.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4260 = (_e4256 - abs(_e4255));
                                let _e4265 = min(_e4260.x, min(_e4260.y, _e4260.z));
                                if (_e4265 <= 0f) {
                                    phi_23842_ = 0f;
                                    break;
                                }
                                if (_e4228.w <= 0f) {
                                    phi_23842_ = 1f;
                                    break;
                                }
                                let _e4269 = min((_e4265 / _e4228.w), 1f);
                                phi_23842_ = ((_e4269 * _e4269) * (3f - (2f * _e4269)));
                                break;
                            }
                        }
                        let _e4275 = phi_23842_;
                        if (_e4275 <= 0f) {
                            phi_24278_ = _e4218;
                            continue;
                        }
                        let _e4280 = global_3.member[(_e4223 + 4i)];
                        let _e4282 = bitcast<vec4<f32>>(_e4280).xyz;
                        let _e4286 = global_3.member[(_e4223 + 5i)];
                        let _e4287 = bitcast<vec4<f32>>(_e4286);
                        let _e4292 = global_3.member[(_e4223 + 6i)][0u];
                        let _e4293 = bitcast<i32>(_e4292);
                        let _e4294 = dot(_e4243, _e1210);
                        let _e4295 = dot(_e4247, _e1210);
                        let _e4296 = dot(_e4251, _e1210);
                        let _e4297 = vec3<f32>(_e4294, _e4295, _e4296);
                        let _e4303 = ((_e1218 + (_e1210 * _e4287.x)) + (_e1220 * _e4287.y));
                        let _e4318 = clamp(((((vec3<f32>((dot(_e4243, _e4303) + _e4232.w), (dot(_e4247, _e4303) + _e4237.w), (dot(_e4251, _e4303) + _e4242.w)) + _e4256) / max((_e4256 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4282) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4282 - vec3<f32>(1f, 1f, 1f)));
                        let _e4319 = vec3<i32>(_e4282);
                        let _e4323 = min(vec3<i32>(_e4318), max((_e4319 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4325 = (_e4318 - vec3<f32>(_e4323));
                        let _e4326 = (0.488603f * _e4295);
                        let _e4327 = (0.488603f * _e4296);
                        let _e4328 = (0.488603f * _e4294);
                        let _e4329 = (1.092548f * _e4294);
                        let _e4330 = (_e4329 * _e4295);
                        let _e4332 = ((1.092548f * _e4295) * _e4296);
                        let _e4336 = (0.315392f * (((3f * _e4296) * _e4296) - 1f));
                        let _e4337 = (_e4329 * _e4296);
                        let _e4341 = (0.546274f * ((_e4294 * _e4294) - (_e4295 * _e4295)));
                        let _e4342 = (_e4319 - vec3<i32>(1i, 1i, 1i));
                        let _e4343 = min(_e4323, _e4342);
                        let _e4354 = (_e4293 + ((_e4343.x + (_e4319.x * (_e4343.y + (_e4319.y * _e4343.z)))) * 4i));
                        let _e4355 = (vec3<f32>(1f, 1f, 1f) - _e4325);
                        let _e4362 = ((((((vec3<f32>(_e4343) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4282) * _e4256) * 2f) - _e4256) - _e4255);
                        let _e4368 = (dot((_e4362 * inverseSqrt(max(dot(_e4362, _e4362), 0.0000000001f))), _e4297) + 1f);
                        let _e4371 = (_e4355.x * _e4355.y);
                        let _e4378 = (_e4354 + 3i);
                        let _e4382 = global_3.member[_e4378][1u];
                        let _e4387 = (((_e4371 * _e4355.z) * ((0.25f * (_e4368 * _e4368)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4382).y > 0.5f)));
                        let _e4390 = global_3.member[_e4354];
                        let _e4394 = global_3.member[(_e4354 + 1i)];
                        let _e4398 = global_3.member[(_e4354 + 2i)];
                        let _e4401 = global_3.member[_e4378];
                        let _e4403 = unpack2x16float(_e4390.x);
                        let _e4405 = unpack2x16float(_e4390.y);
                        let _e4407 = unpack2x16float(_e4390.z);
                        let _e4409 = unpack2x16float(_e4390.w);
                        let _e4411 = unpack2x16float(_e4394.x);
                        let _e4413 = unpack2x16float(_e4394.y);
                        let _e4415 = unpack2x16float(_e4394.z);
                        let _e4417 = unpack2x16float(_e4394.w);
                        let _e4419 = unpack2x16float(_e4398.x);
                        let _e4421 = unpack2x16float(_e4398.y);
                        let _e4423 = unpack2x16float(_e4398.z);
                        let _e4425 = unpack2x16float(_e4398.w);
                        let _e4427 = unpack2x16float(_e4401.x);
                        let _e4483 = ((((((((((vec3<f32>(_e4403.x, _e4403.y, _e4405.x) * 0.282095f) + (vec3<f32>(_e4405.y, _e4407.x, _e4407.y) * _e4326)) + (vec3<f32>(_e4409.x, _e4409.y, _e4411.x) * _e4327)) + (vec3<f32>(_e4411.y, _e4413.x, _e4413.y) * _e4328)) + (vec3<f32>(_e4415.x, _e4415.y, _e4417.x) * _e4330)) + (vec3<f32>(_e4417.y, _e4419.x, _e4419.y) * _e4332)) + (vec3<f32>(_e4421.x, _e4421.y, _e4423.x) * _e4336)) + (vec3<f32>(_e4423.y, _e4425.x, _e4425.y) * _e4337)) + (vec3<f32>(_e4427.x, _e4427.y, unpack2x16float(_e4401.y).x) * _e4341)) * _e4387);
                        let _e4489 = min((_e4323 + vec3<i32>(1i, 0i, 0i)), _e4342);
                        let _e4498 = (_e4293 + ((_e4489.x + (_e4319.x * (_e4489.y + (_e4319.y * _e4489.z)))) * 4i));
                        let _e4505 = ((((((vec3<f32>(_e4489) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4282) * _e4256) * 2f) - _e4256) - _e4255);
                        let _e4511 = (dot((_e4505 * inverseSqrt(max(dot(_e4505, _e4505), 0.0000000001f))), _e4297) + 1f);
                        let _e4513 = (_e4325.x * _e4355.y);
                        let _e4519 = (_e4498 + 3i);
                        let _e4523 = global_3.member[_e4519][1u];
                        let _e4528 = (((_e4513 * _e4355.z) * ((0.25f * (_e4511 * _e4511)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4523).y > 0.5f)));
                        let _e4531 = global_3.member[_e4498];
                        let _e4535 = global_3.member[(_e4498 + 1i)];
                        let _e4539 = global_3.member[(_e4498 + 2i)];
                        let _e4542 = global_3.member[_e4519];
                        let _e4544 = unpack2x16float(_e4531.x);
                        let _e4546 = unpack2x16float(_e4531.y);
                        let _e4548 = unpack2x16float(_e4531.z);
                        let _e4550 = unpack2x16float(_e4531.w);
                        let _e4552 = unpack2x16float(_e4535.x);
                        let _e4554 = unpack2x16float(_e4535.y);
                        let _e4556 = unpack2x16float(_e4535.z);
                        let _e4558 = unpack2x16float(_e4535.w);
                        let _e4560 = unpack2x16float(_e4539.x);
                        let _e4562 = unpack2x16float(_e4539.y);
                        let _e4564 = unpack2x16float(_e4539.z);
                        let _e4566 = unpack2x16float(_e4539.w);
                        let _e4568 = unpack2x16float(_e4542.x);
                        let _e4624 = ((((((((((vec3<f32>(_e4544.x, _e4544.y, _e4546.x) * 0.282095f) + (vec3<f32>(_e4546.y, _e4548.x, _e4548.y) * _e4326)) + (vec3<f32>(_e4550.x, _e4550.y, _e4552.x) * _e4327)) + (vec3<f32>(_e4552.y, _e4554.x, _e4554.y) * _e4328)) + (vec3<f32>(_e4556.x, _e4556.y, _e4558.x) * _e4330)) + (vec3<f32>(_e4558.y, _e4560.x, _e4560.y) * _e4332)) + (vec3<f32>(_e4562.x, _e4562.y, _e4564.x) * _e4336)) + (vec3<f32>(_e4564.y, _e4566.x, _e4566.y) * _e4337)) + (vec3<f32>(_e4568.x, _e4568.y, unpack2x16float(_e4542.y).x) * _e4341)) * _e4528);
                        let _e4631 = min((_e4323 + vec3<i32>(0i, 1i, 0i)), _e4342);
                        let _e4640 = (_e4293 + ((_e4631.x + (_e4319.x * (_e4631.y + (_e4319.y * _e4631.z)))) * 4i));
                        let _e4647 = ((((((vec3<f32>(_e4631) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4282) * _e4256) * 2f) - _e4256) - _e4255);
                        let _e4653 = (dot((_e4647 * inverseSqrt(max(dot(_e4647, _e4647), 0.0000000001f))), _e4297) + 1f);
                        let _e4655 = (_e4355.x * _e4325.y);
                        let _e4661 = (_e4640 + 3i);
                        let _e4665 = global_3.member[_e4661][1u];
                        let _e4670 = (((_e4655 * _e4355.z) * ((0.25f * (_e4653 * _e4653)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4665).y > 0.5f)));
                        let _e4673 = global_3.member[_e4640];
                        let _e4677 = global_3.member[(_e4640 + 1i)];
                        let _e4681 = global_3.member[(_e4640 + 2i)];
                        let _e4684 = global_3.member[_e4661];
                        let _e4686 = unpack2x16float(_e4673.x);
                        let _e4688 = unpack2x16float(_e4673.y);
                        let _e4690 = unpack2x16float(_e4673.z);
                        let _e4692 = unpack2x16float(_e4673.w);
                        let _e4694 = unpack2x16float(_e4677.x);
                        let _e4696 = unpack2x16float(_e4677.y);
                        let _e4698 = unpack2x16float(_e4677.z);
                        let _e4700 = unpack2x16float(_e4677.w);
                        let _e4702 = unpack2x16float(_e4681.x);
                        let _e4704 = unpack2x16float(_e4681.y);
                        let _e4706 = unpack2x16float(_e4681.z);
                        let _e4708 = unpack2x16float(_e4681.w);
                        let _e4710 = unpack2x16float(_e4684.x);
                        let _e4766 = ((((((((((vec3<f32>(_e4686.x, _e4686.y, _e4688.x) * 0.282095f) + (vec3<f32>(_e4688.y, _e4690.x, _e4690.y) * _e4326)) + (vec3<f32>(_e4692.x, _e4692.y, _e4694.x) * _e4327)) + (vec3<f32>(_e4694.y, _e4696.x, _e4696.y) * _e4328)) + (vec3<f32>(_e4698.x, _e4698.y, _e4700.x) * _e4330)) + (vec3<f32>(_e4700.y, _e4702.x, _e4702.y) * _e4332)) + (vec3<f32>(_e4704.x, _e4704.y, _e4706.x) * _e4336)) + (vec3<f32>(_e4706.y, _e4708.x, _e4708.y) * _e4337)) + (vec3<f32>(_e4710.x, _e4710.y, unpack2x16float(_e4684.y).x) * _e4341)) * _e4670);
                        let _e4773 = min((_e4323 + vec3<i32>(1i, 1i, 0i)), _e4342);
                        let _e4782 = (_e4293 + ((_e4773.x + (_e4319.x * (_e4773.y + (_e4319.y * _e4773.z)))) * 4i));
                        let _e4789 = ((((((vec3<f32>(_e4773) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4282) * _e4256) * 2f) - _e4256) - _e4255);
                        let _e4795 = (dot((_e4789 * inverseSqrt(max(dot(_e4789, _e4789), 0.0000000001f))), _e4297) + 1f);
                        let _e4796 = (_e4325.x * _e4325.y);
                        let _e4802 = (_e4782 + 3i);
                        let _e4806 = global_3.member[_e4802][1u];
                        let _e4811 = (((_e4796 * _e4355.z) * ((0.25f * (_e4795 * _e4795)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4806).y > 0.5f)));
                        let _e4814 = global_3.member[_e4782];
                        let _e4818 = global_3.member[(_e4782 + 1i)];
                        let _e4822 = global_3.member[(_e4782 + 2i)];
                        let _e4825 = global_3.member[_e4802];
                        let _e4827 = unpack2x16float(_e4814.x);
                        let _e4829 = unpack2x16float(_e4814.y);
                        let _e4831 = unpack2x16float(_e4814.z);
                        let _e4833 = unpack2x16float(_e4814.w);
                        let _e4835 = unpack2x16float(_e4818.x);
                        let _e4837 = unpack2x16float(_e4818.y);
                        let _e4839 = unpack2x16float(_e4818.z);
                        let _e4841 = unpack2x16float(_e4818.w);
                        let _e4843 = unpack2x16float(_e4822.x);
                        let _e4845 = unpack2x16float(_e4822.y);
                        let _e4847 = unpack2x16float(_e4822.z);
                        let _e4849 = unpack2x16float(_e4822.w);
                        let _e4851 = unpack2x16float(_e4825.x);
                        let _e4907 = ((((((((((vec3<f32>(_e4827.x, _e4827.y, _e4829.x) * 0.282095f) + (vec3<f32>(_e4829.y, _e4831.x, _e4831.y) * _e4326)) + (vec3<f32>(_e4833.x, _e4833.y, _e4835.x) * _e4327)) + (vec3<f32>(_e4835.y, _e4837.x, _e4837.y) * _e4328)) + (vec3<f32>(_e4839.x, _e4839.y, _e4841.x) * _e4330)) + (vec3<f32>(_e4841.y, _e4843.x, _e4843.y) * _e4332)) + (vec3<f32>(_e4845.x, _e4845.y, _e4847.x) * _e4336)) + (vec3<f32>(_e4847.y, _e4849.x, _e4849.y) * _e4337)) + (vec3<f32>(_e4851.x, _e4851.y, unpack2x16float(_e4825.y).x) * _e4341)) * _e4811);
                        let _e4914 = min((_e4323 + vec3<i32>(0i, 0i, 1i)), _e4342);
                        let _e4923 = (_e4293 + ((_e4914.x + (_e4319.x * (_e4914.y + (_e4319.y * _e4914.z)))) * 4i));
                        let _e4930 = ((((((vec3<f32>(_e4914) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4282) * _e4256) * 2f) - _e4256) - _e4255);
                        let _e4936 = (dot((_e4930 * inverseSqrt(max(dot(_e4930, _e4930), 0.0000000001f))), _e4297) + 1f);
                        let _e4943 = (_e4923 + 3i);
                        let _e4947 = global_3.member[_e4943][1u];
                        let _e4952 = (((_e4371 * _e4325.z) * ((0.25f * (_e4936 * _e4936)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4947).y > 0.5f)));
                        let _e4955 = global_3.member[_e4923];
                        let _e4959 = global_3.member[(_e4923 + 1i)];
                        let _e4963 = global_3.member[(_e4923 + 2i)];
                        let _e4966 = global_3.member[_e4943];
                        let _e4968 = unpack2x16float(_e4955.x);
                        let _e4970 = unpack2x16float(_e4955.y);
                        let _e4972 = unpack2x16float(_e4955.z);
                        let _e4974 = unpack2x16float(_e4955.w);
                        let _e4976 = unpack2x16float(_e4959.x);
                        let _e4978 = unpack2x16float(_e4959.y);
                        let _e4980 = unpack2x16float(_e4959.z);
                        let _e4982 = unpack2x16float(_e4959.w);
                        let _e4984 = unpack2x16float(_e4963.x);
                        let _e4986 = unpack2x16float(_e4963.y);
                        let _e4988 = unpack2x16float(_e4963.z);
                        let _e4990 = unpack2x16float(_e4963.w);
                        let _e4992 = unpack2x16float(_e4966.x);
                        let _e5048 = ((((((((((vec3<f32>(_e4968.x, _e4968.y, _e4970.x) * 0.282095f) + (vec3<f32>(_e4970.y, _e4972.x, _e4972.y) * _e4326)) + (vec3<f32>(_e4974.x, _e4974.y, _e4976.x) * _e4327)) + (vec3<f32>(_e4976.y, _e4978.x, _e4978.y) * _e4328)) + (vec3<f32>(_e4980.x, _e4980.y, _e4982.x) * _e4330)) + (vec3<f32>(_e4982.y, _e4984.x, _e4984.y) * _e4332)) + (vec3<f32>(_e4986.x, _e4986.y, _e4988.x) * _e4336)) + (vec3<f32>(_e4988.y, _e4990.x, _e4990.y) * _e4337)) + (vec3<f32>(_e4992.x, _e4992.y, unpack2x16float(_e4966.y).x) * _e4341)) * _e4952);
                        let _e5055 = min((_e4323 + vec3<i32>(1i, 0i, 1i)), _e4342);
                        let _e5064 = (_e4293 + ((_e5055.x + (_e4319.x * (_e5055.y + (_e4319.y * _e5055.z)))) * 4i));
                        let _e5071 = ((((((vec3<f32>(_e5055) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4282) * _e4256) * 2f) - _e4256) - _e4255);
                        let _e5077 = (dot((_e5071 * inverseSqrt(max(dot(_e5071, _e5071), 0.0000000001f))), _e4297) + 1f);
                        let _e5083 = (_e5064 + 3i);
                        let _e5087 = global_3.member[_e5083][1u];
                        let _e5092 = (((_e4513 * _e4325.z) * ((0.25f * (_e5077 * _e5077)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5087).y > 0.5f)));
                        let _e5095 = global_3.member[_e5064];
                        let _e5099 = global_3.member[(_e5064 + 1i)];
                        let _e5103 = global_3.member[(_e5064 + 2i)];
                        let _e5106 = global_3.member[_e5083];
                        let _e5108 = unpack2x16float(_e5095.x);
                        let _e5110 = unpack2x16float(_e5095.y);
                        let _e5112 = unpack2x16float(_e5095.z);
                        let _e5114 = unpack2x16float(_e5095.w);
                        let _e5116 = unpack2x16float(_e5099.x);
                        let _e5118 = unpack2x16float(_e5099.y);
                        let _e5120 = unpack2x16float(_e5099.z);
                        let _e5122 = unpack2x16float(_e5099.w);
                        let _e5124 = unpack2x16float(_e5103.x);
                        let _e5126 = unpack2x16float(_e5103.y);
                        let _e5128 = unpack2x16float(_e5103.z);
                        let _e5130 = unpack2x16float(_e5103.w);
                        let _e5132 = unpack2x16float(_e5106.x);
                        let _e5188 = ((((((((((vec3<f32>(_e5108.x, _e5108.y, _e5110.x) * 0.282095f) + (vec3<f32>(_e5110.y, _e5112.x, _e5112.y) * _e4326)) + (vec3<f32>(_e5114.x, _e5114.y, _e5116.x) * _e4327)) + (vec3<f32>(_e5116.y, _e5118.x, _e5118.y) * _e4328)) + (vec3<f32>(_e5120.x, _e5120.y, _e5122.x) * _e4330)) + (vec3<f32>(_e5122.y, _e5124.x, _e5124.y) * _e4332)) + (vec3<f32>(_e5126.x, _e5126.y, _e5128.x) * _e4336)) + (vec3<f32>(_e5128.y, _e5130.x, _e5130.y) * _e4337)) + (vec3<f32>(_e5132.x, _e5132.y, unpack2x16float(_e5106.y).x) * _e4341)) * _e5092);
                        let _e5195 = min((_e4323 + vec3<i32>(0i, 1i, 1i)), _e4342);
                        let _e5204 = (_e4293 + ((_e5195.x + (_e4319.x * (_e5195.y + (_e4319.y * _e5195.z)))) * 4i));
                        let _e5211 = ((((((vec3<f32>(_e5195) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4282) * _e4256) * 2f) - _e4256) - _e4255);
                        let _e5217 = (dot((_e5211 * inverseSqrt(max(dot(_e5211, _e5211), 0.0000000001f))), _e4297) + 1f);
                        let _e5223 = (_e5204 + 3i);
                        let _e5227 = global_3.member[_e5223][1u];
                        let _e5232 = (((_e4655 * _e4325.z) * ((0.25f * (_e5217 * _e5217)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5227).y > 0.5f)));
                        let _e5235 = global_3.member[_e5204];
                        let _e5239 = global_3.member[(_e5204 + 1i)];
                        let _e5243 = global_3.member[(_e5204 + 2i)];
                        let _e5246 = global_3.member[_e5223];
                        let _e5248 = unpack2x16float(_e5235.x);
                        let _e5250 = unpack2x16float(_e5235.y);
                        let _e5252 = unpack2x16float(_e5235.z);
                        let _e5254 = unpack2x16float(_e5235.w);
                        let _e5256 = unpack2x16float(_e5239.x);
                        let _e5258 = unpack2x16float(_e5239.y);
                        let _e5260 = unpack2x16float(_e5239.z);
                        let _e5262 = unpack2x16float(_e5239.w);
                        let _e5264 = unpack2x16float(_e5243.x);
                        let _e5266 = unpack2x16float(_e5243.y);
                        let _e5268 = unpack2x16float(_e5243.z);
                        let _e5270 = unpack2x16float(_e5243.w);
                        let _e5272 = unpack2x16float(_e5246.x);
                        let _e5328 = ((((((((((vec3<f32>(_e5248.x, _e5248.y, _e5250.x) * 0.282095f) + (vec3<f32>(_e5250.y, _e5252.x, _e5252.y) * _e4326)) + (vec3<f32>(_e5254.x, _e5254.y, _e5256.x) * _e4327)) + (vec3<f32>(_e5256.y, _e5258.x, _e5258.y) * _e4328)) + (vec3<f32>(_e5260.x, _e5260.y, _e5262.x) * _e4330)) + (vec3<f32>(_e5262.y, _e5264.x, _e5264.y) * _e4332)) + (vec3<f32>(_e5266.x, _e5266.y, _e5268.x) * _e4336)) + (vec3<f32>(_e5268.y, _e5270.x, _e5270.y) * _e4337)) + (vec3<f32>(_e5272.x, _e5272.y, unpack2x16float(_e5246.y).x) * _e4341)) * _e5232);
                        let _e5335 = min((_e4323 + vec3<i32>(1i, 1i, 1i)), _e4342);
                        let _e5344 = (_e4293 + ((_e5335.x + (_e4319.x * (_e5335.y + (_e4319.y * _e5335.z)))) * 4i));
                        let _e5351 = ((((((vec3<f32>(_e5335) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4282) * _e4256) * 2f) - _e4256) - _e4255);
                        let _e5357 = (dot((_e5351 * inverseSqrt(max(dot(_e5351, _e5351), 0.0000000001f))), _e4297) + 1f);
                        let _e5363 = (_e5344 + 3i);
                        let _e5367 = global_3.member[_e5363][1u];
                        let _e5372 = (((_e4796 * _e4325.z) * ((0.25f * (_e5357 * _e5357)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5367).y > 0.5f)));
                        let _e5375 = global_3.member[_e5344];
                        let _e5379 = global_3.member[(_e5344 + 1i)];
                        let _e5383 = global_3.member[(_e5344 + 2i)];
                        let _e5386 = global_3.member[_e5363];
                        let _e5388 = unpack2x16float(_e5375.x);
                        let _e5390 = unpack2x16float(_e5375.y);
                        let _e5392 = unpack2x16float(_e5375.z);
                        let _e5394 = unpack2x16float(_e5375.w);
                        let _e5396 = unpack2x16float(_e5379.x);
                        let _e5398 = unpack2x16float(_e5379.y);
                        let _e5400 = unpack2x16float(_e5379.z);
                        let _e5402 = unpack2x16float(_e5379.w);
                        let _e5404 = unpack2x16float(_e5383.x);
                        let _e5406 = unpack2x16float(_e5383.y);
                        let _e5408 = unpack2x16float(_e5383.z);
                        let _e5410 = unpack2x16float(_e5383.w);
                        let _e5412 = unpack2x16float(_e5386.x);
                        let _e5468 = ((((((((((vec3<f32>(_e5388.x, _e5388.y, _e5390.x) * 0.282095f) + (vec3<f32>(_e5390.y, _e5392.x, _e5392.y) * _e4326)) + (vec3<f32>(_e5394.x, _e5394.y, _e5396.x) * _e4327)) + (vec3<f32>(_e5396.y, _e5398.x, _e5398.y) * _e4328)) + (vec3<f32>(_e5400.x, _e5400.y, _e5402.x) * _e4330)) + (vec3<f32>(_e5402.y, _e5404.x, _e5404.y) * _e4332)) + (vec3<f32>(_e5406.x, _e5406.y, _e5408.x) * _e4336)) + (vec3<f32>(_e5408.y, _e5410.x, _e5410.y) * _e4337)) + (vec3<f32>(_e5412.x, _e5412.y, unpack2x16float(_e5386.y).x) * _e4341)) * _e5372);
                        let _e5473 = (((((((vec4<f32>(_e4483.x, _e4483.y, _e4483.z, _e4387) + vec4<f32>(_e4624.x, _e4624.y, _e4624.z, _e4528)) + vec4<f32>(_e4766.x, _e4766.y, _e4766.z, _e4670)) + vec4<f32>(_e4907.x, _e4907.y, _e4907.z, _e4811)) + vec4<f32>(_e5048.x, _e5048.y, _e5048.z, _e4952)) + vec4<f32>(_e5188.x, _e5188.y, _e5188.z, _e5092)) + vec4<f32>(_e5328.x, _e5328.y, _e5328.z, _e5232)) + vec4<f32>(_e5468.x, _e5468.y, _e5468.z, _e5372));
                        phi_24279_ = _e4218;
                        if (_e5473.w > 0.00001f) {
                            phi_24279_ = mix(_e4218, ((max(_e5473.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e5473.w)) * _e4287.z), vec3(_e4275));
                        }
                        let _e5485 = phi_24279_;
                        phi_24278_ = _e5485;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5487 = phi_24278_;
                        phi_23342_ = _e5487;
                        phi_23341_ = (_e4220 + 1i);
                    }
                }
                let _e8380 = local_62;
                phi_23343_ = _e8380;
            } else {
                phi_23343_ = _e4069;
            }
            let _e5490 = phi_23343_;
            phi_23571_ = _e4193;
            if (_e4208 > 0.5f) {
                if _e3836 {
                    let _e5493 = reflect(-(_e1220), _e3763);
                    let _e5495 = global.member_29;
                    let _e5514 = vec2<f32>(((atan2(((_e5495.z * _e5493.x) - (_e5495.w * _e5493.z)), -(((_e5495.w * _e5493.x) + (_e5495.z * _e5493.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5493.y, -1f, 1f)) * 0.31830987f));
                    let _e5515 = (_e3740 * 5f);
                    let _e5517 = min(i32(_e5515), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5519 = local_9[_e5517];
                    let _e5523 = ((_e5514 * vec2<f32>(_e5519.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5524 = floor(_e5523);
                    let _e5525 = (_e5523 - _e5524);
                    let _e5527 = i32(_e5524.x);
                    let _e5529 = i32(_e5524.y);
                    phi_23366_ = _e5527;
                    if (_e5527 < 0i) {
                        phi_23366_ = (_e5527 + _e5519.z);
                    }
                    let _e5534 = phi_23366_;
                    phi_23367_ = _e5534;
                    if (_e5534 >= _e5519.z) {
                        phi_23367_ = (_e5534 - _e5519.z);
                    }
                    let _e5539 = phi_23367_;
                    let _e5540 = (_e5539 + 1i);
                    let _e5542 = select(_e5540, 0i, (_e5540 == _e5519.z));
                    let _e5546 = min((_e5529 + 1i), (_e5519.w - 1i));
                    let _e5547 = max(_e5529, 0i);
                    let _e5548 = _e5519.xy;
                    let _e5551 = textureLoad(global_4, (_e5548 + vec2<i32>(_e5539, _e5547)), 0i);
                    let _e5555 = textureLoad(global_4, (_e5548 + vec2<i32>(_e5542, _e5547)), 0i);
                    let _e5559 = textureLoad(global_4, (_e5548 + vec2<i32>(_e5539, _e5546)), 0i);
                    let _e5563 = textureLoad(global_4, (_e5548 + vec2<i32>(_e5542, _e5546)), 0i);
                    let _e5566 = vec3(_e5525.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5574 = local_10[(_e5517 + 1i)];
                    let _e5578 = ((_e5514 * vec2<f32>(_e5574.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5579 = floor(_e5578);
                    let _e5580 = (_e5578 - _e5579);
                    let _e5582 = i32(_e5579.x);
                    let _e5584 = i32(_e5579.y);
                    phi_23373_ = _e5582;
                    if (_e5582 < 0i) {
                        phi_23373_ = (_e5582 + _e5574.z);
                    }
                    let _e5589 = phi_23373_;
                    phi_23374_ = _e5589;
                    if (_e5589 >= _e5574.z) {
                        phi_23374_ = (_e5589 - _e5574.z);
                    }
                    let _e5594 = phi_23374_;
                    let _e5595 = (_e5594 + 1i);
                    let _e5597 = select(_e5595, 0i, (_e5595 == _e5574.z));
                    let _e5601 = min((_e5584 + 1i), (_e5574.w - 1i));
                    let _e5602 = max(_e5584, 0i);
                    let _e5603 = _e5574.xy;
                    let _e5606 = textureLoad(global_4, (_e5603 + vec2<i32>(_e5594, _e5602)), 0i);
                    let _e5610 = textureLoad(global_4, (_e5603 + vec2<i32>(_e5597, _e5602)), 0i);
                    let _e5614 = textureLoad(global_4, (_e5603 + vec2<i32>(_e5594, _e5601)), 0i);
                    let _e5618 = textureLoad(global_4, (_e5603 + vec2<i32>(_e5597, _e5601)), 0i);
                    let _e5621 = vec3(_e5580.x);
                    let _e5633 = global.member_29[1u];
                    phi_23380_ = (mix(mix(mix(_e5551.xyz, _e5555.xyz, _e5566), mix(_e5559.xyz, _e5563.xyz, _e5566), vec3(_e5525.y)), mix(mix(_e5606.xyz, _e5610.xyz, _e5621), mix(_e5614.xyz, _e5618.xyz, _e5621), vec3(_e5580.y)), vec3((_e5515 - f32(_e5517)))) * _e5633);
                } else {
                    let _e5638 = global.member_9;
                    let _e5641 = global.member_8;
                    let _e5650 = global.member_8[3u];
                    phi_23380_ = mix((mix(_e5638.xyz, _e5641.xyz, vec3(((reflect(-(_e1220), _e3763).y * 0.5f) + 0.5f))) * _e5650), _e4069, vec3(_e3740));
                }
                let _e5655 = phi_23380_;
                let _e5657 = reflect(-(_e1220), _e3763);
                phi_23462_ = vec3<f32>(0f, 0f, 0f);
                phi_23396_ = 0f;
                phi_23395_ = 0i;
                loop {
                    let _e5660 = phi_23462_;
                    let _e5662 = phi_23396_;
                    let _e5664 = phi_23395_;
                    local_48 = _e5662;
                    local_49 = _e5660;
                    if (_e5664 < i32(_e4208)) {
                        if (_e5662 > 0.999f) {
                            break;
                        }
                        let _e5667 = (_e5664 * 8i);
                        let _e5670 = global_3.member[_e5667];
                        let _e5671 = bitcast<vec4<f32>>(_e5670);
                        let _e5675 = global_3.member[(_e5667 + 1i)];
                        let _e5676 = bitcast<vec4<f32>>(_e5675);
                        let _e5680 = global_3.member[(_e5667 + 2i)];
                        let _e5681 = bitcast<vec4<f32>>(_e5680);
                        let _e5682 = _e5671.xyz;
                        let _e5686 = _e5676.xyz;
                        let _e5690 = _e5681.xyz;
                        let _e5694 = vec3<f32>((dot(_e5682, _e1218) + _e5671.w), (dot(_e5686, _e1218) + _e5676.w), (dot(_e5690, _e1218) + _e5681.w));
                        let _e5698 = global_3.member[(_e5667 + 3i)];
                        let _e5699 = bitcast<vec4<f32>>(_e5698);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5704 = (_e5699.xyz - abs(_e5694));
                                let _e5709 = min(_e5704.x, min(_e5704.y, _e5704.z));
                                if (_e5709 <= 0f) {
                                    phi_23397_ = 0f;
                                    break;
                                }
                                if (_e5699.w <= 0f) {
                                    phi_23397_ = 1f;
                                    break;
                                }
                                let _e5713 = min((_e5709 / _e5699.w), 1f);
                                phi_23397_ = ((_e5713 * _e5713) * (3f - (2f * _e5713)));
                                break;
                            }
                        }
                        let _e5719 = phi_23397_;
                        if (_e5719 <= 0f) {
                            phi_24293_ = _e5660;
                            phi_24292_ = _e5662;
                            continue;
                        }
                        let _e5724 = global_3.member[(_e5667 + 4i)];
                        let _e5725 = bitcast<vec4<f32>>(_e5724);
                        let _e5729 = global_3.member[(_e5667 + 5i)];
                        let _e5730 = bitcast<vec4<f32>>(_e5729);
                        let _e5734 = vec3<f32>(dot(_e5682, _e5657), dot(_e5686, _e5657), dot(_e5690, _e5657));
                        if (_e5725.w > 0.5f) {
                            let _e5737 = _e5725.xyz;
                            let _e5739 = -(_e5737);
                            let _e5740 = clamp(_e5694, _e5739, _e5737);
                            let _e5744 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e5734));
                            let _e5748 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e5739, _e5737, step(vec3<f32>(0f, 0f, 0f), _e5734)) - _e5740) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e5734, _e5744)), _e5744);
                            let _e5757 = ((_e5740 + (_e5734 * max(min(_e5748.x, min(_e5748.y, _e5748.z)), 0f))) - _e5730.xyz);
                            if (dot(_e5757, _e5757) > 0.000000000001f) {
                                phi_23398_ = normalize(_e5757);
                            } else {
                                phi_23398_ = _e5734;
                            }
                            let _e5762 = phi_23398_;
                            phi_23399_ = _e5762;
                        } else {
                            phi_23399_ = _e5734;
                        }
                        let _e5764 = phi_23399_;
                        let _e5769 = global_3.member[(_e5667 + 6i)][0u];
                        let _e5770 = bitcast<i32>(_e5769);
                        let _e5781 = vec2<f32>(((atan2(_e5764.x, -(_e5764.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e5764.y, -1f, 1f)) * 0.31830987f));
                        let _e5782 = (_e3740 * 5f);
                        let _e5784 = min(i32(_e5782), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e5786 = local_8[_e5784];
                        let _e5788 = (_e5770 + _e5786.x);
                        let _e5792 = ((_e5781 * vec2<f32>(_e5786.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e5793 = floor(_e5792);
                        let _e5794 = (_e5792 - _e5793);
                        let _e5796 = i32(_e5793.x);
                        let _e5798 = i32(_e5793.y);
                        phi_23400_ = _e5796;
                        if (_e5796 < 0i) {
                            phi_23400_ = (_e5796 + _e5786.y);
                        }
                        let _e5803 = phi_23400_;
                        phi_23401_ = _e5803;
                        if (_e5803 >= _e5786.y) {
                            phi_23401_ = (_e5803 - _e5786.y);
                        }
                        let _e5808 = phi_23401_;
                        let _e5809 = (_e5808 + 1i);
                        let _e5811 = select(_e5809, 0i, (_e5809 == _e5786.y));
                        let _e5818 = (_e5788 + (max(_e5798, 0i) * _e5786.y));
                        let _e5819 = (_e5818 + _e5808);
                        let _e5824 = global_3.member[(_e5819 >> bitcast<u32>(1i))];
                        if ((_e5819 & 1i) == 0i) {
                            phi_23407_ = _e5824.xy;
                        } else {
                            phi_23407_ = _e5824.zw;
                        }
                        let _e5830 = phi_23407_;
                        let _e5832 = unpack2x16float(_e5830.x);
                        let _e5839 = (_e5818 + _e5811);
                        let _e5844 = global_3.member[(_e5839 >> bitcast<u32>(1i))];
                        if ((_e5839 & 1i) == 0i) {
                            phi_23409_ = _e5844.xy;
                        } else {
                            phi_23409_ = _e5844.zw;
                        }
                        let _e5850 = phi_23409_;
                        let _e5852 = unpack2x16float(_e5850.x);
                        let _e5860 = (_e5788 + (min((_e5798 + 1i), (_e5786.z - 1i)) * _e5786.y));
                        let _e5861 = (_e5860 + _e5808);
                        let _e5866 = global_3.member[(_e5861 >> bitcast<u32>(1i))];
                        if ((_e5861 & 1i) == 0i) {
                            phi_23412_ = _e5866.xy;
                        } else {
                            phi_23412_ = _e5866.zw;
                        }
                        let _e5872 = phi_23412_;
                        let _e5874 = unpack2x16float(_e5872.x);
                        let _e5881 = (_e5860 + _e5811);
                        let _e5886 = global_3.member[(_e5881 >> bitcast<u32>(1i))];
                        if ((_e5881 & 1i) == 0i) {
                            phi_23413_ = _e5886.xy;
                        } else {
                            phi_23413_ = _e5886.zw;
                        }
                        let _e5892 = phi_23413_;
                        let _e5894 = unpack2x16float(_e5892.x);
                        let _e5902 = vec3(_e5794.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e5910 = local_7[(_e5784 + 1i)];
                        let _e5912 = (_e5770 + _e5910.x);
                        let _e5916 = ((_e5781 * vec2<f32>(_e5910.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e5917 = floor(_e5916);
                        let _e5918 = (_e5916 - _e5917);
                        let _e5920 = i32(_e5917.x);
                        let _e5922 = i32(_e5917.y);
                        phi_23414_ = _e5920;
                        if (_e5920 < 0i) {
                            phi_23414_ = (_e5920 + _e5910.y);
                        }
                        let _e5927 = phi_23414_;
                        phi_23415_ = _e5927;
                        if (_e5927 >= _e5910.y) {
                            phi_23415_ = (_e5927 - _e5910.y);
                        }
                        let _e5932 = phi_23415_;
                        let _e5933 = (_e5932 + 1i);
                        let _e5935 = select(_e5933, 0i, (_e5933 == _e5910.y));
                        let _e5942 = (_e5912 + (max(_e5922, 0i) * _e5910.y));
                        let _e5943 = (_e5942 + _e5932);
                        let _e5948 = global_3.member[(_e5943 >> bitcast<u32>(1i))];
                        if ((_e5943 & 1i) == 0i) {
                            phi_23421_ = _e5948.xy;
                        } else {
                            phi_23421_ = _e5948.zw;
                        }
                        let _e5954 = phi_23421_;
                        let _e5956 = unpack2x16float(_e5954.x);
                        let _e5963 = (_e5942 + _e5935);
                        let _e5968 = global_3.member[(_e5963 >> bitcast<u32>(1i))];
                        if ((_e5963 & 1i) == 0i) {
                            phi_23423_ = _e5968.xy;
                        } else {
                            phi_23423_ = _e5968.zw;
                        }
                        let _e5974 = phi_23423_;
                        let _e5976 = unpack2x16float(_e5974.x);
                        let _e5984 = (_e5912 + (min((_e5922 + 1i), (_e5910.z - 1i)) * _e5910.y));
                        let _e5985 = (_e5984 + _e5932);
                        let _e5990 = global_3.member[(_e5985 >> bitcast<u32>(1i))];
                        if ((_e5985 & 1i) == 0i) {
                            phi_23426_ = _e5990.xy;
                        } else {
                            phi_23426_ = _e5990.zw;
                        }
                        let _e5996 = phi_23426_;
                        let _e5998 = unpack2x16float(_e5996.x);
                        let _e6005 = (_e5984 + _e5935);
                        let _e6010 = global_3.member[(_e6005 >> bitcast<u32>(1i))];
                        if ((_e6005 & 1i) == 0i) {
                            phi_23427_ = _e6010.xy;
                        } else {
                            phi_23427_ = _e6010.zw;
                        }
                        let _e6016 = phi_23427_;
                        let _e6018 = unpack2x16float(_e6016.x);
                        let _e6026 = vec3(_e5918.x);
                        let _e6039 = (_e5719 * (1f - _e5662));
                        phi_24293_ = (_e5660 + ((mix(mix(mix(vec3<f32>(_e5832.x, _e5832.y, unpack2x16float(_e5830.y).x), vec3<f32>(_e5852.x, _e5852.y, unpack2x16float(_e5850.y).x), _e5902), mix(vec3<f32>(_e5874.x, _e5874.y, unpack2x16float(_e5872.y).x), vec3<f32>(_e5894.x, _e5894.y, unpack2x16float(_e5892.y).x), _e5902), vec3(_e5794.y)), mix(mix(vec3<f32>(_e5956.x, _e5956.y, unpack2x16float(_e5954.y).x), vec3<f32>(_e5976.x, _e5976.y, unpack2x16float(_e5974.y).x), _e6026), mix(vec3<f32>(_e5998.x, _e5998.y, unpack2x16float(_e5996.y).x), vec3<f32>(_e6018.x, _e6018.y, unpack2x16float(_e6016.y).x), _e6026), vec3(_e5918.y)), vec3((_e5782 - f32(_e5784)))) * _e5730.w) * _e6039));
                        phi_24292_ = (_e5662 + _e6039);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6044 = phi_24293_;
                        let _e6046 = phi_24292_;
                        phi_23462_ = _e6044;
                        phi_23396_ = _e6046;
                        phi_23395_ = (_e5664 + 1i);
                    }
                }
                let _e6049 = local_48;
                let _e6053 = local_49;
                let _e6054 = (_e6053 + (_e5655 * (1f - _e6049)));
                phi_4861_ = _e1654;
                if _e1654 {
                    let _e6057 = global.member_33[2u];
                    phi_4861_ = (_e6057 > 0.5f);
                }
                let _e6060 = phi_4861_;
                phi_23572_ = _e6054;
                if _e6060 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6063 = global.member_31;
                            let _e6064 = _e6063.xyz;
                            let _e6067 = global.member_33[0u];
                            let _e6072 = global.member_31[3u];
                            let _e6081 = global.member_32[1u];
                            let _e6087 = global.member_32[0u];
                            let _e6090 = (((_e6087 * (1f - smoothstep((_e6067 * 0.5f), _e6067, abs((dot(_e6064, _e1218) - _e6072))))) * smoothstep(0.5f, 0.9f, dot(_e1225, _e6064))) * (1f - smoothstep((_e6081 * 0.5f), _e6081, _e3740)));
                            if (_e6090 <= 0f) {
                                phi_23538_ = _e6054;
                                break;
                            }
                            let _e6097 = global.member_32[3u];
                            let _e6099 = (_e1218 + ((_e1210 - (_e6064 * dot(_e1210, _e6064))) * _e6097));
                            let _e6101 = global.member_30;
                            let _e6106 = (_e6101 * vec4<f32>(_e6099.x, _e6099.y, _e6099.z, 1f));
                            let _e6118 = global.member_32[2u];
                            phi_23537_ = 0f;
                            phi_23536_ = vec3<f32>(0f, 0f, 0f);
                            phi_23535_ = 0i;
                            loop {
                                let _e6121 = phi_23537_;
                                let _e6123 = phi_23536_;
                                let _e6125 = phi_23535_;
                                local_50 = _e6123;
                                local_51 = _e6121;
                                if (_e6125 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6127 = f32(_e6125);
                                    let _e6132 = (_e6127 * 2.3999631f);
                                    let _e6136 = global.member_33[1u];
                                    let _e6141 = ((((vec2<f32>(_e6106.x, -(_e6106.y)) / vec2(_e6106.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6132) * _e6136), sin(_e6132)) * (sqrt(((_e6127 + 0.5f) * 0.083333336f)) * (_e6118 * _e3740))));
                                    let _e6143 = min(_e6141, (vec2<f32>(1f, 1f) - _e6141));
                                    let _e6147 = smoothstep(0f, 0.04f, min(_e6143.x, _e6143.y));
                                    let _e6149 = textureSampleLevel(global_23, global_5, clamp(_e6141, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6150 = _e6149.xyz;
                                    phi_23537_ = (_e6121 + (_e6149.w * _e6147));
                                    phi_23536_ = (_e6123 + ((_e6150 / (vec3<f32>(1f, 1f, 1f) - min(_e6150, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6147));
                                    phi_23535_ = (_e6125 + 1i);
                                }
                            }
                            let _e6161 = local_50;
                            let _e6164 = local_51;
                            phi_23538_ = mix(_e6054, ((_e6161 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6054 * (1f - (_e6164 * 0.083333336f)))), vec3(_e6090));
                            break;
                        }
                    }
                    let _e6172 = phi_23538_;
                    phi_23572_ = _e6172;
                }
                let _e6174 = phi_23572_;
                phi_23571_ = _e6174;
            }
            let _e6176 = phi_23571_;
            phi_23808_ = (_e4205 + (((_e4200 * (_e5490 - _e4069)) + (_e4198 * (_e6176 - _e4193))) * _e1700));
        }
        let _e6185 = phi_23808_;
        let _e6188 = global.member_13[3u];
        phi_23878_ = _e6185;
        if (_e6188 > 0.5f) {
            let _e6191 = global.member_11;
            let _e6196 = global.member_11[3u];
            let _e6198 = global_20;
            let _e6201 = global.member_12;
            let _e6206 = global.member_13;
            let _e6209 = clamp(floor((_e6198.xy * _e6201.xy)), vec2<f32>(0f, 0f), (_e6206.xy - vec2<f32>(1f, 1f)));
            let _e6214 = global.member_12[2u];
            let _e6218 = global.member_12[3u];
            let _e6223 = global.member_13[2u];
            let _e6228 = global.member_13[1u];
            let _e6234 = global.member_13[0u];
            let _e6238 = u32(((((clamp(floor(((log2(max((dot(_e6191.xyz, _e1218) + _e6196), 0.000001f)) * _e6214) + _e6218)), 0f, (_e6223 - 1f)) * _e6228) + _e6209.y) * _e6234) + _e6209.x));
            let _e6245 = global_21.member[(_e6238 >> bitcast<u32>(2i))][(_e6238 & 3u)];
            let _e6246 = (_e6245 & 65535u);
            phi_23807_ = _e6185;
            phi_23673_ = _e6246;
            loop {
                let _e6250 = phi_23807_;
                let _e6252 = phi_23673_;
                local_66 = _e6250;
                if (_e6252 < (_e6246 + (_e6245 >> bitcast<u32>(16i)))) {
                    let _e6255 = (_e6252 / 3u);
                    let _e6262 = global_22.member[(_e6255 >> bitcast<u32>(2i))][(_e6255 & 3u)];
                    let _e6268 = ((_e6262 >> bitcast<u32>(((_e6252 - (_e6255 * 3u)) * 10u))) & 1023u);
                    let _e6271 = global_16.member[_e6268];
                    let _e6273 = (_e6271.xyz - _e1218);
                    let _e6274 = dot(_e6273, _e6273);
                    let _e6276 = (_e6274 * _e6271.w);
                    let _e6279 = clamp((1f - (_e6276 * _e6276)), 0f, 1f);
                    let _e6282 = (_e6273 * inverseSqrt(max(_e6274, 0.00000001f)));
                    let _e6285 = global_18.member[_e6268];
                    let _e6288 = global_19.member[_e6268];
                    let _e6296 = clamp(((dot(-(_e6282), _e6288.xyz) * _e6285.w) + _e6288.w), 0f, 1f);
                    let _e6303 = (_e6285.xyz * ((((_e6279 * _e6279) * _e6296) * _e6296) / max(_e6274, 0.0001f)));
                    phi_23805_ = _e6303;
                    if _e1228 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6307 = global.member_21[2u];
                                let _e6308 = u32(_e6307);
                                if (_e6268 < _e6308) {
                                    let _e6312 = global.member_26[_e6268];
                                    let _e6315 = global.member_15[_e6268];
                                    let _e6324 = (_e6312.z * max((_e6315 * vec4<f32>(_e1218.x, _e1218.y, _e1218.z, 1f)).w, 0f));
                                    let _e6327 = global.member_25[0u];
                                    let _e6333 = global.member_25[1u];
                                    let _e6336 = ((_e1218 + (_e1225 * (_e6324 * _e6327))) + (_e6282 * (_e6324 * _e6333)));
                                    let _e6341 = (_e6315 * vec4<f32>(_e6336.x, _e6336.y, _e6336.z, 1f));
                                    if (_e6341.w <= 0f) {
                                        phi_23700_ = 1f;
                                        break;
                                    }
                                    let _e6346 = (_e6341.xyz / vec3(_e6341.w));
                                    let _e6348 = (_e6346.x < 0f);
                                    phi_16895_ = _e6348;
                                    if !(_e6348) {
                                        phi_16895_ = (_e6346.x > 1f);
                                    }
                                    let _e6352 = phi_16895_;
                                    phi_16902_ = _e6352;
                                    if !(_e6352) {
                                        phi_16902_ = (_e6346.y < 0f);
                                    }
                                    let _e6357 = phi_16902_;
                                    phi_16909_ = _e6357;
                                    if !(_e6357) {
                                        phi_16909_ = (_e6346.y > 1f);
                                    }
                                    let _e6362 = phi_16909_;
                                    phi_16916_ = _e6362;
                                    if !(_e6362) {
                                        phi_16916_ = (_e6346.z > 1f);
                                    }
                                    let _e6367 = phi_16916_;
                                    if _e6367 {
                                        phi_23700_ = 1f;
                                        break;
                                    }
                                    let _e6370 = _e6312.xy;
                                    let _e6372 = global.member_23;
                                    let _e6373 = _e6372.zw;
                                    let _e6375 = global.member_22;
                                    let _e6376 = _e6375.xy;
                                    let _e6377 = (_e6376 * 0.5f);
                                    let _e6379 = (_e6370 + (_e6346.xy * _e6373));
                                    let _e6380 = (_e6370 + _e6377);
                                    let _e6382 = ((_e6370 + _e6373) - _e6377);
                                    let _e6387 = vec4<f32>(_e6380.x, _e6380.y, _e6382.x, _e6382.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6391 = global.member_22[2u];
                                            let _e6392 = i32(_e6391);
                                            if (_e6392 <= 0i) {
                                                let _e6396 = clamp(_e6379, _e6387.xy, _e6387.zw);
                                                let _e6401 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6396.x, _e6396.y, _e6346.z).xy, _e6346.z);
                                                phi_23699_ = _e6401;
                                                break;
                                            }
                                            let _e6403 = ((_e6379 / _e6376) + vec2<f32>(0.5f, 0.5f));
                                            let _e6404 = floor(_e6403);
                                            let _e6405 = (_e6403 - _e6404);
                                            let _e6407 = (_e6392 == 1i);
                                            if _e6407 {
                                                let _e6408 = (_e6405 * 2f);
                                                local_3[0i] = (vec2<f32>(3f, 3f) - _e6408);
                                                local_3[1i] = (vec2<f32>(1f, 1f) + _e6408);
                                                let _e6414 = local_3[0i];
                                                local_4[0i] = (((vec2<f32>(2f, 2f) - _e6405) / _e6414) - vec2<f32>(1f, 1f));
                                                let _e6418 = local_3[1i];
                                                local_4[1i] = ((_e6405 / _e6418) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e6422 = (_e6405 * 3f);
                                                local_3[0i] = (vec2<f32>(4f, 4f) - _e6422);
                                                local_3[1i] = vec2<f32>(7f, 7f);
                                                local_3[2i] = (vec2<f32>(1f, 1f) + _e6422);
                                                let _e6430 = local_3[0i];
                                                local_4[0i] = (((vec2<f32>(3f, 3f) - (_e6405 * 2f)) / _e6430) - vec2<f32>(2f, 2f));
                                                let _e6435 = local_3[1i];
                                                local_4[1i] = ((vec2<f32>(3f, 3f) + _e6405) / _e6435);
                                                let _e6438 = local_3[2i];
                                                local_4[2i] = ((_e6405 / _e6438) + vec2<f32>(2f, 2f));
                                            }
                                            let _e6443 = select(3i, 2i, _e6407);
                                            phi_23692_ = 0f;
                                            phi_23689_ = 0i;
                                            loop {
                                                let _e6445 = phi_23692_;
                                                let _e6447 = phi_23689_;
                                                local_52 = _e6445;
                                                if (_e6447 < _e6443) {
                                                    phi_23698_ = _e6445;
                                                    phi_23695_ = 0i;
                                                    loop {
                                                        let _e6450 = phi_23698_;
                                                        let _e6452 = phi_23695_;
                                                        local_64 = _e6450;
                                                        if (_e6452 < _e6443) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e6456 = local_4[_e6452][0u];
                                                            let _e6459 = local_4[_e6447][1u];
                                                            let _e6465 = clamp((_e6376 * ((_e6404 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6456, _e6459))), _e6387.xy, _e6387.zw);
                                                            let _e6468 = local_3[_e6452][0u];
                                                            let _e6471 = local_3[_e6447][1u];
                                                            let _e6477 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6465.x, _e6465.y, _e6346.z).xy, _e6346.z);
                                                            phi_23698_ = (_e6450 + ((_e6468 * _e6471) * _e6477));
                                                            phi_23695_ = (_e6452 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8428 = local_64;
                                                    phi_23692_ = _e8428;
                                                    phi_23689_ = (_e6447 + 1i);
                                                }
                                            }
                                            let _e6483 = local_52;
                                            phi_23699_ = (_e6483 * select(0.0069444445f, 0.0625f, _e6407));
                                            break;
                                        }
                                    }
                                    let _e6486 = phi_23699_;
                                    phi_23700_ = _e6486;
                                    break;
                                }
                                let _e6487 = (_e6268 - _e6308);
                                let _e6490 = global.member_21[3u];
                                if (_e6487 >= u32(_e6490)) {
                                    phi_23700_ = 1f;
                                    break;
                                }
                                let _e6495 = global.member_27[_e6487];
                                let _e6498 = global.member_28[_e6487];
                                let _e6500 = _e6495.xyz;
                                let _e6503 = (_e6495.w * length((_e1218 - _e6500)));
                                let _e6506 = global.member_25[0u];
                                let _e6512 = global.member_25[1u];
                                let _e6516 = (((_e1218 + (_e1225 * (_e6503 * _e6506))) + (_e6282 * (_e6503 * _e6512))) - _e6500);
                                let _e6517 = abs(_e6516);
                                let _e6520 = (_e6517.x >= _e6517.y);
                                phi_16986_ = _e6520;
                                if _e6520 {
                                    phi_16986_ = (_e6517.x >= _e6517.z);
                                }
                                let _e6524 = phi_16986_;
                                if _e6524 {
                                    phi_23676_ = select(1i, 0i, (_e6516.x > 0f));
                                    phi_23674_ = _e6517.x;
                                } else {
                                    let _e6529 = (_e6517.y >= _e6517.z);
                                    if _e6529 {
                                        phi_23677_ = select(3i, 2i, (_e6516.y > 0f));
                                    } else {
                                        phi_23677_ = select(5i, 4i, (_e6516.z > 0f));
                                    }
                                    let _e6537 = phi_23677_;
                                    phi_23676_ = _e6537;
                                    phi_23674_ = select(_e6517.z, _e6517.y, _e6529);
                                }
                                let _e6540 = phi_23676_;
                                let _e6542 = phi_23674_;
                                if (_e6542 <= 0f) {
                                    phi_23700_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e6545 = local_5[_e6540];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e6548 = local_6[_e6540];
                                let _e6553 = global.member_24[2u];
                                let _e6556 = (vec2<f32>(dot(_e6516, _e6545), dot(_e6516, _e6548)) / vec2((_e6542 * _e6553)));
                                let _e6560 = (_e6498.z + (_e6498.w / _e6542));
                                if (_e6560 > 1f) {
                                    phi_23700_ = 1f;
                                    break;
                                }
                                let _e6575 = global.member_24;
                                let _e6576 = _e6575.xy;
                                let _e6578 = (_e6498.xy + (vec2<f32>(f32((_e6540 - (i32(floor((f32(_e6540) / f32(3i)))) * 3i))), f32((_e6540 / 3i))) * _e6576));
                                let _e6587 = global.member_22;
                                let _e6588 = _e6587.xy;
                                let _e6589 = (_e6588 * 0.5f);
                                let _e6591 = (_e6578 + (vec2<f32>((0.5f + (0.5f * _e6556.x)), (0.5f - (0.5f * _e6556.y))) * _e6576));
                                let _e6592 = (_e6578 + _e6589);
                                let _e6594 = ((_e6578 + _e6576) - _e6589);
                                let _e6599 = vec4<f32>(_e6592.x, _e6592.y, _e6594.x, _e6594.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e6603 = global.member_22[2u];
                                        let _e6604 = i32(_e6603);
                                        if (_e6604 <= 0i) {
                                            let _e6608 = clamp(_e6591, _e6599.xy, _e6599.zw);
                                            let _e6613 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6608.x, _e6608.y, _e6560).xy, _e6560);
                                            phi_23688_ = _e6613;
                                            break;
                                        }
                                        let _e6615 = ((_e6591 / _e6588) + vec2<f32>(0.5f, 0.5f));
                                        let _e6616 = floor(_e6615);
                                        let _e6617 = (_e6615 - _e6616);
                                        let _e6619 = (_e6604 == 1i);
                                        if _e6619 {
                                            let _e6620 = (_e6617 * 2f);
                                            local_1[0i] = (vec2<f32>(3f, 3f) - _e6620);
                                            local_1[1i] = (vec2<f32>(1f, 1f) + _e6620);
                                            let _e6626 = local_1[0i];
                                            local_2[0i] = (((vec2<f32>(2f, 2f) - _e6617) / _e6626) - vec2<f32>(1f, 1f));
                                            let _e6630 = local_1[1i];
                                            local_2[1i] = ((_e6617 / _e6630) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e6634 = (_e6617 * 3f);
                                            local_1[0i] = (vec2<f32>(4f, 4f) - _e6634);
                                            local_1[1i] = vec2<f32>(7f, 7f);
                                            local_1[2i] = (vec2<f32>(1f, 1f) + _e6634);
                                            let _e6642 = local_1[0i];
                                            local_2[0i] = (((vec2<f32>(3f, 3f) - (_e6617 * 2f)) / _e6642) - vec2<f32>(2f, 2f));
                                            let _e6647 = local_1[1i];
                                            local_2[1i] = ((vec2<f32>(3f, 3f) + _e6617) / _e6647);
                                            let _e6650 = local_1[2i];
                                            local_2[2i] = ((_e6617 / _e6650) + vec2<f32>(2f, 2f));
                                        }
                                        let _e6655 = select(3i, 2i, _e6619);
                                        phi_23681_ = 0f;
                                        phi_23678_ = 0i;
                                        loop {
                                            let _e6657 = phi_23681_;
                                            let _e6659 = phi_23678_;
                                            local_53 = _e6657;
                                            if (_e6659 < _e6655) {
                                                phi_23687_ = _e6657;
                                                phi_23684_ = 0i;
                                                loop {
                                                    let _e6662 = phi_23687_;
                                                    let _e6664 = phi_23684_;
                                                    local_65 = _e6662;
                                                    if (_e6664 < _e6655) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6668 = local_2[_e6664][0u];
                                                        let _e6671 = local_2[_e6659][1u];
                                                        let _e6677 = clamp((_e6588 * ((_e6616 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6668, _e6671))), _e6599.xy, _e6599.zw);
                                                        let _e6680 = local_1[_e6664][0u];
                                                        let _e6683 = local_1[_e6659][1u];
                                                        let _e6689 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6677.x, _e6677.y, _e6560).xy, _e6560);
                                                        phi_23687_ = (_e6662 + ((_e6680 * _e6683) * _e6689));
                                                        phi_23684_ = (_e6664 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8440 = local_65;
                                                phi_23681_ = _e8440;
                                                phi_23678_ = (_e6659 + 1i);
                                            }
                                        }
                                        let _e6695 = local_53;
                                        phi_23688_ = (_e6695 * select(0.0069444445f, 0.0625f, _e6619));
                                        break;
                                    }
                                }
                                let _e6698 = phi_23688_;
                                phi_23700_ = _e6698;
                                break;
                            }
                        }
                        let _e6700 = phi_23700_;
                        phi_23805_ = (_e6303 * _e6700);
                    }
                    let _e6703 = phi_23805_;
                    let _e6705 = normalize((_e6282 + _e1220));
                    let _e6707 = clamp(dot(_e1210, _e6282), 0f, 1f);
                    let _e6709 = clamp(dot(_e1210, _e6705), 0f, 1f);
                    let _e6715 = (_e3745 + (_e3782 * pow((1f - clamp(dot(_e1220, _e6705), 0f, 1f)), 5f)));
                    let _e6718 = (((_e6709 * _e6709) * _e3787) + 1f);
                    local_63 = (_e6250 + (((((vec3<f32>(1f, 1f, 1f) - _e6715) * _e3743) + ((_e6715 * ((_e3785 / ((3.1415927f * _e6718) * _e6718)) * (0.5f / max(((_e6707 * _e3797) + (_e3777 * sqrt((((_e6707 * _e6707) * _e3794) + _e3785)))), 0.00001f)))) * 3.1415927f)) * _e6707) * _e6703));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8420 = local_63;
                    phi_23807_ = _e8420;
                    phi_23673_ = (_e6252 + bitcast<u32>(1i));
                }
            }
            let _e8450 = local_66;
            phi_23878_ = _e8450;
        }
        let _e6743 = phi_23878_;
        phi_23874_ = _e6743;
    }
    let _e6745 = phi_23874_;
    let _e6748 = global_8.member_1[1u];
    let _e6752 = global_8.member_5;
    let _e6754 = textureSample(global_30, global_5, _e289);
    let _e6757 = global_28;
    let _e6763 = -(length(_e1219));
    let _e6766 = global.member_7[3u];
    let _e6772 = global.member_9[3u];
    phi_23960_ = (1f - exp((_e6763 * _e6766)));
    if (_e6772 != 0f) {
        let _e6776 = (_e6772 * (_e1218 - _e1217).y);
        if (abs(_e6776) < 0.0001f) {
            phi_23957_ = (1f - (0.5f * _e6776));
        } else {
            phi_23957_ = ((1f - exp(min(-(_e6776), 60f))) / _e6776);
        }
        let _e6787 = phi_23957_;
        let _e6791 = global.member_6[1u];
        let _e6794 = global.member_6[3u];
        phi_23960_ = (1f - exp(((_e6763 * (_e6766 * exp(min((-(_e6772) * (_e6791 - _e6794)), 30f)))) * _e6787)));
    }
    let _e6805 = phi_23960_;
    let _e6807 = global.member_7;
    let _e6813 = global.member_34[2u];
    phi_24007_ = mix((mix(_e6745, _e1643, vec3(_e6748)) + ((_e6752.xyz * _e6754.xyz) * (vec3<f32>(1f, 1f, 1f) + _e6757.yzw))), _e6807.xyz, vec3(_e6805));
    if (_e6813 > 0.5f) {
        let _e6817 = global.member_29[0u];
        if (_e6817 > 0.5f) {
            let _e6820 = global.member_29;
            let _e6827 = ((_e6820.z * _e1210.x) - (_e6820.w * _e1210.z));
            let _e6831 = ((_e6820.w * _e1210.x) + (_e6820.z * _e1210.z));
            let _e6835 = (1.092548f * _e6827);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1210.y), (0.488603f * _e6831), (0.488603f * _e6827), (_e6835 * _e1210.y), ((1.092548f * _e1210.y) * _e6831), (0.315392f * (((3f * _e6831) * _e6831) - 1f)), (_e6835 * _e6831), (0.546274f * ((_e6827 * _e6827) - (_e1210.y * _e1210.y))));
            phi_23970_ = vec3<f32>(0f, 0f, 0f);
            phi_23969_ = 0i;
            loop {
                let _e6850 = phi_23970_;
                let _e6852 = phi_23969_;
                local_54 = _e6850;
                if (_e6852 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e6856 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e6852, 0i)), 0i);
                    let _e6859 = local[_e6852];
                    phi_23970_ = (_e6850 + (_e6856.xyz * _e6859));
                    phi_23969_ = (_e6852 + 1i);
                }
            }
            let _e6864 = local_54;
            let _e6868 = global.member_29[1u];
            phi_23971_ = (max(_e6864, vec3<f32>(0f, 0f, 0f)) * _e6868);
        } else {
            let _e6871 = global.member_9;
            let _e6874 = global.member_8;
            let _e6883 = global.member_8[3u];
            phi_23971_ = (mix(_e6871.xyz, _e6874.xyz, vec3(((_e1210.y * 0.5f) + 0.5f))) * _e6883);
        }
        let _e6886 = phi_23971_;
        let _e6889 = global.member_34[1u];
        phi_23976_ = _e6886;
        if (_e6889 > 0.5f) {
            let _e6894 = global.member_34[0u];
            phi_23975_ = _e6886;
            phi_23974_ = 0i;
            loop {
                let _e6897 = phi_23975_;
                let _e6899 = phi_23974_;
                local_67 = _e6897;
                if (_e6899 < i32(_e6889)) {
                    let _e6902 = (8i * (i32(_e6894) + _e6899));
                    let _e6906 = global_3.member[(_e6902 + 3i)];
                    let _e6907 = bitcast<vec4<f32>>(_e6906);
                    let _e6910 = global_3.member[_e6902];
                    let _e6911 = bitcast<vec4<f32>>(_e6910);
                    let _e6915 = global_3.member[(_e6902 + 1i)];
                    let _e6916 = bitcast<vec4<f32>>(_e6915);
                    let _e6920 = global_3.member[(_e6902 + 2i)];
                    let _e6921 = bitcast<vec4<f32>>(_e6920);
                    let _e6922 = _e6911.xyz;
                    let _e6926 = _e6916.xyz;
                    let _e6930 = _e6921.xyz;
                    let _e6934 = vec3<f32>((dot(_e6922, _e1218) + _e6911.w), (dot(_e6926, _e1218) + _e6916.w), (dot(_e6930, _e1218) + _e6921.w));
                    let _e6935 = _e6907.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6939 = (_e6935 - abs(_e6934));
                            let _e6944 = min(_e6939.x, min(_e6939.y, _e6939.z));
                            if (_e6944 <= 0f) {
                                phi_24154_ = 0f;
                                break;
                            }
                            if (_e6907.w <= 0f) {
                                phi_24154_ = 1f;
                                break;
                            }
                            let _e6948 = min((_e6944 / _e6907.w), 1f);
                            phi_24154_ = ((_e6948 * _e6948) * (3f - (2f * _e6948)));
                            break;
                        }
                    }
                    let _e6954 = phi_24154_;
                    if (_e6954 <= 0f) {
                        phi_24322_ = _e6897;
                        continue;
                    }
                    let _e6959 = global_3.member[(_e6902 + 4i)];
                    let _e6961 = bitcast<vec4<f32>>(_e6959).xyz;
                    let _e6965 = global_3.member[(_e6902 + 5i)];
                    let _e6966 = bitcast<vec4<f32>>(_e6965);
                    let _e6971 = global_3.member[(_e6902 + 6i)][0u];
                    let _e6972 = bitcast<i32>(_e6971);
                    let _e6973 = dot(_e6922, _e1210);
                    let _e6974 = dot(_e6926, _e1210);
                    let _e6975 = dot(_e6930, _e1210);
                    let _e6976 = vec3<f32>(_e6973, _e6974, _e6975);
                    let _e6982 = ((_e1218 + (_e1210 * _e6966.x)) + (_e1220 * _e6966.y));
                    let _e6997 = clamp(((((vec3<f32>((dot(_e6922, _e6982) + _e6911.w), (dot(_e6926, _e6982) + _e6916.w), (dot(_e6930, _e6982) + _e6921.w)) + _e6935) / max((_e6935 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e6961) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e6961 - vec3<f32>(1f, 1f, 1f)));
                    let _e6998 = vec3<i32>(_e6961);
                    let _e7002 = min(vec3<i32>(_e6997), max((_e6998 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7004 = (_e6997 - vec3<f32>(_e7002));
                    let _e7005 = (0.488603f * _e6974);
                    let _e7006 = (0.488603f * _e6975);
                    let _e7007 = (0.488603f * _e6973);
                    let _e7008 = (1.092548f * _e6973);
                    let _e7009 = (_e7008 * _e6974);
                    let _e7011 = ((1.092548f * _e6974) * _e6975);
                    let _e7015 = (0.315392f * (((3f * _e6975) * _e6975) - 1f));
                    let _e7016 = (_e7008 * _e6975);
                    let _e7020 = (0.546274f * ((_e6973 * _e6973) - (_e6974 * _e6974)));
                    let _e7021 = (_e6998 - vec3<i32>(1i, 1i, 1i));
                    let _e7022 = min(_e7002, _e7021);
                    let _e7033 = (_e6972 + ((_e7022.x + (_e6998.x * (_e7022.y + (_e6998.y * _e7022.z)))) * 4i));
                    let _e7034 = (vec3<f32>(1f, 1f, 1f) - _e7004);
                    let _e7041 = ((((((vec3<f32>(_e7022) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6961) * _e6935) * 2f) - _e6935) - _e6934);
                    let _e7047 = (dot((_e7041 * inverseSqrt(max(dot(_e7041, _e7041), 0.0000000001f))), _e6976) + 1f);
                    let _e7050 = (_e7034.x * _e7034.y);
                    let _e7057 = (_e7033 + 3i);
                    let _e7061 = global_3.member[_e7057][1u];
                    let _e7066 = (((_e7050 * _e7034.z) * ((0.25f * (_e7047 * _e7047)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7061).y > 0.5f)));
                    let _e7069 = global_3.member[_e7033];
                    let _e7073 = global_3.member[(_e7033 + 1i)];
                    let _e7077 = global_3.member[(_e7033 + 2i)];
                    let _e7080 = global_3.member[_e7057];
                    let _e7082 = unpack2x16float(_e7069.x);
                    let _e7084 = unpack2x16float(_e7069.y);
                    let _e7086 = unpack2x16float(_e7069.z);
                    let _e7088 = unpack2x16float(_e7069.w);
                    let _e7090 = unpack2x16float(_e7073.x);
                    let _e7092 = unpack2x16float(_e7073.y);
                    let _e7094 = unpack2x16float(_e7073.z);
                    let _e7096 = unpack2x16float(_e7073.w);
                    let _e7098 = unpack2x16float(_e7077.x);
                    let _e7100 = unpack2x16float(_e7077.y);
                    let _e7102 = unpack2x16float(_e7077.z);
                    let _e7104 = unpack2x16float(_e7077.w);
                    let _e7106 = unpack2x16float(_e7080.x);
                    let _e7162 = ((((((((((vec3<f32>(_e7082.x, _e7082.y, _e7084.x) * 0.282095f) + (vec3<f32>(_e7084.y, _e7086.x, _e7086.y) * _e7005)) + (vec3<f32>(_e7088.x, _e7088.y, _e7090.x) * _e7006)) + (vec3<f32>(_e7090.y, _e7092.x, _e7092.y) * _e7007)) + (vec3<f32>(_e7094.x, _e7094.y, _e7096.x) * _e7009)) + (vec3<f32>(_e7096.y, _e7098.x, _e7098.y) * _e7011)) + (vec3<f32>(_e7100.x, _e7100.y, _e7102.x) * _e7015)) + (vec3<f32>(_e7102.y, _e7104.x, _e7104.y) * _e7016)) + (vec3<f32>(_e7106.x, _e7106.y, unpack2x16float(_e7080.y).x) * _e7020)) * _e7066);
                    let _e7168 = min((_e7002 + vec3<i32>(1i, 0i, 0i)), _e7021);
                    let _e7177 = (_e6972 + ((_e7168.x + (_e6998.x * (_e7168.y + (_e6998.y * _e7168.z)))) * 4i));
                    let _e7184 = ((((((vec3<f32>(_e7168) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6961) * _e6935) * 2f) - _e6935) - _e6934);
                    let _e7190 = (dot((_e7184 * inverseSqrt(max(dot(_e7184, _e7184), 0.0000000001f))), _e6976) + 1f);
                    let _e7192 = (_e7004.x * _e7034.y);
                    let _e7198 = (_e7177 + 3i);
                    let _e7202 = global_3.member[_e7198][1u];
                    let _e7207 = (((_e7192 * _e7034.z) * ((0.25f * (_e7190 * _e7190)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7202).y > 0.5f)));
                    let _e7210 = global_3.member[_e7177];
                    let _e7214 = global_3.member[(_e7177 + 1i)];
                    let _e7218 = global_3.member[(_e7177 + 2i)];
                    let _e7221 = global_3.member[_e7198];
                    let _e7223 = unpack2x16float(_e7210.x);
                    let _e7225 = unpack2x16float(_e7210.y);
                    let _e7227 = unpack2x16float(_e7210.z);
                    let _e7229 = unpack2x16float(_e7210.w);
                    let _e7231 = unpack2x16float(_e7214.x);
                    let _e7233 = unpack2x16float(_e7214.y);
                    let _e7235 = unpack2x16float(_e7214.z);
                    let _e7237 = unpack2x16float(_e7214.w);
                    let _e7239 = unpack2x16float(_e7218.x);
                    let _e7241 = unpack2x16float(_e7218.y);
                    let _e7243 = unpack2x16float(_e7218.z);
                    let _e7245 = unpack2x16float(_e7218.w);
                    let _e7247 = unpack2x16float(_e7221.x);
                    let _e7303 = ((((((((((vec3<f32>(_e7223.x, _e7223.y, _e7225.x) * 0.282095f) + (vec3<f32>(_e7225.y, _e7227.x, _e7227.y) * _e7005)) + (vec3<f32>(_e7229.x, _e7229.y, _e7231.x) * _e7006)) + (vec3<f32>(_e7231.y, _e7233.x, _e7233.y) * _e7007)) + (vec3<f32>(_e7235.x, _e7235.y, _e7237.x) * _e7009)) + (vec3<f32>(_e7237.y, _e7239.x, _e7239.y) * _e7011)) + (vec3<f32>(_e7241.x, _e7241.y, _e7243.x) * _e7015)) + (vec3<f32>(_e7243.y, _e7245.x, _e7245.y) * _e7016)) + (vec3<f32>(_e7247.x, _e7247.y, unpack2x16float(_e7221.y).x) * _e7020)) * _e7207);
                    let _e7310 = min((_e7002 + vec3<i32>(0i, 1i, 0i)), _e7021);
                    let _e7319 = (_e6972 + ((_e7310.x + (_e6998.x * (_e7310.y + (_e6998.y * _e7310.z)))) * 4i));
                    let _e7326 = ((((((vec3<f32>(_e7310) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6961) * _e6935) * 2f) - _e6935) - _e6934);
                    let _e7332 = (dot((_e7326 * inverseSqrt(max(dot(_e7326, _e7326), 0.0000000001f))), _e6976) + 1f);
                    let _e7334 = (_e7034.x * _e7004.y);
                    let _e7340 = (_e7319 + 3i);
                    let _e7344 = global_3.member[_e7340][1u];
                    let _e7349 = (((_e7334 * _e7034.z) * ((0.25f * (_e7332 * _e7332)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7344).y > 0.5f)));
                    let _e7352 = global_3.member[_e7319];
                    let _e7356 = global_3.member[(_e7319 + 1i)];
                    let _e7360 = global_3.member[(_e7319 + 2i)];
                    let _e7363 = global_3.member[_e7340];
                    let _e7365 = unpack2x16float(_e7352.x);
                    let _e7367 = unpack2x16float(_e7352.y);
                    let _e7369 = unpack2x16float(_e7352.z);
                    let _e7371 = unpack2x16float(_e7352.w);
                    let _e7373 = unpack2x16float(_e7356.x);
                    let _e7375 = unpack2x16float(_e7356.y);
                    let _e7377 = unpack2x16float(_e7356.z);
                    let _e7379 = unpack2x16float(_e7356.w);
                    let _e7381 = unpack2x16float(_e7360.x);
                    let _e7383 = unpack2x16float(_e7360.y);
                    let _e7385 = unpack2x16float(_e7360.z);
                    let _e7387 = unpack2x16float(_e7360.w);
                    let _e7389 = unpack2x16float(_e7363.x);
                    let _e7445 = ((((((((((vec3<f32>(_e7365.x, _e7365.y, _e7367.x) * 0.282095f) + (vec3<f32>(_e7367.y, _e7369.x, _e7369.y) * _e7005)) + (vec3<f32>(_e7371.x, _e7371.y, _e7373.x) * _e7006)) + (vec3<f32>(_e7373.y, _e7375.x, _e7375.y) * _e7007)) + (vec3<f32>(_e7377.x, _e7377.y, _e7379.x) * _e7009)) + (vec3<f32>(_e7379.y, _e7381.x, _e7381.y) * _e7011)) + (vec3<f32>(_e7383.x, _e7383.y, _e7385.x) * _e7015)) + (vec3<f32>(_e7385.y, _e7387.x, _e7387.y) * _e7016)) + (vec3<f32>(_e7389.x, _e7389.y, unpack2x16float(_e7363.y).x) * _e7020)) * _e7349);
                    let _e7452 = min((_e7002 + vec3<i32>(1i, 1i, 0i)), _e7021);
                    let _e7461 = (_e6972 + ((_e7452.x + (_e6998.x * (_e7452.y + (_e6998.y * _e7452.z)))) * 4i));
                    let _e7468 = ((((((vec3<f32>(_e7452) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6961) * _e6935) * 2f) - _e6935) - _e6934);
                    let _e7474 = (dot((_e7468 * inverseSqrt(max(dot(_e7468, _e7468), 0.0000000001f))), _e6976) + 1f);
                    let _e7475 = (_e7004.x * _e7004.y);
                    let _e7481 = (_e7461 + 3i);
                    let _e7485 = global_3.member[_e7481][1u];
                    let _e7490 = (((_e7475 * _e7034.z) * ((0.25f * (_e7474 * _e7474)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7485).y > 0.5f)));
                    let _e7493 = global_3.member[_e7461];
                    let _e7497 = global_3.member[(_e7461 + 1i)];
                    let _e7501 = global_3.member[(_e7461 + 2i)];
                    let _e7504 = global_3.member[_e7481];
                    let _e7506 = unpack2x16float(_e7493.x);
                    let _e7508 = unpack2x16float(_e7493.y);
                    let _e7510 = unpack2x16float(_e7493.z);
                    let _e7512 = unpack2x16float(_e7493.w);
                    let _e7514 = unpack2x16float(_e7497.x);
                    let _e7516 = unpack2x16float(_e7497.y);
                    let _e7518 = unpack2x16float(_e7497.z);
                    let _e7520 = unpack2x16float(_e7497.w);
                    let _e7522 = unpack2x16float(_e7501.x);
                    let _e7524 = unpack2x16float(_e7501.y);
                    let _e7526 = unpack2x16float(_e7501.z);
                    let _e7528 = unpack2x16float(_e7501.w);
                    let _e7530 = unpack2x16float(_e7504.x);
                    let _e7586 = ((((((((((vec3<f32>(_e7506.x, _e7506.y, _e7508.x) * 0.282095f) + (vec3<f32>(_e7508.y, _e7510.x, _e7510.y) * _e7005)) + (vec3<f32>(_e7512.x, _e7512.y, _e7514.x) * _e7006)) + (vec3<f32>(_e7514.y, _e7516.x, _e7516.y) * _e7007)) + (vec3<f32>(_e7518.x, _e7518.y, _e7520.x) * _e7009)) + (vec3<f32>(_e7520.y, _e7522.x, _e7522.y) * _e7011)) + (vec3<f32>(_e7524.x, _e7524.y, _e7526.x) * _e7015)) + (vec3<f32>(_e7526.y, _e7528.x, _e7528.y) * _e7016)) + (vec3<f32>(_e7530.x, _e7530.y, unpack2x16float(_e7504.y).x) * _e7020)) * _e7490);
                    let _e7593 = min((_e7002 + vec3<i32>(0i, 0i, 1i)), _e7021);
                    let _e7602 = (_e6972 + ((_e7593.x + (_e6998.x * (_e7593.y + (_e6998.y * _e7593.z)))) * 4i));
                    let _e7609 = ((((((vec3<f32>(_e7593) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6961) * _e6935) * 2f) - _e6935) - _e6934);
                    let _e7615 = (dot((_e7609 * inverseSqrt(max(dot(_e7609, _e7609), 0.0000000001f))), _e6976) + 1f);
                    let _e7622 = (_e7602 + 3i);
                    let _e7626 = global_3.member[_e7622][1u];
                    let _e7631 = (((_e7050 * _e7004.z) * ((0.25f * (_e7615 * _e7615)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7626).y > 0.5f)));
                    let _e7634 = global_3.member[_e7602];
                    let _e7638 = global_3.member[(_e7602 + 1i)];
                    let _e7642 = global_3.member[(_e7602 + 2i)];
                    let _e7645 = global_3.member[_e7622];
                    let _e7647 = unpack2x16float(_e7634.x);
                    let _e7649 = unpack2x16float(_e7634.y);
                    let _e7651 = unpack2x16float(_e7634.z);
                    let _e7653 = unpack2x16float(_e7634.w);
                    let _e7655 = unpack2x16float(_e7638.x);
                    let _e7657 = unpack2x16float(_e7638.y);
                    let _e7659 = unpack2x16float(_e7638.z);
                    let _e7661 = unpack2x16float(_e7638.w);
                    let _e7663 = unpack2x16float(_e7642.x);
                    let _e7665 = unpack2x16float(_e7642.y);
                    let _e7667 = unpack2x16float(_e7642.z);
                    let _e7669 = unpack2x16float(_e7642.w);
                    let _e7671 = unpack2x16float(_e7645.x);
                    let _e7727 = ((((((((((vec3<f32>(_e7647.x, _e7647.y, _e7649.x) * 0.282095f) + (vec3<f32>(_e7649.y, _e7651.x, _e7651.y) * _e7005)) + (vec3<f32>(_e7653.x, _e7653.y, _e7655.x) * _e7006)) + (vec3<f32>(_e7655.y, _e7657.x, _e7657.y) * _e7007)) + (vec3<f32>(_e7659.x, _e7659.y, _e7661.x) * _e7009)) + (vec3<f32>(_e7661.y, _e7663.x, _e7663.y) * _e7011)) + (vec3<f32>(_e7665.x, _e7665.y, _e7667.x) * _e7015)) + (vec3<f32>(_e7667.y, _e7669.x, _e7669.y) * _e7016)) + (vec3<f32>(_e7671.x, _e7671.y, unpack2x16float(_e7645.y).x) * _e7020)) * _e7631);
                    let _e7734 = min((_e7002 + vec3<i32>(1i, 0i, 1i)), _e7021);
                    let _e7743 = (_e6972 + ((_e7734.x + (_e6998.x * (_e7734.y + (_e6998.y * _e7734.z)))) * 4i));
                    let _e7750 = ((((((vec3<f32>(_e7734) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6961) * _e6935) * 2f) - _e6935) - _e6934);
                    let _e7756 = (dot((_e7750 * inverseSqrt(max(dot(_e7750, _e7750), 0.0000000001f))), _e6976) + 1f);
                    let _e7762 = (_e7743 + 3i);
                    let _e7766 = global_3.member[_e7762][1u];
                    let _e7771 = (((_e7192 * _e7004.z) * ((0.25f * (_e7756 * _e7756)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7766).y > 0.5f)));
                    let _e7774 = global_3.member[_e7743];
                    let _e7778 = global_3.member[(_e7743 + 1i)];
                    let _e7782 = global_3.member[(_e7743 + 2i)];
                    let _e7785 = global_3.member[_e7762];
                    let _e7787 = unpack2x16float(_e7774.x);
                    let _e7789 = unpack2x16float(_e7774.y);
                    let _e7791 = unpack2x16float(_e7774.z);
                    let _e7793 = unpack2x16float(_e7774.w);
                    let _e7795 = unpack2x16float(_e7778.x);
                    let _e7797 = unpack2x16float(_e7778.y);
                    let _e7799 = unpack2x16float(_e7778.z);
                    let _e7801 = unpack2x16float(_e7778.w);
                    let _e7803 = unpack2x16float(_e7782.x);
                    let _e7805 = unpack2x16float(_e7782.y);
                    let _e7807 = unpack2x16float(_e7782.z);
                    let _e7809 = unpack2x16float(_e7782.w);
                    let _e7811 = unpack2x16float(_e7785.x);
                    let _e7867 = ((((((((((vec3<f32>(_e7787.x, _e7787.y, _e7789.x) * 0.282095f) + (vec3<f32>(_e7789.y, _e7791.x, _e7791.y) * _e7005)) + (vec3<f32>(_e7793.x, _e7793.y, _e7795.x) * _e7006)) + (vec3<f32>(_e7795.y, _e7797.x, _e7797.y) * _e7007)) + (vec3<f32>(_e7799.x, _e7799.y, _e7801.x) * _e7009)) + (vec3<f32>(_e7801.y, _e7803.x, _e7803.y) * _e7011)) + (vec3<f32>(_e7805.x, _e7805.y, _e7807.x) * _e7015)) + (vec3<f32>(_e7807.y, _e7809.x, _e7809.y) * _e7016)) + (vec3<f32>(_e7811.x, _e7811.y, unpack2x16float(_e7785.y).x) * _e7020)) * _e7771);
                    let _e7874 = min((_e7002 + vec3<i32>(0i, 1i, 1i)), _e7021);
                    let _e7883 = (_e6972 + ((_e7874.x + (_e6998.x * (_e7874.y + (_e6998.y * _e7874.z)))) * 4i));
                    let _e7890 = ((((((vec3<f32>(_e7874) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6961) * _e6935) * 2f) - _e6935) - _e6934);
                    let _e7896 = (dot((_e7890 * inverseSqrt(max(dot(_e7890, _e7890), 0.0000000001f))), _e6976) + 1f);
                    let _e7902 = (_e7883 + 3i);
                    let _e7906 = global_3.member[_e7902][1u];
                    let _e7911 = (((_e7334 * _e7004.z) * ((0.25f * (_e7896 * _e7896)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7906).y > 0.5f)));
                    let _e7914 = global_3.member[_e7883];
                    let _e7918 = global_3.member[(_e7883 + 1i)];
                    let _e7922 = global_3.member[(_e7883 + 2i)];
                    let _e7925 = global_3.member[_e7902];
                    let _e7927 = unpack2x16float(_e7914.x);
                    let _e7929 = unpack2x16float(_e7914.y);
                    let _e7931 = unpack2x16float(_e7914.z);
                    let _e7933 = unpack2x16float(_e7914.w);
                    let _e7935 = unpack2x16float(_e7918.x);
                    let _e7937 = unpack2x16float(_e7918.y);
                    let _e7939 = unpack2x16float(_e7918.z);
                    let _e7941 = unpack2x16float(_e7918.w);
                    let _e7943 = unpack2x16float(_e7922.x);
                    let _e7945 = unpack2x16float(_e7922.y);
                    let _e7947 = unpack2x16float(_e7922.z);
                    let _e7949 = unpack2x16float(_e7922.w);
                    let _e7951 = unpack2x16float(_e7925.x);
                    let _e8007 = ((((((((((vec3<f32>(_e7927.x, _e7927.y, _e7929.x) * 0.282095f) + (vec3<f32>(_e7929.y, _e7931.x, _e7931.y) * _e7005)) + (vec3<f32>(_e7933.x, _e7933.y, _e7935.x) * _e7006)) + (vec3<f32>(_e7935.y, _e7937.x, _e7937.y) * _e7007)) + (vec3<f32>(_e7939.x, _e7939.y, _e7941.x) * _e7009)) + (vec3<f32>(_e7941.y, _e7943.x, _e7943.y) * _e7011)) + (vec3<f32>(_e7945.x, _e7945.y, _e7947.x) * _e7015)) + (vec3<f32>(_e7947.y, _e7949.x, _e7949.y) * _e7016)) + (vec3<f32>(_e7951.x, _e7951.y, unpack2x16float(_e7925.y).x) * _e7020)) * _e7911);
                    let _e8014 = min((_e7002 + vec3<i32>(1i, 1i, 1i)), _e7021);
                    let _e8023 = (_e6972 + ((_e8014.x + (_e6998.x * (_e8014.y + (_e6998.y * _e8014.z)))) * 4i));
                    let _e8030 = ((((((vec3<f32>(_e8014) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6961) * _e6935) * 2f) - _e6935) - _e6934);
                    let _e8036 = (dot((_e8030 * inverseSqrt(max(dot(_e8030, _e8030), 0.0000000001f))), _e6976) + 1f);
                    let _e8042 = (_e8023 + 3i);
                    let _e8046 = global_3.member[_e8042][1u];
                    let _e8051 = (((_e7475 * _e7004.z) * ((0.25f * (_e8036 * _e8036)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8046).y > 0.5f)));
                    let _e8054 = global_3.member[_e8023];
                    let _e8058 = global_3.member[(_e8023 + 1i)];
                    let _e8062 = global_3.member[(_e8023 + 2i)];
                    let _e8065 = global_3.member[_e8042];
                    let _e8067 = unpack2x16float(_e8054.x);
                    let _e8069 = unpack2x16float(_e8054.y);
                    let _e8071 = unpack2x16float(_e8054.z);
                    let _e8073 = unpack2x16float(_e8054.w);
                    let _e8075 = unpack2x16float(_e8058.x);
                    let _e8077 = unpack2x16float(_e8058.y);
                    let _e8079 = unpack2x16float(_e8058.z);
                    let _e8081 = unpack2x16float(_e8058.w);
                    let _e8083 = unpack2x16float(_e8062.x);
                    let _e8085 = unpack2x16float(_e8062.y);
                    let _e8087 = unpack2x16float(_e8062.z);
                    let _e8089 = unpack2x16float(_e8062.w);
                    let _e8091 = unpack2x16float(_e8065.x);
                    let _e8147 = ((((((((((vec3<f32>(_e8067.x, _e8067.y, _e8069.x) * 0.282095f) + (vec3<f32>(_e8069.y, _e8071.x, _e8071.y) * _e7005)) + (vec3<f32>(_e8073.x, _e8073.y, _e8075.x) * _e7006)) + (vec3<f32>(_e8075.y, _e8077.x, _e8077.y) * _e7007)) + (vec3<f32>(_e8079.x, _e8079.y, _e8081.x) * _e7009)) + (vec3<f32>(_e8081.y, _e8083.x, _e8083.y) * _e7011)) + (vec3<f32>(_e8085.x, _e8085.y, _e8087.x) * _e7015)) + (vec3<f32>(_e8087.y, _e8089.x, _e8089.y) * _e7016)) + (vec3<f32>(_e8091.x, _e8091.y, unpack2x16float(_e8065.y).x) * _e7020)) * _e8051);
                    let _e8152 = (((((((vec4<f32>(_e7162.x, _e7162.y, _e7162.z, _e7066) + vec4<f32>(_e7303.x, _e7303.y, _e7303.z, _e7207)) + vec4<f32>(_e7445.x, _e7445.y, _e7445.z, _e7349)) + vec4<f32>(_e7586.x, _e7586.y, _e7586.z, _e7490)) + vec4<f32>(_e7727.x, _e7727.y, _e7727.z, _e7631)) + vec4<f32>(_e7867.x, _e7867.y, _e7867.z, _e7771)) + vec4<f32>(_e8007.x, _e8007.y, _e8007.z, _e7911)) + vec4<f32>(_e8147.x, _e8147.y, _e8147.z, _e8051));
                    phi_24323_ = _e6897;
                    if (_e8152.w > 0.00001f) {
                        phi_24323_ = mix(_e6897, ((max(_e8152.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8152.w)) * _e6966.z), vec3(_e6954));
                    }
                    let _e8164 = phi_24323_;
                    phi_24322_ = _e8164;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8166 = phi_24322_;
                    phi_23975_ = _e8166;
                    phi_23974_ = (_e6899 + 1i);
                }
            }
            let _e8465 = local_67;
            phi_23976_ = _e8465;
        }
        let _e8169 = phi_23976_;
        phi_24007_ = (_e8169 * _e1700);
    }
    let _e8172 = phi_24007_;
    let _e8175 = global.member_33[3u];
    phi_24008_ = _e8172;
    if (_e8175 > 0.5f) {
        phi_24008_ = (_e8172 / (vec3<f32>(1f, 1f, 1f) + _e8172));
    }
    let _e8180 = phi_24008_;
    global_31 = vec4<f32>(_e8180.x, _e8180.y, _e8180.z, _e466);
    let _e8185 = global_33;
    let _e8186 = global_34;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8186.w <= 0f) {
                phi_24153_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_24153_ = (((_e8186.xy / vec2(_e8186.w)) - (_e8185.xy / vec2(_e8185.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8200 = phi_24153_;
    global_32 = _e8200;
    return;
}

@fragment 
fn main(@location(1) param: vec3<f32>, @location(8) param_1: vec4<f32>, @location(4) param_2: vec3<f32>, @location(11) param_3: vec3<f32>, @location(12) param_4: vec3<f32>, @location(13) param_5: vec3<f32>, @location(0) param_6: vec3<f32>, @builtin(position) param_7: vec4<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @builtin(front_facing) param_10: bool, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
    global_9 = param;
    global_10 = param_1;
    global_11 = param_2;
    global_12 = param_3;
    global_13 = param_4;
    global_14 = param_5;
    global_17 = param_6;
    global_20 = param_7;
    global_24 = param_8;
    global_26 = param_9;
    global_27 = param_10;
    global_28 = param_11;
    global_33 = param_12;
    global_34 = param_13;
    function_();
    let _e30 = global_31;
    let _e31 = global_32;
    return FragmentOutput(_e30, _e31);
}

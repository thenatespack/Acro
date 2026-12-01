// Generated from mesh_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: a6d15a9ab9984b30
// glsl-fnv1a64: dc6b24bfa5314702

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
    var phi_22429_: vec2<f32>;
    var phi_22430_: vec2<f32>;
    var phi_22431_: vec2<f32>;
    var phi_22432_: vec2<f32>;
    var phi_22433_: vec2<f32>;
    var phi_22434_: vec2<f32>;
    var phi_22435_: vec2<f32>;
    var phi_22436_: vec2<f32>;
    var phi_22437_: vec2<f32>;
    var phi_22438_: vec4<f32>;
    var phi_22439_: vec4<f32>;
    var phi_22440_: vec4<f32>;
    var phi_22586_: vec4<f32>;
    var phi_22567_: vec2<f32>;
    var phi_22543_: vec4<f32>;
    var phi_22526_: vec2<f32>;
    var phi_22504_: vec4<f32>;
    var phi_22488_: vec2<f32>;
    var phi_22472_: vec3<f32>;
    var phi_22455_: vec3<f32>;
    var phi_22441_: vec4<f32>;
    var phi_22444_: vec3<f32>;
    var phi_22442_: f32;
    var local_28: vec3<f32>;
    var phi_23108_: vec2<f32>;
    var phi_23057_: f32;
    var phi_22698_: vec3<f32>;
    var phi_22514_: vec2<f32>;
    var phi_22515_: vec3<f32>;
    var phi_22559_: vec3<f32>;
    var phi_22552_: vec2<f32>;
    var phi_22553_: vec3<f32>;
    var phi_22602_: vec3<f32>;
    var phi_22595_: vec2<f32>;
    var phi_22596_: vec3<f32>;
    var phi_22603_: vec3<f32>;
    var phi_22447_: vec2<f32>;
    var phi_22448_: vec3<f32>;
    var phi_22609_: vec3<f32>;
    var phi_22608_: vec3<f32>;
    var phi_22607_: vec3<f32>;
    var phi_22604_: f32;
    var phi_4205_: bool;
    var phi_23167_: vec3<f32>;
    var phi_22610_: i32;
    var phi_6818_: bool;
    var local_29: i32;
    var local_30: i32;
    var local_31: i32;
    var phi_6931_: bool;
    var phi_6938_: bool;
    var phi_6945_: bool;
    var local_32: i32;
    var local_33: i32;
    var local_34: i32;
    var phi_22615_: f32;
    var phi_22612_: i32;
    var phi_22621_: f32;
    var phi_22618_: i32;
    var local_35: f32;
    var phi_22622_: f32;
    var phi_22623_: f32;
    var local_36: i32;
    var local_37: i32;
    var local_38: i32;
    var phi_7218_: bool;
    var phi_7225_: bool;
    var phi_7232_: bool;
    var phi_22635_: f32;
    var phi_22632_: i32;
    var phi_22641_: f32;
    var phi_22638_: i32;
    var local_39: f32;
    var phi_22642_: f32;
    var phi_22643_: f32;
    var phi_22664_: f32;
    var phi_22661_: vec3<f32>;
    var phi_22663_: f32;
    var phi_22660_: vec3<f32>;
    var phi_22666_: vec3<f32>;
    var phi_22665_: f32;
    var phi_23209_: f32;
    var phi_23153_: vec3<f32>;
    var phi_22919_: vec4<f32>;
    var phi_22993_: vec4<f32>;
    var phi_22994_: vec4<f32>;
    var phi_22995_: vec4<f32>;
    var phi_22996_: f32;
    var phi_23307_: f32;
    var phi_23834_: vec3<f32>;
    var phi_23833_: i32;
    var local_40: vec3<f32>;
    var phi_23835_: vec3<f32>;
    var phi_23845_: vec3<f32>;
    var phi_23844_: i32;
    var local_41: vec3<f32>;
    var phi_23846_: vec3<f32>;
    var phi_23852_: vec3<f32>;
    var phi_23851_: i32;
    var phi_24113_: f32;
    var phi_24151_: vec3<f32>;
    var phi_24150_: vec3<f32>;
    var local_42: vec3<f32>;
    var phi_23862_: vec3<f32>;
    var phi_23863_: vec3<f32>;
    var phi_23859_: u32;
    var phi_10844_: bool;
    var phi_10851_: bool;
    var phi_10858_: bool;
    var phi_10865_: bool;
    var phi_24019_: f32;
    var phi_24016_: i32;
    var phi_24025_: f32;
    var phi_24022_: i32;
    var local_43: f32;
    var phi_24026_: f32;
    var phi_10935_: bool;
    var phi_24004_: i32;
    var phi_24003_: i32;
    var phi_24001_: f32;
    var phi_24008_: f32;
    var phi_24005_: i32;
    var phi_24014_: f32;
    var phi_24011_: i32;
    var local_44: f32;
    var phi_24015_: f32;
    var phi_24027_: f32;
    var phi_24078_: vec3<f32>;
    var phi_23861_: vec3<f32>;
    var phi_23026_: vec4<f32>;
    var phi_23040_: vec4<f32>;
    var phi_23041_: vec4<f32>;
    var phi_23042_: vec4<f32>;
    var phi_23158_: f32;
    var phi_23145_: f32;
    var phi_23195_: vec3<f32>;
    var phi_23194_: vec3<f32>;
    var phi_23199_: f32;
    var phi_23198_: f32;
    var phi_23321_: vec3<f32>;
    var phi_23225_: vec3<f32>;
    var phi_23224_: i32;
    var local_45: vec3<f32>;
    var phi_23228_: i32;
    var phi_23229_: i32;
    var phi_23235_: i32;
    var phi_23236_: i32;
    var phi_23279_: vec3<f32>;
    var phi_23267_: vec2<f32>;
    var phi_23243_: vec3<f32>;
    var phi_4730_: bool;
    var phi_23263_: f32;
    var phi_23262_: vec3<f32>;
    var phi_23261_: i32;
    var local_46: vec3<f32>;
    var local_47: f32;
    var phi_23264_: vec3<f32>;
    var phi_23288_: vec3<f32>;
    var phi_23328_: vec3<f32>;
    var phi_23327_: i32;
    var phi_23828_: f32;
    var phi_24121_: vec3<f32>;
    var phi_24120_: vec3<f32>;
    var phi_23329_: vec3<f32>;
    var phi_23352_: i32;
    var phi_23353_: i32;
    var phi_23359_: i32;
    var phi_23360_: i32;
    var phi_23366_: vec3<f32>;
    var phi_23448_: vec3<f32>;
    var phi_23382_: f32;
    var phi_23381_: i32;
    var phi_23383_: f32;
    var phi_23384_: vec3<f32>;
    var phi_23385_: vec3<f32>;
    var phi_23386_: i32;
    var phi_23387_: i32;
    var phi_23393_: vec2<u32>;
    var phi_23395_: vec2<u32>;
    var phi_23398_: vec2<u32>;
    var phi_23399_: vec2<u32>;
    var phi_23400_: i32;
    var phi_23401_: i32;
    var phi_23407_: vec2<u32>;
    var phi_23409_: vec2<u32>;
    var phi_23412_: vec2<u32>;
    var phi_23413_: vec2<u32>;
    var phi_24135_: vec3<f32>;
    var phi_24134_: f32;
    var local_48: f32;
    var local_49: vec3<f32>;
    var phi_4848_: bool;
    var phi_23523_: f32;
    var phi_23522_: vec3<f32>;
    var phi_23521_: i32;
    var local_50: vec3<f32>;
    var local_51: f32;
    var phi_23524_: vec3<f32>;
    var phi_23558_: vec3<f32>;
    var phi_23557_: vec3<f32>;
    var phi_23794_: vec3<f32>;
    var phi_23793_: vec3<f32>;
    var phi_23659_: u32;
    var phi_16882_: bool;
    var phi_16889_: bool;
    var phi_16896_: bool;
    var phi_16903_: bool;
    var phi_23678_: f32;
    var phi_23675_: i32;
    var phi_23684_: f32;
    var phi_23681_: i32;
    var local_52: f32;
    var phi_23685_: f32;
    var phi_16973_: bool;
    var phi_23663_: i32;
    var phi_23662_: i32;
    var phi_23660_: f32;
    var phi_23667_: f32;
    var phi_23664_: i32;
    var phi_23673_: f32;
    var phi_23670_: i32;
    var local_53: f32;
    var phi_23674_: f32;
    var phi_23686_: f32;
    var phi_23791_: vec3<f32>;
    var phi_23864_: vec3<f32>;
    var phi_23860_: vec3<f32>;
    var phi_23943_: f32;
    var phi_23946_: f32;
    var phi_23956_: vec3<f32>;
    var phi_23955_: i32;
    var local_54: vec3<f32>;
    var phi_23957_: vec3<f32>;
    var phi_23961_: vec3<f32>;
    var phi_23960_: i32;
    var phi_23996_: f32;
    var phi_24165_: vec3<f32>;
    var phi_24164_: vec3<f32>;
    var phi_23962_: vec3<f32>;
    var phi_23993_: vec3<f32>;
    var phi_23994_: vec3<f32>;
    var phi_23995_: vec2<f32>;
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
            phi_22429_ = _e319.yz;
        } else {
            phi_22429_ = vec2<f32>(_e319.z, -(_e319.y));
        }
        let _e336 = phi_22429_;
        let _e337 = (_e336 + _e326);
        let _e338 = (_e296 > 1.5f);
        if _e338 {
            phi_22430_ = _e319.zx;
        } else {
            phi_22430_ = _e319.xz;
        }
        let _e342 = phi_22430_;
        let _e343 = (_e342 + _e326);
        if _e329 {
            phi_22431_ = _e319.yx;
        } else {
            phi_22431_ = vec2<f32>(_e319.x, -(_e319.y));
        }
        let _e350 = phi_22431_;
        let _e351 = (_e350 + _e326);
        if _e329 {
            phi_22432_ = _e321.yz;
        } else {
            phi_22432_ = vec2<f32>(_e321.z, -(_e321.y));
        }
        let _e358 = phi_22432_;
        if _e329 {
            phi_22433_ = _e323.yz;
        } else {
            phi_22433_ = vec2<f32>(_e323.z, -(_e323.y));
        }
        let _e365 = phi_22433_;
        let _e370 = vec4<f32>(_e358.x, _e358.y, _e365.x, _e365.y);
        if _e338 {
            phi_22434_ = _e321.zx;
        } else {
            phi_22434_ = _e321.xz;
        }
        let _e374 = phi_22434_;
        if _e338 {
            phi_22435_ = _e323.zx;
        } else {
            phi_22435_ = _e323.xz;
        }
        let _e378 = phi_22435_;
        let _e383 = vec4<f32>(_e374.x, _e374.y, _e378.x, _e378.y);
        if _e329 {
            phi_22436_ = _e321.yx;
        } else {
            phi_22436_ = vec2<f32>(_e321.x, -(_e321.y));
        }
        let _e390 = phi_22436_;
        if _e329 {
            phi_22437_ = _e323.yx;
        } else {
            phi_22437_ = vec2<f32>(_e323.x, -(_e323.y));
        }
        let _e397 = phi_22437_;
        let _e402 = vec4<f32>(_e390.x, _e390.y, _e397.x, _e397.y);
        phi_22438_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e317.x > 0f) {
            let _e407 = textureSampleGrad(global_25, global_5, _e337, _e370.xy, _e370.zw);
            phi_22438_ = (_e407 * _e317.x);
        }
        let _e410 = phi_22438_;
        phi_22439_ = _e410;
        if (_e317.y > 0f) {
            let _e415 = textureSampleGrad(global_25, global_5, _e343, _e383.xy, _e383.zw);
            phi_22439_ = (_e410 + (_e415 * _e317.y));
        }
        let _e419 = phi_22439_;
        phi_22440_ = _e419;
        if (_e317.z > 0f) {
            let _e424 = textureSampleGrad(global_25, global_5, _e351, _e402.xy, _e402.zw);
            phi_22440_ = (_e419 + (_e424 * _e317.z));
        }
        let _e428 = phi_22440_;
        phi_22586_ = _e402;
        phi_22567_ = _e351;
        phi_22543_ = _e383;
        phi_22526_ = _e343;
        phi_22504_ = _e370;
        phi_22488_ = _e337;
        phi_22472_ = _e317;
        phi_22455_ = _e305;
        phi_22441_ = _e428;
    } else {
        let _e429 = textureSample(global_25, global_5, _e289);
        phi_22586_ = vec4<f32>();
        phi_22567_ = vec2<f32>();
        phi_22543_ = vec4<f32>();
        phi_22526_ = vec2<f32>();
        phi_22504_ = vec4<f32>();
        phi_22488_ = vec2<f32>();
        phi_22472_ = vec3<f32>();
        phi_22455_ = vec3<f32>();
        phi_22441_ = _e429;
    }
    let _e431 = phi_22586_;
    let _e433 = phi_22567_;
    let _e435 = phi_22543_;
    let _e437 = phi_22526_;
    let _e439 = phi_22504_;
    let _e441 = phi_22488_;
    let _e443 = phi_22472_;
    let _e445 = phi_22455_;
    let _e447 = phi_22441_;
    let _e448 = global_26;
    let _e449 = _e448.xyz;
    let _e451 = global_8.member;
    let _e454 = _e447.xyz;
    let _e455 = ((_e449 * _e451.xyz) * _e454);
    let _e457 = global_26[3u];
    let _e460 = global_8.member[3u];
    let _e466 = global_8.member_1[0u];
    phi_22444_ = _e455;
    if (_e466 > 0.5f) {
        let _e468 = global_17;
        let _e471 = floor((_e468.xz * vec2<f32>(0.5f, 0.5f)));
        let _e475 = abs((_e471.x + _e471.y));
        phi_22444_ = (_e455 * select(0.75f, 1f, ((_e475 - (floor((_e475 / 2f)) * 2f)) < 0.5f)));
    }
    let _e484 = phi_22444_;
    let _e487 = global_8.member_3[3u];
    phi_23108_ = vec2<f32>(0f, 0f);
    phi_23057_ = 0f;
    phi_22698_ = _e484;
    if (_e487 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e492 = global_8.member_2[3u];
                let _e494 = vec4<f32>(_e492, _e487, 0f, 0f).xyy;
                let _e496 = floor((_e494 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e498 = (_e494 - (_e496 * 65536f));
                let _e500 = floor((_e498 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e502 = (_e498 - (_e500 * 256f));
                let _e514 = (_e496.y - 128f);
                let _e521 = (floor((_e514 * 0.03125f)) * 0.33333334f);
                let _e525 = global_9;
                let _e526 = normalize(_e525);
                let _e527 = global_10;
                let _e528 = _e527.xyz;
                let _e529 = dot(_e526, _e528);
                let _e535 = ((_e529 / max(length((_e528 - (_e526 * _e529))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e502.x, _e500.x, _e496.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_55 = (vec2<f32>(_e502.y, _e500.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e535) < -2f) {
                    phi_22442_ = 0f;
                    break;
                }
                let _e538 = global_11;
                let _e539 = (_e538 * (4f * exp2(((_e514 - (floor((_e514 / 32f)) * 32f)) * 0.33333334f))));
                let _e540 = floor(_e539);
                let _e541 = (_e539 - _e540);
                let _e545 = ((_e541 * _e541) * (vec3<f32>(3f, 3f, 3f) - (_e541 * 2f)));
                let _e547 = bitcast<vec3<u32>>(vec3<i32>(_e540));
                let _e556 = ((((_e547.x * 1597334677u) ^ (_e547.y * 3812015801u)) ^ (_e547.z * 2798796415u)) * 1597334677u);
                let _e565 = bitcast<vec3<u32>>(vec3<i32>((_e540 + vec3<f32>(1f, 0f, 0f))));
                let _e574 = ((((_e565.x * 1597334677u) ^ (_e565.y * 3812015801u)) ^ (_e565.z * 2798796415u)) * 1597334677u);
                let _e585 = bitcast<vec3<u32>>(vec3<i32>((_e540 + vec3<f32>(0f, 1f, 0f))));
                let _e594 = ((((_e585.x * 1597334677u) ^ (_e585.y * 3812015801u)) ^ (_e585.z * 2798796415u)) * 1597334677u);
                let _e603 = bitcast<vec3<u32>>(vec3<i32>((_e540 + vec3<f32>(1f, 1f, 0f))));
                let _e612 = ((((_e603.x * 1597334677u) ^ (_e603.y * 3812015801u)) ^ (_e603.z * 2798796415u)) * 1597334677u);
                let _e624 = bitcast<vec3<u32>>(vec3<i32>((_e540 + vec3<f32>(0f, 0f, 1f))));
                let _e633 = ((((_e624.x * 1597334677u) ^ (_e624.y * 3812015801u)) ^ (_e624.z * 2798796415u)) * 1597334677u);
                let _e642 = bitcast<vec3<u32>>(vec3<i32>((_e540 + vec3<f32>(1f, 0f, 1f))));
                let _e651 = ((((_e642.x * 1597334677u) ^ (_e642.y * 3812015801u)) ^ (_e642.z * 2798796415u)) * 1597334677u);
                let _e661 = bitcast<vec3<u32>>(vec3<i32>((_e540 + vec3<f32>(0f, 1f, 1f))));
                let _e670 = ((((_e661.x * 1597334677u) ^ (_e661.y * 3812015801u)) ^ (_e661.z * 2798796415u)) * 1597334677u);
                let _e679 = bitcast<vec3<u32>>(vec3<i32>((_e540 + vec3<f32>(1f, 1f, 1f))));
                let _e688 = ((((_e679.x * 1597334677u) ^ (_e679.y * 3812015801u)) ^ (_e679.z * 2798796415u)) * 1597334677u);
                let _e701 = ((_e539 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e702 = floor(_e701);
                let _e703 = (_e701 - _e702);
                let _e707 = ((_e703 * _e703) * (vec3<f32>(3f, 3f, 3f) - (_e703 * 2f)));
                let _e709 = bitcast<vec3<u32>>(vec3<i32>(_e702));
                let _e718 = ((((_e709.x * 1597334677u) ^ (_e709.y * 3812015801u)) ^ (_e709.z * 2798796415u)) * 1597334677u);
                let _e727 = bitcast<vec3<u32>>(vec3<i32>((_e702 + vec3<f32>(1f, 0f, 0f))));
                let _e736 = ((((_e727.x * 1597334677u) ^ (_e727.y * 3812015801u)) ^ (_e727.z * 2798796415u)) * 1597334677u);
                let _e747 = bitcast<vec3<u32>>(vec3<i32>((_e702 + vec3<f32>(0f, 1f, 0f))));
                let _e756 = ((((_e747.x * 1597334677u) ^ (_e747.y * 3812015801u)) ^ (_e747.z * 2798796415u)) * 1597334677u);
                let _e765 = bitcast<vec3<u32>>(vec3<i32>((_e702 + vec3<f32>(1f, 1f, 0f))));
                let _e774 = ((((_e765.x * 1597334677u) ^ (_e765.y * 3812015801u)) ^ (_e765.z * 2798796415u)) * 1597334677u);
                let _e786 = bitcast<vec3<u32>>(vec3<i32>((_e702 + vec3<f32>(0f, 0f, 1f))));
                let _e795 = ((((_e786.x * 1597334677u) ^ (_e786.y * 3812015801u)) ^ (_e786.z * 2798796415u)) * 1597334677u);
                let _e804 = bitcast<vec3<u32>>(vec3<i32>((_e702 + vec3<f32>(1f, 0f, 1f))));
                let _e813 = ((((_e804.x * 1597334677u) ^ (_e804.y * 3812015801u)) ^ (_e804.z * 2798796415u)) * 1597334677u);
                let _e823 = bitcast<vec3<u32>>(vec3<i32>((_e702 + vec3<f32>(0f, 1f, 1f))));
                let _e832 = ((((_e823.x * 1597334677u) ^ (_e823.y * 3812015801u)) ^ (_e823.z * 2798796415u)) * 1597334677u);
                let _e841 = bitcast<vec3<u32>>(vec3<i32>((_e702 + vec3<f32>(1f, 1f, 1f))));
                let _e850 = ((((_e841.x * 1597334677u) ^ (_e841.y * 3812015801u)) ^ (_e841.z * 2798796415u)) * 1597334677u);
                let _e863 = mix(0.45f, 0.05f, _e521);
                phi_22442_ = smoothstep(-(_e863), _e863, ((_e535 + -24.45f) + ((((mix(mix(mix((f32(((_e556 ^ (_e556 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e574 ^ (_e574 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e545.x), mix((f32(((_e594 ^ (_e594 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e612 ^ (_e612 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e545.x), _e545.y), mix(mix((f32(((_e633 ^ (_e633 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e651 ^ (_e651 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e545.x), mix((f32(((_e670 ^ (_e670 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e688 ^ (_e688 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e545.x), _e545.y), _e545.z) * 0.65f) + (mix(mix(mix((f32(((_e718 ^ (_e718 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e736 ^ (_e736 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e707.x), mix((f32(((_e756 ^ (_e756 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e774 ^ (_e774 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e707.x), _e707.y), mix(mix((f32(((_e795 ^ (_e795 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e813 ^ (_e813 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e707.x), mix((f32(((_e832 ^ (_e832 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e850 ^ (_e850 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e707.x), _e707.y), _e707.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e521))));
                break;
            }
        }
        let _e872 = phi_22442_;
        let _e874 = local_28;
        let _e8224 = local_55;
        phi_23108_ = _e8224;
        phi_23057_ = _e872;
        phi_22698_ = mix(_e484, ((_e449 * _e874) * mix(vec3<f32>(1f, 1f, 1f), (_e454 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e872));
    }
    let _e882 = phi_23108_;
    let _e884 = phi_23057_;
    let _e886 = phi_22698_;
    let _e887 = global_9;
    let _e888 = normalize(_e887);
    let _e891 = global_8.member_6[1u];
    let _e892 = (_e891 > 0.5f);
    if (_e892 && _e293) {
        let _e896 = global_8.member_7[1u];
        let _e899 = ((_e896 > 0.5f) && (_e896 < 1.5f));
        let _e901 = sign((_e445 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_22559_ = vec3<f32>(0f, 0f, 0f);
        if (_e443.x > 0f) {
            let _e904 = vec3(_e899);
            let _e905 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e904);
            let _e906 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e904);
            let _e908 = vec3<f32>(_e901.x, 0f, 0f);
            let _e911 = textureSampleGrad(global_15, global_5, _e441, _e439.xy, _e439.zw);
            let _e914 = global_8.member_6[2u];
            if (_e914 > 0.5f) {
                if (_e914 > 1.5f) {
                    phi_22514_ = _e911.xw;
                } else {
                    phi_22514_ = _e911.xy;
                }
                let _e920 = phi_22514_;
                let _e922 = ((_e920 * 2f) - vec2<f32>(1f, 1f));
                phi_22515_ = vec3<f32>(_e922.x, _e922.y, sqrt(clamp((1f - dot(_e922, _e922)), 0f, 1f)));
            } else {
                phi_22515_ = ((_e911.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e934 = phi_22515_;
            let _e937 = global_8.member_4[2u];
            let _e939 = (_e934.xy * _e937);
            let _e944 = vec3<f32>(_e939.x, _e934.y, _e934.z);
            let _e954 = (vec3<f32>(dot(_e445, _e905), dot(_e445, _e906), dot(_e445, _e908)) + vec3<f32>(0f, 0f, 1f));
            let _e955 = (vec3<f32>(_e944.x, _e939.y, _e944.z) * vec3<f32>(-1f, -1f, 1f));
            let _e961 = (((_e954 * dot(_e954, _e955)) / vec3(_e954.z)) - _e955);
            phi_22559_ = ((((_e905 * _e961.x) + (_e906 * _e961.y)) + (_e908 * _e961.z)) * _e443.x);
        }
        let _e972 = phi_22559_;
        phi_22602_ = _e972;
        if (_e443.y > 0f) {
            let _e976 = vec3((_e896 > 1.5f));
            let _e977 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e976);
            let _e978 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e976);
            let _e980 = vec3<f32>(0f, _e901.y, 0f);
            let _e983 = textureSampleGrad(global_15, global_5, _e437, _e435.xy, _e435.zw);
            let _e986 = global_8.member_6[2u];
            if (_e986 > 0.5f) {
                if (_e986 > 1.5f) {
                    phi_22552_ = _e983.xw;
                } else {
                    phi_22552_ = _e983.xy;
                }
                let _e992 = phi_22552_;
                let _e994 = ((_e992 * 2f) - vec2<f32>(1f, 1f));
                phi_22553_ = vec3<f32>(_e994.x, _e994.y, sqrt(clamp((1f - dot(_e994, _e994)), 0f, 1f)));
            } else {
                phi_22553_ = ((_e983.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1006 = phi_22553_;
            let _e1009 = global_8.member_4[2u];
            let _e1011 = (_e1006.xy * _e1009);
            let _e1016 = vec3<f32>(_e1011.x, _e1006.y, _e1006.z);
            let _e1026 = (vec3<f32>(dot(_e445, _e977), dot(_e445, _e978), dot(_e445, _e980)) + vec3<f32>(0f, 0f, 1f));
            let _e1027 = (vec3<f32>(_e1016.x, _e1011.y, _e1016.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1033 = (((_e1026 * dot(_e1026, _e1027)) / vec3(_e1026.z)) - _e1027);
            phi_22602_ = (_e972 + ((((_e977 * _e1033.x) + (_e978 * _e1033.y)) + (_e980 * _e1033.z)) * _e443.y));
        }
        let _e1045 = phi_22602_;
        phi_22603_ = _e1045;
        if (_e443.z > 0f) {
            let _e1048 = vec3(_e899);
            let _e1049 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1048);
            let _e1050 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1048);
            let _e1052 = vec3<f32>(0f, 0f, _e901.z);
            let _e1055 = textureSampleGrad(global_15, global_5, _e433, _e431.xy, _e431.zw);
            let _e1058 = global_8.member_6[2u];
            if (_e1058 > 0.5f) {
                if (_e1058 > 1.5f) {
                    phi_22595_ = _e1055.xw;
                } else {
                    phi_22595_ = _e1055.xy;
                }
                let _e1064 = phi_22595_;
                let _e1066 = ((_e1064 * 2f) - vec2<f32>(1f, 1f));
                phi_22596_ = vec3<f32>(_e1066.x, _e1066.y, sqrt(clamp((1f - dot(_e1066, _e1066)), 0f, 1f)));
            } else {
                phi_22596_ = ((_e1055.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1078 = phi_22596_;
            let _e1081 = global_8.member_4[2u];
            let _e1083 = (_e1078.xy * _e1081);
            let _e1088 = vec3<f32>(_e1083.x, _e1078.y, _e1078.z);
            let _e1098 = (vec3<f32>(dot(_e445, _e1049), dot(_e445, _e1050), dot(_e445, _e1052)) + vec3<f32>(0f, 0f, 1f));
            let _e1099 = (vec3<f32>(_e1088.x, _e1083.y, _e1088.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1105 = (((_e1098 * dot(_e1098, _e1099)) / vec3(_e1098.z)) - _e1099);
            phi_22603_ = (_e1045 + ((((_e1049 * _e1105.x) + (_e1050 * _e1105.y)) + (_e1052 * _e1105.z)) * _e443.z));
        }
        let _e1117 = phi_22603_;
        let _e1118 = global_12;
        let _e1119 = global_13;
        let _e1120 = global_14;
        let _e1123 = cross(_e1118, _e1119);
        phi_22607_ = normalize(((mat3x3<f32>(cross(_e1119, _e1120), cross(_e1120, _e1118), _e1123) * _e1117) * select(1f, -1f, (dot(_e1123, _e1120) < 0f))));
    } else {
        phi_22608_ = _e888;
        if _e892 {
            let _e1131 = global_10;
            let _e1132 = _e1131.xyz;
            let _e1135 = (_e1132 - (_e888 * dot(_e888, _e1132)));
            phi_22609_ = _e888;
            if (dot(_e1135, _e1135) > 0.000000000001f) {
                let _e1138 = normalize(_e1135);
                let _e1141 = global_10[3u];
                let _e1145 = textureSample(global_15, global_5, _e289);
                let _e1148 = global_8.member_6[2u];
                if (_e1148 > 0.5f) {
                    if (_e1148 > 1.5f) {
                        phi_22447_ = _e1145.xw;
                    } else {
                        phi_22447_ = _e1145.xy;
                    }
                    let _e1154 = phi_22447_;
                    let _e1156 = ((_e1154 * 2f) - vec2<f32>(1f, 1f));
                    phi_22448_ = vec3<f32>(_e1156.x, _e1156.y, sqrt(clamp((1f - dot(_e1156, _e1156)), 0f, 1f)));
                } else {
                    phi_22448_ = ((_e1145.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1168 = phi_22448_;
                let _e1171 = global_8.member_4[2u];
                let _e1173 = (_e1168.xy * _e1171);
                phi_22609_ = normalize((((_e1138 * _e1173.x) + ((cross(_e888, _e1138) * select(1f, -1f, (_e1141 < 0f))) * _e1173.y)) + (_e888 * _e1168.z)));
            }
            let _e1184 = phi_22609_;
            phi_22608_ = _e1184;
        }
        let _e1186 = phi_22608_;
        phi_22607_ = _e1186;
    }
    let _e1188 = phi_22607_;
    let _e1191 = global_8.member_5[3u];
    let _e1192 = (_e1191 > 0.5f);
    if _e1192 {
        let _e1195 = global_8.member_1[2u];
        phi_22604_ = clamp(_e1195, 0f, 1f);
    } else {
        phi_22604_ = 0f;
    }
    let _e1198 = phi_22604_;
    phi_4205_ = _e1192;
    if _e1192 {
        let _e1199 = global_27;
        phi_4205_ = !(_e1199);
    }
    let _e1202 = phi_4205_;
    phi_23167_ = _e1188;
    if (_e1202 && (_e1198 <= 0f)) {
        phi_23167_ = -(_e1188);
    }
    let _e1207 = phi_23167_;
    let _e1209 = global.member_4;
    let _e1211 = normalize(_e1209.xyz);
    let _e1213 = global.member_6;
    let _e1214 = _e1213.xyz;
    let _e1215 = global_17;
    let _e1216 = (_e1214 - _e1215);
    let _e1217 = normalize(_e1216);
    let _e1219 = normalize((_e1211 + _e1217));
    let _e1220 = global_27;
    let _e1222 = (_e888 * select(-1f, 1f, _e1220));
    let _e1224 = global_28[0u];
    let _e1225 = (_e1224 > 0.5f);
    let _e1228 = global.member_5[3u];
    phi_23209_ = 1f;
    phi_23153_ = _e886;
    if ((_e1228 > 0.5f) && _e1225) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1234 = global.member_21[0u];
                let _e1235 = i32(_e1234);
                let _e1237 = global.member_20;
                let _e1242 = global.member_20[3u];
                let _e1243 = (dot(_e1237.xyz, _e1215) + _e1242);
                phi_22610_ = 0i;
                loop {
                    let _e1245 = phi_22610_;
                    local_29 = _e1245;
                    local_30 = _e1245;
                    local_31 = _e1245;
                    local_32 = _e1245;
                    local_33 = _e1245;
                    local_34 = _e1245;
                    local_36 = _e1245;
                    local_37 = _e1245;
                    local_38 = _e1245;
                    let _e1247 = (_e1245 < (_e1235 - 1i));
                    phi_6818_ = _e1247;
                    if _e1247 {
                        let _e1250 = global.member_16[_e1245];
                        phi_6818_ = (_e1243 > _e1250);
                    }
                    let _e1253 = phi_6818_;
                    if _e1253 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_22610_ = (_e1245 + 1i);
                    }
                }
                let _e1257 = local_29;
                let _e1259 = global.member_16[_e1257];
                if (_e1243 > _e1259) {
                    phi_22666_ = vec3<f32>(1f, 1f, 1f);
                    phi_22665_ = 1f;
                    break;
                }
                let _e1263 = local_30;
                let _e1265 = global.member_18[_e1263];
                let _e1267 = (_e1215 + (_e1222 * _e1265));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1271 = local_31;
                        let _e1273 = global.member_14[_e1271];
                        let _e1278 = (_e1273 * vec4<f32>(_e1267.x, _e1267.y, _e1267.z, 1f));
                        let _e1280 = (_e1278.x < 0f);
                        phi_6931_ = _e1280;
                        if !(_e1280) {
                            phi_6931_ = (_e1278.x > 1f);
                        }
                        let _e1284 = phi_6931_;
                        phi_6938_ = _e1284;
                        if !(_e1284) {
                            phi_6938_ = (_e1278.y < 0f);
                        }
                        let _e1289 = phi_6938_;
                        phi_6945_ = _e1289;
                        if !(_e1289) {
                            phi_6945_ = (_e1278.y > 1f);
                        }
                        let _e1294 = phi_6945_;
                        if _e1294 {
                            phi_22623_ = 1f;
                            break;
                        }
                        let _e1296 = local_32;
                        let _e1300 = local_33;
                        let _e1306 = global.member_23;
                        let _e1307 = _e1306.xy;
                        let _e1308 = (vec2<f32>(f32((_e1296 & 1i)), f32((_e1300 >> bitcast<u32>(1i)))) * _e1307);
                        let _e1313 = local_34;
                        let _e1315 = global.member_19[_e1313];
                        let _e1316 = (min(_e1278.z, 1f) - _e1315);
                        let _e1319 = global.member_22;
                        let _e1320 = _e1319.xy;
                        let _e1321 = (_e1320 * 0.5f);
                        let _e1323 = (_e1308 + (_e1278.xy * _e1307));
                        let _e1324 = (_e1308 + _e1321);
                        let _e1326 = ((_e1308 + _e1307) - _e1321);
                        let _e1331 = vec4<f32>(_e1324.x, _e1324.y, _e1326.x, _e1326.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1335 = global.member_22[2u];
                                let _e1336 = i32(_e1335);
                                if (_e1336 <= 0i) {
                                    let _e1340 = clamp(_e1323, _e1331.xy, _e1331.zw);
                                    let _e1345 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1340.x, _e1340.y, _e1316).xy, _e1316);
                                    phi_22622_ = _e1345;
                                    break;
                                }
                                let _e1347 = ((_e1323 / _e1320) + vec2<f32>(0.5f, 0.5f));
                                let _e1348 = floor(_e1347);
                                let _e1349 = (_e1347 - _e1348);
                                let _e1351 = (_e1336 == 1i);
                                if _e1351 {
                                    let _e1352 = (_e1349 * 2f);
                                    local_24[0i] = (vec2<f32>(3f, 3f) - _e1352);
                                    local_24[1i] = (vec2<f32>(1f, 1f) + _e1352);
                                    let _e1358 = local_24[0i];
                                    local_25[0i] = (((vec2<f32>(2f, 2f) - _e1349) / _e1358) - vec2<f32>(1f, 1f));
                                    let _e1362 = local_24[1i];
                                    local_25[1i] = ((_e1349 / _e1362) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1366 = (_e1349 * 3f);
                                    local_24[0i] = (vec2<f32>(4f, 4f) - _e1366);
                                    local_24[1i] = vec2<f32>(7f, 7f);
                                    local_24[2i] = (vec2<f32>(1f, 1f) + _e1366);
                                    let _e1374 = local_24[0i];
                                    local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1349 * 2f)) / _e1374) - vec2<f32>(2f, 2f));
                                    let _e1379 = local_24[1i];
                                    local_25[1i] = ((vec2<f32>(3f, 3f) + _e1349) / _e1379);
                                    let _e1382 = local_24[2i];
                                    local_25[2i] = ((_e1349 / _e1382) + vec2<f32>(2f, 2f));
                                }
                                let _e1387 = select(3i, 2i, _e1351);
                                phi_22615_ = 0f;
                                phi_22612_ = 0i;
                                loop {
                                    let _e1389 = phi_22615_;
                                    let _e1391 = phi_22612_;
                                    local_35 = _e1389;
                                    if (_e1391 < _e1387) {
                                        phi_22621_ = _e1389;
                                        phi_22618_ = 0i;
                                        loop {
                                            let _e1394 = phi_22621_;
                                            let _e1396 = phi_22618_;
                                            local_56 = _e1394;
                                            if (_e1396 < _e1387) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1400 = local_25[_e1396][0u];
                                                let _e1403 = local_25[_e1391][1u];
                                                let _e1409 = clamp((_e1320 * ((_e1348 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1400, _e1403))), _e1331.xy, _e1331.zw);
                                                let _e1412 = local_24[_e1396][0u];
                                                let _e1415 = local_24[_e1391][1u];
                                                let _e1421 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1409.x, _e1409.y, _e1316).xy, _e1316);
                                                phi_22621_ = (_e1394 + ((_e1412 * _e1415) * _e1421));
                                                phi_22618_ = (_e1396 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e8257 = local_56;
                                        phi_22615_ = _e8257;
                                        phi_22612_ = (_e1391 + 1i);
                                    }
                                }
                                let _e1427 = local_35;
                                phi_22622_ = (_e1427 * select(0.0069444445f, 0.0625f, _e1351));
                                break;
                            }
                        }
                        let _e1430 = phi_22622_;
                        phi_22623_ = _e1430;
                        break;
                    }
                }
                let _e1432 = phi_22623_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1434 = local_36;
                let _e1436 = local_26[_e1434];
                let _e1439 = local_37;
                let _e1441 = global.member_17[_e1439];
                phi_22663_ = _e1432;
                phi_22660_ = _e1436;
                if (_e1243 > _e1441) {
                    let _e1445 = ((_e1243 - _e1441) / (_e1259 - _e1441));
                    let _e1447 = local_38;
                    let _e1448 = (_e1447 + 1i);
                    if (_e1448 < _e1235) {
                        let _e1452 = global.member_18[_e1448];
                        let _e1454 = (_e1215 + (_e1222 * _e1452));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1458 = global.member_14[_e1448];
                                let _e1463 = (_e1458 * vec4<f32>(_e1454.x, _e1454.y, _e1454.z, 1f));
                                let _e1465 = (_e1463.x < 0f);
                                phi_7218_ = _e1465;
                                if !(_e1465) {
                                    phi_7218_ = (_e1463.x > 1f);
                                }
                                let _e1469 = phi_7218_;
                                phi_7225_ = _e1469;
                                if !(_e1469) {
                                    phi_7225_ = (_e1463.y < 0f);
                                }
                                let _e1474 = phi_7225_;
                                phi_7232_ = _e1474;
                                if !(_e1474) {
                                    phi_7232_ = (_e1463.y > 1f);
                                }
                                let _e1479 = phi_7232_;
                                if _e1479 {
                                    phi_22643_ = 1f;
                                    break;
                                }
                                let _e1487 = global.member_23;
                                let _e1488 = _e1487.xy;
                                let _e1489 = (vec2<f32>(f32((_e1448 & 1i)), f32((_e1448 >> bitcast<u32>(1i)))) * _e1488);
                                let _e1494 = global.member_19[_e1448];
                                let _e1495 = (min(_e1463.z, 1f) - _e1494);
                                let _e1498 = global.member_22;
                                let _e1499 = _e1498.xy;
                                let _e1500 = (_e1499 * 0.5f);
                                let _e1502 = (_e1489 + (_e1463.xy * _e1488));
                                let _e1503 = (_e1489 + _e1500);
                                let _e1505 = ((_e1489 + _e1488) - _e1500);
                                let _e1510 = vec4<f32>(_e1503.x, _e1503.y, _e1505.x, _e1505.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1514 = global.member_22[2u];
                                        let _e1515 = i32(_e1514);
                                        if (_e1515 <= 0i) {
                                            let _e1519 = clamp(_e1502, _e1510.xy, _e1510.zw);
                                            let _e1524 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1519.x, _e1519.y, _e1495).xy, _e1495);
                                            phi_22642_ = _e1524;
                                            break;
                                        }
                                        let _e1526 = ((_e1502 / _e1499) + vec2<f32>(0.5f, 0.5f));
                                        let _e1527 = floor(_e1526);
                                        let _e1528 = (_e1526 - _e1527);
                                        let _e1530 = (_e1515 == 1i);
                                        if _e1530 {
                                            let _e1531 = (_e1528 * 2f);
                                            local_22[0i] = (vec2<f32>(3f, 3f) - _e1531);
                                            local_22[1i] = (vec2<f32>(1f, 1f) + _e1531);
                                            let _e1537 = local_22[0i];
                                            local_23[0i] = (((vec2<f32>(2f, 2f) - _e1528) / _e1537) - vec2<f32>(1f, 1f));
                                            let _e1541 = local_22[1i];
                                            local_23[1i] = ((_e1528 / _e1541) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1545 = (_e1528 * 3f);
                                            local_22[0i] = (vec2<f32>(4f, 4f) - _e1545);
                                            local_22[1i] = vec2<f32>(7f, 7f);
                                            local_22[2i] = (vec2<f32>(1f, 1f) + _e1545);
                                            let _e1553 = local_22[0i];
                                            local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1528 * 2f)) / _e1553) - vec2<f32>(2f, 2f));
                                            let _e1558 = local_22[1i];
                                            local_23[1i] = ((vec2<f32>(3f, 3f) + _e1528) / _e1558);
                                            let _e1561 = local_22[2i];
                                            local_23[2i] = ((_e1528 / _e1561) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1566 = select(3i, 2i, _e1530);
                                        phi_22635_ = 0f;
                                        phi_22632_ = 0i;
                                        loop {
                                            let _e1568 = phi_22635_;
                                            let _e1570 = phi_22632_;
                                            local_39 = _e1568;
                                            if (_e1570 < _e1566) {
                                                phi_22641_ = _e1568;
                                                phi_22638_ = 0i;
                                                loop {
                                                    let _e1573 = phi_22641_;
                                                    let _e1575 = phi_22638_;
                                                    local_57 = _e1573;
                                                    if (_e1575 < _e1566) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1579 = local_23[_e1575][0u];
                                                        let _e1582 = local_23[_e1570][1u];
                                                        let _e1588 = clamp((_e1499 * ((_e1527 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1579, _e1582))), _e1510.xy, _e1510.zw);
                                                        let _e1591 = local_22[_e1575][0u];
                                                        let _e1594 = local_22[_e1570][1u];
                                                        let _e1600 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1588.x, _e1588.y, _e1495).xy, _e1495);
                                                        phi_22641_ = (_e1573 + ((_e1591 * _e1594) * _e1600));
                                                        phi_22638_ = (_e1575 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8272 = local_57;
                                                phi_22635_ = _e8272;
                                                phi_22632_ = (_e1570 + 1i);
                                            }
                                        }
                                        let _e1606 = local_39;
                                        phi_22642_ = (_e1606 * select(0.0069444445f, 0.0625f, _e1530));
                                        break;
                                    }
                                }
                                let _e1609 = phi_22642_;
                                phi_22643_ = _e1609;
                                break;
                            }
                        }
                        let _e1611 = phi_22643_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1614 = local_27[_e1448];
                        phi_22664_ = mix(_e1432, _e1611, _e1445);
                        phi_22661_ = mix(_e1436, _e1614, vec3(_e1445));
                    } else {
                        phi_22664_ = mix(_e1432, 1f, _e1445);
                        phi_22661_ = _e1436;
                    }
                    let _e1619 = phi_22664_;
                    let _e1621 = phi_22661_;
                    phi_22663_ = _e1619;
                    phi_22660_ = _e1621;
                }
                let _e1623 = phi_22663_;
                let _e1625 = phi_22660_;
                let _e1628 = global.member_22[3u];
                phi_22666_ = select(vec3<f32>(1f, 1f, 1f), _e1625, vec3((_e1628 > 0.5f)));
                phi_22665_ = _e1623;
                break;
            }
        }
        let _e1633 = phi_22666_;
        let _e1635 = phi_22665_;
        phi_23209_ = _e1635;
        phi_23153_ = (_e886 * _e1633);
    }
    let _e1638 = phi_23209_;
    let _e1640 = phi_23153_;
    let _e1642 = global.member_5;
    let _e1646 = global.member_4[3u];
    let _e1647 = (_e1642.xyz * _e1646);
    let _e1650 = global_8.member_6[3u];
    let _e1651 = (_e1650 > 0.5f);
    if _e1651 {
        phi_22996_ = 1f;
    } else {
        let _e1654 = global_8.member_4[3u];
        if _e293 {
            phi_22919_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e443.x > 0f) {
                let _e1659 = textureSampleGrad(global_23, global_5, _e441, _e439.xy, _e439.zw);
                phi_22919_ = (_e1659 * _e443.x);
            }
            let _e1662 = phi_22919_;
            phi_22993_ = _e1662;
            if (_e443.y > 0f) {
                let _e1667 = textureSampleGrad(global_23, global_5, _e437, _e435.xy, _e435.zw);
                phi_22993_ = (_e1662 + (_e1667 * _e443.y));
            }
            let _e1671 = phi_22993_;
            phi_22994_ = _e1671;
            if (_e443.z > 0f) {
                let _e1676 = textureSampleGrad(global_23, global_5, _e433, _e431.xy, _e431.zw);
                phi_22994_ = (_e1671 + (_e1676 * _e443.z));
            }
            let _e1680 = phi_22994_;
            phi_22995_ = _e1680;
        } else {
            let _e1681 = textureSample(global_23, global_5, _e289);
            phi_22995_ = _e1681;
        }
        let _e1683 = phi_22995_;
        phi_22996_ = (1f + (_e1654 * (_e1683.x - 1f)));
    }
    let _e1689 = phi_22996_;
    let _e1691 = global_10[3u];
    let _e1692 = abs(_e1691);
    phi_23307_ = _e1689;
    if (_e1692 > 0f) {
        phi_23307_ = (_e1689 * min(_e1692, 1f));
    }
    let _e1697 = phi_23307_;
    if !(_e1192) {
        let _e1699 = dot(_e1207, _e1211);
        let _e1706 = global_8.member_1[3u];
        let _e1710 = global_8.member_1[2u];
        let _e1717 = global.member_29[0u];
        let _e1718 = (_e1717 > 0.5f);
        if _e1718 {
            let _e1720 = global.member_29;
            let _e1727 = ((_e1720.z * _e1207.x) - (_e1720.w * _e1207.z));
            let _e1731 = ((_e1720.w * _e1207.x) + (_e1720.z * _e1207.z));
            let _e1735 = (1.092548f * _e1727);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1207.y), (0.488603f * _e1731), (0.488603f * _e1727), (_e1735 * _e1207.y), ((1.092548f * _e1207.y) * _e1731), (0.315392f * (((3f * _e1731) * _e1731) - 1f)), (_e1735 * _e1731), (0.546274f * ((_e1727 * _e1727) - (_e1207.y * _e1207.y))));
            phi_23834_ = vec3<f32>(0f, 0f, 0f);
            phi_23833_ = 0i;
            loop {
                let _e1750 = phi_23834_;
                let _e1752 = phi_23833_;
                local_40 = _e1750;
                if (_e1752 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1756 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1752, 0i)), 0i);
                    let _e1759 = local_21[_e1752];
                    phi_23834_ = (_e1750 + (_e1756.xyz * _e1759));
                    phi_23833_ = (_e1752 + 1i);
                }
            }
            let _e1764 = local_40;
            let _e1768 = global.member_29[1u];
            phi_23835_ = (max(_e1764, vec3<f32>(0f, 0f, 0f)) * _e1768);
        } else {
            let _e1771 = global.member_9;
            let _e1774 = global.member_8;
            let _e1783 = global.member_8[3u];
            phi_23835_ = (mix(_e1771.xyz, _e1774.xyz, vec3(((_e1207.y * 0.5f) + 0.5f))) * _e1783);
        }
        let _e1786 = phi_23835_;
        let _e1792 = ((_e1640 * ((_e1786 * _e1697) + ((_e1647 * max(_e1699, 0f)) * _e1638))) + ((_e1647 * ((pow(max(dot(_e1207, _e1219), 0f), _e1706) * _e1710) * step(0f, _e1699))) * _e1638));
        let _e1795 = global.member_34[1u];
        phi_23862_ = _e1792;
        if (_e1795 > 0.5f) {
            if _e1718 {
                let _e1798 = global.member_29;
                let _e1805 = ((_e1798.z * _e1207.x) - (_e1798.w * _e1207.z));
                let _e1809 = ((_e1798.w * _e1207.x) + (_e1798.z * _e1207.z));
                let _e1813 = (1.092548f * _e1805);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1207.y), (0.488603f * _e1809), (0.488603f * _e1805), (_e1813 * _e1207.y), ((1.092548f * _e1207.y) * _e1809), (0.315392f * (((3f * _e1809) * _e1809) - 1f)), (_e1813 * _e1809), (0.546274f * ((_e1805 * _e1805) - (_e1207.y * _e1207.y))));
                phi_23845_ = vec3<f32>(0f, 0f, 0f);
                phi_23844_ = 0i;
                loop {
                    let _e1828 = phi_23845_;
                    let _e1830 = phi_23844_;
                    local_41 = _e1828;
                    if (_e1830 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1834 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1830, 0i)), 0i);
                        let _e1837 = local_20[_e1830];
                        phi_23845_ = (_e1828 + (_e1834.xyz * _e1837));
                        phi_23844_ = (_e1830 + 1i);
                    }
                }
                let _e1842 = local_41;
                let _e1846 = global.member_29[1u];
                phi_23846_ = (max(_e1842, vec3<f32>(0f, 0f, 0f)) * _e1846);
            } else {
                let _e1849 = global.member_9;
                let _e1852 = global.member_8;
                let _e1861 = global.member_8[3u];
                phi_23846_ = (mix(_e1849.xyz, _e1852.xyz, vec3(((_e1207.y * 0.5f) + 0.5f))) * _e1861);
            }
            let _e1864 = phi_23846_;
            let _e1868 = global.member_34[0u];
            phi_23852_ = _e1864;
            phi_23851_ = 0i;
            loop {
                let _e1871 = phi_23852_;
                let _e1873 = phi_23851_;
                local_42 = _e1871;
                if (_e1873 < i32(_e1795)) {
                    let _e1876 = (8i * (i32(_e1868) + _e1873));
                    let _e1880 = global_3.member[(_e1876 + 3i)];
                    let _e1881 = bitcast<vec4<f32>>(_e1880);
                    let _e1884 = global_3.member[_e1876];
                    let _e1885 = bitcast<vec4<f32>>(_e1884);
                    let _e1889 = global_3.member[(_e1876 + 1i)];
                    let _e1890 = bitcast<vec4<f32>>(_e1889);
                    let _e1894 = global_3.member[(_e1876 + 2i)];
                    let _e1895 = bitcast<vec4<f32>>(_e1894);
                    let _e1896 = _e1885.xyz;
                    let _e1900 = _e1890.xyz;
                    let _e1904 = _e1895.xyz;
                    let _e1908 = vec3<f32>((dot(_e1896, _e1215) + _e1885.w), (dot(_e1900, _e1215) + _e1890.w), (dot(_e1904, _e1215) + _e1895.w));
                    let _e1909 = _e1881.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e1913 = (_e1909 - abs(_e1908));
                            let _e1918 = min(_e1913.x, min(_e1913.y, _e1913.z));
                            if (_e1918 <= 0f) {
                                phi_24113_ = 0f;
                                break;
                            }
                            if (_e1881.w <= 0f) {
                                phi_24113_ = 1f;
                                break;
                            }
                            let _e1922 = min((_e1918 / _e1881.w), 1f);
                            phi_24113_ = ((_e1922 * _e1922) * (3f - (2f * _e1922)));
                            break;
                        }
                    }
                    let _e1928 = phi_24113_;
                    if (_e1928 <= 0f) {
                        phi_24150_ = _e1871;
                        continue;
                    }
                    let _e1933 = global_3.member[(_e1876 + 4i)];
                    let _e1935 = bitcast<vec4<f32>>(_e1933).xyz;
                    let _e1939 = global_3.member[(_e1876 + 5i)];
                    let _e1940 = bitcast<vec4<f32>>(_e1939);
                    let _e1945 = global_3.member[(_e1876 + 6i)][0u];
                    let _e1946 = bitcast<i32>(_e1945);
                    let _e1947 = dot(_e1896, _e1207);
                    let _e1948 = dot(_e1900, _e1207);
                    let _e1949 = dot(_e1904, _e1207);
                    let _e1950 = vec3<f32>(_e1947, _e1948, _e1949);
                    let _e1956 = ((_e1215 + (_e1207 * _e1940.x)) + (_e1217 * _e1940.y));
                    let _e1971 = clamp(((((vec3<f32>((dot(_e1896, _e1956) + _e1885.w), (dot(_e1900, _e1956) + _e1890.w), (dot(_e1904, _e1956) + _e1895.w)) + _e1909) / max((_e1909 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e1935) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e1935 - vec3<f32>(1f, 1f, 1f)));
                    let _e1972 = vec3<i32>(_e1935);
                    let _e1976 = min(vec3<i32>(_e1971), max((_e1972 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e1978 = (_e1971 - vec3<f32>(_e1976));
                    let _e1979 = (0.488603f * _e1948);
                    let _e1980 = (0.488603f * _e1949);
                    let _e1981 = (0.488603f * _e1947);
                    let _e1982 = (1.092548f * _e1947);
                    let _e1983 = (_e1982 * _e1948);
                    let _e1985 = ((1.092548f * _e1948) * _e1949);
                    let _e1989 = (0.315392f * (((3f * _e1949) * _e1949) - 1f));
                    let _e1990 = (_e1982 * _e1949);
                    let _e1994 = (0.546274f * ((_e1947 * _e1947) - (_e1948 * _e1948)));
                    let _e1995 = (_e1972 - vec3<i32>(1i, 1i, 1i));
                    let _e1996 = min(_e1976, _e1995);
                    let _e2007 = (_e1946 + ((_e1996.x + (_e1972.x * (_e1996.y + (_e1972.y * _e1996.z)))) * 4i));
                    let _e2008 = (vec3<f32>(1f, 1f, 1f) - _e1978);
                    let _e2015 = ((((((vec3<f32>(_e1996) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1935) * _e1909) * 2f) - _e1909) - _e1908);
                    let _e2021 = (dot((_e2015 * inverseSqrt(max(dot(_e2015, _e2015), 0.0000000001f))), _e1950) + 1f);
                    let _e2024 = (_e2008.x * _e2008.y);
                    let _e2031 = (_e2007 + 3i);
                    let _e2035 = global_3.member[_e2031][1u];
                    let _e2040 = (((_e2024 * _e2008.z) * ((0.25f * (_e2021 * _e2021)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2035).y > 0.5f)));
                    let _e2043 = global_3.member[_e2007];
                    let _e2047 = global_3.member[(_e2007 + 1i)];
                    let _e2051 = global_3.member[(_e2007 + 2i)];
                    let _e2054 = global_3.member[_e2031];
                    let _e2056 = unpack2x16float(_e2043.x);
                    let _e2058 = unpack2x16float(_e2043.y);
                    let _e2060 = unpack2x16float(_e2043.z);
                    let _e2062 = unpack2x16float(_e2043.w);
                    let _e2064 = unpack2x16float(_e2047.x);
                    let _e2066 = unpack2x16float(_e2047.y);
                    let _e2068 = unpack2x16float(_e2047.z);
                    let _e2070 = unpack2x16float(_e2047.w);
                    let _e2072 = unpack2x16float(_e2051.x);
                    let _e2074 = unpack2x16float(_e2051.y);
                    let _e2076 = unpack2x16float(_e2051.z);
                    let _e2078 = unpack2x16float(_e2051.w);
                    let _e2080 = unpack2x16float(_e2054.x);
                    let _e2136 = ((((((((((vec3<f32>(_e2056.x, _e2056.y, _e2058.x) * 0.282095f) + (vec3<f32>(_e2058.y, _e2060.x, _e2060.y) * _e1979)) + (vec3<f32>(_e2062.x, _e2062.y, _e2064.x) * _e1980)) + (vec3<f32>(_e2064.y, _e2066.x, _e2066.y) * _e1981)) + (vec3<f32>(_e2068.x, _e2068.y, _e2070.x) * _e1983)) + (vec3<f32>(_e2070.y, _e2072.x, _e2072.y) * _e1985)) + (vec3<f32>(_e2074.x, _e2074.y, _e2076.x) * _e1989)) + (vec3<f32>(_e2076.y, _e2078.x, _e2078.y) * _e1990)) + (vec3<f32>(_e2080.x, _e2080.y, unpack2x16float(_e2054.y).x) * _e1994)) * _e2040);
                    let _e2142 = min((_e1976 + vec3<i32>(1i, 0i, 0i)), _e1995);
                    let _e2151 = (_e1946 + ((_e2142.x + (_e1972.x * (_e2142.y + (_e1972.y * _e2142.z)))) * 4i));
                    let _e2158 = ((((((vec3<f32>(_e2142) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1935) * _e1909) * 2f) - _e1909) - _e1908);
                    let _e2164 = (dot((_e2158 * inverseSqrt(max(dot(_e2158, _e2158), 0.0000000001f))), _e1950) + 1f);
                    let _e2166 = (_e1978.x * _e2008.y);
                    let _e2172 = (_e2151 + 3i);
                    let _e2176 = global_3.member[_e2172][1u];
                    let _e2181 = (((_e2166 * _e2008.z) * ((0.25f * (_e2164 * _e2164)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2176).y > 0.5f)));
                    let _e2184 = global_3.member[_e2151];
                    let _e2188 = global_3.member[(_e2151 + 1i)];
                    let _e2192 = global_3.member[(_e2151 + 2i)];
                    let _e2195 = global_3.member[_e2172];
                    let _e2197 = unpack2x16float(_e2184.x);
                    let _e2199 = unpack2x16float(_e2184.y);
                    let _e2201 = unpack2x16float(_e2184.z);
                    let _e2203 = unpack2x16float(_e2184.w);
                    let _e2205 = unpack2x16float(_e2188.x);
                    let _e2207 = unpack2x16float(_e2188.y);
                    let _e2209 = unpack2x16float(_e2188.z);
                    let _e2211 = unpack2x16float(_e2188.w);
                    let _e2213 = unpack2x16float(_e2192.x);
                    let _e2215 = unpack2x16float(_e2192.y);
                    let _e2217 = unpack2x16float(_e2192.z);
                    let _e2219 = unpack2x16float(_e2192.w);
                    let _e2221 = unpack2x16float(_e2195.x);
                    let _e2277 = ((((((((((vec3<f32>(_e2197.x, _e2197.y, _e2199.x) * 0.282095f) + (vec3<f32>(_e2199.y, _e2201.x, _e2201.y) * _e1979)) + (vec3<f32>(_e2203.x, _e2203.y, _e2205.x) * _e1980)) + (vec3<f32>(_e2205.y, _e2207.x, _e2207.y) * _e1981)) + (vec3<f32>(_e2209.x, _e2209.y, _e2211.x) * _e1983)) + (vec3<f32>(_e2211.y, _e2213.x, _e2213.y) * _e1985)) + (vec3<f32>(_e2215.x, _e2215.y, _e2217.x) * _e1989)) + (vec3<f32>(_e2217.y, _e2219.x, _e2219.y) * _e1990)) + (vec3<f32>(_e2221.x, _e2221.y, unpack2x16float(_e2195.y).x) * _e1994)) * _e2181);
                    let _e2284 = min((_e1976 + vec3<i32>(0i, 1i, 0i)), _e1995);
                    let _e2293 = (_e1946 + ((_e2284.x + (_e1972.x * (_e2284.y + (_e1972.y * _e2284.z)))) * 4i));
                    let _e2300 = ((((((vec3<f32>(_e2284) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1935) * _e1909) * 2f) - _e1909) - _e1908);
                    let _e2306 = (dot((_e2300 * inverseSqrt(max(dot(_e2300, _e2300), 0.0000000001f))), _e1950) + 1f);
                    let _e2308 = (_e2008.x * _e1978.y);
                    let _e2314 = (_e2293 + 3i);
                    let _e2318 = global_3.member[_e2314][1u];
                    let _e2323 = (((_e2308 * _e2008.z) * ((0.25f * (_e2306 * _e2306)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2318).y > 0.5f)));
                    let _e2326 = global_3.member[_e2293];
                    let _e2330 = global_3.member[(_e2293 + 1i)];
                    let _e2334 = global_3.member[(_e2293 + 2i)];
                    let _e2337 = global_3.member[_e2314];
                    let _e2339 = unpack2x16float(_e2326.x);
                    let _e2341 = unpack2x16float(_e2326.y);
                    let _e2343 = unpack2x16float(_e2326.z);
                    let _e2345 = unpack2x16float(_e2326.w);
                    let _e2347 = unpack2x16float(_e2330.x);
                    let _e2349 = unpack2x16float(_e2330.y);
                    let _e2351 = unpack2x16float(_e2330.z);
                    let _e2353 = unpack2x16float(_e2330.w);
                    let _e2355 = unpack2x16float(_e2334.x);
                    let _e2357 = unpack2x16float(_e2334.y);
                    let _e2359 = unpack2x16float(_e2334.z);
                    let _e2361 = unpack2x16float(_e2334.w);
                    let _e2363 = unpack2x16float(_e2337.x);
                    let _e2419 = ((((((((((vec3<f32>(_e2339.x, _e2339.y, _e2341.x) * 0.282095f) + (vec3<f32>(_e2341.y, _e2343.x, _e2343.y) * _e1979)) + (vec3<f32>(_e2345.x, _e2345.y, _e2347.x) * _e1980)) + (vec3<f32>(_e2347.y, _e2349.x, _e2349.y) * _e1981)) + (vec3<f32>(_e2351.x, _e2351.y, _e2353.x) * _e1983)) + (vec3<f32>(_e2353.y, _e2355.x, _e2355.y) * _e1985)) + (vec3<f32>(_e2357.x, _e2357.y, _e2359.x) * _e1989)) + (vec3<f32>(_e2359.y, _e2361.x, _e2361.y) * _e1990)) + (vec3<f32>(_e2363.x, _e2363.y, unpack2x16float(_e2337.y).x) * _e1994)) * _e2323);
                    let _e2426 = min((_e1976 + vec3<i32>(1i, 1i, 0i)), _e1995);
                    let _e2435 = (_e1946 + ((_e2426.x + (_e1972.x * (_e2426.y + (_e1972.y * _e2426.z)))) * 4i));
                    let _e2442 = ((((((vec3<f32>(_e2426) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1935) * _e1909) * 2f) - _e1909) - _e1908);
                    let _e2448 = (dot((_e2442 * inverseSqrt(max(dot(_e2442, _e2442), 0.0000000001f))), _e1950) + 1f);
                    let _e2449 = (_e1978.x * _e1978.y);
                    let _e2455 = (_e2435 + 3i);
                    let _e2459 = global_3.member[_e2455][1u];
                    let _e2464 = (((_e2449 * _e2008.z) * ((0.25f * (_e2448 * _e2448)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2459).y > 0.5f)));
                    let _e2467 = global_3.member[_e2435];
                    let _e2471 = global_3.member[(_e2435 + 1i)];
                    let _e2475 = global_3.member[(_e2435 + 2i)];
                    let _e2478 = global_3.member[_e2455];
                    let _e2480 = unpack2x16float(_e2467.x);
                    let _e2482 = unpack2x16float(_e2467.y);
                    let _e2484 = unpack2x16float(_e2467.z);
                    let _e2486 = unpack2x16float(_e2467.w);
                    let _e2488 = unpack2x16float(_e2471.x);
                    let _e2490 = unpack2x16float(_e2471.y);
                    let _e2492 = unpack2x16float(_e2471.z);
                    let _e2494 = unpack2x16float(_e2471.w);
                    let _e2496 = unpack2x16float(_e2475.x);
                    let _e2498 = unpack2x16float(_e2475.y);
                    let _e2500 = unpack2x16float(_e2475.z);
                    let _e2502 = unpack2x16float(_e2475.w);
                    let _e2504 = unpack2x16float(_e2478.x);
                    let _e2560 = ((((((((((vec3<f32>(_e2480.x, _e2480.y, _e2482.x) * 0.282095f) + (vec3<f32>(_e2482.y, _e2484.x, _e2484.y) * _e1979)) + (vec3<f32>(_e2486.x, _e2486.y, _e2488.x) * _e1980)) + (vec3<f32>(_e2488.y, _e2490.x, _e2490.y) * _e1981)) + (vec3<f32>(_e2492.x, _e2492.y, _e2494.x) * _e1983)) + (vec3<f32>(_e2494.y, _e2496.x, _e2496.y) * _e1985)) + (vec3<f32>(_e2498.x, _e2498.y, _e2500.x) * _e1989)) + (vec3<f32>(_e2500.y, _e2502.x, _e2502.y) * _e1990)) + (vec3<f32>(_e2504.x, _e2504.y, unpack2x16float(_e2478.y).x) * _e1994)) * _e2464);
                    let _e2567 = min((_e1976 + vec3<i32>(0i, 0i, 1i)), _e1995);
                    let _e2576 = (_e1946 + ((_e2567.x + (_e1972.x * (_e2567.y + (_e1972.y * _e2567.z)))) * 4i));
                    let _e2583 = ((((((vec3<f32>(_e2567) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1935) * _e1909) * 2f) - _e1909) - _e1908);
                    let _e2589 = (dot((_e2583 * inverseSqrt(max(dot(_e2583, _e2583), 0.0000000001f))), _e1950) + 1f);
                    let _e2596 = (_e2576 + 3i);
                    let _e2600 = global_3.member[_e2596][1u];
                    let _e2605 = (((_e2024 * _e1978.z) * ((0.25f * (_e2589 * _e2589)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2600).y > 0.5f)));
                    let _e2608 = global_3.member[_e2576];
                    let _e2612 = global_3.member[(_e2576 + 1i)];
                    let _e2616 = global_3.member[(_e2576 + 2i)];
                    let _e2619 = global_3.member[_e2596];
                    let _e2621 = unpack2x16float(_e2608.x);
                    let _e2623 = unpack2x16float(_e2608.y);
                    let _e2625 = unpack2x16float(_e2608.z);
                    let _e2627 = unpack2x16float(_e2608.w);
                    let _e2629 = unpack2x16float(_e2612.x);
                    let _e2631 = unpack2x16float(_e2612.y);
                    let _e2633 = unpack2x16float(_e2612.z);
                    let _e2635 = unpack2x16float(_e2612.w);
                    let _e2637 = unpack2x16float(_e2616.x);
                    let _e2639 = unpack2x16float(_e2616.y);
                    let _e2641 = unpack2x16float(_e2616.z);
                    let _e2643 = unpack2x16float(_e2616.w);
                    let _e2645 = unpack2x16float(_e2619.x);
                    let _e2701 = ((((((((((vec3<f32>(_e2621.x, _e2621.y, _e2623.x) * 0.282095f) + (vec3<f32>(_e2623.y, _e2625.x, _e2625.y) * _e1979)) + (vec3<f32>(_e2627.x, _e2627.y, _e2629.x) * _e1980)) + (vec3<f32>(_e2629.y, _e2631.x, _e2631.y) * _e1981)) + (vec3<f32>(_e2633.x, _e2633.y, _e2635.x) * _e1983)) + (vec3<f32>(_e2635.y, _e2637.x, _e2637.y) * _e1985)) + (vec3<f32>(_e2639.x, _e2639.y, _e2641.x) * _e1989)) + (vec3<f32>(_e2641.y, _e2643.x, _e2643.y) * _e1990)) + (vec3<f32>(_e2645.x, _e2645.y, unpack2x16float(_e2619.y).x) * _e1994)) * _e2605);
                    let _e2708 = min((_e1976 + vec3<i32>(1i, 0i, 1i)), _e1995);
                    let _e2717 = (_e1946 + ((_e2708.x + (_e1972.x * (_e2708.y + (_e1972.y * _e2708.z)))) * 4i));
                    let _e2724 = ((((((vec3<f32>(_e2708) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1935) * _e1909) * 2f) - _e1909) - _e1908);
                    let _e2730 = (dot((_e2724 * inverseSqrt(max(dot(_e2724, _e2724), 0.0000000001f))), _e1950) + 1f);
                    let _e2736 = (_e2717 + 3i);
                    let _e2740 = global_3.member[_e2736][1u];
                    let _e2745 = (((_e2166 * _e1978.z) * ((0.25f * (_e2730 * _e2730)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2740).y > 0.5f)));
                    let _e2748 = global_3.member[_e2717];
                    let _e2752 = global_3.member[(_e2717 + 1i)];
                    let _e2756 = global_3.member[(_e2717 + 2i)];
                    let _e2759 = global_3.member[_e2736];
                    let _e2761 = unpack2x16float(_e2748.x);
                    let _e2763 = unpack2x16float(_e2748.y);
                    let _e2765 = unpack2x16float(_e2748.z);
                    let _e2767 = unpack2x16float(_e2748.w);
                    let _e2769 = unpack2x16float(_e2752.x);
                    let _e2771 = unpack2x16float(_e2752.y);
                    let _e2773 = unpack2x16float(_e2752.z);
                    let _e2775 = unpack2x16float(_e2752.w);
                    let _e2777 = unpack2x16float(_e2756.x);
                    let _e2779 = unpack2x16float(_e2756.y);
                    let _e2781 = unpack2x16float(_e2756.z);
                    let _e2783 = unpack2x16float(_e2756.w);
                    let _e2785 = unpack2x16float(_e2759.x);
                    let _e2841 = ((((((((((vec3<f32>(_e2761.x, _e2761.y, _e2763.x) * 0.282095f) + (vec3<f32>(_e2763.y, _e2765.x, _e2765.y) * _e1979)) + (vec3<f32>(_e2767.x, _e2767.y, _e2769.x) * _e1980)) + (vec3<f32>(_e2769.y, _e2771.x, _e2771.y) * _e1981)) + (vec3<f32>(_e2773.x, _e2773.y, _e2775.x) * _e1983)) + (vec3<f32>(_e2775.y, _e2777.x, _e2777.y) * _e1985)) + (vec3<f32>(_e2779.x, _e2779.y, _e2781.x) * _e1989)) + (vec3<f32>(_e2781.y, _e2783.x, _e2783.y) * _e1990)) + (vec3<f32>(_e2785.x, _e2785.y, unpack2x16float(_e2759.y).x) * _e1994)) * _e2745);
                    let _e2848 = min((_e1976 + vec3<i32>(0i, 1i, 1i)), _e1995);
                    let _e2857 = (_e1946 + ((_e2848.x + (_e1972.x * (_e2848.y + (_e1972.y * _e2848.z)))) * 4i));
                    let _e2864 = ((((((vec3<f32>(_e2848) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1935) * _e1909) * 2f) - _e1909) - _e1908);
                    let _e2870 = (dot((_e2864 * inverseSqrt(max(dot(_e2864, _e2864), 0.0000000001f))), _e1950) + 1f);
                    let _e2876 = (_e2857 + 3i);
                    let _e2880 = global_3.member[_e2876][1u];
                    let _e2885 = (((_e2308 * _e1978.z) * ((0.25f * (_e2870 * _e2870)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2880).y > 0.5f)));
                    let _e2888 = global_3.member[_e2857];
                    let _e2892 = global_3.member[(_e2857 + 1i)];
                    let _e2896 = global_3.member[(_e2857 + 2i)];
                    let _e2899 = global_3.member[_e2876];
                    let _e2901 = unpack2x16float(_e2888.x);
                    let _e2903 = unpack2x16float(_e2888.y);
                    let _e2905 = unpack2x16float(_e2888.z);
                    let _e2907 = unpack2x16float(_e2888.w);
                    let _e2909 = unpack2x16float(_e2892.x);
                    let _e2911 = unpack2x16float(_e2892.y);
                    let _e2913 = unpack2x16float(_e2892.z);
                    let _e2915 = unpack2x16float(_e2892.w);
                    let _e2917 = unpack2x16float(_e2896.x);
                    let _e2919 = unpack2x16float(_e2896.y);
                    let _e2921 = unpack2x16float(_e2896.z);
                    let _e2923 = unpack2x16float(_e2896.w);
                    let _e2925 = unpack2x16float(_e2899.x);
                    let _e2981 = ((((((((((vec3<f32>(_e2901.x, _e2901.y, _e2903.x) * 0.282095f) + (vec3<f32>(_e2903.y, _e2905.x, _e2905.y) * _e1979)) + (vec3<f32>(_e2907.x, _e2907.y, _e2909.x) * _e1980)) + (vec3<f32>(_e2909.y, _e2911.x, _e2911.y) * _e1981)) + (vec3<f32>(_e2913.x, _e2913.y, _e2915.x) * _e1983)) + (vec3<f32>(_e2915.y, _e2917.x, _e2917.y) * _e1985)) + (vec3<f32>(_e2919.x, _e2919.y, _e2921.x) * _e1989)) + (vec3<f32>(_e2921.y, _e2923.x, _e2923.y) * _e1990)) + (vec3<f32>(_e2925.x, _e2925.y, unpack2x16float(_e2899.y).x) * _e1994)) * _e2885);
                    let _e2988 = min((_e1976 + vec3<i32>(1i, 1i, 1i)), _e1995);
                    let _e2997 = (_e1946 + ((_e2988.x + (_e1972.x * (_e2988.y + (_e1972.y * _e2988.z)))) * 4i));
                    let _e3004 = ((((((vec3<f32>(_e2988) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1935) * _e1909) * 2f) - _e1909) - _e1908);
                    let _e3010 = (dot((_e3004 * inverseSqrt(max(dot(_e3004, _e3004), 0.0000000001f))), _e1950) + 1f);
                    let _e3016 = (_e2997 + 3i);
                    let _e3020 = global_3.member[_e3016][1u];
                    let _e3025 = (((_e2449 * _e1978.z) * ((0.25f * (_e3010 * _e3010)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3020).y > 0.5f)));
                    let _e3028 = global_3.member[_e2997];
                    let _e3032 = global_3.member[(_e2997 + 1i)];
                    let _e3036 = global_3.member[(_e2997 + 2i)];
                    let _e3039 = global_3.member[_e3016];
                    let _e3041 = unpack2x16float(_e3028.x);
                    let _e3043 = unpack2x16float(_e3028.y);
                    let _e3045 = unpack2x16float(_e3028.z);
                    let _e3047 = unpack2x16float(_e3028.w);
                    let _e3049 = unpack2x16float(_e3032.x);
                    let _e3051 = unpack2x16float(_e3032.y);
                    let _e3053 = unpack2x16float(_e3032.z);
                    let _e3055 = unpack2x16float(_e3032.w);
                    let _e3057 = unpack2x16float(_e3036.x);
                    let _e3059 = unpack2x16float(_e3036.y);
                    let _e3061 = unpack2x16float(_e3036.z);
                    let _e3063 = unpack2x16float(_e3036.w);
                    let _e3065 = unpack2x16float(_e3039.x);
                    let _e3121 = ((((((((((vec3<f32>(_e3041.x, _e3041.y, _e3043.x) * 0.282095f) + (vec3<f32>(_e3043.y, _e3045.x, _e3045.y) * _e1979)) + (vec3<f32>(_e3047.x, _e3047.y, _e3049.x) * _e1980)) + (vec3<f32>(_e3049.y, _e3051.x, _e3051.y) * _e1981)) + (vec3<f32>(_e3053.x, _e3053.y, _e3055.x) * _e1983)) + (vec3<f32>(_e3055.y, _e3057.x, _e3057.y) * _e1985)) + (vec3<f32>(_e3059.x, _e3059.y, _e3061.x) * _e1989)) + (vec3<f32>(_e3061.y, _e3063.x, _e3063.y) * _e1990)) + (vec3<f32>(_e3065.x, _e3065.y, unpack2x16float(_e3039.y).x) * _e1994)) * _e3025);
                    let _e3126 = (((((((vec4<f32>(_e2136.x, _e2136.y, _e2136.z, _e2040) + vec4<f32>(_e2277.x, _e2277.y, _e2277.z, _e2181)) + vec4<f32>(_e2419.x, _e2419.y, _e2419.z, _e2323)) + vec4<f32>(_e2560.x, _e2560.y, _e2560.z, _e2464)) + vec4<f32>(_e2701.x, _e2701.y, _e2701.z, _e2605)) + vec4<f32>(_e2841.x, _e2841.y, _e2841.z, _e2745)) + vec4<f32>(_e2981.x, _e2981.y, _e2981.z, _e2885)) + vec4<f32>(_e3121.x, _e3121.y, _e3121.z, _e3025));
                    phi_24151_ = _e1871;
                    if (_e3126.w > 0.00001f) {
                        phi_24151_ = mix(_e1871, ((max(_e3126.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3126.w)) * _e1940.z), vec3(_e1928));
                    }
                    let _e3138 = phi_24151_;
                    phi_24150_ = _e3138;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3140 = phi_24150_;
                    phi_23852_ = _e3140;
                    phi_23851_ = (_e1873 + 1i);
                }
            }
            let _e3143 = local_42;
            phi_23862_ = (_e1792 + ((_e1640 * (_e3143 - _e1864)) * _e1697));
        }
        let _e3149 = phi_23862_;
        let _e3152 = global.member_13[3u];
        phi_23861_ = _e3149;
        if (_e3152 > 0.5f) {
            let _e3155 = global.member_11;
            let _e3160 = global.member_11[3u];
            let _e3162 = global_20;
            let _e3165 = global.member_12;
            let _e3170 = global.member_13;
            let _e3173 = clamp(floor((_e3162.xy * _e3165.xy)), vec2<f32>(0f, 0f), (_e3170.xy - vec2<f32>(1f, 1f)));
            let _e3178 = global.member_12[2u];
            let _e3182 = global.member_12[3u];
            let _e3187 = global.member_13[2u];
            let _e3192 = global.member_13[1u];
            let _e3198 = global.member_13[0u];
            let _e3202 = u32(((((clamp(floor(((log2(max((dot(_e3155.xyz, _e1215) + _e3160), 0.000001f)) * _e3178) + _e3182)), 0f, (_e3187 - 1f)) * _e3192) + _e3173.y) * _e3198) + _e3173.x));
            let _e3209 = global_21.member[(_e3202 >> bitcast<u32>(2i))][(_e3202 & 3u)];
            let _e3210 = (_e3209 & 65535u);
            phi_23863_ = _e3149;
            phi_23859_ = _e3210;
            loop {
                let _e3214 = phi_23863_;
                let _e3216 = phi_23859_;
                local_61 = _e3214;
                if (_e3216 < (_e3210 + (_e3209 >> bitcast<u32>(16i)))) {
                    let _e3219 = (_e3216 / 3u);
                    let _e3226 = global_22.member[(_e3219 >> bitcast<u32>(2i))][(_e3219 & 3u)];
                    let _e3232 = ((_e3226 >> bitcast<u32>(((_e3216 - (_e3219 * 3u)) * 10u))) & 1023u);
                    let _e3235 = global_16.member[_e3232];
                    let _e3237 = (_e3235.xyz - _e1215);
                    let _e3238 = dot(_e3237, _e3237);
                    let _e3240 = (_e3238 * _e3235.w);
                    let _e3243 = clamp((1f - (_e3240 * _e3240)), 0f, 1f);
                    let _e3246 = (_e3237 * inverseSqrt(max(_e3238, 0.00000001f)));
                    let _e3249 = global_18.member[_e3232];
                    let _e3252 = global_19.member[_e3232];
                    let _e3260 = clamp(((dot(-(_e3246), _e3252.xyz) * _e3249.w) + _e3252.w), 0f, 1f);
                    let _e3267 = (_e3249.xyz * ((((_e3243 * _e3243) * _e3260) * _e3260) / max(_e3238, 0.0001f)));
                    phi_24078_ = _e3267;
                    if _e1225 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3271 = global.member_21[2u];
                                let _e3272 = u32(_e3271);
                                if (_e3232 < _e3272) {
                                    let _e3276 = global.member_26[_e3232];
                                    let _e3279 = global.member_15[_e3232];
                                    let _e3288 = (_e3276.z * max((_e3279 * vec4<f32>(_e1215.x, _e1215.y, _e1215.z, 1f)).w, 0f));
                                    let _e3291 = global.member_25[0u];
                                    let _e3297 = global.member_25[1u];
                                    let _e3300 = ((_e1215 + (_e1222 * (_e3288 * _e3291))) + (_e3246 * (_e3288 * _e3297)));
                                    let _e3305 = (_e3279 * vec4<f32>(_e3300.x, _e3300.y, _e3300.z, 1f));
                                    if (_e3305.w <= 0f) {
                                        phi_24027_ = 1f;
                                        break;
                                    }
                                    let _e3310 = (_e3305.xyz / vec3(_e3305.w));
                                    let _e3312 = (_e3310.x < 0f);
                                    phi_10844_ = _e3312;
                                    if !(_e3312) {
                                        phi_10844_ = (_e3310.x > 1f);
                                    }
                                    let _e3316 = phi_10844_;
                                    phi_10851_ = _e3316;
                                    if !(_e3316) {
                                        phi_10851_ = (_e3310.y < 0f);
                                    }
                                    let _e3321 = phi_10851_;
                                    phi_10858_ = _e3321;
                                    if !(_e3321) {
                                        phi_10858_ = (_e3310.y > 1f);
                                    }
                                    let _e3326 = phi_10858_;
                                    phi_10865_ = _e3326;
                                    if !(_e3326) {
                                        phi_10865_ = (_e3310.z > 1f);
                                    }
                                    let _e3331 = phi_10865_;
                                    if _e3331 {
                                        phi_24027_ = 1f;
                                        break;
                                    }
                                    let _e3334 = _e3276.xy;
                                    let _e3336 = global.member_23;
                                    let _e3337 = _e3336.zw;
                                    let _e3339 = global.member_22;
                                    let _e3340 = _e3339.xy;
                                    let _e3341 = (_e3340 * 0.5f);
                                    let _e3343 = (_e3334 + (_e3310.xy * _e3337));
                                    let _e3344 = (_e3334 + _e3341);
                                    let _e3346 = ((_e3334 + _e3337) - _e3341);
                                    let _e3351 = vec4<f32>(_e3344.x, _e3344.y, _e3346.x, _e3346.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3355 = global.member_22[2u];
                                            let _e3356 = i32(_e3355);
                                            if (_e3356 <= 0i) {
                                                let _e3360 = clamp(_e3343, _e3351.xy, _e3351.zw);
                                                let _e3365 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3360.x, _e3360.y, _e3310.z).xy, _e3310.z);
                                                phi_24026_ = _e3365;
                                                break;
                                            }
                                            let _e3367 = ((_e3343 / _e3340) + vec2<f32>(0.5f, 0.5f));
                                            let _e3368 = floor(_e3367);
                                            let _e3369 = (_e3367 - _e3368);
                                            let _e3371 = (_e3356 == 1i);
                                            if _e3371 {
                                                let _e3372 = (_e3369 * 2f);
                                                local_16[0i] = (vec2<f32>(3f, 3f) - _e3372);
                                                local_16[1i] = (vec2<f32>(1f, 1f) + _e3372);
                                                let _e3378 = local_16[0i];
                                                local_17[0i] = (((vec2<f32>(2f, 2f) - _e3369) / _e3378) - vec2<f32>(1f, 1f));
                                                let _e3382 = local_16[1i];
                                                local_17[1i] = ((_e3369 / _e3382) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e3386 = (_e3369 * 3f);
                                                local_16[0i] = (vec2<f32>(4f, 4f) - _e3386);
                                                local_16[1i] = vec2<f32>(7f, 7f);
                                                local_16[2i] = (vec2<f32>(1f, 1f) + _e3386);
                                                let _e3394 = local_16[0i];
                                                local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3369 * 2f)) / _e3394) - vec2<f32>(2f, 2f));
                                                let _e3399 = local_16[1i];
                                                local_17[1i] = ((vec2<f32>(3f, 3f) + _e3369) / _e3399);
                                                let _e3402 = local_16[2i];
                                                local_17[2i] = ((_e3369 / _e3402) + vec2<f32>(2f, 2f));
                                            }
                                            let _e3407 = select(3i, 2i, _e3371);
                                            phi_24019_ = 0f;
                                            phi_24016_ = 0i;
                                            loop {
                                                let _e3409 = phi_24019_;
                                                let _e3411 = phi_24016_;
                                                local_43 = _e3409;
                                                if (_e3411 < _e3407) {
                                                    phi_24025_ = _e3409;
                                                    phi_24022_ = 0i;
                                                    loop {
                                                        let _e3414 = phi_24025_;
                                                        let _e3416 = phi_24022_;
                                                        local_59 = _e3414;
                                                        if (_e3416 < _e3407) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3420 = local_17[_e3416][0u];
                                                            let _e3423 = local_17[_e3411][1u];
                                                            let _e3429 = clamp((_e3340 * ((_e3368 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3420, _e3423))), _e3351.xy, _e3351.zw);
                                                            let _e3432 = local_16[_e3416][0u];
                                                            let _e3435 = local_16[_e3411][1u];
                                                            let _e3441 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3429.x, _e3429.y, _e3310.z).xy, _e3310.z);
                                                            phi_24025_ = (_e3414 + ((_e3432 * _e3435) * _e3441));
                                                            phi_24022_ = (_e3416 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8318 = local_59;
                                                    phi_24019_ = _e8318;
                                                    phi_24016_ = (_e3411 + 1i);
                                                }
                                            }
                                            let _e3447 = local_43;
                                            phi_24026_ = (_e3447 * select(0.0069444445f, 0.0625f, _e3371));
                                            break;
                                        }
                                    }
                                    let _e3450 = phi_24026_;
                                    phi_24027_ = _e3450;
                                    break;
                                }
                                let _e3451 = (_e3232 - _e3272);
                                let _e3454 = global.member_21[3u];
                                if (_e3451 >= u32(_e3454)) {
                                    phi_24027_ = 1f;
                                    break;
                                }
                                let _e3459 = global.member_27[_e3451];
                                let _e3462 = global.member_28[_e3451];
                                let _e3464 = _e3459.xyz;
                                let _e3467 = (_e3459.w * length((_e1215 - _e3464)));
                                let _e3470 = global.member_25[0u];
                                let _e3476 = global.member_25[1u];
                                let _e3480 = (((_e1215 + (_e1222 * (_e3467 * _e3470))) + (_e3246 * (_e3467 * _e3476))) - _e3464);
                                let _e3481 = abs(_e3480);
                                let _e3484 = (_e3481.x >= _e3481.y);
                                phi_10935_ = _e3484;
                                if _e3484 {
                                    phi_10935_ = (_e3481.x >= _e3481.z);
                                }
                                let _e3488 = phi_10935_;
                                if _e3488 {
                                    phi_24003_ = select(1i, 0i, (_e3480.x > 0f));
                                    phi_24001_ = _e3481.x;
                                } else {
                                    let _e3493 = (_e3481.y >= _e3481.z);
                                    if _e3493 {
                                        phi_24004_ = select(3i, 2i, (_e3480.y > 0f));
                                    } else {
                                        phi_24004_ = select(5i, 4i, (_e3480.z > 0f));
                                    }
                                    let _e3501 = phi_24004_;
                                    phi_24003_ = _e3501;
                                    phi_24001_ = select(_e3481.z, _e3481.y, _e3493);
                                }
                                let _e3504 = phi_24003_;
                                let _e3506 = phi_24001_;
                                if (_e3506 <= 0f) {
                                    phi_24027_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3509 = local_18[_e3504];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3512 = local_19[_e3504];
                                let _e3517 = global.member_24[2u];
                                let _e3520 = (vec2<f32>(dot(_e3480, _e3509), dot(_e3480, _e3512)) / vec2((_e3506 * _e3517)));
                                let _e3524 = (_e3462.z + (_e3462.w / _e3506));
                                if (_e3524 > 1f) {
                                    phi_24027_ = 1f;
                                    break;
                                }
                                let _e3539 = global.member_24;
                                let _e3540 = _e3539.xy;
                                let _e3542 = (_e3462.xy + (vec2<f32>(f32((_e3504 - (i32(floor((f32(_e3504) / f32(3i)))) * 3i))), f32((_e3504 / 3i))) * _e3540));
                                let _e3551 = global.member_22;
                                let _e3552 = _e3551.xy;
                                let _e3553 = (_e3552 * 0.5f);
                                let _e3555 = (_e3542 + (vec2<f32>((0.5f + (0.5f * _e3520.x)), (0.5f - (0.5f * _e3520.y))) * _e3540));
                                let _e3556 = (_e3542 + _e3553);
                                let _e3558 = ((_e3542 + _e3540) - _e3553);
                                let _e3563 = vec4<f32>(_e3556.x, _e3556.y, _e3558.x, _e3558.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3567 = global.member_22[2u];
                                        let _e3568 = i32(_e3567);
                                        if (_e3568 <= 0i) {
                                            let _e3572 = clamp(_e3555, _e3563.xy, _e3563.zw);
                                            let _e3577 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3572.x, _e3572.y, _e3524).xy, _e3524);
                                            phi_24015_ = _e3577;
                                            break;
                                        }
                                        let _e3579 = ((_e3555 / _e3552) + vec2<f32>(0.5f, 0.5f));
                                        let _e3580 = floor(_e3579);
                                        let _e3581 = (_e3579 - _e3580);
                                        let _e3583 = (_e3568 == 1i);
                                        if _e3583 {
                                            let _e3584 = (_e3581 * 2f);
                                            local_14[0i] = (vec2<f32>(3f, 3f) - _e3584);
                                            local_14[1i] = (vec2<f32>(1f, 1f) + _e3584);
                                            let _e3590 = local_14[0i];
                                            local_15[0i] = (((vec2<f32>(2f, 2f) - _e3581) / _e3590) - vec2<f32>(1f, 1f));
                                            let _e3594 = local_14[1i];
                                            local_15[1i] = ((_e3581 / _e3594) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e3598 = (_e3581 * 3f);
                                            local_14[0i] = (vec2<f32>(4f, 4f) - _e3598);
                                            local_14[1i] = vec2<f32>(7f, 7f);
                                            local_14[2i] = (vec2<f32>(1f, 1f) + _e3598);
                                            let _e3606 = local_14[0i];
                                            local_15[0i] = (((vec2<f32>(3f, 3f) - (_e3581 * 2f)) / _e3606) - vec2<f32>(2f, 2f));
                                            let _e3611 = local_14[1i];
                                            local_15[1i] = ((vec2<f32>(3f, 3f) + _e3581) / _e3611);
                                            let _e3614 = local_14[2i];
                                            local_15[2i] = ((_e3581 / _e3614) + vec2<f32>(2f, 2f));
                                        }
                                        let _e3619 = select(3i, 2i, _e3583);
                                        phi_24008_ = 0f;
                                        phi_24005_ = 0i;
                                        loop {
                                            let _e3621 = phi_24008_;
                                            let _e3623 = phi_24005_;
                                            local_44 = _e3621;
                                            if (_e3623 < _e3619) {
                                                phi_24014_ = _e3621;
                                                phi_24011_ = 0i;
                                                loop {
                                                    let _e3626 = phi_24014_;
                                                    let _e3628 = phi_24011_;
                                                    local_60 = _e3626;
                                                    if (_e3628 < _e3619) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3632 = local_15[_e3628][0u];
                                                        let _e3635 = local_15[_e3623][1u];
                                                        let _e3641 = clamp((_e3552 * ((_e3580 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3632, _e3635))), _e3563.xy, _e3563.zw);
                                                        let _e3644 = local_14[_e3628][0u];
                                                        let _e3647 = local_14[_e3623][1u];
                                                        let _e3653 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3641.x, _e3641.y, _e3524).xy, _e3524);
                                                        phi_24014_ = (_e3626 + ((_e3644 * _e3647) * _e3653));
                                                        phi_24011_ = (_e3628 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8330 = local_60;
                                                phi_24008_ = _e8330;
                                                phi_24005_ = (_e3623 + 1i);
                                            }
                                        }
                                        let _e3659 = local_44;
                                        phi_24015_ = (_e3659 * select(0.0069444445f, 0.0625f, _e3583));
                                        break;
                                    }
                                }
                                let _e3662 = phi_24015_;
                                phi_24027_ = _e3662;
                                break;
                            }
                        }
                        let _e3664 = phi_24027_;
                        phi_24078_ = (_e3267 * _e3664);
                    }
                    let _e3667 = phi_24078_;
                    let _e3668 = dot(_e1207, _e3246);
                    local_58 = (_e3214 + (((_e1640 * max(_e3668, 0f)) * _e3667) + (_e3667 * ((pow(max(dot(_e1207, normalize((_e3246 + _e1217))), 0f), _e1706) * _e1710) * step(0f, _e3668)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8310 = local_58;
                    phi_23863_ = _e8310;
                    phi_23859_ = (_e3216 + bitcast<u32>(1i));
                }
            }
            let _e8340 = local_61;
            phi_23861_ = _e8340;
        }
        let _e3686 = phi_23861_;
        phi_23860_ = _e3686;
    } else {
        if _e293 {
            phi_23026_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e443.x > 0f) {
                let _e3691 = textureSampleGrad(global_29, global_5, _e441, _e439.xy, _e439.zw);
                phi_23026_ = (_e3691 * _e443.x);
            }
            let _e3694 = phi_23026_;
            phi_23040_ = _e3694;
            if (_e443.y > 0f) {
                let _e3699 = textureSampleGrad(global_29, global_5, _e437, _e435.xy, _e435.zw);
                phi_23040_ = (_e3694 + (_e3699 * _e443.y));
            }
            let _e3703 = phi_23040_;
            phi_23041_ = _e3703;
            if (_e443.z > 0f) {
                let _e3708 = textureSampleGrad(global_29, global_5, _e433, _e431.xy, _e431.zw);
                phi_23041_ = (_e3703 + (_e3708 * _e443.z));
            }
            let _e3712 = phi_23041_;
            phi_23042_ = _e3712;
        } else {
            let _e3713 = textureSample(global_29, global_5, _e289);
            phi_23042_ = _e3713;
        }
        let _e3715 = phi_23042_;
        let _e3718 = global_8.member_4[0u];
        let _e3721 = clamp((_e3718 * _e3715.z), 0f, 1f);
        let _e3724 = global_8.member_4[1u];
        let _e3727 = clamp((_e3724 * _e3715.y), 0.045f, 1f);
        phi_23158_ = _e3721;
        phi_23145_ = _e3727;
        if (_e884 > 0f) {
            phi_23158_ = mix(_e3721, _e882.y, _e884);
            phi_23145_ = mix(_e3727, max(_e882.x, 0.045f), _e884);
        }
        let _e3735 = phi_23158_;
        let _e3737 = phi_23145_;
        let _e3738 = (_e3737 * _e3737);
        let _e3740 = (_e1640 * (1f - _e3735));
        let _e3742 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1640, vec3(_e3735));
        let _e3743 = (_e1198 > 0f);
        phi_23194_ = _e1207;
        if _e3743 {
            let _e3744 = dpdx(_e1215);
            let _e3745 = dpdy(_e1215);
            let _e3746 = cross(_e3744, _e3745);
            phi_23195_ = _e1207;
            if (dot(_e3746, _e3746) > 0.00000000000000000001f) {
                phi_23195_ = normalize(((normalize(_e3746) * select(1f, -1f, (dot(_e3746, _e1217) < 0f))) + (_e1207 - _e888)));
            }
            let _e3758 = phi_23195_;
            phi_23194_ = _e3758;
        }
        let _e3760 = phi_23194_;
        let _e3762 = max(dot(_e3760, _e1217), 0.0001f);
        let _e3765 = dot(_e3760, _e1211);
        let _e3766 = clamp(_e3765, 0f, 1f);
        let _e3768 = clamp(dot(_e3760, _e1219), 0f, 1f);
        let _e3770 = clamp(dot(_e1217, _e1219), 0f, 1f);
        phi_23199_ = _e3762;
        phi_23198_ = _e3770;
        if _e3743 {
            phi_23199_ = max(_e3762, 0.5f);
            phi_23198_ = max(_e3770, 0.5f);
        }
        let _e3774 = phi_23199_;
        let _e3776 = phi_23198_;
        let _e3779 = (vec3<f32>(1f, 1f, 1f) - _e3742);
        let _e3781 = (_e3742 + (_e3779 * pow((1f - _e3776), 5f)));
        let _e3782 = (_e3738 * _e3738);
        let _e3784 = (_e3782 - 1f);
        let _e3786 = (((_e3768 * _e3768) * _e3784) + 1f);
        let _e3791 = (1f - _e3782);
        let _e3794 = sqrt((((_e3774 * _e3774) * _e3791) + _e3782));
        let _e3813 = ((((((vec3<f32>(1f, 1f, 1f) - _e3781) * _e3740) * clamp(dot(_e1207, _e1211), 0f, 1f)) + (((_e3781 * ((_e3782 / ((3.1415927f * _e3786) * _e3786)) * (0.5f / max(((_e3766 * _e3794) + (_e3774 * sqrt((((_e3766 * _e3766) * _e3791) + _e3782)))), 0.00001f)))) * 3.1415927f) * _e3766)) * _e1647) * _e1638);
        phi_23321_ = _e3813;
        if _e3743 {
            phi_23321_ = (_e3813 + (((((_e3740 * _e1647) * _e1638) * _e1198) * clamp(-(_e3765), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1217), _e1211), 0f, 1f), 3f)))));
        }
        let _e3829 = phi_23321_;
        let _e3832 = global.member_29[0u];
        let _e3833 = (_e3832 > 0.5f);
        if _e3833 {
            let _e3838 = textureSample(global_6, global_7, (((vec2<f32>(_e3774, _e3737) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3841 = global.member_29;
            let _e3848 = ((_e3841.z * _e1207.x) - (_e3841.w * _e1207.z));
            let _e3852 = ((_e3841.w * _e1207.x) + (_e3841.z * _e1207.z));
            let _e3856 = (1.092548f * _e3848);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1207.y), (0.488603f * _e3852), (0.488603f * _e3848), (_e3856 * _e1207.y), ((1.092548f * _e1207.y) * _e3852), (0.315392f * (((3f * _e3852) * _e3852) - 1f)), (_e3856 * _e3852), (0.546274f * ((_e3848 * _e3848) - (_e1207.y * _e1207.y))));
            phi_23225_ = vec3<f32>(0f, 0f, 0f);
            phi_23224_ = 0i;
            loop {
                let _e3871 = phi_23225_;
                let _e3873 = phi_23224_;
                local_45 = _e3871;
                if (_e3873 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3877 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e3873, 0i)), 0i);
                    let _e3880 = local_13[_e3873];
                    phi_23225_ = (_e3871 + (_e3877.xyz * _e3880));
                    phi_23224_ = (_e3873 + 1i);
                }
            }
            let _e3885 = local_45;
            let _e3889 = global.member_29[1u];
            let _e3892 = reflect(-(_e1217), _e3760);
            let _e3909 = vec2<f32>(((atan2(((_e3841.z * _e3892.x) - (_e3841.w * _e3892.z)), -(((_e3841.w * _e3892.x) + (_e3841.z * _e3892.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3892.y, -1f, 1f)) * 0.31830987f));
            let _e3910 = (_e3737 * 5f);
            let _e3912 = min(i32(_e3910), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3914 = local_11[_e3912];
            let _e3918 = ((_e3909 * vec2<f32>(_e3914.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3919 = floor(_e3918);
            let _e3920 = (_e3918 - _e3919);
            let _e3922 = i32(_e3919.x);
            let _e3924 = i32(_e3919.y);
            phi_23228_ = _e3922;
            if (_e3922 < 0i) {
                phi_23228_ = (_e3922 + _e3914.z);
            }
            let _e3929 = phi_23228_;
            phi_23229_ = _e3929;
            if (_e3929 >= _e3914.z) {
                phi_23229_ = (_e3929 - _e3914.z);
            }
            let _e3934 = phi_23229_;
            let _e3935 = (_e3934 + 1i);
            let _e3937 = select(_e3935, 0i, (_e3935 == _e3914.z));
            let _e3941 = min((_e3924 + 1i), (_e3914.w - 1i));
            let _e3942 = max(_e3924, 0i);
            let _e3943 = _e3914.xy;
            let _e3946 = textureLoad(global_4, (_e3943 + vec2<i32>(_e3934, _e3942)), 0i);
            let _e3950 = textureLoad(global_4, (_e3943 + vec2<i32>(_e3937, _e3942)), 0i);
            let _e3954 = textureLoad(global_4, (_e3943 + vec2<i32>(_e3934, _e3941)), 0i);
            let _e3958 = textureLoad(global_4, (_e3943 + vec2<i32>(_e3937, _e3941)), 0i);
            let _e3961 = vec3(_e3920.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3969 = local_12[(_e3912 + 1i)];
            let _e3973 = ((_e3909 * vec2<f32>(_e3969.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3974 = floor(_e3973);
            let _e3975 = (_e3973 - _e3974);
            let _e3977 = i32(_e3974.x);
            let _e3979 = i32(_e3974.y);
            phi_23235_ = _e3977;
            if (_e3977 < 0i) {
                phi_23235_ = (_e3977 + _e3969.z);
            }
            let _e3984 = phi_23235_;
            phi_23236_ = _e3984;
            if (_e3984 >= _e3969.z) {
                phi_23236_ = (_e3984 - _e3969.z);
            }
            let _e3989 = phi_23236_;
            let _e3990 = (_e3989 + 1i);
            let _e3992 = select(_e3990, 0i, (_e3990 == _e3969.z));
            let _e3996 = min((_e3979 + 1i), (_e3969.w - 1i));
            let _e3997 = max(_e3979, 0i);
            let _e3998 = _e3969.xy;
            let _e4001 = textureLoad(global_4, (_e3998 + vec2<i32>(_e3989, _e3997)), 0i);
            let _e4005 = textureLoad(global_4, (_e3998 + vec2<i32>(_e3992, _e3997)), 0i);
            let _e4009 = textureLoad(global_4, (_e3998 + vec2<i32>(_e3989, _e3996)), 0i);
            let _e4013 = textureLoad(global_4, (_e3998 + vec2<i32>(_e3992, _e3996)), 0i);
            let _e4016 = vec3(_e3975.x);
            phi_23279_ = (max(_e3885, vec3<f32>(0f, 0f, 0f)) * _e3889);
            phi_23267_ = _e3838.xy;
            phi_23243_ = (mix(mix(mix(_e3946.xyz, _e3950.xyz, _e3961), mix(_e3954.xyz, _e3958.xyz, _e3961), vec3(_e3920.y)), mix(mix(_e4001.xyz, _e4005.xyz, _e4016), mix(_e4009.xyz, _e4013.xyz, _e4016), vec3(_e3975.y)), vec3((_e3910 - f32(_e3912)))) * _e3889);
        } else {
            let _e4028 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e3737) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4041 = global.member_9;
            let _e4042 = _e4041.xyz;
            let _e4044 = global.member_8;
            let _e4045 = _e4044.xyz;
            let _e4053 = global.member_8[3u];
            let _e4054 = (mix(_e4042, _e4045, vec3(((_e1207.y * 0.5f) + 0.5f))) * _e4053);
            phi_23279_ = _e4054;
            phi_23267_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4028.x * _e4028.x), exp2((-9.28f * _e3774))) * _e4028.x) + _e4028.y)) + _e4028.zw);
            phi_23243_ = mix((mix(_e4042, _e4045, vec3(((reflect(-(_e1217), _e3760).y * 0.5f) + 0.5f))) * _e4053), _e4054, vec3(_e3737));
        }
        let _e4066 = phi_23279_;
        let _e4068 = phi_23267_;
        let _e4070 = phi_23243_;
        phi_4730_ = _e1651;
        if _e1651 {
            let _e4073 = global.member_33[2u];
            phi_4730_ = (_e4073 > 0.5f);
        }
        let _e4076 = phi_4730_;
        phi_23288_ = _e4070;
        if _e4076 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4079 = global.member_31;
                    let _e4080 = _e4079.xyz;
                    let _e4083 = global.member_33[0u];
                    let _e4088 = global.member_31[3u];
                    let _e4097 = global.member_32[1u];
                    let _e4103 = global.member_32[0u];
                    let _e4106 = (((_e4103 * (1f - smoothstep((_e4083 * 0.5f), _e4083, abs((dot(_e4080, _e1215) - _e4088))))) * smoothstep(0.5f, 0.9f, dot(_e1222, _e4080))) * (1f - smoothstep((_e4097 * 0.5f), _e4097, _e3737)));
                    if (_e4106 <= 0f) {
                        phi_23264_ = _e4070;
                        break;
                    }
                    let _e4113 = global.member_32[3u];
                    let _e4115 = (_e1215 + ((_e1207 - (_e4080 * dot(_e1207, _e4080))) * _e4113));
                    let _e4117 = global.member_30;
                    let _e4122 = (_e4117 * vec4<f32>(_e4115.x, _e4115.y, _e4115.z, 1f));
                    let _e4134 = global.member_32[2u];
                    phi_23263_ = 0f;
                    phi_23262_ = vec3<f32>(0f, 0f, 0f);
                    phi_23261_ = 0i;
                    loop {
                        let _e4137 = phi_23263_;
                        let _e4139 = phi_23262_;
                        let _e4141 = phi_23261_;
                        local_46 = _e4139;
                        local_47 = _e4137;
                        if (_e4141 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4143 = f32(_e4141);
                            let _e4148 = (_e4143 * 2.3999631f);
                            let _e4152 = global.member_33[1u];
                            let _e4157 = ((((vec2<f32>(_e4122.x, -(_e4122.y)) / vec2(_e4122.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4148) * _e4152), sin(_e4148)) * (sqrt(((_e4143 + 0.5f) * 0.083333336f)) * (_e4134 * _e3737))));
                            let _e4159 = min(_e4157, (vec2<f32>(1f, 1f) - _e4157));
                            let _e4163 = smoothstep(0f, 0.04f, min(_e4159.x, _e4159.y));
                            let _e4165 = textureSampleLevel(global_23, global_5, clamp(_e4157, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4166 = _e4165.xyz;
                            phi_23263_ = (_e4137 + (_e4165.w * _e4163));
                            phi_23262_ = (_e4139 + ((_e4166 / (vec3<f32>(1f, 1f, 1f) - min(_e4166, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4163));
                            phi_23261_ = (_e4141 + 1i);
                        }
                    }
                    let _e4177 = local_46;
                    let _e4180 = local_47;
                    phi_23264_ = mix(_e4070, ((_e4177 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4070 * (1f - (_e4180 * 0.083333336f)))), vec3(_e4106));
                    break;
                }
            }
            let _e4188 = phi_23264_;
            phi_23288_ = _e4188;
        }
        let _e4190 = phi_23288_;
        let _e4195 = ((_e3742 * _e4068.x) + vec3(_e4068.y));
        let _e4197 = ((vec3<f32>(1f, 1f, 1f) - _e4195) * _e3740);
        let _e4202 = (_e3829 + (((_e4197 * _e4066) + (_e4195 * _e4190)) * _e1697));
        let _e4205 = global.member_34[0u];
        let _e4208 = global.member_34[1u];
        phi_23794_ = _e4202;
        if ((_e4205 + _e4208) > 0.5f) {
            if (_e4208 > 0.5f) {
                phi_23328_ = _e4066;
                phi_23327_ = 0i;
                loop {
                    let _e4215 = phi_23328_;
                    let _e4217 = phi_23327_;
                    local_62 = _e4215;
                    if (_e4217 < i32(_e4208)) {
                        let _e4220 = (8i * (i32(_e4205) + _e4217));
                        let _e4224 = global_3.member[(_e4220 + 3i)];
                        let _e4225 = bitcast<vec4<f32>>(_e4224);
                        let _e4228 = global_3.member[_e4220];
                        let _e4229 = bitcast<vec4<f32>>(_e4228);
                        let _e4233 = global_3.member[(_e4220 + 1i)];
                        let _e4234 = bitcast<vec4<f32>>(_e4233);
                        let _e4238 = global_3.member[(_e4220 + 2i)];
                        let _e4239 = bitcast<vec4<f32>>(_e4238);
                        let _e4240 = _e4229.xyz;
                        let _e4244 = _e4234.xyz;
                        let _e4248 = _e4239.xyz;
                        let _e4252 = vec3<f32>((dot(_e4240, _e1215) + _e4229.w), (dot(_e4244, _e1215) + _e4234.w), (dot(_e4248, _e1215) + _e4239.w));
                        let _e4253 = _e4225.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4257 = (_e4253 - abs(_e4252));
                                let _e4262 = min(_e4257.x, min(_e4257.y, _e4257.z));
                                if (_e4262 <= 0f) {
                                    phi_23828_ = 0f;
                                    break;
                                }
                                if (_e4225.w <= 0f) {
                                    phi_23828_ = 1f;
                                    break;
                                }
                                let _e4266 = min((_e4262 / _e4225.w), 1f);
                                phi_23828_ = ((_e4266 * _e4266) * (3f - (2f * _e4266)));
                                break;
                            }
                        }
                        let _e4272 = phi_23828_;
                        if (_e4272 <= 0f) {
                            phi_24120_ = _e4215;
                            continue;
                        }
                        let _e4277 = global_3.member[(_e4220 + 4i)];
                        let _e4279 = bitcast<vec4<f32>>(_e4277).xyz;
                        let _e4283 = global_3.member[(_e4220 + 5i)];
                        let _e4284 = bitcast<vec4<f32>>(_e4283);
                        let _e4289 = global_3.member[(_e4220 + 6i)][0u];
                        let _e4290 = bitcast<i32>(_e4289);
                        let _e4291 = dot(_e4240, _e1207);
                        let _e4292 = dot(_e4244, _e1207);
                        let _e4293 = dot(_e4248, _e1207);
                        let _e4294 = vec3<f32>(_e4291, _e4292, _e4293);
                        let _e4300 = ((_e1215 + (_e1207 * _e4284.x)) + (_e1217 * _e4284.y));
                        let _e4315 = clamp(((((vec3<f32>((dot(_e4240, _e4300) + _e4229.w), (dot(_e4244, _e4300) + _e4234.w), (dot(_e4248, _e4300) + _e4239.w)) + _e4253) / max((_e4253 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4279) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4279 - vec3<f32>(1f, 1f, 1f)));
                        let _e4316 = vec3<i32>(_e4279);
                        let _e4320 = min(vec3<i32>(_e4315), max((_e4316 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4322 = (_e4315 - vec3<f32>(_e4320));
                        let _e4323 = (0.488603f * _e4292);
                        let _e4324 = (0.488603f * _e4293);
                        let _e4325 = (0.488603f * _e4291);
                        let _e4326 = (1.092548f * _e4291);
                        let _e4327 = (_e4326 * _e4292);
                        let _e4329 = ((1.092548f * _e4292) * _e4293);
                        let _e4333 = (0.315392f * (((3f * _e4293) * _e4293) - 1f));
                        let _e4334 = (_e4326 * _e4293);
                        let _e4338 = (0.546274f * ((_e4291 * _e4291) - (_e4292 * _e4292)));
                        let _e4339 = (_e4316 - vec3<i32>(1i, 1i, 1i));
                        let _e4340 = min(_e4320, _e4339);
                        let _e4351 = (_e4290 + ((_e4340.x + (_e4316.x * (_e4340.y + (_e4316.y * _e4340.z)))) * 4i));
                        let _e4352 = (vec3<f32>(1f, 1f, 1f) - _e4322);
                        let _e4359 = ((((((vec3<f32>(_e4340) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4279) * _e4253) * 2f) - _e4253) - _e4252);
                        let _e4365 = (dot((_e4359 * inverseSqrt(max(dot(_e4359, _e4359), 0.0000000001f))), _e4294) + 1f);
                        let _e4368 = (_e4352.x * _e4352.y);
                        let _e4375 = (_e4351 + 3i);
                        let _e4379 = global_3.member[_e4375][1u];
                        let _e4384 = (((_e4368 * _e4352.z) * ((0.25f * (_e4365 * _e4365)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4379).y > 0.5f)));
                        let _e4387 = global_3.member[_e4351];
                        let _e4391 = global_3.member[(_e4351 + 1i)];
                        let _e4395 = global_3.member[(_e4351 + 2i)];
                        let _e4398 = global_3.member[_e4375];
                        let _e4400 = unpack2x16float(_e4387.x);
                        let _e4402 = unpack2x16float(_e4387.y);
                        let _e4404 = unpack2x16float(_e4387.z);
                        let _e4406 = unpack2x16float(_e4387.w);
                        let _e4408 = unpack2x16float(_e4391.x);
                        let _e4410 = unpack2x16float(_e4391.y);
                        let _e4412 = unpack2x16float(_e4391.z);
                        let _e4414 = unpack2x16float(_e4391.w);
                        let _e4416 = unpack2x16float(_e4395.x);
                        let _e4418 = unpack2x16float(_e4395.y);
                        let _e4420 = unpack2x16float(_e4395.z);
                        let _e4422 = unpack2x16float(_e4395.w);
                        let _e4424 = unpack2x16float(_e4398.x);
                        let _e4480 = ((((((((((vec3<f32>(_e4400.x, _e4400.y, _e4402.x) * 0.282095f) + (vec3<f32>(_e4402.y, _e4404.x, _e4404.y) * _e4323)) + (vec3<f32>(_e4406.x, _e4406.y, _e4408.x) * _e4324)) + (vec3<f32>(_e4408.y, _e4410.x, _e4410.y) * _e4325)) + (vec3<f32>(_e4412.x, _e4412.y, _e4414.x) * _e4327)) + (vec3<f32>(_e4414.y, _e4416.x, _e4416.y) * _e4329)) + (vec3<f32>(_e4418.x, _e4418.y, _e4420.x) * _e4333)) + (vec3<f32>(_e4420.y, _e4422.x, _e4422.y) * _e4334)) + (vec3<f32>(_e4424.x, _e4424.y, unpack2x16float(_e4398.y).x) * _e4338)) * _e4384);
                        let _e4486 = min((_e4320 + vec3<i32>(1i, 0i, 0i)), _e4339);
                        let _e4495 = (_e4290 + ((_e4486.x + (_e4316.x * (_e4486.y + (_e4316.y * _e4486.z)))) * 4i));
                        let _e4502 = ((((((vec3<f32>(_e4486) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4279) * _e4253) * 2f) - _e4253) - _e4252);
                        let _e4508 = (dot((_e4502 * inverseSqrt(max(dot(_e4502, _e4502), 0.0000000001f))), _e4294) + 1f);
                        let _e4510 = (_e4322.x * _e4352.y);
                        let _e4516 = (_e4495 + 3i);
                        let _e4520 = global_3.member[_e4516][1u];
                        let _e4525 = (((_e4510 * _e4352.z) * ((0.25f * (_e4508 * _e4508)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4520).y > 0.5f)));
                        let _e4528 = global_3.member[_e4495];
                        let _e4532 = global_3.member[(_e4495 + 1i)];
                        let _e4536 = global_3.member[(_e4495 + 2i)];
                        let _e4539 = global_3.member[_e4516];
                        let _e4541 = unpack2x16float(_e4528.x);
                        let _e4543 = unpack2x16float(_e4528.y);
                        let _e4545 = unpack2x16float(_e4528.z);
                        let _e4547 = unpack2x16float(_e4528.w);
                        let _e4549 = unpack2x16float(_e4532.x);
                        let _e4551 = unpack2x16float(_e4532.y);
                        let _e4553 = unpack2x16float(_e4532.z);
                        let _e4555 = unpack2x16float(_e4532.w);
                        let _e4557 = unpack2x16float(_e4536.x);
                        let _e4559 = unpack2x16float(_e4536.y);
                        let _e4561 = unpack2x16float(_e4536.z);
                        let _e4563 = unpack2x16float(_e4536.w);
                        let _e4565 = unpack2x16float(_e4539.x);
                        let _e4621 = ((((((((((vec3<f32>(_e4541.x, _e4541.y, _e4543.x) * 0.282095f) + (vec3<f32>(_e4543.y, _e4545.x, _e4545.y) * _e4323)) + (vec3<f32>(_e4547.x, _e4547.y, _e4549.x) * _e4324)) + (vec3<f32>(_e4549.y, _e4551.x, _e4551.y) * _e4325)) + (vec3<f32>(_e4553.x, _e4553.y, _e4555.x) * _e4327)) + (vec3<f32>(_e4555.y, _e4557.x, _e4557.y) * _e4329)) + (vec3<f32>(_e4559.x, _e4559.y, _e4561.x) * _e4333)) + (vec3<f32>(_e4561.y, _e4563.x, _e4563.y) * _e4334)) + (vec3<f32>(_e4565.x, _e4565.y, unpack2x16float(_e4539.y).x) * _e4338)) * _e4525);
                        let _e4628 = min((_e4320 + vec3<i32>(0i, 1i, 0i)), _e4339);
                        let _e4637 = (_e4290 + ((_e4628.x + (_e4316.x * (_e4628.y + (_e4316.y * _e4628.z)))) * 4i));
                        let _e4644 = ((((((vec3<f32>(_e4628) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4279) * _e4253) * 2f) - _e4253) - _e4252);
                        let _e4650 = (dot((_e4644 * inverseSqrt(max(dot(_e4644, _e4644), 0.0000000001f))), _e4294) + 1f);
                        let _e4652 = (_e4352.x * _e4322.y);
                        let _e4658 = (_e4637 + 3i);
                        let _e4662 = global_3.member[_e4658][1u];
                        let _e4667 = (((_e4652 * _e4352.z) * ((0.25f * (_e4650 * _e4650)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4662).y > 0.5f)));
                        let _e4670 = global_3.member[_e4637];
                        let _e4674 = global_3.member[(_e4637 + 1i)];
                        let _e4678 = global_3.member[(_e4637 + 2i)];
                        let _e4681 = global_3.member[_e4658];
                        let _e4683 = unpack2x16float(_e4670.x);
                        let _e4685 = unpack2x16float(_e4670.y);
                        let _e4687 = unpack2x16float(_e4670.z);
                        let _e4689 = unpack2x16float(_e4670.w);
                        let _e4691 = unpack2x16float(_e4674.x);
                        let _e4693 = unpack2x16float(_e4674.y);
                        let _e4695 = unpack2x16float(_e4674.z);
                        let _e4697 = unpack2x16float(_e4674.w);
                        let _e4699 = unpack2x16float(_e4678.x);
                        let _e4701 = unpack2x16float(_e4678.y);
                        let _e4703 = unpack2x16float(_e4678.z);
                        let _e4705 = unpack2x16float(_e4678.w);
                        let _e4707 = unpack2x16float(_e4681.x);
                        let _e4763 = ((((((((((vec3<f32>(_e4683.x, _e4683.y, _e4685.x) * 0.282095f) + (vec3<f32>(_e4685.y, _e4687.x, _e4687.y) * _e4323)) + (vec3<f32>(_e4689.x, _e4689.y, _e4691.x) * _e4324)) + (vec3<f32>(_e4691.y, _e4693.x, _e4693.y) * _e4325)) + (vec3<f32>(_e4695.x, _e4695.y, _e4697.x) * _e4327)) + (vec3<f32>(_e4697.y, _e4699.x, _e4699.y) * _e4329)) + (vec3<f32>(_e4701.x, _e4701.y, _e4703.x) * _e4333)) + (vec3<f32>(_e4703.y, _e4705.x, _e4705.y) * _e4334)) + (vec3<f32>(_e4707.x, _e4707.y, unpack2x16float(_e4681.y).x) * _e4338)) * _e4667);
                        let _e4770 = min((_e4320 + vec3<i32>(1i, 1i, 0i)), _e4339);
                        let _e4779 = (_e4290 + ((_e4770.x + (_e4316.x * (_e4770.y + (_e4316.y * _e4770.z)))) * 4i));
                        let _e4786 = ((((((vec3<f32>(_e4770) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4279) * _e4253) * 2f) - _e4253) - _e4252);
                        let _e4792 = (dot((_e4786 * inverseSqrt(max(dot(_e4786, _e4786), 0.0000000001f))), _e4294) + 1f);
                        let _e4793 = (_e4322.x * _e4322.y);
                        let _e4799 = (_e4779 + 3i);
                        let _e4803 = global_3.member[_e4799][1u];
                        let _e4808 = (((_e4793 * _e4352.z) * ((0.25f * (_e4792 * _e4792)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4803).y > 0.5f)));
                        let _e4811 = global_3.member[_e4779];
                        let _e4815 = global_3.member[(_e4779 + 1i)];
                        let _e4819 = global_3.member[(_e4779 + 2i)];
                        let _e4822 = global_3.member[_e4799];
                        let _e4824 = unpack2x16float(_e4811.x);
                        let _e4826 = unpack2x16float(_e4811.y);
                        let _e4828 = unpack2x16float(_e4811.z);
                        let _e4830 = unpack2x16float(_e4811.w);
                        let _e4832 = unpack2x16float(_e4815.x);
                        let _e4834 = unpack2x16float(_e4815.y);
                        let _e4836 = unpack2x16float(_e4815.z);
                        let _e4838 = unpack2x16float(_e4815.w);
                        let _e4840 = unpack2x16float(_e4819.x);
                        let _e4842 = unpack2x16float(_e4819.y);
                        let _e4844 = unpack2x16float(_e4819.z);
                        let _e4846 = unpack2x16float(_e4819.w);
                        let _e4848 = unpack2x16float(_e4822.x);
                        let _e4904 = ((((((((((vec3<f32>(_e4824.x, _e4824.y, _e4826.x) * 0.282095f) + (vec3<f32>(_e4826.y, _e4828.x, _e4828.y) * _e4323)) + (vec3<f32>(_e4830.x, _e4830.y, _e4832.x) * _e4324)) + (vec3<f32>(_e4832.y, _e4834.x, _e4834.y) * _e4325)) + (vec3<f32>(_e4836.x, _e4836.y, _e4838.x) * _e4327)) + (vec3<f32>(_e4838.y, _e4840.x, _e4840.y) * _e4329)) + (vec3<f32>(_e4842.x, _e4842.y, _e4844.x) * _e4333)) + (vec3<f32>(_e4844.y, _e4846.x, _e4846.y) * _e4334)) + (vec3<f32>(_e4848.x, _e4848.y, unpack2x16float(_e4822.y).x) * _e4338)) * _e4808);
                        let _e4911 = min((_e4320 + vec3<i32>(0i, 0i, 1i)), _e4339);
                        let _e4920 = (_e4290 + ((_e4911.x + (_e4316.x * (_e4911.y + (_e4316.y * _e4911.z)))) * 4i));
                        let _e4927 = ((((((vec3<f32>(_e4911) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4279) * _e4253) * 2f) - _e4253) - _e4252);
                        let _e4933 = (dot((_e4927 * inverseSqrt(max(dot(_e4927, _e4927), 0.0000000001f))), _e4294) + 1f);
                        let _e4940 = (_e4920 + 3i);
                        let _e4944 = global_3.member[_e4940][1u];
                        let _e4949 = (((_e4368 * _e4322.z) * ((0.25f * (_e4933 * _e4933)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4944).y > 0.5f)));
                        let _e4952 = global_3.member[_e4920];
                        let _e4956 = global_3.member[(_e4920 + 1i)];
                        let _e4960 = global_3.member[(_e4920 + 2i)];
                        let _e4963 = global_3.member[_e4940];
                        let _e4965 = unpack2x16float(_e4952.x);
                        let _e4967 = unpack2x16float(_e4952.y);
                        let _e4969 = unpack2x16float(_e4952.z);
                        let _e4971 = unpack2x16float(_e4952.w);
                        let _e4973 = unpack2x16float(_e4956.x);
                        let _e4975 = unpack2x16float(_e4956.y);
                        let _e4977 = unpack2x16float(_e4956.z);
                        let _e4979 = unpack2x16float(_e4956.w);
                        let _e4981 = unpack2x16float(_e4960.x);
                        let _e4983 = unpack2x16float(_e4960.y);
                        let _e4985 = unpack2x16float(_e4960.z);
                        let _e4987 = unpack2x16float(_e4960.w);
                        let _e4989 = unpack2x16float(_e4963.x);
                        let _e5045 = ((((((((((vec3<f32>(_e4965.x, _e4965.y, _e4967.x) * 0.282095f) + (vec3<f32>(_e4967.y, _e4969.x, _e4969.y) * _e4323)) + (vec3<f32>(_e4971.x, _e4971.y, _e4973.x) * _e4324)) + (vec3<f32>(_e4973.y, _e4975.x, _e4975.y) * _e4325)) + (vec3<f32>(_e4977.x, _e4977.y, _e4979.x) * _e4327)) + (vec3<f32>(_e4979.y, _e4981.x, _e4981.y) * _e4329)) + (vec3<f32>(_e4983.x, _e4983.y, _e4985.x) * _e4333)) + (vec3<f32>(_e4985.y, _e4987.x, _e4987.y) * _e4334)) + (vec3<f32>(_e4989.x, _e4989.y, unpack2x16float(_e4963.y).x) * _e4338)) * _e4949);
                        let _e5052 = min((_e4320 + vec3<i32>(1i, 0i, 1i)), _e4339);
                        let _e5061 = (_e4290 + ((_e5052.x + (_e4316.x * (_e5052.y + (_e4316.y * _e5052.z)))) * 4i));
                        let _e5068 = ((((((vec3<f32>(_e5052) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4279) * _e4253) * 2f) - _e4253) - _e4252);
                        let _e5074 = (dot((_e5068 * inverseSqrt(max(dot(_e5068, _e5068), 0.0000000001f))), _e4294) + 1f);
                        let _e5080 = (_e5061 + 3i);
                        let _e5084 = global_3.member[_e5080][1u];
                        let _e5089 = (((_e4510 * _e4322.z) * ((0.25f * (_e5074 * _e5074)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5084).y > 0.5f)));
                        let _e5092 = global_3.member[_e5061];
                        let _e5096 = global_3.member[(_e5061 + 1i)];
                        let _e5100 = global_3.member[(_e5061 + 2i)];
                        let _e5103 = global_3.member[_e5080];
                        let _e5105 = unpack2x16float(_e5092.x);
                        let _e5107 = unpack2x16float(_e5092.y);
                        let _e5109 = unpack2x16float(_e5092.z);
                        let _e5111 = unpack2x16float(_e5092.w);
                        let _e5113 = unpack2x16float(_e5096.x);
                        let _e5115 = unpack2x16float(_e5096.y);
                        let _e5117 = unpack2x16float(_e5096.z);
                        let _e5119 = unpack2x16float(_e5096.w);
                        let _e5121 = unpack2x16float(_e5100.x);
                        let _e5123 = unpack2x16float(_e5100.y);
                        let _e5125 = unpack2x16float(_e5100.z);
                        let _e5127 = unpack2x16float(_e5100.w);
                        let _e5129 = unpack2x16float(_e5103.x);
                        let _e5185 = ((((((((((vec3<f32>(_e5105.x, _e5105.y, _e5107.x) * 0.282095f) + (vec3<f32>(_e5107.y, _e5109.x, _e5109.y) * _e4323)) + (vec3<f32>(_e5111.x, _e5111.y, _e5113.x) * _e4324)) + (vec3<f32>(_e5113.y, _e5115.x, _e5115.y) * _e4325)) + (vec3<f32>(_e5117.x, _e5117.y, _e5119.x) * _e4327)) + (vec3<f32>(_e5119.y, _e5121.x, _e5121.y) * _e4329)) + (vec3<f32>(_e5123.x, _e5123.y, _e5125.x) * _e4333)) + (vec3<f32>(_e5125.y, _e5127.x, _e5127.y) * _e4334)) + (vec3<f32>(_e5129.x, _e5129.y, unpack2x16float(_e5103.y).x) * _e4338)) * _e5089);
                        let _e5192 = min((_e4320 + vec3<i32>(0i, 1i, 1i)), _e4339);
                        let _e5201 = (_e4290 + ((_e5192.x + (_e4316.x * (_e5192.y + (_e4316.y * _e5192.z)))) * 4i));
                        let _e5208 = ((((((vec3<f32>(_e5192) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4279) * _e4253) * 2f) - _e4253) - _e4252);
                        let _e5214 = (dot((_e5208 * inverseSqrt(max(dot(_e5208, _e5208), 0.0000000001f))), _e4294) + 1f);
                        let _e5220 = (_e5201 + 3i);
                        let _e5224 = global_3.member[_e5220][1u];
                        let _e5229 = (((_e4652 * _e4322.z) * ((0.25f * (_e5214 * _e5214)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5224).y > 0.5f)));
                        let _e5232 = global_3.member[_e5201];
                        let _e5236 = global_3.member[(_e5201 + 1i)];
                        let _e5240 = global_3.member[(_e5201 + 2i)];
                        let _e5243 = global_3.member[_e5220];
                        let _e5245 = unpack2x16float(_e5232.x);
                        let _e5247 = unpack2x16float(_e5232.y);
                        let _e5249 = unpack2x16float(_e5232.z);
                        let _e5251 = unpack2x16float(_e5232.w);
                        let _e5253 = unpack2x16float(_e5236.x);
                        let _e5255 = unpack2x16float(_e5236.y);
                        let _e5257 = unpack2x16float(_e5236.z);
                        let _e5259 = unpack2x16float(_e5236.w);
                        let _e5261 = unpack2x16float(_e5240.x);
                        let _e5263 = unpack2x16float(_e5240.y);
                        let _e5265 = unpack2x16float(_e5240.z);
                        let _e5267 = unpack2x16float(_e5240.w);
                        let _e5269 = unpack2x16float(_e5243.x);
                        let _e5325 = ((((((((((vec3<f32>(_e5245.x, _e5245.y, _e5247.x) * 0.282095f) + (vec3<f32>(_e5247.y, _e5249.x, _e5249.y) * _e4323)) + (vec3<f32>(_e5251.x, _e5251.y, _e5253.x) * _e4324)) + (vec3<f32>(_e5253.y, _e5255.x, _e5255.y) * _e4325)) + (vec3<f32>(_e5257.x, _e5257.y, _e5259.x) * _e4327)) + (vec3<f32>(_e5259.y, _e5261.x, _e5261.y) * _e4329)) + (vec3<f32>(_e5263.x, _e5263.y, _e5265.x) * _e4333)) + (vec3<f32>(_e5265.y, _e5267.x, _e5267.y) * _e4334)) + (vec3<f32>(_e5269.x, _e5269.y, unpack2x16float(_e5243.y).x) * _e4338)) * _e5229);
                        let _e5332 = min((_e4320 + vec3<i32>(1i, 1i, 1i)), _e4339);
                        let _e5341 = (_e4290 + ((_e5332.x + (_e4316.x * (_e5332.y + (_e4316.y * _e5332.z)))) * 4i));
                        let _e5348 = ((((((vec3<f32>(_e5332) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4279) * _e4253) * 2f) - _e4253) - _e4252);
                        let _e5354 = (dot((_e5348 * inverseSqrt(max(dot(_e5348, _e5348), 0.0000000001f))), _e4294) + 1f);
                        let _e5360 = (_e5341 + 3i);
                        let _e5364 = global_3.member[_e5360][1u];
                        let _e5369 = (((_e4793 * _e4322.z) * ((0.25f * (_e5354 * _e5354)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5364).y > 0.5f)));
                        let _e5372 = global_3.member[_e5341];
                        let _e5376 = global_3.member[(_e5341 + 1i)];
                        let _e5380 = global_3.member[(_e5341 + 2i)];
                        let _e5383 = global_3.member[_e5360];
                        let _e5385 = unpack2x16float(_e5372.x);
                        let _e5387 = unpack2x16float(_e5372.y);
                        let _e5389 = unpack2x16float(_e5372.z);
                        let _e5391 = unpack2x16float(_e5372.w);
                        let _e5393 = unpack2x16float(_e5376.x);
                        let _e5395 = unpack2x16float(_e5376.y);
                        let _e5397 = unpack2x16float(_e5376.z);
                        let _e5399 = unpack2x16float(_e5376.w);
                        let _e5401 = unpack2x16float(_e5380.x);
                        let _e5403 = unpack2x16float(_e5380.y);
                        let _e5405 = unpack2x16float(_e5380.z);
                        let _e5407 = unpack2x16float(_e5380.w);
                        let _e5409 = unpack2x16float(_e5383.x);
                        let _e5465 = ((((((((((vec3<f32>(_e5385.x, _e5385.y, _e5387.x) * 0.282095f) + (vec3<f32>(_e5387.y, _e5389.x, _e5389.y) * _e4323)) + (vec3<f32>(_e5391.x, _e5391.y, _e5393.x) * _e4324)) + (vec3<f32>(_e5393.y, _e5395.x, _e5395.y) * _e4325)) + (vec3<f32>(_e5397.x, _e5397.y, _e5399.x) * _e4327)) + (vec3<f32>(_e5399.y, _e5401.x, _e5401.y) * _e4329)) + (vec3<f32>(_e5403.x, _e5403.y, _e5405.x) * _e4333)) + (vec3<f32>(_e5405.y, _e5407.x, _e5407.y) * _e4334)) + (vec3<f32>(_e5409.x, _e5409.y, unpack2x16float(_e5383.y).x) * _e4338)) * _e5369);
                        let _e5470 = (((((((vec4<f32>(_e4480.x, _e4480.y, _e4480.z, _e4384) + vec4<f32>(_e4621.x, _e4621.y, _e4621.z, _e4525)) + vec4<f32>(_e4763.x, _e4763.y, _e4763.z, _e4667)) + vec4<f32>(_e4904.x, _e4904.y, _e4904.z, _e4808)) + vec4<f32>(_e5045.x, _e5045.y, _e5045.z, _e4949)) + vec4<f32>(_e5185.x, _e5185.y, _e5185.z, _e5089)) + vec4<f32>(_e5325.x, _e5325.y, _e5325.z, _e5229)) + vec4<f32>(_e5465.x, _e5465.y, _e5465.z, _e5369));
                        phi_24121_ = _e4215;
                        if (_e5470.w > 0.00001f) {
                            phi_24121_ = mix(_e4215, ((max(_e5470.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e5470.w)) * _e4284.z), vec3(_e4272));
                        }
                        let _e5482 = phi_24121_;
                        phi_24120_ = _e5482;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5484 = phi_24120_;
                        phi_23328_ = _e5484;
                        phi_23327_ = (_e4217 + 1i);
                    }
                }
                let _e8377 = local_62;
                phi_23329_ = _e8377;
            } else {
                phi_23329_ = _e4066;
            }
            let _e5487 = phi_23329_;
            phi_23557_ = _e4190;
            if (_e4205 > 0.5f) {
                if _e3833 {
                    let _e5490 = reflect(-(_e1217), _e3760);
                    let _e5492 = global.member_29;
                    let _e5511 = vec2<f32>(((atan2(((_e5492.z * _e5490.x) - (_e5492.w * _e5490.z)), -(((_e5492.w * _e5490.x) + (_e5492.z * _e5490.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5490.y, -1f, 1f)) * 0.31830987f));
                    let _e5512 = (_e3737 * 5f);
                    let _e5514 = min(i32(_e5512), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5516 = local_9[_e5514];
                    let _e5520 = ((_e5511 * vec2<f32>(_e5516.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5521 = floor(_e5520);
                    let _e5522 = (_e5520 - _e5521);
                    let _e5524 = i32(_e5521.x);
                    let _e5526 = i32(_e5521.y);
                    phi_23352_ = _e5524;
                    if (_e5524 < 0i) {
                        phi_23352_ = (_e5524 + _e5516.z);
                    }
                    let _e5531 = phi_23352_;
                    phi_23353_ = _e5531;
                    if (_e5531 >= _e5516.z) {
                        phi_23353_ = (_e5531 - _e5516.z);
                    }
                    let _e5536 = phi_23353_;
                    let _e5537 = (_e5536 + 1i);
                    let _e5539 = select(_e5537, 0i, (_e5537 == _e5516.z));
                    let _e5543 = min((_e5526 + 1i), (_e5516.w - 1i));
                    let _e5544 = max(_e5526, 0i);
                    let _e5545 = _e5516.xy;
                    let _e5548 = textureLoad(global_4, (_e5545 + vec2<i32>(_e5536, _e5544)), 0i);
                    let _e5552 = textureLoad(global_4, (_e5545 + vec2<i32>(_e5539, _e5544)), 0i);
                    let _e5556 = textureLoad(global_4, (_e5545 + vec2<i32>(_e5536, _e5543)), 0i);
                    let _e5560 = textureLoad(global_4, (_e5545 + vec2<i32>(_e5539, _e5543)), 0i);
                    let _e5563 = vec3(_e5522.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5571 = local_10[(_e5514 + 1i)];
                    let _e5575 = ((_e5511 * vec2<f32>(_e5571.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5576 = floor(_e5575);
                    let _e5577 = (_e5575 - _e5576);
                    let _e5579 = i32(_e5576.x);
                    let _e5581 = i32(_e5576.y);
                    phi_23359_ = _e5579;
                    if (_e5579 < 0i) {
                        phi_23359_ = (_e5579 + _e5571.z);
                    }
                    let _e5586 = phi_23359_;
                    phi_23360_ = _e5586;
                    if (_e5586 >= _e5571.z) {
                        phi_23360_ = (_e5586 - _e5571.z);
                    }
                    let _e5591 = phi_23360_;
                    let _e5592 = (_e5591 + 1i);
                    let _e5594 = select(_e5592, 0i, (_e5592 == _e5571.z));
                    let _e5598 = min((_e5581 + 1i), (_e5571.w - 1i));
                    let _e5599 = max(_e5581, 0i);
                    let _e5600 = _e5571.xy;
                    let _e5603 = textureLoad(global_4, (_e5600 + vec2<i32>(_e5591, _e5599)), 0i);
                    let _e5607 = textureLoad(global_4, (_e5600 + vec2<i32>(_e5594, _e5599)), 0i);
                    let _e5611 = textureLoad(global_4, (_e5600 + vec2<i32>(_e5591, _e5598)), 0i);
                    let _e5615 = textureLoad(global_4, (_e5600 + vec2<i32>(_e5594, _e5598)), 0i);
                    let _e5618 = vec3(_e5577.x);
                    let _e5630 = global.member_29[1u];
                    phi_23366_ = (mix(mix(mix(_e5548.xyz, _e5552.xyz, _e5563), mix(_e5556.xyz, _e5560.xyz, _e5563), vec3(_e5522.y)), mix(mix(_e5603.xyz, _e5607.xyz, _e5618), mix(_e5611.xyz, _e5615.xyz, _e5618), vec3(_e5577.y)), vec3((_e5512 - f32(_e5514)))) * _e5630);
                } else {
                    let _e5635 = global.member_9;
                    let _e5638 = global.member_8;
                    let _e5647 = global.member_8[3u];
                    phi_23366_ = mix((mix(_e5635.xyz, _e5638.xyz, vec3(((reflect(-(_e1217), _e3760).y * 0.5f) + 0.5f))) * _e5647), _e4066, vec3(_e3737));
                }
                let _e5652 = phi_23366_;
                let _e5654 = reflect(-(_e1217), _e3760);
                phi_23448_ = vec3<f32>(0f, 0f, 0f);
                phi_23382_ = 0f;
                phi_23381_ = 0i;
                loop {
                    let _e5657 = phi_23448_;
                    let _e5659 = phi_23382_;
                    let _e5661 = phi_23381_;
                    local_48 = _e5659;
                    local_49 = _e5657;
                    if (_e5661 < i32(_e4205)) {
                        if (_e5659 > 0.999f) {
                            break;
                        }
                        let _e5664 = (_e5661 * 8i);
                        let _e5667 = global_3.member[_e5664];
                        let _e5668 = bitcast<vec4<f32>>(_e5667);
                        let _e5672 = global_3.member[(_e5664 + 1i)];
                        let _e5673 = bitcast<vec4<f32>>(_e5672);
                        let _e5677 = global_3.member[(_e5664 + 2i)];
                        let _e5678 = bitcast<vec4<f32>>(_e5677);
                        let _e5679 = _e5668.xyz;
                        let _e5683 = _e5673.xyz;
                        let _e5687 = _e5678.xyz;
                        let _e5691 = vec3<f32>((dot(_e5679, _e1215) + _e5668.w), (dot(_e5683, _e1215) + _e5673.w), (dot(_e5687, _e1215) + _e5678.w));
                        let _e5695 = global_3.member[(_e5664 + 3i)];
                        let _e5696 = bitcast<vec4<f32>>(_e5695);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5701 = (_e5696.xyz - abs(_e5691));
                                let _e5706 = min(_e5701.x, min(_e5701.y, _e5701.z));
                                if (_e5706 <= 0f) {
                                    phi_23383_ = 0f;
                                    break;
                                }
                                if (_e5696.w <= 0f) {
                                    phi_23383_ = 1f;
                                    break;
                                }
                                let _e5710 = min((_e5706 / _e5696.w), 1f);
                                phi_23383_ = ((_e5710 * _e5710) * (3f - (2f * _e5710)));
                                break;
                            }
                        }
                        let _e5716 = phi_23383_;
                        if (_e5716 <= 0f) {
                            phi_24135_ = _e5657;
                            phi_24134_ = _e5659;
                            continue;
                        }
                        let _e5721 = global_3.member[(_e5664 + 4i)];
                        let _e5722 = bitcast<vec4<f32>>(_e5721);
                        let _e5726 = global_3.member[(_e5664 + 5i)];
                        let _e5727 = bitcast<vec4<f32>>(_e5726);
                        let _e5731 = vec3<f32>(dot(_e5679, _e5654), dot(_e5683, _e5654), dot(_e5687, _e5654));
                        if (_e5722.w > 0.5f) {
                            let _e5734 = _e5722.xyz;
                            let _e5736 = -(_e5734);
                            let _e5737 = clamp(_e5691, _e5736, _e5734);
                            let _e5741 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e5731));
                            let _e5745 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e5736, _e5734, step(vec3<f32>(0f, 0f, 0f), _e5731)) - _e5737) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e5731, _e5741)), _e5741);
                            let _e5754 = ((_e5737 + (_e5731 * max(min(_e5745.x, min(_e5745.y, _e5745.z)), 0f))) - _e5727.xyz);
                            if (dot(_e5754, _e5754) > 0.000000000001f) {
                                phi_23384_ = normalize(_e5754);
                            } else {
                                phi_23384_ = _e5731;
                            }
                            let _e5759 = phi_23384_;
                            phi_23385_ = _e5759;
                        } else {
                            phi_23385_ = _e5731;
                        }
                        let _e5761 = phi_23385_;
                        let _e5766 = global_3.member[(_e5664 + 6i)][0u];
                        let _e5767 = bitcast<i32>(_e5766);
                        let _e5778 = vec2<f32>(((atan2(_e5761.x, -(_e5761.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e5761.y, -1f, 1f)) * 0.31830987f));
                        let _e5779 = (_e3737 * 5f);
                        let _e5781 = min(i32(_e5779), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e5783 = local_8[_e5781];
                        let _e5785 = (_e5767 + _e5783.x);
                        let _e5789 = ((_e5778 * vec2<f32>(_e5783.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e5790 = floor(_e5789);
                        let _e5791 = (_e5789 - _e5790);
                        let _e5793 = i32(_e5790.x);
                        let _e5795 = i32(_e5790.y);
                        phi_23386_ = _e5793;
                        if (_e5793 < 0i) {
                            phi_23386_ = (_e5793 + _e5783.y);
                        }
                        let _e5800 = phi_23386_;
                        phi_23387_ = _e5800;
                        if (_e5800 >= _e5783.y) {
                            phi_23387_ = (_e5800 - _e5783.y);
                        }
                        let _e5805 = phi_23387_;
                        let _e5806 = (_e5805 + 1i);
                        let _e5808 = select(_e5806, 0i, (_e5806 == _e5783.y));
                        let _e5815 = (_e5785 + (max(_e5795, 0i) * _e5783.y));
                        let _e5816 = (_e5815 + _e5805);
                        let _e5821 = global_3.member[(_e5816 >> bitcast<u32>(1i))];
                        if ((_e5816 & 1i) == 0i) {
                            phi_23393_ = _e5821.xy;
                        } else {
                            phi_23393_ = _e5821.zw;
                        }
                        let _e5827 = phi_23393_;
                        let _e5829 = unpack2x16float(_e5827.x);
                        let _e5836 = (_e5815 + _e5808);
                        let _e5841 = global_3.member[(_e5836 >> bitcast<u32>(1i))];
                        if ((_e5836 & 1i) == 0i) {
                            phi_23395_ = _e5841.xy;
                        } else {
                            phi_23395_ = _e5841.zw;
                        }
                        let _e5847 = phi_23395_;
                        let _e5849 = unpack2x16float(_e5847.x);
                        let _e5857 = (_e5785 + (min((_e5795 + 1i), (_e5783.z - 1i)) * _e5783.y));
                        let _e5858 = (_e5857 + _e5805);
                        let _e5863 = global_3.member[(_e5858 >> bitcast<u32>(1i))];
                        if ((_e5858 & 1i) == 0i) {
                            phi_23398_ = _e5863.xy;
                        } else {
                            phi_23398_ = _e5863.zw;
                        }
                        let _e5869 = phi_23398_;
                        let _e5871 = unpack2x16float(_e5869.x);
                        let _e5878 = (_e5857 + _e5808);
                        let _e5883 = global_3.member[(_e5878 >> bitcast<u32>(1i))];
                        if ((_e5878 & 1i) == 0i) {
                            phi_23399_ = _e5883.xy;
                        } else {
                            phi_23399_ = _e5883.zw;
                        }
                        let _e5889 = phi_23399_;
                        let _e5891 = unpack2x16float(_e5889.x);
                        let _e5899 = vec3(_e5791.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e5907 = local_7[(_e5781 + 1i)];
                        let _e5909 = (_e5767 + _e5907.x);
                        let _e5913 = ((_e5778 * vec2<f32>(_e5907.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e5914 = floor(_e5913);
                        let _e5915 = (_e5913 - _e5914);
                        let _e5917 = i32(_e5914.x);
                        let _e5919 = i32(_e5914.y);
                        phi_23400_ = _e5917;
                        if (_e5917 < 0i) {
                            phi_23400_ = (_e5917 + _e5907.y);
                        }
                        let _e5924 = phi_23400_;
                        phi_23401_ = _e5924;
                        if (_e5924 >= _e5907.y) {
                            phi_23401_ = (_e5924 - _e5907.y);
                        }
                        let _e5929 = phi_23401_;
                        let _e5930 = (_e5929 + 1i);
                        let _e5932 = select(_e5930, 0i, (_e5930 == _e5907.y));
                        let _e5939 = (_e5909 + (max(_e5919, 0i) * _e5907.y));
                        let _e5940 = (_e5939 + _e5929);
                        let _e5945 = global_3.member[(_e5940 >> bitcast<u32>(1i))];
                        if ((_e5940 & 1i) == 0i) {
                            phi_23407_ = _e5945.xy;
                        } else {
                            phi_23407_ = _e5945.zw;
                        }
                        let _e5951 = phi_23407_;
                        let _e5953 = unpack2x16float(_e5951.x);
                        let _e5960 = (_e5939 + _e5932);
                        let _e5965 = global_3.member[(_e5960 >> bitcast<u32>(1i))];
                        if ((_e5960 & 1i) == 0i) {
                            phi_23409_ = _e5965.xy;
                        } else {
                            phi_23409_ = _e5965.zw;
                        }
                        let _e5971 = phi_23409_;
                        let _e5973 = unpack2x16float(_e5971.x);
                        let _e5981 = (_e5909 + (min((_e5919 + 1i), (_e5907.z - 1i)) * _e5907.y));
                        let _e5982 = (_e5981 + _e5929);
                        let _e5987 = global_3.member[(_e5982 >> bitcast<u32>(1i))];
                        if ((_e5982 & 1i) == 0i) {
                            phi_23412_ = _e5987.xy;
                        } else {
                            phi_23412_ = _e5987.zw;
                        }
                        let _e5993 = phi_23412_;
                        let _e5995 = unpack2x16float(_e5993.x);
                        let _e6002 = (_e5981 + _e5932);
                        let _e6007 = global_3.member[(_e6002 >> bitcast<u32>(1i))];
                        if ((_e6002 & 1i) == 0i) {
                            phi_23413_ = _e6007.xy;
                        } else {
                            phi_23413_ = _e6007.zw;
                        }
                        let _e6013 = phi_23413_;
                        let _e6015 = unpack2x16float(_e6013.x);
                        let _e6023 = vec3(_e5915.x);
                        let _e6036 = (_e5716 * (1f - _e5659));
                        phi_24135_ = (_e5657 + ((mix(mix(mix(vec3<f32>(_e5829.x, _e5829.y, unpack2x16float(_e5827.y).x), vec3<f32>(_e5849.x, _e5849.y, unpack2x16float(_e5847.y).x), _e5899), mix(vec3<f32>(_e5871.x, _e5871.y, unpack2x16float(_e5869.y).x), vec3<f32>(_e5891.x, _e5891.y, unpack2x16float(_e5889.y).x), _e5899), vec3(_e5791.y)), mix(mix(vec3<f32>(_e5953.x, _e5953.y, unpack2x16float(_e5951.y).x), vec3<f32>(_e5973.x, _e5973.y, unpack2x16float(_e5971.y).x), _e6023), mix(vec3<f32>(_e5995.x, _e5995.y, unpack2x16float(_e5993.y).x), vec3<f32>(_e6015.x, _e6015.y, unpack2x16float(_e6013.y).x), _e6023), vec3(_e5915.y)), vec3((_e5779 - f32(_e5781)))) * _e5727.w) * _e6036));
                        phi_24134_ = (_e5659 + _e6036);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6041 = phi_24135_;
                        let _e6043 = phi_24134_;
                        phi_23448_ = _e6041;
                        phi_23382_ = _e6043;
                        phi_23381_ = (_e5661 + 1i);
                    }
                }
                let _e6046 = local_48;
                let _e6050 = local_49;
                let _e6051 = (_e6050 + (_e5652 * (1f - _e6046)));
                phi_4848_ = _e1651;
                if _e1651 {
                    let _e6054 = global.member_33[2u];
                    phi_4848_ = (_e6054 > 0.5f);
                }
                let _e6057 = phi_4848_;
                phi_23558_ = _e6051;
                if _e6057 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6060 = global.member_31;
                            let _e6061 = _e6060.xyz;
                            let _e6064 = global.member_33[0u];
                            let _e6069 = global.member_31[3u];
                            let _e6078 = global.member_32[1u];
                            let _e6084 = global.member_32[0u];
                            let _e6087 = (((_e6084 * (1f - smoothstep((_e6064 * 0.5f), _e6064, abs((dot(_e6061, _e1215) - _e6069))))) * smoothstep(0.5f, 0.9f, dot(_e1222, _e6061))) * (1f - smoothstep((_e6078 * 0.5f), _e6078, _e3737)));
                            if (_e6087 <= 0f) {
                                phi_23524_ = _e6051;
                                break;
                            }
                            let _e6094 = global.member_32[3u];
                            let _e6096 = (_e1215 + ((_e1207 - (_e6061 * dot(_e1207, _e6061))) * _e6094));
                            let _e6098 = global.member_30;
                            let _e6103 = (_e6098 * vec4<f32>(_e6096.x, _e6096.y, _e6096.z, 1f));
                            let _e6115 = global.member_32[2u];
                            phi_23523_ = 0f;
                            phi_23522_ = vec3<f32>(0f, 0f, 0f);
                            phi_23521_ = 0i;
                            loop {
                                let _e6118 = phi_23523_;
                                let _e6120 = phi_23522_;
                                let _e6122 = phi_23521_;
                                local_50 = _e6120;
                                local_51 = _e6118;
                                if (_e6122 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6124 = f32(_e6122);
                                    let _e6129 = (_e6124 * 2.3999631f);
                                    let _e6133 = global.member_33[1u];
                                    let _e6138 = ((((vec2<f32>(_e6103.x, -(_e6103.y)) / vec2(_e6103.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6129) * _e6133), sin(_e6129)) * (sqrt(((_e6124 + 0.5f) * 0.083333336f)) * (_e6115 * _e3737))));
                                    let _e6140 = min(_e6138, (vec2<f32>(1f, 1f) - _e6138));
                                    let _e6144 = smoothstep(0f, 0.04f, min(_e6140.x, _e6140.y));
                                    let _e6146 = textureSampleLevel(global_23, global_5, clamp(_e6138, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6147 = _e6146.xyz;
                                    phi_23523_ = (_e6118 + (_e6146.w * _e6144));
                                    phi_23522_ = (_e6120 + ((_e6147 / (vec3<f32>(1f, 1f, 1f) - min(_e6147, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6144));
                                    phi_23521_ = (_e6122 + 1i);
                                }
                            }
                            let _e6158 = local_50;
                            let _e6161 = local_51;
                            phi_23524_ = mix(_e6051, ((_e6158 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6051 * (1f - (_e6161 * 0.083333336f)))), vec3(_e6087));
                            break;
                        }
                    }
                    let _e6169 = phi_23524_;
                    phi_23558_ = _e6169;
                }
                let _e6171 = phi_23558_;
                phi_23557_ = _e6171;
            }
            let _e6173 = phi_23557_;
            phi_23794_ = (_e4202 + (((_e4197 * (_e5487 - _e4066)) + (_e4195 * (_e6173 - _e4190))) * _e1697));
        }
        let _e6182 = phi_23794_;
        let _e6185 = global.member_13[3u];
        phi_23864_ = _e6182;
        if (_e6185 > 0.5f) {
            let _e6188 = global.member_11;
            let _e6193 = global.member_11[3u];
            let _e6195 = global_20;
            let _e6198 = global.member_12;
            let _e6203 = global.member_13;
            let _e6206 = clamp(floor((_e6195.xy * _e6198.xy)), vec2<f32>(0f, 0f), (_e6203.xy - vec2<f32>(1f, 1f)));
            let _e6211 = global.member_12[2u];
            let _e6215 = global.member_12[3u];
            let _e6220 = global.member_13[2u];
            let _e6225 = global.member_13[1u];
            let _e6231 = global.member_13[0u];
            let _e6235 = u32(((((clamp(floor(((log2(max((dot(_e6188.xyz, _e1215) + _e6193), 0.000001f)) * _e6211) + _e6215)), 0f, (_e6220 - 1f)) * _e6225) + _e6206.y) * _e6231) + _e6206.x));
            let _e6242 = global_21.member[(_e6235 >> bitcast<u32>(2i))][(_e6235 & 3u)];
            let _e6243 = (_e6242 & 65535u);
            phi_23793_ = _e6182;
            phi_23659_ = _e6243;
            loop {
                let _e6247 = phi_23793_;
                let _e6249 = phi_23659_;
                local_66 = _e6247;
                if (_e6249 < (_e6243 + (_e6242 >> bitcast<u32>(16i)))) {
                    let _e6252 = (_e6249 / 3u);
                    let _e6259 = global_22.member[(_e6252 >> bitcast<u32>(2i))][(_e6252 & 3u)];
                    let _e6265 = ((_e6259 >> bitcast<u32>(((_e6249 - (_e6252 * 3u)) * 10u))) & 1023u);
                    let _e6268 = global_16.member[_e6265];
                    let _e6270 = (_e6268.xyz - _e1215);
                    let _e6271 = dot(_e6270, _e6270);
                    let _e6273 = (_e6271 * _e6268.w);
                    let _e6276 = clamp((1f - (_e6273 * _e6273)), 0f, 1f);
                    let _e6279 = (_e6270 * inverseSqrt(max(_e6271, 0.00000001f)));
                    let _e6282 = global_18.member[_e6265];
                    let _e6285 = global_19.member[_e6265];
                    let _e6293 = clamp(((dot(-(_e6279), _e6285.xyz) * _e6282.w) + _e6285.w), 0f, 1f);
                    let _e6300 = (_e6282.xyz * ((((_e6276 * _e6276) * _e6293) * _e6293) / max(_e6271, 0.0001f)));
                    phi_23791_ = _e6300;
                    if _e1225 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6304 = global.member_21[2u];
                                let _e6305 = u32(_e6304);
                                if (_e6265 < _e6305) {
                                    let _e6309 = global.member_26[_e6265];
                                    let _e6312 = global.member_15[_e6265];
                                    let _e6321 = (_e6309.z * max((_e6312 * vec4<f32>(_e1215.x, _e1215.y, _e1215.z, 1f)).w, 0f));
                                    let _e6324 = global.member_25[0u];
                                    let _e6330 = global.member_25[1u];
                                    let _e6333 = ((_e1215 + (_e1222 * (_e6321 * _e6324))) + (_e6279 * (_e6321 * _e6330)));
                                    let _e6338 = (_e6312 * vec4<f32>(_e6333.x, _e6333.y, _e6333.z, 1f));
                                    if (_e6338.w <= 0f) {
                                        phi_23686_ = 1f;
                                        break;
                                    }
                                    let _e6343 = (_e6338.xyz / vec3(_e6338.w));
                                    let _e6345 = (_e6343.x < 0f);
                                    phi_16882_ = _e6345;
                                    if !(_e6345) {
                                        phi_16882_ = (_e6343.x > 1f);
                                    }
                                    let _e6349 = phi_16882_;
                                    phi_16889_ = _e6349;
                                    if !(_e6349) {
                                        phi_16889_ = (_e6343.y < 0f);
                                    }
                                    let _e6354 = phi_16889_;
                                    phi_16896_ = _e6354;
                                    if !(_e6354) {
                                        phi_16896_ = (_e6343.y > 1f);
                                    }
                                    let _e6359 = phi_16896_;
                                    phi_16903_ = _e6359;
                                    if !(_e6359) {
                                        phi_16903_ = (_e6343.z > 1f);
                                    }
                                    let _e6364 = phi_16903_;
                                    if _e6364 {
                                        phi_23686_ = 1f;
                                        break;
                                    }
                                    let _e6367 = _e6309.xy;
                                    let _e6369 = global.member_23;
                                    let _e6370 = _e6369.zw;
                                    let _e6372 = global.member_22;
                                    let _e6373 = _e6372.xy;
                                    let _e6374 = (_e6373 * 0.5f);
                                    let _e6376 = (_e6367 + (_e6343.xy * _e6370));
                                    let _e6377 = (_e6367 + _e6374);
                                    let _e6379 = ((_e6367 + _e6370) - _e6374);
                                    let _e6384 = vec4<f32>(_e6377.x, _e6377.y, _e6379.x, _e6379.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6388 = global.member_22[2u];
                                            let _e6389 = i32(_e6388);
                                            if (_e6389 <= 0i) {
                                                let _e6393 = clamp(_e6376, _e6384.xy, _e6384.zw);
                                                let _e6398 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6393.x, _e6393.y, _e6343.z).xy, _e6343.z);
                                                phi_23685_ = _e6398;
                                                break;
                                            }
                                            let _e6400 = ((_e6376 / _e6373) + vec2<f32>(0.5f, 0.5f));
                                            let _e6401 = floor(_e6400);
                                            let _e6402 = (_e6400 - _e6401);
                                            let _e6404 = (_e6389 == 1i);
                                            if _e6404 {
                                                let _e6405 = (_e6402 * 2f);
                                                local_3[0i] = (vec2<f32>(3f, 3f) - _e6405);
                                                local_3[1i] = (vec2<f32>(1f, 1f) + _e6405);
                                                let _e6411 = local_3[0i];
                                                local_4[0i] = (((vec2<f32>(2f, 2f) - _e6402) / _e6411) - vec2<f32>(1f, 1f));
                                                let _e6415 = local_3[1i];
                                                local_4[1i] = ((_e6402 / _e6415) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e6419 = (_e6402 * 3f);
                                                local_3[0i] = (vec2<f32>(4f, 4f) - _e6419);
                                                local_3[1i] = vec2<f32>(7f, 7f);
                                                local_3[2i] = (vec2<f32>(1f, 1f) + _e6419);
                                                let _e6427 = local_3[0i];
                                                local_4[0i] = (((vec2<f32>(3f, 3f) - (_e6402 * 2f)) / _e6427) - vec2<f32>(2f, 2f));
                                                let _e6432 = local_3[1i];
                                                local_4[1i] = ((vec2<f32>(3f, 3f) + _e6402) / _e6432);
                                                let _e6435 = local_3[2i];
                                                local_4[2i] = ((_e6402 / _e6435) + vec2<f32>(2f, 2f));
                                            }
                                            let _e6440 = select(3i, 2i, _e6404);
                                            phi_23678_ = 0f;
                                            phi_23675_ = 0i;
                                            loop {
                                                let _e6442 = phi_23678_;
                                                let _e6444 = phi_23675_;
                                                local_52 = _e6442;
                                                if (_e6444 < _e6440) {
                                                    phi_23684_ = _e6442;
                                                    phi_23681_ = 0i;
                                                    loop {
                                                        let _e6447 = phi_23684_;
                                                        let _e6449 = phi_23681_;
                                                        local_64 = _e6447;
                                                        if (_e6449 < _e6440) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e6453 = local_4[_e6449][0u];
                                                            let _e6456 = local_4[_e6444][1u];
                                                            let _e6462 = clamp((_e6373 * ((_e6401 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6453, _e6456))), _e6384.xy, _e6384.zw);
                                                            let _e6465 = local_3[_e6449][0u];
                                                            let _e6468 = local_3[_e6444][1u];
                                                            let _e6474 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6462.x, _e6462.y, _e6343.z).xy, _e6343.z);
                                                            phi_23684_ = (_e6447 + ((_e6465 * _e6468) * _e6474));
                                                            phi_23681_ = (_e6449 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8425 = local_64;
                                                    phi_23678_ = _e8425;
                                                    phi_23675_ = (_e6444 + 1i);
                                                }
                                            }
                                            let _e6480 = local_52;
                                            phi_23685_ = (_e6480 * select(0.0069444445f, 0.0625f, _e6404));
                                            break;
                                        }
                                    }
                                    let _e6483 = phi_23685_;
                                    phi_23686_ = _e6483;
                                    break;
                                }
                                let _e6484 = (_e6265 - _e6305);
                                let _e6487 = global.member_21[3u];
                                if (_e6484 >= u32(_e6487)) {
                                    phi_23686_ = 1f;
                                    break;
                                }
                                let _e6492 = global.member_27[_e6484];
                                let _e6495 = global.member_28[_e6484];
                                let _e6497 = _e6492.xyz;
                                let _e6500 = (_e6492.w * length((_e1215 - _e6497)));
                                let _e6503 = global.member_25[0u];
                                let _e6509 = global.member_25[1u];
                                let _e6513 = (((_e1215 + (_e1222 * (_e6500 * _e6503))) + (_e6279 * (_e6500 * _e6509))) - _e6497);
                                let _e6514 = abs(_e6513);
                                let _e6517 = (_e6514.x >= _e6514.y);
                                phi_16973_ = _e6517;
                                if _e6517 {
                                    phi_16973_ = (_e6514.x >= _e6514.z);
                                }
                                let _e6521 = phi_16973_;
                                if _e6521 {
                                    phi_23662_ = select(1i, 0i, (_e6513.x > 0f));
                                    phi_23660_ = _e6514.x;
                                } else {
                                    let _e6526 = (_e6514.y >= _e6514.z);
                                    if _e6526 {
                                        phi_23663_ = select(3i, 2i, (_e6513.y > 0f));
                                    } else {
                                        phi_23663_ = select(5i, 4i, (_e6513.z > 0f));
                                    }
                                    let _e6534 = phi_23663_;
                                    phi_23662_ = _e6534;
                                    phi_23660_ = select(_e6514.z, _e6514.y, _e6526);
                                }
                                let _e6537 = phi_23662_;
                                let _e6539 = phi_23660_;
                                if (_e6539 <= 0f) {
                                    phi_23686_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e6542 = local_5[_e6537];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e6545 = local_6[_e6537];
                                let _e6550 = global.member_24[2u];
                                let _e6553 = (vec2<f32>(dot(_e6513, _e6542), dot(_e6513, _e6545)) / vec2((_e6539 * _e6550)));
                                let _e6557 = (_e6495.z + (_e6495.w / _e6539));
                                if (_e6557 > 1f) {
                                    phi_23686_ = 1f;
                                    break;
                                }
                                let _e6572 = global.member_24;
                                let _e6573 = _e6572.xy;
                                let _e6575 = (_e6495.xy + (vec2<f32>(f32((_e6537 - (i32(floor((f32(_e6537) / f32(3i)))) * 3i))), f32((_e6537 / 3i))) * _e6573));
                                let _e6584 = global.member_22;
                                let _e6585 = _e6584.xy;
                                let _e6586 = (_e6585 * 0.5f);
                                let _e6588 = (_e6575 + (vec2<f32>((0.5f + (0.5f * _e6553.x)), (0.5f - (0.5f * _e6553.y))) * _e6573));
                                let _e6589 = (_e6575 + _e6586);
                                let _e6591 = ((_e6575 + _e6573) - _e6586);
                                let _e6596 = vec4<f32>(_e6589.x, _e6589.y, _e6591.x, _e6591.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e6600 = global.member_22[2u];
                                        let _e6601 = i32(_e6600);
                                        if (_e6601 <= 0i) {
                                            let _e6605 = clamp(_e6588, _e6596.xy, _e6596.zw);
                                            let _e6610 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6605.x, _e6605.y, _e6557).xy, _e6557);
                                            phi_23674_ = _e6610;
                                            break;
                                        }
                                        let _e6612 = ((_e6588 / _e6585) + vec2<f32>(0.5f, 0.5f));
                                        let _e6613 = floor(_e6612);
                                        let _e6614 = (_e6612 - _e6613);
                                        let _e6616 = (_e6601 == 1i);
                                        if _e6616 {
                                            let _e6617 = (_e6614 * 2f);
                                            local_1[0i] = (vec2<f32>(3f, 3f) - _e6617);
                                            local_1[1i] = (vec2<f32>(1f, 1f) + _e6617);
                                            let _e6623 = local_1[0i];
                                            local_2[0i] = (((vec2<f32>(2f, 2f) - _e6614) / _e6623) - vec2<f32>(1f, 1f));
                                            let _e6627 = local_1[1i];
                                            local_2[1i] = ((_e6614 / _e6627) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e6631 = (_e6614 * 3f);
                                            local_1[0i] = (vec2<f32>(4f, 4f) - _e6631);
                                            local_1[1i] = vec2<f32>(7f, 7f);
                                            local_1[2i] = (vec2<f32>(1f, 1f) + _e6631);
                                            let _e6639 = local_1[0i];
                                            local_2[0i] = (((vec2<f32>(3f, 3f) - (_e6614 * 2f)) / _e6639) - vec2<f32>(2f, 2f));
                                            let _e6644 = local_1[1i];
                                            local_2[1i] = ((vec2<f32>(3f, 3f) + _e6614) / _e6644);
                                            let _e6647 = local_1[2i];
                                            local_2[2i] = ((_e6614 / _e6647) + vec2<f32>(2f, 2f));
                                        }
                                        let _e6652 = select(3i, 2i, _e6616);
                                        phi_23667_ = 0f;
                                        phi_23664_ = 0i;
                                        loop {
                                            let _e6654 = phi_23667_;
                                            let _e6656 = phi_23664_;
                                            local_53 = _e6654;
                                            if (_e6656 < _e6652) {
                                                phi_23673_ = _e6654;
                                                phi_23670_ = 0i;
                                                loop {
                                                    let _e6659 = phi_23673_;
                                                    let _e6661 = phi_23670_;
                                                    local_65 = _e6659;
                                                    if (_e6661 < _e6652) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6665 = local_2[_e6661][0u];
                                                        let _e6668 = local_2[_e6656][1u];
                                                        let _e6674 = clamp((_e6585 * ((_e6613 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6665, _e6668))), _e6596.xy, _e6596.zw);
                                                        let _e6677 = local_1[_e6661][0u];
                                                        let _e6680 = local_1[_e6656][1u];
                                                        let _e6686 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6674.x, _e6674.y, _e6557).xy, _e6557);
                                                        phi_23673_ = (_e6659 + ((_e6677 * _e6680) * _e6686));
                                                        phi_23670_ = (_e6661 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8437 = local_65;
                                                phi_23667_ = _e8437;
                                                phi_23664_ = (_e6656 + 1i);
                                            }
                                        }
                                        let _e6692 = local_53;
                                        phi_23674_ = (_e6692 * select(0.0069444445f, 0.0625f, _e6616));
                                        break;
                                    }
                                }
                                let _e6695 = phi_23674_;
                                phi_23686_ = _e6695;
                                break;
                            }
                        }
                        let _e6697 = phi_23686_;
                        phi_23791_ = (_e6300 * _e6697);
                    }
                    let _e6700 = phi_23791_;
                    let _e6702 = normalize((_e6279 + _e1217));
                    let _e6704 = clamp(dot(_e1207, _e6279), 0f, 1f);
                    let _e6706 = clamp(dot(_e1207, _e6702), 0f, 1f);
                    let _e6712 = (_e3742 + (_e3779 * pow((1f - clamp(dot(_e1217, _e6702), 0f, 1f)), 5f)));
                    let _e6715 = (((_e6706 * _e6706) * _e3784) + 1f);
                    local_63 = (_e6247 + (((((vec3<f32>(1f, 1f, 1f) - _e6712) * _e3740) + ((_e6712 * ((_e3782 / ((3.1415927f * _e6715) * _e6715)) * (0.5f / max(((_e6704 * _e3794) + (_e3774 * sqrt((((_e6704 * _e6704) * _e3791) + _e3782)))), 0.00001f)))) * 3.1415927f)) * _e6704) * _e6700));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8417 = local_63;
                    phi_23793_ = _e8417;
                    phi_23659_ = (_e6249 + bitcast<u32>(1i));
                }
            }
            let _e8447 = local_66;
            phi_23864_ = _e8447;
        }
        let _e6740 = phi_23864_;
        phi_23860_ = _e6740;
    }
    let _e6742 = phi_23860_;
    let _e6745 = global_8.member_1[1u];
    let _e6749 = global_8.member_5;
    let _e6751 = textureSample(global_30, global_5, _e289);
    let _e6754 = global_28;
    let _e6760 = -(length(_e1216));
    let _e6763 = global.member_7[3u];
    let _e6769 = global.member_9[3u];
    phi_23946_ = (1f - exp((_e6760 * _e6763)));
    if (_e6769 != 0f) {
        let _e6773 = (_e6769 * (_e1215 - _e1214).y);
        if (abs(_e6773) < 0.0001f) {
            phi_23943_ = (1f - (0.5f * _e6773));
        } else {
            phi_23943_ = ((1f - exp(min(-(_e6773), 60f))) / _e6773);
        }
        let _e6784 = phi_23943_;
        let _e6788 = global.member_6[1u];
        let _e6791 = global.member_6[3u];
        phi_23946_ = (1f - exp(((_e6760 * (_e6763 * exp(min((-(_e6769) * (_e6788 - _e6791)), 30f)))) * _e6784)));
    }
    let _e6802 = phi_23946_;
    let _e6804 = global.member_7;
    let _e6810 = global.member_34[2u];
    phi_23993_ = mix((mix(_e6742, _e1640, vec3(_e6745)) + ((_e6749.xyz * _e6751.xyz) * (vec3<f32>(1f, 1f, 1f) + _e6754.yzw))), _e6804.xyz, vec3(_e6802));
    if (_e6810 > 0.5f) {
        let _e6814 = global.member_29[0u];
        if (_e6814 > 0.5f) {
            let _e6817 = global.member_29;
            let _e6824 = ((_e6817.z * _e1207.x) - (_e6817.w * _e1207.z));
            let _e6828 = ((_e6817.w * _e1207.x) + (_e6817.z * _e1207.z));
            let _e6832 = (1.092548f * _e6824);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1207.y), (0.488603f * _e6828), (0.488603f * _e6824), (_e6832 * _e1207.y), ((1.092548f * _e1207.y) * _e6828), (0.315392f * (((3f * _e6828) * _e6828) - 1f)), (_e6832 * _e6828), (0.546274f * ((_e6824 * _e6824) - (_e1207.y * _e1207.y))));
            phi_23956_ = vec3<f32>(0f, 0f, 0f);
            phi_23955_ = 0i;
            loop {
                let _e6847 = phi_23956_;
                let _e6849 = phi_23955_;
                local_54 = _e6847;
                if (_e6849 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e6853 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e6849, 0i)), 0i);
                    let _e6856 = local[_e6849];
                    phi_23956_ = (_e6847 + (_e6853.xyz * _e6856));
                    phi_23955_ = (_e6849 + 1i);
                }
            }
            let _e6861 = local_54;
            let _e6865 = global.member_29[1u];
            phi_23957_ = (max(_e6861, vec3<f32>(0f, 0f, 0f)) * _e6865);
        } else {
            let _e6868 = global.member_9;
            let _e6871 = global.member_8;
            let _e6880 = global.member_8[3u];
            phi_23957_ = (mix(_e6868.xyz, _e6871.xyz, vec3(((_e1207.y * 0.5f) + 0.5f))) * _e6880);
        }
        let _e6883 = phi_23957_;
        let _e6886 = global.member_34[1u];
        phi_23962_ = _e6883;
        if (_e6886 > 0.5f) {
            let _e6891 = global.member_34[0u];
            phi_23961_ = _e6883;
            phi_23960_ = 0i;
            loop {
                let _e6894 = phi_23961_;
                let _e6896 = phi_23960_;
                local_67 = _e6894;
                if (_e6896 < i32(_e6886)) {
                    let _e6899 = (8i * (i32(_e6891) + _e6896));
                    let _e6903 = global_3.member[(_e6899 + 3i)];
                    let _e6904 = bitcast<vec4<f32>>(_e6903);
                    let _e6907 = global_3.member[_e6899];
                    let _e6908 = bitcast<vec4<f32>>(_e6907);
                    let _e6912 = global_3.member[(_e6899 + 1i)];
                    let _e6913 = bitcast<vec4<f32>>(_e6912);
                    let _e6917 = global_3.member[(_e6899 + 2i)];
                    let _e6918 = bitcast<vec4<f32>>(_e6917);
                    let _e6919 = _e6908.xyz;
                    let _e6923 = _e6913.xyz;
                    let _e6927 = _e6918.xyz;
                    let _e6931 = vec3<f32>((dot(_e6919, _e1215) + _e6908.w), (dot(_e6923, _e1215) + _e6913.w), (dot(_e6927, _e1215) + _e6918.w));
                    let _e6932 = _e6904.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6936 = (_e6932 - abs(_e6931));
                            let _e6941 = min(_e6936.x, min(_e6936.y, _e6936.z));
                            if (_e6941 <= 0f) {
                                phi_23996_ = 0f;
                                break;
                            }
                            if (_e6904.w <= 0f) {
                                phi_23996_ = 1f;
                                break;
                            }
                            let _e6945 = min((_e6941 / _e6904.w), 1f);
                            phi_23996_ = ((_e6945 * _e6945) * (3f - (2f * _e6945)));
                            break;
                        }
                    }
                    let _e6951 = phi_23996_;
                    if (_e6951 <= 0f) {
                        phi_24164_ = _e6894;
                        continue;
                    }
                    let _e6956 = global_3.member[(_e6899 + 4i)];
                    let _e6958 = bitcast<vec4<f32>>(_e6956).xyz;
                    let _e6962 = global_3.member[(_e6899 + 5i)];
                    let _e6963 = bitcast<vec4<f32>>(_e6962);
                    let _e6968 = global_3.member[(_e6899 + 6i)][0u];
                    let _e6969 = bitcast<i32>(_e6968);
                    let _e6970 = dot(_e6919, _e1207);
                    let _e6971 = dot(_e6923, _e1207);
                    let _e6972 = dot(_e6927, _e1207);
                    let _e6973 = vec3<f32>(_e6970, _e6971, _e6972);
                    let _e6979 = ((_e1215 + (_e1207 * _e6963.x)) + (_e1217 * _e6963.y));
                    let _e6994 = clamp(((((vec3<f32>((dot(_e6919, _e6979) + _e6908.w), (dot(_e6923, _e6979) + _e6913.w), (dot(_e6927, _e6979) + _e6918.w)) + _e6932) / max((_e6932 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e6958) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e6958 - vec3<f32>(1f, 1f, 1f)));
                    let _e6995 = vec3<i32>(_e6958);
                    let _e6999 = min(vec3<i32>(_e6994), max((_e6995 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7001 = (_e6994 - vec3<f32>(_e6999));
                    let _e7002 = (0.488603f * _e6971);
                    let _e7003 = (0.488603f * _e6972);
                    let _e7004 = (0.488603f * _e6970);
                    let _e7005 = (1.092548f * _e6970);
                    let _e7006 = (_e7005 * _e6971);
                    let _e7008 = ((1.092548f * _e6971) * _e6972);
                    let _e7012 = (0.315392f * (((3f * _e6972) * _e6972) - 1f));
                    let _e7013 = (_e7005 * _e6972);
                    let _e7017 = (0.546274f * ((_e6970 * _e6970) - (_e6971 * _e6971)));
                    let _e7018 = (_e6995 - vec3<i32>(1i, 1i, 1i));
                    let _e7019 = min(_e6999, _e7018);
                    let _e7030 = (_e6969 + ((_e7019.x + (_e6995.x * (_e7019.y + (_e6995.y * _e7019.z)))) * 4i));
                    let _e7031 = (vec3<f32>(1f, 1f, 1f) - _e7001);
                    let _e7038 = ((((((vec3<f32>(_e7019) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6958) * _e6932) * 2f) - _e6932) - _e6931);
                    let _e7044 = (dot((_e7038 * inverseSqrt(max(dot(_e7038, _e7038), 0.0000000001f))), _e6973) + 1f);
                    let _e7047 = (_e7031.x * _e7031.y);
                    let _e7054 = (_e7030 + 3i);
                    let _e7058 = global_3.member[_e7054][1u];
                    let _e7063 = (((_e7047 * _e7031.z) * ((0.25f * (_e7044 * _e7044)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7058).y > 0.5f)));
                    let _e7066 = global_3.member[_e7030];
                    let _e7070 = global_3.member[(_e7030 + 1i)];
                    let _e7074 = global_3.member[(_e7030 + 2i)];
                    let _e7077 = global_3.member[_e7054];
                    let _e7079 = unpack2x16float(_e7066.x);
                    let _e7081 = unpack2x16float(_e7066.y);
                    let _e7083 = unpack2x16float(_e7066.z);
                    let _e7085 = unpack2x16float(_e7066.w);
                    let _e7087 = unpack2x16float(_e7070.x);
                    let _e7089 = unpack2x16float(_e7070.y);
                    let _e7091 = unpack2x16float(_e7070.z);
                    let _e7093 = unpack2x16float(_e7070.w);
                    let _e7095 = unpack2x16float(_e7074.x);
                    let _e7097 = unpack2x16float(_e7074.y);
                    let _e7099 = unpack2x16float(_e7074.z);
                    let _e7101 = unpack2x16float(_e7074.w);
                    let _e7103 = unpack2x16float(_e7077.x);
                    let _e7159 = ((((((((((vec3<f32>(_e7079.x, _e7079.y, _e7081.x) * 0.282095f) + (vec3<f32>(_e7081.y, _e7083.x, _e7083.y) * _e7002)) + (vec3<f32>(_e7085.x, _e7085.y, _e7087.x) * _e7003)) + (vec3<f32>(_e7087.y, _e7089.x, _e7089.y) * _e7004)) + (vec3<f32>(_e7091.x, _e7091.y, _e7093.x) * _e7006)) + (vec3<f32>(_e7093.y, _e7095.x, _e7095.y) * _e7008)) + (vec3<f32>(_e7097.x, _e7097.y, _e7099.x) * _e7012)) + (vec3<f32>(_e7099.y, _e7101.x, _e7101.y) * _e7013)) + (vec3<f32>(_e7103.x, _e7103.y, unpack2x16float(_e7077.y).x) * _e7017)) * _e7063);
                    let _e7165 = min((_e6999 + vec3<i32>(1i, 0i, 0i)), _e7018);
                    let _e7174 = (_e6969 + ((_e7165.x + (_e6995.x * (_e7165.y + (_e6995.y * _e7165.z)))) * 4i));
                    let _e7181 = ((((((vec3<f32>(_e7165) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6958) * _e6932) * 2f) - _e6932) - _e6931);
                    let _e7187 = (dot((_e7181 * inverseSqrt(max(dot(_e7181, _e7181), 0.0000000001f))), _e6973) + 1f);
                    let _e7189 = (_e7001.x * _e7031.y);
                    let _e7195 = (_e7174 + 3i);
                    let _e7199 = global_3.member[_e7195][1u];
                    let _e7204 = (((_e7189 * _e7031.z) * ((0.25f * (_e7187 * _e7187)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7199).y > 0.5f)));
                    let _e7207 = global_3.member[_e7174];
                    let _e7211 = global_3.member[(_e7174 + 1i)];
                    let _e7215 = global_3.member[(_e7174 + 2i)];
                    let _e7218 = global_3.member[_e7195];
                    let _e7220 = unpack2x16float(_e7207.x);
                    let _e7222 = unpack2x16float(_e7207.y);
                    let _e7224 = unpack2x16float(_e7207.z);
                    let _e7226 = unpack2x16float(_e7207.w);
                    let _e7228 = unpack2x16float(_e7211.x);
                    let _e7230 = unpack2x16float(_e7211.y);
                    let _e7232 = unpack2x16float(_e7211.z);
                    let _e7234 = unpack2x16float(_e7211.w);
                    let _e7236 = unpack2x16float(_e7215.x);
                    let _e7238 = unpack2x16float(_e7215.y);
                    let _e7240 = unpack2x16float(_e7215.z);
                    let _e7242 = unpack2x16float(_e7215.w);
                    let _e7244 = unpack2x16float(_e7218.x);
                    let _e7300 = ((((((((((vec3<f32>(_e7220.x, _e7220.y, _e7222.x) * 0.282095f) + (vec3<f32>(_e7222.y, _e7224.x, _e7224.y) * _e7002)) + (vec3<f32>(_e7226.x, _e7226.y, _e7228.x) * _e7003)) + (vec3<f32>(_e7228.y, _e7230.x, _e7230.y) * _e7004)) + (vec3<f32>(_e7232.x, _e7232.y, _e7234.x) * _e7006)) + (vec3<f32>(_e7234.y, _e7236.x, _e7236.y) * _e7008)) + (vec3<f32>(_e7238.x, _e7238.y, _e7240.x) * _e7012)) + (vec3<f32>(_e7240.y, _e7242.x, _e7242.y) * _e7013)) + (vec3<f32>(_e7244.x, _e7244.y, unpack2x16float(_e7218.y).x) * _e7017)) * _e7204);
                    let _e7307 = min((_e6999 + vec3<i32>(0i, 1i, 0i)), _e7018);
                    let _e7316 = (_e6969 + ((_e7307.x + (_e6995.x * (_e7307.y + (_e6995.y * _e7307.z)))) * 4i));
                    let _e7323 = ((((((vec3<f32>(_e7307) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6958) * _e6932) * 2f) - _e6932) - _e6931);
                    let _e7329 = (dot((_e7323 * inverseSqrt(max(dot(_e7323, _e7323), 0.0000000001f))), _e6973) + 1f);
                    let _e7331 = (_e7031.x * _e7001.y);
                    let _e7337 = (_e7316 + 3i);
                    let _e7341 = global_3.member[_e7337][1u];
                    let _e7346 = (((_e7331 * _e7031.z) * ((0.25f * (_e7329 * _e7329)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7341).y > 0.5f)));
                    let _e7349 = global_3.member[_e7316];
                    let _e7353 = global_3.member[(_e7316 + 1i)];
                    let _e7357 = global_3.member[(_e7316 + 2i)];
                    let _e7360 = global_3.member[_e7337];
                    let _e7362 = unpack2x16float(_e7349.x);
                    let _e7364 = unpack2x16float(_e7349.y);
                    let _e7366 = unpack2x16float(_e7349.z);
                    let _e7368 = unpack2x16float(_e7349.w);
                    let _e7370 = unpack2x16float(_e7353.x);
                    let _e7372 = unpack2x16float(_e7353.y);
                    let _e7374 = unpack2x16float(_e7353.z);
                    let _e7376 = unpack2x16float(_e7353.w);
                    let _e7378 = unpack2x16float(_e7357.x);
                    let _e7380 = unpack2x16float(_e7357.y);
                    let _e7382 = unpack2x16float(_e7357.z);
                    let _e7384 = unpack2x16float(_e7357.w);
                    let _e7386 = unpack2x16float(_e7360.x);
                    let _e7442 = ((((((((((vec3<f32>(_e7362.x, _e7362.y, _e7364.x) * 0.282095f) + (vec3<f32>(_e7364.y, _e7366.x, _e7366.y) * _e7002)) + (vec3<f32>(_e7368.x, _e7368.y, _e7370.x) * _e7003)) + (vec3<f32>(_e7370.y, _e7372.x, _e7372.y) * _e7004)) + (vec3<f32>(_e7374.x, _e7374.y, _e7376.x) * _e7006)) + (vec3<f32>(_e7376.y, _e7378.x, _e7378.y) * _e7008)) + (vec3<f32>(_e7380.x, _e7380.y, _e7382.x) * _e7012)) + (vec3<f32>(_e7382.y, _e7384.x, _e7384.y) * _e7013)) + (vec3<f32>(_e7386.x, _e7386.y, unpack2x16float(_e7360.y).x) * _e7017)) * _e7346);
                    let _e7449 = min((_e6999 + vec3<i32>(1i, 1i, 0i)), _e7018);
                    let _e7458 = (_e6969 + ((_e7449.x + (_e6995.x * (_e7449.y + (_e6995.y * _e7449.z)))) * 4i));
                    let _e7465 = ((((((vec3<f32>(_e7449) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6958) * _e6932) * 2f) - _e6932) - _e6931);
                    let _e7471 = (dot((_e7465 * inverseSqrt(max(dot(_e7465, _e7465), 0.0000000001f))), _e6973) + 1f);
                    let _e7472 = (_e7001.x * _e7001.y);
                    let _e7478 = (_e7458 + 3i);
                    let _e7482 = global_3.member[_e7478][1u];
                    let _e7487 = (((_e7472 * _e7031.z) * ((0.25f * (_e7471 * _e7471)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7482).y > 0.5f)));
                    let _e7490 = global_3.member[_e7458];
                    let _e7494 = global_3.member[(_e7458 + 1i)];
                    let _e7498 = global_3.member[(_e7458 + 2i)];
                    let _e7501 = global_3.member[_e7478];
                    let _e7503 = unpack2x16float(_e7490.x);
                    let _e7505 = unpack2x16float(_e7490.y);
                    let _e7507 = unpack2x16float(_e7490.z);
                    let _e7509 = unpack2x16float(_e7490.w);
                    let _e7511 = unpack2x16float(_e7494.x);
                    let _e7513 = unpack2x16float(_e7494.y);
                    let _e7515 = unpack2x16float(_e7494.z);
                    let _e7517 = unpack2x16float(_e7494.w);
                    let _e7519 = unpack2x16float(_e7498.x);
                    let _e7521 = unpack2x16float(_e7498.y);
                    let _e7523 = unpack2x16float(_e7498.z);
                    let _e7525 = unpack2x16float(_e7498.w);
                    let _e7527 = unpack2x16float(_e7501.x);
                    let _e7583 = ((((((((((vec3<f32>(_e7503.x, _e7503.y, _e7505.x) * 0.282095f) + (vec3<f32>(_e7505.y, _e7507.x, _e7507.y) * _e7002)) + (vec3<f32>(_e7509.x, _e7509.y, _e7511.x) * _e7003)) + (vec3<f32>(_e7511.y, _e7513.x, _e7513.y) * _e7004)) + (vec3<f32>(_e7515.x, _e7515.y, _e7517.x) * _e7006)) + (vec3<f32>(_e7517.y, _e7519.x, _e7519.y) * _e7008)) + (vec3<f32>(_e7521.x, _e7521.y, _e7523.x) * _e7012)) + (vec3<f32>(_e7523.y, _e7525.x, _e7525.y) * _e7013)) + (vec3<f32>(_e7527.x, _e7527.y, unpack2x16float(_e7501.y).x) * _e7017)) * _e7487);
                    let _e7590 = min((_e6999 + vec3<i32>(0i, 0i, 1i)), _e7018);
                    let _e7599 = (_e6969 + ((_e7590.x + (_e6995.x * (_e7590.y + (_e6995.y * _e7590.z)))) * 4i));
                    let _e7606 = ((((((vec3<f32>(_e7590) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6958) * _e6932) * 2f) - _e6932) - _e6931);
                    let _e7612 = (dot((_e7606 * inverseSqrt(max(dot(_e7606, _e7606), 0.0000000001f))), _e6973) + 1f);
                    let _e7619 = (_e7599 + 3i);
                    let _e7623 = global_3.member[_e7619][1u];
                    let _e7628 = (((_e7047 * _e7001.z) * ((0.25f * (_e7612 * _e7612)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7623).y > 0.5f)));
                    let _e7631 = global_3.member[_e7599];
                    let _e7635 = global_3.member[(_e7599 + 1i)];
                    let _e7639 = global_3.member[(_e7599 + 2i)];
                    let _e7642 = global_3.member[_e7619];
                    let _e7644 = unpack2x16float(_e7631.x);
                    let _e7646 = unpack2x16float(_e7631.y);
                    let _e7648 = unpack2x16float(_e7631.z);
                    let _e7650 = unpack2x16float(_e7631.w);
                    let _e7652 = unpack2x16float(_e7635.x);
                    let _e7654 = unpack2x16float(_e7635.y);
                    let _e7656 = unpack2x16float(_e7635.z);
                    let _e7658 = unpack2x16float(_e7635.w);
                    let _e7660 = unpack2x16float(_e7639.x);
                    let _e7662 = unpack2x16float(_e7639.y);
                    let _e7664 = unpack2x16float(_e7639.z);
                    let _e7666 = unpack2x16float(_e7639.w);
                    let _e7668 = unpack2x16float(_e7642.x);
                    let _e7724 = ((((((((((vec3<f32>(_e7644.x, _e7644.y, _e7646.x) * 0.282095f) + (vec3<f32>(_e7646.y, _e7648.x, _e7648.y) * _e7002)) + (vec3<f32>(_e7650.x, _e7650.y, _e7652.x) * _e7003)) + (vec3<f32>(_e7652.y, _e7654.x, _e7654.y) * _e7004)) + (vec3<f32>(_e7656.x, _e7656.y, _e7658.x) * _e7006)) + (vec3<f32>(_e7658.y, _e7660.x, _e7660.y) * _e7008)) + (vec3<f32>(_e7662.x, _e7662.y, _e7664.x) * _e7012)) + (vec3<f32>(_e7664.y, _e7666.x, _e7666.y) * _e7013)) + (vec3<f32>(_e7668.x, _e7668.y, unpack2x16float(_e7642.y).x) * _e7017)) * _e7628);
                    let _e7731 = min((_e6999 + vec3<i32>(1i, 0i, 1i)), _e7018);
                    let _e7740 = (_e6969 + ((_e7731.x + (_e6995.x * (_e7731.y + (_e6995.y * _e7731.z)))) * 4i));
                    let _e7747 = ((((((vec3<f32>(_e7731) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6958) * _e6932) * 2f) - _e6932) - _e6931);
                    let _e7753 = (dot((_e7747 * inverseSqrt(max(dot(_e7747, _e7747), 0.0000000001f))), _e6973) + 1f);
                    let _e7759 = (_e7740 + 3i);
                    let _e7763 = global_3.member[_e7759][1u];
                    let _e7768 = (((_e7189 * _e7001.z) * ((0.25f * (_e7753 * _e7753)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7763).y > 0.5f)));
                    let _e7771 = global_3.member[_e7740];
                    let _e7775 = global_3.member[(_e7740 + 1i)];
                    let _e7779 = global_3.member[(_e7740 + 2i)];
                    let _e7782 = global_3.member[_e7759];
                    let _e7784 = unpack2x16float(_e7771.x);
                    let _e7786 = unpack2x16float(_e7771.y);
                    let _e7788 = unpack2x16float(_e7771.z);
                    let _e7790 = unpack2x16float(_e7771.w);
                    let _e7792 = unpack2x16float(_e7775.x);
                    let _e7794 = unpack2x16float(_e7775.y);
                    let _e7796 = unpack2x16float(_e7775.z);
                    let _e7798 = unpack2x16float(_e7775.w);
                    let _e7800 = unpack2x16float(_e7779.x);
                    let _e7802 = unpack2x16float(_e7779.y);
                    let _e7804 = unpack2x16float(_e7779.z);
                    let _e7806 = unpack2x16float(_e7779.w);
                    let _e7808 = unpack2x16float(_e7782.x);
                    let _e7864 = ((((((((((vec3<f32>(_e7784.x, _e7784.y, _e7786.x) * 0.282095f) + (vec3<f32>(_e7786.y, _e7788.x, _e7788.y) * _e7002)) + (vec3<f32>(_e7790.x, _e7790.y, _e7792.x) * _e7003)) + (vec3<f32>(_e7792.y, _e7794.x, _e7794.y) * _e7004)) + (vec3<f32>(_e7796.x, _e7796.y, _e7798.x) * _e7006)) + (vec3<f32>(_e7798.y, _e7800.x, _e7800.y) * _e7008)) + (vec3<f32>(_e7802.x, _e7802.y, _e7804.x) * _e7012)) + (vec3<f32>(_e7804.y, _e7806.x, _e7806.y) * _e7013)) + (vec3<f32>(_e7808.x, _e7808.y, unpack2x16float(_e7782.y).x) * _e7017)) * _e7768);
                    let _e7871 = min((_e6999 + vec3<i32>(0i, 1i, 1i)), _e7018);
                    let _e7880 = (_e6969 + ((_e7871.x + (_e6995.x * (_e7871.y + (_e6995.y * _e7871.z)))) * 4i));
                    let _e7887 = ((((((vec3<f32>(_e7871) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6958) * _e6932) * 2f) - _e6932) - _e6931);
                    let _e7893 = (dot((_e7887 * inverseSqrt(max(dot(_e7887, _e7887), 0.0000000001f))), _e6973) + 1f);
                    let _e7899 = (_e7880 + 3i);
                    let _e7903 = global_3.member[_e7899][1u];
                    let _e7908 = (((_e7331 * _e7001.z) * ((0.25f * (_e7893 * _e7893)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7903).y > 0.5f)));
                    let _e7911 = global_3.member[_e7880];
                    let _e7915 = global_3.member[(_e7880 + 1i)];
                    let _e7919 = global_3.member[(_e7880 + 2i)];
                    let _e7922 = global_3.member[_e7899];
                    let _e7924 = unpack2x16float(_e7911.x);
                    let _e7926 = unpack2x16float(_e7911.y);
                    let _e7928 = unpack2x16float(_e7911.z);
                    let _e7930 = unpack2x16float(_e7911.w);
                    let _e7932 = unpack2x16float(_e7915.x);
                    let _e7934 = unpack2x16float(_e7915.y);
                    let _e7936 = unpack2x16float(_e7915.z);
                    let _e7938 = unpack2x16float(_e7915.w);
                    let _e7940 = unpack2x16float(_e7919.x);
                    let _e7942 = unpack2x16float(_e7919.y);
                    let _e7944 = unpack2x16float(_e7919.z);
                    let _e7946 = unpack2x16float(_e7919.w);
                    let _e7948 = unpack2x16float(_e7922.x);
                    let _e8004 = ((((((((((vec3<f32>(_e7924.x, _e7924.y, _e7926.x) * 0.282095f) + (vec3<f32>(_e7926.y, _e7928.x, _e7928.y) * _e7002)) + (vec3<f32>(_e7930.x, _e7930.y, _e7932.x) * _e7003)) + (vec3<f32>(_e7932.y, _e7934.x, _e7934.y) * _e7004)) + (vec3<f32>(_e7936.x, _e7936.y, _e7938.x) * _e7006)) + (vec3<f32>(_e7938.y, _e7940.x, _e7940.y) * _e7008)) + (vec3<f32>(_e7942.x, _e7942.y, _e7944.x) * _e7012)) + (vec3<f32>(_e7944.y, _e7946.x, _e7946.y) * _e7013)) + (vec3<f32>(_e7948.x, _e7948.y, unpack2x16float(_e7922.y).x) * _e7017)) * _e7908);
                    let _e8011 = min((_e6999 + vec3<i32>(1i, 1i, 1i)), _e7018);
                    let _e8020 = (_e6969 + ((_e8011.x + (_e6995.x * (_e8011.y + (_e6995.y * _e8011.z)))) * 4i));
                    let _e8027 = ((((((vec3<f32>(_e8011) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6958) * _e6932) * 2f) - _e6932) - _e6931);
                    let _e8033 = (dot((_e8027 * inverseSqrt(max(dot(_e8027, _e8027), 0.0000000001f))), _e6973) + 1f);
                    let _e8039 = (_e8020 + 3i);
                    let _e8043 = global_3.member[_e8039][1u];
                    let _e8048 = (((_e7472 * _e7001.z) * ((0.25f * (_e8033 * _e8033)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8043).y > 0.5f)));
                    let _e8051 = global_3.member[_e8020];
                    let _e8055 = global_3.member[(_e8020 + 1i)];
                    let _e8059 = global_3.member[(_e8020 + 2i)];
                    let _e8062 = global_3.member[_e8039];
                    let _e8064 = unpack2x16float(_e8051.x);
                    let _e8066 = unpack2x16float(_e8051.y);
                    let _e8068 = unpack2x16float(_e8051.z);
                    let _e8070 = unpack2x16float(_e8051.w);
                    let _e8072 = unpack2x16float(_e8055.x);
                    let _e8074 = unpack2x16float(_e8055.y);
                    let _e8076 = unpack2x16float(_e8055.z);
                    let _e8078 = unpack2x16float(_e8055.w);
                    let _e8080 = unpack2x16float(_e8059.x);
                    let _e8082 = unpack2x16float(_e8059.y);
                    let _e8084 = unpack2x16float(_e8059.z);
                    let _e8086 = unpack2x16float(_e8059.w);
                    let _e8088 = unpack2x16float(_e8062.x);
                    let _e8144 = ((((((((((vec3<f32>(_e8064.x, _e8064.y, _e8066.x) * 0.282095f) + (vec3<f32>(_e8066.y, _e8068.x, _e8068.y) * _e7002)) + (vec3<f32>(_e8070.x, _e8070.y, _e8072.x) * _e7003)) + (vec3<f32>(_e8072.y, _e8074.x, _e8074.y) * _e7004)) + (vec3<f32>(_e8076.x, _e8076.y, _e8078.x) * _e7006)) + (vec3<f32>(_e8078.y, _e8080.x, _e8080.y) * _e7008)) + (vec3<f32>(_e8082.x, _e8082.y, _e8084.x) * _e7012)) + (vec3<f32>(_e8084.y, _e8086.x, _e8086.y) * _e7013)) + (vec3<f32>(_e8088.x, _e8088.y, unpack2x16float(_e8062.y).x) * _e7017)) * _e8048);
                    let _e8149 = (((((((vec4<f32>(_e7159.x, _e7159.y, _e7159.z, _e7063) + vec4<f32>(_e7300.x, _e7300.y, _e7300.z, _e7204)) + vec4<f32>(_e7442.x, _e7442.y, _e7442.z, _e7346)) + vec4<f32>(_e7583.x, _e7583.y, _e7583.z, _e7487)) + vec4<f32>(_e7724.x, _e7724.y, _e7724.z, _e7628)) + vec4<f32>(_e7864.x, _e7864.y, _e7864.z, _e7768)) + vec4<f32>(_e8004.x, _e8004.y, _e8004.z, _e7908)) + vec4<f32>(_e8144.x, _e8144.y, _e8144.z, _e8048));
                    phi_24165_ = _e6894;
                    if (_e8149.w > 0.00001f) {
                        phi_24165_ = mix(_e6894, ((max(_e8149.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8149.w)) * _e6963.z), vec3(_e6951));
                    }
                    let _e8161 = phi_24165_;
                    phi_24164_ = _e8161;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8163 = phi_24164_;
                    phi_23961_ = _e8163;
                    phi_23960_ = (_e6896 + 1i);
                }
            }
            let _e8462 = local_67;
            phi_23962_ = _e8462;
        }
        let _e8166 = phi_23962_;
        phi_23993_ = (_e8166 * _e1697);
    }
    let _e8169 = phi_23993_;
    let _e8172 = global.member_33[3u];
    phi_23994_ = _e8169;
    if (_e8172 > 0.5f) {
        phi_23994_ = (_e8169 / (vec3<f32>(1f, 1f, 1f) + _e8169));
    }
    let _e8177 = phi_23994_;
    global_31 = vec4<f32>(_e8177.x, _e8177.y, _e8177.z, ((_e457 * _e460) * _e447.w));
    let _e8182 = global_33;
    let _e8183 = global_34;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8183.w <= 0f) {
                phi_23995_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_23995_ = (((_e8183.xy / vec2(_e8183.w)) - (_e8182.xy / vec2(_e8182.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8197 = phi_23995_;
    global_32 = _e8197;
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

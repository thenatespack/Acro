// Generated from mesh_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 426dae7ec8389374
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
    var phi_22610_: vec2<f32>;
    var phi_22611_: vec2<f32>;
    var phi_22612_: vec2<f32>;
    var phi_22613_: vec2<f32>;
    var phi_22614_: vec2<f32>;
    var phi_22615_: vec2<f32>;
    var phi_22616_: vec2<f32>;
    var phi_22617_: vec2<f32>;
    var phi_22618_: vec2<f32>;
    var phi_22619_: vec4<f32>;
    var phi_22620_: vec4<f32>;
    var phi_22621_: vec4<f32>;
    var phi_22792_: vec4<f32>;
    var phi_22770_: vec2<f32>;
    var phi_22743_: vec4<f32>;
    var phi_22723_: vec2<f32>;
    var phi_22698_: vec4<f32>;
    var phi_22679_: vec2<f32>;
    var phi_22660_: vec3<f32>;
    var phi_22640_: vec3<f32>;
    var phi_22622_: vec4<f32>;
    var phi_22625_: vec3<f32>;
    var phi_22623_: f32;
    var local_28: vec3<f32>;
    var phi_23421_: vec2<f32>;
    var phi_23362_: f32;
    var phi_22907_: vec3<f32>;
    var phi_22628_: vec3<f32>;
    var phi_22655_: vec3<f32>;
    var phi_23260_: vec4<f32>;
    var phi_22637_: vec3<f32>;
    var phi_22629_: vec3<f32>;
    var phi_22710_: vec2<f32>;
    var phi_22711_: vec3<f32>;
    var phi_22761_: vec3<f32>;
    var phi_22754_: vec2<f32>;
    var phi_22755_: vec3<f32>;
    var phi_22810_: vec3<f32>;
    var phi_22803_: vec2<f32>;
    var phi_22804_: vec3<f32>;
    var phi_22811_: vec3<f32>;
    var phi_22631_: vec2<f32>;
    var phi_22632_: vec3<f32>;
    var phi_22817_: vec3<f32>;
    var phi_22816_: vec3<f32>;
    var phi_22815_: vec3<f32>;
    var phi_22812_: f32;
    var phi_4290_: bool;
    var phi_23492_: vec3<f32>;
    var phi_22818_: i32;
    var phi_6927_: bool;
    var local_29: i32;
    var local_30: i32;
    var local_31: i32;
    var phi_7040_: bool;
    var phi_7047_: bool;
    var phi_7054_: bool;
    var local_32: i32;
    var local_33: i32;
    var local_34: i32;
    var phi_22823_: f32;
    var phi_22820_: i32;
    var phi_22829_: f32;
    var phi_22826_: i32;
    var local_35: f32;
    var phi_22830_: f32;
    var phi_22831_: f32;
    var local_36: i32;
    var local_37: i32;
    var local_38: i32;
    var phi_7327_: bool;
    var phi_7334_: bool;
    var phi_7341_: bool;
    var phi_22843_: f32;
    var phi_22840_: i32;
    var phi_22849_: f32;
    var phi_22846_: i32;
    var local_39: f32;
    var phi_22850_: f32;
    var phi_22851_: f32;
    var phi_22872_: f32;
    var phi_22869_: vec3<f32>;
    var phi_22871_: f32;
    var phi_22868_: vec3<f32>;
    var phi_22874_: vec3<f32>;
    var phi_22873_: f32;
    var phi_23539_: f32;
    var phi_23473_: vec3<f32>;
    var phi_23130_: vec4<f32>;
    var phi_23204_: vec4<f32>;
    var phi_23205_: vec4<f32>;
    var phi_23206_: vec4<f32>;
    var phi_23207_: f32;
    var phi_23232_: vec4<f32>;
    var phi_23244_: vec4<f32>;
    var phi_23245_: vec4<f32>;
    var phi_23246_: vec4<f32>;
    var phi_23299_: f32;
    var phi_23641_: f32;
    var phi_24168_: vec3<f32>;
    var phi_24167_: i32;
    var local_40: vec3<f32>;
    var phi_24169_: vec3<f32>;
    var phi_24179_: vec3<f32>;
    var phi_24178_: i32;
    var local_41: vec3<f32>;
    var phi_24180_: vec3<f32>;
    var phi_24186_: vec3<f32>;
    var phi_24185_: i32;
    var phi_24447_: f32;
    var phi_24485_: vec3<f32>;
    var phi_24484_: vec3<f32>;
    var local_42: vec3<f32>;
    var phi_24196_: vec3<f32>;
    var phi_24197_: vec3<f32>;
    var phi_24193_: u32;
    var phi_11014_: bool;
    var phi_11021_: bool;
    var phi_11028_: bool;
    var phi_11035_: bool;
    var phi_24353_: f32;
    var phi_24350_: i32;
    var phi_24359_: f32;
    var phi_24356_: i32;
    var local_43: f32;
    var phi_24360_: f32;
    var phi_11105_: bool;
    var phi_24338_: i32;
    var phi_24337_: i32;
    var phi_24335_: f32;
    var phi_24342_: f32;
    var phi_24339_: i32;
    var phi_24348_: f32;
    var phi_24345_: i32;
    var local_44: f32;
    var phi_24349_: f32;
    var phi_24361_: f32;
    var phi_24412_: vec3<f32>;
    var phi_24195_: vec3<f32>;
    var phi_23329_: vec4<f32>;
    var phi_23343_: vec4<f32>;
    var phi_23344_: vec4<f32>;
    var phi_23345_: vec4<f32>;
    var phi_23482_: f32;
    var phi_23464_: f32;
    var phi_23524_: vec3<f32>;
    var phi_23523_: vec3<f32>;
    var phi_23528_: f32;
    var phi_23527_: f32;
    var phi_23655_: vec3<f32>;
    var phi_23559_: vec3<f32>;
    var phi_23558_: i32;
    var local_45: vec3<f32>;
    var phi_23562_: i32;
    var phi_23563_: i32;
    var phi_23569_: i32;
    var phi_23570_: i32;
    var phi_23613_: vec3<f32>;
    var phi_23601_: vec2<f32>;
    var phi_23577_: vec3<f32>;
    var phi_4839_: bool;
    var phi_23597_: f32;
    var phi_23596_: vec3<f32>;
    var phi_23595_: i32;
    var local_46: vec3<f32>;
    var local_47: f32;
    var phi_23598_: vec3<f32>;
    var phi_23622_: vec3<f32>;
    var phi_23662_: vec3<f32>;
    var phi_23661_: i32;
    var phi_24162_: f32;
    var phi_24455_: vec3<f32>;
    var phi_24454_: vec3<f32>;
    var phi_23663_: vec3<f32>;
    var phi_23686_: i32;
    var phi_23687_: i32;
    var phi_23693_: i32;
    var phi_23694_: i32;
    var phi_23700_: vec3<f32>;
    var phi_23782_: vec3<f32>;
    var phi_23716_: f32;
    var phi_23715_: i32;
    var phi_23717_: f32;
    var phi_23718_: vec3<f32>;
    var phi_23719_: vec3<f32>;
    var phi_23720_: i32;
    var phi_23721_: i32;
    var phi_23727_: vec2<u32>;
    var phi_23729_: vec2<u32>;
    var phi_23732_: vec2<u32>;
    var phi_23733_: vec2<u32>;
    var phi_23734_: i32;
    var phi_23735_: i32;
    var phi_23741_: vec2<u32>;
    var phi_23743_: vec2<u32>;
    var phi_23746_: vec2<u32>;
    var phi_23747_: vec2<u32>;
    var phi_24469_: vec3<f32>;
    var phi_24468_: f32;
    var local_48: f32;
    var local_49: vec3<f32>;
    var phi_4957_: bool;
    var phi_23857_: f32;
    var phi_23856_: vec3<f32>;
    var phi_23855_: i32;
    var local_50: vec3<f32>;
    var local_51: f32;
    var phi_23858_: vec3<f32>;
    var phi_23892_: vec3<f32>;
    var phi_23891_: vec3<f32>;
    var phi_24128_: vec3<f32>;
    var phi_24127_: vec3<f32>;
    var phi_23993_: u32;
    var phi_17052_: bool;
    var phi_17059_: bool;
    var phi_17066_: bool;
    var phi_17073_: bool;
    var phi_24012_: f32;
    var phi_24009_: i32;
    var phi_24018_: f32;
    var phi_24015_: i32;
    var local_52: f32;
    var phi_24019_: f32;
    var phi_17143_: bool;
    var phi_23997_: i32;
    var phi_23996_: i32;
    var phi_23994_: f32;
    var phi_24001_: f32;
    var phi_23998_: i32;
    var phi_24007_: f32;
    var phi_24004_: i32;
    var local_53: f32;
    var phi_24008_: f32;
    var phi_24020_: f32;
    var phi_24125_: vec3<f32>;
    var phi_24198_: vec3<f32>;
    var phi_24194_: vec3<f32>;
    var phi_24277_: f32;
    var phi_24280_: f32;
    var phi_24290_: vec3<f32>;
    var phi_24289_: i32;
    var local_54: vec3<f32>;
    var phi_24291_: vec3<f32>;
    var phi_24295_: vec3<f32>;
    var phi_24294_: i32;
    var phi_24330_: f32;
    var phi_24499_: vec3<f32>;
    var phi_24498_: vec3<f32>;
    var phi_24296_: vec3<f32>;
    var phi_24327_: vec3<f32>;
    var phi_24328_: vec3<f32>;
    var phi_24329_: vec2<f32>;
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

    let _e274 = global_8.member_2;
    let _e276 = global_24;
    let _e280 = global_8.member_2[2u];
    let _e283 = global_8.member_3;
    let _e288 = global_8.member_3[2u];
    let _e290 = vec2<f32>((dot(_e274.xy, _e276) + _e280), (dot(_e283.xy, _e276) + _e288));
    let _e293 = global_8.member_7[0u];
    let _e294 = (_e293 > 0f);
    if _e294 {
        let _e297 = global_8.member_7[1u];
        let _e298 = global_12;
        let _e299 = global_13;
        let _e300 = global_14;
        let _e303 = global_9;
        let _e306 = normalize((transpose(mat3x3<f32>(_e298, _e299, _e300)) * normalize(_e303)));
        let _e309 = max((abs(_e306) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e310 = (_e309 * _e309);
        let _e318 = (_e310 / vec3(max(((_e310.x + _e310.y) + _e310.z), 0.00000001f)));
        let _e319 = global_11;
        let _e320 = (_e319 * _e293);
        let _e321 = dpdx(_e319);
        let _e322 = (_e321 * _e293);
        let _e323 = dpdy(_e319);
        let _e324 = (_e323 * _e293);
        let _e326 = global_8.member_7;
        let _e327 = _e326.zw;
        let _e330 = ((_e297 > 0.5f) && (_e297 < 1.5f));
        if _e330 {
            phi_22610_ = _e320.yz;
        } else {
            phi_22610_ = vec2<f32>(_e320.z, -(_e320.y));
        }
        let _e337 = phi_22610_;
        let _e338 = (_e337 + _e327);
        let _e339 = (_e297 > 1.5f);
        if _e339 {
            phi_22611_ = _e320.zx;
        } else {
            phi_22611_ = _e320.xz;
        }
        let _e343 = phi_22611_;
        let _e344 = (_e343 + _e327);
        if _e330 {
            phi_22612_ = _e320.yx;
        } else {
            phi_22612_ = vec2<f32>(_e320.x, -(_e320.y));
        }
        let _e351 = phi_22612_;
        let _e352 = (_e351 + _e327);
        if _e330 {
            phi_22613_ = _e322.yz;
        } else {
            phi_22613_ = vec2<f32>(_e322.z, -(_e322.y));
        }
        let _e359 = phi_22613_;
        if _e330 {
            phi_22614_ = _e324.yz;
        } else {
            phi_22614_ = vec2<f32>(_e324.z, -(_e324.y));
        }
        let _e366 = phi_22614_;
        let _e371 = vec4<f32>(_e359.x, _e359.y, _e366.x, _e366.y);
        if _e339 {
            phi_22615_ = _e322.zx;
        } else {
            phi_22615_ = _e322.xz;
        }
        let _e375 = phi_22615_;
        if _e339 {
            phi_22616_ = _e324.zx;
        } else {
            phi_22616_ = _e324.xz;
        }
        let _e379 = phi_22616_;
        let _e384 = vec4<f32>(_e375.x, _e375.y, _e379.x, _e379.y);
        if _e330 {
            phi_22617_ = _e322.yx;
        } else {
            phi_22617_ = vec2<f32>(_e322.x, -(_e322.y));
        }
        let _e391 = phi_22617_;
        if _e330 {
            phi_22618_ = _e324.yx;
        } else {
            phi_22618_ = vec2<f32>(_e324.x, -(_e324.y));
        }
        let _e398 = phi_22618_;
        let _e403 = vec4<f32>(_e391.x, _e391.y, _e398.x, _e398.y);
        phi_22619_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e318.x > 0f) {
            let _e408 = textureSampleGrad(global_25, global_5, _e338, _e371.xy, _e371.zw);
            phi_22619_ = (_e408 * _e318.x);
        }
        let _e411 = phi_22619_;
        phi_22620_ = _e411;
        if (_e318.y > 0f) {
            let _e416 = textureSampleGrad(global_25, global_5, _e344, _e384.xy, _e384.zw);
            phi_22620_ = (_e411 + (_e416 * _e318.y));
        }
        let _e420 = phi_22620_;
        phi_22621_ = _e420;
        if (_e318.z > 0f) {
            let _e425 = textureSampleGrad(global_25, global_5, _e352, _e403.xy, _e403.zw);
            phi_22621_ = (_e420 + (_e425 * _e318.z));
        }
        let _e429 = phi_22621_;
        phi_22792_ = _e403;
        phi_22770_ = _e352;
        phi_22743_ = _e384;
        phi_22723_ = _e344;
        phi_22698_ = _e371;
        phi_22679_ = _e338;
        phi_22660_ = _e318;
        phi_22640_ = _e306;
        phi_22622_ = _e429;
    } else {
        let _e430 = textureSample(global_25, global_5, _e290);
        phi_22792_ = vec4<f32>();
        phi_22770_ = vec2<f32>();
        phi_22743_ = vec4<f32>();
        phi_22723_ = vec2<f32>();
        phi_22698_ = vec4<f32>();
        phi_22679_ = vec2<f32>();
        phi_22660_ = vec3<f32>();
        phi_22640_ = vec3<f32>();
        phi_22622_ = _e430;
    }
    let _e432 = phi_22792_;
    let _e434 = phi_22770_;
    let _e436 = phi_22743_;
    let _e438 = phi_22723_;
    let _e440 = phi_22698_;
    let _e442 = phi_22679_;
    let _e444 = phi_22660_;
    let _e446 = phi_22640_;
    let _e448 = phi_22622_;
    let _e449 = global_26;
    let _e450 = _e449.xyz;
    let _e452 = global_8.member;
    let _e455 = _e448.xyz;
    let _e456 = ((_e450 * _e452.xyz) * _e455);
    let _e458 = global_26[3u];
    let _e461 = global_8.member[3u];
    let _e467 = global_8.member_1[0u];
    phi_22625_ = _e456;
    if (_e467 > 0.5f) {
        let _e469 = global_17;
        let _e472 = floor((_e469.xz * vec2<f32>(0.5f, 0.5f)));
        let _e476 = abs((_e472.x + _e472.y));
        phi_22625_ = (_e456 * select(0.75f, 1f, ((_e476 - (floor((_e476 / 2f)) * 2f)) < 0.5f)));
    }
    let _e485 = phi_22625_;
    let _e488 = global_8.member_3[3u];
    phi_23421_ = vec2<f32>(0f, 0f);
    phi_23362_ = 0f;
    phi_22907_ = _e485;
    if (_e488 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e493 = global_8.member_2[3u];
                let _e495 = vec4<f32>(_e493, _e488, 0f, 0f).xyy;
                let _e497 = floor((_e495 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e499 = (_e495 - (_e497 * 65536f));
                let _e501 = floor((_e499 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e503 = (_e499 - (_e501 * 256f));
                let _e515 = (_e497.y - 128f);
                let _e522 = (floor((_e515 * 0.03125f)) * 0.33333334f);
                let _e526 = global_9;
                let _e527 = normalize(_e526);
                let _e528 = global_10;
                let _e529 = _e528.xyz;
                let _e530 = dot(_e527, _e529);
                let _e536 = ((_e530 / max(length((_e529 - (_e527 * _e530))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e503.x, _e501.x, _e497.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_55 = (vec2<f32>(_e503.y, _e501.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e536) < -2f) {
                    phi_22623_ = 0f;
                    break;
                }
                let _e539 = global_11;
                let _e540 = (_e539 * (4f * exp2(((_e515 - (floor((_e515 / 32f)) * 32f)) * 0.33333334f))));
                let _e541 = floor(_e540);
                let _e542 = (_e540 - _e541);
                let _e546 = ((_e542 * _e542) * (vec3<f32>(3f, 3f, 3f) - (_e542 * 2f)));
                let _e548 = bitcast<vec3<u32>>(vec3<i32>(_e541));
                let _e557 = ((((_e548.x * 1597334677u) ^ (_e548.y * 3812015801u)) ^ (_e548.z * 2798796415u)) * 1597334677u);
                let _e566 = bitcast<vec3<u32>>(vec3<i32>((_e541 + vec3<f32>(1f, 0f, 0f))));
                let _e575 = ((((_e566.x * 1597334677u) ^ (_e566.y * 3812015801u)) ^ (_e566.z * 2798796415u)) * 1597334677u);
                let _e586 = bitcast<vec3<u32>>(vec3<i32>((_e541 + vec3<f32>(0f, 1f, 0f))));
                let _e595 = ((((_e586.x * 1597334677u) ^ (_e586.y * 3812015801u)) ^ (_e586.z * 2798796415u)) * 1597334677u);
                let _e604 = bitcast<vec3<u32>>(vec3<i32>((_e541 + vec3<f32>(1f, 1f, 0f))));
                let _e613 = ((((_e604.x * 1597334677u) ^ (_e604.y * 3812015801u)) ^ (_e604.z * 2798796415u)) * 1597334677u);
                let _e625 = bitcast<vec3<u32>>(vec3<i32>((_e541 + vec3<f32>(0f, 0f, 1f))));
                let _e634 = ((((_e625.x * 1597334677u) ^ (_e625.y * 3812015801u)) ^ (_e625.z * 2798796415u)) * 1597334677u);
                let _e643 = bitcast<vec3<u32>>(vec3<i32>((_e541 + vec3<f32>(1f, 0f, 1f))));
                let _e652 = ((((_e643.x * 1597334677u) ^ (_e643.y * 3812015801u)) ^ (_e643.z * 2798796415u)) * 1597334677u);
                let _e662 = bitcast<vec3<u32>>(vec3<i32>((_e541 + vec3<f32>(0f, 1f, 1f))));
                let _e671 = ((((_e662.x * 1597334677u) ^ (_e662.y * 3812015801u)) ^ (_e662.z * 2798796415u)) * 1597334677u);
                let _e680 = bitcast<vec3<u32>>(vec3<i32>((_e541 + vec3<f32>(1f, 1f, 1f))));
                let _e689 = ((((_e680.x * 1597334677u) ^ (_e680.y * 3812015801u)) ^ (_e680.z * 2798796415u)) * 1597334677u);
                let _e702 = ((_e540 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e703 = floor(_e702);
                let _e704 = (_e702 - _e703);
                let _e708 = ((_e704 * _e704) * (vec3<f32>(3f, 3f, 3f) - (_e704 * 2f)));
                let _e710 = bitcast<vec3<u32>>(vec3<i32>(_e703));
                let _e719 = ((((_e710.x * 1597334677u) ^ (_e710.y * 3812015801u)) ^ (_e710.z * 2798796415u)) * 1597334677u);
                let _e728 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(1f, 0f, 0f))));
                let _e737 = ((((_e728.x * 1597334677u) ^ (_e728.y * 3812015801u)) ^ (_e728.z * 2798796415u)) * 1597334677u);
                let _e748 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(0f, 1f, 0f))));
                let _e757 = ((((_e748.x * 1597334677u) ^ (_e748.y * 3812015801u)) ^ (_e748.z * 2798796415u)) * 1597334677u);
                let _e766 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(1f, 1f, 0f))));
                let _e775 = ((((_e766.x * 1597334677u) ^ (_e766.y * 3812015801u)) ^ (_e766.z * 2798796415u)) * 1597334677u);
                let _e787 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(0f, 0f, 1f))));
                let _e796 = ((((_e787.x * 1597334677u) ^ (_e787.y * 3812015801u)) ^ (_e787.z * 2798796415u)) * 1597334677u);
                let _e805 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(1f, 0f, 1f))));
                let _e814 = ((((_e805.x * 1597334677u) ^ (_e805.y * 3812015801u)) ^ (_e805.z * 2798796415u)) * 1597334677u);
                let _e824 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(0f, 1f, 1f))));
                let _e833 = ((((_e824.x * 1597334677u) ^ (_e824.y * 3812015801u)) ^ (_e824.z * 2798796415u)) * 1597334677u);
                let _e842 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(1f, 1f, 1f))));
                let _e851 = ((((_e842.x * 1597334677u) ^ (_e842.y * 3812015801u)) ^ (_e842.z * 2798796415u)) * 1597334677u);
                let _e864 = mix(0.45f, 0.05f, _e522);
                phi_22623_ = smoothstep(-(_e864), _e864, ((_e536 + -24.45f) + ((((mix(mix(mix((f32(((_e557 ^ (_e557 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e575 ^ (_e575 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e546.x), mix((f32(((_e595 ^ (_e595 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e613 ^ (_e613 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e546.x), _e546.y), mix(mix((f32(((_e634 ^ (_e634 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e652 ^ (_e652 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e546.x), mix((f32(((_e671 ^ (_e671 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e689 ^ (_e689 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e546.x), _e546.y), _e546.z) * 0.65f) + (mix(mix(mix((f32(((_e719 ^ (_e719 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e737 ^ (_e737 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e708.x), mix((f32(((_e757 ^ (_e757 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e775 ^ (_e775 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e708.x), _e708.y), mix(mix((f32(((_e796 ^ (_e796 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e814 ^ (_e814 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e708.x), mix((f32(((_e833 ^ (_e833 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e851 ^ (_e851 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e708.x), _e708.y), _e708.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e522))));
                break;
            }
        }
        let _e873 = phi_22623_;
        let _e875 = local_28;
        let _e8313 = local_55;
        phi_23421_ = _e8313;
        phi_23362_ = _e873;
        phi_22907_ = mix(_e485, ((_e450 * _e875) * mix(vec3<f32>(1f, 1f, 1f), (_e455 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e873));
    }
    let _e883 = phi_23421_;
    let _e885 = phi_23362_;
    let _e887 = phi_22907_;
    let _e888 = global_9;
    let _e889 = normalize(_e888);
    let _e892 = global_8.member_6[3u];
    let _e893 = (_e892 < -0.5f);
    phi_23260_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_22637_ = _e446;
    phi_22629_ = _e889;
    if _e893 {
        let _e894 = textureSample(global_23, global_5, _e276);
        let _e895 = global_10;
        let _e896 = _e895.xyz;
        let _e899 = (_e896 - (_e889 * dot(_e889, _e896)));
        phi_22628_ = _e889;
        if (dot(_e899, _e899) > 0.000000000001f) {
            let _e902 = normalize(_e899);
            let _e905 = global_10[3u];
            phi_22628_ = normalize((((_e902 * ((_e894.x * 2f) - 1f)) + ((cross(_e889, _e902) * select(1f, -1f, (_e905 < 0f))) * ((_e894.y * 2f) - 1f))) + (_e889 * ((_e894.z * 2f) - 1f))));
        }
        let _e925 = phi_22628_;
        phi_22655_ = _e446;
        if _e294 {
            let _e926 = global_12;
            let _e927 = global_13;
            let _e928 = global_14;
            phi_22655_ = normalize((transpose(mat3x3<f32>(_e926, _e927, _e928)) * _e925));
        }
        let _e934 = phi_22655_;
        phi_23260_ = _e894;
        phi_22637_ = _e934;
        phi_22629_ = _e925;
    }
    let _e936 = phi_23260_;
    let _e938 = phi_22637_;
    let _e940 = phi_22629_;
    let _e943 = global_8.member_6[1u];
    let _e944 = (_e943 > 0.5f);
    if (_e944 && _e294) {
        let _e948 = global_8.member_7[1u];
        let _e951 = ((_e948 > 0.5f) && (_e948 < 1.5f));
        let _e953 = sign((_e938 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_22761_ = vec3<f32>(0f, 0f, 0f);
        if (_e444.x > 0f) {
            let _e956 = vec3(_e951);
            let _e957 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e956);
            let _e958 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e956);
            let _e960 = vec3<f32>(_e953.x, 0f, 0f);
            let _e963 = textureSampleGrad(global_15, global_5, _e442, _e440.xy, _e440.zw);
            let _e966 = global_8.member_6[2u];
            if (_e966 > 0.5f) {
                if (_e966 > 1.5f) {
                    phi_22710_ = _e963.xw;
                } else {
                    phi_22710_ = _e963.xy;
                }
                let _e972 = phi_22710_;
                let _e974 = ((_e972 * 2f) - vec2<f32>(1f, 1f));
                phi_22711_ = vec3<f32>(_e974.x, _e974.y, sqrt(clamp((1f - dot(_e974, _e974)), 0f, 1f)));
            } else {
                phi_22711_ = ((_e963.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e986 = phi_22711_;
            let _e989 = global_8.member_4[2u];
            let _e991 = (_e986.xy * _e989);
            let _e996 = vec3<f32>(_e991.x, _e986.y, _e986.z);
            let _e1006 = (vec3<f32>(dot(_e938, _e957), dot(_e938, _e958), dot(_e938, _e960)) + vec3<f32>(0f, 0f, 1f));
            let _e1007 = (vec3<f32>(_e996.x, _e991.y, _e996.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1013 = (((_e1006 * dot(_e1006, _e1007)) / vec3(_e1006.z)) - _e1007);
            phi_22761_ = ((((_e957 * _e1013.x) + (_e958 * _e1013.y)) + (_e960 * _e1013.z)) * _e444.x);
        }
        let _e1024 = phi_22761_;
        phi_22810_ = _e1024;
        if (_e444.y > 0f) {
            let _e1028 = vec3((_e948 > 1.5f));
            let _e1029 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1028);
            let _e1030 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1028);
            let _e1032 = vec3<f32>(0f, _e953.y, 0f);
            let _e1035 = textureSampleGrad(global_15, global_5, _e438, _e436.xy, _e436.zw);
            let _e1038 = global_8.member_6[2u];
            if (_e1038 > 0.5f) {
                if (_e1038 > 1.5f) {
                    phi_22754_ = _e1035.xw;
                } else {
                    phi_22754_ = _e1035.xy;
                }
                let _e1044 = phi_22754_;
                let _e1046 = ((_e1044 * 2f) - vec2<f32>(1f, 1f));
                phi_22755_ = vec3<f32>(_e1046.x, _e1046.y, sqrt(clamp((1f - dot(_e1046, _e1046)), 0f, 1f)));
            } else {
                phi_22755_ = ((_e1035.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1058 = phi_22755_;
            let _e1061 = global_8.member_4[2u];
            let _e1063 = (_e1058.xy * _e1061);
            let _e1068 = vec3<f32>(_e1063.x, _e1058.y, _e1058.z);
            let _e1078 = (vec3<f32>(dot(_e938, _e1029), dot(_e938, _e1030), dot(_e938, _e1032)) + vec3<f32>(0f, 0f, 1f));
            let _e1079 = (vec3<f32>(_e1068.x, _e1063.y, _e1068.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1085 = (((_e1078 * dot(_e1078, _e1079)) / vec3(_e1078.z)) - _e1079);
            phi_22810_ = (_e1024 + ((((_e1029 * _e1085.x) + (_e1030 * _e1085.y)) + (_e1032 * _e1085.z)) * _e444.y));
        }
        let _e1097 = phi_22810_;
        phi_22811_ = _e1097;
        if (_e444.z > 0f) {
            let _e1100 = vec3(_e951);
            let _e1101 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1100);
            let _e1102 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1100);
            let _e1104 = vec3<f32>(0f, 0f, _e953.z);
            let _e1107 = textureSampleGrad(global_15, global_5, _e434, _e432.xy, _e432.zw);
            let _e1110 = global_8.member_6[2u];
            if (_e1110 > 0.5f) {
                if (_e1110 > 1.5f) {
                    phi_22803_ = _e1107.xw;
                } else {
                    phi_22803_ = _e1107.xy;
                }
                let _e1116 = phi_22803_;
                let _e1118 = ((_e1116 * 2f) - vec2<f32>(1f, 1f));
                phi_22804_ = vec3<f32>(_e1118.x, _e1118.y, sqrt(clamp((1f - dot(_e1118, _e1118)), 0f, 1f)));
            } else {
                phi_22804_ = ((_e1107.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1130 = phi_22804_;
            let _e1133 = global_8.member_4[2u];
            let _e1135 = (_e1130.xy * _e1133);
            let _e1140 = vec3<f32>(_e1135.x, _e1130.y, _e1130.z);
            let _e1150 = (vec3<f32>(dot(_e938, _e1101), dot(_e938, _e1102), dot(_e938, _e1104)) + vec3<f32>(0f, 0f, 1f));
            let _e1151 = (vec3<f32>(_e1140.x, _e1135.y, _e1140.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1157 = (((_e1150 * dot(_e1150, _e1151)) / vec3(_e1150.z)) - _e1151);
            phi_22811_ = (_e1097 + ((((_e1101 * _e1157.x) + (_e1102 * _e1157.y)) + (_e1104 * _e1157.z)) * _e444.z));
        }
        let _e1169 = phi_22811_;
        let _e1170 = global_12;
        let _e1171 = global_13;
        let _e1172 = global_14;
        let _e1175 = cross(_e1170, _e1171);
        phi_22815_ = normalize(((mat3x3<f32>(cross(_e1171, _e1172), cross(_e1172, _e1170), _e1175) * _e1169) * select(1f, -1f, (dot(_e1175, _e1172) < 0f))));
    } else {
        phi_22816_ = _e940;
        if _e944 {
            let _e1183 = global_10;
            let _e1184 = _e1183.xyz;
            let _e1187 = (_e1184 - (_e940 * dot(_e940, _e1184)));
            phi_22817_ = _e940;
            if (dot(_e1187, _e1187) > 0.000000000001f) {
                let _e1190 = normalize(_e1187);
                let _e1193 = global_10[3u];
                let _e1197 = textureSample(global_15, global_5, _e290);
                let _e1200 = global_8.member_6[2u];
                if (_e1200 > 0.5f) {
                    if (_e1200 > 1.5f) {
                        phi_22631_ = _e1197.xw;
                    } else {
                        phi_22631_ = _e1197.xy;
                    }
                    let _e1206 = phi_22631_;
                    let _e1208 = ((_e1206 * 2f) - vec2<f32>(1f, 1f));
                    phi_22632_ = vec3<f32>(_e1208.x, _e1208.y, sqrt(clamp((1f - dot(_e1208, _e1208)), 0f, 1f)));
                } else {
                    phi_22632_ = ((_e1197.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1220 = phi_22632_;
                let _e1223 = global_8.member_4[2u];
                let _e1225 = (_e1220.xy * _e1223);
                phi_22817_ = normalize((((_e1190 * _e1225.x) + ((cross(_e940, _e1190) * select(1f, -1f, (_e1193 < 0f))) * _e1225.y)) + (_e940 * _e1220.z)));
            }
            let _e1236 = phi_22817_;
            phi_22816_ = _e1236;
        }
        let _e1238 = phi_22816_;
        phi_22815_ = _e1238;
    }
    let _e1240 = phi_22815_;
    let _e1243 = global_8.member_5[3u];
    let _e1244 = (_e1243 > 0.5f);
    if _e1244 {
        let _e1247 = global_8.member_1[2u];
        phi_22812_ = clamp(_e1247, 0f, 1f);
    } else {
        phi_22812_ = 0f;
    }
    let _e1250 = phi_22812_;
    phi_4290_ = _e1244;
    if _e1244 {
        let _e1251 = global_27;
        phi_4290_ = !(_e1251);
    }
    let _e1254 = phi_4290_;
    phi_23492_ = _e1240;
    if (_e1254 && (_e1250 <= 0f)) {
        phi_23492_ = -(_e1240);
    }
    let _e1259 = phi_23492_;
    let _e1261 = global.member_4;
    let _e1263 = normalize(_e1261.xyz);
    let _e1265 = global.member_6;
    let _e1266 = _e1265.xyz;
    let _e1267 = global_17;
    let _e1268 = (_e1266 - _e1267);
    let _e1269 = normalize(_e1268);
    let _e1271 = normalize((_e1263 + _e1269));
    let _e1272 = global_27;
    let _e1274 = (_e889 * select(-1f, 1f, _e1272));
    let _e1276 = global_28[0u];
    let _e1277 = (_e1276 > 0.5f);
    let _e1280 = global.member_5[3u];
    phi_23539_ = 1f;
    phi_23473_ = _e887;
    if ((_e1280 > 0.5f) && _e1277) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1286 = global.member_21[0u];
                let _e1287 = i32(_e1286);
                let _e1289 = global.member_20;
                let _e1294 = global.member_20[3u];
                let _e1295 = (dot(_e1289.xyz, _e1267) + _e1294);
                phi_22818_ = 0i;
                loop {
                    let _e1297 = phi_22818_;
                    local_29 = _e1297;
                    local_30 = _e1297;
                    local_31 = _e1297;
                    local_32 = _e1297;
                    local_33 = _e1297;
                    local_34 = _e1297;
                    local_36 = _e1297;
                    local_37 = _e1297;
                    local_38 = _e1297;
                    let _e1299 = (_e1297 < (_e1287 - 1i));
                    phi_6927_ = _e1299;
                    if _e1299 {
                        let _e1302 = global.member_16[_e1297];
                        phi_6927_ = (_e1295 > _e1302);
                    }
                    let _e1305 = phi_6927_;
                    if _e1305 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_22818_ = (_e1297 + 1i);
                    }
                }
                let _e1309 = local_29;
                let _e1311 = global.member_16[_e1309];
                if (_e1295 > _e1311) {
                    phi_22874_ = vec3<f32>(1f, 1f, 1f);
                    phi_22873_ = 1f;
                    break;
                }
                let _e1315 = local_30;
                let _e1317 = global.member_18[_e1315];
                let _e1319 = (_e1267 + (_e1274 * _e1317));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1323 = local_31;
                        let _e1325 = global.member_14[_e1323];
                        let _e1330 = (_e1325 * vec4<f32>(_e1319.x, _e1319.y, _e1319.z, 1f));
                        let _e1332 = (_e1330.x < 0f);
                        phi_7040_ = _e1332;
                        if !(_e1332) {
                            phi_7040_ = (_e1330.x > 1f);
                        }
                        let _e1336 = phi_7040_;
                        phi_7047_ = _e1336;
                        if !(_e1336) {
                            phi_7047_ = (_e1330.y < 0f);
                        }
                        let _e1341 = phi_7047_;
                        phi_7054_ = _e1341;
                        if !(_e1341) {
                            phi_7054_ = (_e1330.y > 1f);
                        }
                        let _e1346 = phi_7054_;
                        if _e1346 {
                            phi_22831_ = 1f;
                            break;
                        }
                        let _e1348 = local_32;
                        let _e1352 = local_33;
                        let _e1358 = global.member_23;
                        let _e1359 = _e1358.xy;
                        let _e1360 = (vec2<f32>(f32((_e1348 & 1i)), f32((_e1352 >> bitcast<u32>(1i)))) * _e1359);
                        let _e1365 = local_34;
                        let _e1367 = global.member_19[_e1365];
                        let _e1368 = (min(_e1330.z, 1f) - _e1367);
                        let _e1371 = global.member_22;
                        let _e1372 = _e1371.xy;
                        let _e1373 = (_e1372 * 0.5f);
                        let _e1375 = (_e1360 + (_e1330.xy * _e1359));
                        let _e1376 = (_e1360 + _e1373);
                        let _e1378 = ((_e1360 + _e1359) - _e1373);
                        let _e1383 = vec4<f32>(_e1376.x, _e1376.y, _e1378.x, _e1378.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1387 = global.member_22[2u];
                                let _e1388 = i32(_e1387);
                                if (_e1388 <= 0i) {
                                    let _e1392 = clamp(_e1375, _e1383.xy, _e1383.zw);
                                    let _e1397 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1392.x, _e1392.y, _e1368).xy, _e1368);
                                    phi_22830_ = _e1397;
                                    break;
                                }
                                let _e1399 = ((_e1375 / _e1372) + vec2<f32>(0.5f, 0.5f));
                                let _e1400 = floor(_e1399);
                                let _e1401 = (_e1399 - _e1400);
                                let _e1403 = (_e1388 == 1i);
                                if _e1403 {
                                    let _e1404 = (_e1401 * 2f);
                                    local_24[0i] = (vec2<f32>(3f, 3f) - _e1404);
                                    local_24[1i] = (vec2<f32>(1f, 1f) + _e1404);
                                    let _e1410 = local_24[0i];
                                    local_25[0i] = (((vec2<f32>(2f, 2f) - _e1401) / _e1410) - vec2<f32>(1f, 1f));
                                    let _e1414 = local_24[1i];
                                    local_25[1i] = ((_e1401 / _e1414) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1418 = (_e1401 * 3f);
                                    local_24[0i] = (vec2<f32>(4f, 4f) - _e1418);
                                    local_24[1i] = vec2<f32>(7f, 7f);
                                    local_24[2i] = (vec2<f32>(1f, 1f) + _e1418);
                                    let _e1426 = local_24[0i];
                                    local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1401 * 2f)) / _e1426) - vec2<f32>(2f, 2f));
                                    let _e1431 = local_24[1i];
                                    local_25[1i] = ((vec2<f32>(3f, 3f) + _e1401) / _e1431);
                                    let _e1434 = local_24[2i];
                                    local_25[2i] = ((_e1401 / _e1434) + vec2<f32>(2f, 2f));
                                }
                                let _e1439 = select(3i, 2i, _e1403);
                                phi_22823_ = 0f;
                                phi_22820_ = 0i;
                                loop {
                                    let _e1441 = phi_22823_;
                                    let _e1443 = phi_22820_;
                                    local_35 = _e1441;
                                    if (_e1443 < _e1439) {
                                        phi_22829_ = _e1441;
                                        phi_22826_ = 0i;
                                        loop {
                                            let _e1446 = phi_22829_;
                                            let _e1448 = phi_22826_;
                                            local_56 = _e1446;
                                            if (_e1448 < _e1439) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1452 = local_25[_e1448][0u];
                                                let _e1455 = local_25[_e1443][1u];
                                                let _e1461 = clamp((_e1372 * ((_e1400 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1452, _e1455))), _e1383.xy, _e1383.zw);
                                                let _e1464 = local_24[_e1448][0u];
                                                let _e1467 = local_24[_e1443][1u];
                                                let _e1473 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1461.x, _e1461.y, _e1368).xy, _e1368);
                                                phi_22829_ = (_e1446 + ((_e1464 * _e1467) * _e1473));
                                                phi_22826_ = (_e1448 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e8351 = local_56;
                                        phi_22823_ = _e8351;
                                        phi_22820_ = (_e1443 + 1i);
                                    }
                                }
                                let _e1479 = local_35;
                                phi_22830_ = (_e1479 * select(0.0069444445f, 0.0625f, _e1403));
                                break;
                            }
                        }
                        let _e1482 = phi_22830_;
                        phi_22831_ = _e1482;
                        break;
                    }
                }
                let _e1484 = phi_22831_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1486 = local_36;
                let _e1488 = local_26[_e1486];
                let _e1491 = local_37;
                let _e1493 = global.member_17[_e1491];
                phi_22871_ = _e1484;
                phi_22868_ = _e1488;
                if (_e1295 > _e1493) {
                    let _e1497 = ((_e1295 - _e1493) / (_e1311 - _e1493));
                    let _e1499 = local_38;
                    let _e1500 = (_e1499 + 1i);
                    if (_e1500 < _e1287) {
                        let _e1504 = global.member_18[_e1500];
                        let _e1506 = (_e1267 + (_e1274 * _e1504));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1510 = global.member_14[_e1500];
                                let _e1515 = (_e1510 * vec4<f32>(_e1506.x, _e1506.y, _e1506.z, 1f));
                                let _e1517 = (_e1515.x < 0f);
                                phi_7327_ = _e1517;
                                if !(_e1517) {
                                    phi_7327_ = (_e1515.x > 1f);
                                }
                                let _e1521 = phi_7327_;
                                phi_7334_ = _e1521;
                                if !(_e1521) {
                                    phi_7334_ = (_e1515.y < 0f);
                                }
                                let _e1526 = phi_7334_;
                                phi_7341_ = _e1526;
                                if !(_e1526) {
                                    phi_7341_ = (_e1515.y > 1f);
                                }
                                let _e1531 = phi_7341_;
                                if _e1531 {
                                    phi_22851_ = 1f;
                                    break;
                                }
                                let _e1539 = global.member_23;
                                let _e1540 = _e1539.xy;
                                let _e1541 = (vec2<f32>(f32((_e1500 & 1i)), f32((_e1500 >> bitcast<u32>(1i)))) * _e1540);
                                let _e1546 = global.member_19[_e1500];
                                let _e1547 = (min(_e1515.z, 1f) - _e1546);
                                let _e1550 = global.member_22;
                                let _e1551 = _e1550.xy;
                                let _e1552 = (_e1551 * 0.5f);
                                let _e1554 = (_e1541 + (_e1515.xy * _e1540));
                                let _e1555 = (_e1541 + _e1552);
                                let _e1557 = ((_e1541 + _e1540) - _e1552);
                                let _e1562 = vec4<f32>(_e1555.x, _e1555.y, _e1557.x, _e1557.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1566 = global.member_22[2u];
                                        let _e1567 = i32(_e1566);
                                        if (_e1567 <= 0i) {
                                            let _e1571 = clamp(_e1554, _e1562.xy, _e1562.zw);
                                            let _e1576 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1571.x, _e1571.y, _e1547).xy, _e1547);
                                            phi_22850_ = _e1576;
                                            break;
                                        }
                                        let _e1578 = ((_e1554 / _e1551) + vec2<f32>(0.5f, 0.5f));
                                        let _e1579 = floor(_e1578);
                                        let _e1580 = (_e1578 - _e1579);
                                        let _e1582 = (_e1567 == 1i);
                                        if _e1582 {
                                            let _e1583 = (_e1580 * 2f);
                                            local_22[0i] = (vec2<f32>(3f, 3f) - _e1583);
                                            local_22[1i] = (vec2<f32>(1f, 1f) + _e1583);
                                            let _e1589 = local_22[0i];
                                            local_23[0i] = (((vec2<f32>(2f, 2f) - _e1580) / _e1589) - vec2<f32>(1f, 1f));
                                            let _e1593 = local_22[1i];
                                            local_23[1i] = ((_e1580 / _e1593) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1597 = (_e1580 * 3f);
                                            local_22[0i] = (vec2<f32>(4f, 4f) - _e1597);
                                            local_22[1i] = vec2<f32>(7f, 7f);
                                            local_22[2i] = (vec2<f32>(1f, 1f) + _e1597);
                                            let _e1605 = local_22[0i];
                                            local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1580 * 2f)) / _e1605) - vec2<f32>(2f, 2f));
                                            let _e1610 = local_22[1i];
                                            local_23[1i] = ((vec2<f32>(3f, 3f) + _e1580) / _e1610);
                                            let _e1613 = local_22[2i];
                                            local_23[2i] = ((_e1580 / _e1613) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1618 = select(3i, 2i, _e1582);
                                        phi_22843_ = 0f;
                                        phi_22840_ = 0i;
                                        loop {
                                            let _e1620 = phi_22843_;
                                            let _e1622 = phi_22840_;
                                            local_39 = _e1620;
                                            if (_e1622 < _e1618) {
                                                phi_22849_ = _e1620;
                                                phi_22846_ = 0i;
                                                loop {
                                                    let _e1625 = phi_22849_;
                                                    let _e1627 = phi_22846_;
                                                    local_57 = _e1625;
                                                    if (_e1627 < _e1618) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1631 = local_23[_e1627][0u];
                                                        let _e1634 = local_23[_e1622][1u];
                                                        let _e1640 = clamp((_e1551 * ((_e1579 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1631, _e1634))), _e1562.xy, _e1562.zw);
                                                        let _e1643 = local_22[_e1627][0u];
                                                        let _e1646 = local_22[_e1622][1u];
                                                        let _e1652 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1640.x, _e1640.y, _e1547).xy, _e1547);
                                                        phi_22849_ = (_e1625 + ((_e1643 * _e1646) * _e1652));
                                                        phi_22846_ = (_e1627 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8366 = local_57;
                                                phi_22843_ = _e8366;
                                                phi_22840_ = (_e1622 + 1i);
                                            }
                                        }
                                        let _e1658 = local_39;
                                        phi_22850_ = (_e1658 * select(0.0069444445f, 0.0625f, _e1582));
                                        break;
                                    }
                                }
                                let _e1661 = phi_22850_;
                                phi_22851_ = _e1661;
                                break;
                            }
                        }
                        let _e1663 = phi_22851_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1666 = local_27[_e1500];
                        phi_22872_ = mix(_e1484, _e1663, _e1497);
                        phi_22869_ = mix(_e1488, _e1666, vec3(_e1497));
                    } else {
                        phi_22872_ = mix(_e1484, 1f, _e1497);
                        phi_22869_ = _e1488;
                    }
                    let _e1671 = phi_22872_;
                    let _e1673 = phi_22869_;
                    phi_22871_ = _e1671;
                    phi_22868_ = _e1673;
                }
                let _e1675 = phi_22871_;
                let _e1677 = phi_22868_;
                let _e1680 = global.member_22[3u];
                phi_22874_ = select(vec3<f32>(1f, 1f, 1f), _e1677, vec3((_e1680 > 0.5f)));
                phi_22873_ = _e1675;
                break;
            }
        }
        let _e1685 = phi_22874_;
        let _e1687 = phi_22873_;
        phi_23539_ = _e1687;
        phi_23473_ = (_e887 * _e1685);
    }
    let _e1690 = phi_23539_;
    let _e1692 = phi_23473_;
    let _e1694 = global.member_5;
    let _e1698 = global.member_4[3u];
    let _e1699 = (_e1694.xyz * _e1698);
    let _e1700 = (_e892 > 0.5f);
    if _e1700 {
        phi_23207_ = 1f;
    } else {
        let _e1703 = global_8.member_4[3u];
        if _e294 {
            phi_23130_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e444.x > 0f) {
                let _e1708 = textureSampleGrad(global_23, global_5, _e442, _e440.xy, _e440.zw);
                phi_23130_ = (_e1708 * _e444.x);
            }
            let _e1711 = phi_23130_;
            phi_23204_ = _e1711;
            if (_e444.y > 0f) {
                let _e1716 = textureSampleGrad(global_23, global_5, _e438, _e436.xy, _e436.zw);
                phi_23204_ = (_e1711 + (_e1716 * _e444.y));
            }
            let _e1720 = phi_23204_;
            phi_23205_ = _e1720;
            if (_e444.z > 0f) {
                let _e1725 = textureSampleGrad(global_23, global_5, _e434, _e432.xy, _e432.zw);
                phi_23205_ = (_e1720 + (_e1725 * _e444.z));
            }
            let _e1729 = phi_23205_;
            phi_23206_ = _e1729;
        } else {
            let _e1730 = textureSample(global_23, global_5, _e290);
            phi_23206_ = _e1730;
        }
        let _e1732 = phi_23206_;
        phi_23207_ = (1f + (_e1703 * (_e1732.x - 1f)));
    }
    let _e1738 = phi_23207_;
    phi_23299_ = _e1738;
    if _e893 {
        let _e1741 = global_8.member_4[3u];
        if _e294 {
            phi_23232_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e444.x > 0f) {
                let _e1746 = textureSampleGrad(global_29, global_5, _e442, _e440.xy, _e440.zw);
                phi_23232_ = (_e1746 * _e444.x);
            }
            let _e1749 = phi_23232_;
            phi_23244_ = _e1749;
            if (_e444.y > 0f) {
                let _e1754 = textureSampleGrad(global_29, global_5, _e438, _e436.xy, _e436.zw);
                phi_23244_ = (_e1749 + (_e1754 * _e444.y));
            }
            let _e1758 = phi_23244_;
            phi_23245_ = _e1758;
            if (_e444.z > 0f) {
                let _e1763 = textureSampleGrad(global_29, global_5, _e434, _e432.xy, _e432.zw);
                phi_23245_ = (_e1758 + (_e1763 * _e444.z));
            }
            let _e1767 = phi_23245_;
            phi_23246_ = _e1767;
        } else {
            let _e1768 = textureSample(global_29, global_5, _e290);
            phi_23246_ = _e1768;
        }
        let _e1770 = phi_23246_;
        phi_23299_ = ((1f + (_e1741 * (_e1770.x - 1f))) * _e936.w);
    }
    let _e1778 = phi_23299_;
    let _e1780 = global_10[3u];
    let _e1781 = abs(_e1780);
    phi_23641_ = _e1778;
    if (_e1781 > 0f) {
        phi_23641_ = (_e1778 * min(_e1781, 1f));
    }
    let _e1786 = phi_23641_;
    if !(_e1244) {
        let _e1788 = dot(_e1259, _e1263);
        let _e1795 = global_8.member_1[3u];
        let _e1799 = global_8.member_1[2u];
        let _e1806 = global.member_29[0u];
        let _e1807 = (_e1806 > 0.5f);
        if _e1807 {
            let _e1809 = global.member_29;
            let _e1816 = ((_e1809.z * _e1259.x) - (_e1809.w * _e1259.z));
            let _e1820 = ((_e1809.w * _e1259.x) + (_e1809.z * _e1259.z));
            let _e1824 = (1.092548f * _e1816);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1259.y), (0.488603f * _e1820), (0.488603f * _e1816), (_e1824 * _e1259.y), ((1.092548f * _e1259.y) * _e1820), (0.315392f * (((3f * _e1820) * _e1820) - 1f)), (_e1824 * _e1820), (0.546274f * ((_e1816 * _e1816) - (_e1259.y * _e1259.y))));
            phi_24168_ = vec3<f32>(0f, 0f, 0f);
            phi_24167_ = 0i;
            loop {
                let _e1839 = phi_24168_;
                let _e1841 = phi_24167_;
                local_40 = _e1839;
                if (_e1841 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1845 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1841, 0i)), 0i);
                    let _e1848 = local_21[_e1841];
                    phi_24168_ = (_e1839 + (_e1845.xyz * _e1848));
                    phi_24167_ = (_e1841 + 1i);
                }
            }
            let _e1853 = local_40;
            let _e1857 = global.member_29[1u];
            phi_24169_ = (max(_e1853, vec3<f32>(0f, 0f, 0f)) * _e1857);
        } else {
            let _e1860 = global.member_9;
            let _e1863 = global.member_8;
            let _e1872 = global.member_8[3u];
            phi_24169_ = (mix(_e1860.xyz, _e1863.xyz, vec3(((_e1259.y * 0.5f) + 0.5f))) * _e1872);
        }
        let _e1875 = phi_24169_;
        let _e1881 = ((_e1692 * ((_e1875 * _e1786) + ((_e1699 * max(_e1788, 0f)) * _e1690))) + ((_e1699 * ((pow(max(dot(_e1259, _e1271), 0f), _e1795) * _e1799) * step(0f, _e1788))) * _e1690));
        let _e1884 = global.member_34[1u];
        phi_24196_ = _e1881;
        if (_e1884 > 0.5f) {
            if _e1807 {
                let _e1887 = global.member_29;
                let _e1894 = ((_e1887.z * _e1259.x) - (_e1887.w * _e1259.z));
                let _e1898 = ((_e1887.w * _e1259.x) + (_e1887.z * _e1259.z));
                let _e1902 = (1.092548f * _e1894);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1259.y), (0.488603f * _e1898), (0.488603f * _e1894), (_e1902 * _e1259.y), ((1.092548f * _e1259.y) * _e1898), (0.315392f * (((3f * _e1898) * _e1898) - 1f)), (_e1902 * _e1898), (0.546274f * ((_e1894 * _e1894) - (_e1259.y * _e1259.y))));
                phi_24179_ = vec3<f32>(0f, 0f, 0f);
                phi_24178_ = 0i;
                loop {
                    let _e1917 = phi_24179_;
                    let _e1919 = phi_24178_;
                    local_41 = _e1917;
                    if (_e1919 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1923 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1919, 0i)), 0i);
                        let _e1926 = local_20[_e1919];
                        phi_24179_ = (_e1917 + (_e1923.xyz * _e1926));
                        phi_24178_ = (_e1919 + 1i);
                    }
                }
                let _e1931 = local_41;
                let _e1935 = global.member_29[1u];
                phi_24180_ = (max(_e1931, vec3<f32>(0f, 0f, 0f)) * _e1935);
            } else {
                let _e1938 = global.member_9;
                let _e1941 = global.member_8;
                let _e1950 = global.member_8[3u];
                phi_24180_ = (mix(_e1938.xyz, _e1941.xyz, vec3(((_e1259.y * 0.5f) + 0.5f))) * _e1950);
            }
            let _e1953 = phi_24180_;
            let _e1957 = global.member_34[0u];
            phi_24186_ = _e1953;
            phi_24185_ = 0i;
            loop {
                let _e1960 = phi_24186_;
                let _e1962 = phi_24185_;
                local_42 = _e1960;
                if (_e1962 < i32(_e1884)) {
                    let _e1965 = (8i * (i32(_e1957) + _e1962));
                    let _e1969 = global_3.member[(_e1965 + 3i)];
                    let _e1970 = bitcast<vec4<f32>>(_e1969);
                    let _e1973 = global_3.member[_e1965];
                    let _e1974 = bitcast<vec4<f32>>(_e1973);
                    let _e1978 = global_3.member[(_e1965 + 1i)];
                    let _e1979 = bitcast<vec4<f32>>(_e1978);
                    let _e1983 = global_3.member[(_e1965 + 2i)];
                    let _e1984 = bitcast<vec4<f32>>(_e1983);
                    let _e1985 = _e1974.xyz;
                    let _e1989 = _e1979.xyz;
                    let _e1993 = _e1984.xyz;
                    let _e1997 = vec3<f32>((dot(_e1985, _e1267) + _e1974.w), (dot(_e1989, _e1267) + _e1979.w), (dot(_e1993, _e1267) + _e1984.w));
                    let _e1998 = _e1970.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2002 = (_e1998 - abs(_e1997));
                            let _e2007 = min(_e2002.x, min(_e2002.y, _e2002.z));
                            if (_e2007 <= 0f) {
                                phi_24447_ = 0f;
                                break;
                            }
                            if (_e1970.w <= 0f) {
                                phi_24447_ = 1f;
                                break;
                            }
                            let _e2011 = min((_e2007 / _e1970.w), 1f);
                            phi_24447_ = ((_e2011 * _e2011) * (3f - (2f * _e2011)));
                            break;
                        }
                    }
                    let _e2017 = phi_24447_;
                    if (_e2017 <= 0f) {
                        phi_24484_ = _e1960;
                        continue;
                    }
                    let _e2022 = global_3.member[(_e1965 + 4i)];
                    let _e2024 = bitcast<vec4<f32>>(_e2022).xyz;
                    let _e2028 = global_3.member[(_e1965 + 5i)];
                    let _e2029 = bitcast<vec4<f32>>(_e2028);
                    let _e2034 = global_3.member[(_e1965 + 6i)][0u];
                    let _e2035 = bitcast<i32>(_e2034);
                    let _e2036 = dot(_e1985, _e1259);
                    let _e2037 = dot(_e1989, _e1259);
                    let _e2038 = dot(_e1993, _e1259);
                    let _e2039 = vec3<f32>(_e2036, _e2037, _e2038);
                    let _e2045 = ((_e1267 + (_e1259 * _e2029.x)) + (_e1269 * _e2029.y));
                    let _e2060 = clamp(((((vec3<f32>((dot(_e1985, _e2045) + _e1974.w), (dot(_e1989, _e2045) + _e1979.w), (dot(_e1993, _e2045) + _e1984.w)) + _e1998) / max((_e1998 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2024) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2024 - vec3<f32>(1f, 1f, 1f)));
                    let _e2061 = vec3<i32>(_e2024);
                    let _e2065 = min(vec3<i32>(_e2060), max((_e2061 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2067 = (_e2060 - vec3<f32>(_e2065));
                    let _e2068 = (0.488603f * _e2037);
                    let _e2069 = (0.488603f * _e2038);
                    let _e2070 = (0.488603f * _e2036);
                    let _e2071 = (1.092548f * _e2036);
                    let _e2072 = (_e2071 * _e2037);
                    let _e2074 = ((1.092548f * _e2037) * _e2038);
                    let _e2078 = (0.315392f * (((3f * _e2038) * _e2038) - 1f));
                    let _e2079 = (_e2071 * _e2038);
                    let _e2083 = (0.546274f * ((_e2036 * _e2036) - (_e2037 * _e2037)));
                    let _e2084 = (_e2061 - vec3<i32>(1i, 1i, 1i));
                    let _e2085 = min(_e2065, _e2084);
                    let _e2096 = (_e2035 + ((_e2085.x + (_e2061.x * (_e2085.y + (_e2061.y * _e2085.z)))) * 4i));
                    let _e2097 = (vec3<f32>(1f, 1f, 1f) - _e2067);
                    let _e2104 = ((((((vec3<f32>(_e2085) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2024) * _e1998) * 2f) - _e1998) - _e1997);
                    let _e2110 = (dot((_e2104 * inverseSqrt(max(dot(_e2104, _e2104), 0.0000000001f))), _e2039) + 1f);
                    let _e2113 = (_e2097.x * _e2097.y);
                    let _e2120 = (_e2096 + 3i);
                    let _e2124 = global_3.member[_e2120][1u];
                    let _e2129 = (((_e2113 * _e2097.z) * ((0.25f * (_e2110 * _e2110)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2124).y > 0.5f)));
                    let _e2132 = global_3.member[_e2096];
                    let _e2136 = global_3.member[(_e2096 + 1i)];
                    let _e2140 = global_3.member[(_e2096 + 2i)];
                    let _e2143 = global_3.member[_e2120];
                    let _e2145 = unpack2x16float(_e2132.x);
                    let _e2147 = unpack2x16float(_e2132.y);
                    let _e2149 = unpack2x16float(_e2132.z);
                    let _e2151 = unpack2x16float(_e2132.w);
                    let _e2153 = unpack2x16float(_e2136.x);
                    let _e2155 = unpack2x16float(_e2136.y);
                    let _e2157 = unpack2x16float(_e2136.z);
                    let _e2159 = unpack2x16float(_e2136.w);
                    let _e2161 = unpack2x16float(_e2140.x);
                    let _e2163 = unpack2x16float(_e2140.y);
                    let _e2165 = unpack2x16float(_e2140.z);
                    let _e2167 = unpack2x16float(_e2140.w);
                    let _e2169 = unpack2x16float(_e2143.x);
                    let _e2225 = ((((((((((vec3<f32>(_e2145.x, _e2145.y, _e2147.x) * 0.282095f) + (vec3<f32>(_e2147.y, _e2149.x, _e2149.y) * _e2068)) + (vec3<f32>(_e2151.x, _e2151.y, _e2153.x) * _e2069)) + (vec3<f32>(_e2153.y, _e2155.x, _e2155.y) * _e2070)) + (vec3<f32>(_e2157.x, _e2157.y, _e2159.x) * _e2072)) + (vec3<f32>(_e2159.y, _e2161.x, _e2161.y) * _e2074)) + (vec3<f32>(_e2163.x, _e2163.y, _e2165.x) * _e2078)) + (vec3<f32>(_e2165.y, _e2167.x, _e2167.y) * _e2079)) + (vec3<f32>(_e2169.x, _e2169.y, unpack2x16float(_e2143.y).x) * _e2083)) * _e2129);
                    let _e2231 = min((_e2065 + vec3<i32>(1i, 0i, 0i)), _e2084);
                    let _e2240 = (_e2035 + ((_e2231.x + (_e2061.x * (_e2231.y + (_e2061.y * _e2231.z)))) * 4i));
                    let _e2247 = ((((((vec3<f32>(_e2231) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2024) * _e1998) * 2f) - _e1998) - _e1997);
                    let _e2253 = (dot((_e2247 * inverseSqrt(max(dot(_e2247, _e2247), 0.0000000001f))), _e2039) + 1f);
                    let _e2255 = (_e2067.x * _e2097.y);
                    let _e2261 = (_e2240 + 3i);
                    let _e2265 = global_3.member[_e2261][1u];
                    let _e2270 = (((_e2255 * _e2097.z) * ((0.25f * (_e2253 * _e2253)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2265).y > 0.5f)));
                    let _e2273 = global_3.member[_e2240];
                    let _e2277 = global_3.member[(_e2240 + 1i)];
                    let _e2281 = global_3.member[(_e2240 + 2i)];
                    let _e2284 = global_3.member[_e2261];
                    let _e2286 = unpack2x16float(_e2273.x);
                    let _e2288 = unpack2x16float(_e2273.y);
                    let _e2290 = unpack2x16float(_e2273.z);
                    let _e2292 = unpack2x16float(_e2273.w);
                    let _e2294 = unpack2x16float(_e2277.x);
                    let _e2296 = unpack2x16float(_e2277.y);
                    let _e2298 = unpack2x16float(_e2277.z);
                    let _e2300 = unpack2x16float(_e2277.w);
                    let _e2302 = unpack2x16float(_e2281.x);
                    let _e2304 = unpack2x16float(_e2281.y);
                    let _e2306 = unpack2x16float(_e2281.z);
                    let _e2308 = unpack2x16float(_e2281.w);
                    let _e2310 = unpack2x16float(_e2284.x);
                    let _e2366 = ((((((((((vec3<f32>(_e2286.x, _e2286.y, _e2288.x) * 0.282095f) + (vec3<f32>(_e2288.y, _e2290.x, _e2290.y) * _e2068)) + (vec3<f32>(_e2292.x, _e2292.y, _e2294.x) * _e2069)) + (vec3<f32>(_e2294.y, _e2296.x, _e2296.y) * _e2070)) + (vec3<f32>(_e2298.x, _e2298.y, _e2300.x) * _e2072)) + (vec3<f32>(_e2300.y, _e2302.x, _e2302.y) * _e2074)) + (vec3<f32>(_e2304.x, _e2304.y, _e2306.x) * _e2078)) + (vec3<f32>(_e2306.y, _e2308.x, _e2308.y) * _e2079)) + (vec3<f32>(_e2310.x, _e2310.y, unpack2x16float(_e2284.y).x) * _e2083)) * _e2270);
                    let _e2373 = min((_e2065 + vec3<i32>(0i, 1i, 0i)), _e2084);
                    let _e2382 = (_e2035 + ((_e2373.x + (_e2061.x * (_e2373.y + (_e2061.y * _e2373.z)))) * 4i));
                    let _e2389 = ((((((vec3<f32>(_e2373) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2024) * _e1998) * 2f) - _e1998) - _e1997);
                    let _e2395 = (dot((_e2389 * inverseSqrt(max(dot(_e2389, _e2389), 0.0000000001f))), _e2039) + 1f);
                    let _e2397 = (_e2097.x * _e2067.y);
                    let _e2403 = (_e2382 + 3i);
                    let _e2407 = global_3.member[_e2403][1u];
                    let _e2412 = (((_e2397 * _e2097.z) * ((0.25f * (_e2395 * _e2395)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2407).y > 0.5f)));
                    let _e2415 = global_3.member[_e2382];
                    let _e2419 = global_3.member[(_e2382 + 1i)];
                    let _e2423 = global_3.member[(_e2382 + 2i)];
                    let _e2426 = global_3.member[_e2403];
                    let _e2428 = unpack2x16float(_e2415.x);
                    let _e2430 = unpack2x16float(_e2415.y);
                    let _e2432 = unpack2x16float(_e2415.z);
                    let _e2434 = unpack2x16float(_e2415.w);
                    let _e2436 = unpack2x16float(_e2419.x);
                    let _e2438 = unpack2x16float(_e2419.y);
                    let _e2440 = unpack2x16float(_e2419.z);
                    let _e2442 = unpack2x16float(_e2419.w);
                    let _e2444 = unpack2x16float(_e2423.x);
                    let _e2446 = unpack2x16float(_e2423.y);
                    let _e2448 = unpack2x16float(_e2423.z);
                    let _e2450 = unpack2x16float(_e2423.w);
                    let _e2452 = unpack2x16float(_e2426.x);
                    let _e2508 = ((((((((((vec3<f32>(_e2428.x, _e2428.y, _e2430.x) * 0.282095f) + (vec3<f32>(_e2430.y, _e2432.x, _e2432.y) * _e2068)) + (vec3<f32>(_e2434.x, _e2434.y, _e2436.x) * _e2069)) + (vec3<f32>(_e2436.y, _e2438.x, _e2438.y) * _e2070)) + (vec3<f32>(_e2440.x, _e2440.y, _e2442.x) * _e2072)) + (vec3<f32>(_e2442.y, _e2444.x, _e2444.y) * _e2074)) + (vec3<f32>(_e2446.x, _e2446.y, _e2448.x) * _e2078)) + (vec3<f32>(_e2448.y, _e2450.x, _e2450.y) * _e2079)) + (vec3<f32>(_e2452.x, _e2452.y, unpack2x16float(_e2426.y).x) * _e2083)) * _e2412);
                    let _e2515 = min((_e2065 + vec3<i32>(1i, 1i, 0i)), _e2084);
                    let _e2524 = (_e2035 + ((_e2515.x + (_e2061.x * (_e2515.y + (_e2061.y * _e2515.z)))) * 4i));
                    let _e2531 = ((((((vec3<f32>(_e2515) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2024) * _e1998) * 2f) - _e1998) - _e1997);
                    let _e2537 = (dot((_e2531 * inverseSqrt(max(dot(_e2531, _e2531), 0.0000000001f))), _e2039) + 1f);
                    let _e2538 = (_e2067.x * _e2067.y);
                    let _e2544 = (_e2524 + 3i);
                    let _e2548 = global_3.member[_e2544][1u];
                    let _e2553 = (((_e2538 * _e2097.z) * ((0.25f * (_e2537 * _e2537)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2548).y > 0.5f)));
                    let _e2556 = global_3.member[_e2524];
                    let _e2560 = global_3.member[(_e2524 + 1i)];
                    let _e2564 = global_3.member[(_e2524 + 2i)];
                    let _e2567 = global_3.member[_e2544];
                    let _e2569 = unpack2x16float(_e2556.x);
                    let _e2571 = unpack2x16float(_e2556.y);
                    let _e2573 = unpack2x16float(_e2556.z);
                    let _e2575 = unpack2x16float(_e2556.w);
                    let _e2577 = unpack2x16float(_e2560.x);
                    let _e2579 = unpack2x16float(_e2560.y);
                    let _e2581 = unpack2x16float(_e2560.z);
                    let _e2583 = unpack2x16float(_e2560.w);
                    let _e2585 = unpack2x16float(_e2564.x);
                    let _e2587 = unpack2x16float(_e2564.y);
                    let _e2589 = unpack2x16float(_e2564.z);
                    let _e2591 = unpack2x16float(_e2564.w);
                    let _e2593 = unpack2x16float(_e2567.x);
                    let _e2649 = ((((((((((vec3<f32>(_e2569.x, _e2569.y, _e2571.x) * 0.282095f) + (vec3<f32>(_e2571.y, _e2573.x, _e2573.y) * _e2068)) + (vec3<f32>(_e2575.x, _e2575.y, _e2577.x) * _e2069)) + (vec3<f32>(_e2577.y, _e2579.x, _e2579.y) * _e2070)) + (vec3<f32>(_e2581.x, _e2581.y, _e2583.x) * _e2072)) + (vec3<f32>(_e2583.y, _e2585.x, _e2585.y) * _e2074)) + (vec3<f32>(_e2587.x, _e2587.y, _e2589.x) * _e2078)) + (vec3<f32>(_e2589.y, _e2591.x, _e2591.y) * _e2079)) + (vec3<f32>(_e2593.x, _e2593.y, unpack2x16float(_e2567.y).x) * _e2083)) * _e2553);
                    let _e2656 = min((_e2065 + vec3<i32>(0i, 0i, 1i)), _e2084);
                    let _e2665 = (_e2035 + ((_e2656.x + (_e2061.x * (_e2656.y + (_e2061.y * _e2656.z)))) * 4i));
                    let _e2672 = ((((((vec3<f32>(_e2656) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2024) * _e1998) * 2f) - _e1998) - _e1997);
                    let _e2678 = (dot((_e2672 * inverseSqrt(max(dot(_e2672, _e2672), 0.0000000001f))), _e2039) + 1f);
                    let _e2685 = (_e2665 + 3i);
                    let _e2689 = global_3.member[_e2685][1u];
                    let _e2694 = (((_e2113 * _e2067.z) * ((0.25f * (_e2678 * _e2678)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2689).y > 0.5f)));
                    let _e2697 = global_3.member[_e2665];
                    let _e2701 = global_3.member[(_e2665 + 1i)];
                    let _e2705 = global_3.member[(_e2665 + 2i)];
                    let _e2708 = global_3.member[_e2685];
                    let _e2710 = unpack2x16float(_e2697.x);
                    let _e2712 = unpack2x16float(_e2697.y);
                    let _e2714 = unpack2x16float(_e2697.z);
                    let _e2716 = unpack2x16float(_e2697.w);
                    let _e2718 = unpack2x16float(_e2701.x);
                    let _e2720 = unpack2x16float(_e2701.y);
                    let _e2722 = unpack2x16float(_e2701.z);
                    let _e2724 = unpack2x16float(_e2701.w);
                    let _e2726 = unpack2x16float(_e2705.x);
                    let _e2728 = unpack2x16float(_e2705.y);
                    let _e2730 = unpack2x16float(_e2705.z);
                    let _e2732 = unpack2x16float(_e2705.w);
                    let _e2734 = unpack2x16float(_e2708.x);
                    let _e2790 = ((((((((((vec3<f32>(_e2710.x, _e2710.y, _e2712.x) * 0.282095f) + (vec3<f32>(_e2712.y, _e2714.x, _e2714.y) * _e2068)) + (vec3<f32>(_e2716.x, _e2716.y, _e2718.x) * _e2069)) + (vec3<f32>(_e2718.y, _e2720.x, _e2720.y) * _e2070)) + (vec3<f32>(_e2722.x, _e2722.y, _e2724.x) * _e2072)) + (vec3<f32>(_e2724.y, _e2726.x, _e2726.y) * _e2074)) + (vec3<f32>(_e2728.x, _e2728.y, _e2730.x) * _e2078)) + (vec3<f32>(_e2730.y, _e2732.x, _e2732.y) * _e2079)) + (vec3<f32>(_e2734.x, _e2734.y, unpack2x16float(_e2708.y).x) * _e2083)) * _e2694);
                    let _e2797 = min((_e2065 + vec3<i32>(1i, 0i, 1i)), _e2084);
                    let _e2806 = (_e2035 + ((_e2797.x + (_e2061.x * (_e2797.y + (_e2061.y * _e2797.z)))) * 4i));
                    let _e2813 = ((((((vec3<f32>(_e2797) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2024) * _e1998) * 2f) - _e1998) - _e1997);
                    let _e2819 = (dot((_e2813 * inverseSqrt(max(dot(_e2813, _e2813), 0.0000000001f))), _e2039) + 1f);
                    let _e2825 = (_e2806 + 3i);
                    let _e2829 = global_3.member[_e2825][1u];
                    let _e2834 = (((_e2255 * _e2067.z) * ((0.25f * (_e2819 * _e2819)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2829).y > 0.5f)));
                    let _e2837 = global_3.member[_e2806];
                    let _e2841 = global_3.member[(_e2806 + 1i)];
                    let _e2845 = global_3.member[(_e2806 + 2i)];
                    let _e2848 = global_3.member[_e2825];
                    let _e2850 = unpack2x16float(_e2837.x);
                    let _e2852 = unpack2x16float(_e2837.y);
                    let _e2854 = unpack2x16float(_e2837.z);
                    let _e2856 = unpack2x16float(_e2837.w);
                    let _e2858 = unpack2x16float(_e2841.x);
                    let _e2860 = unpack2x16float(_e2841.y);
                    let _e2862 = unpack2x16float(_e2841.z);
                    let _e2864 = unpack2x16float(_e2841.w);
                    let _e2866 = unpack2x16float(_e2845.x);
                    let _e2868 = unpack2x16float(_e2845.y);
                    let _e2870 = unpack2x16float(_e2845.z);
                    let _e2872 = unpack2x16float(_e2845.w);
                    let _e2874 = unpack2x16float(_e2848.x);
                    let _e2930 = ((((((((((vec3<f32>(_e2850.x, _e2850.y, _e2852.x) * 0.282095f) + (vec3<f32>(_e2852.y, _e2854.x, _e2854.y) * _e2068)) + (vec3<f32>(_e2856.x, _e2856.y, _e2858.x) * _e2069)) + (vec3<f32>(_e2858.y, _e2860.x, _e2860.y) * _e2070)) + (vec3<f32>(_e2862.x, _e2862.y, _e2864.x) * _e2072)) + (vec3<f32>(_e2864.y, _e2866.x, _e2866.y) * _e2074)) + (vec3<f32>(_e2868.x, _e2868.y, _e2870.x) * _e2078)) + (vec3<f32>(_e2870.y, _e2872.x, _e2872.y) * _e2079)) + (vec3<f32>(_e2874.x, _e2874.y, unpack2x16float(_e2848.y).x) * _e2083)) * _e2834);
                    let _e2937 = min((_e2065 + vec3<i32>(0i, 1i, 1i)), _e2084);
                    let _e2946 = (_e2035 + ((_e2937.x + (_e2061.x * (_e2937.y + (_e2061.y * _e2937.z)))) * 4i));
                    let _e2953 = ((((((vec3<f32>(_e2937) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2024) * _e1998) * 2f) - _e1998) - _e1997);
                    let _e2959 = (dot((_e2953 * inverseSqrt(max(dot(_e2953, _e2953), 0.0000000001f))), _e2039) + 1f);
                    let _e2965 = (_e2946 + 3i);
                    let _e2969 = global_3.member[_e2965][1u];
                    let _e2974 = (((_e2397 * _e2067.z) * ((0.25f * (_e2959 * _e2959)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2969).y > 0.5f)));
                    let _e2977 = global_3.member[_e2946];
                    let _e2981 = global_3.member[(_e2946 + 1i)];
                    let _e2985 = global_3.member[(_e2946 + 2i)];
                    let _e2988 = global_3.member[_e2965];
                    let _e2990 = unpack2x16float(_e2977.x);
                    let _e2992 = unpack2x16float(_e2977.y);
                    let _e2994 = unpack2x16float(_e2977.z);
                    let _e2996 = unpack2x16float(_e2977.w);
                    let _e2998 = unpack2x16float(_e2981.x);
                    let _e3000 = unpack2x16float(_e2981.y);
                    let _e3002 = unpack2x16float(_e2981.z);
                    let _e3004 = unpack2x16float(_e2981.w);
                    let _e3006 = unpack2x16float(_e2985.x);
                    let _e3008 = unpack2x16float(_e2985.y);
                    let _e3010 = unpack2x16float(_e2985.z);
                    let _e3012 = unpack2x16float(_e2985.w);
                    let _e3014 = unpack2x16float(_e2988.x);
                    let _e3070 = ((((((((((vec3<f32>(_e2990.x, _e2990.y, _e2992.x) * 0.282095f) + (vec3<f32>(_e2992.y, _e2994.x, _e2994.y) * _e2068)) + (vec3<f32>(_e2996.x, _e2996.y, _e2998.x) * _e2069)) + (vec3<f32>(_e2998.y, _e3000.x, _e3000.y) * _e2070)) + (vec3<f32>(_e3002.x, _e3002.y, _e3004.x) * _e2072)) + (vec3<f32>(_e3004.y, _e3006.x, _e3006.y) * _e2074)) + (vec3<f32>(_e3008.x, _e3008.y, _e3010.x) * _e2078)) + (vec3<f32>(_e3010.y, _e3012.x, _e3012.y) * _e2079)) + (vec3<f32>(_e3014.x, _e3014.y, unpack2x16float(_e2988.y).x) * _e2083)) * _e2974);
                    let _e3077 = min((_e2065 + vec3<i32>(1i, 1i, 1i)), _e2084);
                    let _e3086 = (_e2035 + ((_e3077.x + (_e2061.x * (_e3077.y + (_e2061.y * _e3077.z)))) * 4i));
                    let _e3093 = ((((((vec3<f32>(_e3077) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2024) * _e1998) * 2f) - _e1998) - _e1997);
                    let _e3099 = (dot((_e3093 * inverseSqrt(max(dot(_e3093, _e3093), 0.0000000001f))), _e2039) + 1f);
                    let _e3105 = (_e3086 + 3i);
                    let _e3109 = global_3.member[_e3105][1u];
                    let _e3114 = (((_e2538 * _e2067.z) * ((0.25f * (_e3099 * _e3099)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3109).y > 0.5f)));
                    let _e3117 = global_3.member[_e3086];
                    let _e3121 = global_3.member[(_e3086 + 1i)];
                    let _e3125 = global_3.member[(_e3086 + 2i)];
                    let _e3128 = global_3.member[_e3105];
                    let _e3130 = unpack2x16float(_e3117.x);
                    let _e3132 = unpack2x16float(_e3117.y);
                    let _e3134 = unpack2x16float(_e3117.z);
                    let _e3136 = unpack2x16float(_e3117.w);
                    let _e3138 = unpack2x16float(_e3121.x);
                    let _e3140 = unpack2x16float(_e3121.y);
                    let _e3142 = unpack2x16float(_e3121.z);
                    let _e3144 = unpack2x16float(_e3121.w);
                    let _e3146 = unpack2x16float(_e3125.x);
                    let _e3148 = unpack2x16float(_e3125.y);
                    let _e3150 = unpack2x16float(_e3125.z);
                    let _e3152 = unpack2x16float(_e3125.w);
                    let _e3154 = unpack2x16float(_e3128.x);
                    let _e3210 = ((((((((((vec3<f32>(_e3130.x, _e3130.y, _e3132.x) * 0.282095f) + (vec3<f32>(_e3132.y, _e3134.x, _e3134.y) * _e2068)) + (vec3<f32>(_e3136.x, _e3136.y, _e3138.x) * _e2069)) + (vec3<f32>(_e3138.y, _e3140.x, _e3140.y) * _e2070)) + (vec3<f32>(_e3142.x, _e3142.y, _e3144.x) * _e2072)) + (vec3<f32>(_e3144.y, _e3146.x, _e3146.y) * _e2074)) + (vec3<f32>(_e3148.x, _e3148.y, _e3150.x) * _e2078)) + (vec3<f32>(_e3150.y, _e3152.x, _e3152.y) * _e2079)) + (vec3<f32>(_e3154.x, _e3154.y, unpack2x16float(_e3128.y).x) * _e2083)) * _e3114);
                    let _e3215 = (((((((vec4<f32>(_e2225.x, _e2225.y, _e2225.z, _e2129) + vec4<f32>(_e2366.x, _e2366.y, _e2366.z, _e2270)) + vec4<f32>(_e2508.x, _e2508.y, _e2508.z, _e2412)) + vec4<f32>(_e2649.x, _e2649.y, _e2649.z, _e2553)) + vec4<f32>(_e2790.x, _e2790.y, _e2790.z, _e2694)) + vec4<f32>(_e2930.x, _e2930.y, _e2930.z, _e2834)) + vec4<f32>(_e3070.x, _e3070.y, _e3070.z, _e2974)) + vec4<f32>(_e3210.x, _e3210.y, _e3210.z, _e3114));
                    phi_24485_ = _e1960;
                    if (_e3215.w > 0.00001f) {
                        phi_24485_ = mix(_e1960, ((max(_e3215.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3215.w)) * _e2029.z), vec3(_e2017));
                    }
                    let _e3227 = phi_24485_;
                    phi_24484_ = _e3227;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3229 = phi_24484_;
                    phi_24186_ = _e3229;
                    phi_24185_ = (_e1962 + 1i);
                }
            }
            let _e3232 = local_42;
            phi_24196_ = (_e1881 + ((_e1692 * (_e3232 - _e1953)) * _e1786));
        }
        let _e3238 = phi_24196_;
        let _e3241 = global.member_13[3u];
        phi_24195_ = _e3238;
        if (_e3241 > 0.5f) {
            let _e3244 = global.member_11;
            let _e3249 = global.member_11[3u];
            let _e3251 = global_20;
            let _e3254 = global.member_12;
            let _e3259 = global.member_13;
            let _e3262 = clamp(floor((_e3251.xy * _e3254.xy)), vec2<f32>(0f, 0f), (_e3259.xy - vec2<f32>(1f, 1f)));
            let _e3267 = global.member_12[2u];
            let _e3271 = global.member_12[3u];
            let _e3276 = global.member_13[2u];
            let _e3281 = global.member_13[1u];
            let _e3287 = global.member_13[0u];
            let _e3291 = u32(((((clamp(floor(((log2(max((dot(_e3244.xyz, _e1267) + _e3249), 0.000001f)) * _e3267) + _e3271)), 0f, (_e3276 - 1f)) * _e3281) + _e3262.y) * _e3287) + _e3262.x));
            let _e3298 = global_21.member[(_e3291 >> bitcast<u32>(2i))][(_e3291 & 3u)];
            let _e3299 = (_e3298 & 65535u);
            phi_24197_ = _e3238;
            phi_24193_ = _e3299;
            loop {
                let _e3303 = phi_24197_;
                let _e3305 = phi_24193_;
                local_61 = _e3303;
                if (_e3305 < (_e3299 + (_e3298 >> bitcast<u32>(16i)))) {
                    let _e3308 = (_e3305 / 3u);
                    let _e3315 = global_22.member[(_e3308 >> bitcast<u32>(2i))][(_e3308 & 3u)];
                    let _e3321 = ((_e3315 >> bitcast<u32>(((_e3305 - (_e3308 * 3u)) * 10u))) & 1023u);
                    let _e3324 = global_16.member[_e3321];
                    let _e3326 = (_e3324.xyz - _e1267);
                    let _e3327 = dot(_e3326, _e3326);
                    let _e3329 = (_e3327 * _e3324.w);
                    let _e3332 = clamp((1f - (_e3329 * _e3329)), 0f, 1f);
                    let _e3335 = (_e3326 * inverseSqrt(max(_e3327, 0.00000001f)));
                    let _e3338 = global_18.member[_e3321];
                    let _e3341 = global_19.member[_e3321];
                    let _e3349 = clamp(((dot(-(_e3335), _e3341.xyz) * _e3338.w) + _e3341.w), 0f, 1f);
                    let _e3356 = (_e3338.xyz * ((((_e3332 * _e3332) * _e3349) * _e3349) / max(_e3327, 0.0001f)));
                    phi_24412_ = _e3356;
                    if _e1277 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3360 = global.member_21[2u];
                                let _e3361 = u32(_e3360);
                                if (_e3321 < _e3361) {
                                    let _e3365 = global.member_26[_e3321];
                                    let _e3368 = global.member_15[_e3321];
                                    let _e3377 = (_e3365.z * max((_e3368 * vec4<f32>(_e1267.x, _e1267.y, _e1267.z, 1f)).w, 0f));
                                    let _e3380 = global.member_25[0u];
                                    let _e3386 = global.member_25[1u];
                                    let _e3389 = ((_e1267 + (_e1274 * (_e3377 * _e3380))) + (_e3335 * (_e3377 * _e3386)));
                                    let _e3394 = (_e3368 * vec4<f32>(_e3389.x, _e3389.y, _e3389.z, 1f));
                                    if (_e3394.w <= 0f) {
                                        phi_24361_ = 1f;
                                        break;
                                    }
                                    let _e3399 = (_e3394.xyz / vec3(_e3394.w));
                                    let _e3401 = (_e3399.x < 0f);
                                    phi_11014_ = _e3401;
                                    if !(_e3401) {
                                        phi_11014_ = (_e3399.x > 1f);
                                    }
                                    let _e3405 = phi_11014_;
                                    phi_11021_ = _e3405;
                                    if !(_e3405) {
                                        phi_11021_ = (_e3399.y < 0f);
                                    }
                                    let _e3410 = phi_11021_;
                                    phi_11028_ = _e3410;
                                    if !(_e3410) {
                                        phi_11028_ = (_e3399.y > 1f);
                                    }
                                    let _e3415 = phi_11028_;
                                    phi_11035_ = _e3415;
                                    if !(_e3415) {
                                        phi_11035_ = (_e3399.z > 1f);
                                    }
                                    let _e3420 = phi_11035_;
                                    if _e3420 {
                                        phi_24361_ = 1f;
                                        break;
                                    }
                                    let _e3423 = _e3365.xy;
                                    let _e3425 = global.member_23;
                                    let _e3426 = _e3425.zw;
                                    let _e3428 = global.member_22;
                                    let _e3429 = _e3428.xy;
                                    let _e3430 = (_e3429 * 0.5f);
                                    let _e3432 = (_e3423 + (_e3399.xy * _e3426));
                                    let _e3433 = (_e3423 + _e3430);
                                    let _e3435 = ((_e3423 + _e3426) - _e3430);
                                    let _e3440 = vec4<f32>(_e3433.x, _e3433.y, _e3435.x, _e3435.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3444 = global.member_22[2u];
                                            let _e3445 = i32(_e3444);
                                            if (_e3445 <= 0i) {
                                                let _e3449 = clamp(_e3432, _e3440.xy, _e3440.zw);
                                                let _e3454 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3449.x, _e3449.y, _e3399.z).xy, _e3399.z);
                                                phi_24360_ = _e3454;
                                                break;
                                            }
                                            let _e3456 = ((_e3432 / _e3429) + vec2<f32>(0.5f, 0.5f));
                                            let _e3457 = floor(_e3456);
                                            let _e3458 = (_e3456 - _e3457);
                                            let _e3460 = (_e3445 == 1i);
                                            if _e3460 {
                                                let _e3461 = (_e3458 * 2f);
                                                local_16[0i] = (vec2<f32>(3f, 3f) - _e3461);
                                                local_16[1i] = (vec2<f32>(1f, 1f) + _e3461);
                                                let _e3467 = local_16[0i];
                                                local_17[0i] = (((vec2<f32>(2f, 2f) - _e3458) / _e3467) - vec2<f32>(1f, 1f));
                                                let _e3471 = local_16[1i];
                                                local_17[1i] = ((_e3458 / _e3471) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e3475 = (_e3458 * 3f);
                                                local_16[0i] = (vec2<f32>(4f, 4f) - _e3475);
                                                local_16[1i] = vec2<f32>(7f, 7f);
                                                local_16[2i] = (vec2<f32>(1f, 1f) + _e3475);
                                                let _e3483 = local_16[0i];
                                                local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3458 * 2f)) / _e3483) - vec2<f32>(2f, 2f));
                                                let _e3488 = local_16[1i];
                                                local_17[1i] = ((vec2<f32>(3f, 3f) + _e3458) / _e3488);
                                                let _e3491 = local_16[2i];
                                                local_17[2i] = ((_e3458 / _e3491) + vec2<f32>(2f, 2f));
                                            }
                                            let _e3496 = select(3i, 2i, _e3460);
                                            phi_24353_ = 0f;
                                            phi_24350_ = 0i;
                                            loop {
                                                let _e3498 = phi_24353_;
                                                let _e3500 = phi_24350_;
                                                local_43 = _e3498;
                                                if (_e3500 < _e3496) {
                                                    phi_24359_ = _e3498;
                                                    phi_24356_ = 0i;
                                                    loop {
                                                        let _e3503 = phi_24359_;
                                                        let _e3505 = phi_24356_;
                                                        local_59 = _e3503;
                                                        if (_e3505 < _e3496) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3509 = local_17[_e3505][0u];
                                                            let _e3512 = local_17[_e3500][1u];
                                                            let _e3518 = clamp((_e3429 * ((_e3457 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3509, _e3512))), _e3440.xy, _e3440.zw);
                                                            let _e3521 = local_16[_e3505][0u];
                                                            let _e3524 = local_16[_e3500][1u];
                                                            let _e3530 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3518.x, _e3518.y, _e3399.z).xy, _e3399.z);
                                                            phi_24359_ = (_e3503 + ((_e3521 * _e3524) * _e3530));
                                                            phi_24356_ = (_e3505 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8417 = local_59;
                                                    phi_24353_ = _e8417;
                                                    phi_24350_ = (_e3500 + 1i);
                                                }
                                            }
                                            let _e3536 = local_43;
                                            phi_24360_ = (_e3536 * select(0.0069444445f, 0.0625f, _e3460));
                                            break;
                                        }
                                    }
                                    let _e3539 = phi_24360_;
                                    phi_24361_ = _e3539;
                                    break;
                                }
                                let _e3540 = (_e3321 - _e3361);
                                let _e3543 = global.member_21[3u];
                                if (_e3540 >= u32(_e3543)) {
                                    phi_24361_ = 1f;
                                    break;
                                }
                                let _e3548 = global.member_27[_e3540];
                                let _e3551 = global.member_28[_e3540];
                                let _e3553 = _e3548.xyz;
                                let _e3556 = (_e3548.w * length((_e1267 - _e3553)));
                                let _e3559 = global.member_25[0u];
                                let _e3565 = global.member_25[1u];
                                let _e3569 = (((_e1267 + (_e1274 * (_e3556 * _e3559))) + (_e3335 * (_e3556 * _e3565))) - _e3553);
                                let _e3570 = abs(_e3569);
                                let _e3573 = (_e3570.x >= _e3570.y);
                                phi_11105_ = _e3573;
                                if _e3573 {
                                    phi_11105_ = (_e3570.x >= _e3570.z);
                                }
                                let _e3577 = phi_11105_;
                                if _e3577 {
                                    phi_24337_ = select(1i, 0i, (_e3569.x > 0f));
                                    phi_24335_ = _e3570.x;
                                } else {
                                    let _e3582 = (_e3570.y >= _e3570.z);
                                    if _e3582 {
                                        phi_24338_ = select(3i, 2i, (_e3569.y > 0f));
                                    } else {
                                        phi_24338_ = select(5i, 4i, (_e3569.z > 0f));
                                    }
                                    let _e3590 = phi_24338_;
                                    phi_24337_ = _e3590;
                                    phi_24335_ = select(_e3570.z, _e3570.y, _e3582);
                                }
                                let _e3593 = phi_24337_;
                                let _e3595 = phi_24335_;
                                if (_e3595 <= 0f) {
                                    phi_24361_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3598 = local_18[_e3593];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3601 = local_19[_e3593];
                                let _e3606 = global.member_24[2u];
                                let _e3609 = (vec2<f32>(dot(_e3569, _e3598), dot(_e3569, _e3601)) / vec2((_e3595 * _e3606)));
                                let _e3613 = (_e3551.z + (_e3551.w / _e3595));
                                if (_e3613 > 1f) {
                                    phi_24361_ = 1f;
                                    break;
                                }
                                let _e3628 = global.member_24;
                                let _e3629 = _e3628.xy;
                                let _e3631 = (_e3551.xy + (vec2<f32>(f32((_e3593 - (i32(floor((f32(_e3593) / f32(3i)))) * 3i))), f32((_e3593 / 3i))) * _e3629));
                                let _e3640 = global.member_22;
                                let _e3641 = _e3640.xy;
                                let _e3642 = (_e3641 * 0.5f);
                                let _e3644 = (_e3631 + (vec2<f32>((0.5f + (0.5f * _e3609.x)), (0.5f - (0.5f * _e3609.y))) * _e3629));
                                let _e3645 = (_e3631 + _e3642);
                                let _e3647 = ((_e3631 + _e3629) - _e3642);
                                let _e3652 = vec4<f32>(_e3645.x, _e3645.y, _e3647.x, _e3647.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3656 = global.member_22[2u];
                                        let _e3657 = i32(_e3656);
                                        if (_e3657 <= 0i) {
                                            let _e3661 = clamp(_e3644, _e3652.xy, _e3652.zw);
                                            let _e3666 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3661.x, _e3661.y, _e3613).xy, _e3613);
                                            phi_24349_ = _e3666;
                                            break;
                                        }
                                        let _e3668 = ((_e3644 / _e3641) + vec2<f32>(0.5f, 0.5f));
                                        let _e3669 = floor(_e3668);
                                        let _e3670 = (_e3668 - _e3669);
                                        let _e3672 = (_e3657 == 1i);
                                        if _e3672 {
                                            let _e3673 = (_e3670 * 2f);
                                            local_14[0i] = (vec2<f32>(3f, 3f) - _e3673);
                                            local_14[1i] = (vec2<f32>(1f, 1f) + _e3673);
                                            let _e3679 = local_14[0i];
                                            local_15[0i] = (((vec2<f32>(2f, 2f) - _e3670) / _e3679) - vec2<f32>(1f, 1f));
                                            let _e3683 = local_14[1i];
                                            local_15[1i] = ((_e3670 / _e3683) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e3687 = (_e3670 * 3f);
                                            local_14[0i] = (vec2<f32>(4f, 4f) - _e3687);
                                            local_14[1i] = vec2<f32>(7f, 7f);
                                            local_14[2i] = (vec2<f32>(1f, 1f) + _e3687);
                                            let _e3695 = local_14[0i];
                                            local_15[0i] = (((vec2<f32>(3f, 3f) - (_e3670 * 2f)) / _e3695) - vec2<f32>(2f, 2f));
                                            let _e3700 = local_14[1i];
                                            local_15[1i] = ((vec2<f32>(3f, 3f) + _e3670) / _e3700);
                                            let _e3703 = local_14[2i];
                                            local_15[2i] = ((_e3670 / _e3703) + vec2<f32>(2f, 2f));
                                        }
                                        let _e3708 = select(3i, 2i, _e3672);
                                        phi_24342_ = 0f;
                                        phi_24339_ = 0i;
                                        loop {
                                            let _e3710 = phi_24342_;
                                            let _e3712 = phi_24339_;
                                            local_44 = _e3710;
                                            if (_e3712 < _e3708) {
                                                phi_24348_ = _e3710;
                                                phi_24345_ = 0i;
                                                loop {
                                                    let _e3715 = phi_24348_;
                                                    let _e3717 = phi_24345_;
                                                    local_60 = _e3715;
                                                    if (_e3717 < _e3708) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3721 = local_15[_e3717][0u];
                                                        let _e3724 = local_15[_e3712][1u];
                                                        let _e3730 = clamp((_e3641 * ((_e3669 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3721, _e3724))), _e3652.xy, _e3652.zw);
                                                        let _e3733 = local_14[_e3717][0u];
                                                        let _e3736 = local_14[_e3712][1u];
                                                        let _e3742 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3730.x, _e3730.y, _e3613).xy, _e3613);
                                                        phi_24348_ = (_e3715 + ((_e3733 * _e3736) * _e3742));
                                                        phi_24345_ = (_e3717 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8429 = local_60;
                                                phi_24342_ = _e8429;
                                                phi_24339_ = (_e3712 + 1i);
                                            }
                                        }
                                        let _e3748 = local_44;
                                        phi_24349_ = (_e3748 * select(0.0069444445f, 0.0625f, _e3672));
                                        break;
                                    }
                                }
                                let _e3751 = phi_24349_;
                                phi_24361_ = _e3751;
                                break;
                            }
                        }
                        let _e3753 = phi_24361_;
                        phi_24412_ = (_e3356 * _e3753);
                    }
                    let _e3756 = phi_24412_;
                    let _e3757 = dot(_e1259, _e3335);
                    local_58 = (_e3303 + (((_e1692 * max(_e3757, 0f)) * _e3756) + (_e3756 * ((pow(max(dot(_e1259, normalize((_e3335 + _e1269))), 0f), _e1795) * _e1799) * step(0f, _e3757)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8409 = local_58;
                    phi_24197_ = _e8409;
                    phi_24193_ = (_e3305 + bitcast<u32>(1i));
                }
            }
            let _e8439 = local_61;
            phi_24195_ = _e8439;
        }
        let _e3775 = phi_24195_;
        phi_24194_ = _e3775;
    } else {
        if _e294 {
            phi_23329_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e444.x > 0f) {
                let _e3780 = textureSampleGrad(global_29, global_5, _e442, _e440.xy, _e440.zw);
                phi_23329_ = (_e3780 * _e444.x);
            }
            let _e3783 = phi_23329_;
            phi_23343_ = _e3783;
            if (_e444.y > 0f) {
                let _e3788 = textureSampleGrad(global_29, global_5, _e438, _e436.xy, _e436.zw);
                phi_23343_ = (_e3783 + (_e3788 * _e444.y));
            }
            let _e3792 = phi_23343_;
            phi_23344_ = _e3792;
            if (_e444.z > 0f) {
                let _e3797 = textureSampleGrad(global_29, global_5, _e434, _e432.xy, _e432.zw);
                phi_23344_ = (_e3792 + (_e3797 * _e444.z));
            }
            let _e3801 = phi_23344_;
            phi_23345_ = _e3801;
        } else {
            let _e3802 = textureSample(global_29, global_5, _e290);
            phi_23345_ = _e3802;
        }
        let _e3804 = phi_23345_;
        let _e3807 = global_8.member_4[0u];
        let _e3810 = clamp((_e3807 * _e3804.z), 0f, 1f);
        let _e3813 = global_8.member_4[1u];
        let _e3816 = clamp((_e3813 * _e3804.y), 0.045f, 1f);
        phi_23482_ = _e3810;
        phi_23464_ = _e3816;
        if (_e885 > 0f) {
            phi_23482_ = mix(_e3810, _e883.y, _e885);
            phi_23464_ = mix(_e3816, max(_e883.x, 0.045f), _e885);
        }
        let _e3824 = phi_23482_;
        let _e3826 = phi_23464_;
        let _e3827 = (_e3826 * _e3826);
        let _e3829 = (_e1692 * (1f - _e3824));
        let _e3831 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1692, vec3(_e3824));
        let _e3832 = (_e1250 > 0f);
        phi_23523_ = _e1259;
        if _e3832 {
            let _e3833 = dpdx(_e1267);
            let _e3834 = dpdy(_e1267);
            let _e3835 = cross(_e3833, _e3834);
            phi_23524_ = _e1259;
            if (dot(_e3835, _e3835) > 0.00000000000000000001f) {
                phi_23524_ = normalize(((normalize(_e3835) * select(1f, -1f, (dot(_e3835, _e1269) < 0f))) + (_e1259 - _e889)));
            }
            let _e3847 = phi_23524_;
            phi_23523_ = _e3847;
        }
        let _e3849 = phi_23523_;
        let _e3851 = max(dot(_e3849, _e1269), 0.0001f);
        let _e3854 = dot(_e3849, _e1263);
        let _e3855 = clamp(_e3854, 0f, 1f);
        let _e3857 = clamp(dot(_e3849, _e1271), 0f, 1f);
        let _e3859 = clamp(dot(_e1269, _e1271), 0f, 1f);
        phi_23528_ = _e3851;
        phi_23527_ = _e3859;
        if _e3832 {
            phi_23528_ = max(_e3851, 0.5f);
            phi_23527_ = max(_e3859, 0.5f);
        }
        let _e3863 = phi_23528_;
        let _e3865 = phi_23527_;
        let _e3868 = (vec3<f32>(1f, 1f, 1f) - _e3831);
        let _e3870 = (_e3831 + (_e3868 * pow((1f - _e3865), 5f)));
        let _e3871 = (_e3827 * _e3827);
        let _e3873 = (_e3871 - 1f);
        let _e3875 = (((_e3857 * _e3857) * _e3873) + 1f);
        let _e3880 = (1f - _e3871);
        let _e3883 = sqrt((((_e3863 * _e3863) * _e3880) + _e3871));
        let _e3902 = ((((((vec3<f32>(1f, 1f, 1f) - _e3870) * _e3829) * clamp(dot(_e1259, _e1263), 0f, 1f)) + (((_e3870 * ((_e3871 / ((3.1415927f * _e3875) * _e3875)) * (0.5f / max(((_e3855 * _e3883) + (_e3863 * sqrt((((_e3855 * _e3855) * _e3880) + _e3871)))), 0.00001f)))) * 3.1415927f) * _e3855)) * _e1699) * _e1690);
        phi_23655_ = _e3902;
        if _e3832 {
            phi_23655_ = (_e3902 + (((((_e3829 * _e1699) * _e1690) * _e1250) * clamp(-(_e3854), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1269), _e1263), 0f, 1f), 3f)))));
        }
        let _e3918 = phi_23655_;
        let _e3921 = global.member_29[0u];
        let _e3922 = (_e3921 > 0.5f);
        if _e3922 {
            let _e3927 = textureSample(global_6, global_7, (((vec2<f32>(_e3863, _e3826) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3930 = global.member_29;
            let _e3937 = ((_e3930.z * _e1259.x) - (_e3930.w * _e1259.z));
            let _e3941 = ((_e3930.w * _e1259.x) + (_e3930.z * _e1259.z));
            let _e3945 = (1.092548f * _e3937);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1259.y), (0.488603f * _e3941), (0.488603f * _e3937), (_e3945 * _e1259.y), ((1.092548f * _e1259.y) * _e3941), (0.315392f * (((3f * _e3941) * _e3941) - 1f)), (_e3945 * _e3941), (0.546274f * ((_e3937 * _e3937) - (_e1259.y * _e1259.y))));
            phi_23559_ = vec3<f32>(0f, 0f, 0f);
            phi_23558_ = 0i;
            loop {
                let _e3960 = phi_23559_;
                let _e3962 = phi_23558_;
                local_45 = _e3960;
                if (_e3962 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3966 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e3962, 0i)), 0i);
                    let _e3969 = local_13[_e3962];
                    phi_23559_ = (_e3960 + (_e3966.xyz * _e3969));
                    phi_23558_ = (_e3962 + 1i);
                }
            }
            let _e3974 = local_45;
            let _e3978 = global.member_29[1u];
            let _e3981 = reflect(-(_e1269), _e3849);
            let _e3998 = vec2<f32>(((atan2(((_e3930.z * _e3981.x) - (_e3930.w * _e3981.z)), -(((_e3930.w * _e3981.x) + (_e3930.z * _e3981.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3981.y, -1f, 1f)) * 0.31830987f));
            let _e3999 = (_e3826 * 5f);
            let _e4001 = min(i32(_e3999), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4003 = local_11[_e4001];
            let _e4007 = ((_e3998 * vec2<f32>(_e4003.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4008 = floor(_e4007);
            let _e4009 = (_e4007 - _e4008);
            let _e4011 = i32(_e4008.x);
            let _e4013 = i32(_e4008.y);
            phi_23562_ = _e4011;
            if (_e4011 < 0i) {
                phi_23562_ = (_e4011 + _e4003.z);
            }
            let _e4018 = phi_23562_;
            phi_23563_ = _e4018;
            if (_e4018 >= _e4003.z) {
                phi_23563_ = (_e4018 - _e4003.z);
            }
            let _e4023 = phi_23563_;
            let _e4024 = (_e4023 + 1i);
            let _e4026 = select(_e4024, 0i, (_e4024 == _e4003.z));
            let _e4030 = min((_e4013 + 1i), (_e4003.w - 1i));
            let _e4031 = max(_e4013, 0i);
            let _e4032 = _e4003.xy;
            let _e4035 = textureLoad(global_4, (_e4032 + vec2<i32>(_e4023, _e4031)), 0i);
            let _e4039 = textureLoad(global_4, (_e4032 + vec2<i32>(_e4026, _e4031)), 0i);
            let _e4043 = textureLoad(global_4, (_e4032 + vec2<i32>(_e4023, _e4030)), 0i);
            let _e4047 = textureLoad(global_4, (_e4032 + vec2<i32>(_e4026, _e4030)), 0i);
            let _e4050 = vec3(_e4009.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4058 = local_12[(_e4001 + 1i)];
            let _e4062 = ((_e3998 * vec2<f32>(_e4058.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4063 = floor(_e4062);
            let _e4064 = (_e4062 - _e4063);
            let _e4066 = i32(_e4063.x);
            let _e4068 = i32(_e4063.y);
            phi_23569_ = _e4066;
            if (_e4066 < 0i) {
                phi_23569_ = (_e4066 + _e4058.z);
            }
            let _e4073 = phi_23569_;
            phi_23570_ = _e4073;
            if (_e4073 >= _e4058.z) {
                phi_23570_ = (_e4073 - _e4058.z);
            }
            let _e4078 = phi_23570_;
            let _e4079 = (_e4078 + 1i);
            let _e4081 = select(_e4079, 0i, (_e4079 == _e4058.z));
            let _e4085 = min((_e4068 + 1i), (_e4058.w - 1i));
            let _e4086 = max(_e4068, 0i);
            let _e4087 = _e4058.xy;
            let _e4090 = textureLoad(global_4, (_e4087 + vec2<i32>(_e4078, _e4086)), 0i);
            let _e4094 = textureLoad(global_4, (_e4087 + vec2<i32>(_e4081, _e4086)), 0i);
            let _e4098 = textureLoad(global_4, (_e4087 + vec2<i32>(_e4078, _e4085)), 0i);
            let _e4102 = textureLoad(global_4, (_e4087 + vec2<i32>(_e4081, _e4085)), 0i);
            let _e4105 = vec3(_e4064.x);
            phi_23613_ = (max(_e3974, vec3<f32>(0f, 0f, 0f)) * _e3978);
            phi_23601_ = _e3927.xy;
            phi_23577_ = (mix(mix(mix(_e4035.xyz, _e4039.xyz, _e4050), mix(_e4043.xyz, _e4047.xyz, _e4050), vec3(_e4009.y)), mix(mix(_e4090.xyz, _e4094.xyz, _e4105), mix(_e4098.xyz, _e4102.xyz, _e4105), vec3(_e4064.y)), vec3((_e3999 - f32(_e4001)))) * _e3978);
        } else {
            let _e4117 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e3826) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4130 = global.member_9;
            let _e4131 = _e4130.xyz;
            let _e4133 = global.member_8;
            let _e4134 = _e4133.xyz;
            let _e4142 = global.member_8[3u];
            let _e4143 = (mix(_e4131, _e4134, vec3(((_e1259.y * 0.5f) + 0.5f))) * _e4142);
            phi_23613_ = _e4143;
            phi_23601_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4117.x * _e4117.x), exp2((-9.28f * _e3863))) * _e4117.x) + _e4117.y)) + _e4117.zw);
            phi_23577_ = mix((mix(_e4131, _e4134, vec3(((reflect(-(_e1269), _e3849).y * 0.5f) + 0.5f))) * _e4142), _e4143, vec3(_e3826));
        }
        let _e4155 = phi_23613_;
        let _e4157 = phi_23601_;
        let _e4159 = phi_23577_;
        phi_4839_ = _e1700;
        if _e1700 {
            let _e4162 = global.member_33[2u];
            phi_4839_ = (_e4162 > 0.5f);
        }
        let _e4165 = phi_4839_;
        phi_23622_ = _e4159;
        if _e4165 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4168 = global.member_31;
                    let _e4169 = _e4168.xyz;
                    let _e4172 = global.member_33[0u];
                    let _e4177 = global.member_31[3u];
                    let _e4186 = global.member_32[1u];
                    let _e4192 = global.member_32[0u];
                    let _e4195 = (((_e4192 * (1f - smoothstep((_e4172 * 0.5f), _e4172, abs((dot(_e4169, _e1267) - _e4177))))) * smoothstep(0.5f, 0.9f, dot(_e1274, _e4169))) * (1f - smoothstep((_e4186 * 0.5f), _e4186, _e3826)));
                    if (_e4195 <= 0f) {
                        phi_23598_ = _e4159;
                        break;
                    }
                    let _e4202 = global.member_32[3u];
                    let _e4204 = (_e1267 + ((_e1259 - (_e4169 * dot(_e1259, _e4169))) * _e4202));
                    let _e4206 = global.member_30;
                    let _e4211 = (_e4206 * vec4<f32>(_e4204.x, _e4204.y, _e4204.z, 1f));
                    let _e4223 = global.member_32[2u];
                    phi_23597_ = 0f;
                    phi_23596_ = vec3<f32>(0f, 0f, 0f);
                    phi_23595_ = 0i;
                    loop {
                        let _e4226 = phi_23597_;
                        let _e4228 = phi_23596_;
                        let _e4230 = phi_23595_;
                        local_46 = _e4228;
                        local_47 = _e4226;
                        if (_e4230 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4232 = f32(_e4230);
                            let _e4237 = (_e4232 * 2.3999631f);
                            let _e4241 = global.member_33[1u];
                            let _e4246 = ((((vec2<f32>(_e4211.x, -(_e4211.y)) / vec2(_e4211.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4237) * _e4241), sin(_e4237)) * (sqrt(((_e4232 + 0.5f) * 0.083333336f)) * (_e4223 * _e3826))));
                            let _e4248 = min(_e4246, (vec2<f32>(1f, 1f) - _e4246));
                            let _e4252 = smoothstep(0f, 0.04f, min(_e4248.x, _e4248.y));
                            let _e4254 = textureSampleLevel(global_23, global_5, clamp(_e4246, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4255 = _e4254.xyz;
                            phi_23597_ = (_e4226 + (_e4254.w * _e4252));
                            phi_23596_ = (_e4228 + ((_e4255 / (vec3<f32>(1f, 1f, 1f) - min(_e4255, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4252));
                            phi_23595_ = (_e4230 + 1i);
                        }
                    }
                    let _e4266 = local_46;
                    let _e4269 = local_47;
                    phi_23598_ = mix(_e4159, ((_e4266 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4159 * (1f - (_e4269 * 0.083333336f)))), vec3(_e4195));
                    break;
                }
            }
            let _e4277 = phi_23598_;
            phi_23622_ = _e4277;
        }
        let _e4279 = phi_23622_;
        let _e4284 = ((_e3831 * _e4157.x) + vec3(_e4157.y));
        let _e4286 = ((vec3<f32>(1f, 1f, 1f) - _e4284) * _e3829);
        let _e4291 = (_e3918 + (((_e4286 * _e4155) + (_e4284 * _e4279)) * _e1786));
        let _e4294 = global.member_34[0u];
        let _e4297 = global.member_34[1u];
        phi_24128_ = _e4291;
        if ((_e4294 + _e4297) > 0.5f) {
            if (_e4297 > 0.5f) {
                phi_23662_ = _e4155;
                phi_23661_ = 0i;
                loop {
                    let _e4304 = phi_23662_;
                    let _e4306 = phi_23661_;
                    local_62 = _e4304;
                    if (_e4306 < i32(_e4297)) {
                        let _e4309 = (8i * (i32(_e4294) + _e4306));
                        let _e4313 = global_3.member[(_e4309 + 3i)];
                        let _e4314 = bitcast<vec4<f32>>(_e4313);
                        let _e4317 = global_3.member[_e4309];
                        let _e4318 = bitcast<vec4<f32>>(_e4317);
                        let _e4322 = global_3.member[(_e4309 + 1i)];
                        let _e4323 = bitcast<vec4<f32>>(_e4322);
                        let _e4327 = global_3.member[(_e4309 + 2i)];
                        let _e4328 = bitcast<vec4<f32>>(_e4327);
                        let _e4329 = _e4318.xyz;
                        let _e4333 = _e4323.xyz;
                        let _e4337 = _e4328.xyz;
                        let _e4341 = vec3<f32>((dot(_e4329, _e1267) + _e4318.w), (dot(_e4333, _e1267) + _e4323.w), (dot(_e4337, _e1267) + _e4328.w));
                        let _e4342 = _e4314.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4346 = (_e4342 - abs(_e4341));
                                let _e4351 = min(_e4346.x, min(_e4346.y, _e4346.z));
                                if (_e4351 <= 0f) {
                                    phi_24162_ = 0f;
                                    break;
                                }
                                if (_e4314.w <= 0f) {
                                    phi_24162_ = 1f;
                                    break;
                                }
                                let _e4355 = min((_e4351 / _e4314.w), 1f);
                                phi_24162_ = ((_e4355 * _e4355) * (3f - (2f * _e4355)));
                                break;
                            }
                        }
                        let _e4361 = phi_24162_;
                        if (_e4361 <= 0f) {
                            phi_24454_ = _e4304;
                            continue;
                        }
                        let _e4366 = global_3.member[(_e4309 + 4i)];
                        let _e4368 = bitcast<vec4<f32>>(_e4366).xyz;
                        let _e4372 = global_3.member[(_e4309 + 5i)];
                        let _e4373 = bitcast<vec4<f32>>(_e4372);
                        let _e4378 = global_3.member[(_e4309 + 6i)][0u];
                        let _e4379 = bitcast<i32>(_e4378);
                        let _e4380 = dot(_e4329, _e1259);
                        let _e4381 = dot(_e4333, _e1259);
                        let _e4382 = dot(_e4337, _e1259);
                        let _e4383 = vec3<f32>(_e4380, _e4381, _e4382);
                        let _e4389 = ((_e1267 + (_e1259 * _e4373.x)) + (_e1269 * _e4373.y));
                        let _e4404 = clamp(((((vec3<f32>((dot(_e4329, _e4389) + _e4318.w), (dot(_e4333, _e4389) + _e4323.w), (dot(_e4337, _e4389) + _e4328.w)) + _e4342) / max((_e4342 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4368) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4368 - vec3<f32>(1f, 1f, 1f)));
                        let _e4405 = vec3<i32>(_e4368);
                        let _e4409 = min(vec3<i32>(_e4404), max((_e4405 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4411 = (_e4404 - vec3<f32>(_e4409));
                        let _e4412 = (0.488603f * _e4381);
                        let _e4413 = (0.488603f * _e4382);
                        let _e4414 = (0.488603f * _e4380);
                        let _e4415 = (1.092548f * _e4380);
                        let _e4416 = (_e4415 * _e4381);
                        let _e4418 = ((1.092548f * _e4381) * _e4382);
                        let _e4422 = (0.315392f * (((3f * _e4382) * _e4382) - 1f));
                        let _e4423 = (_e4415 * _e4382);
                        let _e4427 = (0.546274f * ((_e4380 * _e4380) - (_e4381 * _e4381)));
                        let _e4428 = (_e4405 - vec3<i32>(1i, 1i, 1i));
                        let _e4429 = min(_e4409, _e4428);
                        let _e4440 = (_e4379 + ((_e4429.x + (_e4405.x * (_e4429.y + (_e4405.y * _e4429.z)))) * 4i));
                        let _e4441 = (vec3<f32>(1f, 1f, 1f) - _e4411);
                        let _e4448 = ((((((vec3<f32>(_e4429) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4368) * _e4342) * 2f) - _e4342) - _e4341);
                        let _e4454 = (dot((_e4448 * inverseSqrt(max(dot(_e4448, _e4448), 0.0000000001f))), _e4383) + 1f);
                        let _e4457 = (_e4441.x * _e4441.y);
                        let _e4464 = (_e4440 + 3i);
                        let _e4468 = global_3.member[_e4464][1u];
                        let _e4473 = (((_e4457 * _e4441.z) * ((0.25f * (_e4454 * _e4454)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4468).y > 0.5f)));
                        let _e4476 = global_3.member[_e4440];
                        let _e4480 = global_3.member[(_e4440 + 1i)];
                        let _e4484 = global_3.member[(_e4440 + 2i)];
                        let _e4487 = global_3.member[_e4464];
                        let _e4489 = unpack2x16float(_e4476.x);
                        let _e4491 = unpack2x16float(_e4476.y);
                        let _e4493 = unpack2x16float(_e4476.z);
                        let _e4495 = unpack2x16float(_e4476.w);
                        let _e4497 = unpack2x16float(_e4480.x);
                        let _e4499 = unpack2x16float(_e4480.y);
                        let _e4501 = unpack2x16float(_e4480.z);
                        let _e4503 = unpack2x16float(_e4480.w);
                        let _e4505 = unpack2x16float(_e4484.x);
                        let _e4507 = unpack2x16float(_e4484.y);
                        let _e4509 = unpack2x16float(_e4484.z);
                        let _e4511 = unpack2x16float(_e4484.w);
                        let _e4513 = unpack2x16float(_e4487.x);
                        let _e4569 = ((((((((((vec3<f32>(_e4489.x, _e4489.y, _e4491.x) * 0.282095f) + (vec3<f32>(_e4491.y, _e4493.x, _e4493.y) * _e4412)) + (vec3<f32>(_e4495.x, _e4495.y, _e4497.x) * _e4413)) + (vec3<f32>(_e4497.y, _e4499.x, _e4499.y) * _e4414)) + (vec3<f32>(_e4501.x, _e4501.y, _e4503.x) * _e4416)) + (vec3<f32>(_e4503.y, _e4505.x, _e4505.y) * _e4418)) + (vec3<f32>(_e4507.x, _e4507.y, _e4509.x) * _e4422)) + (vec3<f32>(_e4509.y, _e4511.x, _e4511.y) * _e4423)) + (vec3<f32>(_e4513.x, _e4513.y, unpack2x16float(_e4487.y).x) * _e4427)) * _e4473);
                        let _e4575 = min((_e4409 + vec3<i32>(1i, 0i, 0i)), _e4428);
                        let _e4584 = (_e4379 + ((_e4575.x + (_e4405.x * (_e4575.y + (_e4405.y * _e4575.z)))) * 4i));
                        let _e4591 = ((((((vec3<f32>(_e4575) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4368) * _e4342) * 2f) - _e4342) - _e4341);
                        let _e4597 = (dot((_e4591 * inverseSqrt(max(dot(_e4591, _e4591), 0.0000000001f))), _e4383) + 1f);
                        let _e4599 = (_e4411.x * _e4441.y);
                        let _e4605 = (_e4584 + 3i);
                        let _e4609 = global_3.member[_e4605][1u];
                        let _e4614 = (((_e4599 * _e4441.z) * ((0.25f * (_e4597 * _e4597)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4609).y > 0.5f)));
                        let _e4617 = global_3.member[_e4584];
                        let _e4621 = global_3.member[(_e4584 + 1i)];
                        let _e4625 = global_3.member[(_e4584 + 2i)];
                        let _e4628 = global_3.member[_e4605];
                        let _e4630 = unpack2x16float(_e4617.x);
                        let _e4632 = unpack2x16float(_e4617.y);
                        let _e4634 = unpack2x16float(_e4617.z);
                        let _e4636 = unpack2x16float(_e4617.w);
                        let _e4638 = unpack2x16float(_e4621.x);
                        let _e4640 = unpack2x16float(_e4621.y);
                        let _e4642 = unpack2x16float(_e4621.z);
                        let _e4644 = unpack2x16float(_e4621.w);
                        let _e4646 = unpack2x16float(_e4625.x);
                        let _e4648 = unpack2x16float(_e4625.y);
                        let _e4650 = unpack2x16float(_e4625.z);
                        let _e4652 = unpack2x16float(_e4625.w);
                        let _e4654 = unpack2x16float(_e4628.x);
                        let _e4710 = ((((((((((vec3<f32>(_e4630.x, _e4630.y, _e4632.x) * 0.282095f) + (vec3<f32>(_e4632.y, _e4634.x, _e4634.y) * _e4412)) + (vec3<f32>(_e4636.x, _e4636.y, _e4638.x) * _e4413)) + (vec3<f32>(_e4638.y, _e4640.x, _e4640.y) * _e4414)) + (vec3<f32>(_e4642.x, _e4642.y, _e4644.x) * _e4416)) + (vec3<f32>(_e4644.y, _e4646.x, _e4646.y) * _e4418)) + (vec3<f32>(_e4648.x, _e4648.y, _e4650.x) * _e4422)) + (vec3<f32>(_e4650.y, _e4652.x, _e4652.y) * _e4423)) + (vec3<f32>(_e4654.x, _e4654.y, unpack2x16float(_e4628.y).x) * _e4427)) * _e4614);
                        let _e4717 = min((_e4409 + vec3<i32>(0i, 1i, 0i)), _e4428);
                        let _e4726 = (_e4379 + ((_e4717.x + (_e4405.x * (_e4717.y + (_e4405.y * _e4717.z)))) * 4i));
                        let _e4733 = ((((((vec3<f32>(_e4717) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4368) * _e4342) * 2f) - _e4342) - _e4341);
                        let _e4739 = (dot((_e4733 * inverseSqrt(max(dot(_e4733, _e4733), 0.0000000001f))), _e4383) + 1f);
                        let _e4741 = (_e4441.x * _e4411.y);
                        let _e4747 = (_e4726 + 3i);
                        let _e4751 = global_3.member[_e4747][1u];
                        let _e4756 = (((_e4741 * _e4441.z) * ((0.25f * (_e4739 * _e4739)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4751).y > 0.5f)));
                        let _e4759 = global_3.member[_e4726];
                        let _e4763 = global_3.member[(_e4726 + 1i)];
                        let _e4767 = global_3.member[(_e4726 + 2i)];
                        let _e4770 = global_3.member[_e4747];
                        let _e4772 = unpack2x16float(_e4759.x);
                        let _e4774 = unpack2x16float(_e4759.y);
                        let _e4776 = unpack2x16float(_e4759.z);
                        let _e4778 = unpack2x16float(_e4759.w);
                        let _e4780 = unpack2x16float(_e4763.x);
                        let _e4782 = unpack2x16float(_e4763.y);
                        let _e4784 = unpack2x16float(_e4763.z);
                        let _e4786 = unpack2x16float(_e4763.w);
                        let _e4788 = unpack2x16float(_e4767.x);
                        let _e4790 = unpack2x16float(_e4767.y);
                        let _e4792 = unpack2x16float(_e4767.z);
                        let _e4794 = unpack2x16float(_e4767.w);
                        let _e4796 = unpack2x16float(_e4770.x);
                        let _e4852 = ((((((((((vec3<f32>(_e4772.x, _e4772.y, _e4774.x) * 0.282095f) + (vec3<f32>(_e4774.y, _e4776.x, _e4776.y) * _e4412)) + (vec3<f32>(_e4778.x, _e4778.y, _e4780.x) * _e4413)) + (vec3<f32>(_e4780.y, _e4782.x, _e4782.y) * _e4414)) + (vec3<f32>(_e4784.x, _e4784.y, _e4786.x) * _e4416)) + (vec3<f32>(_e4786.y, _e4788.x, _e4788.y) * _e4418)) + (vec3<f32>(_e4790.x, _e4790.y, _e4792.x) * _e4422)) + (vec3<f32>(_e4792.y, _e4794.x, _e4794.y) * _e4423)) + (vec3<f32>(_e4796.x, _e4796.y, unpack2x16float(_e4770.y).x) * _e4427)) * _e4756);
                        let _e4859 = min((_e4409 + vec3<i32>(1i, 1i, 0i)), _e4428);
                        let _e4868 = (_e4379 + ((_e4859.x + (_e4405.x * (_e4859.y + (_e4405.y * _e4859.z)))) * 4i));
                        let _e4875 = ((((((vec3<f32>(_e4859) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4368) * _e4342) * 2f) - _e4342) - _e4341);
                        let _e4881 = (dot((_e4875 * inverseSqrt(max(dot(_e4875, _e4875), 0.0000000001f))), _e4383) + 1f);
                        let _e4882 = (_e4411.x * _e4411.y);
                        let _e4888 = (_e4868 + 3i);
                        let _e4892 = global_3.member[_e4888][1u];
                        let _e4897 = (((_e4882 * _e4441.z) * ((0.25f * (_e4881 * _e4881)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4892).y > 0.5f)));
                        let _e4900 = global_3.member[_e4868];
                        let _e4904 = global_3.member[(_e4868 + 1i)];
                        let _e4908 = global_3.member[(_e4868 + 2i)];
                        let _e4911 = global_3.member[_e4888];
                        let _e4913 = unpack2x16float(_e4900.x);
                        let _e4915 = unpack2x16float(_e4900.y);
                        let _e4917 = unpack2x16float(_e4900.z);
                        let _e4919 = unpack2x16float(_e4900.w);
                        let _e4921 = unpack2x16float(_e4904.x);
                        let _e4923 = unpack2x16float(_e4904.y);
                        let _e4925 = unpack2x16float(_e4904.z);
                        let _e4927 = unpack2x16float(_e4904.w);
                        let _e4929 = unpack2x16float(_e4908.x);
                        let _e4931 = unpack2x16float(_e4908.y);
                        let _e4933 = unpack2x16float(_e4908.z);
                        let _e4935 = unpack2x16float(_e4908.w);
                        let _e4937 = unpack2x16float(_e4911.x);
                        let _e4993 = ((((((((((vec3<f32>(_e4913.x, _e4913.y, _e4915.x) * 0.282095f) + (vec3<f32>(_e4915.y, _e4917.x, _e4917.y) * _e4412)) + (vec3<f32>(_e4919.x, _e4919.y, _e4921.x) * _e4413)) + (vec3<f32>(_e4921.y, _e4923.x, _e4923.y) * _e4414)) + (vec3<f32>(_e4925.x, _e4925.y, _e4927.x) * _e4416)) + (vec3<f32>(_e4927.y, _e4929.x, _e4929.y) * _e4418)) + (vec3<f32>(_e4931.x, _e4931.y, _e4933.x) * _e4422)) + (vec3<f32>(_e4933.y, _e4935.x, _e4935.y) * _e4423)) + (vec3<f32>(_e4937.x, _e4937.y, unpack2x16float(_e4911.y).x) * _e4427)) * _e4897);
                        let _e5000 = min((_e4409 + vec3<i32>(0i, 0i, 1i)), _e4428);
                        let _e5009 = (_e4379 + ((_e5000.x + (_e4405.x * (_e5000.y + (_e4405.y * _e5000.z)))) * 4i));
                        let _e5016 = ((((((vec3<f32>(_e5000) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4368) * _e4342) * 2f) - _e4342) - _e4341);
                        let _e5022 = (dot((_e5016 * inverseSqrt(max(dot(_e5016, _e5016), 0.0000000001f))), _e4383) + 1f);
                        let _e5029 = (_e5009 + 3i);
                        let _e5033 = global_3.member[_e5029][1u];
                        let _e5038 = (((_e4457 * _e4411.z) * ((0.25f * (_e5022 * _e5022)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5033).y > 0.5f)));
                        let _e5041 = global_3.member[_e5009];
                        let _e5045 = global_3.member[(_e5009 + 1i)];
                        let _e5049 = global_3.member[(_e5009 + 2i)];
                        let _e5052 = global_3.member[_e5029];
                        let _e5054 = unpack2x16float(_e5041.x);
                        let _e5056 = unpack2x16float(_e5041.y);
                        let _e5058 = unpack2x16float(_e5041.z);
                        let _e5060 = unpack2x16float(_e5041.w);
                        let _e5062 = unpack2x16float(_e5045.x);
                        let _e5064 = unpack2x16float(_e5045.y);
                        let _e5066 = unpack2x16float(_e5045.z);
                        let _e5068 = unpack2x16float(_e5045.w);
                        let _e5070 = unpack2x16float(_e5049.x);
                        let _e5072 = unpack2x16float(_e5049.y);
                        let _e5074 = unpack2x16float(_e5049.z);
                        let _e5076 = unpack2x16float(_e5049.w);
                        let _e5078 = unpack2x16float(_e5052.x);
                        let _e5134 = ((((((((((vec3<f32>(_e5054.x, _e5054.y, _e5056.x) * 0.282095f) + (vec3<f32>(_e5056.y, _e5058.x, _e5058.y) * _e4412)) + (vec3<f32>(_e5060.x, _e5060.y, _e5062.x) * _e4413)) + (vec3<f32>(_e5062.y, _e5064.x, _e5064.y) * _e4414)) + (vec3<f32>(_e5066.x, _e5066.y, _e5068.x) * _e4416)) + (vec3<f32>(_e5068.y, _e5070.x, _e5070.y) * _e4418)) + (vec3<f32>(_e5072.x, _e5072.y, _e5074.x) * _e4422)) + (vec3<f32>(_e5074.y, _e5076.x, _e5076.y) * _e4423)) + (vec3<f32>(_e5078.x, _e5078.y, unpack2x16float(_e5052.y).x) * _e4427)) * _e5038);
                        let _e5141 = min((_e4409 + vec3<i32>(1i, 0i, 1i)), _e4428);
                        let _e5150 = (_e4379 + ((_e5141.x + (_e4405.x * (_e5141.y + (_e4405.y * _e5141.z)))) * 4i));
                        let _e5157 = ((((((vec3<f32>(_e5141) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4368) * _e4342) * 2f) - _e4342) - _e4341);
                        let _e5163 = (dot((_e5157 * inverseSqrt(max(dot(_e5157, _e5157), 0.0000000001f))), _e4383) + 1f);
                        let _e5169 = (_e5150 + 3i);
                        let _e5173 = global_3.member[_e5169][1u];
                        let _e5178 = (((_e4599 * _e4411.z) * ((0.25f * (_e5163 * _e5163)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5173).y > 0.5f)));
                        let _e5181 = global_3.member[_e5150];
                        let _e5185 = global_3.member[(_e5150 + 1i)];
                        let _e5189 = global_3.member[(_e5150 + 2i)];
                        let _e5192 = global_3.member[_e5169];
                        let _e5194 = unpack2x16float(_e5181.x);
                        let _e5196 = unpack2x16float(_e5181.y);
                        let _e5198 = unpack2x16float(_e5181.z);
                        let _e5200 = unpack2x16float(_e5181.w);
                        let _e5202 = unpack2x16float(_e5185.x);
                        let _e5204 = unpack2x16float(_e5185.y);
                        let _e5206 = unpack2x16float(_e5185.z);
                        let _e5208 = unpack2x16float(_e5185.w);
                        let _e5210 = unpack2x16float(_e5189.x);
                        let _e5212 = unpack2x16float(_e5189.y);
                        let _e5214 = unpack2x16float(_e5189.z);
                        let _e5216 = unpack2x16float(_e5189.w);
                        let _e5218 = unpack2x16float(_e5192.x);
                        let _e5274 = ((((((((((vec3<f32>(_e5194.x, _e5194.y, _e5196.x) * 0.282095f) + (vec3<f32>(_e5196.y, _e5198.x, _e5198.y) * _e4412)) + (vec3<f32>(_e5200.x, _e5200.y, _e5202.x) * _e4413)) + (vec3<f32>(_e5202.y, _e5204.x, _e5204.y) * _e4414)) + (vec3<f32>(_e5206.x, _e5206.y, _e5208.x) * _e4416)) + (vec3<f32>(_e5208.y, _e5210.x, _e5210.y) * _e4418)) + (vec3<f32>(_e5212.x, _e5212.y, _e5214.x) * _e4422)) + (vec3<f32>(_e5214.y, _e5216.x, _e5216.y) * _e4423)) + (vec3<f32>(_e5218.x, _e5218.y, unpack2x16float(_e5192.y).x) * _e4427)) * _e5178);
                        let _e5281 = min((_e4409 + vec3<i32>(0i, 1i, 1i)), _e4428);
                        let _e5290 = (_e4379 + ((_e5281.x + (_e4405.x * (_e5281.y + (_e4405.y * _e5281.z)))) * 4i));
                        let _e5297 = ((((((vec3<f32>(_e5281) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4368) * _e4342) * 2f) - _e4342) - _e4341);
                        let _e5303 = (dot((_e5297 * inverseSqrt(max(dot(_e5297, _e5297), 0.0000000001f))), _e4383) + 1f);
                        let _e5309 = (_e5290 + 3i);
                        let _e5313 = global_3.member[_e5309][1u];
                        let _e5318 = (((_e4741 * _e4411.z) * ((0.25f * (_e5303 * _e5303)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5313).y > 0.5f)));
                        let _e5321 = global_3.member[_e5290];
                        let _e5325 = global_3.member[(_e5290 + 1i)];
                        let _e5329 = global_3.member[(_e5290 + 2i)];
                        let _e5332 = global_3.member[_e5309];
                        let _e5334 = unpack2x16float(_e5321.x);
                        let _e5336 = unpack2x16float(_e5321.y);
                        let _e5338 = unpack2x16float(_e5321.z);
                        let _e5340 = unpack2x16float(_e5321.w);
                        let _e5342 = unpack2x16float(_e5325.x);
                        let _e5344 = unpack2x16float(_e5325.y);
                        let _e5346 = unpack2x16float(_e5325.z);
                        let _e5348 = unpack2x16float(_e5325.w);
                        let _e5350 = unpack2x16float(_e5329.x);
                        let _e5352 = unpack2x16float(_e5329.y);
                        let _e5354 = unpack2x16float(_e5329.z);
                        let _e5356 = unpack2x16float(_e5329.w);
                        let _e5358 = unpack2x16float(_e5332.x);
                        let _e5414 = ((((((((((vec3<f32>(_e5334.x, _e5334.y, _e5336.x) * 0.282095f) + (vec3<f32>(_e5336.y, _e5338.x, _e5338.y) * _e4412)) + (vec3<f32>(_e5340.x, _e5340.y, _e5342.x) * _e4413)) + (vec3<f32>(_e5342.y, _e5344.x, _e5344.y) * _e4414)) + (vec3<f32>(_e5346.x, _e5346.y, _e5348.x) * _e4416)) + (vec3<f32>(_e5348.y, _e5350.x, _e5350.y) * _e4418)) + (vec3<f32>(_e5352.x, _e5352.y, _e5354.x) * _e4422)) + (vec3<f32>(_e5354.y, _e5356.x, _e5356.y) * _e4423)) + (vec3<f32>(_e5358.x, _e5358.y, unpack2x16float(_e5332.y).x) * _e4427)) * _e5318);
                        let _e5421 = min((_e4409 + vec3<i32>(1i, 1i, 1i)), _e4428);
                        let _e5430 = (_e4379 + ((_e5421.x + (_e4405.x * (_e5421.y + (_e4405.y * _e5421.z)))) * 4i));
                        let _e5437 = ((((((vec3<f32>(_e5421) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4368) * _e4342) * 2f) - _e4342) - _e4341);
                        let _e5443 = (dot((_e5437 * inverseSqrt(max(dot(_e5437, _e5437), 0.0000000001f))), _e4383) + 1f);
                        let _e5449 = (_e5430 + 3i);
                        let _e5453 = global_3.member[_e5449][1u];
                        let _e5458 = (((_e4882 * _e4411.z) * ((0.25f * (_e5443 * _e5443)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5453).y > 0.5f)));
                        let _e5461 = global_3.member[_e5430];
                        let _e5465 = global_3.member[(_e5430 + 1i)];
                        let _e5469 = global_3.member[(_e5430 + 2i)];
                        let _e5472 = global_3.member[_e5449];
                        let _e5474 = unpack2x16float(_e5461.x);
                        let _e5476 = unpack2x16float(_e5461.y);
                        let _e5478 = unpack2x16float(_e5461.z);
                        let _e5480 = unpack2x16float(_e5461.w);
                        let _e5482 = unpack2x16float(_e5465.x);
                        let _e5484 = unpack2x16float(_e5465.y);
                        let _e5486 = unpack2x16float(_e5465.z);
                        let _e5488 = unpack2x16float(_e5465.w);
                        let _e5490 = unpack2x16float(_e5469.x);
                        let _e5492 = unpack2x16float(_e5469.y);
                        let _e5494 = unpack2x16float(_e5469.z);
                        let _e5496 = unpack2x16float(_e5469.w);
                        let _e5498 = unpack2x16float(_e5472.x);
                        let _e5554 = ((((((((((vec3<f32>(_e5474.x, _e5474.y, _e5476.x) * 0.282095f) + (vec3<f32>(_e5476.y, _e5478.x, _e5478.y) * _e4412)) + (vec3<f32>(_e5480.x, _e5480.y, _e5482.x) * _e4413)) + (vec3<f32>(_e5482.y, _e5484.x, _e5484.y) * _e4414)) + (vec3<f32>(_e5486.x, _e5486.y, _e5488.x) * _e4416)) + (vec3<f32>(_e5488.y, _e5490.x, _e5490.y) * _e4418)) + (vec3<f32>(_e5492.x, _e5492.y, _e5494.x) * _e4422)) + (vec3<f32>(_e5494.y, _e5496.x, _e5496.y) * _e4423)) + (vec3<f32>(_e5498.x, _e5498.y, unpack2x16float(_e5472.y).x) * _e4427)) * _e5458);
                        let _e5559 = (((((((vec4<f32>(_e4569.x, _e4569.y, _e4569.z, _e4473) + vec4<f32>(_e4710.x, _e4710.y, _e4710.z, _e4614)) + vec4<f32>(_e4852.x, _e4852.y, _e4852.z, _e4756)) + vec4<f32>(_e4993.x, _e4993.y, _e4993.z, _e4897)) + vec4<f32>(_e5134.x, _e5134.y, _e5134.z, _e5038)) + vec4<f32>(_e5274.x, _e5274.y, _e5274.z, _e5178)) + vec4<f32>(_e5414.x, _e5414.y, _e5414.z, _e5318)) + vec4<f32>(_e5554.x, _e5554.y, _e5554.z, _e5458));
                        phi_24455_ = _e4304;
                        if (_e5559.w > 0.00001f) {
                            phi_24455_ = mix(_e4304, ((max(_e5559.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e5559.w)) * _e4373.z), vec3(_e4361));
                        }
                        let _e5571 = phi_24455_;
                        phi_24454_ = _e5571;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5573 = phi_24454_;
                        phi_23662_ = _e5573;
                        phi_23661_ = (_e4306 + 1i);
                    }
                }
                let _e8476 = local_62;
                phi_23663_ = _e8476;
            } else {
                phi_23663_ = _e4155;
            }
            let _e5576 = phi_23663_;
            phi_23891_ = _e4279;
            if (_e4294 > 0.5f) {
                if _e3922 {
                    let _e5579 = reflect(-(_e1269), _e3849);
                    let _e5581 = global.member_29;
                    let _e5600 = vec2<f32>(((atan2(((_e5581.z * _e5579.x) - (_e5581.w * _e5579.z)), -(((_e5581.w * _e5579.x) + (_e5581.z * _e5579.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5579.y, -1f, 1f)) * 0.31830987f));
                    let _e5601 = (_e3826 * 5f);
                    let _e5603 = min(i32(_e5601), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5605 = local_9[_e5603];
                    let _e5609 = ((_e5600 * vec2<f32>(_e5605.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5610 = floor(_e5609);
                    let _e5611 = (_e5609 - _e5610);
                    let _e5613 = i32(_e5610.x);
                    let _e5615 = i32(_e5610.y);
                    phi_23686_ = _e5613;
                    if (_e5613 < 0i) {
                        phi_23686_ = (_e5613 + _e5605.z);
                    }
                    let _e5620 = phi_23686_;
                    phi_23687_ = _e5620;
                    if (_e5620 >= _e5605.z) {
                        phi_23687_ = (_e5620 - _e5605.z);
                    }
                    let _e5625 = phi_23687_;
                    let _e5626 = (_e5625 + 1i);
                    let _e5628 = select(_e5626, 0i, (_e5626 == _e5605.z));
                    let _e5632 = min((_e5615 + 1i), (_e5605.w - 1i));
                    let _e5633 = max(_e5615, 0i);
                    let _e5634 = _e5605.xy;
                    let _e5637 = textureLoad(global_4, (_e5634 + vec2<i32>(_e5625, _e5633)), 0i);
                    let _e5641 = textureLoad(global_4, (_e5634 + vec2<i32>(_e5628, _e5633)), 0i);
                    let _e5645 = textureLoad(global_4, (_e5634 + vec2<i32>(_e5625, _e5632)), 0i);
                    let _e5649 = textureLoad(global_4, (_e5634 + vec2<i32>(_e5628, _e5632)), 0i);
                    let _e5652 = vec3(_e5611.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5660 = local_10[(_e5603 + 1i)];
                    let _e5664 = ((_e5600 * vec2<f32>(_e5660.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5665 = floor(_e5664);
                    let _e5666 = (_e5664 - _e5665);
                    let _e5668 = i32(_e5665.x);
                    let _e5670 = i32(_e5665.y);
                    phi_23693_ = _e5668;
                    if (_e5668 < 0i) {
                        phi_23693_ = (_e5668 + _e5660.z);
                    }
                    let _e5675 = phi_23693_;
                    phi_23694_ = _e5675;
                    if (_e5675 >= _e5660.z) {
                        phi_23694_ = (_e5675 - _e5660.z);
                    }
                    let _e5680 = phi_23694_;
                    let _e5681 = (_e5680 + 1i);
                    let _e5683 = select(_e5681, 0i, (_e5681 == _e5660.z));
                    let _e5687 = min((_e5670 + 1i), (_e5660.w - 1i));
                    let _e5688 = max(_e5670, 0i);
                    let _e5689 = _e5660.xy;
                    let _e5692 = textureLoad(global_4, (_e5689 + vec2<i32>(_e5680, _e5688)), 0i);
                    let _e5696 = textureLoad(global_4, (_e5689 + vec2<i32>(_e5683, _e5688)), 0i);
                    let _e5700 = textureLoad(global_4, (_e5689 + vec2<i32>(_e5680, _e5687)), 0i);
                    let _e5704 = textureLoad(global_4, (_e5689 + vec2<i32>(_e5683, _e5687)), 0i);
                    let _e5707 = vec3(_e5666.x);
                    let _e5719 = global.member_29[1u];
                    phi_23700_ = (mix(mix(mix(_e5637.xyz, _e5641.xyz, _e5652), mix(_e5645.xyz, _e5649.xyz, _e5652), vec3(_e5611.y)), mix(mix(_e5692.xyz, _e5696.xyz, _e5707), mix(_e5700.xyz, _e5704.xyz, _e5707), vec3(_e5666.y)), vec3((_e5601 - f32(_e5603)))) * _e5719);
                } else {
                    let _e5724 = global.member_9;
                    let _e5727 = global.member_8;
                    let _e5736 = global.member_8[3u];
                    phi_23700_ = mix((mix(_e5724.xyz, _e5727.xyz, vec3(((reflect(-(_e1269), _e3849).y * 0.5f) + 0.5f))) * _e5736), _e4155, vec3(_e3826));
                }
                let _e5741 = phi_23700_;
                let _e5743 = reflect(-(_e1269), _e3849);
                phi_23782_ = vec3<f32>(0f, 0f, 0f);
                phi_23716_ = 0f;
                phi_23715_ = 0i;
                loop {
                    let _e5746 = phi_23782_;
                    let _e5748 = phi_23716_;
                    let _e5750 = phi_23715_;
                    local_48 = _e5748;
                    local_49 = _e5746;
                    if (_e5750 < i32(_e4294)) {
                        if (_e5748 > 0.999f) {
                            break;
                        }
                        let _e5753 = (_e5750 * 8i);
                        let _e5756 = global_3.member[_e5753];
                        let _e5757 = bitcast<vec4<f32>>(_e5756);
                        let _e5761 = global_3.member[(_e5753 + 1i)];
                        let _e5762 = bitcast<vec4<f32>>(_e5761);
                        let _e5766 = global_3.member[(_e5753 + 2i)];
                        let _e5767 = bitcast<vec4<f32>>(_e5766);
                        let _e5768 = _e5757.xyz;
                        let _e5772 = _e5762.xyz;
                        let _e5776 = _e5767.xyz;
                        let _e5780 = vec3<f32>((dot(_e5768, _e1267) + _e5757.w), (dot(_e5772, _e1267) + _e5762.w), (dot(_e5776, _e1267) + _e5767.w));
                        let _e5784 = global_3.member[(_e5753 + 3i)];
                        let _e5785 = bitcast<vec4<f32>>(_e5784);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5790 = (_e5785.xyz - abs(_e5780));
                                let _e5795 = min(_e5790.x, min(_e5790.y, _e5790.z));
                                if (_e5795 <= 0f) {
                                    phi_23717_ = 0f;
                                    break;
                                }
                                if (_e5785.w <= 0f) {
                                    phi_23717_ = 1f;
                                    break;
                                }
                                let _e5799 = min((_e5795 / _e5785.w), 1f);
                                phi_23717_ = ((_e5799 * _e5799) * (3f - (2f * _e5799)));
                                break;
                            }
                        }
                        let _e5805 = phi_23717_;
                        if (_e5805 <= 0f) {
                            phi_24469_ = _e5746;
                            phi_24468_ = _e5748;
                            continue;
                        }
                        let _e5810 = global_3.member[(_e5753 + 4i)];
                        let _e5811 = bitcast<vec4<f32>>(_e5810);
                        let _e5815 = global_3.member[(_e5753 + 5i)];
                        let _e5816 = bitcast<vec4<f32>>(_e5815);
                        let _e5820 = vec3<f32>(dot(_e5768, _e5743), dot(_e5772, _e5743), dot(_e5776, _e5743));
                        if (_e5811.w > 0.5f) {
                            let _e5823 = _e5811.xyz;
                            let _e5825 = -(_e5823);
                            let _e5826 = clamp(_e5780, _e5825, _e5823);
                            let _e5830 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e5820));
                            let _e5834 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e5825, _e5823, step(vec3<f32>(0f, 0f, 0f), _e5820)) - _e5826) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e5820, _e5830)), _e5830);
                            let _e5843 = ((_e5826 + (_e5820 * max(min(_e5834.x, min(_e5834.y, _e5834.z)), 0f))) - _e5816.xyz);
                            if (dot(_e5843, _e5843) > 0.000000000001f) {
                                phi_23718_ = normalize(_e5843);
                            } else {
                                phi_23718_ = _e5820;
                            }
                            let _e5848 = phi_23718_;
                            phi_23719_ = _e5848;
                        } else {
                            phi_23719_ = _e5820;
                        }
                        let _e5850 = phi_23719_;
                        let _e5855 = global_3.member[(_e5753 + 6i)][0u];
                        let _e5856 = bitcast<i32>(_e5855);
                        let _e5867 = vec2<f32>(((atan2(_e5850.x, -(_e5850.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e5850.y, -1f, 1f)) * 0.31830987f));
                        let _e5868 = (_e3826 * 5f);
                        let _e5870 = min(i32(_e5868), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e5872 = local_8[_e5870];
                        let _e5874 = (_e5856 + _e5872.x);
                        let _e5878 = ((_e5867 * vec2<f32>(_e5872.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e5879 = floor(_e5878);
                        let _e5880 = (_e5878 - _e5879);
                        let _e5882 = i32(_e5879.x);
                        let _e5884 = i32(_e5879.y);
                        phi_23720_ = _e5882;
                        if (_e5882 < 0i) {
                            phi_23720_ = (_e5882 + _e5872.y);
                        }
                        let _e5889 = phi_23720_;
                        phi_23721_ = _e5889;
                        if (_e5889 >= _e5872.y) {
                            phi_23721_ = (_e5889 - _e5872.y);
                        }
                        let _e5894 = phi_23721_;
                        let _e5895 = (_e5894 + 1i);
                        let _e5897 = select(_e5895, 0i, (_e5895 == _e5872.y));
                        let _e5904 = (_e5874 + (max(_e5884, 0i) * _e5872.y));
                        let _e5905 = (_e5904 + _e5894);
                        let _e5910 = global_3.member[(_e5905 >> bitcast<u32>(1i))];
                        if ((_e5905 & 1i) == 0i) {
                            phi_23727_ = _e5910.xy;
                        } else {
                            phi_23727_ = _e5910.zw;
                        }
                        let _e5916 = phi_23727_;
                        let _e5918 = unpack2x16float(_e5916.x);
                        let _e5925 = (_e5904 + _e5897);
                        let _e5930 = global_3.member[(_e5925 >> bitcast<u32>(1i))];
                        if ((_e5925 & 1i) == 0i) {
                            phi_23729_ = _e5930.xy;
                        } else {
                            phi_23729_ = _e5930.zw;
                        }
                        let _e5936 = phi_23729_;
                        let _e5938 = unpack2x16float(_e5936.x);
                        let _e5946 = (_e5874 + (min((_e5884 + 1i), (_e5872.z - 1i)) * _e5872.y));
                        let _e5947 = (_e5946 + _e5894);
                        let _e5952 = global_3.member[(_e5947 >> bitcast<u32>(1i))];
                        if ((_e5947 & 1i) == 0i) {
                            phi_23732_ = _e5952.xy;
                        } else {
                            phi_23732_ = _e5952.zw;
                        }
                        let _e5958 = phi_23732_;
                        let _e5960 = unpack2x16float(_e5958.x);
                        let _e5967 = (_e5946 + _e5897);
                        let _e5972 = global_3.member[(_e5967 >> bitcast<u32>(1i))];
                        if ((_e5967 & 1i) == 0i) {
                            phi_23733_ = _e5972.xy;
                        } else {
                            phi_23733_ = _e5972.zw;
                        }
                        let _e5978 = phi_23733_;
                        let _e5980 = unpack2x16float(_e5978.x);
                        let _e5988 = vec3(_e5880.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e5996 = local_7[(_e5870 + 1i)];
                        let _e5998 = (_e5856 + _e5996.x);
                        let _e6002 = ((_e5867 * vec2<f32>(_e5996.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6003 = floor(_e6002);
                        let _e6004 = (_e6002 - _e6003);
                        let _e6006 = i32(_e6003.x);
                        let _e6008 = i32(_e6003.y);
                        phi_23734_ = _e6006;
                        if (_e6006 < 0i) {
                            phi_23734_ = (_e6006 + _e5996.y);
                        }
                        let _e6013 = phi_23734_;
                        phi_23735_ = _e6013;
                        if (_e6013 >= _e5996.y) {
                            phi_23735_ = (_e6013 - _e5996.y);
                        }
                        let _e6018 = phi_23735_;
                        let _e6019 = (_e6018 + 1i);
                        let _e6021 = select(_e6019, 0i, (_e6019 == _e5996.y));
                        let _e6028 = (_e5998 + (max(_e6008, 0i) * _e5996.y));
                        let _e6029 = (_e6028 + _e6018);
                        let _e6034 = global_3.member[(_e6029 >> bitcast<u32>(1i))];
                        if ((_e6029 & 1i) == 0i) {
                            phi_23741_ = _e6034.xy;
                        } else {
                            phi_23741_ = _e6034.zw;
                        }
                        let _e6040 = phi_23741_;
                        let _e6042 = unpack2x16float(_e6040.x);
                        let _e6049 = (_e6028 + _e6021);
                        let _e6054 = global_3.member[(_e6049 >> bitcast<u32>(1i))];
                        if ((_e6049 & 1i) == 0i) {
                            phi_23743_ = _e6054.xy;
                        } else {
                            phi_23743_ = _e6054.zw;
                        }
                        let _e6060 = phi_23743_;
                        let _e6062 = unpack2x16float(_e6060.x);
                        let _e6070 = (_e5998 + (min((_e6008 + 1i), (_e5996.z - 1i)) * _e5996.y));
                        let _e6071 = (_e6070 + _e6018);
                        let _e6076 = global_3.member[(_e6071 >> bitcast<u32>(1i))];
                        if ((_e6071 & 1i) == 0i) {
                            phi_23746_ = _e6076.xy;
                        } else {
                            phi_23746_ = _e6076.zw;
                        }
                        let _e6082 = phi_23746_;
                        let _e6084 = unpack2x16float(_e6082.x);
                        let _e6091 = (_e6070 + _e6021);
                        let _e6096 = global_3.member[(_e6091 >> bitcast<u32>(1i))];
                        if ((_e6091 & 1i) == 0i) {
                            phi_23747_ = _e6096.xy;
                        } else {
                            phi_23747_ = _e6096.zw;
                        }
                        let _e6102 = phi_23747_;
                        let _e6104 = unpack2x16float(_e6102.x);
                        let _e6112 = vec3(_e6004.x);
                        let _e6125 = (_e5805 * (1f - _e5748));
                        phi_24469_ = (_e5746 + ((mix(mix(mix(vec3<f32>(_e5918.x, _e5918.y, unpack2x16float(_e5916.y).x), vec3<f32>(_e5938.x, _e5938.y, unpack2x16float(_e5936.y).x), _e5988), mix(vec3<f32>(_e5960.x, _e5960.y, unpack2x16float(_e5958.y).x), vec3<f32>(_e5980.x, _e5980.y, unpack2x16float(_e5978.y).x), _e5988), vec3(_e5880.y)), mix(mix(vec3<f32>(_e6042.x, _e6042.y, unpack2x16float(_e6040.y).x), vec3<f32>(_e6062.x, _e6062.y, unpack2x16float(_e6060.y).x), _e6112), mix(vec3<f32>(_e6084.x, _e6084.y, unpack2x16float(_e6082.y).x), vec3<f32>(_e6104.x, _e6104.y, unpack2x16float(_e6102.y).x), _e6112), vec3(_e6004.y)), vec3((_e5868 - f32(_e5870)))) * _e5816.w) * _e6125));
                        phi_24468_ = (_e5748 + _e6125);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6130 = phi_24469_;
                        let _e6132 = phi_24468_;
                        phi_23782_ = _e6130;
                        phi_23716_ = _e6132;
                        phi_23715_ = (_e5750 + 1i);
                    }
                }
                let _e6135 = local_48;
                let _e6139 = local_49;
                let _e6140 = (_e6139 + (_e5741 * (1f - _e6135)));
                phi_4957_ = _e1700;
                if _e1700 {
                    let _e6143 = global.member_33[2u];
                    phi_4957_ = (_e6143 > 0.5f);
                }
                let _e6146 = phi_4957_;
                phi_23892_ = _e6140;
                if _e6146 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6149 = global.member_31;
                            let _e6150 = _e6149.xyz;
                            let _e6153 = global.member_33[0u];
                            let _e6158 = global.member_31[3u];
                            let _e6167 = global.member_32[1u];
                            let _e6173 = global.member_32[0u];
                            let _e6176 = (((_e6173 * (1f - smoothstep((_e6153 * 0.5f), _e6153, abs((dot(_e6150, _e1267) - _e6158))))) * smoothstep(0.5f, 0.9f, dot(_e1274, _e6150))) * (1f - smoothstep((_e6167 * 0.5f), _e6167, _e3826)));
                            if (_e6176 <= 0f) {
                                phi_23858_ = _e6140;
                                break;
                            }
                            let _e6183 = global.member_32[3u];
                            let _e6185 = (_e1267 + ((_e1259 - (_e6150 * dot(_e1259, _e6150))) * _e6183));
                            let _e6187 = global.member_30;
                            let _e6192 = (_e6187 * vec4<f32>(_e6185.x, _e6185.y, _e6185.z, 1f));
                            let _e6204 = global.member_32[2u];
                            phi_23857_ = 0f;
                            phi_23856_ = vec3<f32>(0f, 0f, 0f);
                            phi_23855_ = 0i;
                            loop {
                                let _e6207 = phi_23857_;
                                let _e6209 = phi_23856_;
                                let _e6211 = phi_23855_;
                                local_50 = _e6209;
                                local_51 = _e6207;
                                if (_e6211 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6213 = f32(_e6211);
                                    let _e6218 = (_e6213 * 2.3999631f);
                                    let _e6222 = global.member_33[1u];
                                    let _e6227 = ((((vec2<f32>(_e6192.x, -(_e6192.y)) / vec2(_e6192.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6218) * _e6222), sin(_e6218)) * (sqrt(((_e6213 + 0.5f) * 0.083333336f)) * (_e6204 * _e3826))));
                                    let _e6229 = min(_e6227, (vec2<f32>(1f, 1f) - _e6227));
                                    let _e6233 = smoothstep(0f, 0.04f, min(_e6229.x, _e6229.y));
                                    let _e6235 = textureSampleLevel(global_23, global_5, clamp(_e6227, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6236 = _e6235.xyz;
                                    phi_23857_ = (_e6207 + (_e6235.w * _e6233));
                                    phi_23856_ = (_e6209 + ((_e6236 / (vec3<f32>(1f, 1f, 1f) - min(_e6236, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6233));
                                    phi_23855_ = (_e6211 + 1i);
                                }
                            }
                            let _e6247 = local_50;
                            let _e6250 = local_51;
                            phi_23858_ = mix(_e6140, ((_e6247 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6140 * (1f - (_e6250 * 0.083333336f)))), vec3(_e6176));
                            break;
                        }
                    }
                    let _e6258 = phi_23858_;
                    phi_23892_ = _e6258;
                }
                let _e6260 = phi_23892_;
                phi_23891_ = _e6260;
            }
            let _e6262 = phi_23891_;
            phi_24128_ = (_e4291 + (((_e4286 * (_e5576 - _e4155)) + (_e4284 * (_e6262 - _e4279))) * _e1786));
        }
        let _e6271 = phi_24128_;
        let _e6274 = global.member_13[3u];
        phi_24198_ = _e6271;
        if (_e6274 > 0.5f) {
            let _e6277 = global.member_11;
            let _e6282 = global.member_11[3u];
            let _e6284 = global_20;
            let _e6287 = global.member_12;
            let _e6292 = global.member_13;
            let _e6295 = clamp(floor((_e6284.xy * _e6287.xy)), vec2<f32>(0f, 0f), (_e6292.xy - vec2<f32>(1f, 1f)));
            let _e6300 = global.member_12[2u];
            let _e6304 = global.member_12[3u];
            let _e6309 = global.member_13[2u];
            let _e6314 = global.member_13[1u];
            let _e6320 = global.member_13[0u];
            let _e6324 = u32(((((clamp(floor(((log2(max((dot(_e6277.xyz, _e1267) + _e6282), 0.000001f)) * _e6300) + _e6304)), 0f, (_e6309 - 1f)) * _e6314) + _e6295.y) * _e6320) + _e6295.x));
            let _e6331 = global_21.member[(_e6324 >> bitcast<u32>(2i))][(_e6324 & 3u)];
            let _e6332 = (_e6331 & 65535u);
            phi_24127_ = _e6271;
            phi_23993_ = _e6332;
            loop {
                let _e6336 = phi_24127_;
                let _e6338 = phi_23993_;
                local_66 = _e6336;
                if (_e6338 < (_e6332 + (_e6331 >> bitcast<u32>(16i)))) {
                    let _e6341 = (_e6338 / 3u);
                    let _e6348 = global_22.member[(_e6341 >> bitcast<u32>(2i))][(_e6341 & 3u)];
                    let _e6354 = ((_e6348 >> bitcast<u32>(((_e6338 - (_e6341 * 3u)) * 10u))) & 1023u);
                    let _e6357 = global_16.member[_e6354];
                    let _e6359 = (_e6357.xyz - _e1267);
                    let _e6360 = dot(_e6359, _e6359);
                    let _e6362 = (_e6360 * _e6357.w);
                    let _e6365 = clamp((1f - (_e6362 * _e6362)), 0f, 1f);
                    let _e6368 = (_e6359 * inverseSqrt(max(_e6360, 0.00000001f)));
                    let _e6371 = global_18.member[_e6354];
                    let _e6374 = global_19.member[_e6354];
                    let _e6382 = clamp(((dot(-(_e6368), _e6374.xyz) * _e6371.w) + _e6374.w), 0f, 1f);
                    let _e6389 = (_e6371.xyz * ((((_e6365 * _e6365) * _e6382) * _e6382) / max(_e6360, 0.0001f)));
                    phi_24125_ = _e6389;
                    if _e1277 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6393 = global.member_21[2u];
                                let _e6394 = u32(_e6393);
                                if (_e6354 < _e6394) {
                                    let _e6398 = global.member_26[_e6354];
                                    let _e6401 = global.member_15[_e6354];
                                    let _e6410 = (_e6398.z * max((_e6401 * vec4<f32>(_e1267.x, _e1267.y, _e1267.z, 1f)).w, 0f));
                                    let _e6413 = global.member_25[0u];
                                    let _e6419 = global.member_25[1u];
                                    let _e6422 = ((_e1267 + (_e1274 * (_e6410 * _e6413))) + (_e6368 * (_e6410 * _e6419)));
                                    let _e6427 = (_e6401 * vec4<f32>(_e6422.x, _e6422.y, _e6422.z, 1f));
                                    if (_e6427.w <= 0f) {
                                        phi_24020_ = 1f;
                                        break;
                                    }
                                    let _e6432 = (_e6427.xyz / vec3(_e6427.w));
                                    let _e6434 = (_e6432.x < 0f);
                                    phi_17052_ = _e6434;
                                    if !(_e6434) {
                                        phi_17052_ = (_e6432.x > 1f);
                                    }
                                    let _e6438 = phi_17052_;
                                    phi_17059_ = _e6438;
                                    if !(_e6438) {
                                        phi_17059_ = (_e6432.y < 0f);
                                    }
                                    let _e6443 = phi_17059_;
                                    phi_17066_ = _e6443;
                                    if !(_e6443) {
                                        phi_17066_ = (_e6432.y > 1f);
                                    }
                                    let _e6448 = phi_17066_;
                                    phi_17073_ = _e6448;
                                    if !(_e6448) {
                                        phi_17073_ = (_e6432.z > 1f);
                                    }
                                    let _e6453 = phi_17073_;
                                    if _e6453 {
                                        phi_24020_ = 1f;
                                        break;
                                    }
                                    let _e6456 = _e6398.xy;
                                    let _e6458 = global.member_23;
                                    let _e6459 = _e6458.zw;
                                    let _e6461 = global.member_22;
                                    let _e6462 = _e6461.xy;
                                    let _e6463 = (_e6462 * 0.5f);
                                    let _e6465 = (_e6456 + (_e6432.xy * _e6459));
                                    let _e6466 = (_e6456 + _e6463);
                                    let _e6468 = ((_e6456 + _e6459) - _e6463);
                                    let _e6473 = vec4<f32>(_e6466.x, _e6466.y, _e6468.x, _e6468.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6477 = global.member_22[2u];
                                            let _e6478 = i32(_e6477);
                                            if (_e6478 <= 0i) {
                                                let _e6482 = clamp(_e6465, _e6473.xy, _e6473.zw);
                                                let _e6487 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6482.x, _e6482.y, _e6432.z).xy, _e6432.z);
                                                phi_24019_ = _e6487;
                                                break;
                                            }
                                            let _e6489 = ((_e6465 / _e6462) + vec2<f32>(0.5f, 0.5f));
                                            let _e6490 = floor(_e6489);
                                            let _e6491 = (_e6489 - _e6490);
                                            let _e6493 = (_e6478 == 1i);
                                            if _e6493 {
                                                let _e6494 = (_e6491 * 2f);
                                                local_3[0i] = (vec2<f32>(3f, 3f) - _e6494);
                                                local_3[1i] = (vec2<f32>(1f, 1f) + _e6494);
                                                let _e6500 = local_3[0i];
                                                local_4[0i] = (((vec2<f32>(2f, 2f) - _e6491) / _e6500) - vec2<f32>(1f, 1f));
                                                let _e6504 = local_3[1i];
                                                local_4[1i] = ((_e6491 / _e6504) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e6508 = (_e6491 * 3f);
                                                local_3[0i] = (vec2<f32>(4f, 4f) - _e6508);
                                                local_3[1i] = vec2<f32>(7f, 7f);
                                                local_3[2i] = (vec2<f32>(1f, 1f) + _e6508);
                                                let _e6516 = local_3[0i];
                                                local_4[0i] = (((vec2<f32>(3f, 3f) - (_e6491 * 2f)) / _e6516) - vec2<f32>(2f, 2f));
                                                let _e6521 = local_3[1i];
                                                local_4[1i] = ((vec2<f32>(3f, 3f) + _e6491) / _e6521);
                                                let _e6524 = local_3[2i];
                                                local_4[2i] = ((_e6491 / _e6524) + vec2<f32>(2f, 2f));
                                            }
                                            let _e6529 = select(3i, 2i, _e6493);
                                            phi_24012_ = 0f;
                                            phi_24009_ = 0i;
                                            loop {
                                                let _e6531 = phi_24012_;
                                                let _e6533 = phi_24009_;
                                                local_52 = _e6531;
                                                if (_e6533 < _e6529) {
                                                    phi_24018_ = _e6531;
                                                    phi_24015_ = 0i;
                                                    loop {
                                                        let _e6536 = phi_24018_;
                                                        let _e6538 = phi_24015_;
                                                        local_64 = _e6536;
                                                        if (_e6538 < _e6529) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e6542 = local_4[_e6538][0u];
                                                            let _e6545 = local_4[_e6533][1u];
                                                            let _e6551 = clamp((_e6462 * ((_e6490 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6542, _e6545))), _e6473.xy, _e6473.zw);
                                                            let _e6554 = local_3[_e6538][0u];
                                                            let _e6557 = local_3[_e6533][1u];
                                                            let _e6563 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6551.x, _e6551.y, _e6432.z).xy, _e6432.z);
                                                            phi_24018_ = (_e6536 + ((_e6554 * _e6557) * _e6563));
                                                            phi_24015_ = (_e6538 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8524 = local_64;
                                                    phi_24012_ = _e8524;
                                                    phi_24009_ = (_e6533 + 1i);
                                                }
                                            }
                                            let _e6569 = local_52;
                                            phi_24019_ = (_e6569 * select(0.0069444445f, 0.0625f, _e6493));
                                            break;
                                        }
                                    }
                                    let _e6572 = phi_24019_;
                                    phi_24020_ = _e6572;
                                    break;
                                }
                                let _e6573 = (_e6354 - _e6394);
                                let _e6576 = global.member_21[3u];
                                if (_e6573 >= u32(_e6576)) {
                                    phi_24020_ = 1f;
                                    break;
                                }
                                let _e6581 = global.member_27[_e6573];
                                let _e6584 = global.member_28[_e6573];
                                let _e6586 = _e6581.xyz;
                                let _e6589 = (_e6581.w * length((_e1267 - _e6586)));
                                let _e6592 = global.member_25[0u];
                                let _e6598 = global.member_25[1u];
                                let _e6602 = (((_e1267 + (_e1274 * (_e6589 * _e6592))) + (_e6368 * (_e6589 * _e6598))) - _e6586);
                                let _e6603 = abs(_e6602);
                                let _e6606 = (_e6603.x >= _e6603.y);
                                phi_17143_ = _e6606;
                                if _e6606 {
                                    phi_17143_ = (_e6603.x >= _e6603.z);
                                }
                                let _e6610 = phi_17143_;
                                if _e6610 {
                                    phi_23996_ = select(1i, 0i, (_e6602.x > 0f));
                                    phi_23994_ = _e6603.x;
                                } else {
                                    let _e6615 = (_e6603.y >= _e6603.z);
                                    if _e6615 {
                                        phi_23997_ = select(3i, 2i, (_e6602.y > 0f));
                                    } else {
                                        phi_23997_ = select(5i, 4i, (_e6602.z > 0f));
                                    }
                                    let _e6623 = phi_23997_;
                                    phi_23996_ = _e6623;
                                    phi_23994_ = select(_e6603.z, _e6603.y, _e6615);
                                }
                                let _e6626 = phi_23996_;
                                let _e6628 = phi_23994_;
                                if (_e6628 <= 0f) {
                                    phi_24020_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e6631 = local_5[_e6626];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e6634 = local_6[_e6626];
                                let _e6639 = global.member_24[2u];
                                let _e6642 = (vec2<f32>(dot(_e6602, _e6631), dot(_e6602, _e6634)) / vec2((_e6628 * _e6639)));
                                let _e6646 = (_e6584.z + (_e6584.w / _e6628));
                                if (_e6646 > 1f) {
                                    phi_24020_ = 1f;
                                    break;
                                }
                                let _e6661 = global.member_24;
                                let _e6662 = _e6661.xy;
                                let _e6664 = (_e6584.xy + (vec2<f32>(f32((_e6626 - (i32(floor((f32(_e6626) / f32(3i)))) * 3i))), f32((_e6626 / 3i))) * _e6662));
                                let _e6673 = global.member_22;
                                let _e6674 = _e6673.xy;
                                let _e6675 = (_e6674 * 0.5f);
                                let _e6677 = (_e6664 + (vec2<f32>((0.5f + (0.5f * _e6642.x)), (0.5f - (0.5f * _e6642.y))) * _e6662));
                                let _e6678 = (_e6664 + _e6675);
                                let _e6680 = ((_e6664 + _e6662) - _e6675);
                                let _e6685 = vec4<f32>(_e6678.x, _e6678.y, _e6680.x, _e6680.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e6689 = global.member_22[2u];
                                        let _e6690 = i32(_e6689);
                                        if (_e6690 <= 0i) {
                                            let _e6694 = clamp(_e6677, _e6685.xy, _e6685.zw);
                                            let _e6699 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6694.x, _e6694.y, _e6646).xy, _e6646);
                                            phi_24008_ = _e6699;
                                            break;
                                        }
                                        let _e6701 = ((_e6677 / _e6674) + vec2<f32>(0.5f, 0.5f));
                                        let _e6702 = floor(_e6701);
                                        let _e6703 = (_e6701 - _e6702);
                                        let _e6705 = (_e6690 == 1i);
                                        if _e6705 {
                                            let _e6706 = (_e6703 * 2f);
                                            local_1[0i] = (vec2<f32>(3f, 3f) - _e6706);
                                            local_1[1i] = (vec2<f32>(1f, 1f) + _e6706);
                                            let _e6712 = local_1[0i];
                                            local_2[0i] = (((vec2<f32>(2f, 2f) - _e6703) / _e6712) - vec2<f32>(1f, 1f));
                                            let _e6716 = local_1[1i];
                                            local_2[1i] = ((_e6703 / _e6716) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e6720 = (_e6703 * 3f);
                                            local_1[0i] = (vec2<f32>(4f, 4f) - _e6720);
                                            local_1[1i] = vec2<f32>(7f, 7f);
                                            local_1[2i] = (vec2<f32>(1f, 1f) + _e6720);
                                            let _e6728 = local_1[0i];
                                            local_2[0i] = (((vec2<f32>(3f, 3f) - (_e6703 * 2f)) / _e6728) - vec2<f32>(2f, 2f));
                                            let _e6733 = local_1[1i];
                                            local_2[1i] = ((vec2<f32>(3f, 3f) + _e6703) / _e6733);
                                            let _e6736 = local_1[2i];
                                            local_2[2i] = ((_e6703 / _e6736) + vec2<f32>(2f, 2f));
                                        }
                                        let _e6741 = select(3i, 2i, _e6705);
                                        phi_24001_ = 0f;
                                        phi_23998_ = 0i;
                                        loop {
                                            let _e6743 = phi_24001_;
                                            let _e6745 = phi_23998_;
                                            local_53 = _e6743;
                                            if (_e6745 < _e6741) {
                                                phi_24007_ = _e6743;
                                                phi_24004_ = 0i;
                                                loop {
                                                    let _e6748 = phi_24007_;
                                                    let _e6750 = phi_24004_;
                                                    local_65 = _e6748;
                                                    if (_e6750 < _e6741) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6754 = local_2[_e6750][0u];
                                                        let _e6757 = local_2[_e6745][1u];
                                                        let _e6763 = clamp((_e6674 * ((_e6702 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6754, _e6757))), _e6685.xy, _e6685.zw);
                                                        let _e6766 = local_1[_e6750][0u];
                                                        let _e6769 = local_1[_e6745][1u];
                                                        let _e6775 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6763.x, _e6763.y, _e6646).xy, _e6646);
                                                        phi_24007_ = (_e6748 + ((_e6766 * _e6769) * _e6775));
                                                        phi_24004_ = (_e6750 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8536 = local_65;
                                                phi_24001_ = _e8536;
                                                phi_23998_ = (_e6745 + 1i);
                                            }
                                        }
                                        let _e6781 = local_53;
                                        phi_24008_ = (_e6781 * select(0.0069444445f, 0.0625f, _e6705));
                                        break;
                                    }
                                }
                                let _e6784 = phi_24008_;
                                phi_24020_ = _e6784;
                                break;
                            }
                        }
                        let _e6786 = phi_24020_;
                        phi_24125_ = (_e6389 * _e6786);
                    }
                    let _e6789 = phi_24125_;
                    let _e6791 = normalize((_e6368 + _e1269));
                    let _e6793 = clamp(dot(_e1259, _e6368), 0f, 1f);
                    let _e6795 = clamp(dot(_e1259, _e6791), 0f, 1f);
                    let _e6801 = (_e3831 + (_e3868 * pow((1f - clamp(dot(_e1269, _e6791), 0f, 1f)), 5f)));
                    let _e6804 = (((_e6795 * _e6795) * _e3873) + 1f);
                    local_63 = (_e6336 + (((((vec3<f32>(1f, 1f, 1f) - _e6801) * _e3829) + ((_e6801 * ((_e3871 / ((3.1415927f * _e6804) * _e6804)) * (0.5f / max(((_e6793 * _e3883) + (_e3863 * sqrt((((_e6793 * _e6793) * _e3880) + _e3871)))), 0.00001f)))) * 3.1415927f)) * _e6793) * _e6789));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8516 = local_63;
                    phi_24127_ = _e8516;
                    phi_23993_ = (_e6338 + bitcast<u32>(1i));
                }
            }
            let _e8546 = local_66;
            phi_24198_ = _e8546;
        }
        let _e6829 = phi_24198_;
        phi_24194_ = _e6829;
    }
    let _e6831 = phi_24194_;
    let _e6834 = global_8.member_1[1u];
    let _e6838 = global_8.member_5;
    let _e6840 = textureSample(global_30, global_5, _e290);
    let _e6843 = global_28;
    let _e6849 = -(length(_e1268));
    let _e6852 = global.member_7[3u];
    let _e6858 = global.member_9[3u];
    phi_24280_ = (1f - exp((_e6849 * _e6852)));
    if (_e6858 != 0f) {
        let _e6862 = (_e6858 * (_e1267 - _e1266).y);
        if (abs(_e6862) < 0.0001f) {
            phi_24277_ = (1f - (0.5f * _e6862));
        } else {
            phi_24277_ = ((1f - exp(min(-(_e6862), 60f))) / _e6862);
        }
        let _e6873 = phi_24277_;
        let _e6877 = global.member_6[1u];
        let _e6880 = global.member_6[3u];
        phi_24280_ = (1f - exp(((_e6849 * (_e6852 * exp(min((-(_e6858) * (_e6877 - _e6880)), 30f)))) * _e6873)));
    }
    let _e6891 = phi_24280_;
    let _e6893 = global.member_7;
    let _e6899 = global.member_34[2u];
    phi_24327_ = mix((mix(_e6831, _e1692, vec3(_e6834)) + ((_e6838.xyz * _e6840.xyz) * (vec3<f32>(1f, 1f, 1f) + _e6843.yzw))), _e6893.xyz, vec3(_e6891));
    if (_e6899 > 0.5f) {
        let _e6903 = global.member_29[0u];
        if (_e6903 > 0.5f) {
            let _e6906 = global.member_29;
            let _e6913 = ((_e6906.z * _e1259.x) - (_e6906.w * _e1259.z));
            let _e6917 = ((_e6906.w * _e1259.x) + (_e6906.z * _e1259.z));
            let _e6921 = (1.092548f * _e6913);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1259.y), (0.488603f * _e6917), (0.488603f * _e6913), (_e6921 * _e1259.y), ((1.092548f * _e1259.y) * _e6917), (0.315392f * (((3f * _e6917) * _e6917) - 1f)), (_e6921 * _e6917), (0.546274f * ((_e6913 * _e6913) - (_e1259.y * _e1259.y))));
            phi_24290_ = vec3<f32>(0f, 0f, 0f);
            phi_24289_ = 0i;
            loop {
                let _e6936 = phi_24290_;
                let _e6938 = phi_24289_;
                local_54 = _e6936;
                if (_e6938 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e6942 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e6938, 0i)), 0i);
                    let _e6945 = local[_e6938];
                    phi_24290_ = (_e6936 + (_e6942.xyz * _e6945));
                    phi_24289_ = (_e6938 + 1i);
                }
            }
            let _e6950 = local_54;
            let _e6954 = global.member_29[1u];
            phi_24291_ = (max(_e6950, vec3<f32>(0f, 0f, 0f)) * _e6954);
        } else {
            let _e6957 = global.member_9;
            let _e6960 = global.member_8;
            let _e6969 = global.member_8[3u];
            phi_24291_ = (mix(_e6957.xyz, _e6960.xyz, vec3(((_e1259.y * 0.5f) + 0.5f))) * _e6969);
        }
        let _e6972 = phi_24291_;
        let _e6975 = global.member_34[1u];
        phi_24296_ = _e6972;
        if (_e6975 > 0.5f) {
            let _e6980 = global.member_34[0u];
            phi_24295_ = _e6972;
            phi_24294_ = 0i;
            loop {
                let _e6983 = phi_24295_;
                let _e6985 = phi_24294_;
                local_67 = _e6983;
                if (_e6985 < i32(_e6975)) {
                    let _e6988 = (8i * (i32(_e6980) + _e6985));
                    let _e6992 = global_3.member[(_e6988 + 3i)];
                    let _e6993 = bitcast<vec4<f32>>(_e6992);
                    let _e6996 = global_3.member[_e6988];
                    let _e6997 = bitcast<vec4<f32>>(_e6996);
                    let _e7001 = global_3.member[(_e6988 + 1i)];
                    let _e7002 = bitcast<vec4<f32>>(_e7001);
                    let _e7006 = global_3.member[(_e6988 + 2i)];
                    let _e7007 = bitcast<vec4<f32>>(_e7006);
                    let _e7008 = _e6997.xyz;
                    let _e7012 = _e7002.xyz;
                    let _e7016 = _e7007.xyz;
                    let _e7020 = vec3<f32>((dot(_e7008, _e1267) + _e6997.w), (dot(_e7012, _e1267) + _e7002.w), (dot(_e7016, _e1267) + _e7007.w));
                    let _e7021 = _e6993.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7025 = (_e7021 - abs(_e7020));
                            let _e7030 = min(_e7025.x, min(_e7025.y, _e7025.z));
                            if (_e7030 <= 0f) {
                                phi_24330_ = 0f;
                                break;
                            }
                            if (_e6993.w <= 0f) {
                                phi_24330_ = 1f;
                                break;
                            }
                            let _e7034 = min((_e7030 / _e6993.w), 1f);
                            phi_24330_ = ((_e7034 * _e7034) * (3f - (2f * _e7034)));
                            break;
                        }
                    }
                    let _e7040 = phi_24330_;
                    if (_e7040 <= 0f) {
                        phi_24498_ = _e6983;
                        continue;
                    }
                    let _e7045 = global_3.member[(_e6988 + 4i)];
                    let _e7047 = bitcast<vec4<f32>>(_e7045).xyz;
                    let _e7051 = global_3.member[(_e6988 + 5i)];
                    let _e7052 = bitcast<vec4<f32>>(_e7051);
                    let _e7057 = global_3.member[(_e6988 + 6i)][0u];
                    let _e7058 = bitcast<i32>(_e7057);
                    let _e7059 = dot(_e7008, _e1259);
                    let _e7060 = dot(_e7012, _e1259);
                    let _e7061 = dot(_e7016, _e1259);
                    let _e7062 = vec3<f32>(_e7059, _e7060, _e7061);
                    let _e7068 = ((_e1267 + (_e1259 * _e7052.x)) + (_e1269 * _e7052.y));
                    let _e7083 = clamp(((((vec3<f32>((dot(_e7008, _e7068) + _e6997.w), (dot(_e7012, _e7068) + _e7002.w), (dot(_e7016, _e7068) + _e7007.w)) + _e7021) / max((_e7021 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e7047) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e7047 - vec3<f32>(1f, 1f, 1f)));
                    let _e7084 = vec3<i32>(_e7047);
                    let _e7088 = min(vec3<i32>(_e7083), max((_e7084 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7090 = (_e7083 - vec3<f32>(_e7088));
                    let _e7091 = (0.488603f * _e7060);
                    let _e7092 = (0.488603f * _e7061);
                    let _e7093 = (0.488603f * _e7059);
                    let _e7094 = (1.092548f * _e7059);
                    let _e7095 = (_e7094 * _e7060);
                    let _e7097 = ((1.092548f * _e7060) * _e7061);
                    let _e7101 = (0.315392f * (((3f * _e7061) * _e7061) - 1f));
                    let _e7102 = (_e7094 * _e7061);
                    let _e7106 = (0.546274f * ((_e7059 * _e7059) - (_e7060 * _e7060)));
                    let _e7107 = (_e7084 - vec3<i32>(1i, 1i, 1i));
                    let _e7108 = min(_e7088, _e7107);
                    let _e7119 = (_e7058 + ((_e7108.x + (_e7084.x * (_e7108.y + (_e7084.y * _e7108.z)))) * 4i));
                    let _e7120 = (vec3<f32>(1f, 1f, 1f) - _e7090);
                    let _e7127 = ((((((vec3<f32>(_e7108) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7047) * _e7021) * 2f) - _e7021) - _e7020);
                    let _e7133 = (dot((_e7127 * inverseSqrt(max(dot(_e7127, _e7127), 0.0000000001f))), _e7062) + 1f);
                    let _e7136 = (_e7120.x * _e7120.y);
                    let _e7143 = (_e7119 + 3i);
                    let _e7147 = global_3.member[_e7143][1u];
                    let _e7152 = (((_e7136 * _e7120.z) * ((0.25f * (_e7133 * _e7133)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7147).y > 0.5f)));
                    let _e7155 = global_3.member[_e7119];
                    let _e7159 = global_3.member[(_e7119 + 1i)];
                    let _e7163 = global_3.member[(_e7119 + 2i)];
                    let _e7166 = global_3.member[_e7143];
                    let _e7168 = unpack2x16float(_e7155.x);
                    let _e7170 = unpack2x16float(_e7155.y);
                    let _e7172 = unpack2x16float(_e7155.z);
                    let _e7174 = unpack2x16float(_e7155.w);
                    let _e7176 = unpack2x16float(_e7159.x);
                    let _e7178 = unpack2x16float(_e7159.y);
                    let _e7180 = unpack2x16float(_e7159.z);
                    let _e7182 = unpack2x16float(_e7159.w);
                    let _e7184 = unpack2x16float(_e7163.x);
                    let _e7186 = unpack2x16float(_e7163.y);
                    let _e7188 = unpack2x16float(_e7163.z);
                    let _e7190 = unpack2x16float(_e7163.w);
                    let _e7192 = unpack2x16float(_e7166.x);
                    let _e7248 = ((((((((((vec3<f32>(_e7168.x, _e7168.y, _e7170.x) * 0.282095f) + (vec3<f32>(_e7170.y, _e7172.x, _e7172.y) * _e7091)) + (vec3<f32>(_e7174.x, _e7174.y, _e7176.x) * _e7092)) + (vec3<f32>(_e7176.y, _e7178.x, _e7178.y) * _e7093)) + (vec3<f32>(_e7180.x, _e7180.y, _e7182.x) * _e7095)) + (vec3<f32>(_e7182.y, _e7184.x, _e7184.y) * _e7097)) + (vec3<f32>(_e7186.x, _e7186.y, _e7188.x) * _e7101)) + (vec3<f32>(_e7188.y, _e7190.x, _e7190.y) * _e7102)) + (vec3<f32>(_e7192.x, _e7192.y, unpack2x16float(_e7166.y).x) * _e7106)) * _e7152);
                    let _e7254 = min((_e7088 + vec3<i32>(1i, 0i, 0i)), _e7107);
                    let _e7263 = (_e7058 + ((_e7254.x + (_e7084.x * (_e7254.y + (_e7084.y * _e7254.z)))) * 4i));
                    let _e7270 = ((((((vec3<f32>(_e7254) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7047) * _e7021) * 2f) - _e7021) - _e7020);
                    let _e7276 = (dot((_e7270 * inverseSqrt(max(dot(_e7270, _e7270), 0.0000000001f))), _e7062) + 1f);
                    let _e7278 = (_e7090.x * _e7120.y);
                    let _e7284 = (_e7263 + 3i);
                    let _e7288 = global_3.member[_e7284][1u];
                    let _e7293 = (((_e7278 * _e7120.z) * ((0.25f * (_e7276 * _e7276)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7288).y > 0.5f)));
                    let _e7296 = global_3.member[_e7263];
                    let _e7300 = global_3.member[(_e7263 + 1i)];
                    let _e7304 = global_3.member[(_e7263 + 2i)];
                    let _e7307 = global_3.member[_e7284];
                    let _e7309 = unpack2x16float(_e7296.x);
                    let _e7311 = unpack2x16float(_e7296.y);
                    let _e7313 = unpack2x16float(_e7296.z);
                    let _e7315 = unpack2x16float(_e7296.w);
                    let _e7317 = unpack2x16float(_e7300.x);
                    let _e7319 = unpack2x16float(_e7300.y);
                    let _e7321 = unpack2x16float(_e7300.z);
                    let _e7323 = unpack2x16float(_e7300.w);
                    let _e7325 = unpack2x16float(_e7304.x);
                    let _e7327 = unpack2x16float(_e7304.y);
                    let _e7329 = unpack2x16float(_e7304.z);
                    let _e7331 = unpack2x16float(_e7304.w);
                    let _e7333 = unpack2x16float(_e7307.x);
                    let _e7389 = ((((((((((vec3<f32>(_e7309.x, _e7309.y, _e7311.x) * 0.282095f) + (vec3<f32>(_e7311.y, _e7313.x, _e7313.y) * _e7091)) + (vec3<f32>(_e7315.x, _e7315.y, _e7317.x) * _e7092)) + (vec3<f32>(_e7317.y, _e7319.x, _e7319.y) * _e7093)) + (vec3<f32>(_e7321.x, _e7321.y, _e7323.x) * _e7095)) + (vec3<f32>(_e7323.y, _e7325.x, _e7325.y) * _e7097)) + (vec3<f32>(_e7327.x, _e7327.y, _e7329.x) * _e7101)) + (vec3<f32>(_e7329.y, _e7331.x, _e7331.y) * _e7102)) + (vec3<f32>(_e7333.x, _e7333.y, unpack2x16float(_e7307.y).x) * _e7106)) * _e7293);
                    let _e7396 = min((_e7088 + vec3<i32>(0i, 1i, 0i)), _e7107);
                    let _e7405 = (_e7058 + ((_e7396.x + (_e7084.x * (_e7396.y + (_e7084.y * _e7396.z)))) * 4i));
                    let _e7412 = ((((((vec3<f32>(_e7396) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7047) * _e7021) * 2f) - _e7021) - _e7020);
                    let _e7418 = (dot((_e7412 * inverseSqrt(max(dot(_e7412, _e7412), 0.0000000001f))), _e7062) + 1f);
                    let _e7420 = (_e7120.x * _e7090.y);
                    let _e7426 = (_e7405 + 3i);
                    let _e7430 = global_3.member[_e7426][1u];
                    let _e7435 = (((_e7420 * _e7120.z) * ((0.25f * (_e7418 * _e7418)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7430).y > 0.5f)));
                    let _e7438 = global_3.member[_e7405];
                    let _e7442 = global_3.member[(_e7405 + 1i)];
                    let _e7446 = global_3.member[(_e7405 + 2i)];
                    let _e7449 = global_3.member[_e7426];
                    let _e7451 = unpack2x16float(_e7438.x);
                    let _e7453 = unpack2x16float(_e7438.y);
                    let _e7455 = unpack2x16float(_e7438.z);
                    let _e7457 = unpack2x16float(_e7438.w);
                    let _e7459 = unpack2x16float(_e7442.x);
                    let _e7461 = unpack2x16float(_e7442.y);
                    let _e7463 = unpack2x16float(_e7442.z);
                    let _e7465 = unpack2x16float(_e7442.w);
                    let _e7467 = unpack2x16float(_e7446.x);
                    let _e7469 = unpack2x16float(_e7446.y);
                    let _e7471 = unpack2x16float(_e7446.z);
                    let _e7473 = unpack2x16float(_e7446.w);
                    let _e7475 = unpack2x16float(_e7449.x);
                    let _e7531 = ((((((((((vec3<f32>(_e7451.x, _e7451.y, _e7453.x) * 0.282095f) + (vec3<f32>(_e7453.y, _e7455.x, _e7455.y) * _e7091)) + (vec3<f32>(_e7457.x, _e7457.y, _e7459.x) * _e7092)) + (vec3<f32>(_e7459.y, _e7461.x, _e7461.y) * _e7093)) + (vec3<f32>(_e7463.x, _e7463.y, _e7465.x) * _e7095)) + (vec3<f32>(_e7465.y, _e7467.x, _e7467.y) * _e7097)) + (vec3<f32>(_e7469.x, _e7469.y, _e7471.x) * _e7101)) + (vec3<f32>(_e7471.y, _e7473.x, _e7473.y) * _e7102)) + (vec3<f32>(_e7475.x, _e7475.y, unpack2x16float(_e7449.y).x) * _e7106)) * _e7435);
                    let _e7538 = min((_e7088 + vec3<i32>(1i, 1i, 0i)), _e7107);
                    let _e7547 = (_e7058 + ((_e7538.x + (_e7084.x * (_e7538.y + (_e7084.y * _e7538.z)))) * 4i));
                    let _e7554 = ((((((vec3<f32>(_e7538) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7047) * _e7021) * 2f) - _e7021) - _e7020);
                    let _e7560 = (dot((_e7554 * inverseSqrt(max(dot(_e7554, _e7554), 0.0000000001f))), _e7062) + 1f);
                    let _e7561 = (_e7090.x * _e7090.y);
                    let _e7567 = (_e7547 + 3i);
                    let _e7571 = global_3.member[_e7567][1u];
                    let _e7576 = (((_e7561 * _e7120.z) * ((0.25f * (_e7560 * _e7560)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7571).y > 0.5f)));
                    let _e7579 = global_3.member[_e7547];
                    let _e7583 = global_3.member[(_e7547 + 1i)];
                    let _e7587 = global_3.member[(_e7547 + 2i)];
                    let _e7590 = global_3.member[_e7567];
                    let _e7592 = unpack2x16float(_e7579.x);
                    let _e7594 = unpack2x16float(_e7579.y);
                    let _e7596 = unpack2x16float(_e7579.z);
                    let _e7598 = unpack2x16float(_e7579.w);
                    let _e7600 = unpack2x16float(_e7583.x);
                    let _e7602 = unpack2x16float(_e7583.y);
                    let _e7604 = unpack2x16float(_e7583.z);
                    let _e7606 = unpack2x16float(_e7583.w);
                    let _e7608 = unpack2x16float(_e7587.x);
                    let _e7610 = unpack2x16float(_e7587.y);
                    let _e7612 = unpack2x16float(_e7587.z);
                    let _e7614 = unpack2x16float(_e7587.w);
                    let _e7616 = unpack2x16float(_e7590.x);
                    let _e7672 = ((((((((((vec3<f32>(_e7592.x, _e7592.y, _e7594.x) * 0.282095f) + (vec3<f32>(_e7594.y, _e7596.x, _e7596.y) * _e7091)) + (vec3<f32>(_e7598.x, _e7598.y, _e7600.x) * _e7092)) + (vec3<f32>(_e7600.y, _e7602.x, _e7602.y) * _e7093)) + (vec3<f32>(_e7604.x, _e7604.y, _e7606.x) * _e7095)) + (vec3<f32>(_e7606.y, _e7608.x, _e7608.y) * _e7097)) + (vec3<f32>(_e7610.x, _e7610.y, _e7612.x) * _e7101)) + (vec3<f32>(_e7612.y, _e7614.x, _e7614.y) * _e7102)) + (vec3<f32>(_e7616.x, _e7616.y, unpack2x16float(_e7590.y).x) * _e7106)) * _e7576);
                    let _e7679 = min((_e7088 + vec3<i32>(0i, 0i, 1i)), _e7107);
                    let _e7688 = (_e7058 + ((_e7679.x + (_e7084.x * (_e7679.y + (_e7084.y * _e7679.z)))) * 4i));
                    let _e7695 = ((((((vec3<f32>(_e7679) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7047) * _e7021) * 2f) - _e7021) - _e7020);
                    let _e7701 = (dot((_e7695 * inverseSqrt(max(dot(_e7695, _e7695), 0.0000000001f))), _e7062) + 1f);
                    let _e7708 = (_e7688 + 3i);
                    let _e7712 = global_3.member[_e7708][1u];
                    let _e7717 = (((_e7136 * _e7090.z) * ((0.25f * (_e7701 * _e7701)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7712).y > 0.5f)));
                    let _e7720 = global_3.member[_e7688];
                    let _e7724 = global_3.member[(_e7688 + 1i)];
                    let _e7728 = global_3.member[(_e7688 + 2i)];
                    let _e7731 = global_3.member[_e7708];
                    let _e7733 = unpack2x16float(_e7720.x);
                    let _e7735 = unpack2x16float(_e7720.y);
                    let _e7737 = unpack2x16float(_e7720.z);
                    let _e7739 = unpack2x16float(_e7720.w);
                    let _e7741 = unpack2x16float(_e7724.x);
                    let _e7743 = unpack2x16float(_e7724.y);
                    let _e7745 = unpack2x16float(_e7724.z);
                    let _e7747 = unpack2x16float(_e7724.w);
                    let _e7749 = unpack2x16float(_e7728.x);
                    let _e7751 = unpack2x16float(_e7728.y);
                    let _e7753 = unpack2x16float(_e7728.z);
                    let _e7755 = unpack2x16float(_e7728.w);
                    let _e7757 = unpack2x16float(_e7731.x);
                    let _e7813 = ((((((((((vec3<f32>(_e7733.x, _e7733.y, _e7735.x) * 0.282095f) + (vec3<f32>(_e7735.y, _e7737.x, _e7737.y) * _e7091)) + (vec3<f32>(_e7739.x, _e7739.y, _e7741.x) * _e7092)) + (vec3<f32>(_e7741.y, _e7743.x, _e7743.y) * _e7093)) + (vec3<f32>(_e7745.x, _e7745.y, _e7747.x) * _e7095)) + (vec3<f32>(_e7747.y, _e7749.x, _e7749.y) * _e7097)) + (vec3<f32>(_e7751.x, _e7751.y, _e7753.x) * _e7101)) + (vec3<f32>(_e7753.y, _e7755.x, _e7755.y) * _e7102)) + (vec3<f32>(_e7757.x, _e7757.y, unpack2x16float(_e7731.y).x) * _e7106)) * _e7717);
                    let _e7820 = min((_e7088 + vec3<i32>(1i, 0i, 1i)), _e7107);
                    let _e7829 = (_e7058 + ((_e7820.x + (_e7084.x * (_e7820.y + (_e7084.y * _e7820.z)))) * 4i));
                    let _e7836 = ((((((vec3<f32>(_e7820) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7047) * _e7021) * 2f) - _e7021) - _e7020);
                    let _e7842 = (dot((_e7836 * inverseSqrt(max(dot(_e7836, _e7836), 0.0000000001f))), _e7062) + 1f);
                    let _e7848 = (_e7829 + 3i);
                    let _e7852 = global_3.member[_e7848][1u];
                    let _e7857 = (((_e7278 * _e7090.z) * ((0.25f * (_e7842 * _e7842)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7852).y > 0.5f)));
                    let _e7860 = global_3.member[_e7829];
                    let _e7864 = global_3.member[(_e7829 + 1i)];
                    let _e7868 = global_3.member[(_e7829 + 2i)];
                    let _e7871 = global_3.member[_e7848];
                    let _e7873 = unpack2x16float(_e7860.x);
                    let _e7875 = unpack2x16float(_e7860.y);
                    let _e7877 = unpack2x16float(_e7860.z);
                    let _e7879 = unpack2x16float(_e7860.w);
                    let _e7881 = unpack2x16float(_e7864.x);
                    let _e7883 = unpack2x16float(_e7864.y);
                    let _e7885 = unpack2x16float(_e7864.z);
                    let _e7887 = unpack2x16float(_e7864.w);
                    let _e7889 = unpack2x16float(_e7868.x);
                    let _e7891 = unpack2x16float(_e7868.y);
                    let _e7893 = unpack2x16float(_e7868.z);
                    let _e7895 = unpack2x16float(_e7868.w);
                    let _e7897 = unpack2x16float(_e7871.x);
                    let _e7953 = ((((((((((vec3<f32>(_e7873.x, _e7873.y, _e7875.x) * 0.282095f) + (vec3<f32>(_e7875.y, _e7877.x, _e7877.y) * _e7091)) + (vec3<f32>(_e7879.x, _e7879.y, _e7881.x) * _e7092)) + (vec3<f32>(_e7881.y, _e7883.x, _e7883.y) * _e7093)) + (vec3<f32>(_e7885.x, _e7885.y, _e7887.x) * _e7095)) + (vec3<f32>(_e7887.y, _e7889.x, _e7889.y) * _e7097)) + (vec3<f32>(_e7891.x, _e7891.y, _e7893.x) * _e7101)) + (vec3<f32>(_e7893.y, _e7895.x, _e7895.y) * _e7102)) + (vec3<f32>(_e7897.x, _e7897.y, unpack2x16float(_e7871.y).x) * _e7106)) * _e7857);
                    let _e7960 = min((_e7088 + vec3<i32>(0i, 1i, 1i)), _e7107);
                    let _e7969 = (_e7058 + ((_e7960.x + (_e7084.x * (_e7960.y + (_e7084.y * _e7960.z)))) * 4i));
                    let _e7976 = ((((((vec3<f32>(_e7960) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7047) * _e7021) * 2f) - _e7021) - _e7020);
                    let _e7982 = (dot((_e7976 * inverseSqrt(max(dot(_e7976, _e7976), 0.0000000001f))), _e7062) + 1f);
                    let _e7988 = (_e7969 + 3i);
                    let _e7992 = global_3.member[_e7988][1u];
                    let _e7997 = (((_e7420 * _e7090.z) * ((0.25f * (_e7982 * _e7982)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7992).y > 0.5f)));
                    let _e8000 = global_3.member[_e7969];
                    let _e8004 = global_3.member[(_e7969 + 1i)];
                    let _e8008 = global_3.member[(_e7969 + 2i)];
                    let _e8011 = global_3.member[_e7988];
                    let _e8013 = unpack2x16float(_e8000.x);
                    let _e8015 = unpack2x16float(_e8000.y);
                    let _e8017 = unpack2x16float(_e8000.z);
                    let _e8019 = unpack2x16float(_e8000.w);
                    let _e8021 = unpack2x16float(_e8004.x);
                    let _e8023 = unpack2x16float(_e8004.y);
                    let _e8025 = unpack2x16float(_e8004.z);
                    let _e8027 = unpack2x16float(_e8004.w);
                    let _e8029 = unpack2x16float(_e8008.x);
                    let _e8031 = unpack2x16float(_e8008.y);
                    let _e8033 = unpack2x16float(_e8008.z);
                    let _e8035 = unpack2x16float(_e8008.w);
                    let _e8037 = unpack2x16float(_e8011.x);
                    let _e8093 = ((((((((((vec3<f32>(_e8013.x, _e8013.y, _e8015.x) * 0.282095f) + (vec3<f32>(_e8015.y, _e8017.x, _e8017.y) * _e7091)) + (vec3<f32>(_e8019.x, _e8019.y, _e8021.x) * _e7092)) + (vec3<f32>(_e8021.y, _e8023.x, _e8023.y) * _e7093)) + (vec3<f32>(_e8025.x, _e8025.y, _e8027.x) * _e7095)) + (vec3<f32>(_e8027.y, _e8029.x, _e8029.y) * _e7097)) + (vec3<f32>(_e8031.x, _e8031.y, _e8033.x) * _e7101)) + (vec3<f32>(_e8033.y, _e8035.x, _e8035.y) * _e7102)) + (vec3<f32>(_e8037.x, _e8037.y, unpack2x16float(_e8011.y).x) * _e7106)) * _e7997);
                    let _e8100 = min((_e7088 + vec3<i32>(1i, 1i, 1i)), _e7107);
                    let _e8109 = (_e7058 + ((_e8100.x + (_e7084.x * (_e8100.y + (_e7084.y * _e8100.z)))) * 4i));
                    let _e8116 = ((((((vec3<f32>(_e8100) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7047) * _e7021) * 2f) - _e7021) - _e7020);
                    let _e8122 = (dot((_e8116 * inverseSqrt(max(dot(_e8116, _e8116), 0.0000000001f))), _e7062) + 1f);
                    let _e8128 = (_e8109 + 3i);
                    let _e8132 = global_3.member[_e8128][1u];
                    let _e8137 = (((_e7561 * _e7090.z) * ((0.25f * (_e8122 * _e8122)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8132).y > 0.5f)));
                    let _e8140 = global_3.member[_e8109];
                    let _e8144 = global_3.member[(_e8109 + 1i)];
                    let _e8148 = global_3.member[(_e8109 + 2i)];
                    let _e8151 = global_3.member[_e8128];
                    let _e8153 = unpack2x16float(_e8140.x);
                    let _e8155 = unpack2x16float(_e8140.y);
                    let _e8157 = unpack2x16float(_e8140.z);
                    let _e8159 = unpack2x16float(_e8140.w);
                    let _e8161 = unpack2x16float(_e8144.x);
                    let _e8163 = unpack2x16float(_e8144.y);
                    let _e8165 = unpack2x16float(_e8144.z);
                    let _e8167 = unpack2x16float(_e8144.w);
                    let _e8169 = unpack2x16float(_e8148.x);
                    let _e8171 = unpack2x16float(_e8148.y);
                    let _e8173 = unpack2x16float(_e8148.z);
                    let _e8175 = unpack2x16float(_e8148.w);
                    let _e8177 = unpack2x16float(_e8151.x);
                    let _e8233 = ((((((((((vec3<f32>(_e8153.x, _e8153.y, _e8155.x) * 0.282095f) + (vec3<f32>(_e8155.y, _e8157.x, _e8157.y) * _e7091)) + (vec3<f32>(_e8159.x, _e8159.y, _e8161.x) * _e7092)) + (vec3<f32>(_e8161.y, _e8163.x, _e8163.y) * _e7093)) + (vec3<f32>(_e8165.x, _e8165.y, _e8167.x) * _e7095)) + (vec3<f32>(_e8167.y, _e8169.x, _e8169.y) * _e7097)) + (vec3<f32>(_e8171.x, _e8171.y, _e8173.x) * _e7101)) + (vec3<f32>(_e8173.y, _e8175.x, _e8175.y) * _e7102)) + (vec3<f32>(_e8177.x, _e8177.y, unpack2x16float(_e8151.y).x) * _e7106)) * _e8137);
                    let _e8238 = (((((((vec4<f32>(_e7248.x, _e7248.y, _e7248.z, _e7152) + vec4<f32>(_e7389.x, _e7389.y, _e7389.z, _e7293)) + vec4<f32>(_e7531.x, _e7531.y, _e7531.z, _e7435)) + vec4<f32>(_e7672.x, _e7672.y, _e7672.z, _e7576)) + vec4<f32>(_e7813.x, _e7813.y, _e7813.z, _e7717)) + vec4<f32>(_e7953.x, _e7953.y, _e7953.z, _e7857)) + vec4<f32>(_e8093.x, _e8093.y, _e8093.z, _e7997)) + vec4<f32>(_e8233.x, _e8233.y, _e8233.z, _e8137));
                    phi_24499_ = _e6983;
                    if (_e8238.w > 0.00001f) {
                        phi_24499_ = mix(_e6983, ((max(_e8238.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8238.w)) * _e7052.z), vec3(_e7040));
                    }
                    let _e8250 = phi_24499_;
                    phi_24498_ = _e8250;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8252 = phi_24498_;
                    phi_24295_ = _e8252;
                    phi_24294_ = (_e6985 + 1i);
                }
            }
            let _e8561 = local_67;
            phi_24296_ = _e8561;
        }
        let _e8255 = phi_24296_;
        phi_24327_ = (_e8255 * _e1786);
    }
    let _e8258 = phi_24327_;
    let _e8261 = global.member_33[3u];
    phi_24328_ = _e8258;
    if (_e8261 > 0.5f) {
        phi_24328_ = (_e8258 / (vec3<f32>(1f, 1f, 1f) + _e8258));
    }
    let _e8266 = phi_24328_;
    global_31 = vec4<f32>(_e8266.x, _e8266.y, _e8266.z, ((_e458 * _e461) * _e448.w));
    let _e8271 = global_33;
    let _e8272 = global_34;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8272.w <= 0f) {
                phi_24329_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_24329_ = (((_e8272.xy / vec2(_e8272.w)) - (_e8271.xy / vec2(_e8271.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8286 = phi_24329_;
    global_32 = _e8286;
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

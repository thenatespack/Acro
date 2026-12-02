// Generated from mesh_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 33d5c91b34e2e364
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
    var phi_22624_: vec2<f32>;
    var phi_22625_: vec2<f32>;
    var phi_22626_: vec2<f32>;
    var phi_22627_: vec2<f32>;
    var phi_22628_: vec2<f32>;
    var phi_22629_: vec2<f32>;
    var phi_22630_: vec2<f32>;
    var phi_22631_: vec2<f32>;
    var phi_22632_: vec2<f32>;
    var phi_22633_: vec4<f32>;
    var phi_22634_: vec4<f32>;
    var phi_22635_: vec4<f32>;
    var phi_22806_: vec4<f32>;
    var phi_22784_: vec2<f32>;
    var phi_22757_: vec4<f32>;
    var phi_22737_: vec2<f32>;
    var phi_22712_: vec4<f32>;
    var phi_22693_: vec2<f32>;
    var phi_22674_: vec3<f32>;
    var phi_22654_: vec3<f32>;
    var phi_22636_: vec4<f32>;
    var phi_22639_: vec3<f32>;
    var phi_22637_: f32;
    var local_28: vec3<f32>;
    var phi_23435_: vec2<f32>;
    var phi_23376_: f32;
    var phi_22921_: vec3<f32>;
    var phi_22642_: vec3<f32>;
    var phi_22669_: vec3<f32>;
    var phi_23274_: vec4<f32>;
    var phi_22651_: vec3<f32>;
    var phi_22643_: vec3<f32>;
    var phi_22724_: vec2<f32>;
    var phi_22725_: vec3<f32>;
    var phi_22775_: vec3<f32>;
    var phi_22768_: vec2<f32>;
    var phi_22769_: vec3<f32>;
    var phi_22824_: vec3<f32>;
    var phi_22817_: vec2<f32>;
    var phi_22818_: vec3<f32>;
    var phi_22825_: vec3<f32>;
    var phi_22645_: vec2<f32>;
    var phi_22646_: vec3<f32>;
    var phi_22831_: vec3<f32>;
    var phi_22830_: vec3<f32>;
    var phi_22829_: vec3<f32>;
    var phi_22826_: f32;
    var phi_4303_: bool;
    var phi_23506_: vec3<f32>;
    var phi_22832_: i32;
    var phi_6940_: bool;
    var local_29: i32;
    var local_30: i32;
    var local_31: i32;
    var phi_7053_: bool;
    var phi_7060_: bool;
    var phi_7067_: bool;
    var local_32: i32;
    var local_33: i32;
    var local_34: i32;
    var phi_22837_: f32;
    var phi_22834_: i32;
    var phi_22843_: f32;
    var phi_22840_: i32;
    var local_35: f32;
    var phi_22844_: f32;
    var phi_22845_: f32;
    var local_36: i32;
    var local_37: i32;
    var local_38: i32;
    var phi_7340_: bool;
    var phi_7347_: bool;
    var phi_7354_: bool;
    var phi_22857_: f32;
    var phi_22854_: i32;
    var phi_22863_: f32;
    var phi_22860_: i32;
    var local_39: f32;
    var phi_22864_: f32;
    var phi_22865_: f32;
    var phi_22886_: f32;
    var phi_22883_: vec3<f32>;
    var phi_22885_: f32;
    var phi_22882_: vec3<f32>;
    var phi_22888_: vec3<f32>;
    var phi_22887_: f32;
    var phi_23553_: f32;
    var phi_23487_: vec3<f32>;
    var phi_23144_: vec4<f32>;
    var phi_23218_: vec4<f32>;
    var phi_23219_: vec4<f32>;
    var phi_23220_: vec4<f32>;
    var phi_23221_: f32;
    var phi_23246_: vec4<f32>;
    var phi_23258_: vec4<f32>;
    var phi_23259_: vec4<f32>;
    var phi_23260_: vec4<f32>;
    var phi_23313_: f32;
    var phi_23655_: f32;
    var phi_24182_: vec3<f32>;
    var phi_24181_: i32;
    var local_40: vec3<f32>;
    var phi_24183_: vec3<f32>;
    var phi_24193_: vec3<f32>;
    var phi_24192_: i32;
    var local_41: vec3<f32>;
    var phi_24194_: vec3<f32>;
    var phi_24200_: vec3<f32>;
    var phi_24199_: i32;
    var phi_24613_: f32;
    var phi_24651_: vec3<f32>;
    var phi_24650_: vec3<f32>;
    var local_42: vec3<f32>;
    var phi_24210_: vec3<f32>;
    var phi_24211_: vec3<f32>;
    var phi_24207_: u32;
    var phi_11027_: bool;
    var phi_11034_: bool;
    var phi_11041_: bool;
    var phi_11048_: bool;
    var phi_24519_: f32;
    var phi_24516_: i32;
    var phi_24525_: f32;
    var phi_24522_: i32;
    var local_43: f32;
    var phi_24526_: f32;
    var phi_11118_: bool;
    var phi_24504_: i32;
    var phi_24503_: i32;
    var phi_24501_: f32;
    var phi_24508_: f32;
    var phi_24505_: i32;
    var phi_24514_: f32;
    var phi_24511_: i32;
    var local_44: f32;
    var phi_24515_: f32;
    var phi_24527_: f32;
    var phi_24578_: vec3<f32>;
    var phi_24209_: vec3<f32>;
    var phi_23343_: vec4<f32>;
    var phi_23357_: vec4<f32>;
    var phi_23358_: vec4<f32>;
    var phi_23359_: vec4<f32>;
    var phi_23496_: f32;
    var phi_23478_: f32;
    var phi_23538_: vec3<f32>;
    var phi_23537_: vec3<f32>;
    var phi_23542_: f32;
    var phi_23541_: f32;
    var phi_23669_: vec3<f32>;
    var phi_23573_: vec3<f32>;
    var phi_23572_: i32;
    var local_45: vec3<f32>;
    var phi_23576_: i32;
    var phi_23577_: i32;
    var phi_23583_: i32;
    var phi_23584_: i32;
    var phi_23627_: vec3<f32>;
    var phi_23615_: vec2<f32>;
    var phi_23591_: vec3<f32>;
    var phi_4852_: bool;
    var phi_23611_: f32;
    var phi_23610_: vec3<f32>;
    var phi_23609_: i32;
    var local_46: vec3<f32>;
    var local_47: f32;
    var phi_23612_: vec3<f32>;
    var phi_23636_: vec3<f32>;
    var phi_23676_: vec3<f32>;
    var phi_23675_: i32;
    var phi_24176_: f32;
    var phi_24621_: vec3<f32>;
    var phi_24620_: vec3<f32>;
    var phi_23677_: vec3<f32>;
    var phi_23700_: i32;
    var phi_23701_: i32;
    var phi_23707_: i32;
    var phi_23708_: i32;
    var phi_23714_: vec3<f32>;
    var phi_23796_: vec3<f32>;
    var phi_23730_: f32;
    var phi_23729_: i32;
    var phi_23731_: f32;
    var phi_23732_: vec3<f32>;
    var phi_23733_: vec3<f32>;
    var phi_23734_: i32;
    var phi_23735_: i32;
    var phi_23741_: vec2<u32>;
    var phi_23743_: vec2<u32>;
    var phi_23746_: vec2<u32>;
    var phi_23747_: vec2<u32>;
    var phi_23748_: i32;
    var phi_23749_: i32;
    var phi_23755_: vec2<u32>;
    var phi_23757_: vec2<u32>;
    var phi_23760_: vec2<u32>;
    var phi_23761_: vec2<u32>;
    var phi_24635_: vec3<f32>;
    var phi_24634_: f32;
    var local_48: f32;
    var local_49: vec3<f32>;
    var phi_4970_: bool;
    var phi_23871_: f32;
    var phi_23870_: vec3<f32>;
    var phi_23869_: i32;
    var local_50: vec3<f32>;
    var local_51: f32;
    var phi_23872_: vec3<f32>;
    var phi_23906_: vec3<f32>;
    var phi_23905_: vec3<f32>;
    var phi_24142_: vec3<f32>;
    var phi_24141_: vec3<f32>;
    var phi_24007_: u32;
    var phi_17065_: bool;
    var phi_17072_: bool;
    var phi_17079_: bool;
    var phi_17086_: bool;
    var phi_24026_: f32;
    var phi_24023_: i32;
    var phi_24032_: f32;
    var phi_24029_: i32;
    var local_52: f32;
    var phi_24033_: f32;
    var phi_17156_: bool;
    var phi_24011_: i32;
    var phi_24010_: i32;
    var phi_24008_: f32;
    var phi_24015_: f32;
    var phi_24012_: i32;
    var phi_24021_: f32;
    var phi_24018_: i32;
    var local_53: f32;
    var phi_24022_: f32;
    var phi_24034_: f32;
    var phi_24139_: vec3<f32>;
    var phi_24212_: vec3<f32>;
    var phi_24208_: vec3<f32>;
    var phi_24291_: f32;
    var phi_24294_: f32;
    var phi_24304_: vec3<f32>;
    var phi_24303_: i32;
    var local_54: vec3<f32>;
    var phi_24305_: vec3<f32>;
    var phi_24309_: vec3<f32>;
    var phi_24308_: i32;
    var phi_24496_: f32;
    var phi_24665_: vec3<f32>;
    var phi_24664_: vec3<f32>;
    var phi_24310_: vec3<f32>;
    var phi_24341_: vec3<f32>;
    var phi_24342_: vec3<f32>;
    var phi_24495_: vec2<f32>;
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
            phi_22624_ = _e320.yz;
        } else {
            phi_22624_ = vec2<f32>(_e320.z, -(_e320.y));
        }
        let _e337 = phi_22624_;
        let _e338 = (_e337 + _e327);
        let _e339 = (_e297 > 1.5f);
        if _e339 {
            phi_22625_ = _e320.zx;
        } else {
            phi_22625_ = _e320.xz;
        }
        let _e343 = phi_22625_;
        let _e344 = (_e343 + _e327);
        if _e330 {
            phi_22626_ = _e320.yx;
        } else {
            phi_22626_ = vec2<f32>(_e320.x, -(_e320.y));
        }
        let _e351 = phi_22626_;
        let _e352 = (_e351 + _e327);
        if _e330 {
            phi_22627_ = _e322.yz;
        } else {
            phi_22627_ = vec2<f32>(_e322.z, -(_e322.y));
        }
        let _e359 = phi_22627_;
        if _e330 {
            phi_22628_ = _e324.yz;
        } else {
            phi_22628_ = vec2<f32>(_e324.z, -(_e324.y));
        }
        let _e366 = phi_22628_;
        let _e371 = vec4<f32>(_e359.x, _e359.y, _e366.x, _e366.y);
        if _e339 {
            phi_22629_ = _e322.zx;
        } else {
            phi_22629_ = _e322.xz;
        }
        let _e375 = phi_22629_;
        if _e339 {
            phi_22630_ = _e324.zx;
        } else {
            phi_22630_ = _e324.xz;
        }
        let _e379 = phi_22630_;
        let _e384 = vec4<f32>(_e375.x, _e375.y, _e379.x, _e379.y);
        if _e330 {
            phi_22631_ = _e322.yx;
        } else {
            phi_22631_ = vec2<f32>(_e322.x, -(_e322.y));
        }
        let _e391 = phi_22631_;
        if _e330 {
            phi_22632_ = _e324.yx;
        } else {
            phi_22632_ = vec2<f32>(_e324.x, -(_e324.y));
        }
        let _e398 = phi_22632_;
        let _e403 = vec4<f32>(_e391.x, _e391.y, _e398.x, _e398.y);
        phi_22633_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e318.x > 0f) {
            let _e408 = textureSampleGrad(global_25, global_5, _e338, _e371.xy, _e371.zw);
            phi_22633_ = (_e408 * _e318.x);
        }
        let _e411 = phi_22633_;
        phi_22634_ = _e411;
        if (_e318.y > 0f) {
            let _e416 = textureSampleGrad(global_25, global_5, _e344, _e384.xy, _e384.zw);
            phi_22634_ = (_e411 + (_e416 * _e318.y));
        }
        let _e420 = phi_22634_;
        phi_22635_ = _e420;
        if (_e318.z > 0f) {
            let _e425 = textureSampleGrad(global_25, global_5, _e352, _e403.xy, _e403.zw);
            phi_22635_ = (_e420 + (_e425 * _e318.z));
        }
        let _e429 = phi_22635_;
        phi_22806_ = _e403;
        phi_22784_ = _e352;
        phi_22757_ = _e384;
        phi_22737_ = _e344;
        phi_22712_ = _e371;
        phi_22693_ = _e338;
        phi_22674_ = _e318;
        phi_22654_ = _e306;
        phi_22636_ = _e429;
    } else {
        let _e430 = textureSample(global_25, global_5, _e290);
        phi_22806_ = vec4<f32>();
        phi_22784_ = vec2<f32>();
        phi_22757_ = vec4<f32>();
        phi_22737_ = vec2<f32>();
        phi_22712_ = vec4<f32>();
        phi_22693_ = vec2<f32>();
        phi_22674_ = vec3<f32>();
        phi_22654_ = vec3<f32>();
        phi_22636_ = _e430;
    }
    let _e432 = phi_22806_;
    let _e434 = phi_22784_;
    let _e436 = phi_22757_;
    let _e438 = phi_22737_;
    let _e440 = phi_22712_;
    let _e442 = phi_22693_;
    let _e444 = phi_22674_;
    let _e446 = phi_22654_;
    let _e448 = phi_22636_;
    let _e449 = global_26;
    let _e450 = _e449.xyz;
    let _e452 = global_8.member;
    let _e455 = _e448.xyz;
    let _e456 = ((_e450 * _e452.xyz) * _e455);
    let _e459 = global_8.member[3u];
    let _e464 = global_8.member_6[0u];
    if ((_e459 * _e448.w) < _e464) {
        discard;
    }
    let _e467 = global_26[3u];
    let _e470 = global_8.member_1[0u];
    phi_22639_ = _e456;
    if (_e470 > 0.5f) {
        let _e472 = global_17;
        let _e475 = floor((_e472.xz * vec2<f32>(0.5f, 0.5f)));
        let _e479 = abs((_e475.x + _e475.y));
        phi_22639_ = (_e456 * select(0.75f, 1f, ((_e479 - (floor((_e479 / 2f)) * 2f)) < 0.5f)));
    }
    let _e488 = phi_22639_;
    let _e491 = global_8.member_3[3u];
    phi_23435_ = vec2<f32>(0f, 0f);
    phi_23376_ = 0f;
    phi_22921_ = _e488;
    if (_e491 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e496 = global_8.member_2[3u];
                let _e498 = vec4<f32>(_e496, _e491, 0f, 0f).xyy;
                let _e500 = floor((_e498 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e502 = (_e498 - (_e500 * 65536f));
                let _e504 = floor((_e502 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e506 = (_e502 - (_e504 * 256f));
                let _e518 = (_e500.y - 128f);
                let _e525 = (floor((_e518 * 0.03125f)) * 0.33333334f);
                let _e529 = global_9;
                let _e530 = normalize(_e529);
                let _e531 = global_10;
                let _e532 = _e531.xyz;
                let _e533 = dot(_e530, _e532);
                let _e539 = ((_e533 / max(length((_e532 - (_e530 * _e533))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e506.x, _e504.x, _e500.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_55 = (vec2<f32>(_e506.y, _e504.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e539) < -2f) {
                    phi_22637_ = 0f;
                    break;
                }
                let _e542 = global_11;
                let _e543 = (_e542 * (4f * exp2(((_e518 - (floor((_e518 / 32f)) * 32f)) * 0.33333334f))));
                let _e544 = floor(_e543);
                let _e545 = (_e543 - _e544);
                let _e549 = ((_e545 * _e545) * (vec3<f32>(3f, 3f, 3f) - (_e545 * 2f)));
                let _e551 = bitcast<vec3<u32>>(vec3<i32>(_e544));
                let _e560 = ((((_e551.x * 1597334677u) ^ (_e551.y * 3812015801u)) ^ (_e551.z * 2798796415u)) * 1597334677u);
                let _e569 = bitcast<vec3<u32>>(vec3<i32>((_e544 + vec3<f32>(1f, 0f, 0f))));
                let _e578 = ((((_e569.x * 1597334677u) ^ (_e569.y * 3812015801u)) ^ (_e569.z * 2798796415u)) * 1597334677u);
                let _e589 = bitcast<vec3<u32>>(vec3<i32>((_e544 + vec3<f32>(0f, 1f, 0f))));
                let _e598 = ((((_e589.x * 1597334677u) ^ (_e589.y * 3812015801u)) ^ (_e589.z * 2798796415u)) * 1597334677u);
                let _e607 = bitcast<vec3<u32>>(vec3<i32>((_e544 + vec3<f32>(1f, 1f, 0f))));
                let _e616 = ((((_e607.x * 1597334677u) ^ (_e607.y * 3812015801u)) ^ (_e607.z * 2798796415u)) * 1597334677u);
                let _e628 = bitcast<vec3<u32>>(vec3<i32>((_e544 + vec3<f32>(0f, 0f, 1f))));
                let _e637 = ((((_e628.x * 1597334677u) ^ (_e628.y * 3812015801u)) ^ (_e628.z * 2798796415u)) * 1597334677u);
                let _e646 = bitcast<vec3<u32>>(vec3<i32>((_e544 + vec3<f32>(1f, 0f, 1f))));
                let _e655 = ((((_e646.x * 1597334677u) ^ (_e646.y * 3812015801u)) ^ (_e646.z * 2798796415u)) * 1597334677u);
                let _e665 = bitcast<vec3<u32>>(vec3<i32>((_e544 + vec3<f32>(0f, 1f, 1f))));
                let _e674 = ((((_e665.x * 1597334677u) ^ (_e665.y * 3812015801u)) ^ (_e665.z * 2798796415u)) * 1597334677u);
                let _e683 = bitcast<vec3<u32>>(vec3<i32>((_e544 + vec3<f32>(1f, 1f, 1f))));
                let _e692 = ((((_e683.x * 1597334677u) ^ (_e683.y * 3812015801u)) ^ (_e683.z * 2798796415u)) * 1597334677u);
                let _e705 = ((_e543 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e706 = floor(_e705);
                let _e707 = (_e705 - _e706);
                let _e711 = ((_e707 * _e707) * (vec3<f32>(3f, 3f, 3f) - (_e707 * 2f)));
                let _e713 = bitcast<vec3<u32>>(vec3<i32>(_e706));
                let _e722 = ((((_e713.x * 1597334677u) ^ (_e713.y * 3812015801u)) ^ (_e713.z * 2798796415u)) * 1597334677u);
                let _e731 = bitcast<vec3<u32>>(vec3<i32>((_e706 + vec3<f32>(1f, 0f, 0f))));
                let _e740 = ((((_e731.x * 1597334677u) ^ (_e731.y * 3812015801u)) ^ (_e731.z * 2798796415u)) * 1597334677u);
                let _e751 = bitcast<vec3<u32>>(vec3<i32>((_e706 + vec3<f32>(0f, 1f, 0f))));
                let _e760 = ((((_e751.x * 1597334677u) ^ (_e751.y * 3812015801u)) ^ (_e751.z * 2798796415u)) * 1597334677u);
                let _e769 = bitcast<vec3<u32>>(vec3<i32>((_e706 + vec3<f32>(1f, 1f, 0f))));
                let _e778 = ((((_e769.x * 1597334677u) ^ (_e769.y * 3812015801u)) ^ (_e769.z * 2798796415u)) * 1597334677u);
                let _e790 = bitcast<vec3<u32>>(vec3<i32>((_e706 + vec3<f32>(0f, 0f, 1f))));
                let _e799 = ((((_e790.x * 1597334677u) ^ (_e790.y * 3812015801u)) ^ (_e790.z * 2798796415u)) * 1597334677u);
                let _e808 = bitcast<vec3<u32>>(vec3<i32>((_e706 + vec3<f32>(1f, 0f, 1f))));
                let _e817 = ((((_e808.x * 1597334677u) ^ (_e808.y * 3812015801u)) ^ (_e808.z * 2798796415u)) * 1597334677u);
                let _e827 = bitcast<vec3<u32>>(vec3<i32>((_e706 + vec3<f32>(0f, 1f, 1f))));
                let _e836 = ((((_e827.x * 1597334677u) ^ (_e827.y * 3812015801u)) ^ (_e827.z * 2798796415u)) * 1597334677u);
                let _e845 = bitcast<vec3<u32>>(vec3<i32>((_e706 + vec3<f32>(1f, 1f, 1f))));
                let _e854 = ((((_e845.x * 1597334677u) ^ (_e845.y * 3812015801u)) ^ (_e845.z * 2798796415u)) * 1597334677u);
                let _e867 = mix(0.45f, 0.05f, _e525);
                phi_22637_ = smoothstep(-(_e867), _e867, ((_e539 + -24.45f) + ((((mix(mix(mix((f32(((_e560 ^ (_e560 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e578 ^ (_e578 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e549.x), mix((f32(((_e598 ^ (_e598 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e616 ^ (_e616 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e549.x), _e549.y), mix(mix((f32(((_e637 ^ (_e637 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e655 ^ (_e655 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e549.x), mix((f32(((_e674 ^ (_e674 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e692 ^ (_e692 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e549.x), _e549.y), _e549.z) * 0.65f) + (mix(mix(mix((f32(((_e722 ^ (_e722 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e740 ^ (_e740 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e711.x), mix((f32(((_e760 ^ (_e760 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e778 ^ (_e778 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e711.x), _e711.y), mix(mix((f32(((_e799 ^ (_e799 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e817 ^ (_e817 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e711.x), mix((f32(((_e836 ^ (_e836 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e854 ^ (_e854 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e711.x), _e711.y), _e711.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e525))));
                break;
            }
        }
        let _e876 = phi_22637_;
        let _e878 = local_28;
        let _e8316 = local_55;
        phi_23435_ = _e8316;
        phi_23376_ = _e876;
        phi_22921_ = mix(_e488, ((_e450 * _e878) * mix(vec3<f32>(1f, 1f, 1f), (_e455 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e876));
    }
    let _e886 = phi_23435_;
    let _e888 = phi_23376_;
    let _e890 = phi_22921_;
    let _e891 = global_9;
    let _e892 = normalize(_e891);
    let _e895 = global_8.member_6[3u];
    let _e896 = (_e895 < -0.5f);
    phi_23274_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_22651_ = _e446;
    phi_22643_ = _e892;
    if _e896 {
        let _e897 = textureSample(global_23, global_5, _e276);
        let _e898 = global_10;
        let _e899 = _e898.xyz;
        let _e902 = (_e899 - (_e892 * dot(_e892, _e899)));
        phi_22642_ = _e892;
        if (dot(_e902, _e902) > 0.000000000001f) {
            let _e905 = normalize(_e902);
            let _e908 = global_10[3u];
            phi_22642_ = normalize((((_e905 * ((_e897.x * 2f) - 1f)) + ((cross(_e892, _e905) * select(1f, -1f, (_e908 < 0f))) * ((_e897.y * 2f) - 1f))) + (_e892 * ((_e897.z * 2f) - 1f))));
        }
        let _e928 = phi_22642_;
        phi_22669_ = _e446;
        if _e294 {
            let _e929 = global_12;
            let _e930 = global_13;
            let _e931 = global_14;
            phi_22669_ = normalize((transpose(mat3x3<f32>(_e929, _e930, _e931)) * _e928));
        }
        let _e937 = phi_22669_;
        phi_23274_ = _e897;
        phi_22651_ = _e937;
        phi_22643_ = _e928;
    }
    let _e939 = phi_23274_;
    let _e941 = phi_22651_;
    let _e943 = phi_22643_;
    let _e946 = global_8.member_6[1u];
    let _e947 = (_e946 > 0.5f);
    if (_e947 && _e294) {
        let _e951 = global_8.member_7[1u];
        let _e954 = ((_e951 > 0.5f) && (_e951 < 1.5f));
        let _e956 = sign((_e941 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_22775_ = vec3<f32>(0f, 0f, 0f);
        if (_e444.x > 0f) {
            let _e959 = vec3(_e954);
            let _e960 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e959);
            let _e961 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e959);
            let _e963 = vec3<f32>(_e956.x, 0f, 0f);
            let _e966 = textureSampleGrad(global_15, global_5, _e442, _e440.xy, _e440.zw);
            let _e969 = global_8.member_6[2u];
            if (_e969 > 0.5f) {
                if (_e969 > 1.5f) {
                    phi_22724_ = _e966.xw;
                } else {
                    phi_22724_ = _e966.xy;
                }
                let _e975 = phi_22724_;
                let _e977 = ((_e975 * 2f) - vec2<f32>(1f, 1f));
                phi_22725_ = vec3<f32>(_e977.x, _e977.y, sqrt(clamp((1f - dot(_e977, _e977)), 0f, 1f)));
            } else {
                phi_22725_ = ((_e966.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e989 = phi_22725_;
            let _e992 = global_8.member_4[2u];
            let _e994 = (_e989.xy * _e992);
            let _e999 = vec3<f32>(_e994.x, _e989.y, _e989.z);
            let _e1009 = (vec3<f32>(dot(_e941, _e960), dot(_e941, _e961), dot(_e941, _e963)) + vec3<f32>(0f, 0f, 1f));
            let _e1010 = (vec3<f32>(_e999.x, _e994.y, _e999.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1016 = (((_e1009 * dot(_e1009, _e1010)) / vec3(_e1009.z)) - _e1010);
            phi_22775_ = ((((_e960 * _e1016.x) + (_e961 * _e1016.y)) + (_e963 * _e1016.z)) * _e444.x);
        }
        let _e1027 = phi_22775_;
        phi_22824_ = _e1027;
        if (_e444.y > 0f) {
            let _e1031 = vec3((_e951 > 1.5f));
            let _e1032 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1031);
            let _e1033 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1031);
            let _e1035 = vec3<f32>(0f, _e956.y, 0f);
            let _e1038 = textureSampleGrad(global_15, global_5, _e438, _e436.xy, _e436.zw);
            let _e1041 = global_8.member_6[2u];
            if (_e1041 > 0.5f) {
                if (_e1041 > 1.5f) {
                    phi_22768_ = _e1038.xw;
                } else {
                    phi_22768_ = _e1038.xy;
                }
                let _e1047 = phi_22768_;
                let _e1049 = ((_e1047 * 2f) - vec2<f32>(1f, 1f));
                phi_22769_ = vec3<f32>(_e1049.x, _e1049.y, sqrt(clamp((1f - dot(_e1049, _e1049)), 0f, 1f)));
            } else {
                phi_22769_ = ((_e1038.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1061 = phi_22769_;
            let _e1064 = global_8.member_4[2u];
            let _e1066 = (_e1061.xy * _e1064);
            let _e1071 = vec3<f32>(_e1066.x, _e1061.y, _e1061.z);
            let _e1081 = (vec3<f32>(dot(_e941, _e1032), dot(_e941, _e1033), dot(_e941, _e1035)) + vec3<f32>(0f, 0f, 1f));
            let _e1082 = (vec3<f32>(_e1071.x, _e1066.y, _e1071.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1088 = (((_e1081 * dot(_e1081, _e1082)) / vec3(_e1081.z)) - _e1082);
            phi_22824_ = (_e1027 + ((((_e1032 * _e1088.x) + (_e1033 * _e1088.y)) + (_e1035 * _e1088.z)) * _e444.y));
        }
        let _e1100 = phi_22824_;
        phi_22825_ = _e1100;
        if (_e444.z > 0f) {
            let _e1103 = vec3(_e954);
            let _e1104 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1103);
            let _e1105 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1103);
            let _e1107 = vec3<f32>(0f, 0f, _e956.z);
            let _e1110 = textureSampleGrad(global_15, global_5, _e434, _e432.xy, _e432.zw);
            let _e1113 = global_8.member_6[2u];
            if (_e1113 > 0.5f) {
                if (_e1113 > 1.5f) {
                    phi_22817_ = _e1110.xw;
                } else {
                    phi_22817_ = _e1110.xy;
                }
                let _e1119 = phi_22817_;
                let _e1121 = ((_e1119 * 2f) - vec2<f32>(1f, 1f));
                phi_22818_ = vec3<f32>(_e1121.x, _e1121.y, sqrt(clamp((1f - dot(_e1121, _e1121)), 0f, 1f)));
            } else {
                phi_22818_ = ((_e1110.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1133 = phi_22818_;
            let _e1136 = global_8.member_4[2u];
            let _e1138 = (_e1133.xy * _e1136);
            let _e1143 = vec3<f32>(_e1138.x, _e1133.y, _e1133.z);
            let _e1153 = (vec3<f32>(dot(_e941, _e1104), dot(_e941, _e1105), dot(_e941, _e1107)) + vec3<f32>(0f, 0f, 1f));
            let _e1154 = (vec3<f32>(_e1143.x, _e1138.y, _e1143.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1160 = (((_e1153 * dot(_e1153, _e1154)) / vec3(_e1153.z)) - _e1154);
            phi_22825_ = (_e1100 + ((((_e1104 * _e1160.x) + (_e1105 * _e1160.y)) + (_e1107 * _e1160.z)) * _e444.z));
        }
        let _e1172 = phi_22825_;
        let _e1173 = global_12;
        let _e1174 = global_13;
        let _e1175 = global_14;
        let _e1178 = cross(_e1173, _e1174);
        phi_22829_ = normalize(((mat3x3<f32>(cross(_e1174, _e1175), cross(_e1175, _e1173), _e1178) * _e1172) * select(1f, -1f, (dot(_e1178, _e1175) < 0f))));
    } else {
        phi_22830_ = _e943;
        if _e947 {
            let _e1186 = global_10;
            let _e1187 = _e1186.xyz;
            let _e1190 = (_e1187 - (_e943 * dot(_e943, _e1187)));
            phi_22831_ = _e943;
            if (dot(_e1190, _e1190) > 0.000000000001f) {
                let _e1193 = normalize(_e1190);
                let _e1196 = global_10[3u];
                let _e1200 = textureSample(global_15, global_5, _e290);
                let _e1203 = global_8.member_6[2u];
                if (_e1203 > 0.5f) {
                    if (_e1203 > 1.5f) {
                        phi_22645_ = _e1200.xw;
                    } else {
                        phi_22645_ = _e1200.xy;
                    }
                    let _e1209 = phi_22645_;
                    let _e1211 = ((_e1209 * 2f) - vec2<f32>(1f, 1f));
                    phi_22646_ = vec3<f32>(_e1211.x, _e1211.y, sqrt(clamp((1f - dot(_e1211, _e1211)), 0f, 1f)));
                } else {
                    phi_22646_ = ((_e1200.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1223 = phi_22646_;
                let _e1226 = global_8.member_4[2u];
                let _e1228 = (_e1223.xy * _e1226);
                phi_22831_ = normalize((((_e1193 * _e1228.x) + ((cross(_e943, _e1193) * select(1f, -1f, (_e1196 < 0f))) * _e1228.y)) + (_e943 * _e1223.z)));
            }
            let _e1239 = phi_22831_;
            phi_22830_ = _e1239;
        }
        let _e1241 = phi_22830_;
        phi_22829_ = _e1241;
    }
    let _e1243 = phi_22829_;
    let _e1246 = global_8.member_5[3u];
    let _e1247 = (_e1246 > 0.5f);
    if _e1247 {
        let _e1250 = global_8.member_1[2u];
        phi_22826_ = clamp(_e1250, 0f, 1f);
    } else {
        phi_22826_ = 0f;
    }
    let _e1253 = phi_22826_;
    phi_4303_ = _e1247;
    if _e1247 {
        let _e1254 = global_27;
        phi_4303_ = !(_e1254);
    }
    let _e1257 = phi_4303_;
    phi_23506_ = _e1243;
    if (_e1257 && (_e1253 <= 0f)) {
        phi_23506_ = -(_e1243);
    }
    let _e1262 = phi_23506_;
    let _e1264 = global.member_4;
    let _e1266 = normalize(_e1264.xyz);
    let _e1268 = global.member_6;
    let _e1269 = _e1268.xyz;
    let _e1270 = global_17;
    let _e1271 = (_e1269 - _e1270);
    let _e1272 = normalize(_e1271);
    let _e1274 = normalize((_e1266 + _e1272));
    let _e1275 = global_27;
    let _e1277 = (_e892 * select(-1f, 1f, _e1275));
    let _e1279 = global_28[0u];
    let _e1280 = (_e1279 > 0.5f);
    let _e1283 = global.member_5[3u];
    phi_23553_ = 1f;
    phi_23487_ = _e890;
    if ((_e1283 > 0.5f) && _e1280) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1289 = global.member_21[0u];
                let _e1290 = i32(_e1289);
                let _e1292 = global.member_20;
                let _e1297 = global.member_20[3u];
                let _e1298 = (dot(_e1292.xyz, _e1270) + _e1297);
                phi_22832_ = 0i;
                loop {
                    let _e1300 = phi_22832_;
                    local_29 = _e1300;
                    local_30 = _e1300;
                    local_31 = _e1300;
                    local_32 = _e1300;
                    local_33 = _e1300;
                    local_34 = _e1300;
                    local_36 = _e1300;
                    local_37 = _e1300;
                    local_38 = _e1300;
                    let _e1302 = (_e1300 < (_e1290 - 1i));
                    phi_6940_ = _e1302;
                    if _e1302 {
                        let _e1305 = global.member_16[_e1300];
                        phi_6940_ = (_e1298 > _e1305);
                    }
                    let _e1308 = phi_6940_;
                    if _e1308 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_22832_ = (_e1300 + 1i);
                    }
                }
                let _e1312 = local_29;
                let _e1314 = global.member_16[_e1312];
                if (_e1298 > _e1314) {
                    phi_22888_ = vec3<f32>(1f, 1f, 1f);
                    phi_22887_ = 1f;
                    break;
                }
                let _e1318 = local_30;
                let _e1320 = global.member_18[_e1318];
                let _e1322 = (_e1270 + (_e1277 * _e1320));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1326 = local_31;
                        let _e1328 = global.member_14[_e1326];
                        let _e1333 = (_e1328 * vec4<f32>(_e1322.x, _e1322.y, _e1322.z, 1f));
                        let _e1335 = (_e1333.x < 0f);
                        phi_7053_ = _e1335;
                        if !(_e1335) {
                            phi_7053_ = (_e1333.x > 1f);
                        }
                        let _e1339 = phi_7053_;
                        phi_7060_ = _e1339;
                        if !(_e1339) {
                            phi_7060_ = (_e1333.y < 0f);
                        }
                        let _e1344 = phi_7060_;
                        phi_7067_ = _e1344;
                        if !(_e1344) {
                            phi_7067_ = (_e1333.y > 1f);
                        }
                        let _e1349 = phi_7067_;
                        if _e1349 {
                            phi_22845_ = 1f;
                            break;
                        }
                        let _e1351 = local_32;
                        let _e1355 = local_33;
                        let _e1361 = global.member_23;
                        let _e1362 = _e1361.xy;
                        let _e1363 = (vec2<f32>(f32((_e1351 & 1i)), f32((_e1355 >> bitcast<u32>(1i)))) * _e1362);
                        let _e1368 = local_34;
                        let _e1370 = global.member_19[_e1368];
                        let _e1371 = (min(_e1333.z, 1f) - _e1370);
                        let _e1374 = global.member_22;
                        let _e1375 = _e1374.xy;
                        let _e1376 = (_e1375 * 0.5f);
                        let _e1378 = (_e1363 + (_e1333.xy * _e1362));
                        let _e1379 = (_e1363 + _e1376);
                        let _e1381 = ((_e1363 + _e1362) - _e1376);
                        let _e1386 = vec4<f32>(_e1379.x, _e1379.y, _e1381.x, _e1381.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1390 = global.member_22[2u];
                                let _e1391 = i32(_e1390);
                                if (_e1391 <= 0i) {
                                    let _e1395 = clamp(_e1378, _e1386.xy, _e1386.zw);
                                    let _e1400 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1395.x, _e1395.y, _e1371).xy, _e1371);
                                    phi_22844_ = _e1400;
                                    break;
                                }
                                let _e1402 = ((_e1378 / _e1375) + vec2<f32>(0.5f, 0.5f));
                                let _e1403 = floor(_e1402);
                                let _e1404 = (_e1402 - _e1403);
                                let _e1406 = (_e1391 == 1i);
                                if _e1406 {
                                    let _e1407 = (_e1404 * 2f);
                                    local_24[0i] = (vec2<f32>(3f, 3f) - _e1407);
                                    local_24[1i] = (vec2<f32>(1f, 1f) + _e1407);
                                    let _e1413 = local_24[0i];
                                    local_25[0i] = (((vec2<f32>(2f, 2f) - _e1404) / _e1413) - vec2<f32>(1f, 1f));
                                    let _e1417 = local_24[1i];
                                    local_25[1i] = ((_e1404 / _e1417) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1421 = (_e1404 * 3f);
                                    local_24[0i] = (vec2<f32>(4f, 4f) - _e1421);
                                    local_24[1i] = vec2<f32>(7f, 7f);
                                    local_24[2i] = (vec2<f32>(1f, 1f) + _e1421);
                                    let _e1429 = local_24[0i];
                                    local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1404 * 2f)) / _e1429) - vec2<f32>(2f, 2f));
                                    let _e1434 = local_24[1i];
                                    local_25[1i] = ((vec2<f32>(3f, 3f) + _e1404) / _e1434);
                                    let _e1437 = local_24[2i];
                                    local_25[2i] = ((_e1404 / _e1437) + vec2<f32>(2f, 2f));
                                }
                                let _e1442 = select(3i, 2i, _e1406);
                                phi_22837_ = 0f;
                                phi_22834_ = 0i;
                                loop {
                                    let _e1444 = phi_22837_;
                                    let _e1446 = phi_22834_;
                                    local_35 = _e1444;
                                    if (_e1446 < _e1442) {
                                        phi_22843_ = _e1444;
                                        phi_22840_ = 0i;
                                        loop {
                                            let _e1449 = phi_22843_;
                                            let _e1451 = phi_22840_;
                                            local_56 = _e1449;
                                            if (_e1451 < _e1442) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1455 = local_25[_e1451][0u];
                                                let _e1458 = local_25[_e1446][1u];
                                                let _e1464 = clamp((_e1375 * ((_e1403 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1455, _e1458))), _e1386.xy, _e1386.zw);
                                                let _e1467 = local_24[_e1451][0u];
                                                let _e1470 = local_24[_e1446][1u];
                                                let _e1476 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1464.x, _e1464.y, _e1371).xy, _e1371);
                                                phi_22843_ = (_e1449 + ((_e1467 * _e1470) * _e1476));
                                                phi_22840_ = (_e1451 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e8354 = local_56;
                                        phi_22837_ = _e8354;
                                        phi_22834_ = (_e1446 + 1i);
                                    }
                                }
                                let _e1482 = local_35;
                                phi_22844_ = (_e1482 * select(0.0069444445f, 0.0625f, _e1406));
                                break;
                            }
                        }
                        let _e1485 = phi_22844_;
                        phi_22845_ = _e1485;
                        break;
                    }
                }
                let _e1487 = phi_22845_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1489 = local_36;
                let _e1491 = local_26[_e1489];
                let _e1494 = local_37;
                let _e1496 = global.member_17[_e1494];
                phi_22885_ = _e1487;
                phi_22882_ = _e1491;
                if (_e1298 > _e1496) {
                    let _e1500 = ((_e1298 - _e1496) / (_e1314 - _e1496));
                    let _e1502 = local_38;
                    let _e1503 = (_e1502 + 1i);
                    if (_e1503 < _e1290) {
                        let _e1507 = global.member_18[_e1503];
                        let _e1509 = (_e1270 + (_e1277 * _e1507));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1513 = global.member_14[_e1503];
                                let _e1518 = (_e1513 * vec4<f32>(_e1509.x, _e1509.y, _e1509.z, 1f));
                                let _e1520 = (_e1518.x < 0f);
                                phi_7340_ = _e1520;
                                if !(_e1520) {
                                    phi_7340_ = (_e1518.x > 1f);
                                }
                                let _e1524 = phi_7340_;
                                phi_7347_ = _e1524;
                                if !(_e1524) {
                                    phi_7347_ = (_e1518.y < 0f);
                                }
                                let _e1529 = phi_7347_;
                                phi_7354_ = _e1529;
                                if !(_e1529) {
                                    phi_7354_ = (_e1518.y > 1f);
                                }
                                let _e1534 = phi_7354_;
                                if _e1534 {
                                    phi_22865_ = 1f;
                                    break;
                                }
                                let _e1542 = global.member_23;
                                let _e1543 = _e1542.xy;
                                let _e1544 = (vec2<f32>(f32((_e1503 & 1i)), f32((_e1503 >> bitcast<u32>(1i)))) * _e1543);
                                let _e1549 = global.member_19[_e1503];
                                let _e1550 = (min(_e1518.z, 1f) - _e1549);
                                let _e1553 = global.member_22;
                                let _e1554 = _e1553.xy;
                                let _e1555 = (_e1554 * 0.5f);
                                let _e1557 = (_e1544 + (_e1518.xy * _e1543));
                                let _e1558 = (_e1544 + _e1555);
                                let _e1560 = ((_e1544 + _e1543) - _e1555);
                                let _e1565 = vec4<f32>(_e1558.x, _e1558.y, _e1560.x, _e1560.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1569 = global.member_22[2u];
                                        let _e1570 = i32(_e1569);
                                        if (_e1570 <= 0i) {
                                            let _e1574 = clamp(_e1557, _e1565.xy, _e1565.zw);
                                            let _e1579 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1574.x, _e1574.y, _e1550).xy, _e1550);
                                            phi_22864_ = _e1579;
                                            break;
                                        }
                                        let _e1581 = ((_e1557 / _e1554) + vec2<f32>(0.5f, 0.5f));
                                        let _e1582 = floor(_e1581);
                                        let _e1583 = (_e1581 - _e1582);
                                        let _e1585 = (_e1570 == 1i);
                                        if _e1585 {
                                            let _e1586 = (_e1583 * 2f);
                                            local_22[0i] = (vec2<f32>(3f, 3f) - _e1586);
                                            local_22[1i] = (vec2<f32>(1f, 1f) + _e1586);
                                            let _e1592 = local_22[0i];
                                            local_23[0i] = (((vec2<f32>(2f, 2f) - _e1583) / _e1592) - vec2<f32>(1f, 1f));
                                            let _e1596 = local_22[1i];
                                            local_23[1i] = ((_e1583 / _e1596) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1600 = (_e1583 * 3f);
                                            local_22[0i] = (vec2<f32>(4f, 4f) - _e1600);
                                            local_22[1i] = vec2<f32>(7f, 7f);
                                            local_22[2i] = (vec2<f32>(1f, 1f) + _e1600);
                                            let _e1608 = local_22[0i];
                                            local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1583 * 2f)) / _e1608) - vec2<f32>(2f, 2f));
                                            let _e1613 = local_22[1i];
                                            local_23[1i] = ((vec2<f32>(3f, 3f) + _e1583) / _e1613);
                                            let _e1616 = local_22[2i];
                                            local_23[2i] = ((_e1583 / _e1616) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1621 = select(3i, 2i, _e1585);
                                        phi_22857_ = 0f;
                                        phi_22854_ = 0i;
                                        loop {
                                            let _e1623 = phi_22857_;
                                            let _e1625 = phi_22854_;
                                            local_39 = _e1623;
                                            if (_e1625 < _e1621) {
                                                phi_22863_ = _e1623;
                                                phi_22860_ = 0i;
                                                loop {
                                                    let _e1628 = phi_22863_;
                                                    let _e1630 = phi_22860_;
                                                    local_57 = _e1628;
                                                    if (_e1630 < _e1621) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1634 = local_23[_e1630][0u];
                                                        let _e1637 = local_23[_e1625][1u];
                                                        let _e1643 = clamp((_e1554 * ((_e1582 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1634, _e1637))), _e1565.xy, _e1565.zw);
                                                        let _e1646 = local_22[_e1630][0u];
                                                        let _e1649 = local_22[_e1625][1u];
                                                        let _e1655 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1643.x, _e1643.y, _e1550).xy, _e1550);
                                                        phi_22863_ = (_e1628 + ((_e1646 * _e1649) * _e1655));
                                                        phi_22860_ = (_e1630 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8369 = local_57;
                                                phi_22857_ = _e8369;
                                                phi_22854_ = (_e1625 + 1i);
                                            }
                                        }
                                        let _e1661 = local_39;
                                        phi_22864_ = (_e1661 * select(0.0069444445f, 0.0625f, _e1585));
                                        break;
                                    }
                                }
                                let _e1664 = phi_22864_;
                                phi_22865_ = _e1664;
                                break;
                            }
                        }
                        let _e1666 = phi_22865_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1669 = local_27[_e1503];
                        phi_22886_ = mix(_e1487, _e1666, _e1500);
                        phi_22883_ = mix(_e1491, _e1669, vec3(_e1500));
                    } else {
                        phi_22886_ = mix(_e1487, 1f, _e1500);
                        phi_22883_ = _e1491;
                    }
                    let _e1674 = phi_22886_;
                    let _e1676 = phi_22883_;
                    phi_22885_ = _e1674;
                    phi_22882_ = _e1676;
                }
                let _e1678 = phi_22885_;
                let _e1680 = phi_22882_;
                let _e1683 = global.member_22[3u];
                phi_22888_ = select(vec3<f32>(1f, 1f, 1f), _e1680, vec3((_e1683 > 0.5f)));
                phi_22887_ = _e1678;
                break;
            }
        }
        let _e1688 = phi_22888_;
        let _e1690 = phi_22887_;
        phi_23553_ = _e1690;
        phi_23487_ = (_e890 * _e1688);
    }
    let _e1693 = phi_23553_;
    let _e1695 = phi_23487_;
    let _e1697 = global.member_5;
    let _e1701 = global.member_4[3u];
    let _e1702 = (_e1697.xyz * _e1701);
    let _e1703 = (_e895 > 0.5f);
    if _e1703 {
        phi_23221_ = 1f;
    } else {
        let _e1706 = global_8.member_4[3u];
        if _e294 {
            phi_23144_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e444.x > 0f) {
                let _e1711 = textureSampleGrad(global_23, global_5, _e442, _e440.xy, _e440.zw);
                phi_23144_ = (_e1711 * _e444.x);
            }
            let _e1714 = phi_23144_;
            phi_23218_ = _e1714;
            if (_e444.y > 0f) {
                let _e1719 = textureSampleGrad(global_23, global_5, _e438, _e436.xy, _e436.zw);
                phi_23218_ = (_e1714 + (_e1719 * _e444.y));
            }
            let _e1723 = phi_23218_;
            phi_23219_ = _e1723;
            if (_e444.z > 0f) {
                let _e1728 = textureSampleGrad(global_23, global_5, _e434, _e432.xy, _e432.zw);
                phi_23219_ = (_e1723 + (_e1728 * _e444.z));
            }
            let _e1732 = phi_23219_;
            phi_23220_ = _e1732;
        } else {
            let _e1733 = textureSample(global_23, global_5, _e290);
            phi_23220_ = _e1733;
        }
        let _e1735 = phi_23220_;
        phi_23221_ = (1f + (_e1706 * (_e1735.x - 1f)));
    }
    let _e1741 = phi_23221_;
    phi_23313_ = _e1741;
    if _e896 {
        let _e1744 = global_8.member_4[3u];
        if _e294 {
            phi_23246_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e444.x > 0f) {
                let _e1749 = textureSampleGrad(global_29, global_5, _e442, _e440.xy, _e440.zw);
                phi_23246_ = (_e1749 * _e444.x);
            }
            let _e1752 = phi_23246_;
            phi_23258_ = _e1752;
            if (_e444.y > 0f) {
                let _e1757 = textureSampleGrad(global_29, global_5, _e438, _e436.xy, _e436.zw);
                phi_23258_ = (_e1752 + (_e1757 * _e444.y));
            }
            let _e1761 = phi_23258_;
            phi_23259_ = _e1761;
            if (_e444.z > 0f) {
                let _e1766 = textureSampleGrad(global_29, global_5, _e434, _e432.xy, _e432.zw);
                phi_23259_ = (_e1761 + (_e1766 * _e444.z));
            }
            let _e1770 = phi_23259_;
            phi_23260_ = _e1770;
        } else {
            let _e1771 = textureSample(global_29, global_5, _e290);
            phi_23260_ = _e1771;
        }
        let _e1773 = phi_23260_;
        phi_23313_ = ((1f + (_e1744 * (_e1773.x - 1f))) * _e939.w);
    }
    let _e1781 = phi_23313_;
    let _e1783 = global_10[3u];
    let _e1784 = abs(_e1783);
    phi_23655_ = _e1781;
    if (_e1784 > 0f) {
        phi_23655_ = (_e1781 * min(_e1784, 1f));
    }
    let _e1789 = phi_23655_;
    if !(_e1247) {
        let _e1791 = dot(_e1262, _e1266);
        let _e1798 = global_8.member_1[3u];
        let _e1802 = global_8.member_1[2u];
        let _e1809 = global.member_29[0u];
        let _e1810 = (_e1809 > 0.5f);
        if _e1810 {
            let _e1812 = global.member_29;
            let _e1819 = ((_e1812.z * _e1262.x) - (_e1812.w * _e1262.z));
            let _e1823 = ((_e1812.w * _e1262.x) + (_e1812.z * _e1262.z));
            let _e1827 = (1.092548f * _e1819);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1262.y), (0.488603f * _e1823), (0.488603f * _e1819), (_e1827 * _e1262.y), ((1.092548f * _e1262.y) * _e1823), (0.315392f * (((3f * _e1823) * _e1823) - 1f)), (_e1827 * _e1823), (0.546274f * ((_e1819 * _e1819) - (_e1262.y * _e1262.y))));
            phi_24182_ = vec3<f32>(0f, 0f, 0f);
            phi_24181_ = 0i;
            loop {
                let _e1842 = phi_24182_;
                let _e1844 = phi_24181_;
                local_40 = _e1842;
                if (_e1844 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1848 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1844, 0i)), 0i);
                    let _e1851 = local_21[_e1844];
                    phi_24182_ = (_e1842 + (_e1848.xyz * _e1851));
                    phi_24181_ = (_e1844 + 1i);
                }
            }
            let _e1856 = local_40;
            let _e1860 = global.member_29[1u];
            phi_24183_ = (max(_e1856, vec3<f32>(0f, 0f, 0f)) * _e1860);
        } else {
            let _e1863 = global.member_9;
            let _e1866 = global.member_8;
            let _e1875 = global.member_8[3u];
            phi_24183_ = (mix(_e1863.xyz, _e1866.xyz, vec3(((_e1262.y * 0.5f) + 0.5f))) * _e1875);
        }
        let _e1878 = phi_24183_;
        let _e1884 = ((_e1695 * ((_e1878 * _e1789) + ((_e1702 * max(_e1791, 0f)) * _e1693))) + ((_e1702 * ((pow(max(dot(_e1262, _e1274), 0f), _e1798) * _e1802) * step(0f, _e1791))) * _e1693));
        let _e1887 = global.member_34[1u];
        phi_24210_ = _e1884;
        if (_e1887 > 0.5f) {
            if _e1810 {
                let _e1890 = global.member_29;
                let _e1897 = ((_e1890.z * _e1262.x) - (_e1890.w * _e1262.z));
                let _e1901 = ((_e1890.w * _e1262.x) + (_e1890.z * _e1262.z));
                let _e1905 = (1.092548f * _e1897);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1262.y), (0.488603f * _e1901), (0.488603f * _e1897), (_e1905 * _e1262.y), ((1.092548f * _e1262.y) * _e1901), (0.315392f * (((3f * _e1901) * _e1901) - 1f)), (_e1905 * _e1901), (0.546274f * ((_e1897 * _e1897) - (_e1262.y * _e1262.y))));
                phi_24193_ = vec3<f32>(0f, 0f, 0f);
                phi_24192_ = 0i;
                loop {
                    let _e1920 = phi_24193_;
                    let _e1922 = phi_24192_;
                    local_41 = _e1920;
                    if (_e1922 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1926 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1922, 0i)), 0i);
                        let _e1929 = local_20[_e1922];
                        phi_24193_ = (_e1920 + (_e1926.xyz * _e1929));
                        phi_24192_ = (_e1922 + 1i);
                    }
                }
                let _e1934 = local_41;
                let _e1938 = global.member_29[1u];
                phi_24194_ = (max(_e1934, vec3<f32>(0f, 0f, 0f)) * _e1938);
            } else {
                let _e1941 = global.member_9;
                let _e1944 = global.member_8;
                let _e1953 = global.member_8[3u];
                phi_24194_ = (mix(_e1941.xyz, _e1944.xyz, vec3(((_e1262.y * 0.5f) + 0.5f))) * _e1953);
            }
            let _e1956 = phi_24194_;
            let _e1960 = global.member_34[0u];
            phi_24200_ = _e1956;
            phi_24199_ = 0i;
            loop {
                let _e1963 = phi_24200_;
                let _e1965 = phi_24199_;
                local_42 = _e1963;
                if (_e1965 < i32(_e1887)) {
                    let _e1968 = (8i * (i32(_e1960) + _e1965));
                    let _e1972 = global_3.member[(_e1968 + 3i)];
                    let _e1973 = bitcast<vec4<f32>>(_e1972);
                    let _e1976 = global_3.member[_e1968];
                    let _e1977 = bitcast<vec4<f32>>(_e1976);
                    let _e1981 = global_3.member[(_e1968 + 1i)];
                    let _e1982 = bitcast<vec4<f32>>(_e1981);
                    let _e1986 = global_3.member[(_e1968 + 2i)];
                    let _e1987 = bitcast<vec4<f32>>(_e1986);
                    let _e1988 = _e1977.xyz;
                    let _e1992 = _e1982.xyz;
                    let _e1996 = _e1987.xyz;
                    let _e2000 = vec3<f32>((dot(_e1988, _e1270) + _e1977.w), (dot(_e1992, _e1270) + _e1982.w), (dot(_e1996, _e1270) + _e1987.w));
                    let _e2001 = _e1973.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2005 = (_e2001 - abs(_e2000));
                            let _e2010 = min(_e2005.x, min(_e2005.y, _e2005.z));
                            if (_e2010 <= 0f) {
                                phi_24613_ = 0f;
                                break;
                            }
                            if (_e1973.w <= 0f) {
                                phi_24613_ = 1f;
                                break;
                            }
                            let _e2014 = min((_e2010 / _e1973.w), 1f);
                            phi_24613_ = ((_e2014 * _e2014) * (3f - (2f * _e2014)));
                            break;
                        }
                    }
                    let _e2020 = phi_24613_;
                    if (_e2020 <= 0f) {
                        phi_24650_ = _e1963;
                        continue;
                    }
                    let _e2025 = global_3.member[(_e1968 + 4i)];
                    let _e2027 = bitcast<vec4<f32>>(_e2025).xyz;
                    let _e2031 = global_3.member[(_e1968 + 5i)];
                    let _e2032 = bitcast<vec4<f32>>(_e2031);
                    let _e2037 = global_3.member[(_e1968 + 6i)][0u];
                    let _e2038 = bitcast<i32>(_e2037);
                    let _e2039 = dot(_e1988, _e1262);
                    let _e2040 = dot(_e1992, _e1262);
                    let _e2041 = dot(_e1996, _e1262);
                    let _e2042 = vec3<f32>(_e2039, _e2040, _e2041);
                    let _e2048 = ((_e1270 + (_e1262 * _e2032.x)) + (_e1272 * _e2032.y));
                    let _e2063 = clamp(((((vec3<f32>((dot(_e1988, _e2048) + _e1977.w), (dot(_e1992, _e2048) + _e1982.w), (dot(_e1996, _e2048) + _e1987.w)) + _e2001) / max((_e2001 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2027) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2027 - vec3<f32>(1f, 1f, 1f)));
                    let _e2064 = vec3<i32>(_e2027);
                    let _e2068 = min(vec3<i32>(_e2063), max((_e2064 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2070 = (_e2063 - vec3<f32>(_e2068));
                    let _e2071 = (0.488603f * _e2040);
                    let _e2072 = (0.488603f * _e2041);
                    let _e2073 = (0.488603f * _e2039);
                    let _e2074 = (1.092548f * _e2039);
                    let _e2075 = (_e2074 * _e2040);
                    let _e2077 = ((1.092548f * _e2040) * _e2041);
                    let _e2081 = (0.315392f * (((3f * _e2041) * _e2041) - 1f));
                    let _e2082 = (_e2074 * _e2041);
                    let _e2086 = (0.546274f * ((_e2039 * _e2039) - (_e2040 * _e2040)));
                    let _e2087 = (_e2064 - vec3<i32>(1i, 1i, 1i));
                    let _e2088 = min(_e2068, _e2087);
                    let _e2099 = (_e2038 + ((_e2088.x + (_e2064.x * (_e2088.y + (_e2064.y * _e2088.z)))) * 4i));
                    let _e2100 = (vec3<f32>(1f, 1f, 1f) - _e2070);
                    let _e2107 = ((((((vec3<f32>(_e2088) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2027) * _e2001) * 2f) - _e2001) - _e2000);
                    let _e2113 = (dot((_e2107 * inverseSqrt(max(dot(_e2107, _e2107), 0.0000000001f))), _e2042) + 1f);
                    let _e2116 = (_e2100.x * _e2100.y);
                    let _e2123 = (_e2099 + 3i);
                    let _e2127 = global_3.member[_e2123][1u];
                    let _e2132 = (((_e2116 * _e2100.z) * ((0.25f * (_e2113 * _e2113)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2127).y > 0.5f)));
                    let _e2135 = global_3.member[_e2099];
                    let _e2139 = global_3.member[(_e2099 + 1i)];
                    let _e2143 = global_3.member[(_e2099 + 2i)];
                    let _e2146 = global_3.member[_e2123];
                    let _e2148 = unpack2x16float(_e2135.x);
                    let _e2150 = unpack2x16float(_e2135.y);
                    let _e2152 = unpack2x16float(_e2135.z);
                    let _e2154 = unpack2x16float(_e2135.w);
                    let _e2156 = unpack2x16float(_e2139.x);
                    let _e2158 = unpack2x16float(_e2139.y);
                    let _e2160 = unpack2x16float(_e2139.z);
                    let _e2162 = unpack2x16float(_e2139.w);
                    let _e2164 = unpack2x16float(_e2143.x);
                    let _e2166 = unpack2x16float(_e2143.y);
                    let _e2168 = unpack2x16float(_e2143.z);
                    let _e2170 = unpack2x16float(_e2143.w);
                    let _e2172 = unpack2x16float(_e2146.x);
                    let _e2228 = ((((((((((vec3<f32>(_e2148.x, _e2148.y, _e2150.x) * 0.282095f) + (vec3<f32>(_e2150.y, _e2152.x, _e2152.y) * _e2071)) + (vec3<f32>(_e2154.x, _e2154.y, _e2156.x) * _e2072)) + (vec3<f32>(_e2156.y, _e2158.x, _e2158.y) * _e2073)) + (vec3<f32>(_e2160.x, _e2160.y, _e2162.x) * _e2075)) + (vec3<f32>(_e2162.y, _e2164.x, _e2164.y) * _e2077)) + (vec3<f32>(_e2166.x, _e2166.y, _e2168.x) * _e2081)) + (vec3<f32>(_e2168.y, _e2170.x, _e2170.y) * _e2082)) + (vec3<f32>(_e2172.x, _e2172.y, unpack2x16float(_e2146.y).x) * _e2086)) * _e2132);
                    let _e2234 = min((_e2068 + vec3<i32>(1i, 0i, 0i)), _e2087);
                    let _e2243 = (_e2038 + ((_e2234.x + (_e2064.x * (_e2234.y + (_e2064.y * _e2234.z)))) * 4i));
                    let _e2250 = ((((((vec3<f32>(_e2234) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2027) * _e2001) * 2f) - _e2001) - _e2000);
                    let _e2256 = (dot((_e2250 * inverseSqrt(max(dot(_e2250, _e2250), 0.0000000001f))), _e2042) + 1f);
                    let _e2258 = (_e2070.x * _e2100.y);
                    let _e2264 = (_e2243 + 3i);
                    let _e2268 = global_3.member[_e2264][1u];
                    let _e2273 = (((_e2258 * _e2100.z) * ((0.25f * (_e2256 * _e2256)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2268).y > 0.5f)));
                    let _e2276 = global_3.member[_e2243];
                    let _e2280 = global_3.member[(_e2243 + 1i)];
                    let _e2284 = global_3.member[(_e2243 + 2i)];
                    let _e2287 = global_3.member[_e2264];
                    let _e2289 = unpack2x16float(_e2276.x);
                    let _e2291 = unpack2x16float(_e2276.y);
                    let _e2293 = unpack2x16float(_e2276.z);
                    let _e2295 = unpack2x16float(_e2276.w);
                    let _e2297 = unpack2x16float(_e2280.x);
                    let _e2299 = unpack2x16float(_e2280.y);
                    let _e2301 = unpack2x16float(_e2280.z);
                    let _e2303 = unpack2x16float(_e2280.w);
                    let _e2305 = unpack2x16float(_e2284.x);
                    let _e2307 = unpack2x16float(_e2284.y);
                    let _e2309 = unpack2x16float(_e2284.z);
                    let _e2311 = unpack2x16float(_e2284.w);
                    let _e2313 = unpack2x16float(_e2287.x);
                    let _e2369 = ((((((((((vec3<f32>(_e2289.x, _e2289.y, _e2291.x) * 0.282095f) + (vec3<f32>(_e2291.y, _e2293.x, _e2293.y) * _e2071)) + (vec3<f32>(_e2295.x, _e2295.y, _e2297.x) * _e2072)) + (vec3<f32>(_e2297.y, _e2299.x, _e2299.y) * _e2073)) + (vec3<f32>(_e2301.x, _e2301.y, _e2303.x) * _e2075)) + (vec3<f32>(_e2303.y, _e2305.x, _e2305.y) * _e2077)) + (vec3<f32>(_e2307.x, _e2307.y, _e2309.x) * _e2081)) + (vec3<f32>(_e2309.y, _e2311.x, _e2311.y) * _e2082)) + (vec3<f32>(_e2313.x, _e2313.y, unpack2x16float(_e2287.y).x) * _e2086)) * _e2273);
                    let _e2376 = min((_e2068 + vec3<i32>(0i, 1i, 0i)), _e2087);
                    let _e2385 = (_e2038 + ((_e2376.x + (_e2064.x * (_e2376.y + (_e2064.y * _e2376.z)))) * 4i));
                    let _e2392 = ((((((vec3<f32>(_e2376) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2027) * _e2001) * 2f) - _e2001) - _e2000);
                    let _e2398 = (dot((_e2392 * inverseSqrt(max(dot(_e2392, _e2392), 0.0000000001f))), _e2042) + 1f);
                    let _e2400 = (_e2100.x * _e2070.y);
                    let _e2406 = (_e2385 + 3i);
                    let _e2410 = global_3.member[_e2406][1u];
                    let _e2415 = (((_e2400 * _e2100.z) * ((0.25f * (_e2398 * _e2398)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2410).y > 0.5f)));
                    let _e2418 = global_3.member[_e2385];
                    let _e2422 = global_3.member[(_e2385 + 1i)];
                    let _e2426 = global_3.member[(_e2385 + 2i)];
                    let _e2429 = global_3.member[_e2406];
                    let _e2431 = unpack2x16float(_e2418.x);
                    let _e2433 = unpack2x16float(_e2418.y);
                    let _e2435 = unpack2x16float(_e2418.z);
                    let _e2437 = unpack2x16float(_e2418.w);
                    let _e2439 = unpack2x16float(_e2422.x);
                    let _e2441 = unpack2x16float(_e2422.y);
                    let _e2443 = unpack2x16float(_e2422.z);
                    let _e2445 = unpack2x16float(_e2422.w);
                    let _e2447 = unpack2x16float(_e2426.x);
                    let _e2449 = unpack2x16float(_e2426.y);
                    let _e2451 = unpack2x16float(_e2426.z);
                    let _e2453 = unpack2x16float(_e2426.w);
                    let _e2455 = unpack2x16float(_e2429.x);
                    let _e2511 = ((((((((((vec3<f32>(_e2431.x, _e2431.y, _e2433.x) * 0.282095f) + (vec3<f32>(_e2433.y, _e2435.x, _e2435.y) * _e2071)) + (vec3<f32>(_e2437.x, _e2437.y, _e2439.x) * _e2072)) + (vec3<f32>(_e2439.y, _e2441.x, _e2441.y) * _e2073)) + (vec3<f32>(_e2443.x, _e2443.y, _e2445.x) * _e2075)) + (vec3<f32>(_e2445.y, _e2447.x, _e2447.y) * _e2077)) + (vec3<f32>(_e2449.x, _e2449.y, _e2451.x) * _e2081)) + (vec3<f32>(_e2451.y, _e2453.x, _e2453.y) * _e2082)) + (vec3<f32>(_e2455.x, _e2455.y, unpack2x16float(_e2429.y).x) * _e2086)) * _e2415);
                    let _e2518 = min((_e2068 + vec3<i32>(1i, 1i, 0i)), _e2087);
                    let _e2527 = (_e2038 + ((_e2518.x + (_e2064.x * (_e2518.y + (_e2064.y * _e2518.z)))) * 4i));
                    let _e2534 = ((((((vec3<f32>(_e2518) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2027) * _e2001) * 2f) - _e2001) - _e2000);
                    let _e2540 = (dot((_e2534 * inverseSqrt(max(dot(_e2534, _e2534), 0.0000000001f))), _e2042) + 1f);
                    let _e2541 = (_e2070.x * _e2070.y);
                    let _e2547 = (_e2527 + 3i);
                    let _e2551 = global_3.member[_e2547][1u];
                    let _e2556 = (((_e2541 * _e2100.z) * ((0.25f * (_e2540 * _e2540)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2551).y > 0.5f)));
                    let _e2559 = global_3.member[_e2527];
                    let _e2563 = global_3.member[(_e2527 + 1i)];
                    let _e2567 = global_3.member[(_e2527 + 2i)];
                    let _e2570 = global_3.member[_e2547];
                    let _e2572 = unpack2x16float(_e2559.x);
                    let _e2574 = unpack2x16float(_e2559.y);
                    let _e2576 = unpack2x16float(_e2559.z);
                    let _e2578 = unpack2x16float(_e2559.w);
                    let _e2580 = unpack2x16float(_e2563.x);
                    let _e2582 = unpack2x16float(_e2563.y);
                    let _e2584 = unpack2x16float(_e2563.z);
                    let _e2586 = unpack2x16float(_e2563.w);
                    let _e2588 = unpack2x16float(_e2567.x);
                    let _e2590 = unpack2x16float(_e2567.y);
                    let _e2592 = unpack2x16float(_e2567.z);
                    let _e2594 = unpack2x16float(_e2567.w);
                    let _e2596 = unpack2x16float(_e2570.x);
                    let _e2652 = ((((((((((vec3<f32>(_e2572.x, _e2572.y, _e2574.x) * 0.282095f) + (vec3<f32>(_e2574.y, _e2576.x, _e2576.y) * _e2071)) + (vec3<f32>(_e2578.x, _e2578.y, _e2580.x) * _e2072)) + (vec3<f32>(_e2580.y, _e2582.x, _e2582.y) * _e2073)) + (vec3<f32>(_e2584.x, _e2584.y, _e2586.x) * _e2075)) + (vec3<f32>(_e2586.y, _e2588.x, _e2588.y) * _e2077)) + (vec3<f32>(_e2590.x, _e2590.y, _e2592.x) * _e2081)) + (vec3<f32>(_e2592.y, _e2594.x, _e2594.y) * _e2082)) + (vec3<f32>(_e2596.x, _e2596.y, unpack2x16float(_e2570.y).x) * _e2086)) * _e2556);
                    let _e2659 = min((_e2068 + vec3<i32>(0i, 0i, 1i)), _e2087);
                    let _e2668 = (_e2038 + ((_e2659.x + (_e2064.x * (_e2659.y + (_e2064.y * _e2659.z)))) * 4i));
                    let _e2675 = ((((((vec3<f32>(_e2659) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2027) * _e2001) * 2f) - _e2001) - _e2000);
                    let _e2681 = (dot((_e2675 * inverseSqrt(max(dot(_e2675, _e2675), 0.0000000001f))), _e2042) + 1f);
                    let _e2688 = (_e2668 + 3i);
                    let _e2692 = global_3.member[_e2688][1u];
                    let _e2697 = (((_e2116 * _e2070.z) * ((0.25f * (_e2681 * _e2681)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2692).y > 0.5f)));
                    let _e2700 = global_3.member[_e2668];
                    let _e2704 = global_3.member[(_e2668 + 1i)];
                    let _e2708 = global_3.member[(_e2668 + 2i)];
                    let _e2711 = global_3.member[_e2688];
                    let _e2713 = unpack2x16float(_e2700.x);
                    let _e2715 = unpack2x16float(_e2700.y);
                    let _e2717 = unpack2x16float(_e2700.z);
                    let _e2719 = unpack2x16float(_e2700.w);
                    let _e2721 = unpack2x16float(_e2704.x);
                    let _e2723 = unpack2x16float(_e2704.y);
                    let _e2725 = unpack2x16float(_e2704.z);
                    let _e2727 = unpack2x16float(_e2704.w);
                    let _e2729 = unpack2x16float(_e2708.x);
                    let _e2731 = unpack2x16float(_e2708.y);
                    let _e2733 = unpack2x16float(_e2708.z);
                    let _e2735 = unpack2x16float(_e2708.w);
                    let _e2737 = unpack2x16float(_e2711.x);
                    let _e2793 = ((((((((((vec3<f32>(_e2713.x, _e2713.y, _e2715.x) * 0.282095f) + (vec3<f32>(_e2715.y, _e2717.x, _e2717.y) * _e2071)) + (vec3<f32>(_e2719.x, _e2719.y, _e2721.x) * _e2072)) + (vec3<f32>(_e2721.y, _e2723.x, _e2723.y) * _e2073)) + (vec3<f32>(_e2725.x, _e2725.y, _e2727.x) * _e2075)) + (vec3<f32>(_e2727.y, _e2729.x, _e2729.y) * _e2077)) + (vec3<f32>(_e2731.x, _e2731.y, _e2733.x) * _e2081)) + (vec3<f32>(_e2733.y, _e2735.x, _e2735.y) * _e2082)) + (vec3<f32>(_e2737.x, _e2737.y, unpack2x16float(_e2711.y).x) * _e2086)) * _e2697);
                    let _e2800 = min((_e2068 + vec3<i32>(1i, 0i, 1i)), _e2087);
                    let _e2809 = (_e2038 + ((_e2800.x + (_e2064.x * (_e2800.y + (_e2064.y * _e2800.z)))) * 4i));
                    let _e2816 = ((((((vec3<f32>(_e2800) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2027) * _e2001) * 2f) - _e2001) - _e2000);
                    let _e2822 = (dot((_e2816 * inverseSqrt(max(dot(_e2816, _e2816), 0.0000000001f))), _e2042) + 1f);
                    let _e2828 = (_e2809 + 3i);
                    let _e2832 = global_3.member[_e2828][1u];
                    let _e2837 = (((_e2258 * _e2070.z) * ((0.25f * (_e2822 * _e2822)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2832).y > 0.5f)));
                    let _e2840 = global_3.member[_e2809];
                    let _e2844 = global_3.member[(_e2809 + 1i)];
                    let _e2848 = global_3.member[(_e2809 + 2i)];
                    let _e2851 = global_3.member[_e2828];
                    let _e2853 = unpack2x16float(_e2840.x);
                    let _e2855 = unpack2x16float(_e2840.y);
                    let _e2857 = unpack2x16float(_e2840.z);
                    let _e2859 = unpack2x16float(_e2840.w);
                    let _e2861 = unpack2x16float(_e2844.x);
                    let _e2863 = unpack2x16float(_e2844.y);
                    let _e2865 = unpack2x16float(_e2844.z);
                    let _e2867 = unpack2x16float(_e2844.w);
                    let _e2869 = unpack2x16float(_e2848.x);
                    let _e2871 = unpack2x16float(_e2848.y);
                    let _e2873 = unpack2x16float(_e2848.z);
                    let _e2875 = unpack2x16float(_e2848.w);
                    let _e2877 = unpack2x16float(_e2851.x);
                    let _e2933 = ((((((((((vec3<f32>(_e2853.x, _e2853.y, _e2855.x) * 0.282095f) + (vec3<f32>(_e2855.y, _e2857.x, _e2857.y) * _e2071)) + (vec3<f32>(_e2859.x, _e2859.y, _e2861.x) * _e2072)) + (vec3<f32>(_e2861.y, _e2863.x, _e2863.y) * _e2073)) + (vec3<f32>(_e2865.x, _e2865.y, _e2867.x) * _e2075)) + (vec3<f32>(_e2867.y, _e2869.x, _e2869.y) * _e2077)) + (vec3<f32>(_e2871.x, _e2871.y, _e2873.x) * _e2081)) + (vec3<f32>(_e2873.y, _e2875.x, _e2875.y) * _e2082)) + (vec3<f32>(_e2877.x, _e2877.y, unpack2x16float(_e2851.y).x) * _e2086)) * _e2837);
                    let _e2940 = min((_e2068 + vec3<i32>(0i, 1i, 1i)), _e2087);
                    let _e2949 = (_e2038 + ((_e2940.x + (_e2064.x * (_e2940.y + (_e2064.y * _e2940.z)))) * 4i));
                    let _e2956 = ((((((vec3<f32>(_e2940) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2027) * _e2001) * 2f) - _e2001) - _e2000);
                    let _e2962 = (dot((_e2956 * inverseSqrt(max(dot(_e2956, _e2956), 0.0000000001f))), _e2042) + 1f);
                    let _e2968 = (_e2949 + 3i);
                    let _e2972 = global_3.member[_e2968][1u];
                    let _e2977 = (((_e2400 * _e2070.z) * ((0.25f * (_e2962 * _e2962)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2972).y > 0.5f)));
                    let _e2980 = global_3.member[_e2949];
                    let _e2984 = global_3.member[(_e2949 + 1i)];
                    let _e2988 = global_3.member[(_e2949 + 2i)];
                    let _e2991 = global_3.member[_e2968];
                    let _e2993 = unpack2x16float(_e2980.x);
                    let _e2995 = unpack2x16float(_e2980.y);
                    let _e2997 = unpack2x16float(_e2980.z);
                    let _e2999 = unpack2x16float(_e2980.w);
                    let _e3001 = unpack2x16float(_e2984.x);
                    let _e3003 = unpack2x16float(_e2984.y);
                    let _e3005 = unpack2x16float(_e2984.z);
                    let _e3007 = unpack2x16float(_e2984.w);
                    let _e3009 = unpack2x16float(_e2988.x);
                    let _e3011 = unpack2x16float(_e2988.y);
                    let _e3013 = unpack2x16float(_e2988.z);
                    let _e3015 = unpack2x16float(_e2988.w);
                    let _e3017 = unpack2x16float(_e2991.x);
                    let _e3073 = ((((((((((vec3<f32>(_e2993.x, _e2993.y, _e2995.x) * 0.282095f) + (vec3<f32>(_e2995.y, _e2997.x, _e2997.y) * _e2071)) + (vec3<f32>(_e2999.x, _e2999.y, _e3001.x) * _e2072)) + (vec3<f32>(_e3001.y, _e3003.x, _e3003.y) * _e2073)) + (vec3<f32>(_e3005.x, _e3005.y, _e3007.x) * _e2075)) + (vec3<f32>(_e3007.y, _e3009.x, _e3009.y) * _e2077)) + (vec3<f32>(_e3011.x, _e3011.y, _e3013.x) * _e2081)) + (vec3<f32>(_e3013.y, _e3015.x, _e3015.y) * _e2082)) + (vec3<f32>(_e3017.x, _e3017.y, unpack2x16float(_e2991.y).x) * _e2086)) * _e2977);
                    let _e3080 = min((_e2068 + vec3<i32>(1i, 1i, 1i)), _e2087);
                    let _e3089 = (_e2038 + ((_e3080.x + (_e2064.x * (_e3080.y + (_e2064.y * _e3080.z)))) * 4i));
                    let _e3096 = ((((((vec3<f32>(_e3080) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2027) * _e2001) * 2f) - _e2001) - _e2000);
                    let _e3102 = (dot((_e3096 * inverseSqrt(max(dot(_e3096, _e3096), 0.0000000001f))), _e2042) + 1f);
                    let _e3108 = (_e3089 + 3i);
                    let _e3112 = global_3.member[_e3108][1u];
                    let _e3117 = (((_e2541 * _e2070.z) * ((0.25f * (_e3102 * _e3102)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3112).y > 0.5f)));
                    let _e3120 = global_3.member[_e3089];
                    let _e3124 = global_3.member[(_e3089 + 1i)];
                    let _e3128 = global_3.member[(_e3089 + 2i)];
                    let _e3131 = global_3.member[_e3108];
                    let _e3133 = unpack2x16float(_e3120.x);
                    let _e3135 = unpack2x16float(_e3120.y);
                    let _e3137 = unpack2x16float(_e3120.z);
                    let _e3139 = unpack2x16float(_e3120.w);
                    let _e3141 = unpack2x16float(_e3124.x);
                    let _e3143 = unpack2x16float(_e3124.y);
                    let _e3145 = unpack2x16float(_e3124.z);
                    let _e3147 = unpack2x16float(_e3124.w);
                    let _e3149 = unpack2x16float(_e3128.x);
                    let _e3151 = unpack2x16float(_e3128.y);
                    let _e3153 = unpack2x16float(_e3128.z);
                    let _e3155 = unpack2x16float(_e3128.w);
                    let _e3157 = unpack2x16float(_e3131.x);
                    let _e3213 = ((((((((((vec3<f32>(_e3133.x, _e3133.y, _e3135.x) * 0.282095f) + (vec3<f32>(_e3135.y, _e3137.x, _e3137.y) * _e2071)) + (vec3<f32>(_e3139.x, _e3139.y, _e3141.x) * _e2072)) + (vec3<f32>(_e3141.y, _e3143.x, _e3143.y) * _e2073)) + (vec3<f32>(_e3145.x, _e3145.y, _e3147.x) * _e2075)) + (vec3<f32>(_e3147.y, _e3149.x, _e3149.y) * _e2077)) + (vec3<f32>(_e3151.x, _e3151.y, _e3153.x) * _e2081)) + (vec3<f32>(_e3153.y, _e3155.x, _e3155.y) * _e2082)) + (vec3<f32>(_e3157.x, _e3157.y, unpack2x16float(_e3131.y).x) * _e2086)) * _e3117);
                    let _e3218 = (((((((vec4<f32>(_e2228.x, _e2228.y, _e2228.z, _e2132) + vec4<f32>(_e2369.x, _e2369.y, _e2369.z, _e2273)) + vec4<f32>(_e2511.x, _e2511.y, _e2511.z, _e2415)) + vec4<f32>(_e2652.x, _e2652.y, _e2652.z, _e2556)) + vec4<f32>(_e2793.x, _e2793.y, _e2793.z, _e2697)) + vec4<f32>(_e2933.x, _e2933.y, _e2933.z, _e2837)) + vec4<f32>(_e3073.x, _e3073.y, _e3073.z, _e2977)) + vec4<f32>(_e3213.x, _e3213.y, _e3213.z, _e3117));
                    phi_24651_ = _e1963;
                    if (_e3218.w > 0.00001f) {
                        phi_24651_ = mix(_e1963, ((max(_e3218.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3218.w)) * _e2032.z), vec3(_e2020));
                    }
                    let _e3230 = phi_24651_;
                    phi_24650_ = _e3230;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3232 = phi_24650_;
                    phi_24200_ = _e3232;
                    phi_24199_ = (_e1965 + 1i);
                }
            }
            let _e3235 = local_42;
            phi_24210_ = (_e1884 + ((_e1695 * (_e3235 - _e1956)) * _e1789));
        }
        let _e3241 = phi_24210_;
        let _e3244 = global.member_13[3u];
        phi_24209_ = _e3241;
        if (_e3244 > 0.5f) {
            let _e3247 = global.member_11;
            let _e3252 = global.member_11[3u];
            let _e3254 = global_20;
            let _e3257 = global.member_12;
            let _e3262 = global.member_13;
            let _e3265 = clamp(floor((_e3254.xy * _e3257.xy)), vec2<f32>(0f, 0f), (_e3262.xy - vec2<f32>(1f, 1f)));
            let _e3270 = global.member_12[2u];
            let _e3274 = global.member_12[3u];
            let _e3279 = global.member_13[2u];
            let _e3284 = global.member_13[1u];
            let _e3290 = global.member_13[0u];
            let _e3294 = u32(((((clamp(floor(((log2(max((dot(_e3247.xyz, _e1270) + _e3252), 0.000001f)) * _e3270) + _e3274)), 0f, (_e3279 - 1f)) * _e3284) + _e3265.y) * _e3290) + _e3265.x));
            let _e3301 = global_21.member[(_e3294 >> bitcast<u32>(2i))][(_e3294 & 3u)];
            let _e3302 = (_e3301 & 65535u);
            phi_24211_ = _e3241;
            phi_24207_ = _e3302;
            loop {
                let _e3306 = phi_24211_;
                let _e3308 = phi_24207_;
                local_61 = _e3306;
                if (_e3308 < (_e3302 + (_e3301 >> bitcast<u32>(16i)))) {
                    let _e3311 = (_e3308 / 3u);
                    let _e3318 = global_22.member[(_e3311 >> bitcast<u32>(2i))][(_e3311 & 3u)];
                    let _e3324 = ((_e3318 >> bitcast<u32>(((_e3308 - (_e3311 * 3u)) * 10u))) & 1023u);
                    let _e3327 = global_16.member[_e3324];
                    let _e3329 = (_e3327.xyz - _e1270);
                    let _e3330 = dot(_e3329, _e3329);
                    let _e3332 = (_e3330 * _e3327.w);
                    let _e3335 = clamp((1f - (_e3332 * _e3332)), 0f, 1f);
                    let _e3338 = (_e3329 * inverseSqrt(max(_e3330, 0.00000001f)));
                    let _e3341 = global_18.member[_e3324];
                    let _e3344 = global_19.member[_e3324];
                    let _e3352 = clamp(((dot(-(_e3338), _e3344.xyz) * _e3341.w) + _e3344.w), 0f, 1f);
                    let _e3359 = (_e3341.xyz * ((((_e3335 * _e3335) * _e3352) * _e3352) / max(_e3330, 0.0001f)));
                    phi_24578_ = _e3359;
                    if _e1280 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3363 = global.member_21[2u];
                                let _e3364 = u32(_e3363);
                                if (_e3324 < _e3364) {
                                    let _e3368 = global.member_26[_e3324];
                                    let _e3371 = global.member_15[_e3324];
                                    let _e3380 = (_e3368.z * max((_e3371 * vec4<f32>(_e1270.x, _e1270.y, _e1270.z, 1f)).w, 0f));
                                    let _e3383 = global.member_25[0u];
                                    let _e3389 = global.member_25[1u];
                                    let _e3392 = ((_e1270 + (_e1277 * (_e3380 * _e3383))) + (_e3338 * (_e3380 * _e3389)));
                                    let _e3397 = (_e3371 * vec4<f32>(_e3392.x, _e3392.y, _e3392.z, 1f));
                                    if (_e3397.w <= 0f) {
                                        phi_24527_ = 1f;
                                        break;
                                    }
                                    let _e3402 = (_e3397.xyz / vec3(_e3397.w));
                                    let _e3404 = (_e3402.x < 0f);
                                    phi_11027_ = _e3404;
                                    if !(_e3404) {
                                        phi_11027_ = (_e3402.x > 1f);
                                    }
                                    let _e3408 = phi_11027_;
                                    phi_11034_ = _e3408;
                                    if !(_e3408) {
                                        phi_11034_ = (_e3402.y < 0f);
                                    }
                                    let _e3413 = phi_11034_;
                                    phi_11041_ = _e3413;
                                    if !(_e3413) {
                                        phi_11041_ = (_e3402.y > 1f);
                                    }
                                    let _e3418 = phi_11041_;
                                    phi_11048_ = _e3418;
                                    if !(_e3418) {
                                        phi_11048_ = (_e3402.z > 1f);
                                    }
                                    let _e3423 = phi_11048_;
                                    if _e3423 {
                                        phi_24527_ = 1f;
                                        break;
                                    }
                                    let _e3426 = _e3368.xy;
                                    let _e3428 = global.member_23;
                                    let _e3429 = _e3428.zw;
                                    let _e3431 = global.member_22;
                                    let _e3432 = _e3431.xy;
                                    let _e3433 = (_e3432 * 0.5f);
                                    let _e3435 = (_e3426 + (_e3402.xy * _e3429));
                                    let _e3436 = (_e3426 + _e3433);
                                    let _e3438 = ((_e3426 + _e3429) - _e3433);
                                    let _e3443 = vec4<f32>(_e3436.x, _e3436.y, _e3438.x, _e3438.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3447 = global.member_22[2u];
                                            let _e3448 = i32(_e3447);
                                            if (_e3448 <= 0i) {
                                                let _e3452 = clamp(_e3435, _e3443.xy, _e3443.zw);
                                                let _e3457 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3452.x, _e3452.y, _e3402.z).xy, _e3402.z);
                                                phi_24526_ = _e3457;
                                                break;
                                            }
                                            let _e3459 = ((_e3435 / _e3432) + vec2<f32>(0.5f, 0.5f));
                                            let _e3460 = floor(_e3459);
                                            let _e3461 = (_e3459 - _e3460);
                                            let _e3463 = (_e3448 == 1i);
                                            if _e3463 {
                                                let _e3464 = (_e3461 * 2f);
                                                local_16[0i] = (vec2<f32>(3f, 3f) - _e3464);
                                                local_16[1i] = (vec2<f32>(1f, 1f) + _e3464);
                                                let _e3470 = local_16[0i];
                                                local_17[0i] = (((vec2<f32>(2f, 2f) - _e3461) / _e3470) - vec2<f32>(1f, 1f));
                                                let _e3474 = local_16[1i];
                                                local_17[1i] = ((_e3461 / _e3474) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e3478 = (_e3461 * 3f);
                                                local_16[0i] = (vec2<f32>(4f, 4f) - _e3478);
                                                local_16[1i] = vec2<f32>(7f, 7f);
                                                local_16[2i] = (vec2<f32>(1f, 1f) + _e3478);
                                                let _e3486 = local_16[0i];
                                                local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3461 * 2f)) / _e3486) - vec2<f32>(2f, 2f));
                                                let _e3491 = local_16[1i];
                                                local_17[1i] = ((vec2<f32>(3f, 3f) + _e3461) / _e3491);
                                                let _e3494 = local_16[2i];
                                                local_17[2i] = ((_e3461 / _e3494) + vec2<f32>(2f, 2f));
                                            }
                                            let _e3499 = select(3i, 2i, _e3463);
                                            phi_24519_ = 0f;
                                            phi_24516_ = 0i;
                                            loop {
                                                let _e3501 = phi_24519_;
                                                let _e3503 = phi_24516_;
                                                local_43 = _e3501;
                                                if (_e3503 < _e3499) {
                                                    phi_24525_ = _e3501;
                                                    phi_24522_ = 0i;
                                                    loop {
                                                        let _e3506 = phi_24525_;
                                                        let _e3508 = phi_24522_;
                                                        local_59 = _e3506;
                                                        if (_e3508 < _e3499) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3512 = local_17[_e3508][0u];
                                                            let _e3515 = local_17[_e3503][1u];
                                                            let _e3521 = clamp((_e3432 * ((_e3460 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3512, _e3515))), _e3443.xy, _e3443.zw);
                                                            let _e3524 = local_16[_e3508][0u];
                                                            let _e3527 = local_16[_e3503][1u];
                                                            let _e3533 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3521.x, _e3521.y, _e3402.z).xy, _e3402.z);
                                                            phi_24525_ = (_e3506 + ((_e3524 * _e3527) * _e3533));
                                                            phi_24522_ = (_e3508 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8420 = local_59;
                                                    phi_24519_ = _e8420;
                                                    phi_24516_ = (_e3503 + 1i);
                                                }
                                            }
                                            let _e3539 = local_43;
                                            phi_24526_ = (_e3539 * select(0.0069444445f, 0.0625f, _e3463));
                                            break;
                                        }
                                    }
                                    let _e3542 = phi_24526_;
                                    phi_24527_ = _e3542;
                                    break;
                                }
                                let _e3543 = (_e3324 - _e3364);
                                let _e3546 = global.member_21[3u];
                                if (_e3543 >= u32(_e3546)) {
                                    phi_24527_ = 1f;
                                    break;
                                }
                                let _e3551 = global.member_27[_e3543];
                                let _e3554 = global.member_28[_e3543];
                                let _e3556 = _e3551.xyz;
                                let _e3559 = (_e3551.w * length((_e1270 - _e3556)));
                                let _e3562 = global.member_25[0u];
                                let _e3568 = global.member_25[1u];
                                let _e3572 = (((_e1270 + (_e1277 * (_e3559 * _e3562))) + (_e3338 * (_e3559 * _e3568))) - _e3556);
                                let _e3573 = abs(_e3572);
                                let _e3576 = (_e3573.x >= _e3573.y);
                                phi_11118_ = _e3576;
                                if _e3576 {
                                    phi_11118_ = (_e3573.x >= _e3573.z);
                                }
                                let _e3580 = phi_11118_;
                                if _e3580 {
                                    phi_24503_ = select(1i, 0i, (_e3572.x > 0f));
                                    phi_24501_ = _e3573.x;
                                } else {
                                    let _e3585 = (_e3573.y >= _e3573.z);
                                    if _e3585 {
                                        phi_24504_ = select(3i, 2i, (_e3572.y > 0f));
                                    } else {
                                        phi_24504_ = select(5i, 4i, (_e3572.z > 0f));
                                    }
                                    let _e3593 = phi_24504_;
                                    phi_24503_ = _e3593;
                                    phi_24501_ = select(_e3573.z, _e3573.y, _e3585);
                                }
                                let _e3596 = phi_24503_;
                                let _e3598 = phi_24501_;
                                if (_e3598 <= 0f) {
                                    phi_24527_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3601 = local_18[_e3596];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3604 = local_19[_e3596];
                                let _e3609 = global.member_24[2u];
                                let _e3612 = (vec2<f32>(dot(_e3572, _e3601), dot(_e3572, _e3604)) / vec2((_e3598 * _e3609)));
                                let _e3616 = (_e3554.z + (_e3554.w / _e3598));
                                if (_e3616 > 1f) {
                                    phi_24527_ = 1f;
                                    break;
                                }
                                let _e3631 = global.member_24;
                                let _e3632 = _e3631.xy;
                                let _e3634 = (_e3554.xy + (vec2<f32>(f32((_e3596 - (i32(floor((f32(_e3596) / f32(3i)))) * 3i))), f32((_e3596 / 3i))) * _e3632));
                                let _e3643 = global.member_22;
                                let _e3644 = _e3643.xy;
                                let _e3645 = (_e3644 * 0.5f);
                                let _e3647 = (_e3634 + (vec2<f32>((0.5f + (0.5f * _e3612.x)), (0.5f - (0.5f * _e3612.y))) * _e3632));
                                let _e3648 = (_e3634 + _e3645);
                                let _e3650 = ((_e3634 + _e3632) - _e3645);
                                let _e3655 = vec4<f32>(_e3648.x, _e3648.y, _e3650.x, _e3650.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3659 = global.member_22[2u];
                                        let _e3660 = i32(_e3659);
                                        if (_e3660 <= 0i) {
                                            let _e3664 = clamp(_e3647, _e3655.xy, _e3655.zw);
                                            let _e3669 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3664.x, _e3664.y, _e3616).xy, _e3616);
                                            phi_24515_ = _e3669;
                                            break;
                                        }
                                        let _e3671 = ((_e3647 / _e3644) + vec2<f32>(0.5f, 0.5f));
                                        let _e3672 = floor(_e3671);
                                        let _e3673 = (_e3671 - _e3672);
                                        let _e3675 = (_e3660 == 1i);
                                        if _e3675 {
                                            let _e3676 = (_e3673 * 2f);
                                            local_14[0i] = (vec2<f32>(3f, 3f) - _e3676);
                                            local_14[1i] = (vec2<f32>(1f, 1f) + _e3676);
                                            let _e3682 = local_14[0i];
                                            local_15[0i] = (((vec2<f32>(2f, 2f) - _e3673) / _e3682) - vec2<f32>(1f, 1f));
                                            let _e3686 = local_14[1i];
                                            local_15[1i] = ((_e3673 / _e3686) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e3690 = (_e3673 * 3f);
                                            local_14[0i] = (vec2<f32>(4f, 4f) - _e3690);
                                            local_14[1i] = vec2<f32>(7f, 7f);
                                            local_14[2i] = (vec2<f32>(1f, 1f) + _e3690);
                                            let _e3698 = local_14[0i];
                                            local_15[0i] = (((vec2<f32>(3f, 3f) - (_e3673 * 2f)) / _e3698) - vec2<f32>(2f, 2f));
                                            let _e3703 = local_14[1i];
                                            local_15[1i] = ((vec2<f32>(3f, 3f) + _e3673) / _e3703);
                                            let _e3706 = local_14[2i];
                                            local_15[2i] = ((_e3673 / _e3706) + vec2<f32>(2f, 2f));
                                        }
                                        let _e3711 = select(3i, 2i, _e3675);
                                        phi_24508_ = 0f;
                                        phi_24505_ = 0i;
                                        loop {
                                            let _e3713 = phi_24508_;
                                            let _e3715 = phi_24505_;
                                            local_44 = _e3713;
                                            if (_e3715 < _e3711) {
                                                phi_24514_ = _e3713;
                                                phi_24511_ = 0i;
                                                loop {
                                                    let _e3718 = phi_24514_;
                                                    let _e3720 = phi_24511_;
                                                    local_60 = _e3718;
                                                    if (_e3720 < _e3711) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3724 = local_15[_e3720][0u];
                                                        let _e3727 = local_15[_e3715][1u];
                                                        let _e3733 = clamp((_e3644 * ((_e3672 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3724, _e3727))), _e3655.xy, _e3655.zw);
                                                        let _e3736 = local_14[_e3720][0u];
                                                        let _e3739 = local_14[_e3715][1u];
                                                        let _e3745 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3733.x, _e3733.y, _e3616).xy, _e3616);
                                                        phi_24514_ = (_e3718 + ((_e3736 * _e3739) * _e3745));
                                                        phi_24511_ = (_e3720 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8432 = local_60;
                                                phi_24508_ = _e8432;
                                                phi_24505_ = (_e3715 + 1i);
                                            }
                                        }
                                        let _e3751 = local_44;
                                        phi_24515_ = (_e3751 * select(0.0069444445f, 0.0625f, _e3675));
                                        break;
                                    }
                                }
                                let _e3754 = phi_24515_;
                                phi_24527_ = _e3754;
                                break;
                            }
                        }
                        let _e3756 = phi_24527_;
                        phi_24578_ = (_e3359 * _e3756);
                    }
                    let _e3759 = phi_24578_;
                    let _e3760 = dot(_e1262, _e3338);
                    local_58 = (_e3306 + (((_e1695 * max(_e3760, 0f)) * _e3759) + (_e3759 * ((pow(max(dot(_e1262, normalize((_e3338 + _e1272))), 0f), _e1798) * _e1802) * step(0f, _e3760)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8412 = local_58;
                    phi_24211_ = _e8412;
                    phi_24207_ = (_e3308 + bitcast<u32>(1i));
                }
            }
            let _e8442 = local_61;
            phi_24209_ = _e8442;
        }
        let _e3778 = phi_24209_;
        phi_24208_ = _e3778;
    } else {
        if _e294 {
            phi_23343_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e444.x > 0f) {
                let _e3783 = textureSampleGrad(global_29, global_5, _e442, _e440.xy, _e440.zw);
                phi_23343_ = (_e3783 * _e444.x);
            }
            let _e3786 = phi_23343_;
            phi_23357_ = _e3786;
            if (_e444.y > 0f) {
                let _e3791 = textureSampleGrad(global_29, global_5, _e438, _e436.xy, _e436.zw);
                phi_23357_ = (_e3786 + (_e3791 * _e444.y));
            }
            let _e3795 = phi_23357_;
            phi_23358_ = _e3795;
            if (_e444.z > 0f) {
                let _e3800 = textureSampleGrad(global_29, global_5, _e434, _e432.xy, _e432.zw);
                phi_23358_ = (_e3795 + (_e3800 * _e444.z));
            }
            let _e3804 = phi_23358_;
            phi_23359_ = _e3804;
        } else {
            let _e3805 = textureSample(global_29, global_5, _e290);
            phi_23359_ = _e3805;
        }
        let _e3807 = phi_23359_;
        let _e3810 = global_8.member_4[0u];
        let _e3813 = clamp((_e3810 * _e3807.z), 0f, 1f);
        let _e3816 = global_8.member_4[1u];
        let _e3819 = clamp((_e3816 * _e3807.y), 0.045f, 1f);
        phi_23496_ = _e3813;
        phi_23478_ = _e3819;
        if (_e888 > 0f) {
            phi_23496_ = mix(_e3813, _e886.y, _e888);
            phi_23478_ = mix(_e3819, max(_e886.x, 0.045f), _e888);
        }
        let _e3827 = phi_23496_;
        let _e3829 = phi_23478_;
        let _e3830 = (_e3829 * _e3829);
        let _e3832 = (_e1695 * (1f - _e3827));
        let _e3834 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1695, vec3(_e3827));
        let _e3835 = (_e1253 > 0f);
        phi_23537_ = _e1262;
        if _e3835 {
            let _e3836 = dpdx(_e1270);
            let _e3837 = dpdy(_e1270);
            let _e3838 = cross(_e3836, _e3837);
            phi_23538_ = _e1262;
            if (dot(_e3838, _e3838) > 0.00000000000000000001f) {
                phi_23538_ = normalize(((normalize(_e3838) * select(1f, -1f, (dot(_e3838, _e1272) < 0f))) + (_e1262 - _e892)));
            }
            let _e3850 = phi_23538_;
            phi_23537_ = _e3850;
        }
        let _e3852 = phi_23537_;
        let _e3854 = max(dot(_e3852, _e1272), 0.0001f);
        let _e3857 = dot(_e3852, _e1266);
        let _e3858 = clamp(_e3857, 0f, 1f);
        let _e3860 = clamp(dot(_e3852, _e1274), 0f, 1f);
        let _e3862 = clamp(dot(_e1272, _e1274), 0f, 1f);
        phi_23542_ = _e3854;
        phi_23541_ = _e3862;
        if _e3835 {
            phi_23542_ = max(_e3854, 0.5f);
            phi_23541_ = max(_e3862, 0.5f);
        }
        let _e3866 = phi_23542_;
        let _e3868 = phi_23541_;
        let _e3871 = (vec3<f32>(1f, 1f, 1f) - _e3834);
        let _e3873 = (_e3834 + (_e3871 * pow((1f - _e3868), 5f)));
        let _e3874 = (_e3830 * _e3830);
        let _e3876 = (_e3874 - 1f);
        let _e3878 = (((_e3860 * _e3860) * _e3876) + 1f);
        let _e3883 = (1f - _e3874);
        let _e3886 = sqrt((((_e3866 * _e3866) * _e3883) + _e3874));
        let _e3905 = ((((((vec3<f32>(1f, 1f, 1f) - _e3873) * _e3832) * clamp(dot(_e1262, _e1266), 0f, 1f)) + (((_e3873 * ((_e3874 / ((3.1415927f * _e3878) * _e3878)) * (0.5f / max(((_e3858 * _e3886) + (_e3866 * sqrt((((_e3858 * _e3858) * _e3883) + _e3874)))), 0.00001f)))) * 3.1415927f) * _e3858)) * _e1702) * _e1693);
        phi_23669_ = _e3905;
        if _e3835 {
            phi_23669_ = (_e3905 + (((((_e3832 * _e1702) * _e1693) * _e1253) * clamp(-(_e3857), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1272), _e1266), 0f, 1f), 3f)))));
        }
        let _e3921 = phi_23669_;
        let _e3924 = global.member_29[0u];
        let _e3925 = (_e3924 > 0.5f);
        if _e3925 {
            let _e3930 = textureSample(global_6, global_7, (((vec2<f32>(_e3866, _e3829) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3933 = global.member_29;
            let _e3940 = ((_e3933.z * _e1262.x) - (_e3933.w * _e1262.z));
            let _e3944 = ((_e3933.w * _e1262.x) + (_e3933.z * _e1262.z));
            let _e3948 = (1.092548f * _e3940);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1262.y), (0.488603f * _e3944), (0.488603f * _e3940), (_e3948 * _e1262.y), ((1.092548f * _e1262.y) * _e3944), (0.315392f * (((3f * _e3944) * _e3944) - 1f)), (_e3948 * _e3944), (0.546274f * ((_e3940 * _e3940) - (_e1262.y * _e1262.y))));
            phi_23573_ = vec3<f32>(0f, 0f, 0f);
            phi_23572_ = 0i;
            loop {
                let _e3963 = phi_23573_;
                let _e3965 = phi_23572_;
                local_45 = _e3963;
                if (_e3965 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3969 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e3965, 0i)), 0i);
                    let _e3972 = local_13[_e3965];
                    phi_23573_ = (_e3963 + (_e3969.xyz * _e3972));
                    phi_23572_ = (_e3965 + 1i);
                }
            }
            let _e3977 = local_45;
            let _e3981 = global.member_29[1u];
            let _e3984 = reflect(-(_e1272), _e3852);
            let _e4001 = vec2<f32>(((atan2(((_e3933.z * _e3984.x) - (_e3933.w * _e3984.z)), -(((_e3933.w * _e3984.x) + (_e3933.z * _e3984.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3984.y, -1f, 1f)) * 0.31830987f));
            let _e4002 = (_e3829 * 5f);
            let _e4004 = min(i32(_e4002), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4006 = local_11[_e4004];
            let _e4010 = ((_e4001 * vec2<f32>(_e4006.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4011 = floor(_e4010);
            let _e4012 = (_e4010 - _e4011);
            let _e4014 = i32(_e4011.x);
            let _e4016 = i32(_e4011.y);
            phi_23576_ = _e4014;
            if (_e4014 < 0i) {
                phi_23576_ = (_e4014 + _e4006.z);
            }
            let _e4021 = phi_23576_;
            phi_23577_ = _e4021;
            if (_e4021 >= _e4006.z) {
                phi_23577_ = (_e4021 - _e4006.z);
            }
            let _e4026 = phi_23577_;
            let _e4027 = (_e4026 + 1i);
            let _e4029 = select(_e4027, 0i, (_e4027 == _e4006.z));
            let _e4033 = min((_e4016 + 1i), (_e4006.w - 1i));
            let _e4034 = max(_e4016, 0i);
            let _e4035 = _e4006.xy;
            let _e4038 = textureLoad(global_4, (_e4035 + vec2<i32>(_e4026, _e4034)), 0i);
            let _e4042 = textureLoad(global_4, (_e4035 + vec2<i32>(_e4029, _e4034)), 0i);
            let _e4046 = textureLoad(global_4, (_e4035 + vec2<i32>(_e4026, _e4033)), 0i);
            let _e4050 = textureLoad(global_4, (_e4035 + vec2<i32>(_e4029, _e4033)), 0i);
            let _e4053 = vec3(_e4012.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4061 = local_12[(_e4004 + 1i)];
            let _e4065 = ((_e4001 * vec2<f32>(_e4061.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4066 = floor(_e4065);
            let _e4067 = (_e4065 - _e4066);
            let _e4069 = i32(_e4066.x);
            let _e4071 = i32(_e4066.y);
            phi_23583_ = _e4069;
            if (_e4069 < 0i) {
                phi_23583_ = (_e4069 + _e4061.z);
            }
            let _e4076 = phi_23583_;
            phi_23584_ = _e4076;
            if (_e4076 >= _e4061.z) {
                phi_23584_ = (_e4076 - _e4061.z);
            }
            let _e4081 = phi_23584_;
            let _e4082 = (_e4081 + 1i);
            let _e4084 = select(_e4082, 0i, (_e4082 == _e4061.z));
            let _e4088 = min((_e4071 + 1i), (_e4061.w - 1i));
            let _e4089 = max(_e4071, 0i);
            let _e4090 = _e4061.xy;
            let _e4093 = textureLoad(global_4, (_e4090 + vec2<i32>(_e4081, _e4089)), 0i);
            let _e4097 = textureLoad(global_4, (_e4090 + vec2<i32>(_e4084, _e4089)), 0i);
            let _e4101 = textureLoad(global_4, (_e4090 + vec2<i32>(_e4081, _e4088)), 0i);
            let _e4105 = textureLoad(global_4, (_e4090 + vec2<i32>(_e4084, _e4088)), 0i);
            let _e4108 = vec3(_e4067.x);
            phi_23627_ = (max(_e3977, vec3<f32>(0f, 0f, 0f)) * _e3981);
            phi_23615_ = _e3930.xy;
            phi_23591_ = (mix(mix(mix(_e4038.xyz, _e4042.xyz, _e4053), mix(_e4046.xyz, _e4050.xyz, _e4053), vec3(_e4012.y)), mix(mix(_e4093.xyz, _e4097.xyz, _e4108), mix(_e4101.xyz, _e4105.xyz, _e4108), vec3(_e4067.y)), vec3((_e4002 - f32(_e4004)))) * _e3981);
        } else {
            let _e4120 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e3829) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4133 = global.member_9;
            let _e4134 = _e4133.xyz;
            let _e4136 = global.member_8;
            let _e4137 = _e4136.xyz;
            let _e4145 = global.member_8[3u];
            let _e4146 = (mix(_e4134, _e4137, vec3(((_e1262.y * 0.5f) + 0.5f))) * _e4145);
            phi_23627_ = _e4146;
            phi_23615_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4120.x * _e4120.x), exp2((-9.28f * _e3866))) * _e4120.x) + _e4120.y)) + _e4120.zw);
            phi_23591_ = mix((mix(_e4134, _e4137, vec3(((reflect(-(_e1272), _e3852).y * 0.5f) + 0.5f))) * _e4145), _e4146, vec3(_e3829));
        }
        let _e4158 = phi_23627_;
        let _e4160 = phi_23615_;
        let _e4162 = phi_23591_;
        phi_4852_ = _e1703;
        if _e1703 {
            let _e4165 = global.member_33[2u];
            phi_4852_ = (_e4165 > 0.5f);
        }
        let _e4168 = phi_4852_;
        phi_23636_ = _e4162;
        if _e4168 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4171 = global.member_31;
                    let _e4172 = _e4171.xyz;
                    let _e4175 = global.member_33[0u];
                    let _e4180 = global.member_31[3u];
                    let _e4189 = global.member_32[1u];
                    let _e4195 = global.member_32[0u];
                    let _e4198 = (((_e4195 * (1f - smoothstep((_e4175 * 0.5f), _e4175, abs((dot(_e4172, _e1270) - _e4180))))) * smoothstep(0.5f, 0.9f, dot(_e1277, _e4172))) * (1f - smoothstep((_e4189 * 0.5f), _e4189, _e3829)));
                    if (_e4198 <= 0f) {
                        phi_23612_ = _e4162;
                        break;
                    }
                    let _e4205 = global.member_32[3u];
                    let _e4207 = (_e1270 + ((_e1262 - (_e4172 * dot(_e1262, _e4172))) * _e4205));
                    let _e4209 = global.member_30;
                    let _e4214 = (_e4209 * vec4<f32>(_e4207.x, _e4207.y, _e4207.z, 1f));
                    let _e4226 = global.member_32[2u];
                    phi_23611_ = 0f;
                    phi_23610_ = vec3<f32>(0f, 0f, 0f);
                    phi_23609_ = 0i;
                    loop {
                        let _e4229 = phi_23611_;
                        let _e4231 = phi_23610_;
                        let _e4233 = phi_23609_;
                        local_46 = _e4231;
                        local_47 = _e4229;
                        if (_e4233 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4235 = f32(_e4233);
                            let _e4240 = (_e4235 * 2.3999631f);
                            let _e4244 = global.member_33[1u];
                            let _e4249 = ((((vec2<f32>(_e4214.x, -(_e4214.y)) / vec2(_e4214.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4240) * _e4244), sin(_e4240)) * (sqrt(((_e4235 + 0.5f) * 0.083333336f)) * (_e4226 * _e3829))));
                            let _e4251 = min(_e4249, (vec2<f32>(1f, 1f) - _e4249));
                            let _e4255 = smoothstep(0f, 0.04f, min(_e4251.x, _e4251.y));
                            let _e4257 = textureSampleLevel(global_23, global_5, clamp(_e4249, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4258 = _e4257.xyz;
                            phi_23611_ = (_e4229 + (_e4257.w * _e4255));
                            phi_23610_ = (_e4231 + ((_e4258 / (vec3<f32>(1f, 1f, 1f) - min(_e4258, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4255));
                            phi_23609_ = (_e4233 + 1i);
                        }
                    }
                    let _e4269 = local_46;
                    let _e4272 = local_47;
                    phi_23612_ = mix(_e4162, ((_e4269 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4162 * (1f - (_e4272 * 0.083333336f)))), vec3(_e4198));
                    break;
                }
            }
            let _e4280 = phi_23612_;
            phi_23636_ = _e4280;
        }
        let _e4282 = phi_23636_;
        let _e4287 = ((_e3834 * _e4160.x) + vec3(_e4160.y));
        let _e4289 = ((vec3<f32>(1f, 1f, 1f) - _e4287) * _e3832);
        let _e4294 = (_e3921 + (((_e4289 * _e4158) + (_e4287 * _e4282)) * _e1789));
        let _e4297 = global.member_34[0u];
        let _e4300 = global.member_34[1u];
        phi_24142_ = _e4294;
        if ((_e4297 + _e4300) > 0.5f) {
            if (_e4300 > 0.5f) {
                phi_23676_ = _e4158;
                phi_23675_ = 0i;
                loop {
                    let _e4307 = phi_23676_;
                    let _e4309 = phi_23675_;
                    local_62 = _e4307;
                    if (_e4309 < i32(_e4300)) {
                        let _e4312 = (8i * (i32(_e4297) + _e4309));
                        let _e4316 = global_3.member[(_e4312 + 3i)];
                        let _e4317 = bitcast<vec4<f32>>(_e4316);
                        let _e4320 = global_3.member[_e4312];
                        let _e4321 = bitcast<vec4<f32>>(_e4320);
                        let _e4325 = global_3.member[(_e4312 + 1i)];
                        let _e4326 = bitcast<vec4<f32>>(_e4325);
                        let _e4330 = global_3.member[(_e4312 + 2i)];
                        let _e4331 = bitcast<vec4<f32>>(_e4330);
                        let _e4332 = _e4321.xyz;
                        let _e4336 = _e4326.xyz;
                        let _e4340 = _e4331.xyz;
                        let _e4344 = vec3<f32>((dot(_e4332, _e1270) + _e4321.w), (dot(_e4336, _e1270) + _e4326.w), (dot(_e4340, _e1270) + _e4331.w));
                        let _e4345 = _e4317.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4349 = (_e4345 - abs(_e4344));
                                let _e4354 = min(_e4349.x, min(_e4349.y, _e4349.z));
                                if (_e4354 <= 0f) {
                                    phi_24176_ = 0f;
                                    break;
                                }
                                if (_e4317.w <= 0f) {
                                    phi_24176_ = 1f;
                                    break;
                                }
                                let _e4358 = min((_e4354 / _e4317.w), 1f);
                                phi_24176_ = ((_e4358 * _e4358) * (3f - (2f * _e4358)));
                                break;
                            }
                        }
                        let _e4364 = phi_24176_;
                        if (_e4364 <= 0f) {
                            phi_24620_ = _e4307;
                            continue;
                        }
                        let _e4369 = global_3.member[(_e4312 + 4i)];
                        let _e4371 = bitcast<vec4<f32>>(_e4369).xyz;
                        let _e4375 = global_3.member[(_e4312 + 5i)];
                        let _e4376 = bitcast<vec4<f32>>(_e4375);
                        let _e4381 = global_3.member[(_e4312 + 6i)][0u];
                        let _e4382 = bitcast<i32>(_e4381);
                        let _e4383 = dot(_e4332, _e1262);
                        let _e4384 = dot(_e4336, _e1262);
                        let _e4385 = dot(_e4340, _e1262);
                        let _e4386 = vec3<f32>(_e4383, _e4384, _e4385);
                        let _e4392 = ((_e1270 + (_e1262 * _e4376.x)) + (_e1272 * _e4376.y));
                        let _e4407 = clamp(((((vec3<f32>((dot(_e4332, _e4392) + _e4321.w), (dot(_e4336, _e4392) + _e4326.w), (dot(_e4340, _e4392) + _e4331.w)) + _e4345) / max((_e4345 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4371) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4371 - vec3<f32>(1f, 1f, 1f)));
                        let _e4408 = vec3<i32>(_e4371);
                        let _e4412 = min(vec3<i32>(_e4407), max((_e4408 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4414 = (_e4407 - vec3<f32>(_e4412));
                        let _e4415 = (0.488603f * _e4384);
                        let _e4416 = (0.488603f * _e4385);
                        let _e4417 = (0.488603f * _e4383);
                        let _e4418 = (1.092548f * _e4383);
                        let _e4419 = (_e4418 * _e4384);
                        let _e4421 = ((1.092548f * _e4384) * _e4385);
                        let _e4425 = (0.315392f * (((3f * _e4385) * _e4385) - 1f));
                        let _e4426 = (_e4418 * _e4385);
                        let _e4430 = (0.546274f * ((_e4383 * _e4383) - (_e4384 * _e4384)));
                        let _e4431 = (_e4408 - vec3<i32>(1i, 1i, 1i));
                        let _e4432 = min(_e4412, _e4431);
                        let _e4443 = (_e4382 + ((_e4432.x + (_e4408.x * (_e4432.y + (_e4408.y * _e4432.z)))) * 4i));
                        let _e4444 = (vec3<f32>(1f, 1f, 1f) - _e4414);
                        let _e4451 = ((((((vec3<f32>(_e4432) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4371) * _e4345) * 2f) - _e4345) - _e4344);
                        let _e4457 = (dot((_e4451 * inverseSqrt(max(dot(_e4451, _e4451), 0.0000000001f))), _e4386) + 1f);
                        let _e4460 = (_e4444.x * _e4444.y);
                        let _e4467 = (_e4443 + 3i);
                        let _e4471 = global_3.member[_e4467][1u];
                        let _e4476 = (((_e4460 * _e4444.z) * ((0.25f * (_e4457 * _e4457)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4471).y > 0.5f)));
                        let _e4479 = global_3.member[_e4443];
                        let _e4483 = global_3.member[(_e4443 + 1i)];
                        let _e4487 = global_3.member[(_e4443 + 2i)];
                        let _e4490 = global_3.member[_e4467];
                        let _e4492 = unpack2x16float(_e4479.x);
                        let _e4494 = unpack2x16float(_e4479.y);
                        let _e4496 = unpack2x16float(_e4479.z);
                        let _e4498 = unpack2x16float(_e4479.w);
                        let _e4500 = unpack2x16float(_e4483.x);
                        let _e4502 = unpack2x16float(_e4483.y);
                        let _e4504 = unpack2x16float(_e4483.z);
                        let _e4506 = unpack2x16float(_e4483.w);
                        let _e4508 = unpack2x16float(_e4487.x);
                        let _e4510 = unpack2x16float(_e4487.y);
                        let _e4512 = unpack2x16float(_e4487.z);
                        let _e4514 = unpack2x16float(_e4487.w);
                        let _e4516 = unpack2x16float(_e4490.x);
                        let _e4572 = ((((((((((vec3<f32>(_e4492.x, _e4492.y, _e4494.x) * 0.282095f) + (vec3<f32>(_e4494.y, _e4496.x, _e4496.y) * _e4415)) + (vec3<f32>(_e4498.x, _e4498.y, _e4500.x) * _e4416)) + (vec3<f32>(_e4500.y, _e4502.x, _e4502.y) * _e4417)) + (vec3<f32>(_e4504.x, _e4504.y, _e4506.x) * _e4419)) + (vec3<f32>(_e4506.y, _e4508.x, _e4508.y) * _e4421)) + (vec3<f32>(_e4510.x, _e4510.y, _e4512.x) * _e4425)) + (vec3<f32>(_e4512.y, _e4514.x, _e4514.y) * _e4426)) + (vec3<f32>(_e4516.x, _e4516.y, unpack2x16float(_e4490.y).x) * _e4430)) * _e4476);
                        let _e4578 = min((_e4412 + vec3<i32>(1i, 0i, 0i)), _e4431);
                        let _e4587 = (_e4382 + ((_e4578.x + (_e4408.x * (_e4578.y + (_e4408.y * _e4578.z)))) * 4i));
                        let _e4594 = ((((((vec3<f32>(_e4578) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4371) * _e4345) * 2f) - _e4345) - _e4344);
                        let _e4600 = (dot((_e4594 * inverseSqrt(max(dot(_e4594, _e4594), 0.0000000001f))), _e4386) + 1f);
                        let _e4602 = (_e4414.x * _e4444.y);
                        let _e4608 = (_e4587 + 3i);
                        let _e4612 = global_3.member[_e4608][1u];
                        let _e4617 = (((_e4602 * _e4444.z) * ((0.25f * (_e4600 * _e4600)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4612).y > 0.5f)));
                        let _e4620 = global_3.member[_e4587];
                        let _e4624 = global_3.member[(_e4587 + 1i)];
                        let _e4628 = global_3.member[(_e4587 + 2i)];
                        let _e4631 = global_3.member[_e4608];
                        let _e4633 = unpack2x16float(_e4620.x);
                        let _e4635 = unpack2x16float(_e4620.y);
                        let _e4637 = unpack2x16float(_e4620.z);
                        let _e4639 = unpack2x16float(_e4620.w);
                        let _e4641 = unpack2x16float(_e4624.x);
                        let _e4643 = unpack2x16float(_e4624.y);
                        let _e4645 = unpack2x16float(_e4624.z);
                        let _e4647 = unpack2x16float(_e4624.w);
                        let _e4649 = unpack2x16float(_e4628.x);
                        let _e4651 = unpack2x16float(_e4628.y);
                        let _e4653 = unpack2x16float(_e4628.z);
                        let _e4655 = unpack2x16float(_e4628.w);
                        let _e4657 = unpack2x16float(_e4631.x);
                        let _e4713 = ((((((((((vec3<f32>(_e4633.x, _e4633.y, _e4635.x) * 0.282095f) + (vec3<f32>(_e4635.y, _e4637.x, _e4637.y) * _e4415)) + (vec3<f32>(_e4639.x, _e4639.y, _e4641.x) * _e4416)) + (vec3<f32>(_e4641.y, _e4643.x, _e4643.y) * _e4417)) + (vec3<f32>(_e4645.x, _e4645.y, _e4647.x) * _e4419)) + (vec3<f32>(_e4647.y, _e4649.x, _e4649.y) * _e4421)) + (vec3<f32>(_e4651.x, _e4651.y, _e4653.x) * _e4425)) + (vec3<f32>(_e4653.y, _e4655.x, _e4655.y) * _e4426)) + (vec3<f32>(_e4657.x, _e4657.y, unpack2x16float(_e4631.y).x) * _e4430)) * _e4617);
                        let _e4720 = min((_e4412 + vec3<i32>(0i, 1i, 0i)), _e4431);
                        let _e4729 = (_e4382 + ((_e4720.x + (_e4408.x * (_e4720.y + (_e4408.y * _e4720.z)))) * 4i));
                        let _e4736 = ((((((vec3<f32>(_e4720) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4371) * _e4345) * 2f) - _e4345) - _e4344);
                        let _e4742 = (dot((_e4736 * inverseSqrt(max(dot(_e4736, _e4736), 0.0000000001f))), _e4386) + 1f);
                        let _e4744 = (_e4444.x * _e4414.y);
                        let _e4750 = (_e4729 + 3i);
                        let _e4754 = global_3.member[_e4750][1u];
                        let _e4759 = (((_e4744 * _e4444.z) * ((0.25f * (_e4742 * _e4742)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4754).y > 0.5f)));
                        let _e4762 = global_3.member[_e4729];
                        let _e4766 = global_3.member[(_e4729 + 1i)];
                        let _e4770 = global_3.member[(_e4729 + 2i)];
                        let _e4773 = global_3.member[_e4750];
                        let _e4775 = unpack2x16float(_e4762.x);
                        let _e4777 = unpack2x16float(_e4762.y);
                        let _e4779 = unpack2x16float(_e4762.z);
                        let _e4781 = unpack2x16float(_e4762.w);
                        let _e4783 = unpack2x16float(_e4766.x);
                        let _e4785 = unpack2x16float(_e4766.y);
                        let _e4787 = unpack2x16float(_e4766.z);
                        let _e4789 = unpack2x16float(_e4766.w);
                        let _e4791 = unpack2x16float(_e4770.x);
                        let _e4793 = unpack2x16float(_e4770.y);
                        let _e4795 = unpack2x16float(_e4770.z);
                        let _e4797 = unpack2x16float(_e4770.w);
                        let _e4799 = unpack2x16float(_e4773.x);
                        let _e4855 = ((((((((((vec3<f32>(_e4775.x, _e4775.y, _e4777.x) * 0.282095f) + (vec3<f32>(_e4777.y, _e4779.x, _e4779.y) * _e4415)) + (vec3<f32>(_e4781.x, _e4781.y, _e4783.x) * _e4416)) + (vec3<f32>(_e4783.y, _e4785.x, _e4785.y) * _e4417)) + (vec3<f32>(_e4787.x, _e4787.y, _e4789.x) * _e4419)) + (vec3<f32>(_e4789.y, _e4791.x, _e4791.y) * _e4421)) + (vec3<f32>(_e4793.x, _e4793.y, _e4795.x) * _e4425)) + (vec3<f32>(_e4795.y, _e4797.x, _e4797.y) * _e4426)) + (vec3<f32>(_e4799.x, _e4799.y, unpack2x16float(_e4773.y).x) * _e4430)) * _e4759);
                        let _e4862 = min((_e4412 + vec3<i32>(1i, 1i, 0i)), _e4431);
                        let _e4871 = (_e4382 + ((_e4862.x + (_e4408.x * (_e4862.y + (_e4408.y * _e4862.z)))) * 4i));
                        let _e4878 = ((((((vec3<f32>(_e4862) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4371) * _e4345) * 2f) - _e4345) - _e4344);
                        let _e4884 = (dot((_e4878 * inverseSqrt(max(dot(_e4878, _e4878), 0.0000000001f))), _e4386) + 1f);
                        let _e4885 = (_e4414.x * _e4414.y);
                        let _e4891 = (_e4871 + 3i);
                        let _e4895 = global_3.member[_e4891][1u];
                        let _e4900 = (((_e4885 * _e4444.z) * ((0.25f * (_e4884 * _e4884)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4895).y > 0.5f)));
                        let _e4903 = global_3.member[_e4871];
                        let _e4907 = global_3.member[(_e4871 + 1i)];
                        let _e4911 = global_3.member[(_e4871 + 2i)];
                        let _e4914 = global_3.member[_e4891];
                        let _e4916 = unpack2x16float(_e4903.x);
                        let _e4918 = unpack2x16float(_e4903.y);
                        let _e4920 = unpack2x16float(_e4903.z);
                        let _e4922 = unpack2x16float(_e4903.w);
                        let _e4924 = unpack2x16float(_e4907.x);
                        let _e4926 = unpack2x16float(_e4907.y);
                        let _e4928 = unpack2x16float(_e4907.z);
                        let _e4930 = unpack2x16float(_e4907.w);
                        let _e4932 = unpack2x16float(_e4911.x);
                        let _e4934 = unpack2x16float(_e4911.y);
                        let _e4936 = unpack2x16float(_e4911.z);
                        let _e4938 = unpack2x16float(_e4911.w);
                        let _e4940 = unpack2x16float(_e4914.x);
                        let _e4996 = ((((((((((vec3<f32>(_e4916.x, _e4916.y, _e4918.x) * 0.282095f) + (vec3<f32>(_e4918.y, _e4920.x, _e4920.y) * _e4415)) + (vec3<f32>(_e4922.x, _e4922.y, _e4924.x) * _e4416)) + (vec3<f32>(_e4924.y, _e4926.x, _e4926.y) * _e4417)) + (vec3<f32>(_e4928.x, _e4928.y, _e4930.x) * _e4419)) + (vec3<f32>(_e4930.y, _e4932.x, _e4932.y) * _e4421)) + (vec3<f32>(_e4934.x, _e4934.y, _e4936.x) * _e4425)) + (vec3<f32>(_e4936.y, _e4938.x, _e4938.y) * _e4426)) + (vec3<f32>(_e4940.x, _e4940.y, unpack2x16float(_e4914.y).x) * _e4430)) * _e4900);
                        let _e5003 = min((_e4412 + vec3<i32>(0i, 0i, 1i)), _e4431);
                        let _e5012 = (_e4382 + ((_e5003.x + (_e4408.x * (_e5003.y + (_e4408.y * _e5003.z)))) * 4i));
                        let _e5019 = ((((((vec3<f32>(_e5003) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4371) * _e4345) * 2f) - _e4345) - _e4344);
                        let _e5025 = (dot((_e5019 * inverseSqrt(max(dot(_e5019, _e5019), 0.0000000001f))), _e4386) + 1f);
                        let _e5032 = (_e5012 + 3i);
                        let _e5036 = global_3.member[_e5032][1u];
                        let _e5041 = (((_e4460 * _e4414.z) * ((0.25f * (_e5025 * _e5025)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5036).y > 0.5f)));
                        let _e5044 = global_3.member[_e5012];
                        let _e5048 = global_3.member[(_e5012 + 1i)];
                        let _e5052 = global_3.member[(_e5012 + 2i)];
                        let _e5055 = global_3.member[_e5032];
                        let _e5057 = unpack2x16float(_e5044.x);
                        let _e5059 = unpack2x16float(_e5044.y);
                        let _e5061 = unpack2x16float(_e5044.z);
                        let _e5063 = unpack2x16float(_e5044.w);
                        let _e5065 = unpack2x16float(_e5048.x);
                        let _e5067 = unpack2x16float(_e5048.y);
                        let _e5069 = unpack2x16float(_e5048.z);
                        let _e5071 = unpack2x16float(_e5048.w);
                        let _e5073 = unpack2x16float(_e5052.x);
                        let _e5075 = unpack2x16float(_e5052.y);
                        let _e5077 = unpack2x16float(_e5052.z);
                        let _e5079 = unpack2x16float(_e5052.w);
                        let _e5081 = unpack2x16float(_e5055.x);
                        let _e5137 = ((((((((((vec3<f32>(_e5057.x, _e5057.y, _e5059.x) * 0.282095f) + (vec3<f32>(_e5059.y, _e5061.x, _e5061.y) * _e4415)) + (vec3<f32>(_e5063.x, _e5063.y, _e5065.x) * _e4416)) + (vec3<f32>(_e5065.y, _e5067.x, _e5067.y) * _e4417)) + (vec3<f32>(_e5069.x, _e5069.y, _e5071.x) * _e4419)) + (vec3<f32>(_e5071.y, _e5073.x, _e5073.y) * _e4421)) + (vec3<f32>(_e5075.x, _e5075.y, _e5077.x) * _e4425)) + (vec3<f32>(_e5077.y, _e5079.x, _e5079.y) * _e4426)) + (vec3<f32>(_e5081.x, _e5081.y, unpack2x16float(_e5055.y).x) * _e4430)) * _e5041);
                        let _e5144 = min((_e4412 + vec3<i32>(1i, 0i, 1i)), _e4431);
                        let _e5153 = (_e4382 + ((_e5144.x + (_e4408.x * (_e5144.y + (_e4408.y * _e5144.z)))) * 4i));
                        let _e5160 = ((((((vec3<f32>(_e5144) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4371) * _e4345) * 2f) - _e4345) - _e4344);
                        let _e5166 = (dot((_e5160 * inverseSqrt(max(dot(_e5160, _e5160), 0.0000000001f))), _e4386) + 1f);
                        let _e5172 = (_e5153 + 3i);
                        let _e5176 = global_3.member[_e5172][1u];
                        let _e5181 = (((_e4602 * _e4414.z) * ((0.25f * (_e5166 * _e5166)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5176).y > 0.5f)));
                        let _e5184 = global_3.member[_e5153];
                        let _e5188 = global_3.member[(_e5153 + 1i)];
                        let _e5192 = global_3.member[(_e5153 + 2i)];
                        let _e5195 = global_3.member[_e5172];
                        let _e5197 = unpack2x16float(_e5184.x);
                        let _e5199 = unpack2x16float(_e5184.y);
                        let _e5201 = unpack2x16float(_e5184.z);
                        let _e5203 = unpack2x16float(_e5184.w);
                        let _e5205 = unpack2x16float(_e5188.x);
                        let _e5207 = unpack2x16float(_e5188.y);
                        let _e5209 = unpack2x16float(_e5188.z);
                        let _e5211 = unpack2x16float(_e5188.w);
                        let _e5213 = unpack2x16float(_e5192.x);
                        let _e5215 = unpack2x16float(_e5192.y);
                        let _e5217 = unpack2x16float(_e5192.z);
                        let _e5219 = unpack2x16float(_e5192.w);
                        let _e5221 = unpack2x16float(_e5195.x);
                        let _e5277 = ((((((((((vec3<f32>(_e5197.x, _e5197.y, _e5199.x) * 0.282095f) + (vec3<f32>(_e5199.y, _e5201.x, _e5201.y) * _e4415)) + (vec3<f32>(_e5203.x, _e5203.y, _e5205.x) * _e4416)) + (vec3<f32>(_e5205.y, _e5207.x, _e5207.y) * _e4417)) + (vec3<f32>(_e5209.x, _e5209.y, _e5211.x) * _e4419)) + (vec3<f32>(_e5211.y, _e5213.x, _e5213.y) * _e4421)) + (vec3<f32>(_e5215.x, _e5215.y, _e5217.x) * _e4425)) + (vec3<f32>(_e5217.y, _e5219.x, _e5219.y) * _e4426)) + (vec3<f32>(_e5221.x, _e5221.y, unpack2x16float(_e5195.y).x) * _e4430)) * _e5181);
                        let _e5284 = min((_e4412 + vec3<i32>(0i, 1i, 1i)), _e4431);
                        let _e5293 = (_e4382 + ((_e5284.x + (_e4408.x * (_e5284.y + (_e4408.y * _e5284.z)))) * 4i));
                        let _e5300 = ((((((vec3<f32>(_e5284) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4371) * _e4345) * 2f) - _e4345) - _e4344);
                        let _e5306 = (dot((_e5300 * inverseSqrt(max(dot(_e5300, _e5300), 0.0000000001f))), _e4386) + 1f);
                        let _e5312 = (_e5293 + 3i);
                        let _e5316 = global_3.member[_e5312][1u];
                        let _e5321 = (((_e4744 * _e4414.z) * ((0.25f * (_e5306 * _e5306)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5316).y > 0.5f)));
                        let _e5324 = global_3.member[_e5293];
                        let _e5328 = global_3.member[(_e5293 + 1i)];
                        let _e5332 = global_3.member[(_e5293 + 2i)];
                        let _e5335 = global_3.member[_e5312];
                        let _e5337 = unpack2x16float(_e5324.x);
                        let _e5339 = unpack2x16float(_e5324.y);
                        let _e5341 = unpack2x16float(_e5324.z);
                        let _e5343 = unpack2x16float(_e5324.w);
                        let _e5345 = unpack2x16float(_e5328.x);
                        let _e5347 = unpack2x16float(_e5328.y);
                        let _e5349 = unpack2x16float(_e5328.z);
                        let _e5351 = unpack2x16float(_e5328.w);
                        let _e5353 = unpack2x16float(_e5332.x);
                        let _e5355 = unpack2x16float(_e5332.y);
                        let _e5357 = unpack2x16float(_e5332.z);
                        let _e5359 = unpack2x16float(_e5332.w);
                        let _e5361 = unpack2x16float(_e5335.x);
                        let _e5417 = ((((((((((vec3<f32>(_e5337.x, _e5337.y, _e5339.x) * 0.282095f) + (vec3<f32>(_e5339.y, _e5341.x, _e5341.y) * _e4415)) + (vec3<f32>(_e5343.x, _e5343.y, _e5345.x) * _e4416)) + (vec3<f32>(_e5345.y, _e5347.x, _e5347.y) * _e4417)) + (vec3<f32>(_e5349.x, _e5349.y, _e5351.x) * _e4419)) + (vec3<f32>(_e5351.y, _e5353.x, _e5353.y) * _e4421)) + (vec3<f32>(_e5355.x, _e5355.y, _e5357.x) * _e4425)) + (vec3<f32>(_e5357.y, _e5359.x, _e5359.y) * _e4426)) + (vec3<f32>(_e5361.x, _e5361.y, unpack2x16float(_e5335.y).x) * _e4430)) * _e5321);
                        let _e5424 = min((_e4412 + vec3<i32>(1i, 1i, 1i)), _e4431);
                        let _e5433 = (_e4382 + ((_e5424.x + (_e4408.x * (_e5424.y + (_e4408.y * _e5424.z)))) * 4i));
                        let _e5440 = ((((((vec3<f32>(_e5424) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4371) * _e4345) * 2f) - _e4345) - _e4344);
                        let _e5446 = (dot((_e5440 * inverseSqrt(max(dot(_e5440, _e5440), 0.0000000001f))), _e4386) + 1f);
                        let _e5452 = (_e5433 + 3i);
                        let _e5456 = global_3.member[_e5452][1u];
                        let _e5461 = (((_e4885 * _e4414.z) * ((0.25f * (_e5446 * _e5446)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5456).y > 0.5f)));
                        let _e5464 = global_3.member[_e5433];
                        let _e5468 = global_3.member[(_e5433 + 1i)];
                        let _e5472 = global_3.member[(_e5433 + 2i)];
                        let _e5475 = global_3.member[_e5452];
                        let _e5477 = unpack2x16float(_e5464.x);
                        let _e5479 = unpack2x16float(_e5464.y);
                        let _e5481 = unpack2x16float(_e5464.z);
                        let _e5483 = unpack2x16float(_e5464.w);
                        let _e5485 = unpack2x16float(_e5468.x);
                        let _e5487 = unpack2x16float(_e5468.y);
                        let _e5489 = unpack2x16float(_e5468.z);
                        let _e5491 = unpack2x16float(_e5468.w);
                        let _e5493 = unpack2x16float(_e5472.x);
                        let _e5495 = unpack2x16float(_e5472.y);
                        let _e5497 = unpack2x16float(_e5472.z);
                        let _e5499 = unpack2x16float(_e5472.w);
                        let _e5501 = unpack2x16float(_e5475.x);
                        let _e5557 = ((((((((((vec3<f32>(_e5477.x, _e5477.y, _e5479.x) * 0.282095f) + (vec3<f32>(_e5479.y, _e5481.x, _e5481.y) * _e4415)) + (vec3<f32>(_e5483.x, _e5483.y, _e5485.x) * _e4416)) + (vec3<f32>(_e5485.y, _e5487.x, _e5487.y) * _e4417)) + (vec3<f32>(_e5489.x, _e5489.y, _e5491.x) * _e4419)) + (vec3<f32>(_e5491.y, _e5493.x, _e5493.y) * _e4421)) + (vec3<f32>(_e5495.x, _e5495.y, _e5497.x) * _e4425)) + (vec3<f32>(_e5497.y, _e5499.x, _e5499.y) * _e4426)) + (vec3<f32>(_e5501.x, _e5501.y, unpack2x16float(_e5475.y).x) * _e4430)) * _e5461);
                        let _e5562 = (((((((vec4<f32>(_e4572.x, _e4572.y, _e4572.z, _e4476) + vec4<f32>(_e4713.x, _e4713.y, _e4713.z, _e4617)) + vec4<f32>(_e4855.x, _e4855.y, _e4855.z, _e4759)) + vec4<f32>(_e4996.x, _e4996.y, _e4996.z, _e4900)) + vec4<f32>(_e5137.x, _e5137.y, _e5137.z, _e5041)) + vec4<f32>(_e5277.x, _e5277.y, _e5277.z, _e5181)) + vec4<f32>(_e5417.x, _e5417.y, _e5417.z, _e5321)) + vec4<f32>(_e5557.x, _e5557.y, _e5557.z, _e5461));
                        phi_24621_ = _e4307;
                        if (_e5562.w > 0.00001f) {
                            phi_24621_ = mix(_e4307, ((max(_e5562.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e5562.w)) * _e4376.z), vec3(_e4364));
                        }
                        let _e5574 = phi_24621_;
                        phi_24620_ = _e5574;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5576 = phi_24620_;
                        phi_23676_ = _e5576;
                        phi_23675_ = (_e4309 + 1i);
                    }
                }
                let _e8479 = local_62;
                phi_23677_ = _e8479;
            } else {
                phi_23677_ = _e4158;
            }
            let _e5579 = phi_23677_;
            phi_23905_ = _e4282;
            if (_e4297 > 0.5f) {
                if _e3925 {
                    let _e5582 = reflect(-(_e1272), _e3852);
                    let _e5584 = global.member_29;
                    let _e5603 = vec2<f32>(((atan2(((_e5584.z * _e5582.x) - (_e5584.w * _e5582.z)), -(((_e5584.w * _e5582.x) + (_e5584.z * _e5582.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5582.y, -1f, 1f)) * 0.31830987f));
                    let _e5604 = (_e3829 * 5f);
                    let _e5606 = min(i32(_e5604), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5608 = local_9[_e5606];
                    let _e5612 = ((_e5603 * vec2<f32>(_e5608.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5613 = floor(_e5612);
                    let _e5614 = (_e5612 - _e5613);
                    let _e5616 = i32(_e5613.x);
                    let _e5618 = i32(_e5613.y);
                    phi_23700_ = _e5616;
                    if (_e5616 < 0i) {
                        phi_23700_ = (_e5616 + _e5608.z);
                    }
                    let _e5623 = phi_23700_;
                    phi_23701_ = _e5623;
                    if (_e5623 >= _e5608.z) {
                        phi_23701_ = (_e5623 - _e5608.z);
                    }
                    let _e5628 = phi_23701_;
                    let _e5629 = (_e5628 + 1i);
                    let _e5631 = select(_e5629, 0i, (_e5629 == _e5608.z));
                    let _e5635 = min((_e5618 + 1i), (_e5608.w - 1i));
                    let _e5636 = max(_e5618, 0i);
                    let _e5637 = _e5608.xy;
                    let _e5640 = textureLoad(global_4, (_e5637 + vec2<i32>(_e5628, _e5636)), 0i);
                    let _e5644 = textureLoad(global_4, (_e5637 + vec2<i32>(_e5631, _e5636)), 0i);
                    let _e5648 = textureLoad(global_4, (_e5637 + vec2<i32>(_e5628, _e5635)), 0i);
                    let _e5652 = textureLoad(global_4, (_e5637 + vec2<i32>(_e5631, _e5635)), 0i);
                    let _e5655 = vec3(_e5614.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5663 = local_10[(_e5606 + 1i)];
                    let _e5667 = ((_e5603 * vec2<f32>(_e5663.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5668 = floor(_e5667);
                    let _e5669 = (_e5667 - _e5668);
                    let _e5671 = i32(_e5668.x);
                    let _e5673 = i32(_e5668.y);
                    phi_23707_ = _e5671;
                    if (_e5671 < 0i) {
                        phi_23707_ = (_e5671 + _e5663.z);
                    }
                    let _e5678 = phi_23707_;
                    phi_23708_ = _e5678;
                    if (_e5678 >= _e5663.z) {
                        phi_23708_ = (_e5678 - _e5663.z);
                    }
                    let _e5683 = phi_23708_;
                    let _e5684 = (_e5683 + 1i);
                    let _e5686 = select(_e5684, 0i, (_e5684 == _e5663.z));
                    let _e5690 = min((_e5673 + 1i), (_e5663.w - 1i));
                    let _e5691 = max(_e5673, 0i);
                    let _e5692 = _e5663.xy;
                    let _e5695 = textureLoad(global_4, (_e5692 + vec2<i32>(_e5683, _e5691)), 0i);
                    let _e5699 = textureLoad(global_4, (_e5692 + vec2<i32>(_e5686, _e5691)), 0i);
                    let _e5703 = textureLoad(global_4, (_e5692 + vec2<i32>(_e5683, _e5690)), 0i);
                    let _e5707 = textureLoad(global_4, (_e5692 + vec2<i32>(_e5686, _e5690)), 0i);
                    let _e5710 = vec3(_e5669.x);
                    let _e5722 = global.member_29[1u];
                    phi_23714_ = (mix(mix(mix(_e5640.xyz, _e5644.xyz, _e5655), mix(_e5648.xyz, _e5652.xyz, _e5655), vec3(_e5614.y)), mix(mix(_e5695.xyz, _e5699.xyz, _e5710), mix(_e5703.xyz, _e5707.xyz, _e5710), vec3(_e5669.y)), vec3((_e5604 - f32(_e5606)))) * _e5722);
                } else {
                    let _e5727 = global.member_9;
                    let _e5730 = global.member_8;
                    let _e5739 = global.member_8[3u];
                    phi_23714_ = mix((mix(_e5727.xyz, _e5730.xyz, vec3(((reflect(-(_e1272), _e3852).y * 0.5f) + 0.5f))) * _e5739), _e4158, vec3(_e3829));
                }
                let _e5744 = phi_23714_;
                let _e5746 = reflect(-(_e1272), _e3852);
                phi_23796_ = vec3<f32>(0f, 0f, 0f);
                phi_23730_ = 0f;
                phi_23729_ = 0i;
                loop {
                    let _e5749 = phi_23796_;
                    let _e5751 = phi_23730_;
                    let _e5753 = phi_23729_;
                    local_48 = _e5751;
                    local_49 = _e5749;
                    if (_e5753 < i32(_e4297)) {
                        if (_e5751 > 0.999f) {
                            break;
                        }
                        let _e5756 = (_e5753 * 8i);
                        let _e5759 = global_3.member[_e5756];
                        let _e5760 = bitcast<vec4<f32>>(_e5759);
                        let _e5764 = global_3.member[(_e5756 + 1i)];
                        let _e5765 = bitcast<vec4<f32>>(_e5764);
                        let _e5769 = global_3.member[(_e5756 + 2i)];
                        let _e5770 = bitcast<vec4<f32>>(_e5769);
                        let _e5771 = _e5760.xyz;
                        let _e5775 = _e5765.xyz;
                        let _e5779 = _e5770.xyz;
                        let _e5783 = vec3<f32>((dot(_e5771, _e1270) + _e5760.w), (dot(_e5775, _e1270) + _e5765.w), (dot(_e5779, _e1270) + _e5770.w));
                        let _e5787 = global_3.member[(_e5756 + 3i)];
                        let _e5788 = bitcast<vec4<f32>>(_e5787);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5793 = (_e5788.xyz - abs(_e5783));
                                let _e5798 = min(_e5793.x, min(_e5793.y, _e5793.z));
                                if (_e5798 <= 0f) {
                                    phi_23731_ = 0f;
                                    break;
                                }
                                if (_e5788.w <= 0f) {
                                    phi_23731_ = 1f;
                                    break;
                                }
                                let _e5802 = min((_e5798 / _e5788.w), 1f);
                                phi_23731_ = ((_e5802 * _e5802) * (3f - (2f * _e5802)));
                                break;
                            }
                        }
                        let _e5808 = phi_23731_;
                        if (_e5808 <= 0f) {
                            phi_24635_ = _e5749;
                            phi_24634_ = _e5751;
                            continue;
                        }
                        let _e5813 = global_3.member[(_e5756 + 4i)];
                        let _e5814 = bitcast<vec4<f32>>(_e5813);
                        let _e5818 = global_3.member[(_e5756 + 5i)];
                        let _e5819 = bitcast<vec4<f32>>(_e5818);
                        let _e5823 = vec3<f32>(dot(_e5771, _e5746), dot(_e5775, _e5746), dot(_e5779, _e5746));
                        if (_e5814.w > 0.5f) {
                            let _e5826 = _e5814.xyz;
                            let _e5828 = -(_e5826);
                            let _e5829 = clamp(_e5783, _e5828, _e5826);
                            let _e5833 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e5823));
                            let _e5837 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e5828, _e5826, step(vec3<f32>(0f, 0f, 0f), _e5823)) - _e5829) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e5823, _e5833)), _e5833);
                            let _e5846 = ((_e5829 + (_e5823 * max(min(_e5837.x, min(_e5837.y, _e5837.z)), 0f))) - _e5819.xyz);
                            if (dot(_e5846, _e5846) > 0.000000000001f) {
                                phi_23732_ = normalize(_e5846);
                            } else {
                                phi_23732_ = _e5823;
                            }
                            let _e5851 = phi_23732_;
                            phi_23733_ = _e5851;
                        } else {
                            phi_23733_ = _e5823;
                        }
                        let _e5853 = phi_23733_;
                        let _e5858 = global_3.member[(_e5756 + 6i)][0u];
                        let _e5859 = bitcast<i32>(_e5858);
                        let _e5870 = vec2<f32>(((atan2(_e5853.x, -(_e5853.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e5853.y, -1f, 1f)) * 0.31830987f));
                        let _e5871 = (_e3829 * 5f);
                        let _e5873 = min(i32(_e5871), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e5875 = local_8[_e5873];
                        let _e5877 = (_e5859 + _e5875.x);
                        let _e5881 = ((_e5870 * vec2<f32>(_e5875.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e5882 = floor(_e5881);
                        let _e5883 = (_e5881 - _e5882);
                        let _e5885 = i32(_e5882.x);
                        let _e5887 = i32(_e5882.y);
                        phi_23734_ = _e5885;
                        if (_e5885 < 0i) {
                            phi_23734_ = (_e5885 + _e5875.y);
                        }
                        let _e5892 = phi_23734_;
                        phi_23735_ = _e5892;
                        if (_e5892 >= _e5875.y) {
                            phi_23735_ = (_e5892 - _e5875.y);
                        }
                        let _e5897 = phi_23735_;
                        let _e5898 = (_e5897 + 1i);
                        let _e5900 = select(_e5898, 0i, (_e5898 == _e5875.y));
                        let _e5907 = (_e5877 + (max(_e5887, 0i) * _e5875.y));
                        let _e5908 = (_e5907 + _e5897);
                        let _e5913 = global_3.member[(_e5908 >> bitcast<u32>(1i))];
                        if ((_e5908 & 1i) == 0i) {
                            phi_23741_ = _e5913.xy;
                        } else {
                            phi_23741_ = _e5913.zw;
                        }
                        let _e5919 = phi_23741_;
                        let _e5921 = unpack2x16float(_e5919.x);
                        let _e5928 = (_e5907 + _e5900);
                        let _e5933 = global_3.member[(_e5928 >> bitcast<u32>(1i))];
                        if ((_e5928 & 1i) == 0i) {
                            phi_23743_ = _e5933.xy;
                        } else {
                            phi_23743_ = _e5933.zw;
                        }
                        let _e5939 = phi_23743_;
                        let _e5941 = unpack2x16float(_e5939.x);
                        let _e5949 = (_e5877 + (min((_e5887 + 1i), (_e5875.z - 1i)) * _e5875.y));
                        let _e5950 = (_e5949 + _e5897);
                        let _e5955 = global_3.member[(_e5950 >> bitcast<u32>(1i))];
                        if ((_e5950 & 1i) == 0i) {
                            phi_23746_ = _e5955.xy;
                        } else {
                            phi_23746_ = _e5955.zw;
                        }
                        let _e5961 = phi_23746_;
                        let _e5963 = unpack2x16float(_e5961.x);
                        let _e5970 = (_e5949 + _e5900);
                        let _e5975 = global_3.member[(_e5970 >> bitcast<u32>(1i))];
                        if ((_e5970 & 1i) == 0i) {
                            phi_23747_ = _e5975.xy;
                        } else {
                            phi_23747_ = _e5975.zw;
                        }
                        let _e5981 = phi_23747_;
                        let _e5983 = unpack2x16float(_e5981.x);
                        let _e5991 = vec3(_e5883.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e5999 = local_7[(_e5873 + 1i)];
                        let _e6001 = (_e5859 + _e5999.x);
                        let _e6005 = ((_e5870 * vec2<f32>(_e5999.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6006 = floor(_e6005);
                        let _e6007 = (_e6005 - _e6006);
                        let _e6009 = i32(_e6006.x);
                        let _e6011 = i32(_e6006.y);
                        phi_23748_ = _e6009;
                        if (_e6009 < 0i) {
                            phi_23748_ = (_e6009 + _e5999.y);
                        }
                        let _e6016 = phi_23748_;
                        phi_23749_ = _e6016;
                        if (_e6016 >= _e5999.y) {
                            phi_23749_ = (_e6016 - _e5999.y);
                        }
                        let _e6021 = phi_23749_;
                        let _e6022 = (_e6021 + 1i);
                        let _e6024 = select(_e6022, 0i, (_e6022 == _e5999.y));
                        let _e6031 = (_e6001 + (max(_e6011, 0i) * _e5999.y));
                        let _e6032 = (_e6031 + _e6021);
                        let _e6037 = global_3.member[(_e6032 >> bitcast<u32>(1i))];
                        if ((_e6032 & 1i) == 0i) {
                            phi_23755_ = _e6037.xy;
                        } else {
                            phi_23755_ = _e6037.zw;
                        }
                        let _e6043 = phi_23755_;
                        let _e6045 = unpack2x16float(_e6043.x);
                        let _e6052 = (_e6031 + _e6024);
                        let _e6057 = global_3.member[(_e6052 >> bitcast<u32>(1i))];
                        if ((_e6052 & 1i) == 0i) {
                            phi_23757_ = _e6057.xy;
                        } else {
                            phi_23757_ = _e6057.zw;
                        }
                        let _e6063 = phi_23757_;
                        let _e6065 = unpack2x16float(_e6063.x);
                        let _e6073 = (_e6001 + (min((_e6011 + 1i), (_e5999.z - 1i)) * _e5999.y));
                        let _e6074 = (_e6073 + _e6021);
                        let _e6079 = global_3.member[(_e6074 >> bitcast<u32>(1i))];
                        if ((_e6074 & 1i) == 0i) {
                            phi_23760_ = _e6079.xy;
                        } else {
                            phi_23760_ = _e6079.zw;
                        }
                        let _e6085 = phi_23760_;
                        let _e6087 = unpack2x16float(_e6085.x);
                        let _e6094 = (_e6073 + _e6024);
                        let _e6099 = global_3.member[(_e6094 >> bitcast<u32>(1i))];
                        if ((_e6094 & 1i) == 0i) {
                            phi_23761_ = _e6099.xy;
                        } else {
                            phi_23761_ = _e6099.zw;
                        }
                        let _e6105 = phi_23761_;
                        let _e6107 = unpack2x16float(_e6105.x);
                        let _e6115 = vec3(_e6007.x);
                        let _e6128 = (_e5808 * (1f - _e5751));
                        phi_24635_ = (_e5749 + ((mix(mix(mix(vec3<f32>(_e5921.x, _e5921.y, unpack2x16float(_e5919.y).x), vec3<f32>(_e5941.x, _e5941.y, unpack2x16float(_e5939.y).x), _e5991), mix(vec3<f32>(_e5963.x, _e5963.y, unpack2x16float(_e5961.y).x), vec3<f32>(_e5983.x, _e5983.y, unpack2x16float(_e5981.y).x), _e5991), vec3(_e5883.y)), mix(mix(vec3<f32>(_e6045.x, _e6045.y, unpack2x16float(_e6043.y).x), vec3<f32>(_e6065.x, _e6065.y, unpack2x16float(_e6063.y).x), _e6115), mix(vec3<f32>(_e6087.x, _e6087.y, unpack2x16float(_e6085.y).x), vec3<f32>(_e6107.x, _e6107.y, unpack2x16float(_e6105.y).x), _e6115), vec3(_e6007.y)), vec3((_e5871 - f32(_e5873)))) * _e5819.w) * _e6128));
                        phi_24634_ = (_e5751 + _e6128);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6133 = phi_24635_;
                        let _e6135 = phi_24634_;
                        phi_23796_ = _e6133;
                        phi_23730_ = _e6135;
                        phi_23729_ = (_e5753 + 1i);
                    }
                }
                let _e6138 = local_48;
                let _e6142 = local_49;
                let _e6143 = (_e6142 + (_e5744 * (1f - _e6138)));
                phi_4970_ = _e1703;
                if _e1703 {
                    let _e6146 = global.member_33[2u];
                    phi_4970_ = (_e6146 > 0.5f);
                }
                let _e6149 = phi_4970_;
                phi_23906_ = _e6143;
                if _e6149 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6152 = global.member_31;
                            let _e6153 = _e6152.xyz;
                            let _e6156 = global.member_33[0u];
                            let _e6161 = global.member_31[3u];
                            let _e6170 = global.member_32[1u];
                            let _e6176 = global.member_32[0u];
                            let _e6179 = (((_e6176 * (1f - smoothstep((_e6156 * 0.5f), _e6156, abs((dot(_e6153, _e1270) - _e6161))))) * smoothstep(0.5f, 0.9f, dot(_e1277, _e6153))) * (1f - smoothstep((_e6170 * 0.5f), _e6170, _e3829)));
                            if (_e6179 <= 0f) {
                                phi_23872_ = _e6143;
                                break;
                            }
                            let _e6186 = global.member_32[3u];
                            let _e6188 = (_e1270 + ((_e1262 - (_e6153 * dot(_e1262, _e6153))) * _e6186));
                            let _e6190 = global.member_30;
                            let _e6195 = (_e6190 * vec4<f32>(_e6188.x, _e6188.y, _e6188.z, 1f));
                            let _e6207 = global.member_32[2u];
                            phi_23871_ = 0f;
                            phi_23870_ = vec3<f32>(0f, 0f, 0f);
                            phi_23869_ = 0i;
                            loop {
                                let _e6210 = phi_23871_;
                                let _e6212 = phi_23870_;
                                let _e6214 = phi_23869_;
                                local_50 = _e6212;
                                local_51 = _e6210;
                                if (_e6214 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6216 = f32(_e6214);
                                    let _e6221 = (_e6216 * 2.3999631f);
                                    let _e6225 = global.member_33[1u];
                                    let _e6230 = ((((vec2<f32>(_e6195.x, -(_e6195.y)) / vec2(_e6195.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6221) * _e6225), sin(_e6221)) * (sqrt(((_e6216 + 0.5f) * 0.083333336f)) * (_e6207 * _e3829))));
                                    let _e6232 = min(_e6230, (vec2<f32>(1f, 1f) - _e6230));
                                    let _e6236 = smoothstep(0f, 0.04f, min(_e6232.x, _e6232.y));
                                    let _e6238 = textureSampleLevel(global_23, global_5, clamp(_e6230, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6239 = _e6238.xyz;
                                    phi_23871_ = (_e6210 + (_e6238.w * _e6236));
                                    phi_23870_ = (_e6212 + ((_e6239 / (vec3<f32>(1f, 1f, 1f) - min(_e6239, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6236));
                                    phi_23869_ = (_e6214 + 1i);
                                }
                            }
                            let _e6250 = local_50;
                            let _e6253 = local_51;
                            phi_23872_ = mix(_e6143, ((_e6250 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6143 * (1f - (_e6253 * 0.083333336f)))), vec3(_e6179));
                            break;
                        }
                    }
                    let _e6261 = phi_23872_;
                    phi_23906_ = _e6261;
                }
                let _e6263 = phi_23906_;
                phi_23905_ = _e6263;
            }
            let _e6265 = phi_23905_;
            phi_24142_ = (_e4294 + (((_e4289 * (_e5579 - _e4158)) + (_e4287 * (_e6265 - _e4282))) * _e1789));
        }
        let _e6274 = phi_24142_;
        let _e6277 = global.member_13[3u];
        phi_24212_ = _e6274;
        if (_e6277 > 0.5f) {
            let _e6280 = global.member_11;
            let _e6285 = global.member_11[3u];
            let _e6287 = global_20;
            let _e6290 = global.member_12;
            let _e6295 = global.member_13;
            let _e6298 = clamp(floor((_e6287.xy * _e6290.xy)), vec2<f32>(0f, 0f), (_e6295.xy - vec2<f32>(1f, 1f)));
            let _e6303 = global.member_12[2u];
            let _e6307 = global.member_12[3u];
            let _e6312 = global.member_13[2u];
            let _e6317 = global.member_13[1u];
            let _e6323 = global.member_13[0u];
            let _e6327 = u32(((((clamp(floor(((log2(max((dot(_e6280.xyz, _e1270) + _e6285), 0.000001f)) * _e6303) + _e6307)), 0f, (_e6312 - 1f)) * _e6317) + _e6298.y) * _e6323) + _e6298.x));
            let _e6334 = global_21.member[(_e6327 >> bitcast<u32>(2i))][(_e6327 & 3u)];
            let _e6335 = (_e6334 & 65535u);
            phi_24141_ = _e6274;
            phi_24007_ = _e6335;
            loop {
                let _e6339 = phi_24141_;
                let _e6341 = phi_24007_;
                local_66 = _e6339;
                if (_e6341 < (_e6335 + (_e6334 >> bitcast<u32>(16i)))) {
                    let _e6344 = (_e6341 / 3u);
                    let _e6351 = global_22.member[(_e6344 >> bitcast<u32>(2i))][(_e6344 & 3u)];
                    let _e6357 = ((_e6351 >> bitcast<u32>(((_e6341 - (_e6344 * 3u)) * 10u))) & 1023u);
                    let _e6360 = global_16.member[_e6357];
                    let _e6362 = (_e6360.xyz - _e1270);
                    let _e6363 = dot(_e6362, _e6362);
                    let _e6365 = (_e6363 * _e6360.w);
                    let _e6368 = clamp((1f - (_e6365 * _e6365)), 0f, 1f);
                    let _e6371 = (_e6362 * inverseSqrt(max(_e6363, 0.00000001f)));
                    let _e6374 = global_18.member[_e6357];
                    let _e6377 = global_19.member[_e6357];
                    let _e6385 = clamp(((dot(-(_e6371), _e6377.xyz) * _e6374.w) + _e6377.w), 0f, 1f);
                    let _e6392 = (_e6374.xyz * ((((_e6368 * _e6368) * _e6385) * _e6385) / max(_e6363, 0.0001f)));
                    phi_24139_ = _e6392;
                    if _e1280 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6396 = global.member_21[2u];
                                let _e6397 = u32(_e6396);
                                if (_e6357 < _e6397) {
                                    let _e6401 = global.member_26[_e6357];
                                    let _e6404 = global.member_15[_e6357];
                                    let _e6413 = (_e6401.z * max((_e6404 * vec4<f32>(_e1270.x, _e1270.y, _e1270.z, 1f)).w, 0f));
                                    let _e6416 = global.member_25[0u];
                                    let _e6422 = global.member_25[1u];
                                    let _e6425 = ((_e1270 + (_e1277 * (_e6413 * _e6416))) + (_e6371 * (_e6413 * _e6422)));
                                    let _e6430 = (_e6404 * vec4<f32>(_e6425.x, _e6425.y, _e6425.z, 1f));
                                    if (_e6430.w <= 0f) {
                                        phi_24034_ = 1f;
                                        break;
                                    }
                                    let _e6435 = (_e6430.xyz / vec3(_e6430.w));
                                    let _e6437 = (_e6435.x < 0f);
                                    phi_17065_ = _e6437;
                                    if !(_e6437) {
                                        phi_17065_ = (_e6435.x > 1f);
                                    }
                                    let _e6441 = phi_17065_;
                                    phi_17072_ = _e6441;
                                    if !(_e6441) {
                                        phi_17072_ = (_e6435.y < 0f);
                                    }
                                    let _e6446 = phi_17072_;
                                    phi_17079_ = _e6446;
                                    if !(_e6446) {
                                        phi_17079_ = (_e6435.y > 1f);
                                    }
                                    let _e6451 = phi_17079_;
                                    phi_17086_ = _e6451;
                                    if !(_e6451) {
                                        phi_17086_ = (_e6435.z > 1f);
                                    }
                                    let _e6456 = phi_17086_;
                                    if _e6456 {
                                        phi_24034_ = 1f;
                                        break;
                                    }
                                    let _e6459 = _e6401.xy;
                                    let _e6461 = global.member_23;
                                    let _e6462 = _e6461.zw;
                                    let _e6464 = global.member_22;
                                    let _e6465 = _e6464.xy;
                                    let _e6466 = (_e6465 * 0.5f);
                                    let _e6468 = (_e6459 + (_e6435.xy * _e6462));
                                    let _e6469 = (_e6459 + _e6466);
                                    let _e6471 = ((_e6459 + _e6462) - _e6466);
                                    let _e6476 = vec4<f32>(_e6469.x, _e6469.y, _e6471.x, _e6471.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6480 = global.member_22[2u];
                                            let _e6481 = i32(_e6480);
                                            if (_e6481 <= 0i) {
                                                let _e6485 = clamp(_e6468, _e6476.xy, _e6476.zw);
                                                let _e6490 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6485.x, _e6485.y, _e6435.z).xy, _e6435.z);
                                                phi_24033_ = _e6490;
                                                break;
                                            }
                                            let _e6492 = ((_e6468 / _e6465) + vec2<f32>(0.5f, 0.5f));
                                            let _e6493 = floor(_e6492);
                                            let _e6494 = (_e6492 - _e6493);
                                            let _e6496 = (_e6481 == 1i);
                                            if _e6496 {
                                                let _e6497 = (_e6494 * 2f);
                                                local_3[0i] = (vec2<f32>(3f, 3f) - _e6497);
                                                local_3[1i] = (vec2<f32>(1f, 1f) + _e6497);
                                                let _e6503 = local_3[0i];
                                                local_4[0i] = (((vec2<f32>(2f, 2f) - _e6494) / _e6503) - vec2<f32>(1f, 1f));
                                                let _e6507 = local_3[1i];
                                                local_4[1i] = ((_e6494 / _e6507) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e6511 = (_e6494 * 3f);
                                                local_3[0i] = (vec2<f32>(4f, 4f) - _e6511);
                                                local_3[1i] = vec2<f32>(7f, 7f);
                                                local_3[2i] = (vec2<f32>(1f, 1f) + _e6511);
                                                let _e6519 = local_3[0i];
                                                local_4[0i] = (((vec2<f32>(3f, 3f) - (_e6494 * 2f)) / _e6519) - vec2<f32>(2f, 2f));
                                                let _e6524 = local_3[1i];
                                                local_4[1i] = ((vec2<f32>(3f, 3f) + _e6494) / _e6524);
                                                let _e6527 = local_3[2i];
                                                local_4[2i] = ((_e6494 / _e6527) + vec2<f32>(2f, 2f));
                                            }
                                            let _e6532 = select(3i, 2i, _e6496);
                                            phi_24026_ = 0f;
                                            phi_24023_ = 0i;
                                            loop {
                                                let _e6534 = phi_24026_;
                                                let _e6536 = phi_24023_;
                                                local_52 = _e6534;
                                                if (_e6536 < _e6532) {
                                                    phi_24032_ = _e6534;
                                                    phi_24029_ = 0i;
                                                    loop {
                                                        let _e6539 = phi_24032_;
                                                        let _e6541 = phi_24029_;
                                                        local_64 = _e6539;
                                                        if (_e6541 < _e6532) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e6545 = local_4[_e6541][0u];
                                                            let _e6548 = local_4[_e6536][1u];
                                                            let _e6554 = clamp((_e6465 * ((_e6493 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6545, _e6548))), _e6476.xy, _e6476.zw);
                                                            let _e6557 = local_3[_e6541][0u];
                                                            let _e6560 = local_3[_e6536][1u];
                                                            let _e6566 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6554.x, _e6554.y, _e6435.z).xy, _e6435.z);
                                                            phi_24032_ = (_e6539 + ((_e6557 * _e6560) * _e6566));
                                                            phi_24029_ = (_e6541 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8527 = local_64;
                                                    phi_24026_ = _e8527;
                                                    phi_24023_ = (_e6536 + 1i);
                                                }
                                            }
                                            let _e6572 = local_52;
                                            phi_24033_ = (_e6572 * select(0.0069444445f, 0.0625f, _e6496));
                                            break;
                                        }
                                    }
                                    let _e6575 = phi_24033_;
                                    phi_24034_ = _e6575;
                                    break;
                                }
                                let _e6576 = (_e6357 - _e6397);
                                let _e6579 = global.member_21[3u];
                                if (_e6576 >= u32(_e6579)) {
                                    phi_24034_ = 1f;
                                    break;
                                }
                                let _e6584 = global.member_27[_e6576];
                                let _e6587 = global.member_28[_e6576];
                                let _e6589 = _e6584.xyz;
                                let _e6592 = (_e6584.w * length((_e1270 - _e6589)));
                                let _e6595 = global.member_25[0u];
                                let _e6601 = global.member_25[1u];
                                let _e6605 = (((_e1270 + (_e1277 * (_e6592 * _e6595))) + (_e6371 * (_e6592 * _e6601))) - _e6589);
                                let _e6606 = abs(_e6605);
                                let _e6609 = (_e6606.x >= _e6606.y);
                                phi_17156_ = _e6609;
                                if _e6609 {
                                    phi_17156_ = (_e6606.x >= _e6606.z);
                                }
                                let _e6613 = phi_17156_;
                                if _e6613 {
                                    phi_24010_ = select(1i, 0i, (_e6605.x > 0f));
                                    phi_24008_ = _e6606.x;
                                } else {
                                    let _e6618 = (_e6606.y >= _e6606.z);
                                    if _e6618 {
                                        phi_24011_ = select(3i, 2i, (_e6605.y > 0f));
                                    } else {
                                        phi_24011_ = select(5i, 4i, (_e6605.z > 0f));
                                    }
                                    let _e6626 = phi_24011_;
                                    phi_24010_ = _e6626;
                                    phi_24008_ = select(_e6606.z, _e6606.y, _e6618);
                                }
                                let _e6629 = phi_24010_;
                                let _e6631 = phi_24008_;
                                if (_e6631 <= 0f) {
                                    phi_24034_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e6634 = local_5[_e6629];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e6637 = local_6[_e6629];
                                let _e6642 = global.member_24[2u];
                                let _e6645 = (vec2<f32>(dot(_e6605, _e6634), dot(_e6605, _e6637)) / vec2((_e6631 * _e6642)));
                                let _e6649 = (_e6587.z + (_e6587.w / _e6631));
                                if (_e6649 > 1f) {
                                    phi_24034_ = 1f;
                                    break;
                                }
                                let _e6664 = global.member_24;
                                let _e6665 = _e6664.xy;
                                let _e6667 = (_e6587.xy + (vec2<f32>(f32((_e6629 - (i32(floor((f32(_e6629) / f32(3i)))) * 3i))), f32((_e6629 / 3i))) * _e6665));
                                let _e6676 = global.member_22;
                                let _e6677 = _e6676.xy;
                                let _e6678 = (_e6677 * 0.5f);
                                let _e6680 = (_e6667 + (vec2<f32>((0.5f + (0.5f * _e6645.x)), (0.5f - (0.5f * _e6645.y))) * _e6665));
                                let _e6681 = (_e6667 + _e6678);
                                let _e6683 = ((_e6667 + _e6665) - _e6678);
                                let _e6688 = vec4<f32>(_e6681.x, _e6681.y, _e6683.x, _e6683.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e6692 = global.member_22[2u];
                                        let _e6693 = i32(_e6692);
                                        if (_e6693 <= 0i) {
                                            let _e6697 = clamp(_e6680, _e6688.xy, _e6688.zw);
                                            let _e6702 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6697.x, _e6697.y, _e6649).xy, _e6649);
                                            phi_24022_ = _e6702;
                                            break;
                                        }
                                        let _e6704 = ((_e6680 / _e6677) + vec2<f32>(0.5f, 0.5f));
                                        let _e6705 = floor(_e6704);
                                        let _e6706 = (_e6704 - _e6705);
                                        let _e6708 = (_e6693 == 1i);
                                        if _e6708 {
                                            let _e6709 = (_e6706 * 2f);
                                            local_1[0i] = (vec2<f32>(3f, 3f) - _e6709);
                                            local_1[1i] = (vec2<f32>(1f, 1f) + _e6709);
                                            let _e6715 = local_1[0i];
                                            local_2[0i] = (((vec2<f32>(2f, 2f) - _e6706) / _e6715) - vec2<f32>(1f, 1f));
                                            let _e6719 = local_1[1i];
                                            local_2[1i] = ((_e6706 / _e6719) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e6723 = (_e6706 * 3f);
                                            local_1[0i] = (vec2<f32>(4f, 4f) - _e6723);
                                            local_1[1i] = vec2<f32>(7f, 7f);
                                            local_1[2i] = (vec2<f32>(1f, 1f) + _e6723);
                                            let _e6731 = local_1[0i];
                                            local_2[0i] = (((vec2<f32>(3f, 3f) - (_e6706 * 2f)) / _e6731) - vec2<f32>(2f, 2f));
                                            let _e6736 = local_1[1i];
                                            local_2[1i] = ((vec2<f32>(3f, 3f) + _e6706) / _e6736);
                                            let _e6739 = local_1[2i];
                                            local_2[2i] = ((_e6706 / _e6739) + vec2<f32>(2f, 2f));
                                        }
                                        let _e6744 = select(3i, 2i, _e6708);
                                        phi_24015_ = 0f;
                                        phi_24012_ = 0i;
                                        loop {
                                            let _e6746 = phi_24015_;
                                            let _e6748 = phi_24012_;
                                            local_53 = _e6746;
                                            if (_e6748 < _e6744) {
                                                phi_24021_ = _e6746;
                                                phi_24018_ = 0i;
                                                loop {
                                                    let _e6751 = phi_24021_;
                                                    let _e6753 = phi_24018_;
                                                    local_65 = _e6751;
                                                    if (_e6753 < _e6744) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6757 = local_2[_e6753][0u];
                                                        let _e6760 = local_2[_e6748][1u];
                                                        let _e6766 = clamp((_e6677 * ((_e6705 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6757, _e6760))), _e6688.xy, _e6688.zw);
                                                        let _e6769 = local_1[_e6753][0u];
                                                        let _e6772 = local_1[_e6748][1u];
                                                        let _e6778 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6766.x, _e6766.y, _e6649).xy, _e6649);
                                                        phi_24021_ = (_e6751 + ((_e6769 * _e6772) * _e6778));
                                                        phi_24018_ = (_e6753 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8539 = local_65;
                                                phi_24015_ = _e8539;
                                                phi_24012_ = (_e6748 + 1i);
                                            }
                                        }
                                        let _e6784 = local_53;
                                        phi_24022_ = (_e6784 * select(0.0069444445f, 0.0625f, _e6708));
                                        break;
                                    }
                                }
                                let _e6787 = phi_24022_;
                                phi_24034_ = _e6787;
                                break;
                            }
                        }
                        let _e6789 = phi_24034_;
                        phi_24139_ = (_e6392 * _e6789);
                    }
                    let _e6792 = phi_24139_;
                    let _e6794 = normalize((_e6371 + _e1272));
                    let _e6796 = clamp(dot(_e1262, _e6371), 0f, 1f);
                    let _e6798 = clamp(dot(_e1262, _e6794), 0f, 1f);
                    let _e6804 = (_e3834 + (_e3871 * pow((1f - clamp(dot(_e1272, _e6794), 0f, 1f)), 5f)));
                    let _e6807 = (((_e6798 * _e6798) * _e3876) + 1f);
                    local_63 = (_e6339 + (((((vec3<f32>(1f, 1f, 1f) - _e6804) * _e3832) + ((_e6804 * ((_e3874 / ((3.1415927f * _e6807) * _e6807)) * (0.5f / max(((_e6796 * _e3886) + (_e3866 * sqrt((((_e6796 * _e6796) * _e3883) + _e3874)))), 0.00001f)))) * 3.1415927f)) * _e6796) * _e6792));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8519 = local_63;
                    phi_24141_ = _e8519;
                    phi_24007_ = (_e6341 + bitcast<u32>(1i));
                }
            }
            let _e8549 = local_66;
            phi_24212_ = _e8549;
        }
        let _e6832 = phi_24212_;
        phi_24208_ = _e6832;
    }
    let _e6834 = phi_24208_;
    let _e6837 = global_8.member_1[1u];
    let _e6841 = global_8.member_5;
    let _e6843 = textureSample(global_30, global_5, _e290);
    let _e6846 = global_28;
    let _e6852 = -(length(_e1271));
    let _e6855 = global.member_7[3u];
    let _e6861 = global.member_9[3u];
    phi_24294_ = (1f - exp((_e6852 * _e6855)));
    if (_e6861 != 0f) {
        let _e6865 = (_e6861 * (_e1270 - _e1269).y);
        if (abs(_e6865) < 0.0001f) {
            phi_24291_ = (1f - (0.5f * _e6865));
        } else {
            phi_24291_ = ((1f - exp(min(-(_e6865), 60f))) / _e6865);
        }
        let _e6876 = phi_24291_;
        let _e6880 = global.member_6[1u];
        let _e6883 = global.member_6[3u];
        phi_24294_ = (1f - exp(((_e6852 * (_e6855 * exp(min((-(_e6861) * (_e6880 - _e6883)), 30f)))) * _e6876)));
    }
    let _e6894 = phi_24294_;
    let _e6896 = global.member_7;
    let _e6902 = global.member_34[2u];
    phi_24341_ = mix((mix(_e6834, _e1695, vec3(_e6837)) + ((_e6841.xyz * _e6843.xyz) * (vec3<f32>(1f, 1f, 1f) + _e6846.yzw))), _e6896.xyz, vec3(_e6894));
    if (_e6902 > 0.5f) {
        let _e6906 = global.member_29[0u];
        if (_e6906 > 0.5f) {
            let _e6909 = global.member_29;
            let _e6916 = ((_e6909.z * _e1262.x) - (_e6909.w * _e1262.z));
            let _e6920 = ((_e6909.w * _e1262.x) + (_e6909.z * _e1262.z));
            let _e6924 = (1.092548f * _e6916);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1262.y), (0.488603f * _e6920), (0.488603f * _e6916), (_e6924 * _e1262.y), ((1.092548f * _e1262.y) * _e6920), (0.315392f * (((3f * _e6920) * _e6920) - 1f)), (_e6924 * _e6920), (0.546274f * ((_e6916 * _e6916) - (_e1262.y * _e1262.y))));
            phi_24304_ = vec3<f32>(0f, 0f, 0f);
            phi_24303_ = 0i;
            loop {
                let _e6939 = phi_24304_;
                let _e6941 = phi_24303_;
                local_54 = _e6939;
                if (_e6941 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e6945 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e6941, 0i)), 0i);
                    let _e6948 = local[_e6941];
                    phi_24304_ = (_e6939 + (_e6945.xyz * _e6948));
                    phi_24303_ = (_e6941 + 1i);
                }
            }
            let _e6953 = local_54;
            let _e6957 = global.member_29[1u];
            phi_24305_ = (max(_e6953, vec3<f32>(0f, 0f, 0f)) * _e6957);
        } else {
            let _e6960 = global.member_9;
            let _e6963 = global.member_8;
            let _e6972 = global.member_8[3u];
            phi_24305_ = (mix(_e6960.xyz, _e6963.xyz, vec3(((_e1262.y * 0.5f) + 0.5f))) * _e6972);
        }
        let _e6975 = phi_24305_;
        let _e6978 = global.member_34[1u];
        phi_24310_ = _e6975;
        if (_e6978 > 0.5f) {
            let _e6983 = global.member_34[0u];
            phi_24309_ = _e6975;
            phi_24308_ = 0i;
            loop {
                let _e6986 = phi_24309_;
                let _e6988 = phi_24308_;
                local_67 = _e6986;
                if (_e6988 < i32(_e6978)) {
                    let _e6991 = (8i * (i32(_e6983) + _e6988));
                    let _e6995 = global_3.member[(_e6991 + 3i)];
                    let _e6996 = bitcast<vec4<f32>>(_e6995);
                    let _e6999 = global_3.member[_e6991];
                    let _e7000 = bitcast<vec4<f32>>(_e6999);
                    let _e7004 = global_3.member[(_e6991 + 1i)];
                    let _e7005 = bitcast<vec4<f32>>(_e7004);
                    let _e7009 = global_3.member[(_e6991 + 2i)];
                    let _e7010 = bitcast<vec4<f32>>(_e7009);
                    let _e7011 = _e7000.xyz;
                    let _e7015 = _e7005.xyz;
                    let _e7019 = _e7010.xyz;
                    let _e7023 = vec3<f32>((dot(_e7011, _e1270) + _e7000.w), (dot(_e7015, _e1270) + _e7005.w), (dot(_e7019, _e1270) + _e7010.w));
                    let _e7024 = _e6996.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7028 = (_e7024 - abs(_e7023));
                            let _e7033 = min(_e7028.x, min(_e7028.y, _e7028.z));
                            if (_e7033 <= 0f) {
                                phi_24496_ = 0f;
                                break;
                            }
                            if (_e6996.w <= 0f) {
                                phi_24496_ = 1f;
                                break;
                            }
                            let _e7037 = min((_e7033 / _e6996.w), 1f);
                            phi_24496_ = ((_e7037 * _e7037) * (3f - (2f * _e7037)));
                            break;
                        }
                    }
                    let _e7043 = phi_24496_;
                    if (_e7043 <= 0f) {
                        phi_24664_ = _e6986;
                        continue;
                    }
                    let _e7048 = global_3.member[(_e6991 + 4i)];
                    let _e7050 = bitcast<vec4<f32>>(_e7048).xyz;
                    let _e7054 = global_3.member[(_e6991 + 5i)];
                    let _e7055 = bitcast<vec4<f32>>(_e7054);
                    let _e7060 = global_3.member[(_e6991 + 6i)][0u];
                    let _e7061 = bitcast<i32>(_e7060);
                    let _e7062 = dot(_e7011, _e1262);
                    let _e7063 = dot(_e7015, _e1262);
                    let _e7064 = dot(_e7019, _e1262);
                    let _e7065 = vec3<f32>(_e7062, _e7063, _e7064);
                    let _e7071 = ((_e1270 + (_e1262 * _e7055.x)) + (_e1272 * _e7055.y));
                    let _e7086 = clamp(((((vec3<f32>((dot(_e7011, _e7071) + _e7000.w), (dot(_e7015, _e7071) + _e7005.w), (dot(_e7019, _e7071) + _e7010.w)) + _e7024) / max((_e7024 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e7050) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e7050 - vec3<f32>(1f, 1f, 1f)));
                    let _e7087 = vec3<i32>(_e7050);
                    let _e7091 = min(vec3<i32>(_e7086), max((_e7087 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7093 = (_e7086 - vec3<f32>(_e7091));
                    let _e7094 = (0.488603f * _e7063);
                    let _e7095 = (0.488603f * _e7064);
                    let _e7096 = (0.488603f * _e7062);
                    let _e7097 = (1.092548f * _e7062);
                    let _e7098 = (_e7097 * _e7063);
                    let _e7100 = ((1.092548f * _e7063) * _e7064);
                    let _e7104 = (0.315392f * (((3f * _e7064) * _e7064) - 1f));
                    let _e7105 = (_e7097 * _e7064);
                    let _e7109 = (0.546274f * ((_e7062 * _e7062) - (_e7063 * _e7063)));
                    let _e7110 = (_e7087 - vec3<i32>(1i, 1i, 1i));
                    let _e7111 = min(_e7091, _e7110);
                    let _e7122 = (_e7061 + ((_e7111.x + (_e7087.x * (_e7111.y + (_e7087.y * _e7111.z)))) * 4i));
                    let _e7123 = (vec3<f32>(1f, 1f, 1f) - _e7093);
                    let _e7130 = ((((((vec3<f32>(_e7111) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7050) * _e7024) * 2f) - _e7024) - _e7023);
                    let _e7136 = (dot((_e7130 * inverseSqrt(max(dot(_e7130, _e7130), 0.0000000001f))), _e7065) + 1f);
                    let _e7139 = (_e7123.x * _e7123.y);
                    let _e7146 = (_e7122 + 3i);
                    let _e7150 = global_3.member[_e7146][1u];
                    let _e7155 = (((_e7139 * _e7123.z) * ((0.25f * (_e7136 * _e7136)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7150).y > 0.5f)));
                    let _e7158 = global_3.member[_e7122];
                    let _e7162 = global_3.member[(_e7122 + 1i)];
                    let _e7166 = global_3.member[(_e7122 + 2i)];
                    let _e7169 = global_3.member[_e7146];
                    let _e7171 = unpack2x16float(_e7158.x);
                    let _e7173 = unpack2x16float(_e7158.y);
                    let _e7175 = unpack2x16float(_e7158.z);
                    let _e7177 = unpack2x16float(_e7158.w);
                    let _e7179 = unpack2x16float(_e7162.x);
                    let _e7181 = unpack2x16float(_e7162.y);
                    let _e7183 = unpack2x16float(_e7162.z);
                    let _e7185 = unpack2x16float(_e7162.w);
                    let _e7187 = unpack2x16float(_e7166.x);
                    let _e7189 = unpack2x16float(_e7166.y);
                    let _e7191 = unpack2x16float(_e7166.z);
                    let _e7193 = unpack2x16float(_e7166.w);
                    let _e7195 = unpack2x16float(_e7169.x);
                    let _e7251 = ((((((((((vec3<f32>(_e7171.x, _e7171.y, _e7173.x) * 0.282095f) + (vec3<f32>(_e7173.y, _e7175.x, _e7175.y) * _e7094)) + (vec3<f32>(_e7177.x, _e7177.y, _e7179.x) * _e7095)) + (vec3<f32>(_e7179.y, _e7181.x, _e7181.y) * _e7096)) + (vec3<f32>(_e7183.x, _e7183.y, _e7185.x) * _e7098)) + (vec3<f32>(_e7185.y, _e7187.x, _e7187.y) * _e7100)) + (vec3<f32>(_e7189.x, _e7189.y, _e7191.x) * _e7104)) + (vec3<f32>(_e7191.y, _e7193.x, _e7193.y) * _e7105)) + (vec3<f32>(_e7195.x, _e7195.y, unpack2x16float(_e7169.y).x) * _e7109)) * _e7155);
                    let _e7257 = min((_e7091 + vec3<i32>(1i, 0i, 0i)), _e7110);
                    let _e7266 = (_e7061 + ((_e7257.x + (_e7087.x * (_e7257.y + (_e7087.y * _e7257.z)))) * 4i));
                    let _e7273 = ((((((vec3<f32>(_e7257) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7050) * _e7024) * 2f) - _e7024) - _e7023);
                    let _e7279 = (dot((_e7273 * inverseSqrt(max(dot(_e7273, _e7273), 0.0000000001f))), _e7065) + 1f);
                    let _e7281 = (_e7093.x * _e7123.y);
                    let _e7287 = (_e7266 + 3i);
                    let _e7291 = global_3.member[_e7287][1u];
                    let _e7296 = (((_e7281 * _e7123.z) * ((0.25f * (_e7279 * _e7279)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7291).y > 0.5f)));
                    let _e7299 = global_3.member[_e7266];
                    let _e7303 = global_3.member[(_e7266 + 1i)];
                    let _e7307 = global_3.member[(_e7266 + 2i)];
                    let _e7310 = global_3.member[_e7287];
                    let _e7312 = unpack2x16float(_e7299.x);
                    let _e7314 = unpack2x16float(_e7299.y);
                    let _e7316 = unpack2x16float(_e7299.z);
                    let _e7318 = unpack2x16float(_e7299.w);
                    let _e7320 = unpack2x16float(_e7303.x);
                    let _e7322 = unpack2x16float(_e7303.y);
                    let _e7324 = unpack2x16float(_e7303.z);
                    let _e7326 = unpack2x16float(_e7303.w);
                    let _e7328 = unpack2x16float(_e7307.x);
                    let _e7330 = unpack2x16float(_e7307.y);
                    let _e7332 = unpack2x16float(_e7307.z);
                    let _e7334 = unpack2x16float(_e7307.w);
                    let _e7336 = unpack2x16float(_e7310.x);
                    let _e7392 = ((((((((((vec3<f32>(_e7312.x, _e7312.y, _e7314.x) * 0.282095f) + (vec3<f32>(_e7314.y, _e7316.x, _e7316.y) * _e7094)) + (vec3<f32>(_e7318.x, _e7318.y, _e7320.x) * _e7095)) + (vec3<f32>(_e7320.y, _e7322.x, _e7322.y) * _e7096)) + (vec3<f32>(_e7324.x, _e7324.y, _e7326.x) * _e7098)) + (vec3<f32>(_e7326.y, _e7328.x, _e7328.y) * _e7100)) + (vec3<f32>(_e7330.x, _e7330.y, _e7332.x) * _e7104)) + (vec3<f32>(_e7332.y, _e7334.x, _e7334.y) * _e7105)) + (vec3<f32>(_e7336.x, _e7336.y, unpack2x16float(_e7310.y).x) * _e7109)) * _e7296);
                    let _e7399 = min((_e7091 + vec3<i32>(0i, 1i, 0i)), _e7110);
                    let _e7408 = (_e7061 + ((_e7399.x + (_e7087.x * (_e7399.y + (_e7087.y * _e7399.z)))) * 4i));
                    let _e7415 = ((((((vec3<f32>(_e7399) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7050) * _e7024) * 2f) - _e7024) - _e7023);
                    let _e7421 = (dot((_e7415 * inverseSqrt(max(dot(_e7415, _e7415), 0.0000000001f))), _e7065) + 1f);
                    let _e7423 = (_e7123.x * _e7093.y);
                    let _e7429 = (_e7408 + 3i);
                    let _e7433 = global_3.member[_e7429][1u];
                    let _e7438 = (((_e7423 * _e7123.z) * ((0.25f * (_e7421 * _e7421)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7433).y > 0.5f)));
                    let _e7441 = global_3.member[_e7408];
                    let _e7445 = global_3.member[(_e7408 + 1i)];
                    let _e7449 = global_3.member[(_e7408 + 2i)];
                    let _e7452 = global_3.member[_e7429];
                    let _e7454 = unpack2x16float(_e7441.x);
                    let _e7456 = unpack2x16float(_e7441.y);
                    let _e7458 = unpack2x16float(_e7441.z);
                    let _e7460 = unpack2x16float(_e7441.w);
                    let _e7462 = unpack2x16float(_e7445.x);
                    let _e7464 = unpack2x16float(_e7445.y);
                    let _e7466 = unpack2x16float(_e7445.z);
                    let _e7468 = unpack2x16float(_e7445.w);
                    let _e7470 = unpack2x16float(_e7449.x);
                    let _e7472 = unpack2x16float(_e7449.y);
                    let _e7474 = unpack2x16float(_e7449.z);
                    let _e7476 = unpack2x16float(_e7449.w);
                    let _e7478 = unpack2x16float(_e7452.x);
                    let _e7534 = ((((((((((vec3<f32>(_e7454.x, _e7454.y, _e7456.x) * 0.282095f) + (vec3<f32>(_e7456.y, _e7458.x, _e7458.y) * _e7094)) + (vec3<f32>(_e7460.x, _e7460.y, _e7462.x) * _e7095)) + (vec3<f32>(_e7462.y, _e7464.x, _e7464.y) * _e7096)) + (vec3<f32>(_e7466.x, _e7466.y, _e7468.x) * _e7098)) + (vec3<f32>(_e7468.y, _e7470.x, _e7470.y) * _e7100)) + (vec3<f32>(_e7472.x, _e7472.y, _e7474.x) * _e7104)) + (vec3<f32>(_e7474.y, _e7476.x, _e7476.y) * _e7105)) + (vec3<f32>(_e7478.x, _e7478.y, unpack2x16float(_e7452.y).x) * _e7109)) * _e7438);
                    let _e7541 = min((_e7091 + vec3<i32>(1i, 1i, 0i)), _e7110);
                    let _e7550 = (_e7061 + ((_e7541.x + (_e7087.x * (_e7541.y + (_e7087.y * _e7541.z)))) * 4i));
                    let _e7557 = ((((((vec3<f32>(_e7541) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7050) * _e7024) * 2f) - _e7024) - _e7023);
                    let _e7563 = (dot((_e7557 * inverseSqrt(max(dot(_e7557, _e7557), 0.0000000001f))), _e7065) + 1f);
                    let _e7564 = (_e7093.x * _e7093.y);
                    let _e7570 = (_e7550 + 3i);
                    let _e7574 = global_3.member[_e7570][1u];
                    let _e7579 = (((_e7564 * _e7123.z) * ((0.25f * (_e7563 * _e7563)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7574).y > 0.5f)));
                    let _e7582 = global_3.member[_e7550];
                    let _e7586 = global_3.member[(_e7550 + 1i)];
                    let _e7590 = global_3.member[(_e7550 + 2i)];
                    let _e7593 = global_3.member[_e7570];
                    let _e7595 = unpack2x16float(_e7582.x);
                    let _e7597 = unpack2x16float(_e7582.y);
                    let _e7599 = unpack2x16float(_e7582.z);
                    let _e7601 = unpack2x16float(_e7582.w);
                    let _e7603 = unpack2x16float(_e7586.x);
                    let _e7605 = unpack2x16float(_e7586.y);
                    let _e7607 = unpack2x16float(_e7586.z);
                    let _e7609 = unpack2x16float(_e7586.w);
                    let _e7611 = unpack2x16float(_e7590.x);
                    let _e7613 = unpack2x16float(_e7590.y);
                    let _e7615 = unpack2x16float(_e7590.z);
                    let _e7617 = unpack2x16float(_e7590.w);
                    let _e7619 = unpack2x16float(_e7593.x);
                    let _e7675 = ((((((((((vec3<f32>(_e7595.x, _e7595.y, _e7597.x) * 0.282095f) + (vec3<f32>(_e7597.y, _e7599.x, _e7599.y) * _e7094)) + (vec3<f32>(_e7601.x, _e7601.y, _e7603.x) * _e7095)) + (vec3<f32>(_e7603.y, _e7605.x, _e7605.y) * _e7096)) + (vec3<f32>(_e7607.x, _e7607.y, _e7609.x) * _e7098)) + (vec3<f32>(_e7609.y, _e7611.x, _e7611.y) * _e7100)) + (vec3<f32>(_e7613.x, _e7613.y, _e7615.x) * _e7104)) + (vec3<f32>(_e7615.y, _e7617.x, _e7617.y) * _e7105)) + (vec3<f32>(_e7619.x, _e7619.y, unpack2x16float(_e7593.y).x) * _e7109)) * _e7579);
                    let _e7682 = min((_e7091 + vec3<i32>(0i, 0i, 1i)), _e7110);
                    let _e7691 = (_e7061 + ((_e7682.x + (_e7087.x * (_e7682.y + (_e7087.y * _e7682.z)))) * 4i));
                    let _e7698 = ((((((vec3<f32>(_e7682) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7050) * _e7024) * 2f) - _e7024) - _e7023);
                    let _e7704 = (dot((_e7698 * inverseSqrt(max(dot(_e7698, _e7698), 0.0000000001f))), _e7065) + 1f);
                    let _e7711 = (_e7691 + 3i);
                    let _e7715 = global_3.member[_e7711][1u];
                    let _e7720 = (((_e7139 * _e7093.z) * ((0.25f * (_e7704 * _e7704)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7715).y > 0.5f)));
                    let _e7723 = global_3.member[_e7691];
                    let _e7727 = global_3.member[(_e7691 + 1i)];
                    let _e7731 = global_3.member[(_e7691 + 2i)];
                    let _e7734 = global_3.member[_e7711];
                    let _e7736 = unpack2x16float(_e7723.x);
                    let _e7738 = unpack2x16float(_e7723.y);
                    let _e7740 = unpack2x16float(_e7723.z);
                    let _e7742 = unpack2x16float(_e7723.w);
                    let _e7744 = unpack2x16float(_e7727.x);
                    let _e7746 = unpack2x16float(_e7727.y);
                    let _e7748 = unpack2x16float(_e7727.z);
                    let _e7750 = unpack2x16float(_e7727.w);
                    let _e7752 = unpack2x16float(_e7731.x);
                    let _e7754 = unpack2x16float(_e7731.y);
                    let _e7756 = unpack2x16float(_e7731.z);
                    let _e7758 = unpack2x16float(_e7731.w);
                    let _e7760 = unpack2x16float(_e7734.x);
                    let _e7816 = ((((((((((vec3<f32>(_e7736.x, _e7736.y, _e7738.x) * 0.282095f) + (vec3<f32>(_e7738.y, _e7740.x, _e7740.y) * _e7094)) + (vec3<f32>(_e7742.x, _e7742.y, _e7744.x) * _e7095)) + (vec3<f32>(_e7744.y, _e7746.x, _e7746.y) * _e7096)) + (vec3<f32>(_e7748.x, _e7748.y, _e7750.x) * _e7098)) + (vec3<f32>(_e7750.y, _e7752.x, _e7752.y) * _e7100)) + (vec3<f32>(_e7754.x, _e7754.y, _e7756.x) * _e7104)) + (vec3<f32>(_e7756.y, _e7758.x, _e7758.y) * _e7105)) + (vec3<f32>(_e7760.x, _e7760.y, unpack2x16float(_e7734.y).x) * _e7109)) * _e7720);
                    let _e7823 = min((_e7091 + vec3<i32>(1i, 0i, 1i)), _e7110);
                    let _e7832 = (_e7061 + ((_e7823.x + (_e7087.x * (_e7823.y + (_e7087.y * _e7823.z)))) * 4i));
                    let _e7839 = ((((((vec3<f32>(_e7823) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7050) * _e7024) * 2f) - _e7024) - _e7023);
                    let _e7845 = (dot((_e7839 * inverseSqrt(max(dot(_e7839, _e7839), 0.0000000001f))), _e7065) + 1f);
                    let _e7851 = (_e7832 + 3i);
                    let _e7855 = global_3.member[_e7851][1u];
                    let _e7860 = (((_e7281 * _e7093.z) * ((0.25f * (_e7845 * _e7845)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7855).y > 0.5f)));
                    let _e7863 = global_3.member[_e7832];
                    let _e7867 = global_3.member[(_e7832 + 1i)];
                    let _e7871 = global_3.member[(_e7832 + 2i)];
                    let _e7874 = global_3.member[_e7851];
                    let _e7876 = unpack2x16float(_e7863.x);
                    let _e7878 = unpack2x16float(_e7863.y);
                    let _e7880 = unpack2x16float(_e7863.z);
                    let _e7882 = unpack2x16float(_e7863.w);
                    let _e7884 = unpack2x16float(_e7867.x);
                    let _e7886 = unpack2x16float(_e7867.y);
                    let _e7888 = unpack2x16float(_e7867.z);
                    let _e7890 = unpack2x16float(_e7867.w);
                    let _e7892 = unpack2x16float(_e7871.x);
                    let _e7894 = unpack2x16float(_e7871.y);
                    let _e7896 = unpack2x16float(_e7871.z);
                    let _e7898 = unpack2x16float(_e7871.w);
                    let _e7900 = unpack2x16float(_e7874.x);
                    let _e7956 = ((((((((((vec3<f32>(_e7876.x, _e7876.y, _e7878.x) * 0.282095f) + (vec3<f32>(_e7878.y, _e7880.x, _e7880.y) * _e7094)) + (vec3<f32>(_e7882.x, _e7882.y, _e7884.x) * _e7095)) + (vec3<f32>(_e7884.y, _e7886.x, _e7886.y) * _e7096)) + (vec3<f32>(_e7888.x, _e7888.y, _e7890.x) * _e7098)) + (vec3<f32>(_e7890.y, _e7892.x, _e7892.y) * _e7100)) + (vec3<f32>(_e7894.x, _e7894.y, _e7896.x) * _e7104)) + (vec3<f32>(_e7896.y, _e7898.x, _e7898.y) * _e7105)) + (vec3<f32>(_e7900.x, _e7900.y, unpack2x16float(_e7874.y).x) * _e7109)) * _e7860);
                    let _e7963 = min((_e7091 + vec3<i32>(0i, 1i, 1i)), _e7110);
                    let _e7972 = (_e7061 + ((_e7963.x + (_e7087.x * (_e7963.y + (_e7087.y * _e7963.z)))) * 4i));
                    let _e7979 = ((((((vec3<f32>(_e7963) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7050) * _e7024) * 2f) - _e7024) - _e7023);
                    let _e7985 = (dot((_e7979 * inverseSqrt(max(dot(_e7979, _e7979), 0.0000000001f))), _e7065) + 1f);
                    let _e7991 = (_e7972 + 3i);
                    let _e7995 = global_3.member[_e7991][1u];
                    let _e8000 = (((_e7423 * _e7093.z) * ((0.25f * (_e7985 * _e7985)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7995).y > 0.5f)));
                    let _e8003 = global_3.member[_e7972];
                    let _e8007 = global_3.member[(_e7972 + 1i)];
                    let _e8011 = global_3.member[(_e7972 + 2i)];
                    let _e8014 = global_3.member[_e7991];
                    let _e8016 = unpack2x16float(_e8003.x);
                    let _e8018 = unpack2x16float(_e8003.y);
                    let _e8020 = unpack2x16float(_e8003.z);
                    let _e8022 = unpack2x16float(_e8003.w);
                    let _e8024 = unpack2x16float(_e8007.x);
                    let _e8026 = unpack2x16float(_e8007.y);
                    let _e8028 = unpack2x16float(_e8007.z);
                    let _e8030 = unpack2x16float(_e8007.w);
                    let _e8032 = unpack2x16float(_e8011.x);
                    let _e8034 = unpack2x16float(_e8011.y);
                    let _e8036 = unpack2x16float(_e8011.z);
                    let _e8038 = unpack2x16float(_e8011.w);
                    let _e8040 = unpack2x16float(_e8014.x);
                    let _e8096 = ((((((((((vec3<f32>(_e8016.x, _e8016.y, _e8018.x) * 0.282095f) + (vec3<f32>(_e8018.y, _e8020.x, _e8020.y) * _e7094)) + (vec3<f32>(_e8022.x, _e8022.y, _e8024.x) * _e7095)) + (vec3<f32>(_e8024.y, _e8026.x, _e8026.y) * _e7096)) + (vec3<f32>(_e8028.x, _e8028.y, _e8030.x) * _e7098)) + (vec3<f32>(_e8030.y, _e8032.x, _e8032.y) * _e7100)) + (vec3<f32>(_e8034.x, _e8034.y, _e8036.x) * _e7104)) + (vec3<f32>(_e8036.y, _e8038.x, _e8038.y) * _e7105)) + (vec3<f32>(_e8040.x, _e8040.y, unpack2x16float(_e8014.y).x) * _e7109)) * _e8000);
                    let _e8103 = min((_e7091 + vec3<i32>(1i, 1i, 1i)), _e7110);
                    let _e8112 = (_e7061 + ((_e8103.x + (_e7087.x * (_e8103.y + (_e7087.y * _e8103.z)))) * 4i));
                    let _e8119 = ((((((vec3<f32>(_e8103) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7050) * _e7024) * 2f) - _e7024) - _e7023);
                    let _e8125 = (dot((_e8119 * inverseSqrt(max(dot(_e8119, _e8119), 0.0000000001f))), _e7065) + 1f);
                    let _e8131 = (_e8112 + 3i);
                    let _e8135 = global_3.member[_e8131][1u];
                    let _e8140 = (((_e7564 * _e7093.z) * ((0.25f * (_e8125 * _e8125)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8135).y > 0.5f)));
                    let _e8143 = global_3.member[_e8112];
                    let _e8147 = global_3.member[(_e8112 + 1i)];
                    let _e8151 = global_3.member[(_e8112 + 2i)];
                    let _e8154 = global_3.member[_e8131];
                    let _e8156 = unpack2x16float(_e8143.x);
                    let _e8158 = unpack2x16float(_e8143.y);
                    let _e8160 = unpack2x16float(_e8143.z);
                    let _e8162 = unpack2x16float(_e8143.w);
                    let _e8164 = unpack2x16float(_e8147.x);
                    let _e8166 = unpack2x16float(_e8147.y);
                    let _e8168 = unpack2x16float(_e8147.z);
                    let _e8170 = unpack2x16float(_e8147.w);
                    let _e8172 = unpack2x16float(_e8151.x);
                    let _e8174 = unpack2x16float(_e8151.y);
                    let _e8176 = unpack2x16float(_e8151.z);
                    let _e8178 = unpack2x16float(_e8151.w);
                    let _e8180 = unpack2x16float(_e8154.x);
                    let _e8236 = ((((((((((vec3<f32>(_e8156.x, _e8156.y, _e8158.x) * 0.282095f) + (vec3<f32>(_e8158.y, _e8160.x, _e8160.y) * _e7094)) + (vec3<f32>(_e8162.x, _e8162.y, _e8164.x) * _e7095)) + (vec3<f32>(_e8164.y, _e8166.x, _e8166.y) * _e7096)) + (vec3<f32>(_e8168.x, _e8168.y, _e8170.x) * _e7098)) + (vec3<f32>(_e8170.y, _e8172.x, _e8172.y) * _e7100)) + (vec3<f32>(_e8174.x, _e8174.y, _e8176.x) * _e7104)) + (vec3<f32>(_e8176.y, _e8178.x, _e8178.y) * _e7105)) + (vec3<f32>(_e8180.x, _e8180.y, unpack2x16float(_e8154.y).x) * _e7109)) * _e8140);
                    let _e8241 = (((((((vec4<f32>(_e7251.x, _e7251.y, _e7251.z, _e7155) + vec4<f32>(_e7392.x, _e7392.y, _e7392.z, _e7296)) + vec4<f32>(_e7534.x, _e7534.y, _e7534.z, _e7438)) + vec4<f32>(_e7675.x, _e7675.y, _e7675.z, _e7579)) + vec4<f32>(_e7816.x, _e7816.y, _e7816.z, _e7720)) + vec4<f32>(_e7956.x, _e7956.y, _e7956.z, _e7860)) + vec4<f32>(_e8096.x, _e8096.y, _e8096.z, _e8000)) + vec4<f32>(_e8236.x, _e8236.y, _e8236.z, _e8140));
                    phi_24665_ = _e6986;
                    if (_e8241.w > 0.00001f) {
                        phi_24665_ = mix(_e6986, ((max(_e8241.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8241.w)) * _e7055.z), vec3(_e7043));
                    }
                    let _e8253 = phi_24665_;
                    phi_24664_ = _e8253;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8255 = phi_24664_;
                    phi_24309_ = _e8255;
                    phi_24308_ = (_e6988 + 1i);
                }
            }
            let _e8564 = local_67;
            phi_24310_ = _e8564;
        }
        let _e8258 = phi_24310_;
        phi_24341_ = (_e8258 * _e1789);
    }
    let _e8261 = phi_24341_;
    let _e8264 = global.member_33[3u];
    phi_24342_ = _e8261;
    if (_e8264 > 0.5f) {
        phi_24342_ = (_e8261 / (vec3<f32>(1f, 1f, 1f) + _e8261));
    }
    let _e8269 = phi_24342_;
    global_31 = vec4<f32>(_e8269.x, _e8269.y, _e8269.z, _e467);
    let _e8274 = global_33;
    let _e8275 = global_34;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8275.w <= 0f) {
                phi_24495_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_24495_ = (((_e8275.xy / vec2(_e8275.w)) - (_e8274.xy / vec2(_e8274.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8289 = phi_24495_;
    global_32 = _e8289;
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
